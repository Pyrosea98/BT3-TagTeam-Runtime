; ModuleID = '/src/src/menu/menu_b_b.c'
source_filename = "/src/src/menu/menu_b_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gModeBg = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [11 x i8] c"mc_kumo_%d\00", align 1, !dbg !25
@.str.1 = private unnamed_addr constant [13 x i8] c"mc_kemuri_%d\00", align 1, !dbg !32
@.str.2 = private unnamed_addr constant [8 x i8] c"mc_kumo\00", align 1, !dbg !37

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeBg_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !85 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !92
    #dbg_assign(i1 poison, !91, !DIExpression(), !92, ptr %2, !DIExpression(), !93)
    #dbg_value(ptr %0, !90, !DIExpression(), !93)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !94
    #dbg_assign(ptr addrspace(271) null, !91, !DIExpression(), !95, ptr %2, !DIExpression(), !93)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 120, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !96
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !97
  store ptr addrspace(271) %4, ptr @gModeBg, align 4, !dbg !98
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 120) #4, !dbg !99
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !100
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !101
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !101
  %9 = and i32 %8, -4, !dbg !102
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !103
  store ptr addrspace(271) %10, ptr %2, align 4, !dbg !104, !DIAssignID !105
    #dbg_assign(ptr addrspace(271) %10, !91, !DIExpression(), !105, ptr %2, !DIExpression(), !93)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !106
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %11) #4, !dbg !107
  %12 = load ptr addrspace(271), ptr %2, align 4, !dbg !108
  %13 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !109
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 44, !dbg !110
  store ptr addrspace(271) %12, ptr addrspace(271) %14, align 4, !dbg !111
  %15 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !112
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 52, !dbg !114
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !114
  %18 = icmp eq i32 %17, 3, !dbg !115
  br i1 %18, label %261, label %19, !dbg !116

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !117
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !117
  %22 = and i32 %21, -4, !dbg !118
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %22, !dbg !119
  store ptr addrspace(271) %23, ptr %2, align 4, !dbg !120, !DIAssignID !121
    #dbg_assign(ptr addrspace(271) %23, !91, !DIExpression(), !121, ptr %2, !DIExpression(), !93)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !122
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %24, ptr noundef %24) #4, !dbg !123
  %25 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !124
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 52, !dbg !125
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !126
  switch i32 %27, label %249 [
    i32 0, label %28
    i32 1, label %62
    i32 4, label %96
    i32 2, label %130
    i32 5, label %130
    i32 6, label %146
    i32 7, label %222
  ], !dbg !127

28:                                               ; preds = %19
  %29 = load ptr addrspace(271), ptr %2, align 4, !dbg !128
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !130
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !130
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 192, !dbg !131
  %33 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !132
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !133
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !134
  %35 = load ptr addrspace(271), ptr %2, align 4, !dbg !135
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !136
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !136
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 128, !dbg !137
  %39 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !138
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 52, !dbg !138
  store ptr addrspace(271) %38, ptr addrspace(271) %40, align 4, !dbg !139
  %41 = load ptr addrspace(271), ptr %2, align 4, !dbg !140
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !141
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !141
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !142
  %45 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !143
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 56, !dbg !143
  store ptr addrspace(271) %44, ptr addrspace(271) %46, align 4, !dbg !144
  %47 = load ptr addrspace(271), ptr %2, align 4, !dbg !145
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !146
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !146
  %50 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !147
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 60, !dbg !147
  store ptr addrspace(271) %49, ptr addrspace(271) %51, align 4, !dbg !148
  %52 = load ptr addrspace(271), ptr %2, align 4, !dbg !149
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 16, !dbg !150
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !150
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 256, !dbg !151
  %56 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !152
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 64, !dbg !152
  store ptr addrspace(271) %55, ptr addrspace(271) %57, align 4, !dbg !153
  %58 = load ptr addrspace(271), ptr %2, align 4, !dbg !154
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !155
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !155
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 320, !dbg !156
  br label %244, !dbg !157

62:                                               ; preds = %19
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !158
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !159
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !159
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 128, !dbg !160
  %67 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !161
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 48, !dbg !162
  store ptr addrspace(271) %66, ptr addrspace(271) %68, align 4, !dbg !163
  %69 = load ptr addrspace(271), ptr %2, align 4, !dbg !164
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !165
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !165
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64, !dbg !166
  %73 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !167
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 52, !dbg !167
  store ptr addrspace(271) %72, ptr addrspace(271) %74, align 4, !dbg !168
  %75 = load ptr addrspace(271), ptr %2, align 4, !dbg !169
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 16, !dbg !170
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !170
  %78 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !171
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 56, !dbg !171
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !172
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !173
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !174
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !174
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 192, !dbg !175
  %84 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !176
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 60, !dbg !176
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !177
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !178
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !179
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !179
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 320, !dbg !180
  %90 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !181
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 64, !dbg !181
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !182
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !183
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !184
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !184
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 256, !dbg !185
  br label %244, !dbg !186

96:                                               ; preds = %19
  %97 = load ptr addrspace(271), ptr %2, align 4, !dbg !187
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 16, !dbg !188
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !188
  %100 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !189
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 48, !dbg !190
  store ptr addrspace(271) %99, ptr addrspace(271) %101, align 4, !dbg !191
  %102 = load ptr addrspace(271), ptr %2, align 4, !dbg !192
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !193
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !193
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 64, !dbg !194
  %106 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !195
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 52, !dbg !195
  store ptr addrspace(271) %105, ptr addrspace(271) %107, align 4, !dbg !196
  %108 = load ptr addrspace(271), ptr %2, align 4, !dbg !197
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !198
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !198
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 128, !dbg !199
  %112 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !200
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 56, !dbg !200
  store ptr addrspace(271) %111, ptr addrspace(271) %113, align 4, !dbg !201
  %114 = load ptr addrspace(271), ptr %2, align 4, !dbg !202
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 16, !dbg !203
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !203
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 192, !dbg !204
  %118 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !205
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 60, !dbg !205
  store ptr addrspace(271) %117, ptr addrspace(271) %119, align 4, !dbg !206
  %120 = load ptr addrspace(271), ptr %2, align 4, !dbg !207
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !208
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !208
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 256, !dbg !209
  %124 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !210
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 64, !dbg !210
  store ptr addrspace(271) %123, ptr addrspace(271) %125, align 4, !dbg !211
  %126 = load ptr addrspace(271), ptr %2, align 4, !dbg !212
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !213
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !213
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 320, !dbg !214
  br label %244, !dbg !215

130:                                              ; preds = %19, %19
  %131 = load ptr addrspace(271), ptr %2, align 4, !dbg !216
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !217
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !217
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 128, !dbg !218
  %135 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !219
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 48, !dbg !220
  store ptr addrspace(271) %134, ptr addrspace(271) %136, align 4, !dbg !221
  %137 = load ptr addrspace(271), ptr %2, align 4, !dbg !222
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 16, !dbg !223
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !223
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 64, !dbg !224
  %141 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !225
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 52, !dbg !225
  store ptr addrspace(271) %140, ptr addrspace(271) %142, align 4, !dbg !226
  %143 = load ptr addrspace(271), ptr %2, align 4, !dbg !227
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !228
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !228
  br label %244, !dbg !229

146:                                              ; preds = %19
  %147 = load ptr addrspace(271), ptr %2, align 4, !dbg !230
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 16, !dbg !231
  %149 = load ptr addrspace(271), ptr addrspace(271) %148, align 4, !dbg !231
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 768, !dbg !232
  %151 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !233
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 48, !dbg !234
  store ptr addrspace(271) %150, ptr addrspace(271) %152, align 4, !dbg !235
  %153 = load ptr addrspace(271), ptr %2, align 4, !dbg !236
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 16, !dbg !237
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !237
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 704, !dbg !238
  %157 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !239
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 52, !dbg !239
  store ptr addrspace(271) %156, ptr addrspace(271) %158, align 4, !dbg !240
  %159 = load ptr addrspace(271), ptr %2, align 4, !dbg !241
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !242
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 4, !dbg !242
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 640, !dbg !243
  %163 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !244
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 56, !dbg !244
  store ptr addrspace(271) %162, ptr addrspace(271) %164, align 4, !dbg !245
  %165 = load ptr addrspace(271), ptr %2, align 4, !dbg !246
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 16, !dbg !247
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !247
  %168 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !248
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 88, !dbg !248
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !249
  %170 = load ptr addrspace(271), ptr %2, align 4, !dbg !250
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !251
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !251
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 64, !dbg !252
  %174 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !253
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 92, !dbg !253
  store ptr addrspace(271) %173, ptr addrspace(271) %175, align 4, !dbg !254
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !255
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !256
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !256
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 128, !dbg !257
  %180 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !258
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 96, !dbg !258
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !259
  %182 = load ptr addrspace(271), ptr %2, align 4, !dbg !260
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 16, !dbg !261
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !261
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 192, !dbg !262
  %186 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !263
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 72, !dbg !263
  store ptr addrspace(271) %185, ptr addrspace(271) %187, align 4, !dbg !264
  %188 = load ptr addrspace(271), ptr %2, align 4, !dbg !265
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 16, !dbg !266
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !266
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 256, !dbg !267
  %192 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !268
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 76, !dbg !268
  store ptr addrspace(271) %191, ptr addrspace(271) %193, align 4, !dbg !269
  %194 = load ptr addrspace(271), ptr %2, align 4, !dbg !270
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 16, !dbg !271
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !271
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 320, !dbg !272
  %198 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !273
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 80, !dbg !273
  store ptr addrspace(271) %197, ptr addrspace(271) %199, align 4, !dbg !274
  %200 = load ptr addrspace(271), ptr %2, align 4, !dbg !275
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !276
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !276
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 384, !dbg !277
  %204 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !278
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 84, !dbg !278
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !279
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !280
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !281
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !281
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 448, !dbg !282
  %210 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !283
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 60, !dbg !283
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !284
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !285
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !286
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !286
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 512, !dbg !287
  %216 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !288
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 64, !dbg !288
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !289
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !290
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !291
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !291
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 576, !dbg !292
  br label %244, !dbg !293

222:                                              ; preds = %19
  %223 = load ptr addrspace(271), ptr %2, align 4, !dbg !294
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 16, !dbg !295
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !295
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 192, !dbg !296
  %227 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !297
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 48, !dbg !298
  store ptr addrspace(271) %226, ptr addrspace(271) %228, align 4, !dbg !299
  %229 = load ptr addrspace(271), ptr %2, align 4, !dbg !300
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 16, !dbg !301
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !301
  %232 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !302
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 52, !dbg !302
  store ptr addrspace(271) %231, ptr addrspace(271) %233, align 4, !dbg !303
  %234 = load ptr addrspace(271), ptr %2, align 4, !dbg !304
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 16, !dbg !305
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !305
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 64, !dbg !306
  %238 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !307
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 56, !dbg !307
  store ptr addrspace(271) %237, ptr addrspace(271) %239, align 4, !dbg !308
  %240 = load ptr addrspace(271), ptr %2, align 4, !dbg !309
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 16, !dbg !310
  %242 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !310
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 128, !dbg !311
  br label %244, !dbg !312

244:                                              ; preds = %28, %62, %96, %130, %146, %222
  %245 = phi i32 [ 60, %222 ], [ 68, %146 ], [ 56, %130 ], [ 68, %96 ], [ 68, %62 ], [ 68, %28 ]
  %246 = phi ptr addrspace(271) [ %243, %222 ], [ %221, %146 ], [ %145, %130 ], [ %129, %96 ], [ %95, %62 ], [ %61, %28 ]
  %247 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !313
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 %245, !dbg !313
  store ptr addrspace(271) %246, ptr addrspace(271) %248, align 4, !dbg !313
  br label %249, !dbg !314

249:                                              ; preds = %244, %19
  %250 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !314
  %251 = addrspacecast ptr addrspace(271) %250 to ptr, !dbg !315
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !316
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !316
  %254 = and i32 %253, -4, !dbg !317
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %254, !dbg !318
  %256 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !319
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 48, !dbg !320
  %258 = addrspacecast ptr addrspace(271) %257 to ptr, !dbg !321
  call void @Flash_Create(ptr noundef %251, ptr noundef %256, ptr noundef %258) #4, !dbg !322
  %259 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !323
  %260 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !324
  call void @Flash_Play(ptr noundef %260, i32 noundef 1) #4, !dbg !325
  br label %261, !dbg !326

261:                                              ; preds = %1, %249
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !326
  ret void, !dbg !327
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !328 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !332 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !335 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !338 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeBg_Term() local_unnamed_addr #0 !dbg !345 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !348
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52, !dbg !350
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !350
  %4 = icmp eq i32 %3, 3, !dbg !351
  br i1 %4, label %8, label %5, !dbg !352

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !353
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !355
  tail call void @Flash_Destroy(ptr noundef %7) #4, !dbg !356
  br label %8, !dbg !357

8:                                                ; preds = %5, %0
  %9 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !358
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !360
  br i1 %10, label %13, label %11, !dbg !361

11:                                               ; preds = %8
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !362
  tail call void @Heap_Free(ptr noundef %12) #4, !dbg !364
  store ptr addrspace(271) null, ptr @gModeBg, align 4, !dbg !365
  br label %13, !dbg !366

13:                                               ; preds = %11, %8
  ret void, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !371 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeBg_Draw() local_unnamed_addr #0 !dbg !374 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !404
    #dbg_assign(i1 poison, !376, !DIExpression(), !404, ptr %1, !DIExpression(), !405)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !406
    #dbg_assign(i1 poison, !382, !DIExpression(), !406, ptr %2, !DIExpression(), !405)
  %3 = alloca [64 x i8], align 16, !DIAssignID !407
    #dbg_assign(i1 poison, !391, !DIExpression(), !407, ptr %3, !DIExpression(), !405)
    #dbg_assign(i1 poison, !398, !DIExpression(), !408, ptr poison, !DIExpression(), !409)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !410
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !411
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !412
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !413
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !415
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !415
  %7 = icmp eq i32 %6, 3, !dbg !416
  br i1 %7, label %11, label %8, !dbg !417

8:                                                ; preds = %0
    #dbg_value(i32 poison, !395, !DIExpression(), !405)
  %9 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !418
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !422
  tail call void @Flash_Advance(ptr noundef %10) #4, !dbg !423
    #dbg_value(i32 poison, !395, !DIExpression(), !405)
  br label %11, !dbg !424

11:                                               ; preds = %8, %0
  %12 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !424
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !425
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !425
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !424
  tail call void @Sprite_DrawPicture(ptr noundef %15, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !426
  %16 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !427
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 52, !dbg !428
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !428
  %19 = icmp eq i32 %18, 3, !dbg !429
  br i1 %19, label %78, label %20, !dbg !430

20:                                               ; preds = %11
  %21 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !431
    #dbg_value(ptr addrspace(271) %21, !396, !DIExpression(), !405)
  switch i32 %18, label %75 [
    i32 0, label %22
    i32 1, label %43
    i32 2, label %51
    i32 5, label %59
    i32 6, label %67
  ], !dbg !432

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 12
    #dbg_value(i32 0, !395, !DIExpression(), !405)
  %26 = addrspacecast ptr addrspace(271) %21 to ptr
    #dbg_value(i64 0, !395, !DIExpression(), !405)
  store i32 0, ptr %2, align 4, !dbg !433, !DIAssignID !436
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !436, ptr %2, !DIExpression(), !405)
  store i32 0, ptr %23, align 4, !dbg !437, !DIAssignID !438
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !438, ptr %23, !DIExpression(), !405)
  store i32 512, ptr %24, align 4, !dbg !439, !DIAssignID !440
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !440, ptr %24, !DIExpression(), !405)
  store i32 128, ptr %25, align 4, !dbg !441, !DIAssignID !442
    #dbg_assign(i32 128, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !442, ptr %25, !DIExpression(), !405)
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 1) #4, !dbg !443
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !444
  %28 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !445
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 104, !dbg !446
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !447
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %30, ptr noundef null, float noundef 0x3FE3813800000000, float noundef 0.000000e+00) #4, !dbg !448
  store i32 0, ptr %2, align 4, !dbg !449, !DIAssignID !450
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !450, ptr %2, !DIExpression(), !405)
  store i32 0, ptr %23, align 4, !dbg !451, !DIAssignID !452
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !452, ptr %23, !DIExpression(), !405)
  store i32 128, ptr %24, align 4, !dbg !453, !DIAssignID !454
    #dbg_assign(i32 128, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !454, ptr %24, !DIExpression(), !405)
  store i32 512, ptr %25, align 4, !dbg !455, !DIAssignID !456
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !456, ptr %25, !DIExpression(), !405)
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 1) #4, !dbg !457
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !458
  %32 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !459
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 112, !dbg !460
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !461
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %34, float noundef 0.000000e+00, float noundef 0x3FE3813800000000) #4, !dbg !462
    #dbg_value(i64 1, !395, !DIExpression(), !405)
  store i32 0, ptr %2, align 4, !dbg !463, !DIAssignID !436
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !436, ptr %2, !DIExpression(), !405)
  store i32 0, ptr %23, align 4, !dbg !464, !DIAssignID !438
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !438, ptr %23, !DIExpression(), !405)
  store i32 512, ptr %24, align 4, !dbg !465, !DIAssignID !440
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !440, ptr %24, !DIExpression(), !405)
  store i32 128, ptr %25, align 4, !dbg !466, !DIAssignID !442
    #dbg_assign(i32 128, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !442, ptr %25, !DIExpression(), !405)
  %35 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 2) #4, !dbg !443
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !444
  %36 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !445
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 108, !dbg !445
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !447
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %38, ptr noundef null, float noundef 0x3FDE573AC0000000, float noundef 0.000000e+00) #4, !dbg !448
  store i32 0, ptr %2, align 4, !dbg !467, !DIAssignID !450
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !450, ptr %2, !DIExpression(), !405)
  store i32 0, ptr %23, align 4, !dbg !468, !DIAssignID !452
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !452, ptr %23, !DIExpression(), !405)
  store i32 128, ptr %24, align 4, !dbg !469, !DIAssignID !454
    #dbg_assign(i32 128, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !454, ptr %24, !DIExpression(), !405)
  store i32 512, ptr %25, align 4, !dbg !470, !DIAssignID !456
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !456, ptr %25, !DIExpression(), !405)
  %39 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 2) #4, !dbg !457
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !458
  %40 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !459
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 116, !dbg !459
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !461
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %42, float noundef 0.000000e+00, float noundef 0x3FDE573AC0000000) #4, !dbg !462
    #dbg_value(i64 2, !395, !DIExpression(), !405)
  br label %75, !dbg !471

43:                                               ; preds = %20
  store i32 0, ptr %2, align 4, !dbg !472, !DIAssignID !473
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !473, ptr %2, !DIExpression(), !405)
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !474
  store i32 0, ptr %44, align 4, !dbg !475, !DIAssignID !476
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !476, ptr %44, !DIExpression(), !405)
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !477
  store i32 512, ptr %45, align 4, !dbg !478, !DIAssignID !479
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !479, ptr %45, !DIExpression(), !405)
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !480
  store i32 256, ptr %46, align 4, !dbg !481, !DIAssignID !482
    #dbg_assign(i32 256, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !482, ptr %46, !DIExpression(), !405)
  %47 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !483
  call void @Flash_FindLabel(ptr noundef %47, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !484
  %48 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !485
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 104, !dbg !486
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !487
  call void @FlashAnim_Scroll(ptr noundef %47, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %50, ptr noundef null, float noundef 0xBFE2345660000000, float noundef 0.000000e+00) #4, !dbg !488
  br label %75, !dbg !489

51:                                               ; preds = %20
  store i32 0, ptr %2, align 4, !dbg !490, !DIAssignID !491
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !491, ptr %2, !DIExpression(), !405)
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !492
  store i32 0, ptr %52, align 4, !dbg !493, !DIAssignID !494
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !494, ptr %52, !DIExpression(), !405)
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !495
  store i32 512, ptr %53, align 4, !dbg !496, !DIAssignID !497
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !497, ptr %53, !DIExpression(), !405)
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !498
  store i32 256, ptr %54, align 4, !dbg !499, !DIAssignID !500
    #dbg_assign(i32 256, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !500, ptr %54, !DIExpression(), !405)
  %55 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !501
  call void @Flash_FindLabel(ptr noundef %55, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !502
  %56 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !503
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 104, !dbg !504
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !505
  call void @FlashAnim_Scroll(ptr noundef %55, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %58, ptr noundef null, float noundef 0xBFDB4E81A0000000, float noundef 0.000000e+00) #4, !dbg !506
  br label %75, !dbg !507

59:                                               ; preds = %20
  store i32 0, ptr %2, align 4, !dbg !508, !DIAssignID !509
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !509, ptr %2, !DIExpression(), !405)
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !510
  store i32 0, ptr %60, align 4, !dbg !511, !DIAssignID !512
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !512, ptr %60, !DIExpression(), !405)
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !513
  store i32 512, ptr %61, align 4, !dbg !514, !DIAssignID !515
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !515, ptr %61, !DIExpression(), !405)
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !516
  store i32 128, ptr %62, align 4, !dbg !517, !DIAssignID !518
    #dbg_assign(i32 128, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !518, ptr %62, !DIExpression(), !405)
  %63 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !519
  call void @Flash_FindLabel(ptr noundef %63, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !520
  %64 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !521
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 104, !dbg !522
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !523
  call void @FlashAnim_Scroll(ptr noundef %63, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %66, ptr noundef null, float noundef 0xBFD5D867C0000000, float noundef 0.000000e+00) #4, !dbg !524
  br label %75, !dbg !525

67:                                               ; preds = %20
  store i32 0, ptr %2, align 4, !dbg !526, !DIAssignID !527
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !527, ptr %2, !DIExpression(), !405)
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !528
  store i32 0, ptr %68, align 4, !dbg !529, !DIAssignID !530
    #dbg_assign(i32 0, !382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530, ptr %68, !DIExpression(), !405)
  %69 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !531
  store i32 512, ptr %69, align 4, !dbg !532, !DIAssignID !533
    #dbg_assign(i32 512, !382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !533, ptr %69, !DIExpression(), !405)
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !534
  store i32 256, ptr %70, align 4, !dbg !535, !DIAssignID !536
    #dbg_assign(i32 256, !382, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !536, ptr %70, !DIExpression(), !405)
  %71 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !537
  call void @Flash_FindLabel(ptr noundef %71, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !538
  %72 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !539
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 104, !dbg !540
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !541
  call void @FlashAnim_Scroll(ptr noundef %71, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %74, ptr noundef null, float noundef 0xBFDB4E81A0000000, float noundef 0.000000e+00) #4, !dbg !542
  br label %75, !dbg !543

75:                                               ; preds = %22, %20, %67, %59, %51, %43
  %76 = load ptr addrspace(271), ptr @gModeBg, align 4, !dbg !471
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !544
  call void @Flash_Draw(ptr noundef %77) #4, !dbg !545
  br label %78, !dbg !546

78:                                               ; preds = %75, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !547
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !547
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !547
  ret void, !dbg !548
}

; Function Attrs: noimplicitfloat
declare !dbg !549 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !553 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !559 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !568 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!77, !78, !79, !80, !81, !82, !83}
!llvm.ident = !{!84}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gModeBg", scope: !2, file: !27, line: 4, type: !42, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_b_b.c", directory: "/src")
!4 = !{!5, !18, !21}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !7, line: 50, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !7, line: 47, size: 160, elements: !9)
!9 = !{!10, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 48, baseType: !11, size: 128)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !15)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !8, file: !7, line: 49, baseType: !18, size: 32, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !20)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !23)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !{!0, !25, !32, !37}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !27, line: 120, type: !28, isLocal: true, isDefinition: true)
!27 = !DIFile(filename: "src/menu/menu_b_b.c", directory: "/src")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 88, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !{!31}
!31 = !DISubrange(count: 11)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !27, line: 127, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 104, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 13)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !27, line: 138, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 8)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "ModeBg", file: !44, line: 104, baseType: !45)
!44 = !DIFile(filename: "include/menu/menu_b.h", directory: "/src")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ModeBg", file: !44, line: 98, size: 960, elements: !46)
!46 = !{!47, !65, !66, !70, !76}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !45, file: !44, line: 99, baseType: !48, size: 352)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 352, elements: !63)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !7, line: 27, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !7, line: 20, size: 352, elements: !51)
!51 = !{!52, !53, !56, !57, !58, !59}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !50, file: !7, line: 21, baseType: !18, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !50, file: !7, line: 22, baseType: !54, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !50, file: !7, line: 23, baseType: !22, size: 32, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !50, file: !7, line: 24, baseType: !22, size: 32, offset: 96)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !50, file: !7, line: 25, baseType: !22, size: 32, offset: 128)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !50, file: !7, line: 26, baseType: !60, size: 192, offset: 160)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 192, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 6)
!63 = !{!64}
!64 = !DISubrange(count: 1)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !45, file: !44, line: 100, baseType: !55, size: 32, offset: 352)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !45, file: !44, line: 101, baseType: !67, size: 448, offset: 384)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 448, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 14)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "scrollX", scope: !45, file: !44, line: 102, baseType: !71, size: 64, offset: 832)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 64, elements: !74)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !13, line: 21, baseType: !73)
!73 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!74 = !{!75}
!75 = !DISubrange(count: 2)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "scrollY", scope: !45, file: !44, line: 103, baseType: !71, size: 64, offset: 896)
!77 = !{i32 7, !"Dwarf Version", i32 4}
!78 = !{i32 2, !"Debug Info Version", i32 3}
!79 = !{i32 1, !"wchar_size", i32 2}
!80 = !{i32 8, !"PIC Level", i32 2}
!81 = !{i32 7, !"uwtable", i32 2}
!82 = !{i32 1, !"MaxTLSAlign", i32 65536}
!83 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!84 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!85 = distinct !DISubprogram(name: "ModeBg_Init", scope: !27, file: !27, line: 14, type: !86, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !89, keyInstructions: true)
!86 = !DISubroutineType(types: !87)
!87 = !{null, !88}
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "pack", arg: 1, scope: !85, file: !27, line: 14, type: !88)
!91 = !DILocalVariable(name: "res", scope: !85, file: !27, line: 15, type: !5)
!92 = distinct !DIAssignID()
!93 = !DILocation(line: 0, scope: !85)
!94 = !DILocation(line: 15, column: 5, scope: !85)
!95 = distinct !DIAssignID()
!96 = !DILocation(line: 17, column: 15, scope: !85, atomGroup: 2, atomRank: 3)
!97 = !DILocation(line: 17, column: 15, scope: !85, atomGroup: 2, atomRank: 2)
!98 = !DILocation(line: 17, column: 13, scope: !85, atomGroup: 2, atomRank: 1)
!99 = !DILocation(line: 18, column: 5, scope: !85)
!100 = !DILocation(line: 19, column: 39, scope: !85)
!101 = !DILocation(line: 19, column: 72, scope: !85)
!102 = !DILocation(line: 19, column: 113, scope: !85)
!103 = !DILocation(line: 19, column: 68, scope: !85, atomGroup: 3, atomRank: 2)
!104 = !DILocation(line: 19, column: 9, scope: !85, atomGroup: 3, atomRank: 1)
!105 = distinct !DIAssignID()
!106 = !DILocation(line: 20, column: 31, scope: !85)
!107 = !DILocation(line: 20, column: 5, scope: !85)
!108 = !DILocation(line: 21, column: 19, scope: !85, atomGroup: 4, atomRank: 2)
!109 = !DILocation(line: 21, column: 5, scope: !85)
!110 = !DILocation(line: 21, column: 14, scope: !85)
!111 = !DILocation(line: 21, column: 17, scope: !85, atomGroup: 4, atomRank: 1)
!112 = !DILocation(line: 22, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !85, file: !27, line: 22, column: 9)
!114 = !DILocation(line: 22, column: 20, scope: !113)
!115 = !DILocation(line: 22, column: 28, scope: !113, atomGroup: 5, atomRank: 2)
!116 = !DILocation(line: 22, column: 28, scope: !113, atomGroup: 5, atomRank: 1)
!117 = !DILocation(line: 25, column: 72, scope: !85)
!118 = !DILocation(line: 25, column: 114, scope: !85)
!119 = !DILocation(line: 25, column: 68, scope: !85, atomGroup: 7, atomRank: 2)
!120 = !DILocation(line: 25, column: 9, scope: !85, atomGroup: 7, atomRank: 1)
!121 = distinct !DIAssignID()
!122 = !DILocation(line: 26, column: 31, scope: !85)
!123 = !DILocation(line: 26, column: 5, scope: !85)
!124 = !DILocation(line: 27, column: 13, scope: !85)
!125 = !DILocation(line: 27, column: 24, scope: !85)
!126 = !DILocation(line: 27, column: 24, scope: !85, atomGroup: 8, atomRank: 2)
!127 = !DILocation(line: 27, column: 5, scope: !85, atomGroup: 8, atomRank: 1)
!128 = !DILocation(line: 29, column: 29, scope: !129)
!129 = distinct !DILexicalBlock(scope: !85, file: !27, line: 27, column: 33)
!130 = !DILocation(line: 29, column: 35, scope: !129)
!131 = !DILocation(line: 29, column: 39, scope: !129, atomGroup: 9, atomRank: 2)
!132 = !DILocation(line: 29, column: 9, scope: !129)
!133 = !DILocation(line: 29, column: 18, scope: !129)
!134 = !DILocation(line: 29, column: 25, scope: !129, atomGroup: 9, atomRank: 1)
!135 = !DILocation(line: 30, column: 29, scope: !129)
!136 = !DILocation(line: 30, column: 35, scope: !129)
!137 = !DILocation(line: 30, column: 39, scope: !129, atomGroup: 10, atomRank: 2)
!138 = !DILocation(line: 30, column: 9, scope: !129)
!139 = !DILocation(line: 30, column: 25, scope: !129, atomGroup: 10, atomRank: 1)
!140 = !DILocation(line: 31, column: 29, scope: !129)
!141 = !DILocation(line: 31, column: 35, scope: !129)
!142 = !DILocation(line: 31, column: 39, scope: !129, atomGroup: 11, atomRank: 2)
!143 = !DILocation(line: 31, column: 9, scope: !129)
!144 = !DILocation(line: 31, column: 25, scope: !129, atomGroup: 11, atomRank: 1)
!145 = !DILocation(line: 32, column: 29, scope: !129)
!146 = !DILocation(line: 32, column: 35, scope: !129)
!147 = !DILocation(line: 32, column: 9, scope: !129)
!148 = !DILocation(line: 32, column: 25, scope: !129, atomGroup: 12, atomRank: 1)
!149 = !DILocation(line: 33, column: 29, scope: !129)
!150 = !DILocation(line: 33, column: 35, scope: !129)
!151 = !DILocation(line: 33, column: 39, scope: !129, atomGroup: 13, atomRank: 2)
!152 = !DILocation(line: 33, column: 9, scope: !129)
!153 = !DILocation(line: 33, column: 25, scope: !129, atomGroup: 13, atomRank: 1)
!154 = !DILocation(line: 34, column: 29, scope: !129)
!155 = !DILocation(line: 34, column: 35, scope: !129)
!156 = !DILocation(line: 34, column: 39, scope: !129, atomGroup: 14, atomRank: 2)
!157 = !DILocation(line: 35, column: 9, scope: !129, atomGroup: 15, atomRank: 1)
!158 = !DILocation(line: 37, column: 29, scope: !129)
!159 = !DILocation(line: 37, column: 35, scope: !129)
!160 = !DILocation(line: 37, column: 39, scope: !129, atomGroup: 16, atomRank: 2)
!161 = !DILocation(line: 37, column: 9, scope: !129)
!162 = !DILocation(line: 37, column: 18, scope: !129)
!163 = !DILocation(line: 37, column: 25, scope: !129, atomGroup: 16, atomRank: 1)
!164 = !DILocation(line: 38, column: 29, scope: !129)
!165 = !DILocation(line: 38, column: 35, scope: !129)
!166 = !DILocation(line: 38, column: 39, scope: !129, atomGroup: 17, atomRank: 2)
!167 = !DILocation(line: 38, column: 9, scope: !129)
!168 = !DILocation(line: 38, column: 25, scope: !129, atomGroup: 17, atomRank: 1)
!169 = !DILocation(line: 39, column: 29, scope: !129)
!170 = !DILocation(line: 39, column: 35, scope: !129)
!171 = !DILocation(line: 39, column: 9, scope: !129)
!172 = !DILocation(line: 39, column: 25, scope: !129, atomGroup: 18, atomRank: 1)
!173 = !DILocation(line: 40, column: 29, scope: !129)
!174 = !DILocation(line: 40, column: 35, scope: !129)
!175 = !DILocation(line: 40, column: 39, scope: !129, atomGroup: 19, atomRank: 2)
!176 = !DILocation(line: 40, column: 9, scope: !129)
!177 = !DILocation(line: 40, column: 25, scope: !129, atomGroup: 19, atomRank: 1)
!178 = !DILocation(line: 41, column: 29, scope: !129)
!179 = !DILocation(line: 41, column: 35, scope: !129)
!180 = !DILocation(line: 41, column: 39, scope: !129, atomGroup: 20, atomRank: 2)
!181 = !DILocation(line: 41, column: 9, scope: !129)
!182 = !DILocation(line: 41, column: 25, scope: !129, atomGroup: 20, atomRank: 1)
!183 = !DILocation(line: 42, column: 29, scope: !129)
!184 = !DILocation(line: 42, column: 35, scope: !129)
!185 = !DILocation(line: 42, column: 39, scope: !129, atomGroup: 21, atomRank: 2)
!186 = !DILocation(line: 43, column: 9, scope: !129, atomGroup: 22, atomRank: 1)
!187 = !DILocation(line: 45, column: 29, scope: !129)
!188 = !DILocation(line: 45, column: 35, scope: !129)
!189 = !DILocation(line: 45, column: 9, scope: !129)
!190 = !DILocation(line: 45, column: 18, scope: !129)
!191 = !DILocation(line: 45, column: 25, scope: !129, atomGroup: 23, atomRank: 1)
!192 = !DILocation(line: 46, column: 29, scope: !129)
!193 = !DILocation(line: 46, column: 35, scope: !129)
!194 = !DILocation(line: 46, column: 39, scope: !129, atomGroup: 24, atomRank: 2)
!195 = !DILocation(line: 46, column: 9, scope: !129)
!196 = !DILocation(line: 46, column: 25, scope: !129, atomGroup: 24, atomRank: 1)
!197 = !DILocation(line: 47, column: 29, scope: !129)
!198 = !DILocation(line: 47, column: 35, scope: !129)
!199 = !DILocation(line: 47, column: 39, scope: !129, atomGroup: 25, atomRank: 2)
!200 = !DILocation(line: 47, column: 9, scope: !129)
!201 = !DILocation(line: 47, column: 25, scope: !129, atomGroup: 25, atomRank: 1)
!202 = !DILocation(line: 48, column: 29, scope: !129)
!203 = !DILocation(line: 48, column: 35, scope: !129)
!204 = !DILocation(line: 48, column: 39, scope: !129, atomGroup: 26, atomRank: 2)
!205 = !DILocation(line: 48, column: 9, scope: !129)
!206 = !DILocation(line: 48, column: 25, scope: !129, atomGroup: 26, atomRank: 1)
!207 = !DILocation(line: 49, column: 29, scope: !129)
!208 = !DILocation(line: 49, column: 35, scope: !129)
!209 = !DILocation(line: 49, column: 39, scope: !129, atomGroup: 27, atomRank: 2)
!210 = !DILocation(line: 49, column: 9, scope: !129)
!211 = !DILocation(line: 49, column: 25, scope: !129, atomGroup: 27, atomRank: 1)
!212 = !DILocation(line: 50, column: 29, scope: !129)
!213 = !DILocation(line: 50, column: 35, scope: !129)
!214 = !DILocation(line: 50, column: 39, scope: !129, atomGroup: 28, atomRank: 2)
!215 = !DILocation(line: 51, column: 9, scope: !129, atomGroup: 29, atomRank: 1)
!216 = !DILocation(line: 54, column: 29, scope: !129)
!217 = !DILocation(line: 54, column: 35, scope: !129)
!218 = !DILocation(line: 54, column: 39, scope: !129, atomGroup: 30, atomRank: 2)
!219 = !DILocation(line: 54, column: 9, scope: !129)
!220 = !DILocation(line: 54, column: 18, scope: !129)
!221 = !DILocation(line: 54, column: 25, scope: !129, atomGroup: 30, atomRank: 1)
!222 = !DILocation(line: 55, column: 29, scope: !129)
!223 = !DILocation(line: 55, column: 35, scope: !129)
!224 = !DILocation(line: 55, column: 39, scope: !129, atomGroup: 31, atomRank: 2)
!225 = !DILocation(line: 55, column: 9, scope: !129)
!226 = !DILocation(line: 55, column: 25, scope: !129, atomGroup: 31, atomRank: 1)
!227 = !DILocation(line: 56, column: 29, scope: !129)
!228 = !DILocation(line: 56, column: 35, scope: !129)
!229 = !DILocation(line: 57, column: 9, scope: !129, atomGroup: 33, atomRank: 1)
!230 = !DILocation(line: 59, column: 29, scope: !129)
!231 = !DILocation(line: 59, column: 35, scope: !129)
!232 = !DILocation(line: 59, column: 39, scope: !129, atomGroup: 34, atomRank: 2)
!233 = !DILocation(line: 59, column: 9, scope: !129)
!234 = !DILocation(line: 59, column: 18, scope: !129)
!235 = !DILocation(line: 59, column: 25, scope: !129, atomGroup: 34, atomRank: 1)
!236 = !DILocation(line: 60, column: 29, scope: !129)
!237 = !DILocation(line: 60, column: 35, scope: !129)
!238 = !DILocation(line: 60, column: 39, scope: !129, atomGroup: 35, atomRank: 2)
!239 = !DILocation(line: 60, column: 9, scope: !129)
!240 = !DILocation(line: 60, column: 25, scope: !129, atomGroup: 35, atomRank: 1)
!241 = !DILocation(line: 61, column: 29, scope: !129)
!242 = !DILocation(line: 61, column: 35, scope: !129)
!243 = !DILocation(line: 61, column: 39, scope: !129, atomGroup: 36, atomRank: 2)
!244 = !DILocation(line: 61, column: 9, scope: !129)
!245 = !DILocation(line: 61, column: 25, scope: !129, atomGroup: 36, atomRank: 1)
!246 = !DILocation(line: 62, column: 30, scope: !129)
!247 = !DILocation(line: 62, column: 36, scope: !129)
!248 = !DILocation(line: 62, column: 9, scope: !129)
!249 = !DILocation(line: 62, column: 26, scope: !129, atomGroup: 37, atomRank: 1)
!250 = !DILocation(line: 63, column: 30, scope: !129)
!251 = !DILocation(line: 63, column: 36, scope: !129)
!252 = !DILocation(line: 63, column: 40, scope: !129, atomGroup: 38, atomRank: 2)
!253 = !DILocation(line: 63, column: 9, scope: !129)
!254 = !DILocation(line: 63, column: 26, scope: !129, atomGroup: 38, atomRank: 1)
!255 = !DILocation(line: 64, column: 30, scope: !129)
!256 = !DILocation(line: 64, column: 36, scope: !129)
!257 = !DILocation(line: 64, column: 40, scope: !129, atomGroup: 39, atomRank: 2)
!258 = !DILocation(line: 64, column: 9, scope: !129)
!259 = !DILocation(line: 64, column: 26, scope: !129, atomGroup: 39, atomRank: 1)
!260 = !DILocation(line: 65, column: 29, scope: !129)
!261 = !DILocation(line: 65, column: 35, scope: !129)
!262 = !DILocation(line: 65, column: 39, scope: !129, atomGroup: 40, atomRank: 2)
!263 = !DILocation(line: 65, column: 9, scope: !129)
!264 = !DILocation(line: 65, column: 25, scope: !129, atomGroup: 40, atomRank: 1)
!265 = !DILocation(line: 66, column: 29, scope: !129)
!266 = !DILocation(line: 66, column: 35, scope: !129)
!267 = !DILocation(line: 66, column: 39, scope: !129, atomGroup: 41, atomRank: 2)
!268 = !DILocation(line: 66, column: 9, scope: !129)
!269 = !DILocation(line: 66, column: 25, scope: !129, atomGroup: 41, atomRank: 1)
!270 = !DILocation(line: 67, column: 29, scope: !129)
!271 = !DILocation(line: 67, column: 35, scope: !129)
!272 = !DILocation(line: 67, column: 39, scope: !129, atomGroup: 42, atomRank: 2)
!273 = !DILocation(line: 67, column: 9, scope: !129)
!274 = !DILocation(line: 67, column: 25, scope: !129, atomGroup: 42, atomRank: 1)
!275 = !DILocation(line: 68, column: 29, scope: !129)
!276 = !DILocation(line: 68, column: 35, scope: !129)
!277 = !DILocation(line: 68, column: 39, scope: !129, atomGroup: 43, atomRank: 2)
!278 = !DILocation(line: 68, column: 9, scope: !129)
!279 = !DILocation(line: 68, column: 25, scope: !129, atomGroup: 43, atomRank: 1)
!280 = !DILocation(line: 69, column: 29, scope: !129)
!281 = !DILocation(line: 69, column: 35, scope: !129)
!282 = !DILocation(line: 69, column: 39, scope: !129, atomGroup: 44, atomRank: 2)
!283 = !DILocation(line: 69, column: 9, scope: !129)
!284 = !DILocation(line: 69, column: 25, scope: !129, atomGroup: 44, atomRank: 1)
!285 = !DILocation(line: 70, column: 29, scope: !129)
!286 = !DILocation(line: 70, column: 35, scope: !129)
!287 = !DILocation(line: 70, column: 39, scope: !129, atomGroup: 45, atomRank: 2)
!288 = !DILocation(line: 70, column: 9, scope: !129)
!289 = !DILocation(line: 70, column: 25, scope: !129, atomGroup: 45, atomRank: 1)
!290 = !DILocation(line: 71, column: 29, scope: !129)
!291 = !DILocation(line: 71, column: 35, scope: !129)
!292 = !DILocation(line: 71, column: 39, scope: !129, atomGroup: 46, atomRank: 2)
!293 = !DILocation(line: 72, column: 9, scope: !129, atomGroup: 47, atomRank: 1)
!294 = !DILocation(line: 74, column: 29, scope: !129)
!295 = !DILocation(line: 74, column: 35, scope: !129)
!296 = !DILocation(line: 74, column: 39, scope: !129, atomGroup: 48, atomRank: 2)
!297 = !DILocation(line: 74, column: 9, scope: !129)
!298 = !DILocation(line: 74, column: 18, scope: !129)
!299 = !DILocation(line: 74, column: 25, scope: !129, atomGroup: 48, atomRank: 1)
!300 = !DILocation(line: 75, column: 29, scope: !129)
!301 = !DILocation(line: 75, column: 35, scope: !129)
!302 = !DILocation(line: 75, column: 9, scope: !129)
!303 = !DILocation(line: 75, column: 25, scope: !129, atomGroup: 49, atomRank: 1)
!304 = !DILocation(line: 76, column: 29, scope: !129)
!305 = !DILocation(line: 76, column: 35, scope: !129)
!306 = !DILocation(line: 76, column: 39, scope: !129, atomGroup: 50, atomRank: 2)
!307 = !DILocation(line: 76, column: 9, scope: !129)
!308 = !DILocation(line: 76, column: 25, scope: !129, atomGroup: 50, atomRank: 1)
!309 = !DILocation(line: 77, column: 29, scope: !129)
!310 = !DILocation(line: 77, column: 35, scope: !129)
!311 = !DILocation(line: 77, column: 39, scope: !129, atomGroup: 51, atomRank: 2)
!312 = !DILocation(line: 78, column: 9, scope: !129, atomGroup: 52, atomRank: 1)
!313 = !DILocation(line: 0, scope: !129)
!314 = !DILocation(line: 80, column: 19, scope: !85)
!315 = !DILocation(line: 80, column: 18, scope: !85)
!316 = !DILocation(line: 80, column: 72, scope: !85)
!317 = !DILocation(line: 80, column: 113, scope: !85)
!318 = !DILocation(line: 80, column: 68, scope: !85)
!319 = !DILocation(line: 80, column: 38, scope: !85)
!320 = !DILocation(line: 80, column: 130, scope: !85)
!321 = !DILocation(line: 80, column: 121, scope: !85)
!322 = !DILocation(line: 80, column: 5, scope: !85)
!323 = !DILocation(line: 81, column: 17, scope: !85)
!324 = !DILocation(line: 81, column: 16, scope: !85)
!325 = !DILocation(line: 81, column: 5, scope: !85)
!326 = !DILocation(line: 82, column: 1, scope: !85)
!327 = !DILocation(line: 82, column: 1, scope: !85, atomGroup: 53, atomRank: 1)
!328 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{!331, !12, !22, !12, !12}
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!332 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!333 = !DISubroutineType(types: !334)
!334 = !{!331, !331, !12, !22}
!335 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !331, !331, !331}
!338 = !DISubprogram(name: "Flash_Create", scope: !7, file: !7, line: 99, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !341, !331, !331}
!341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!342 = !DISubprogram(name: "Flash_Play", scope: !7, file: !7, line: 103, type: !343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !341, !12}
!345 = distinct !DISubprogram(name: "ModeBg_Term", scope: !27, file: !27, line: 85, type: !346, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!346 = !DISubroutineType(types: !347)
!347 = !{null}
!348 = !DILocation(line: 86, column: 9, scope: !349)
!349 = distinct !DILexicalBlock(scope: !345, file: !27, line: 86, column: 9)
!350 = !DILocation(line: 86, column: 20, scope: !349)
!351 = !DILocation(line: 86, column: 28, scope: !349, atomGroup: 1, atomRank: 2)
!352 = !DILocation(line: 86, column: 28, scope: !349, atomGroup: 1, atomRank: 1)
!353 = !DILocation(line: 87, column: 24, scope: !354)
!354 = distinct !DILexicalBlock(scope: !349, file: !27, line: 86, column: 34)
!355 = !DILocation(line: 87, column: 23, scope: !354)
!356 = !DILocation(line: 87, column: 9, scope: !354)
!357 = !DILocation(line: 88, column: 5, scope: !354)
!358 = !DILocation(line: 89, column: 9, scope: !359)
!359 = distinct !DILexicalBlock(scope: !345, file: !27, line: 89, column: 9)
!360 = !DILocation(line: 89, column: 17, scope: !359, atomGroup: 2, atomRank: 2)
!361 = !DILocation(line: 89, column: 17, scope: !359, atomGroup: 2, atomRank: 1)
!362 = !DILocation(line: 90, column: 19, scope: !363)
!363 = distinct !DILexicalBlock(scope: !359, file: !27, line: 89, column: 23)
!364 = !DILocation(line: 90, column: 9, scope: !363)
!365 = !DILocation(line: 91, column: 17, scope: !363, atomGroup: 3, atomRank: 1)
!366 = !DILocation(line: 92, column: 5, scope: !363)
!367 = !DILocation(line: 93, column: 1, scope: !345, atomGroup: 4, atomRank: 1)
!368 = !DISubprogram(name: "Flash_Destroy", scope: !7, file: !7, line: 100, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !341}
!371 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !331}
!374 = distinct !DISubprogram(name: "ModeBg_Draw", scope: !27, file: !27, line: 96, type: !346, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !375, keyInstructions: true)
!375 = !{!376, !382, !391, !395, !396, !398}
!376 = !DILocalVariable(name: "ref", scope: !374, file: !27, line: 97, type: !377)
!377 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !7, line: 35, baseType: !378)
!378 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !7, line: 32, size: 64, elements: !379)
!379 = !{!380, !381}
!380 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !378, file: !7, line: 33, baseType: !12, size: 32)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !378, file: !7, line: 34, baseType: !12, size: 32, offset: 32)
!382 = !DILocalVariable(name: "uv", scope: !374, file: !27, line: 98, type: !383)
!383 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !7, line: 44, baseType: !384)
!384 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !7, line: 38, size: 160, elements: !385)
!385 = !{!386, !387, !388, !389, !390}
!386 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !384, file: !7, line: 39, baseType: !12, size: 32)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !384, file: !7, line: 40, baseType: !12, size: 32, offset: 32)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !384, file: !7, line: 41, baseType: !12, size: 32, offset: 64)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !384, file: !7, line: 42, baseType: !12, size: 32, offset: 96)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !384, file: !7, line: 43, baseType: !12, size: 32, offset: 128)
!391 = !DILocalVariable(name: "name", scope: !374, file: !27, line: 99, type: !392)
!392 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 512, elements: !393)
!393 = !{!394}
!394 = !DISubrange(count: 64)
!395 = !DILocalVariable(name: "i", scope: !374, file: !27, line: 100, type: !12)
!396 = !DILocalVariable(name: "flash", scope: !374, file: !27, line: 101, type: !397)
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!398 = !DILocalVariable(name: "speed", scope: !399, file: !27, line: 113, type: !403)
!399 = distinct !DILexicalBlock(scope: !400, file: !27, line: 112, column: 17)
!400 = distinct !DILexicalBlock(scope: !401, file: !27, line: 111, column: 37)
!401 = distinct !DILexicalBlock(scope: !402, file: !27, line: 109, column: 34)
!402 = distinct !DILexicalBlock(scope: !374, file: !27, line: 109, column: 9)
!403 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 128, elements: !15)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 0, scope: !374)
!406 = distinct !DIAssignID()
!407 = distinct !DIAssignID()
!408 = distinct !DIAssignID()
!409 = !DILocation(line: 0, scope: !399)
!410 = !DILocation(line: 97, column: 5, scope: !374)
!411 = !DILocation(line: 98, column: 5, scope: !374)
!412 = !DILocation(line: 99, column: 5, scope: !374)
!413 = !DILocation(line: 103, column: 9, scope: !414)
!414 = distinct !DILexicalBlock(scope: !374, file: !27, line: 103, column: 9)
!415 = !DILocation(line: 103, column: 20, scope: !414)
!416 = !DILocation(line: 103, column: 28, scope: !414, atomGroup: 1, atomRank: 2)
!417 = !DILocation(line: 103, column: 28, scope: !414, atomGroup: 1, atomRank: 1)
!418 = !DILocation(line: 105, column: 28, scope: !419)
!419 = distinct !DILexicalBlock(scope: !420, file: !27, line: 104, column: 33)
!420 = distinct !DILexicalBlock(scope: !421, file: !27, line: 104, column: 9)
!421 = distinct !DILexicalBlock(scope: !414, file: !27, line: 103, column: 34)
!422 = !DILocation(line: 105, column: 27, scope: !419)
!423 = !DILocation(line: 105, column: 13, scope: !419)
!424 = !DILocation(line: 108, column: 24, scope: !374)
!425 = !DILocation(line: 108, column: 33, scope: !374)
!426 = !DILocation(line: 108, column: 5, scope: !374)
!427 = !DILocation(line: 109, column: 9, scope: !402)
!428 = !DILocation(line: 109, column: 20, scope: !402)
!429 = !DILocation(line: 109, column: 28, scope: !402, atomGroup: 7, atomRank: 2)
!430 = !DILocation(line: 109, column: 28, scope: !402, atomGroup: 7, atomRank: 1)
!431 = !DILocation(line: 110, column: 18, scope: !401)
!432 = !DILocation(line: 111, column: 9, scope: !401, atomGroup: 9, atomRank: 1)
!433 = !DILocation(line: 116, column: 23, scope: !434, atomGroup: 14, atomRank: 1)
!434 = distinct !DILexicalBlock(scope: !435, file: !27, line: 115, column: 37)
!435 = distinct !DILexicalBlock(scope: !399, file: !27, line: 115, column: 13)
!436 = distinct !DIAssignID()
!437 = !DILocation(line: 117, column: 23, scope: !434, atomGroup: 15, atomRank: 1)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 118, column: 23, scope: !434, atomGroup: 16, atomRank: 1)
!440 = distinct !DIAssignID()
!441 = !DILocation(line: 119, column: 23, scope: !434, atomGroup: 17, atomRank: 1)
!442 = distinct !DIAssignID()
!443 = !DILocation(line: 120, column: 17, scope: !434)
!444 = !DILocation(line: 121, column: 17, scope: !434)
!445 = !DILocation(line: 122, column: 53, scope: !434)
!446 = !DILocation(line: 122, column: 62, scope: !434)
!447 = !DILocation(line: 122, column: 52, scope: !434)
!448 = !DILocation(line: 122, column: 17, scope: !434)
!449 = !DILocation(line: 123, column: 23, scope: !434, atomGroup: 18, atomRank: 1)
!450 = distinct !DIAssignID()
!451 = !DILocation(line: 124, column: 23, scope: !434, atomGroup: 19, atomRank: 1)
!452 = distinct !DIAssignID()
!453 = !DILocation(line: 125, column: 23, scope: !434, atomGroup: 20, atomRank: 1)
!454 = distinct !DIAssignID()
!455 = !DILocation(line: 126, column: 23, scope: !434, atomGroup: 21, atomRank: 1)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 127, column: 17, scope: !434)
!458 = !DILocation(line: 128, column: 17, scope: !434)
!459 = !DILocation(line: 129, column: 56, scope: !434)
!460 = !DILocation(line: 129, column: 65, scope: !434)
!461 = !DILocation(line: 129, column: 55, scope: !434)
!462 = !DILocation(line: 129, column: 17, scope: !434)
!463 = !DILocation(line: 116, column: 23, scope: !434, atomGroup: 57, atomRank: 1)
!464 = !DILocation(line: 117, column: 23, scope: !434, atomGroup: 58, atomRank: 1)
!465 = !DILocation(line: 118, column: 23, scope: !434, atomGroup: 59, atomRank: 1)
!466 = !DILocation(line: 119, column: 23, scope: !434, atomGroup: 60, atomRank: 1)
!467 = !DILocation(line: 123, column: 23, scope: !434, atomGroup: 61, atomRank: 1)
!468 = !DILocation(line: 124, column: 23, scope: !434, atomGroup: 62, atomRank: 1)
!469 = !DILocation(line: 125, column: 23, scope: !434, atomGroup: 63, atomRank: 1)
!470 = !DILocation(line: 126, column: 23, scope: !434, atomGroup: 64, atomRank: 1)
!471 = !DILocation(line: 168, column: 21, scope: !401)
!472 = !DILocation(line: 134, column: 19, scope: !400, atomGroup: 25, atomRank: 1)
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 135, column: 16, scope: !400)
!475 = !DILocation(line: 135, column: 19, scope: !400, atomGroup: 26, atomRank: 1)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 136, column: 16, scope: !400)
!478 = !DILocation(line: 136, column: 19, scope: !400, atomGroup: 27, atomRank: 1)
!479 = distinct !DIAssignID()
!480 = !DILocation(line: 137, column: 16, scope: !400)
!481 = !DILocation(line: 137, column: 19, scope: !400, atomGroup: 28, atomRank: 1)
!482 = distinct !DIAssignID()
!483 = !DILocation(line: 138, column: 29, scope: !400)
!484 = !DILocation(line: 138, column: 13, scope: !400)
!485 = !DILocation(line: 139, column: 49, scope: !400)
!486 = !DILocation(line: 139, column: 58, scope: !400)
!487 = !DILocation(line: 139, column: 48, scope: !400)
!488 = !DILocation(line: 139, column: 13, scope: !400)
!489 = !DILocation(line: 140, column: 13, scope: !400, atomGroup: 29, atomRank: 1)
!490 = !DILocation(line: 142, column: 19, scope: !400, atomGroup: 30, atomRank: 1)
!491 = distinct !DIAssignID()
!492 = !DILocation(line: 143, column: 16, scope: !400)
!493 = !DILocation(line: 143, column: 19, scope: !400, atomGroup: 31, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 144, column: 16, scope: !400)
!496 = !DILocation(line: 144, column: 19, scope: !400, atomGroup: 32, atomRank: 1)
!497 = distinct !DIAssignID()
!498 = !DILocation(line: 145, column: 16, scope: !400)
!499 = !DILocation(line: 145, column: 19, scope: !400, atomGroup: 33, atomRank: 1)
!500 = distinct !DIAssignID()
!501 = !DILocation(line: 146, column: 29, scope: !400)
!502 = !DILocation(line: 146, column: 13, scope: !400)
!503 = !DILocation(line: 147, column: 49, scope: !400)
!504 = !DILocation(line: 147, column: 58, scope: !400)
!505 = !DILocation(line: 147, column: 48, scope: !400)
!506 = !DILocation(line: 147, column: 13, scope: !400)
!507 = !DILocation(line: 148, column: 13, scope: !400, atomGroup: 34, atomRank: 1)
!508 = !DILocation(line: 150, column: 19, scope: !400, atomGroup: 35, atomRank: 1)
!509 = distinct !DIAssignID()
!510 = !DILocation(line: 151, column: 16, scope: !400)
!511 = !DILocation(line: 151, column: 19, scope: !400, atomGroup: 36, atomRank: 1)
!512 = distinct !DIAssignID()
!513 = !DILocation(line: 152, column: 16, scope: !400)
!514 = !DILocation(line: 152, column: 19, scope: !400, atomGroup: 37, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 153, column: 16, scope: !400)
!517 = !DILocation(line: 153, column: 19, scope: !400, atomGroup: 38, atomRank: 1)
!518 = distinct !DIAssignID()
!519 = !DILocation(line: 154, column: 29, scope: !400)
!520 = !DILocation(line: 154, column: 13, scope: !400)
!521 = !DILocation(line: 155, column: 49, scope: !400)
!522 = !DILocation(line: 155, column: 58, scope: !400)
!523 = !DILocation(line: 155, column: 48, scope: !400)
!524 = !DILocation(line: 155, column: 13, scope: !400)
!525 = !DILocation(line: 156, column: 13, scope: !400, atomGroup: 39, atomRank: 1)
!526 = !DILocation(line: 158, column: 19, scope: !400, atomGroup: 40, atomRank: 1)
!527 = distinct !DIAssignID()
!528 = !DILocation(line: 159, column: 16, scope: !400)
!529 = !DILocation(line: 159, column: 19, scope: !400, atomGroup: 41, atomRank: 1)
!530 = distinct !DIAssignID()
!531 = !DILocation(line: 160, column: 16, scope: !400)
!532 = !DILocation(line: 160, column: 19, scope: !400, atomGroup: 42, atomRank: 1)
!533 = distinct !DIAssignID()
!534 = !DILocation(line: 161, column: 16, scope: !400)
!535 = !DILocation(line: 161, column: 19, scope: !400, atomGroup: 43, atomRank: 1)
!536 = distinct !DIAssignID()
!537 = !DILocation(line: 162, column: 29, scope: !400)
!538 = !DILocation(line: 162, column: 13, scope: !400)
!539 = !DILocation(line: 163, column: 49, scope: !400)
!540 = !DILocation(line: 163, column: 58, scope: !400)
!541 = !DILocation(line: 163, column: 48, scope: !400)
!542 = !DILocation(line: 163, column: 13, scope: !400)
!543 = !DILocation(line: 164, column: 13, scope: !400, atomGroup: 44, atomRank: 1)
!544 = !DILocation(line: 168, column: 20, scope: !401)
!545 = !DILocation(line: 168, column: 9, scope: !401)
!546 = !DILocation(line: 169, column: 5, scope: !401)
!547 = !DILocation(line: 170, column: 1, scope: !374)
!548 = !DILocation(line: 170, column: 1, scope: !374, atomGroup: 45, atomRank: 1)
!549 = !DISubprogram(name: "Flash_Advance", scope: !7, file: !7, line: 101, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubprogram(name: "Sprite_DrawPicture", scope: !7, file: !7, line: 93, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubroutineType(types: !552)
!552 = !{null, !331, !12, !12, !12}
!553 = !DISubprogram(name: "sprintf", scope: !7, file: !7, line: 87, type: !554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubroutineType(types: !555)
!555 = !{!12, !556, !557, null}
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !558, size: 64)
!558 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!559 = !DISubprogram(name: "Flash_FindLabel", scope: !7, file: !7, line: 105, type: !560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!560 = !DISubroutineType(types: !561)
!561 = !{null, !341, !556, !556, !562}
!562 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 64)
!563 = !DISubprogram(name: "FlashAnim_Scroll", scope: !7, file: !7, line: 115, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{null, !341, !562, !566, !567, !567, !72, !72}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !383, size: 64)
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!568 = !DISubprogram(name: "Flash_Draw", scope: !7, file: !7, line: 102, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
