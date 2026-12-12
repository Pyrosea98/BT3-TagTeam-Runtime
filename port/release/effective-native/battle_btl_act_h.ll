; ModuleID = '/src/src/battle/btl_act_h.c'
source_filename = "/src/src/battle/btl_act_h.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActThrow_SetReleaseHeading(ptr noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !120, !DIExpression(), !155)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #2, !dbg !156
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !157
    #dbg_value(ptr addrspace(271) %3, !121, !DIExpression(), !155)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !158
  %5 = load i32, ptr %4, align 4, !dbg !158
  %6 = icmp eq i32 %5, 0, !dbg !160
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !161
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !161
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4056, !dbg !161
  %10 = load float, ptr %9, align 4, !dbg !161
  %11 = fadd float %8, %10, !dbg !161
  %12 = tail call float @BtlUtil_WrapAngle(float noundef %11) #2, !dbg !161
  br i1 %6, label %18, label %13, !dbg !162

13:                                               ; preds = %1
  %14 = fadd float %12, 0x400921FB40000000, !dbg !163
  %15 = tail call float @BtlUtil_WrapAngle(float noundef %14) #2, !dbg !165
    #dbg_value(float %15, !149, !DIExpression(), !155)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4060, !dbg !166
  %17 = load float, ptr %16, align 4, !dbg !167
    #dbg_value(float %17, !150, !DIExpression(), !155)
  br label %22, !dbg !168

18:                                               ; preds = %1
    #dbg_value(float %12, !149, !DIExpression(), !155)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4060, !dbg !169
  %20 = load float, ptr %19, align 4, !dbg !169
  %21 = fneg float %20, !dbg !171
    #dbg_value(float %21, !150, !DIExpression(), !155)
  br label %22

22:                                               ; preds = %18, %13
  %23 = phi float [ %17, %13 ], [ %21, %18 ], !dbg !161
  %24 = phi float [ %15, %13 ], [ %12, %18 ], !dbg !161
    #dbg_value(float %24, !149, !DIExpression(), !155)
    #dbg_value(float %23, !150, !DIExpression(), !155)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !172
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !172
  %27 = tail call float @Mathf_Cos(float noundef %26) #2, !dbg !173
  %28 = fmul float %23, %27, !dbg !174
    #dbg_value(float %28, !151, !DIExpression(), !175)
    #dbg_value(float %24, !153, !DIExpression(), !175)
    #dbg_value(ptr %0, !154, !DIExpression(), !175)
  tail call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %24, float noundef %28) #2, !dbg !176
  ret void, !dbg !177
}

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !182 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !185 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !186 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_GrabDash(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !189 {
    #dbg_value(ptr %0, !193, !DIExpression(), !202)
    #dbg_value(i32 %1, !194, !DIExpression(), !202)
  switch i32 %1, label %40 [
    i32 0, label %3
    i32 1, label %7
    i32 2, label %24
  ], !dbg !203

3:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !196, !DIExpression(), !204)
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #2, !dbg !205
  %5 = icmp eq i32 %4, 182, !dbg !206
  %6 = select i1 %5, i32 390, i32 148, !dbg !207
    #dbg_value(i32 %6, !200, !DIExpression(), !204)
    #dbg_value(ptr %0, !201, !DIExpression(), !204)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #2, !dbg !208
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #2, !dbg !209
  br label %40, !dbg !210

7:                                                ; preds = %2
    #dbg_value(i32 6, !195, !DIExpression(), !202)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #2, !dbg !212
  %9 = icmp eq i32 %8, 181, !dbg !214
  %10 = select i1 %9, i32 2, i32 6, !dbg !214
    #dbg_value(i32 %10, !195, !DIExpression(), !202)
  %11 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #2, !dbg !215
  switch i32 %11, label %20 [
    i32 148, label %12
    i32 390, label %14
    i32 149, label %16
    i32 157, label %16
    i32 391, label %16
  ], !dbg !216

12:                                               ; preds = %7
  %13 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 149, float noundef 0.000000e+00, i32 noundef 0) #2, !dbg !217
  br label %20, !dbg !219

14:                                               ; preds = %7
  %15 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 391, float noundef 0.000000e+00, i32 noundef 0) #2, !dbg !220
  br label %20, !dbg !221

16:                                               ; preds = %7, %7, %7
  %17 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #2, !dbg !222
  %18 = icmp eq i32 %17, 0, !dbg !224
  br i1 %18, label %20, label %19, !dbg !225

19:                                               ; preds = %16
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #2, !dbg !226
  br label %20, !dbg !228

20:                                               ; preds = %16, %19, %7, %14, %12
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %10, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #2, !dbg !229
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #2, !dbg !230
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #2, !dbg !231
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 146) #2, !dbg !232
  %21 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #2, !dbg !233
  %22 = icmp eq i32 %21, 182, !dbg !235
  br i1 %22, label %23, label %40, !dbg !236

23:                                               ; preds = %20
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 2.000000e+00) #2, !dbg !237
  br label %40, !dbg !239

24:                                               ; preds = %2
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 122) #2, !dbg !240
  %26 = icmp eq i32 %25, 0, !dbg !244
  br i1 %26, label %28, label %27, !dbg !245

27:                                               ; preds = %24
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 157, float noundef 0.000000e+00) #2, !dbg !246
  br label %28, !dbg !248

28:                                               ; preds = %27, %24
  %29 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #2, !dbg !249
  %30 = icmp eq i32 %29, 0, !dbg !251
  br i1 %30, label %40, label %31, !dbg !252

31:                                               ; preds = %28
  %32 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #2, !dbg !253
  switch i32 %32, label %40 [
    i32 180, label %33
    i32 181, label %33
    i32 182, label %39
  ], !dbg !255

33:                                               ; preds = %31, %31
  %34 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #2, !dbg !256
  %35 = and i32 %34, 512, !dbg !259
  %36 = icmp eq i32 %35, 0, !dbg !260
  br i1 %36, label %38, label %37, !dbg !261

37:                                               ; preds = %33
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 187) #2, !dbg !262
  br label %40, !dbg !264

38:                                               ; preds = %33
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 183) #2, !dbg !265
  br label %40

39:                                               ; preds = %31
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 185) #2, !dbg !267
  br label %40, !dbg !268

40:                                               ; preds = %23, %20, %3, %2, %28, %37, %38, %31, %39
  ret i32 undef, !dbg !269
}

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !273 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !276 dso_local void @BtlMove_BeginRiseToOpponent(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !277 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !278 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !281 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !282 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !288 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !289 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !290 dso_local void @BtlAnim_SetObjRate(ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !293 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !294 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !295 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_act_h.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "BtlActThrow_SetReleaseHeading", scope: !11, file: !11, line: 32, type: !12, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !119, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/btl_act_h.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHChr", file: !16, line: 93, baseType: !17)
!16 = !DIFile(filename: "include/battle/btl_act_h.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHChr", file: !16, line: 63, size: 45056, elements: !18)
!18 = !{!19, !23, !24, !25, !26, !32, !36, !40, !43, !47, !48, !52, !53, !57, !58, !59, !60, !61, !62, !63, !67, !68, !69, !73, !74, !78, !94, !98, !115}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !17, file: !16, line: 64, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !17, file: !16, line: 65, baseType: !20, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !17, file: !16, line: 66, baseType: !20, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !17, file: !16, line: 67, baseType: !20, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !17, file: !16, line: 68, baseType: !27, size: 7680, offset: 128)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 7680, elements: !30)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !29)
!29 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 960)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !17, file: !16, line: 69, baseType: !33, size: 640, offset: 7808)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 640, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 20)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !17, file: !16, line: 70, baseType: !37, size: 1088, offset: 8448)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1088, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 136)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "camSide", scope: !17, file: !16, line: 71, baseType: !41, size: 32, offset: 9536)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !42)
!42 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unk4AC", scope: !17, file: !16, line: 72, baseType: !44, size: 9664, offset: 9568)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 9664, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 1208)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !17, file: !16, line: 73, baseType: !20, size: 32, offset: 19232)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !17, file: !16, line: 74, baseType: !49, size: 64, offset: 19264)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 8)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "holdAction", scope: !17, file: !16, line: 75, baseType: !20, size: 32, offset: 19328)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !17, file: !16, line: 76, baseType: !54, size: 6976, offset: 19360)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 6976, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 872)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "switchChara", scope: !17, file: !16, line: 77, baseType: !20, size: 32, offset: 26336)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "switchCostume", scope: !17, file: !16, line: 78, baseType: !20, size: 32, offset: 26368)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "switchVariant", scope: !17, file: !16, line: 79, baseType: !20, size: 32, offset: 26400)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "switchAnimChara", scope: !17, file: !16, line: 80, baseType: !20, size: 32, offset: 26432)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "switchUnk18", scope: !17, file: !16, line: 81, baseType: !20, size: 32, offset: 26464)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "switchVoiceChara", scope: !17, file: !16, line: 82, baseType: !20, size: 32, offset: 26496)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !17, file: !16, line: 83, baseType: !64, size: 1632, offset: 26528)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1632, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 204)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !17, file: !16, line: 84, baseType: !20, size: 32, offset: 28160)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "drainTo", scope: !17, file: !16, line: 85, baseType: !20, size: 32, offset: 28192)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC8", scope: !17, file: !16, line: 86, baseType: !70, size: 1216, offset: 28224)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1216, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 152)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unkE60", scope: !17, file: !16, line: 87, baseType: !20, size: 32, offset: 29440)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unkE64", scope: !17, file: !16, line: 88, baseType: !75, size: 2656, offset: 29472)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 2656, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 332)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !17, file: !16, line: 89, baseType: !79, size: 384, offset: 32128)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHReact", file: !16, line: 43, baseType: !80)
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHReact", file: !16, line: 33, size: 384, elements: !81)
!81 = !{!82, !83, !84, !85, !86, !87, !88, !92, !93}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "reaction", scope: !80, file: !16, line: 34, baseType: !20, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !80, file: !16, line: 35, baseType: !20, size: 32, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !80, file: !16, line: 36, baseType: !20, size: 32, offset: 64)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !80, file: !16, line: 37, baseType: !20, size: 32, offset: 96)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !80, file: !16, line: 38, baseType: !20, size: 32, offset: 128)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "silent", scope: !80, file: !16, line: 39, baseType: !20, size: 32, offset: 160)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !80, file: !16, line: 40, baseType: !89, size: 128, offset: 192)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 16)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "launchA", scope: !80, file: !16, line: 41, baseType: !41, size: 32, offset: 320)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "launchB", scope: !80, file: !16, line: 42, baseType: !41, size: 32, offset: 352)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !17, file: !16, line: 90, baseType: !95, size: 5984, offset: 32512)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 5984, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 748)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !17, file: !16, line: 91, baseType: !99, size: 416, offset: 38496)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHForm", file: !16, line: 60, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHForm", file: !16, line: 46, size: 416, elements: !101)
!101 = !{!102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !100, file: !16, line: 47, baseType: !20, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !100, file: !16, line: 48, baseType: !20, size: 32, offset: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !100, file: !16, line: 49, baseType: !20, size: 32, offset: 64)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !100, file: !16, line: 50, baseType: !20, size: 32, offset: 96)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !100, file: !16, line: 51, baseType: !20, size: 32, offset: 128)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !100, file: !16, line: 52, baseType: !20, size: 32, offset: 160)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "animChara", scope: !100, file: !16, line: 53, baseType: !20, size: 32, offset: 192)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !100, file: !16, line: 54, baseType: !20, size: 32, offset: 224)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "voiceChara", scope: !100, file: !16, line: 55, baseType: !20, size: 32, offset: 256)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !100, file: !16, line: 56, baseType: !20, size: 32, offset: 288)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "objCostume", scope: !100, file: !16, line: 57, baseType: !20, size: 32, offset: 320)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "partner", scope: !100, file: !16, line: 58, baseType: !20, size: 32, offset: 352)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "objVariant", scope: !100, file: !16, line: 59, baseType: !20, size: 32, offset: 384)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk1300", scope: !17, file: !16, line: 92, baseType: !116, size: 6144, offset: 38912)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 6144, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 768)
!119 = !{!120, !121, !149, !150, !151, !153, !154}
!120 = !DILocalVariable(name: "chr", arg: 1, scope: !10, file: !11, line: 32, type: !14)
!121 = !DILocalVariable(name: "pose", scope: !10, file: !11, line: 33, type: !122)
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHPose", file: !16, line: 30, baseType: !124)
!124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHPose", file: !16, line: 20, size: 1280, elements: !125)
!125 = !{!126, !135, !136, !140, !141, !145, !146, !147, !148}
!126 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !124, file: !16, line: 21, baseType: !127, size: 128)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !128, line: 13, baseType: !129)
!128 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !128, line: 8, size: 128, elements: !130)
!130 = !{!131, !132, !133, !134}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !129, file: !128, line: 9, baseType: !42, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !129, file: !128, line: 10, baseType: !42, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !129, file: !128, line: 11, baseType: !42, size: 32, offset: 64)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !129, file: !128, line: 12, baseType: !42, size: 32, offset: 96)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !124, file: !16, line: 22, baseType: !127, size: 128, offset: 128)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !124, file: !16, line: 23, baseType: !137, size: 512, offset: 256)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 512, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "rootRot", scope: !124, file: !16, line: 24, baseType: !127, size: 128, offset: 768)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !124, file: !16, line: 25, baseType: !142, size: 256, offset: 896)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 256, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !124, file: !16, line: 26, baseType: !41, size: 32, offset: 1152)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !124, file: !16, line: 27, baseType: !41, size: 32, offset: 1184)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !124, file: !16, line: 28, baseType: !41, size: 32, offset: 1216)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !124, file: !16, line: 29, baseType: !41, size: 32, offset: 1248)
!149 = !DILocalVariable(name: "yaw", scope: !10, file: !11, line: 34, type: !41)
!150 = !DILocalVariable(name: "pitch", scope: !10, file: !11, line: 35, type: !41)
!151 = !DILocalVariable(name: "__r2l1", scope: !152, file: !11, line: 44, type: !41)
!152 = distinct !DILexicalBlock(scope: !10, file: !11, line: 44, column: 6)
!153 = !DILocalVariable(name: "__r2l2", scope: !152, file: !11, line: 44, type: !41)
!154 = !DILocalVariable(name: "__r2l3", scope: !152, file: !11, line: 44, type: !14)
!155 = !DILocation(line: 0, scope: !10)
!156 = !DILocation(line: 33, column: 41, scope: !10, atomGroup: 1, atomRank: 3)
!157 = !DILocation(line: 33, column: 41, scope: !10, atomGroup: 1, atomRank: 2)
!158 = !DILocation(line: 37, column: 20, scope: !159)
!159 = distinct !DILexicalBlock(scope: !10, file: !11, line: 37, column: 9)
!160 = !DILocation(line: 37, column: 25, scope: !159, atomGroup: 2, atomRank: 2)
!161 = !DILocation(line: 0, scope: !159)
!162 = !DILocation(line: 37, column: 25, scope: !159, atomGroup: 2, atomRank: 1)
!163 = !DILocation(line: 38, column: 86, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !11, line: 37, column: 31)
!165 = !DILocation(line: 38, column: 15, scope: !164, atomGroup: 3, atomRank: 2)
!166 = !DILocation(line: 39, column: 28, scope: !164)
!167 = !DILocation(line: 39, column: 28, scope: !164, atomGroup: 4, atomRank: 2)
!168 = !DILocation(line: 40, column: 5, scope: !164)
!169 = !DILocation(line: 42, column: 29, scope: !170)
!170 = distinct !DILexicalBlock(scope: !159, file: !11, line: 40, column: 12)
!171 = !DILocation(line: 42, column: 17, scope: !170, atomGroup: 6, atomRank: 2)
!172 = !DILocation(line: 44, column: 62, scope: !152)
!173 = !DILocation(line: 44, column: 38, scope: !152)
!174 = !DILocation(line: 44, column: 36, scope: !152, atomGroup: 7, atomRank: 2)
!175 = !DILocation(line: 0, scope: !152)
!176 = !DILocation(line: 44, column: 123, scope: !152)
!177 = !DILocation(line: 45, column: 1, scope: !10, atomGroup: 10, atomRank: 1)
!178 = !DISubprogram(name: "BtlChar_GetPos", scope: !16, file: !16, line: 140, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{!181, !14}
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!182 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !16, file: !16, line: 135, type: !183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!183 = !DISubroutineType(types: !184)
!184 = !{!41, !41}
!185 = !DISubprogram(name: "Mathf_Cos", scope: !16, file: !16, line: 125, type: !183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!186 = !DISubprogram(name: "BtlMove_SetHeading", scope: !16, file: !16, line: 191, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!187 = !DISubroutineType(types: !188)
!188 = !{null, !14, !41, !41}
!189 = distinct !DISubprogram(name: "BtlAct_GrabDash", scope: !11, file: !11, line: 54, type: !190, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !192, keyInstructions: true)
!190 = !DISubroutineType(types: !191)
!191 = !{!20, !14, !20}
!192 = !{!193, !194, !195, !196, !200, !201}
!193 = !DILocalVariable(name: "chr", arg: 1, scope: !189, file: !11, line: 54, type: !14)
!194 = !DILocalVariable(name: "phase", arg: 2, scope: !189, file: !11, line: 54, type: !20)
!195 = !DILocalVariable(name: "yawMode", scope: !189, file: !11, line: 55, type: !20)
!196 = !DILocalVariable(name: "__r2l4", scope: !197, file: !11, line: 58, type: !42)
!197 = distinct !DILexicalBlock(scope: !198, file: !11, line: 58, column: 10)
!198 = distinct !DILexicalBlock(scope: !199, file: !11, line: 57, column: 21)
!199 = distinct !DILexicalBlock(scope: !189, file: !11, line: 57, column: 9)
!200 = !DILocalVariable(name: "__r2l5", scope: !197, file: !11, line: 58, type: !22)
!201 = !DILocalVariable(name: "__r2l6", scope: !197, file: !11, line: 58, type: !14)
!202 = !DILocation(line: 0, scope: !189)
!203 = !DILocation(line: 57, column: 15, scope: !199, atomGroup: 1, atomRank: 1)
!204 = !DILocation(line: 0, scope: !197)
!205 = !DILocation(line: 58, column: 72, scope: !197)
!206 = !DILocation(line: 58, column: 95, scope: !197)
!207 = !DILocation(line: 58, column: 72, scope: !197, atomGroup: 3, atomRank: 2)
!208 = !DILocation(line: 58, column: 148, scope: !197)
!209 = !DILocation(line: 59, column: 9, scope: !198)
!210 = !DILocation(line: 61, column: 15, scope: !211, atomGroup: 5, atomRank: 1)
!211 = distinct !DILexicalBlock(scope: !189, file: !11, line: 61, column: 9)
!212 = !DILocation(line: 63, column: 17, scope: !213, atomGroup: 7, atomRank: 2)
!213 = distinct !DILexicalBlock(scope: !211, file: !11, line: 61, column: 21)
!214 = !DILocation(line: 63, column: 9, scope: !213, atomGroup: 7, atomRank: 1)
!215 = !DILocation(line: 76, column: 17, scope: !213, atomGroup: 15, atomRank: 2)
!216 = !DILocation(line: 76, column: 9, scope: !213, atomGroup: 15, atomRank: 1)
!217 = !DILocation(line: 78, column: 13, scope: !218)
!218 = distinct !DILexicalBlock(scope: !213, file: !11, line: 76, column: 37)
!219 = !DILocation(line: 79, column: 13, scope: !218, atomGroup: 16, atomRank: 1)
!220 = !DILocation(line: 81, column: 13, scope: !218)
!221 = !DILocation(line: 82, column: 13, scope: !218, atomGroup: 17, atomRank: 1)
!222 = !DILocation(line: 86, column: 17, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !11, line: 86, column: 17)
!224 = !DILocation(line: 86, column: 17, scope: !223, atomGroup: 18, atomRank: 2)
!225 = !DILocation(line: 86, column: 17, scope: !223, atomGroup: 18, atomRank: 1)
!226 = !DILocation(line: 87, column: 17, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !11, line: 86, column: 42)
!228 = !DILocation(line: 88, column: 13, scope: !227)
!229 = !DILocation(line: 91, column: 9, scope: !213)
!230 = !DILocation(line: 92, column: 9, scope: !213)
!231 = !DILocation(line: 93, column: 9, scope: !213)
!232 = !DILocation(line: 94, column: 9, scope: !213)
!233 = !DILocation(line: 95, column: 13, scope: !234)
!234 = distinct !DILexicalBlock(scope: !213, file: !11, line: 95, column: 13)
!235 = !DILocation(line: 95, column: 36, scope: !234, atomGroup: 20, atomRank: 2)
!236 = !DILocation(line: 95, column: 36, scope: !234, atomGroup: 20, atomRank: 1)
!237 = !DILocation(line: 96, column: 13, scope: !238)
!238 = distinct !DILexicalBlock(scope: !234, file: !11, line: 95, column: 45)
!239 = !DILocation(line: 97, column: 9, scope: !238)
!240 = !DILocation(line: 100, column: 13, scope: !241)
!241 = distinct !DILexicalBlock(scope: !242, file: !11, line: 100, column: 13)
!242 = distinct !DILexicalBlock(scope: !243, file: !11, line: 99, column: 21)
!243 = distinct !DILexicalBlock(scope: !189, file: !11, line: 99, column: 9)
!244 = !DILocation(line: 100, column: 13, scope: !241, atomGroup: 22, atomRank: 2)
!245 = !DILocation(line: 100, column: 13, scope: !241, atomGroup: 22, atomRank: 1)
!246 = !DILocation(line: 101, column: 13, scope: !247)
!247 = distinct !DILexicalBlock(scope: !241, file: !11, line: 100, column: 42)
!248 = !DILocation(line: 102, column: 9, scope: !247)
!249 = !DILocation(line: 103, column: 13, scope: !250)
!250 = distinct !DILexicalBlock(scope: !242, file: !11, line: 103, column: 13)
!251 = !DILocation(line: 103, column: 13, scope: !250, atomGroup: 23, atomRank: 2)
!252 = !DILocation(line: 103, column: 13, scope: !250, atomGroup: 23, atomRank: 1)
!253 = !DILocation(line: 104, column: 21, scope: !254, atomGroup: 24, atomRank: 2)
!254 = distinct !DILexicalBlock(scope: !250, file: !11, line: 103, column: 42)
!255 = !DILocation(line: 104, column: 13, scope: !254, atomGroup: 24, atomRank: 1)
!256 = !DILocation(line: 107, column: 21, scope: !257)
!257 = distinct !DILexicalBlock(scope: !258, file: !11, line: 107, column: 21)
!258 = distinct !DILexicalBlock(scope: !254, file: !11, line: 104, column: 45)
!259 = !DILocation(line: 107, column: 44, scope: !257)
!260 = !DILocation(line: 107, column: 44, scope: !257, atomGroup: 25, atomRank: 2)
!261 = !DILocation(line: 107, column: 44, scope: !257, atomGroup: 25, atomRank: 1)
!262 = !DILocation(line: 108, column: 21, scope: !263)
!263 = distinct !DILexicalBlock(scope: !257, file: !11, line: 107, column: 53)
!264 = !DILocation(line: 109, column: 17, scope: !263)
!265 = !DILocation(line: 110, column: 21, scope: !266)
!266 = distinct !DILexicalBlock(scope: !257, file: !11, line: 109, column: 24)
!267 = !DILocation(line: 114, column: 17, scope: !258)
!268 = !DILocation(line: 115, column: 17, scope: !258, atomGroup: 27, atomRank: 1)
!269 = !DILocation(line: 119, column: 1, scope: !189, atomGroup: 28, atomRank: 1)
!270 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !16, file: !16, line: 200, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubroutineType(types: !272)
!272 = !{!20, !14}
!273 = !DISubprogram(name: "BtlAnim_Play", scope: !16, file: !16, line: 171, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!274 = !DISubroutineType(types: !275)
!275 = !{null, !14, !20, !41}
!276 = !DISubprogram(name: "BtlMove_BeginRiseToOpponent", scope: !16, file: !16, line: 197, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!277 = !DISubprogram(name: "BtlAnim_GetId", scope: !16, file: !16, line: 177, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!278 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !16, file: !16, line: 181, type: !279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!279 = !DISubroutineType(types: !280)
!280 = !{!20, !14, !20, !41, !20}
!281 = !DISubprogram(name: "BtlAnim_Advance", scope: !16, file: !16, line: 180, type: !190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!282 = !DISubprogram(name: "BtlAct_Request", scope: !16, file: !16, line: 199, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!283 = !DISubroutineType(types: !284)
!284 = !{null, !14, !20}
!285 = !DISubprogram(name: "BtlMove_Step", scope: !16, file: !16, line: 189, type: !286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = !DISubroutineType(types: !287)
!287 = !{null, !14, !20, !20, !20, !41, !41}
!288 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !16, file: !16, line: 195, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!289 = !DISubprogram(name: "BtlChar_SetFlag", scope: !16, file: !16, line: 144, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!290 = !DISubprogram(name: "BtlAnim_SetObjRate", scope: !16, file: !16, line: 176, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!291 = !DISubroutineType(types: !292)
!292 = !{null, !14, !41}
!293 = !DISubprogram(name: "BtlChar_TestFlag", scope: !16, file: !16, line: 142, type: !190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!294 = !DISubprogram(name: "BtlAnim_Request", scope: !16, file: !16, line: 173, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!295 = !DISubprogram(name: "BtlParam_GetFlags", scope: !16, file: !16, line: 240, type: !296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!296 = !DISubroutineType(types: !297)
!297 = !{!298, !14}
!298 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !21, line: 18, baseType: !299)
!299 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
