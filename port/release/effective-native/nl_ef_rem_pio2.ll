; ModuleID = '/src/port/third_party/newlib_libm/ef_rem_pio2.c'
source_filename = "/src/port/third_party/newlib_libm/ef_rem_pio2.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@npio2_hw = internal unnamed_addr constant [32 x i32] [i32 1070141184, i32 1078529792, i32 1083624192, i32 1086918400, i32 1090212608, i32 1092012800, i32 1093659904, i32 1095307008, i32 1096954112, i32 1098601216, i32 1099577856, i32 1100401408, i32 1101224960, i32 1102048512, i32 1102872064, i32 1103695616, i32 1104519168, i32 1105342720, i32 1106166272, i32 1106989824, i32 1107554816, i32 1107966464, i32 1108378368, i32 1108790016, i32 1109201920, i32 1109613568, i32 1110025472, i32 1110437120, i32 1110849024, i32 1111260672, i32 1111672576, i32 1112084224], align 16, !dbg !0
@two_over_pi = internal constant [198 x i32] [i32 162, i32 249, i32 131, i32 110, i32 78, i32 68, i32 21, i32 41, i32 252, i32 39, i32 87, i32 209, i32 245, i32 52, i32 221, i32 192, i32 219, i32 98, i32 149, i32 153, i32 60, i32 67, i32 144, i32 65, i32 254, i32 81, i32 99, i32 171, i32 222, i32 187, i32 197, i32 97, i32 183, i32 36, i32 110, i32 58, i32 66, i32 77, i32 210, i32 224, i32 6, i32 73, i32 46, i32 234, i32 9, i32 209, i32 146, i32 28, i32 254, i32 29, i32 235, i32 28, i32 177, i32 41, i32 167, i32 62, i32 232, i32 130, i32 53, i32 245, i32 46, i32 187, i32 68, i32 132, i32 233, i32 156, i32 112, i32 38, i32 180, i32 95, i32 126, i32 65, i32 57, i32 145, i32 214, i32 57, i32 131, i32 83, i32 57, i32 244, i32 156, i32 132, i32 95, i32 139, i32 189, i32 249, i32 40, i32 59, i32 31, i32 248, i32 151, i32 255, i32 222, i32 5, i32 152, i32 15, i32 239, i32 47, i32 17, i32 139, i32 90, i32 10, i32 109, i32 31, i32 109, i32 54, i32 126, i32 207, i32 39, i32 203, i32 9, i32 183, i32 79, i32 70, i32 63, i32 102, i32 158, i32 95, i32 234, i32 45, i32 117, i32 39, i32 186, i32 199, i32 235, i32 229, i32 241, i32 123, i32 61, i32 7, i32 57, i32 247, i32 138, i32 82, i32 146, i32 234, i32 107, i32 251, i32 95, i32 177, i32 31, i32 141, i32 93, i32 8, i32 86, i32 3, i32 48, i32 70, i32 252, i32 123, i32 107, i32 171, i32 240, i32 207, i32 188, i32 32, i32 154, i32 244, i32 54, i32 29, i32 169, i32 227, i32 145, i32 97, i32 94, i32 230, i32 27, i32 8, i32 101, i32 153, i32 133, i32 95, i32 20, i32 160, i32 104, i32 64, i32 141, i32 255, i32 216, i32 128, i32 77, i32 115, i32 39, i32 49, i32 6, i32 6, i32 21, i32 86, i32 202, i32 115, i32 168, i32 201, i32 96, i32 226, i32 123, i32 192, i32 140, i32 107], align 16, !dbg !32

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__ieee754_rem_pio2f(float noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !49 {
  %3 = alloca [3 x float], align 4, !DIAssignID !95
    #dbg_assign(i1 poison, !61, !DIExpression(), !95, ptr %3, !DIExpression(), !96)
    #dbg_value(float %0, !54, !DIExpression(), !96)
    #dbg_value(ptr %1, !55, !DIExpression(), !96)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !97
    #dbg_value(float %0, !72, !DIExpression(), !98)
  %4 = bitcast float %0 to i32, !dbg !99
    #dbg_value(i32 %4, !69, !DIExpression(), !96)
  %5 = and i32 %4, 2147483647, !dbg !100
    #dbg_value(i32 %5, !68, !DIExpression(), !96)
  %6 = icmp samesign ult i32 %5, 1061752793, !dbg !101
  br i1 %6, label %7, label %9, !dbg !103

7:                                                ; preds = %2
  store float %0, ptr %1, align 4, !dbg !104
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !106
  store float 0.000000e+00, ptr %8, align 4, !dbg !107
  br label %146, !dbg !108

9:                                                ; preds = %2
  %10 = icmp samesign ult i32 %5, 1075235812, !dbg !109
  br i1 %10, label %11, label %41, !dbg !111

11:                                               ; preds = %9
  %12 = icmp sgt i32 %4, 0, !dbg !112
  %13 = and i32 %4, 2147483632, !dbg !115
  %14 = icmp eq i32 %13, 1070141392, !dbg !115
  br i1 %12, label %15, label %28, !dbg !116

15:                                               ; preds = %11
  %16 = fadd float %0, 0xBFF921F000000000, !dbg !117
    #dbg_value(float %16, !56, !DIExpression(), !96)
  br i1 %14, label %22, label %17, !dbg !119

17:                                               ; preds = %15
  %18 = fadd float %16, 0xBEE6A88840000000, !dbg !121
  store float %18, ptr %1, align 4, !dbg !123
  %19 = fsub float %16, %18, !dbg !124
  %20 = fadd float %19, 0xBEE6A88840000000, !dbg !125
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !126
  store float %20, ptr %21, align 4, !dbg !127
  br label %146, !dbg !128

22:                                               ; preds = %15
  %23 = fadd float %16, 0xBEE6A87FE0000000, !dbg !129
    #dbg_value(float %23, !56, !DIExpression(), !96)
  %24 = fadd float %23, 0xBDD0B46100000000, !dbg !131
  store float %24, ptr %1, align 4, !dbg !132
  %25 = fsub float %23, %24, !dbg !133
  %26 = fadd float %25, 0xBDD0B46100000000, !dbg !134
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !135
  store float %26, ptr %27, align 4, !dbg !136
  br label %146

28:                                               ; preds = %11
  %29 = fadd float %0, 0x3FF921F000000000, !dbg !137
    #dbg_value(float %29, !56, !DIExpression(), !96)
  br i1 %14, label %35, label %30, !dbg !139

30:                                               ; preds = %28
  %31 = fadd float %29, 0x3EE6A88840000000, !dbg !141
  store float %31, ptr %1, align 4, !dbg !143
  %32 = fsub float %29, %31, !dbg !144
  %33 = fadd float %32, 0x3EE6A88840000000, !dbg !145
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !146
  store float %33, ptr %34, align 4, !dbg !147
  br label %146, !dbg !148

35:                                               ; preds = %28
  %36 = fadd float %29, 0x3EE6A87FE0000000, !dbg !149
    #dbg_value(float %36, !56, !DIExpression(), !96)
  %37 = fadd float %36, 0x3DD0B46100000000, !dbg !151
  store float %37, ptr %1, align 4, !dbg !152
  %38 = fsub float %36, %37, !dbg !153
  %39 = fadd float %38, 0x3DD0B46100000000, !dbg !154
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !155
  store float %39, ptr %40, align 4, !dbg !156
  br label %146

41:                                               ; preds = %9
  %42 = icmp samesign ult i32 %5, 1128861569, !dbg !157
  br i1 %42, label %43, label %107, !dbg !158

43:                                               ; preds = %41
  %44 = tail call float @Port_fabsf(float noundef %0) #4, !dbg !159
    #dbg_value(float %44, !58, !DIExpression(), !96)
  %45 = fmul float %44, 0x3FE45F3080000000, !dbg !160
  %46 = fadd float %45, 5.000000e-01, !dbg !161
  %47 = fptosi float %46 to i32, !dbg !162
    #dbg_value(i32 %47, !67, !DIExpression(), !96)
  %48 = sitofp i32 %47 to float, !dbg !163
    #dbg_value(float %48, !60, !DIExpression(), !96)
  %49 = fmul float %48, 0x3FF921F000000000, !dbg !164
  %50 = fsub float %44, %49, !dbg !165
    #dbg_value(float %50, !59, !DIExpression(), !96)
  %51 = fmul float %48, 0x3EE6A88840000000, !dbg !166
    #dbg_value(float %51, !57, !DIExpression(), !96)
  %52 = icmp slt i32 %47, 32, !dbg !167
  br i1 %52, label %53, label %62, !dbg !168

53:                                               ; preds = %43
  %54 = and i32 %4, 2147483392, !dbg !169
  %55 = sext i32 %47 to i64, !dbg !170
  %56 = getelementptr i32, ptr @npio2_hw, i64 %55, !dbg !170
  %57 = getelementptr i8, ptr %56, i64 -4, !dbg !170
  %58 = load i32, ptr %57, align 4, !dbg !170
  %59 = icmp eq i32 %54, %58, !dbg !171
  br i1 %59, label %62, label %60, !dbg !172

60:                                               ; preds = %53
  %61 = fsub float %50, %51, !dbg !173
  br label %91, !dbg !175

62:                                               ; preds = %53, %43
  %63 = lshr i32 %5, 23, !dbg !176
    #dbg_value(i32 %63, !66, !DIExpression(), !96)
  %64 = fsub float %50, %51, !dbg !177
  store float %64, ptr %1, align 4, !dbg !178
    #dbg_value(float %64, !87, !DIExpression(), !179)
  %65 = bitcast float %64 to i32, !dbg !180
    #dbg_value(i32 %65, !82, !DIExpression(), !181)
  %66 = lshr i32 %65, 23, !dbg !182
  %67 = and i32 %66, 255, !dbg !183
  %68 = sub nsw i32 %63, %67, !dbg !184
    #dbg_value(i32 %68, !65, !DIExpression(), !96)
  %69 = icmp sgt i32 %68, 8, !dbg !185
  br i1 %69, label %70, label %95, !dbg !186

70:                                               ; preds = %62
    #dbg_value(float %50, !58, !DIExpression(), !96)
  %71 = fmul float %48, 0x3EE6A87FE0000000, !dbg !187
    #dbg_value(float %71, !57, !DIExpression(), !96)
  %72 = fsub float %50, %71, !dbg !188
    #dbg_value(float %72, !59, !DIExpression(), !96)
  %73 = fmul float %48, 0x3DD0B46100000000, !dbg !189
  %74 = fsub float %50, %72, !dbg !190
  %75 = fsub float %74, %71, !dbg !191
  %76 = fsub float %73, %75, !dbg !192
    #dbg_value(float %76, !57, !DIExpression(), !96)
  %77 = fsub float %72, %76, !dbg !193
  store float %77, ptr %1, align 4, !dbg !194
    #dbg_value(float %77, !89, !DIExpression(), !195)
  %78 = bitcast float %77 to i32, !dbg !196
    #dbg_value(i32 %78, !82, !DIExpression(), !181)
  %79 = lshr i32 %78, 23, !dbg !197
  %80 = and i32 %79, 255, !dbg !198
  %81 = sub nsw i32 %63, %80, !dbg !199
    #dbg_value(i32 %81, !65, !DIExpression(), !96)
  %82 = icmp sgt i32 %81, 25, !dbg !200
  br i1 %82, label %83, label %95, !dbg !202

83:                                               ; preds = %70
    #dbg_value(float %72, !58, !DIExpression(), !96)
  %84 = fmul float %48, 0x3DD0B46000000000, !dbg !203
    #dbg_value(float %84, !57, !DIExpression(), !96)
  %85 = fsub float %72, %84, !dbg !205
    #dbg_value(float %85, !59, !DIExpression(), !96)
  %86 = fmul float %48, 0x3C91A62620000000, !dbg !206
  %87 = fsub float %72, %85, !dbg !207
  %88 = fsub float %87, %84, !dbg !208
  %89 = fsub float %86, %88, !dbg !209
    #dbg_value(float %89, !57, !DIExpression(), !96)
  %90 = fsub float %85, %89, !dbg !210
  br label %91, !dbg !211

91:                                               ; preds = %60, %83
  %92 = phi float [ %90, %83 ], [ %61, %60 ]
  %93 = phi float [ %85, %83 ], [ %50, %60 ]
  %94 = phi float [ %89, %83 ], [ %51, %60 ]
  store float %92, ptr %1, align 4, !dbg !212
  br label %95, !dbg !213

95:                                               ; preds = %91, %62, %70
  %96 = phi float [ %77, %70 ], [ %64, %62 ], [ %92, %91 ], !dbg !214
  %97 = phi float [ %72, %70 ], [ %50, %62 ], [ %93, %91 ], !dbg !215
  %98 = phi float [ %76, %70 ], [ %51, %62 ], [ %94, %91 ], !dbg !215
    #dbg_value(float %98, !57, !DIExpression(), !96)
    #dbg_value(float %97, !59, !DIExpression(), !96)
  %99 = fsub float %97, %96, !dbg !213
  %100 = fsub float %99, %98, !dbg !216
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !217
  store float %100, ptr %101, align 4, !dbg !218
  %102 = icmp slt i32 %4, 0, !dbg !219
  br i1 %102, label %103, label %146, !dbg !221

103:                                              ; preds = %95
  %104 = fneg float %96, !dbg !222
  store float %104, ptr %1, align 4, !dbg !224
  %105 = fneg float %100, !dbg !225
  store float %105, ptr %101, align 4, !dbg !226
  %106 = sub nsw i32 0, %47, !dbg !227
  br label %146, !dbg !228

107:                                              ; preds = %41
  %108 = icmp samesign ult i32 %5, 2139095040, !dbg !229
  br i1 %108, label %112, label %109, !dbg !231

109:                                              ; preds = %107
  %110 = fsub float %0, %0, !dbg !232
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !234
  store float %110, ptr %111, align 4, !dbg !235
  store float %110, ptr %1, align 4, !dbg !236
  br label %146, !dbg !237

112:                                              ; preds = %107
  %113 = lshr i32 %5, 23, !dbg !238
  %114 = add nsw i32 %113, -134, !dbg !239
    #dbg_value(i32 %114, !70, !DIExpression(), !96)
  %115 = shl nuw nsw i32 %114, 23, !dbg !240
  %116 = sub nuw nsw i32 %5, %115, !dbg !241
  %117 = bitcast i32 %116 to float, !dbg !242
    #dbg_value(float %117, !93, !DIExpression(), !243)
    #dbg_value(float %117, !56, !DIExpression(), !96)
    #dbg_value(i32 0, !65, !DIExpression(), !96)
    #dbg_value(float %117, !56, !DIExpression(), !96)
    #dbg_value(i64 0, !65, !DIExpression(), !96)
  %118 = fptosi float %117 to i32, !dbg !244
  %119 = sitofp i32 %118 to float, !dbg !247
  store float %119, ptr %3, align 4, !dbg !248
  %120 = fsub float %117, %119, !dbg !249
  %121 = fmul float %120, 2.560000e+02, !dbg !250
    #dbg_value(float %121, !56, !DIExpression(), !96)
    #dbg_value(i64 1, !65, !DIExpression(), !96)
  %122 = fptosi float %121 to i32, !dbg !251
  %123 = sitofp i32 %122 to float, !dbg !252
  %124 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !253
  store float %123, ptr %124, align 4, !dbg !254
  %125 = fsub float %121, %123, !dbg !249
  %126 = fmul float %125, 2.560000e+02, !dbg !255
    #dbg_value(float %126, !56, !DIExpression(), !96)
    #dbg_value(i64 2, !65, !DIExpression(), !96)
  %127 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !256
  store float %126, ptr %127, align 4, !dbg !257, !DIAssignID !258
    #dbg_assign(float %126, !61, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !258, ptr %127, !DIExpression(), !96)
    #dbg_value(i32 3, !71, !DIExpression(), !96)
  br label %128, !dbg !259

128:                                              ; preds = %128, %112
  %129 = phi i64 [ %134, %128 ], [ 3, %112 ], !dbg !96
    #dbg_value(i64 %129, !71, !DIExpression(), !96)
  %130 = getelementptr float, ptr %3, i64 %129, !dbg !260
  %131 = getelementptr i8, ptr %130, i64 -4, !dbg !260
  %132 = load float, ptr %131, align 4, !dbg !260
  %133 = fcmp oeq float %132, 0.000000e+00, !dbg !261
  %134 = add nsw i64 %129, -1, !dbg !262
    #dbg_value(i64 %134, !71, !DIExpression(), !96)
  br i1 %133, label %128, label %135, !dbg !263, !llvm.loop !264

135:                                              ; preds = %128
  %136 = trunc nsw i64 %129 to i32, !dbg !266
  %137 = call i32 @__kernel_rem_pio2f(ptr noundef nonnull %3, ptr noundef %1, i32 noundef %114, i32 noundef %136, i32 noundef 2, ptr noundef nonnull @two_over_pi) #4, !dbg !266
    #dbg_value(i32 %137, !67, !DIExpression(), !96)
  %138 = icmp slt i32 %4, 0, !dbg !267
  br i1 %138, label %139, label %146, !dbg !269

139:                                              ; preds = %135
  %140 = load float, ptr %1, align 4, !dbg !270
  %141 = fneg float %140, !dbg !272
  store float %141, ptr %1, align 4, !dbg !273
  %142 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !274
  %143 = load float, ptr %142, align 4, !dbg !274
  %144 = fneg float %143, !dbg !275
  store float %144, ptr %142, align 4, !dbg !276
  %145 = sub nsw i32 0, %137, !dbg !277
  br label %146, !dbg !278

146:                                              ; preds = %135, %95, %30, %35, %17, %22, %139, %109, %103, %7
  %147 = phi i32 [ 0, %7 ], [ 0, %109 ], [ 1, %17 ], [ %106, %103 ], [ -1, %30 ], [ %145, %139 ], [ %47, %95 ], [ 1, %22 ], [ -1, %35 ], [ %137, %135 ], !dbg !96
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !279
  ret i32 %147, !dbg !280
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !281 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local i32 @__kernel_rem_pio2f(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!41, !42, !43, !44, !45, !46, !47}
!llvm.ident = !{!48}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "npio2_hw", scope: !2, file: !12, line: 60, type: !38, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_rem_pio2.c", directory: "/src")
!4 = !{!5, !8, !7}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !6, line: 39, baseType: !7)
!6 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!9 = !{!10, !14, !16, !18, !20, !22, !24, !26, !28, !30, !0, !32}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 1070141312, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "pio2_1", scope: !2, file: !12, line: 91, type: !13, isLocal: true, isDefinition: true)
!12 = !DIFile(filename: "port/third_party/newlib_libm/ef_rem_pio2.c", directory: "/src")
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 926237762, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "pio2_1t", scope: !2, file: !12, line: 92, type: !13, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 926237695, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "pio2_2", scope: !2, file: !12, line: 93, type: !13, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 780509960, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "pio2_2t", scope: !2, file: !12, line: 94, type: !13, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression(DW_OP_constu, 1059256708, DW_OP_stack_value))
!21 = distinct !DIGlobalVariable(name: "invpio2", scope: !2, file: !12, line: 90, type: !13, isLocal: true, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression(DW_OP_constu, 1056964608, DW_OP_stack_value))
!23 = distinct !DIGlobalVariable(name: "half", scope: !2, file: !12, line: 88, type: !13, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression(DW_OP_constu, 780509952, DW_OP_stack_value))
!25 = distinct !DIGlobalVariable(name: "pio2_3", scope: !2, file: !12, line: 95, type: !13, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression(DW_OP_constu, 613232945, DW_OP_stack_value))
!27 = distinct !DIGlobalVariable(name: "pio2_3t", scope: !2, file: !12, line: 96, type: !13, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression(DW_OP_constu, 1132462080, DW_OP_stack_value))
!29 = distinct !DIGlobalVariable(name: "two8", scope: !2, file: !12, line: 89, type: !13, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression(DW_OP_constu, 0, DW_OP_stack_value))
!31 = distinct !DIGlobalVariable(name: "zero", scope: !2, file: !12, line: 87, type: !13, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "two_over_pi", scope: !2, file: !12, line: 29, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 6336, elements: !36)
!35 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!36 = !{!37}
!37 = !DISubrange(count: 198)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 1024, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 32)
!41 = !{i32 7, !"Dwarf Version", i32 4}
!42 = !{i32 2, !"Debug Info Version", i32 3}
!43 = !{i32 1, !"wchar_size", i32 2}
!44 = !{i32 8, !"PIC Level", i32 2}
!45 = !{i32 7, !"uwtable", i32 2}
!46 = !{i32 1, !"MaxTLSAlign", i32 65536}
!47 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!48 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!49 = distinct !DISubprogram(name: "__ieee754_rem_pio2f", scope: !12, file: !12, line: 99, type: !50, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !53, keyInstructions: true)
!50 = !DISubroutineType(types: !51)
!51 = !{!5, !8, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!53 = !{!54, !55, !56, !57, !58, !59, !60, !61, !65, !66, !67, !68, !69, !70, !71, !72, !82, !87, !89, !93}
!54 = !DILocalVariable(name: "x", arg: 1, scope: !49, file: !12, line: 99, type: !8)
!55 = !DILocalVariable(name: "y", arg: 2, scope: !49, file: !12, line: 99, type: !52)
!56 = !DILocalVariable(name: "z", scope: !49, file: !12, line: 105, type: !8)
!57 = !DILocalVariable(name: "w", scope: !49, file: !12, line: 105, type: !8)
!58 = !DILocalVariable(name: "t", scope: !49, file: !12, line: 105, type: !8)
!59 = !DILocalVariable(name: "r", scope: !49, file: !12, line: 105, type: !8)
!60 = !DILocalVariable(name: "fn", scope: !49, file: !12, line: 105, type: !8)
!61 = !DILocalVariable(name: "tx", scope: !49, file: !12, line: 106, type: !62)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 3)
!65 = !DILocalVariable(name: "i", scope: !49, file: !12, line: 107, type: !5)
!66 = !DILocalVariable(name: "j", scope: !49, file: !12, line: 107, type: !5)
!67 = !DILocalVariable(name: "n", scope: !49, file: !12, line: 107, type: !5)
!68 = !DILocalVariable(name: "ix", scope: !49, file: !12, line: 107, type: !5)
!69 = !DILocalVariable(name: "hx", scope: !49, file: !12, line: 107, type: !5)
!70 = !DILocalVariable(name: "e0", scope: !49, file: !12, line: 108, type: !7)
!71 = !DILocalVariable(name: "nx", scope: !49, file: !12, line: 108, type: !7)
!72 = !DILocalVariable(name: "gf_u", scope: !73, file: !12, line: 110, type: !74)
!73 = distinct !DILexicalBlock(scope: !49, file: !12, line: 110, column: 5)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !75, line: 345, baseType: !76)
!75 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!76 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !75, line: 341, size: 32, elements: !77)
!77 = !{!78, !79}
!78 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !76, file: !75, line: 343, baseType: !8, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !76, file: !75, line: 344, baseType: !80, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !6, line: 40, baseType: !81)
!81 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!82 = !DILocalVariable(name: "high", scope: !83, file: !12, line: 148, type: !80)
!83 = distinct !DILexicalBlock(scope: !84, file: !12, line: 147, column: 13)
!84 = distinct !DILexicalBlock(scope: !85, file: !12, line: 145, column: 9)
!85 = distinct !DILexicalBlock(scope: !86, file: !12, line: 139, column: 21)
!86 = distinct !DILexicalBlock(scope: !49, file: !12, line: 139, column: 5)
!87 = !DILocalVariable(name: "gf_u", scope: !88, file: !12, line: 151, type: !74)
!88 = distinct !DILexicalBlock(scope: !83, file: !12, line: 151, column: 6)
!89 = !DILocalVariable(name: "gf_u", scope: !90, file: !12, line: 159, type: !74)
!90 = distinct !DILexicalBlock(scope: !91, file: !12, line: 159, column: 10)
!91 = distinct !DILexicalBlock(scope: !92, file: !12, line: 153, column: 18)
!92 = distinct !DILexicalBlock(scope: !83, file: !12, line: 153, column: 13)
!93 = !DILocalVariable(name: "sf_u", scope: !94, file: !12, line: 182, type: !74)
!94 = distinct !DILexicalBlock(scope: !49, file: !12, line: 182, column: 5)
!95 = distinct !DIAssignID()
!96 = !DILocation(line: 0, scope: !49)
!97 = !DILocation(line: 106, column: 2, scope: !49)
!98 = !DILocation(line: 0, scope: !73)
!99 = !DILocation(line: 110, column: 65, scope: !73, atomGroup: 2, atomRank: 2)
!100 = !DILocation(line: 111, column: 9, scope: !49, atomGroup: 3, atomRank: 2)
!101 = !DILocation(line: 112, column: 7, scope: !102, atomGroup: 4, atomRank: 2)
!102 = distinct !DILexicalBlock(scope: !49, file: !12, line: 112, column: 5)
!103 = !DILocation(line: 112, column: 7, scope: !102, atomGroup: 4, atomRank: 1)
!104 = !DILocation(line: 113, column: 12, scope: !105, atomGroup: 5, atomRank: 1)
!105 = distinct !DILexicalBlock(scope: !102, file: !12, line: 113, column: 6)
!106 = !DILocation(line: 113, column: 17, scope: !105)
!107 = !DILocation(line: 113, column: 22, scope: !105, atomGroup: 6, atomRank: 1)
!108 = !DILocation(line: 113, column: 27, scope: !105, atomGroup: 7, atomRank: 1)
!109 = !DILocation(line: 114, column: 7, scope: !110, atomGroup: 8, atomRank: 2)
!110 = distinct !DILexicalBlock(scope: !49, file: !12, line: 114, column: 5)
!111 = !DILocation(line: 114, column: 7, scope: !110, atomGroup: 8, atomRank: 1)
!112 = !DILocation(line: 115, column: 11, scope: !113, atomGroup: 9, atomRank: 2)
!113 = distinct !DILexicalBlock(scope: !114, file: !12, line: 115, column: 9)
!114 = distinct !DILexicalBlock(scope: !110, file: !12, line: 114, column: 20)
!115 = !DILocation(line: 0, scope: !113)
!116 = !DILocation(line: 115, column: 11, scope: !113, atomGroup: 9, atomRank: 1)
!117 = !DILocation(line: 116, column: 9, scope: !118, atomGroup: 10, atomRank: 2)
!118 = distinct !DILexicalBlock(scope: !113, file: !12, line: 115, column: 15)
!119 = !DILocation(line: 117, column: 21, scope: !120, atomGroup: 11, atomRank: 1)
!120 = distinct !DILexicalBlock(scope: !118, file: !12, line: 117, column: 6)
!121 = !DILocation(line: 118, column: 16, scope: !122, atomGroup: 12, atomRank: 2)
!122 = distinct !DILexicalBlock(scope: !120, file: !12, line: 117, column: 35)
!123 = !DILocation(line: 118, column: 12, scope: !122, atomGroup: 12, atomRank: 1)
!124 = !DILocation(line: 119, column: 16, scope: !122)
!125 = !DILocation(line: 119, column: 22, scope: !122, atomGroup: 13, atomRank: 2)
!126 = !DILocation(line: 119, column: 7, scope: !122)
!127 = !DILocation(line: 119, column: 12, scope: !122, atomGroup: 13, atomRank: 1)
!128 = !DILocation(line: 120, column: 3, scope: !122)
!129 = !DILocation(line: 121, column: 9, scope: !130, atomGroup: 14, atomRank: 2)
!130 = distinct !DILexicalBlock(scope: !120, file: !12, line: 120, column: 10)
!131 = !DILocation(line: 122, column: 16, scope: !130, atomGroup: 15, atomRank: 2)
!132 = !DILocation(line: 122, column: 12, scope: !130, atomGroup: 15, atomRank: 1)
!133 = !DILocation(line: 123, column: 16, scope: !130)
!134 = !DILocation(line: 123, column: 22, scope: !130, atomGroup: 16, atomRank: 2)
!135 = !DILocation(line: 123, column: 7, scope: !130)
!136 = !DILocation(line: 123, column: 12, scope: !130, atomGroup: 16, atomRank: 1)
!137 = !DILocation(line: 127, column: 9, scope: !138, atomGroup: 18, atomRank: 2)
!138 = distinct !DILexicalBlock(scope: !113, file: !12, line: 126, column: 13)
!139 = !DILocation(line: 128, column: 21, scope: !140, atomGroup: 19, atomRank: 1)
!140 = distinct !DILexicalBlock(scope: !138, file: !12, line: 128, column: 6)
!141 = !DILocation(line: 129, column: 16, scope: !142, atomGroup: 20, atomRank: 2)
!142 = distinct !DILexicalBlock(scope: !140, file: !12, line: 128, column: 35)
!143 = !DILocation(line: 129, column: 12, scope: !142, atomGroup: 20, atomRank: 1)
!144 = !DILocation(line: 130, column: 16, scope: !142)
!145 = !DILocation(line: 130, column: 22, scope: !142, atomGroup: 21, atomRank: 2)
!146 = !DILocation(line: 130, column: 7, scope: !142)
!147 = !DILocation(line: 130, column: 12, scope: !142, atomGroup: 21, atomRank: 1)
!148 = !DILocation(line: 131, column: 3, scope: !142)
!149 = !DILocation(line: 132, column: 9, scope: !150, atomGroup: 22, atomRank: 2)
!150 = distinct !DILexicalBlock(scope: !140, file: !12, line: 131, column: 10)
!151 = !DILocation(line: 133, column: 16, scope: !150, atomGroup: 23, atomRank: 2)
!152 = !DILocation(line: 133, column: 12, scope: !150, atomGroup: 23, atomRank: 1)
!153 = !DILocation(line: 134, column: 16, scope: !150)
!154 = !DILocation(line: 134, column: 22, scope: !150, atomGroup: 24, atomRank: 2)
!155 = !DILocation(line: 134, column: 7, scope: !150)
!156 = !DILocation(line: 134, column: 12, scope: !150, atomGroup: 24, atomRank: 1)
!157 = !DILocation(line: 139, column: 7, scope: !86, atomGroup: 26, atomRank: 2)
!158 = !DILocation(line: 139, column: 7, scope: !86, atomGroup: 26, atomRank: 1)
!159 = !DILocation(line: 140, column: 10, scope: !85, atomGroup: 27, atomRank: 2)
!160 = !DILocation(line: 141, column: 22, scope: !85)
!161 = !DILocation(line: 141, column: 30, scope: !85, atomGroup: 28, atomRank: 3)
!162 = !DILocation(line: 141, column: 10, scope: !85, atomGroup: 28, atomRank: 2)
!163 = !DILocation(line: 142, column: 11, scope: !85, atomGroup: 29, atomRank: 2)
!164 = !DILocation(line: 143, column: 14, scope: !85)
!165 = !DILocation(line: 143, column: 11, scope: !85, atomGroup: 30, atomRank: 2)
!166 = !DILocation(line: 144, column: 12, scope: !85, atomGroup: 31, atomRank: 2)
!167 = !DILocation(line: 145, column: 10, scope: !84, atomGroup: 32, atomRank: 2)
!168 = !DILocation(line: 145, column: 13, scope: !84, atomGroup: 32, atomRank: 1)
!169 = !DILocation(line: 145, column: 18, scope: !84)
!170 = !DILocation(line: 145, column: 32, scope: !84)
!171 = !DILocation(line: 145, column: 30, scope: !84, atomGroup: 33, atomRank: 2)
!172 = !DILocation(line: 145, column: 13, scope: !84, atomGroup: 33, atomRank: 1)
!173 = !DILocation(line: 146, column: 11, scope: !174, atomGroup: 34, atomRank: 2)
!174 = distinct !DILexicalBlock(scope: !84, file: !12, line: 145, column: 47)
!175 = !DILocation(line: 147, column: 6, scope: !174)
!176 = !DILocation(line: 149, column: 16, scope: !83, atomGroup: 35, atomRank: 2)
!177 = !DILocation(line: 150, column: 18, scope: !83, atomGroup: 36, atomRank: 2)
!178 = !DILocation(line: 150, column: 15, scope: !83, atomGroup: 36, atomRank: 1)
!179 = !DILocation(line: 0, scope: !88)
!180 = !DILocation(line: 151, column: 71, scope: !88, atomGroup: 38, atomRank: 2)
!181 = !DILocation(line: 0, scope: !83)
!182 = !DILocation(line: 152, column: 22, scope: !83)
!183 = !DILocation(line: 152, column: 27, scope: !83)
!184 = !DILocation(line: 152, column: 15, scope: !83, atomGroup: 39, atomRank: 2)
!185 = !DILocation(line: 153, column: 14, scope: !92, atomGroup: 40, atomRank: 2)
!186 = !DILocation(line: 153, column: 14, scope: !92, atomGroup: 40, atomRank: 1)
!187 = !DILocation(line: 155, column: 13, scope: !91, atomGroup: 42, atomRank: 2)
!188 = !DILocation(line: 156, column: 12, scope: !91, atomGroup: 43, atomRank: 2)
!189 = !DILocation(line: 157, column: 13, scope: !91)
!190 = !DILocation(line: 157, column: 25, scope: !91)
!191 = !DILocation(line: 157, column: 28, scope: !91)
!192 = !DILocation(line: 157, column: 21, scope: !91, atomGroup: 44, atomRank: 2)
!193 = !DILocation(line: 158, column: 15, scope: !91, atomGroup: 45, atomRank: 2)
!194 = !DILocation(line: 158, column: 12, scope: !91, atomGroup: 45, atomRank: 1)
!195 = !DILocation(line: 0, scope: !90)
!196 = !DILocation(line: 159, column: 75, scope: !90, atomGroup: 47, atomRank: 2)
!197 = !DILocation(line: 160, column: 19, scope: !91)
!198 = !DILocation(line: 160, column: 24, scope: !91)
!199 = !DILocation(line: 160, column: 12, scope: !91, atomGroup: 48, atomRank: 2)
!200 = !DILocation(line: 161, column: 11, scope: !201, atomGroup: 49, atomRank: 2)
!201 = distinct !DILexicalBlock(scope: !91, file: !12, line: 161, column: 10)
!202 = !DILocation(line: 161, column: 11, scope: !201, atomGroup: 49, atomRank: 1)
!203 = !DILocation(line: 163, column: 14, scope: !204, atomGroup: 51, atomRank: 2)
!204 = distinct !DILexicalBlock(scope: !201, file: !12, line: 161, column: 16)
!205 = !DILocation(line: 164, column: 13, scope: !204, atomGroup: 52, atomRank: 2)
!206 = !DILocation(line: 165, column: 14, scope: !204)
!207 = !DILocation(line: 165, column: 26, scope: !204)
!208 = !DILocation(line: 165, column: 29, scope: !204)
!209 = !DILocation(line: 165, column: 22, scope: !204, atomGroup: 53, atomRank: 2)
!210 = !DILocation(line: 166, column: 16, scope: !204, atomGroup: 54, atomRank: 2)
!211 = !DILocation(line: 167, column: 7, scope: !204)
!212 = !DILocation(line: 0, scope: !84)
!213 = !DILocation(line: 170, column: 15, scope: !85)
!214 = !DILocation(line: 170, column: 16, scope: !85)
!215 = !DILocation(line: 0, scope: !85)
!216 = !DILocation(line: 170, column: 21, scope: !85, atomGroup: 55, atomRank: 2)
!217 = !DILocation(line: 170, column: 6, scope: !85)
!218 = !DILocation(line: 170, column: 11, scope: !85, atomGroup: 55, atomRank: 1)
!219 = !DILocation(line: 171, column: 11, scope: !220, atomGroup: 56, atomRank: 2)
!220 = distinct !DILexicalBlock(scope: !85, file: !12, line: 171, column: 9)
!221 = !DILocation(line: 171, column: 11, scope: !220, atomGroup: 56, atomRank: 1)
!222 = !DILocation(line: 171, column: 23, scope: !223, atomGroup: 57, atomRank: 2)
!223 = distinct !DILexicalBlock(scope: !220, file: !12, line: 171, column: 15)
!224 = !DILocation(line: 171, column: 21, scope: !223, atomGroup: 57, atomRank: 1)
!225 = !DILocation(line: 171, column: 37, scope: !223, atomGroup: 58, atomRank: 2)
!226 = !DILocation(line: 171, column: 35, scope: !223, atomGroup: 58, atomRank: 1)
!227 = !DILocation(line: 171, column: 51, scope: !223, atomGroup: 59, atomRank: 2)
!228 = !DILocation(line: 171, column: 44, scope: !223, atomGroup: 59, atomRank: 1)
!229 = !DILocation(line: 177, column: 11, scope: !230, atomGroup: 61, atomRank: 2)
!230 = distinct !DILexicalBlock(scope: !49, file: !12, line: 177, column: 5)
!231 = !DILocation(line: 177, column: 5, scope: !230, atomGroup: 61, atomRank: 1)
!232 = !DILocation(line: 178, column: 17, scope: !233, atomGroup: 62, atomRank: 2)
!233 = distinct !DILexicalBlock(scope: !230, file: !12, line: 177, column: 26)
!234 = !DILocation(line: 178, column: 11, scope: !233)
!235 = !DILocation(line: 178, column: 15, scope: !233, atomGroup: 63, atomRank: 1)
!236 = !DILocation(line: 178, column: 10, scope: !233, atomGroup: 62, atomRank: 1)
!237 = !DILocation(line: 178, column: 21, scope: !233, atomGroup: 64, atomRank: 1)
!238 = !DILocation(line: 181, column: 16, scope: !49)
!239 = !DILocation(line: 181, column: 21, scope: !49, atomGroup: 65, atomRank: 2)
!240 = !DILocation(line: 182, column: 65, scope: !94)
!241 = !DILocation(line: 182, column: 51, scope: !94, atomGroup: 66, atomRank: 2)
!242 = !DILocation(line: 182, column: 45, scope: !94, atomGroup: 66, atomRank: 1)
!243 = !DILocation(line: 0, scope: !94)
!244 = !DILocation(line: 184, column: 19, scope: !245, atomGroup: 71, atomRank: 3)
!245 = distinct !DILexicalBlock(scope: !246, file: !12, line: 183, column: 19)
!246 = distinct !DILexicalBlock(scope: !49, file: !12, line: 183, column: 2)
!247 = !DILocation(line: 184, column: 11, scope: !245, atomGroup: 71, atomRank: 2)
!248 = !DILocation(line: 184, column: 9, scope: !245, atomGroup: 71, atomRank: 1)
!249 = !DILocation(line: 185, column: 9, scope: !245)
!250 = !DILocation(line: 185, column: 16, scope: !245, atomGroup: 72, atomRank: 2)
!251 = !DILocation(line: 184, column: 19, scope: !245, atomGroup: 89, atomRank: 3)
!252 = !DILocation(line: 184, column: 11, scope: !245, atomGroup: 89, atomRank: 2)
!253 = !DILocation(line: 184, column: 3, scope: !245)
!254 = !DILocation(line: 184, column: 9, scope: !245, atomGroup: 89, atomRank: 1)
!255 = !DILocation(line: 185, column: 16, scope: !245, atomGroup: 90, atomRank: 2)
!256 = !DILocation(line: 187, column: 2, scope: !49)
!257 = !DILocation(line: 187, column: 8, scope: !49, atomGroup: 75, atomRank: 1)
!258 = distinct !DIAssignID()
!259 = !DILocation(line: 189, column: 2, scope: !49)
!260 = !DILocation(line: 189, column: 8, scope: !49)
!261 = !DILocation(line: 189, column: 16, scope: !49, atomGroup: 77, atomRank: 1)
!262 = !DILocation(line: 189, column: 26, scope: !49, atomGroup: 79, atomRank: 2)
!263 = !DILocation(line: 189, column: 2, scope: !49, atomGroup: 78, atomRank: 1)
!264 = distinct !{!264, !259, !265}
!265 = !DILocation(line: 189, column: 26, scope: !49)
!266 = !DILocation(line: 190, column: 6, scope: !49, atomGroup: 80, atomRank: 2)
!267 = !DILocation(line: 191, column: 7, scope: !268, atomGroup: 81, atomRank: 2)
!268 = distinct !DILexicalBlock(scope: !49, file: !12, line: 191, column: 5)
!269 = !DILocation(line: 191, column: 7, scope: !268, atomGroup: 81, atomRank: 1)
!270 = !DILocation(line: 191, column: 20, scope: !271)
!271 = distinct !DILexicalBlock(scope: !268, file: !12, line: 191, column: 11)
!272 = !DILocation(line: 191, column: 19, scope: !271, atomGroup: 82, atomRank: 2)
!273 = !DILocation(line: 191, column: 17, scope: !271, atomGroup: 82, atomRank: 1)
!274 = !DILocation(line: 191, column: 34, scope: !271)
!275 = !DILocation(line: 191, column: 33, scope: !271, atomGroup: 83, atomRank: 2)
!276 = !DILocation(line: 191, column: 31, scope: !271, atomGroup: 83, atomRank: 1)
!277 = !DILocation(line: 191, column: 47, scope: !271, atomGroup: 84, atomRank: 2)
!278 = !DILocation(line: 191, column: 40, scope: !271, atomGroup: 84, atomRank: 1)
!279 = !DILocation(line: 193, column: 1, scope: !49)
!280 = !DILocation(line: 193, column: 1, scope: !49, atomGroup: 86, atomRank: 1)
!281 = !DISubprogram(name: "Port_fabsf", scope: !282, file: !282, line: 14, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!282 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!283 = !DISubroutineType(types: !284)
!284 = !{!8, !8}
!285 = !DISubprogram(name: "__kernel_rem_pio2f", scope: !75, file: !75, line: 230, type: !286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = !DISubroutineType(types: !287)
!287 = !{!7, !52, !52, !7, !7, !7, !288}
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
