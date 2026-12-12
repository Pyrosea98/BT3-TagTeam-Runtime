; ModuleID = '/src/src/sys/rigid.c'
source_filename = "/src/src/sys/rigid.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

@__const.Rigid_Init.zero = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Vec3_ScaleNeg(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !27, !DIExpression(), !30)
    #dbg_value(ptr %1, !28, !DIExpression(), !30)
    #dbg_value(float %2, !29, !DIExpression(), !30)
  %4 = fneg float %2, !dbg !31
    #dbg_value(float %4, !29, !DIExpression(), !30)
  %5 = load float, ptr %1, align 4, !dbg !32
  %6 = fmul float %5, %4, !dbg !33
  store float %6, ptr %0, align 4, !dbg !34
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !35
  %8 = load float, ptr %7, align 4, !dbg !35
  %9 = fmul float %8, %4, !dbg !36
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !37
  store float %9, ptr %10, align 4, !dbg !38
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !39
  %12 = load float, ptr %11, align 4, !dbg !39
  %13 = fmul float %12, %4, !dbg !40
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !41
  store float %13, ptr %14, align 4, !dbg !42
  ret void, !dbg !43
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Rigid_EulerAccel(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !44 {
    #dbg_value(ptr %0, !48, !DIExpression(), !52)
    #dbg_value(ptr %1, !49, !DIExpression(), !52)
    #dbg_value(ptr %2, !50, !DIExpression(), !52)
    #dbg_value(ptr %3, !51, !DIExpression(), !52)
  %5 = load float, ptr %2, align 4, !dbg !53
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !54
  %7 = load float, ptr %6, align 4, !dbg !54
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !55
  %9 = load float, ptr %8, align 4, !dbg !55
  %10 = fsub float %7, %9, !dbg !56
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !57
  %12 = load float, ptr %11, align 4, !dbg !57
  %13 = fmul float %10, %12, !dbg !58
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !59
  %15 = load float, ptr %14, align 4, !dbg !59
  %16 = fmul float %13, %15, !dbg !60
  %17 = fadd float %5, %16, !dbg !61
  %18 = load float, ptr %3, align 4, !dbg !62
  %19 = fdiv float %17, %18, !dbg !63
  store float %19, ptr %0, align 4, !dbg !64
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !65
  %21 = load float, ptr %20, align 4, !dbg !65
  %22 = load float, ptr %8, align 4, !dbg !66
  %23 = load float, ptr %3, align 4, !dbg !67
  %24 = fsub float %22, %23, !dbg !68
  %25 = load float, ptr %14, align 4, !dbg !69
  %26 = fmul float %24, %25, !dbg !70
  %27 = load float, ptr %1, align 4, !dbg !71
  %28 = fmul float %26, %27, !dbg !72
  %29 = fadd float %21, %28, !dbg !73
  %30 = load float, ptr %6, align 4, !dbg !74
  %31 = fdiv float %29, %30, !dbg !75
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !76
  store float %31, ptr %32, align 4, !dbg !77
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !78
  %34 = load float, ptr %33, align 4, !dbg !78
  %35 = load float, ptr %3, align 4, !dbg !79
  %36 = load float, ptr %6, align 4, !dbg !80
  %37 = fsub float %35, %36, !dbg !81
  %38 = load float, ptr %1, align 4, !dbg !82
  %39 = fmul float %37, %38, !dbg !83
  %40 = load float, ptr %11, align 4, !dbg !84
  %41 = fmul float %39, %40, !dbg !85
  %42 = fadd float %34, %41, !dbg !86
  %43 = load float, ptr %8, align 4, !dbg !87
  %44 = fdiv float %42, %43, !dbg !88
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !89
  store float %44, ptr %45, align 4, !dbg !90
  ret void, !dbg !91
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Mat3_SetSkew(ptr noundef writeonly captures(none) initializes((0, 12), (16, 28), (32, 44)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !92 {
    #dbg_value(ptr %0, !106, !DIExpression(), !108)
    #dbg_value(ptr %1, !107, !DIExpression(), !108)
  store float 0.000000e+00, ptr %0, align 4, !dbg !109
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !110
  %4 = load float, ptr %3, align 4, !dbg !111
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !112
  store float %4, ptr %5, align 4, !dbg !113
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !114
  %7 = load float, ptr %6, align 4, !dbg !114
  %8 = fneg float %7, !dbg !115
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !116
  store float %8, ptr %9, align 4, !dbg !117
  %10 = load float, ptr %3, align 4, !dbg !118
  %11 = fneg float %10, !dbg !119
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !120
  store float %11, ptr %12, align 4, !dbg !121
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !122
  store float 0.000000e+00, ptr %13, align 4, !dbg !123
  %14 = load float, ptr %1, align 4, !dbg !124
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !125
  store float %14, ptr %15, align 4, !dbg !126
  %16 = load float, ptr %6, align 4, !dbg !127
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !128
  store float %16, ptr %17, align 4, !dbg !129
  %18 = load float, ptr %1, align 4, !dbg !130
  %19 = fneg float %18, !dbg !131
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !132
  store float %19, ptr %20, align 4, !dbg !133
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !134
  store float 0.000000e+00, ptr %21, align 4, !dbg !135
  ret void, !dbg !136
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Mat3_Mul(ptr noundef writeonly captures(none) initializes((0, 12), (16, 28), (32, 44)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !137 {
    #dbg_value(ptr %0, !141, !DIExpression(), !144)
    #dbg_value(ptr %1, !142, !DIExpression(), !144)
    #dbg_value(ptr %2, !143, !DIExpression(), !144)
  %4 = load float, ptr %1, align 4, !dbg !145
  %5 = load float, ptr %2, align 4, !dbg !146
  %6 = fmul float %4, %5, !dbg !147
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !148
  %8 = load float, ptr %7, align 4, !dbg !148
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !149
  %10 = load float, ptr %9, align 4, !dbg !149
  %11 = fmul float %8, %10, !dbg !150
  %12 = fadd float %6, %11, !dbg !151
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !152
  %14 = load float, ptr %13, align 4, !dbg !152
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !153
  %16 = load float, ptr %15, align 4, !dbg !153
  %17 = fmul float %14, %16, !dbg !154
  %18 = fadd float %12, %17, !dbg !155
  store float %18, ptr %0, align 4, !dbg !156
  %19 = load float, ptr %1, align 4, !dbg !157
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !158
  %21 = load float, ptr %20, align 4, !dbg !158
  %22 = fmul float %19, %21, !dbg !159
  %23 = load float, ptr %7, align 4, !dbg !160
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !161
  %25 = load float, ptr %24, align 4, !dbg !161
  %26 = fmul float %23, %25, !dbg !162
  %27 = fadd float %22, %26, !dbg !163
  %28 = load float, ptr %13, align 4, !dbg !164
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !165
  %30 = load float, ptr %29, align 4, !dbg !165
  %31 = fmul float %28, %30, !dbg !166
  %32 = fadd float %27, %31, !dbg !167
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !168
  store float %32, ptr %33, align 4, !dbg !169
  %34 = load float, ptr %1, align 4, !dbg !170
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !171
  %36 = load float, ptr %35, align 4, !dbg !171
  %37 = fmul float %34, %36, !dbg !172
  %38 = load float, ptr %7, align 4, !dbg !173
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !174
  %40 = load float, ptr %39, align 4, !dbg !174
  %41 = fmul float %38, %40, !dbg !175
  %42 = fadd float %37, %41, !dbg !176
  %43 = load float, ptr %13, align 4, !dbg !177
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !178
  %45 = load float, ptr %44, align 4, !dbg !178
  %46 = fmul float %43, %45, !dbg !179
  %47 = fadd float %42, %46, !dbg !180
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !181
  store float %47, ptr %48, align 4, !dbg !182
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !183
  %50 = load float, ptr %49, align 4, !dbg !183
  %51 = load float, ptr %2, align 4, !dbg !184
  %52 = fmul float %50, %51, !dbg !185
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !186
  %54 = load float, ptr %53, align 4, !dbg !186
  %55 = load float, ptr %9, align 4, !dbg !187
  %56 = fmul float %54, %55, !dbg !188
  %57 = fadd float %52, %56, !dbg !189
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !190
  %59 = load float, ptr %58, align 4, !dbg !190
  %60 = load float, ptr %15, align 4, !dbg !191
  %61 = fmul float %59, %60, !dbg !192
  %62 = fadd float %57, %61, !dbg !193
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !194
  store float %62, ptr %63, align 4, !dbg !195
  %64 = load float, ptr %49, align 4, !dbg !196
  %65 = load float, ptr %20, align 4, !dbg !197
  %66 = fmul float %64, %65, !dbg !198
  %67 = load float, ptr %53, align 4, !dbg !199
  %68 = load float, ptr %24, align 4, !dbg !200
  %69 = fmul float %67, %68, !dbg !201
  %70 = fadd float %66, %69, !dbg !202
  %71 = load float, ptr %58, align 4, !dbg !203
  %72 = load float, ptr %29, align 4, !dbg !204
  %73 = fmul float %71, %72, !dbg !205
  %74 = fadd float %70, %73, !dbg !206
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !207
  store float %74, ptr %75, align 4, !dbg !208
  %76 = load float, ptr %49, align 4, !dbg !209
  %77 = load float, ptr %35, align 4, !dbg !210
  %78 = fmul float %76, %77, !dbg !211
  %79 = load float, ptr %53, align 4, !dbg !212
  %80 = load float, ptr %39, align 4, !dbg !213
  %81 = fmul float %79, %80, !dbg !214
  %82 = fadd float %78, %81, !dbg !215
  %83 = load float, ptr %58, align 4, !dbg !216
  %84 = load float, ptr %44, align 4, !dbg !217
  %85 = fmul float %83, %84, !dbg !218
  %86 = fadd float %82, %85, !dbg !219
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !220
  store float %86, ptr %87, align 4, !dbg !221
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !222
  %89 = load float, ptr %88, align 4, !dbg !222
  %90 = load float, ptr %2, align 4, !dbg !223
  %91 = fmul float %89, %90, !dbg !224
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !225
  %93 = load float, ptr %92, align 4, !dbg !225
  %94 = load float, ptr %9, align 4, !dbg !226
  %95 = fmul float %93, %94, !dbg !227
  %96 = fadd float %91, %95, !dbg !228
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !229
  %98 = load float, ptr %97, align 4, !dbg !229
  %99 = load float, ptr %15, align 4, !dbg !230
  %100 = fmul float %98, %99, !dbg !231
  %101 = fadd float %96, %100, !dbg !232
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !233
  store float %101, ptr %102, align 4, !dbg !234
  %103 = load float, ptr %88, align 4, !dbg !235
  %104 = load float, ptr %20, align 4, !dbg !236
  %105 = fmul float %103, %104, !dbg !237
  %106 = load float, ptr %92, align 4, !dbg !238
  %107 = load float, ptr %24, align 4, !dbg !239
  %108 = fmul float %106, %107, !dbg !240
  %109 = fadd float %105, %108, !dbg !241
  %110 = load float, ptr %97, align 4, !dbg !242
  %111 = load float, ptr %29, align 4, !dbg !243
  %112 = fmul float %110, %111, !dbg !244
  %113 = fadd float %109, %112, !dbg !245
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !246
  store float %113, ptr %114, align 4, !dbg !247
  %115 = load float, ptr %88, align 4, !dbg !248
  %116 = load float, ptr %35, align 4, !dbg !249
  %117 = fmul float %115, %116, !dbg !250
  %118 = load float, ptr %92, align 4, !dbg !251
  %119 = load float, ptr %39, align 4, !dbg !252
  %120 = fmul float %118, %119, !dbg !253
  %121 = fadd float %117, %120, !dbg !254
  %122 = load float, ptr %97, align 4, !dbg !255
  %123 = load float, ptr %44, align 4, !dbg !256
  %124 = fmul float %122, %123, !dbg !257
  %125 = fadd float %121, %124, !dbg !258
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !259
  store float %125, ptr %126, align 4, !dbg !260
  ret void, !dbg !261
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Mat3_Add(ptr noundef writeonly captures(none) initializes((0, 12), (16, 28), (32, 44)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !262 {
    #dbg_value(ptr %0, !264, !DIExpression(), !267)
    #dbg_value(ptr %1, !265, !DIExpression(), !267)
    #dbg_value(ptr %2, !266, !DIExpression(), !267)
  %4 = load float, ptr %1, align 4, !dbg !268
  %5 = load float, ptr %2, align 4, !dbg !269
  %6 = fadd float %4, %5, !dbg !270
  store float %6, ptr %0, align 4, !dbg !271
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !272
  %8 = load float, ptr %7, align 4, !dbg !272
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !273
  %10 = load float, ptr %9, align 4, !dbg !273
  %11 = fadd float %8, %10, !dbg !274
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !275
  store float %11, ptr %12, align 4, !dbg !276
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !277
  %14 = load float, ptr %13, align 4, !dbg !277
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !278
  %16 = load float, ptr %15, align 4, !dbg !278
  %17 = fadd float %14, %16, !dbg !279
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !280
  store float %17, ptr %18, align 4, !dbg !281
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !282
  %20 = load float, ptr %19, align 4, !dbg !282
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !283
  %22 = load float, ptr %21, align 4, !dbg !283
  %23 = fadd float %20, %22, !dbg !284
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !285
  store float %23, ptr %24, align 4, !dbg !286
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !287
  %26 = load float, ptr %25, align 4, !dbg !287
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !288
  %28 = load float, ptr %27, align 4, !dbg !288
  %29 = fadd float %26, %28, !dbg !289
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !290
  store float %29, ptr %30, align 4, !dbg !291
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !292
  %32 = load float, ptr %31, align 4, !dbg !292
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !293
  %34 = load float, ptr %33, align 4, !dbg !293
  %35 = fadd float %32, %34, !dbg !294
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !295
  store float %35, ptr %36, align 4, !dbg !296
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !297
  %38 = load float, ptr %37, align 4, !dbg !297
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !298
  %40 = load float, ptr %39, align 4, !dbg !298
  %41 = fadd float %38, %40, !dbg !299
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !300
  store float %41, ptr %42, align 4, !dbg !301
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !302
  %44 = load float, ptr %43, align 4, !dbg !302
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !303
  %46 = load float, ptr %45, align 4, !dbg !303
  %47 = fadd float %44, %46, !dbg !304
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !305
  store float %47, ptr %48, align 4, !dbg !306
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !307
  %50 = load float, ptr %49, align 4, !dbg !307
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !308
  %52 = load float, ptr %51, align 4, !dbg !308
  %53 = fadd float %50, %52, !dbg !309
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !310
  store float %53, ptr %54, align 4, !dbg !311
  ret void, !dbg !312
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Mat3_MulVecCols(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !313 {
    #dbg_value(ptr %0, !317, !DIExpression(), !320)
    #dbg_value(ptr %1, !318, !DIExpression(), !320)
    #dbg_value(ptr %2, !319, !DIExpression(), !320)
  %4 = load float, ptr %1, align 4, !dbg !321
  %5 = load float, ptr %2, align 4, !dbg !322
  %6 = fmul float %4, %5, !dbg !323
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !324
  %8 = load float, ptr %7, align 4, !dbg !324
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !325
  %10 = load float, ptr %9, align 4, !dbg !325
  %11 = fmul float %8, %10, !dbg !326
  %12 = fadd float %6, %11, !dbg !327
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !328
  %14 = load float, ptr %13, align 4, !dbg !328
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !329
  %16 = load float, ptr %15, align 4, !dbg !329
  %17 = fmul float %14, %16, !dbg !330
  %18 = fadd float %12, %17, !dbg !331
  store float %18, ptr %0, align 4, !dbg !332
  %19 = load float, ptr %1, align 4, !dbg !333
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !334
  %21 = load float, ptr %20, align 4, !dbg !334
  %22 = fmul float %19, %21, !dbg !335
  %23 = load float, ptr %7, align 4, !dbg !336
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !337
  %25 = load float, ptr %24, align 4, !dbg !337
  %26 = fmul float %23, %25, !dbg !338
  %27 = fadd float %22, %26, !dbg !339
  %28 = load float, ptr %13, align 4, !dbg !340
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !341
  %30 = load float, ptr %29, align 4, !dbg !341
  %31 = fmul float %28, %30, !dbg !342
  %32 = fadd float %27, %31, !dbg !343
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !344
  store float %32, ptr %33, align 4, !dbg !345
  %34 = load float, ptr %1, align 4, !dbg !346
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !347
  %36 = load float, ptr %35, align 4, !dbg !347
  %37 = fmul float %34, %36, !dbg !348
  %38 = load float, ptr %7, align 4, !dbg !349
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !350
  %40 = load float, ptr %39, align 4, !dbg !350
  %41 = fmul float %38, %40, !dbg !351
  %42 = fadd float %37, %41, !dbg !352
  %43 = load float, ptr %13, align 4, !dbg !353
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !354
  %45 = load float, ptr %44, align 4, !dbg !354
  %46 = fmul float %43, %45, !dbg !355
  %47 = fadd float %42, %46, !dbg !356
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !357
  store float %47, ptr %48, align 4, !dbg !358
  ret void, !dbg !359
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Mat3_MulVecRows(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !360 {
    #dbg_value(ptr %0, !362, !DIExpression(), !365)
    #dbg_value(ptr %1, !363, !DIExpression(), !365)
    #dbg_value(ptr %2, !364, !DIExpression(), !365)
  %4 = load float, ptr %1, align 4, !dbg !366
  %5 = load float, ptr %2, align 4, !dbg !367
  %6 = fmul float %4, %5, !dbg !368
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !369
  %8 = load float, ptr %7, align 4, !dbg !369
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !370
  %10 = load float, ptr %9, align 4, !dbg !370
  %11 = fmul float %8, %10, !dbg !371
  %12 = fadd float %6, %11, !dbg !372
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !373
  %14 = load float, ptr %13, align 4, !dbg !373
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !374
  %16 = load float, ptr %15, align 4, !dbg !374
  %17 = fmul float %14, %16, !dbg !375
  %18 = fadd float %12, %17, !dbg !376
  store float %18, ptr %0, align 4, !dbg !377
  %19 = load float, ptr %1, align 4, !dbg !378
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !379
  %21 = load float, ptr %20, align 4, !dbg !379
  %22 = fmul float %19, %21, !dbg !380
  %23 = load float, ptr %7, align 4, !dbg !381
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !382
  %25 = load float, ptr %24, align 4, !dbg !382
  %26 = fmul float %23, %25, !dbg !383
  %27 = fadd float %22, %26, !dbg !384
  %28 = load float, ptr %13, align 4, !dbg !385
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !386
  %30 = load float, ptr %29, align 4, !dbg !386
  %31 = fmul float %28, %30, !dbg !387
  %32 = fadd float %27, %31, !dbg !388
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !389
  store float %32, ptr %33, align 4, !dbg !390
  %34 = load float, ptr %1, align 4, !dbg !391
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !392
  %36 = load float, ptr %35, align 4, !dbg !392
  %37 = fmul float %34, %36, !dbg !393
  %38 = load float, ptr %7, align 4, !dbg !394
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !395
  %40 = load float, ptr %39, align 4, !dbg !395
  %41 = fmul float %38, %40, !dbg !396
  %42 = fadd float %37, %41, !dbg !397
  %43 = load float, ptr %13, align 4, !dbg !398
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !399
  %45 = load float, ptr %44, align 4, !dbg !399
  %46 = fmul float %43, %45, !dbg !400
  %47 = fadd float %42, %46, !dbg !401
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !402
  store float %47, ptr %48, align 4, !dbg !403
  ret void, !dbg !404
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Mat3_Orthonormalize(ptr noundef captures(none) initializes((0, 12)) %0) local_unnamed_addr #1 !dbg !405 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !413
    #dbg_assign(i1 poison, !410, !DIExpression(), !413, ptr %2, !DIExpression(), !414)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !415
    #dbg_assign(i1 poison, !411, !DIExpression(), !415, ptr %3, !DIExpression(), !414)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !416
    #dbg_assign(i1 poison, !412, !DIExpression(), !416, ptr %4, !DIExpression(), !414)
    #dbg_value(ptr %0, !409, !DIExpression(), !414)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !417
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !418
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !419
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !420
  %6 = load float, ptr %5, align 4, !dbg !421
  store float %6, ptr %2, align 4, !dbg !422, !DIAssignID !423
    #dbg_assign(float %6, !410, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !423, ptr %2, !DIExpression(), !414)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !424
  %8 = load float, ptr %7, align 4, !dbg !425
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !426
  store float %8, ptr %9, align 4, !dbg !427, !DIAssignID !428
    #dbg_assign(float %8, !410, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !428, ptr %9, !DIExpression(), !414)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !429
  %11 = load float, ptr %10, align 4, !dbg !430
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !431
  store float %11, ptr %12, align 4, !dbg !432, !DIAssignID !433
    #dbg_assign(float %11, !410, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !433, ptr %12, !DIExpression(), !414)
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #8, !dbg !434
  %13 = load float, ptr %2, align 4, !dbg !435
  store float %13, ptr %5, align 4, !dbg !436
  %14 = load float, ptr %9, align 4, !dbg !437
  store float %14, ptr %7, align 4, !dbg !438
  %15 = load float, ptr %12, align 4, !dbg !439
  store float %15, ptr %10, align 4, !dbg !440
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !441
  %17 = load float, ptr %16, align 4, !dbg !442
  store float %17, ptr %3, align 4, !dbg !443, !DIAssignID !444
    #dbg_assign(float %17, !411, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !444, ptr %3, !DIExpression(), !414)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !445
  %19 = load float, ptr %18, align 4, !dbg !446
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !447
  store float %19, ptr %20, align 4, !dbg !448, !DIAssignID !449
    #dbg_assign(float %19, !411, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !449, ptr %20, !DIExpression(), !414)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !450
  %22 = load float, ptr %21, align 4, !dbg !451
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !452
  store float %22, ptr %23, align 4, !dbg !453, !DIAssignID !454
    #dbg_assign(float %22, !411, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !454, ptr %23, !DIExpression(), !414)
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %2) #8, !dbg !455
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #8, !dbg !456
  %24 = load float, ptr %4, align 4, !dbg !457
  store float %24, ptr %0, align 4, !dbg !458
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !459
  %26 = load float, ptr %25, align 4, !dbg !460
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !461
  store float %26, ptr %27, align 4, !dbg !462
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !463
  %29 = load float, ptr %28, align 4, !dbg !464
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !465
  store float %29, ptr %30, align 4, !dbg !466
  call void @Vec3_Cross(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %4) #8, !dbg !467
  %31 = load float, ptr %3, align 4, !dbg !468
  store float %31, ptr %16, align 4, !dbg !469
  %32 = load float, ptr %20, align 4, !dbg !470
  store float %32, ptr %18, align 4, !dbg !471
  %33 = load float, ptr %23, align 4, !dbg !472
  store float %33, ptr %21, align 4, !dbg !473
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !474
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !474
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !474
  ret void, !dbg !475
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !476 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !479 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Rigid_Stub266CC0() local_unnamed_addr #4 !dbg !482 {
  ret void, !dbg !485
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_AddForceAt(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !486 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !544
    #dbg_assign(i1 poison, !542, !DIExpression(), !544, ptr %4, !DIExpression(), !545)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !546
    #dbg_assign(i1 poison, !543, !DIExpression(), !546, ptr %5, !DIExpression(), !545)
    #dbg_value(ptr %0, !539, !DIExpression(), !545)
    #dbg_value(ptr %1, !540, !DIExpression(), !545)
    #dbg_value(ptr %2, !541, !DIExpression(), !545)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !547
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !548
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !549
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %6) #8, !dbg !550
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef %2) #8, !dbg !551
  %7 = load float, ptr %2, align 4, !dbg !552
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !553
  %9 = load float, ptr %8, align 8, !dbg !554
  %10 = fadd float %7, %9, !dbg !555
  store float %10, ptr %8, align 8, !dbg !556
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !557
  %12 = load float, ptr %11, align 4, !dbg !557
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !558
  %14 = load float, ptr %13, align 4, !dbg !559
  %15 = fadd float %12, %14, !dbg !560
  store float %15, ptr %13, align 4, !dbg !561
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !562
  %17 = load float, ptr %16, align 4, !dbg !562
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !563
  %19 = load float, ptr %18, align 8, !dbg !564
  %20 = fadd float %17, %19, !dbg !565
  store float %20, ptr %18, align 8, !dbg !566
  %21 = load float, ptr %4, align 4, !dbg !567
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !568
  %23 = load float, ptr %22, align 8, !dbg !569
  %24 = fadd float %21, %23, !dbg !570
  store float %24, ptr %22, align 8, !dbg !571
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !572
  %26 = load float, ptr %25, align 4, !dbg !572
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !573
  %28 = load float, ptr %27, align 4, !dbg !574
  %29 = fadd float %26, %28, !dbg !575
  store float %29, ptr %27, align 4, !dbg !576
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !577
  %31 = load float, ptr %30, align 4, !dbg !577
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !578
  %33 = load float, ptr %32, align 8, !dbg !579
  %34 = fadd float %31, %33, !dbg !580
  store float %34, ptr %32, align 8, !dbg !581
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !582
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !582
  ret void, !dbg !583
}

; Function Attrs: noimplicitfloat
declare !dbg !584 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_Integrate(ptr noundef %0, float noundef %1) local_unnamed_addr #1 !dbg !585 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !594
    #dbg_assign(i1 poison, !591, !DIExpression(), !594, ptr %3, !DIExpression(), !595)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !596
    #dbg_assign(i1 poison, !592, !DIExpression(), !596, ptr %4, !DIExpression(), !595)
    #dbg_value(ptr %0, !589, !DIExpression(), !595)
    #dbg_value(float %1, !590, !DIExpression(), !595)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !597
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !598
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !599
  %6 = load float, ptr %5, align 8, !dbg !599
  %7 = fdiv float %1, %6, !dbg !600
    #dbg_value(float %7, !593, !DIExpression(), !595)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !601
  %9 = load float, ptr %8, align 8, !dbg !602
  %10 = fmul float %9, %7, !dbg !603
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !604
  %12 = load float, ptr %11, align 8, !dbg !605
  %13 = fadd float %12, %10, !dbg !606
  store float %13, ptr %11, align 8, !dbg !607
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !608
  %15 = load float, ptr %14, align 4, !dbg !608
  %16 = fmul float %7, %15, !dbg !609
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !610
  %18 = load float, ptr %17, align 4, !dbg !611
  %19 = fadd float %18, %16, !dbg !612
  store float %19, ptr %17, align 4, !dbg !613
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !614
  %21 = load float, ptr %20, align 8, !dbg !614
  %22 = fmul float %7, %21, !dbg !615
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !616
  %24 = load float, ptr %23, align 8, !dbg !617
  %25 = fadd float %24, %22, !dbg !618
  store float %25, ptr %23, align 8, !dbg !619
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !620
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !621
  call void @Mat3_MulVecCols(ptr noundef nonnull %3, ptr noundef nonnull %26, ptr noundef nonnull %27) #9, !dbg !622
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !623
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !624
  call void @Rigid_EulerAccel(ptr noundef nonnull %4, ptr noundef nonnull %28, ptr noundef nonnull %3, ptr noundef nonnull %29) #9, !dbg !625
  %30 = load float, ptr %4, align 4, !dbg !626
  %31 = fmul float %1, %30, !dbg !627
  %32 = fmul float %31, 0x3FEFF7CEC0000000, !dbg !628
  %33 = load float, ptr %28, align 8, !dbg !629
  %34 = fadd float %33, %32, !dbg !630
  store float %34, ptr %28, align 8, !dbg !631
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !632
  %36 = load float, ptr %35, align 4, !dbg !632
  %37 = fmul float %1, %36, !dbg !633
  %38 = fmul float %37, 0x3FEFF7CEC0000000, !dbg !634
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !635
  %40 = load float, ptr %39, align 4, !dbg !636
  %41 = fadd float %40, %38, !dbg !637
  store float %41, ptr %39, align 4, !dbg !638
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !639
  %43 = load float, ptr %42, align 4, !dbg !639
  %44 = fmul float %1, %43, !dbg !640
  %45 = fmul float %44, 0x3FEFF7CEC0000000, !dbg !641
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !642
  %47 = load float, ptr %46, align 8, !dbg !643
  %48 = fadd float %47, %45, !dbg !644
  store float %48, ptr %46, align 8, !dbg !645
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !646
  tail call void @Mat3_MulVecRows(ptr noundef nonnull %49, ptr noundef nonnull %28, ptr noundef nonnull %27) #9, !dbg !647
  %50 = tail call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %8) #8, !dbg !648
  %51 = tail call float @Port_sqrtf(float noundef %50) #8, !dbg !649
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !650
  %53 = load float, ptr %52, align 8, !dbg !651
  %54 = fadd float %51, %53, !dbg !652
  store float %54, ptr %52, align 8, !dbg !653
  store float 0.000000e+00, ptr %8, align 8, !dbg !654
  store float 0.000000e+00, ptr %14, align 4, !dbg !655
  store float 0.000000e+00, ptr %20, align 8, !dbg !656
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !657
  store float 1.000000e+00, ptr %55, align 4, !dbg !658
  store float 0.000000e+00, ptr %26, align 8, !dbg !659
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !660
  store float 0.000000e+00, ptr %56, align 4, !dbg !661
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !662
  store float 0.000000e+00, ptr %57, align 8, !dbg !663
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !664
  store float 1.000000e+00, ptr %58, align 4, !dbg !665
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !666
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !666
  ret void, !dbg !667
}

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !671 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_GetMatrix(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !674 {
    #dbg_value(ptr %0, !679, !DIExpression(), !681)
    #dbg_value(ptr %1, !680, !DIExpression(), !681)
  tail call void @Mtx_StoreIdentity(ptr noundef %0) #8, !dbg !682
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !683
  %4 = load float, ptr %3, align 8, !dbg !684
  store float %4, ptr %0, align 4, !dbg !685
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !686
  %6 = load float, ptr %5, align 4, !dbg !687
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !688
  store float %6, ptr %7, align 4, !dbg !689
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !690
  %9 = load float, ptr %8, align 8, !dbg !691
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !692
  store float %9, ptr %10, align 4, !dbg !693
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !694
  %12 = load float, ptr %11, align 8, !dbg !695
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !696
  store float %12, ptr %13, align 4, !dbg !697
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !698
  %15 = load float, ptr %14, align 4, !dbg !699
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !700
  store float %15, ptr %16, align 4, !dbg !701
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !702
  %18 = load float, ptr %17, align 8, !dbg !703
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !704
  store float %18, ptr %19, align 4, !dbg !705
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !706
  %21 = load float, ptr %20, align 8, !dbg !707
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !708
  store float %21, ptr %22, align 4, !dbg !709
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !710
  %24 = load float, ptr %23, align 4, !dbg !711
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !712
  store float %24, ptr %25, align 4, !dbg !713
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !714
  %27 = load float, ptr %26, align 8, !dbg !715
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !716
  store float %27, ptr %28, align 4, !dbg !717
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !718
  %30 = load float, ptr %29, align 8, !dbg !719
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !720
  store float %30, ptr %31, align 4, !dbg !721
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !722
  %33 = load float, ptr %32, align 4, !dbg !723
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !724
  store float %33, ptr %34, align 4, !dbg !725
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !726
  %36 = load float, ptr %35, align 8, !dbg !727
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !728
  store float %36, ptr %37, align 4, !dbg !729
  ret void, !dbg !730
}

; Function Attrs: noimplicitfloat
declare !dbg !731 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_AddGravity(ptr noundef %0) local_unnamed_addr #1 !dbg !734 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !740
    #dbg_assign(i1 poison, !542, !DIExpression(), !740, ptr %2, !DIExpression(), !741)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !743
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !744
    #dbg_assign(i1 poison, !739, !DIExpression(), !744, ptr %4, !DIExpression(), !745)
    #dbg_value(ptr %0, !738, !DIExpression(), !745)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !746
  store float 0.000000e+00, ptr %4, align 4, !dbg !747, !DIAssignID !748
    #dbg_assign(float 0.000000e+00, !739, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !748, ptr %4, !DIExpression(), !745)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !749
  %6 = load float, ptr %5, align 8, !dbg !749
  %7 = fmul float %6, 0x4023999980000000, !dbg !750
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !751
  store float %7, ptr %8, align 4, !dbg !752, !DIAssignID !753
    #dbg_assign(float %7, !739, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !753, ptr %8, !DIExpression(), !745)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !754
  store float 0.000000e+00, ptr %9, align 4, !dbg !755, !DIAssignID !756
    #dbg_assign(float 0.000000e+00, !739, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !756, ptr %9, !DIExpression(), !745)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !757
    #dbg_assign(i1 poison, !543, !DIExpression(), !743, ptr %3, !DIExpression(), !741)
    #dbg_value(ptr %0, !539, !DIExpression(), !741)
    #dbg_value(ptr %10, !540, !DIExpression(), !741)
    #dbg_value(ptr %4, !541, !DIExpression(), !741)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !758
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !759
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %10, ptr noundef nonnull %10) #8, !dbg !760
  call void @Vec3_Cross(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #8, !dbg !761
  %11 = load float, ptr %4, align 4, !dbg !762
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !763
  %13 = load float, ptr %12, align 8, !dbg !764
  %14 = fadd float %11, %13, !dbg !765
  store float %14, ptr %12, align 8, !dbg !766
  %15 = load float, ptr %8, align 4, !dbg !767
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !768
  %17 = load float, ptr %16, align 4, !dbg !769
  %18 = fadd float %15, %17, !dbg !770
  store float %18, ptr %16, align 4, !dbg !771
  %19 = load float, ptr %9, align 4, !dbg !772
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !773
  %21 = load float, ptr %20, align 8, !dbg !774
  %22 = fadd float %19, %21, !dbg !775
  store float %22, ptr %20, align 8, !dbg !776
  %23 = load float, ptr %2, align 4, !dbg !777
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !778
  %25 = load float, ptr %24, align 8, !dbg !779
  %26 = fadd float %23, %25, !dbg !780
  store float %26, ptr %24, align 8, !dbg !781
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !782
  %28 = load float, ptr %27, align 4, !dbg !782
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !783
  %30 = load float, ptr %29, align 4, !dbg !784
  %31 = fadd float %28, %30, !dbg !785
  store float %31, ptr %29, align 4, !dbg !786
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !787
  %33 = load float, ptr %32, align 4, !dbg !787
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !788
  %35 = load float, ptr %34, align 8, !dbg !789
  %36 = fadd float %33, %35, !dbg !790
  store float %36, ptr %34, align 8, !dbg !791
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !792
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !792
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !793
  ret void, !dbg !794
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Rigid_Damp(ptr noundef captures(none) %0, float noundef %1) local_unnamed_addr #0 !dbg !795 {
    #dbg_value(ptr %0, !797, !DIExpression(), !799)
    #dbg_value(float %1, !798, !DIExpression(), !799)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !800
  %4 = load float, ptr %3, align 8, !dbg !801
  %5 = fmul float %1, %4, !dbg !802
  %6 = fsub float %4, %5, !dbg !803
  store float %6, ptr %3, align 8, !dbg !804
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !805
  %8 = load float, ptr %7, align 4, !dbg !805
  %9 = fmul float %1, %8, !dbg !806
  %10 = fsub float %8, %9, !dbg !807
  store float %10, ptr %7, align 4, !dbg !808
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !809
  %12 = load float, ptr %11, align 8, !dbg !809
  %13 = fmul float %1, %12, !dbg !810
  %14 = fsub float %12, %13, !dbg !811
  store float %14, ptr %11, align 8, !dbg !812
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !813
  %16 = load float, ptr %15, align 8, !dbg !814
  %17 = fmul float %1, %16, !dbg !815
  %18 = fsub float %16, %17, !dbg !816
  store float %18, ptr %15, align 8, !dbg !817
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !818
  %20 = load float, ptr %19, align 4, !dbg !818
  %21 = fmul float %1, %20, !dbg !819
  %22 = fsub float %20, %21, !dbg !820
  store float %22, ptr %19, align 4, !dbg !821
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !822
  %24 = load float, ptr %23, align 8, !dbg !822
  %25 = fmul float %1, %24, !dbg !823
  %26 = fsub float %24, %25, !dbg !824
  store float %26, ptr %23, align 8, !dbg !825
  ret void, !dbg !826
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Rigid_UpdateCenter(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !827 {
    #dbg_value(ptr %0, !829, !DIExpression(), !830)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !831
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !832
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !833
  tail call void @Mat3_MulVecRows(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !834
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !835
  %6 = load float, ptr %5, align 8, !dbg !836
  %7 = load float, ptr %2, align 8, !dbg !837
  %8 = fadd float %6, %7, !dbg !838
  store float %8, ptr %2, align 8, !dbg !839
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !840
  %10 = load float, ptr %9, align 4, !dbg !840
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !841
  %12 = load float, ptr %11, align 4, !dbg !842
  %13 = fadd float %10, %12, !dbg !843
  store float %13, ptr %11, align 4, !dbg !844
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !845
  %15 = load float, ptr %14, align 8, !dbg !845
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !846
  %17 = load float, ptr %16, align 8, !dbg !847
  %18 = fadd float %15, %17, !dbg !848
  store float %18, ptr %16, align 8, !dbg !849
  ret void, !dbg !850
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_AddContact(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #1 !dbg !851 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !873
    #dbg_assign(i1 poison, !861, !DIExpression(), !873, ptr %7, !DIExpression(), !874)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !875
    #dbg_assign(i1 poison, !862, !DIExpression(), !875, ptr %8, !DIExpression(), !874)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !876
    #dbg_assign(i1 poison, !863, !DIExpression(), !876, ptr %9, !DIExpression(), !874)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !877
    #dbg_assign(i1 poison, !864, !DIExpression(), !877, ptr %10, !DIExpression(), !874)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !878
    #dbg_assign(i1 poison, !865, !DIExpression(), !878, ptr %11, !DIExpression(), !874)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !879
    #dbg_assign(i1 poison, !866, !DIExpression(), !879, ptr %12, !DIExpression(), !874)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !880
    #dbg_assign(i1 poison, !867, !DIExpression(), !880, ptr %13, !DIExpression(), !874)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !881
    #dbg_assign(i1 poison, !868, !DIExpression(), !881, ptr %14, !DIExpression(), !874)
    #dbg_value(ptr %0, !855, !DIExpression(), !874)
    #dbg_value(ptr %1, !856, !DIExpression(), !874)
    #dbg_value(ptr %2, !857, !DIExpression(), !874)
    #dbg_value(float %3, !858, !DIExpression(), !874)
    #dbg_value(float %4, !859, !DIExpression(), !874)
    #dbg_value(float %5, !860, !DIExpression(), !874)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !882
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #7, !dbg !883
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #7, !dbg !884
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #7, !dbg !885
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #7, !dbg !886
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #7, !dbg !887
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #7, !dbg !888
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #7, !dbg !889
  %15 = fsub float 1.000000e+00, %3, !dbg !890
  %16 = fmul float %15, 0x4033999980000000, !dbg !891
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !892
  %18 = load float, ptr %17, align 8, !dbg !892
  %19 = fmul float %16, %18, !dbg !893
    #dbg_value(float %19, !869, !DIExpression(), !874)
  %20 = fmul float %18, 0x40625FFFE0000000, !dbg !894
    #dbg_value(float %20, !870, !DIExpression(), !874)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !895
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %1, ptr noundef nonnull %21) #8, !dbg !896
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !897
  call void @Vec3_Cross(ptr noundef nonnull %8, ptr noundef nonnull %22, ptr noundef nonnull %7) #8, !dbg !898
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !899
  %24 = load float, ptr %23, align 8, !dbg !900
  %25 = load float, ptr %8, align 4, !dbg !901
  %26 = fadd float %24, %25, !dbg !902
  store float %26, ptr %8, align 4, !dbg !903, !DIAssignID !904
    #dbg_assign(float %26, !862, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !904, ptr %8, !DIExpression(), !874)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !905
  %28 = load float, ptr %27, align 4, !dbg !905
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !906
  %30 = load float, ptr %29, align 4, !dbg !907
  %31 = fadd float %28, %30, !dbg !908
  store float %31, ptr %29, align 4, !dbg !909, !DIAssignID !910
    #dbg_assign(float %31, !862, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !910, ptr %29, !DIExpression(), !874)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !911
  %33 = load float, ptr %32, align 8, !dbg !911
  %34 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !912
  %35 = load float, ptr %34, align 4, !dbg !913
  %36 = fadd float %33, %35, !dbg !914
  store float %36, ptr %34, align 4, !dbg !915, !DIAssignID !916
    #dbg_assign(float %36, !862, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !916, ptr %34, !DIExpression(), !874)
  %37 = fmul float %5, %20, !dbg !917
  %38 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef %2) #8, !dbg !918
  %39 = fmul float %19, %38, !dbg !919
  %40 = fsub float %37, %39, !dbg !920
    #dbg_value(float %40, !871, !DIExpression(), !874)
  %41 = fcmp olt float %40, 0.000000e+00, !dbg !921
  br i1 %41, label %128, label %42, !dbg !923

42:                                               ; preds = %6
  %43 = load float, ptr %2, align 4, !dbg !924
  %44 = fmul float %40, %43, !dbg !925
  store float %44, ptr %9, align 4, !dbg !926, !DIAssignID !927
    #dbg_assign(float %44, !863, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !927, ptr %9, !DIExpression(), !874)
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !928
  %46 = load float, ptr %45, align 4, !dbg !928
  %47 = fmul float %40, %46, !dbg !929
  %48 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !930
  store float %47, ptr %48, align 4, !dbg !931, !DIAssignID !932
    #dbg_assign(float %47, !863, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !932, ptr %48, !DIExpression(), !874)
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !933
  %50 = load float, ptr %49, align 4, !dbg !933
  %51 = fmul float %40, %50, !dbg !934
  %52 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !935
  store float %51, ptr %52, align 4, !dbg !936, !DIAssignID !937
    #dbg_assign(float %51, !863, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !937, ptr %52, !DIExpression(), !874)
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %1, ptr noundef nonnull %21) #8, !dbg !938
  call void @Vec3_Cross(ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef nonnull %9) #8, !dbg !939
  %53 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %10) #8, !dbg !940
  %54 = load float, ptr %9, align 4, !dbg !941
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !942
  %56 = load float, ptr %55, align 8, !dbg !943
  %57 = fadd float %54, %56, !dbg !944
  store float %57, ptr %55, align 8, !dbg !945
  %58 = load float, ptr %48, align 4, !dbg !946
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !947
  %60 = load float, ptr %59, align 4, !dbg !948
  %61 = fadd float %58, %60, !dbg !949
  store float %61, ptr %59, align 4, !dbg !950
  %62 = load float, ptr %52, align 4, !dbg !951
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !952
  %64 = load float, ptr %63, align 8, !dbg !953
  %65 = fadd float %62, %64, !dbg !954
  store float %65, ptr %63, align 8, !dbg !955
  %66 = load float, ptr %10, align 4, !dbg !956
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !957
  %68 = load float, ptr %67, align 8, !dbg !958
  %69 = fadd float %66, %68, !dbg !959
  store float %69, ptr %67, align 8, !dbg !960
  %70 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !961
  %71 = load float, ptr %70, align 4, !dbg !961
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !962
  %73 = load float, ptr %72, align 4, !dbg !963
  %74 = fadd float %71, %73, !dbg !964
  store float %74, ptr %72, align 4, !dbg !965
  %75 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !966
  %76 = load float, ptr %75, align 4, !dbg !966
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !967
  %78 = load float, ptr %77, align 8, !dbg !968
  %79 = fadd float %76, %78, !dbg !969
  store float %79, ptr %77, align 8, !dbg !970
  %80 = fcmp ogt float %4, 0.000000e+00, !dbg !971
  br i1 %80, label %81, label %128, !dbg !973

81:                                               ; preds = %42
  %82 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %2) #8, !dbg !974
    #dbg_value(float %82, !872, !DIExpression(), !874)
  %83 = load float, ptr %8, align 4, !dbg !976
  %84 = load float, ptr %2, align 4, !dbg !977
  %85 = fmul float %82, %84, !dbg !978
  %86 = fsub float %83, %85, !dbg !979
  store float %86, ptr %13, align 4, !dbg !980, !DIAssignID !981
    #dbg_assign(float %86, !867, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !981, ptr %13, !DIExpression(), !874)
  %87 = load float, ptr %29, align 4, !dbg !982
  %88 = load float, ptr %45, align 4, !dbg !983
  %89 = fmul float %82, %88, !dbg !984
  %90 = fsub float %87, %89, !dbg !985
  %91 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !986
  store float %90, ptr %91, align 4, !dbg !987, !DIAssignID !988
    #dbg_assign(float %90, !867, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !988, ptr %91, !DIExpression(), !874)
  %92 = load float, ptr %34, align 4, !dbg !989
  %93 = load float, ptr %49, align 4, !dbg !990
  %94 = fmul float %82, %93, !dbg !991
  %95 = fsub float %92, %94, !dbg !992
  %96 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !993
  store float %95, ptr %96, align 4, !dbg !994, !DIAssignID !995
    #dbg_assign(float %95, !867, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !995, ptr %96, !DIExpression(), !874)
  call void @Vec3_Normalize(ptr noundef nonnull %13, ptr noundef nonnull %13) #8, !dbg !996
    #dbg_value(ptr %14, !27, !DIExpression(), !997)
    #dbg_value(ptr %13, !28, !DIExpression(), !997)
    #dbg_value(float poison, !29, !DIExpression(), !997)
  %97 = fmul float %40, 0xBFECCCCCC0000000, !dbg !999
    #dbg_value(float %97, !29, !DIExpression(), !997)
  %98 = load float, ptr %13, align 4, !dbg !1000
  %99 = fmul float %97, %98, !dbg !1001
  store float %99, ptr %14, align 4, !dbg !1002, !DIAssignID !1003
    #dbg_assign(float %99, !868, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1003, ptr %14, !DIExpression(), !874)
  %100 = load float, ptr %91, align 4, !dbg !1004
  %101 = fmul float %97, %100, !dbg !1005
  %102 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !1006
  store float %101, ptr %102, align 4, !dbg !1007, !DIAssignID !1008
    #dbg_assign(float %101, !868, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1008, ptr %102, !DIExpression(), !874)
  %103 = load float, ptr %96, align 4, !dbg !1009
  %104 = fmul float %97, %103, !dbg !1010
  %105 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !1011
  store float %104, ptr %105, align 4, !dbg !1012, !DIAssignID !1013
    #dbg_assign(float %104, !868, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1013, ptr %105, !DIExpression(), !874)
  call void @Vec3_Cross(ptr noundef nonnull %12, ptr noundef nonnull %11, ptr noundef nonnull %14) #8, !dbg !1014
  %106 = call float @Vec3_Dot(ptr noundef nonnull %12, ptr noundef nonnull %12) #8, !dbg !1015
  %107 = call float @Mathf_Sqrt(float noundef %106) #8, !dbg !1016
  %108 = load float, ptr %14, align 4, !dbg !1017
  %109 = load float, ptr %55, align 8, !dbg !1018
  %110 = fadd float %108, %109, !dbg !1019
  store float %110, ptr %55, align 8, !dbg !1020
  %111 = load float, ptr %102, align 4, !dbg !1021
  %112 = load float, ptr %59, align 4, !dbg !1022
  %113 = fadd float %111, %112, !dbg !1023
  store float %113, ptr %59, align 4, !dbg !1024
  %114 = load float, ptr %105, align 4, !dbg !1025
  %115 = load float, ptr %63, align 8, !dbg !1026
  %116 = fadd float %114, %115, !dbg !1027
  store float %116, ptr %63, align 8, !dbg !1028
  %117 = load float, ptr %12, align 4, !dbg !1029
  %118 = load float, ptr %67, align 8, !dbg !1030
  %119 = fadd float %117, %118, !dbg !1031
  store float %119, ptr %67, align 8, !dbg !1032
  %120 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1033
  %121 = load float, ptr %120, align 4, !dbg !1033
  %122 = load float, ptr %72, align 4, !dbg !1034
  %123 = fadd float %121, %122, !dbg !1035
  store float %123, ptr %72, align 4, !dbg !1036
  %124 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1037
  %125 = load float, ptr %124, align 4, !dbg !1037
  %126 = load float, ptr %77, align 8, !dbg !1038
  %127 = fadd float %125, %126, !dbg !1039
  store float %127, ptr %77, align 8, !dbg !1040
  br label %128, !dbg !1041

128:                                              ; preds = %42, %81, %6
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #7, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !1042
  ret void, !dbg !1043
}

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local float @Mathf_Sqrt(float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Rigid_Stub267390() local_unnamed_addr #4 !dbg !1047 {
  ret void, !dbg !1048
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_Step(ptr noundef %0, float noundef %1) local_unnamed_addr #1 !dbg !1049 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1058
    #dbg_assign(i1 poison, !410, !DIExpression(), !1058, ptr %3, !DIExpression(), !1059)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1061
    #dbg_assign(i1 poison, !411, !DIExpression(), !1061, ptr %4, !DIExpression(), !1059)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1062
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1063
    #dbg_assign(i1 poison, !1053, !DIExpression(), !1063, ptr %6, !DIExpression(), !1064)
    #dbg_value(ptr poison, !107, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1065)
    #dbg_value(ptr poison, !107, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1065)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !1067
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1067, ptr %7, !DIExpression(), !1064)
  %8 = alloca %struct.Mtx44, align 4, !DIAssignID !1068
    #dbg_assign(i1 poison, !1056, !DIExpression(), !1068, ptr %8, !DIExpression(), !1064)
  %9 = alloca %struct.Mtx44, align 4, !DIAssignID !1069
    #dbg_assign(i1 poison, !1057, !DIExpression(), !1069, ptr %9, !DIExpression(), !1064)
    #dbg_value(ptr %0, !1051, !DIExpression(), !1064)
    #dbg_value(float %1, !1052, !DIExpression(), !1064)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !1070
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !1071
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #7, !dbg !1072
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #7, !dbg !1073
  tail call void @Rigid_Integrate(ptr noundef %0, float noundef %1) #9, !dbg !1074
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1075
  %11 = load float, ptr %10, align 8, !dbg !1076
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1077
  %13 = load float, ptr %12, align 8, !dbg !1078
  %14 = fmul float %1, %13, !dbg !1079
  %15 = fadd float %11, %14, !dbg !1080
  store float %15, ptr %6, align 4, !dbg !1081, !DIAssignID !1082
    #dbg_assign(float %15, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1082, ptr %6, !DIExpression(), !1064)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1083
  %17 = load float, ptr %16, align 4, !dbg !1083
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1084
  %19 = load float, ptr %18, align 4, !dbg !1084
  %20 = fmul float %1, %19, !dbg !1085
  %21 = fadd float %17, %20, !dbg !1086
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1087
  store float %21, ptr %22, align 4, !dbg !1088, !DIAssignID !1089
    #dbg_assign(float %21, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1089, ptr %22, !DIExpression(), !1064)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1090
  %24 = load float, ptr %23, align 8, !dbg !1090
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1091
  %26 = load float, ptr %25, align 8, !dbg !1091
  %27 = fmul float %1, %26, !dbg !1092
  %28 = fadd float %24, %27, !dbg !1093
  %29 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1094
  store float %28, ptr %29, align 4, !dbg !1095, !DIAssignID !1096
    #dbg_assign(float %28, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1096, ptr %29, !DIExpression(), !1064)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1097
  %31 = load float, ptr %30, align 8, !dbg !1098
  %32 = fmul float %1, %31, !dbg !1099
    #dbg_value(float %32, !1054, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1064)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1100
  %34 = load float, ptr %33, align 4, !dbg !1100
  %35 = fmul float %1, %34, !dbg !1101
    #dbg_value(float %35, !1054, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1064)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1102
  %37 = load float, ptr %36, align 8, !dbg !1102
  %38 = fmul float %1, %37, !dbg !1103
    #dbg_value(float %38, !1054, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1064)
    #dbg_value(ptr %8, !106, !DIExpression(), !1065)
    #dbg_value(ptr undef, !107, !DIExpression(), !1065)
  store float 0.000000e+00, ptr %8, align 4, !dbg !1104, !DIAssignID !1105
    #dbg_assign(float 0.000000e+00, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1105, ptr %8, !DIExpression(), !1064)
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1106
  store float %38, ptr %39, align 4, !dbg !1107, !DIAssignID !1108
    #dbg_assign(float %38, !1056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1108, ptr %39, !DIExpression(), !1064)
  %40 = fneg float %35, !dbg !1109
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1110
  store float %40, ptr %41, align 4, !dbg !1111, !DIAssignID !1112
    #dbg_assign(float %40, !1056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1112, ptr %41, !DIExpression(), !1064)
  %42 = fneg float %38, !dbg !1113
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !1114
  store float %42, ptr %43, align 4, !dbg !1115, !DIAssignID !1116
    #dbg_assign(float %42, !1056, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1116, ptr %43, !DIExpression(), !1064)
  %44 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !1117
  store float 0.000000e+00, ptr %44, align 4, !dbg !1118, !DIAssignID !1119
    #dbg_assign(float 0.000000e+00, !1056, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1119, ptr %44, !DIExpression(), !1064)
  %45 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !1120
  store float %32, ptr %45, align 4, !dbg !1121, !DIAssignID !1122
    #dbg_assign(float %32, !1056, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1122, ptr %45, !DIExpression(), !1064)
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !1123
  store float %35, ptr %46, align 4, !dbg !1124, !DIAssignID !1125
    #dbg_assign(float %35, !1056, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1125, ptr %46, !DIExpression(), !1064)
  %47 = fneg float %32, !dbg !1126
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !1127
  store float %47, ptr %48, align 4, !dbg !1128, !DIAssignID !1129
    #dbg_assign(float %47, !1056, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1129, ptr %48, !DIExpression(), !1064)
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !1130
  store float 0.000000e+00, ptr %49, align 4, !dbg !1131, !DIAssignID !1132
    #dbg_assign(float 0.000000e+00, !1056, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1132, ptr %49, !DIExpression(), !1064)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1133
  call void @Mat3_Mul(ptr noundef nonnull %9, ptr noundef nonnull %50, ptr noundef nonnull %8) #9, !dbg !1134
    #dbg_value(ptr %7, !264, !DIExpression(), !1135)
    #dbg_value(ptr %50, !265, !DIExpression(), !1135)
    #dbg_value(ptr %9, !266, !DIExpression(), !1135)
    #dbg_assign(float poison, !1055, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1137, ptr %7, !DIExpression(), !1064)
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1138
    #dbg_assign(float poison, !1055, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1139, ptr %51, !DIExpression(), !1064)
  %52 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1140
    #dbg_assign(float poison, !1055, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1141, ptr %52, !DIExpression(), !1064)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1142
  %54 = load float, ptr %53, align 8, !dbg !1142
  %55 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1143
  %56 = load float, ptr %55, align 4, !dbg !1143
  %57 = fadd float %54, %56, !dbg !1144
  %58 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1145
    #dbg_assign(float %57, !1055, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1146, ptr %58, !DIExpression(), !1064)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !1147
  %60 = load float, ptr %59, align 4, !dbg !1147
  %61 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1148
  %62 = load float, ptr %61, align 4, !dbg !1148
  %63 = fadd float %60, %62, !dbg !1149
  %64 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !1150
    #dbg_assign(float %63, !1055, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1151, ptr %64, !DIExpression(), !1064)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !1152
  %66 = load float, ptr %65, align 8, !dbg !1152
  %67 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !1153
  %68 = load float, ptr %67, align 4, !dbg !1153
  %69 = fadd float %66, %68, !dbg !1154
  %70 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !1155
    #dbg_assign(float %69, !1055, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1156, ptr %70, !DIExpression(), !1064)
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1157
  %72 = load float, ptr %71, align 8, !dbg !1157
  %73 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1158
  %74 = load float, ptr %73, align 4, !dbg !1158
  %75 = fadd float %72, %74, !dbg !1159
  %76 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !1160
    #dbg_assign(float %75, !1055, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1161, ptr %76, !DIExpression(), !1064)
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1162
  %78 = load float, ptr %77, align 4, !dbg !1162
  %79 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !1163
  %80 = load float, ptr %79, align 4, !dbg !1163
  %81 = fadd float %78, %80, !dbg !1164
  %82 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !1165
    #dbg_assign(float %81, !1055, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1166, ptr %82, !DIExpression(), !1064)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1167
  %84 = load float, ptr %83, align 8, !dbg !1167
  %85 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !1168
  %86 = load float, ptr %85, align 4, !dbg !1168
  %87 = fadd float %84, %86, !dbg !1169
  %88 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !1170
    #dbg_assign(float %87, !1055, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1171, ptr %88, !DIExpression(), !1064)
    #dbg_assign(i1 poison, !412, !DIExpression(), !1062, ptr %5, !DIExpression(), !1059)
    #dbg_value(ptr %7, !409, !DIExpression(), !1059)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1172
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1173
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !1174
  store float %75, ptr %3, align 4, !dbg !1175, !DIAssignID !1176
    #dbg_assign(float %75, !410, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1176, ptr %3, !DIExpression(), !1059)
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1177
  store float %81, ptr %89, align 4, !dbg !1178, !DIAssignID !1179
    #dbg_assign(float %81, !410, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1179, ptr %89, !DIExpression(), !1059)
  %90 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1180
  store float %87, ptr %90, align 4, !dbg !1181, !DIAssignID !1182
    #dbg_assign(float %87, !410, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1182, ptr %90, !DIExpression(), !1059)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #8, !dbg !1183
  %91 = load float, ptr %3, align 4, !dbg !1184
  store float %91, ptr %76, align 4, !dbg !1185, !DIAssignID !1186
    #dbg_assign(float %91, !1055, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1186, ptr %76, !DIExpression(), !1064)
  %92 = load float, ptr %89, align 4, !dbg !1187
  store float %92, ptr %82, align 4, !dbg !1188, !DIAssignID !1189
    #dbg_assign(float %92, !1055, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1189, ptr %82, !DIExpression(), !1064)
  %93 = load float, ptr %90, align 4, !dbg !1190
  store float %93, ptr %88, align 4, !dbg !1191, !DIAssignID !1192
    #dbg_assign(float %93, !1055, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1192, ptr %88, !DIExpression(), !1064)
  store float %57, ptr %4, align 4, !dbg !1193, !DIAssignID !1194
    #dbg_assign(float %57, !411, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1194, ptr %4, !DIExpression(), !1059)
  %94 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1195
  store float %63, ptr %94, align 4, !dbg !1196, !DIAssignID !1197
    #dbg_assign(float %63, !411, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1197, ptr %94, !DIExpression(), !1059)
  %95 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1198
  store float %69, ptr %95, align 4, !dbg !1199, !DIAssignID !1200
    #dbg_assign(float %69, !411, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1200, ptr %95, !DIExpression(), !1059)
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #8, !dbg !1201
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #8, !dbg !1202
  %96 = load float, ptr %5, align 4, !dbg !1203
  store float %96, ptr %7, align 4, !dbg !1204, !DIAssignID !1205
    #dbg_assign(float %96, !1055, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1205, ptr %7, !DIExpression(), !1064)
  %97 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1206
  %98 = load float, ptr %97, align 4, !dbg !1207
  store float %98, ptr %51, align 4, !dbg !1208, !DIAssignID !1209
    #dbg_assign(float %98, !1055, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1209, ptr %51, !DIExpression(), !1064)
  %99 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1210
  %100 = load float, ptr %99, align 4, !dbg !1211
  store float %100, ptr %52, align 4, !dbg !1212, !DIAssignID !1213
    #dbg_assign(float %100, !1055, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1213, ptr %52, !DIExpression(), !1064)
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %5) #8, !dbg !1214
  %101 = load float, ptr %4, align 4, !dbg !1215
  store float %101, ptr %58, align 4, !dbg !1216, !DIAssignID !1217
    #dbg_assign(float %101, !1055, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1217, ptr %58, !DIExpression(), !1064)
  %102 = load float, ptr %94, align 4, !dbg !1218
  store float %102, ptr %64, align 4, !dbg !1219, !DIAssignID !1220
    #dbg_assign(float %102, !1055, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1220, ptr %64, !DIExpression(), !1064)
  %103 = load float, ptr %95, align 4, !dbg !1221
  store float %103, ptr %70, align 4, !dbg !1222, !DIAssignID !1223
    #dbg_assign(float %103, !1055, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1223, ptr %70, !DIExpression(), !1064)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1224
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1224
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1224
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %6) #8, !dbg !1225
  call void @Mtx_Copy(ptr noundef nonnull %50, ptr noundef nonnull %7) #8, !dbg !1226
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #7, !dbg !1227
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #7, !dbg !1227
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !1227
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !1227
  ret void, !dbg !1228
}

; Function Attrs: noimplicitfloat
declare !dbg !1229 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1230 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_SetTransform(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1233 {
    #dbg_value(ptr %0, !1237, !DIExpression(), !1240)
    #dbg_value(ptr %1, !1238, !DIExpression(), !1240)
    #dbg_value(ptr %2, !1239, !DIExpression(), !1240)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1241
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #8, !dbg !1242
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1243
  tail call void @Mtx_Copy(ptr noundef nonnull %5, ptr noundef %2) #8, !dbg !1244
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1245
  tail call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #8, !dbg !1246
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1247
  tail call void @Mtx_Copy(ptr noundef nonnull %7, ptr noundef nonnull %5) #8, !dbg !1248
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1249
  store float 0.000000e+00, ptr %8, align 8, !dbg !1250
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1251
  store float 0.000000e+00, ptr %9, align 4, !dbg !1252
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1253
  store float 0.000000e+00, ptr %10, align 8, !dbg !1254
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !1255
  store float 1.000000e+00, ptr %11, align 4, !dbg !1256
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1257
  store float 0.000000e+00, ptr %12, align 8, !dbg !1258
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1259
  store float 0.000000e+00, ptr %13, align 4, !dbg !1260
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1261
  store float 0.000000e+00, ptr %14, align 8, !dbg !1262
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1263
  store float 1.000000e+00, ptr %15, align 4, !dbg !1264
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1265
  store float 0.000000e+00, ptr %16, align 8, !dbg !1266
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1267
  store float 0.000000e+00, ptr %17, align 4, !dbg !1268
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1269
  store float 0.000000e+00, ptr %18, align 8, !dbg !1270
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1271
  store float 1.000000e+00, ptr %19, align 4, !dbg !1272
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1273
  store float 0.000000e+00, ptr %20, align 8, !dbg !1274
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1275
  store float 0.000000e+00, ptr %21, align 4, !dbg !1276
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1277
  store float 0.000000e+00, ptr %22, align 8, !dbg !1278
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !1279
  store float 1.000000e+00, ptr %23, align 4, !dbg !1280
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1281
  store float 0.000000e+00, ptr %24, align 8, !dbg !1282
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1283
  store float 0.000000e+00, ptr %25, align 4, !dbg !1284
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1285
  store float 0.000000e+00, ptr %26, align 8, !dbg !1286
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1287
  store float 1.000000e+00, ptr %27, align 4, !dbg !1288
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1289
  store float 0.000000e+00, ptr %28, align 8, !dbg !1290
  ret void, !dbg !1291
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_SetTransform2(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1292 {
    #dbg_value(ptr %0, !1294, !DIExpression(), !1297)
    #dbg_value(ptr %1, !1295, !DIExpression(), !1297)
    #dbg_value(ptr %2, !1296, !DIExpression(), !1297)
    #dbg_value(ptr %0, !1237, !DIExpression(), !1298)
    #dbg_value(ptr %1, !1238, !DIExpression(), !1298)
    #dbg_value(ptr %2, !1239, !DIExpression(), !1298)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1300
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #8, !dbg !1301
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1302
  tail call void @Mtx_Copy(ptr noundef nonnull %5, ptr noundef %2) #8, !dbg !1303
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1304
  tail call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #8, !dbg !1305
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1306
  tail call void @Mtx_Copy(ptr noundef nonnull %7, ptr noundef nonnull %5) #8, !dbg !1307
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1308
  store float 0.000000e+00, ptr %8, align 8, !dbg !1309
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1310
  store float 0.000000e+00, ptr %9, align 4, !dbg !1311
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1312
  store float 0.000000e+00, ptr %10, align 8, !dbg !1313
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !1314
  store float 1.000000e+00, ptr %11, align 4, !dbg !1315
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1316
  store float 0.000000e+00, ptr %12, align 8, !dbg !1317
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1318
  store float 0.000000e+00, ptr %13, align 4, !dbg !1319
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1320
  store float 0.000000e+00, ptr %14, align 8, !dbg !1321
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1322
  store float 1.000000e+00, ptr %15, align 4, !dbg !1323
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1324
  store float 0.000000e+00, ptr %16, align 8, !dbg !1325
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1326
  store float 0.000000e+00, ptr %17, align 4, !dbg !1327
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1328
  store float 0.000000e+00, ptr %18, align 8, !dbg !1329
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1330
  store float 1.000000e+00, ptr %19, align 4, !dbg !1331
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1332
  store float 0.000000e+00, ptr %20, align 8, !dbg !1333
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1334
  store float 0.000000e+00, ptr %21, align 4, !dbg !1335
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1336
  store float 0.000000e+00, ptr %22, align 8, !dbg !1337
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !1338
  store float 1.000000e+00, ptr %23, align 4, !dbg !1339
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1340
  store float 0.000000e+00, ptr %24, align 8, !dbg !1341
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1342
  store float 0.000000e+00, ptr %25, align 4, !dbg !1343
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1344
  store float 0.000000e+00, ptr %26, align 8, !dbg !1345
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1346
  store float 1.000000e+00, ptr %27, align 4, !dbg !1347
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1348
  store float 0.000000e+00, ptr %28, align 8, !dbg !1349
  ret void, !dbg !1350
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_BeginFrame(ptr noundef initializes((4, 8)) %0) local_unnamed_addr #1 !dbg !1351 {
    #dbg_value(ptr %0, !1353, !DIExpression(), !1354)
  %2 = load i32, ptr %0, align 8, !dbg !1355
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1356
  store i32 %2, ptr %3, align 4, !dbg !1357
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1358
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1359
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #8, !dbg !1360
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1361
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1362
  tail call void @Mtx_Copy(ptr noundef nonnull %6, ptr noundef nonnull %7) #8, !dbg !1363
  %8 = load i32, ptr %0, align 8, !dbg !1364
  %9 = and i32 %8, 255, !dbg !1365
  store i32 %9, ptr %0, align 8, !dbg !1366
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !1367
  store i64 0, ptr %10, align 8, !dbg !1368
  ret void, !dbg !1369
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_SetVelocity(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1370 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1378
    #dbg_assign(i1 poison, !1375, !DIExpression(), !1378, ptr %4, !DIExpression(), !1379)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1380
    #dbg_assign(i1 poison, !1376, !DIExpression(), !1380, ptr %5, !DIExpression(), !1379)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1381
    #dbg_assign(i1 poison, !1377, !DIExpression(), !1381, ptr %6, !DIExpression(), !1379)
    #dbg_value(ptr %0, !1372, !DIExpression(), !1379)
    #dbg_value(ptr %1, !1373, !DIExpression(), !1379)
    #dbg_value(ptr %2, !1374, !DIExpression(), !1379)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1382
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !1383
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !1384
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #8, !dbg !1385
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1386
  call void @Mat3_MulVecRows(ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !1387
  call void @Mat3_MulVecCols(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %7) #9, !dbg !1388
  %8 = load float, ptr %5, align 4, !dbg !1389
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1390
  %10 = load float, ptr %9, align 8, !dbg !1391
  %11 = fsub float %10, %8, !dbg !1392
  store float %11, ptr %9, align 8, !dbg !1393
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1394
  %13 = load float, ptr %12, align 4, !dbg !1394
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1395
  %15 = load float, ptr %14, align 4, !dbg !1396
  %16 = fsub float %15, %13, !dbg !1397
  store float %16, ptr %14, align 4, !dbg !1398
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1399
  %18 = load float, ptr %17, align 4, !dbg !1399
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1400
  %20 = load float, ptr %19, align 8, !dbg !1401
  %21 = fsub float %20, %18, !dbg !1402
  store float %21, ptr %19, align 8, !dbg !1403
  store float 0.000000e+00, ptr %6, align 4, !dbg !1404, !DIAssignID !1405
    #dbg_assign(float 0.000000e+00, !1377, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1405, ptr %6, !DIExpression(), !1379)
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1406
  store float 0.000000e+00, ptr %22, align 4, !dbg !1407, !DIAssignID !1408
    #dbg_assign(float 0.000000e+00, !1377, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1408, ptr %22, !DIExpression(), !1379)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1409
  %24 = load float, ptr %23, align 4, !dbg !1410
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1411
  store float %24, ptr %25, align 4, !dbg !1412, !DIAssignID !1413
    #dbg_assign(float %24, !1377, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1413, ptr %25, !DIExpression(), !1379)
  call void @Mat3_MulVecCols(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !1414
  %26 = load float, ptr %5, align 4, !dbg !1415
  %27 = fadd float %11, %26, !dbg !1416
  store float %27, ptr %9, align 8, !dbg !1417
  %28 = load float, ptr %12, align 4, !dbg !1418
  %29 = fadd float %16, %28, !dbg !1419
  store float %29, ptr %14, align 4, !dbg !1420
  %30 = load float, ptr %17, align 4, !dbg !1421
  %31 = fadd float %21, %30, !dbg !1422
  store float %31, ptr %19, align 8, !dbg !1423
  %32 = load float, ptr %1, align 4, !dbg !1424
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1425
  store float %32, ptr %33, align 8, !dbg !1426
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1427
  %35 = load float, ptr %34, align 4, !dbg !1428
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1429
  store float %35, ptr %36, align 4, !dbg !1430
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1431
  %38 = load float, ptr %37, align 4, !dbg !1432
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1433
  store float %38, ptr %39, align 8, !dbg !1434
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !1435
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1435
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1435
  ret void, !dbg !1436
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Rigid_CheckRest(ptr noundef %0) local_unnamed_addr #1 !dbg !1437 {
    #dbg_value(ptr %0, !1441, !DIExpression(), !1444)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1445
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1446
  %4 = tail call float @Vec3_Dist(ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !1447
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1448
  store float %4, ptr %5, align 8, !dbg !1449
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1450
  %7 = load float, ptr %6, align 8, !dbg !1451
  %8 = fcmp olt float %7, 0.000000e+00, !dbg !1452
  %9 = fneg float %7, !dbg !1453
  %10 = select i1 %8, float %9, float %7, !dbg !1453
    #dbg_value(float %10, !1442, !DIExpression(), !1444)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1454
  %12 = load float, ptr %11, align 4, !dbg !1454
  %13 = fcmp olt float %12, 0.000000e+00, !dbg !1455
  %14 = fneg float %12, !dbg !1456
  %15 = select i1 %13, float %14, float %12, !dbg !1456
  %16 = fadd float %10, %15, !dbg !1457
    #dbg_value(float %16, !1442, !DIExpression(), !1444)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1458
  %18 = load float, ptr %17, align 8, !dbg !1458
  %19 = fcmp olt float %18, 0.000000e+00, !dbg !1459
  %20 = fneg float %18, !dbg !1460
  %21 = select i1 %19, float %20, float %18, !dbg !1460
  %22 = fadd float %16, %21, !dbg !1461
    #dbg_value(float %22, !1442, !DIExpression(), !1444)
  %23 = tail call float @llvm.fabs.f32(float %7), !dbg !1462
  %24 = fcmp olt float %23, 0x3FB9999980000000, !dbg !1464
  br i1 %24, label %25, label %27, !dbg !1465

25:                                               ; preds = %1
  %26 = fmul float %7, 0x3FC9999980000000, !dbg !1466
  store float %26, ptr %6, align 8, !dbg !1468
  br label %27, !dbg !1469

27:                                               ; preds = %25, %1
  %28 = phi float [ %26, %25 ], [ %7, %1 ]
  %29 = tail call float @llvm.fabs.f32(float %12), !dbg !1470
  %30 = fcmp olt float %29, 0x3FB9999980000000, !dbg !1472
  br i1 %30, label %31, label %33, !dbg !1473

31:                                               ; preds = %27
  %32 = fmul float %12, 0x3FC9999980000000, !dbg !1474
  store float %32, ptr %11, align 4, !dbg !1476
  br label %33, !dbg !1477

33:                                               ; preds = %31, %27
  %34 = phi float [ %32, %31 ], [ %12, %27 ]
  %35 = tail call float @llvm.fabs.f32(float %18), !dbg !1478
  %36 = fcmp olt float %35, 0x3FB9999980000000, !dbg !1480
  br i1 %36, label %37, label %39, !dbg !1481

37:                                               ; preds = %33
  %38 = fmul float %18, 0x3FC9999980000000, !dbg !1482
  store float %38, ptr %17, align 8, !dbg !1484
  br label %39, !dbg !1485

39:                                               ; preds = %37, %33
  %40 = phi float [ %38, %37 ], [ %18, %33 ]
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1486
  %42 = load float, ptr %41, align 8, !dbg !1488
  %43 = tail call float @llvm.fabs.f32(float %42), !dbg !1489
  %44 = fcmp olt float %43, 0x3FB9999980000000, !dbg !1490
  br i1 %44, label %45, label %47, !dbg !1491

45:                                               ; preds = %39
  %46 = fmul float %42, 0x3FC9999980000000, !dbg !1492
  store float %46, ptr %41, align 8, !dbg !1494
  br label %47, !dbg !1495

47:                                               ; preds = %45, %39
  %48 = phi float [ %46, %45 ], [ %42, %39 ]
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1496
  %50 = load float, ptr %49, align 4, !dbg !1496
  %51 = tail call float @llvm.fabs.f32(float %50), !dbg !1498
  %52 = fcmp olt float %51, 0x3FB9999980000000, !dbg !1499
  br i1 %52, label %53, label %55, !dbg !1500

53:                                               ; preds = %47
  %54 = fmul float %50, 0x3FC9999980000000, !dbg !1501
  store float %54, ptr %49, align 4, !dbg !1503
  br label %55, !dbg !1504

55:                                               ; preds = %53, %47
  %56 = phi float [ %54, %53 ], [ %50, %47 ]
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1505
  %58 = load float, ptr %57, align 8, !dbg !1505
  %59 = tail call float @llvm.fabs.f32(float %58), !dbg !1507
  %60 = fcmp olt float %59, 0x3FB9999980000000, !dbg !1508
  br i1 %60, label %61, label %63, !dbg !1509

61:                                               ; preds = %55
  %62 = fmul float %58, 0x3FC9999980000000, !dbg !1510
  store float %62, ptr %57, align 8, !dbg !1512
  br label %63, !dbg !1513

63:                                               ; preds = %61, %55
  %64 = phi float [ %62, %61 ], [ %58, %55 ]
  %65 = tail call float @llvm.fabs.f32(float %28), !dbg !1514
  %66 = fcmp olt float %65, 0x3FC3333320000000, !dbg !1516
  br i1 %66, label %67, label %69, !dbg !1517

67:                                               ; preds = %63
  %68 = fmul float %28, 0x3FE6666660000000, !dbg !1518
  store float %68, ptr %6, align 8, !dbg !1520
  br label %69, !dbg !1521

69:                                               ; preds = %67, %63
  %70 = tail call float @llvm.fabs.f32(float %34), !dbg !1522
  %71 = fcmp olt float %70, 0x3FC3333320000000, !dbg !1524
  br i1 %71, label %72, label %74, !dbg !1525

72:                                               ; preds = %69
  %73 = fmul float %34, 0x3FE6666660000000, !dbg !1526
  store float %73, ptr %11, align 4, !dbg !1528
  br label %74, !dbg !1529

74:                                               ; preds = %72, %69
  %75 = tail call float @llvm.fabs.f32(float %40), !dbg !1530
  %76 = fcmp olt float %75, 0x3FC3333320000000, !dbg !1532
  br i1 %76, label %77, label %79, !dbg !1533

77:                                               ; preds = %74
  %78 = fmul float %40, 0x3FE6666660000000, !dbg !1534
  store float %78, ptr %17, align 8, !dbg !1536
  br label %79, !dbg !1537

79:                                               ; preds = %77, %74
  %80 = tail call float @llvm.fabs.f32(float %48), !dbg !1538
  %81 = fcmp olt float %80, 2.500000e-01, !dbg !1540
  br i1 %81, label %82, label %84, !dbg !1541

82:                                               ; preds = %79
  %83 = fmul float %48, 0x3FE6666660000000, !dbg !1542
  store float %83, ptr %41, align 8, !dbg !1544
  br label %84, !dbg !1545

84:                                               ; preds = %82, %79
  %85 = tail call float @llvm.fabs.f32(float %56), !dbg !1546
  %86 = fcmp olt float %85, 2.500000e-01, !dbg !1548
  br i1 %86, label %87, label %89, !dbg !1549

87:                                               ; preds = %84
  %88 = fmul float %56, 0x3FE6666660000000, !dbg !1550
  store float %88, ptr %49, align 4, !dbg !1552
  br label %89, !dbg !1553

89:                                               ; preds = %87, %84
  %90 = tail call float @llvm.fabs.f32(float %64), !dbg !1554
  %91 = fcmp olt float %90, 2.500000e-01, !dbg !1556
  br i1 %91, label %92, label %94, !dbg !1557

92:                                               ; preds = %89
  %93 = fmul float %64, 0x3FE6666660000000, !dbg !1558
  store float %93, ptr %57, align 8, !dbg !1560
  br label %94, !dbg !1561

94:                                               ; preds = %92, %89
    #dbg_value(i32 0, !1443, !DIExpression(), !1444)
  %95 = fcmp ole float %4, 0x3F8EB851E0000000, !dbg !1562
  %96 = fcmp olt float %22, 0x3FC9999980000000
  %97 = and i1 %95, %96, !dbg !1564
  br i1 %97, label %98, label %101, !dbg !1564

98:                                               ; preds = %94
  tail call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !1565
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1567
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1568
  tail call void @Mtx_Copy(ptr noundef nonnull %99, ptr noundef nonnull %100) #8, !dbg !1569
    #dbg_value(i32 1, !1443, !DIExpression(), !1444)
  br label %101, !dbg !1570

101:                                              ; preds = %98, %94
  %102 = phi i32 [ 1, %98 ], [ 0, %94 ], !dbg !1444
    #dbg_value(i32 %102, !1443, !DIExpression(), !1444)
  ret i32 %102, !dbg !1571
}

; Function Attrs: noimplicitfloat
declare !dbg !1572 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_SyncSpheres(ptr noundef %0) local_unnamed_addr #1 !dbg !1573 {
    #dbg_value(ptr %0, !1575, !DIExpression(), !1576)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1577
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1578
  tail call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !1579
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !1580
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %3) #8, !dbg !1581
  ret void, !dbg !1582
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rigid_Init(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #1 !dbg !1583 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1593
    #dbg_assign(i1 poison, !1591, !DIExpression(), !1593, ptr %5, !DIExpression(), !1594)
    #dbg_value(ptr %0, !1587, !DIExpression(), !1594)
    #dbg_value(i32 %1, !1588, !DIExpression(), !1594)
    #dbg_value(float %2, !1589, !DIExpression(), !1594)
    #dbg_value(float %3, !1590, !DIExpression(), !1594)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !1595
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %5, ptr noundef nonnull align 4 dereferenceable(16) @__const.Rigid_Init.zero, i64 16, i1 false), !dbg !1596, !DIAssignID !1597
    #dbg_assign(i1 poison, !1591, !DIExpression(), !1597, ptr %5, !DIExpression(), !1594)
    #dbg_value(ptr %0, !1587, !DIExpression(DW_OP_plus_uconst, 544, DW_OP_stack_value), !1594)
    #dbg_value(ptr %0, !1587, !DIExpression(), !1594)
  %6 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 544) #8, !dbg !1598
  store i32 1, ptr %0, align 8, !dbg !1599
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !1600
  call void @ColSphere_Set(ptr noundef nonnull %7, ptr noundef nonnull %5, float noundef %2) #8, !dbg !1601
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1602
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %5) #8, !dbg !1603
  %9 = fmul float %2, 0x4002D97C60000000, !dbg !1604
  %10 = fmul float %2, %9, !dbg !1605
  %11 = fmul float %2, %10, !dbg !1606
  %12 = fmul float %3, %11, !dbg !1607
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1608
  store float %12, ptr %13, align 8, !dbg !1609
  %14 = fmul float %2, %12, !dbg !1610
  %15 = fmul float %2, %14, !dbg !1611
  %16 = fmul float %15, 2.000000e+00, !dbg !1612
  %17 = fdiv float %16, 5.000000e+00, !dbg !1613
  %18 = fmul float %17, 2.000000e+01, !dbg !1614
    #dbg_value(float %18, !1592, !DIExpression(), !1594)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1615
  store float %18, ptr %19, align 8, !dbg !1616
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1617
  store float %18, ptr %20, align 4, !dbg !1618
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1619
  store float %18, ptr %21, align 8, !dbg !1620
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1621
  store float 1.000000e+00, ptr %22, align 4, !dbg !1622
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1623
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %23, ptr noundef nonnull align 8 dereferenceable(32) %7, i64 32, i1 false), !dbg !1624
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !1625
  store i32 %1, ptr %24, align 4, !dbg !1626
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1627
  ret void, !dbg !1628
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1629 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1635 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/rigid.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Vec3_ScaleNeg", scope: !11, file: !11, line: 21, type: !12, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !26, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/rigid.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !14, !24}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !16, line: 13, baseType: !17)
!16 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !16, line: 8, size: 128, elements: !18)
!18 = !{!19, !21, !22, !23}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !17, file: !16, line: 9, baseType: !20, size: 32)
!20 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !17, file: !16, line: 10, baseType: !20, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !17, file: !16, line: 11, baseType: !20, size: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !17, file: !16, line: 12, baseType: !20, size: 32, offset: 96)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !25, line: 21, baseType: !20)
!25 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!26 = !{!27, !28, !29}
!27 = !DILocalVariable(name: "out", arg: 1, scope: !10, file: !11, line: 21, type: !14)
!28 = !DILocalVariable(name: "v", arg: 2, scope: !10, file: !11, line: 21, type: !14)
!29 = !DILocalVariable(name: "scale", arg: 3, scope: !10, file: !11, line: 21, type: !24)
!30 = !DILocation(line: 0, scope: !10)
!31 = !DILocation(line: 22, column: 13, scope: !10, atomGroup: 1, atomRank: 2)
!32 = !DILocation(line: 23, column: 25, scope: !10)
!33 = !DILocation(line: 23, column: 20, scope: !10, atomGroup: 2, atomRank: 2)
!34 = !DILocation(line: 23, column: 12, scope: !10, atomGroup: 2, atomRank: 1)
!35 = !DILocation(line: 24, column: 25, scope: !10)
!36 = !DILocation(line: 24, column: 20, scope: !10, atomGroup: 3, atomRank: 2)
!37 = !DILocation(line: 24, column: 10, scope: !10)
!38 = !DILocation(line: 24, column: 12, scope: !10, atomGroup: 3, atomRank: 1)
!39 = !DILocation(line: 25, column: 25, scope: !10)
!40 = !DILocation(line: 25, column: 20, scope: !10, atomGroup: 4, atomRank: 2)
!41 = !DILocation(line: 25, column: 10, scope: !10)
!42 = !DILocation(line: 25, column: 12, scope: !10, atomGroup: 4, atomRank: 1)
!43 = !DILocation(line: 26, column: 1, scope: !10, atomGroup: 5, atomRank: 1)
!44 = distinct !DISubprogram(name: "Rigid_EulerAccel", scope: !11, file: !11, line: 29, type: !45, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !47, keyInstructions: true)
!45 = !DISubroutineType(types: !46)
!46 = !{null, !14, !14, !14, !14}
!47 = !{!48, !49, !50, !51}
!48 = !DILocalVariable(name: "out", arg: 1, scope: !44, file: !11, line: 29, type: !14)
!49 = !DILocalVariable(name: "angVel", arg: 2, scope: !44, file: !11, line: 29, type: !14)
!50 = !DILocalVariable(name: "torque", arg: 3, scope: !44, file: !11, line: 29, type: !14)
!51 = !DILocalVariable(name: "inertia", arg: 4, scope: !44, file: !11, line: 29, type: !14)
!52 = !DILocation(line: 0, scope: !44)
!53 = !DILocation(line: 30, column: 23, scope: !44)
!54 = !DILocation(line: 30, column: 37, scope: !44)
!55 = !DILocation(line: 30, column: 50, scope: !44)
!56 = !DILocation(line: 30, column: 39, scope: !44)
!57 = !DILocation(line: 30, column: 63, scope: !44)
!58 = !DILocation(line: 30, column: 53, scope: !44)
!59 = !DILocation(line: 30, column: 75, scope: !44)
!60 = !DILocation(line: 30, column: 65, scope: !44)
!61 = !DILocation(line: 30, column: 25, scope: !44)
!62 = !DILocation(line: 30, column: 89, scope: !44)
!63 = !DILocation(line: 30, column: 78, scope: !44, atomGroup: 1, atomRank: 2)
!64 = !DILocation(line: 30, column: 12, scope: !44, atomGroup: 1, atomRank: 1)
!65 = !DILocation(line: 31, column: 23, scope: !44)
!66 = !DILocation(line: 31, column: 37, scope: !44)
!67 = !DILocation(line: 31, column: 50, scope: !44)
!68 = !DILocation(line: 31, column: 39, scope: !44)
!69 = !DILocation(line: 31, column: 63, scope: !44)
!70 = !DILocation(line: 31, column: 53, scope: !44)
!71 = !DILocation(line: 31, column: 75, scope: !44)
!72 = !DILocation(line: 31, column: 65, scope: !44)
!73 = !DILocation(line: 31, column: 25, scope: !44)
!74 = !DILocation(line: 31, column: 89, scope: !44)
!75 = !DILocation(line: 31, column: 78, scope: !44, atomGroup: 2, atomRank: 2)
!76 = !DILocation(line: 31, column: 10, scope: !44)
!77 = !DILocation(line: 31, column: 12, scope: !44, atomGroup: 2, atomRank: 1)
!78 = !DILocation(line: 32, column: 23, scope: !44)
!79 = !DILocation(line: 32, column: 37, scope: !44)
!80 = !DILocation(line: 32, column: 50, scope: !44)
!81 = !DILocation(line: 32, column: 39, scope: !44)
!82 = !DILocation(line: 32, column: 63, scope: !44)
!83 = !DILocation(line: 32, column: 53, scope: !44)
!84 = !DILocation(line: 32, column: 75, scope: !44)
!85 = !DILocation(line: 32, column: 65, scope: !44)
!86 = !DILocation(line: 32, column: 25, scope: !44)
!87 = !DILocation(line: 32, column: 89, scope: !44)
!88 = !DILocation(line: 32, column: 78, scope: !44, atomGroup: 3, atomRank: 2)
!89 = !DILocation(line: 32, column: 10, scope: !44)
!90 = !DILocation(line: 32, column: 12, scope: !44, atomGroup: 3, atomRank: 1)
!91 = !DILocation(line: 33, column: 1, scope: !44, atomGroup: 4, atomRank: 1)
!92 = distinct !DISubprogram(name: "Mat3_SetSkew", scope: !11, file: !11, line: 36, type: !93, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !105, keyInstructions: true)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !95, !14}
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mat3", file: !97, line: 47, baseType: !98)
!97 = !DIFile(filename: "include/sys/rigid.h", directory: "/src")
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !16, line: 27, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !16, line: 25, size: 512, elements: !100)
!100 = !{!101}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !99, file: !16, line: 26, baseType: !102, size: 512)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 512, elements: !103)
!103 = !{!104, !104}
!104 = !DISubrange(count: 4)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "out", arg: 1, scope: !92, file: !11, line: 36, type: !95)
!107 = !DILocalVariable(name: "v", arg: 2, scope: !92, file: !11, line: 36, type: !14)
!108 = !DILocation(line: 0, scope: !92)
!109 = !DILocation(line: 37, column: 18, scope: !92, atomGroup: 1, atomRank: 1)
!110 = !DILocation(line: 38, column: 23, scope: !92)
!111 = !DILocation(line: 38, column: 23, scope: !92, atomGroup: 2, atomRank: 2)
!112 = !DILocation(line: 38, column: 5, scope: !92)
!113 = !DILocation(line: 38, column: 18, scope: !92, atomGroup: 2, atomRank: 1)
!114 = !DILocation(line: 39, column: 24, scope: !92)
!115 = !DILocation(line: 39, column: 20, scope: !92, atomGroup: 3, atomRank: 2)
!116 = !DILocation(line: 39, column: 5, scope: !92)
!117 = !DILocation(line: 39, column: 18, scope: !92, atomGroup: 3, atomRank: 1)
!118 = !DILocation(line: 40, column: 24, scope: !92)
!119 = !DILocation(line: 40, column: 20, scope: !92, atomGroup: 4, atomRank: 2)
!120 = !DILocation(line: 40, column: 5, scope: !92)
!121 = !DILocation(line: 40, column: 18, scope: !92, atomGroup: 4, atomRank: 1)
!122 = !DILocation(line: 41, column: 5, scope: !92)
!123 = !DILocation(line: 41, column: 18, scope: !92, atomGroup: 5, atomRank: 1)
!124 = !DILocation(line: 42, column: 23, scope: !92, atomGroup: 6, atomRank: 2)
!125 = !DILocation(line: 42, column: 5, scope: !92)
!126 = !DILocation(line: 42, column: 18, scope: !92, atomGroup: 6, atomRank: 1)
!127 = !DILocation(line: 43, column: 23, scope: !92, atomGroup: 7, atomRank: 2)
!128 = !DILocation(line: 43, column: 5, scope: !92)
!129 = !DILocation(line: 43, column: 18, scope: !92, atomGroup: 7, atomRank: 1)
!130 = !DILocation(line: 44, column: 24, scope: !92)
!131 = !DILocation(line: 44, column: 20, scope: !92, atomGroup: 8, atomRank: 2)
!132 = !DILocation(line: 44, column: 5, scope: !92)
!133 = !DILocation(line: 44, column: 18, scope: !92, atomGroup: 8, atomRank: 1)
!134 = !DILocation(line: 45, column: 5, scope: !92)
!135 = !DILocation(line: 45, column: 18, scope: !92, atomGroup: 9, atomRank: 1)
!136 = !DILocation(line: 46, column: 1, scope: !92, atomGroup: 10, atomRank: 1)
!137 = distinct !DISubprogram(name: "Mat3_Mul", scope: !11, file: !11, line: 49, type: !138, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !140, keyInstructions: true)
!138 = !DISubroutineType(types: !139)
!139 = !{null, !95, !95, !95}
!140 = !{!141, !142, !143}
!141 = !DILocalVariable(name: "out", arg: 1, scope: !137, file: !11, line: 49, type: !95)
!142 = !DILocalVariable(name: "a", arg: 2, scope: !137, file: !11, line: 49, type: !95)
!143 = !DILocalVariable(name: "b", arg: 3, scope: !137, file: !11, line: 49, type: !95)
!144 = !DILocation(line: 0, scope: !137)
!145 = !DILocation(line: 50, column: 20, scope: !137)
!146 = !DILocation(line: 50, column: 33, scope: !137)
!147 = !DILocation(line: 50, column: 31, scope: !137)
!148 = !DILocation(line: 50, column: 46, scope: !137)
!149 = !DILocation(line: 50, column: 59, scope: !137)
!150 = !DILocation(line: 50, column: 57, scope: !137)
!151 = !DILocation(line: 50, column: 44, scope: !137)
!152 = !DILocation(line: 50, column: 72, scope: !137)
!153 = !DILocation(line: 50, column: 85, scope: !137)
!154 = !DILocation(line: 50, column: 83, scope: !137)
!155 = !DILocation(line: 50, column: 70, scope: !137, atomGroup: 1, atomRank: 2)
!156 = !DILocation(line: 50, column: 18, scope: !137, atomGroup: 1, atomRank: 1)
!157 = !DILocation(line: 51, column: 20, scope: !137)
!158 = !DILocation(line: 51, column: 33, scope: !137)
!159 = !DILocation(line: 51, column: 31, scope: !137)
!160 = !DILocation(line: 51, column: 46, scope: !137)
!161 = !DILocation(line: 51, column: 59, scope: !137)
!162 = !DILocation(line: 51, column: 57, scope: !137)
!163 = !DILocation(line: 51, column: 44, scope: !137)
!164 = !DILocation(line: 51, column: 72, scope: !137)
!165 = !DILocation(line: 51, column: 85, scope: !137)
!166 = !DILocation(line: 51, column: 83, scope: !137)
!167 = !DILocation(line: 51, column: 70, scope: !137, atomGroup: 2, atomRank: 2)
!168 = !DILocation(line: 51, column: 5, scope: !137)
!169 = !DILocation(line: 51, column: 18, scope: !137, atomGroup: 2, atomRank: 1)
!170 = !DILocation(line: 52, column: 20, scope: !137)
!171 = !DILocation(line: 52, column: 33, scope: !137)
!172 = !DILocation(line: 52, column: 31, scope: !137)
!173 = !DILocation(line: 52, column: 46, scope: !137)
!174 = !DILocation(line: 52, column: 59, scope: !137)
!175 = !DILocation(line: 52, column: 57, scope: !137)
!176 = !DILocation(line: 52, column: 44, scope: !137)
!177 = !DILocation(line: 52, column: 72, scope: !137)
!178 = !DILocation(line: 52, column: 85, scope: !137)
!179 = !DILocation(line: 52, column: 83, scope: !137)
!180 = !DILocation(line: 52, column: 70, scope: !137, atomGroup: 3, atomRank: 2)
!181 = !DILocation(line: 52, column: 5, scope: !137)
!182 = !DILocation(line: 52, column: 18, scope: !137, atomGroup: 3, atomRank: 1)
!183 = !DILocation(line: 53, column: 20, scope: !137)
!184 = !DILocation(line: 53, column: 33, scope: !137)
!185 = !DILocation(line: 53, column: 31, scope: !137)
!186 = !DILocation(line: 53, column: 46, scope: !137)
!187 = !DILocation(line: 53, column: 59, scope: !137)
!188 = !DILocation(line: 53, column: 57, scope: !137)
!189 = !DILocation(line: 53, column: 44, scope: !137)
!190 = !DILocation(line: 53, column: 72, scope: !137)
!191 = !DILocation(line: 53, column: 85, scope: !137)
!192 = !DILocation(line: 53, column: 83, scope: !137)
!193 = !DILocation(line: 53, column: 70, scope: !137, atomGroup: 4, atomRank: 2)
!194 = !DILocation(line: 53, column: 5, scope: !137)
!195 = !DILocation(line: 53, column: 18, scope: !137, atomGroup: 4, atomRank: 1)
!196 = !DILocation(line: 54, column: 20, scope: !137)
!197 = !DILocation(line: 54, column: 33, scope: !137)
!198 = !DILocation(line: 54, column: 31, scope: !137)
!199 = !DILocation(line: 54, column: 46, scope: !137)
!200 = !DILocation(line: 54, column: 59, scope: !137)
!201 = !DILocation(line: 54, column: 57, scope: !137)
!202 = !DILocation(line: 54, column: 44, scope: !137)
!203 = !DILocation(line: 54, column: 72, scope: !137)
!204 = !DILocation(line: 54, column: 85, scope: !137)
!205 = !DILocation(line: 54, column: 83, scope: !137)
!206 = !DILocation(line: 54, column: 70, scope: !137, atomGroup: 5, atomRank: 2)
!207 = !DILocation(line: 54, column: 5, scope: !137)
!208 = !DILocation(line: 54, column: 18, scope: !137, atomGroup: 5, atomRank: 1)
!209 = !DILocation(line: 55, column: 20, scope: !137)
!210 = !DILocation(line: 55, column: 33, scope: !137)
!211 = !DILocation(line: 55, column: 31, scope: !137)
!212 = !DILocation(line: 55, column: 46, scope: !137)
!213 = !DILocation(line: 55, column: 59, scope: !137)
!214 = !DILocation(line: 55, column: 57, scope: !137)
!215 = !DILocation(line: 55, column: 44, scope: !137)
!216 = !DILocation(line: 55, column: 72, scope: !137)
!217 = !DILocation(line: 55, column: 85, scope: !137)
!218 = !DILocation(line: 55, column: 83, scope: !137)
!219 = !DILocation(line: 55, column: 70, scope: !137, atomGroup: 6, atomRank: 2)
!220 = !DILocation(line: 55, column: 5, scope: !137)
!221 = !DILocation(line: 55, column: 18, scope: !137, atomGroup: 6, atomRank: 1)
!222 = !DILocation(line: 56, column: 20, scope: !137)
!223 = !DILocation(line: 56, column: 33, scope: !137)
!224 = !DILocation(line: 56, column: 31, scope: !137)
!225 = !DILocation(line: 56, column: 46, scope: !137)
!226 = !DILocation(line: 56, column: 59, scope: !137)
!227 = !DILocation(line: 56, column: 57, scope: !137)
!228 = !DILocation(line: 56, column: 44, scope: !137)
!229 = !DILocation(line: 56, column: 72, scope: !137)
!230 = !DILocation(line: 56, column: 85, scope: !137)
!231 = !DILocation(line: 56, column: 83, scope: !137)
!232 = !DILocation(line: 56, column: 70, scope: !137, atomGroup: 7, atomRank: 2)
!233 = !DILocation(line: 56, column: 5, scope: !137)
!234 = !DILocation(line: 56, column: 18, scope: !137, atomGroup: 7, atomRank: 1)
!235 = !DILocation(line: 57, column: 20, scope: !137)
!236 = !DILocation(line: 57, column: 33, scope: !137)
!237 = !DILocation(line: 57, column: 31, scope: !137)
!238 = !DILocation(line: 57, column: 46, scope: !137)
!239 = !DILocation(line: 57, column: 59, scope: !137)
!240 = !DILocation(line: 57, column: 57, scope: !137)
!241 = !DILocation(line: 57, column: 44, scope: !137)
!242 = !DILocation(line: 57, column: 72, scope: !137)
!243 = !DILocation(line: 57, column: 85, scope: !137)
!244 = !DILocation(line: 57, column: 83, scope: !137)
!245 = !DILocation(line: 57, column: 70, scope: !137, atomGroup: 8, atomRank: 2)
!246 = !DILocation(line: 57, column: 5, scope: !137)
!247 = !DILocation(line: 57, column: 18, scope: !137, atomGroup: 8, atomRank: 1)
!248 = !DILocation(line: 58, column: 20, scope: !137)
!249 = !DILocation(line: 58, column: 33, scope: !137)
!250 = !DILocation(line: 58, column: 31, scope: !137)
!251 = !DILocation(line: 58, column: 46, scope: !137)
!252 = !DILocation(line: 58, column: 59, scope: !137)
!253 = !DILocation(line: 58, column: 57, scope: !137)
!254 = !DILocation(line: 58, column: 44, scope: !137)
!255 = !DILocation(line: 58, column: 72, scope: !137)
!256 = !DILocation(line: 58, column: 85, scope: !137)
!257 = !DILocation(line: 58, column: 83, scope: !137)
!258 = !DILocation(line: 58, column: 70, scope: !137, atomGroup: 9, atomRank: 2)
!259 = !DILocation(line: 58, column: 5, scope: !137)
!260 = !DILocation(line: 58, column: 18, scope: !137, atomGroup: 9, atomRank: 1)
!261 = !DILocation(line: 59, column: 1, scope: !137, atomGroup: 10, atomRank: 1)
!262 = distinct !DISubprogram(name: "Mat3_Add", scope: !11, file: !11, line: 62, type: !138, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !263, keyInstructions: true)
!263 = !{!264, !265, !266}
!264 = !DILocalVariable(name: "out", arg: 1, scope: !262, file: !11, line: 62, type: !95)
!265 = !DILocalVariable(name: "a", arg: 2, scope: !262, file: !11, line: 62, type: !95)
!266 = !DILocalVariable(name: "b", arg: 3, scope: !262, file: !11, line: 62, type: !95)
!267 = !DILocation(line: 0, scope: !262)
!268 = !DILocation(line: 63, column: 20, scope: !262)
!269 = !DILocation(line: 63, column: 33, scope: !262)
!270 = !DILocation(line: 63, column: 31, scope: !262, atomGroup: 1, atomRank: 2)
!271 = !DILocation(line: 63, column: 18, scope: !262, atomGroup: 1, atomRank: 1)
!272 = !DILocation(line: 64, column: 20, scope: !262)
!273 = !DILocation(line: 64, column: 33, scope: !262)
!274 = !DILocation(line: 64, column: 31, scope: !262, atomGroup: 2, atomRank: 2)
!275 = !DILocation(line: 64, column: 5, scope: !262)
!276 = !DILocation(line: 64, column: 18, scope: !262, atomGroup: 2, atomRank: 1)
!277 = !DILocation(line: 65, column: 20, scope: !262)
!278 = !DILocation(line: 65, column: 33, scope: !262)
!279 = !DILocation(line: 65, column: 31, scope: !262, atomGroup: 3, atomRank: 2)
!280 = !DILocation(line: 65, column: 5, scope: !262)
!281 = !DILocation(line: 65, column: 18, scope: !262, atomGroup: 3, atomRank: 1)
!282 = !DILocation(line: 66, column: 20, scope: !262)
!283 = !DILocation(line: 66, column: 33, scope: !262)
!284 = !DILocation(line: 66, column: 31, scope: !262, atomGroup: 4, atomRank: 2)
!285 = !DILocation(line: 66, column: 5, scope: !262)
!286 = !DILocation(line: 66, column: 18, scope: !262, atomGroup: 4, atomRank: 1)
!287 = !DILocation(line: 67, column: 20, scope: !262)
!288 = !DILocation(line: 67, column: 33, scope: !262)
!289 = !DILocation(line: 67, column: 31, scope: !262, atomGroup: 5, atomRank: 2)
!290 = !DILocation(line: 67, column: 5, scope: !262)
!291 = !DILocation(line: 67, column: 18, scope: !262, atomGroup: 5, atomRank: 1)
!292 = !DILocation(line: 68, column: 20, scope: !262)
!293 = !DILocation(line: 68, column: 33, scope: !262)
!294 = !DILocation(line: 68, column: 31, scope: !262, atomGroup: 6, atomRank: 2)
!295 = !DILocation(line: 68, column: 5, scope: !262)
!296 = !DILocation(line: 68, column: 18, scope: !262, atomGroup: 6, atomRank: 1)
!297 = !DILocation(line: 69, column: 20, scope: !262)
!298 = !DILocation(line: 69, column: 33, scope: !262)
!299 = !DILocation(line: 69, column: 31, scope: !262, atomGroup: 7, atomRank: 2)
!300 = !DILocation(line: 69, column: 5, scope: !262)
!301 = !DILocation(line: 69, column: 18, scope: !262, atomGroup: 7, atomRank: 1)
!302 = !DILocation(line: 70, column: 20, scope: !262)
!303 = !DILocation(line: 70, column: 33, scope: !262)
!304 = !DILocation(line: 70, column: 31, scope: !262, atomGroup: 8, atomRank: 2)
!305 = !DILocation(line: 70, column: 5, scope: !262)
!306 = !DILocation(line: 70, column: 18, scope: !262, atomGroup: 8, atomRank: 1)
!307 = !DILocation(line: 71, column: 20, scope: !262)
!308 = !DILocation(line: 71, column: 33, scope: !262)
!309 = !DILocation(line: 71, column: 31, scope: !262, atomGroup: 9, atomRank: 2)
!310 = !DILocation(line: 71, column: 5, scope: !262)
!311 = !DILocation(line: 71, column: 18, scope: !262, atomGroup: 9, atomRank: 1)
!312 = !DILocation(line: 72, column: 1, scope: !262, atomGroup: 10, atomRank: 1)
!313 = distinct !DISubprogram(name: "Mat3_MulVecCols", scope: !11, file: !11, line: 75, type: !314, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !316, keyInstructions: true)
!314 = !DISubroutineType(types: !315)
!315 = !{null, !14, !14, !95}
!316 = !{!317, !318, !319}
!317 = !DILocalVariable(name: "out", arg: 1, scope: !313, file: !11, line: 75, type: !14)
!318 = !DILocalVariable(name: "v", arg: 2, scope: !313, file: !11, line: 75, type: !14)
!319 = !DILocalVariable(name: "m", arg: 3, scope: !313, file: !11, line: 75, type: !95)
!320 = !DILocation(line: 0, scope: !313)
!321 = !DILocation(line: 76, column: 17, scope: !313)
!322 = !DILocation(line: 76, column: 21, scope: !313)
!323 = !DILocation(line: 76, column: 19, scope: !313)
!324 = !DILocation(line: 76, column: 37, scope: !313)
!325 = !DILocation(line: 76, column: 41, scope: !313)
!326 = !DILocation(line: 76, column: 39, scope: !313)
!327 = !DILocation(line: 76, column: 32, scope: !313)
!328 = !DILocation(line: 76, column: 57, scope: !313)
!329 = !DILocation(line: 76, column: 61, scope: !313)
!330 = !DILocation(line: 76, column: 59, scope: !313)
!331 = !DILocation(line: 76, column: 52, scope: !313, atomGroup: 1, atomRank: 2)
!332 = !DILocation(line: 76, column: 12, scope: !313, atomGroup: 1, atomRank: 1)
!333 = !DILocation(line: 77, column: 17, scope: !313)
!334 = !DILocation(line: 77, column: 21, scope: !313)
!335 = !DILocation(line: 77, column: 19, scope: !313)
!336 = !DILocation(line: 77, column: 37, scope: !313)
!337 = !DILocation(line: 77, column: 41, scope: !313)
!338 = !DILocation(line: 77, column: 39, scope: !313)
!339 = !DILocation(line: 77, column: 32, scope: !313)
!340 = !DILocation(line: 77, column: 57, scope: !313)
!341 = !DILocation(line: 77, column: 61, scope: !313)
!342 = !DILocation(line: 77, column: 59, scope: !313)
!343 = !DILocation(line: 77, column: 52, scope: !313, atomGroup: 2, atomRank: 2)
!344 = !DILocation(line: 77, column: 10, scope: !313)
!345 = !DILocation(line: 77, column: 12, scope: !313, atomGroup: 2, atomRank: 1)
!346 = !DILocation(line: 78, column: 17, scope: !313)
!347 = !DILocation(line: 78, column: 21, scope: !313)
!348 = !DILocation(line: 78, column: 19, scope: !313)
!349 = !DILocation(line: 78, column: 37, scope: !313)
!350 = !DILocation(line: 78, column: 41, scope: !313)
!351 = !DILocation(line: 78, column: 39, scope: !313)
!352 = !DILocation(line: 78, column: 32, scope: !313)
!353 = !DILocation(line: 78, column: 57, scope: !313)
!354 = !DILocation(line: 78, column: 61, scope: !313)
!355 = !DILocation(line: 78, column: 59, scope: !313)
!356 = !DILocation(line: 78, column: 52, scope: !313, atomGroup: 3, atomRank: 2)
!357 = !DILocation(line: 78, column: 10, scope: !313)
!358 = !DILocation(line: 78, column: 12, scope: !313, atomGroup: 3, atomRank: 1)
!359 = !DILocation(line: 79, column: 1, scope: !313, atomGroup: 4, atomRank: 1)
!360 = distinct !DISubprogram(name: "Mat3_MulVecRows", scope: !11, file: !11, line: 82, type: !314, scopeLine: 82, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !361, keyInstructions: true)
!361 = !{!362, !363, !364}
!362 = !DILocalVariable(name: "out", arg: 1, scope: !360, file: !11, line: 82, type: !14)
!363 = !DILocalVariable(name: "v", arg: 2, scope: !360, file: !11, line: 82, type: !14)
!364 = !DILocalVariable(name: "m", arg: 3, scope: !360, file: !11, line: 82, type: !95)
!365 = !DILocation(line: 0, scope: !360)
!366 = !DILocation(line: 83, column: 17, scope: !360)
!367 = !DILocation(line: 83, column: 21, scope: !360)
!368 = !DILocation(line: 83, column: 19, scope: !360)
!369 = !DILocation(line: 83, column: 37, scope: !360)
!370 = !DILocation(line: 83, column: 41, scope: !360)
!371 = !DILocation(line: 83, column: 39, scope: !360)
!372 = !DILocation(line: 83, column: 32, scope: !360)
!373 = !DILocation(line: 83, column: 57, scope: !360)
!374 = !DILocation(line: 83, column: 61, scope: !360)
!375 = !DILocation(line: 83, column: 59, scope: !360)
!376 = !DILocation(line: 83, column: 52, scope: !360, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 83, column: 12, scope: !360, atomGroup: 1, atomRank: 1)
!378 = !DILocation(line: 84, column: 17, scope: !360)
!379 = !DILocation(line: 84, column: 21, scope: !360)
!380 = !DILocation(line: 84, column: 19, scope: !360)
!381 = !DILocation(line: 84, column: 37, scope: !360)
!382 = !DILocation(line: 84, column: 41, scope: !360)
!383 = !DILocation(line: 84, column: 39, scope: !360)
!384 = !DILocation(line: 84, column: 32, scope: !360)
!385 = !DILocation(line: 84, column: 57, scope: !360)
!386 = !DILocation(line: 84, column: 61, scope: !360)
!387 = !DILocation(line: 84, column: 59, scope: !360)
!388 = !DILocation(line: 84, column: 52, scope: !360, atomGroup: 2, atomRank: 2)
!389 = !DILocation(line: 84, column: 10, scope: !360)
!390 = !DILocation(line: 84, column: 12, scope: !360, atomGroup: 2, atomRank: 1)
!391 = !DILocation(line: 85, column: 17, scope: !360)
!392 = !DILocation(line: 85, column: 21, scope: !360)
!393 = !DILocation(line: 85, column: 19, scope: !360)
!394 = !DILocation(line: 85, column: 37, scope: !360)
!395 = !DILocation(line: 85, column: 41, scope: !360)
!396 = !DILocation(line: 85, column: 39, scope: !360)
!397 = !DILocation(line: 85, column: 32, scope: !360)
!398 = !DILocation(line: 85, column: 57, scope: !360)
!399 = !DILocation(line: 85, column: 61, scope: !360)
!400 = !DILocation(line: 85, column: 59, scope: !360)
!401 = !DILocation(line: 85, column: 52, scope: !360, atomGroup: 3, atomRank: 2)
!402 = !DILocation(line: 85, column: 10, scope: !360)
!403 = !DILocation(line: 85, column: 12, scope: !360, atomGroup: 3, atomRank: 1)
!404 = !DILocation(line: 86, column: 1, scope: !360, atomGroup: 4, atomRank: 1)
!405 = distinct !DISubprogram(name: "Mat3_Orthonormalize", scope: !11, file: !11, line: 89, type: !406, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !408, keyInstructions: true)
!406 = !DISubroutineType(types: !407)
!407 = !{null, !95}
!408 = !{!409, !410, !411, !412}
!409 = !DILocalVariable(name: "m", arg: 1, scope: !405, file: !11, line: 89, type: !95)
!410 = !DILocalVariable(name: "z", scope: !405, file: !11, line: 90, type: !15)
!411 = !DILocalVariable(name: "y", scope: !405, file: !11, line: 91, type: !15)
!412 = !DILocalVariable(name: "x", scope: !405, file: !11, line: 92, type: !15)
!413 = distinct !DIAssignID()
!414 = !DILocation(line: 0, scope: !405)
!415 = distinct !DIAssignID()
!416 = distinct !DIAssignID()
!417 = !DILocation(line: 90, column: 5, scope: !405)
!418 = !DILocation(line: 91, column: 5, scope: !405)
!419 = !DILocation(line: 92, column: 5, scope: !405)
!420 = !DILocation(line: 94, column: 11, scope: !405)
!421 = !DILocation(line: 94, column: 11, scope: !405, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 94, column: 9, scope: !405, atomGroup: 1, atomRank: 1)
!423 = distinct !DIAssignID()
!424 = !DILocation(line: 95, column: 11, scope: !405)
!425 = !DILocation(line: 95, column: 11, scope: !405, atomGroup: 2, atomRank: 2)
!426 = !DILocation(line: 95, column: 7, scope: !405)
!427 = !DILocation(line: 95, column: 9, scope: !405, atomGroup: 2, atomRank: 1)
!428 = distinct !DIAssignID()
!429 = !DILocation(line: 96, column: 11, scope: !405)
!430 = !DILocation(line: 96, column: 11, scope: !405, atomGroup: 3, atomRank: 2)
!431 = !DILocation(line: 96, column: 7, scope: !405)
!432 = !DILocation(line: 96, column: 9, scope: !405, atomGroup: 3, atomRank: 1)
!433 = distinct !DIAssignID()
!434 = !DILocation(line: 97, column: 5, scope: !405)
!435 = !DILocation(line: 98, column: 20, scope: !405, atomGroup: 4, atomRank: 2)
!436 = !DILocation(line: 98, column: 16, scope: !405, atomGroup: 4, atomRank: 1)
!437 = !DILocation(line: 99, column: 20, scope: !405, atomGroup: 5, atomRank: 2)
!438 = !DILocation(line: 99, column: 16, scope: !405, atomGroup: 5, atomRank: 1)
!439 = !DILocation(line: 100, column: 20, scope: !405, atomGroup: 6, atomRank: 2)
!440 = !DILocation(line: 100, column: 16, scope: !405, atomGroup: 6, atomRank: 1)
!441 = !DILocation(line: 101, column: 11, scope: !405)
!442 = !DILocation(line: 101, column: 11, scope: !405, atomGroup: 7, atomRank: 2)
!443 = !DILocation(line: 101, column: 9, scope: !405, atomGroup: 7, atomRank: 1)
!444 = distinct !DIAssignID()
!445 = !DILocation(line: 102, column: 11, scope: !405)
!446 = !DILocation(line: 102, column: 11, scope: !405, atomGroup: 8, atomRank: 2)
!447 = !DILocation(line: 102, column: 7, scope: !405)
!448 = !DILocation(line: 102, column: 9, scope: !405, atomGroup: 8, atomRank: 1)
!449 = distinct !DIAssignID()
!450 = !DILocation(line: 103, column: 11, scope: !405)
!451 = !DILocation(line: 103, column: 11, scope: !405, atomGroup: 9, atomRank: 2)
!452 = !DILocation(line: 103, column: 7, scope: !405)
!453 = !DILocation(line: 103, column: 9, scope: !405, atomGroup: 9, atomRank: 1)
!454 = distinct !DIAssignID()
!455 = !DILocation(line: 104, column: 5, scope: !405)
!456 = !DILocation(line: 105, column: 5, scope: !405)
!457 = !DILocation(line: 106, column: 20, scope: !405, atomGroup: 10, atomRank: 2)
!458 = !DILocation(line: 106, column: 16, scope: !405, atomGroup: 10, atomRank: 1)
!459 = !DILocation(line: 107, column: 20, scope: !405)
!460 = !DILocation(line: 107, column: 20, scope: !405, atomGroup: 11, atomRank: 2)
!461 = !DILocation(line: 107, column: 5, scope: !405)
!462 = !DILocation(line: 107, column: 16, scope: !405, atomGroup: 11, atomRank: 1)
!463 = !DILocation(line: 108, column: 20, scope: !405)
!464 = !DILocation(line: 108, column: 20, scope: !405, atomGroup: 12, atomRank: 2)
!465 = !DILocation(line: 108, column: 5, scope: !405)
!466 = !DILocation(line: 108, column: 16, scope: !405, atomGroup: 12, atomRank: 1)
!467 = !DILocation(line: 109, column: 5, scope: !405)
!468 = !DILocation(line: 110, column: 20, scope: !405, atomGroup: 13, atomRank: 2)
!469 = !DILocation(line: 110, column: 16, scope: !405, atomGroup: 13, atomRank: 1)
!470 = !DILocation(line: 111, column: 20, scope: !405, atomGroup: 14, atomRank: 2)
!471 = !DILocation(line: 111, column: 16, scope: !405, atomGroup: 14, atomRank: 1)
!472 = !DILocation(line: 112, column: 20, scope: !405, atomGroup: 15, atomRank: 2)
!473 = !DILocation(line: 112, column: 16, scope: !405, atomGroup: 15, atomRank: 1)
!474 = !DILocation(line: 113, column: 1, scope: !405)
!475 = !DILocation(line: 113, column: 1, scope: !405, atomGroup: 16, atomRank: 1)
!476 = !DISubprogram(name: "Vec3_Normalize", scope: !11, file: !11, line: 11, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!477 = !DISubroutineType(types: !478)
!478 = !{null, !14, !14}
!479 = !DISubprogram(name: "Vec3_Cross", scope: !11, file: !11, line: 12, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = !DISubroutineType(types: !481)
!481 = !{null, !14, !14, !14}
!482 = distinct !DISubprogram(name: "Rigid_Stub266CC0", scope: !11, file: !11, line: 116, type: !483, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{null}
!485 = !DILocation(line: 117, column: 1, scope: !482, atomGroup: 1, atomRank: 1)
!486 = distinct !DISubprogram(name: "Rigid_AddForceAt", scope: !11, file: !11, line: 120, type: !487, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !538, keyInstructions: true)
!487 = !DISubroutineType(types: !488)
!488 = !{null, !489, !14, !14}
!489 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !490, size: 64)
!490 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidBody", file: !97, line: 85, baseType: !491)
!491 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidBody", file: !97, line: 58, size: 4352, elements: !492)
!492 = !{!493, !496, !497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !508, !509, !510, !511, !515, !516, !517, !518, !524, !534, !535, !536, !537}
!493 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !491, file: !97, line: 59, baseType: !494, size: 32)
!494 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !25, line: 17, baseType: !495)
!495 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "prevFlags", scope: !491, file: !97, line: 60, baseType: !494, size: 32, offset: 32)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "mass", scope: !491, file: !97, line: 61, baseType: !24, size: 32, offset: 64)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !491, file: !97, line: 62, baseType: !494, size: 32, offset: 96)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "inertia", scope: !491, file: !97, line: 63, baseType: !15, size: 128, offset: 128)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "localCenter", scope: !491, file: !97, line: 64, baseType: !15, size: 128, offset: 256)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !491, file: !97, line: 65, baseType: !15, size: 128, offset: 384)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !491, file: !97, line: 66, baseType: !15, size: 128, offset: 512)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !491, file: !97, line: 67, baseType: !96, size: 512, offset: 640)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !491, file: !97, line: 68, baseType: !15, size: 128, offset: 1152)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "angVel", scope: !491, file: !97, line: 69, baseType: !15, size: 128, offset: 1280)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "force", scope: !491, file: !97, line: 70, baseType: !15, size: 128, offset: 1408)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "torque", scope: !491, file: !97, line: 71, baseType: !15, size: 128, offset: 1536)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "angVelBody", scope: !491, file: !97, line: 72, baseType: !15, size: 128, offset: 1664)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !491, file: !97, line: 73, baseType: !494, size: 32, offset: 1792)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !491, file: !97, line: 74, baseType: !494, size: 32, offset: 1824)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !491, file: !97, line: 75, baseType: !512, size: 64, offset: 1856)
!512 = !DICompositeType(tag: DW_TAG_array_type, baseType: !494, size: 64, elements: !513)
!513 = !{!514}
!514 = !DISubrange(count: 2)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !491, file: !97, line: 76, baseType: !15, size: 128, offset: 1920)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "prevRot", scope: !491, file: !97, line: 77, baseType: !96, size: 512, offset: 2048)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "moved", scope: !491, file: !97, line: 78, baseType: !24, size: 32, offset: 2560)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !491, file: !97, line: 79, baseType: !519, size: 1120, offset: 2592)
!519 = !DICompositeType(tag: DW_TAG_array_type, baseType: !520, size: 1120, elements: !522)
!520 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !25, line: 14, baseType: !521)
!521 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!522 = !{!523}
!523 = !DISubrange(count: 140)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "prevSphere", scope: !491, file: !97, line: 80, baseType: !525, size: 256, offset: 3712)
!525 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidSphere", file: !97, line: 56, baseType: !526)
!526 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidSphere", file: !97, line: 51, size: 256, elements: !527)
!527 = !{!528, !529, !530, !531}
!528 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !526, file: !97, line: 52, baseType: !15, size: 128)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !526, file: !97, line: 53, baseType: !24, size: 32, offset: 128)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !526, file: !97, line: 54, baseType: !24, size: 32, offset: 160)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "pad18", scope: !526, file: !97, line: 55, baseType: !532, size: 64, offset: 192)
!532 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !25, line: 19, baseType: !533)
!533 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !491, file: !97, line: 81, baseType: !525, size: 256, offset: 3968)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !491, file: !97, line: 82, baseType: !532, size: 64, offset: 4224)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "forceSum", scope: !491, file: !97, line: 83, baseType: !24, size: 32, offset: 4288)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "unk21C", scope: !491, file: !97, line: 84, baseType: !494, size: 32, offset: 4320)
!538 = !{!539, !540, !541, !542, !543}
!539 = !DILocalVariable(name: "body", arg: 1, scope: !486, file: !11, line: 120, type: !489)
!540 = !DILocalVariable(name: "point", arg: 2, scope: !486, file: !11, line: 120, type: !14)
!541 = !DILocalVariable(name: "force", arg: 3, scope: !486, file: !11, line: 120, type: !14)
!542 = !DILocalVariable(name: "torque", scope: !486, file: !11, line: 121, type: !15)
!543 = !DILocalVariable(name: "arm", scope: !486, file: !11, line: 122, type: !15)
!544 = distinct !DIAssignID()
!545 = !DILocation(line: 0, scope: !486)
!546 = distinct !DIAssignID()
!547 = !DILocation(line: 121, column: 5, scope: !486)
!548 = !DILocation(line: 122, column: 5, scope: !486)
!549 = !DILocation(line: 124, column: 34, scope: !486)
!550 = !DILocation(line: 124, column: 5, scope: !486)
!551 = !DILocation(line: 125, column: 5, scope: !486)
!552 = !DILocation(line: 126, column: 29, scope: !486)
!553 = !DILocation(line: 126, column: 11, scope: !486)
!554 = !DILocation(line: 126, column: 19, scope: !486)
!555 = !DILocation(line: 126, column: 19, scope: !486, atomGroup: 1, atomRank: 2)
!556 = !DILocation(line: 126, column: 19, scope: !486, atomGroup: 1, atomRank: 1)
!557 = !DILocation(line: 127, column: 29, scope: !486)
!558 = !DILocation(line: 127, column: 17, scope: !486)
!559 = !DILocation(line: 127, column: 19, scope: !486)
!560 = !DILocation(line: 127, column: 19, scope: !486, atomGroup: 2, atomRank: 2)
!561 = !DILocation(line: 127, column: 19, scope: !486, atomGroup: 2, atomRank: 1)
!562 = !DILocation(line: 128, column: 29, scope: !486)
!563 = !DILocation(line: 128, column: 17, scope: !486)
!564 = !DILocation(line: 128, column: 19, scope: !486)
!565 = !DILocation(line: 128, column: 19, scope: !486, atomGroup: 3, atomRank: 2)
!566 = !DILocation(line: 128, column: 19, scope: !486, atomGroup: 3, atomRank: 1)
!567 = !DILocation(line: 129, column: 30, scope: !486)
!568 = !DILocation(line: 129, column: 11, scope: !486)
!569 = !DILocation(line: 129, column: 20, scope: !486)
!570 = !DILocation(line: 129, column: 20, scope: !486, atomGroup: 4, atomRank: 2)
!571 = !DILocation(line: 129, column: 20, scope: !486, atomGroup: 4, atomRank: 1)
!572 = !DILocation(line: 130, column: 30, scope: !486)
!573 = !DILocation(line: 130, column: 18, scope: !486)
!574 = !DILocation(line: 130, column: 20, scope: !486)
!575 = !DILocation(line: 130, column: 20, scope: !486, atomGroup: 5, atomRank: 2)
!576 = !DILocation(line: 130, column: 20, scope: !486, atomGroup: 5, atomRank: 1)
!577 = !DILocation(line: 131, column: 30, scope: !486)
!578 = !DILocation(line: 131, column: 18, scope: !486)
!579 = !DILocation(line: 131, column: 20, scope: !486)
!580 = !DILocation(line: 131, column: 20, scope: !486, atomGroup: 6, atomRank: 2)
!581 = !DILocation(line: 131, column: 20, scope: !486, atomGroup: 6, atomRank: 1)
!582 = !DILocation(line: 132, column: 1, scope: !486)
!583 = !DILocation(line: 132, column: 1, scope: !486, atomGroup: 7, atomRank: 1)
!584 = !DISubprogram(name: "Vec4_Sub", scope: !11, file: !11, line: 10, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!585 = distinct !DISubprogram(name: "Rigid_Integrate", scope: !11, file: !11, line: 135, type: !586, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !588, keyInstructions: true)
!586 = !DISubroutineType(types: !587)
!587 = !{null, !489, !24}
!588 = !{!589, !590, !591, !592, !593}
!589 = !DILocalVariable(name: "body", arg: 1, scope: !585, file: !11, line: 135, type: !489)
!590 = !DILocalVariable(name: "dt", arg: 2, scope: !585, file: !11, line: 135, type: !24)
!591 = !DILocalVariable(name: "torque", scope: !585, file: !11, line: 136, type: !15)
!592 = !DILocalVariable(name: "accel", scope: !585, file: !11, line: 137, type: !15)
!593 = !DILocalVariable(name: "k", scope: !585, file: !11, line: 138, type: !24)
!594 = distinct !DIAssignID()
!595 = !DILocation(line: 0, scope: !585)
!596 = distinct !DIAssignID()
!597 = !DILocation(line: 136, column: 5, scope: !585)
!598 = !DILocation(line: 137, column: 5, scope: !585)
!599 = !DILocation(line: 141, column: 20, scope: !585)
!600 = !DILocation(line: 141, column: 12, scope: !585, atomGroup: 1, atomRank: 2)
!601 = !DILocation(line: 142, column: 26, scope: !585)
!602 = !DILocation(line: 142, column: 32, scope: !585)
!603 = !DILocation(line: 142, column: 34, scope: !585)
!604 = !DILocation(line: 142, column: 11, scope: !585)
!605 = !DILocation(line: 142, column: 17, scope: !585)
!606 = !DILocation(line: 142, column: 17, scope: !585, atomGroup: 2, atomRank: 2)
!607 = !DILocation(line: 142, column: 17, scope: !585, atomGroup: 2, atomRank: 1)
!608 = !DILocation(line: 143, column: 32, scope: !585)
!609 = !DILocation(line: 143, column: 34, scope: !585)
!610 = !DILocation(line: 143, column: 15, scope: !585)
!611 = !DILocation(line: 143, column: 17, scope: !585)
!612 = !DILocation(line: 143, column: 17, scope: !585, atomGroup: 3, atomRank: 2)
!613 = !DILocation(line: 143, column: 17, scope: !585, atomGroup: 3, atomRank: 1)
!614 = !DILocation(line: 144, column: 32, scope: !585)
!615 = !DILocation(line: 144, column: 34, scope: !585)
!616 = !DILocation(line: 144, column: 15, scope: !585)
!617 = !DILocation(line: 144, column: 17, scope: !585)
!618 = !DILocation(line: 144, column: 17, scope: !585, atomGroup: 4, atomRank: 2)
!619 = !DILocation(line: 144, column: 17, scope: !585, atomGroup: 4, atomRank: 1)
!620 = !DILocation(line: 145, column: 37, scope: !585)
!621 = !DILocation(line: 145, column: 52, scope: !585)
!622 = !DILocation(line: 145, column: 5, scope: !585)
!623 = !DILocation(line: 146, column: 37, scope: !585)
!624 = !DILocation(line: 146, column: 65, scope: !585)
!625 = !DILocation(line: 146, column: 5, scope: !585)
!626 = !DILocation(line: 147, column: 38, scope: !585)
!627 = !DILocation(line: 147, column: 30, scope: !585)
!628 = !DILocation(line: 147, column: 40, scope: !585)
!629 = !DILocation(line: 147, column: 24, scope: !585)
!630 = !DILocation(line: 147, column: 24, scope: !585, atomGroup: 5, atomRank: 2)
!631 = !DILocation(line: 147, column: 24, scope: !585, atomGroup: 5, atomRank: 1)
!632 = !DILocation(line: 148, column: 38, scope: !585)
!633 = !DILocation(line: 148, column: 30, scope: !585)
!634 = !DILocation(line: 148, column: 40, scope: !585)
!635 = !DILocation(line: 148, column: 22, scope: !585)
!636 = !DILocation(line: 148, column: 24, scope: !585)
!637 = !DILocation(line: 148, column: 24, scope: !585, atomGroup: 6, atomRank: 2)
!638 = !DILocation(line: 148, column: 24, scope: !585, atomGroup: 6, atomRank: 1)
!639 = !DILocation(line: 149, column: 38, scope: !585)
!640 = !DILocation(line: 149, column: 30, scope: !585)
!641 = !DILocation(line: 149, column: 40, scope: !585)
!642 = !DILocation(line: 149, column: 22, scope: !585)
!643 = !DILocation(line: 149, column: 24, scope: !585)
!644 = !DILocation(line: 149, column: 24, scope: !585, atomGroup: 7, atomRank: 2)
!645 = !DILocation(line: 149, column: 24, scope: !585, atomGroup: 7, atomRank: 1)
!646 = !DILocation(line: 150, column: 28, scope: !585)
!647 = !DILocation(line: 150, column: 5, scope: !585)
!648 = !DILocation(line: 151, column: 34, scope: !585)
!649 = !DILocation(line: 151, column: 23, scope: !585)
!650 = !DILocation(line: 151, column: 11, scope: !585)
!651 = !DILocation(line: 151, column: 20, scope: !585)
!652 = !DILocation(line: 151, column: 20, scope: !585, atomGroup: 8, atomRank: 2)
!653 = !DILocation(line: 151, column: 20, scope: !585, atomGroup: 8, atomRank: 1)
!654 = !DILocation(line: 152, column: 19, scope: !585, atomGroup: 9, atomRank: 1)
!655 = !DILocation(line: 153, column: 19, scope: !585, atomGroup: 10, atomRank: 1)
!656 = !DILocation(line: 154, column: 19, scope: !585, atomGroup: 11, atomRank: 1)
!657 = !DILocation(line: 155, column: 17, scope: !585)
!658 = !DILocation(line: 155, column: 19, scope: !585, atomGroup: 12, atomRank: 1)
!659 = !DILocation(line: 156, column: 20, scope: !585, atomGroup: 13, atomRank: 1)
!660 = !DILocation(line: 157, column: 18, scope: !585)
!661 = !DILocation(line: 157, column: 20, scope: !585, atomGroup: 14, atomRank: 1)
!662 = !DILocation(line: 158, column: 18, scope: !585)
!663 = !DILocation(line: 158, column: 20, scope: !585, atomGroup: 15, atomRank: 1)
!664 = !DILocation(line: 159, column: 18, scope: !585)
!665 = !DILocation(line: 159, column: 20, scope: !585, atomGroup: 16, atomRank: 1)
!666 = !DILocation(line: 160, column: 1, scope: !585)
!667 = !DILocation(line: 160, column: 1, scope: !585, atomGroup: 17, atomRank: 1)
!668 = !DISubprogram(name: "Port_sqrtf", scope: !11, file: !11, line: 7, type: !669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = !DISubroutineType(types: !670)
!670 = !{!20, !24}
!671 = !DISubprogram(name: "Vec3_Dot", scope: !11, file: !11, line: 13, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!672 = !DISubroutineType(types: !673)
!673 = !{!24, !14, !14}
!674 = distinct !DISubprogram(name: "Rigid_GetMatrix", scope: !11, file: !11, line: 163, type: !675, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !678, keyInstructions: true)
!675 = !DISubroutineType(types: !676)
!676 = !{null, !677, !489}
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!678 = !{!679, !680}
!679 = !DILocalVariable(name: "out", arg: 1, scope: !674, file: !11, line: 163, type: !677)
!680 = !DILocalVariable(name: "body", arg: 2, scope: !674, file: !11, line: 163, type: !489)
!681 = !DILocation(line: 0, scope: !674)
!682 = !DILocation(line: 164, column: 5, scope: !674)
!683 = !DILocation(line: 165, column: 26, scope: !674)
!684 = !DILocation(line: 165, column: 20, scope: !674, atomGroup: 1, atomRank: 2)
!685 = !DILocation(line: 165, column: 18, scope: !674, atomGroup: 1, atomRank: 1)
!686 = !DILocation(line: 166, column: 20, scope: !674)
!687 = !DILocation(line: 166, column: 20, scope: !674, atomGroup: 2, atomRank: 2)
!688 = !DILocation(line: 166, column: 5, scope: !674)
!689 = !DILocation(line: 166, column: 18, scope: !674, atomGroup: 2, atomRank: 1)
!690 = !DILocation(line: 167, column: 20, scope: !674)
!691 = !DILocation(line: 167, column: 20, scope: !674, atomGroup: 3, atomRank: 2)
!692 = !DILocation(line: 167, column: 5, scope: !674)
!693 = !DILocation(line: 167, column: 18, scope: !674, atomGroup: 3, atomRank: 1)
!694 = !DILocation(line: 168, column: 20, scope: !674)
!695 = !DILocation(line: 168, column: 20, scope: !674, atomGroup: 4, atomRank: 2)
!696 = !DILocation(line: 168, column: 5, scope: !674)
!697 = !DILocation(line: 168, column: 18, scope: !674, atomGroup: 4, atomRank: 1)
!698 = !DILocation(line: 169, column: 20, scope: !674)
!699 = !DILocation(line: 169, column: 20, scope: !674, atomGroup: 5, atomRank: 2)
!700 = !DILocation(line: 169, column: 5, scope: !674)
!701 = !DILocation(line: 169, column: 18, scope: !674, atomGroup: 5, atomRank: 1)
!702 = !DILocation(line: 170, column: 20, scope: !674)
!703 = !DILocation(line: 170, column: 20, scope: !674, atomGroup: 6, atomRank: 2)
!704 = !DILocation(line: 170, column: 5, scope: !674)
!705 = !DILocation(line: 170, column: 18, scope: !674, atomGroup: 6, atomRank: 1)
!706 = !DILocation(line: 171, column: 20, scope: !674)
!707 = !DILocation(line: 171, column: 20, scope: !674, atomGroup: 7, atomRank: 2)
!708 = !DILocation(line: 171, column: 5, scope: !674)
!709 = !DILocation(line: 171, column: 18, scope: !674, atomGroup: 7, atomRank: 1)
!710 = !DILocation(line: 172, column: 20, scope: !674)
!711 = !DILocation(line: 172, column: 20, scope: !674, atomGroup: 8, atomRank: 2)
!712 = !DILocation(line: 172, column: 5, scope: !674)
!713 = !DILocation(line: 172, column: 18, scope: !674, atomGroup: 8, atomRank: 1)
!714 = !DILocation(line: 173, column: 20, scope: !674)
!715 = !DILocation(line: 173, column: 20, scope: !674, atomGroup: 9, atomRank: 2)
!716 = !DILocation(line: 173, column: 5, scope: !674)
!717 = !DILocation(line: 173, column: 18, scope: !674, atomGroup: 9, atomRank: 1)
!718 = !DILocation(line: 174, column: 26, scope: !674)
!719 = !DILocation(line: 174, column: 30, scope: !674, atomGroup: 10, atomRank: 2)
!720 = !DILocation(line: 174, column: 5, scope: !674)
!721 = !DILocation(line: 174, column: 18, scope: !674, atomGroup: 10, atomRank: 1)
!722 = !DILocation(line: 175, column: 30, scope: !674)
!723 = !DILocation(line: 175, column: 30, scope: !674, atomGroup: 11, atomRank: 2)
!724 = !DILocation(line: 175, column: 5, scope: !674)
!725 = !DILocation(line: 175, column: 18, scope: !674, atomGroup: 11, atomRank: 1)
!726 = !DILocation(line: 176, column: 30, scope: !674)
!727 = !DILocation(line: 176, column: 30, scope: !674, atomGroup: 12, atomRank: 2)
!728 = !DILocation(line: 176, column: 5, scope: !674)
!729 = !DILocation(line: 176, column: 18, scope: !674, atomGroup: 12, atomRank: 1)
!730 = !DILocation(line: 177, column: 1, scope: !674, atomGroup: 13, atomRank: 1)
!731 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !11, file: !11, line: 14, type: !732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!732 = !DISubroutineType(types: !733)
!733 = !{null, !677}
!734 = distinct !DISubprogram(name: "Rigid_AddGravity", scope: !11, file: !11, line: 180, type: !735, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !737, keyInstructions: true)
!735 = !DISubroutineType(types: !736)
!736 = !{null, !489}
!737 = !{!738, !739}
!738 = !DILocalVariable(name: "body", arg: 1, scope: !734, file: !11, line: 180, type: !489)
!739 = !DILocalVariable(name: "force", scope: !734, file: !11, line: 181, type: !15)
!740 = distinct !DIAssignID()
!741 = !DILocation(line: 0, scope: !486, inlinedAt: !742)
!742 = distinct !DILocation(line: 186, column: 5, scope: !734)
!743 = distinct !DIAssignID()
!744 = distinct !DIAssignID()
!745 = !DILocation(line: 0, scope: !734)
!746 = !DILocation(line: 181, column: 5, scope: !734)
!747 = !DILocation(line: 183, column: 13, scope: !734, atomGroup: 1, atomRank: 1)
!748 = distinct !DIAssignID()
!749 = !DILocation(line: 184, column: 21, scope: !734)
!750 = !DILocation(line: 184, column: 26, scope: !734, atomGroup: 2, atomRank: 2)
!751 = !DILocation(line: 184, column: 11, scope: !734)
!752 = !DILocation(line: 184, column: 13, scope: !734, atomGroup: 2, atomRank: 1)
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 185, column: 11, scope: !734)
!755 = !DILocation(line: 185, column: 13, scope: !734, atomGroup: 3, atomRank: 1)
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 186, column: 35, scope: !734)
!758 = !DILocation(line: 121, column: 5, scope: !486, inlinedAt: !742)
!759 = !DILocation(line: 122, column: 5, scope: !486, inlinedAt: !742)
!760 = !DILocation(line: 124, column: 5, scope: !486, inlinedAt: !742)
!761 = !DILocation(line: 125, column: 5, scope: !486, inlinedAt: !742)
!762 = !DILocation(line: 126, column: 29, scope: !486, inlinedAt: !742)
!763 = !DILocation(line: 126, column: 11, scope: !486, inlinedAt: !742)
!764 = !DILocation(line: 126, column: 19, scope: !486, inlinedAt: !742)
!765 = !DILocation(line: 126, column: 19, scope: !486, inlinedAt: !742, atomGroup: 1, atomRank: 2)
!766 = !DILocation(line: 126, column: 19, scope: !486, inlinedAt: !742, atomGroup: 1, atomRank: 1)
!767 = !DILocation(line: 127, column: 29, scope: !486, inlinedAt: !742)
!768 = !DILocation(line: 127, column: 17, scope: !486, inlinedAt: !742)
!769 = !DILocation(line: 127, column: 19, scope: !486, inlinedAt: !742)
!770 = !DILocation(line: 127, column: 19, scope: !486, inlinedAt: !742, atomGroup: 2, atomRank: 2)
!771 = !DILocation(line: 127, column: 19, scope: !486, inlinedAt: !742, atomGroup: 2, atomRank: 1)
!772 = !DILocation(line: 128, column: 29, scope: !486, inlinedAt: !742)
!773 = !DILocation(line: 128, column: 17, scope: !486, inlinedAt: !742)
!774 = !DILocation(line: 128, column: 19, scope: !486, inlinedAt: !742)
!775 = !DILocation(line: 128, column: 19, scope: !486, inlinedAt: !742, atomGroup: 3, atomRank: 2)
!776 = !DILocation(line: 128, column: 19, scope: !486, inlinedAt: !742, atomGroup: 3, atomRank: 1)
!777 = !DILocation(line: 129, column: 30, scope: !486, inlinedAt: !742)
!778 = !DILocation(line: 129, column: 11, scope: !486, inlinedAt: !742)
!779 = !DILocation(line: 129, column: 20, scope: !486, inlinedAt: !742)
!780 = !DILocation(line: 129, column: 20, scope: !486, inlinedAt: !742, atomGroup: 4, atomRank: 2)
!781 = !DILocation(line: 129, column: 20, scope: !486, inlinedAt: !742, atomGroup: 4, atomRank: 1)
!782 = !DILocation(line: 130, column: 30, scope: !486, inlinedAt: !742)
!783 = !DILocation(line: 130, column: 18, scope: !486, inlinedAt: !742)
!784 = !DILocation(line: 130, column: 20, scope: !486, inlinedAt: !742)
!785 = !DILocation(line: 130, column: 20, scope: !486, inlinedAt: !742, atomGroup: 5, atomRank: 2)
!786 = !DILocation(line: 130, column: 20, scope: !486, inlinedAt: !742, atomGroup: 5, atomRank: 1)
!787 = !DILocation(line: 131, column: 30, scope: !486, inlinedAt: !742)
!788 = !DILocation(line: 131, column: 18, scope: !486, inlinedAt: !742)
!789 = !DILocation(line: 131, column: 20, scope: !486, inlinedAt: !742)
!790 = !DILocation(line: 131, column: 20, scope: !486, inlinedAt: !742, atomGroup: 6, atomRank: 2)
!791 = !DILocation(line: 131, column: 20, scope: !486, inlinedAt: !742, atomGroup: 6, atomRank: 1)
!792 = !DILocation(line: 132, column: 1, scope: !486, inlinedAt: !742)
!793 = !DILocation(line: 187, column: 1, scope: !734)
!794 = !DILocation(line: 187, column: 1, scope: !734, atomGroup: 4, atomRank: 1)
!795 = distinct !DISubprogram(name: "Rigid_Damp", scope: !11, file: !11, line: 190, type: !586, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !796, keyInstructions: true)
!796 = !{!797, !798}
!797 = !DILocalVariable(name: "body", arg: 1, scope: !795, file: !11, line: 190, type: !489)
!798 = !DILocalVariable(name: "k", arg: 2, scope: !795, file: !11, line: 190, type: !24)
!799 = !DILocation(line: 0, scope: !795)
!800 = !DILocation(line: 191, column: 26, scope: !795)
!801 = !DILocation(line: 191, column: 30, scope: !795)
!802 = !DILocation(line: 191, column: 32, scope: !795)
!803 = !DILocation(line: 191, column: 17, scope: !795, atomGroup: 1, atomRank: 2)
!804 = !DILocation(line: 191, column: 17, scope: !795, atomGroup: 1, atomRank: 1)
!805 = !DILocation(line: 192, column: 30, scope: !795)
!806 = !DILocation(line: 192, column: 32, scope: !795)
!807 = !DILocation(line: 192, column: 17, scope: !795, atomGroup: 2, atomRank: 2)
!808 = !DILocation(line: 192, column: 17, scope: !795, atomGroup: 2, atomRank: 1)
!809 = !DILocation(line: 193, column: 30, scope: !795)
!810 = !DILocation(line: 193, column: 32, scope: !795)
!811 = !DILocation(line: 193, column: 17, scope: !795, atomGroup: 3, atomRank: 2)
!812 = !DILocation(line: 193, column: 17, scope: !795, atomGroup: 3, atomRank: 1)
!813 = !DILocation(line: 194, column: 33, scope: !795)
!814 = !DILocation(line: 194, column: 44, scope: !795)
!815 = !DILocation(line: 194, column: 46, scope: !795)
!816 = !DILocation(line: 194, column: 24, scope: !795, atomGroup: 4, atomRank: 2)
!817 = !DILocation(line: 194, column: 24, scope: !795, atomGroup: 4, atomRank: 1)
!818 = !DILocation(line: 195, column: 44, scope: !795)
!819 = !DILocation(line: 195, column: 46, scope: !795)
!820 = !DILocation(line: 195, column: 24, scope: !795, atomGroup: 5, atomRank: 2)
!821 = !DILocation(line: 195, column: 24, scope: !795, atomGroup: 5, atomRank: 1)
!822 = !DILocation(line: 196, column: 44, scope: !795)
!823 = !DILocation(line: 196, column: 46, scope: !795)
!824 = !DILocation(line: 196, column: 24, scope: !795, atomGroup: 6, atomRank: 2)
!825 = !DILocation(line: 196, column: 24, scope: !795, atomGroup: 6, atomRank: 1)
!826 = !DILocation(line: 197, column: 1, scope: !795, atomGroup: 7, atomRank: 1)
!827 = distinct !DISubprogram(name: "Rigid_UpdateCenter", scope: !11, file: !11, line: 200, type: !735, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !828, keyInstructions: true)
!828 = !{!829}
!829 = !DILocalVariable(name: "body", arg: 1, scope: !827, file: !11, line: 200, type: !489)
!830 = !DILocation(line: 0, scope: !827)
!831 = !DILocation(line: 201, column: 28, scope: !827)
!832 = !DILocation(line: 201, column: 43, scope: !827)
!833 = !DILocation(line: 201, column: 63, scope: !827)
!834 = !DILocation(line: 201, column: 5, scope: !827)
!835 = !DILocation(line: 202, column: 29, scope: !827)
!836 = !DILocation(line: 202, column: 33, scope: !827)
!837 = !DILocation(line: 202, column: 20, scope: !827)
!838 = !DILocation(line: 202, column: 20, scope: !827, atomGroup: 1, atomRank: 2)
!839 = !DILocation(line: 202, column: 20, scope: !827, atomGroup: 1, atomRank: 1)
!840 = !DILocation(line: 203, column: 33, scope: !827)
!841 = !DILocation(line: 203, column: 18, scope: !827)
!842 = !DILocation(line: 203, column: 20, scope: !827)
!843 = !DILocation(line: 203, column: 20, scope: !827, atomGroup: 2, atomRank: 2)
!844 = !DILocation(line: 203, column: 20, scope: !827, atomGroup: 2, atomRank: 1)
!845 = !DILocation(line: 204, column: 33, scope: !827)
!846 = !DILocation(line: 204, column: 18, scope: !827)
!847 = !DILocation(line: 204, column: 20, scope: !827)
!848 = !DILocation(line: 204, column: 20, scope: !827, atomGroup: 3, atomRank: 2)
!849 = !DILocation(line: 204, column: 20, scope: !827, atomGroup: 3, atomRank: 1)
!850 = !DILocation(line: 205, column: 1, scope: !827, atomGroup: 4, atomRank: 1)
!851 = distinct !DISubprogram(name: "Rigid_AddContact", scope: !11, file: !11, line: 209, type: !852, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !854, keyInstructions: true)
!852 = !DISubroutineType(types: !853)
!853 = !{null, !489, !14, !14, !24, !24, !24}
!854 = !{!855, !856, !857, !858, !859, !860, !861, !862, !863, !864, !865, !866, !867, !868, !869, !870, !871, !872}
!855 = !DILocalVariable(name: "body", arg: 1, scope: !851, file: !11, line: 209, type: !489)
!856 = !DILocalVariable(name: "point", arg: 2, scope: !851, file: !11, line: 209, type: !14)
!857 = !DILocalVariable(name: "normal", arg: 3, scope: !851, file: !11, line: 209, type: !14)
!858 = !DILocalVariable(name: "restitution", arg: 4, scope: !851, file: !11, line: 209, type: !24)
!859 = !DILocalVariable(name: "friction", arg: 5, scope: !851, file: !11, line: 209, type: !24)
!860 = !DILocalVariable(name: "depth", arg: 6, scope: !851, file: !11, line: 209, type: !24)
!861 = !DILocalVariable(name: "arm", scope: !851, file: !11, line: 210, type: !15)
!862 = !DILocalVariable(name: "vel", scope: !851, file: !11, line: 211, type: !15)
!863 = !DILocalVariable(name: "force", scope: !851, file: !11, line: 212, type: !15)
!864 = !DILocalVariable(name: "torque", scope: !851, file: !11, line: 213, type: !15)
!865 = !DILocalVariable(name: "arm2", scope: !851, file: !11, line: 214, type: !15)
!866 = !DILocalVariable(name: "frictionTorque", scope: !851, file: !11, line: 215, type: !15)
!867 = !DILocalVariable(name: "tangent", scope: !851, file: !11, line: 216, type: !15)
!868 = !DILocalVariable(name: "frictionForce", scope: !851, file: !11, line: 217, type: !15)
!869 = !DILocalVariable(name: "damp", scope: !851, file: !11, line: 218, type: !24)
!870 = !DILocalVariable(name: "spring", scope: !851, file: !11, line: 219, type: !24)
!871 = !DILocalVariable(name: "mag", scope: !851, file: !11, line: 220, type: !24)
!872 = !DILocalVariable(name: "d", scope: !851, file: !11, line: 221, type: !24)
!873 = distinct !DIAssignID()
!874 = !DILocation(line: 0, scope: !851)
!875 = distinct !DIAssignID()
!876 = distinct !DIAssignID()
!877 = distinct !DIAssignID()
!878 = distinct !DIAssignID()
!879 = distinct !DIAssignID()
!880 = distinct !DIAssignID()
!881 = distinct !DIAssignID()
!882 = !DILocation(line: 210, column: 5, scope: !851)
!883 = !DILocation(line: 211, column: 5, scope: !851)
!884 = !DILocation(line: 212, column: 5, scope: !851)
!885 = !DILocation(line: 213, column: 5, scope: !851)
!886 = !DILocation(line: 214, column: 5, scope: !851)
!887 = !DILocation(line: 215, column: 5, scope: !851)
!888 = !DILocation(line: 216, column: 5, scope: !851)
!889 = !DILocation(line: 217, column: 5, scope: !851)
!890 = !DILocation(line: 223, column: 27, scope: !851)
!891 = !DILocation(line: 223, column: 42, scope: !851)
!892 = !DILocation(line: 223, column: 66, scope: !851)
!893 = !DILocation(line: 223, column: 58, scope: !851, atomGroup: 1, atomRank: 2)
!894 = !DILocation(line: 224, column: 25, scope: !851, atomGroup: 2, atomRank: 2)
!895 = !DILocation(line: 225, column: 34, scope: !851)
!896 = !DILocation(line: 225, column: 5, scope: !851)
!897 = !DILocation(line: 226, column: 29, scope: !851)
!898 = !DILocation(line: 226, column: 5, scope: !851)
!899 = !DILocation(line: 227, column: 20, scope: !851)
!900 = !DILocation(line: 227, column: 24, scope: !851)
!901 = !DILocation(line: 227, column: 11, scope: !851)
!902 = !DILocation(line: 227, column: 11, scope: !851, atomGroup: 3, atomRank: 2)
!903 = !DILocation(line: 227, column: 11, scope: !851, atomGroup: 3, atomRank: 1)
!904 = distinct !DIAssignID()
!905 = !DILocation(line: 228, column: 24, scope: !851)
!906 = !DILocation(line: 228, column: 9, scope: !851)
!907 = !DILocation(line: 228, column: 11, scope: !851)
!908 = !DILocation(line: 228, column: 11, scope: !851, atomGroup: 4, atomRank: 2)
!909 = !DILocation(line: 228, column: 11, scope: !851, atomGroup: 4, atomRank: 1)
!910 = distinct !DIAssignID()
!911 = !DILocation(line: 229, column: 24, scope: !851)
!912 = !DILocation(line: 229, column: 9, scope: !851)
!913 = !DILocation(line: 229, column: 11, scope: !851)
!914 = !DILocation(line: 229, column: 11, scope: !851, atomGroup: 5, atomRank: 2)
!915 = !DILocation(line: 229, column: 11, scope: !851, atomGroup: 5, atomRank: 1)
!916 = distinct !DIAssignID()
!917 = !DILocation(line: 230, column: 18, scope: !851)
!918 = !DILocation(line: 230, column: 35, scope: !851)
!919 = !DILocation(line: 230, column: 33, scope: !851)
!920 = !DILocation(line: 230, column: 26, scope: !851, atomGroup: 6, atomRank: 2)
!921 = !DILocation(line: 231, column: 13, scope: !922, atomGroup: 7, atomRank: 2)
!922 = distinct !DILexicalBlock(scope: !851, file: !11, line: 231, column: 9)
!923 = !DILocation(line: 231, column: 13, scope: !922, atomGroup: 7, atomRank: 1)
!924 = !DILocation(line: 234, column: 29, scope: !851)
!925 = !DILocation(line: 234, column: 19, scope: !851, atomGroup: 9, atomRank: 2)
!926 = !DILocation(line: 234, column: 13, scope: !851, atomGroup: 9, atomRank: 1)
!927 = distinct !DIAssignID()
!928 = !DILocation(line: 235, column: 29, scope: !851)
!929 = !DILocation(line: 235, column: 19, scope: !851, atomGroup: 10, atomRank: 2)
!930 = !DILocation(line: 235, column: 11, scope: !851)
!931 = !DILocation(line: 235, column: 13, scope: !851, atomGroup: 10, atomRank: 1)
!932 = distinct !DIAssignID()
!933 = !DILocation(line: 236, column: 29, scope: !851)
!934 = !DILocation(line: 236, column: 19, scope: !851, atomGroup: 11, atomRank: 2)
!935 = !DILocation(line: 236, column: 11, scope: !851)
!936 = !DILocation(line: 236, column: 13, scope: !851, atomGroup: 11, atomRank: 1)
!937 = distinct !DIAssignID()
!938 = !DILocation(line: 237, column: 5, scope: !851)
!939 = !DILocation(line: 238, column: 5, scope: !851)
!940 = !DILocation(line: 239, column: 5, scope: !851)
!941 = !DILocation(line: 240, column: 28, scope: !851)
!942 = !DILocation(line: 240, column: 11, scope: !851)
!943 = !DILocation(line: 240, column: 19, scope: !851)
!944 = !DILocation(line: 240, column: 19, scope: !851, atomGroup: 12, atomRank: 2)
!945 = !DILocation(line: 240, column: 19, scope: !851, atomGroup: 12, atomRank: 1)
!946 = !DILocation(line: 241, column: 28, scope: !851)
!947 = !DILocation(line: 241, column: 17, scope: !851)
!948 = !DILocation(line: 241, column: 19, scope: !851)
!949 = !DILocation(line: 241, column: 19, scope: !851, atomGroup: 13, atomRank: 2)
!950 = !DILocation(line: 241, column: 19, scope: !851, atomGroup: 13, atomRank: 1)
!951 = !DILocation(line: 242, column: 28, scope: !851)
!952 = !DILocation(line: 242, column: 17, scope: !851)
!953 = !DILocation(line: 242, column: 19, scope: !851)
!954 = !DILocation(line: 242, column: 19, scope: !851, atomGroup: 14, atomRank: 2)
!955 = !DILocation(line: 242, column: 19, scope: !851, atomGroup: 14, atomRank: 1)
!956 = !DILocation(line: 243, column: 30, scope: !851)
!957 = !DILocation(line: 243, column: 11, scope: !851)
!958 = !DILocation(line: 243, column: 20, scope: !851)
!959 = !DILocation(line: 243, column: 20, scope: !851, atomGroup: 15, atomRank: 2)
!960 = !DILocation(line: 243, column: 20, scope: !851, atomGroup: 15, atomRank: 1)
!961 = !DILocation(line: 244, column: 30, scope: !851)
!962 = !DILocation(line: 244, column: 18, scope: !851)
!963 = !DILocation(line: 244, column: 20, scope: !851)
!964 = !DILocation(line: 244, column: 20, scope: !851, atomGroup: 16, atomRank: 2)
!965 = !DILocation(line: 244, column: 20, scope: !851, atomGroup: 16, atomRank: 1)
!966 = !DILocation(line: 245, column: 30, scope: !851)
!967 = !DILocation(line: 245, column: 18, scope: !851)
!968 = !DILocation(line: 245, column: 20, scope: !851)
!969 = !DILocation(line: 245, column: 20, scope: !851, atomGroup: 17, atomRank: 2)
!970 = !DILocation(line: 245, column: 20, scope: !851, atomGroup: 17, atomRank: 1)
!971 = !DILocation(line: 246, column: 16, scope: !972, atomGroup: 18, atomRank: 2)
!972 = distinct !DILexicalBlock(scope: !851, file: !11, line: 246, column: 9)
!973 = !DILocation(line: 246, column: 16, scope: !972, atomGroup: 18, atomRank: 1)
!974 = !DILocation(line: 247, column: 13, scope: !975, atomGroup: 19, atomRank: 2)
!975 = distinct !DILexicalBlock(scope: !972, file: !11, line: 246, column: 28)
!976 = !DILocation(line: 248, column: 25, scope: !975)
!977 = !DILocation(line: 248, column: 41, scope: !975)
!978 = !DILocation(line: 248, column: 31, scope: !975)
!979 = !DILocation(line: 248, column: 27, scope: !975, atomGroup: 20, atomRank: 2)
!980 = !DILocation(line: 248, column: 19, scope: !975, atomGroup: 20, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 249, column: 25, scope: !975)
!983 = !DILocation(line: 249, column: 41, scope: !975)
!984 = !DILocation(line: 249, column: 31, scope: !975)
!985 = !DILocation(line: 249, column: 27, scope: !975, atomGroup: 21, atomRank: 2)
!986 = !DILocation(line: 249, column: 17, scope: !975)
!987 = !DILocation(line: 249, column: 19, scope: !975, atomGroup: 21, atomRank: 1)
!988 = distinct !DIAssignID()
!989 = !DILocation(line: 250, column: 25, scope: !975)
!990 = !DILocation(line: 250, column: 41, scope: !975)
!991 = !DILocation(line: 250, column: 31, scope: !975)
!992 = !DILocation(line: 250, column: 27, scope: !975, atomGroup: 22, atomRank: 2)
!993 = !DILocation(line: 250, column: 17, scope: !975)
!994 = !DILocation(line: 250, column: 19, scope: !975, atomGroup: 22, atomRank: 1)
!995 = distinct !DIAssignID()
!996 = !DILocation(line: 251, column: 9, scope: !975)
!997 = !DILocation(line: 0, scope: !10, inlinedAt: !998)
!998 = distinct !DILocation(line: 252, column: 9, scope: !975)
!999 = !DILocation(line: 22, column: 13, scope: !10, inlinedAt: !998, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 23, column: 25, scope: !10, inlinedAt: !998)
!1001 = !DILocation(line: 23, column: 20, scope: !10, inlinedAt: !998, atomGroup: 2, atomRank: 2)
!1002 = !DILocation(line: 23, column: 12, scope: !10, inlinedAt: !998, atomGroup: 2, atomRank: 1)
!1003 = distinct !DIAssignID()
!1004 = !DILocation(line: 24, column: 25, scope: !10, inlinedAt: !998)
!1005 = !DILocation(line: 24, column: 20, scope: !10, inlinedAt: !998, atomGroup: 3, atomRank: 2)
!1006 = !DILocation(line: 24, column: 10, scope: !10, inlinedAt: !998)
!1007 = !DILocation(line: 24, column: 12, scope: !10, inlinedAt: !998, atomGroup: 3, atomRank: 1)
!1008 = distinct !DIAssignID()
!1009 = !DILocation(line: 25, column: 25, scope: !10, inlinedAt: !998)
!1010 = !DILocation(line: 25, column: 20, scope: !10, inlinedAt: !998, atomGroup: 4, atomRank: 2)
!1011 = !DILocation(line: 25, column: 10, scope: !10, inlinedAt: !998)
!1012 = !DILocation(line: 25, column: 12, scope: !10, inlinedAt: !998, atomGroup: 4, atomRank: 1)
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 253, column: 9, scope: !975)
!1015 = !DILocation(line: 254, column: 20, scope: !975)
!1016 = !DILocation(line: 254, column: 9, scope: !975)
!1017 = !DILocation(line: 255, column: 40, scope: !975)
!1018 = !DILocation(line: 255, column: 23, scope: !975)
!1019 = !DILocation(line: 255, column: 23, scope: !975, atomGroup: 23, atomRank: 2)
!1020 = !DILocation(line: 255, column: 23, scope: !975, atomGroup: 23, atomRank: 1)
!1021 = !DILocation(line: 256, column: 40, scope: !975)
!1022 = !DILocation(line: 256, column: 23, scope: !975)
!1023 = !DILocation(line: 256, column: 23, scope: !975, atomGroup: 24, atomRank: 2)
!1024 = !DILocation(line: 256, column: 23, scope: !975, atomGroup: 24, atomRank: 1)
!1025 = !DILocation(line: 257, column: 40, scope: !975)
!1026 = !DILocation(line: 257, column: 23, scope: !975)
!1027 = !DILocation(line: 257, column: 23, scope: !975, atomGroup: 25, atomRank: 2)
!1028 = !DILocation(line: 257, column: 23, scope: !975, atomGroup: 25, atomRank: 1)
!1029 = !DILocation(line: 258, column: 42, scope: !975)
!1030 = !DILocation(line: 258, column: 24, scope: !975)
!1031 = !DILocation(line: 258, column: 24, scope: !975, atomGroup: 26, atomRank: 2)
!1032 = !DILocation(line: 258, column: 24, scope: !975, atomGroup: 26, atomRank: 1)
!1033 = !DILocation(line: 259, column: 42, scope: !975)
!1034 = !DILocation(line: 259, column: 24, scope: !975)
!1035 = !DILocation(line: 259, column: 24, scope: !975, atomGroup: 27, atomRank: 2)
!1036 = !DILocation(line: 259, column: 24, scope: !975, atomGroup: 27, atomRank: 1)
!1037 = !DILocation(line: 260, column: 42, scope: !975)
!1038 = !DILocation(line: 260, column: 24, scope: !975)
!1039 = !DILocation(line: 260, column: 24, scope: !975, atomGroup: 28, atomRank: 2)
!1040 = !DILocation(line: 260, column: 24, scope: !975, atomGroup: 28, atomRank: 1)
!1041 = !DILocation(line: 261, column: 5, scope: !975)
!1042 = !DILocation(line: 262, column: 1, scope: !851)
!1043 = !DILocation(line: 262, column: 1, scope: !851, atomGroup: 29, atomRank: 1)
!1044 = !DISubprogram(name: "Mathf_Sqrt", scope: !11, file: !11, line: 17, type: !1045, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubroutineType(types: !1046)
!1046 = !{!24, !24}
!1047 = distinct !DISubprogram(name: "Rigid_Stub267390", scope: !11, file: !11, line: 265, type: !483, scopeLine: 265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1048 = !DILocation(line: 266, column: 1, scope: !1047, atomGroup: 1, atomRank: 1)
!1049 = distinct !DISubprogram(name: "Rigid_Step", scope: !11, file: !11, line: 269, type: !586, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1050, keyInstructions: true)
!1050 = !{!1051, !1052, !1053, !1054, !1055, !1056, !1057}
!1051 = !DILocalVariable(name: "body", arg: 1, scope: !1049, file: !11, line: 269, type: !489)
!1052 = !DILocalVariable(name: "dt", arg: 2, scope: !1049, file: !11, line: 269, type: !24)
!1053 = !DILocalVariable(name: "pos", scope: !1049, file: !11, line: 270, type: !15)
!1054 = !DILocalVariable(name: "angle", scope: !1049, file: !11, line: 271, type: !15)
!1055 = !DILocalVariable(name: "rot", scope: !1049, file: !11, line: 272, type: !96)
!1056 = !DILocalVariable(name: "skew", scope: !1049, file: !11, line: 273, type: !96)
!1057 = !DILocalVariable(name: "delta", scope: !1049, file: !11, line: 274, type: !96)
!1058 = distinct !DIAssignID()
!1059 = !DILocation(line: 0, scope: !405, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 286, column: 5, scope: !1049)
!1061 = distinct !DIAssignID()
!1062 = distinct !DIAssignID()
!1063 = distinct !DIAssignID()
!1064 = !DILocation(line: 0, scope: !1049)
!1065 = !DILocation(line: 0, scope: !92, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 283, column: 5, scope: !1049)
!1067 = distinct !DIAssignID()
!1068 = distinct !DIAssignID()
!1069 = distinct !DIAssignID()
!1070 = !DILocation(line: 270, column: 5, scope: !1049)
!1071 = !DILocation(line: 272, column: 5, scope: !1049)
!1072 = !DILocation(line: 273, column: 5, scope: !1049)
!1073 = !DILocation(line: 274, column: 5, scope: !1049)
!1074 = !DILocation(line: 276, column: 5, scope: !1049)
!1075 = !DILocation(line: 277, column: 19, scope: !1049)
!1076 = !DILocation(line: 277, column: 23, scope: !1049)
!1077 = !DILocation(line: 277, column: 38, scope: !1049)
!1078 = !DILocation(line: 277, column: 42, scope: !1049)
!1079 = !DILocation(line: 277, column: 30, scope: !1049)
!1080 = !DILocation(line: 277, column: 25, scope: !1049, atomGroup: 1, atomRank: 2)
!1081 = !DILocation(line: 277, column: 11, scope: !1049, atomGroup: 1, atomRank: 1)
!1082 = distinct !DIAssignID()
!1083 = !DILocation(line: 278, column: 23, scope: !1049)
!1084 = !DILocation(line: 278, column: 42, scope: !1049)
!1085 = !DILocation(line: 278, column: 30, scope: !1049)
!1086 = !DILocation(line: 278, column: 25, scope: !1049, atomGroup: 2, atomRank: 2)
!1087 = !DILocation(line: 278, column: 9, scope: !1049)
!1088 = !DILocation(line: 278, column: 11, scope: !1049, atomGroup: 2, atomRank: 1)
!1089 = distinct !DIAssignID()
!1090 = !DILocation(line: 279, column: 23, scope: !1049)
!1091 = !DILocation(line: 279, column: 42, scope: !1049)
!1092 = !DILocation(line: 279, column: 30, scope: !1049)
!1093 = !DILocation(line: 279, column: 25, scope: !1049, atomGroup: 3, atomRank: 2)
!1094 = !DILocation(line: 279, column: 9, scope: !1049)
!1095 = !DILocation(line: 279, column: 11, scope: !1049, atomGroup: 3, atomRank: 1)
!1096 = distinct !DIAssignID()
!1097 = !DILocation(line: 280, column: 26, scope: !1049)
!1098 = !DILocation(line: 280, column: 33, scope: !1049)
!1099 = !DILocation(line: 280, column: 18, scope: !1049, atomGroup: 4, atomRank: 2)
!1100 = !DILocation(line: 281, column: 33, scope: !1049)
!1101 = !DILocation(line: 281, column: 18, scope: !1049, atomGroup: 5, atomRank: 2)
!1102 = !DILocation(line: 282, column: 33, scope: !1049)
!1103 = !DILocation(line: 282, column: 18, scope: !1049, atomGroup: 6, atomRank: 2)
!1104 = !DILocation(line: 37, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 1, atomRank: 1)
!1105 = distinct !DIAssignID()
!1106 = !DILocation(line: 38, column: 5, scope: !92, inlinedAt: !1066)
!1107 = !DILocation(line: 38, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 2, atomRank: 1)
!1108 = distinct !DIAssignID()
!1109 = !DILocation(line: 39, column: 20, scope: !92, inlinedAt: !1066, atomGroup: 3, atomRank: 2)
!1110 = !DILocation(line: 39, column: 5, scope: !92, inlinedAt: !1066)
!1111 = !DILocation(line: 39, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 3, atomRank: 1)
!1112 = distinct !DIAssignID()
!1113 = !DILocation(line: 40, column: 20, scope: !92, inlinedAt: !1066, atomGroup: 4, atomRank: 2)
!1114 = !DILocation(line: 40, column: 5, scope: !92, inlinedAt: !1066)
!1115 = !DILocation(line: 40, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 4, atomRank: 1)
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 41, column: 5, scope: !92, inlinedAt: !1066)
!1118 = !DILocation(line: 41, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 5, atomRank: 1)
!1119 = distinct !DIAssignID()
!1120 = !DILocation(line: 42, column: 5, scope: !92, inlinedAt: !1066)
!1121 = !DILocation(line: 42, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 6, atomRank: 1)
!1122 = distinct !DIAssignID()
!1123 = !DILocation(line: 43, column: 5, scope: !92, inlinedAt: !1066)
!1124 = !DILocation(line: 43, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 7, atomRank: 1)
!1125 = distinct !DIAssignID()
!1126 = !DILocation(line: 44, column: 20, scope: !92, inlinedAt: !1066, atomGroup: 8, atomRank: 2)
!1127 = !DILocation(line: 44, column: 5, scope: !92, inlinedAt: !1066)
!1128 = !DILocation(line: 44, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 8, atomRank: 1)
!1129 = distinct !DIAssignID()
!1130 = !DILocation(line: 45, column: 5, scope: !92, inlinedAt: !1066)
!1131 = !DILocation(line: 45, column: 18, scope: !92, inlinedAt: !1066, atomGroup: 9, atomRank: 1)
!1132 = distinct !DIAssignID()
!1133 = !DILocation(line: 284, column: 29, scope: !1049)
!1134 = !DILocation(line: 284, column: 5, scope: !1049)
!1135 = !DILocation(line: 0, scope: !262, inlinedAt: !1136)
!1136 = distinct !DILocation(line: 285, column: 5, scope: !1049)
!1137 = distinct !DIAssignID()
!1138 = !DILocation(line: 64, column: 5, scope: !262, inlinedAt: !1136)
!1139 = distinct !DIAssignID()
!1140 = !DILocation(line: 65, column: 5, scope: !262, inlinedAt: !1136)
!1141 = distinct !DIAssignID()
!1142 = !DILocation(line: 66, column: 20, scope: !262, inlinedAt: !1136)
!1143 = !DILocation(line: 66, column: 33, scope: !262, inlinedAt: !1136)
!1144 = !DILocation(line: 66, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 4, atomRank: 2)
!1145 = !DILocation(line: 66, column: 5, scope: !262, inlinedAt: !1136)
!1146 = distinct !DIAssignID()
!1147 = !DILocation(line: 67, column: 20, scope: !262, inlinedAt: !1136)
!1148 = !DILocation(line: 67, column: 33, scope: !262, inlinedAt: !1136)
!1149 = !DILocation(line: 67, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 5, atomRank: 2)
!1150 = !DILocation(line: 67, column: 5, scope: !262, inlinedAt: !1136)
!1151 = distinct !DIAssignID()
!1152 = !DILocation(line: 68, column: 20, scope: !262, inlinedAt: !1136)
!1153 = !DILocation(line: 68, column: 33, scope: !262, inlinedAt: !1136)
!1154 = !DILocation(line: 68, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 6, atomRank: 2)
!1155 = !DILocation(line: 68, column: 5, scope: !262, inlinedAt: !1136)
!1156 = distinct !DIAssignID()
!1157 = !DILocation(line: 69, column: 20, scope: !262, inlinedAt: !1136)
!1158 = !DILocation(line: 69, column: 33, scope: !262, inlinedAt: !1136)
!1159 = !DILocation(line: 69, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 7, atomRank: 2)
!1160 = !DILocation(line: 69, column: 5, scope: !262, inlinedAt: !1136)
!1161 = distinct !DIAssignID()
!1162 = !DILocation(line: 70, column: 20, scope: !262, inlinedAt: !1136)
!1163 = !DILocation(line: 70, column: 33, scope: !262, inlinedAt: !1136)
!1164 = !DILocation(line: 70, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 8, atomRank: 2)
!1165 = !DILocation(line: 70, column: 5, scope: !262, inlinedAt: !1136)
!1166 = distinct !DIAssignID()
!1167 = !DILocation(line: 71, column: 20, scope: !262, inlinedAt: !1136)
!1168 = !DILocation(line: 71, column: 33, scope: !262, inlinedAt: !1136)
!1169 = !DILocation(line: 71, column: 31, scope: !262, inlinedAt: !1136, atomGroup: 9, atomRank: 2)
!1170 = !DILocation(line: 71, column: 5, scope: !262, inlinedAt: !1136)
!1171 = distinct !DIAssignID()
!1172 = !DILocation(line: 90, column: 5, scope: !405, inlinedAt: !1060)
!1173 = !DILocation(line: 91, column: 5, scope: !405, inlinedAt: !1060)
!1174 = !DILocation(line: 92, column: 5, scope: !405, inlinedAt: !1060)
!1175 = !DILocation(line: 94, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 1, atomRank: 1)
!1176 = distinct !DIAssignID()
!1177 = !DILocation(line: 95, column: 7, scope: !405, inlinedAt: !1060)
!1178 = !DILocation(line: 95, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 2, atomRank: 1)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 96, column: 7, scope: !405, inlinedAt: !1060)
!1181 = !DILocation(line: 96, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 3, atomRank: 1)
!1182 = distinct !DIAssignID()
!1183 = !DILocation(line: 97, column: 5, scope: !405, inlinedAt: !1060)
!1184 = !DILocation(line: 98, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 4, atomRank: 2)
!1185 = !DILocation(line: 98, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 4, atomRank: 1)
!1186 = distinct !DIAssignID()
!1187 = !DILocation(line: 99, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 5, atomRank: 2)
!1188 = !DILocation(line: 99, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 5, atomRank: 1)
!1189 = distinct !DIAssignID()
!1190 = !DILocation(line: 100, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 6, atomRank: 2)
!1191 = !DILocation(line: 100, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 6, atomRank: 1)
!1192 = distinct !DIAssignID()
!1193 = !DILocation(line: 101, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 7, atomRank: 1)
!1194 = distinct !DIAssignID()
!1195 = !DILocation(line: 102, column: 7, scope: !405, inlinedAt: !1060)
!1196 = !DILocation(line: 102, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 8, atomRank: 1)
!1197 = distinct !DIAssignID()
!1198 = !DILocation(line: 103, column: 7, scope: !405, inlinedAt: !1060)
!1199 = !DILocation(line: 103, column: 9, scope: !405, inlinedAt: !1060, atomGroup: 9, atomRank: 1)
!1200 = distinct !DIAssignID()
!1201 = !DILocation(line: 104, column: 5, scope: !405, inlinedAt: !1060)
!1202 = !DILocation(line: 105, column: 5, scope: !405, inlinedAt: !1060)
!1203 = !DILocation(line: 106, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 10, atomRank: 2)
!1204 = !DILocation(line: 106, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 10, atomRank: 1)
!1205 = distinct !DIAssignID()
!1206 = !DILocation(line: 107, column: 20, scope: !405, inlinedAt: !1060)
!1207 = !DILocation(line: 107, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 11, atomRank: 2)
!1208 = !DILocation(line: 107, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 11, atomRank: 1)
!1209 = distinct !DIAssignID()
!1210 = !DILocation(line: 108, column: 20, scope: !405, inlinedAt: !1060)
!1211 = !DILocation(line: 108, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 12, atomRank: 2)
!1212 = !DILocation(line: 108, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 12, atomRank: 1)
!1213 = distinct !DIAssignID()
!1214 = !DILocation(line: 109, column: 5, scope: !405, inlinedAt: !1060)
!1215 = !DILocation(line: 110, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 13, atomRank: 2)
!1216 = !DILocation(line: 110, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 13, atomRank: 1)
!1217 = distinct !DIAssignID()
!1218 = !DILocation(line: 111, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 14, atomRank: 2)
!1219 = !DILocation(line: 111, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 14, atomRank: 1)
!1220 = distinct !DIAssignID()
!1221 = !DILocation(line: 112, column: 20, scope: !405, inlinedAt: !1060, atomGroup: 15, atomRank: 2)
!1222 = !DILocation(line: 112, column: 16, scope: !405, inlinedAt: !1060, atomGroup: 15, atomRank: 1)
!1223 = distinct !DIAssignID()
!1224 = !DILocation(line: 113, column: 1, scope: !405, inlinedAt: !1060)
!1225 = !DILocation(line: 287, column: 5, scope: !1049)
!1226 = !DILocation(line: 288, column: 5, scope: !1049)
!1227 = !DILocation(line: 289, column: 1, scope: !1049)
!1228 = !DILocation(line: 289, column: 1, scope: !1049, atomGroup: 7, atomRank: 1)
!1229 = !DISubprogram(name: "Vec4_Copy", scope: !11, file: !11, line: 9, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1230 = !DISubprogram(name: "Mtx_Copy", scope: !11, file: !11, line: 15, type: !1231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1231 = !DISubroutineType(types: !1232)
!1232 = !{null, !677, !677}
!1233 = distinct !DISubprogram(name: "Rigid_SetTransform", scope: !11, file: !11, line: 292, type: !1234, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1236, keyInstructions: true)
!1234 = !DISubroutineType(types: !1235)
!1235 = !{null, !489, !14, !677}
!1236 = !{!1237, !1238, !1239}
!1237 = !DILocalVariable(name: "body", arg: 1, scope: !1233, file: !11, line: 292, type: !489)
!1238 = !DILocalVariable(name: "pos", arg: 2, scope: !1233, file: !11, line: 292, type: !14)
!1239 = !DILocalVariable(name: "rot", arg: 3, scope: !1233, file: !11, line: 292, type: !677)
!1240 = !DILocation(line: 0, scope: !1233)
!1241 = !DILocation(line: 293, column: 22, scope: !1233)
!1242 = !DILocation(line: 293, column: 5, scope: !1233)
!1243 = !DILocation(line: 294, column: 21, scope: !1233)
!1244 = !DILocation(line: 294, column: 5, scope: !1233)
!1245 = !DILocation(line: 295, column: 22, scope: !1233)
!1246 = !DILocation(line: 295, column: 5, scope: !1233)
!1247 = !DILocation(line: 296, column: 21, scope: !1233)
!1248 = !DILocation(line: 296, column: 5, scope: !1233)
!1249 = !DILocation(line: 297, column: 11, scope: !1233)
!1250 = !DILocation(line: 297, column: 17, scope: !1233, atomGroup: 1, atomRank: 1)
!1251 = !DILocation(line: 298, column: 15, scope: !1233)
!1252 = !DILocation(line: 298, column: 17, scope: !1233, atomGroup: 2, atomRank: 1)
!1253 = !DILocation(line: 299, column: 15, scope: !1233)
!1254 = !DILocation(line: 299, column: 17, scope: !1233, atomGroup: 3, atomRank: 1)
!1255 = !DILocation(line: 300, column: 15, scope: !1233)
!1256 = !DILocation(line: 300, column: 17, scope: !1233, atomGroup: 4, atomRank: 1)
!1257 = !DILocation(line: 301, column: 11, scope: !1233)
!1258 = !DILocation(line: 301, column: 19, scope: !1233, atomGroup: 5, atomRank: 1)
!1259 = !DILocation(line: 302, column: 17, scope: !1233)
!1260 = !DILocation(line: 302, column: 19, scope: !1233, atomGroup: 6, atomRank: 1)
!1261 = !DILocation(line: 303, column: 17, scope: !1233)
!1262 = !DILocation(line: 303, column: 19, scope: !1233, atomGroup: 7, atomRank: 1)
!1263 = !DILocation(line: 304, column: 17, scope: !1233)
!1264 = !DILocation(line: 304, column: 19, scope: !1233, atomGroup: 8, atomRank: 1)
!1265 = !DILocation(line: 305, column: 11, scope: !1233)
!1266 = !DILocation(line: 305, column: 20, scope: !1233, atomGroup: 9, atomRank: 1)
!1267 = !DILocation(line: 306, column: 18, scope: !1233)
!1268 = !DILocation(line: 306, column: 20, scope: !1233, atomGroup: 10, atomRank: 1)
!1269 = !DILocation(line: 307, column: 18, scope: !1233)
!1270 = !DILocation(line: 307, column: 20, scope: !1233, atomGroup: 11, atomRank: 1)
!1271 = !DILocation(line: 308, column: 18, scope: !1233)
!1272 = !DILocation(line: 308, column: 20, scope: !1233, atomGroup: 12, atomRank: 1)
!1273 = !DILocation(line: 309, column: 11, scope: !1233)
!1274 = !DILocation(line: 309, column: 20, scope: !1233, atomGroup: 13, atomRank: 1)
!1275 = !DILocation(line: 310, column: 18, scope: !1233)
!1276 = !DILocation(line: 310, column: 20, scope: !1233, atomGroup: 14, atomRank: 1)
!1277 = !DILocation(line: 311, column: 18, scope: !1233)
!1278 = !DILocation(line: 311, column: 20, scope: !1233, atomGroup: 15, atomRank: 1)
!1279 = !DILocation(line: 312, column: 18, scope: !1233)
!1280 = !DILocation(line: 312, column: 20, scope: !1233, atomGroup: 16, atomRank: 1)
!1281 = !DILocation(line: 313, column: 11, scope: !1233)
!1282 = !DILocation(line: 313, column: 24, scope: !1233, atomGroup: 17, atomRank: 1)
!1283 = !DILocation(line: 314, column: 22, scope: !1233)
!1284 = !DILocation(line: 314, column: 24, scope: !1233, atomGroup: 18, atomRank: 1)
!1285 = !DILocation(line: 315, column: 22, scope: !1233)
!1286 = !DILocation(line: 315, column: 24, scope: !1233, atomGroup: 19, atomRank: 1)
!1287 = !DILocation(line: 316, column: 22, scope: !1233)
!1288 = !DILocation(line: 316, column: 24, scope: !1233, atomGroup: 20, atomRank: 1)
!1289 = !DILocation(line: 317, column: 11, scope: !1233)
!1290 = !DILocation(line: 317, column: 17, scope: !1233, atomGroup: 21, atomRank: 1)
!1291 = !DILocation(line: 318, column: 1, scope: !1233, atomGroup: 22, atomRank: 1)
!1292 = distinct !DISubprogram(name: "Rigid_SetTransform2", scope: !11, file: !11, line: 321, type: !1234, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1293, keyInstructions: true)
!1293 = !{!1294, !1295, !1296}
!1294 = !DILocalVariable(name: "body", arg: 1, scope: !1292, file: !11, line: 321, type: !489)
!1295 = !DILocalVariable(name: "pos", arg: 2, scope: !1292, file: !11, line: 321, type: !14)
!1296 = !DILocalVariable(name: "rot", arg: 3, scope: !1292, file: !11, line: 321, type: !677)
!1297 = !DILocation(line: 0, scope: !1292)
!1298 = !DILocation(line: 0, scope: !1233, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 322, column: 5, scope: !1292)
!1300 = !DILocation(line: 293, column: 22, scope: !1233, inlinedAt: !1299)
!1301 = !DILocation(line: 293, column: 5, scope: !1233, inlinedAt: !1299)
!1302 = !DILocation(line: 294, column: 21, scope: !1233, inlinedAt: !1299)
!1303 = !DILocation(line: 294, column: 5, scope: !1233, inlinedAt: !1299)
!1304 = !DILocation(line: 295, column: 22, scope: !1233, inlinedAt: !1299)
!1305 = !DILocation(line: 295, column: 5, scope: !1233, inlinedAt: !1299)
!1306 = !DILocation(line: 296, column: 21, scope: !1233, inlinedAt: !1299)
!1307 = !DILocation(line: 296, column: 5, scope: !1233, inlinedAt: !1299)
!1308 = !DILocation(line: 297, column: 11, scope: !1233, inlinedAt: !1299)
!1309 = !DILocation(line: 297, column: 17, scope: !1233, inlinedAt: !1299, atomGroup: 1, atomRank: 1)
!1310 = !DILocation(line: 298, column: 15, scope: !1233, inlinedAt: !1299)
!1311 = !DILocation(line: 298, column: 17, scope: !1233, inlinedAt: !1299, atomGroup: 2, atomRank: 1)
!1312 = !DILocation(line: 299, column: 15, scope: !1233, inlinedAt: !1299)
!1313 = !DILocation(line: 299, column: 17, scope: !1233, inlinedAt: !1299, atomGroup: 3, atomRank: 1)
!1314 = !DILocation(line: 300, column: 15, scope: !1233, inlinedAt: !1299)
!1315 = !DILocation(line: 300, column: 17, scope: !1233, inlinedAt: !1299, atomGroup: 4, atomRank: 1)
!1316 = !DILocation(line: 301, column: 11, scope: !1233, inlinedAt: !1299)
!1317 = !DILocation(line: 301, column: 19, scope: !1233, inlinedAt: !1299, atomGroup: 5, atomRank: 1)
!1318 = !DILocation(line: 302, column: 17, scope: !1233, inlinedAt: !1299)
!1319 = !DILocation(line: 302, column: 19, scope: !1233, inlinedAt: !1299, atomGroup: 6, atomRank: 1)
!1320 = !DILocation(line: 303, column: 17, scope: !1233, inlinedAt: !1299)
!1321 = !DILocation(line: 303, column: 19, scope: !1233, inlinedAt: !1299, atomGroup: 7, atomRank: 1)
!1322 = !DILocation(line: 304, column: 17, scope: !1233, inlinedAt: !1299)
!1323 = !DILocation(line: 304, column: 19, scope: !1233, inlinedAt: !1299, atomGroup: 8, atomRank: 1)
!1324 = !DILocation(line: 305, column: 11, scope: !1233, inlinedAt: !1299)
!1325 = !DILocation(line: 305, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 9, atomRank: 1)
!1326 = !DILocation(line: 306, column: 18, scope: !1233, inlinedAt: !1299)
!1327 = !DILocation(line: 306, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 10, atomRank: 1)
!1328 = !DILocation(line: 307, column: 18, scope: !1233, inlinedAt: !1299)
!1329 = !DILocation(line: 307, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 11, atomRank: 1)
!1330 = !DILocation(line: 308, column: 18, scope: !1233, inlinedAt: !1299)
!1331 = !DILocation(line: 308, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 12, atomRank: 1)
!1332 = !DILocation(line: 309, column: 11, scope: !1233, inlinedAt: !1299)
!1333 = !DILocation(line: 309, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 13, atomRank: 1)
!1334 = !DILocation(line: 310, column: 18, scope: !1233, inlinedAt: !1299)
!1335 = !DILocation(line: 310, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 14, atomRank: 1)
!1336 = !DILocation(line: 311, column: 18, scope: !1233, inlinedAt: !1299)
!1337 = !DILocation(line: 311, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 15, atomRank: 1)
!1338 = !DILocation(line: 312, column: 18, scope: !1233, inlinedAt: !1299)
!1339 = !DILocation(line: 312, column: 20, scope: !1233, inlinedAt: !1299, atomGroup: 16, atomRank: 1)
!1340 = !DILocation(line: 313, column: 11, scope: !1233, inlinedAt: !1299)
!1341 = !DILocation(line: 313, column: 24, scope: !1233, inlinedAt: !1299, atomGroup: 17, atomRank: 1)
!1342 = !DILocation(line: 314, column: 22, scope: !1233, inlinedAt: !1299)
!1343 = !DILocation(line: 314, column: 24, scope: !1233, inlinedAt: !1299, atomGroup: 18, atomRank: 1)
!1344 = !DILocation(line: 315, column: 22, scope: !1233, inlinedAt: !1299)
!1345 = !DILocation(line: 315, column: 24, scope: !1233, inlinedAt: !1299, atomGroup: 19, atomRank: 1)
!1346 = !DILocation(line: 316, column: 22, scope: !1233, inlinedAt: !1299)
!1347 = !DILocation(line: 316, column: 24, scope: !1233, inlinedAt: !1299, atomGroup: 20, atomRank: 1)
!1348 = !DILocation(line: 317, column: 11, scope: !1233, inlinedAt: !1299)
!1349 = !DILocation(line: 317, column: 17, scope: !1233, inlinedAt: !1299, atomGroup: 21, atomRank: 1)
!1350 = !DILocation(line: 323, column: 1, scope: !1292, atomGroup: 1, atomRank: 1)
!1351 = distinct !DISubprogram(name: "Rigid_BeginFrame", scope: !11, file: !11, line: 326, type: !735, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1352, keyInstructions: true)
!1352 = !{!1353}
!1353 = !DILocalVariable(name: "body", arg: 1, scope: !1351, file: !11, line: 326, type: !489)
!1354 = !DILocation(line: 0, scope: !1351)
!1355 = !DILocation(line: 327, column: 29, scope: !1351, atomGroup: 1, atomRank: 2)
!1356 = !DILocation(line: 327, column: 11, scope: !1351)
!1357 = !DILocation(line: 327, column: 21, scope: !1351, atomGroup: 1, atomRank: 1)
!1358 = !DILocation(line: 328, column: 22, scope: !1351)
!1359 = !DILocation(line: 328, column: 38, scope: !1351)
!1360 = !DILocation(line: 328, column: 5, scope: !1351)
!1361 = !DILocation(line: 329, column: 21, scope: !1351)
!1362 = !DILocation(line: 329, column: 37, scope: !1351)
!1363 = !DILocation(line: 329, column: 5, scope: !1351)
!1364 = !DILocation(line: 330, column: 17, scope: !1351)
!1365 = !DILocation(line: 330, column: 17, scope: !1351, atomGroup: 2, atomRank: 2)
!1366 = !DILocation(line: 330, column: 17, scope: !1351, atomGroup: 2, atomRank: 1)
!1367 = !DILocation(line: 331, column: 11, scope: !1351)
!1368 = !DILocation(line: 331, column: 18, scope: !1351, atomGroup: 3, atomRank: 1)
!1369 = !DILocation(line: 332, column: 1, scope: !1351, atomGroup: 4, atomRank: 1)
!1370 = distinct !DISubprogram(name: "Rigid_SetVelocity", scope: !11, file: !11, line: 335, type: !487, scopeLine: 335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1371, keyInstructions: true)
!1371 = !{!1372, !1373, !1374, !1375, !1376, !1377}
!1372 = !DILocalVariable(name: "body", arg: 1, scope: !1370, file: !11, line: 335, type: !489)
!1373 = !DILocalVariable(name: "vel", arg: 2, scope: !1370, file: !11, line: 335, type: !14)
!1374 = !DILocalVariable(name: "angVel", arg: 3, scope: !1370, file: !11, line: 335, type: !14)
!1375 = !DILocalVariable(name: "a", scope: !1370, file: !11, line: 336, type: !15)
!1376 = !DILocalVariable(name: "b", scope: !1370, file: !11, line: 337, type: !15)
!1377 = !DILocalVariable(name: "w", scope: !1370, file: !11, line: 338, type: !15)
!1378 = distinct !DIAssignID()
!1379 = !DILocation(line: 0, scope: !1370)
!1380 = distinct !DIAssignID()
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 336, column: 5, scope: !1370)
!1383 = !DILocation(line: 337, column: 5, scope: !1370)
!1384 = !DILocation(line: 338, column: 5, scope: !1370)
!1385 = !DILocation(line: 340, column: 5, scope: !1370)
!1386 = !DILocation(line: 341, column: 36, scope: !1370)
!1387 = !DILocation(line: 341, column: 5, scope: !1370)
!1388 = !DILocation(line: 342, column: 5, scope: !1370)
!1389 = !DILocation(line: 343, column: 29, scope: !1370)
!1390 = !DILocation(line: 343, column: 11, scope: !1370)
!1391 = !DILocation(line: 343, column: 24, scope: !1370)
!1392 = !DILocation(line: 343, column: 24, scope: !1370, atomGroup: 1, atomRank: 2)
!1393 = !DILocation(line: 343, column: 24, scope: !1370, atomGroup: 1, atomRank: 1)
!1394 = !DILocation(line: 344, column: 29, scope: !1370)
!1395 = !DILocation(line: 344, column: 22, scope: !1370)
!1396 = !DILocation(line: 344, column: 24, scope: !1370)
!1397 = !DILocation(line: 344, column: 24, scope: !1370, atomGroup: 2, atomRank: 2)
!1398 = !DILocation(line: 344, column: 24, scope: !1370, atomGroup: 2, atomRank: 1)
!1399 = !DILocation(line: 345, column: 29, scope: !1370)
!1400 = !DILocation(line: 345, column: 22, scope: !1370)
!1401 = !DILocation(line: 345, column: 24, scope: !1370)
!1402 = !DILocation(line: 345, column: 24, scope: !1370, atomGroup: 3, atomRank: 2)
!1403 = !DILocation(line: 345, column: 24, scope: !1370, atomGroup: 3, atomRank: 1)
!1404 = !DILocation(line: 346, column: 9, scope: !1370, atomGroup: 4, atomRank: 1)
!1405 = distinct !DIAssignID()
!1406 = !DILocation(line: 347, column: 7, scope: !1370)
!1407 = !DILocation(line: 347, column: 9, scope: !1370, atomGroup: 5, atomRank: 1)
!1408 = distinct !DIAssignID()
!1409 = !DILocation(line: 348, column: 19, scope: !1370)
!1410 = !DILocation(line: 348, column: 19, scope: !1370, atomGroup: 6, atomRank: 2)
!1411 = !DILocation(line: 348, column: 7, scope: !1370)
!1412 = !DILocation(line: 348, column: 9, scope: !1370, atomGroup: 6, atomRank: 1)
!1413 = distinct !DIAssignID()
!1414 = !DILocation(line: 349, column: 5, scope: !1370)
!1415 = !DILocation(line: 350, column: 29, scope: !1370)
!1416 = !DILocation(line: 350, column: 24, scope: !1370, atomGroup: 7, atomRank: 2)
!1417 = !DILocation(line: 350, column: 24, scope: !1370, atomGroup: 7, atomRank: 1)
!1418 = !DILocation(line: 351, column: 29, scope: !1370)
!1419 = !DILocation(line: 351, column: 24, scope: !1370, atomGroup: 8, atomRank: 2)
!1420 = !DILocation(line: 351, column: 24, scope: !1370, atomGroup: 8, atomRank: 1)
!1421 = !DILocation(line: 352, column: 29, scope: !1370)
!1422 = !DILocation(line: 352, column: 24, scope: !1370, atomGroup: 9, atomRank: 2)
!1423 = !DILocation(line: 352, column: 24, scope: !1370, atomGroup: 9, atomRank: 1)
!1424 = !DILocation(line: 353, column: 24, scope: !1370, atomGroup: 10, atomRank: 2)
!1425 = !DILocation(line: 353, column: 11, scope: !1370)
!1426 = !DILocation(line: 353, column: 17, scope: !1370, atomGroup: 10, atomRank: 1)
!1427 = !DILocation(line: 354, column: 24, scope: !1370)
!1428 = !DILocation(line: 354, column: 24, scope: !1370, atomGroup: 11, atomRank: 2)
!1429 = !DILocation(line: 354, column: 15, scope: !1370)
!1430 = !DILocation(line: 354, column: 17, scope: !1370, atomGroup: 11, atomRank: 1)
!1431 = !DILocation(line: 355, column: 24, scope: !1370)
!1432 = !DILocation(line: 355, column: 24, scope: !1370, atomGroup: 12, atomRank: 2)
!1433 = !DILocation(line: 355, column: 15, scope: !1370)
!1434 = !DILocation(line: 355, column: 17, scope: !1370, atomGroup: 12, atomRank: 1)
!1435 = !DILocation(line: 356, column: 1, scope: !1370)
!1436 = !DILocation(line: 356, column: 1, scope: !1370, atomGroup: 13, atomRank: 1)
!1437 = distinct !DISubprogram(name: "Rigid_CheckRest", scope: !11, file: !11, line: 359, type: !1438, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1440, keyInstructions: true)
!1438 = !DISubroutineType(types: !1439)
!1439 = !{!494, !489}
!1440 = !{!1441, !1442, !1443}
!1441 = !DILocalVariable(name: "body", arg: 1, scope: !1437, file: !11, line: 359, type: !489)
!1442 = !DILocalVariable(name: "sum", scope: !1437, file: !11, line: 360, type: !24)
!1443 = !DILocalVariable(name: "ret", scope: !1437, file: !11, line: 361, type: !494)
!1444 = !DILocation(line: 0, scope: !1437)
!1445 = !DILocation(line: 363, column: 36, scope: !1437)
!1446 = !DILocation(line: 363, column: 48, scope: !1437)
!1447 = !DILocation(line: 363, column: 19, scope: !1437, atomGroup: 1, atomRank: 2)
!1448 = !DILocation(line: 363, column: 11, scope: !1437)
!1449 = !DILocation(line: 363, column: 17, scope: !1437, atomGroup: 1, atomRank: 1)
!1450 = !DILocation(line: 364, column: 19, scope: !1437)
!1451 = !DILocation(line: 364, column: 26, scope: !1437)
!1452 = !DILocation(line: 364, column: 29, scope: !1437, atomGroup: 3, atomRank: 2)
!1453 = !DILocation(line: 364, column: 12, scope: !1437, atomGroup: 3, atomRank: 1)
!1454 = !DILocation(line: 365, column: 27, scope: !1437)
!1455 = !DILocation(line: 365, column: 30, scope: !1437, atomGroup: 5, atomRank: 2)
!1456 = !DILocation(line: 365, column: 13, scope: !1437, atomGroup: 5, atomRank: 1)
!1457 = !DILocation(line: 365, column: 9, scope: !1437, atomGroup: 4, atomRank: 2)
!1458 = !DILocation(line: 366, column: 27, scope: !1437)
!1459 = !DILocation(line: 366, column: 30, scope: !1437, atomGroup: 7, atomRank: 2)
!1460 = !DILocation(line: 366, column: 13, scope: !1437, atomGroup: 7, atomRank: 1)
!1461 = !DILocation(line: 366, column: 9, scope: !1437, atomGroup: 6, atomRank: 2)
!1462 = !DILocation(line: 367, column: 9, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 367, column: 9)
!1464 = !DILocation(line: 367, column: 41, scope: !1463, atomGroup: 8, atomRank: 2)
!1465 = !DILocation(line: 367, column: 41, scope: !1463, atomGroup: 8, atomRank: 1)
!1466 = !DILocation(line: 368, column: 24, scope: !1467, atomGroup: 9, atomRank: 2)
!1467 = distinct !DILexicalBlock(scope: !1463, file: !11, line: 367, column: 58)
!1468 = !DILocation(line: 368, column: 24, scope: !1467, atomGroup: 9, atomRank: 1)
!1469 = !DILocation(line: 369, column: 5, scope: !1467)
!1470 = !DILocation(line: 370, column: 9, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 370, column: 9)
!1472 = !DILocation(line: 370, column: 41, scope: !1471, atomGroup: 10, atomRank: 2)
!1473 = !DILocation(line: 370, column: 41, scope: !1471, atomGroup: 10, atomRank: 1)
!1474 = !DILocation(line: 371, column: 24, scope: !1475, atomGroup: 11, atomRank: 2)
!1475 = distinct !DILexicalBlock(scope: !1471, file: !11, line: 370, column: 58)
!1476 = !DILocation(line: 371, column: 24, scope: !1475, atomGroup: 11, atomRank: 1)
!1477 = !DILocation(line: 372, column: 5, scope: !1475)
!1478 = !DILocation(line: 373, column: 9, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 373, column: 9)
!1480 = !DILocation(line: 373, column: 41, scope: !1479, atomGroup: 12, atomRank: 2)
!1481 = !DILocation(line: 373, column: 41, scope: !1479, atomGroup: 12, atomRank: 1)
!1482 = !DILocation(line: 374, column: 24, scope: !1483, atomGroup: 13, atomRank: 2)
!1483 = distinct !DILexicalBlock(scope: !1479, file: !11, line: 373, column: 58)
!1484 = !DILocation(line: 374, column: 24, scope: !1483, atomGroup: 13, atomRank: 1)
!1485 = !DILocation(line: 375, column: 5, scope: !1483)
!1486 = !DILocation(line: 376, column: 31, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 376, column: 9)
!1488 = !DILocation(line: 376, column: 42, scope: !1487)
!1489 = !DILocation(line: 376, column: 9, scope: !1487)
!1490 = !DILocation(line: 376, column: 45, scope: !1487, atomGroup: 14, atomRank: 2)
!1491 = !DILocation(line: 376, column: 45, scope: !1487, atomGroup: 14, atomRank: 1)
!1492 = !DILocation(line: 377, column: 28, scope: !1493, atomGroup: 15, atomRank: 2)
!1493 = distinct !DILexicalBlock(scope: !1487, file: !11, line: 376, column: 62)
!1494 = !DILocation(line: 377, column: 28, scope: !1493, atomGroup: 15, atomRank: 1)
!1495 = !DILocation(line: 378, column: 5, scope: !1493)
!1496 = !DILocation(line: 379, column: 42, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 379, column: 9)
!1498 = !DILocation(line: 379, column: 9, scope: !1497)
!1499 = !DILocation(line: 379, column: 45, scope: !1497, atomGroup: 16, atomRank: 2)
!1500 = !DILocation(line: 379, column: 45, scope: !1497, atomGroup: 16, atomRank: 1)
!1501 = !DILocation(line: 380, column: 28, scope: !1502, atomGroup: 17, atomRank: 2)
!1502 = distinct !DILexicalBlock(scope: !1497, file: !11, line: 379, column: 62)
!1503 = !DILocation(line: 380, column: 28, scope: !1502, atomGroup: 17, atomRank: 1)
!1504 = !DILocation(line: 381, column: 5, scope: !1502)
!1505 = !DILocation(line: 382, column: 42, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 382, column: 9)
!1507 = !DILocation(line: 382, column: 9, scope: !1506)
!1508 = !DILocation(line: 382, column: 45, scope: !1506, atomGroup: 18, atomRank: 2)
!1509 = !DILocation(line: 382, column: 45, scope: !1506, atomGroup: 18, atomRank: 1)
!1510 = !DILocation(line: 383, column: 28, scope: !1511, atomGroup: 19, atomRank: 2)
!1511 = distinct !DILexicalBlock(scope: !1506, file: !11, line: 382, column: 62)
!1512 = !DILocation(line: 383, column: 28, scope: !1511, atomGroup: 19, atomRank: 1)
!1513 = !DILocation(line: 384, column: 5, scope: !1511)
!1514 = !DILocation(line: 385, column: 9, scope: !1515)
!1515 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 385, column: 9)
!1516 = !DILocation(line: 385, column: 41, scope: !1515, atomGroup: 20, atomRank: 2)
!1517 = !DILocation(line: 385, column: 41, scope: !1515, atomGroup: 20, atomRank: 1)
!1518 = !DILocation(line: 386, column: 24, scope: !1519, atomGroup: 21, atomRank: 2)
!1519 = distinct !DILexicalBlock(scope: !1515, file: !11, line: 385, column: 58)
!1520 = !DILocation(line: 386, column: 24, scope: !1519, atomGroup: 21, atomRank: 1)
!1521 = !DILocation(line: 387, column: 5, scope: !1519)
!1522 = !DILocation(line: 388, column: 9, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 388, column: 9)
!1524 = !DILocation(line: 388, column: 41, scope: !1523, atomGroup: 22, atomRank: 2)
!1525 = !DILocation(line: 388, column: 41, scope: !1523, atomGroup: 22, atomRank: 1)
!1526 = !DILocation(line: 389, column: 24, scope: !1527, atomGroup: 23, atomRank: 2)
!1527 = distinct !DILexicalBlock(scope: !1523, file: !11, line: 388, column: 58)
!1528 = !DILocation(line: 389, column: 24, scope: !1527, atomGroup: 23, atomRank: 1)
!1529 = !DILocation(line: 390, column: 5, scope: !1527)
!1530 = !DILocation(line: 391, column: 9, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 391, column: 9)
!1532 = !DILocation(line: 391, column: 41, scope: !1531, atomGroup: 24, atomRank: 2)
!1533 = !DILocation(line: 391, column: 41, scope: !1531, atomGroup: 24, atomRank: 1)
!1534 = !DILocation(line: 392, column: 24, scope: !1535, atomGroup: 25, atomRank: 2)
!1535 = distinct !DILexicalBlock(scope: !1531, file: !11, line: 391, column: 58)
!1536 = !DILocation(line: 392, column: 24, scope: !1535, atomGroup: 25, atomRank: 1)
!1537 = !DILocation(line: 393, column: 5, scope: !1535)
!1538 = !DILocation(line: 394, column: 9, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 394, column: 9)
!1540 = !DILocation(line: 394, column: 45, scope: !1539, atomGroup: 26, atomRank: 2)
!1541 = !DILocation(line: 394, column: 45, scope: !1539, atomGroup: 26, atomRank: 1)
!1542 = !DILocation(line: 395, column: 28, scope: !1543, atomGroup: 27, atomRank: 2)
!1543 = distinct !DILexicalBlock(scope: !1539, file: !11, line: 394, column: 62)
!1544 = !DILocation(line: 395, column: 28, scope: !1543, atomGroup: 27, atomRank: 1)
!1545 = !DILocation(line: 396, column: 5, scope: !1543)
!1546 = !DILocation(line: 397, column: 9, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 397, column: 9)
!1548 = !DILocation(line: 397, column: 45, scope: !1547, atomGroup: 28, atomRank: 2)
!1549 = !DILocation(line: 397, column: 45, scope: !1547, atomGroup: 28, atomRank: 1)
!1550 = !DILocation(line: 398, column: 28, scope: !1551, atomGroup: 29, atomRank: 2)
!1551 = distinct !DILexicalBlock(scope: !1547, file: !11, line: 397, column: 62)
!1552 = !DILocation(line: 398, column: 28, scope: !1551, atomGroup: 29, atomRank: 1)
!1553 = !DILocation(line: 399, column: 5, scope: !1551)
!1554 = !DILocation(line: 400, column: 9, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 400, column: 9)
!1556 = !DILocation(line: 400, column: 45, scope: !1555, atomGroup: 30, atomRank: 2)
!1557 = !DILocation(line: 400, column: 45, scope: !1555, atomGroup: 30, atomRank: 1)
!1558 = !DILocation(line: 401, column: 28, scope: !1559, atomGroup: 31, atomRank: 2)
!1559 = distinct !DILexicalBlock(scope: !1555, file: !11, line: 400, column: 62)
!1560 = !DILocation(line: 401, column: 28, scope: !1559, atomGroup: 31, atomRank: 1)
!1561 = !DILocation(line: 402, column: 5, scope: !1559)
!1562 = !DILocation(line: 404, column: 21, scope: !1563, atomGroup: 33, atomRank: 2)
!1563 = distinct !DILexicalBlock(scope: !1437, file: !11, line: 404, column: 9)
!1564 = !DILocation(line: 404, column: 38, scope: !1563, atomGroup: 33, atomRank: 1)
!1565 = !DILocation(line: 405, column: 9, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1563, file: !11, line: 404, column: 62)
!1567 = !DILocation(line: 406, column: 25, scope: !1566)
!1568 = !DILocation(line: 406, column: 37, scope: !1566)
!1569 = !DILocation(line: 406, column: 9, scope: !1566)
!1570 = !DILocation(line: 408, column: 5, scope: !1566)
!1571 = !DILocation(line: 409, column: 5, scope: !1437, atomGroup: 37, atomRank: 1)
!1572 = !DISubprogram(name: "Vec3_Dist", scope: !11, file: !11, line: 16, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1573 = distinct !DISubprogram(name: "Rigid_SyncSpheres", scope: !11, file: !11, line: 413, type: !735, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1574, keyInstructions: true)
!1574 = !{!1575}
!1575 = !DILocalVariable(name: "body", arg: 1, scope: !1573, file: !11, line: 413, type: !489)
!1576 = !DILocation(line: 0, scope: !1573)
!1577 = !DILocation(line: 414, column: 22, scope: !1573)
!1578 = !DILocation(line: 414, column: 48, scope: !1573)
!1579 = !DILocation(line: 414, column: 5, scope: !1573)
!1580 = !DILocation(line: 415, column: 22, scope: !1573)
!1581 = !DILocation(line: 415, column: 5, scope: !1573)
!1582 = !DILocation(line: 416, column: 1, scope: !1573, atomGroup: 1, atomRank: 1)
!1583 = distinct !DISubprogram(name: "Rigid_Init", scope: !11, file: !11, line: 435, type: !1584, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1586, keyInstructions: true)
!1584 = !DISubroutineType(types: !1585)
!1585 = !{null, !489, !494, !24, !24}
!1586 = !{!1587, !1588, !1589, !1590, !1591, !1592}
!1587 = !DILocalVariable(name: "body", arg: 1, scope: !1583, file: !11, line: 435, type: !489)
!1588 = !DILocalVariable(name: "user", arg: 2, scope: !1583, file: !11, line: 435, type: !494)
!1589 = !DILocalVariable(name: "radius", arg: 3, scope: !1583, file: !11, line: 435, type: !24)
!1590 = !DILocalVariable(name: "density", arg: 4, scope: !1583, file: !11, line: 435, type: !24)
!1591 = !DILocalVariable(name: "zero", scope: !1583, file: !11, line: 436, type: !15)
!1592 = !DILocalVariable(name: "inertia", scope: !1583, file: !11, line: 437, type: !24)
!1593 = distinct !DIAssignID()
!1594 = !DILocation(line: 0, scope: !1583)
!1595 = !DILocation(line: 436, column: 5, scope: !1583)
!1596 = !DILocation(line: 436, column: 10, scope: !1583, atomGroup: 1, atomRank: 1)
!1597 = distinct !DIAssignID()
!1598 = !DILocation(line: 441, column: 5, scope: !1583)
!1599 = !DILocation(line: 442, column: 17, scope: !1583, atomGroup: 4, atomRank: 1)
!1600 = !DILocation(line: 443, column: 26, scope: !1583)
!1601 = !DILocation(line: 443, column: 5, scope: !1583)
!1602 = !DILocation(line: 444, column: 22, scope: !1583)
!1603 = !DILocation(line: 444, column: 5, scope: !1583)
!1604 = !DILocation(line: 445, column: 25, scope: !1583)
!1605 = !DILocation(line: 445, column: 41, scope: !1583)
!1606 = !DILocation(line: 445, column: 50, scope: !1583)
!1607 = !DILocation(line: 445, column: 59, scope: !1583, atomGroup: 5, atomRank: 2)
!1608 = !DILocation(line: 445, column: 11, scope: !1583)
!1609 = !DILocation(line: 445, column: 16, scope: !1583, atomGroup: 5, atomRank: 1)
!1610 = !DILocation(line: 446, column: 26, scope: !1583)
!1611 = !DILocation(line: 446, column: 35, scope: !1583)
!1612 = !DILocation(line: 446, column: 44, scope: !1583)
!1613 = !DILocation(line: 446, column: 60, scope: !1583)
!1614 = !DILocation(line: 446, column: 76, scope: !1583, atomGroup: 6, atomRank: 2)
!1615 = !DILocation(line: 447, column: 11, scope: !1583)
!1616 = !DILocation(line: 447, column: 21, scope: !1583, atomGroup: 7, atomRank: 1)
!1617 = !DILocation(line: 448, column: 19, scope: !1583)
!1618 = !DILocation(line: 448, column: 21, scope: !1583, atomGroup: 8, atomRank: 1)
!1619 = !DILocation(line: 449, column: 19, scope: !1583)
!1620 = !DILocation(line: 449, column: 21, scope: !1583, atomGroup: 9, atomRank: 1)
!1621 = !DILocation(line: 450, column: 19, scope: !1583)
!1622 = !DILocation(line: 450, column: 21, scope: !1583, atomGroup: 10, atomRank: 1)
!1623 = !DILocation(line: 451, column: 11, scope: !1583)
!1624 = !DILocation(line: 451, column: 30, scope: !1583, atomGroup: 11, atomRank: 1)
!1625 = !DILocation(line: 452, column: 11, scope: !1583)
!1626 = !DILocation(line: 452, column: 16, scope: !1583, atomGroup: 12, atomRank: 1)
!1627 = !DILocation(line: 453, column: 1, scope: !1583)
!1628 = !DILocation(line: 453, column: 1, scope: !1583, atomGroup: 13, atomRank: 1)
!1629 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 6, type: !1630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1630 = !DISubroutineType(types: !1631)
!1631 = !{!1632, !1632, !494, !1633}
!1632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1633 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !25, line: 18, baseType: !1634)
!1634 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!1635 = !DISubprogram(name: "ColSphere_Set", scope: !11, file: !11, line: 18, type: !1636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1636 = !DISubroutineType(types: !1637)
!1637 = !{null, !1638, !14, !24}
!1638 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !525, size: 64)
