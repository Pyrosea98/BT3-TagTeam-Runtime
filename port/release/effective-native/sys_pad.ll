; ModuleID = '/tmp/bt3/src/sys/pad.c'
source_filename = "/tmp/bt3/src/sys/pad.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.Pad2SocketParam = type { i32, i32, i32, i32, [16 x i8] }

@gPortPad = common dso_local global [2 x %struct.Pad] zeroinitializer, align 16, !dbg !0
@gPad = external global [2 x %struct.Pad], align 16
@privateBlocked = internal unnamed_addr global [4 x i32] zeroinitializer, align 16, !dbg !9
@privateX = internal unnamed_addr global [4 x i32] zeroinitializer, align 16, !dbg !17
@privateY = internal unnamed_addr global [4 x i32] zeroinitializer, align 16, !dbg !21
@Port_PadUpdateExtra.inside = internal unnamed_addr global i1 false, align 4, !dbg !94
@Port_PadUpdateExtra.kept = internal unnamed_addr global [2 x %struct.Pad] zeroinitializer, align 16, !dbg !31

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local ptr @Port_Pad(i32 noundef %0) local_unnamed_addr #0 !dbg !103 {
    #dbg_value(i32 %0, !108, !DIExpression(), !109)
  %2 = and i32 %0, -2, !dbg !110
  %3 = icmp eq i32 %2, 2, !dbg !110
  br i1 %3, label %4, label %8, !dbg !110

4:                                                ; preds = %1
  %5 = zext nneg i32 %0 to i64, !dbg !111
  %6 = getelementptr %struct.Pad, ptr @gPortPad, i64 %5, !dbg !111
  %7 = getelementptr i8, ptr %6, i64 -896, !dbg !111
  br label %12, !dbg !112

8:                                                ; preds = %1
  %9 = tail call i32 @llvm.smax.i32(i32 %0, i32 0), !dbg !113
  %10 = zext nneg i32 %9 to i64, !dbg !114
  %11 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %10, !dbg !114
  br label %12, !dbg !112

12:                                               ; preds = %8, %4
  %13 = phi ptr [ %7, %4 ], [ %11, %8 ], !dbg !115
  ret ptr %13, !dbg !116
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_PadPressed(i32 noundef %0) local_unnamed_addr #1 !dbg !117 {
    #dbg_value(i32 %0, !121, !DIExpression(), !122)
  %2 = icmp ult i32 %0, 4, !dbg !123
  br i1 %2, label %3, label %12, !dbg !123

3:                                                ; preds = %1
    #dbg_value(i32 %0, !108, !DIExpression(), !124)
  %4 = icmp samesign ult i32 %0, 2, !dbg !126
  %5 = zext nneg i32 %0 to i64, !dbg !126
  %6 = getelementptr %struct.Pad, ptr @gPortPad, i64 %5, !dbg !126
  %7 = getelementptr i8, ptr %6, i64 -896, !dbg !126
  %8 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %5, !dbg !126
  %9 = select i1 %4, ptr %8, ptr %7, !dbg !126
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 336, !dbg !127
  %11 = load i32, ptr %10, align 16, !dbg !127
  br label %12, !dbg !128

12:                                               ; preds = %1, %3
  %13 = phi i32 [ %11, %3 ], [ 0, %1 ], !dbg !129
  ret i32 %13, !dbg !130
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_Init() local_unnamed_addr #2 !dbg !131 {
  %1 = alloca %struct.Pad2SocketParam, align 4, !DIAssignID !146
    #dbg_assign(i1 poison, !133, !DIExpression(), !146, ptr %1, !DIExpression(), !147)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !148
  %2 = tail call i32 @sceDbcInit() #12, !dbg !149
  %3 = tail call i32 @scePad2Init(i32 noundef 0) #12, !dbg !150
  %4 = tail call ptr @memset(ptr noundef nonnull @gPad, i32 noundef 0, i32 noundef 896) #12, !dbg !151
  %5 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 32) #12, !dbg !152
  store i32 2, ptr %1, align 4, !dbg !153, !DIAssignID !154
    #dbg_assign(i32 2, !133, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !154, ptr %1, !DIExpression(), !147)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !155
  store i32 0, ptr %6, align 4, !dbg !156, !DIAssignID !157
    #dbg_assign(i32 0, !133, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !157, ptr %6, !DIExpression(), !147)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !158
  store i32 0, ptr %7, align 4, !dbg !159, !DIAssignID !160
    #dbg_assign(i32 0, !133, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !160, ptr %7, !DIExpression(), !147)
  %8 = call i32 @scePad2CreateSocket(ptr noundef nonnull %1, ptr noundef nonnull @gPad) #12, !dbg !161
  store i32 %8, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 256), align 16, !dbg !162
  %9 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 32) #12, !dbg !163
  store i32 1, ptr %7, align 4, !dbg !164, !DIAssignID !165
    #dbg_assign(i32 1, !133, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !165, ptr %7, !DIExpression(), !147)
  store i32 2, ptr %1, align 4, !dbg !166, !DIAssignID !167
    #dbg_assign(i32 2, !133, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !167, ptr %1, !DIExpression(), !147)
  store i32 0, ptr %6, align 4, !dbg !168, !DIAssignID !169
    #dbg_assign(i32 0, !133, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !169, ptr %6, !DIExpression(), !147)
  %10 = call i32 @scePad2CreateSocket(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gPad, i64 448)) #12, !dbg !170
  store i32 %10, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 704), align 16, !dbg !171
    #dbg_value(i32 0, !145, !DIExpression(), !147)
    #dbg_value(i64 0, !145, !DIExpression(), !147)
  store i32 20, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 412), align 4, !dbg !172
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 416), align 16, !dbg !175
    #dbg_value(i64 1, !145, !DIExpression(), !147)
  store i32 20, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 860), align 4, !dbg !176
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 864), align 16, !dbg !177
    #dbg_value(i64 2, !145, !DIExpression(), !147)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local i32 @sceDbcInit() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !183 dso_local i32 @scePad2Init(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !186 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local i32 @scePad2CreateSocket(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Pad_Stub0() local_unnamed_addr #0 !dbg !194 {
  ret void, !dbg !195
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Pad_Stub1() local_unnamed_addr #0 !dbg !196 {
  ret void, !dbg !197
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Pad_Stub2() local_unnamed_addr #0 !dbg !198 {
  ret void, !dbg !199
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Pad_Stub3() local_unnamed_addr #0 !dbg !200 {
  ret void, !dbg !201
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PrivatePad_Release() local_unnamed_addr #5 !dbg !202 {
    #dbg_value(i32 0, !204, !DIExpression(), !209)
    #dbg_value(i64 0, !204, !DIExpression(), !209)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !205, !DIExpression(), !210)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 328), align 8, !dbg !211
  %2 = load i32, ptr @privateBlocked, align 16, !dbg !212
  %3 = or i32 %2, %1, !dbg !213
  store i32 %3, ptr @privateBlocked, align 16, !dbg !214
  %4 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 304), align 16, !dbg !215
  %5 = tail call float @llvm.fabs.f32(float %4), !dbg !216
  %6 = fcmp ogt float %5, 2.500000e-01, !dbg !216
  %7 = zext i1 %6 to i32, !dbg !216
  store i32 %7, ptr @privateX, align 16, !dbg !217
  %8 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 308), align 4, !dbg !218
  %9 = tail call float @llvm.fabs.f32(float %8), !dbg !219
  %10 = fcmp ogt float %9, 2.500000e-01, !dbg !219
  %11 = zext i1 %10 to i32, !dbg !219
  store i32 %11, ptr @privateY, align 16, !dbg !220
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 400), align 16, !dbg !221
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !222
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 392), align 8, !dbg !223
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 340), align 4, !dbg !224
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 336), align 16, !dbg !225
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 328), align 8, !dbg !226
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 424), align 8, !dbg !227
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 420), align 4, !dbg !228
    #dbg_value(i64 1, !204, !DIExpression(), !209)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), !205, !DIExpression(), !210)
  %12 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 328), align 8, !dbg !211
  %13 = load i32, ptr getelementptr inbounds nuw (i8, ptr @privateBlocked, i64 4), align 4, !dbg !212
  %14 = or i32 %13, %12, !dbg !229
  store i32 %14, ptr getelementptr inbounds nuw (i8, ptr @privateBlocked, i64 4), align 4, !dbg !230
  %15 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 304), align 16, !dbg !215
  %16 = tail call float @llvm.fabs.f32(float %15), !dbg !231
  %17 = fcmp ogt float %16, 2.500000e-01, !dbg !231
  %18 = zext i1 %17 to i32, !dbg !231
  store i32 %18, ptr getelementptr inbounds nuw (i8, ptr @privateX, i64 4), align 4, !dbg !232
  %19 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 308), align 4, !dbg !218
  %20 = tail call float @llvm.fabs.f32(float %19), !dbg !233
  %21 = fcmp ogt float %20, 2.500000e-01, !dbg !233
  %22 = zext i1 %21 to i32, !dbg !233
  store i32 %22, ptr getelementptr inbounds nuw (i8, ptr @privateY, i64 4), align 4, !dbg !234
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 400), align 16, !dbg !235
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 396), align 4, !dbg !236
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 392), align 8, !dbg !237
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 340), align 4, !dbg !238
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 336), align 16, !dbg !239
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 328), align 8, !dbg !240
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 424), align 8, !dbg !241
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 448) to ptr addrspace(271)), i32 420), align 4, !dbg !242
    #dbg_value(i64 2, !204, !DIExpression(), !209)
  ret void, !dbg !243
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_Update() local_unnamed_addr #2 !dbg !244 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !247, !DIExpression(), !258)
    #dbg_value(i32 0, !246, !DIExpression(), !258)
  br label %1, !dbg !259

1:                                                ; preds = %0, %293
  %2 = phi i1 [ true, %0 ], [ false, %293 ]
  %3 = phi i64 [ 0, %0 ], [ 1, %293 ]
  %4 = phi ptr addrspace(271) [ addrspacecast (ptr @gPad to ptr addrspace(271)), %0 ], [ %314, %293 ]
    #dbg_value(i64 %3, !246, !DIExpression(), !258)
    #dbg_value(ptr addrspace(271) %4, !247, !DIExpression(), !258)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !260
  %6 = load i32, ptr addrspace(271) %5, align 16, !dbg !260
  %7 = tail call i32 @scePad2GetState(i32 noundef %6) #12, !dbg !261
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !262
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !263
  %9 = icmp eq i32 %7, 1, !dbg !264
  br i1 %9, label %10, label %263, !dbg !265

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !266
  store i32 0, ptr addrspace(271) %11, align 16, !dbg !267
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !268
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !269
  switch i32 %13, label %293 [
    i32 0, label %14
    i32 1, label %22
    i32 2, label %32
  ], !dbg !270

14:                                               ; preds = %10
    #dbg_value(i64 %3, !271, !DIExpression(), !275)
  %15 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %3, !dbg !277
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !278
    #dbg_value(ptr addrspace(271) %16, !274, !DIExpression(), !275)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 256, !dbg !279
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !279
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 302, !dbg !280
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !281
  %21 = tail call i32 @sceVibGetProfile(i32 noundef %18, ptr noundef %20) #12, !dbg !282
  br label %22, !dbg !283

22:                                               ; preds = %10, %14
  %23 = load i32, ptr addrspace(271) %5, align 16, !dbg !284
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !285
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !286
  %26 = tail call i32 @scePad2GetButtonProfile(i32 noundef %23, ptr noundef %25) #12, !dbg !287
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 272, !dbg !288
  store i32 %26, ptr addrspace(271) %27, align 16, !dbg !289
  %28 = icmp sgt i32 %26, -1, !dbg !290
  br i1 %28, label %29, label %293, !dbg !292

29:                                               ; preds = %22
  %30 = load i32, ptr addrspace(271) %12, align 8, !dbg !293
  %31 = add nsw i32 %30, 1, !dbg !295
  store i32 %31, ptr addrspace(271) %12, align 8, !dbg !296
  br label %293, !dbg !297

32:                                               ; preds = %10
  %33 = load i32, ptr addrspace(271) %5, align 16, !dbg !298
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !299
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !300
  %36 = tail call i32 @scePad2Read(i32 noundef %33, ptr noundef %35) #12, !dbg !301
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !302
  store i32 %36, ptr addrspace(271) %37, align 8, !dbg !303
  %38 = load i16, ptr addrspace(271) %34, align 4, !dbg !304
  %39 = xor i16 %38, -1, !dbg !305
  %40 = zext i16 %39 to i32, !dbg !305
    #dbg_value(i32 %40, !248, !DIExpression(), !258)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 278, !dbg !306
  %42 = load i8, ptr addrspace(271) %41, align 2, !dbg !306
    #dbg_value(i8 %42, !307, !DIExpression(), !314)
    #dbg_value(i32 50, !312, !DIExpression(), !314)
  %43 = uitofp i8 %42 to float, !dbg !316
  %44 = fadd float %43, -1.275000e+02, !dbg !317
    #dbg_value(float %44, !313, !DIExpression(), !314)
  %45 = fcmp ogt float %44, 0.000000e+00, !dbg !318
  br i1 %45, label %46, label %50, !dbg !320

46:                                               ; preds = %32
  %47 = fadd float %44, -5.000000e+01, !dbg !321
    #dbg_value(float %47, !313, !DIExpression(), !314)
  %48 = fcmp olt float %47, 0.000000e+00, !dbg !323
  br i1 %48, label %49, label %54, !dbg !325

49:                                               ; preds = %46
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !314)
  br label %54, !dbg !326

50:                                               ; preds = %32
  %51 = fadd float %44, 5.000000e+01, !dbg !328
    #dbg_value(float %51, !313, !DIExpression(), !314)
  %52 = fcmp ogt float %51, 0.000000e+00, !dbg !330
  br i1 %52, label %53, label %54, !dbg !332

53:                                               ; preds = %50
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !314)
  br label %54, !dbg !333

54:                                               ; preds = %46, %49, %50, %53
  %55 = phi float [ %51, %50 ], [ 0.000000e+00, %53 ], [ %47, %46 ], [ 0.000000e+00, %49 ], !dbg !335
    #dbg_value(float %55, !313, !DIExpression(), !314)
  %56 = fdiv float %55, 7.750000e+01, !dbg !336
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !337
  store float %56, ptr addrspace(271) %57, align 8, !dbg !338
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 279, !dbg !339
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !339
    #dbg_value(i8 %59, !307, !DIExpression(), !340)
    #dbg_value(i32 50, !312, !DIExpression(), !340)
  %60 = uitofp i8 %59 to float, !dbg !342
  %61 = fadd float %60, -1.275000e+02, !dbg !343
    #dbg_value(float %61, !313, !DIExpression(), !340)
  %62 = fcmp ogt float %61, 0.000000e+00, !dbg !344
  br i1 %62, label %63, label %67, !dbg !345

63:                                               ; preds = %54
  %64 = fadd float %61, -5.000000e+01, !dbg !346
    #dbg_value(float %64, !313, !DIExpression(), !340)
  %65 = fcmp olt float %64, 0.000000e+00, !dbg !347
  br i1 %65, label %66, label %71, !dbg !348

66:                                               ; preds = %63
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !340)
  br label %71, !dbg !349

67:                                               ; preds = %54
  %68 = fadd float %61, 5.000000e+01, !dbg !350
    #dbg_value(float %68, !313, !DIExpression(), !340)
  %69 = fcmp ogt float %68, 0.000000e+00, !dbg !351
  br i1 %69, label %70, label %71, !dbg !352

70:                                               ; preds = %67
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !340)
  br label %71, !dbg !353

71:                                               ; preds = %63, %66, %67, %70
  %72 = phi float [ %68, %67 ], [ 0.000000e+00, %70 ], [ %64, %63 ], [ 0.000000e+00, %66 ], !dbg !354
    #dbg_value(float %72, !313, !DIExpression(), !340)
  %73 = fdiv float %72, 7.750000e+01, !dbg !355
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 316, !dbg !356
  store float %73, ptr addrspace(271) %74, align 4, !dbg !357
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !358
  %76 = load i8, ptr addrspace(271) %75, align 4, !dbg !358
    #dbg_value(i8 %76, !307, !DIExpression(), !359)
    #dbg_value(i32 50, !312, !DIExpression(), !359)
  %77 = uitofp i8 %76 to float, !dbg !361
  %78 = fadd float %77, -1.275000e+02, !dbg !362
    #dbg_value(float %78, !313, !DIExpression(), !359)
  %79 = fcmp ogt float %78, 0.000000e+00, !dbg !363
  br i1 %79, label %80, label %84, !dbg !364

80:                                               ; preds = %71
  %81 = fadd float %78, -5.000000e+01, !dbg !365
    #dbg_value(float %81, !313, !DIExpression(), !359)
  %82 = fcmp olt float %81, 0.000000e+00, !dbg !366
  br i1 %82, label %83, label %88, !dbg !367

83:                                               ; preds = %80
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !359)
  br label %88, !dbg !368

84:                                               ; preds = %71
  %85 = fadd float %78, 5.000000e+01, !dbg !369
    #dbg_value(float %85, !313, !DIExpression(), !359)
  %86 = fcmp ogt float %85, 0.000000e+00, !dbg !370
  br i1 %86, label %87, label %88, !dbg !371

87:                                               ; preds = %84
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !359)
  br label %88, !dbg !372

88:                                               ; preds = %80, %83, %84, %87
  %89 = phi float [ %85, %84 ], [ 0.000000e+00, %87 ], [ %81, %80 ], [ 0.000000e+00, %83 ], !dbg !373
    #dbg_value(float %89, !313, !DIExpression(), !359)
  %90 = fdiv float %89, 7.750000e+01, !dbg !374
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !375
  store float %90, ptr addrspace(271) %91, align 16, !dbg !376
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 281, !dbg !377
  %93 = load i8, ptr addrspace(271) %92, align 1, !dbg !377
    #dbg_value(i8 %93, !307, !DIExpression(), !378)
    #dbg_value(i32 50, !312, !DIExpression(), !378)
  %94 = uitofp i8 %93 to float, !dbg !380
  %95 = fadd float %94, -1.275000e+02, !dbg !381
    #dbg_value(float %95, !313, !DIExpression(), !378)
  %96 = fcmp ogt float %95, 0.000000e+00, !dbg !382
  br i1 %96, label %97, label %101, !dbg !383

97:                                               ; preds = %88
  %98 = fadd float %95, -5.000000e+01, !dbg !384
    #dbg_value(float %98, !313, !DIExpression(), !378)
  %99 = fcmp olt float %98, 0.000000e+00, !dbg !385
  br i1 %99, label %100, label %105, !dbg !386

100:                                              ; preds = %97
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !378)
  br label %105, !dbg !387

101:                                              ; preds = %88
  %102 = fadd float %95, 5.000000e+01, !dbg !388
    #dbg_value(float %102, !313, !DIExpression(), !378)
  %103 = fcmp ogt float %102, 0.000000e+00, !dbg !389
  br i1 %103, label %104, label %105, !dbg !390

104:                                              ; preds = %101
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !378)
  br label %105, !dbg !391

105:                                              ; preds = %97, %100, %101, %104
  %106 = phi float [ %102, %101 ], [ 0.000000e+00, %104 ], [ %98, %97 ], [ 0.000000e+00, %100 ], !dbg !392
    #dbg_value(float %106, !313, !DIExpression(), !378)
  %107 = fdiv float %106, 7.750000e+01, !dbg !393
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 308, !dbg !394
  store float %107, ptr addrspace(271) %108, align 4, !dbg !395
  %109 = fmul float %56, %56, !dbg !396
  %110 = fmul float %73, %73, !dbg !397
  %111 = fadd float %109, %110, !dbg !398
    #dbg_value(float %111, !249, !DIExpression(), !258)
  %112 = fcmp ogt float %111, 1.000000e+00, !dbg !399
  br i1 %112, label %113, label %122, !dbg !401

113:                                              ; preds = %105
  %114 = tail call float @Port_sqrtf(float noundef %111) #12, !dbg !402
  %115 = fdiv float 1.000000e+00, %114, !dbg !404
    #dbg_value(float %115, !250, !DIExpression(), !258)
  %116 = load float, ptr addrspace(271) %57, align 8, !dbg !405
  %117 = fmul float %116, %115, !dbg !406
  store float %117, ptr addrspace(271) %57, align 8, !dbg !407
  %118 = load float, ptr addrspace(271) %74, align 4, !dbg !408
  %119 = fmul float %115, %118, !dbg !409
  store float %119, ptr addrspace(271) %74, align 4, !dbg !410
  %120 = load float, ptr addrspace(271) %91, align 16, !dbg !411
  %121 = load float, ptr addrspace(271) %108, align 4, !dbg !412
  br label %122, !dbg !413

122:                                              ; preds = %113, %105
  %123 = phi float [ %121, %113 ], [ %107, %105 ], !dbg !412
  %124 = phi float [ %120, %113 ], [ %90, %105 ], !dbg !411
  %125 = fmul float %124, %124, !dbg !414
  %126 = fmul float %123, %123, !dbg !415
  %127 = fadd float %125, %126, !dbg !416
    #dbg_value(float %127, !249, !DIExpression(), !258)
  %128 = fcmp ogt float %127, 1.000000e+00, !dbg !417
  br i1 %128, label %129, label %136, !dbg !419

129:                                              ; preds = %122
  %130 = tail call float @Port_sqrtf(float noundef %127) #12, !dbg !420
  %131 = fdiv float 1.000000e+00, %130, !dbg !422
    #dbg_value(float %131, !250, !DIExpression(), !258)
  %132 = load float, ptr addrspace(271) %91, align 16, !dbg !423
  %133 = fmul float %132, %131, !dbg !424
  store float %133, ptr addrspace(271) %91, align 16, !dbg !425
  %134 = load float, ptr addrspace(271) %108, align 4, !dbg !426
  %135 = fmul float %131, %134, !dbg !427
  store float %135, ptr addrspace(271) %108, align 4, !dbg !428
  br label %136, !dbg !429

136:                                              ; preds = %122, %129
  %137 = phi float [ %135, %129 ], [ %123, %122 ], !dbg !430
  %138 = phi float [ %133, %129 ], [ %124, %122 ], !dbg !432
  %139 = tail call float @llvm.fabs.f32(float %138), !dbg !433
  %140 = tail call float @llvm.fabs.f32(float %137), !dbg !434
  %141 = fcmp ogt float %139, %140, !dbg !435
  br i1 %141, label %142, label %149, !dbg !436

142:                                              ; preds = %136
  %143 = fcmp ogt float %138, 5.000000e-01, !dbg !437
  %144 = or disjoint i32 %40, 131072, !dbg !440
  %145 = select i1 %143, i32 %144, i32 %40, !dbg !440
    #dbg_value(i32 %145, !248, !DIExpression(), !258)
  %146 = fcmp olt float %138, -5.000000e-01, !dbg !441
  br i1 %146, label %147, label %156, !dbg !443

147:                                              ; preds = %142
  %148 = or disjoint i32 %145, 65536, !dbg !444
    #dbg_value(i32 %148, !248, !DIExpression(), !258)
  br label %156, !dbg !446

149:                                              ; preds = %136
  %150 = fcmp ogt float %137, 5.000000e-01, !dbg !447
  %151 = or disjoint i32 %40, 262144, !dbg !450
  %152 = select i1 %150, i32 %151, i32 %40, !dbg !450
    #dbg_value(i32 %152, !248, !DIExpression(), !258)
  %153 = fcmp olt float %137, -5.000000e-01, !dbg !451
  br i1 %153, label %154, label %156, !dbg !453

154:                                              ; preds = %149
  %155 = or disjoint i32 %152, 524288, !dbg !454
    #dbg_value(i32 %155, !248, !DIExpression(), !258)
  br label %156, !dbg !456

156:                                              ; preds = %149, %154, %142, %147
  %157 = phi i32 [ %148, %147 ], [ %145, %142 ], [ %155, %154 ], [ %152, %149 ], !dbg !457
    #dbg_value(i32 %157, !248, !DIExpression(), !258)
  %158 = load float, ptr addrspace(271) %57, align 8, !dbg !458
  %159 = tail call float @llvm.fabs.f32(float %158), !dbg !460
  %160 = load float, ptr addrspace(271) %74, align 4, !dbg !461
  %161 = tail call float @llvm.fabs.f32(float %160), !dbg !462
  %162 = fcmp ogt float %159, %161, !dbg !463
  br i1 %162, label %163, label %170, !dbg !464

163:                                              ; preds = %156
  %164 = fcmp ogt float %158, 5.000000e-01, !dbg !465
  %165 = or i32 %157, 2097152, !dbg !468
  %166 = select i1 %164, i32 %165, i32 %157, !dbg !468
    #dbg_value(i32 %166, !248, !DIExpression(), !258)
  %167 = fcmp olt float %158, -5.000000e-01, !dbg !469
  br i1 %167, label %168, label %177, !dbg !471

168:                                              ; preds = %163
  %169 = or i32 %166, 1048576, !dbg !472
    #dbg_value(i32 %169, !248, !DIExpression(), !258)
  br label %177, !dbg !474

170:                                              ; preds = %156
  %171 = fcmp ogt float %160, 5.000000e-01, !dbg !475
  %172 = or i32 %157, 4194304, !dbg !478
  %173 = select i1 %171, i32 %172, i32 %157, !dbg !478
    #dbg_value(i32 %173, !248, !DIExpression(), !258)
  %174 = fcmp olt float %160, -5.000000e-01, !dbg !479
  br i1 %174, label %175, label %177, !dbg !481

175:                                              ; preds = %170
  %176 = or i32 %173, 8388608, !dbg !482
    #dbg_value(i32 %176, !248, !DIExpression(), !258)
  br label %177, !dbg !484

177:                                              ; preds = %170, %175, %163, %168
  %178 = phi i32 [ %169, %168 ], [ %166, %163 ], [ %176, %175 ], [ %173, %170 ], !dbg !485
    #dbg_value(i32 %178, !248, !DIExpression(), !258)
  %179 = load i32, ptr addrspace(271) %5, align 16, !dbg !486
  %180 = icmp ult i32 %179, 4, !dbg !487
  %181 = trunc nuw nsw i64 %3 to i32, !dbg !487
  %182 = select i1 %180, i32 %179, i32 %181, !dbg !487
    #dbg_value(i32 %182, !251, !DIExpression(), !488)
  %183 = zext nneg i32 %182 to i64, !dbg !489
  %184 = getelementptr inbounds nuw i32, ptr @privateBlocked, i64 %183, !dbg !489
  %185 = load i32, ptr %184, align 4, !dbg !490
  %186 = and i32 %185, %178, !dbg !491
  store i32 %186, ptr %184, align 4, !dbg !492
  %187 = xor i32 %186, %178, !dbg !493
    #dbg_value(i32 %187, !248, !DIExpression(), !258)
  %188 = getelementptr inbounds nuw i32, ptr @privateX, i64 %183, !dbg !494
  %189 = load i32, ptr %188, align 4, !dbg !494
  %190 = icmp eq i32 %189, 0, !dbg !496
  br i1 %190, label %194, label %191, !dbg !497

191:                                              ; preds = %177
  %192 = fcmp ogt float %139, 2.500000e-01, !dbg !498
  %193 = zext i1 %192 to i32, !dbg !500
  store i32 %193, ptr %188, align 4, !dbg !501
  store float 0.000000e+00, ptr addrspace(271) %91, align 16, !dbg !502
  br label %194, !dbg !503

194:                                              ; preds = %191, %177
  %195 = getelementptr inbounds nuw i32, ptr @privateY, i64 %183, !dbg !504
  %196 = load i32, ptr %195, align 4, !dbg !504
  %197 = icmp eq i32 %196, 0, !dbg !506
  br i1 %197, label %201, label %198, !dbg !507

198:                                              ; preds = %194
  %199 = fcmp ogt float %140, 2.500000e-01, !dbg !508
  %200 = zext i1 %199 to i32, !dbg !510
  store i32 %200, ptr %195, align 4, !dbg !511
  store float 0.000000e+00, ptr addrspace(271) %108, align 4, !dbg !512
  br label %201, !dbg !513

201:                                              ; preds = %198, %194
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 328, !dbg !514
  store i32 %187, ptr addrspace(271) %202, align 8, !dbg !515
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 332, !dbg !516
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !516
  %205 = xor i32 %204, -1, !dbg !517
  %206 = and i32 %187, %205, !dbg !518
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !519
  store i32 %206, ptr addrspace(271) %207, align 16, !dbg !520
  store i32 %187, ptr addrspace(271) %203, align 4, !dbg !521
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 344, !dbg !522
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !523
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !524
  %211 = addrspacecast ptr addrspace(271) %210 to ptr, !dbg !525
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 412, !dbg !526
  %213 = load i32, ptr addrspace(271) %212, align 4, !dbg !526
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 416, !dbg !527
  %215 = load i32, ptr addrspace(271) %214, align 16, !dbg !527
  %216 = tail call i32 @Pad_CalcRepeat(i32 noundef %187, i32 noundef %206, ptr noundef %209, ptr noundef %211, i32 noundef %213, i32 noundef %215) #12, !dbg !528
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 340, !dbg !529
  store i32 %216, ptr addrspace(271) %217, align 4, !dbg !530
    #dbg_value(i64 %3, !531, !DIExpression(), !535)
  %218 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %3, !dbg !538
  %219 = addrspacecast ptr %218 to ptr addrspace(271), !dbg !539
    #dbg_value(ptr addrspace(271) %219, !534, !DIExpression(), !535)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 268, !dbg !540
  %221 = load i8, ptr addrspace(271) %220, align 4, !dbg !541
  %222 = icmp eq i8 %221, -7, !dbg !542
  br i1 %222, label %223, label %262, !dbg !543

223:                                              ; preds = %201
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 269, !dbg !544
  %225 = load i8, ptr addrspace(271) %224, align 1, !dbg !544
  %226 = icmp eq i8 %225, -1, !dbg !545
  br i1 %226, label %227, label %262, !dbg !546

227:                                              ; preds = %223
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 270, !dbg !547
  %229 = load i8, ptr addrspace(271) %228, align 2, !dbg !547
  %230 = icmp eq i8 %229, 0, !dbg !548
  br i1 %230, label %231, label %262, !dbg !549

231:                                              ; preds = %227
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 271, !dbg !550
  %233 = load i8, ptr addrspace(271) %232, align 1, !dbg !550
  %234 = icmp eq i8 %233, 0, !dbg !551
  br i1 %234, label %235, label %262, !dbg !552

235:                                              ; preds = %231
    #dbg_value(i64 %3, !553, !DIExpression(), !559)
    #dbg_value(ptr addrspace(271) %219, !558, !DIExpression(), !559)
  %236 = getelementptr inbounds nuw i8, ptr %218, i64 384, !dbg !562
  store i32 255, ptr %236, align 16, !dbg !563
  %237 = getelementptr inbounds nuw i8, ptr %218, i64 392, !dbg !564
  store i32 0, ptr %237, align 8, !dbg !565
  %238 = getelementptr inbounds nuw i8, ptr %218, i64 396, !dbg !566
  store i32 0, ptr %238, align 4, !dbg !567
  %239 = getelementptr inbounds nuw i8, ptr %218, i64 400, !dbg !568
  store i32 0, ptr %239, align 16, !dbg !569
  %240 = getelementptr inbounds nuw i8, ptr %218, i64 404, !dbg !570
  store i32 0, ptr %240, align 4, !dbg !571
  %241 = getelementptr inbounds nuw i8, ptr %218, i64 408, !dbg !572
  store i32 0, ptr %241, align 8, !dbg !573
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 276, !dbg !574
  %243 = addrspacecast ptr addrspace(271) %242 to ptr, !dbg !575
  %244 = tail call ptr @memset(ptr noundef %243, i32 noundef 0, i32 noundef 18) #12, !dbg !576
  store i8 -1, ptr addrspace(271) %242, align 4, !dbg !577
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 277, !dbg !578
  store i8 -1, ptr addrspace(271) %245, align 1, !dbg !579
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 278, !dbg !580
  store i8 -128, ptr addrspace(271) %246, align 2, !dbg !581
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 279, !dbg !582
  store i8 -128, ptr addrspace(271) %247, align 1, !dbg !583
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 280, !dbg !584
  store i8 -128, ptr addrspace(271) %248, align 8, !dbg !585
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 281, !dbg !586
  store i8 -128, ptr addrspace(271) %249, align 1, !dbg !587
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 304, !dbg !588
  store float 0.000000e+00, ptr addrspace(271) %250, align 16, !dbg !589
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 308, !dbg !590
  store float 0.000000e+00, ptr addrspace(271) %251, align 4, !dbg !591
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 312, !dbg !592
  store float 0.000000e+00, ptr addrspace(271) %252, align 8, !dbg !593
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 316, !dbg !594
  store float 0.000000e+00, ptr addrspace(271) %253, align 4, !dbg !595
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 320, !dbg !596
  store i32 0, ptr addrspace(271) %254, align 16, !dbg !597
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 324, !dbg !598
  store i32 0, ptr addrspace(271) %255, align 4, !dbg !599
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 328, !dbg !600
  store i32 0, ptr addrspace(271) %256, align 8, !dbg !601
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 332, !dbg !602
  store i32 0, ptr addrspace(271) %257, align 4, !dbg !603
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 336, !dbg !604
  store i32 0, ptr addrspace(271) %258, align 16, !dbg !605
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 340, !dbg !606
  store i32 0, ptr addrspace(271) %259, align 4, !dbg !607
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 344, !dbg !608
  store i32 0, ptr addrspace(271) %260, align 8, !dbg !609
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 348, !dbg !610
  store i32 0, ptr addrspace(271) %261, align 4, !dbg !611
  br label %262, !dbg !612

262:                                              ; preds = %201, %223, %227, %235, %231
  tail call void @Pad_UpdateGameButtons(i32 noundef %181) #12, !dbg !613
  br label %293

263:                                              ; preds = %1
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !614
  store i32 0, ptr addrspace(271) %264, align 8, !dbg !616
    #dbg_value(i64 %3, !553, !DIExpression(), !617)
  %265 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %3, !dbg !619
  %266 = addrspacecast ptr %265 to ptr addrspace(271), !dbg !620
    #dbg_value(ptr addrspace(271) %266, !558, !DIExpression(), !617)
  %267 = getelementptr inbounds nuw i8, ptr %265, i64 384, !dbg !621
  store i32 255, ptr %267, align 16, !dbg !622
  %268 = getelementptr inbounds nuw i8, ptr %265, i64 392, !dbg !623
  store i32 0, ptr %268, align 8, !dbg !624
  %269 = getelementptr inbounds nuw i8, ptr %265, i64 396, !dbg !625
  store i32 0, ptr %269, align 4, !dbg !626
  %270 = getelementptr inbounds nuw i8, ptr %265, i64 400, !dbg !627
  store i32 0, ptr %270, align 16, !dbg !628
  %271 = getelementptr inbounds nuw i8, ptr %265, i64 404, !dbg !629
  store i32 0, ptr %271, align 4, !dbg !630
  %272 = getelementptr inbounds nuw i8, ptr %265, i64 408, !dbg !631
  store i32 0, ptr %272, align 8, !dbg !632
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 276, !dbg !633
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !634
  %275 = tail call ptr @memset(ptr noundef %274, i32 noundef 0, i32 noundef 18) #12, !dbg !635
  store i8 -1, ptr addrspace(271) %273, align 4, !dbg !636
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 277, !dbg !637
  store i8 -1, ptr addrspace(271) %276, align 1, !dbg !638
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 278, !dbg !639
  store i8 -128, ptr addrspace(271) %277, align 2, !dbg !640
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 279, !dbg !641
  store i8 -128, ptr addrspace(271) %278, align 1, !dbg !642
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 280, !dbg !643
  store i8 -128, ptr addrspace(271) %279, align 8, !dbg !644
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 281, !dbg !645
  store i8 -128, ptr addrspace(271) %280, align 1, !dbg !646
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 304, !dbg !647
  store float 0.000000e+00, ptr addrspace(271) %281, align 16, !dbg !648
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 308, !dbg !649
  store float 0.000000e+00, ptr addrspace(271) %282, align 4, !dbg !650
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 312, !dbg !651
  store float 0.000000e+00, ptr addrspace(271) %283, align 8, !dbg !652
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 316, !dbg !653
  store float 0.000000e+00, ptr addrspace(271) %284, align 4, !dbg !654
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 320, !dbg !655
  store i32 0, ptr addrspace(271) %285, align 16, !dbg !656
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 324, !dbg !657
  store i32 0, ptr addrspace(271) %286, align 4, !dbg !658
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 328, !dbg !659
  store i32 0, ptr addrspace(271) %287, align 8, !dbg !660
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 332, !dbg !661
  store i32 0, ptr addrspace(271) %288, align 4, !dbg !662
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 336, !dbg !663
  store i32 0, ptr addrspace(271) %289, align 16, !dbg !664
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 340, !dbg !665
  store i32 0, ptr addrspace(271) %290, align 4, !dbg !666
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 344, !dbg !667
  store i32 0, ptr addrspace(271) %291, align 8, !dbg !668
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 348, !dbg !669
  store i32 0, ptr addrspace(271) %292, align 4, !dbg !670
  br label %293

293:                                              ; preds = %262, %10, %29, %22, %263
    #dbg_value(i64 %3, !671, !DIExpression(), !676)
  %294 = getelementptr inbounds nuw %struct.Pad, ptr @gPad, i64 %3, !dbg !678
  %295 = addrspacecast ptr %294 to ptr addrspace(271), !dbg !679
    #dbg_value(ptr addrspace(271) %295, !674, !DIExpression(), !676)
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 352, !dbg !680
  %297 = load float, ptr addrspace(271) %296, align 16, !dbg !680
  %298 = fmul float %297, 1.270000e+02, !dbg !681
  %299 = fptosi float %298 to i32, !dbg !682
    #dbg_value(i32 poison, !675, !DIExpression(), !676)
  %300 = tail call i32 @llvm.smax.i32(i32 %299, i32 0), !dbg !683
  %301 = tail call i32 @llvm.umin.i32(i32 %300, i32 127), !dbg !683
    #dbg_value(i32 %301, !675, !DIExpression(), !676)
  %302 = shl nuw nsw i32 %301, 1, !dbg !685
    #dbg_value(i32 %302, !675, !DIExpression(), !676)
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 356, !dbg !686
  %304 = load i32, ptr addrspace(271) %303, align 4, !dbg !686
  %305 = or i32 %302, %304, !dbg !687
    #dbg_value(i32 %305, !675, !DIExpression(), !676)
  %306 = trunc i32 %305 to i16, !dbg !688
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 300, !dbg !689
  store i16 %306, ptr addrspace(271) %307, align 4, !dbg !690
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 256, !dbg !691
  %309 = load i32, ptr addrspace(271) %308, align 16, !dbg !691
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 302, !dbg !692
  %311 = addrspacecast ptr addrspace(271) %310 to ptr, !dbg !693
  %312 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !694
  %313 = tail call i32 @sceVibSetActParam(i32 noundef %309, i32 noundef 1, ptr noundef %311, i32 noundef 2, ptr noundef %312) #12, !dbg !695
  store float 0.000000e+00, ptr addrspace(271) %296, align 16, !dbg !696
  store i32 0, ptr addrspace(271) %303, align 4, !dbg !697
    #dbg_value(i64 %3, !246, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !258)
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 448, !dbg !698
    #dbg_value(ptr addrspace(271) %314, !247, !DIExpression(), !258)
  br i1 %2, label %1, label %315, !dbg !699, !llvm.loop !700

315:                                              ; preds = %293
  %316 = load i1, ptr @Port_PadUpdateExtra.inside, align 4, !dbg !703
  br i1 %316, label %334, label %317, !dbg !706

317:                                              ; preds = %315
  %318 = tail call i32 @Port_ExtraPadsOn() #12, !dbg !707
  %319 = icmp eq i32 %318, 0, !dbg !708
  br i1 %319, label %334, label %320, !dbg !709

320:                                              ; preds = %317
  %321 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 256), align 16, !dbg !710
  %322 = icmp ne i32 %321, 2, !dbg !712
  %323 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 704), align 16
  %324 = icmp ne i32 %323, 3
  %325 = select i1 %322, i1 true, i1 %324, !dbg !713
  br i1 %325, label %326, label %335, !dbg !713

326:                                              ; preds = %320
    #dbg_value(i64 0, !29, !DIExpression(), !714)
  store i32 2, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 256), align 16, !dbg !715
  %327 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 412), align 4, !dbg !719
  %328 = icmp eq i32 %327, 0, !dbg !721
  br i1 %328, label %329, label %330, !dbg !722

329:                                              ; preds = %326
  store i32 20, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 412), align 4, !dbg !723
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 416), align 16, !dbg !725
  br label %330, !dbg !726

330:                                              ; preds = %329, %326
    #dbg_value(i64 1, !29, !DIExpression(), !714)
  store i32 3, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 704), align 16, !dbg !727
  %331 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 860), align 4, !dbg !719
  %332 = icmp eq i32 %331, 0, !dbg !728
  br i1 %332, label %333, label %335, !dbg !729

333:                                              ; preds = %330
  store i32 20, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 860), align 4, !dbg !730
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gPortPad, i64 864), align 16, !dbg !731
  br label %335, !dbg !726

334:                                              ; preds = %317, %315, %335
  ret void, !dbg !732

335:                                              ; preds = %330, %333, %320
  store i1 true, ptr @Port_PadUpdateExtra.inside, align 4, !dbg !733
    #dbg_value(i64 0, !29, !DIExpression(), !714)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) @Port_PadUpdateExtra.kept, ptr noundef nonnull align 16 dereferenceable(448) @gPad, i64 448, i1 false), !dbg !734
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) @gPad, ptr noundef nonnull align 16 dereferenceable(448) @gPortPad, i64 448, i1 false), !dbg !737
    #dbg_value(i64 1, !29, !DIExpression(), !714)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @Port_PadUpdateExtra.kept, i64 448), ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPad, i64 448), i64 448, i1 false), !dbg !738
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPad, i64 448), ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPortPad, i64 448), i64 448, i1 false), !dbg !739
    #dbg_value(i64 2, !29, !DIExpression(), !714)
  tail call void @Pad_Update() #13, !dbg !740
    #dbg_value(i64 0, !29, !DIExpression(), !714)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) @gPortPad, ptr noundef nonnull align 16 dereferenceable(448) @gPad, i64 448, i1 false), !dbg !741
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) @gPad, ptr noundef nonnull align 16 dereferenceable(448) @Port_PadUpdateExtra.kept, i64 448, i1 false), !dbg !744
    #dbg_value(i64 1, !29, !DIExpression(), !714)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPortPad, i64 448), ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPad, i64 448), i64 448, i1 false), !dbg !745
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @gPad, i64 448), ptr noundef nonnull align 16 dereferenceable(448) getelementptr inbounds nuw (i8, ptr @Port_PadUpdateExtra.kept, i64 448), i64 448, i1 false), !dbg !746
    #dbg_value(i64 2, !29, !DIExpression(), !714)
  store i1 false, ptr @Port_PadUpdateExtra.inside, align 4, !dbg !747
  br label %334, !dbg !732
}

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local i32 @scePad2GetState(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Pad_GetVibProfile(i32 noundef %0) local_unnamed_addr #2 !dbg !272 {
    #dbg_value(i32 %0, !271, !DIExpression(), !749)
  %2 = sext i32 %0 to i64, !dbg !750
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !751
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !752
    #dbg_value(ptr addrspace(271) %4, !274, !DIExpression(), !749)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !753
  %6 = load i32, ptr addrspace(271) %5, align 16, !dbg !753
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 302, !dbg !754
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !755
  %9 = tail call i32 @sceVibGetProfile(i32 noundef %6, ptr noundef %8) #12, !dbg !756
  ret i32 %9, !dbg !757
}

; Function Attrs: noimplicitfloat
declare !dbg !758 dso_local i32 @scePad2GetButtonProfile(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !761 dso_local i32 @scePad2Read(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @Pad_StickToFloat(i8 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !308 {
    #dbg_value(i8 %0, !307, !DIExpression(), !765)
    #dbg_value(i32 %1, !312, !DIExpression(), !765)
  %3 = uitofp i8 %0 to float, !dbg !766
  %4 = fadd float %3, -1.275000e+02, !dbg !767
    #dbg_value(float %4, !313, !DIExpression(), !765)
  %5 = fcmp ogt float %4, 0.000000e+00, !dbg !768
  %6 = sitofp i32 %1 to float, !dbg !769
  br i1 %5, label %7, label %11, !dbg !770

7:                                                ; preds = %2
  %8 = fsub float %4, %6, !dbg !771
    #dbg_value(float %8, !313, !DIExpression(), !765)
  %9 = fcmp olt float %8, 0.000000e+00, !dbg !772
  br i1 %9, label %10, label %15, !dbg !773

10:                                               ; preds = %7
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !765)
  br label %15, !dbg !774

11:                                               ; preds = %2
  %12 = fadd float %4, %6, !dbg !775
    #dbg_value(float %12, !313, !DIExpression(), !765)
  %13 = fcmp ogt float %12, 0.000000e+00, !dbg !776
  br i1 %13, label %14, label %15, !dbg !777

14:                                               ; preds = %11
    #dbg_value(float 0.000000e+00, !313, !DIExpression(), !765)
  br label %15, !dbg !778

15:                                               ; preds = %11, %14, %7, %10
  %16 = phi float [ %12, %11 ], [ 0.000000e+00, %14 ], [ %8, %7 ], [ 0.000000e+00, %10 ], !dbg !769
    #dbg_value(float %16, !313, !DIExpression(), !765)
  %17 = fsub float 1.275000e+02, %6, !dbg !779
  %18 = fdiv float %16, %17, !dbg !780
  ret float %18, !dbg !781
}

; Function Attrs: noimplicitfloat
declare !dbg !782 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #6

; Function Attrs: noimplicitfloat
declare !dbg !785 dso_local i32 @Pad_CalcRepeat(i32 noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Pad_IsDigitalOnly(i32 noundef %0) local_unnamed_addr #7 !dbg !532 {
    #dbg_value(i32 %0, !531, !DIExpression(), !790)
  %2 = sext i32 %0 to i64, !dbg !791
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !792
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !793
    #dbg_value(ptr addrspace(271) %4, !534, !DIExpression(), !790)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !794
  %6 = load i8, ptr addrspace(271) %5, align 4, !dbg !795
  %7 = icmp eq i8 %6, -7, !dbg !796
  br i1 %7, label %8, label %21, !dbg !797

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 269, !dbg !798
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !798
  %11 = icmp eq i8 %10, -1, !dbg !799
  br i1 %11, label %12, label %21, !dbg !800

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 270, !dbg !801
  %14 = load i8, ptr addrspace(271) %13, align 2, !dbg !801
  %15 = icmp eq i8 %14, 0, !dbg !802
  br i1 %15, label %16, label %21, !dbg !803

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 271, !dbg !804
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !804
  %19 = icmp eq i8 %18, 0, !dbg !805
  %20 = zext i1 %19 to i32, !dbg !806
  br label %21

21:                                               ; preds = %16, %12, %8, %1
  %22 = phi i32 [ 0, %12 ], [ 0, %8 ], [ 0, %1 ], [ %20, %16 ], !dbg !790
  ret i32 %22, !dbg !807
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_Reset(i32 noundef %0) local_unnamed_addr #2 !dbg !554 {
    #dbg_value(i32 %0, !553, !DIExpression(), !808)
  %2 = sext i32 %0 to i64, !dbg !809
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !810
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !811
    #dbg_value(ptr addrspace(271) %4, !558, !DIExpression(), !808)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 384, !dbg !812
  store i32 255, ptr %5, align 16, !dbg !813
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 392, !dbg !814
  store i32 0, ptr %6, align 8, !dbg !815
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 396, !dbg !816
  store i32 0, ptr %7, align 4, !dbg !817
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 400, !dbg !818
  store i32 0, ptr %8, align 16, !dbg !819
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 404, !dbg !820
  store i32 0, ptr %9, align 4, !dbg !821
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 408, !dbg !822
  store i32 0, ptr %10, align 8, !dbg !823
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !824
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !825
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 18) #12, !dbg !826
  store i8 -1, ptr addrspace(271) %11, align 4, !dbg !827
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 277, !dbg !828
  store i8 -1, ptr addrspace(271) %14, align 1, !dbg !829
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 278, !dbg !830
  store i8 -128, ptr addrspace(271) %15, align 2, !dbg !831
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 279, !dbg !832
  store i8 -128, ptr addrspace(271) %16, align 1, !dbg !833
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !834
  store i8 -128, ptr addrspace(271) %17, align 8, !dbg !835
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 281, !dbg !836
  store i8 -128, ptr addrspace(271) %18, align 1, !dbg !837
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !838
  store float 0.000000e+00, ptr addrspace(271) %19, align 16, !dbg !839
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 308, !dbg !840
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !841
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !842
  store float 0.000000e+00, ptr addrspace(271) %21, align 8, !dbg !843
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 316, !dbg !844
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !845
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 320, !dbg !846
  store i32 0, ptr addrspace(271) %23, align 16, !dbg !847
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !848
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !849
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 328, !dbg !850
  store i32 0, ptr addrspace(271) %25, align 8, !dbg !851
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 332, !dbg !852
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !853
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !854
  store i32 0, ptr addrspace(271) %27, align 16, !dbg !855
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 340, !dbg !856
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !857
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 344, !dbg !858
  store i32 0, ptr addrspace(271) %29, align 8, !dbg !859
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !860
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !861
  ret void, !dbg !862
}

; Function Attrs: noimplicitfloat
declare !dbg !863 dso_local void @Pad_UpdateGameButtons(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_SendActuator(i32 noundef %0) local_unnamed_addr #2 !dbg !672 {
    #dbg_value(i32 %0, !671, !DIExpression(), !864)
  %2 = sext i32 %0 to i64, !dbg !865
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !866
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !867
    #dbg_value(ptr addrspace(271) %4, !674, !DIExpression(), !864)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 352, !dbg !868
  %6 = load float, ptr addrspace(271) %5, align 16, !dbg !868
  %7 = fmul float %6, 1.270000e+02, !dbg !869
  %8 = fptosi float %7 to i32, !dbg !870
    #dbg_value(i32 %8, !675, !DIExpression(), !864)
    #dbg_value(i32 poison, !675, !DIExpression(), !864)
  %9 = tail call i32 @llvm.smax.i32(i32 %8, i32 0), !dbg !871
  %10 = tail call i32 @llvm.umin.i32(i32 %9, i32 127), !dbg !871
    #dbg_value(i32 %10, !675, !DIExpression(), !864)
  %11 = shl nuw nsw i32 %10, 1, !dbg !872
    #dbg_value(i32 %11, !675, !DIExpression(), !864)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 356, !dbg !873
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !873
  %14 = or i32 %11, %13, !dbg !874
    #dbg_value(i32 %14, !675, !DIExpression(), !864)
  %15 = trunc i32 %14 to i16, !dbg !875
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !876
  store i16 %15, ptr addrspace(271) %16, align 4, !dbg !877
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !878
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !878
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 302, !dbg !879
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !880
  %21 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !881
  %22 = tail call i32 @sceVibSetActParam(i32 noundef %18, i32 noundef 1, ptr noundef %20, i32 noundef 2, ptr noundef %21) #12, !dbg !882
  store float 0.000000e+00, ptr addrspace(271) %5, align 16, !dbg !883
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !884
  ret void, !dbg !885
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Pad_IsHeld(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !886 {
    #dbg_value(i32 %0, !890, !DIExpression(), !892)
    #dbg_value(i32 %1, !891, !DIExpression(), !892)
  %3 = sext i32 %0 to i64, !dbg !893
  %4 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %3, !dbg !893
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 328, !dbg !894
  %6 = load i32, ptr %5, align 8, !dbg !894
    #dbg_value(i32 %0, !895, !DIExpression(), !902)
    #dbg_value(i32 %6, !900, !DIExpression(), !902)
    #dbg_value(i32 %1, !901, !DIExpression(), !902)
  %7 = and i32 %6, %1, !dbg !904
  %8 = icmp ne i32 %7, 0, !dbg !905
  %9 = zext i1 %8 to i32, !dbg !906
  ret i32 %9, !dbg !907
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @Pad_TestMask(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !896 {
    #dbg_value(i32 %0, !895, !DIExpression(), !908)
    #dbg_value(i32 %1, !900, !DIExpression(), !908)
    #dbg_value(i32 %2, !901, !DIExpression(), !908)
  %4 = and i32 %2, %1, !dbg !909
  %5 = icmp ne i32 %4, 0, !dbg !910
  %6 = zext i1 %5 to i32, !dbg !911
  ret i32 %6, !dbg !912
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Pad_IsPressed(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !913 {
    #dbg_value(i32 %0, !915, !DIExpression(), !917)
    #dbg_value(i32 %1, !916, !DIExpression(), !917)
  %3 = sext i32 %0 to i64, !dbg !918
  %4 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %3, !dbg !918
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 336, !dbg !919
  %6 = load i32, ptr %5, align 16, !dbg !919
    #dbg_value(i32 %0, !895, !DIExpression(), !920)
    #dbg_value(i32 %6, !900, !DIExpression(), !920)
    #dbg_value(i32 %1, !901, !DIExpression(), !920)
  %7 = and i32 %6, %1, !dbg !922
  %8 = icmp ne i32 %7, 0, !dbg !923
  %9 = zext i1 %8 to i32, !dbg !924
  ret i32 %9, !dbg !925
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Pad_IsRepeat(i32 noundef %0, i32 noundef %1) local_unnamed_addr #7 !dbg !926 {
    #dbg_value(i32 %0, !928, !DIExpression(), !930)
    #dbg_value(i32 %1, !929, !DIExpression(), !930)
  %3 = sext i32 %0 to i64, !dbg !931
  %4 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %3, !dbg !931
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 340, !dbg !932
  %6 = load i32, ptr %5, align 4, !dbg !932
    #dbg_value(i32 %0, !895, !DIExpression(), !933)
    #dbg_value(i32 %6, !900, !DIExpression(), !933)
    #dbg_value(i32 %1, !901, !DIExpression(), !933)
  %7 = and i32 %6, %1, !dbg !935
  %8 = icmp ne i32 %7, 0, !dbg !936
  %9 = zext i1 %8 to i32, !dbg !937
  ret i32 %9, !dbg !938
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Pad_GetSticks(i32 noundef %0, ptr noundef writeonly captures(none) initializes((0, 8)) %1, ptr noundef writeonly captures(none) initializes((0, 8)) %2) local_unnamed_addr #8 !dbg !939 {
    #dbg_value(i32 %0, !944, !DIExpression(), !947)
    #dbg_value(ptr %1, !945, !DIExpression(), !947)
    #dbg_value(ptr %2, !946, !DIExpression(), !947)
  %4 = sext i32 %0 to i64, !dbg !948
  %5 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %4, !dbg !948
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 304, !dbg !949
  %7 = load float, ptr %6, align 16, !dbg !950
  store float %7, ptr %1, align 4, !dbg !951
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 308, !dbg !952
  %9 = load float, ptr %8, align 4, !dbg !953
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !954
  store float %9, ptr %10, align 4, !dbg !955
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 312, !dbg !956
  %12 = load float, ptr %11, align 8, !dbg !957
  store float %12, ptr %2, align 4, !dbg !958
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 316, !dbg !959
  %14 = load float, ptr %13, align 4, !dbg !960
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !961
  store float %14, ptr %15, align 4, !dbg !962
  ret void, !dbg !963
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Pad_AddVibration(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #5 !dbg !964 {
    #dbg_value(i32 %0, !968, !DIExpression(), !972)
    #dbg_value(i32 %1, !969, !DIExpression(), !972)
    #dbg_value(float %2, !970, !DIExpression(), !972)
  %4 = sext i32 %0 to i64, !dbg !973
  %5 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %4, !dbg !974
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !975
    #dbg_value(ptr addrspace(271) %6, !971, !DIExpression(), !972)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 352, !dbg !976
  %8 = load float, ptr addrspace(271) %7, align 16, !dbg !977
  %9 = fadd float %2, %8, !dbg !978
  store float %9, ptr addrspace(271) %7, align 16, !dbg !979
  %10 = icmp ne i32 %1, 0, !dbg !980
  %11 = zext i1 %10 to i32, !dbg !980
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 356, !dbg !981
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !982
  %14 = or i32 %13, %11, !dbg !983
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !984
  %15 = fcmp ogt float %9, 1.000000e+00, !dbg !985
  br i1 %15, label %16, label %17, !dbg !987

16:                                               ; preds = %3
  store float 1.000000e+00, ptr addrspace(271) %7, align 16, !dbg !988
  br label %17, !dbg !990

17:                                               ; preds = %16, %3
  ret void, !dbg !991
}

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local i32 @sceVibGetProfile(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local i32 @sceVibSetActParam(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local i32 @Port_ExtraPadsOn() local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #10

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!95, !96, !97, !98, !99, !100, !101}
!llvm.ident = !{!102}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortPad", scope: !2, file: !11, line: 23, type: !33, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/sys/pad.c", directory: "/tmp/bt3")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !{!0, !9, !17, !21, !23, !31}
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(name: "privateBlocked", scope: !2, file: !11, line: 111, type: !12, isLocal: true, isDefinition: true)
!11 = !DIFile(filename: "src/sys/pad.c", directory: "/tmp/bt3")
!12 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !15)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !14)
!14 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "privateX", scope: !2, file: !11, line: 112, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !15)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "privateY", scope: !2, file: !11, line: 112, type: !19, isLocal: true, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "inside", scope: !25, file: !11, line: 36, type: !30, isLocal: true, isDefinition: true)
!25 = distinct !DISubprogram(name: "Port_PadUpdateExtra", scope: !11, file: !11, line: 33, type: !26, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28, keyInstructions: true)
!26 = !DISubroutineType(types: !27)
!27 = !{null}
!28 = !{!29}
!29 = !DILocalVariable(name: "i", scope: !25, file: !11, line: 38, type: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !20)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "kept", scope: !25, file: !11, line: 37, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 7168, align: 128, elements: !60)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !35, line: 129, baseType: !36)
!35 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !35, line: 93, size: 3584, align: 128, elements: !37)
!37 = !{!38, !44, !45, !46, !47, !49, !50, !54, !55, !58, !62, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !36, file: !35, line: 94, baseType: !39, size: 2048)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 2048, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !41)
!41 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!42 = !{!43}
!43 = !DISubrange(count: 256)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !36, file: !35, line: 95, baseType: !30, size: 32, offset: 2048)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !36, file: !35, line: 96, baseType: !30, size: 32, offset: 2080)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !36, file: !35, line: 97, baseType: !30, size: 32, offset: 2112)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !36, file: !35, line: 98, baseType: !48, size: 32, offset: 2144)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 32, elements: !15)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !36, file: !35, line: 99, baseType: !30, size: 32, offset: 2176)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !36, file: !35, line: 100, baseType: !51, size: 144, offset: 2208)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 144, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 18)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !36, file: !35, line: 101, baseType: !30, size: 32, offset: 2368)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !36, file: !35, line: 102, baseType: !56, size: 16, offset: 2400)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !57)
!57 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !36, file: !35, line: 103, baseType: !59, size: 16, offset: 2416)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 16, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 2)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !36, file: !35, line: 104, baseType: !63, size: 64, offset: 2432)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !60)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !36, file: !35, line: 105, baseType: !63, size: 64, offset: 2496)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !36, file: !35, line: 106, baseType: !30, size: 32, offset: 2560)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !36, file: !35, line: 107, baseType: !30, size: 32, offset: 2592)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !36, file: !35, line: 108, baseType: !13, size: 32, offset: 2624)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !36, file: !35, line: 109, baseType: !13, size: 32, offset: 2656)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !36, file: !35, line: 110, baseType: !13, size: 32, offset: 2688)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !36, file: !35, line: 111, baseType: !13, size: 32, offset: 2720)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !36, file: !35, line: 112, baseType: !30, size: 32, offset: 2752)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !36, file: !35, line: 113, baseType: !13, size: 32, offset: 2784)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !36, file: !35, line: 114, baseType: !5, size: 32, offset: 2816)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !36, file: !35, line: 115, baseType: !30, size: 32, offset: 2848)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !36, file: !35, line: 116, baseType: !76, size: 192, offset: 2880)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 192, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 24)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !36, file: !35, line: 117, baseType: !30, size: 32, offset: 3072)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !36, file: !35, line: 118, baseType: !30, size: 32, offset: 3104)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !36, file: !35, line: 119, baseType: !13, size: 32, offset: 3136)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !36, file: !35, line: 120, baseType: !13, size: 32, offset: 3168)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !36, file: !35, line: 121, baseType: !13, size: 32, offset: 3200)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !36, file: !35, line: 122, baseType: !30, size: 32, offset: 3232)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !36, file: !35, line: 123, baseType: !13, size: 32, offset: 3264)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !36, file: !35, line: 124, baseType: !30, size: 32, offset: 3296)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !36, file: !35, line: 125, baseType: !30, size: 32, offset: 3328)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !36, file: !35, line: 126, baseType: !63, size: 64, offset: 3360)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !36, file: !35, line: 127, baseType: !63, size: 64, offset: 3424)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !36, file: !35, line: 128, baseType: !91, size: 96, offset: 3488)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 12)
!94 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!95 = !{i32 7, !"Dwarf Version", i32 4}
!96 = !{i32 2, !"Debug Info Version", i32 3}
!97 = !{i32 1, !"wchar_size", i32 2}
!98 = !{i32 8, !"PIC Level", i32 2}
!99 = !{i32 7, !"uwtable", i32 2}
!100 = !{i32 1, !"MaxTLSAlign", i32 65536}
!101 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!102 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!103 = distinct !DISubprogram(name: "Port_Pad", scope: !11, file: !11, line: 25, type: !104, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !107, keyInstructions: true)
!104 = !DISubroutineType(types: !105)
!105 = !{!106, !30}
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!107 = !{!108}
!108 = !DILocalVariable(name: "pad", arg: 1, scope: !103, file: !11, line: 25, type: !30)
!109 = !DILocation(line: 0, scope: !103)
!110 = !DILocation(line: 26, column: 21, scope: !103, atomGroup: 2, atomRank: 1)
!111 = !DILocation(line: 26, column: 39, scope: !103)
!112 = !DILocation(line: 26, column: 12, scope: !103)
!113 = !DILocation(line: 26, column: 65, scope: !103, atomGroup: 4, atomRank: 1)
!114 = !DILocation(line: 26, column: 60, scope: !103)
!115 = !DILocation(line: 26, column: 12, scope: !103, atomGroup: 1, atomRank: 2)
!116 = !DILocation(line: 26, column: 5, scope: !103, atomGroup: 1, atomRank: 1)
!117 = distinct !DISubprogram(name: "Port_PadPressed", scope: !11, file: !11, line: 29, type: !118, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !120, keyInstructions: true)
!118 = !DISubroutineType(types: !119)
!119 = !{!13, !30}
!120 = !{!121}
!121 = !DILocalVariable(name: "pad", arg: 1, scope: !117, file: !11, line: 29, type: !30)
!122 = !DILocation(line: 0, scope: !117)
!123 = !DILocation(line: 30, column: 21, scope: !117, atomGroup: 2, atomRank: 1)
!124 = !DILocation(line: 0, scope: !103, inlinedAt: !125)
!125 = distinct !DILocation(line: 30, column: 38, scope: !117)
!126 = !DILocation(line: 26, column: 21, scope: !103, inlinedAt: !125, atomGroup: 2, atomRank: 1)
!127 = !DILocation(line: 30, column: 53, scope: !117)
!128 = !DILocation(line: 30, column: 12, scope: !117)
!129 = !DILocation(line: 30, column: 12, scope: !117, atomGroup: 1, atomRank: 2)
!130 = !DILocation(line: 30, column: 5, scope: !117, atomGroup: 1, atomRank: 1)
!131 = distinct !DISubprogram(name: "Pad_Init", scope: !11, file: !11, line: 68, type: !26, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !132, keyInstructions: true)
!132 = !{!133, !145}
!133 = !DILocalVariable(name: "param", scope: !131, file: !11, line: 69, type: !134)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad2SocketParam", file: !35, line: 90, baseType: !135)
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad2SocketParam", file: !35, line: 84, size: 256, elements: !136)
!136 = !{!137, !138, !139, !140, !141}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !135, file: !35, line: 85, baseType: !13, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !135, file: !35, line: 86, baseType: !30, size: 32, offset: 32)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !135, file: !35, line: 87, baseType: !30, size: 32, offset: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "number", scope: !135, file: !35, line: 88, baseType: !30, size: 32, offset: 96)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !135, file: !35, line: 89, baseType: !142, size: 128, offset: 128)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 16)
!145 = !DILocalVariable(name: "i", scope: !131, file: !11, line: 70, type: !30)
!146 = distinct !DIAssignID()
!147 = !DILocation(line: 0, scope: !131)
!148 = !DILocation(line: 69, column: 5, scope: !131)
!149 = !DILocation(line: 72, column: 5, scope: !131)
!150 = !DILocation(line: 73, column: 5, scope: !131)
!151 = !DILocation(line: 74, column: 5, scope: !131)
!152 = !DILocation(line: 76, column: 5, scope: !131)
!153 = !DILocation(line: 77, column: 18, scope: !131, atomGroup: 1, atomRank: 1)
!154 = distinct !DIAssignID()
!155 = !DILocation(line: 78, column: 11, scope: !131)
!156 = !DILocation(line: 78, column: 16, scope: !131, atomGroup: 2, atomRank: 1)
!157 = distinct !DIAssignID()
!158 = !DILocation(line: 79, column: 11, scope: !131)
!159 = !DILocation(line: 79, column: 16, scope: !131, atomGroup: 3, atomRank: 1)
!160 = distinct !DIAssignID()
!161 = !DILocation(line: 80, column: 22, scope: !131, atomGroup: 4, atomRank: 2)
!162 = !DILocation(line: 80, column: 20, scope: !131, atomGroup: 4, atomRank: 1)
!163 = !DILocation(line: 82, column: 5, scope: !131)
!164 = !DILocation(line: 83, column: 16, scope: !131, atomGroup: 5, atomRank: 1)
!165 = distinct !DIAssignID()
!166 = !DILocation(line: 84, column: 18, scope: !131, atomGroup: 6, atomRank: 1)
!167 = distinct !DIAssignID()
!168 = !DILocation(line: 85, column: 16, scope: !131, atomGroup: 7, atomRank: 1)
!169 = distinct !DIAssignID()
!170 = !DILocation(line: 86, column: 22, scope: !131, atomGroup: 8, atomRank: 2)
!171 = !DILocation(line: 86, column: 20, scope: !131, atomGroup: 8, atomRank: 1)
!172 = !DILocation(line: 89, column: 29, scope: !173, atomGroup: 12, atomRank: 1)
!173 = distinct !DILexicalBlock(scope: !174, file: !11, line: 88, column: 29)
!174 = distinct !DILexicalBlock(scope: !131, file: !11, line: 88, column: 5)
!175 = !DILocation(line: 90, column: 32, scope: !173, atomGroup: 13, atomRank: 1)
!176 = !DILocation(line: 89, column: 29, scope: !173, atomGroup: 71, atomRank: 1)
!177 = !DILocation(line: 90, column: 32, scope: !173, atomGroup: 72, atomRank: 1)
!178 = !DILocation(line: 92, column: 1, scope: !131)
!179 = !DILocation(line: 92, column: 1, scope: !131, atomGroup: 16, atomRank: 1)
!180 = !DISubprogram(name: "sceDbcInit", scope: !11, file: !11, line: 7, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DISubroutineType(types: !182)
!182 = !{!30}
!183 = !DISubprogram(name: "scePad2Init", scope: !11, file: !11, line: 8, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!184 = !DISubroutineType(types: !185)
!185 = !{!30, !30}
!186 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 4, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!187 = !DISubroutineType(types: !188)
!188 = !{!189, !189, !30, !13}
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!190 = !DISubprogram(name: "scePad2CreateSocket", scope: !11, file: !11, line: 9, type: !191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DISubroutineType(types: !192)
!192 = !{!30, !193, !189}
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!194 = distinct !DISubprogram(name: "Pad_Stub0", scope: !11, file: !11, line: 95, type: !26, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!195 = !DILocation(line: 96, column: 1, scope: !194, atomGroup: 1, atomRank: 1)
!196 = distinct !DISubprogram(name: "Pad_Stub1", scope: !11, file: !11, line: 99, type: !26, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!197 = !DILocation(line: 100, column: 1, scope: !196, atomGroup: 1, atomRank: 1)
!198 = distinct !DISubprogram(name: "Pad_Stub2", scope: !11, file: !11, line: 103, type: !26, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!199 = !DILocation(line: 104, column: 1, scope: !198, atomGroup: 1, atomRank: 1)
!200 = distinct !DISubprogram(name: "Pad_Stub3", scope: !11, file: !11, line: 107, type: !26, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!201 = !DILocation(line: 108, column: 1, scope: !200, atomGroup: 1, atomRank: 1)
!202 = distinct !DISubprogram(name: "PrivatePad_Release", scope: !11, file: !11, line: 113, type: !26, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !203, keyInstructions: true)
!203 = !{!204, !205}
!204 = !DILocalVariable(name: "i", scope: !202, file: !11, line: 114, type: !20)
!205 = !DILocalVariable(name: "p", scope: !206, file: !11, line: 115, type: !208)
!206 = distinct !DILexicalBlock(scope: !207, file: !11, line: 114, column: 27)
!207 = distinct !DILexicalBlock(scope: !202, file: !11, line: 114, column: 5)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!209 = !DILocation(line: 0, scope: !202)
!210 = !DILocation(line: 0, scope: !206)
!211 = !DILocation(line: 116, column: 33, scope: !206)
!212 = !DILocation(line: 116, column: 27, scope: !206)
!213 = !DILocation(line: 116, column: 27, scope: !206, atomGroup: 5, atomRank: 2)
!214 = !DILocation(line: 116, column: 27, scope: !206, atomGroup: 5, atomRank: 1)
!215 = !DILocation(line: 117, column: 23, scope: !206)
!216 = !DILocation(line: 117, column: 50, scope: !206, atomGroup: 7, atomRank: 1)
!217 = !DILocation(line: 117, column: 21, scope: !206, atomGroup: 6, atomRank: 1)
!218 = !DILocation(line: 118, column: 23, scope: !206)
!219 = !DILocation(line: 118, column: 50, scope: !206, atomGroup: 9, atomRank: 1)
!220 = !DILocation(line: 118, column: 21, scope: !206, atomGroup: 8, atomRank: 1)
!221 = !DILocation(line: 119, column: 78, scope: !206, atomGroup: 15, atomRank: 1)
!222 = !DILocation(line: 119, column: 64, scope: !206, atomGroup: 14, atomRank: 1)
!223 = !DILocation(line: 119, column: 49, scope: !206, atomGroup: 13, atomRank: 1)
!224 = !DILocation(line: 119, column: 37, scope: !206, atomGroup: 12, atomRank: 1)
!225 = !DILocation(line: 119, column: 27, scope: !206, atomGroup: 11, atomRank: 1)
!226 = !DILocation(line: 119, column: 16, scope: !206, atomGroup: 10, atomRank: 1)
!227 = !DILocation(line: 120, column: 38, scope: !206, atomGroup: 17, atomRank: 1)
!228 = !DILocation(line: 120, column: 23, scope: !206, atomGroup: 16, atomRank: 1)
!229 = !DILocation(line: 116, column: 27, scope: !206, atomGroup: 79, atomRank: 2)
!230 = !DILocation(line: 116, column: 27, scope: !206, atomGroup: 79, atomRank: 1)
!231 = !DILocation(line: 117, column: 50, scope: !206, atomGroup: 80, atomRank: 1)
!232 = !DILocation(line: 117, column: 21, scope: !206, atomGroup: 81, atomRank: 1)
!233 = !DILocation(line: 118, column: 50, scope: !206, atomGroup: 82, atomRank: 1)
!234 = !DILocation(line: 118, column: 21, scope: !206, atomGroup: 83, atomRank: 1)
!235 = !DILocation(line: 119, column: 78, scope: !206, atomGroup: 84, atomRank: 1)
!236 = !DILocation(line: 119, column: 64, scope: !206, atomGroup: 85, atomRank: 1)
!237 = !DILocation(line: 119, column: 49, scope: !206, atomGroup: 86, atomRank: 1)
!238 = !DILocation(line: 119, column: 37, scope: !206, atomGroup: 87, atomRank: 1)
!239 = !DILocation(line: 119, column: 27, scope: !206, atomGroup: 88, atomRank: 1)
!240 = !DILocation(line: 119, column: 16, scope: !206, atomGroup: 89, atomRank: 1)
!241 = !DILocation(line: 120, column: 38, scope: !206, atomGroup: 90, atomRank: 1)
!242 = !DILocation(line: 120, column: 23, scope: !206, atomGroup: 91, atomRank: 1)
!243 = !DILocation(line: 122, column: 1, scope: !202, atomGroup: 20, atomRank: 1)
!244 = distinct !DISubprogram(name: "Pad_Update", scope: !11, file: !11, line: 123, type: !26, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !245, keyInstructions: true)
!245 = !{!246, !247, !248, !249, !250, !251}
!246 = !DILocalVariable(name: "i", scope: !244, file: !11, line: 124, type: !30)
!247 = !DILocalVariable(name: "pad", scope: !244, file: !11, line: 125, type: !208)
!248 = !DILocalVariable(name: "btn", scope: !244, file: !11, line: 126, type: !13)
!249 = !DILocalVariable(name: "len", scope: !244, file: !11, line: 127, type: !5)
!250 = !DILocalVariable(name: "inv", scope: !244, file: !11, line: 128, type: !5)
!251 = !DILocalVariable(name: "slot", scope: !252, file: !11, line: 197, type: !257)
!252 = distinct !DILexicalBlock(scope: !253, file: !11, line: 135, column: 33)
!253 = distinct !DILexicalBlock(scope: !254, file: !11, line: 133, column: 30)
!254 = distinct !DILexicalBlock(scope: !255, file: !11, line: 133, column: 13)
!255 = distinct !DILexicalBlock(scope: !256, file: !11, line: 131, column: 36)
!256 = distinct !DILexicalBlock(scope: !244, file: !11, line: 131, column: 5)
!257 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !20)
!258 = !DILocation(line: 0, scope: !244)
!259 = !DILocation(line: 131, column: 5, scope: !244, atomGroup: 97, atomRank: 1)
!260 = !DILocation(line: 132, column: 43, scope: !255)
!261 = !DILocation(line: 132, column: 22, scope: !255, atomGroup: 5, atomRank: 2)
!262 = !DILocation(line: 132, column: 14, scope: !255)
!263 = !DILocation(line: 132, column: 20, scope: !255, atomGroup: 5, atomRank: 1)
!264 = !DILocation(line: 133, column: 24, scope: !254, atomGroup: 6, atomRank: 2)
!265 = !DILocation(line: 133, column: 24, scope: !254, atomGroup: 6, atomRank: 1)
!266 = !DILocation(line: 134, column: 18, scope: !253)
!267 = !DILocation(line: 134, column: 25, scope: !253, atomGroup: 7, atomRank: 1)
!268 = !DILocation(line: 135, column: 26, scope: !253)
!269 = !DILocation(line: 135, column: 26, scope: !253, atomGroup: 8, atomRank: 2)
!270 = !DILocation(line: 135, column: 13, scope: !253, atomGroup: 8, atomRank: 1)
!271 = !DILocalVariable(name: "pad", arg: 1, scope: !272, file: !11, line: 266, type: !30)
!272 = distinct !DISubprogram(name: "Pad_GetVibProfile", scope: !11, file: !11, line: 266, type: !184, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !273, keyInstructions: true)
!273 = !{!271, !274}
!274 = !DILocalVariable(name: "p", scope: !272, file: !11, line: 267, type: !208)
!275 = !DILocation(line: 0, scope: !272, inlinedAt: !276)
!276 = distinct !DILocation(line: 137, column: 17, scope: !252)
!277 = !DILocation(line: 267, column: 31, scope: !272, inlinedAt: !276, atomGroup: 1, atomRank: 3)
!278 = !DILocation(line: 267, column: 30, scope: !272, inlinedAt: !276, atomGroup: 1, atomRank: 2)
!279 = !DILocation(line: 269, column: 32, scope: !272, inlinedAt: !276)
!280 = !DILocation(line: 269, column: 43, scope: !272, inlinedAt: !276)
!281 = !DILocation(line: 269, column: 40, scope: !272, inlinedAt: !276)
!282 = !DILocation(line: 269, column: 12, scope: !272, inlinedAt: !276, atomGroup: 3, atomRank: 2)
!283 = !DILocation(line: 137, column: 17, scope: !252)
!284 = !DILocation(line: 140, column: 65, scope: !252)
!285 = !DILocation(line: 140, column: 78, scope: !252)
!286 = !DILocation(line: 140, column: 73, scope: !252)
!287 = !DILocation(line: 140, column: 36, scope: !252, atomGroup: 9, atomRank: 2)
!288 = !DILocation(line: 140, column: 22, scope: !252)
!289 = !DILocation(line: 140, column: 34, scope: !252, atomGroup: 9, atomRank: 1)
!290 = !DILocation(line: 141, column: 38, scope: !291, atomGroup: 10, atomRank: 2)
!291 = distinct !DILexicalBlock(scope: !252, file: !11, line: 141, column: 21)
!292 = !DILocation(line: 141, column: 38, scope: !291, atomGroup: 10, atomRank: 1)
!293 = !DILocation(line: 142, column: 31, scope: !294)
!294 = distinct !DILexicalBlock(scope: !291, file: !11, line: 141, column: 44)
!295 = !DILocation(line: 142, column: 31, scope: !294, atomGroup: 11, atomRank: 2)
!296 = !DILocation(line: 142, column: 31, scope: !294, atomGroup: 11, atomRank: 1)
!297 = !DILocation(line: 143, column: 17, scope: !294)
!298 = !DILocation(line: 146, column: 50, scope: !252)
!299 = !DILocation(line: 146, column: 63, scope: !252)
!300 = !DILocation(line: 146, column: 58, scope: !252)
!301 = !DILocation(line: 146, column: 33, scope: !252, atomGroup: 13, atomRank: 2)
!302 = !DILocation(line: 146, column: 22, scope: !252)
!303 = !DILocation(line: 146, column: 31, scope: !252, atomGroup: 13, atomRank: 1)
!304 = !DILocation(line: 147, column: 25, scope: !252)
!305 = !DILocation(line: 147, column: 60, scope: !252, atomGroup: 14, atomRank: 2)
!306 = !DILocation(line: 148, column: 50, scope: !252)
!307 = !DILocalVariable(name: "raw", arg: 1, scope: !308, file: !11, line: 336, type: !40)
!308 = distinct !DISubprogram(name: "Pad_StickToFloat", scope: !11, file: !11, line: 336, type: !309, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !311, keyInstructions: true)
!309 = !DISubroutineType(types: !310)
!310 = !{!5, !40, !30}
!311 = !{!307, !312, !313}
!312 = !DILocalVariable(name: "deadzone", arg: 2, scope: !308, file: !11, line: 336, type: !30)
!313 = !DILocalVariable(name: "value", scope: !308, file: !11, line: 337, type: !5)
!314 = !DILocation(line: 0, scope: !308, inlinedAt: !315)
!315 = distinct !DILocation(line: 148, column: 33, scope: !252)
!316 = !DILocation(line: 337, column: 17, scope: !308, inlinedAt: !315)
!317 = !DILocation(line: 337, column: 26, scope: !308, inlinedAt: !315, atomGroup: 1, atomRank: 2)
!318 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !315, atomGroup: 2, atomRank: 2)
!319 = distinct !DILexicalBlock(scope: !308, file: !11, line: 339, column: 9)
!320 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !315, atomGroup: 2, atomRank: 1)
!321 = !DILocation(line: 340, column: 15, scope: !322, inlinedAt: !315, atomGroup: 3, atomRank: 2)
!322 = distinct !DILexicalBlock(scope: !319, file: !11, line: 339, column: 25)
!323 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !315, atomGroup: 4, atomRank: 2)
!324 = distinct !DILexicalBlock(scope: !322, file: !11, line: 341, column: 13)
!325 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !315, atomGroup: 4, atomRank: 1)
!326 = !DILocation(line: 343, column: 9, scope: !327, inlinedAt: !315)
!327 = distinct !DILexicalBlock(scope: !324, file: !11, line: 341, column: 29)
!328 = !DILocation(line: 345, column: 15, scope: !329, inlinedAt: !315, atomGroup: 6, atomRank: 2)
!329 = distinct !DILexicalBlock(scope: !319, file: !11, line: 344, column: 12)
!330 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !315, atomGroup: 7, atomRank: 2)
!331 = distinct !DILexicalBlock(scope: !329, file: !11, line: 346, column: 13)
!332 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !315, atomGroup: 7, atomRank: 1)
!333 = !DILocation(line: 348, column: 9, scope: !334, inlinedAt: !315)
!334 = distinct !DILexicalBlock(scope: !331, file: !11, line: 346, column: 29)
!335 = !DILocation(line: 0, scope: !319, inlinedAt: !315)
!336 = !DILocation(line: 350, column: 18, scope: !308, inlinedAt: !315, atomGroup: 10, atomRank: 2)
!337 = !DILocation(line: 148, column: 22, scope: !252)
!338 = !DILocation(line: 148, column: 31, scope: !252, atomGroup: 15, atomRank: 1)
!339 = !DILocation(line: 149, column: 50, scope: !252)
!340 = !DILocation(line: 0, scope: !308, inlinedAt: !341)
!341 = distinct !DILocation(line: 149, column: 33, scope: !252)
!342 = !DILocation(line: 337, column: 17, scope: !308, inlinedAt: !341)
!343 = !DILocation(line: 337, column: 26, scope: !308, inlinedAt: !341, atomGroup: 1, atomRank: 2)
!344 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !341, atomGroup: 2, atomRank: 2)
!345 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !341, atomGroup: 2, atomRank: 1)
!346 = !DILocation(line: 340, column: 15, scope: !322, inlinedAt: !341, atomGroup: 3, atomRank: 2)
!347 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !341, atomGroup: 4, atomRank: 2)
!348 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !341, atomGroup: 4, atomRank: 1)
!349 = !DILocation(line: 343, column: 9, scope: !327, inlinedAt: !341)
!350 = !DILocation(line: 345, column: 15, scope: !329, inlinedAt: !341, atomGroup: 6, atomRank: 2)
!351 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !341, atomGroup: 7, atomRank: 2)
!352 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !341, atomGroup: 7, atomRank: 1)
!353 = !DILocation(line: 348, column: 9, scope: !334, inlinedAt: !341)
!354 = !DILocation(line: 0, scope: !319, inlinedAt: !341)
!355 = !DILocation(line: 350, column: 18, scope: !308, inlinedAt: !341, atomGroup: 10, atomRank: 2)
!356 = !DILocation(line: 149, column: 17, scope: !252)
!357 = !DILocation(line: 149, column: 31, scope: !252, atomGroup: 16, atomRank: 1)
!358 = !DILocation(line: 150, column: 49, scope: !252)
!359 = !DILocation(line: 0, scope: !308, inlinedAt: !360)
!360 = distinct !DILocation(line: 150, column: 32, scope: !252)
!361 = !DILocation(line: 337, column: 17, scope: !308, inlinedAt: !360)
!362 = !DILocation(line: 337, column: 26, scope: !308, inlinedAt: !360, atomGroup: 1, atomRank: 2)
!363 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !360, atomGroup: 2, atomRank: 2)
!364 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !360, atomGroup: 2, atomRank: 1)
!365 = !DILocation(line: 340, column: 15, scope: !322, inlinedAt: !360, atomGroup: 3, atomRank: 2)
!366 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !360, atomGroup: 4, atomRank: 2)
!367 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !360, atomGroup: 4, atomRank: 1)
!368 = !DILocation(line: 343, column: 9, scope: !327, inlinedAt: !360)
!369 = !DILocation(line: 345, column: 15, scope: !329, inlinedAt: !360, atomGroup: 6, atomRank: 2)
!370 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !360, atomGroup: 7, atomRank: 2)
!371 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !360, atomGroup: 7, atomRank: 1)
!372 = !DILocation(line: 348, column: 9, scope: !334, inlinedAt: !360)
!373 = !DILocation(line: 0, scope: !319, inlinedAt: !360)
!374 = !DILocation(line: 350, column: 18, scope: !308, inlinedAt: !360, atomGroup: 10, atomRank: 2)
!375 = !DILocation(line: 150, column: 22, scope: !252)
!376 = !DILocation(line: 150, column: 30, scope: !252, atomGroup: 17, atomRank: 1)
!377 = !DILocation(line: 151, column: 49, scope: !252)
!378 = !DILocation(line: 0, scope: !308, inlinedAt: !379)
!379 = distinct !DILocation(line: 151, column: 32, scope: !252)
!380 = !DILocation(line: 337, column: 17, scope: !308, inlinedAt: !379)
!381 = !DILocation(line: 337, column: 26, scope: !308, inlinedAt: !379, atomGroup: 1, atomRank: 2)
!382 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !379, atomGroup: 2, atomRank: 2)
!383 = !DILocation(line: 339, column: 16, scope: !319, inlinedAt: !379, atomGroup: 2, atomRank: 1)
!384 = !DILocation(line: 340, column: 15, scope: !322, inlinedAt: !379, atomGroup: 3, atomRank: 2)
!385 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !379, atomGroup: 4, atomRank: 2)
!386 = !DILocation(line: 341, column: 19, scope: !324, inlinedAt: !379, atomGroup: 4, atomRank: 1)
!387 = !DILocation(line: 343, column: 9, scope: !327, inlinedAt: !379)
!388 = !DILocation(line: 345, column: 15, scope: !329, inlinedAt: !379, atomGroup: 6, atomRank: 2)
!389 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !379, atomGroup: 7, atomRank: 2)
!390 = !DILocation(line: 346, column: 20, scope: !331, inlinedAt: !379, atomGroup: 7, atomRank: 1)
!391 = !DILocation(line: 348, column: 9, scope: !334, inlinedAt: !379)
!392 = !DILocation(line: 0, scope: !319, inlinedAt: !379)
!393 = !DILocation(line: 350, column: 18, scope: !308, inlinedAt: !379, atomGroup: 10, atomRank: 2)
!394 = !DILocation(line: 151, column: 17, scope: !252)
!395 = !DILocation(line: 151, column: 30, scope: !252, atomGroup: 18, atomRank: 1)
!396 = !DILocation(line: 153, column: 37, scope: !252)
!397 = !DILocation(line: 153, column: 69, scope: !252)
!398 = !DILocation(line: 153, column: 53, scope: !252, atomGroup: 19, atomRank: 2)
!399 = !DILocation(line: 154, column: 35, scope: !400, atomGroup: 20, atomRank: 2)
!400 = distinct !DILexicalBlock(scope: !252, file: !11, line: 154, column: 21)
!401 = !DILocation(line: 154, column: 35, scope: !400, atomGroup: 20, atomRank: 1)
!402 = !DILocation(line: 155, column: 43, scope: !403)
!403 = distinct !DILexicalBlock(scope: !400, file: !11, line: 154, column: 42)
!404 = !DILocation(line: 155, column: 41, scope: !403, atomGroup: 21, atomRank: 2)
!405 = !DILocation(line: 156, column: 35, scope: !403)
!406 = !DILocation(line: 156, column: 35, scope: !403, atomGroup: 22, atomRank: 2)
!407 = !DILocation(line: 156, column: 35, scope: !403, atomGroup: 22, atomRank: 1)
!408 = !DILocation(line: 157, column: 35, scope: !403)
!409 = !DILocation(line: 157, column: 35, scope: !403, atomGroup: 23, atomRank: 2)
!410 = !DILocation(line: 157, column: 35, scope: !403, atomGroup: 23, atomRank: 1)
!411 = !DILocation(line: 159, column: 23, scope: !252)
!412 = !DILocation(line: 159, column: 53, scope: !252)
!413 = !DILocation(line: 158, column: 17, scope: !403)
!414 = !DILocation(line: 159, column: 36, scope: !252)
!415 = !DILocation(line: 159, column: 66, scope: !252)
!416 = !DILocation(line: 159, column: 51, scope: !252, atomGroup: 24, atomRank: 2)
!417 = !DILocation(line: 160, column: 35, scope: !418, atomGroup: 25, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !252, file: !11, line: 160, column: 21)
!419 = !DILocation(line: 160, column: 35, scope: !418, atomGroup: 25, atomRank: 1)
!420 = !DILocation(line: 161, column: 43, scope: !421)
!421 = distinct !DILexicalBlock(scope: !418, file: !11, line: 160, column: 42)
!422 = !DILocation(line: 161, column: 41, scope: !421, atomGroup: 26, atomRank: 2)
!423 = !DILocation(line: 162, column: 34, scope: !421)
!424 = !DILocation(line: 162, column: 34, scope: !421, atomGroup: 27, atomRank: 2)
!425 = !DILocation(line: 162, column: 34, scope: !421, atomGroup: 27, atomRank: 1)
!426 = !DILocation(line: 163, column: 34, scope: !421)
!427 = !DILocation(line: 163, column: 34, scope: !421, atomGroup: 28, atomRank: 2)
!428 = !DILocation(line: 163, column: 34, scope: !421, atomGroup: 28, atomRank: 1)
!429 = !DILocation(line: 164, column: 17, scope: !421)
!430 = !DILocation(line: 166, column: 69, scope: !431)
!431 = distinct !DILexicalBlock(scope: !252, file: !11, line: 166, column: 21)
!432 = !DILocation(line: 166, column: 37, scope: !431)
!433 = !DILocation(line: 166, column: 21, scope: !431)
!434 = !DILocation(line: 166, column: 53, scope: !431)
!435 = !DILocation(line: 166, column: 51, scope: !431, atomGroup: 29, atomRank: 2)
!436 = !DILocation(line: 166, column: 51, scope: !431, atomGroup: 29, atomRank: 1)
!437 = !DILocation(line: 167, column: 39, scope: !438, atomGroup: 30, atomRank: 2)
!438 = distinct !DILexicalBlock(scope: !439, file: !11, line: 167, column: 25)
!439 = distinct !DILexicalBlock(scope: !431, file: !11, line: 166, column: 84)
!440 = !DILocation(line: 167, column: 39, scope: !438, atomGroup: 30, atomRank: 1)
!441 = !DILocation(line: 170, column: 38, scope: !442, atomGroup: 32, atomRank: 2)
!442 = distinct !DILexicalBlock(scope: !439, file: !11, line: 170, column: 25)
!443 = !DILocation(line: 170, column: 38, scope: !442, atomGroup: 32, atomRank: 1)
!444 = !DILocation(line: 171, column: 29, scope: !445, atomGroup: 33, atomRank: 2)
!445 = distinct !DILexicalBlock(scope: !442, file: !11, line: 170, column: 58)
!446 = !DILocation(line: 172, column: 21, scope: !445)
!447 = !DILocation(line: 174, column: 39, scope: !448, atomGroup: 34, atomRank: 2)
!448 = distinct !DILexicalBlock(scope: !449, file: !11, line: 174, column: 25)
!449 = distinct !DILexicalBlock(scope: !431, file: !11, line: 173, column: 24)
!450 = !DILocation(line: 174, column: 39, scope: !448, atomGroup: 34, atomRank: 1)
!451 = !DILocation(line: 177, column: 38, scope: !452, atomGroup: 36, atomRank: 2)
!452 = distinct !DILexicalBlock(scope: !449, file: !11, line: 177, column: 25)
!453 = !DILocation(line: 177, column: 38, scope: !452, atomGroup: 36, atomRank: 1)
!454 = !DILocation(line: 178, column: 29, scope: !455, atomGroup: 37, atomRank: 2)
!455 = distinct !DILexicalBlock(scope: !452, file: !11, line: 177, column: 58)
!456 = !DILocation(line: 179, column: 21, scope: !455)
!457 = !DILocation(line: 0, scope: !431)
!458 = !DILocation(line: 181, column: 37, scope: !459)
!459 = distinct !DILexicalBlock(scope: !252, file: !11, line: 181, column: 21)
!460 = !DILocation(line: 181, column: 21, scope: !459)
!461 = !DILocation(line: 181, column: 70, scope: !459)
!462 = !DILocation(line: 181, column: 54, scope: !459)
!463 = !DILocation(line: 181, column: 52, scope: !459, atomGroup: 38, atomRank: 2)
!464 = !DILocation(line: 181, column: 52, scope: !459, atomGroup: 38, atomRank: 1)
!465 = !DILocation(line: 182, column: 39, scope: !466, atomGroup: 39, atomRank: 2)
!466 = distinct !DILexicalBlock(scope: !467, file: !11, line: 182, column: 25)
!467 = distinct !DILexicalBlock(scope: !459, file: !11, line: 181, column: 86)
!468 = !DILocation(line: 182, column: 39, scope: !466, atomGroup: 39, atomRank: 1)
!469 = !DILocation(line: 185, column: 39, scope: !470, atomGroup: 41, atomRank: 2)
!470 = distinct !DILexicalBlock(scope: !467, file: !11, line: 185, column: 25)
!471 = !DILocation(line: 185, column: 39, scope: !470, atomGroup: 41, atomRank: 1)
!472 = !DILocation(line: 186, column: 29, scope: !473, atomGroup: 42, atomRank: 2)
!473 = distinct !DILexicalBlock(scope: !470, file: !11, line: 185, column: 59)
!474 = !DILocation(line: 187, column: 21, scope: !473)
!475 = !DILocation(line: 189, column: 39, scope: !476, atomGroup: 43, atomRank: 2)
!476 = distinct !DILexicalBlock(scope: !477, file: !11, line: 189, column: 25)
!477 = distinct !DILexicalBlock(scope: !459, file: !11, line: 188, column: 24)
!478 = !DILocation(line: 189, column: 39, scope: !476, atomGroup: 43, atomRank: 1)
!479 = !DILocation(line: 192, column: 39, scope: !480, atomGroup: 45, atomRank: 2)
!480 = distinct !DILexicalBlock(scope: !477, file: !11, line: 192, column: 25)
!481 = !DILocation(line: 192, column: 39, scope: !480, atomGroup: 45, atomRank: 1)
!482 = !DILocation(line: 193, column: 29, scope: !483, atomGroup: 46, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !480, file: !11, line: 192, column: 59)
!484 = !DILocation(line: 194, column: 21, scope: !483)
!485 = !DILocation(line: 0, scope: !459)
!486 = !DILocation(line: 197, column: 37, scope: !252)
!487 = !DILocation(line: 197, column: 49, scope: !252, atomGroup: 48, atomRank: 1)
!488 = !DILocation(line: 0, scope: !252)
!489 = !DILocation(line: 198, column: 17, scope: !252)
!490 = !DILocation(line: 198, column: 38, scope: !252)
!491 = !DILocation(line: 198, column: 38, scope: !252, atomGroup: 50, atomRank: 2)
!492 = !DILocation(line: 198, column: 38, scope: !252, atomGroup: 50, atomRank: 1)
!493 = !DILocation(line: 199, column: 21, scope: !252, atomGroup: 51, atomRank: 2)
!494 = !DILocation(line: 200, column: 21, scope: !495)
!495 = distinct !DILexicalBlock(scope: !252, file: !11, line: 200, column: 21)
!496 = !DILocation(line: 200, column: 21, scope: !495, atomGroup: 52, atomRank: 2)
!497 = !DILocation(line: 200, column: 21, scope: !495, atomGroup: 52, atomRank: 1)
!498 = !DILocation(line: 201, column: 65, scope: !499, atomGroup: 53, atomRank: 3)
!499 = distinct !DILexicalBlock(scope: !495, file: !11, line: 200, column: 37)
!500 = !DILocation(line: 201, column: 65, scope: !499, atomGroup: 53, atomRank: 2)
!501 = !DILocation(line: 201, column: 35, scope: !499, atomGroup: 53, atomRank: 1)
!502 = !DILocation(line: 202, column: 33, scope: !499, atomGroup: 54, atomRank: 1)
!503 = !DILocation(line: 203, column: 17, scope: !499)
!504 = !DILocation(line: 204, column: 21, scope: !505)
!505 = distinct !DILexicalBlock(scope: !252, file: !11, line: 204, column: 21)
!506 = !DILocation(line: 204, column: 21, scope: !505, atomGroup: 55, atomRank: 2)
!507 = !DILocation(line: 204, column: 21, scope: !505, atomGroup: 55, atomRank: 1)
!508 = !DILocation(line: 205, column: 65, scope: !509, atomGroup: 56, atomRank: 3)
!509 = distinct !DILexicalBlock(scope: !505, file: !11, line: 204, column: 37)
!510 = !DILocation(line: 205, column: 65, scope: !509, atomGroup: 56, atomRank: 2)
!511 = !DILocation(line: 205, column: 35, scope: !509, atomGroup: 56, atomRank: 1)
!512 = !DILocation(line: 206, column: 33, scope: !509, atomGroup: 57, atomRank: 1)
!513 = !DILocation(line: 207, column: 17, scope: !509)
!514 = !DILocation(line: 208, column: 22, scope: !252)
!515 = !DILocation(line: 208, column: 27, scope: !252, atomGroup: 58, atomRank: 1)
!516 = !DILocation(line: 209, column: 44, scope: !252)
!517 = !DILocation(line: 209, column: 38, scope: !252)
!518 = !DILocation(line: 209, column: 36, scope: !252, atomGroup: 59, atomRank: 2)
!519 = !DILocation(line: 209, column: 22, scope: !252)
!520 = !DILocation(line: 209, column: 30, scope: !252, atomGroup: 59, atomRank: 1)
!521 = !DILocation(line: 210, column: 27, scope: !252, atomGroup: 60, atomRank: 1)
!522 = !DILocation(line: 211, column: 71, scope: !252)
!523 = !DILocation(line: 211, column: 65, scope: !252)
!524 = !DILocation(line: 211, column: 90, scope: !252)
!525 = !DILocation(line: 211, column: 84, scope: !252)
!526 = !DILocation(line: 212, column: 51, scope: !252)
!527 = !DILocation(line: 212, column: 69, scope: !252)
!528 = !DILocation(line: 211, column: 31, scope: !252, atomGroup: 61, atomRank: 2)
!529 = !DILocation(line: 211, column: 22, scope: !252)
!530 = !DILocation(line: 211, column: 29, scope: !252, atomGroup: 61, atomRank: 1)
!531 = !DILocalVariable(name: "pad", arg: 1, scope: !532, file: !11, line: 324, type: !30)
!532 = distinct !DISubprogram(name: "Pad_IsDigitalOnly", scope: !11, file: !11, line: 324, type: !184, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !533, keyInstructions: true)
!533 = !{!531, !534}
!534 = !DILocalVariable(name: "p", scope: !532, file: !11, line: 325, type: !208)
!535 = !DILocation(line: 0, scope: !532, inlinedAt: !536)
!536 = distinct !DILocation(line: 214, column: 21, scope: !537)
!537 = distinct !DILexicalBlock(scope: !252, file: !11, line: 214, column: 21)
!538 = !DILocation(line: 325, column: 31, scope: !532, inlinedAt: !536, atomGroup: 1, atomRank: 3)
!539 = !DILocation(line: 325, column: 30, scope: !532, inlinedAt: !536, atomGroup: 1, atomRank: 2)
!540 = !DILocation(line: 327, column: 15, scope: !532, inlinedAt: !536)
!541 = !DILocation(line: 327, column: 12, scope: !532, inlinedAt: !536)
!542 = !DILocation(line: 327, column: 26, scope: !532, inlinedAt: !536, atomGroup: 3, atomRank: 2)
!543 = !DILocation(line: 327, column: 34, scope: !532, inlinedAt: !536, atomGroup: 3, atomRank: 1)
!544 = !DILocation(line: 327, column: 37, scope: !532, inlinedAt: !536)
!545 = !DILocation(line: 327, column: 51, scope: !532, inlinedAt: !536, atomGroup: 4, atomRank: 2)
!546 = !DILocation(line: 327, column: 59, scope: !532, inlinedAt: !536, atomGroup: 4, atomRank: 1)
!547 = !DILocation(line: 327, column: 62, scope: !532, inlinedAt: !536)
!548 = !DILocation(line: 327, column: 76, scope: !532, inlinedAt: !536, atomGroup: 5, atomRank: 2)
!549 = !DILocation(line: 327, column: 81, scope: !532, inlinedAt: !536, atomGroup: 5, atomRank: 1)
!550 = !DILocation(line: 327, column: 84, scope: !532, inlinedAt: !536)
!551 = !DILocation(line: 327, column: 98, scope: !532, inlinedAt: !536)
!552 = !DILocation(line: 214, column: 21, scope: !537, atomGroup: 62, atomRank: 1)
!553 = !DILocalVariable(name: "pad", arg: 1, scope: !554, file: !11, line: 292, type: !30)
!554 = distinct !DISubprogram(name: "Pad_Reset", scope: !11, file: !11, line: 292, type: !555, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !557, keyInstructions: true)
!555 = !DISubroutineType(types: !556)
!556 = !{null, !30}
!557 = !{!553, !558}
!558 = !DILocalVariable(name: "p", scope: !554, file: !11, line: 293, type: !208)
!559 = !DILocation(line: 0, scope: !554, inlinedAt: !560)
!560 = distinct !DILocation(line: 215, column: 21, scope: !561)
!561 = distinct !DILexicalBlock(scope: !537, file: !11, line: 214, column: 43)
!562 = !DILocation(line: 295, column: 15, scope: !554, inlinedAt: !560)
!563 = !DILocation(line: 295, column: 22, scope: !554, inlinedAt: !560, atomGroup: 2, atomRank: 1)
!564 = !DILocation(line: 296, column: 15, scope: !554, inlinedAt: !560)
!565 = !DILocation(line: 296, column: 24, scope: !554, inlinedAt: !560, atomGroup: 3, atomRank: 1)
!566 = !DILocation(line: 297, column: 15, scope: !554, inlinedAt: !560)
!567 = !DILocation(line: 297, column: 27, scope: !554, inlinedAt: !560, atomGroup: 4, atomRank: 1)
!568 = !DILocation(line: 298, column: 15, scope: !554, inlinedAt: !560)
!569 = !DILocation(line: 298, column: 26, scope: !554, inlinedAt: !560, atomGroup: 5, atomRank: 1)
!570 = !DILocation(line: 299, column: 15, scope: !554, inlinedAt: !560)
!571 = !DILocation(line: 299, column: 31, scope: !554, inlinedAt: !560, atomGroup: 6, atomRank: 1)
!572 = !DILocation(line: 300, column: 15, scope: !554, inlinedAt: !560)
!573 = !DILocation(line: 300, column: 30, scope: !554, inlinedAt: !560, atomGroup: 7, atomRank: 1)
!574 = !DILocation(line: 301, column: 15, scope: !554, inlinedAt: !560)
!575 = !DILocation(line: 301, column: 12, scope: !554, inlinedAt: !560)
!576 = !DILocation(line: 301, column: 5, scope: !554, inlinedAt: !560)
!577 = !DILocation(line: 302, column: 16, scope: !554, inlinedAt: !560, atomGroup: 8, atomRank: 1)
!578 = !DILocation(line: 303, column: 5, scope: !554, inlinedAt: !560)
!579 = !DILocation(line: 303, column: 16, scope: !554, inlinedAt: !560, atomGroup: 9, atomRank: 1)
!580 = !DILocation(line: 304, column: 5, scope: !554, inlinedAt: !560)
!581 = !DILocation(line: 304, column: 16, scope: !554, inlinedAt: !560, atomGroup: 10, atomRank: 1)
!582 = !DILocation(line: 305, column: 5, scope: !554, inlinedAt: !560)
!583 = !DILocation(line: 305, column: 16, scope: !554, inlinedAt: !560, atomGroup: 11, atomRank: 1)
!584 = !DILocation(line: 306, column: 5, scope: !554, inlinedAt: !560)
!585 = !DILocation(line: 306, column: 16, scope: !554, inlinedAt: !560, atomGroup: 12, atomRank: 1)
!586 = !DILocation(line: 307, column: 5, scope: !554, inlinedAt: !560)
!587 = !DILocation(line: 307, column: 16, scope: !554, inlinedAt: !560, atomGroup: 13, atomRank: 1)
!588 = !DILocation(line: 308, column: 8, scope: !554, inlinedAt: !560)
!589 = !DILocation(line: 308, column: 16, scope: !554, inlinedAt: !560, atomGroup: 14, atomRank: 1)
!590 = !DILocation(line: 309, column: 5, scope: !554, inlinedAt: !560)
!591 = !DILocation(line: 309, column: 16, scope: !554, inlinedAt: !560, atomGroup: 15, atomRank: 1)
!592 = !DILocation(line: 310, column: 8, scope: !554, inlinedAt: !560)
!593 = !DILocation(line: 310, column: 17, scope: !554, inlinedAt: !560, atomGroup: 16, atomRank: 1)
!594 = !DILocation(line: 311, column: 5, scope: !554, inlinedAt: !560)
!595 = !DILocation(line: 311, column: 17, scope: !554, inlinedAt: !560, atomGroup: 17, atomRank: 1)
!596 = !DILocation(line: 312, column: 8, scope: !554, inlinedAt: !560)
!597 = !DILocation(line: 312, column: 15, scope: !554, inlinedAt: !560, atomGroup: 18, atomRank: 1)
!598 = !DILocation(line: 313, column: 8, scope: !554, inlinedAt: !560)
!599 = !DILocation(line: 313, column: 15, scope: !554, inlinedAt: !560, atomGroup: 19, atomRank: 1)
!600 = !DILocation(line: 314, column: 8, scope: !554, inlinedAt: !560)
!601 = !DILocation(line: 314, column: 13, scope: !554, inlinedAt: !560, atomGroup: 20, atomRank: 1)
!602 = !DILocation(line: 315, column: 8, scope: !554, inlinedAt: !560)
!603 = !DILocation(line: 315, column: 13, scope: !554, inlinedAt: !560, atomGroup: 21, atomRank: 1)
!604 = !DILocation(line: 316, column: 8, scope: !554, inlinedAt: !560)
!605 = !DILocation(line: 316, column: 16, scope: !554, inlinedAt: !560, atomGroup: 22, atomRank: 1)
!606 = !DILocation(line: 317, column: 8, scope: !554, inlinedAt: !560)
!607 = !DILocation(line: 317, column: 15, scope: !554, inlinedAt: !560, atomGroup: 23, atomRank: 1)
!608 = !DILocation(line: 318, column: 8, scope: !554, inlinedAt: !560)
!609 = !DILocation(line: 318, column: 20, scope: !554, inlinedAt: !560, atomGroup: 24, atomRank: 1)
!610 = !DILocation(line: 319, column: 8, scope: !554, inlinedAt: !560)
!611 = !DILocation(line: 319, column: 19, scope: !554, inlinedAt: !560, atomGroup: 25, atomRank: 1)
!612 = !DILocation(line: 216, column: 17, scope: !561)
!613 = !DILocation(line: 217, column: 17, scope: !252)
!614 = !DILocation(line: 221, column: 18, scope: !615)
!615 = distinct !DILexicalBlock(scope: !254, file: !11, line: 220, column: 16)
!616 = !DILocation(line: 221, column: 24, scope: !615, atomGroup: 64, atomRank: 1)
!617 = !DILocation(line: 0, scope: !554, inlinedAt: !618)
!618 = distinct !DILocation(line: 222, column: 13, scope: !615)
!619 = !DILocation(line: 293, column: 31, scope: !554, inlinedAt: !618, atomGroup: 1, atomRank: 3)
!620 = !DILocation(line: 293, column: 30, scope: !554, inlinedAt: !618, atomGroup: 1, atomRank: 2)
!621 = !DILocation(line: 295, column: 15, scope: !554, inlinedAt: !618)
!622 = !DILocation(line: 295, column: 22, scope: !554, inlinedAt: !618, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 296, column: 15, scope: !554, inlinedAt: !618)
!624 = !DILocation(line: 296, column: 24, scope: !554, inlinedAt: !618, atomGroup: 3, atomRank: 1)
!625 = !DILocation(line: 297, column: 15, scope: !554, inlinedAt: !618)
!626 = !DILocation(line: 297, column: 27, scope: !554, inlinedAt: !618, atomGroup: 4, atomRank: 1)
!627 = !DILocation(line: 298, column: 15, scope: !554, inlinedAt: !618)
!628 = !DILocation(line: 298, column: 26, scope: !554, inlinedAt: !618, atomGroup: 5, atomRank: 1)
!629 = !DILocation(line: 299, column: 15, scope: !554, inlinedAt: !618)
!630 = !DILocation(line: 299, column: 31, scope: !554, inlinedAt: !618, atomGroup: 6, atomRank: 1)
!631 = !DILocation(line: 300, column: 15, scope: !554, inlinedAt: !618)
!632 = !DILocation(line: 300, column: 30, scope: !554, inlinedAt: !618, atomGroup: 7, atomRank: 1)
!633 = !DILocation(line: 301, column: 15, scope: !554, inlinedAt: !618)
!634 = !DILocation(line: 301, column: 12, scope: !554, inlinedAt: !618)
!635 = !DILocation(line: 301, column: 5, scope: !554, inlinedAt: !618)
!636 = !DILocation(line: 302, column: 16, scope: !554, inlinedAt: !618, atomGroup: 8, atomRank: 1)
!637 = !DILocation(line: 303, column: 5, scope: !554, inlinedAt: !618)
!638 = !DILocation(line: 303, column: 16, scope: !554, inlinedAt: !618, atomGroup: 9, atomRank: 1)
!639 = !DILocation(line: 304, column: 5, scope: !554, inlinedAt: !618)
!640 = !DILocation(line: 304, column: 16, scope: !554, inlinedAt: !618, atomGroup: 10, atomRank: 1)
!641 = !DILocation(line: 305, column: 5, scope: !554, inlinedAt: !618)
!642 = !DILocation(line: 305, column: 16, scope: !554, inlinedAt: !618, atomGroup: 11, atomRank: 1)
!643 = !DILocation(line: 306, column: 5, scope: !554, inlinedAt: !618)
!644 = !DILocation(line: 306, column: 16, scope: !554, inlinedAt: !618, atomGroup: 12, atomRank: 1)
!645 = !DILocation(line: 307, column: 5, scope: !554, inlinedAt: !618)
!646 = !DILocation(line: 307, column: 16, scope: !554, inlinedAt: !618, atomGroup: 13, atomRank: 1)
!647 = !DILocation(line: 308, column: 8, scope: !554, inlinedAt: !618)
!648 = !DILocation(line: 308, column: 16, scope: !554, inlinedAt: !618, atomGroup: 14, atomRank: 1)
!649 = !DILocation(line: 309, column: 5, scope: !554, inlinedAt: !618)
!650 = !DILocation(line: 309, column: 16, scope: !554, inlinedAt: !618, atomGroup: 15, atomRank: 1)
!651 = !DILocation(line: 310, column: 8, scope: !554, inlinedAt: !618)
!652 = !DILocation(line: 310, column: 17, scope: !554, inlinedAt: !618, atomGroup: 16, atomRank: 1)
!653 = !DILocation(line: 311, column: 5, scope: !554, inlinedAt: !618)
!654 = !DILocation(line: 311, column: 17, scope: !554, inlinedAt: !618, atomGroup: 17, atomRank: 1)
!655 = !DILocation(line: 312, column: 8, scope: !554, inlinedAt: !618)
!656 = !DILocation(line: 312, column: 15, scope: !554, inlinedAt: !618, atomGroup: 18, atomRank: 1)
!657 = !DILocation(line: 313, column: 8, scope: !554, inlinedAt: !618)
!658 = !DILocation(line: 313, column: 15, scope: !554, inlinedAt: !618, atomGroup: 19, atomRank: 1)
!659 = !DILocation(line: 314, column: 8, scope: !554, inlinedAt: !618)
!660 = !DILocation(line: 314, column: 13, scope: !554, inlinedAt: !618, atomGroup: 20, atomRank: 1)
!661 = !DILocation(line: 315, column: 8, scope: !554, inlinedAt: !618)
!662 = !DILocation(line: 315, column: 13, scope: !554, inlinedAt: !618, atomGroup: 21, atomRank: 1)
!663 = !DILocation(line: 316, column: 8, scope: !554, inlinedAt: !618)
!664 = !DILocation(line: 316, column: 16, scope: !554, inlinedAt: !618, atomGroup: 22, atomRank: 1)
!665 = !DILocation(line: 317, column: 8, scope: !554, inlinedAt: !618)
!666 = !DILocation(line: 317, column: 15, scope: !554, inlinedAt: !618, atomGroup: 23, atomRank: 1)
!667 = !DILocation(line: 318, column: 8, scope: !554, inlinedAt: !618)
!668 = !DILocation(line: 318, column: 20, scope: !554, inlinedAt: !618, atomGroup: 24, atomRank: 1)
!669 = !DILocation(line: 319, column: 8, scope: !554, inlinedAt: !618)
!670 = !DILocation(line: 319, column: 19, scope: !554, inlinedAt: !618, atomGroup: 25, atomRank: 1)
!671 = !DILocalVariable(name: "pad", arg: 1, scope: !672, file: !11, line: 273, type: !30)
!672 = distinct !DISubprogram(name: "Pad_SendActuator", scope: !11, file: !11, line: 273, type: !555, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !673, keyInstructions: true)
!673 = !{!671, !674, !675}
!674 = !DILocalVariable(name: "p", scope: !672, file: !11, line: 274, type: !208)
!675 = !DILocalVariable(name: "power", scope: !672, file: !11, line: 275, type: !30)
!676 = !DILocation(line: 0, scope: !672, inlinedAt: !677)
!677 = distinct !DILocation(line: 224, column: 9, scope: !255)
!678 = !DILocation(line: 274, column: 31, scope: !672, inlinedAt: !677, atomGroup: 1, atomRank: 3)
!679 = !DILocation(line: 274, column: 30, scope: !672, inlinedAt: !677, atomGroup: 1, atomRank: 2)
!680 = !DILocation(line: 275, column: 20, scope: !672, inlinedAt: !677)
!681 = !DILocation(line: 275, column: 29, scope: !672, inlinedAt: !677, atomGroup: 2, atomRank: 3)
!682 = !DILocation(line: 275, column: 17, scope: !672, inlinedAt: !677, atomGroup: 2, atomRank: 2)
!683 = !DILocation(line: 280, column: 15, scope: !684, inlinedAt: !677, atomGroup: 5, atomRank: 1)
!684 = distinct !DILexicalBlock(scope: !672, file: !11, line: 280, column: 9)
!685 = !DILocation(line: 283, column: 11, scope: !672, inlinedAt: !677, atomGroup: 7, atomRank: 2)
!686 = !DILocation(line: 284, column: 17, scope: !672, inlinedAt: !677)
!687 = !DILocation(line: 284, column: 11, scope: !672, inlinedAt: !677, atomGroup: 8, atomRank: 2)
!688 = !DILocation(line: 285, column: 18, scope: !672, inlinedAt: !677, atomGroup: 9, atomRank: 2)
!689 = !DILocation(line: 285, column: 8, scope: !672, inlinedAt: !677)
!690 = !DILocation(line: 285, column: 16, scope: !672, inlinedAt: !677, atomGroup: 9, atomRank: 1)
!691 = !DILocation(line: 286, column: 26, scope: !672, inlinedAt: !677)
!692 = !DILocation(line: 286, column: 40, scope: !672, inlinedAt: !677)
!693 = !DILocation(line: 286, column: 37, scope: !672, inlinedAt: !677)
!694 = !DILocation(line: 286, column: 55, scope: !672, inlinedAt: !677)
!695 = !DILocation(line: 286, column: 5, scope: !672, inlinedAt: !677)
!696 = !DILocation(line: 287, column: 17, scope: !672, inlinedAt: !677, atomGroup: 10, atomRank: 1)
!697 = !DILocation(line: 288, column: 17, scope: !672, inlinedAt: !677, atomGroup: 11, atomRank: 1)
!698 = !DILocation(line: 131, column: 32, scope: !256, atomGroup: 66, atomRank: 2)
!699 = !DILocation(line: 131, column: 5, scope: !244, atomGroup: 4, atomRank: 1)
!700 = distinct !{!700, !701, !702}
!701 = !DILocation(line: 131, column: 5, scope: !244)
!702 = !DILocation(line: 225, column: 5, scope: !244)
!703 = !DILocation(line: 40, column: 9, scope: !704, inlinedAt: !705)
!704 = distinct !DILexicalBlock(scope: !25, file: !11, line: 40, column: 9)
!705 = distinct !DILocation(line: 227, column: 5, scope: !244)
!706 = !DILocation(line: 40, column: 16, scope: !704, inlinedAt: !705, atomGroup: 1, atomRank: 1)
!707 = !DILocation(line: 40, column: 20, scope: !704, inlinedAt: !705)
!708 = !DILocation(line: 40, column: 20, scope: !704, inlinedAt: !705, atomGroup: 2, atomRank: 2)
!709 = !DILocation(line: 40, column: 16, scope: !704, inlinedAt: !705, atomGroup: 2, atomRank: 1)
!710 = !DILocation(line: 43, column: 21, scope: !711, inlinedAt: !705)
!711 = distinct !DILexicalBlock(scope: !25, file: !11, line: 43, column: 9)
!712 = !DILocation(line: 43, column: 28, scope: !711, inlinedAt: !705, atomGroup: 4, atomRank: 2)
!713 = !DILocation(line: 43, column: 33, scope: !711, inlinedAt: !705, atomGroup: 4, atomRank: 1)
!714 = !DILocation(line: 0, scope: !25, inlinedAt: !705)
!715 = !DILocation(line: 45, column: 32, scope: !716, inlinedAt: !705, atomGroup: 9, atomRank: 1)
!716 = distinct !DILexicalBlock(scope: !717, file: !11, line: 44, column: 33)
!717 = distinct !DILexicalBlock(scope: !718, file: !11, line: 44, column: 9)
!718 = distinct !DILexicalBlock(scope: !711, file: !11, line: 43, column: 65)
!719 = !DILocation(line: 46, column: 29, scope: !720, inlinedAt: !705)
!720 = distinct !DILexicalBlock(scope: !716, file: !11, line: 46, column: 17)
!721 = !DILocation(line: 46, column: 41, scope: !720, inlinedAt: !705, atomGroup: 10, atomRank: 2)
!722 = !DILocation(line: 46, column: 41, scope: !720, inlinedAt: !705, atomGroup: 10, atomRank: 1)
!723 = !DILocation(line: 47, column: 41, scope: !724, inlinedAt: !705, atomGroup: 11, atomRank: 1)
!724 = distinct !DILexicalBlock(scope: !720, file: !11, line: 46, column: 47)
!725 = !DILocation(line: 48, column: 44, scope: !724, inlinedAt: !705, atomGroup: 12, atomRank: 1)
!726 = !DILocation(line: 49, column: 13, scope: !724, inlinedAt: !705)
!727 = !DILocation(line: 45, column: 32, scope: !716, inlinedAt: !705, atomGroup: 104, atomRank: 1)
!728 = !DILocation(line: 46, column: 41, scope: !720, inlinedAt: !705, atomGroup: 105, atomRank: 2)
!729 = !DILocation(line: 46, column: 41, scope: !720, inlinedAt: !705, atomGroup: 105, atomRank: 1)
!730 = !DILocation(line: 47, column: 41, scope: !724, inlinedAt: !705, atomGroup: 106, atomRank: 1)
!731 = !DILocation(line: 48, column: 44, scope: !724, inlinedAt: !705, atomGroup: 107, atomRank: 1)
!732 = !DILocation(line: 229, column: 1, scope: !244, atomGroup: 68, atomRank: 1)
!733 = !DILocation(line: 52, column: 12, scope: !25, inlinedAt: !705, atomGroup: 15, atomRank: 1)
!734 = !DILocation(line: 54, column: 19, scope: !735, inlinedAt: !705, atomGroup: 19, atomRank: 1)
!735 = distinct !DILexicalBlock(scope: !736, file: !11, line: 53, column: 29)
!736 = distinct !DILexicalBlock(scope: !25, file: !11, line: 53, column: 5)
!737 = !DILocation(line: 55, column: 19, scope: !735, inlinedAt: !705, atomGroup: 20, atomRank: 1)
!738 = !DILocation(line: 54, column: 19, scope: !735, inlinedAt: !705, atomGroup: 111, atomRank: 1)
!739 = !DILocation(line: 55, column: 19, scope: !735, inlinedAt: !705, atomGroup: 112, atomRank: 1)
!740 = !DILocation(line: 57, column: 5, scope: !25, inlinedAt: !705)
!741 = !DILocation(line: 59, column: 23, scope: !742, inlinedAt: !705, atomGroup: 26, atomRank: 1)
!742 = distinct !DILexicalBlock(scope: !743, file: !11, line: 58, column: 29)
!743 = distinct !DILexicalBlock(scope: !25, file: !11, line: 58, column: 5)
!744 = !DILocation(line: 60, column: 19, scope: !742, inlinedAt: !705, atomGroup: 27, atomRank: 1)
!745 = !DILocation(line: 59, column: 23, scope: !742, inlinedAt: !705, atomGroup: 116, atomRank: 1)
!746 = !DILocation(line: 60, column: 19, scope: !742, inlinedAt: !705, atomGroup: 117, atomRank: 1)
!747 = !DILocation(line: 62, column: 12, scope: !25, inlinedAt: !705, atomGroup: 30, atomRank: 1)
!748 = !DISubprogram(name: "scePad2GetState", scope: !11, file: !11, line: 12, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DILocation(line: 0, scope: !272)
!750 = !DILocation(line: 267, column: 31, scope: !272)
!751 = !DILocation(line: 267, column: 31, scope: !272, atomGroup: 1, atomRank: 3)
!752 = !DILocation(line: 267, column: 30, scope: !272, atomGroup: 1, atomRank: 2)
!753 = !DILocation(line: 269, column: 32, scope: !272)
!754 = !DILocation(line: 269, column: 43, scope: !272)
!755 = !DILocation(line: 269, column: 40, scope: !272)
!756 = !DILocation(line: 269, column: 12, scope: !272, atomGroup: 3, atomRank: 2)
!757 = !DILocation(line: 269, column: 5, scope: !272, atomGroup: 3, atomRank: 1)
!758 = !DISubprogram(name: "scePad2GetButtonProfile", scope: !11, file: !11, line: 11, type: !759, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!759 = !DISubroutineType(types: !760)
!760 = !{!30, !30, !189}
!761 = !DISubprogram(name: "scePad2Read", scope: !11, file: !11, line: 10, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!762 = !DISubroutineType(types: !763)
!763 = !{!30, !30, !764}
!764 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!765 = !DILocation(line: 0, scope: !308)
!766 = !DILocation(line: 337, column: 17, scope: !308)
!767 = !DILocation(line: 337, column: 26, scope: !308, atomGroup: 1, atomRank: 2)
!768 = !DILocation(line: 339, column: 16, scope: !319, atomGroup: 2, atomRank: 2)
!769 = !DILocation(line: 0, scope: !319)
!770 = !DILocation(line: 339, column: 16, scope: !319, atomGroup: 2, atomRank: 1)
!771 = !DILocation(line: 340, column: 15, scope: !322, atomGroup: 3, atomRank: 2)
!772 = !DILocation(line: 341, column: 19, scope: !324, atomGroup: 4, atomRank: 2)
!773 = !DILocation(line: 341, column: 19, scope: !324, atomGroup: 4, atomRank: 1)
!774 = !DILocation(line: 343, column: 9, scope: !327)
!775 = !DILocation(line: 345, column: 15, scope: !329, atomGroup: 6, atomRank: 2)
!776 = !DILocation(line: 346, column: 20, scope: !331, atomGroup: 7, atomRank: 2)
!777 = !DILocation(line: 346, column: 20, scope: !331, atomGroup: 7, atomRank: 1)
!778 = !DILocation(line: 348, column: 9, scope: !334)
!779 = !DILocation(line: 350, column: 35, scope: !308)
!780 = !DILocation(line: 350, column: 18, scope: !308, atomGroup: 10, atomRank: 2)
!781 = !DILocation(line: 350, column: 5, scope: !308, atomGroup: 10, atomRank: 1)
!782 = !DISubprogram(name: "Port_sqrtf", scope: !11, file: !11, line: 5, type: !783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!783 = !DISubroutineType(types: !784)
!784 = !{!7, !5}
!785 = !DISubprogram(name: "Pad_CalcRepeat", scope: !11, file: !11, line: 16, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!786 = !DISubroutineType(types: !787)
!787 = !{!13, !13, !13, !788, !789, !30, !30}
!788 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!789 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!790 = !DILocation(line: 0, scope: !532)
!791 = !DILocation(line: 325, column: 31, scope: !532)
!792 = !DILocation(line: 325, column: 31, scope: !532, atomGroup: 1, atomRank: 3)
!793 = !DILocation(line: 325, column: 30, scope: !532, atomGroup: 1, atomRank: 2)
!794 = !DILocation(line: 327, column: 15, scope: !532)
!795 = !DILocation(line: 327, column: 12, scope: !532)
!796 = !DILocation(line: 327, column: 26, scope: !532, atomGroup: 3, atomRank: 2)
!797 = !DILocation(line: 327, column: 34, scope: !532, atomGroup: 3, atomRank: 1)
!798 = !DILocation(line: 327, column: 37, scope: !532)
!799 = !DILocation(line: 327, column: 51, scope: !532, atomGroup: 4, atomRank: 2)
!800 = !DILocation(line: 327, column: 59, scope: !532, atomGroup: 4, atomRank: 1)
!801 = !DILocation(line: 327, column: 62, scope: !532)
!802 = !DILocation(line: 327, column: 76, scope: !532, atomGroup: 5, atomRank: 2)
!803 = !DILocation(line: 327, column: 81, scope: !532, atomGroup: 5, atomRank: 1)
!804 = !DILocation(line: 327, column: 84, scope: !532)
!805 = !DILocation(line: 327, column: 98, scope: !532)
!806 = !DILocation(line: 327, column: 81, scope: !532, atomGroup: 6, atomRank: 2)
!807 = !DILocation(line: 327, column: 5, scope: !532, atomGroup: 6, atomRank: 1)
!808 = !DILocation(line: 0, scope: !554)
!809 = !DILocation(line: 293, column: 31, scope: !554)
!810 = !DILocation(line: 293, column: 31, scope: !554, atomGroup: 1, atomRank: 3)
!811 = !DILocation(line: 293, column: 30, scope: !554, atomGroup: 1, atomRank: 2)
!812 = !DILocation(line: 295, column: 15, scope: !554)
!813 = !DILocation(line: 295, column: 22, scope: !554, atomGroup: 2, atomRank: 1)
!814 = !DILocation(line: 296, column: 15, scope: !554)
!815 = !DILocation(line: 296, column: 24, scope: !554, atomGroup: 3, atomRank: 1)
!816 = !DILocation(line: 297, column: 15, scope: !554)
!817 = !DILocation(line: 297, column: 27, scope: !554, atomGroup: 4, atomRank: 1)
!818 = !DILocation(line: 298, column: 15, scope: !554)
!819 = !DILocation(line: 298, column: 26, scope: !554, atomGroup: 5, atomRank: 1)
!820 = !DILocation(line: 299, column: 15, scope: !554)
!821 = !DILocation(line: 299, column: 31, scope: !554, atomGroup: 6, atomRank: 1)
!822 = !DILocation(line: 300, column: 15, scope: !554)
!823 = !DILocation(line: 300, column: 30, scope: !554, atomGroup: 7, atomRank: 1)
!824 = !DILocation(line: 301, column: 15, scope: !554)
!825 = !DILocation(line: 301, column: 12, scope: !554)
!826 = !DILocation(line: 301, column: 5, scope: !554)
!827 = !DILocation(line: 302, column: 16, scope: !554, atomGroup: 8, atomRank: 1)
!828 = !DILocation(line: 303, column: 5, scope: !554)
!829 = !DILocation(line: 303, column: 16, scope: !554, atomGroup: 9, atomRank: 1)
!830 = !DILocation(line: 304, column: 5, scope: !554)
!831 = !DILocation(line: 304, column: 16, scope: !554, atomGroup: 10, atomRank: 1)
!832 = !DILocation(line: 305, column: 5, scope: !554)
!833 = !DILocation(line: 305, column: 16, scope: !554, atomGroup: 11, atomRank: 1)
!834 = !DILocation(line: 306, column: 5, scope: !554)
!835 = !DILocation(line: 306, column: 16, scope: !554, atomGroup: 12, atomRank: 1)
!836 = !DILocation(line: 307, column: 5, scope: !554)
!837 = !DILocation(line: 307, column: 16, scope: !554, atomGroup: 13, atomRank: 1)
!838 = !DILocation(line: 308, column: 8, scope: !554)
!839 = !DILocation(line: 308, column: 16, scope: !554, atomGroup: 14, atomRank: 1)
!840 = !DILocation(line: 309, column: 5, scope: !554)
!841 = !DILocation(line: 309, column: 16, scope: !554, atomGroup: 15, atomRank: 1)
!842 = !DILocation(line: 310, column: 8, scope: !554)
!843 = !DILocation(line: 310, column: 17, scope: !554, atomGroup: 16, atomRank: 1)
!844 = !DILocation(line: 311, column: 5, scope: !554)
!845 = !DILocation(line: 311, column: 17, scope: !554, atomGroup: 17, atomRank: 1)
!846 = !DILocation(line: 312, column: 8, scope: !554)
!847 = !DILocation(line: 312, column: 15, scope: !554, atomGroup: 18, atomRank: 1)
!848 = !DILocation(line: 313, column: 8, scope: !554)
!849 = !DILocation(line: 313, column: 15, scope: !554, atomGroup: 19, atomRank: 1)
!850 = !DILocation(line: 314, column: 8, scope: !554)
!851 = !DILocation(line: 314, column: 13, scope: !554, atomGroup: 20, atomRank: 1)
!852 = !DILocation(line: 315, column: 8, scope: !554)
!853 = !DILocation(line: 315, column: 13, scope: !554, atomGroup: 21, atomRank: 1)
!854 = !DILocation(line: 316, column: 8, scope: !554)
!855 = !DILocation(line: 316, column: 16, scope: !554, atomGroup: 22, atomRank: 1)
!856 = !DILocation(line: 317, column: 8, scope: !554)
!857 = !DILocation(line: 317, column: 15, scope: !554, atomGroup: 23, atomRank: 1)
!858 = !DILocation(line: 318, column: 8, scope: !554)
!859 = !DILocation(line: 318, column: 20, scope: !554, atomGroup: 24, atomRank: 1)
!860 = !DILocation(line: 319, column: 8, scope: !554)
!861 = !DILocation(line: 319, column: 19, scope: !554, atomGroup: 25, atomRank: 1)
!862 = !DILocation(line: 320, column: 1, scope: !554, atomGroup: 26, atomRank: 1)
!863 = !DISubprogram(name: "Pad_UpdateGameButtons", scope: !11, file: !11, line: 65, type: !555, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DILocation(line: 0, scope: !672)
!865 = !DILocation(line: 274, column: 31, scope: !672)
!866 = !DILocation(line: 274, column: 31, scope: !672, atomGroup: 1, atomRank: 3)
!867 = !DILocation(line: 274, column: 30, scope: !672, atomGroup: 1, atomRank: 2)
!868 = !DILocation(line: 275, column: 20, scope: !672)
!869 = !DILocation(line: 275, column: 29, scope: !672, atomGroup: 2, atomRank: 3)
!870 = !DILocation(line: 275, column: 17, scope: !672, atomGroup: 2, atomRank: 2)
!871 = !DILocation(line: 280, column: 15, scope: !684, atomGroup: 5, atomRank: 1)
!872 = !DILocation(line: 283, column: 11, scope: !672, atomGroup: 7, atomRank: 2)
!873 = !DILocation(line: 284, column: 17, scope: !672)
!874 = !DILocation(line: 284, column: 11, scope: !672, atomGroup: 8, atomRank: 2)
!875 = !DILocation(line: 285, column: 18, scope: !672, atomGroup: 9, atomRank: 2)
!876 = !DILocation(line: 285, column: 8, scope: !672)
!877 = !DILocation(line: 285, column: 16, scope: !672, atomGroup: 9, atomRank: 1)
!878 = !DILocation(line: 286, column: 26, scope: !672)
!879 = !DILocation(line: 286, column: 40, scope: !672)
!880 = !DILocation(line: 286, column: 37, scope: !672)
!881 = !DILocation(line: 286, column: 55, scope: !672)
!882 = !DILocation(line: 286, column: 5, scope: !672)
!883 = !DILocation(line: 287, column: 17, scope: !672, atomGroup: 10, atomRank: 1)
!884 = !DILocation(line: 288, column: 17, scope: !672, atomGroup: 11, atomRank: 1)
!885 = !DILocation(line: 289, column: 1, scope: !672, atomGroup: 12, atomRank: 1)
!886 = distinct !DISubprogram(name: "Pad_IsHeld", scope: !11, file: !11, line: 232, type: !887, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !889, keyInstructions: true)
!887 = !DISubroutineType(types: !888)
!888 = !{!30, !30, !13}
!889 = !{!890, !891}
!890 = !DILocalVariable(name: "pad", arg: 1, scope: !886, file: !11, line: 232, type: !30)
!891 = !DILocalVariable(name: "mask", arg: 2, scope: !886, file: !11, line: 232, type: !13)
!892 = !DILocation(line: 0, scope: !886)
!893 = !DILocation(line: 233, column: 30, scope: !886)
!894 = !DILocation(line: 233, column: 40, scope: !886)
!895 = !DILocalVariable(name: "pad", arg: 1, scope: !896, file: !11, line: 331, type: !30)
!896 = distinct !DISubprogram(name: "Pad_TestMask", scope: !11, file: !11, line: 331, type: !897, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !899, keyInstructions: true)
!897 = !DISubroutineType(types: !898)
!898 = !{!30, !30, !13, !13}
!899 = !{!895, !900, !901}
!900 = !DILocalVariable(name: "bits", arg: 2, scope: !896, file: !11, line: 331, type: !13)
!901 = !DILocalVariable(name: "mask", arg: 3, scope: !896, file: !11, line: 331, type: !13)
!902 = !DILocation(line: 0, scope: !896, inlinedAt: !903)
!903 = distinct !DILocation(line: 233, column: 12, scope: !886)
!904 = !DILocation(line: 332, column: 18, scope: !896, inlinedAt: !903)
!905 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !903, atomGroup: 1, atomRank: 3)
!906 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !903, atomGroup: 1, atomRank: 2)
!907 = !DILocation(line: 233, column: 5, scope: !886, atomGroup: 1, atomRank: 1)
!908 = !DILocation(line: 0, scope: !896)
!909 = !DILocation(line: 332, column: 18, scope: !896)
!910 = !DILocation(line: 332, column: 26, scope: !896, atomGroup: 1, atomRank: 3)
!911 = !DILocation(line: 332, column: 26, scope: !896, atomGroup: 1, atomRank: 2)
!912 = !DILocation(line: 332, column: 5, scope: !896, atomGroup: 1, atomRank: 1)
!913 = distinct !DISubprogram(name: "Pad_IsPressed", scope: !11, file: !11, line: 237, type: !887, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !914, keyInstructions: true)
!914 = !{!915, !916}
!915 = !DILocalVariable(name: "pad", arg: 1, scope: !913, file: !11, line: 237, type: !30)
!916 = !DILocalVariable(name: "mask", arg: 2, scope: !913, file: !11, line: 237, type: !13)
!917 = !DILocation(line: 0, scope: !913)
!918 = !DILocation(line: 238, column: 30, scope: !913)
!919 = !DILocation(line: 238, column: 40, scope: !913)
!920 = !DILocation(line: 0, scope: !896, inlinedAt: !921)
!921 = distinct !DILocation(line: 238, column: 12, scope: !913)
!922 = !DILocation(line: 332, column: 18, scope: !896, inlinedAt: !921)
!923 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !921, atomGroup: 1, atomRank: 3)
!924 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !921, atomGroup: 1, atomRank: 2)
!925 = !DILocation(line: 238, column: 5, scope: !913, atomGroup: 1, atomRank: 1)
!926 = distinct !DISubprogram(name: "Pad_IsRepeat", scope: !11, file: !11, line: 242, type: !887, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !927, keyInstructions: true)
!927 = !{!928, !929}
!928 = !DILocalVariable(name: "pad", arg: 1, scope: !926, file: !11, line: 242, type: !30)
!929 = !DILocalVariable(name: "mask", arg: 2, scope: !926, file: !11, line: 242, type: !13)
!930 = !DILocation(line: 0, scope: !926)
!931 = !DILocation(line: 243, column: 30, scope: !926)
!932 = !DILocation(line: 243, column: 40, scope: !926)
!933 = !DILocation(line: 0, scope: !896, inlinedAt: !934)
!934 = distinct !DILocation(line: 243, column: 12, scope: !926)
!935 = !DILocation(line: 332, column: 18, scope: !896, inlinedAt: !934)
!936 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !934, atomGroup: 1, atomRank: 3)
!937 = !DILocation(line: 332, column: 26, scope: !896, inlinedAt: !934, atomGroup: 1, atomRank: 2)
!938 = !DILocation(line: 243, column: 5, scope: !926, atomGroup: 1, atomRank: 1)
!939 = distinct !DISubprogram(name: "Pad_GetSticks", scope: !11, file: !11, line: 247, type: !940, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !943, keyInstructions: true)
!940 = !DISubroutineType(types: !941)
!941 = !{null, !30, !942, !942}
!942 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!943 = !{!944, !945, !946}
!944 = !DILocalVariable(name: "pad", arg: 1, scope: !939, file: !11, line: 247, type: !30)
!945 = !DILocalVariable(name: "left", arg: 2, scope: !939, file: !11, line: 247, type: !942)
!946 = !DILocalVariable(name: "right", arg: 3, scope: !939, file: !11, line: 247, type: !942)
!947 = !DILocation(line: 0, scope: !939)
!948 = !DILocation(line: 248, column: 15, scope: !939)
!949 = !DILocation(line: 248, column: 25, scope: !939)
!950 = !DILocation(line: 248, column: 15, scope: !939, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 248, column: 13, scope: !939, atomGroup: 1, atomRank: 1)
!952 = !DILocation(line: 249, column: 15, scope: !939)
!953 = !DILocation(line: 249, column: 15, scope: !939, atomGroup: 2, atomRank: 2)
!954 = !DILocation(line: 249, column: 5, scope: !939)
!955 = !DILocation(line: 249, column: 13, scope: !939, atomGroup: 2, atomRank: 1)
!956 = !DILocation(line: 250, column: 26, scope: !939)
!957 = !DILocation(line: 250, column: 16, scope: !939, atomGroup: 3, atomRank: 2)
!958 = !DILocation(line: 250, column: 14, scope: !939, atomGroup: 3, atomRank: 1)
!959 = !DILocation(line: 251, column: 16, scope: !939)
!960 = !DILocation(line: 251, column: 16, scope: !939, atomGroup: 4, atomRank: 2)
!961 = !DILocation(line: 251, column: 5, scope: !939)
!962 = !DILocation(line: 251, column: 14, scope: !939, atomGroup: 4, atomRank: 1)
!963 = !DILocation(line: 252, column: 1, scope: !939, atomGroup: 5, atomRank: 1)
!964 = distinct !DISubprogram(name: "Pad_AddVibration", scope: !11, file: !11, line: 255, type: !965, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !967, keyInstructions: true)
!965 = !DISubroutineType(types: !966)
!966 = !{null, !30, !30, !5}
!967 = !{!968, !969, !970, !971}
!968 = !DILocalVariable(name: "pad", arg: 1, scope: !964, file: !11, line: 255, type: !30)
!969 = !DILocalVariable(name: "small", arg: 2, scope: !964, file: !11, line: 255, type: !30)
!970 = !DILocalVariable(name: "power", arg: 3, scope: !964, file: !11, line: 255, type: !5)
!971 = !DILocalVariable(name: "p", scope: !964, file: !11, line: 256, type: !208)
!972 = !DILocation(line: 0, scope: !964)
!973 = !DILocation(line: 256, column: 31, scope: !964)
!974 = !DILocation(line: 256, column: 31, scope: !964, atomGroup: 1, atomRank: 3)
!975 = !DILocation(line: 256, column: 30, scope: !964, atomGroup: 1, atomRank: 2)
!976 = !DILocation(line: 258, column: 8, scope: !964)
!977 = !DILocation(line: 258, column: 17, scope: !964)
!978 = !DILocation(line: 258, column: 17, scope: !964, atomGroup: 2, atomRank: 2)
!979 = !DILocation(line: 258, column: 17, scope: !964, atomGroup: 2, atomRank: 1)
!980 = !DILocation(line: 259, column: 26, scope: !964)
!981 = !DILocation(line: 259, column: 8, scope: !964)
!982 = !DILocation(line: 259, column: 17, scope: !964)
!983 = !DILocation(line: 259, column: 17, scope: !964, atomGroup: 3, atomRank: 2)
!984 = !DILocation(line: 259, column: 17, scope: !964, atomGroup: 3, atomRank: 1)
!985 = !DILocation(line: 260, column: 23, scope: !986, atomGroup: 4, atomRank: 2)
!986 = distinct !DILexicalBlock(scope: !964, file: !11, line: 260, column: 9)
!987 = !DILocation(line: 260, column: 23, scope: !986, atomGroup: 4, atomRank: 1)
!988 = !DILocation(line: 261, column: 21, scope: !989, atomGroup: 5, atomRank: 1)
!989 = distinct !DILexicalBlock(scope: !986, file: !11, line: 260, column: 38)
!990 = !DILocation(line: 262, column: 5, scope: !989)
!991 = !DILocation(line: 263, column: 1, scope: !964, atomGroup: 6, atomRank: 1)
!992 = !DISubprogram(name: "sceVibGetProfile", scope: !11, file: !11, line: 13, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = !DISubprogram(name: "sceVibSetActParam", scope: !11, file: !11, line: 14, type: !994, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DISubroutineType(types: !995)
!995 = !{!30, !30, !30, !764, !30, !189}
!996 = !DISubprogram(name: "Port_ExtraPadsOn", scope: !11, file: !11, line: 34, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubroutineType(types: !998)
!998 = !{!20}
