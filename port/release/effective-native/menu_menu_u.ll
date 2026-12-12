; ModuleID = '/src/src/menu/menu_u.c'
source_filename = "/src/src/menu/menu_u.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SimEv31(ptr noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !93, !DIExpression(), !99)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2920, !dbg !100
  %3 = load i32, ptr %2, align 4, !dbg !101
  switch i32 %3, label %117 [
    i32 0, label %4
    i32 1, label %9
    i32 2, label %18
    i32 3, label %23
    i32 4, label %30
    i32 5, label %38
    i32 6, label %43
    i32 7, label %51
    i32 8, label %57
    i32 9, label %65
    i32 10, label %70
    i32 11, label %80
    i32 12, label %86
    i32 13, label %90
    i32 14, label %95
    i32 15, label %101
    i32 16, label %109
    i32 17, label %115
  ], !dbg !102

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !103
  store i32 11, ptr %5, align 4, !dbg !104
  tail call void @SimDay_Cmd(i32 noundef 5) #2, !dbg !105
  %6 = load i32, ptr %2, align 4, !dbg !106
  %7 = add nsw i32 %6, 1, !dbg !107
  store i32 %7, ptr %2, align 4, !dbg !108
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !109
  store i32 0, ptr %8, align 4, !dbg !110
  br label %117, !dbg !111

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !112
  store i32 98, ptr %10, align 4, !dbg !113
  %11 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 23) #2, !dbg !114
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !115
  %13 = load i32, ptr %12, align 4, !dbg !116
  %14 = or i32 %13, 128, !dbg !117
  store i32 %14, ptr %12, align 4, !dbg !118
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !119
  store i32 0, ptr %15, align 4, !dbg !120
  %16 = load i32, ptr %2, align 4, !dbg !121
  %17 = add nsw i32 %16, 1, !dbg !122
  store i32 %17, ptr %2, align 4, !dbg !123
  br label %117, !dbg !124

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !125
  store i32 -1, ptr %19, align 4, !dbg !126
  tail call void @SimDay_Cmd(i32 noundef 25) #2, !dbg !127
  %20 = load i32, ptr %2, align 4, !dbg !128
  %21 = add nsw i32 %20, 1, !dbg !129
  store i32 %21, ptr %2, align 4, !dbg !130
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !131
  store i32 0, ptr %22, align 4, !dbg !132
  br label %117, !dbg !133

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !134
  store i32 -1, ptr %24, align 4, !dbg !135
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2940, !dbg !136
  store i32 3, ptr %25, align 4, !dbg !137
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !138
  store i32 6, ptr %26, align 4, !dbg !139
  tail call void @SimDay_Cmd(i32 noundef 5) #2, !dbg !140
  %27 = load i32, ptr %2, align 4, !dbg !141
  %28 = add nsw i32 %27, 1, !dbg !142
  store i32 %28, ptr %2, align 4, !dbg !143
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !144
  store i32 0, ptr %29, align 4, !dbg !145
  br label %117, !dbg !146

30:                                               ; preds = %1
  tail call void @SimDay_Cmd(i32 noundef 6) #2, !dbg !147
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !148
  store i32 175, ptr %31, align 4, !dbg !149
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !150
  %33 = load i32, ptr %32, align 4, !dbg !151
  %34 = or i32 %33, 128, !dbg !152
  store i32 %34, ptr %32, align 4, !dbg !153
  %35 = load i32, ptr %2, align 4, !dbg !154
  %36 = add nsw i32 %35, 1, !dbg !155
  store i32 %36, ptr %2, align 4, !dbg !156
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !157
  store i32 0, ptr %37, align 4, !dbg !158
  br label %117, !dbg !159

38:                                               ; preds = %1
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !160
  store i32 176, ptr %39, align 4, !dbg !161
  tail call void @SimDay_Cmd(i32 noundef 17) #2, !dbg !162
  %40 = load i32, ptr %2, align 4, !dbg !163
  %41 = add nsw i32 %40, 1, !dbg !164
  store i32 %41, ptr %2, align 4, !dbg !165
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !166
  store i32 0, ptr %42, align 4, !dbg !167
  br label %117, !dbg !168

43:                                               ; preds = %1
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !169
  store i32 -1, ptr %44, align 4, !dbg !170
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 2956, !dbg !171
  %46 = load i32, ptr %45, align 4, !dbg !171
  %47 = icmp eq i32 %46, 0, !dbg !173
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !174
  br i1 %47, label %50, label %49, !dbg !175

49:                                               ; preds = %43
  store i32 7, ptr %2, align 4, !dbg !176
  store i32 0, ptr %48, align 4, !dbg !178
  br label %117, !dbg !179

50:                                               ; preds = %43
  store i32 11, ptr %2, align 4, !dbg !180
  store i32 0, ptr %48, align 4, !dbg !182
  br label %117

51:                                               ; preds = %1
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !183
  store i32 181, ptr %52, align 4, !dbg !184
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !185
  %54 = load i32, ptr %53, align 4, !dbg !186
  %55 = or i32 %54, 128, !dbg !187
  store i32 %55, ptr %53, align 4, !dbg !188
  store i32 8, ptr %2, align 4, !dbg !189
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !190
  store i32 0, ptr %56, align 4, !dbg !191
  br label %117, !dbg !192

57:                                               ; preds = %1
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !193
  store i32 182, ptr %58, align 4, !dbg !194
  tail call void @SimDay_AddChange(i32 noundef 3, i32 noundef 1000) #2, !dbg !195
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !196
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !197
  %60 = load i32, ptr %59, align 4, !dbg !198
  %61 = or i32 %60, 128, !dbg !199
  store i32 %61, ptr %59, align 4, !dbg !200
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !201
  store i32 0, ptr %62, align 4, !dbg !202
  %63 = load i32, ptr %2, align 4, !dbg !203
  %64 = add nsw i32 %63, 1, !dbg !204
  store i32 %64, ptr %2, align 4, !dbg !205
  br label %117, !dbg !206

65:                                               ; preds = %1
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !207
  store i32 -1, ptr %66, align 4, !dbg !208
  tail call void @SimDay_Cmd(i32 noundef 7) #2, !dbg !209
  %67 = load i32, ptr %2, align 4, !dbg !210
  %68 = add nsw i32 %67, 1, !dbg !211
  store i32 %68, ptr %2, align 4, !dbg !212
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !213
  store i32 0, ptr %69, align 4, !dbg !214
  br label %117, !dbg !215

70:                                               ; preds = %1
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !216
  store i32 99, ptr %71, align 4, !dbg !217
  %72 = tail call i32 @Rand_Range(i32 noundef 3) #2, !dbg !218
  %73 = sub nsw i32 0, %72, !dbg !219
    #dbg_value(i32 %73, !94, !DIExpression(), !220)
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %73) #2, !dbg !221
  %74 = tail call i32 @Rand_Range(i32 noundef 3) #2, !dbg !222
  %75 = sub nsw i32 0, %74, !dbg !223
    #dbg_value(i32 %75, !97, !DIExpression(), !224)
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %75) #2, !dbg !225
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !226
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !227
  %77 = load i32, ptr %76, align 4, !dbg !228
  %78 = or i32 %77, 128, !dbg !229
  store i32 %78, ptr %76, align 4, !dbg !230
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !231
  store i32 0, ptr %79, align 4, !dbg !232
  store i32 17, ptr %2, align 4, !dbg !233
  br label %117, !dbg !234

80:                                               ; preds = %1
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !235
  store i32 177, ptr %81, align 4, !dbg !236
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !237
  %83 = load i32, ptr %82, align 4, !dbg !238
  %84 = or i32 %83, 128, !dbg !239
  store i32 %84, ptr %82, align 4, !dbg !240
  store i32 12, ptr %2, align 4, !dbg !241
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !242
  store i32 0, ptr %85, align 4, !dbg !243
  br label %117, !dbg !244

86:                                               ; preds = %1
  tail call void @SimDay_Cmd(i32 noundef 7) #2, !dbg !245
  %87 = load i32, ptr %2, align 4, !dbg !246
  %88 = add nsw i32 %87, 1, !dbg !247
  store i32 %88, ptr %2, align 4, !dbg !248
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !249
  store i32 0, ptr %89, align 4, !dbg !250
  br label %117, !dbg !251

90:                                               ; preds = %1
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 2940, !dbg !252
  store i32 2, ptr %91, align 4, !dbg !253
  tail call void @SimDay_Cmd(i32 noundef 6) #2, !dbg !254
  %92 = load i32, ptr %2, align 4, !dbg !255
  %93 = add nsw i32 %92, 1, !dbg !256
  store i32 %93, ptr %2, align 4, !dbg !257
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !258
  store i32 0, ptr %94, align 4, !dbg !259
  br label %117, !dbg !260

95:                                               ; preds = %1
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !261
  store i32 178, ptr %96, align 4, !dbg !262
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !263
  %98 = load i32, ptr %97, align 4, !dbg !264
  %99 = or i32 %98, 128, !dbg !265
  store i32 %99, ptr %97, align 4, !dbg !266
  store i32 15, ptr %2, align 4, !dbg !267
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !268
  store i32 0, ptr %100, align 4, !dbg !269
  br label %117, !dbg !270

101:                                              ; preds = %1
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !271
  store i32 179, ptr %102, align 4, !dbg !272
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef -5) #2, !dbg !273
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !274
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !275
  %104 = load i32, ptr %103, align 4, !dbg !276
  %105 = or i32 %104, 128, !dbg !277
  store i32 %105, ptr %103, align 4, !dbg !278
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !279
  store i32 0, ptr %106, align 4, !dbg !280
  %107 = load i32, ptr %2, align 4, !dbg !281
  %108 = add nsw i32 %107, 1, !dbg !282
  store i32 %108, ptr %2, align 4, !dbg !283
  br label %117, !dbg !284

109:                                              ; preds = %1
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !285
  store i32 180, ptr %110, align 4, !dbg !286
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !287
  %112 = load i32, ptr %111, align 4, !dbg !288
  %113 = or i32 %112, 128, !dbg !289
  store i32 %113, ptr %111, align 4, !dbg !290
  store i32 17, ptr %2, align 4, !dbg !291
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !292
  store i32 0, ptr %114, align 4, !dbg !293
  br label %117, !dbg !294

115:                                              ; preds = %1
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !295
  store i32 -1, ptr %116, align 4, !dbg !296
  br label %117, !dbg !297

117:                                              ; preds = %4, %9, %18, %23, %30, %38, %51, %57, %65, %70, %80, %86, %90, %95, %101, %109, %1, %50, %49, %115
  %118 = phi i32 [ 1, %115 ], [ 0, %49 ], [ 0, %50 ], [ 0, %1 ], [ 0, %109 ], [ 0, %101 ], [ 0, %95 ], [ 0, %90 ], [ 0, %86 ], [ 0, %80 ], [ 0, %70 ], [ 0, %65 ], [ 0, %57 ], [ 0, %51 ], [ 0, %38 ], [ 0, %30 ], [ 0, %23 ], [ 0, %18 ], [ 0, %9 ], [ 0, %4 ], !dbg !99
  ret i32 %118, !dbg !298
}

; Function Attrs: noimplicitfloat
declare !dbg !299 dso_local void @SimDay_Cmd(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !302 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !305 dso_local void @SimDay_AddChange(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_u.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "SimEv31", scope: !11, file: !11, line: 39, type: !12, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !92, keyInstructions: true)
!11 = !DIFile(filename: "src/menu/menu_u.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !17}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "USimDay", file: !19, line: 44, baseType: !20)
!19 = !DIFile(filename: "include/menu/menu_u.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "USimDay", file: !19, line: 17, size: 23680, elements: !21)
!21 = !{!22, !28, !50, !54, !55, !56, !60, !61, !62, !63, !67, !68, !69, !70, !71, !72, !76, !80, !81, !82, !83, !84, !85, !86, !87, !91}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !20, file: !19, line: 18, baseType: !23, size: 256)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 256, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !20, file: !19, line: 19, baseType: !29, size: 2464, offset: 256)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 2464, elements: !48)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !31, line: 27, baseType: !32)
!31 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !31, line: 20, size: 352, elements: !33)
!33 = !{!34, !36, !39, !42, !43, !44}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !32, file: !31, line: 21, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !32, file: !31, line: 22, baseType: !37, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !32, file: !31, line: 23, baseType: !40, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !41)
!41 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !32, file: !31, line: 24, baseType: !40, size: 32, offset: 96)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !32, file: !31, line: 25, baseType: !40, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !32, file: !31, line: 26, baseType: !45, size: 192, offset: 160)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 192, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 6)
!48 = !{!49}
!49 = !DISubrange(count: 7)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk154", scope: !20, file: !19, line: 20, baseType: !51, size: 8160, offset: 2720)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 8160, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 1020)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !20, file: !19, line: 21, baseType: !14, size: 32, offset: 10880)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk554", scope: !20, file: !19, line: 22, baseType: !14, size: 32, offset: 10912)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !20, file: !19, line: 23, baseType: !57, size: 416, offset: 10944)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 416, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 13)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !20, file: !19, line: 24, baseType: !14, size: 32, offset: 11360)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !20, file: !19, line: 25, baseType: !14, size: 32, offset: 11392)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "prevState", scope: !20, file: !19, line: 26, baseType: !14, size: 32, offset: 11424)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk598", scope: !20, file: !19, line: 27, baseType: !64, size: 64, offset: 11456)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 2)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "msgLine", scope: !20, file: !19, line: 28, baseType: !14, size: 32, offset: 11520)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "menuText", scope: !20, file: !19, line: 29, baseType: !14, size: 32, offset: 11552)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !20, file: !19, line: 30, baseType: !14, size: 32, offset: 11584)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk5AC", scope: !20, file: !19, line: 31, baseType: !14, size: 32, offset: 11616)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "day", scope: !20, file: !19, line: 32, baseType: !14, size: 32, offset: 11648)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "preview", scope: !20, file: !19, line: 33, baseType: !73, size: 160, offset: 11680)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 160, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 5)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C8", scope: !20, file: !19, line: 34, baseType: !77, size: 11488, offset: 11840)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 11488, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 1436)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !20, file: !19, line: 35, baseType: !14, size: 32, offset: 23328)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !20, file: !19, line: 36, baseType: !14, size: 32, offset: 23360)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "seqTimer", scope: !20, file: !19, line: 37, baseType: !14, size: 32, offset: 23392)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "lastEvent", scope: !20, file: !19, line: 38, baseType: !14, size: 32, offset: 23424)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !20, file: !19, line: 39, baseType: !14, size: 32, offset: 23456)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "faceA", scope: !20, file: !19, line: 40, baseType: !14, size: 32, offset: 23488)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "faceB", scope: !20, file: !19, line: 41, baseType: !14, size: 32, offset: 23520)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !20, file: !19, line: 42, baseType: !88, size: 96, offset: 23552)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 3)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8C", scope: !20, file: !19, line: 43, baseType: !14, size: 32, offset: 23648)
!92 = !{!93, !94, !97}
!93 = !DILocalVariable(name: "day", arg: 1, scope: !10, file: !11, line: 39, type: !17)
!94 = !DILocalVariable(name: "__r2l1", scope: !95, file: !11, line: 113, type: !14)
!95 = distinct !DILexicalBlock(scope: !96, file: !11, line: 113, column: 10)
!96 = distinct !DILexicalBlock(scope: !10, file: !11, line: 40, column: 23)
!97 = !DILocalVariable(name: "__r2l2", scope: !98, file: !11, line: 114, type: !14)
!98 = distinct !DILexicalBlock(scope: !96, file: !11, line: 114, column: 10)
!99 = !DILocation(line: 0, scope: !10)
!100 = !DILocation(line: 40, column: 18, scope: !10)
!101 = !DILocation(line: 40, column: 18, scope: !10, atomGroup: 1, atomRank: 2)
!102 = !DILocation(line: 40, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!103 = !DILocation(line: 42, column: 14, scope: !96)
!104 = !DILocation(line: 42, column: 20, scope: !96, atomGroup: 2, atomRank: 1)
!105 = !DILocation(line: 43, column: 9, scope: !96)
!106 = !DILocation(line: 44, column: 17, scope: !96)
!107 = !DILocation(line: 44, column: 17, scope: !96, atomGroup: 3, atomRank: 2)
!108 = !DILocation(line: 44, column: 17, scope: !96, atomGroup: 3, atomRank: 1)
!109 = !DILocation(line: 45, column: 14, scope: !96)
!110 = !DILocation(line: 45, column: 23, scope: !96, atomGroup: 4, atomRank: 1)
!111 = !DILocation(line: 46, column: 9, scope: !96, atomGroup: 5, atomRank: 1)
!112 = !DILocation(line: 48, column: 14, scope: !96)
!113 = !DILocation(line: 48, column: 22, scope: !96, atomGroup: 6, atomRank: 1)
!114 = !DILocation(line: 49, column: 9, scope: !96)
!115 = !DILocation(line: 50, column: 14, scope: !96)
!116 = !DILocation(line: 50, column: 20, scope: !96)
!117 = !DILocation(line: 50, column: 20, scope: !96, atomGroup: 7, atomRank: 2)
!118 = !DILocation(line: 50, column: 20, scope: !96, atomGroup: 7, atomRank: 1)
!119 = !DILocation(line: 51, column: 14, scope: !96)
!120 = !DILocation(line: 51, column: 23, scope: !96, atomGroup: 8, atomRank: 1)
!121 = !DILocation(line: 52, column: 17, scope: !96)
!122 = !DILocation(line: 52, column: 17, scope: !96, atomGroup: 9, atomRank: 2)
!123 = !DILocation(line: 52, column: 17, scope: !96, atomGroup: 9, atomRank: 1)
!124 = !DILocation(line: 53, column: 9, scope: !96, atomGroup: 10, atomRank: 1)
!125 = !DILocation(line: 55, column: 14, scope: !96)
!126 = !DILocation(line: 55, column: 22, scope: !96, atomGroup: 11, atomRank: 1)
!127 = !DILocation(line: 56, column: 9, scope: !96)
!128 = !DILocation(line: 57, column: 17, scope: !96)
!129 = !DILocation(line: 57, column: 17, scope: !96, atomGroup: 12, atomRank: 2)
!130 = !DILocation(line: 57, column: 17, scope: !96, atomGroup: 12, atomRank: 1)
!131 = !DILocation(line: 58, column: 14, scope: !96)
!132 = !DILocation(line: 58, column: 23, scope: !96, atomGroup: 13, atomRank: 1)
!133 = !DILocation(line: 59, column: 9, scope: !96, atomGroup: 14, atomRank: 1)
!134 = !DILocation(line: 61, column: 14, scope: !96)
!135 = !DILocation(line: 61, column: 22, scope: !96, atomGroup: 15, atomRank: 1)
!136 = !DILocation(line: 62, column: 14, scope: !96)
!137 = !DILocation(line: 62, column: 20, scope: !96, atomGroup: 16, atomRank: 1)
!138 = !DILocation(line: 63, column: 14, scope: !96)
!139 = !DILocation(line: 63, column: 20, scope: !96, atomGroup: 17, atomRank: 1)
!140 = !DILocation(line: 64, column: 9, scope: !96)
!141 = !DILocation(line: 65, column: 17, scope: !96)
!142 = !DILocation(line: 65, column: 17, scope: !96, atomGroup: 18, atomRank: 2)
!143 = !DILocation(line: 65, column: 17, scope: !96, atomGroup: 18, atomRank: 1)
!144 = !DILocation(line: 66, column: 14, scope: !96)
!145 = !DILocation(line: 66, column: 23, scope: !96, atomGroup: 19, atomRank: 1)
!146 = !DILocation(line: 67, column: 9, scope: !96, atomGroup: 20, atomRank: 1)
!147 = !DILocation(line: 69, column: 9, scope: !96)
!148 = !DILocation(line: 70, column: 14, scope: !96)
!149 = !DILocation(line: 70, column: 22, scope: !96, atomGroup: 21, atomRank: 1)
!150 = !DILocation(line: 71, column: 14, scope: !96)
!151 = !DILocation(line: 71, column: 20, scope: !96)
!152 = !DILocation(line: 71, column: 20, scope: !96, atomGroup: 22, atomRank: 2)
!153 = !DILocation(line: 71, column: 20, scope: !96, atomGroup: 22, atomRank: 1)
!154 = !DILocation(line: 72, column: 17, scope: !96)
!155 = !DILocation(line: 72, column: 17, scope: !96, atomGroup: 23, atomRank: 2)
!156 = !DILocation(line: 72, column: 17, scope: !96, atomGroup: 23, atomRank: 1)
!157 = !DILocation(line: 73, column: 14, scope: !96)
!158 = !DILocation(line: 73, column: 23, scope: !96, atomGroup: 24, atomRank: 1)
!159 = !DILocation(line: 74, column: 9, scope: !96, atomGroup: 25, atomRank: 1)
!160 = !DILocation(line: 76, column: 14, scope: !96)
!161 = !DILocation(line: 76, column: 22, scope: !96, atomGroup: 26, atomRank: 1)
!162 = !DILocation(line: 77, column: 9, scope: !96)
!163 = !DILocation(line: 78, column: 17, scope: !96)
!164 = !DILocation(line: 78, column: 17, scope: !96, atomGroup: 27, atomRank: 2)
!165 = !DILocation(line: 78, column: 17, scope: !96, atomGroup: 27, atomRank: 1)
!166 = !DILocation(line: 79, column: 14, scope: !96)
!167 = !DILocation(line: 79, column: 23, scope: !96, atomGroup: 28, atomRank: 1)
!168 = !DILocation(line: 80, column: 9, scope: !96, atomGroup: 29, atomRank: 1)
!169 = !DILocation(line: 82, column: 14, scope: !96)
!170 = !DILocation(line: 82, column: 22, scope: !96, atomGroup: 30, atomRank: 1)
!171 = !DILocation(line: 83, column: 18, scope: !172)
!172 = distinct !DILexicalBlock(scope: !96, file: !11, line: 83, column: 13)
!173 = !DILocation(line: 83, column: 25, scope: !172, atomGroup: 31, atomRank: 2)
!174 = !DILocation(line: 0, scope: !172)
!175 = !DILocation(line: 83, column: 25, scope: !172, atomGroup: 31, atomRank: 1)
!176 = !DILocation(line: 84, column: 21, scope: !177, atomGroup: 32, atomRank: 1)
!177 = distinct !DILexicalBlock(scope: !172, file: !11, line: 83, column: 31)
!178 = !DILocation(line: 85, column: 27, scope: !177, atomGroup: 33, atomRank: 1)
!179 = !DILocation(line: 86, column: 9, scope: !177)
!180 = !DILocation(line: 87, column: 22, scope: !181, atomGroup: 34, atomRank: 1)
!181 = distinct !DILexicalBlock(scope: !172, file: !11, line: 86, column: 16)
!182 = !DILocation(line: 88, column: 27, scope: !181, atomGroup: 35, atomRank: 1)
!183 = !DILocation(line: 92, column: 14, scope: !96)
!184 = !DILocation(line: 92, column: 22, scope: !96, atomGroup: 37, atomRank: 1)
!185 = !DILocation(line: 93, column: 14, scope: !96)
!186 = !DILocation(line: 93, column: 20, scope: !96)
!187 = !DILocation(line: 93, column: 20, scope: !96, atomGroup: 38, atomRank: 2)
!188 = !DILocation(line: 93, column: 20, scope: !96, atomGroup: 38, atomRank: 1)
!189 = !DILocation(line: 94, column: 17, scope: !96, atomGroup: 39, atomRank: 1)
!190 = !DILocation(line: 95, column: 14, scope: !96)
!191 = !DILocation(line: 95, column: 23, scope: !96, atomGroup: 40, atomRank: 1)
!192 = !DILocation(line: 96, column: 9, scope: !96, atomGroup: 41, atomRank: 1)
!193 = !DILocation(line: 98, column: 14, scope: !96)
!194 = !DILocation(line: 98, column: 22, scope: !96, atomGroup: 42, atomRank: 1)
!195 = !DILocation(line: 99, column: 9, scope: !96)
!196 = !DILocation(line: 100, column: 9, scope: !96)
!197 = !DILocation(line: 101, column: 14, scope: !96)
!198 = !DILocation(line: 101, column: 20, scope: !96)
!199 = !DILocation(line: 101, column: 20, scope: !96, atomGroup: 43, atomRank: 2)
!200 = !DILocation(line: 101, column: 20, scope: !96, atomGroup: 43, atomRank: 1)
!201 = !DILocation(line: 102, column: 14, scope: !96)
!202 = !DILocation(line: 102, column: 23, scope: !96, atomGroup: 44, atomRank: 1)
!203 = !DILocation(line: 103, column: 17, scope: !96)
!204 = !DILocation(line: 103, column: 17, scope: !96, atomGroup: 45, atomRank: 2)
!205 = !DILocation(line: 103, column: 17, scope: !96, atomGroup: 45, atomRank: 1)
!206 = !DILocation(line: 104, column: 9, scope: !96, atomGroup: 46, atomRank: 1)
!207 = !DILocation(line: 106, column: 14, scope: !96)
!208 = !DILocation(line: 106, column: 22, scope: !96, atomGroup: 47, atomRank: 1)
!209 = !DILocation(line: 107, column: 9, scope: !96)
!210 = !DILocation(line: 108, column: 17, scope: !96)
!211 = !DILocation(line: 108, column: 17, scope: !96, atomGroup: 48, atomRank: 2)
!212 = !DILocation(line: 108, column: 17, scope: !96, atomGroup: 48, atomRank: 1)
!213 = !DILocation(line: 109, column: 14, scope: !96)
!214 = !DILocation(line: 109, column: 23, scope: !96, atomGroup: 49, atomRank: 1)
!215 = !DILocation(line: 110, column: 9, scope: !96, atomGroup: 50, atomRank: 1)
!216 = !DILocation(line: 112, column: 14, scope: !96)
!217 = !DILocation(line: 112, column: 22, scope: !96, atomGroup: 51, atomRank: 1)
!218 = !DILocation(line: 113, column: 35, scope: !95)
!219 = !DILocation(line: 113, column: 34, scope: !95, atomGroup: 52, atomRank: 2)
!220 = !DILocation(line: 0, scope: !95)
!221 = !DILocation(line: 113, column: 51, scope: !95)
!222 = !DILocation(line: 114, column: 35, scope: !98)
!223 = !DILocation(line: 114, column: 34, scope: !98, atomGroup: 53, atomRank: 2)
!224 = !DILocation(line: 0, scope: !98)
!225 = !DILocation(line: 114, column: 51, scope: !98)
!226 = !DILocation(line: 115, column: 9, scope: !96)
!227 = !DILocation(line: 116, column: 14, scope: !96)
!228 = !DILocation(line: 116, column: 20, scope: !96)
!229 = !DILocation(line: 116, column: 20, scope: !96, atomGroup: 54, atomRank: 2)
!230 = !DILocation(line: 116, column: 20, scope: !96, atomGroup: 54, atomRank: 1)
!231 = !DILocation(line: 117, column: 14, scope: !96)
!232 = !DILocation(line: 117, column: 23, scope: !96, atomGroup: 55, atomRank: 1)
!233 = !DILocation(line: 118, column: 18, scope: !96, atomGroup: 56, atomRank: 1)
!234 = !DILocation(line: 119, column: 9, scope: !96, atomGroup: 57, atomRank: 1)
!235 = !DILocation(line: 121, column: 14, scope: !96)
!236 = !DILocation(line: 121, column: 22, scope: !96, atomGroup: 58, atomRank: 1)
!237 = !DILocation(line: 122, column: 14, scope: !96)
!238 = !DILocation(line: 122, column: 20, scope: !96)
!239 = !DILocation(line: 122, column: 20, scope: !96, atomGroup: 59, atomRank: 2)
!240 = !DILocation(line: 122, column: 20, scope: !96, atomGroup: 59, atomRank: 1)
!241 = !DILocation(line: 123, column: 17, scope: !96, atomGroup: 60, atomRank: 1)
!242 = !DILocation(line: 124, column: 14, scope: !96)
!243 = !DILocation(line: 124, column: 23, scope: !96, atomGroup: 61, atomRank: 1)
!244 = !DILocation(line: 125, column: 9, scope: !96, atomGroup: 62, atomRank: 1)
!245 = !DILocation(line: 127, column: 9, scope: !96)
!246 = !DILocation(line: 128, column: 17, scope: !96)
!247 = !DILocation(line: 128, column: 17, scope: !96, atomGroup: 63, atomRank: 2)
!248 = !DILocation(line: 128, column: 17, scope: !96, atomGroup: 63, atomRank: 1)
!249 = !DILocation(line: 129, column: 14, scope: !96)
!250 = !DILocation(line: 129, column: 23, scope: !96, atomGroup: 64, atomRank: 1)
!251 = !DILocation(line: 130, column: 9, scope: !96, atomGroup: 65, atomRank: 1)
!252 = !DILocation(line: 132, column: 14, scope: !96)
!253 = !DILocation(line: 132, column: 20, scope: !96, atomGroup: 66, atomRank: 1)
!254 = !DILocation(line: 133, column: 9, scope: !96)
!255 = !DILocation(line: 134, column: 17, scope: !96)
!256 = !DILocation(line: 134, column: 17, scope: !96, atomGroup: 67, atomRank: 2)
!257 = !DILocation(line: 134, column: 17, scope: !96, atomGroup: 67, atomRank: 1)
!258 = !DILocation(line: 135, column: 14, scope: !96)
!259 = !DILocation(line: 135, column: 23, scope: !96, atomGroup: 68, atomRank: 1)
!260 = !DILocation(line: 136, column: 9, scope: !96, atomGroup: 69, atomRank: 1)
!261 = !DILocation(line: 138, column: 14, scope: !96)
!262 = !DILocation(line: 138, column: 22, scope: !96, atomGroup: 70, atomRank: 1)
!263 = !DILocation(line: 139, column: 14, scope: !96)
!264 = !DILocation(line: 139, column: 20, scope: !96)
!265 = !DILocation(line: 139, column: 20, scope: !96, atomGroup: 71, atomRank: 2)
!266 = !DILocation(line: 139, column: 20, scope: !96, atomGroup: 71, atomRank: 1)
!267 = !DILocation(line: 140, column: 17, scope: !96, atomGroup: 72, atomRank: 1)
!268 = !DILocation(line: 141, column: 14, scope: !96)
!269 = !DILocation(line: 141, column: 23, scope: !96, atomGroup: 73, atomRank: 1)
!270 = !DILocation(line: 142, column: 9, scope: !96, atomGroup: 74, atomRank: 1)
!271 = !DILocation(line: 144, column: 14, scope: !96)
!272 = !DILocation(line: 144, column: 22, scope: !96, atomGroup: 75, atomRank: 1)
!273 = !DILocation(line: 145, column: 9, scope: !96)
!274 = !DILocation(line: 146, column: 9, scope: !96)
!275 = !DILocation(line: 147, column: 14, scope: !96)
!276 = !DILocation(line: 147, column: 20, scope: !96)
!277 = !DILocation(line: 147, column: 20, scope: !96, atomGroup: 76, atomRank: 2)
!278 = !DILocation(line: 147, column: 20, scope: !96, atomGroup: 76, atomRank: 1)
!279 = !DILocation(line: 148, column: 14, scope: !96)
!280 = !DILocation(line: 148, column: 23, scope: !96, atomGroup: 77, atomRank: 1)
!281 = !DILocation(line: 149, column: 17, scope: !96)
!282 = !DILocation(line: 149, column: 17, scope: !96, atomGroup: 78, atomRank: 2)
!283 = !DILocation(line: 149, column: 17, scope: !96, atomGroup: 78, atomRank: 1)
!284 = !DILocation(line: 150, column: 9, scope: !96, atomGroup: 79, atomRank: 1)
!285 = !DILocation(line: 152, column: 14, scope: !96)
!286 = !DILocation(line: 152, column: 22, scope: !96, atomGroup: 80, atomRank: 1)
!287 = !DILocation(line: 153, column: 14, scope: !96)
!288 = !DILocation(line: 153, column: 20, scope: !96)
!289 = !DILocation(line: 153, column: 20, scope: !96, atomGroup: 81, atomRank: 2)
!290 = !DILocation(line: 153, column: 20, scope: !96, atomGroup: 81, atomRank: 1)
!291 = !DILocation(line: 154, column: 17, scope: !96, atomGroup: 82, atomRank: 1)
!292 = !DILocation(line: 155, column: 14, scope: !96)
!293 = !DILocation(line: 155, column: 23, scope: !96, atomGroup: 83, atomRank: 1)
!294 = !DILocation(line: 156, column: 9, scope: !96, atomGroup: 84, atomRank: 1)
!295 = !DILocation(line: 158, column: 14, scope: !96)
!296 = !DILocation(line: 158, column: 22, scope: !96, atomGroup: 85, atomRank: 1)
!297 = !DILocation(line: 159, column: 9, scope: !96, atomGroup: 86, atomRank: 1)
!298 = !DILocation(line: 162, column: 1, scope: !10, atomGroup: 88, atomRank: 1)
!299 = !DISubprogram(name: "SimDay_Cmd", scope: !19, file: !19, line: 94, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!300 = !DISubroutineType(types: !301)
!301 = !{null, !14}
!302 = !DISubprogram(name: "Snd_PlaySe", scope: !19, file: !19, line: 12, type: !303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!303 = !DISubroutineType(types: !304)
!304 = !{!14, !40, !14}
!305 = !DISubprogram(name: "SimDay_AddChange", scope: !19, file: !19, line: 91, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!306 = !DISubroutineType(types: !307)
!307 = !{null, !14, !14}
!308 = !DISubprogram(name: "Rand_Range", scope: !19, file: !19, line: 14, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{!14, !14}
