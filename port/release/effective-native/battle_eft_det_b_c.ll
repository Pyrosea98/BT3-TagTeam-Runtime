; ModuleID = '/src/src/battle/eft_det_b_c.c'
source_filename = "/src/src/battle/eft_det_b_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.DetAiSeqEntry = type { i32, i8 }

@__const.BtlAiSeq_PushRule.skips = private unnamed_addr constant [5 x i32] [i32 2, i32 3, i32 4, i32 5, i32 99999], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAiSeq_Reset(ptr noundef writeonly captures(none) initializes((0, 25), (28, 33), (36, 41), (44, 49), (52, 57), (60, 65), (68, 73), (76, 81), (112, 116)) %0) local_unnamed_addr #0 !dbg !26 {
    #dbg_value(ptr %0, !62, !DIExpression(), !64)
  store i32 0, ptr %0, align 4, !dbg !65
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !66
  store i32 0, ptr %2, align 4, !dbg !67
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !68
  store i32 0, ptr %3, align 4, !dbg !69
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !70
  store i32 0, ptr %4, align 4, !dbg !71
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !72
  store i32 0, ptr %5, align 4, !dbg !73
    #dbg_value(i32 0, !63, !DIExpression(), !64)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 20
    #dbg_value(i32 0, !63, !DIExpression(), !64)
    #dbg_value(i64 0, !63, !DIExpression(), !64)
  store i32 1, ptr %6, align 4, !dbg !74
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !77
  store i8 0, ptr %7, align 4, !dbg !78
    #dbg_value(i64 1, !63, !DIExpression(), !64)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !79
  store i32 1, ptr %8, align 4, !dbg !80
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !77
  store i8 0, ptr %9, align 4, !dbg !81
    #dbg_value(i64 2, !63, !DIExpression(), !64)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !79
  store i32 1, ptr %10, align 4, !dbg !82
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !77
  store i8 0, ptr %11, align 4, !dbg !83
    #dbg_value(i64 3, !63, !DIExpression(), !64)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !79
  store i32 1, ptr %12, align 4, !dbg !84
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !77
  store i8 0, ptr %13, align 4, !dbg !85
    #dbg_value(i64 4, !63, !DIExpression(), !64)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !79
  store i32 1, ptr %14, align 4, !dbg !86
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !77
  store i8 0, ptr %15, align 4, !dbg !87
    #dbg_value(i64 5, !63, !DIExpression(), !64)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !79
  store i32 1, ptr %16, align 4, !dbg !88
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !77
  store i8 0, ptr %17, align 4, !dbg !89
    #dbg_value(i64 6, !63, !DIExpression(), !64)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !79
  store i32 1, ptr %18, align 4, !dbg !90
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !77
  store i8 0, ptr %19, align 4, !dbg !91
    #dbg_value(i64 7, !63, !DIExpression(), !64)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !79
  store i32 1, ptr %20, align 4, !dbg !92
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !77
  store i8 0, ptr %21, align 4, !dbg !93
    #dbg_value(i64 8, !63, !DIExpression(), !64)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !94
  store i32 0, ptr %22, align 4, !dbg !95
  ret void, !dbg !96
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlAiSeq_PushRule(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !97 {
    #dbg_value(ptr %0, !135, !DIExpression(), !147)
    #dbg_value(ptr %1, !136, !DIExpression(), !147)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !148
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !149
    #dbg_value(ptr addrspace(271) %4, !137, !DIExpression(), !147)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !150
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !151
    #dbg_value(ptr addrspace(271) %6, !143, !DIExpression(), !147)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !152
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !153
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !154
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !155
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !156
  store i32 0, ptr %9, align 4, !dbg !157
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !158
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !159
  %12 = add nsw i32 %11, -1, !dbg !160
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !161
  %13 = icmp slt i32 %11, 1, !dbg !162
  br i1 %13, label %14, label %23, !dbg !164

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !165
  %16 = load i32, ptr %15, align 4, !dbg !165
  %17 = udiv i32 %16, 6, !dbg !167
  %18 = icmp slt i32 %16, 0, !dbg !167
  %19 = select i1 %18, i32 0, i32 %17, !dbg !167
  %20 = zext nneg i32 %19 to i64, !dbg !167
  %21 = getelementptr inbounds nuw i32, ptr @__const.BtlAiSeq_PushRule.skips, i64 %20, !dbg !168
  %22 = load i32, ptr %21, align 4, !dbg !169
  store i32 %22, ptr addrspace(271) %10, align 4, !dbg !170
  br label %23, !dbg !171

23:                                               ; preds = %14, %2
  %24 = phi i32 [ %22, %14 ], [ %12, %2 ]
    #dbg_value(i32 0, !146, !DIExpression(), !147)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 164
    #dbg_value(i64 0, !146, !DIExpression(), !147)
  %27 = load i32, ptr addrspace(271) %7, align 4, !dbg !172
  %28 = getelementptr inbounds %struct.DetAiSeqEntry, ptr addrspace(271) %25, i32 %27, !dbg !175
    #dbg_value(ptr addrspace(271) %28, !144, !DIExpression(), !147)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !176
  %30 = load i8, ptr %29, align 1, !dbg !176
  switch i8 %30, label %39 [
    i8 -1, label %117
    i8 2, label %31
    i8 61, label %37
  ], !dbg !178

31:                                               ; preds = %23
  %32 = icmp sgt i32 %24, 0, !dbg !179
  br i1 %32, label %33, label %39, !dbg !181

33:                                               ; preds = %31
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !182
  %35 = load i8, ptr %34, align 1, !dbg !182
  %36 = icmp eq i8 %35, -128, !dbg !183
  br i1 %36, label %48, label %39, !dbg !184

37:                                               ; preds = %23
  store i32 90, ptr addrspace(271) %26, align 4, !dbg !185
  %38 = load i8, ptr %29, align 1, !dbg !188
  br label %39, !dbg !189

39:                                               ; preds = %23, %31, %33, %37
  %40 = phi i8 [ %30, %23 ], [ 2, %31 ], [ 2, %33 ], [ %38, %37 ], !dbg !188
  %41 = zext i8 %40 to i32, !dbg !190
  store i32 %41, ptr addrspace(271) %28, align 4, !dbg !191
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !192
  %43 = load i8, ptr %42, align 1, !dbg !192
  %44 = add i8 %43, -127, !dbg !193
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !194
  store i8 %44, ptr addrspace(271) %45, align 4, !dbg !195
  %46 = load i32, ptr addrspace(271) %7, align 4, !dbg !196
  %47 = add nsw i32 %46, 1, !dbg !197
  store i32 %47, ptr addrspace(271) %7, align 4, !dbg !198
  br label %48, !dbg !199

48:                                               ; preds = %33, %39
  %49 = phi i32 [ %27, %33 ], [ %47, %39 ], !dbg !172
    #dbg_value(i64 1, !146, !DIExpression(), !147)
  %50 = getelementptr inbounds %struct.DetAiSeqEntry, ptr addrspace(271) %25, i32 %49, !dbg !200
    #dbg_value(ptr addrspace(271) %50, !144, !DIExpression(), !147)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 21, !dbg !176
  %52 = load i8, ptr %51, align 1, !dbg !176
  switch i8 %52, label %62 [
    i8 -1, label %117
    i8 2, label %55
    i8 61, label %53
  ], !dbg !201

53:                                               ; preds = %48
  store i32 90, ptr addrspace(271) %26, align 4, !dbg !202
  %54 = load i8, ptr %51, align 1, !dbg !203
  br label %62, !dbg !189

55:                                               ; preds = %48
  %56 = load i32, ptr addrspace(271) %10, align 4, !dbg !204
  %57 = icmp sgt i32 %56, 0, !dbg !205
  br i1 %57, label %58, label %62, !dbg !206

58:                                               ; preds = %55
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 25, !dbg !182
  %60 = load i8, ptr %59, align 1, !dbg !182
  %61 = icmp eq i8 %60, -128, !dbg !207
  br i1 %61, label %71, label %62, !dbg !208

62:                                               ; preds = %58, %55, %53, %48
  %63 = phi i8 [ 2, %58 ], [ 2, %55 ], [ %54, %53 ], [ %52, %48 ], !dbg !203
  %64 = zext i8 %63 to i32, !dbg !209
  store i32 %64, ptr addrspace(271) %50, align 4, !dbg !210
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 25, !dbg !192
  %66 = load i8, ptr %65, align 1, !dbg !192
  %67 = add i8 %66, -127, !dbg !211
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !194
  store i8 %67, ptr addrspace(271) %68, align 4, !dbg !212
  %69 = load i32, ptr addrspace(271) %7, align 4, !dbg !196
  %70 = add nsw i32 %69, 1, !dbg !213
  store i32 %70, ptr addrspace(271) %7, align 4, !dbg !214
  br label %71, !dbg !215

71:                                               ; preds = %62, %58
  %72 = phi i32 [ %70, %62 ], [ %49, %58 ], !dbg !172
    #dbg_value(i64 2, !146, !DIExpression(), !147)
  %73 = getelementptr inbounds %struct.DetAiSeqEntry, ptr addrspace(271) %25, i32 %72, !dbg !216
    #dbg_value(ptr addrspace(271) %73, !144, !DIExpression(), !147)
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 22, !dbg !176
  %75 = load i8, ptr %74, align 1, !dbg !176
  switch i8 %75, label %85 [
    i8 -1, label %117
    i8 2, label %78
    i8 61, label %76
  ], !dbg !217

76:                                               ; preds = %71
  store i32 90, ptr addrspace(271) %26, align 4, !dbg !218
  %77 = load i8, ptr %74, align 1, !dbg !219
  br label %85, !dbg !189

78:                                               ; preds = %71
  %79 = load i32, ptr addrspace(271) %10, align 4, !dbg !204
  %80 = icmp sgt i32 %79, 0, !dbg !220
  br i1 %80, label %81, label %85, !dbg !221

81:                                               ; preds = %78
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 26, !dbg !182
  %83 = load i8, ptr %82, align 1, !dbg !182
  %84 = icmp eq i8 %83, -128, !dbg !222
  br i1 %84, label %94, label %85, !dbg !223

85:                                               ; preds = %81, %78, %76, %71
  %86 = phi i8 [ 2, %81 ], [ 2, %78 ], [ %77, %76 ], [ %75, %71 ], !dbg !219
  %87 = zext i8 %86 to i32, !dbg !224
  store i32 %87, ptr addrspace(271) %73, align 4, !dbg !225
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 26, !dbg !192
  %89 = load i8, ptr %88, align 1, !dbg !192
  %90 = add i8 %89, -127, !dbg !226
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !194
  store i8 %90, ptr addrspace(271) %91, align 4, !dbg !227
  %92 = load i32, ptr addrspace(271) %7, align 4, !dbg !196
  %93 = add nsw i32 %92, 1, !dbg !228
  store i32 %93, ptr addrspace(271) %7, align 4, !dbg !229
  br label %94, !dbg !230

94:                                               ; preds = %85, %81
  %95 = phi i32 [ %93, %85 ], [ %72, %81 ], !dbg !172
    #dbg_value(i64 3, !146, !DIExpression(), !147)
  %96 = getelementptr inbounds %struct.DetAiSeqEntry, ptr addrspace(271) %25, i32 %95, !dbg !231
    #dbg_value(ptr addrspace(271) %96, !144, !DIExpression(), !147)
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 23, !dbg !176
  %98 = load i8, ptr %97, align 1, !dbg !176
  switch i8 %98, label %108 [
    i8 -1, label %117
    i8 2, label %101
    i8 61, label %99
  ], !dbg !232

99:                                               ; preds = %94
  store i32 90, ptr addrspace(271) %26, align 4, !dbg !233
  %100 = load i8, ptr %97, align 1, !dbg !234
  br label %108, !dbg !189

101:                                              ; preds = %94
  %102 = load i32, ptr addrspace(271) %10, align 4, !dbg !204
  %103 = icmp sgt i32 %102, 0, !dbg !235
  br i1 %103, label %104, label %108, !dbg !236

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 27, !dbg !182
  %106 = load i8, ptr %105, align 1, !dbg !182
  %107 = icmp eq i8 %106, -128, !dbg !237
  br i1 %107, label %117, label %108, !dbg !238

108:                                              ; preds = %104, %101, %99, %94
  %109 = phi i8 [ 2, %104 ], [ 2, %101 ], [ %100, %99 ], [ %98, %94 ], !dbg !234
  %110 = zext i8 %109 to i32, !dbg !239
  store i32 %110, ptr addrspace(271) %96, align 4, !dbg !240
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 27, !dbg !192
  %112 = load i8, ptr %111, align 1, !dbg !192
  %113 = add i8 %112, -127, !dbg !241
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !194
  store i8 %113, ptr addrspace(271) %114, align 4, !dbg !242
  %115 = load i32, ptr addrspace(271) %7, align 4, !dbg !196
  %116 = add nsw i32 %115, 1, !dbg !243
  store i32 %116, ptr addrspace(271) %7, align 4, !dbg !244
  br label %117, !dbg !245

117:                                              ; preds = %104, %108, %94, %71, %48, %23
  ret void, !dbg !246
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!18, !19, !20, !21, !22, !23, !24}
!llvm.ident = !{!25}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_det_b_c.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "DetAiPlan", file: !5, line: 341, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_det_b.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DetAiPlan", file: !5, line: 338, size: 1344, elements: !7)
!7 = !{!8, !15}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 339, baseType: !9, size: 1312)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1312, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 164)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "timerA4", scope: !6, file: !5, line: 340, baseType: !16, size: 32, offset: 1312)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !17)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !{i32 7, !"Dwarf Version", i32 4}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 2}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"uwtable", i32 2}
!23 = !{i32 1, !"MaxTLSAlign", i32 65536}
!24 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!25 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!26 = distinct !DISubprogram(name: "BtlAiSeq_Reset", scope: !27, file: !27, line: 11, type: !28, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !61, keyInstructions: true)
!27 = !DIFile(filename: "src/battle/eft_det_b_c.c", directory: "/src")
!28 = !DISubroutineType(types: !29)
!29 = !{null, !30}
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "DetAiSeq", file: !5, line: 335, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DetAiSeq", file: !5, line: 325, size: 1216, elements: !33)
!33 = !{!34, !35, !36, !37, !38, !39, !52, !56, !57}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !32, file: !5, line: 326, baseType: !16, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !32, file: !5, line: 327, baseType: !16, size: 32, offset: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !32, file: !5, line: 328, baseType: !16, size: 32, offset: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "stepCount", scope: !32, file: !5, line: 329, baseType: !16, size: 32, offset: 96)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !32, file: !5, line: 330, baseType: !16, size: 32, offset: 128)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !32, file: !5, line: 331, baseType: !40, size: 512, offset: 160)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 512, elements: !50)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "DetAiSeqEntry", file: !5, line: 322, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DetAiSeqEntry", file: !5, line: 319, size: 64, elements: !43)
!43 = !{!44, !47}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !42, file: !5, line: 320, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !46)
!46 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !42, file: !5, line: 321, baseType: !48, size: 8, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !11, line: 13, baseType: !49)
!49 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!50 = !{!51}
!51 = !DISubrange(count: 8)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !32, file: !5, line: 332, baseType: !53, size: 224, offset: 672)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 224, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 28)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "skip", scope: !32, file: !5, line: 333, baseType: !16, size: 32, offset: 896)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !32, file: !5, line: 334, baseType: !58, size: 288, offset: 928)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 288, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 36)
!61 = !{!62, !63}
!62 = !DILocalVariable(name: "seq", arg: 1, scope: !26, file: !27, line: 11, type: !30)
!63 = !DILocalVariable(name: "i", scope: !26, file: !27, line: 12, type: !16)
!64 = !DILocation(line: 0, scope: !26)
!65 = !DILocation(line: 14, column: 16, scope: !26, atomGroup: 1, atomRank: 1)
!66 = !DILocation(line: 15, column: 10, scope: !26)
!67 = !DILocation(line: 15, column: 16, scope: !26, atomGroup: 2, atomRank: 1)
!68 = !DILocation(line: 16, column: 10, scope: !26)
!69 = !DILocation(line: 16, column: 16, scope: !26, atomGroup: 3, atomRank: 1)
!70 = !DILocation(line: 17, column: 10, scope: !26)
!71 = !DILocation(line: 17, column: 20, scope: !26, atomGroup: 4, atomRank: 1)
!72 = !DILocation(line: 18, column: 10, scope: !26)
!73 = !DILocation(line: 18, column: 15, scope: !26, atomGroup: 5, atomRank: 1)
!74 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 9, atomRank: 1)
!75 = distinct !DILexicalBlock(scope: !76, file: !27, line: 19, column: 29)
!76 = distinct !DILexicalBlock(scope: !26, file: !27, line: 19, column: 5)
!77 = !DILocation(line: 21, column: 23, scope: !75)
!78 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 10, atomRank: 1)
!79 = !DILocation(line: 20, column: 9, scope: !75)
!80 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 31, atomRank: 1)
!81 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 32, atomRank: 1)
!82 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 36, atomRank: 1)
!83 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 37, atomRank: 1)
!84 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 41, atomRank: 1)
!85 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 42, atomRank: 1)
!86 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 46, atomRank: 1)
!87 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 47, atomRank: 1)
!88 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 51, atomRank: 1)
!89 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 52, atomRank: 1)
!90 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 56, atomRank: 1)
!91 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 57, atomRank: 1)
!92 = !DILocation(line: 20, column: 26, scope: !75, atomGroup: 61, atomRank: 1)
!93 = !DILocation(line: 21, column: 27, scope: !75, atomGroup: 62, atomRank: 1)
!94 = !DILocation(line: 23, column: 10, scope: !26)
!95 = !DILocation(line: 23, column: 15, scope: !26, atomGroup: 13, atomRank: 1)
!96 = !DILocation(line: 24, column: 1, scope: !26, atomGroup: 14, atomRank: 1)
!97 = distinct !DISubprogram(name: "BtlAiSeq_PushRule", scope: !27, file: !27, line: 32, type: !98, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !134, keyInstructions: true)
!98 = !DISubroutineType(types: !99)
!99 = !{null, !100, !120}
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "DetAiWork", file: !5, line: 355, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DetAiWork", file: !5, line: 344, size: 7296, elements: !103)
!103 = !{!104, !105, !106, !107, !108, !109, !113, !114, !118, !119}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !102, file: !5, line: 345, baseType: !16, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !102, file: !5, line: 346, baseType: !16, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !102, file: !5, line: 347, baseType: !16, size: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !102, file: !5, line: 348, baseType: !53, size: 224, offset: 96)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !102, file: !5, line: 349, baseType: !31, size: 1216, offset: 320)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !102, file: !5, line: 350, baseType: !110, size: 2304, offset: 1536)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2304, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 288)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "pathCount", scope: !102, file: !5, line: 351, baseType: !16, size: 32, offset: 3840)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E4", scope: !102, file: !5, line: 352, baseType: !115, size: 2080, offset: 3872)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2080, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 260)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "plan", scope: !102, file: !5, line: 353, baseType: !9, size: 1312, offset: 5952)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "planTimerA4", scope: !102, file: !5, line: 354, baseType: !16, size: 32, offset: 7264)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !121, size: 64)
!121 = !DIDerivedType(tag: DW_TAG_typedef, name: "DetAiRule", file: !5, line: 365, baseType: !122)
!122 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DetAiRule", file: !5, line: 358, size: 224, elements: !123)
!123 = !{!124, !128, !129, !130, !132, !133}
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !122, file: !5, line: 359, baseType: !125, size: 32)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 4)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !122, file: !5, line: 360, baseType: !125, size: 32, offset: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !122, file: !5, line: 361, baseType: !125, size: 32, offset: 64)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !122, file: !5, line: 362, baseType: !131, size: 64, offset: 96)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !50)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !122, file: !5, line: 363, baseType: !125, size: 32, offset: 160)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !122, file: !5, line: 364, baseType: !125, size: 32, offset: 192)
!134 = !{!135, !136, !137, !139, !143, !144, !146}
!135 = !DILocalVariable(name: "ai", arg: 1, scope: !97, file: !27, line: 32, type: !100)
!136 = !DILocalVariable(name: "rule", arg: 2, scope: !97, file: !27, line: 32, type: !120)
!137 = !DILocalVariable(name: "seq", scope: !97, file: !27, line: 33, type: !138)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!139 = !DILocalVariable(name: "skips", scope: !97, file: !27, line: 34, type: !140)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 160, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 5)
!143 = !DILocalVariable(name: "plan", scope: !97, file: !27, line: 35, type: !3)
!144 = !DILocalVariable(name: "entry", scope: !97, file: !27, line: 36, type: !145)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!146 = !DILocalVariable(name: "i", scope: !97, file: !27, line: 37, type: !16)
!147 = !DILocation(line: 0, scope: !97)
!148 = !DILocation(line: 33, column: 42, scope: !97, atomGroup: 1, atomRank: 3)
!149 = !DILocation(line: 33, column: 37, scope: !97, atomGroup: 1, atomRank: 2)
!150 = !DILocation(line: 35, column: 72, scope: !97)
!151 = !DILocation(line: 35, column: 39, scope: !97, atomGroup: 3, atomRank: 2)
!152 = !DILocation(line: 39, column: 10, scope: !97)
!153 = !DILocation(line: 39, column: 16, scope: !97, atomGroup: 4, atomRank: 1)
!154 = !DILocation(line: 40, column: 10, scope: !97)
!155 = !DILocation(line: 40, column: 16, scope: !97, atomGroup: 5, atomRank: 1)
!156 = !DILocation(line: 41, column: 9, scope: !97)
!157 = !DILocation(line: 41, column: 19, scope: !97, atomGroup: 6, atomRank: 1)
!158 = !DILocation(line: 42, column: 10, scope: !97)
!159 = !DILocation(line: 42, column: 14, scope: !97)
!160 = !DILocation(line: 42, column: 14, scope: !97, atomGroup: 7, atomRank: 2)
!161 = !DILocation(line: 42, column: 14, scope: !97, atomGroup: 7, atomRank: 1)
!162 = !DILocation(line: 43, column: 19, scope: !163, atomGroup: 8, atomRank: 2)
!163 = distinct !DILexicalBlock(scope: !97, file: !27, line: 43, column: 9)
!164 = !DILocation(line: 43, column: 19, scope: !163, atomGroup: 8, atomRank: 1)
!165 = !DILocation(line: 44, column: 31, scope: !166)
!166 = distinct !DILexicalBlock(scope: !163, file: !27, line: 43, column: 24)
!167 = !DILocation(line: 44, column: 27, scope: !166, atomGroup: 10, atomRank: 1)
!168 = !DILocation(line: 44, column: 21, scope: !166)
!169 = !DILocation(line: 44, column: 21, scope: !166, atomGroup: 9, atomRank: 2)
!170 = !DILocation(line: 44, column: 19, scope: !166, atomGroup: 9, atomRank: 1)
!171 = !DILocation(line: 45, column: 5, scope: !166)
!172 = !DILocation(line: 47, column: 34, scope: !173)
!173 = distinct !DILexicalBlock(scope: !174, file: !27, line: 46, column: 29)
!174 = distinct !DILexicalBlock(scope: !97, file: !27, line: 46, column: 5)
!175 = !DILocation(line: 47, column: 18, scope: !173, atomGroup: 14, atomRank: 2)
!176 = !DILocation(line: 48, column: 13, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !27, line: 48, column: 13)
!178 = !DILocation(line: 48, column: 32, scope: !177, atomGroup: 15, atomRank: 1)
!179 = !DILocation(line: 51, column: 50, scope: !180, atomGroup: 18, atomRank: 2)
!180 = distinct !DILexicalBlock(scope: !173, file: !27, line: 51, column: 13)
!181 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 18, atomRank: 1)
!182 = !DILocation(line: 51, column: 57, scope: !180)
!183 = !DILocation(line: 51, column: 76, scope: !180, atomGroup: 19, atomRank: 2)
!184 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 19, atomRank: 1)
!185 = !DILocation(line: 55, column: 27, scope: !186, atomGroup: 22, atomRank: 1)
!186 = distinct !DILexicalBlock(scope: !187, file: !27, line: 54, column: 41)
!187 = distinct !DILexicalBlock(scope: !173, file: !27, line: 54, column: 13)
!188 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 23, atomRank: 3)
!189 = !DILocation(line: 56, column: 9, scope: !186)
!190 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 23, atomRank: 2)
!191 = !DILocation(line: 57, column: 19, scope: !173, atomGroup: 23, atomRank: 1)
!192 = !DILocation(line: 58, column: 22, scope: !173)
!193 = !DILocation(line: 58, column: 41, scope: !173, atomGroup: 24, atomRank: 3)
!194 = !DILocation(line: 58, column: 16, scope: !173)
!195 = !DILocation(line: 58, column: 20, scope: !173, atomGroup: 24, atomRank: 1)
!196 = !DILocation(line: 59, column: 19, scope: !173)
!197 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 25, atomRank: 2)
!198 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 25, atomRank: 1)
!199 = !DILocation(line: 60, column: 5, scope: !173, atomGroup: 27, atomRank: 1)
!200 = !DILocation(line: 47, column: 18, scope: !173, atomGroup: 69, atomRank: 2)
!201 = !DILocation(line: 48, column: 32, scope: !177, atomGroup: 70, atomRank: 1)
!202 = !DILocation(line: 55, column: 27, scope: !186, atomGroup: 71, atomRank: 1)
!203 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 74, atomRank: 3)
!204 = !DILocation(line: 51, column: 45, scope: !180)
!205 = !DILocation(line: 51, column: 50, scope: !180, atomGroup: 72, atomRank: 2)
!206 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 72, atomRank: 1)
!207 = !DILocation(line: 51, column: 76, scope: !180, atomGroup: 73, atomRank: 2)
!208 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 73, atomRank: 1)
!209 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 74, atomRank: 2)
!210 = !DILocation(line: 57, column: 19, scope: !173, atomGroup: 74, atomRank: 1)
!211 = !DILocation(line: 58, column: 41, scope: !173, atomGroup: 75, atomRank: 3)
!212 = !DILocation(line: 58, column: 20, scope: !173, atomGroup: 75, atomRank: 1)
!213 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 76, atomRank: 2)
!214 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 76, atomRank: 1)
!215 = !DILocation(line: 60, column: 5, scope: !173, atomGroup: 77, atomRank: 1)
!216 = !DILocation(line: 47, column: 18, scope: !173, atomGroup: 81, atomRank: 2)
!217 = !DILocation(line: 48, column: 32, scope: !177, atomGroup: 82, atomRank: 1)
!218 = !DILocation(line: 55, column: 27, scope: !186, atomGroup: 83, atomRank: 1)
!219 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 86, atomRank: 3)
!220 = !DILocation(line: 51, column: 50, scope: !180, atomGroup: 84, atomRank: 2)
!221 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 84, atomRank: 1)
!222 = !DILocation(line: 51, column: 76, scope: !180, atomGroup: 85, atomRank: 2)
!223 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 85, atomRank: 1)
!224 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 86, atomRank: 2)
!225 = !DILocation(line: 57, column: 19, scope: !173, atomGroup: 86, atomRank: 1)
!226 = !DILocation(line: 58, column: 41, scope: !173, atomGroup: 87, atomRank: 3)
!227 = !DILocation(line: 58, column: 20, scope: !173, atomGroup: 87, atomRank: 1)
!228 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 88, atomRank: 2)
!229 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 88, atomRank: 1)
!230 = !DILocation(line: 60, column: 5, scope: !173, atomGroup: 89, atomRank: 1)
!231 = !DILocation(line: 47, column: 18, scope: !173, atomGroup: 93, atomRank: 2)
!232 = !DILocation(line: 48, column: 32, scope: !177, atomGroup: 94, atomRank: 1)
!233 = !DILocation(line: 55, column: 27, scope: !186, atomGroup: 95, atomRank: 1)
!234 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 98, atomRank: 3)
!235 = !DILocation(line: 51, column: 50, scope: !180, atomGroup: 96, atomRank: 2)
!236 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 96, atomRank: 1)
!237 = !DILocation(line: 51, column: 76, scope: !180, atomGroup: 97, atomRank: 2)
!238 = !DILocation(line: 51, column: 54, scope: !180, atomGroup: 97, atomRank: 1)
!239 = !DILocation(line: 57, column: 21, scope: !173, atomGroup: 98, atomRank: 2)
!240 = !DILocation(line: 57, column: 19, scope: !173, atomGroup: 98, atomRank: 1)
!241 = !DILocation(line: 58, column: 41, scope: !173, atomGroup: 99, atomRank: 3)
!242 = !DILocation(line: 58, column: 20, scope: !173, atomGroup: 99, atomRank: 1)
!243 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 100, atomRank: 2)
!244 = !DILocation(line: 59, column: 19, scope: !173, atomGroup: 100, atomRank: 1)
!245 = !DILocation(line: 60, column: 5, scope: !173, atomGroup: 101, atomRank: 1)
!246 = !DILocation(line: 61, column: 1, scope: !97, atomGroup: 28, atomRank: 1)
