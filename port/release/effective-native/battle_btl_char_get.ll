; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlCharGetChr = type { i32, i32, i32, i32, %struct.Vec4, [4032 x i8], i32, [660 x i8], i32, [164 x i8], i32, [76 x i8], %struct.BtlCharVoice, [152 x i8], %struct.BtlCharVib, [24 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.BtlCharVoice = type { [57 x i32], [57 x i32] }
%struct.BtlCharVib = type { i32, float, i32, i32, i32, i32 }
%struct.BtlVoiceEntry = type { i16, i16, float }

@gBtlChars = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlUtil_WrapAngle(float noundef %0) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(float %0, !21, !DIExpression(), !22)
  %2 = fcmp olt float %0, 0xC00921FB40000000, !dbg !23
  %3 = fadd float %0, 0x401921FB40000000, !dbg !25
  %4 = select i1 %2, float %3, float %0, !dbg !25
    #dbg_value(float %4, !21, !DIExpression(), !22)
  %5 = fcmp ogt float %4, 0x400921FB40000000, !dbg !26
  %6 = fadd float %4, 0xC01921FB40000000, !dbg !28
  %7 = select i1 %5, float %6, float %4, !dbg !28
    #dbg_value(float %7, !21, !DIExpression(), !22)
  ret float %7, !dbg !29
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlUtil_WrapAngles(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !30 {
    #dbg_value(ptr %0, !43, !DIExpression(), !45)
    #dbg_value(ptr %1, !44, !DIExpression(), !45)
  %3 = load float, ptr %1, align 4, !dbg !46
    #dbg_value(float %3, !21, !DIExpression(), !47)
  %4 = fcmp olt float %3, 0xC00921FB40000000, !dbg !49
  %5 = fadd float %3, 0x401921FB40000000, !dbg !50
  %6 = select i1 %4, float %5, float %3, !dbg !50
    #dbg_value(float %6, !21, !DIExpression(), !47)
  %7 = fcmp ogt float %6, 0x400921FB40000000, !dbg !51
  %8 = fadd float %6, 0xC01921FB40000000, !dbg !52
  %9 = select i1 %7, float %8, float %6, !dbg !52
    #dbg_value(float %9, !21, !DIExpression(), !47)
  store float %9, ptr %0, align 4, !dbg !53
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !54
  %11 = load float, ptr %10, align 4, !dbg !54
    #dbg_value(float %11, !21, !DIExpression(), !55)
  %12 = fcmp olt float %11, 0xC00921FB40000000, !dbg !57
  %13 = fadd float %11, 0x401921FB40000000, !dbg !58
  %14 = select i1 %12, float %13, float %11, !dbg !58
    #dbg_value(float %14, !21, !DIExpression(), !55)
  %15 = fcmp ogt float %14, 0x400921FB40000000, !dbg !59
  %16 = fadd float %14, 0xC01921FB40000000, !dbg !60
  %17 = select i1 %15, float %16, float %14, !dbg !60
    #dbg_value(float %17, !21, !DIExpression(), !55)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !61
  store float %17, ptr %18, align 4, !dbg !62
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !63
  %20 = load float, ptr %19, align 4, !dbg !63
    #dbg_value(float %20, !21, !DIExpression(), !64)
  %21 = fcmp olt float %20, 0xC00921FB40000000, !dbg !66
  %22 = fadd float %20, 0x401921FB40000000, !dbg !67
  %23 = select i1 %21, float %22, float %20, !dbg !67
    #dbg_value(float %23, !21, !DIExpression(), !64)
  %24 = fcmp ogt float %23, 0x400921FB40000000, !dbg !68
  %25 = fadd float %23, 0xC01921FB40000000, !dbg !69
  %26 = select i1 %24, float %25, float %23, !dbg !69
    #dbg_value(float %26, !21, !DIExpression(), !64)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !70
  store float %26, ptr %27, align 4, !dbg !71
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !72
  %29 = load float, ptr %28, align 4, !dbg !73
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !74
  store float %29, ptr %30, align 4, !dbg !75
  ret void, !dbg !76
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlUtil_LengthXZ(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !77 {
    #dbg_value(ptr %0, !81, !DIExpression(), !82)
  %2 = load float, ptr %0, align 4, !dbg !83
  %3 = fmul float %2, %2, !dbg !84
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !85
  %5 = load float, ptr %4, align 4, !dbg !85
  %6 = fmul float %5, %5, !dbg !86
  %7 = fadd float %3, %6, !dbg !87
  %8 = tail call float @Port_sqrtf(float noundef %7) #11, !dbg !88
  ret float %8, !dbg !89
}

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlUtil_ApproachF(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !93 {
    #dbg_value(float %0, !97, !DIExpression(), !100)
    #dbg_value(float %1, !98, !DIExpression(), !100)
    #dbg_value(float %2, !99, !DIExpression(), !100)
  %4 = tail call float @llvm.fabs.f32(float %2), !dbg !101
    #dbg_value(float %4, !99, !DIExpression(), !100)
  %5 = fadd float %0, %4, !dbg !102
  %6 = fcmp olt float %5, %1, !dbg !104
  br i1 %6, label %11, label %7, !dbg !105

7:                                                ; preds = %3
  %8 = fsub float %0, %4, !dbg !106
    #dbg_value(float %8, !97, !DIExpression(), !100)
  %9 = fcmp olt float %1, %8, !dbg !108
  br i1 %9, label %11, label %10, !dbg !110

10:                                               ; preds = %7
    #dbg_value(float %1, !97, !DIExpression(), !100)
  br label %11, !dbg !111

11:                                               ; preds = %3, %7, %10
  %12 = phi float [ %1, %10 ], [ %8, %7 ], [ %5, %3 ], !dbg !113
    #dbg_value(float %12, !97, !DIExpression(), !100)
  ret float %12, !dbg !114
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @BtlUtil_Approach(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !115 {
    #dbg_value(i32 %0, !121, !DIExpression(), !124)
    #dbg_value(i32 %1, !122, !DIExpression(), !124)
    #dbg_value(i32 %2, !123, !DIExpression(), !124)
  %4 = tail call i32 @llvm.abs.i32(i32 %2, i1 true), !dbg !125
    #dbg_value(i32 %4, !123, !DIExpression(), !124)
  %5 = add nsw i32 %4, %0, !dbg !126
  %6 = icmp slt i32 %5, %1, !dbg !128
  %7 = sub nsw i32 %0, %4, !dbg !129
  %8 = tail call i32 @llvm.smax.i32(i32 %1, i32 %7), !dbg !129
  %9 = select i1 %6, i32 %5, i32 %8, !dbg !129
    #dbg_value(i32 %9, !121, !DIExpression(), !124)
  ret i32 %9, !dbg !130
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlUtil_ClampF(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !131 {
    #dbg_value(float %0, !133, !DIExpression(), !136)
    #dbg_value(float %1, !134, !DIExpression(), !136)
    #dbg_value(float %2, !135, !DIExpression(), !136)
  %4 = fcmp olt float %0, %1, !dbg !137
  %5 = select i1 %4, float %1, float %0, !dbg !139
    #dbg_value(float %5, !133, !DIExpression(), !136)
  %6 = fcmp olt float %2, %5, !dbg !140
  %7 = select i1 %6, float %2, float %5, !dbg !142
    #dbg_value(float %7, !133, !DIExpression(), !136)
  ret float %7, !dbg !143
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlUtil_MinF(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !144 {
    #dbg_value(float %0, !148, !DIExpression(), !150)
    #dbg_value(float %1, !149, !DIExpression(), !150)
  %3 = fcmp olt float %1, %0, !dbg !151
  %4 = select i1 %3, float %1, float %0, !dbg !153
    #dbg_value(float %4, !148, !DIExpression(), !150)
  ret float %4, !dbg !154
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @BtlUtil_MaxF(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !155 {
    #dbg_value(float %0, !157, !DIExpression(), !159)
    #dbg_value(float %1, !158, !DIExpression(), !159)
  %3 = fcmp olt float %0, %1, !dbg !160
  %4 = select i1 %3, float %1, float %0, !dbg !162
    #dbg_value(float %4, !157, !DIExpression(), !159)
  ret float %4, !dbg !163
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlUtil_Clamp(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !164 {
    #dbg_value(i32 %0, !166, !DIExpression(), !169)
    #dbg_value(i32 %1, !167, !DIExpression(), !169)
    #dbg_value(i32 %2, !168, !DIExpression(), !169)
  %4 = tail call i32 @llvm.smax.i32(i32 %0, i32 %1), !dbg !170
    #dbg_value(i32 %4, !166, !DIExpression(), !169)
  %5 = tail call i32 @llvm.smin.i32(i32 %2, i32 %4), !dbg !172
    #dbg_value(i32 %5, !166, !DIExpression(), !169)
  ret i32 %5, !dbg !174
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlUtil_Min(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !175 {
    #dbg_value(i32 %0, !179, !DIExpression(), !181)
    #dbg_value(i32 %1, !180, !DIExpression(), !181)
  %3 = tail call i32 @llvm.smin.i32(i32 %1, i32 %0), !dbg !182
  ret i32 %3, !dbg !183
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlUtil_Max(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !184 {
    #dbg_value(i32 %0, !186, !DIExpression(), !188)
    #dbg_value(i32 %1, !187, !DIExpression(), !188)
  %3 = tail call i32 @llvm.smax.i32(i32 %0, i32 %1), !dbg !189
  ret i32 %3, !dbg !190
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @BtlUtil_RoundUp(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !191 {
    #dbg_value(i32 %0, !193, !DIExpression(), !196)
    #dbg_value(i32 %1, !194, !DIExpression(), !196)
  %3 = srem i32 %0, %1, !dbg !197
    #dbg_value(i32 %3, !195, !DIExpression(), !196)
  %4 = icmp eq i32 %3, 0, !dbg !198
  %5 = sub nsw i32 %1, %3, !dbg !200
  %6 = select i1 %4, i32 0, i32 %5, !dbg !200
  %7 = add nsw i32 %6, %0, !dbg !200
    #dbg_value(i32 %7, !193, !DIExpression(), !196)
  ret i32 %7, !dbg !201
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 4) i32 @BtlUtil_AngleToSector(float noundef %0) local_unnamed_addr #0 !dbg !202 {
    #dbg_value(float %0, !206, !DIExpression(), !207)
  %2 = fcmp olt float %0, 0xC002D97C60000000, !dbg !208
  br i1 %2, label %10, label %3, !dbg !210

3:                                                ; preds = %1
  %4 = fcmp olt float %0, 0xBFE921FB40000000, !dbg !211
  br i1 %4, label %10, label %5, !dbg !213

5:                                                ; preds = %3
  %6 = fcmp olt float %0, 0x3FE921FB40000000, !dbg !214
  br i1 %6, label %10, label %7, !dbg !216

7:                                                ; preds = %5
  %8 = fcmp olt float %0, 0x4002D97C60000000, !dbg !217
  %9 = select i1 %8, i32 3, i32 1, !dbg !207
  br label %10, !dbg !207

10:                                               ; preds = %7, %5, %3, %1
  %11 = phi i32 [ 0, %5 ], [ 1, %1 ], [ 2, %3 ], [ %9, %7 ], !dbg !207
  ret i32 %11, !dbg !219
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChar_GetCount() local_unnamed_addr #6 !dbg !220 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !223
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !225
  br i1 %2, label %5, label %3, !dbg !226

3:                                                ; preds = %0
  %4 = load i32, ptr addrspace(271) %1, align 4, !dbg !227
  br label %5, !dbg !228

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ 0, %0 ], !dbg !229
  ret i32 %6, !dbg !230
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChar_Get(i32 noundef %0) local_unnamed_addr #6 !dbg !231 {
    #dbg_value(i32 %0, !293, !DIExpression(), !294)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !295
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !296
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !296
  %5 = getelementptr inbounds %struct.BtlCharGetChr, ptr addrspace(271) %4, i32 %0, !dbg !297
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !298
  ret ptr %6, !dbg !299
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChar_FindByObjId(i32 noundef %0) local_unnamed_addr #7 !dbg !300 {
    #dbg_value(i32 %0, !302, !DIExpression(), !308)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !309
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !311
  br i1 %3, label %21, label %4, !dbg !312

4:                                                ; preds = %1
  %5 = load i32, ptr addrspace(271) %2, align 4
    #dbg_value(i32 0, !303, !DIExpression(), !308)
  %6 = icmp sgt i32 %5, 0, !dbg !313
  br i1 %6, label %7, label %21, !dbg !314

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !315
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4
  br label %13, !dbg !314

10:                                               ; preds = %13
  %11 = add nuw nsw i32 %14, 1, !dbg !317
    #dbg_value(i32 %11, !303, !DIExpression(), !308)
  %12 = icmp eq i32 %11, %5, !dbg !318
  br i1 %12, label %21, label %13, !dbg !319, !llvm.loop !320

13:                                               ; preds = %7, %10
  %14 = phi i32 [ 0, %7 ], [ %11, %10 ]
    #dbg_value(i32 %14, !303, !DIExpression(), !308)
    #dbg_value(i32 %14, !293, !DIExpression(), !323)
  %15 = getelementptr inbounds nuw %struct.BtlCharGetChr, ptr addrspace(271) %9, i32 %14, !dbg !324
    #dbg_value(ptr addrspace(271) %15, !304, !DIExpression(), !325)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !326
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !326
  %18 = icmp eq i32 %17, %0, !dbg !328
    #dbg_value(i32 %14, !303, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !308)
  br i1 %18, label %19, label %10

19:                                               ; preds = %13
  %20 = addrspacecast ptr addrspace(271) %15 to ptr
  br label %21, !dbg !329

21:                                               ; preds = %10, %19, %4, %1
  %22 = phi ptr [ null, %1 ], [ %20, %19 ], [ null, %4 ], [ null, %10 ], !dbg !308
  ret ptr %22, !dbg !329
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChar_FindBySide(i32 noundef %0) local_unnamed_addr #7 !dbg !330 {
    #dbg_value(i32 %0, !332, !DIExpression(), !337)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !338
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !340
  br i1 %3, label %30, label %4, !dbg !341

4:                                                ; preds = %1
  %5 = icmp sgt i32 %0, 1, !dbg !342
  %6 = load i32, ptr addrspace(271) %2, align 4
  br i1 %5, label %12, label %7, !dbg !344

7:                                                ; preds = %4
    #dbg_value(i32 0, !333, !DIExpression(), !337)
  %8 = icmp sgt i32 %6, 0, !dbg !345
  br i1 %8, label %9, label %30, !dbg !346

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !347
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4
  br label %22, !dbg !346

12:                                               ; preds = %4
  %13 = icmp slt i32 %0, %6, !dbg !349
  br i1 %13, label %14, label %30, !dbg !351

14:                                               ; preds = %12
    #dbg_value(i32 %0, !293, !DIExpression(), !352)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !354
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !354
  %17 = getelementptr inbounds nuw %struct.BtlCharGetChr, ptr addrspace(271) %16, i32 %0, !dbg !355
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !356
  br label %30, !dbg !357

19:                                               ; preds = %22
  %20 = add nuw nsw i32 %23, 1, !dbg !358
    #dbg_value(i32 %20, !333, !DIExpression(), !337)
  %21 = icmp eq i32 %20, %6, !dbg !359
  br i1 %21, label %30, label %22, !dbg !360, !llvm.loop !361

22:                                               ; preds = %9, %19
  %23 = phi i32 [ 0, %9 ], [ %20, %19 ]
    #dbg_value(i32 %23, !333, !DIExpression(), !337)
    #dbg_value(i32 %23, !293, !DIExpression(), !364)
  %24 = getelementptr inbounds nuw %struct.BtlCharGetChr, ptr addrspace(271) %11, i32 %23, !dbg !365
    #dbg_value(ptr addrspace(271) %24, !334, !DIExpression(), !366)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !367
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !367
  %27 = icmp eq i32 %26, %0, !dbg !369
    #dbg_value(i32 %23, !333, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !337)
  br i1 %27, label %28, label %19

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %24 to ptr
  br label %30, !dbg !370

30:                                               ; preds = %19, %28, %7, %14, %12, %1
  %31 = phi ptr [ null, %12 ], [ null, %1 ], [ %18, %14 ], [ %29, %28 ], [ null, %7 ], [ null, %19 ], !dbg !337
  ret ptr %31, !dbg !370
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlChar_GetObj(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !371 {
    #dbg_value(ptr %0, !376, !DIExpression(), !377)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !378
  %3 = load i32, ptr %2, align 4, !dbg !378
  %4 = tail call ptr @BtlObj_Get(i32 noundef %3) #11, !dbg !379
  ret ptr %4, !dbg !380
}

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @BtlChar_GetPos(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #0 !dbg !384 {
    #dbg_value(ptr %0, !388, !DIExpression(), !389)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !390
  ret ptr %2, !dbg !391
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlChar_GetPad(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !392 {
    #dbg_value(ptr %0, !454, !DIExpression(), !455)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !456
  %3 = load i32, ptr %2, align 4, !dbg !456
  %4 = tail call ptr @Port_Pad(i32 noundef %3) #11, !dbg !457
  ret ptr %4, !dbg !458
}

; Function Attrs: noimplicitfloat
declare !dbg !459 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFrozen(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !462 {
    #dbg_value(ptr %0, !466, !DIExpression(), !467)
  %2 = load i32, ptr %0, align 4, !dbg !468
  %3 = tail call i32 @Port_FusionConsumedActor(i32 noundef %2) #11, !dbg !471
  %4 = icmp eq i32 %3, 0, !dbg !472
  br i1 %4, label %5, label %10, !dbg !473

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4896, !dbg !474
  %7 = load i32, ptr %6, align 4, !dbg !474
  %8 = icmp sgt i32 %7, 0, !dbg !475
  %9 = zext i1 %8 to i32, !dbg !476
  br label %10, !dbg !477

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 1, %1 ], !dbg !467
  ret i32 %11, !dbg !478
}

; Function Attrs: noimplicitfloat
declare !dbg !479 dso_local i32 @Port_FusionConsumedActor(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFree(ptr noundef %0) local_unnamed_addr #2 !dbg !482 {
    #dbg_value(ptr %0, !484, !DIExpression(), !485)
    #dbg_value(ptr %0, !486, !DIExpression(), !489)
  %2 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #11, !dbg !492
  %3 = load i32, ptr %2, align 4, !dbg !493
  %4 = icmp sgt i32 %3, 0, !dbg !494
  br i1 %4, label %5, label %13, !dbg !495

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 190) #11, !dbg !496
  %7 = icmp eq i32 %6, 0, !dbg !497
  br i1 %7, label %8, label %13, !dbg !498

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !499
  %10 = load i32, ptr %9, align 4, !dbg !499
  %11 = icmp slt i32 %10, 1, !dbg !500
  %12 = zext i1 %11 to i32, !dbg !501
  br label %13, !dbg !502

13:                                               ; preds = %1, %5, %8
  %14 = phi i32 [ %12, %8 ], [ 0, %5 ], [ 0, %1 ], !dbg !485
  ret i32 %14, !dbg !503
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsDead(ptr noundef %0) local_unnamed_addr #2 !dbg !487 {
    #dbg_value(ptr %0, !486, !DIExpression(), !504)
  %2 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #11, !dbg !505
  %3 = load i32, ptr %2, align 4, !dbg !506
  %4 = icmp slt i32 %3, 1, !dbg !507
  %5 = zext i1 %4 to i32, !dbg !508
  ret i32 %5, !dbg !509
}

; Function Attrs: noimplicitfloat
declare !dbg !510 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !513 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestMemberUnk70(ptr noundef %0) local_unnamed_addr #2 !dbg !526 {
    #dbg_value(ptr %0, !528, !DIExpression(), !529)
  %2 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #11, !dbg !530
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !531
  %4 = load i32, ptr %3, align 4, !dbg !531
  %5 = icmp ne i32 %4, 0, !dbg !532
  %6 = zext i1 %5 to i32, !dbg !533
  ret i32 %6, !dbg !534
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChar_GetFrame() local_unnamed_addr #6 !dbg !535 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !536
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !537
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !538
  ret i32 %3, !dbg !539
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483646, 2147483647) i32 @BtlChar_FrameMod(i32 noundef %0) local_unnamed_addr #6 !dbg !540 {
    #dbg_value(i32 %0, !544, !DIExpression(), !545)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 1), !dbg !546
    #dbg_value(i32 %2, !544, !DIExpression(), !545)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !548
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !549
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !549
  %6 = srem i32 %5, %2, !dbg !550
  ret i32 %6, !dbg !551
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 150889) i32 @BtlChar_Rand() local_unnamed_addr #2 !dbg !552 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !558
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !559
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !560
  %4 = zext i32 %3 to i64, !dbg !561
    #dbg_value(i64 %4, !554, !DIExpression(), !562)
  %5 = mul nuw nsw i64 %4, 714025, !dbg !563
  %6 = add nuw nsw i64 %5, 4096, !dbg !564
  %7 = urem i64 %6, 150889, !dbg !565
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !566
    #dbg_value(i32 %8, !557, !DIExpression(), !562)
  %9 = tail call i32 @BtlChars_IsTimeStopped() #11, !dbg !567
  %10 = icmp eq i32 %9, 0, !dbg !569
  br i1 %10, label %11, label %14, !dbg !570

11:                                               ; preds = %0
  %12 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !571
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !573
  store i32 %8, ptr addrspace(271) %13, align 4, !dbg !574
  br label %14, !dbg !575

14:                                               ; preds = %11, %0
  ret i32 %8, !dbg !576
}

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlChar_RandF() local_unnamed_addr #2 !dbg !578 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !581
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !583
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !584
  %4 = zext i32 %3 to i64, !dbg !585
    #dbg_value(i64 %4, !554, !DIExpression(), !586)
  %5 = mul nuw nsw i64 %4, 714025, !dbg !587
  %6 = add nuw nsw i64 %5, 4096, !dbg !588
  %7 = urem i64 %6, 150889, !dbg !589
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !590
    #dbg_value(i32 %8, !557, !DIExpression(), !586)
  %9 = tail call i32 @BtlChars_IsTimeStopped() #11, !dbg !591
  %10 = icmp eq i32 %9, 0, !dbg !592
  br i1 %10, label %11, label %14, !dbg !593

11:                                               ; preds = %0
  %12 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !594
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !595
  store i32 %8, ptr addrspace(271) %13, align 4, !dbg !596
  br label %14, !dbg !597

14:                                               ; preds = %0, %11
  %15 = uitofp nneg i32 %8 to float, !dbg !598
  %16 = fdiv float %15, 1.508890e+05, !dbg !599
  ret float %16, !dbg !600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2 !dbg !601 {
  %1 = tail call i32 @Battle_GetStage() #11, !dbg !604
    #dbg_value(i32 %1, !603, !DIExpression(), !605)
  switch i32 %1, label %2 [
    i32 27, label %9
    i32 4, label %9
  ], !dbg !606

2:                                                ; preds = %0
  %3 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %1) #11, !dbg !608
  %4 = icmp eq i32 %3, 0, !dbg !609
  br i1 %4, label %5, label %9, !dbg !610

5:                                                ; preds = %2
  %6 = tail call i32 @PortStages_ImportedArena(i32 noundef %1) #11, !dbg !611
  %7 = icmp eq i32 %6, 1, !dbg !612
  %8 = zext i1 %7 to i32, !dbg !613
  br label %9, !dbg !614

9:                                                ; preds = %2, %5, %0, %0
  %10 = phi i32 [ 1, %0 ], [ 1, %0 ], [ 1, %2 ], [ %8, %5 ], !dbg !605
  ret i32 %10, !dbg !615
}

; Function Attrs: noimplicitfloat
declare !dbg !616 dso_local i32 @Battle_GetStage() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local i32 @PortStages_IsOtherWorldTournament(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !619 dso_local i32 @PortStages_ImportedArena(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlChar_RingOutHeight() local_unnamed_addr #2 !dbg !620 {
  %1 = tail call i32 @Battle_GetStage() #11, !dbg !621
  %2 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %1) #11, !dbg !623
  %3 = icmp eq i32 %2, 0, !dbg !624
  br i1 %3, label %4, label %8, !dbg !625

4:                                                ; preds = %0
  %5 = tail call i32 @Battle_GetStage() #11, !dbg !626
  %6 = tail call i32 @PortStages_ImportedArena(i32 noundef %5) #11, !dbg !628
  %7 = icmp eq i32 %6, 1, !dbg !629
  br i1 %7, label %8, label %12, !dbg !630

8:                                                ; preds = %4, %0
  %9 = phi float [ 0x3F75555540000000, %0 ], [ 0x3F88EEA2E0000000, %4 ]
  %10 = tail call float @BtlStage_GetRadius() #11, !dbg !631
  %11 = fmul float %10, %9, !dbg !631
  br label %12, !dbg !632

12:                                               ; preds = %8, %4
  %13 = phi float [ -1.000000e+01, %4 ], [ %11, %8 ], !dbg !631
  ret float %13, !dbg !632
}

; Function Attrs: noimplicitfloat
declare !dbg !633 dso_local float @BtlStage_GetRadius() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlChar_RingOutFallLimit(float noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !634 {
    #dbg_value(float %0, !638, !DIExpression(), !641)
    #dbg_value(i32 %1, !639, !DIExpression(), !641)
  %3 = tail call i32 @Battle_GetStage() #11, !dbg !642
  %4 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %3) #11, !dbg !644
  %5 = icmp eq i32 %4, 0, !dbg !645
  br i1 %5, label %6, label %10, !dbg !646

6:                                                ; preds = %2
  %7 = tail call i32 @Battle_GetStage() #11, !dbg !647
  %8 = tail call i32 @PortStages_ImportedArena(i32 noundef %7) #11, !dbg !648
  %9 = icmp eq i32 %8, 1, !dbg !649
  br i1 %9, label %10, label %14, !dbg !650

10:                                               ; preds = %6, %2
  %11 = phi float [ 0x3F75555540000000, %2 ], [ 0x3F88EEA2E0000000, %6 ]
  %12 = tail call float @BtlStage_GetRadius() #11, !dbg !651
  %13 = fmul float %11, %12, !dbg !651
  br label %14, !dbg !652

14:                                               ; preds = %6, %10
  %15 = phi float [ -1.000000e+01, %6 ], [ %13, %10 ], !dbg !651
    #dbg_value(float %15, !640, !DIExpression(), !641)
  %16 = tail call i32 @Battle_GetStage() #11, !dbg !653
  %17 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %16) #11, !dbg !655
  %18 = icmp ne i32 %17, 0, !dbg !656
  %19 = fcmp ogt float %0, %15
  %20 = select i1 %18, i1 %19, i1 false, !dbg !657
  br i1 %20, label %21, label %26, !dbg !657

21:                                               ; preds = %14
  %22 = tail call float @BtlStage_GetBottom() #11, !dbg !658
  %23 = fcmp olt float %0, %22, !dbg !659
  br i1 %23, label %24, label %26, !dbg !660

24:                                               ; preds = %21
  %25 = fadd float %0, 1.000000e+00, !dbg !661
  br label %36, !dbg !663

26:                                               ; preds = %21, %14
  %27 = tail call i32 @Battle_GetStage() #11, !dbg !664
  %28 = tail call i32 @PortStages_ImportedArena(i32 noundef %27) #11, !dbg !666
  %29 = icmp eq i32 %28, 1, !dbg !667
  %30 = select i1 %29, i1 %19, i1 false, !dbg !668
  br i1 %30, label %31, label %36, !dbg !668

31:                                               ; preds = %26
  %32 = tail call float @BtlStage_GetBottom() #11, !dbg !669
  %33 = fcmp olt float %0, %32, !dbg !670
  br i1 %33, label %34, label %36, !dbg !671

34:                                               ; preds = %31
  %35 = fadd float %0, 1.000000e+00, !dbg !672
  br label %36, !dbg !673

36:                                               ; preds = %26, %31, %34, %24
  %37 = phi float [ %25, %24 ], [ %35, %34 ], [ %15, %31 ], [ %15, %26 ], !dbg !641
  ret float %37, !dbg !674
}

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local float @BtlStage_GetBottom() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlChar_RingOutIntroHalfWidth() local_unnamed_addr #2 !dbg !676 {
  %1 = tail call i32 @Battle_GetStage() #11, !dbg !677
  %2 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %1) #11, !dbg !679
  %3 = icmp eq i32 %2, 0, !dbg !680
  br i1 %3, label %7, label %4, !dbg !681

4:                                                ; preds = %0
  %5 = tail call float @BtlStage_GetRadius() #11, !dbg !682
  %6 = fmul float %5, 0x3FD7555540000000, !dbg !684
  br label %7, !dbg !685

7:                                                ; preds = %0, %4
  %8 = phi float [ %6, %4 ], [ 1.850000e+02, %0 ], !dbg !686
  ret float %8, !dbg !687
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_AddStageTimer(float noundef %0) local_unnamed_addr #2 !dbg !688 {
    #dbg_value(float %0, !692, !DIExpression(), !694)
    #dbg_value(i32 poison, !693, !DIExpression(), !694)
  %2 = tail call i32 @Battle_GetStage() #11, !dbg !695
    #dbg_value(i32 %2, !603, !DIExpression(), !698)
  switch i32 %2, label %3 [
    i32 27, label %9
    i32 4, label %9
  ], !dbg !699

3:                                                ; preds = %1
  %4 = tail call i32 @PortStages_IsOtherWorldTournament(i32 noundef %2) #11, !dbg !700
  %5 = icmp eq i32 %4, 0, !dbg !701
  br i1 %5, label %6, label %9, !dbg !702

6:                                                ; preds = %3
  %7 = tail call i32 @PortStages_ImportedArena(i32 noundef %2) #11, !dbg !703
  %8 = icmp eq i32 %7, 1, !dbg !704
  br label %9, !dbg !705

9:                                                ; preds = %1, %1, %3, %6
  %10 = phi i1 [ true, %1 ], [ true, %1 ], [ true, %3 ], [ %8, %6 ], !dbg !698
  %11 = load ptr addrspace(271), ptr @gBtlChars, align 4
  %12 = icmp ne ptr addrspace(271) %11, null
  %13 = select i1 %10, i1 %12, i1 false, !dbg !706
  br i1 %13, label %14, label %21, !dbg !706

14:                                               ; preds = %9
  %15 = fmul float %0, 3.000000e+01, !dbg !707
  %16 = fptosi float %15 to i32, !dbg !708
    #dbg_value(i32 %16, !693, !DIExpression(), !694)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !709
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !709
  %19 = add nsw i32 %18, %16, !dbg !711
    #dbg_value(i32 %19, !179, !DIExpression(), !712)
    #dbg_value(i32 150, !180, !DIExpression(), !712)
  %20 = tail call noundef i32 @llvm.smin.i32(i32 %19, i32 150), !dbg !714
  store i32 %20, ptr addrspace(271) %17, align 4, !dbg !715
  br label %21, !dbg !716

21:                                               ; preds = %14, %9
  ret void, !dbg !717
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetVibration(ptr noundef captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #1 !dbg !718 {
    #dbg_value(ptr %0, !722, !DIExpression(), !727)
    #dbg_value(float %1, !723, !DIExpression(), !727)
    #dbg_value(float %2, !724, !DIExpression(), !727)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5584, !dbg !728
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !729
    #dbg_value(ptr addrspace(271) %5, !725, !DIExpression(), !727)
  %6 = fcmp ogt float %1, 1.000000e+00, !dbg !730
  %7 = select i1 %6, float 1.000000e+00, float %1, !dbg !732
    #dbg_value(float %7, !723, !DIExpression(), !727)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !733
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !733
  %10 = icmp slt i32 %9, 1, !dbg !735
  br i1 %10, label %15, label %11, !dbg !736

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !737
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !737
  %14 = fcmp olt float %13, %7, !dbg !738
  br i1 %14, label %15, label %19, !dbg !739

15:                                               ; preds = %11, %3
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !740
  store float %7, ptr addrspace(271) %16, align 4, !dbg !742
  %17 = fmul float %2, 3.000000e+01, !dbg !743
  %18 = fptosi float %17 to i32, !dbg !744
  store i32 %18, ptr addrspace(271) %8, align 4, !dbg !745
  br label %19, !dbg !746

19:                                               ; preds = %15, %11
  ret void, !dbg !747
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetSmallVibration(ptr noundef captures(none) %0, float noundef %1) local_unnamed_addr #1 !dbg !748 {
    #dbg_value(ptr %0, !752, !DIExpression(), !756)
    #dbg_value(float %1, !753, !DIExpression(), !756)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5584, !dbg !757
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !758
    #dbg_value(ptr addrspace(271) %4, !754, !DIExpression(), !756)
  %5 = fmul float %1, 3.000000e+01, !dbg !759
  %6 = fptosi float %5 to i32, !dbg !760
    #dbg_value(i32 %6, !755, !DIExpression(), !756)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !761
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !761
  %9 = icmp slt i32 %8, %6, !dbg !763
  br i1 %9, label %10, label %11, !dbg !764

10:                                               ; preds = %2
  store i32 %6, ptr addrspace(271) %7, align 4, !dbg !765
  br label %11, !dbg !767

11:                                               ; preds = %10, %2
  ret void, !dbg !768
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_Vibrate(ptr noundef captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #1 !dbg !769 {
    #dbg_value(ptr %0, !771, !DIExpression(), !774)
    #dbg_value(float %1, !772, !DIExpression(), !774)
    #dbg_value(float %2, !773, !DIExpression(), !774)
    #dbg_value(ptr %0, !722, !DIExpression(), !775)
    #dbg_value(float %1, !723, !DIExpression(), !775)
    #dbg_value(float %2, !724, !DIExpression(), !775)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5584, !dbg !777
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !778
    #dbg_value(ptr addrspace(271) %5, !725, !DIExpression(), !775)
  %6 = fcmp ogt float %1, 1.000000e+00, !dbg !779
  %7 = select i1 %6, float 1.000000e+00, float %1, !dbg !780
    #dbg_value(float %7, !723, !DIExpression(), !775)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !781
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !781
  %10 = icmp slt i32 %9, 1, !dbg !782
  br i1 %10, label %18, label %11, !dbg !783

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !784
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !784
  %14 = fcmp olt float %13, %7, !dbg !785
  br i1 %14, label %18, label %15, !dbg !786

15:                                               ; preds = %11
  %16 = fmul float %2, 3.000000e+01, !dbg !787
  %17 = fptosi float %16 to i32, !dbg !789
  br label %22, !dbg !786

18:                                               ; preds = %11, %3
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !790
  store float %7, ptr addrspace(271) %19, align 4, !dbg !791
  %20 = fmul float %2, 3.000000e+01, !dbg !792
  %21 = fptosi float %20 to i32, !dbg !793
  store i32 %21, ptr addrspace(271) %8, align 4, !dbg !794
  br label %22, !dbg !795

22:                                               ; preds = %15, %18
  %23 = phi i32 [ %17, %15 ], [ %21, %18 ], !dbg !789
    #dbg_value(ptr %0, !752, !DIExpression(), !796)
    #dbg_value(float %2, !753, !DIExpression(), !796)
    #dbg_value(ptr addrspace(271) %5, !754, !DIExpression(), !796)
    #dbg_value(i32 %23, !755, !DIExpression(), !796)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !797
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !797
  %26 = icmp slt i32 %25, %23, !dbg !798
  br i1 %26, label %27, label %28, !dbg !799

27:                                               ; preds = %22
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !800
  br label %28, !dbg !801

28:                                               ; preds = %22, %27
  ret void, !dbg !802
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateVibration(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !803 {
    #dbg_value(ptr %0, !807, !DIExpression(), !819)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5584, !dbg !820
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !821
    #dbg_value(ptr addrspace(271) %3, !808, !DIExpression(), !819)
  %4 = tail call i32 @BattleReplay_IsActive() #11, !dbg !822
  %5 = icmp eq i32 %4, 0, !dbg !823
  br i1 %5, label %9, label %6, !dbg !824

6:                                                ; preds = %1
  %7 = tail call i32 @Port_RumbleTest() #11, !dbg !825
  %8 = icmp eq i32 %7, 0, !dbg !826
  br i1 %8, label %13, label %9, !dbg !827

9:                                                ; preds = %6, %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !828
  %11 = load i32, ptr %10, align 4, !dbg !828
  %12 = icmp eq i32 %11, 0, !dbg !829
  br i1 %12, label %16, label %13, !dbg !830

13:                                               ; preds = %9, %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !831
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !833
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !834
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !835
  br label %60, !dbg !836

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !837
  %18 = load i32, ptr %17, align 4, !dbg !838
    #dbg_value(i32 %18, !809, !DIExpression(), !839)
    #dbg_value(i32 0, !812, !DIExpression(), !839)
    #dbg_value(float 0.000000e+00, !813, !DIExpression(), !839)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !840
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !840
  %21 = icmp sgt i32 %20, 0, !dbg !841
  br i1 %21, label %22, label %38, !dbg !842

22:                                               ; preds = %16
    #dbg_value(float 5.000000e-01, !816, !DIExpression(), !843)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !844
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !844
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !845
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !845
  %27 = sitofp i32 %26 to float, !dbg !846
  %28 = fmul float %27, 0x4042D97C60000000, !dbg !847
  %29 = fdiv float %28, 3.000000e+01, !dbg !848
  %30 = tail call float @Port_sinf(float noundef %29) #11, !dbg !849
  %31 = fmul float %30, 5.000000e-01, !dbg !850
  %32 = fadd float %31, 5.000000e-01, !dbg !851
  %33 = fmul float %32, 5.000000e-01, !dbg !852
  %34 = fadd float %33, 5.000000e-01, !dbg !853
  %35 = fmul float %24, %34, !dbg !854
    #dbg_value(float %35, !813, !DIExpression(), !839)
  %36 = load i32, ptr addrspace(271) %25, align 4, !dbg !855
  %37 = add nsw i32 %36, 1, !dbg !856
  store i32 %37, ptr addrspace(271) %25, align 4, !dbg !857
  br label %40, !dbg !858

38:                                               ; preds = %16
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !859
  store i32 0, ptr addrspace(271) %39, align 4, !dbg !861
  br label %40

40:                                               ; preds = %38, %22
  %41 = phi float [ %35, %22 ], [ 0.000000e+00, %38 ], !dbg !839
    #dbg_value(float %41, !813, !DIExpression(), !839)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !862
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !862
  %44 = icmp sgt i32 %43, 0, !dbg !864
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !865
  br i1 %44, label %46, label %51, !dbg !866

46:                                               ; preds = %40
  %47 = load i32, ptr addrspace(271) %45, align 4, !dbg !867
  %48 = and i32 %47, 1, !dbg !869
  %49 = xor i32 %48, 1, !dbg !870
    #dbg_value(i32 %49, !812, !DIExpression(), !839)
  %50 = add nsw i32 %47, 1, !dbg !871
  br label %51, !dbg !872

51:                                               ; preds = %40, %46
  %52 = phi i32 [ %50, %46 ], [ 0, %40 ]
  %53 = phi i32 [ %49, %46 ], [ 0, %40 ], !dbg !839
  store i32 %52, ptr addrspace(271) %45, align 4, !dbg !865
    #dbg_value(i32 %53, !812, !DIExpression(), !839)
  tail call void @Pad_AddVibration(i32 noundef %18, i32 noundef %53, float noundef %41) #11, !dbg !873
  %54 = load i32, ptr addrspace(271) %19, align 4, !dbg !874
    #dbg_value(i32 %54, !814, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !839)
  %55 = load i32, ptr addrspace(271) %42, align 4, !dbg !875
    #dbg_value(i32 %55, !815, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !839)
  %56 = tail call i32 @llvm.smax.i32(i32 %54, i32 1), !dbg !876
  %57 = add nsw i32 %56, -1, !dbg !876
    #dbg_value(i32 %57, !814, !DIExpression(), !839)
  %58 = tail call i32 @llvm.smax.i32(i32 %55, i32 1), !dbg !878
  %59 = add nsw i32 %58, -1, !dbg !878
    #dbg_value(i32 %59, !815, !DIExpression(), !839)
  store i32 %57, ptr addrspace(271) %19, align 4, !dbg !880
  store i32 %59, ptr addrspace(271) %42, align 4, !dbg !881
  br label %60

60:                                               ; preds = %51, %13
  ret void, !dbg !882
}

; Function Attrs: noimplicitfloat
declare !dbg !883 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !884 dso_local i32 @Port_RumbleTest() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !885 dso_local float @Port_sinf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !886 dso_local void @Pad_AddVibration(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChar_GetVoiceEntry(i32 noundef %0) local_unnamed_addr #6 !dbg !889 {
    #dbg_value(i32 %0, !902, !DIExpression(), !903)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !904
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !905
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !905
  %5 = getelementptr inbounds %struct.BtlVoiceEntry, ptr addrspace(271) %4, i32 %0, !dbg !906
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !907
  ret ptr %6, !dbg !908
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !909 {
    #dbg_value(ptr %0, !913, !DIExpression(), !920)
    #dbg_value(i32 %1, !914, !DIExpression(), !920)
    #dbg_value(ptr %0, !376, !DIExpression(), !921)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !923
  %4 = load i32, ptr %3, align 4, !dbg !923
  %5 = tail call ptr @BtlObj_Get(i32 noundef %4) #11, !dbg !924
    #dbg_value(ptr addrspace(271) poison, !915, !DIExpression(), !920)
    #dbg_value(ptr %0, !486, !DIExpression(), !925)
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #11, !dbg !928
  %7 = load i32, ptr %6, align 4, !dbg !929
  %8 = icmp sgt i32 %7, 0, !dbg !930
  br i1 %8, label %9, label %61, !dbg !931

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4976, !dbg !932
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 5204, !dbg !934
  %12 = sext i32 %1 to i64, !dbg !935
  %13 = getelementptr inbounds i32, ptr %11, i64 %12, !dbg !935
  %14 = load i32, ptr %13, align 4, !dbg !935
  %15 = icmp sgt i32 %14, 0, !dbg !936
  br i1 %15, label %61, label %16, !dbg !937

16:                                               ; preds = %9
  %17 = tail call i32 @Battle_GetMode() #11, !dbg !938
  %18 = icmp eq i32 %17, 1, !dbg !940
  %19 = icmp sgt i32 %1, 13
  %20 = and i1 %19, %18, !dbg !941
  br i1 %20, label %21, label %25, !dbg !941

21:                                               ; preds = %16
  %22 = icmp samesign ult i32 %1, 17, !dbg !942
  %23 = icmp eq i32 %1, 34
  %24 = or i1 %22, %23, !dbg !945
  br i1 %24, label %61, label %25, !dbg !945

25:                                               ; preds = %21, %16
    #dbg_value(i32 %1, !902, !DIExpression(), !946)
  %26 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !948
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !949
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !949
  %29 = getelementptr inbounds %struct.BtlVoiceEntry, ptr addrspace(271) %28, i32 %1, !dbg !950
    #dbg_value(ptr addrspace(271) %29, !917, !DIExpression(), !920)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2, !dbg !951
  %31 = load i16, ptr addrspace(271) %30, align 2, !dbg !951
  %32 = icmp sgt i16 %31, 1, !dbg !953
  br i1 %32, label %33, label %47, !dbg !954

33:                                               ; preds = %25
  %34 = zext nneg i16 %31 to i32, !dbg !955
  %35 = load i16, ptr addrspace(271) %29, align 4, !dbg !956
  %36 = sext i16 %35 to i32, !dbg !958
  %37 = add nsw i32 %34, -1, !dbg !959
    #dbg_value(i32 %37, !544, !DIExpression(), !960)
    #dbg_value(i32 %37, !544, !DIExpression(), !960)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 20, !dbg !962
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !962
  %40 = srem i32 %39, %37, !dbg !963
  %41 = add nsw i32 %40, %36, !dbg !964
    #dbg_value(i32 %41, !919, !DIExpression(), !920)
  %42 = getelementptr inbounds i32, ptr %10, i64 %12, !dbg !965
  %43 = load i32, ptr %42, align 4, !dbg !965
  %44 = icmp sge i32 %41, %43, !dbg !967
  %45 = zext i1 %44 to i32, !dbg !968
  %46 = add nsw i32 %41, %45, !dbg !968
  br label %50, !dbg !968

47:                                               ; preds = %25
  %48 = load i16, ptr addrspace(271) %29, align 4, !dbg !969
  %49 = sext i16 %48 to i32, !dbg !971
    #dbg_value(i32 %49, !919, !DIExpression(), !920)
  br label %50

50:                                               ; preds = %33, %47
  %51 = phi i32 [ %49, %47 ], [ %46, %33 ], !dbg !972
    #dbg_value(i32 %51, !919, !DIExpression(), !920)
  %52 = icmp slt i32 %1, 15, !dbg !973
  br i1 %52, label %53, label %54, !dbg !975

53:                                               ; preds = %50
  tail call void @BtlCharSnd_PlayOwn(ptr noundef nonnull %0, i32 noundef %51) #11, !dbg !976
  tail call void @BtlObj_SetSubState(ptr noundef %5, i32 noundef 4, i32 noundef 0) #11, !dbg !978
  br label %55, !dbg !979

54:                                               ; preds = %50
  tail call void @BtlCharSnd_PlayVoice(ptr noundef nonnull %0, i32 noundef %51) #11, !dbg !980
  tail call void @BtlObj_SetSubState(ptr noundef %5, i32 noundef 2, i32 noundef %51) #11, !dbg !982
  br label %55

55:                                               ; preds = %54, %53
  %56 = getelementptr inbounds i32, ptr %10, i64 %12, !dbg !983
  store i32 %51, ptr %56, align 4, !dbg !984
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !985
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !985
  %59 = fmul float %58, 3.000000e+01, !dbg !986
  %60 = fptosi float %59 to i32, !dbg !987
  store i32 %60, ptr %13, align 4, !dbg !988
  br label %61, !dbg !989

61:                                               ; preds = %21, %9, %2, %55
  ret void, !dbg !990
}

; Function Attrs: noimplicitfloat
declare !dbg !991 dso_local i32 @Battle_GetMode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local void @BtlCharSnd_PlayOwn(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local void @BtlCharSnd_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_StopVoiceOnFlag(ptr noundef %0) local_unnamed_addr #2 !dbg !997 {
    #dbg_value(ptr %0, !999, !DIExpression(), !1000)
  %2 = tail call i32 @Battle_GetMode() #11, !dbg !1001
  %3 = icmp eq i32 %2, 1, !dbg !1003
  br i1 %3, label %4, label %7, !dbg !1004

4:                                                ; preds = %1
  %5 = tail call i32 @BtlScript_IsTextShown() #11, !dbg !1005
  %6 = icmp eq i32 %5, 0, !dbg !1008
  br i1 %6, label %7, label %16, !dbg !1009

7:                                                ; preds = %4, %1
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 297) #11, !dbg !1010
  %9 = icmp eq i32 %8, 0, !dbg !1012
  br i1 %9, label %16, label %10, !dbg !1013

10:                                               ; preds = %7
  %11 = load i32, ptr %0, align 4, !dbg !1014
  %12 = tail call i32 @Voice_IsStopped(i32 noundef %11) #11, !dbg !1015
  %13 = icmp eq i32 %12, 0, !dbg !1016
  br i1 %13, label %14, label %16, !dbg !1017

14:                                               ; preds = %10
  %15 = load i32, ptr %0, align 4, !dbg !1018
  tail call void @Voice_Stop(i32 noundef %15) #11, !dbg !1020
  br label %16, !dbg !1021

16:                                               ; preds = %4, %14, %10, %7
  ret void, !dbg !1022
}

; Function Attrs: noimplicitfloat
declare !dbg !1023 dso_local i32 @BtlScript_IsTextShown() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local i32 @Voice_IsStopped(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local void @Voice_Stop(i32 noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_TickVoiceTimers(ptr noundef captures(none) %0) local_unnamed_addr #8 !dbg !1028 {
    #dbg_value(ptr %0, !1030, !DIExpression(), !1032)
    #dbg_value(i32 0, !1031, !DIExpression(), !1032)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5204
    #dbg_value(i32 0, !1031, !DIExpression(), !1032)
  br label %3, !dbg !1033

3:                                                ; preds = %24, %1
  %4 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %4, !1031, !DIExpression(), !1032)
  %5 = getelementptr inbounds nuw i32, ptr %2, i64 %4, !dbg !1034
  %6 = load i32, ptr %5, align 4, !dbg !1034
  %7 = icmp sgt i32 %6, 0, !dbg !1038
  br i1 %7, label %8, label %10, !dbg !1039

8:                                                ; preds = %3
  %9 = add nsw i32 %6, -1, !dbg !1040
  store i32 %9, ptr %5, align 4, !dbg !1042
  br label %10, !dbg !1043

10:                                               ; preds = %3, %8
    #dbg_value(i64 %4, !1031, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1032)
  %11 = getelementptr inbounds nuw i32, ptr %2, i64 %4, !dbg !1034
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1034
  %13 = load i32, ptr %12, align 4, !dbg !1034
  %14 = icmp sgt i32 %13, 0, !dbg !1044
  br i1 %14, label %15, label %17, !dbg !1045

15:                                               ; preds = %10
  %16 = add nsw i32 %13, -1, !dbg !1046
  store i32 %16, ptr %12, align 4, !dbg !1047
  br label %17, !dbg !1043

17:                                               ; preds = %15, %10
    #dbg_value(i64 %4, !1031, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1032)
  %18 = getelementptr inbounds nuw i32, ptr %2, i64 %4, !dbg !1034
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !1034
  %20 = load i32, ptr %19, align 4, !dbg !1034
  %21 = icmp sgt i32 %20, 0, !dbg !1048
  br i1 %21, label %22, label %24, !dbg !1049

22:                                               ; preds = %17
  %23 = add nsw i32 %20, -1, !dbg !1050
  store i32 %23, ptr %19, align 4, !dbg !1051
  br label %24, !dbg !1043

24:                                               ; preds = %22, %17
  %25 = add nuw nsw i64 %4, 3, !dbg !1052
    #dbg_value(i64 %25, !1031, !DIExpression(), !1032)
  %26 = icmp eq i64 %25, 57, !dbg !1053
  br i1 %26, label %27, label %3, !dbg !1054, !llvm.loop !1055

27:                                               ; preds = %24
  ret void, !dbg !1058
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlayVoiceSingle(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1059 {
    #dbg_value(ptr %0, !1061, !DIExpression(), !1064)
    #dbg_value(i32 %1, !1062, !DIExpression(), !1064)
    #dbg_value(i32 %1, !902, !DIExpression(), !1065)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1067
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !1068
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1068
  %6 = getelementptr inbounds %struct.BtlVoiceEntry, ptr addrspace(271) %5, i32 %1, !dbg !1069
    #dbg_value(ptr addrspace(271) %6, !1063, !DIExpression(), !1064)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2, !dbg !1070
  %8 = load i16, ptr addrspace(271) %7, align 2, !dbg !1070
  %9 = icmp slt i16 %8, 2, !dbg !1072
  br i1 %9, label %10, label %13, !dbg !1073

10:                                               ; preds = %2
  %11 = load i16, ptr addrspace(271) %6, align 4, !dbg !1074
  %12 = sext i16 %11 to i32, !dbg !1076
  tail call void @BtlCharSnd_StopOwn(ptr noundef %0, i32 noundef %12) #11, !dbg !1077
  br label %13, !dbg !1078

13:                                               ; preds = %10, %2
  ret void, !dbg !1079
}

; Function Attrs: noimplicitfloat
declare !dbg !1080 dso_local void @BtlCharSnd_StopOwn(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_FusionRosterReady() local_unnamed_addr #9 !dbg !1081 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1082
  %2 = icmp ne ptr addrspace(271) %1, null, !dbg !1083
  %3 = zext i1 %2 to i32, !dbg !1084
  ret i32 %3, !dbg !1085
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!2 = !{!3, !6}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !7)
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "BtlUtil_WrapAngle", scope: !17, file: !17, line: 39, type: !18, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !20, keyInstructions: true)
!17 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/btl_char_get.c", directory: "/tmp")
!18 = !DISubroutineType(types: !19)
!19 = !{!3, !3}
!20 = !{!21}
!21 = !DILocalVariable(name: "a", arg: 1, scope: !16, file: !17, line: 39, type: !3)
!22 = !DILocation(line: 0, scope: !16)
!23 = !DILocation(line: 40, column: 11, scope: !24, atomGroup: 1, atomRank: 2)
!24 = distinct !DILexicalBlock(scope: !16, file: !17, line: 40, column: 9)
!25 = !DILocation(line: 40, column: 11, scope: !24, atomGroup: 1, atomRank: 1)
!26 = !DILocation(line: 43, column: 11, scope: !27, atomGroup: 3, atomRank: 2)
!27 = distinct !DILexicalBlock(scope: !16, file: !17, line: 43, column: 9)
!28 = !DILocation(line: 43, column: 11, scope: !27, atomGroup: 3, atomRank: 1)
!29 = !DILocation(line: 46, column: 5, scope: !16, atomGroup: 5, atomRank: 1)
!30 = distinct !DISubprogram(name: "BtlUtil_WrapAngles", scope: !17, file: !17, line: 50, type: !31, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !42, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{null, !33, !33}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !35, line: 13, baseType: !36)
!35 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !35, line: 8, size: 128, elements: !37)
!37 = !{!38, !39, !40, !41}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !36, file: !35, line: 9, baseType: !5, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !36, file: !35, line: 10, baseType: !5, size: 32, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !36, file: !35, line: 11, baseType: !5, size: 32, offset: 64)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !36, file: !35, line: 12, baseType: !5, size: 32, offset: 96)
!42 = !{!43, !44}
!43 = !DILocalVariable(name: "dst", arg: 1, scope: !30, file: !17, line: 50, type: !33)
!44 = !DILocalVariable(name: "src", arg: 2, scope: !30, file: !17, line: 50, type: !33)
!45 = !DILocation(line: 0, scope: !30)
!46 = !DILocation(line: 51, column: 37, scope: !30)
!47 = !DILocation(line: 0, scope: !16, inlinedAt: !48)
!48 = distinct !DILocation(line: 51, column: 14, scope: !30)
!49 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !48, atomGroup: 1, atomRank: 2)
!50 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !48, atomGroup: 1, atomRank: 1)
!51 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !48, atomGroup: 3, atomRank: 2)
!52 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !48, atomGroup: 3, atomRank: 1)
!53 = !DILocation(line: 51, column: 12, scope: !30, atomGroup: 1, atomRank: 1)
!54 = !DILocation(line: 52, column: 37, scope: !30)
!55 = !DILocation(line: 0, scope: !16, inlinedAt: !56)
!56 = distinct !DILocation(line: 52, column: 14, scope: !30)
!57 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !56, atomGroup: 1, atomRank: 2)
!58 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !56, atomGroup: 1, atomRank: 1)
!59 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !56, atomGroup: 3, atomRank: 2)
!60 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !56, atomGroup: 3, atomRank: 1)
!61 = !DILocation(line: 52, column: 10, scope: !30)
!62 = !DILocation(line: 52, column: 12, scope: !30, atomGroup: 2, atomRank: 1)
!63 = !DILocation(line: 53, column: 37, scope: !30)
!64 = !DILocation(line: 0, scope: !16, inlinedAt: !65)
!65 = distinct !DILocation(line: 53, column: 14, scope: !30)
!66 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !65, atomGroup: 1, atomRank: 2)
!67 = !DILocation(line: 40, column: 11, scope: !24, inlinedAt: !65, atomGroup: 1, atomRank: 1)
!68 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !65, atomGroup: 3, atomRank: 2)
!69 = !DILocation(line: 43, column: 11, scope: !27, inlinedAt: !65, atomGroup: 3, atomRank: 1)
!70 = !DILocation(line: 53, column: 10, scope: !30)
!71 = !DILocation(line: 53, column: 12, scope: !30, atomGroup: 3, atomRank: 1)
!72 = !DILocation(line: 54, column: 19, scope: !30)
!73 = !DILocation(line: 54, column: 19, scope: !30, atomGroup: 4, atomRank: 2)
!74 = !DILocation(line: 54, column: 10, scope: !30)
!75 = !DILocation(line: 54, column: 12, scope: !30, atomGroup: 4, atomRank: 1)
!76 = !DILocation(line: 55, column: 1, scope: !30, atomGroup: 5, atomRank: 1)
!77 = distinct !DISubprogram(name: "BtlUtil_LengthXZ", scope: !17, file: !17, line: 58, type: !78, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !80, keyInstructions: true)
!78 = !DISubroutineType(types: !79)
!79 = !{!3, !33}
!80 = !{!81}
!81 = !DILocalVariable(name: "v", arg: 1, scope: !77, file: !17, line: 58, type: !33)
!82 = !DILocation(line: 0, scope: !77)
!83 = !DILocation(line: 59, column: 26, scope: !77)
!84 = !DILocation(line: 59, column: 28, scope: !77)
!85 = !DILocation(line: 59, column: 40, scope: !77)
!86 = !DILocation(line: 59, column: 42, scope: !77)
!87 = !DILocation(line: 59, column: 35, scope: !77)
!88 = !DILocation(line: 59, column: 12, scope: !77, atomGroup: 1, atomRank: 2)
!89 = !DILocation(line: 59, column: 5, scope: !77, atomGroup: 1, atomRank: 1)
!90 = !DISubprogram(name: "Port_sqrtf", scope: !17, file: !17, line: 16, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{!5, !3}
!93 = distinct !DISubprogram(name: "BtlUtil_ApproachF", scope: !17, file: !17, line: 63, type: !94, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !96, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{!3, !3, !3, !3}
!96 = !{!97, !98, !99}
!97 = !DILocalVariable(name: "cur", arg: 1, scope: !93, file: !17, line: 63, type: !3)
!98 = !DILocalVariable(name: "target", arg: 2, scope: !93, file: !17, line: 63, type: !3)
!99 = !DILocalVariable(name: "step", arg: 3, scope: !93, file: !17, line: 63, type: !3)
!100 = !DILocation(line: 0, scope: !93)
!101 = !DILocation(line: 64, column: 12, scope: !93, atomGroup: 1, atomRank: 2)
!102 = !DILocation(line: 65, column: 13, scope: !103)
!103 = distinct !DILexicalBlock(scope: !93, file: !17, line: 65, column: 9)
!104 = !DILocation(line: 65, column: 20, scope: !103, atomGroup: 2, atomRank: 2)
!105 = !DILocation(line: 65, column: 20, scope: !103, atomGroup: 2, atomRank: 1)
!106 = !DILocation(line: 68, column: 13, scope: !107, atomGroup: 4, atomRank: 2)
!107 = distinct !DILexicalBlock(scope: !103, file: !17, line: 67, column: 12)
!108 = !DILocation(line: 69, column: 22, scope: !109, atomGroup: 5, atomRank: 2)
!109 = distinct !DILexicalBlock(scope: !107, file: !17, line: 69, column: 13)
!110 = !DILocation(line: 69, column: 13, scope: !109, atomGroup: 5, atomRank: 1)
!111 = !DILocation(line: 71, column: 9, scope: !112)
!112 = distinct !DILexicalBlock(scope: !109, file: !17, line: 69, column: 30)
!113 = !DILocation(line: 0, scope: !103)
!114 = !DILocation(line: 73, column: 5, scope: !93, atomGroup: 7, atomRank: 1)
!115 = distinct !DISubprogram(name: "BtlUtil_Approach", scope: !17, file: !17, line: 77, type: !116, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !120, keyInstructions: true)
!116 = !DISubroutineType(types: !117)
!117 = !{!118, !118, !118, !118}
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !119)
!119 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!120 = !{!121, !122, !123}
!121 = !DILocalVariable(name: "cur", arg: 1, scope: !115, file: !17, line: 77, type: !118)
!122 = !DILocalVariable(name: "target", arg: 2, scope: !115, file: !17, line: 77, type: !118)
!123 = !DILocalVariable(name: "step", arg: 3, scope: !115, file: !17, line: 77, type: !118)
!124 = !DILocation(line: 0, scope: !115)
!125 = !DILocation(line: 78, column: 12, scope: !115, atomGroup: 1, atomRank: 2)
!126 = !DILocation(line: 79, column: 13, scope: !127)
!127 = distinct !DILexicalBlock(scope: !115, file: !17, line: 79, column: 9)
!128 = !DILocation(line: 79, column: 20, scope: !127, atomGroup: 2, atomRank: 2)
!129 = !DILocation(line: 79, column: 20, scope: !127, atomGroup: 2, atomRank: 1)
!130 = !DILocation(line: 86, column: 5, scope: !115, atomGroup: 7, atomRank: 1)
!131 = distinct !DISubprogram(name: "BtlUtil_ClampF", scope: !17, file: !17, line: 90, type: !94, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !132, keyInstructions: true)
!132 = !{!133, !134, !135}
!133 = !DILocalVariable(name: "v", arg: 1, scope: !131, file: !17, line: 90, type: !3)
!134 = !DILocalVariable(name: "lo", arg: 2, scope: !131, file: !17, line: 90, type: !3)
!135 = !DILocalVariable(name: "hi", arg: 3, scope: !131, file: !17, line: 90, type: !3)
!136 = !DILocation(line: 0, scope: !131)
!137 = !DILocation(line: 91, column: 11, scope: !138, atomGroup: 1, atomRank: 2)
!138 = distinct !DILexicalBlock(scope: !131, file: !17, line: 91, column: 9)
!139 = !DILocation(line: 91, column: 11, scope: !138, atomGroup: 1, atomRank: 1)
!140 = !DILocation(line: 94, column: 12, scope: !141, atomGroup: 3, atomRank: 2)
!141 = distinct !DILexicalBlock(scope: !131, file: !17, line: 94, column: 9)
!142 = !DILocation(line: 94, column: 12, scope: !141, atomGroup: 3, atomRank: 1)
!143 = !DILocation(line: 97, column: 5, scope: !131, atomGroup: 5, atomRank: 1)
!144 = distinct !DISubprogram(name: "BtlUtil_MinF", scope: !17, file: !17, line: 101, type: !145, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !147, keyInstructions: true)
!145 = !DISubroutineType(types: !146)
!146 = !{!3, !3, !3}
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "a", arg: 1, scope: !144, file: !17, line: 101, type: !3)
!149 = !DILocalVariable(name: "b", arg: 2, scope: !144, file: !17, line: 101, type: !3)
!150 = !DILocation(line: 0, scope: !144)
!151 = !DILocation(line: 102, column: 11, scope: !152, atomGroup: 1, atomRank: 2)
!152 = distinct !DILexicalBlock(scope: !144, file: !17, line: 102, column: 9)
!153 = !DILocation(line: 102, column: 11, scope: !152, atomGroup: 1, atomRank: 1)
!154 = !DILocation(line: 105, column: 5, scope: !144, atomGroup: 3, atomRank: 1)
!155 = distinct !DISubprogram(name: "BtlUtil_MaxF", scope: !17, file: !17, line: 109, type: !145, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !156, keyInstructions: true)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "a", arg: 1, scope: !155, file: !17, line: 109, type: !3)
!158 = !DILocalVariable(name: "b", arg: 2, scope: !155, file: !17, line: 109, type: !3)
!159 = !DILocation(line: 0, scope: !155)
!160 = !DILocation(line: 110, column: 11, scope: !161, atomGroup: 1, atomRank: 2)
!161 = distinct !DILexicalBlock(scope: !155, file: !17, line: 110, column: 9)
!162 = !DILocation(line: 110, column: 11, scope: !161, atomGroup: 1, atomRank: 1)
!163 = !DILocation(line: 113, column: 5, scope: !155, atomGroup: 3, atomRank: 1)
!164 = distinct !DISubprogram(name: "BtlUtil_Clamp", scope: !17, file: !17, line: 117, type: !116, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !165, keyInstructions: true)
!165 = !{!166, !167, !168}
!166 = !DILocalVariable(name: "v", arg: 1, scope: !164, file: !17, line: 117, type: !118)
!167 = !DILocalVariable(name: "lo", arg: 2, scope: !164, file: !17, line: 117, type: !118)
!168 = !DILocalVariable(name: "hi", arg: 3, scope: !164, file: !17, line: 117, type: !118)
!169 = !DILocation(line: 0, scope: !164)
!170 = !DILocation(line: 118, column: 11, scope: !171, atomGroup: 1, atomRank: 1)
!171 = distinct !DILexicalBlock(scope: !164, file: !17, line: 118, column: 9)
!172 = !DILocation(line: 121, column: 12, scope: !173, atomGroup: 3, atomRank: 1)
!173 = distinct !DILexicalBlock(scope: !164, file: !17, line: 121, column: 9)
!174 = !DILocation(line: 124, column: 5, scope: !164, atomGroup: 5, atomRank: 1)
!175 = distinct !DISubprogram(name: "BtlUtil_Min", scope: !17, file: !17, line: 128, type: !176, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !178, keyInstructions: true)
!176 = !DISubroutineType(types: !177)
!177 = !{!118, !118, !118}
!178 = !{!179, !180}
!179 = !DILocalVariable(name: "a", arg: 1, scope: !175, file: !17, line: 128, type: !118)
!180 = !DILocalVariable(name: "b", arg: 2, scope: !175, file: !17, line: 128, type: !118)
!181 = !DILocation(line: 0, scope: !175)
!182 = !DILocation(line: 129, column: 12, scope: !175, atomGroup: 2, atomRank: 1)
!183 = !DILocation(line: 129, column: 5, scope: !175, atomGroup: 1, atomRank: 1)
!184 = distinct !DISubprogram(name: "BtlUtil_Max", scope: !17, file: !17, line: 133, type: !176, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !185, keyInstructions: true)
!185 = !{!186, !187}
!186 = !DILocalVariable(name: "a", arg: 1, scope: !184, file: !17, line: 133, type: !118)
!187 = !DILocalVariable(name: "b", arg: 2, scope: !184, file: !17, line: 133, type: !118)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 134, column: 12, scope: !184, atomGroup: 2, atomRank: 1)
!190 = !DILocation(line: 134, column: 5, scope: !184, atomGroup: 1, atomRank: 1)
!191 = distinct !DISubprogram(name: "BtlUtil_RoundUp", scope: !17, file: !17, line: 138, type: !176, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !192, keyInstructions: true)
!192 = !{!193, !194, !195}
!193 = !DILocalVariable(name: "n", arg: 1, scope: !191, file: !17, line: 138, type: !118)
!194 = !DILocalVariable(name: "unit", arg: 2, scope: !191, file: !17, line: 138, type: !118)
!195 = !DILocalVariable(name: "r", scope: !191, file: !17, line: 139, type: !118)
!196 = !DILocation(line: 0, scope: !191)
!197 = !DILocation(line: 139, column: 15, scope: !191, atomGroup: 1, atomRank: 2)
!198 = !DILocation(line: 141, column: 11, scope: !199, atomGroup: 2, atomRank: 2)
!199 = distinct !DILexicalBlock(scope: !191, file: !17, line: 141, column: 9)
!200 = !DILocation(line: 141, column: 11, scope: !199, atomGroup: 2, atomRank: 1)
!201 = !DILocation(line: 144, column: 5, scope: !191, atomGroup: 5, atomRank: 1)
!202 = distinct !DISubprogram(name: "BtlUtil_AngleToSector", scope: !17, file: !17, line: 148, type: !203, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !205, keyInstructions: true)
!203 = !DISubroutineType(types: !204)
!204 = !{!118, !3}
!205 = !{!206}
!206 = !DILocalVariable(name: "a", arg: 1, scope: !202, file: !17, line: 148, type: !3)
!207 = !DILocation(line: 0, scope: !202)
!208 = !DILocation(line: 149, column: 11, scope: !209, atomGroup: 1, atomRank: 2)
!209 = distinct !DILexicalBlock(scope: !202, file: !17, line: 149, column: 9)
!210 = !DILocation(line: 149, column: 11, scope: !209, atomGroup: 1, atomRank: 1)
!211 = !DILocation(line: 152, column: 11, scope: !212, atomGroup: 3, atomRank: 2)
!212 = distinct !DILexicalBlock(scope: !202, file: !17, line: 152, column: 9)
!213 = !DILocation(line: 152, column: 11, scope: !212, atomGroup: 3, atomRank: 1)
!214 = !DILocation(line: 155, column: 11, scope: !215, atomGroup: 5, atomRank: 2)
!215 = distinct !DILexicalBlock(scope: !202, file: !17, line: 155, column: 9)
!216 = !DILocation(line: 155, column: 11, scope: !215, atomGroup: 5, atomRank: 1)
!217 = !DILocation(line: 158, column: 11, scope: !218, atomGroup: 7, atomRank: 2)
!218 = distinct !DILexicalBlock(scope: !202, file: !17, line: 158, column: 9)
!219 = !DILocation(line: 162, column: 1, scope: !202, atomGroup: 10, atomRank: 1)
!220 = distinct !DISubprogram(name: "BtlChar_GetCount", scope: !17, file: !17, line: 165, type: !221, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{!118}
!223 = !DILocation(line: 168, column: 8, scope: !224)
!224 = distinct !DILexicalBlock(scope: !220, file: !17, line: 168, column: 8)
!225 = !DILocation(line: 168, column: 17, scope: !224, atomGroup: 1, atomRank: 2)
!226 = !DILocation(line: 168, column: 17, scope: !224, atomGroup: 1, atomRank: 1)
!227 = !DILocation(line: 170, column: 23, scope: !220, atomGroup: 3, atomRank: 2)
!228 = !DILocation(line: 170, column: 5, scope: !220, atomGroup: 3, atomRank: 1)
!229 = !DILocation(line: 0, scope: !220)
!230 = !DILocation(line: 171, column: 1, scope: !220, atomGroup: 4, atomRank: 1)
!231 = distinct !DISubprogram(name: "BtlChar_Get", scope: !17, file: !17, line: 174, type: !232, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !292, keyInstructions: true)
!232 = !DISubroutineType(types: !233)
!233 = !{!234, !118}
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 64)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharGetChr", file: !236, line: 63, baseType: !237)
!236 = !DIFile(filename: "include/battle/btl_char_get.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharGetChr", file: !236, line: 46, size: 45056, elements: !238)
!238 = !{!239, !240, !241, !242, !243, !244, !250, !251, !255, !256, !260, !261, !265, !274, !278, !288}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !237, file: !236, line: 47, baseType: !118, size: 32)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !237, file: !236, line: 48, baseType: !118, size: 32, offset: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !237, file: !236, line: 49, baseType: !118, size: 32, offset: 64)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !237, file: !236, line: 50, baseType: !118, size: 32, offset: 96)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !237, file: !236, line: 51, baseType: !34, size: 128, offset: 128)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !237, file: !236, line: 52, baseType: !245, size: 32256, offset: 256)
!245 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 32256, elements: !248)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !247)
!247 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!248 = !{!249}
!249 = !DISubrange(count: 4032)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !237, file: !236, line: 53, baseType: !118, size: 32, offset: 32512)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !237, file: !236, line: 54, baseType: !252, size: 5280, offset: 32544)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 5280, elements: !253)
!253 = !{!254}
!254 = !DISubrange(count: 660)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "injectOn", scope: !237, file: !236, line: 55, baseType: !118, size: 32, offset: 37824)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unk127C", scope: !237, file: !236, line: 56, baseType: !257, size: 1312, offset: 37856)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 1312, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 164)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !237, file: !236, line: 57, baseType: !118, size: 32, offset: 39168)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk1324", scope: !237, file: !236, line: 58, baseType: !262, size: 608, offset: 39200)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 608, elements: !263)
!263 = !{!264}
!264 = !DISubrange(count: 76)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "voice", scope: !237, file: !236, line: 59, baseType: !266, size: 3648, offset: 39808)
!266 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharVoice", file: !236, line: 29, baseType: !267)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharVoice", file: !236, line: 26, size: 3648, elements: !268)
!268 = !{!269, !273}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !267, file: !236, line: 27, baseType: !270, size: 1824)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 1824, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 57)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !267, file: !236, line: 28, baseType: !270, size: 1824, offset: 1824)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk1538", scope: !237, file: !236, line: 60, baseType: !275, size: 1216, offset: 43456)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 1216, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 152)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "vib", scope: !237, file: !236, line: 61, baseType: !279, size: 192, offset: 44672)
!279 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharVib", file: !236, line: 23, baseType: !280)
!280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharVib", file: !236, line: 16, size: 192, elements: !281)
!281 = !{!282, !283, !284, !285, !286, !287}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !280, file: !236, line: 17, baseType: !118, size: 32)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !280, file: !236, line: 18, baseType: !3, size: 32, offset: 32)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !280, file: !236, line: 19, baseType: !118, size: 32, offset: 64)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "smallTime", scope: !280, file: !236, line: 20, baseType: !118, size: 32, offset: 96)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !280, file: !236, line: 21, baseType: !118, size: 32, offset: 128)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "toggle", scope: !280, file: !236, line: 22, baseType: !118, size: 32, offset: 160)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "unk15E8", scope: !237, file: !236, line: 62, baseType: !289, size: 192, offset: 44864)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 192, elements: !290)
!290 = !{!291}
!291 = !DISubrange(count: 24)
!292 = !{!293}
!293 = !DILocalVariable(name: "i", arg: 1, scope: !231, file: !17, line: 174, type: !118)
!294 = !DILocation(line: 0, scope: !231)
!295 = !DILocation(line: 175, column: 13, scope: !231)
!296 = !DILocation(line: 175, column: 24, scope: !231)
!297 = !DILocation(line: 175, column: 13, scope: !231, atomGroup: 1, atomRank: 3)
!298 = !DILocation(line: 175, column: 12, scope: !231, atomGroup: 1, atomRank: 2)
!299 = !DILocation(line: 175, column: 5, scope: !231, atomGroup: 1, atomRank: 1)
!300 = distinct !DISubprogram(name: "BtlChar_FindByObjId", scope: !17, file: !17, line: 179, type: !232, scopeLine: 179, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !301, keyInstructions: true)
!301 = !{!302, !303, !304}
!302 = !DILocalVariable(name: "objId", arg: 1, scope: !300, file: !17, line: 179, type: !118)
!303 = !DILocalVariable(name: "i", scope: !300, file: !17, line: 180, type: !118)
!304 = !DILocalVariable(name: "chr", scope: !305, file: !17, line: 186, type: !307)
!305 = distinct !DILexicalBlock(scope: !306, file: !17, line: 185, column: 46)
!306 = distinct !DILexicalBlock(scope: !300, file: !17, line: 185, column: 5)
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 32)
!308 = !DILocation(line: 0, scope: !300)
!309 = !DILocation(line: 182, column: 9, scope: !310)
!310 = distinct !DILexicalBlock(scope: !300, file: !17, line: 182, column: 9)
!311 = !DILocation(line: 182, column: 19, scope: !310, atomGroup: 1, atomRank: 2)
!312 = !DILocation(line: 182, column: 19, scope: !310, atomGroup: 1, atomRank: 1)
!313 = !DILocation(line: 185, column: 19, scope: !306, atomGroup: 28, atomRank: 1)
!314 = !DILocation(line: 185, column: 5, scope: !300, atomGroup: 29, atomRank: 1)
!315 = !DILocation(line: 175, column: 24, scope: !231, inlinedAt: !316)
!316 = distinct !DILocation(line: 186, column: 46, scope: !305)
!317 = !DILocation(line: 185, column: 42, scope: !306, atomGroup: 9, atomRank: 2)
!318 = !DILocation(line: 185, column: 19, scope: !306, atomGroup: 4, atomRank: 1)
!319 = !DILocation(line: 185, column: 5, scope: !300, atomGroup: 5, atomRank: 1)
!320 = distinct !{!320, !321, !322}
!321 = !DILocation(line: 185, column: 5, scope: !300)
!322 = !DILocation(line: 191, column: 5, scope: !300)
!323 = !DILocation(line: 0, scope: !231, inlinedAt: !316)
!324 = !DILocation(line: 175, column: 13, scope: !231, inlinedAt: !316, atomGroup: 1, atomRank: 3)
!325 = !DILocation(line: 0, scope: !305)
!326 = !DILocation(line: 188, column: 18, scope: !327)
!327 = distinct !DILexicalBlock(scope: !305, file: !17, line: 188, column: 13)
!328 = !DILocation(line: 188, column: 24, scope: !327, atomGroup: 7, atomRank: 2)
!329 = !DILocation(line: 193, column: 1, scope: !300, atomGroup: 12, atomRank: 1)
!330 = distinct !DISubprogram(name: "BtlChar_FindBySide", scope: !17, file: !17, line: 196, type: !232, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !331, keyInstructions: true)
!331 = !{!332, !333, !334}
!332 = !DILocalVariable(name: "side", arg: 1, scope: !330, file: !17, line: 196, type: !118)
!333 = !DILocalVariable(name: "i", scope: !330, file: !17, line: 197, type: !118)
!334 = !DILocalVariable(name: "chr", scope: !335, file: !17, line: 212, type: !307)
!335 = distinct !DILexicalBlock(scope: !336, file: !17, line: 211, column: 46)
!336 = distinct !DILexicalBlock(scope: !330, file: !17, line: 211, column: 5)
!337 = !DILocation(line: 0, scope: !330)
!338 = !DILocation(line: 199, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !330, file: !17, line: 199, column: 9)
!340 = !DILocation(line: 199, column: 19, scope: !339, atomGroup: 1, atomRank: 2)
!341 = !DILocation(line: 199, column: 19, scope: !339, atomGroup: 1, atomRank: 1)
!342 = !DILocation(line: 207, column: 14, scope: !343, atomGroup: 3, atomRank: 2)
!343 = distinct !DILexicalBlock(scope: !330, file: !17, line: 207, column: 9)
!344 = !DILocation(line: 207, column: 14, scope: !343, atomGroup: 3, atomRank: 1)
!345 = !DILocation(line: 211, column: 19, scope: !336, atomGroup: 30, atomRank: 1)
!346 = !DILocation(line: 211, column: 5, scope: !330, atomGroup: 31, atomRank: 1)
!347 = !DILocation(line: 175, column: 24, scope: !231, inlinedAt: !348)
!348 = distinct !DILocation(line: 212, column: 46, scope: !335)
!349 = !DILocation(line: 208, column: 21, scope: !350, atomGroup: 5, atomRank: 2)
!350 = distinct !DILexicalBlock(scope: !343, file: !17, line: 207, column: 20)
!351 = !DILocation(line: 208, column: 16, scope: !350, atomGroup: 5, atomRank: 1)
!352 = !DILocation(line: 0, scope: !231, inlinedAt: !353)
!353 = distinct !DILocation(line: 208, column: 44, scope: !350)
!354 = !DILocation(line: 175, column: 24, scope: !231, inlinedAt: !353)
!355 = !DILocation(line: 175, column: 13, scope: !231, inlinedAt: !353, atomGroup: 1, atomRank: 3)
!356 = !DILocation(line: 175, column: 12, scope: !231, inlinedAt: !353, atomGroup: 1, atomRank: 2)
!357 = !DILocation(line: 208, column: 16, scope: !350)
!358 = !DILocation(line: 211, column: 42, scope: !336, atomGroup: 12, atomRank: 2)
!359 = !DILocation(line: 211, column: 19, scope: !336, atomGroup: 7, atomRank: 1)
!360 = !DILocation(line: 211, column: 5, scope: !330, atomGroup: 8, atomRank: 1)
!361 = distinct !{!361, !362, !363}
!362 = !DILocation(line: 211, column: 5, scope: !330)
!363 = !DILocation(line: 217, column: 5, scope: !330)
!364 = !DILocation(line: 0, scope: !231, inlinedAt: !348)
!365 = !DILocation(line: 175, column: 13, scope: !231, inlinedAt: !348, atomGroup: 1, atomRank: 3)
!366 = !DILocation(line: 0, scope: !335)
!367 = !DILocation(line: 214, column: 18, scope: !368)
!368 = distinct !DILexicalBlock(scope: !335, file: !17, line: 214, column: 13)
!369 = !DILocation(line: 214, column: 23, scope: !368, atomGroup: 10, atomRank: 2)
!370 = !DILocation(line: 219, column: 1, scope: !330, atomGroup: 15, atomRank: 1)
!371 = distinct !DISubprogram(name: "BtlChar_GetObj", scope: !17, file: !17, line: 222, type: !372, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !375, keyInstructions: true)
!372 = !DISubroutineType(types: !373)
!373 = !{!374, !234}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!375 = !{!376}
!376 = !DILocalVariable(name: "chr", arg: 1, scope: !371, file: !17, line: 222, type: !234)
!377 = !DILocation(line: 0, scope: !371)
!378 = !DILocation(line: 223, column: 28, scope: !371)
!379 = !DILocation(line: 223, column: 12, scope: !371, atomGroup: 1, atomRank: 2)
!380 = !DILocation(line: 223, column: 5, scope: !371, atomGroup: 1, atomRank: 1)
!381 = !DISubprogram(name: "BtlObj_Get", scope: !17, file: !17, line: 18, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{!374, !118}
!384 = distinct !DISubprogram(name: "BtlChar_GetPos", scope: !17, file: !17, line: 227, type: !385, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !387, keyInstructions: true)
!385 = !DISubroutineType(types: !386)
!386 = !{!33, !234}
!387 = !{!388}
!388 = !DILocalVariable(name: "chr", arg: 1, scope: !384, file: !17, line: 227, type: !234)
!389 = !DILocation(line: 0, scope: !384)
!390 = !DILocation(line: 228, column: 18, scope: !384, atomGroup: 1, atomRank: 2)
!391 = !DILocation(line: 228, column: 5, scope: !384, atomGroup: 1, atomRank: 1)
!392 = distinct !DISubprogram(name: "BtlChar_GetPad", scope: !17, file: !17, line: 232, type: !393, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !453, keyInstructions: true)
!393 = !DISubroutineType(types: !394)
!394 = !{!395, !234}
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !396, size: 64)
!396 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !397, line: 129, baseType: !398)
!397 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !397, line: 93, size: 3584, align: 128, elements: !399)
!399 = !{!400, !404, !405, !406, !407, !411, !412, !416, !417, !420, !424, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !436, !437, !438, !439, !440, !441, !442, !443, !444, !445, !446, !447, !448, !449}
!400 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !398, file: !397, line: 94, baseType: !401, size: 2048)
!401 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 2048, elements: !402)
!402 = !{!403}
!403 = !DISubrange(count: 256)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !398, file: !397, line: 95, baseType: !118, size: 32, offset: 2048)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !398, file: !397, line: 96, baseType: !118, size: 32, offset: 2080)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !398, file: !397, line: 97, baseType: !118, size: 32, offset: 2112)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !398, file: !397, line: 98, baseType: !408, size: 32, offset: 2144)
!408 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 32, elements: !409)
!409 = !{!410}
!410 = !DISubrange(count: 4)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !398, file: !397, line: 99, baseType: !118, size: 32, offset: 2176)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !398, file: !397, line: 100, baseType: !413, size: 144, offset: 2208)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 144, elements: !414)
!414 = !{!415}
!415 = !DISubrange(count: 18)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !398, file: !397, line: 101, baseType: !118, size: 32, offset: 2368)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !398, file: !397, line: 102, baseType: !418, size: 16, offset: 2400)
!418 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !419)
!419 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !398, file: !397, line: 103, baseType: !421, size: 16, offset: 2416)
!421 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 16, elements: !422)
!422 = !{!423}
!423 = !DISubrange(count: 2)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !398, file: !397, line: 104, baseType: !425, size: 64, offset: 2432)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !422)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !398, file: !397, line: 105, baseType: !425, size: 64, offset: 2496)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !398, file: !397, line: 106, baseType: !118, size: 32, offset: 2560)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !398, file: !397, line: 107, baseType: !118, size: 32, offset: 2592)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !398, file: !397, line: 108, baseType: !6, size: 32, offset: 2624)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !398, file: !397, line: 109, baseType: !6, size: 32, offset: 2656)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !398, file: !397, line: 110, baseType: !6, size: 32, offset: 2688)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !398, file: !397, line: 111, baseType: !6, size: 32, offset: 2720)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !398, file: !397, line: 112, baseType: !118, size: 32, offset: 2752)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !398, file: !397, line: 113, baseType: !6, size: 32, offset: 2784)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !398, file: !397, line: 114, baseType: !3, size: 32, offset: 2816)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !398, file: !397, line: 115, baseType: !118, size: 32, offset: 2848)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !398, file: !397, line: 116, baseType: !289, size: 192, offset: 2880)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !398, file: !397, line: 117, baseType: !118, size: 32, offset: 3072)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !398, file: !397, line: 118, baseType: !118, size: 32, offset: 3104)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !398, file: !397, line: 119, baseType: !6, size: 32, offset: 3136)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !398, file: !397, line: 120, baseType: !6, size: 32, offset: 3168)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !398, file: !397, line: 121, baseType: !6, size: 32, offset: 3200)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !398, file: !397, line: 122, baseType: !118, size: 32, offset: 3232)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !398, file: !397, line: 123, baseType: !6, size: 32, offset: 3264)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !398, file: !397, line: 124, baseType: !118, size: 32, offset: 3296)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !398, file: !397, line: 125, baseType: !118, size: 32, offset: 3328)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !398, file: !397, line: 126, baseType: !425, size: 64, offset: 3360)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !398, file: !397, line: 127, baseType: !425, size: 64, offset: 3424)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !398, file: !397, line: 128, baseType: !450, size: 96, offset: 3488)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 96, elements: !451)
!451 = !{!452}
!452 = !DISubrange(count: 12)
!453 = !{!454}
!454 = !DILocalVariable(name: "chr", arg: 1, scope: !392, file: !17, line: 232, type: !234)
!455 = !DILocation(line: 0, scope: !392)
!456 = !DILocation(line: 234, column: 26, scope: !392)
!457 = !DILocation(line: 234, column: 12, scope: !392, atomGroup: 1, atomRank: 2)
!458 = !DILocation(line: 234, column: 5, scope: !392, atomGroup: 1, atomRank: 1)
!459 = !DISubprogram(name: "Port_Pad", scope: !397, file: !397, line: 137, type: !460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!460 = !DISubroutineType(types: !461)
!461 = !{!395, !118}
!462 = distinct !DISubprogram(name: "BtlChar_IsFrozen", scope: !17, file: !17, line: 241, type: !463, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !465, keyInstructions: true)
!463 = !DISubroutineType(types: !464)
!464 = !{!118, !234}
!465 = !{!466}
!466 = !DILocalVariable(name: "chr", arg: 1, scope: !462, file: !17, line: 241, type: !234)
!467 = !DILocation(line: 0, scope: !462)
!468 = !DILocation(line: 243, column: 80, scope: !469)
!469 = distinct !DILexicalBlock(scope: !470, file: !17, line: 243, column: 50)
!470 = distinct !DILexicalBlock(scope: !462, file: !17, line: 243, column: 5)
!471 = !DILocation(line: 243, column: 50, scope: !469)
!472 = !DILocation(line: 243, column: 50, scope: !469, atomGroup: 1, atomRank: 2)
!473 = !DILocation(line: 243, column: 50, scope: !469, atomGroup: 1, atomRank: 1)
!474 = !DILocation(line: 246, column: 17, scope: !462)
!475 = !DILocation(line: 246, column: 24, scope: !462, atomGroup: 3, atomRank: 3)
!476 = !DILocation(line: 246, column: 24, scope: !462, atomGroup: 3, atomRank: 2)
!477 = !DILocation(line: 246, column: 5, scope: !462, atomGroup: 3, atomRank: 1)
!478 = !DILocation(line: 247, column: 1, scope: !462, atomGroup: 4, atomRank: 1)
!479 = !DISubprogram(name: "Port_FusionConsumedActor", scope: !17, file: !17, line: 243, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = !DISubroutineType(types: !481)
!481 = !{!119, !119}
!482 = distinct !DISubprogram(name: "BtlChar_IsFree", scope: !17, file: !17, line: 250, type: !463, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !483, keyInstructions: true)
!483 = !{!484}
!484 = !DILocalVariable(name: "chr", arg: 1, scope: !482, file: !17, line: 250, type: !234)
!485 = !DILocation(line: 0, scope: !482)
!486 = !DILocalVariable(name: "chr", arg: 1, scope: !487, file: !17, line: 258, type: !234)
!487 = distinct !DISubprogram(name: "BtlChar_IsDead", scope: !17, file: !17, line: 258, type: !463, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !488, keyInstructions: true)
!488 = !{!486}
!489 = !DILocation(line: 0, scope: !487, inlinedAt: !490)
!490 = distinct !DILocation(line: 251, column: 9, scope: !491)
!491 = distinct !DILexicalBlock(scope: !482, file: !17, line: 251, column: 9)
!492 = !DILocation(line: 259, column: 12, scope: !487, inlinedAt: !490)
!493 = !DILocation(line: 259, column: 43, scope: !487, inlinedAt: !490)
!494 = !DILocation(line: 259, column: 46, scope: !487, inlinedAt: !490, atomGroup: 1, atomRank: 3)
!495 = !DILocation(line: 251, column: 29, scope: !491, atomGroup: 1, atomRank: 1)
!496 = !DILocation(line: 251, column: 32, scope: !491)
!497 = !DILocation(line: 251, column: 32, scope: !491, atomGroup: 2, atomRank: 2)
!498 = !DILocation(line: 251, column: 29, scope: !491, atomGroup: 2, atomRank: 1)
!499 = !DILocation(line: 254, column: 17, scope: !482)
!500 = !DILocation(line: 254, column: 24, scope: !482, atomGroup: 4, atomRank: 3)
!501 = !DILocation(line: 254, column: 24, scope: !482, atomGroup: 4, atomRank: 2)
!502 = !DILocation(line: 254, column: 5, scope: !482, atomGroup: 4, atomRank: 1)
!503 = !DILocation(line: 255, column: 1, scope: !482, atomGroup: 5, atomRank: 1)
!504 = !DILocation(line: 0, scope: !487)
!505 = !DILocation(line: 259, column: 12, scope: !487)
!506 = !DILocation(line: 259, column: 43, scope: !487)
!507 = !DILocation(line: 259, column: 46, scope: !487, atomGroup: 1, atomRank: 3)
!508 = !DILocation(line: 259, column: 46, scope: !487, atomGroup: 1, atomRank: 2)
!509 = !DILocation(line: 259, column: 5, scope: !487, atomGroup: 1, atomRank: 1)
!510 = !DISubprogram(name: "BtlChar_TestFlag", scope: !17, file: !17, line: 20, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!511 = !DISubroutineType(types: !512)
!512 = !{!118, !234, !118}
!513 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !17, file: !17, line: 29, type: !514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!514 = !DISubroutineType(types: !515)
!515 = !{!516, !234}
!516 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !517, size: 64)
!517 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharGetVitals", file: !236, line: 43, baseType: !518)
!518 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharGetVitals", file: !236, line: 39, size: 416, elements: !519)
!519 = !{!520, !521, !525}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !518, file: !236, line: 40, baseType: !118, size: 32)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !518, file: !236, line: 41, baseType: !522, size: 352, offset: 32)
!522 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 352, elements: !523)
!523 = !{!524}
!524 = !DISubrange(count: 44)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !518, file: !236, line: 42, baseType: !118, size: 32, offset: 384)
!526 = distinct !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !17, file: !17, line: 263, type: !463, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !527, keyInstructions: true)
!527 = !{!528}
!528 = !DILocalVariable(name: "chr", arg: 1, scope: !526, file: !17, line: 263, type: !234)
!529 = !DILocation(line: 0, scope: !526)
!530 = !DILocation(line: 264, column: 12, scope: !526)
!531 = !DILocation(line: 264, column: 43, scope: !526)
!532 = !DILocation(line: 264, column: 49, scope: !526, atomGroup: 1, atomRank: 3)
!533 = !DILocation(line: 264, column: 49, scope: !526, atomGroup: 1, atomRank: 2)
!534 = !DILocation(line: 264, column: 5, scope: !526, atomGroup: 1, atomRank: 1)
!535 = distinct !DISubprogram(name: "BtlChar_GetFrame", scope: !17, file: !17, line: 268, type: !221, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!536 = !DILocation(line: 269, column: 12, scope: !535)
!537 = !DILocation(line: 269, column: 23, scope: !535)
!538 = !DILocation(line: 269, column: 23, scope: !535, atomGroup: 1, atomRank: 2)
!539 = !DILocation(line: 269, column: 5, scope: !535, atomGroup: 1, atomRank: 1)
!540 = distinct !DISubprogram(name: "BtlChar_FrameMod", scope: !17, file: !17, line: 273, type: !541, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !543, keyInstructions: true)
!541 = !DISubroutineType(types: !542)
!542 = !{!118, !118}
!543 = !{!544}
!544 = !DILocalVariable(name: "n", arg: 1, scope: !540, file: !17, line: 273, type: !118)
!545 = !DILocation(line: 0, scope: !540)
!546 = !DILocation(line: 274, column: 11, scope: !547, atomGroup: 1, atomRank: 1)
!547 = distinct !DILexicalBlock(scope: !540, file: !17, line: 274, column: 9)
!548 = !DILocation(line: 277, column: 12, scope: !540)
!549 = !DILocation(line: 277, column: 23, scope: !540)
!550 = !DILocation(line: 277, column: 29, scope: !540, atomGroup: 3, atomRank: 2)
!551 = !DILocation(line: 277, column: 5, scope: !540, atomGroup: 3, atomRank: 1)
!552 = distinct !DISubprogram(name: "BtlChar_Rand", scope: !17, file: !17, line: 281, type: !221, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !553, keyInstructions: true)
!553 = !{!554, !557}
!554 = !DILocalVariable(name: "state", scope: !552, file: !17, line: 282, type: !555)
!555 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !556)
!556 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!557 = !DILocalVariable(name: "next", scope: !552, file: !17, line: 283, type: !118)
!558 = !DILocation(line: 282, column: 17, scope: !552)
!559 = !DILocation(line: 282, column: 28, scope: !552)
!560 = !DILocation(line: 282, column: 28, scope: !552, atomGroup: 1, atomRank: 3)
!561 = !DILocation(line: 282, column: 17, scope: !552, atomGroup: 1, atomRank: 2)
!562 = !DILocation(line: 0, scope: !552)
!563 = !DILocation(line: 283, column: 23, scope: !552)
!564 = !DILocation(line: 283, column: 32, scope: !552)
!565 = !DILocation(line: 283, column: 40, scope: !552, atomGroup: 2, atomRank: 3)
!566 = !DILocation(line: 283, column: 16, scope: !552, atomGroup: 2, atomRank: 2)
!567 = !DILocation(line: 285, column: 10, scope: !568)
!568 = distinct !DILexicalBlock(scope: !552, file: !17, line: 285, column: 9)
!569 = !DILocation(line: 285, column: 10, scope: !568, atomGroup: 3, atomRank: 2)
!570 = !DILocation(line: 285, column: 9, scope: !568, atomGroup: 3, atomRank: 1)
!571 = !DILocation(line: 286, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !568, file: !17, line: 285, column: 36)
!573 = !DILocation(line: 286, column: 20, scope: !572)
!574 = !DILocation(line: 286, column: 30, scope: !572, atomGroup: 4, atomRank: 1)
!575 = !DILocation(line: 287, column: 5, scope: !572)
!576 = !DILocation(line: 288, column: 5, scope: !552, atomGroup: 6, atomRank: 1)
!577 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !17, file: !17, line: 30, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = distinct !DISubprogram(name: "BtlChar_RandF", scope: !17, file: !17, line: 292, type: !579, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!579 = !DISubroutineType(types: !580)
!580 = !{!3}
!581 = !DILocation(line: 282, column: 17, scope: !552, inlinedAt: !582)
!582 = distinct !DILocation(line: 293, column: 22, scope: !578)
!583 = !DILocation(line: 282, column: 28, scope: !552, inlinedAt: !582)
!584 = !DILocation(line: 282, column: 28, scope: !552, inlinedAt: !582, atomGroup: 1, atomRank: 3)
!585 = !DILocation(line: 282, column: 17, scope: !552, inlinedAt: !582, atomGroup: 1, atomRank: 2)
!586 = !DILocation(line: 0, scope: !552, inlinedAt: !582)
!587 = !DILocation(line: 283, column: 23, scope: !552, inlinedAt: !582)
!588 = !DILocation(line: 283, column: 32, scope: !552, inlinedAt: !582)
!589 = !DILocation(line: 283, column: 40, scope: !552, inlinedAt: !582, atomGroup: 2, atomRank: 3)
!590 = !DILocation(line: 283, column: 16, scope: !552, inlinedAt: !582, atomGroup: 2, atomRank: 2)
!591 = !DILocation(line: 285, column: 10, scope: !568, inlinedAt: !582)
!592 = !DILocation(line: 285, column: 10, scope: !568, inlinedAt: !582, atomGroup: 3, atomRank: 2)
!593 = !DILocation(line: 285, column: 9, scope: !568, inlinedAt: !582, atomGroup: 3, atomRank: 1)
!594 = !DILocation(line: 286, column: 9, scope: !572, inlinedAt: !582)
!595 = !DILocation(line: 286, column: 20, scope: !572, inlinedAt: !582)
!596 = !DILocation(line: 286, column: 30, scope: !572, inlinedAt: !582, atomGroup: 4, atomRank: 1)
!597 = !DILocation(line: 287, column: 5, scope: !572, inlinedAt: !582)
!598 = !DILocation(line: 293, column: 12, scope: !578)
!599 = !DILocation(line: 293, column: 37, scope: !578, atomGroup: 1, atomRank: 2)
!600 = !DILocation(line: 293, column: 5, scope: !578, atomGroup: 1, atomRank: 1)
!601 = distinct !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !17, file: !17, line: 297, type: !221, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !602, keyInstructions: true)
!602 = !{!603}
!603 = !DILocalVariable(name: "stage", scope: !601, file: !17, line: 298, type: !118)
!604 = !DILocation(line: 298, column: 17, scope: !601, atomGroup: 1, atomRank: 2)
!605 = !DILocation(line: 0, scope: !601)
!606 = !DILocation(line: 300, column: 20, scope: !607, atomGroup: 2, atomRank: 1)
!607 = distinct !DILexicalBlock(scope: !601, file: !17, line: 300, column: 9)
!608 = !DILocation(line: 304, column: 12, scope: !601)
!609 = !DILocation(line: 304, column: 12, scope: !601, atomGroup: 6, atomRank: 2)
!610 = !DILocation(line: 304, column: 53, scope: !601, atomGroup: 6, atomRank: 1)
!611 = !DILocation(line: 304, column: 56, scope: !601)
!612 = !DILocation(line: 304, column: 88, scope: !601)
!613 = !DILocation(line: 304, column: 53, scope: !601, atomGroup: 5, atomRank: 2)
!614 = !DILocation(line: 304, column: 53, scope: !601)
!615 = !DILocation(line: 308, column: 1, scope: !601, atomGroup: 7, atomRank: 1)
!616 = !DISubprogram(name: "Battle_GetStage", scope: !17, file: !17, line: 25, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!617 = !DISubprogram(name: "PortStages_IsOtherWorldTournament", scope: !618, file: !618, line: 21, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = !DIFile(filename: "port/include/plat_stages.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!619 = !DISubprogram(name: "PortStages_ImportedArena", scope: !618, file: !618, line: 14, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!620 = distinct !DISubprogram(name: "BtlChar_RingOutHeight", scope: !17, file: !17, line: 312, type: !579, scopeLine: 312, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!621 = !DILocation(line: 314, column: 43, scope: !622)
!622 = distinct !DILexicalBlock(scope: !620, file: !17, line: 314, column: 9)
!623 = !DILocation(line: 314, column: 9, scope: !622)
!624 = !DILocation(line: 314, column: 9, scope: !622, atomGroup: 1, atomRank: 2)
!625 = !DILocation(line: 314, column: 9, scope: !622, atomGroup: 1, atomRank: 1)
!626 = !DILocation(line: 319, column: 34, scope: !627)
!627 = distinct !DILexicalBlock(scope: !620, file: !17, line: 319, column: 9)
!628 = !DILocation(line: 319, column: 9, scope: !627)
!629 = !DILocation(line: 319, column: 53, scope: !627, atomGroup: 3, atomRank: 2)
!630 = !DILocation(line: 319, column: 53, scope: !627, atomGroup: 3, atomRank: 1)
!631 = !DILocation(line: 0, scope: !620)
!632 = !DILocation(line: 323, column: 1, scope: !620, atomGroup: 6, atomRank: 1)
!633 = !DISubprogram(name: "BtlStage_GetRadius", scope: !17, file: !17, line: 6, type: !579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!634 = distinct !DISubprogram(name: "BtlChar_RingOutFallLimit", scope: !17, file: !17, line: 327, type: !635, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{!3, !3, !118}
!637 = !{!638, !639, !640}
!638 = !DILocalVariable(name: "groundY", arg: 1, scope: !634, file: !17, line: 327, type: !3)
!639 = !DILocalVariable(name: "groundFlags", arg: 2, scope: !634, file: !17, line: 327, type: !118)
!640 = !DILocalVariable(name: "limit", scope: !634, file: !17, line: 328, type: !3)
!641 = !DILocation(line: 0, scope: !634)
!642 = !DILocation(line: 314, column: 43, scope: !622, inlinedAt: !643)
!643 = distinct !DILocation(line: 328, column: 17, scope: !634)
!644 = !DILocation(line: 314, column: 9, scope: !622, inlinedAt: !643)
!645 = !DILocation(line: 314, column: 9, scope: !622, inlinedAt: !643, atomGroup: 1, atomRank: 2)
!646 = !DILocation(line: 314, column: 9, scope: !622, inlinedAt: !643, atomGroup: 1, atomRank: 1)
!647 = !DILocation(line: 319, column: 34, scope: !627, inlinedAt: !643)
!648 = !DILocation(line: 319, column: 9, scope: !627, inlinedAt: !643)
!649 = !DILocation(line: 319, column: 53, scope: !627, inlinedAt: !643, atomGroup: 3, atomRank: 2)
!650 = !DILocation(line: 319, column: 53, scope: !627, inlinedAt: !643, atomGroup: 3, atomRank: 1)
!651 = !DILocation(line: 0, scope: !620, inlinedAt: !643)
!652 = !DILocation(line: 323, column: 1, scope: !620, inlinedAt: !643, atomGroup: 6, atomRank: 1)
!653 = !DILocation(line: 330, column: 43, scope: !654)
!654 = distinct !DILexicalBlock(scope: !634, file: !17, line: 330, column: 9)
!655 = !DILocation(line: 330, column: 9, scope: !654)
!656 = !DILocation(line: 330, column: 9, scope: !654, atomGroup: 2, atomRank: 2)
!657 = !DILocation(line: 330, column: 62, scope: !654, atomGroup: 2, atomRank: 1)
!658 = !DILocation(line: 332, column: 19, scope: !654)
!659 = !DILocation(line: 332, column: 17, scope: !654, atomGroup: 4, atomRank: 2)
!660 = !DILocation(line: 331, column: 25, scope: !654, atomGroup: 4, atomRank: 1)
!661 = !DILocation(line: 333, column: 24, scope: !662, atomGroup: 5, atomRank: 2)
!662 = distinct !DILexicalBlock(scope: !654, file: !17, line: 332, column: 41)
!663 = !DILocation(line: 333, column: 9, scope: !662, atomGroup: 5, atomRank: 1)
!664 = !DILocation(line: 338, column: 34, scope: !665)
!665 = distinct !DILexicalBlock(scope: !634, file: !17, line: 338, column: 9)
!666 = !DILocation(line: 338, column: 9, scope: !665)
!667 = !DILocation(line: 338, column: 53, scope: !665, atomGroup: 6, atomRank: 2)
!668 = !DILocation(line: 338, column: 58, scope: !665, atomGroup: 6, atomRank: 1)
!669 = !DILocation(line: 339, column: 19, scope: !665)
!670 = !DILocation(line: 339, column: 17, scope: !665, atomGroup: 8, atomRank: 2)
!671 = !DILocation(line: 338, column: 77, scope: !665, atomGroup: 8, atomRank: 1)
!672 = !DILocation(line: 340, column: 24, scope: !665, atomGroup: 9, atomRank: 2)
!673 = !DILocation(line: 340, column: 9, scope: !665, atomGroup: 9, atomRank: 1)
!674 = !DILocation(line: 343, column: 1, scope: !634, atomGroup: 11, atomRank: 1)
!675 = !DISubprogram(name: "BtlStage_GetBottom", scope: !17, file: !17, line: 5, type: !579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = distinct !DISubprogram(name: "BtlChar_RingOutIntroHalfWidth", scope: !17, file: !17, line: 345, type: !579, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!677 = !DILocation(line: 347, column: 43, scope: !678)
!678 = distinct !DILexicalBlock(scope: !676, file: !17, line: 347, column: 9)
!679 = !DILocation(line: 347, column: 9, scope: !678)
!680 = !DILocation(line: 347, column: 9, scope: !678, atomGroup: 1, atomRank: 2)
!681 = !DILocation(line: 347, column: 9, scope: !678, atomGroup: 1, atomRank: 1)
!682 = !DILocation(line: 348, column: 16, scope: !683)
!683 = distinct !DILexicalBlock(scope: !678, file: !17, line: 347, column: 63)
!684 = !DILocation(line: 348, column: 37, scope: !683, atomGroup: 2, atomRank: 2)
!685 = !DILocation(line: 348, column: 9, scope: !683, atomGroup: 2, atomRank: 1)
!686 = !DILocation(line: 0, scope: !676)
!687 = !DILocation(line: 352, column: 1, scope: !676, atomGroup: 4, atomRank: 1)
!688 = distinct !DISubprogram(name: "BtlChar_AddStageTimer", scope: !17, file: !17, line: 355, type: !689, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !691, keyInstructions: true)
!689 = !DISubroutineType(types: !690)
!690 = !{null, !3}
!691 = !{!692, !693}
!692 = !DILocalVariable(name: "seconds", arg: 1, scope: !688, file: !17, line: 355, type: !3)
!693 = !DILocalVariable(name: "frames", scope: !688, file: !17, line: 356, type: !118)
!694 = !DILocation(line: 0, scope: !688)
!695 = !DILocation(line: 298, column: 17, scope: !601, inlinedAt: !696, atomGroup: 1, atomRank: 2)
!696 = distinct !DILocation(line: 358, column: 9, scope: !697)
!697 = distinct !DILexicalBlock(scope: !688, file: !17, line: 358, column: 9)
!698 = !DILocation(line: 0, scope: !601, inlinedAt: !696)
!699 = !DILocation(line: 300, column: 20, scope: !607, inlinedAt: !696, atomGroup: 2, atomRank: 1)
!700 = !DILocation(line: 304, column: 12, scope: !601, inlinedAt: !696)
!701 = !DILocation(line: 304, column: 12, scope: !601, inlinedAt: !696, atomGroup: 6, atomRank: 2)
!702 = !DILocation(line: 304, column: 53, scope: !601, inlinedAt: !696, atomGroup: 6, atomRank: 1)
!703 = !DILocation(line: 304, column: 56, scope: !601, inlinedAt: !696)
!704 = !DILocation(line: 304, column: 88, scope: !601, inlinedAt: !696)
!705 = !DILocation(line: 304, column: 53, scope: !601, inlinedAt: !696)
!706 = !DILocation(line: 358, column: 32, scope: !697, atomGroup: 2, atomRank: 1)
!707 = !DILocation(line: 356, column: 26, scope: !688, atomGroup: 1, atomRank: 3)
!708 = !DILocation(line: 356, column: 18, scope: !688, atomGroup: 1, atomRank: 2)
!709 = !DILocation(line: 359, column: 56, scope: !710)
!710 = distinct !DILexicalBlock(scope: !697, file: !17, line: 358, column: 51)
!711 = !DILocation(line: 359, column: 67, scope: !710)
!712 = !DILocation(line: 0, scope: !175, inlinedAt: !713)
!713 = distinct !DILocation(line: 359, column: 33, scope: !710)
!714 = !DILocation(line: 129, column: 12, scope: !175, inlinedAt: !713, atomGroup: 2, atomRank: 1)
!715 = !DILocation(line: 359, column: 31, scope: !710, atomGroup: 4, atomRank: 1)
!716 = !DILocation(line: 360, column: 5, scope: !710)
!717 = !DILocation(line: 361, column: 1, scope: !688, atomGroup: 5, atomRank: 1)
!718 = distinct !DISubprogram(name: "BtlChar_SetVibration", scope: !17, file: !17, line: 364, type: !719, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !721, keyInstructions: true)
!719 = !DISubroutineType(types: !720)
!720 = !{null, !234, !3, !3}
!721 = !{!722, !723, !724, !725}
!722 = !DILocalVariable(name: "chr", arg: 1, scope: !718, file: !17, line: 364, type: !234)
!723 = !DILocalVariable(name: "power", arg: 2, scope: !718, file: !17, line: 364, type: !3)
!724 = !DILocalVariable(name: "seconds", arg: 3, scope: !718, file: !17, line: 364, type: !3)
!725 = !DILocalVariable(name: "vib", scope: !718, file: !17, line: 365, type: !726)
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !279, size: 32)
!727 = !DILocation(line: 0, scope: !718)
!728 = !DILocation(line: 365, column: 45, scope: !718, atomGroup: 1, atomRank: 3)
!729 = !DILocation(line: 365, column: 39, scope: !718, atomGroup: 1, atomRank: 2)
!730 = !DILocation(line: 367, column: 15, scope: !731, atomGroup: 2, atomRank: 2)
!731 = distinct !DILexicalBlock(scope: !718, file: !17, line: 367, column: 9)
!732 = !DILocation(line: 367, column: 15, scope: !731, atomGroup: 2, atomRank: 1)
!733 = !DILocation(line: 370, column: 14, scope: !734)
!734 = distinct !DILexicalBlock(scope: !718, file: !17, line: 370, column: 9)
!735 = !DILocation(line: 370, column: 19, scope: !734, atomGroup: 4, atomRank: 2)
!736 = !DILocation(line: 370, column: 24, scope: !734, atomGroup: 4, atomRank: 1)
!737 = !DILocation(line: 370, column: 32, scope: !734)
!738 = !DILocation(line: 370, column: 38, scope: !734, atomGroup: 5, atomRank: 2)
!739 = !DILocation(line: 370, column: 24, scope: !734, atomGroup: 5, atomRank: 1)
!740 = !DILocation(line: 371, column: 14, scope: !741)
!741 = distinct !DILexicalBlock(scope: !734, file: !17, line: 370, column: 47)
!742 = !DILocation(line: 371, column: 20, scope: !741, atomGroup: 6, atomRank: 1)
!743 = !DILocation(line: 372, column: 29, scope: !741, atomGroup: 7, atomRank: 3)
!744 = !DILocation(line: 372, column: 21, scope: !741, atomGroup: 7, atomRank: 2)
!745 = !DILocation(line: 372, column: 19, scope: !741, atomGroup: 7, atomRank: 1)
!746 = !DILocation(line: 373, column: 5, scope: !741)
!747 = !DILocation(line: 374, column: 1, scope: !718, atomGroup: 8, atomRank: 1)
!748 = distinct !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !17, file: !17, line: 377, type: !749, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !751, keyInstructions: true)
!749 = !DISubroutineType(types: !750)
!750 = !{null, !234, !3}
!751 = !{!752, !753, !754, !755}
!752 = !DILocalVariable(name: "chr", arg: 1, scope: !748, file: !17, line: 377, type: !234)
!753 = !DILocalVariable(name: "seconds", arg: 2, scope: !748, file: !17, line: 377, type: !3)
!754 = !DILocalVariable(name: "vib", scope: !748, file: !17, line: 378, type: !726)
!755 = !DILocalVariable(name: "frames", scope: !748, file: !17, line: 379, type: !118)
!756 = !DILocation(line: 0, scope: !748)
!757 = !DILocation(line: 378, column: 45, scope: !748, atomGroup: 1, atomRank: 3)
!758 = !DILocation(line: 378, column: 39, scope: !748, atomGroup: 1, atomRank: 2)
!759 = !DILocation(line: 379, column: 26, scope: !748, atomGroup: 2, atomRank: 3)
!760 = !DILocation(line: 379, column: 18, scope: !748, atomGroup: 2, atomRank: 2)
!761 = !DILocation(line: 381, column: 14, scope: !762)
!762 = distinct !DILexicalBlock(scope: !748, file: !17, line: 381, column: 9)
!763 = !DILocation(line: 381, column: 24, scope: !762, atomGroup: 3, atomRank: 2)
!764 = !DILocation(line: 381, column: 24, scope: !762, atomGroup: 3, atomRank: 1)
!765 = !DILocation(line: 382, column: 24, scope: !766, atomGroup: 4, atomRank: 1)
!766 = distinct !DILexicalBlock(scope: !762, file: !17, line: 381, column: 34)
!767 = !DILocation(line: 383, column: 5, scope: !766)
!768 = !DILocation(line: 384, column: 1, scope: !748, atomGroup: 5, atomRank: 1)
!769 = distinct !DISubprogram(name: "BtlChar_Vibrate", scope: !17, file: !17, line: 387, type: !719, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !770, keyInstructions: true)
!770 = !{!771, !772, !773}
!771 = !DILocalVariable(name: "chr", arg: 1, scope: !769, file: !17, line: 387, type: !234)
!772 = !DILocalVariable(name: "power", arg: 2, scope: !769, file: !17, line: 387, type: !3)
!773 = !DILocalVariable(name: "seconds", arg: 3, scope: !769, file: !17, line: 387, type: !3)
!774 = !DILocation(line: 0, scope: !769)
!775 = !DILocation(line: 0, scope: !718, inlinedAt: !776)
!776 = distinct !DILocation(line: 388, column: 5, scope: !769)
!777 = !DILocation(line: 365, column: 45, scope: !718, inlinedAt: !776, atomGroup: 1, atomRank: 3)
!778 = !DILocation(line: 365, column: 39, scope: !718, inlinedAt: !776, atomGroup: 1, atomRank: 2)
!779 = !DILocation(line: 367, column: 15, scope: !731, inlinedAt: !776, atomGroup: 2, atomRank: 2)
!780 = !DILocation(line: 367, column: 15, scope: !731, inlinedAt: !776, atomGroup: 2, atomRank: 1)
!781 = !DILocation(line: 370, column: 14, scope: !734, inlinedAt: !776)
!782 = !DILocation(line: 370, column: 19, scope: !734, inlinedAt: !776, atomGroup: 4, atomRank: 2)
!783 = !DILocation(line: 370, column: 24, scope: !734, inlinedAt: !776, atomGroup: 4, atomRank: 1)
!784 = !DILocation(line: 370, column: 32, scope: !734, inlinedAt: !776)
!785 = !DILocation(line: 370, column: 38, scope: !734, inlinedAt: !776, atomGroup: 5, atomRank: 2)
!786 = !DILocation(line: 370, column: 24, scope: !734, inlinedAt: !776, atomGroup: 5, atomRank: 1)
!787 = !DILocation(line: 379, column: 26, scope: !748, inlinedAt: !788, atomGroup: 2, atomRank: 3)
!788 = distinct !DILocation(line: 389, column: 5, scope: !769)
!789 = !DILocation(line: 379, column: 18, scope: !748, inlinedAt: !788, atomGroup: 2, atomRank: 2)
!790 = !DILocation(line: 371, column: 14, scope: !741, inlinedAt: !776)
!791 = !DILocation(line: 371, column: 20, scope: !741, inlinedAt: !776, atomGroup: 6, atomRank: 1)
!792 = !DILocation(line: 372, column: 29, scope: !741, inlinedAt: !776, atomGroup: 7, atomRank: 3)
!793 = !DILocation(line: 372, column: 21, scope: !741, inlinedAt: !776, atomGroup: 7, atomRank: 2)
!794 = !DILocation(line: 372, column: 19, scope: !741, inlinedAt: !776, atomGroup: 7, atomRank: 1)
!795 = !DILocation(line: 373, column: 5, scope: !741, inlinedAt: !776)
!796 = !DILocation(line: 0, scope: !748, inlinedAt: !788)
!797 = !DILocation(line: 381, column: 14, scope: !762, inlinedAt: !788)
!798 = !DILocation(line: 381, column: 24, scope: !762, inlinedAt: !788, atomGroup: 3, atomRank: 2)
!799 = !DILocation(line: 381, column: 24, scope: !762, inlinedAt: !788, atomGroup: 3, atomRank: 1)
!800 = !DILocation(line: 382, column: 24, scope: !766, inlinedAt: !788, atomGroup: 4, atomRank: 1)
!801 = !DILocation(line: 383, column: 5, scope: !766, inlinedAt: !788)
!802 = !DILocation(line: 390, column: 1, scope: !769, atomGroup: 1, atomRank: 1)
!803 = distinct !DISubprogram(name: "BtlChar_UpdateVibration", scope: !17, file: !17, line: 393, type: !804, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !806, keyInstructions: true)
!804 = !DISubroutineType(types: !805)
!805 = !{null, !234}
!806 = !{!807, !808, !809, !812, !813, !814, !815, !816}
!807 = !DILocalVariable(name: "chr", arg: 1, scope: !803, file: !17, line: 393, type: !234)
!808 = !DILocalVariable(name: "vib", scope: !803, file: !17, line: 394, type: !726)
!809 = !DILocalVariable(name: "pad", scope: !810, file: !17, line: 407, type: !118)
!810 = distinct !DILexicalBlock(scope: !811, file: !17, line: 406, column: 12)
!811 = distinct !DILexicalBlock(scope: !803, file: !17, line: 400, column: 9)
!812 = !DILocalVariable(name: "small", scope: !810, file: !17, line: 408, type: !118)
!813 = !DILocalVariable(name: "power", scope: !810, file: !17, line: 409, type: !3)
!814 = !DILocalVariable(name: "t", scope: !810, file: !17, line: 410, type: !118)
!815 = !DILocalVariable(name: "st", scope: !810, file: !17, line: 411, type: !118)
!816 = !DILocalVariable(name: "half", scope: !817, file: !17, line: 414, type: !3)
!817 = distinct !DILexicalBlock(scope: !818, file: !17, line: 413, column: 28)
!818 = distinct !DILexicalBlock(scope: !810, file: !17, line: 413, column: 13)
!819 = !DILocation(line: 0, scope: !803)
!820 = !DILocation(line: 394, column: 45, scope: !803, atomGroup: 1, atomRank: 3)
!821 = !DILocation(line: 394, column: 39, scope: !803, atomGroup: 1, atomRank: 2)
!822 = !DILocation(line: 400, column: 10, scope: !811)
!823 = !DILocation(line: 400, column: 10, scope: !811, atomGroup: 2, atomRank: 2)
!824 = !DILocation(line: 400, column: 34, scope: !811, atomGroup: 2, atomRank: 1)
!825 = !DILocation(line: 400, column: 38, scope: !811)
!826 = !DILocation(line: 400, column: 38, scope: !811, atomGroup: 3, atomRank: 2)
!827 = !DILocation(line: 400, column: 57, scope: !811, atomGroup: 3, atomRank: 1)
!828 = !DILocation(line: 400, column: 65, scope: !811)
!829 = !DILocation(line: 400, column: 60, scope: !811, atomGroup: 4, atomRank: 2)
!830 = !DILocation(line: 400, column: 57, scope: !811, atomGroup: 4, atomRank: 1)
!831 = !DILocation(line: 404, column: 14, scope: !832)
!832 = distinct !DILexicalBlock(scope: !811, file: !17, line: 400, column: 75)
!833 = !DILocation(line: 404, column: 19, scope: !832, atomGroup: 5, atomRank: 1)
!834 = !DILocation(line: 405, column: 14, scope: !832)
!835 = !DILocation(line: 405, column: 24, scope: !832, atomGroup: 6, atomRank: 1)
!836 = !DILocation(line: 406, column: 5, scope: !832)
!837 = !DILocation(line: 407, column: 24, scope: !810)
!838 = !DILocation(line: 407, column: 24, scope: !810, atomGroup: 7, atomRank: 2)
!839 = !DILocation(line: 0, scope: !810)
!840 = !DILocation(line: 413, column: 18, scope: !818)
!841 = !DILocation(line: 413, column: 23, scope: !818, atomGroup: 10, atomRank: 2)
!842 = !DILocation(line: 413, column: 23, scope: !818, atomGroup: 10, atomRank: 1)
!843 = !DILocation(line: 0, scope: !817)
!844 = !DILocation(line: 416, column: 26, scope: !817)
!845 = !DILocation(line: 416, column: 56, scope: !817)
!846 = !DILocation(line: 416, column: 46, scope: !817)
!847 = !DILocation(line: 416, column: 62, scope: !817)
!848 = !DILocation(line: 416, column: 78, scope: !817)
!849 = !DILocation(line: 416, column: 36, scope: !817)
!850 = !DILocation(line: 416, column: 95, scope: !817)
!851 = !DILocation(line: 416, column: 102, scope: !817)
!852 = !DILocation(line: 416, column: 110, scope: !817)
!853 = !DILocation(line: 416, column: 117, scope: !817)
!854 = !DILocation(line: 416, column: 32, scope: !817, atomGroup: 12, atomRank: 2)
!855 = !DILocation(line: 417, column: 23, scope: !817)
!856 = !DILocation(line: 417, column: 23, scope: !817, atomGroup: 13, atomRank: 2)
!857 = !DILocation(line: 417, column: 23, scope: !817, atomGroup: 13, atomRank: 1)
!858 = !DILocation(line: 418, column: 9, scope: !817)
!859 = !DILocation(line: 419, column: 18, scope: !860)
!860 = distinct !DILexicalBlock(scope: !818, file: !17, line: 418, column: 16)
!861 = !DILocation(line: 419, column: 24, scope: !860, atomGroup: 14, atomRank: 1)
!862 = !DILocation(line: 421, column: 18, scope: !863)
!863 = distinct !DILexicalBlock(scope: !810, file: !17, line: 421, column: 13)
!864 = !DILocation(line: 421, column: 28, scope: !863, atomGroup: 15, atomRank: 2)
!865 = !DILocation(line: 0, scope: !863)
!866 = !DILocation(line: 421, column: 28, scope: !863, atomGroup: 15, atomRank: 1)
!867 = !DILocation(line: 422, column: 31, scope: !868)
!868 = distinct !DILexicalBlock(scope: !863, file: !17, line: 421, column: 33)
!869 = !DILocation(line: 422, column: 38, scope: !868)
!870 = !DILocation(line: 422, column: 42, scope: !868, atomGroup: 16, atomRank: 2)
!871 = !DILocation(line: 423, column: 24, scope: !868, atomGroup: 17, atomRank: 2)
!872 = !DILocation(line: 424, column: 9, scope: !868)
!873 = !DILocation(line: 427, column: 9, scope: !810)
!874 = !DILocation(line: 428, column: 18, scope: !810)
!875 = !DILocation(line: 429, column: 19, scope: !810)
!876 = !DILocation(line: 430, column: 15, scope: !877, atomGroup: 21, atomRank: 1)
!877 = distinct !DILexicalBlock(scope: !810, file: !17, line: 430, column: 13)
!878 = !DILocation(line: 433, column: 16, scope: !879, atomGroup: 23, atomRank: 1)
!879 = distinct !DILexicalBlock(scope: !810, file: !17, line: 433, column: 13)
!880 = !DILocation(line: 436, column: 19, scope: !810, atomGroup: 25, atomRank: 1)
!881 = !DILocation(line: 437, column: 24, scope: !810, atomGroup: 26, atomRank: 1)
!882 = !DILocation(line: 439, column: 1, scope: !803, atomGroup: 27, atomRank: 1)
!883 = !DISubprogram(name: "BattleReplay_IsActive", scope: !17, file: !17, line: 21, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!884 = !DISubprogram(name: "Port_RumbleTest", scope: !17, file: !17, line: 23, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = !DISubprogram(name: "Port_sinf", scope: !17, file: !17, line: 17, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!886 = !DISubprogram(name: "Pad_AddVibration", scope: !397, file: !397, line: 150, type: !887, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!887 = !DISubroutineType(types: !888)
!888 = !{null, !118, !118, !3}
!889 = distinct !DISubprogram(name: "BtlChar_GetVoiceEntry", scope: !17, file: !17, line: 442, type: !890, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !901, keyInstructions: true)
!890 = !DISubroutineType(types: !891)
!891 = !{!892, !118}
!892 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !893, size: 64)
!893 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlVoiceEntry", file: !236, line: 36, baseType: !894)
!894 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlVoiceEntry", file: !236, line: 32, size: 64, elements: !895)
!895 = !{!896, !899, !900}
!896 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !894, file: !236, line: 33, baseType: !897, size: 16)
!897 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !898)
!898 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !894, file: !236, line: 34, baseType: !897, size: 16, offset: 16)
!900 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !894, file: !236, line: 35, baseType: !3, size: 32, offset: 32)
!901 = !{!902}
!902 = !DILocalVariable(name: "kind", arg: 1, scope: !889, file: !17, line: 442, type: !118)
!903 = !DILocation(line: 0, scope: !889)
!904 = !DILocation(line: 443, column: 13, scope: !889)
!905 = !DILocation(line: 443, column: 24, scope: !889)
!906 = !DILocation(line: 443, column: 13, scope: !889, atomGroup: 1, atomRank: 3)
!907 = !DILocation(line: 443, column: 12, scope: !889, atomGroup: 1, atomRank: 2)
!908 = !DILocation(line: 443, column: 5, scope: !889, atomGroup: 1, atomRank: 1)
!909 = distinct !DISubprogram(name: "BtlChar_PlayVoice", scope: !17, file: !17, line: 447, type: !910, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !912, keyInstructions: true)
!910 = !DISubroutineType(types: !911)
!911 = !{null, !234, !118}
!912 = !{!913, !914, !915, !917, !919}
!913 = !DILocalVariable(name: "chr", arg: 1, scope: !909, file: !17, line: 447, type: !234)
!914 = !DILocalVariable(name: "kind", arg: 2, scope: !909, file: !17, line: 447, type: !118)
!915 = !DILocalVariable(name: "obj", scope: !909, file: !17, line: 448, type: !916)
!916 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!917 = !DILocalVariable(name: "ent", scope: !909, file: !17, line: 449, type: !918)
!918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !893, size: 32)
!919 = !DILocalVariable(name: "line", scope: !909, file: !17, line: 450, type: !118)
!920 = !DILocation(line: 0, scope: !909)
!921 = !DILocation(line: 0, scope: !371, inlinedAt: !922)
!922 = distinct !DILocation(line: 448, column: 33, scope: !909)
!923 = !DILocation(line: 223, column: 28, scope: !371, inlinedAt: !922)
!924 = !DILocation(line: 223, column: 12, scope: !371, inlinedAt: !922, atomGroup: 1, atomRank: 2)
!925 = !DILocation(line: 0, scope: !487, inlinedAt: !926)
!926 = distinct !DILocation(line: 452, column: 9, scope: !927)
!927 = distinct !DILexicalBlock(scope: !909, file: !17, line: 452, column: 9)
!928 = !DILocation(line: 259, column: 12, scope: !487, inlinedAt: !926)
!929 = !DILocation(line: 259, column: 43, scope: !487, inlinedAt: !926)
!930 = !DILocation(line: 259, column: 46, scope: !487, inlinedAt: !926, atomGroup: 1, atomRank: 3)
!931 = !DILocation(line: 452, column: 9, scope: !927, atomGroup: 2, atomRank: 1)
!932 = !DILocation(line: 455, column: 14, scope: !933)
!933 = distinct !DILexicalBlock(scope: !909, file: !17, line: 455, column: 9)
!934 = !DILocation(line: 455, column: 20, scope: !933)
!935 = !DILocation(line: 455, column: 9, scope: !933)
!936 = !DILocation(line: 455, column: 32, scope: !933, atomGroup: 4, atomRank: 2)
!937 = !DILocation(line: 455, column: 32, scope: !933, atomGroup: 4, atomRank: 1)
!938 = !DILocation(line: 458, column: 9, scope: !939)
!939 = distinct !DILexicalBlock(scope: !909, file: !17, line: 458, column: 9)
!940 = !DILocation(line: 458, column: 26, scope: !939, atomGroup: 6, atomRank: 2)
!941 = !DILocation(line: 458, column: 31, scope: !939, atomGroup: 6, atomRank: 1)
!942 = !DILocation(line: 459, column: 18, scope: !943, atomGroup: 8, atomRank: 2)
!943 = distinct !DILexicalBlock(scope: !944, file: !17, line: 459, column: 13)
!944 = distinct !DILexicalBlock(scope: !939, file: !17, line: 458, column: 46)
!945 = !DILocation(line: 459, column: 18, scope: !943, atomGroup: 8, atomRank: 1)
!946 = !DILocation(line: 0, scope: !889, inlinedAt: !947)
!947 = distinct !DILocation(line: 466, column: 11, scope: !909)
!948 = !DILocation(line: 443, column: 13, scope: !889, inlinedAt: !947)
!949 = !DILocation(line: 443, column: 24, scope: !889, inlinedAt: !947)
!950 = !DILocation(line: 443, column: 13, scope: !889, inlinedAt: !947, atomGroup: 1, atomRank: 3)
!951 = !DILocation(line: 467, column: 14, scope: !952)
!952 = distinct !DILexicalBlock(scope: !909, file: !17, line: 467, column: 9)
!953 = !DILocation(line: 467, column: 20, scope: !952, atomGroup: 13, atomRank: 2)
!954 = !DILocation(line: 467, column: 20, scope: !952, atomGroup: 13, atomRank: 1)
!955 = !DILocation(line: 467, column: 9, scope: !952)
!956 = !DILocation(line: 468, column: 21, scope: !957)
!957 = distinct !DILexicalBlock(scope: !952, file: !17, line: 467, column: 26)
!958 = !DILocation(line: 468, column: 16, scope: !957)
!959 = !DILocation(line: 468, column: 57, scope: !957)
!960 = !DILocation(line: 0, scope: !540, inlinedAt: !961)
!961 = distinct !DILocation(line: 468, column: 29, scope: !957)
!962 = !DILocation(line: 277, column: 23, scope: !540, inlinedAt: !961)
!963 = !DILocation(line: 277, column: 29, scope: !540, inlinedAt: !961, atomGroup: 3, atomRank: 2)
!964 = !DILocation(line: 468, column: 27, scope: !957, atomGroup: 14, atomRank: 2)
!965 = !DILocation(line: 469, column: 21, scope: !966)
!966 = distinct !DILexicalBlock(scope: !957, file: !17, line: 469, column: 13)
!967 = !DILocation(line: 469, column: 18, scope: !966, atomGroup: 15, atomRank: 2)
!968 = !DILocation(line: 469, column: 18, scope: !966, atomGroup: 15, atomRank: 1)
!969 = !DILocation(line: 473, column: 21, scope: !970, atomGroup: 17, atomRank: 3)
!970 = distinct !DILexicalBlock(scope: !952, file: !17, line: 472, column: 12)
!971 = !DILocation(line: 473, column: 16, scope: !970, atomGroup: 17, atomRank: 2)
!972 = !DILocation(line: 0, scope: !952)
!973 = !DILocation(line: 475, column: 14, scope: !974, atomGroup: 18, atomRank: 2)
!974 = distinct !DILexicalBlock(scope: !909, file: !17, line: 475, column: 9)
!975 = !DILocation(line: 475, column: 14, scope: !974, atomGroup: 18, atomRank: 1)
!976 = !DILocation(line: 476, column: 9, scope: !977)
!977 = distinct !DILexicalBlock(scope: !974, file: !17, line: 475, column: 20)
!978 = !DILocation(line: 477, column: 9, scope: !977)
!979 = !DILocation(line: 478, column: 5, scope: !977)
!980 = !DILocation(line: 479, column: 9, scope: !981)
!981 = distinct !DILexicalBlock(scope: !974, file: !17, line: 478, column: 12)
!982 = !DILocation(line: 480, column: 9, scope: !981)
!983 = !DILocation(line: 482, column: 5, scope: !909)
!984 = !DILocation(line: 482, column: 27, scope: !909, atomGroup: 19, atomRank: 1)
!985 = !DILocation(line: 483, column: 35, scope: !909)
!986 = !DILocation(line: 483, column: 44, scope: !909, atomGroup: 20, atomRank: 3)
!987 = !DILocation(line: 483, column: 30, scope: !909, atomGroup: 20, atomRank: 2)
!988 = !DILocation(line: 483, column: 28, scope: !909, atomGroup: 20, atomRank: 1)
!989 = !DILocation(line: 484, column: 1, scope: !909)
!990 = !DILocation(line: 484, column: 1, scope: !909, atomGroup: 21, atomRank: 1)
!991 = !DISubprogram(name: "Battle_GetMode", scope: !17, file: !17, line: 26, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!992 = !DISubprogram(name: "BtlCharSnd_PlayOwn", scope: !17, file: !17, line: 31, type: !910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = !DISubprogram(name: "BtlObj_SetSubState", scope: !17, file: !17, line: 19, type: !994, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DISubroutineType(types: !995)
!995 = !{null, !374, !118, !118}
!996 = !DISubprogram(name: "BtlCharSnd_PlayVoice", scope: !17, file: !17, line: 32, type: !910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = distinct !DISubprogram(name: "BtlChar_StopVoiceOnFlag", scope: !17, file: !17, line: 487, type: !804, scopeLine: 487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !998, keyInstructions: true)
!998 = !{!999}
!999 = !DILocalVariable(name: "chr", arg: 1, scope: !997, file: !17, line: 487, type: !234)
!1000 = !DILocation(line: 0, scope: !997)
!1001 = !DILocation(line: 488, column: 9, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !997, file: !17, line: 488, column: 9)
!1003 = !DILocation(line: 488, column: 26, scope: !1002, atomGroup: 1, atomRank: 2)
!1004 = !DILocation(line: 488, column: 26, scope: !1002, atomGroup: 1, atomRank: 1)
!1005 = !DILocation(line: 489, column: 13, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !1007, file: !17, line: 489, column: 13)
!1007 = distinct !DILexicalBlock(scope: !1002, file: !17, line: 488, column: 32)
!1008 = !DILocation(line: 489, column: 13, scope: !1006, atomGroup: 2, atomRank: 2)
!1009 = !DILocation(line: 489, column: 13, scope: !1006, atomGroup: 2, atomRank: 1)
!1010 = !DILocation(line: 493, column: 9, scope: !1011)
!1011 = distinct !DILexicalBlock(scope: !997, file: !17, line: 493, column: 9)
!1012 = !DILocation(line: 493, column: 9, scope: !1011, atomGroup: 4, atomRank: 2)
!1013 = !DILocation(line: 493, column: 38, scope: !1011, atomGroup: 4, atomRank: 1)
!1014 = !DILocation(line: 493, column: 63, scope: !1011)
!1015 = !DILocation(line: 493, column: 42, scope: !1011)
!1016 = !DILocation(line: 493, column: 42, scope: !1011, atomGroup: 5, atomRank: 2)
!1017 = !DILocation(line: 493, column: 38, scope: !1011, atomGroup: 5, atomRank: 1)
!1018 = !DILocation(line: 494, column: 25, scope: !1019)
!1019 = distinct !DILexicalBlock(scope: !1011, file: !17, line: 493, column: 72)
!1020 = !DILocation(line: 494, column: 9, scope: !1019)
!1021 = !DILocation(line: 495, column: 5, scope: !1019)
!1022 = !DILocation(line: 496, column: 1, scope: !997, atomGroup: 6, atomRank: 1)
!1023 = !DISubprogram(name: "BtlScript_IsTextShown", scope: !17, file: !17, line: 34, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1024 = !DISubprogram(name: "Voice_IsStopped", scope: !17, file: !17, line: 27, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubprogram(name: "Voice_Stop", scope: !17, file: !17, line: 28, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{null, !118}
!1028 = distinct !DISubprogram(name: "BtlChar_TickVoiceTimers", scope: !17, file: !17, line: 499, type: !804, scopeLine: 499, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1029, keyInstructions: true)
!1029 = !{!1030, !1031}
!1030 = !DILocalVariable(name: "chr", arg: 1, scope: !1028, file: !17, line: 499, type: !234)
!1031 = !DILocalVariable(name: "i", scope: !1028, file: !17, line: 500, type: !118)
!1032 = !DILocation(line: 0, scope: !1028)
!1033 = !DILocation(line: 502, column: 5, scope: !1028, atomGroup: 33, atomRank: 1)
!1034 = !DILocation(line: 503, column: 13, scope: !1035)
!1035 = distinct !DILexicalBlock(scope: !1036, file: !17, line: 503, column: 13)
!1036 = distinct !DILexicalBlock(scope: !1037, file: !17, line: 502, column: 30)
!1037 = distinct !DILexicalBlock(scope: !1028, file: !17, line: 502, column: 5)
!1038 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 4, atomRank: 2)
!1039 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 4, atomRank: 1)
!1040 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 5, atomRank: 2)
!1041 = distinct !DILexicalBlock(scope: !1035, file: !17, line: 503, column: 38)
!1042 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 5, atomRank: 1)
!1043 = !DILocation(line: 505, column: 9, scope: !1041)
!1044 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 34, atomRank: 2)
!1045 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 34, atomRank: 1)
!1046 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 35, atomRank: 2)
!1047 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 35, atomRank: 1)
!1048 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 39, atomRank: 2)
!1049 = !DILocation(line: 503, column: 33, scope: !1035, atomGroup: 39, atomRank: 1)
!1050 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 40, atomRank: 2)
!1051 = !DILocation(line: 504, column: 32, scope: !1041, atomGroup: 40, atomRank: 1)
!1052 = !DILocation(line: 502, column: 26, scope: !1037, atomGroup: 41, atomRank: 2)
!1053 = !DILocation(line: 502, column: 19, scope: !1037, atomGroup: 42, atomRank: 1)
!1054 = !DILocation(line: 502, column: 5, scope: !1028, atomGroup: 43, atomRank: 1)
!1055 = distinct !{!1055, !1056, !1057}
!1056 = !DILocation(line: 502, column: 5, scope: !1028)
!1057 = !DILocation(line: 506, column: 5, scope: !1028)
!1058 = !DILocation(line: 507, column: 1, scope: !1028, atomGroup: 8, atomRank: 1)
!1059 = distinct !DISubprogram(name: "BtlChar_PlayVoiceSingle", scope: !17, file: !17, line: 510, type: !910, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1060, keyInstructions: true)
!1060 = !{!1061, !1062, !1063}
!1061 = !DILocalVariable(name: "chr", arg: 1, scope: !1059, file: !17, line: 510, type: !234)
!1062 = !DILocalVariable(name: "kind", arg: 2, scope: !1059, file: !17, line: 510, type: !118)
!1063 = !DILocalVariable(name: "ent", scope: !1059, file: !17, line: 511, type: !918)
!1064 = !DILocation(line: 0, scope: !1059)
!1065 = !DILocation(line: 0, scope: !889, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 511, column: 42, scope: !1059)
!1067 = !DILocation(line: 443, column: 13, scope: !889, inlinedAt: !1066)
!1068 = !DILocation(line: 443, column: 24, scope: !889, inlinedAt: !1066)
!1069 = !DILocation(line: 443, column: 13, scope: !889, inlinedAt: !1066, atomGroup: 1, atomRank: 3)
!1070 = !DILocation(line: 513, column: 14, scope: !1071)
!1071 = distinct !DILexicalBlock(scope: !1059, file: !17, line: 513, column: 9)
!1072 = !DILocation(line: 513, column: 20, scope: !1071, atomGroup: 2, atomRank: 2)
!1073 = !DILocation(line: 513, column: 20, scope: !1071, atomGroup: 2, atomRank: 1)
!1074 = !DILocation(line: 514, column: 38, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1071, file: !17, line: 513, column: 25)
!1076 = !DILocation(line: 514, column: 33, scope: !1075)
!1077 = !DILocation(line: 514, column: 9, scope: !1075)
!1078 = !DILocation(line: 515, column: 5, scope: !1075)
!1079 = !DILocation(line: 516, column: 1, scope: !1059, atomGroup: 3, atomRank: 1)
!1080 = !DISubprogram(name: "BtlCharSnd_StopOwn", scope: !17, file: !17, line: 33, type: !910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1081 = distinct !DISubprogram(name: "Port_FusionRosterReady", scope: !17, file: !17, line: 519, type: !221, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1082 = !DILocation(line: 519, column: 41, scope: !1081)
!1083 = !DILocation(line: 519, column: 50, scope: !1081, atomGroup: 1, atomRank: 3)
!1084 = !DILocation(line: 519, column: 50, scope: !1081, atomGroup: 1, atomRank: 2)
!1085 = !DILocation(line: 519, column: 34, scope: !1081, atomGroup: 1, atomRank: 1)
