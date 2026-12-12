; ModuleID = '/src/src/battle/btl_char_cam.c'
source_filename = "/src/src/battle/btl_char_cam.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ChrCam_GetOffset(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((12, 16)) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !127, !DIExpression(), !133)
    #dbg_value(ptr %1, !128, !DIExpression(), !133)
    #dbg_value(i32 %2, !129, !DIExpression(), !133)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !134
  %5 = load i32, ptr %4, align 4, !dbg !134
  %6 = tail call float @BtlCharApi_GetHeight(i32 noundef %5) #3, !dbg !135
    #dbg_value(float %6, !130, !DIExpression(), !133)
    #dbg_value(float 0.000000e+00, !132, !DIExpression(), !133)
  %7 = fmul float %6, 5.000000e-01, !dbg !136
  %8 = fadd float %7, 1.000000e+00, !dbg !137
    #dbg_value(float %8, !131, !DIExpression(), !133)
  %9 = fcmp olt float %8, 1.000000e+01, !dbg !138
  %10 = select i1 %9, float 1.000000e+01, float %8, !dbg !140
    #dbg_value(float %10, !131, !DIExpression(), !133)
  switch i32 %2, label %23 [
    i32 1, label %13
    i32 2, label %11
    i32 0, label %12
  ], !dbg !141

11:                                               ; preds = %3
    #dbg_value(float %22, !132, !DIExpression(), !133)
  br label %13, !dbg !142

12:                                               ; preds = %3
    #dbg_value(float %22, !132, !DIExpression(), !133)
  br label %13, !dbg !144

13:                                               ; preds = %3, %11, %12
  %14 = phi float [ 0xBFF3333320000000, %12 ], [ -2.000000e+00, %11 ], [ -1.500000e+00, %3 ]
  %15 = phi float [ 0xC003333320000000, %12 ], [ 0xC00A666660000000, %11 ], [ 0xC006666660000000, %3 ]
  %16 = phi float [ 0xBFA9999980000000, %12 ], [ 0xBFB9999980000000, %11 ], [ 0xBFAEB851E0000000, %3 ]
  store float 0.000000e+00, ptr %1, align 4, !dbg !145
  %17 = fmul float %10, %14, !dbg !145
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !145
  store float %17, ptr %18, align 4, !dbg !145
  %19 = fmul float %10, %15, !dbg !145
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !145
  store float %19, ptr %20, align 4, !dbg !145
  %21 = fmul float %6, 0x3F50624DC0000000, !dbg !145
  %22 = fsub float %16, %21, !dbg !145
  br label %23, !dbg !146

23:                                               ; preds = %13, %3
  %24 = phi float [ 0.000000e+00, %3 ], [ %22, %13 ], !dbg !133
    #dbg_value(float %24, !132, !DIExpression(), !133)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !146
  store float 1.000000e+00, ptr %25, align 4, !dbg !147
  ret float %24, !dbg !148
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !149 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ChrCam_CalcRate(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !153 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !163
    #dbg_assign(i1 poison, !160, !DIExpression(), !163, ptr %4, !DIExpression(), !164)
    #dbg_value(ptr %0, !157, !DIExpression(), !164)
    #dbg_value(ptr %1, !158, !DIExpression(), !164)
    #dbg_value(ptr %2, !159, !DIExpression(), !164)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !165
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %2, ptr noundef %1) #3, !dbg !166
  %5 = call float @Vec3_Length(ptr noundef nonnull %4) #3, !dbg !167
    #dbg_value(float %5, !161, !DIExpression(), !164)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !168
  %7 = load i32, ptr %6, align 4, !dbg !168
  %8 = call float @BtlCharApi_GetHeight(i32 noundef %7) #3, !dbg !169
  %9 = fdiv float %5, %8, !dbg !170
  %10 = fmul float %9, 0x3FC9999980000000, !dbg !171
  %11 = fadd float %10, 0x3FC9999980000000, !dbg !172
    #dbg_value(float %11, !162, !DIExpression(), !164)
  %12 = fcmp ogt float %11, 1.000000e+00, !dbg !173
  %13 = select i1 %12, float 1.000000e+00, float %11, !dbg !175
    #dbg_value(float %13, !162, !DIExpression(), !164)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !176
  ret float %13, !dbg !177
}

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ChrCam_GetRate(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !184 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !195
    #dbg_value(ptr %0, !186, !DIExpression(), !196)
    #dbg_value(ptr %1, !187, !DIExpression(), !196)
    #dbg_value(ptr %2, !188, !DIExpression(), !196)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !197
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !198
    #dbg_value(ptr addrspace(271) %6, !189, !DIExpression(), !196)
    #dbg_value(float 0x3F8B4E8180000000, !191, !DIExpression(), !199)
    #dbg_assign(i1 poison, !160, !DIExpression(), !195, ptr %4, !DIExpression(), !200)
    #dbg_value(ptr %0, !157, !DIExpression(), !200)
    #dbg_value(ptr %1, !158, !DIExpression(), !200)
    #dbg_value(ptr %2, !159, !DIExpression(), !200)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !202
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %2, ptr noundef %1) #3, !dbg !203
  %7 = call float @Vec3_Length(ptr noundef nonnull %4) #3, !dbg !204
    #dbg_value(float %7, !161, !DIExpression(), !200)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !205
  %9 = load i32, ptr %8, align 4, !dbg !205
  %10 = call float @BtlCharApi_GetHeight(i32 noundef %9) #3, !dbg !206
  %11 = fdiv float %7, %10, !dbg !207
  %12 = fmul float %11, 0x3FC9999980000000, !dbg !208
  %13 = fadd float %12, 0x3FC9999980000000, !dbg !209
    #dbg_value(float %13, !162, !DIExpression(), !200)
  %14 = fcmp ogt float %13, 1.000000e+00, !dbg !210
  %15 = select i1 %14, float 1.000000e+00, float %13, !dbg !211
    #dbg_value(float %15, !162, !DIExpression(), !200)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !212
    #dbg_value(float %15, !193, !DIExpression(), !199)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148, !dbg !213
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !214
    #dbg_value(float %17, !194, !DIExpression(), !199)
  %18 = call float @BtlUtil_ApproachF(float noundef %17, float noundef %15, float noundef 0x3F8B4E8180000000) #3, !dbg !215
  store float %18, ptr addrspace(271) %16, align 4, !dbg !216
  %19 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 207) #3, !dbg !217
  %20 = icmp eq i32 %19, 0, !dbg !219
  br i1 %20, label %22, label %21, !dbg !220

21:                                               ; preds = %3
  store float 0x3FD3333320000000, ptr addrspace(271) %16, align 4, !dbg !221
  br label %36, !dbg !223

22:                                               ; preds = %3
  %23 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 208) #3, !dbg !224
  %24 = icmp eq i32 %23, 0, !dbg !226
  br i1 %24, label %26, label %25, !dbg !227

25:                                               ; preds = %22
  store float 2.500000e-01, ptr addrspace(271) %16, align 4, !dbg !228
  br label %36, !dbg !230

26:                                               ; preds = %22
  %27 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 209) #3, !dbg !231
  %28 = icmp eq i32 %27, 0, !dbg !233
  br i1 %28, label %30, label %29, !dbg !234

29:                                               ; preds = %26
  store float 0x3FC9999980000000, ptr addrspace(271) %16, align 4, !dbg !235
  br label %36, !dbg !237

30:                                               ; preds = %26
  %31 = call i32 @BtlChars_IsTimeStopped() #3, !dbg !238
  %32 = icmp eq i32 %31, 0, !dbg !240
  br i1 %32, label %33, label %35, !dbg !241

33:                                               ; preds = %30
  %34 = load float, ptr addrspace(271) %16, align 4, !dbg !242
  br label %36, !dbg !241

35:                                               ; preds = %30
  store float 1.000000e+00, ptr addrspace(271) %16, align 4, !dbg !243
  br label %36, !dbg !245

36:                                               ; preds = %33, %25, %35, %29, %21
  %37 = phi float [ %34, %33 ], [ 2.500000e-01, %25 ], [ 1.000000e+00, %35 ], [ 0x3FC9999980000000, %29 ], [ 0x3FD3333320000000, %21 ], !dbg !242
  ret float %37, !dbg !246
}

; Function Attrs: noimplicitfloat
declare !dbg !247 dso_local float @BtlUtil_ApproachF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !250 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ChrCam_GetBob(ptr noundef %0) local_unnamed_addr #0 !dbg !256 {
    #dbg_value(ptr %0, !260, !DIExpression(), !262)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !263
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !264
    #dbg_value(ptr addrspace(271) %3, !261, !DIExpression(), !262)
  %4 = tail call i32 @BtlChars_IsTimeStopped() #3, !dbg !265
  %5 = icmp eq i32 %4, 0, !dbg !267
  br i1 %5, label %6, label %10, !dbg !268

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !269
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !269
  %9 = icmp eq i32 %8, 0, !dbg !270
  br i1 %9, label %10, label %12, !dbg !271

10:                                               ; preds = %6, %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !272
  store float 0.000000e+00, ptr addrspace(271) %11, align 4, !dbg !274
  br label %36, !dbg !275

12:                                               ; preds = %6
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #3, !dbg !276
  %14 = icmp eq i32 %13, 0, !dbg !278
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !279
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !279
  br i1 %14, label %20, label %17, !dbg !280

17:                                               ; preds = %12
  %18 = fadd float %16, 0x3FA57254A0000000, !dbg !281
  %19 = tail call float @BtlUtil_WrapAngle(float noundef %18) #3, !dbg !283
  br label %32, !dbg !284

20:                                               ; preds = %12
  %21 = fcmp ogt float %16, 0x3FF921FB40000000, !dbg !285
  %22 = fsub float 0x400921FB40000000, %16, !dbg !288
  %23 = select i1 %21, float %22, float %16, !dbg !288
  %24 = fcmp olt float %23, 0xBFF921FB40000000, !dbg !289
  %25 = or i1 %21, %24, !dbg !291
  br i1 %25, label %26, label %29, !dbg !291

26:                                               ; preds = %20
  %27 = fsub float 0xC00921FB40000000, %23, !dbg !292
  %28 = select i1 %24, float %27, float %23, !dbg !292
  store float %28, ptr addrspace(271) %15, align 4, !dbg !291
  br label %29, !dbg !291

29:                                               ; preds = %20, %26
  %30 = phi float [ %16, %20 ], [ %28, %26 ], !dbg !291
  %31 = tail call float @BtlUtil_ApproachF(float noundef %30, float noundef 0.000000e+00, float noundef 0x3FBACEE9C0000000) #3, !dbg !293
  br label %32

32:                                               ; preds = %29, %17
  %33 = phi float [ %31, %29 ], [ %19, %17 ]
  store float %33, ptr addrspace(271) %15, align 4, !dbg !279
  %34 = tail call float @Mathf_Sin(float noundef %33) #3, !dbg !294
  %35 = fmul float %34, 1.500000e+00, !dbg !295
  br label %36, !dbg !296

36:                                               ; preds = %32, %10
  %37 = phi float [ 0.000000e+00, %10 ], [ %35, %32 ], !dbg !262
  ret float %37, !dbg !297
}

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !301 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_cam.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "ChrCam_GetOffset", scope: !11, file: !11, line: 18, type: !12, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !126, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/btl_char_cam.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !17, !125, !23}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamChr", file: !19, line: 173, baseType: !20)
!19 = !DIFile(filename: "include/battle/btl_char_cam.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamChr", file: !19, line: 161, size: 45056, elements: !21)
!21 = !{!22, !25, !26, !27, !28, !48, !52, !83, !116, !120, !121}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !20, file: !19, line: 162, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !24)
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !20, file: !19, line: 163, baseType: !23, size: 32, offset: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !20, file: !19, line: 164, baseType: !23, size: 32, offset: 64)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !20, file: !19, line: 165, baseType: !23, size: 32, offset: 96)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !20, file: !19, line: 166, baseType: !29, size: 1216, offset: 128)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamBody", file: !19, line: 158, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamBody", file: !19, line: 154, size: 1216, elements: !31)
!31 = !{!32, !41, !47}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !30, file: !19, line: 155, baseType: !33, size: 128)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !34, line: 13, baseType: !35)
!34 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !34, line: 8, size: 128, elements: !36)
!36 = !{!37, !38, !39, !40}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !35, file: !34, line: 9, baseType: !16, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !35, file: !34, line: 10, baseType: !16, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !35, file: !34, line: 11, baseType: !16, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !35, file: !34, line: 12, baseType: !16, size: 32, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !30, file: !19, line: 156, baseType: !42, size: 1056, offset: 128)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1056, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 132)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !30, file: !19, line: 157, baseType: !14, size: 32, offset: 1184)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !20, file: !19, line: 167, baseType: !49, size: 7104, offset: 1344)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 7104, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 888)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !20, file: !19, line: 168, baseType: !53, size: 1280, offset: 8448)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCam", file: !19, line: 69, baseType: !54)
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCam", file: !19, line: 50, size: 1280, elements: !55)
!55 = !{!56, !57, !58, !59, !60, !61, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !54, file: !19, line: 51, baseType: !33, size: 128)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !54, file: !19, line: 52, baseType: !33, size: 128, offset: 128)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !54, file: !19, line: 53, baseType: !33, size: 128, offset: 256)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !54, file: !19, line: 54, baseType: !33, size: 128, offset: 384)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !54, file: !19, line: 55, baseType: !33, size: 128, offset: 512)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !54, file: !19, line: 56, baseType: !62, size: 256, offset: 640)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "CamShake", file: !63, line: 122, baseType: !64)
!63 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CamShake", file: !63, line: 119, size: 256, elements: !65)
!65 = !{!66, !70}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !64, file: !63, line: 120, baseType: !67, size: 128)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 4)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !64, file: !63, line: 121, baseType: !67, size: 128, offset: 128)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "hitObj", scope: !54, file: !19, line: 57, baseType: !23, size: 32, offset: 896)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !54, file: !19, line: 58, baseType: !23, size: 32, offset: 928)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "hitFrac", scope: !54, file: !19, line: 59, baseType: !14, size: 32, offset: 960)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "distMode", scope: !54, file: !19, line: 60, baseType: !23, size: 32, offset: 992)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !54, file: !19, line: 61, baseType: !14, size: 32, offset: 1024)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "yawStep", scope: !54, file: !19, line: 62, baseType: !14, size: 32, offset: 1056)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !54, file: !19, line: 63, baseType: !14, size: 32, offset: 1088)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "yawOfs", scope: !54, file: !19, line: 64, baseType: !14, size: 32, offset: 1120)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "bob", scope: !54, file: !19, line: 65, baseType: !14, size: 32, offset: 1152)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !54, file: !19, line: 66, baseType: !14, size: 32, offset: 1184)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !54, file: !19, line: 67, baseType: !23, size: 32, offset: 1216)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !54, file: !19, line: 68, baseType: !23, size: 32, offset: 1248)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !20, file: !19, line: 169, baseType: !84, size: 1408, offset: 9728)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrCamCut", file: !19, line: 108, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrCamCut", file: !19, line: 84, size: 1408, elements: !86)
!86 = !{!87, !88, !89, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !85, file: !19, line: 85, baseType: !23, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !85, file: !19, line: 86, baseType: !23, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !85, file: !19, line: 87, baseType: !90, size: 64, offset: 64)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 8)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "vecA", scope: !85, file: !19, line: 88, baseType: !33, size: 128, offset: 128)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "vecADelta", scope: !85, file: !19, line: 89, baseType: !33, size: 128, offset: 256)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "vecB", scope: !85, file: !19, line: 90, baseType: !33, size: 128, offset: 384)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "vecBDelta", scope: !85, file: !19, line: 91, baseType: !33, size: 128, offset: 512)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "vecC", scope: !85, file: !19, line: 92, baseType: !33, size: 128, offset: 640)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "vecCDelta", scope: !85, file: !19, line: 93, baseType: !33, size: 128, offset: 768)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "valA", scope: !85, file: !19, line: 94, baseType: !14, size: 32, offset: 896)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "valADelta", scope: !85, file: !19, line: 95, baseType: !14, size: 32, offset: 928)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "valB", scope: !85, file: !19, line: 96, baseType: !14, size: 32, offset: 960)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "valBDelta", scope: !85, file: !19, line: 97, baseType: !14, size: 32, offset: 992)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "valC", scope: !85, file: !19, line: 98, baseType: !14, size: 32, offset: 1024)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "valCDelta", scope: !85, file: !19, line: 99, baseType: !14, size: 32, offset: 1056)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !85, file: !19, line: 100, baseType: !23, size: 32, offset: 1088)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !85, file: !19, line: 101, baseType: !23, size: 32, offset: 1120)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !85, file: !19, line: 102, baseType: !23, size: 32, offset: 1152)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk94", scope: !85, file: !19, line: 103, baseType: !23, size: 32, offset: 1184)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !85, file: !19, line: 104, baseType: !23, size: 32, offset: 1216)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !85, file: !19, line: 105, baseType: !23, size: 32, offset: 1248)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !85, file: !19, line: 106, baseType: !23, size: 32, offset: 1280)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !85, file: !19, line: 107, baseType: !113, size: 96, offset: 1312)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 96, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 12)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk570", scope: !20, file: !19, line: 170, baseType: !117, size: 8224, offset: 11136)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 8224, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 1028)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !20, file: !19, line: 171, baseType: !23, size: 32, offset: 19360)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !20, file: !19, line: 172, baseType: !122, size: 25664, offset: 19392)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 25664, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 3208)
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!126 = !{!127, !128, !129, !130, !131, !132}
!127 = !DILocalVariable(name: "chr", arg: 1, scope: !10, file: !11, line: 18, type: !17)
!128 = !DILocalVariable(name: "out", arg: 2, scope: !10, file: !11, line: 18, type: !125)
!129 = !DILocalVariable(name: "mode", arg: 3, scope: !10, file: !11, line: 18, type: !23)
!130 = !DILocalVariable(name: "scale", scope: !10, file: !11, line: 19, type: !14)
!131 = !DILocalVariable(name: "dist", scope: !10, file: !11, line: 20, type: !14)
!132 = !DILocalVariable(name: "pitch", scope: !10, file: !11, line: 21, type: !14)
!133 = !DILocation(line: 0, scope: !10)
!134 = !DILocation(line: 23, column: 39, scope: !10)
!135 = !DILocation(line: 23, column: 13, scope: !10, atomGroup: 1, atomRank: 2)
!136 = !DILocation(line: 25, column: 18, scope: !10)
!137 = !DILocation(line: 25, column: 34, scope: !10, atomGroup: 3, atomRank: 2)
!138 = !DILocation(line: 26, column: 14, scope: !139, atomGroup: 4, atomRank: 2)
!139 = distinct !DILexicalBlock(scope: !10, file: !11, line: 26, column: 9)
!140 = !DILocation(line: 26, column: 14, scope: !139, atomGroup: 4, atomRank: 1)
!141 = !DILocation(line: 29, column: 5, scope: !10, atomGroup: 6, atomRank: 1)
!142 = !DILocation(line: 41, column: 13, scope: !143, atomGroup: 16, atomRank: 1)
!143 = distinct !DILexicalBlock(scope: !10, file: !11, line: 29, column: 19)
!144 = !DILocation(line: 47, column: 13, scope: !143, atomGroup: 21, atomRank: 1)
!145 = !DILocation(line: 0, scope: !143)
!146 = !DILocation(line: 49, column: 10, scope: !10)
!147 = !DILocation(line: 49, column: 12, scope: !10, atomGroup: 22, atomRank: 1)
!148 = !DILocation(line: 50, column: 5, scope: !10, atomGroup: 24, atomRank: 1)
!149 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !150, file: !150, line: 69, type: !151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!150 = !DIFile(filename: "include/battle/btl_char_cam_int.h", directory: "/src")
!151 = !DISubroutineType(types: !152)
!152 = !{!14, !23}
!153 = distinct !DISubprogram(name: "ChrCam_CalcRate", scope: !11, file: !11, line: 54, type: !154, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !156, keyInstructions: true)
!154 = !DISubroutineType(types: !155)
!155 = !{!14, !17, !125, !125}
!156 = !{!157, !158, !159, !160, !161, !162}
!157 = !DILocalVariable(name: "chr", arg: 1, scope: !153, file: !11, line: 54, type: !17)
!158 = !DILocalVariable(name: "eye", arg: 2, scope: !153, file: !11, line: 54, type: !125)
!159 = !DILocalVariable(name: "target", arg: 3, scope: !153, file: !11, line: 54, type: !125)
!160 = !DILocalVariable(name: "d", scope: !153, file: !11, line: 55, type: !33)
!161 = !DILocalVariable(name: "len", scope: !153, file: !11, line: 56, type: !14)
!162 = !DILocalVariable(name: "rate", scope: !153, file: !11, line: 57, type: !14)
!163 = distinct !DIAssignID()
!164 = !DILocation(line: 0, scope: !153)
!165 = !DILocation(line: 55, column: 5, scope: !153)
!166 = !DILocation(line: 59, column: 5, scope: !153)
!167 = !DILocation(line: 60, column: 11, scope: !153, atomGroup: 1, atomRank: 2)
!168 = !DILocation(line: 61, column: 44, scope: !153)
!169 = !DILocation(line: 61, column: 18, scope: !153)
!170 = !DILocation(line: 61, column: 16, scope: !153)
!171 = !DILocation(line: 61, column: 51, scope: !153)
!172 = !DILocation(line: 61, column: 67, scope: !153, atomGroup: 2, atomRank: 2)
!173 = !DILocation(line: 62, column: 23, scope: !174, atomGroup: 3, atomRank: 2)
!174 = distinct !DILexicalBlock(scope: !153, file: !11, line: 62, column: 9)
!175 = !DILocation(line: 62, column: 23, scope: !174, atomGroup: 3, atomRank: 1)
!176 = !DILocation(line: 66, column: 1, scope: !153)
!177 = !DILocation(line: 65, column: 5, scope: !153, atomGroup: 6, atomRank: 1)
!178 = !DISubprogram(name: "Vec4_Sub", scope: !150, file: !150, line: 16, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{null, !125, !125, !125}
!181 = !DISubprogram(name: "Vec3_Length", scope: !150, file: !150, line: 19, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DISubroutineType(types: !183)
!183 = !{!14, !125}
!184 = distinct !DISubprogram(name: "ChrCam_GetRate", scope: !11, file: !11, line: 69, type: !154, scopeLine: 69, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !185, keyInstructions: true)
!185 = !{!186, !187, !188, !189, !191, !193, !194}
!186 = !DILocalVariable(name: "chr", arg: 1, scope: !184, file: !11, line: 69, type: !17)
!187 = !DILocalVariable(name: "eye", arg: 2, scope: !184, file: !11, line: 69, type: !125)
!188 = !DILocalVariable(name: "target", arg: 3, scope: !184, file: !11, line: 69, type: !125)
!189 = !DILocalVariable(name: "cam", scope: !184, file: !11, line: 70, type: !190)
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!191 = !DILocalVariable(name: "__r2l1", scope: !192, file: !11, line: 72, type: !16)
!192 = distinct !DILexicalBlock(scope: !184, file: !11, line: 72, column: 18)
!193 = !DILocalVariable(name: "__r2l2", scope: !192, file: !11, line: 72, type: !14)
!194 = !DILocalVariable(name: "__r2l3", scope: !192, file: !11, line: 72, type: !14)
!195 = distinct !DIAssignID()
!196 = !DILocation(line: 0, scope: !184)
!197 = !DILocation(line: 70, column: 41, scope: !184, atomGroup: 1, atomRank: 3)
!198 = !DILocation(line: 70, column: 35, scope: !184, atomGroup: 1, atomRank: 2)
!199 = !DILocation(line: 0, scope: !192)
!200 = !DILocation(line: 0, scope: !153, inlinedAt: !201)
!201 = distinct !DILocation(line: 72, column: 80, scope: !192)
!202 = !DILocation(line: 55, column: 5, scope: !153, inlinedAt: !201)
!203 = !DILocation(line: 59, column: 5, scope: !153, inlinedAt: !201)
!204 = !DILocation(line: 60, column: 11, scope: !153, inlinedAt: !201, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 61, column: 44, scope: !153, inlinedAt: !201)
!206 = !DILocation(line: 61, column: 18, scope: !153, inlinedAt: !201)
!207 = !DILocation(line: 61, column: 16, scope: !153, inlinedAt: !201)
!208 = !DILocation(line: 61, column: 51, scope: !153, inlinedAt: !201)
!209 = !DILocation(line: 61, column: 67, scope: !153, inlinedAt: !201, atomGroup: 2, atomRank: 2)
!210 = !DILocation(line: 62, column: 23, scope: !174, inlinedAt: !201, atomGroup: 3, atomRank: 2)
!211 = !DILocation(line: 62, column: 23, scope: !174, inlinedAt: !201, atomGroup: 3, atomRank: 1)
!212 = !DILocation(line: 66, column: 1, scope: !153, inlinedAt: !201)
!213 = !DILocation(line: 72, column: 143, scope: !192)
!214 = !DILocation(line: 72, column: 143, scope: !192, atomGroup: 5, atomRank: 2)
!215 = !DILocation(line: 72, column: 150, scope: !192, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 72, column: 15, scope: !184, atomGroup: 2, atomRank: 1)
!217 = !DILocation(line: 73, column: 9, scope: !218)
!218 = distinct !DILexicalBlock(scope: !184, file: !11, line: 73, column: 9)
!219 = !DILocation(line: 73, column: 9, scope: !218, atomGroup: 6, atomRank: 2)
!220 = !DILocation(line: 73, column: 9, scope: !218, atomGroup: 6, atomRank: 1)
!221 = !DILocation(line: 74, column: 19, scope: !222, atomGroup: 7, atomRank: 1)
!222 = distinct !DILexicalBlock(scope: !218, file: !11, line: 73, column: 38)
!223 = !DILocation(line: 75, column: 5, scope: !222)
!224 = !DILocation(line: 75, column: 16, scope: !225)
!225 = distinct !DILexicalBlock(scope: !218, file: !11, line: 75, column: 16)
!226 = !DILocation(line: 75, column: 16, scope: !225, atomGroup: 8, atomRank: 2)
!227 = !DILocation(line: 75, column: 16, scope: !225, atomGroup: 8, atomRank: 1)
!228 = !DILocation(line: 76, column: 19, scope: !229, atomGroup: 9, atomRank: 1)
!229 = distinct !DILexicalBlock(scope: !225, file: !11, line: 75, column: 45)
!230 = !DILocation(line: 77, column: 5, scope: !229)
!231 = !DILocation(line: 77, column: 16, scope: !232)
!232 = distinct !DILexicalBlock(scope: !225, file: !11, line: 77, column: 16)
!233 = !DILocation(line: 77, column: 16, scope: !232, atomGroup: 10, atomRank: 2)
!234 = !DILocation(line: 77, column: 16, scope: !232, atomGroup: 10, atomRank: 1)
!235 = !DILocation(line: 78, column: 19, scope: !236, atomGroup: 11, atomRank: 1)
!236 = distinct !DILexicalBlock(scope: !232, file: !11, line: 77, column: 45)
!237 = !DILocation(line: 79, column: 5, scope: !236)
!238 = !DILocation(line: 79, column: 16, scope: !239)
!239 = distinct !DILexicalBlock(scope: !232, file: !11, line: 79, column: 16)
!240 = !DILocation(line: 79, column: 16, scope: !239, atomGroup: 12, atomRank: 2)
!241 = !DILocation(line: 79, column: 16, scope: !239, atomGroup: 12, atomRank: 1)
!242 = !DILocation(line: 82, column: 17, scope: !184, atomGroup: 15, atomRank: 2)
!243 = !DILocation(line: 80, column: 19, scope: !244, atomGroup: 13, atomRank: 1)
!244 = distinct !DILexicalBlock(scope: !239, file: !11, line: 79, column: 42)
!245 = !DILocation(line: 81, column: 5, scope: !244)
!246 = !DILocation(line: 82, column: 5, scope: !184, atomGroup: 15, atomRank: 1)
!247 = !DISubprogram(name: "BtlUtil_ApproachF", scope: !150, file: !150, line: 36, type: !248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!248 = !DISubroutineType(types: !249)
!249 = !{!14, !14, !14, !14}
!250 = !DISubprogram(name: "BtlChar_TestFlag", scope: !150, file: !150, line: 44, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!251 = !DISubroutineType(types: !252)
!252 = !{!23, !17, !23}
!253 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !150, file: !150, line: 51, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubroutineType(types: !255)
!255 = !{!23}
!256 = distinct !DISubprogram(name: "ChrCam_GetBob", scope: !11, file: !11, line: 88, type: !257, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !259, keyInstructions: true)
!257 = !DISubroutineType(types: !258)
!258 = !{!14, !17}
!259 = !{!260, !261}
!260 = !DILocalVariable(name: "chr", arg: 1, scope: !256, file: !11, line: 88, type: !17)
!261 = !DILocalVariable(name: "cam", scope: !256, file: !11, line: 89, type: !190)
!262 = !DILocation(line: 0, scope: !256)
!263 = !DILocation(line: 89, column: 41, scope: !256, atomGroup: 1, atomRank: 3)
!264 = !DILocation(line: 89, column: 35, scope: !256, atomGroup: 1, atomRank: 2)
!265 = !DILocation(line: 91, column: 9, scope: !266)
!266 = distinct !DILexicalBlock(scope: !256, file: !11, line: 91, column: 9)
!267 = !DILocation(line: 91, column: 9, scope: !266, atomGroup: 2, atomRank: 2)
!268 = !DILocation(line: 91, column: 34, scope: !266, atomGroup: 2, atomRank: 1)
!269 = !DILocation(line: 91, column: 42, scope: !266)
!270 = !DILocation(line: 91, column: 48, scope: !266, atomGroup: 3, atomRank: 2)
!271 = !DILocation(line: 91, column: 34, scope: !266, atomGroup: 3, atomRank: 1)
!272 = !DILocation(line: 92, column: 14, scope: !273)
!273 = distinct !DILexicalBlock(scope: !266, file: !11, line: 91, column: 54)
!274 = !DILocation(line: 92, column: 18, scope: !273, atomGroup: 4, atomRank: 1)
!275 = !DILocation(line: 93, column: 9, scope: !273, atomGroup: 5, atomRank: 1)
!276 = !DILocation(line: 95, column: 9, scope: !277)
!277 = distinct !DILexicalBlock(scope: !256, file: !11, line: 95, column: 9)
!278 = !DILocation(line: 95, column: 9, scope: !277, atomGroup: 6, atomRank: 2)
!279 = !DILocation(line: 0, scope: !277)
!280 = !DILocation(line: 95, column: 9, scope: !277, atomGroup: 6, atomRank: 1)
!281 = !DILocation(line: 96, column: 47, scope: !282)
!282 = distinct !DILexicalBlock(scope: !277, file: !11, line: 95, column: 37)
!283 = !DILocation(line: 96, column: 20, scope: !282, atomGroup: 7, atomRank: 2)
!284 = !DILocation(line: 97, column: 5, scope: !282)
!285 = !DILocation(line: 98, column: 27, scope: !286, atomGroup: 8, atomRank: 2)
!286 = distinct !DILexicalBlock(scope: !287, file: !11, line: 98, column: 13)
!287 = distinct !DILexicalBlock(scope: !277, file: !11, line: 97, column: 12)
!288 = !DILocation(line: 98, column: 27, scope: !286, atomGroup: 8, atomRank: 1)
!289 = !DILocation(line: 101, column: 22, scope: !290, atomGroup: 10, atomRank: 2)
!290 = distinct !DILexicalBlock(scope: !287, file: !11, line: 101, column: 13)
!291 = !DILocation(line: 104, column: 43, scope: !287)
!292 = !DILocation(line: 101, column: 22, scope: !290, atomGroup: 10, atomRank: 1)
!293 = !DILocation(line: 104, column: 20, scope: !287, atomGroup: 12, atomRank: 2)
!294 = !DILocation(line: 106, column: 12, scope: !256)
!295 = !DILocation(line: 106, column: 32, scope: !256, atomGroup: 13, atomRank: 2)
!296 = !DILocation(line: 106, column: 5, scope: !256, atomGroup: 13, atomRank: 1)
!297 = !DILocation(line: 107, column: 1, scope: !256, atomGroup: 14, atomRank: 1)
!298 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !150, file: !150, line: 33, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubroutineType(types: !300)
!300 = !{!14, !14}
!301 = !DISubprogram(name: "Mathf_Sin", scope: !150, file: !150, line: 25, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
