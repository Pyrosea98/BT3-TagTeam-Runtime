; ModuleID = '/src/src/menu/menu_u_e.c'
source_filename = "/src/src/menu/menu_u_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SimEv35(ptr noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !93, !DIExpression(), !101)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2920, !dbg !102
  %3 = load i32, ptr %2, align 4, !dbg !103
  switch i32 %3, label %120 [
    i32 0, label %4
    i32 1, label %9
    i32 2, label %18
    i32 3, label %23
    i32 4, label %30
    i32 5, label %39
    i32 6, label %45
    i32 7, label %51
    i32 8, label %64
    i32 9, label %70
    i32 10, label %78
    i32 11, label %86
    i32 12, label %92
    i32 13, label %95
    i32 14, label %101
    i32 15, label %106
    i32 16, label %118
  ], !dbg !104

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !105
  store i32 11, ptr %5, align 4, !dbg !106
  tail call void @SimDay_Cmd(i32 noundef 5) #2, !dbg !107
  %6 = load i32, ptr %2, align 4, !dbg !108
  %7 = add nsw i32 %6, 1, !dbg !109
  store i32 %7, ptr %2, align 4, !dbg !110
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !111
  store i32 0, ptr %8, align 4, !dbg !112
  br label %120, !dbg !113

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !114
  store i32 98, ptr %10, align 4, !dbg !115
  %11 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 23) #2, !dbg !116
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !117
  %13 = load i32, ptr %12, align 4, !dbg !118
  %14 = or i32 %13, 128, !dbg !119
  store i32 %14, ptr %12, align 4, !dbg !120
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !121
  store i32 0, ptr %15, align 4, !dbg !122
  %16 = load i32, ptr %2, align 4, !dbg !123
  %17 = add nsw i32 %16, 1, !dbg !124
  store i32 %17, ptr %2, align 4, !dbg !125
  br label %120, !dbg !126

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !127
  store i32 -1, ptr %19, align 4, !dbg !128
  tail call void @SimDay_Cmd(i32 noundef 25) #2, !dbg !129
  %20 = load i32, ptr %2, align 4, !dbg !130
  %21 = add nsw i32 %20, 1, !dbg !131
  store i32 %21, ptr %2, align 4, !dbg !132
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !133
  store i32 0, ptr %22, align 4, !dbg !134
  br label %120, !dbg !135

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !136
  store i32 -1, ptr %24, align 4, !dbg !137
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2940, !dbg !138
  store i32 2, ptr %25, align 4, !dbg !139
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !140
  store i32 2, ptr %26, align 4, !dbg !141
  tail call void @SimDay_Cmd(i32 noundef 5) #2, !dbg !142
  %27 = load i32, ptr %2, align 4, !dbg !143
  %28 = add nsw i32 %27, 1, !dbg !144
  store i32 %28, ptr %2, align 4, !dbg !145
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !146
  store i32 0, ptr %29, align 4, !dbg !147
  br label %120, !dbg !148

30:                                               ; preds = %1
  tail call void @SimDay_Cmd(i32 noundef 6) #2, !dbg !149
  %31 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 35) #2, !dbg !150
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !151
  store i32 175, ptr %32, align 4, !dbg !152
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !153
  %34 = load i32, ptr %33, align 4, !dbg !154
  %35 = or i32 %34, 128, !dbg !155
  store i32 %35, ptr %33, align 4, !dbg !156
  %36 = load i32, ptr %2, align 4, !dbg !157
  %37 = add nsw i32 %36, 1, !dbg !158
  store i32 %37, ptr %2, align 4, !dbg !159
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !160
  store i32 0, ptr %38, align 4, !dbg !161
  br label %120, !dbg !162

39:                                               ; preds = %1
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !163
  store i32 206, ptr %40, align 4, !dbg !164
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !165
  %42 = load i32, ptr %41, align 4, !dbg !166
  %43 = or i32 %42, 128, !dbg !167
  store i32 %43, ptr %41, align 4, !dbg !168
  store i32 6, ptr %2, align 4, !dbg !169
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !170
  store i32 0, ptr %44, align 4, !dbg !171
  br label %120, !dbg !172

45:                                               ; preds = %1
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !173
  store i32 207, ptr %46, align 4, !dbg !174
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !175
  %48 = load i32, ptr %47, align 4, !dbg !176
  %49 = or i32 %48, 128, !dbg !177
  store i32 %49, ptr %47, align 4, !dbg !178
  store i32 7, ptr %2, align 4, !dbg !179
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !180
  store i32 0, ptr %50, align 4, !dbg !181
  br label %120, !dbg !182

51:                                               ; preds = %1
  %52 = tail call i32 @SimDay_CountItems2() #2, !dbg !183
  %53 = icmp eq i32 %52, 0, !dbg !185
  br i1 %53, label %54, label %60, !dbg !186

54:                                               ; preds = %51
  %55 = tail call i32 @SimDay_GetStat(i32 noundef 3, i32 noundef 0) #2, !dbg !187
  %56 = icmp sgt i32 %55, 99, !dbg !190
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !191
  br i1 %56, label %58, label %59, !dbg !192

58:                                               ; preds = %54
  store i32 9, ptr %2, align 4, !dbg !193
  store i32 0, ptr %57, align 4, !dbg !195
  br label %120, !dbg !196

59:                                               ; preds = %54
  store i32 10, ptr %2, align 4, !dbg !197
  store i32 0, ptr %57, align 4, !dbg !199
  br label %120

60:                                               ; preds = %51
  %61 = load i32, ptr %2, align 4, !dbg !200
  %62 = add nsw i32 %61, 1, !dbg !202
  store i32 %62, ptr %2, align 4, !dbg !203
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !204
  store i32 0, ptr %63, align 4, !dbg !205
  br label %120

64:                                               ; preds = %1
  tail call void @SimDay_TakeItem() #2, !dbg !206
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !207
  store i32 208, ptr %65, align 4, !dbg !208
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !209
  %67 = load i32, ptr %66, align 4, !dbg !210
  %68 = or i32 %67, 128, !dbg !211
  store i32 %68, ptr %66, align 4, !dbg !212
  store i32 13, ptr %2, align 4, !dbg !213
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !214
  store i32 0, ptr %69, align 4, !dbg !215
  br label %120, !dbg !216

70:                                               ; preds = %1
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !217
  store i32 209, ptr %71, align 4, !dbg !218
  %72 = tail call i32 @SimDay_GetStat(i32 noundef 3, i32 noundef 0) #2, !dbg !219
  %73 = sdiv i32 %72, -10, !dbg !220
    #dbg_value(i32 %73, !94, !DIExpression(), !221)
  tail call void @SimDay_AddChange(i32 noundef 3, i32 noundef %73) #2, !dbg !222
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !223
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !224
  %75 = load i32, ptr %74, align 4, !dbg !225
  %76 = or i32 %75, 128, !dbg !226
  store i32 %76, ptr %74, align 4, !dbg !227
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !228
  store i32 0, ptr %77, align 4, !dbg !229
  store i32 13, ptr %2, align 4, !dbg !230
  br label %120, !dbg !231

78:                                               ; preds = %1
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !232
  store i32 179, ptr %79, align 4, !dbg !233
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef -5) #2, !dbg !234
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !235
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !236
  %81 = load i32, ptr %80, align 4, !dbg !237
  %82 = or i32 %81, 128, !dbg !238
  store i32 %82, ptr %80, align 4, !dbg !239
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !240
  store i32 0, ptr %83, align 4, !dbg !241
  %84 = load i32, ptr %2, align 4, !dbg !242
  %85 = add nsw i32 %84, 1, !dbg !243
  store i32 %85, ptr %2, align 4, !dbg !244
  br label %120, !dbg !245

86:                                               ; preds = %1
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !246
  store i32 180, ptr %87, align 4, !dbg !247
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !248
  %89 = load i32, ptr %88, align 4, !dbg !249
  %90 = or i32 %89, 128, !dbg !250
  store i32 %90, ptr %88, align 4, !dbg !251
  store i32 12, ptr %2, align 4, !dbg !252
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !253
  store i32 0, ptr %91, align 4, !dbg !254
  br label %120, !dbg !255

92:                                               ; preds = %1
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !256
  store i32 -1, ptr %93, align 4, !dbg !257
  tail call void @SimDay_Cmd(i32 noundef 7) #2, !dbg !258
  store i32 16, ptr %2, align 4, !dbg !259
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !260
  store i32 0, ptr %94, align 4, !dbg !261
  br label %120, !dbg !262

95:                                               ; preds = %1
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !263
  store i32 210, ptr %96, align 4, !dbg !264
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !265
  %98 = load i32, ptr %97, align 4, !dbg !266
  %99 = or i32 %98, 128, !dbg !267
  store i32 %99, ptr %97, align 4, !dbg !268
  store i32 14, ptr %2, align 4, !dbg !269
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !270
  store i32 0, ptr %100, align 4, !dbg !271
  br label %120, !dbg !272

101:                                              ; preds = %1
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !273
  store i32 -1, ptr %102, align 4, !dbg !274
  tail call void @SimDay_Cmd(i32 noundef 7) #2, !dbg !275
  %103 = load i32, ptr %2, align 4, !dbg !276
  %104 = add nsw i32 %103, 1, !dbg !277
  store i32 %104, ptr %2, align 4, !dbg !278
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !279
  store i32 0, ptr %105, align 4, !dbg !280
  br label %120, !dbg !281

106:                                              ; preds = %1
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !282
  store i32 99, ptr %107, align 4, !dbg !283
  %108 = tail call i32 @Rand_Range(i32 noundef 3) #2, !dbg !284
  %109 = sub nsw i32 0, %108, !dbg !285
    #dbg_value(i32 %109, !97, !DIExpression(), !286)
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %109) #2, !dbg !287
  %110 = tail call i32 @Rand_Range(i32 noundef 3) #2, !dbg !288
  %111 = sub nsw i32 0, %110, !dbg !289
    #dbg_value(i32 %111, !99, !DIExpression(), !290)
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %111) #2, !dbg !291
  tail call void @SimDay_Cmd(i32 noundef 26) #2, !dbg !292
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !293
  %113 = load i32, ptr %112, align 4, !dbg !294
  %114 = or i32 %113, 128, !dbg !295
  store i32 %114, ptr %112, align 4, !dbg !296
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !297
  store i32 0, ptr %115, align 4, !dbg !298
  %116 = load i32, ptr %2, align 4, !dbg !299
  %117 = add nsw i32 %116, 1, !dbg !300
  store i32 %117, ptr %2, align 4, !dbg !301
  br label %120, !dbg !302

118:                                              ; preds = %1
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !303
  store i32 -1, ptr %119, align 4, !dbg !304
  br label %120, !dbg !305

120:                                              ; preds = %4, %9, %18, %23, %30, %39, %45, %64, %70, %78, %86, %92, %95, %101, %106, %1, %58, %59, %60, %118
  %121 = phi i32 [ 1, %118 ], [ 0, %60 ], [ 0, %59 ], [ 0, %58 ], [ 0, %1 ], [ 0, %106 ], [ 0, %101 ], [ 0, %95 ], [ 0, %92 ], [ 0, %86 ], [ 0, %78 ], [ 0, %70 ], [ 0, %64 ], [ 0, %45 ], [ 0, %39 ], [ 0, %30 ], [ 0, %23 ], [ 0, %18 ], [ 0, %9 ], [ 0, %4 ], !dbg !101
  ret i32 %121, !dbg !306
}

; Function Attrs: noimplicitfloat
declare !dbg !307 dso_local void @SimDay_Cmd(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !310 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local i32 @SimDay_CountItems2() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !316 dso_local i32 @SimDay_GetStat(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @SimDay_TakeItem() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !322 dso_local void @SimDay_AddChange(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !325 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_u_e.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "SimEv35", scope: !11, file: !11, line: 10, type: !12, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !92, keyInstructions: true)
!11 = !DIFile(filename: "src/menu/menu_u_e.c", directory: "/src")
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
!92 = !{!93, !94, !97, !99}
!93 = !DILocalVariable(name: "day", arg: 1, scope: !10, file: !11, line: 10, type: !17)
!94 = !DILocalVariable(name: "__r2l1", scope: !95, file: !11, line: 82, type: !16)
!95 = distinct !DILexicalBlock(scope: !96, file: !11, line: 82, column: 10)
!96 = distinct !DILexicalBlock(scope: !10, file: !11, line: 11, column: 23)
!97 = !DILocalVariable(name: "__r2l2", scope: !98, file: !11, line: 122, type: !14)
!98 = distinct !DILexicalBlock(scope: !96, file: !11, line: 122, column: 10)
!99 = !DILocalVariable(name: "__r2l3", scope: !100, file: !11, line: 123, type: !14)
!100 = distinct !DILexicalBlock(scope: !96, file: !11, line: 123, column: 10)
!101 = !DILocation(line: 0, scope: !10)
!102 = !DILocation(line: 11, column: 18, scope: !10)
!103 = !DILocation(line: 11, column: 18, scope: !10, atomGroup: 1, atomRank: 2)
!104 = !DILocation(line: 11, column: 5, scope: !10, atomGroup: 1, atomRank: 1)
!105 = !DILocation(line: 13, column: 14, scope: !96)
!106 = !DILocation(line: 13, column: 20, scope: !96, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 14, column: 9, scope: !96)
!108 = !DILocation(line: 15, column: 17, scope: !96)
!109 = !DILocation(line: 15, column: 17, scope: !96, atomGroup: 3, atomRank: 2)
!110 = !DILocation(line: 15, column: 17, scope: !96, atomGroup: 3, atomRank: 1)
!111 = !DILocation(line: 16, column: 14, scope: !96)
!112 = !DILocation(line: 16, column: 23, scope: !96, atomGroup: 4, atomRank: 1)
!113 = !DILocation(line: 17, column: 9, scope: !96, atomGroup: 5, atomRank: 1)
!114 = !DILocation(line: 19, column: 14, scope: !96)
!115 = !DILocation(line: 19, column: 22, scope: !96, atomGroup: 6, atomRank: 1)
!116 = !DILocation(line: 20, column: 9, scope: !96)
!117 = !DILocation(line: 21, column: 14, scope: !96)
!118 = !DILocation(line: 21, column: 20, scope: !96)
!119 = !DILocation(line: 21, column: 20, scope: !96, atomGroup: 7, atomRank: 2)
!120 = !DILocation(line: 21, column: 20, scope: !96, atomGroup: 7, atomRank: 1)
!121 = !DILocation(line: 22, column: 14, scope: !96)
!122 = !DILocation(line: 22, column: 23, scope: !96, atomGroup: 8, atomRank: 1)
!123 = !DILocation(line: 23, column: 17, scope: !96)
!124 = !DILocation(line: 23, column: 17, scope: !96, atomGroup: 9, atomRank: 2)
!125 = !DILocation(line: 23, column: 17, scope: !96, atomGroup: 9, atomRank: 1)
!126 = !DILocation(line: 24, column: 9, scope: !96, atomGroup: 10, atomRank: 1)
!127 = !DILocation(line: 26, column: 14, scope: !96)
!128 = !DILocation(line: 26, column: 22, scope: !96, atomGroup: 11, atomRank: 1)
!129 = !DILocation(line: 27, column: 9, scope: !96)
!130 = !DILocation(line: 28, column: 17, scope: !96)
!131 = !DILocation(line: 28, column: 17, scope: !96, atomGroup: 12, atomRank: 2)
!132 = !DILocation(line: 28, column: 17, scope: !96, atomGroup: 12, atomRank: 1)
!133 = !DILocation(line: 29, column: 14, scope: !96)
!134 = !DILocation(line: 29, column: 23, scope: !96, atomGroup: 13, atomRank: 1)
!135 = !DILocation(line: 30, column: 9, scope: !96, atomGroup: 14, atomRank: 1)
!136 = !DILocation(line: 32, column: 14, scope: !96)
!137 = !DILocation(line: 32, column: 22, scope: !96, atomGroup: 15, atomRank: 1)
!138 = !DILocation(line: 33, column: 14, scope: !96)
!139 = !DILocation(line: 33, column: 20, scope: !96, atomGroup: 16, atomRank: 1)
!140 = !DILocation(line: 34, column: 14, scope: !96)
!141 = !DILocation(line: 34, column: 20, scope: !96, atomGroup: 17, atomRank: 1)
!142 = !DILocation(line: 35, column: 9, scope: !96)
!143 = !DILocation(line: 36, column: 17, scope: !96)
!144 = !DILocation(line: 36, column: 17, scope: !96, atomGroup: 18, atomRank: 2)
!145 = !DILocation(line: 36, column: 17, scope: !96, atomGroup: 18, atomRank: 1)
!146 = !DILocation(line: 37, column: 14, scope: !96)
!147 = !DILocation(line: 37, column: 23, scope: !96, atomGroup: 19, atomRank: 1)
!148 = !DILocation(line: 38, column: 9, scope: !96, atomGroup: 20, atomRank: 1)
!149 = !DILocation(line: 40, column: 9, scope: !96)
!150 = !DILocation(line: 41, column: 9, scope: !96)
!151 = !DILocation(line: 42, column: 14, scope: !96)
!152 = !DILocation(line: 42, column: 22, scope: !96, atomGroup: 21, atomRank: 1)
!153 = !DILocation(line: 43, column: 14, scope: !96)
!154 = !DILocation(line: 43, column: 20, scope: !96)
!155 = !DILocation(line: 43, column: 20, scope: !96, atomGroup: 22, atomRank: 2)
!156 = !DILocation(line: 43, column: 20, scope: !96, atomGroup: 22, atomRank: 1)
!157 = !DILocation(line: 44, column: 17, scope: !96)
!158 = !DILocation(line: 44, column: 17, scope: !96, atomGroup: 23, atomRank: 2)
!159 = !DILocation(line: 44, column: 17, scope: !96, atomGroup: 23, atomRank: 1)
!160 = !DILocation(line: 45, column: 14, scope: !96)
!161 = !DILocation(line: 45, column: 23, scope: !96, atomGroup: 24, atomRank: 1)
!162 = !DILocation(line: 46, column: 9, scope: !96, atomGroup: 25, atomRank: 1)
!163 = !DILocation(line: 48, column: 14, scope: !96)
!164 = !DILocation(line: 48, column: 22, scope: !96, atomGroup: 26, atomRank: 1)
!165 = !DILocation(line: 49, column: 14, scope: !96)
!166 = !DILocation(line: 49, column: 20, scope: !96)
!167 = !DILocation(line: 49, column: 20, scope: !96, atomGroup: 27, atomRank: 2)
!168 = !DILocation(line: 49, column: 20, scope: !96, atomGroup: 27, atomRank: 1)
!169 = !DILocation(line: 50, column: 17, scope: !96, atomGroup: 28, atomRank: 1)
!170 = !DILocation(line: 51, column: 14, scope: !96)
!171 = !DILocation(line: 51, column: 23, scope: !96, atomGroup: 29, atomRank: 1)
!172 = !DILocation(line: 52, column: 9, scope: !96, atomGroup: 30, atomRank: 1)
!173 = !DILocation(line: 54, column: 14, scope: !96)
!174 = !DILocation(line: 54, column: 22, scope: !96, atomGroup: 31, atomRank: 1)
!175 = !DILocation(line: 55, column: 14, scope: !96)
!176 = !DILocation(line: 55, column: 20, scope: !96)
!177 = !DILocation(line: 55, column: 20, scope: !96, atomGroup: 32, atomRank: 2)
!178 = !DILocation(line: 55, column: 20, scope: !96, atomGroup: 32, atomRank: 1)
!179 = !DILocation(line: 56, column: 17, scope: !96, atomGroup: 33, atomRank: 1)
!180 = !DILocation(line: 57, column: 14, scope: !96)
!181 = !DILocation(line: 57, column: 23, scope: !96, atomGroup: 34, atomRank: 1)
!182 = !DILocation(line: 58, column: 9, scope: !96, atomGroup: 35, atomRank: 1)
!183 = !DILocation(line: 60, column: 13, scope: !184)
!184 = distinct !DILexicalBlock(scope: !96, file: !11, line: 60, column: 13)
!185 = !DILocation(line: 60, column: 34, scope: !184, atomGroup: 36, atomRank: 2)
!186 = !DILocation(line: 60, column: 34, scope: !184, atomGroup: 36, atomRank: 1)
!187 = !DILocation(line: 61, column: 17, scope: !188)
!188 = distinct !DILexicalBlock(scope: !189, file: !11, line: 61, column: 17)
!189 = distinct !DILexicalBlock(scope: !184, file: !11, line: 60, column: 40)
!190 = !DILocation(line: 61, column: 38, scope: !188, atomGroup: 37, atomRank: 2)
!191 = !DILocation(line: 0, scope: !188)
!192 = !DILocation(line: 61, column: 38, scope: !188, atomGroup: 37, atomRank: 1)
!193 = !DILocation(line: 62, column: 26, scope: !194, atomGroup: 38, atomRank: 1)
!194 = distinct !DILexicalBlock(scope: !188, file: !11, line: 61, column: 46)
!195 = !DILocation(line: 63, column: 31, scope: !194, atomGroup: 39, atomRank: 1)
!196 = !DILocation(line: 64, column: 13, scope: !194)
!197 = !DILocation(line: 65, column: 26, scope: !198, atomGroup: 40, atomRank: 1)
!198 = distinct !DILexicalBlock(scope: !188, file: !11, line: 64, column: 20)
!199 = !DILocation(line: 66, column: 31, scope: !198, atomGroup: 41, atomRank: 1)
!200 = !DILocation(line: 69, column: 21, scope: !201)
!201 = distinct !DILexicalBlock(scope: !184, file: !11, line: 68, column: 16)
!202 = !DILocation(line: 69, column: 21, scope: !201, atomGroup: 42, atomRank: 2)
!203 = !DILocation(line: 69, column: 21, scope: !201, atomGroup: 42, atomRank: 1)
!204 = !DILocation(line: 70, column: 18, scope: !201)
!205 = !DILocation(line: 70, column: 27, scope: !201, atomGroup: 43, atomRank: 1)
!206 = !DILocation(line: 74, column: 9, scope: !96)
!207 = !DILocation(line: 75, column: 14, scope: !96)
!208 = !DILocation(line: 75, column: 22, scope: !96, atomGroup: 45, atomRank: 1)
!209 = !DILocation(line: 76, column: 14, scope: !96)
!210 = !DILocation(line: 76, column: 20, scope: !96)
!211 = !DILocation(line: 76, column: 20, scope: !96, atomGroup: 46, atomRank: 2)
!212 = !DILocation(line: 76, column: 20, scope: !96, atomGroup: 46, atomRank: 1)
!213 = !DILocation(line: 77, column: 18, scope: !96, atomGroup: 47, atomRank: 1)
!214 = !DILocation(line: 78, column: 14, scope: !96)
!215 = !DILocation(line: 78, column: 23, scope: !96, atomGroup: 48, atomRank: 1)
!216 = !DILocation(line: 79, column: 9, scope: !96, atomGroup: 49, atomRank: 1)
!217 = !DILocation(line: 81, column: 14, scope: !96)
!218 = !DILocation(line: 81, column: 22, scope: !96, atomGroup: 50, atomRank: 1)
!219 = !DILocation(line: 82, column: 36, scope: !95)
!220 = !DILocation(line: 82, column: 57, scope: !95)
!221 = !DILocation(line: 0, scope: !95)
!222 = !DILocation(line: 82, column: 65, scope: !95)
!223 = !DILocation(line: 83, column: 9, scope: !96)
!224 = !DILocation(line: 84, column: 14, scope: !96)
!225 = !DILocation(line: 84, column: 20, scope: !96)
!226 = !DILocation(line: 84, column: 20, scope: !96, atomGroup: 52, atomRank: 2)
!227 = !DILocation(line: 84, column: 20, scope: !96, atomGroup: 52, atomRank: 1)
!228 = !DILocation(line: 85, column: 14, scope: !96)
!229 = !DILocation(line: 85, column: 23, scope: !96, atomGroup: 53, atomRank: 1)
!230 = !DILocation(line: 86, column: 18, scope: !96, atomGroup: 54, atomRank: 1)
!231 = !DILocation(line: 87, column: 9, scope: !96, atomGroup: 55, atomRank: 1)
!232 = !DILocation(line: 89, column: 14, scope: !96)
!233 = !DILocation(line: 89, column: 22, scope: !96, atomGroup: 56, atomRank: 1)
!234 = !DILocation(line: 90, column: 9, scope: !96)
!235 = !DILocation(line: 91, column: 9, scope: !96)
!236 = !DILocation(line: 92, column: 14, scope: !96)
!237 = !DILocation(line: 92, column: 20, scope: !96)
!238 = !DILocation(line: 92, column: 20, scope: !96, atomGroup: 57, atomRank: 2)
!239 = !DILocation(line: 92, column: 20, scope: !96, atomGroup: 57, atomRank: 1)
!240 = !DILocation(line: 93, column: 14, scope: !96)
!241 = !DILocation(line: 93, column: 23, scope: !96, atomGroup: 58, atomRank: 1)
!242 = !DILocation(line: 94, column: 17, scope: !96)
!243 = !DILocation(line: 94, column: 17, scope: !96, atomGroup: 59, atomRank: 2)
!244 = !DILocation(line: 94, column: 17, scope: !96, atomGroup: 59, atomRank: 1)
!245 = !DILocation(line: 95, column: 9, scope: !96, atomGroup: 60, atomRank: 1)
!246 = !DILocation(line: 97, column: 14, scope: !96)
!247 = !DILocation(line: 97, column: 22, scope: !96, atomGroup: 61, atomRank: 1)
!248 = !DILocation(line: 98, column: 14, scope: !96)
!249 = !DILocation(line: 98, column: 20, scope: !96)
!250 = !DILocation(line: 98, column: 20, scope: !96, atomGroup: 62, atomRank: 2)
!251 = !DILocation(line: 98, column: 20, scope: !96, atomGroup: 62, atomRank: 1)
!252 = !DILocation(line: 99, column: 17, scope: !96, atomGroup: 63, atomRank: 1)
!253 = !DILocation(line: 100, column: 14, scope: !96)
!254 = !DILocation(line: 100, column: 23, scope: !96, atomGroup: 64, atomRank: 1)
!255 = !DILocation(line: 101, column: 9, scope: !96, atomGroup: 65, atomRank: 1)
!256 = !DILocation(line: 103, column: 14, scope: !96)
!257 = !DILocation(line: 103, column: 22, scope: !96, atomGroup: 66, atomRank: 1)
!258 = !DILocation(line: 104, column: 9, scope: !96)
!259 = !DILocation(line: 105, column: 18, scope: !96, atomGroup: 67, atomRank: 1)
!260 = !DILocation(line: 106, column: 14, scope: !96)
!261 = !DILocation(line: 106, column: 23, scope: !96, atomGroup: 68, atomRank: 1)
!262 = !DILocation(line: 107, column: 9, scope: !96, atomGroup: 69, atomRank: 1)
!263 = !DILocation(line: 109, column: 14, scope: !96)
!264 = !DILocation(line: 109, column: 22, scope: !96, atomGroup: 70, atomRank: 1)
!265 = !DILocation(line: 110, column: 14, scope: !96)
!266 = !DILocation(line: 110, column: 20, scope: !96)
!267 = !DILocation(line: 110, column: 20, scope: !96, atomGroup: 71, atomRank: 2)
!268 = !DILocation(line: 110, column: 20, scope: !96, atomGroup: 71, atomRank: 1)
!269 = !DILocation(line: 111, column: 17, scope: !96, atomGroup: 72, atomRank: 1)
!270 = !DILocation(line: 112, column: 14, scope: !96)
!271 = !DILocation(line: 112, column: 23, scope: !96, atomGroup: 73, atomRank: 1)
!272 = !DILocation(line: 113, column: 9, scope: !96, atomGroup: 74, atomRank: 1)
!273 = !DILocation(line: 115, column: 14, scope: !96)
!274 = !DILocation(line: 115, column: 22, scope: !96, atomGroup: 75, atomRank: 1)
!275 = !DILocation(line: 116, column: 9, scope: !96)
!276 = !DILocation(line: 117, column: 17, scope: !96)
!277 = !DILocation(line: 117, column: 17, scope: !96, atomGroup: 76, atomRank: 2)
!278 = !DILocation(line: 117, column: 17, scope: !96, atomGroup: 76, atomRank: 1)
!279 = !DILocation(line: 118, column: 14, scope: !96)
!280 = !DILocation(line: 118, column: 23, scope: !96, atomGroup: 77, atomRank: 1)
!281 = !DILocation(line: 119, column: 9, scope: !96, atomGroup: 78, atomRank: 1)
!282 = !DILocation(line: 121, column: 14, scope: !96)
!283 = !DILocation(line: 121, column: 22, scope: !96, atomGroup: 79, atomRank: 1)
!284 = !DILocation(line: 122, column: 35, scope: !98)
!285 = !DILocation(line: 122, column: 34, scope: !98, atomGroup: 80, atomRank: 2)
!286 = !DILocation(line: 0, scope: !98)
!287 = !DILocation(line: 122, column: 51, scope: !98)
!288 = !DILocation(line: 123, column: 35, scope: !100)
!289 = !DILocation(line: 123, column: 34, scope: !100, atomGroup: 81, atomRank: 2)
!290 = !DILocation(line: 0, scope: !100)
!291 = !DILocation(line: 123, column: 51, scope: !100)
!292 = !DILocation(line: 124, column: 9, scope: !96)
!293 = !DILocation(line: 125, column: 14, scope: !96)
!294 = !DILocation(line: 125, column: 20, scope: !96)
!295 = !DILocation(line: 125, column: 20, scope: !96, atomGroup: 82, atomRank: 2)
!296 = !DILocation(line: 125, column: 20, scope: !96, atomGroup: 82, atomRank: 1)
!297 = !DILocation(line: 126, column: 14, scope: !96)
!298 = !DILocation(line: 126, column: 23, scope: !96, atomGroup: 83, atomRank: 1)
!299 = !DILocation(line: 127, column: 17, scope: !96)
!300 = !DILocation(line: 127, column: 17, scope: !96, atomGroup: 84, atomRank: 2)
!301 = !DILocation(line: 127, column: 17, scope: !96, atomGroup: 84, atomRank: 1)
!302 = !DILocation(line: 128, column: 9, scope: !96, atomGroup: 85, atomRank: 1)
!303 = !DILocation(line: 130, column: 14, scope: !96)
!304 = !DILocation(line: 130, column: 22, scope: !96, atomGroup: 86, atomRank: 1)
!305 = !DILocation(line: 131, column: 9, scope: !96, atomGroup: 87, atomRank: 1)
!306 = !DILocation(line: 134, column: 1, scope: !10, atomGroup: 89, atomRank: 1)
!307 = !DISubprogram(name: "SimDay_Cmd", scope: !19, file: !19, line: 94, type: !308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!308 = !DISubroutineType(types: !309)
!309 = !{null, !14}
!310 = !DISubprogram(name: "Snd_PlaySe", scope: !19, file: !19, line: 12, type: !311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!311 = !DISubroutineType(types: !312)
!312 = !{!14, !40, !14}
!313 = !DISubprogram(name: "SimDay_CountItems2", scope: !19, file: !19, line: 84, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DISubroutineType(types: !315)
!315 = !{!14}
!316 = !DISubprogram(name: "SimDay_GetStat", scope: !19, file: !19, line: 92, type: !317, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!317 = !DISubroutineType(types: !318)
!318 = !{!14, !14, !14}
!319 = !DISubprogram(name: "SimDay_TakeItem", scope: !19, file: !19, line: 85, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{null}
!322 = !DISubprogram(name: "SimDay_AddChange", scope: !19, file: !19, line: 91, type: !323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!323 = !DISubroutineType(types: !324)
!324 = !{null, !14, !14}
!325 = !DISubprogram(name: "Rand_Range", scope: !19, file: !19, line: 14, type: !326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!326 = !DISubroutineType(types: !327)
!327 = !{!14, !14}
