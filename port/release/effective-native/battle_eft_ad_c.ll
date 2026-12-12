; ModuleID = '/src/src/battle/eft_ad_c.c'
source_filename = "/src/src/battle/eft_ad_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftAdVec = type { float, float, float, float }
%struct.EftAdScr = type { i32, i32, i32, i32 }
%struct.EftAdCOtSlot = type { [2 x %struct.EftAdCOtEntry] }
%struct.EftAdCOtEntry = type { i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftSprUvScale = external global %struct.EftAdVec, align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpr_DrawFlat(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, ptr noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11, i32 noundef %12, ptr noundef readonly captures(none) %13) local_unnamed_addr #0 !dbg !80 {
  %15 = alloca %struct.EftAdScr, align 16, !DIAssignID !123
    #dbg_assign(i1 poison, !100, !DIExpression(), !123, ptr %15, !DIExpression(), !124)
    #dbg_value(i32 %0, !86, !DIExpression(), !124)
    #dbg_value(i32 %1, !87, !DIExpression(), !124)
    #dbg_value(i32 %2, !88, !DIExpression(), !124)
    #dbg_value(i32 %3, !89, !DIExpression(), !124)
    #dbg_value(float %4, !90, !DIExpression(), !124)
    #dbg_value(float %5, !91, !DIExpression(), !124)
    #dbg_value(float %6, !92, !DIExpression(), !124)
    #dbg_value(float %7, !93, !DIExpression(), !124)
    #dbg_value(ptr %8, !94, !DIExpression(), !124)
    #dbg_value(i32 %9, !95, !DIExpression(), !124)
    #dbg_value(i32 %10, !96, !DIExpression(), !124)
    #dbg_value(i32 %11, !97, !DIExpression(), !124)
    #dbg_value(i32 %12, !98, !DIExpression(), !124)
    #dbg_value(ptr %13, !99, !DIExpression(), !124)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #3, !dbg !125
    #dbg_value(float poison, !117, !DIExpression(), !124)
    #dbg_value(i64 1, !122, !DIExpression(), !124)
  %16 = icmp eq i32 %9, 0, !dbg !126
  %17 = icmp eq i32 %10, 0
  %18 = or i1 %16, %17, !dbg !128
  br i1 %18, label %214, label %19, !dbg !128

19:                                               ; preds = %14
  %20 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !129
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 564, !dbg !130
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !131
    #dbg_value(float %22, !117, !DIExpression(), !124)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320, !dbg !132
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !133
  %25 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %15, ptr noundef %24, ptr noundef %8) #4, !dbg !134
  %26 = fmul float %22, 4.096000e+03, !dbg !135
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !136
  %28 = load i32, ptr %27, align 4, !dbg !136
  %29 = sitofp i32 %28 to float, !dbg !137
  %30 = fdiv float %26, %29, !dbg !138
  %31 = fptoui float %30 to i32, !dbg !139
    #dbg_value(i32 %31, !118, !DIExpression(), !124)
  %32 = mul i32 %9, %31, !dbg !140
  %33 = lshr i32 %32, 12, !dbg !141
    #dbg_value(i32 %33, !95, !DIExpression(), !124)
  %34 = mul i32 %10, %31, !dbg !142
  %35 = lshr i32 %34, 12, !dbg !143
    #dbg_value(i32 %35, !96, !DIExpression(), !124)
  %36 = icmp ult i32 %32, 8192, !dbg !144
  %37 = icmp ult i32 %34, 8192
  %38 = or i1 %36, %37, !dbg !146
  br i1 %38, label %214, label %39, !dbg !146

39:                                               ; preds = %19
  %40 = load i32, ptr %15, align 16, !dbg !147
  %41 = sub i32 %40, %33, !dbg !149
  %42 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !150
  %43 = load i32, ptr %42, align 4, !dbg !150
  %44 = sub i32 %43, %35, !dbg !151
  %45 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !152
  %46 = load i32, ptr %45, align 8, !dbg !152
  %47 = call i32 @EftSpr_IsOffScreen(i32 noundef %41, i32 noundef %44, i32 noundef %46) #4, !dbg !153
  %48 = icmp eq i32 %47, 0, !dbg !154
  br i1 %48, label %49, label %214, !dbg !155

49:                                               ; preds = %39
  %50 = load i32, ptr %15, align 16, !dbg !156
  %51 = sub i32 %50, %33, !dbg !158
  %52 = load i32, ptr %42, align 4, !dbg !159
  %53 = add i32 %52, %35, !dbg !160
  %54 = load i32, ptr %45, align 8, !dbg !161
  %55 = call i32 @EftSpr_IsOffScreen(i32 noundef %51, i32 noundef %53, i32 noundef %54) #4, !dbg !162
  %56 = icmp eq i32 %55, 0, !dbg !163
  br i1 %56, label %57, label %214, !dbg !164

57:                                               ; preds = %49
  %58 = load i32, ptr %15, align 16, !dbg !165
  %59 = add i32 %58, %33, !dbg !167
  %60 = load i32, ptr %42, align 4, !dbg !168
  %61 = add i32 %60, %35, !dbg !169
  %62 = load i32, ptr %45, align 8, !dbg !170
  %63 = call i32 @EftSpr_IsOffScreen(i32 noundef %59, i32 noundef %61, i32 noundef %62) #4, !dbg !171
  %64 = icmp eq i32 %63, 0, !dbg !172
  br i1 %64, label %65, label %214, !dbg !173

65:                                               ; preds = %57
  %66 = load i32, ptr %15, align 16, !dbg !174
  %67 = add i32 %66, %33, !dbg !176
  %68 = load i32, ptr %42, align 4, !dbg !177
  %69 = sub i32 %68, %35, !dbg !178
  %70 = load i32, ptr %45, align 8, !dbg !179
  %71 = call i32 @EftSpr_IsOffScreen(i32 noundef %67, i32 noundef %69, i32 noundef %70) #4, !dbg !180
  %72 = icmp eq i32 %71, 0, !dbg !181
  br i1 %72, label %73, label %214, !dbg !182

73:                                               ; preds = %65
  %74 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !183
    #dbg_value(ptr addrspace(271) %74, !109, !DIExpression(), !124)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 128, !dbg !184
  store ptr addrspace(271) %75, ptr @gOtCur, align 4, !dbg !185
  %76 = zext i32 %11 to i64, !dbg !186
    #dbg_value(i32 %11, !121, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !124)
  %77 = shl i64 %76, 56, !dbg !187
  %78 = ashr exact i64 %77, 47, !dbg !188
  %79 = or disjoint i64 %78, 84, !dbg !189
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 32, !dbg !190
  store i64 %79, ptr addrspace(271) %80, align 8, !dbg !191
  store i32 536870919, ptr addrspace(271) %74, align 8, !dbg !192
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 8, !dbg !193
  store i32 268435456, ptr addrspace(271) %81, align 8, !dbg !194
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 12, !dbg !195
  store i32 1342177287, ptr addrspace(271) %82, align 4, !dbg !196
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !197
  store i64 -4323455642275643391, ptr addrspace(271) %83, align 8, !dbg !198
  %84 = shl i32 %11, 24, !dbg !199
  %85 = ashr exact i32 %84, 20, !dbg !200
  %86 = sext i32 %85 to i64, !dbg !201
  %87 = add nsw i64 %86, 268436062347616, !dbg !202
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 24, !dbg !203
  store i64 %87, ptr addrspace(271) %88, align 8, !dbg !204
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4, !dbg !205
  store ptr addrspace(271) null, ptr addrspace(271) %89, align 4, !dbg !206
    #dbg_value(i32 %12, !120, !DIExpression(), !124)
  %90 = icmp sgt i32 %12, 1, !dbg !207
  %91 = add nsw i32 %12, -2
  %92 = select i1 %90, i32 %91, i32 %12, !dbg !209
    #dbg_value(i32 %92, !120, !DIExpression(), !124)
  %93 = load i64, ptr %13, align 8, !dbg !210
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 40, !dbg !211
  store i64 %93, ptr addrspace(271) %94, align 8, !dbg !212
  %95 = trunc i32 %0 to i8, !dbg !213
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 48, !dbg !214
  store i8 %95, ptr addrspace(271) %96, align 8, !dbg !215
  %97 = trunc i32 %1 to i8, !dbg !216
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 49, !dbg !217
  store i8 %97, ptr addrspace(271) %98, align 1, !dbg !218
  %99 = trunc i32 %2 to i8, !dbg !219
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 50, !dbg !220
  store i8 %99, ptr addrspace(271) %100, align 2, !dbg !221
  %101 = trunc i32 %3 to i8, !dbg !222
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 51, !dbg !223
  store i8 %101, ptr addrspace(271) %102, align 1, !dbg !224
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 52, !dbg !225
  store float 1.000000e+00, ptr addrspace(271) %103, align 4, !dbg !226
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 56, !dbg !227
  store float %4, ptr addrspace(271) %104, align 8, !dbg !228
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 60, !dbg !229
  store float %5, ptr addrspace(271) %105, align 4, !dbg !230
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 72, !dbg !231
  store float %4, ptr addrspace(271) %106, align 8, !dbg !232
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 76, !dbg !233
  store float %7, ptr addrspace(271) %107, align 4, !dbg !234
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 88, !dbg !235
  store float %6, ptr addrspace(271) %108, align 8, !dbg !236
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 92, !dbg !237
  store float %5, ptr addrspace(271) %109, align 4, !dbg !238
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 104, !dbg !239
  store float %6, ptr addrspace(271) %110, align 8, !dbg !240
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 108, !dbg !241
  store float %7, ptr addrspace(271) %111, align 4, !dbg !242
  %112 = load i32, ptr %15, align 16, !dbg !243
  %113 = sub i32 %112, %33, !dbg !244
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 64, !dbg !245
  %115 = load i64, ptr addrspace(271) %114, align 8, !dbg !246
  %116 = and i32 %113, 65535, !dbg !246
  %117 = zext nneg i32 %116 to i64, !dbg !246
  %118 = and i64 %115, -65536, !dbg !246
  %119 = or disjoint i64 %118, %117, !dbg !247
  store i64 %119, ptr addrspace(271) %114, align 8, !dbg !248
  %120 = load i32, ptr %42, align 4, !dbg !249
  %121 = sub i32 %120, %35, !dbg !250
  %122 = shl i32 %121, 16, !dbg !251
  %123 = zext i32 %122 to i64, !dbg !251
  %124 = and i64 %119, -4294901761, !dbg !251
  %125 = or disjoint i64 %124, %123, !dbg !252
  store i64 %125, ptr addrspace(271) %114, align 8, !dbg !253
  %126 = load i32, ptr %45, align 8, !dbg !254
  %127 = and i32 %126, 16777215, !dbg !255
  %128 = zext nneg i32 %127 to i64, !dbg !255
  %129 = shl nuw nsw i64 %128, 32, !dbg !255
  %130 = and i64 %125, 4294967295, !dbg !255
  %131 = or disjoint i64 %130, %129, !dbg !256
  %132 = or disjoint i64 %131, -72057594037927936, !dbg !257
  store i64 %132, ptr addrspace(271) %114, align 8, !dbg !258
  %133 = load i32, ptr %15, align 16, !dbg !259
  %134 = add i32 %133, %33, !dbg !260
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 80, !dbg !261
  %136 = load i64, ptr addrspace(271) %135, align 8, !dbg !262
  %137 = and i32 %134, 65535, !dbg !262
  %138 = zext nneg i32 %137 to i64, !dbg !262
  %139 = and i64 %136, -65536, !dbg !262
  %140 = or disjoint i64 %139, %138, !dbg !263
  store i64 %140, ptr addrspace(271) %135, align 8, !dbg !264
  %141 = load i32, ptr %42, align 4, !dbg !265
  %142 = sub i32 %141, %35, !dbg !266
  %143 = shl i32 %142, 16, !dbg !267
  %144 = zext i32 %143 to i64, !dbg !267
  %145 = and i64 %140, -4294901761, !dbg !267
  %146 = or disjoint i64 %145, %144, !dbg !268
  store i64 %146, ptr addrspace(271) %135, align 8, !dbg !269
  %147 = load i32, ptr %45, align 8, !dbg !270
  %148 = and i32 %147, 16777215, !dbg !271
  %149 = zext nneg i32 %148 to i64, !dbg !271
  %150 = shl nuw nsw i64 %149, 32, !dbg !271
  %151 = and i64 %146, 4294967295, !dbg !271
  %152 = or disjoint i64 %151, %150, !dbg !272
  %153 = or disjoint i64 %152, -72057594037927936, !dbg !273
  store i64 %153, ptr addrspace(271) %135, align 8, !dbg !274
  %154 = load i32, ptr %15, align 16, !dbg !275
  %155 = sub i32 %154, %33, !dbg !276
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 96, !dbg !277
  %157 = load i64, ptr addrspace(271) %156, align 8, !dbg !278
  %158 = and i32 %155, 65535, !dbg !278
  %159 = zext nneg i32 %158 to i64, !dbg !278
  %160 = and i64 %157, -65536, !dbg !278
  %161 = or disjoint i64 %160, %159, !dbg !279
  store i64 %161, ptr addrspace(271) %156, align 8, !dbg !280
  %162 = load i32, ptr %42, align 4, !dbg !281
  %163 = add i32 %162, %35, !dbg !282
  %164 = shl i32 %163, 16, !dbg !283
  %165 = zext i32 %164 to i64, !dbg !283
  %166 = and i64 %161, -4294901761, !dbg !283
  %167 = or disjoint i64 %166, %165, !dbg !284
  store i64 %167, ptr addrspace(271) %156, align 8, !dbg !285
  %168 = load i32, ptr %45, align 8, !dbg !286
  %169 = and i32 %168, 16777215, !dbg !287
  %170 = zext nneg i32 %169 to i64, !dbg !287
  %171 = shl nuw nsw i64 %170, 32, !dbg !287
  %172 = and i64 %167, 4294967295, !dbg !287
  %173 = or disjoint i64 %172, %171, !dbg !288
  %174 = or disjoint i64 %173, -72057594037927936, !dbg !289
  store i64 %174, ptr addrspace(271) %156, align 8, !dbg !290
  %175 = load i32, ptr %15, align 16, !dbg !291
  %176 = add i32 %175, %33, !dbg !292
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 112, !dbg !293
  %178 = load i64, ptr addrspace(271) %177, align 8, !dbg !294
  %179 = and i32 %176, 65535, !dbg !294
  %180 = zext nneg i32 %179 to i64, !dbg !294
  %181 = and i64 %178, -65536, !dbg !294
  %182 = or disjoint i64 %181, %180, !dbg !295
  store i64 %182, ptr addrspace(271) %177, align 8, !dbg !296
  %183 = load i32, ptr %42, align 4, !dbg !297
  %184 = add i32 %183, %35, !dbg !298
  %185 = shl i32 %184, 16, !dbg !299
  %186 = zext i32 %185 to i64, !dbg !299
  %187 = and i64 %182, -4294901761, !dbg !299
  %188 = or disjoint i64 %187, %186, !dbg !300
  store i64 %188, ptr addrspace(271) %177, align 8, !dbg !301
  %189 = load i32, ptr %45, align 8, !dbg !302
  %190 = and i32 %189, 16777215, !dbg !303
  %191 = zext nneg i32 %190 to i64, !dbg !303
  %192 = shl nuw nsw i64 %191, 32, !dbg !303
  %193 = and i64 %188, 4294967295, !dbg !303
  %194 = or disjoint i64 %193, %192, !dbg !304
  %195 = or disjoint i64 %194, -72057594037927936, !dbg !305
  store i64 %195, ptr addrspace(271) %177, align 8, !dbg !306
  %196 = load i32, ptr %45, align 8, !dbg !307
  %197 = ashr i32 %196, 8, !dbg !308
    #dbg_value(i32 %197, !119, !DIExpression(), !124)
  %198 = icmp slt i32 %197, 0, !dbg !309
  br i1 %198, label %199, label %201, !dbg !311

199:                                              ; preds = %73
  %200 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !312
    #dbg_value(ptr addrspace(271) %210, !110, !DIExpression(), !124)
  br label %208, !dbg !314

201:                                              ; preds = %73
  %202 = icmp samesign ugt i32 %197, 4095, !dbg !315
  %203 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !317
    #dbg_value(ptr addrspace(271) %210, !110, !DIExpression(), !124)
    #dbg_value(ptr addrspace(271) %210, !110, !DIExpression(), !124)
  br i1 %202, label %204, label %206, !dbg !318

204:                                              ; preds = %201
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 65520, !dbg !319
  br label %208, !dbg !321

206:                                              ; preds = %201
  %207 = getelementptr inbounds nuw %struct.EftAdCOtSlot, ptr addrspace(271) %203, i32 %197, !dbg !322
  br label %208

208:                                              ; preds = %204, %206, %199
  %209 = phi ptr addrspace(271) [ %205, %204 ], [ %207, %206 ], [ %200, %199 ]
  %210 = getelementptr inbounds %struct.EftAdCOtEntry, ptr addrspace(271) %209, i32 %92, !dbg !324
    #dbg_value(ptr addrspace(271) %210, !110, !DIExpression(), !124)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 4, !dbg !325
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !325
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 4, !dbg !326
  store ptr addrspace(271) %74, ptr addrspace(271) %213, align 4, !dbg !327
  store ptr addrspace(271) %74, ptr addrspace(271) %211, align 4, !dbg !328
  br label %214, !dbg !329

214:                                              ; preds = %65, %57, %49, %39, %19, %14, %208
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #3, !dbg !329
  ret void, !dbg !330
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !331 dso_local i32 @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local i32 @EftSpr_IsOffScreen(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpr_DrawRot(i8 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, i32 noundef %18, i32 noundef %19, ptr noundef readonly captures(none) %20) local_unnamed_addr #0 !dbg !345 {
  %22 = alloca %struct.EftAdScr, align 16, !DIAssignID !395
    #dbg_assign(i1 poison, !370, !DIExpression(), !395, ptr %22, !DIExpression(), !396)
  %23 = alloca [4 x %struct.EftAdScr], align 16, !DIAssignID !397
    #dbg_assign(i1 poison, !371, !DIExpression(), !397, ptr %23, !DIExpression(), !396)
  %24 = alloca %struct.EftAdVec, align 16, !DIAssignID !398
    #dbg_assign(i1 poison, !373, !DIExpression(), !398, ptr %24, !DIExpression(), !396)
  %25 = alloca [4 x %struct.EftAdVec], align 16, !DIAssignID !399
    #dbg_assign(i1 poison, !381, !DIExpression(), !399, ptr %25, !DIExpression(), !396)
  %26 = alloca %struct.Mtx44, align 4, !DIAssignID !400
    #dbg_assign(i1 poison, !383, !DIExpression(), !400, ptr %26, !DIExpression(), !396)
    #dbg_value(i8 %0, !349, !DIExpression(), !396)
    #dbg_value(i8 %1, !350, !DIExpression(), !396)
    #dbg_value(i8 %2, !351, !DIExpression(), !396)
    #dbg_value(i8 %3, !352, !DIExpression(), !396)
    #dbg_value(float %4, !353, !DIExpression(), !396)
    #dbg_value(float %5, !354, !DIExpression(), !396)
    #dbg_value(float %6, !355, !DIExpression(), !396)
    #dbg_value(float %7, !356, !DIExpression(), !396)
    #dbg_value(float %8, !357, !DIExpression(), !396)
    #dbg_value(float %9, !358, !DIExpression(), !396)
    #dbg_value(float %10, !359, !DIExpression(), !396)
    #dbg_value(float %11, !360, !DIExpression(), !396)
    #dbg_value(i32 %12, !361, !DIExpression(), !396)
    #dbg_value(i32 %13, !362, !DIExpression(), !396)
    #dbg_value(i32 %14, !363, !DIExpression(), !396)
    #dbg_value(i32 %15, !364, !DIExpression(), !396)
    #dbg_value(i32 %16, !365, !DIExpression(), !396)
    #dbg_value(i32 %17, !366, !DIExpression(), !396)
    #dbg_value(i32 %18, !367, !DIExpression(), !396)
    #dbg_value(i32 %19, !368, !DIExpression(), !396)
    #dbg_value(ptr %20, !369, !DIExpression(), !396)
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #3, !dbg !401
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #3, !dbg !402
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #3, !dbg !403
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #3, !dbg !404
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #3, !dbg !405
  %27 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !406
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 564, !dbg !407
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !408
    #dbg_value(float %29, !386, !DIExpression(), !396)
    #dbg_value(i64 1, !394, !DIExpression(), !396)
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %4, float noundef %5, float noundef %6, float noundef 1.000000e+00) #4, !dbg !409
  %30 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !410
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 320, !dbg !411
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !412
  %33 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %22, ptr noundef %32, ptr noundef nonnull %24) #4, !dbg !413
  %34 = uitofp i32 %17 to float, !dbg !414
  %35 = fmul float %29, %34, !dbg !415
  %36 = getelementptr inbounds nuw i8, ptr %22, i64 12, !dbg !416
  %37 = load i32, ptr %36, align 4, !dbg !416
  %38 = sitofp i32 %37 to float, !dbg !417
  %39 = fdiv float %35, %38, !dbg !418
  %40 = fptoui float %39 to i32, !dbg !419
    #dbg_value(i32 %40, !387, !DIExpression(), !396)
  %41 = mul i32 %14, %40, !dbg !420
  %42 = lshr i32 %41, 12, !dbg !421
    #dbg_value(i32 %42, !363, !DIExpression(), !396)
  %43 = mul i32 %15, %40, !dbg !422
  %44 = lshr i32 %43, 12, !dbg !423
    #dbg_value(i32 %44, !364, !DIExpression(), !396)
  %45 = icmp ult i32 %41, 8192, !dbg !424
  %46 = icmp ult i32 %43, 8192
  %47 = or i1 %45, %46, !dbg !426
  br i1 %47, label %341, label %48, !dbg !426

48:                                               ; preds = %21
  %49 = fcmp ogt float %11, 0x400921FB40000000, !dbg !427
  br i1 %49, label %50, label %52, !dbg !429

50:                                               ; preds = %48
  %51 = fadd float %11, 0xC01921FB40000000, !dbg !430
    #dbg_value(float %51, !360, !DIExpression(), !396)
  br label %56, !dbg !432

52:                                               ; preds = %48
  %53 = fcmp olt float %11, 0xC00921FB40000000, !dbg !433
  br i1 %53, label %54, label %56, !dbg !435

54:                                               ; preds = %52
  %55 = fadd float %11, 0x401921FB40000000, !dbg !436
    #dbg_value(float %55, !360, !DIExpression(), !396)
  br label %56, !dbg !438

56:                                               ; preds = %52, %54, %50
  %57 = phi float [ %51, %50 ], [ %55, %54 ], [ %11, %52 ]
    #dbg_value(float %57, !360, !DIExpression(), !396)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %26) #4, !dbg !439
  call void @Mtx_RotateZ(ptr noundef nonnull %26, ptr noundef nonnull %26, float noundef %57) #4, !dbg !440
  %58 = mul i32 %12, %40, !dbg !441
  %59 = ashr i32 %58, 12, !dbg !443
  %60 = sub i32 0, %58, !dbg !443
  %61 = ashr i32 %60, 12, !dbg !443
  %62 = sub nsw i32 0, %61, !dbg !443
  %63 = icmp slt i32 %12, 0, !dbg !443
  %64 = select i1 %63, i32 %62, i32 %59, !dbg !443
    #dbg_value(i32 %64, !388, !DIExpression(), !396)
  %65 = mul i32 %13, %40, !dbg !444
  %66 = ashr i32 %65, 12, !dbg !446
  %67 = sub i32 0, %65, !dbg !446
  %68 = ashr i32 %67, 12, !dbg !446
  %69 = sub nsw i32 0, %68, !dbg !446
  %70 = icmp slt i32 %13, 0, !dbg !446
  %71 = select i1 %70, i32 %69, i32 %66, !dbg !446
    #dbg_value(i32 %71, !389, !DIExpression(), !396)
  %72 = sub nsw i32 %64, %42, !dbg !447
  store i32 %72, ptr %23, align 16, !dbg !448, !DIAssignID !449
    #dbg_assign(i32 %72, !371, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !449, ptr %23, !DIExpression(), !396)
  %73 = sub nsw i32 %71, %44, !dbg !450
  %74 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !451
  store i32 %73, ptr %74, align 4, !dbg !452, !DIAssignID !453
    #dbg_assign(i32 %73, !371, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !453, ptr %74, !DIExpression(), !396)
  %75 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !454
  store i32 0, ptr %75, align 8, !dbg !455, !DIAssignID !456
    #dbg_assign(i32 0, !371, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !456, ptr %75, !DIExpression(), !396)
  %76 = getelementptr inbounds nuw i8, ptr %23, i64 12, !dbg !457
  store i32 1, ptr %76, align 4, !dbg !458, !DIAssignID !459
    #dbg_assign(i32 1, !371, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !459, ptr %76, !DIExpression(), !396)
  %77 = getelementptr inbounds nuw i8, ptr %23, i64 16, !dbg !460
  store i32 %72, ptr %77, align 16, !dbg !461, !DIAssignID !462
    #dbg_assign(i32 %72, !371, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !462, ptr %77, !DIExpression(), !396)
  %78 = add nsw i32 %71, %44, !dbg !463
  %79 = getelementptr inbounds nuw i8, ptr %23, i64 20, !dbg !464
  store i32 %78, ptr %79, align 4, !dbg !465, !DIAssignID !466
    #dbg_assign(i32 %78, !371, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !466, ptr %79, !DIExpression(), !396)
  %80 = getelementptr inbounds nuw i8, ptr %23, i64 24, !dbg !467
  store i32 0, ptr %80, align 8, !dbg !468, !DIAssignID !469
    #dbg_assign(i32 0, !371, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !469, ptr %80, !DIExpression(), !396)
  %81 = getelementptr inbounds nuw i8, ptr %23, i64 28, !dbg !470
  store i32 1, ptr %81, align 4, !dbg !471, !DIAssignID !472
    #dbg_assign(i32 1, !371, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !472, ptr %81, !DIExpression(), !396)
  %82 = add nsw i32 %64, %42, !dbg !473
  %83 = getelementptr inbounds nuw i8, ptr %23, i64 32, !dbg !474
  store i32 %82, ptr %83, align 16, !dbg !475, !DIAssignID !476
    #dbg_assign(i32 %82, !371, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !476, ptr %83, !DIExpression(), !396)
  %84 = getelementptr inbounds nuw i8, ptr %23, i64 36, !dbg !477
  store i32 %73, ptr %84, align 4, !dbg !478, !DIAssignID !479
    #dbg_assign(i32 %73, !371, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !479, ptr %84, !DIExpression(), !396)
  %85 = getelementptr inbounds nuw i8, ptr %23, i64 40, !dbg !480
  store i32 0, ptr %85, align 8, !dbg !481, !DIAssignID !482
    #dbg_assign(i32 0, !371, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !482, ptr %85, !DIExpression(), !396)
  %86 = getelementptr inbounds nuw i8, ptr %23, i64 44, !dbg !483
  store i32 1, ptr %86, align 4, !dbg !484, !DIAssignID !485
    #dbg_assign(i32 1, !371, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !485, ptr %86, !DIExpression(), !396)
  %87 = getelementptr inbounds nuw i8, ptr %23, i64 48, !dbg !486
  store i32 %82, ptr %87, align 16, !dbg !487, !DIAssignID !488
    #dbg_assign(i32 %82, !371, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !488, ptr %87, !DIExpression(), !396)
  %88 = getelementptr inbounds nuw i8, ptr %23, i64 52, !dbg !489
  store i32 %78, ptr %88, align 4, !dbg !490, !DIAssignID !491
    #dbg_assign(i32 %78, !371, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !491, ptr %88, !DIExpression(), !396)
  %89 = getelementptr inbounds nuw i8, ptr %23, i64 56, !dbg !492
  store i32 0, ptr %89, align 8, !dbg !493, !DIAssignID !494
    #dbg_assign(i32 0, !371, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !494, ptr %89, !DIExpression(), !396)
  %90 = getelementptr inbounds nuw i8, ptr %23, i64 60, !dbg !495
  store i32 1, ptr %90, align 4, !dbg !496, !DIAssignID !497
    #dbg_assign(i32 1, !371, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !497, ptr %90, !DIExpression(), !396)
    #dbg_value(i32 0, !390, !DIExpression(), !396)
  %91 = addrspacecast ptr %23 to ptr addrspace(271)
  %92 = addrspacecast ptr %25 to ptr addrspace(271)
  %93 = addrspacecast ptr %74 to ptr addrspace(271)
  %94 = getelementptr inbounds nuw i8, ptr %25, i64 4
  %95 = addrspacecast ptr %94 to ptr addrspace(271)
  %96 = addrspacecast ptr %75 to ptr addrspace(271)
  %97 = getelementptr inbounds nuw i8, ptr %25, i64 8
  %98 = addrspacecast ptr %97 to ptr addrspace(271)
  %99 = addrspacecast ptr %76 to ptr addrspace(271)
  %100 = getelementptr inbounds nuw i8, ptr %25, i64 12
  %101 = addrspacecast ptr %100 to ptr addrspace(271)
    #dbg_value(i32 0, !390, !DIExpression(), !396)
    #dbg_value(i64 0, !390, !DIExpression(), !396)
  %102 = sitofp i32 %72 to float, !dbg !498
  store float %102, ptr addrspace(271) %92, align 16, !dbg !501
  %103 = sitofp i32 %73 to float, !dbg !502
  store float %103, ptr addrspace(271) %95, align 4, !dbg !503
  store float 0.000000e+00, ptr addrspace(271) %98, align 8, !dbg !504
  store float 1.000000e+00, ptr addrspace(271) %101, align 4, !dbg !505
  call void @Mtx_MulVec4(ptr noundef nonnull %25, ptr noundef nonnull %26, ptr noundef nonnull %25) #4, !dbg !506
  call void @Vec4_Mul(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef nonnull @gEftSprUvScale) #4, !dbg !507
  call void @Vec4_ToInt(ptr noundef nonnull %23, ptr noundef nonnull %25) #4, !dbg !508
    #dbg_value(i64 1, !390, !DIExpression(), !396)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 16, !dbg !509
  %105 = load i32, ptr addrspace(271) %104, align 16, !dbg !510
  %106 = sitofp i32 %105 to float, !dbg !511
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !512
  store float %106, ptr addrspace(271) %107, align 16, !dbg !513
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 16, !dbg !514
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !515
  %110 = sitofp i32 %109 to float, !dbg !516
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !517
  store float %110, ptr addrspace(271) %111, align 4, !dbg !518
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !519
  %113 = load i32, ptr addrspace(271) %112, align 8, !dbg !520
  %114 = sitofp i32 %113 to float, !dbg !521
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !522
  store float %114, ptr addrspace(271) %115, align 8, !dbg !523
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !524
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !525
  %118 = sitofp i32 %117 to float, !dbg !526
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !527
  store float %118, ptr addrspace(271) %119, align 4, !dbg !528
  %120 = getelementptr inbounds nuw i8, ptr %25, i64 16, !dbg !529
  call void @Mtx_MulVec4(ptr noundef nonnull %120, ptr noundef nonnull %26, ptr noundef nonnull %120) #4, !dbg !506
  call void @Vec4_Mul(ptr noundef nonnull %120, ptr noundef nonnull %120, ptr noundef nonnull @gEftSprUvScale) #4, !dbg !507
  call void @Vec4_ToInt(ptr noundef nonnull %77, ptr noundef nonnull %120) #4, !dbg !508
    #dbg_value(i64 2, !390, !DIExpression(), !396)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 32, !dbg !509
  %122 = load i32, ptr addrspace(271) %121, align 16, !dbg !530
  %123 = sitofp i32 %122 to float, !dbg !531
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 32, !dbg !512
  store float %123, ptr addrspace(271) %124, align 16, !dbg !532
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 32, !dbg !514
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !533
  %127 = sitofp i32 %126 to float, !dbg !534
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !517
  store float %127, ptr addrspace(271) %128, align 4, !dbg !535
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 32, !dbg !519
  %130 = load i32, ptr addrspace(271) %129, align 8, !dbg !536
  %131 = sitofp i32 %130 to float, !dbg !537
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 32, !dbg !522
  store float %131, ptr addrspace(271) %132, align 8, !dbg !538
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 32, !dbg !524
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !539
  %135 = sitofp i32 %134 to float, !dbg !540
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 32, !dbg !527
  store float %135, ptr addrspace(271) %136, align 4, !dbg !541
  %137 = getelementptr inbounds nuw i8, ptr %25, i64 32, !dbg !529
  call void @Mtx_MulVec4(ptr noundef nonnull %137, ptr noundef nonnull %26, ptr noundef nonnull %137) #4, !dbg !506
  call void @Vec4_Mul(ptr noundef nonnull %137, ptr noundef nonnull %137, ptr noundef nonnull @gEftSprUvScale) #4, !dbg !507
  call void @Vec4_ToInt(ptr noundef nonnull %83, ptr noundef nonnull %137) #4, !dbg !508
    #dbg_value(i64 3, !390, !DIExpression(), !396)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 48, !dbg !509
  %139 = load i32, ptr addrspace(271) %138, align 16, !dbg !542
  %140 = sitofp i32 %139 to float, !dbg !543
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 48, !dbg !512
  store float %140, ptr addrspace(271) %141, align 16, !dbg !544
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 48, !dbg !514
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !545
  %144 = sitofp i32 %143 to float, !dbg !546
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 48, !dbg !517
  store float %144, ptr addrspace(271) %145, align 4, !dbg !547
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 48, !dbg !519
  %147 = load i32, ptr addrspace(271) %146, align 8, !dbg !548
  %148 = sitofp i32 %147 to float, !dbg !549
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 48, !dbg !522
  store float %148, ptr addrspace(271) %149, align 8, !dbg !550
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 48, !dbg !524
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !551
  %152 = sitofp i32 %151 to float, !dbg !552
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 48, !dbg !527
  store float %152, ptr addrspace(271) %153, align 4, !dbg !553
  %154 = getelementptr inbounds nuw i8, ptr %25, i64 48, !dbg !529
  call void @Mtx_MulVec4(ptr noundef nonnull %154, ptr noundef nonnull %26, ptr noundef nonnull %154) #4, !dbg !506
  call void @Vec4_Mul(ptr noundef nonnull %154, ptr noundef nonnull %154, ptr noundef nonnull @gEftSprUvScale) #4, !dbg !507
  call void @Vec4_ToInt(ptr noundef nonnull %87, ptr noundef nonnull %154) #4, !dbg !508
    #dbg_value(i64 4, !390, !DIExpression(), !396)
  %155 = load i32, ptr %22, align 16, !dbg !554
  %156 = load i32, ptr %23, align 16, !dbg !556
  %157 = add nsw i32 %156, %155, !dbg !557
  %158 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !558
  %159 = load i32, ptr %158, align 4, !dbg !558
  %160 = load i32, ptr %74, align 4, !dbg !559
  %161 = add nsw i32 %160, %159, !dbg !560
  %162 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !561
  %163 = load i32, ptr %162, align 8, !dbg !561
  %164 = call i32 @EftSpr_IsOffScreen(i32 noundef %157, i32 noundef %161, i32 noundef %163) #4, !dbg !562
  %165 = icmp eq i32 %164, 0, !dbg !563
  br i1 %165, label %166, label %341, !dbg !564

166:                                              ; preds = %56
  %167 = load i32, ptr %22, align 16, !dbg !565
  %168 = load i32, ptr %77, align 16, !dbg !567
  %169 = add nsw i32 %168, %167, !dbg !568
  %170 = load i32, ptr %158, align 4, !dbg !569
  %171 = load i32, ptr %79, align 4, !dbg !570
  %172 = add nsw i32 %171, %170, !dbg !571
  %173 = load i32, ptr %162, align 8, !dbg !572
  %174 = call i32 @EftSpr_IsOffScreen(i32 noundef %169, i32 noundef %172, i32 noundef %173) #4, !dbg !573
  %175 = icmp eq i32 %174, 0, !dbg !574
  br i1 %175, label %176, label %341, !dbg !575

176:                                              ; preds = %166
  %177 = load i32, ptr %22, align 16, !dbg !576
  %178 = load i32, ptr %83, align 16, !dbg !578
  %179 = add nsw i32 %178, %177, !dbg !579
  %180 = load i32, ptr %158, align 4, !dbg !580
  %181 = load i32, ptr %84, align 4, !dbg !581
  %182 = add nsw i32 %181, %180, !dbg !582
  %183 = load i32, ptr %162, align 8, !dbg !583
  %184 = call i32 @EftSpr_IsOffScreen(i32 noundef %179, i32 noundef %182, i32 noundef %183) #4, !dbg !584
  %185 = icmp eq i32 %184, 0, !dbg !585
  br i1 %185, label %186, label %341, !dbg !586

186:                                              ; preds = %176
  %187 = load i32, ptr %22, align 16, !dbg !587
  %188 = load i32, ptr %87, align 16, !dbg !589
  %189 = add nsw i32 %188, %187, !dbg !590
  %190 = load i32, ptr %158, align 4, !dbg !591
  %191 = load i32, ptr %88, align 4, !dbg !592
  %192 = add nsw i32 %191, %190, !dbg !593
  %193 = load i32, ptr %162, align 8, !dbg !594
  %194 = call i32 @EftSpr_IsOffScreen(i32 noundef %189, i32 noundef %192, i32 noundef %193) #4, !dbg !595
  %195 = icmp eq i32 %194, 0, !dbg !596
  br i1 %195, label %196, label %341, !dbg !597

196:                                              ; preds = %186
  %197 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !598
    #dbg_value(ptr addrspace(271) %197, !384, !DIExpression(), !396)
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 128, !dbg !599
  store ptr addrspace(271) %198, ptr @gOtCur, align 4, !dbg !600
  %199 = zext i32 %18 to i64, !dbg !601
    #dbg_value(i32 %18, !393, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !396)
  %200 = shl i64 %199, 56, !dbg !602
  %201 = ashr exact i64 %200, 47, !dbg !603
  %202 = or disjoint i64 %201, 84, !dbg !604
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 32, !dbg !605
  store i64 %202, ptr addrspace(271) %203, align 8, !dbg !606
  store i32 536870919, ptr addrspace(271) %197, align 8, !dbg !607
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 8, !dbg !608
  store i32 268435456, ptr addrspace(271) %204, align 8, !dbg !609
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 12, !dbg !610
  store i32 1342177287, ptr addrspace(271) %205, align 4, !dbg !611
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 16, !dbg !612
  store i64 -4323455642275643391, ptr addrspace(271) %206, align 8, !dbg !613
  %207 = shl i32 %18, 24, !dbg !614
  %208 = ashr exact i32 %207, 20, !dbg !615
  %209 = sext i32 %208 to i64, !dbg !616
  %210 = add nsw i64 %209, 268436062347616, !dbg !617
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 24, !dbg !618
  store i64 %210, ptr addrspace(271) %211, align 8, !dbg !619
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4, !dbg !620
  store ptr addrspace(271) null, ptr addrspace(271) %212, align 4, !dbg !621
    #dbg_value(i32 %19, !392, !DIExpression(), !396)
  %213 = icmp sgt i32 %19, 1, !dbg !622
  %214 = add nsw i32 %19, -2
  %215 = select i1 %213, i32 %214, i32 %19, !dbg !624
    #dbg_value(i32 %215, !392, !DIExpression(), !396)
  %216 = load i64, ptr %20, align 8, !dbg !625
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 40, !dbg !626
  store i64 %216, ptr addrspace(271) %217, align 8, !dbg !627
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 48, !dbg !628
  store i8 %0, ptr addrspace(271) %218, align 8, !dbg !629
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 49, !dbg !630
  store i8 %1, ptr addrspace(271) %219, align 1, !dbg !631
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 50, !dbg !632
  store i8 %2, ptr addrspace(271) %220, align 2, !dbg !633
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 51, !dbg !634
  store i8 %3, ptr addrspace(271) %221, align 1, !dbg !635
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 52, !dbg !636
  store float 1.000000e+00, ptr addrspace(271) %222, align 4, !dbg !637
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 56, !dbg !638
  store float %7, ptr addrspace(271) %223, align 8, !dbg !639
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 60, !dbg !640
  store float %8, ptr addrspace(271) %224, align 4, !dbg !641
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 72, !dbg !642
  store float %7, ptr addrspace(271) %225, align 8, !dbg !643
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 76, !dbg !644
  store float %10, ptr addrspace(271) %226, align 4, !dbg !645
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 88, !dbg !646
  store float %9, ptr addrspace(271) %227, align 8, !dbg !647
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 92, !dbg !648
  store float %8, ptr addrspace(271) %228, align 4, !dbg !649
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 104, !dbg !650
  store float %9, ptr addrspace(271) %229, align 8, !dbg !651
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 108, !dbg !652
  store float %10, ptr addrspace(271) %230, align 4, !dbg !653
  %231 = load i32, ptr %22, align 16, !dbg !654
  %232 = load i32, ptr %23, align 16, !dbg !655
  %233 = add nsw i32 %232, %231, !dbg !656
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 64, !dbg !657
  %235 = load i64, ptr addrspace(271) %234, align 8, !dbg !658
  %236 = and i32 %233, 65535, !dbg !658
  %237 = zext nneg i32 %236 to i64, !dbg !658
  %238 = and i64 %235, -65536, !dbg !658
  %239 = or disjoint i64 %238, %237, !dbg !659
  store i64 %239, ptr addrspace(271) %234, align 8, !dbg !660
  %240 = load i32, ptr %158, align 4, !dbg !661
  %241 = load i32, ptr %74, align 4, !dbg !662
  %242 = add nsw i32 %241, %240, !dbg !663
  %243 = shl i32 %242, 16, !dbg !664
  %244 = zext i32 %243 to i64, !dbg !664
  %245 = and i64 %239, -4294901761, !dbg !664
  %246 = or disjoint i64 %245, %244, !dbg !665
  store i64 %246, ptr addrspace(271) %234, align 8, !dbg !666
  %247 = load i32, ptr %162, align 8, !dbg !667
  %248 = and i32 %247, 16777215, !dbg !668
  %249 = zext nneg i32 %248 to i64, !dbg !668
  %250 = shl nuw nsw i64 %249, 32, !dbg !668
  %251 = and i64 %246, 4294967295, !dbg !668
  %252 = or disjoint i64 %251, %250, !dbg !669
  %253 = or disjoint i64 %252, -72057594037927936, !dbg !670
  store i64 %253, ptr addrspace(271) %234, align 8, !dbg !671
  %254 = load i32, ptr %22, align 16, !dbg !672
  %255 = load i32, ptr %77, align 16, !dbg !673
  %256 = add nsw i32 %255, %254, !dbg !674
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 80, !dbg !675
  %258 = load i64, ptr addrspace(271) %257, align 8, !dbg !676
  %259 = and i32 %256, 65535, !dbg !676
  %260 = zext nneg i32 %259 to i64, !dbg !676
  %261 = and i64 %258, -65536, !dbg !676
  %262 = or disjoint i64 %261, %260, !dbg !677
  store i64 %262, ptr addrspace(271) %257, align 8, !dbg !678
  %263 = load i32, ptr %158, align 4, !dbg !679
  %264 = load i32, ptr %79, align 4, !dbg !680
  %265 = add nsw i32 %264, %263, !dbg !681
  %266 = shl i32 %265, 16, !dbg !682
  %267 = zext i32 %266 to i64, !dbg !682
  %268 = and i64 %262, -4294901761, !dbg !682
  %269 = or disjoint i64 %268, %267, !dbg !683
  store i64 %269, ptr addrspace(271) %257, align 8, !dbg !684
  %270 = load i32, ptr %162, align 8, !dbg !685
  %271 = and i32 %270, 16777215, !dbg !686
  %272 = zext nneg i32 %271 to i64, !dbg !686
  %273 = shl nuw nsw i64 %272, 32, !dbg !686
  %274 = and i64 %269, 4294967295, !dbg !686
  %275 = or disjoint i64 %274, %273, !dbg !687
  %276 = or disjoint i64 %275, -72057594037927936, !dbg !688
  store i64 %276, ptr addrspace(271) %257, align 8, !dbg !689
  %277 = load i32, ptr %22, align 16, !dbg !690
  %278 = load i32, ptr %83, align 16, !dbg !691
  %279 = add nsw i32 %278, %277, !dbg !692
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 96, !dbg !693
  %281 = load i64, ptr addrspace(271) %280, align 8, !dbg !694
  %282 = and i32 %279, 65535, !dbg !694
  %283 = zext nneg i32 %282 to i64, !dbg !694
  %284 = and i64 %281, -65536, !dbg !694
  %285 = or disjoint i64 %284, %283, !dbg !695
  store i64 %285, ptr addrspace(271) %280, align 8, !dbg !696
  %286 = load i32, ptr %158, align 4, !dbg !697
  %287 = load i32, ptr %84, align 4, !dbg !698
  %288 = add nsw i32 %287, %286, !dbg !699
  %289 = shl i32 %288, 16, !dbg !700
  %290 = zext i32 %289 to i64, !dbg !700
  %291 = and i64 %285, -4294901761, !dbg !700
  %292 = or disjoint i64 %291, %290, !dbg !701
  store i64 %292, ptr addrspace(271) %280, align 8, !dbg !702
  %293 = load i32, ptr %162, align 8, !dbg !703
  %294 = and i32 %293, 16777215, !dbg !704
  %295 = zext nneg i32 %294 to i64, !dbg !704
  %296 = shl nuw nsw i64 %295, 32, !dbg !704
  %297 = and i64 %292, 4294967295, !dbg !704
  %298 = or disjoint i64 %297, %296, !dbg !705
  %299 = or disjoint i64 %298, -72057594037927936, !dbg !706
  store i64 %299, ptr addrspace(271) %280, align 8, !dbg !707
  %300 = load i32, ptr %22, align 16, !dbg !708
  %301 = load i32, ptr %87, align 16, !dbg !709
  %302 = add nsw i32 %301, %300, !dbg !710
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 112, !dbg !711
  %304 = load i64, ptr addrspace(271) %303, align 8, !dbg !712
  %305 = and i32 %302, 65535, !dbg !712
  %306 = zext nneg i32 %305 to i64, !dbg !712
  %307 = and i64 %304, -65536, !dbg !712
  %308 = or disjoint i64 %307, %306, !dbg !713
  store i64 %308, ptr addrspace(271) %303, align 8, !dbg !714
  %309 = load i32, ptr %158, align 4, !dbg !715
  %310 = load i32, ptr %88, align 4, !dbg !716
  %311 = add nsw i32 %310, %309, !dbg !717
  %312 = shl i32 %311, 16, !dbg !718
  %313 = zext i32 %312 to i64, !dbg !718
  %314 = and i64 %308, -4294901761, !dbg !718
  %315 = or disjoint i64 %314, %313, !dbg !719
  store i64 %315, ptr addrspace(271) %303, align 8, !dbg !720
  %316 = load i32, ptr %162, align 8, !dbg !721
  %317 = and i32 %316, 16777215, !dbg !722
  %318 = zext nneg i32 %317 to i64, !dbg !722
  %319 = shl nuw nsw i64 %318, 32, !dbg !722
  %320 = and i64 %315, 4294967295, !dbg !722
  %321 = or disjoint i64 %320, %319, !dbg !723
  %322 = or disjoint i64 %321, -72057594037927936, !dbg !724
  store i64 %322, ptr addrspace(271) %303, align 8, !dbg !725
  %323 = load i32, ptr %162, align 8, !dbg !726
  %324 = ashr i32 %323, 8, !dbg !727
    #dbg_value(i32 %324, !391, !DIExpression(), !396)
  %325 = icmp slt i32 %324, 0, !dbg !728
  br i1 %325, label %326, label %328, !dbg !730

326:                                              ; preds = %196
  %327 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !731
    #dbg_value(ptr addrspace(271) %337, !385, !DIExpression(), !396)
  br label %335, !dbg !733

328:                                              ; preds = %196
  %329 = icmp samesign ugt i32 %324, 4095, !dbg !734
  %330 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !736
    #dbg_value(ptr addrspace(271) %337, !385, !DIExpression(), !396)
    #dbg_value(ptr addrspace(271) %337, !385, !DIExpression(), !396)
  br i1 %329, label %331, label %333, !dbg !737

331:                                              ; preds = %328
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 65520, !dbg !738
  br label %335, !dbg !740

333:                                              ; preds = %328
  %334 = getelementptr inbounds nuw %struct.EftAdCOtSlot, ptr addrspace(271) %330, i32 %324, !dbg !741
  br label %335

335:                                              ; preds = %331, %333, %326
  %336 = phi ptr addrspace(271) [ %332, %331 ], [ %334, %333 ], [ %327, %326 ]
  %337 = getelementptr inbounds %struct.EftAdCOtEntry, ptr addrspace(271) %336, i32 %215, !dbg !743
    #dbg_value(ptr addrspace(271) %337, !385, !DIExpression(), !396)
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 4, !dbg !744
  %339 = load ptr addrspace(271), ptr addrspace(271) %338, align 4, !dbg !744
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 4, !dbg !745
  store ptr addrspace(271) %197, ptr addrspace(271) %340, align 4, !dbg !746
  store ptr addrspace(271) %197, ptr addrspace(271) %338, align 4, !dbg !747
  br label %341, !dbg !748

341:                                              ; preds = %186, %176, %166, %56, %21, %335
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #3, !dbg !748
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #3, !dbg !748
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #3, !dbg !748
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #3, !dbg !748
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #3, !dbg !748
  ret void, !dbg !749
}

; Function Attrs: noimplicitfloat
declare !dbg !750 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !759 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !762 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !765 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!72, !73, !74, !75, !76, !77, !78}
!llvm.ident = !{!79}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_ad_c.c", directory: "/src")
!2 = !{!3, !48, !49, !51, !53, !59, !68, !70, !71}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprPkt", file: !5, line: 56, baseType: !6)
!5 = !DIFile(filename: "src/battle/eft_ad_c.c", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprPkt", file: !5, line: 40, size: 1024, elements: !7)
!7 = !{!8, !12, !14, !15, !16, !19, !20, !21, !22, !25, !26, !27, !28, !31, !47}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !6, file: !5, line: 41, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !6, file: !5, line: 42, baseType: !13, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !6, file: !5, line: 43, baseType: !9, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !6, file: !5, line: 44, baseType: !9, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !6, file: !5, line: 45, baseType: !17, size: 64, offset: 128)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !18)
!18 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !6, file: !5, line: 46, baseType: !17, size: 64, offset: 192)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !6, file: !5, line: 47, baseType: !17, size: 64, offset: 256)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !6, file: !5, line: 48, baseType: !17, size: 64, offset: 320)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !6, file: !5, line: 49, baseType: !23, size: 8, offset: 384)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !6, file: !5, line: 49, baseType: !23, size: 8, offset: 392)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !6, file: !5, line: 49, baseType: !23, size: 8, offset: 400)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !6, file: !5, line: 49, baseType: !23, size: 8, offset: 408)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !6, file: !5, line: 50, baseType: !29, size: 32, offset: 416)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !30)
!30 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !6, file: !5, line: 54, baseType: !32, size: 512, offset: 448)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 512, elements: !45)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !6, file: !5, line: 51, size: 128, elements: !34)
!34 = !{!35, !36, !37}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !33, file: !5, line: 52, baseType: !29, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !33, file: !5, line: 52, baseType: !29, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !33, file: !5, line: 53, baseType: !38, size: 64, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdCXyzf", file: !5, line: 37, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdCXyzf", file: !5, line: 32, size: 64, elements: !40)
!40 = !{!41, !42, !43, !44}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !39, file: !5, line: 33, baseType: !17, size: 16, flags: DIFlagBitField, extraData: i64 0)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !39, file: !5, line: 34, baseType: !17, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !39, file: !5, line: 35, baseType: !17, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !39, file: !5, line: 36, baseType: !17, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!45 = !{!46}
!46 = !DISubrange(count: 4)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !6, file: !5, line: 55, baseType: !17, size: 64, offset: 960)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !10, line: 19, baseType: !50)
!50 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !10, line: 13, baseType: !52)
!52 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdCOtPrim", file: !5, line: 21, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdCOtPrim", file: !5, line: 18, size: 64, elements: !56)
!56 = !{!57, !58}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !55, file: !5, line: 19, baseType: !9, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !55, file: !5, line: 20, baseType: !13, size: 32, offset: 32)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !61, line: 13, baseType: !62)
!61 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !61, line: 8, size: 128, elements: !63)
!63 = !{!64, !65, !66, !67}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !62, file: !61, line: 9, baseType: !30, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !62, file: !61, line: 10, baseType: !30, size: 32, offset: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !62, file: !61, line: 11, baseType: !30, size: 32, offset: 64)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !62, file: !61, line: 12, baseType: !30, size: 32, offset: 96)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !69)
!69 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!72 = !{i32 7, !"Dwarf Version", i32 4}
!73 = !{i32 2, !"Debug Info Version", i32 3}
!74 = !{i32 1, !"wchar_size", i32 2}
!75 = !{i32 8, !"PIC Level", i32 2}
!76 = !{i32 7, !"uwtable", i32 2}
!77 = !{i32 1, !"MaxTLSAlign", i32 65536}
!78 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!79 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!80 = distinct !DISubprogram(name: "EftSpr_DrawFlat", scope: !5, file: !5, line: 77, type: !81, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !85, keyInstructions: true)
!81 = !DISubroutineType(types: !82)
!82 = !{null, !68, !68, !68, !68, !29, !29, !29, !29, !83, !9, !9, !68, !68, !84}
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !109, !110, !117, !118, !119, !120, !121, !122}
!86 = !DILocalVariable(name: "r", arg: 1, scope: !80, file: !5, line: 77, type: !68)
!87 = !DILocalVariable(name: "g", arg: 2, scope: !80, file: !5, line: 77, type: !68)
!88 = !DILocalVariable(name: "b", arg: 3, scope: !80, file: !5, line: 77, type: !68)
!89 = !DILocalVariable(name: "a", arg: 4, scope: !80, file: !5, line: 77, type: !68)
!90 = !DILocalVariable(name: "u0", arg: 5, scope: !80, file: !5, line: 77, type: !29)
!91 = !DILocalVariable(name: "v0", arg: 6, scope: !80, file: !5, line: 77, type: !29)
!92 = !DILocalVariable(name: "u1", arg: 7, scope: !80, file: !5, line: 77, type: !29)
!93 = !DILocalVariable(name: "v1", arg: 8, scope: !80, file: !5, line: 77, type: !29)
!94 = !DILocalVariable(name: "pos", arg: 9, scope: !80, file: !5, line: 77, type: !83)
!95 = !DILocalVariable(name: "w", arg: 10, scope: !80, file: !5, line: 77, type: !9)
!96 = !DILocalVariable(name: "h", arg: 11, scope: !80, file: !5, line: 77, type: !9)
!97 = !DILocalVariable(name: "ctx", arg: 12, scope: !80, file: !5, line: 77, type: !68)
!98 = !DILocalVariable(name: "layer", arg: 13, scope: !80, file: !5, line: 78, type: !68)
!99 = !DILocalVariable(name: "tex0", arg: 14, scope: !80, file: !5, line: 78, type: !84)
!100 = !DILocalVariable(name: "scr", scope: !80, file: !5, line: 79, type: !101)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdScr", file: !102, line: 40, baseType: !103)
!102 = !DIFile(filename: "include/battle/eft_ad.h", directory: "/src")
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdScr", file: !102, line: 38, size: 128, align: 128, elements: !104)
!104 = !{!105, !106, !107, !108}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !103, file: !102, line: 39, baseType: !68, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !103, file: !102, line: 39, baseType: !68, size: 32, offset: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !103, file: !102, line: 39, baseType: !68, size: 32, offset: 64)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !103, file: !102, line: 39, baseType: !68, size: 32, offset: 96)
!109 = !DILocalVariable(name: "p", scope: !80, file: !5, line: 80, type: !3)
!110 = !DILocalVariable(name: "e", scope: !80, file: !5, line: 81, type: !111)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdCOtEntry", file: !5, line: 26, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdCOtEntry", file: !5, line: 23, size: 64, elements: !114)
!114 = !{!115, !116}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !113, file: !5, line: 24, baseType: !53, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !113, file: !5, line: 25, baseType: !53, size: 32, offset: 32)
!117 = !DILocalVariable(name: "scale", scope: !80, file: !5, line: 82, type: !29)
!118 = !DILocalVariable(name: "k", scope: !80, file: !5, line: 83, type: !9)
!119 = !DILocalVariable(name: "z", scope: !80, file: !5, line: 84, type: !68)
!120 = !DILocalVariable(name: "l", scope: !80, file: !5, line: 85, type: !68)
!121 = !DILocalVariable(name: "c", scope: !80, file: !5, line: 86, type: !51)
!122 = !DILocalVariable(name: "abe", scope: !80, file: !5, line: 87, type: !49)
!123 = distinct !DIAssignID()
!124 = !DILocation(line: 0, scope: !80)
!125 = !DILocation(line: 79, column: 5, scope: !80)
!126 = !DILocation(line: 89, column: 11, scope: !127, atomGroup: 3, atomRank: 2)
!127 = distinct !DILexicalBlock(scope: !80, file: !5, line: 89, column: 9)
!128 = !DILocation(line: 89, column: 16, scope: !127, atomGroup: 3, atomRank: 1)
!129 = !DILocation(line: 82, column: 17, scope: !80)
!130 = !DILocation(line: 82, column: 30, scope: !80)
!131 = !DILocation(line: 82, column: 30, scope: !80, atomGroup: 1, atomRank: 2)
!132 = !DILocation(line: 92, column: 42, scope: !80)
!133 = !DILocation(line: 92, column: 28, scope: !80)
!134 = !DILocation(line: 92, column: 5, scope: !80)
!135 = !DILocation(line: 93, column: 15, scope: !80)
!136 = !DILocation(line: 93, column: 37, scope: !80)
!137 = !DILocation(line: 93, column: 33, scope: !80)
!138 = !DILocation(line: 93, column: 31, scope: !80, atomGroup: 6, atomRank: 3)
!139 = !DILocation(line: 93, column: 9, scope: !80, atomGroup: 6, atomRank: 2)
!140 = !DILocation(line: 94, column: 12, scope: !80)
!141 = !DILocation(line: 94, column: 17, scope: !80, atomGroup: 7, atomRank: 2)
!142 = !DILocation(line: 95, column: 12, scope: !80)
!143 = !DILocation(line: 95, column: 17, scope: !80, atomGroup: 8, atomRank: 2)
!144 = !DILocation(line: 96, column: 11, scope: !145, atomGroup: 9, atomRank: 2)
!145 = distinct !DILexicalBlock(scope: !80, file: !5, line: 96, column: 9)
!146 = !DILocation(line: 96, column: 15, scope: !145, atomGroup: 9, atomRank: 1)
!147 = !DILocation(line: 99, column: 32, scope: !148)
!148 = distinct !DILexicalBlock(scope: !80, file: !5, line: 99, column: 9)
!149 = !DILocation(line: 99, column: 34, scope: !148)
!150 = !DILocation(line: 99, column: 43, scope: !148)
!151 = !DILocation(line: 99, column: 45, scope: !148)
!152 = !DILocation(line: 99, column: 54, scope: !148)
!153 = !DILocation(line: 99, column: 9, scope: !148)
!154 = !DILocation(line: 99, column: 9, scope: !148, atomGroup: 12, atomRank: 2)
!155 = !DILocation(line: 99, column: 9, scope: !148, atomGroup: 12, atomRank: 1)
!156 = !DILocation(line: 102, column: 32, scope: !157)
!157 = distinct !DILexicalBlock(scope: !80, file: !5, line: 102, column: 9)
!158 = !DILocation(line: 102, column: 34, scope: !157)
!159 = !DILocation(line: 102, column: 43, scope: !157)
!160 = !DILocation(line: 102, column: 45, scope: !157)
!161 = !DILocation(line: 102, column: 54, scope: !157)
!162 = !DILocation(line: 102, column: 9, scope: !157)
!163 = !DILocation(line: 102, column: 9, scope: !157, atomGroup: 14, atomRank: 2)
!164 = !DILocation(line: 102, column: 9, scope: !157, atomGroup: 14, atomRank: 1)
!165 = !DILocation(line: 105, column: 32, scope: !166)
!166 = distinct !DILexicalBlock(scope: !80, file: !5, line: 105, column: 9)
!167 = !DILocation(line: 105, column: 34, scope: !166)
!168 = !DILocation(line: 105, column: 43, scope: !166)
!169 = !DILocation(line: 105, column: 45, scope: !166)
!170 = !DILocation(line: 105, column: 54, scope: !166)
!171 = !DILocation(line: 105, column: 9, scope: !166)
!172 = !DILocation(line: 105, column: 9, scope: !166, atomGroup: 16, atomRank: 2)
!173 = !DILocation(line: 105, column: 9, scope: !166, atomGroup: 16, atomRank: 1)
!174 = !DILocation(line: 108, column: 32, scope: !175)
!175 = distinct !DILexicalBlock(scope: !80, file: !5, line: 108, column: 9)
!176 = !DILocation(line: 108, column: 34, scope: !175)
!177 = !DILocation(line: 108, column: 43, scope: !175)
!178 = !DILocation(line: 108, column: 45, scope: !175)
!179 = !DILocation(line: 108, column: 54, scope: !175)
!180 = !DILocation(line: 108, column: 9, scope: !175)
!181 = !DILocation(line: 108, column: 9, scope: !175, atomGroup: 18, atomRank: 2)
!182 = !DILocation(line: 108, column: 9, scope: !175, atomGroup: 18, atomRank: 1)
!183 = !DILocation(line: 111, column: 38, scope: !80, atomGroup: 20, atomRank: 2)
!184 = !DILocation(line: 112, column: 39, scope: !80, atomGroup: 21, atomRank: 2)
!185 = !DILocation(line: 112, column: 12, scope: !80, atomGroup: 21, atomRank: 1)
!186 = !DILocation(line: 113, column: 9, scope: !80, atomGroup: 22, atomRank: 2)
!187 = !DILocation(line: 114, column: 16, scope: !80)
!188 = !DILocation(line: 114, column: 27, scope: !80)
!189 = !DILocation(line: 114, column: 46, scope: !80, atomGroup: 23, atomRank: 2)
!190 = !DILocation(line: 114, column: 8, scope: !80)
!191 = !DILocation(line: 114, column: 13, scope: !80, atomGroup: 23, atomRank: 1)
!192 = !DILocation(line: 115, column: 15, scope: !80, atomGroup: 24, atomRank: 1)
!193 = !DILocation(line: 116, column: 8, scope: !80)
!194 = !DILocation(line: 116, column: 13, scope: !80, atomGroup: 25, atomRank: 1)
!195 = !DILocation(line: 117, column: 8, scope: !80)
!196 = !DILocation(line: 117, column: 13, scope: !80, atomGroup: 26, atomRank: 1)
!197 = !DILocation(line: 118, column: 8, scope: !80)
!198 = !DILocation(line: 118, column: 15, scope: !80, atomGroup: 27, atomRank: 1)
!199 = !DILocation(line: 119, column: 21, scope: !80)
!200 = !DILocation(line: 119, column: 23, scope: !80)
!201 = !DILocation(line: 119, column: 15, scope: !80)
!202 = !DILocation(line: 119, column: 29, scope: !80, atomGroup: 28, atomRank: 2)
!203 = !DILocation(line: 119, column: 8, scope: !80)
!204 = !DILocation(line: 119, column: 13, scope: !80, atomGroup: 28, atomRank: 1)
!205 = !DILocation(line: 120, column: 8, scope: !80)
!206 = !DILocation(line: 120, column: 13, scope: !80, atomGroup: 29, atomRank: 1)
!207 = !DILocation(line: 122, column: 11, scope: !208, atomGroup: 31, atomRank: 2)
!208 = distinct !DILexicalBlock(scope: !80, file: !5, line: 122, column: 9)
!209 = !DILocation(line: 122, column: 11, scope: !208, atomGroup: 31, atomRank: 1)
!210 = !DILocation(line: 125, column: 15, scope: !80, atomGroup: 33, atomRank: 2)
!211 = !DILocation(line: 125, column: 8, scope: !80)
!212 = !DILocation(line: 125, column: 13, scope: !80, atomGroup: 33, atomRank: 1)
!213 = !DILocation(line: 126, column: 12, scope: !80, atomGroup: 34, atomRank: 2)
!214 = !DILocation(line: 126, column: 8, scope: !80)
!215 = !DILocation(line: 126, column: 10, scope: !80, atomGroup: 34, atomRank: 1)
!216 = !DILocation(line: 127, column: 12, scope: !80, atomGroup: 35, atomRank: 2)
!217 = !DILocation(line: 127, column: 8, scope: !80)
!218 = !DILocation(line: 127, column: 10, scope: !80, atomGroup: 35, atomRank: 1)
!219 = !DILocation(line: 128, column: 12, scope: !80, atomGroup: 36, atomRank: 2)
!220 = !DILocation(line: 128, column: 8, scope: !80)
!221 = !DILocation(line: 128, column: 10, scope: !80, atomGroup: 36, atomRank: 1)
!222 = !DILocation(line: 129, column: 12, scope: !80, atomGroup: 37, atomRank: 2)
!223 = !DILocation(line: 129, column: 8, scope: !80)
!224 = !DILocation(line: 129, column: 10, scope: !80, atomGroup: 37, atomRank: 1)
!225 = !DILocation(line: 130, column: 8, scope: !80)
!226 = !DILocation(line: 130, column: 10, scope: !80, atomGroup: 38, atomRank: 1)
!227 = !DILocation(line: 131, column: 8, scope: !80)
!228 = !DILocation(line: 131, column: 15, scope: !80, atomGroup: 39, atomRank: 1)
!229 = !DILocation(line: 132, column: 13, scope: !80)
!230 = !DILocation(line: 132, column: 15, scope: !80, atomGroup: 40, atomRank: 1)
!231 = !DILocation(line: 133, column: 5, scope: !80)
!232 = !DILocation(line: 133, column: 15, scope: !80, atomGroup: 41, atomRank: 1)
!233 = !DILocation(line: 134, column: 13, scope: !80)
!234 = !DILocation(line: 134, column: 15, scope: !80, atomGroup: 42, atomRank: 1)
!235 = !DILocation(line: 135, column: 5, scope: !80)
!236 = !DILocation(line: 135, column: 15, scope: !80, atomGroup: 43, atomRank: 1)
!237 = !DILocation(line: 136, column: 13, scope: !80)
!238 = !DILocation(line: 136, column: 15, scope: !80, atomGroup: 44, atomRank: 1)
!239 = !DILocation(line: 137, column: 5, scope: !80)
!240 = !DILocation(line: 137, column: 15, scope: !80, atomGroup: 45, atomRank: 1)
!241 = !DILocation(line: 138, column: 13, scope: !80)
!242 = !DILocation(line: 138, column: 15, scope: !80, atomGroup: 46, atomRank: 1)
!243 = !DILocation(line: 139, column: 25, scope: !80)
!244 = !DILocation(line: 139, column: 27, scope: !80)
!245 = !DILocation(line: 139, column: 13, scope: !80)
!246 = !DILocation(line: 139, column: 19, scope: !80)
!247 = !DILocation(line: 139, column: 19, scope: !80, atomGroup: 47, atomRank: 2)
!248 = !DILocation(line: 139, column: 19, scope: !80, atomGroup: 47, atomRank: 1)
!249 = !DILocation(line: 140, column: 25, scope: !80)
!250 = !DILocation(line: 140, column: 27, scope: !80)
!251 = !DILocation(line: 140, column: 19, scope: !80)
!252 = !DILocation(line: 140, column: 19, scope: !80, atomGroup: 48, atomRank: 2)
!253 = !DILocation(line: 140, column: 19, scope: !80, atomGroup: 48, atomRank: 1)
!254 = !DILocation(line: 141, column: 25, scope: !80)
!255 = !DILocation(line: 141, column: 19, scope: !80)
!256 = !DILocation(line: 141, column: 19, scope: !80, atomGroup: 49, atomRank: 2)
!257 = !DILocation(line: 142, column: 19, scope: !80, atomGroup: 50, atomRank: 2)
!258 = !DILocation(line: 142, column: 19, scope: !80, atomGroup: 50, atomRank: 1)
!259 = !DILocation(line: 143, column: 25, scope: !80)
!260 = !DILocation(line: 143, column: 27, scope: !80)
!261 = !DILocation(line: 143, column: 13, scope: !80)
!262 = !DILocation(line: 143, column: 19, scope: !80)
!263 = !DILocation(line: 143, column: 19, scope: !80, atomGroup: 51, atomRank: 2)
!264 = !DILocation(line: 143, column: 19, scope: !80, atomGroup: 51, atomRank: 1)
!265 = !DILocation(line: 144, column: 25, scope: !80)
!266 = !DILocation(line: 144, column: 27, scope: !80)
!267 = !DILocation(line: 144, column: 19, scope: !80)
!268 = !DILocation(line: 144, column: 19, scope: !80, atomGroup: 52, atomRank: 2)
!269 = !DILocation(line: 144, column: 19, scope: !80, atomGroup: 52, atomRank: 1)
!270 = !DILocation(line: 145, column: 25, scope: !80)
!271 = !DILocation(line: 145, column: 19, scope: !80)
!272 = !DILocation(line: 145, column: 19, scope: !80, atomGroup: 53, atomRank: 2)
!273 = !DILocation(line: 146, column: 19, scope: !80, atomGroup: 54, atomRank: 2)
!274 = !DILocation(line: 146, column: 19, scope: !80, atomGroup: 54, atomRank: 1)
!275 = !DILocation(line: 147, column: 25, scope: !80)
!276 = !DILocation(line: 147, column: 27, scope: !80)
!277 = !DILocation(line: 147, column: 13, scope: !80)
!278 = !DILocation(line: 147, column: 19, scope: !80)
!279 = !DILocation(line: 147, column: 19, scope: !80, atomGroup: 55, atomRank: 2)
!280 = !DILocation(line: 147, column: 19, scope: !80, atomGroup: 55, atomRank: 1)
!281 = !DILocation(line: 148, column: 25, scope: !80)
!282 = !DILocation(line: 148, column: 27, scope: !80)
!283 = !DILocation(line: 148, column: 19, scope: !80)
!284 = !DILocation(line: 148, column: 19, scope: !80, atomGroup: 56, atomRank: 2)
!285 = !DILocation(line: 148, column: 19, scope: !80, atomGroup: 56, atomRank: 1)
!286 = !DILocation(line: 149, column: 25, scope: !80)
!287 = !DILocation(line: 149, column: 19, scope: !80)
!288 = !DILocation(line: 149, column: 19, scope: !80, atomGroup: 57, atomRank: 2)
!289 = !DILocation(line: 150, column: 19, scope: !80, atomGroup: 58, atomRank: 2)
!290 = !DILocation(line: 150, column: 19, scope: !80, atomGroup: 58, atomRank: 1)
!291 = !DILocation(line: 151, column: 25, scope: !80)
!292 = !DILocation(line: 151, column: 27, scope: !80)
!293 = !DILocation(line: 151, column: 13, scope: !80)
!294 = !DILocation(line: 151, column: 19, scope: !80)
!295 = !DILocation(line: 151, column: 19, scope: !80, atomGroup: 59, atomRank: 2)
!296 = !DILocation(line: 151, column: 19, scope: !80, atomGroup: 59, atomRank: 1)
!297 = !DILocation(line: 152, column: 25, scope: !80)
!298 = !DILocation(line: 152, column: 27, scope: !80)
!299 = !DILocation(line: 152, column: 19, scope: !80)
!300 = !DILocation(line: 152, column: 19, scope: !80, atomGroup: 60, atomRank: 2)
!301 = !DILocation(line: 152, column: 19, scope: !80, atomGroup: 60, atomRank: 1)
!302 = !DILocation(line: 153, column: 25, scope: !80)
!303 = !DILocation(line: 153, column: 19, scope: !80)
!304 = !DILocation(line: 153, column: 19, scope: !80, atomGroup: 61, atomRank: 2)
!305 = !DILocation(line: 154, column: 19, scope: !80, atomGroup: 62, atomRank: 2)
!306 = !DILocation(line: 154, column: 19, scope: !80, atomGroup: 62, atomRank: 1)
!307 = !DILocation(line: 155, column: 13, scope: !80)
!308 = !DILocation(line: 155, column: 15, scope: !80, atomGroup: 63, atomRank: 2)
!309 = !DILocation(line: 156, column: 11, scope: !310, atomGroup: 64, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !80, file: !5, line: 156, column: 9)
!311 = !DILocation(line: 156, column: 11, scope: !310, atomGroup: 64, atomRank: 1)
!312 = !DILocation(line: 157, column: 14, scope: !313)
!313 = distinct !DILexicalBlock(scope: !310, file: !5, line: 156, column: 16)
!314 = !DILocation(line: 158, column: 5, scope: !313)
!315 = !DILocation(line: 158, column: 18, scope: !316, atomGroup: 66, atomRank: 2)
!316 = distinct !DILexicalBlock(scope: !310, file: !5, line: 158, column: 16)
!317 = !DILocation(line: 0, scope: !316)
!318 = !DILocation(line: 158, column: 18, scope: !316, atomGroup: 66, atomRank: 1)
!319 = !DILocation(line: 159, column: 14, scope: !320)
!320 = distinct !DILexicalBlock(scope: !316, file: !5, line: 158, column: 29)
!321 = !DILocation(line: 160, column: 5, scope: !320)
!322 = !DILocation(line: 161, column: 14, scope: !323)
!323 = distinct !DILexicalBlock(scope: !316, file: !5, line: 160, column: 12)
!324 = !DILocation(line: 0, scope: !310)
!325 = !DILocation(line: 163, column: 8, scope: !80)
!326 = !DILocation(line: 163, column: 14, scope: !80)
!327 = !DILocation(line: 163, column: 19, scope: !80, atomGroup: 69, atomRank: 1)
!328 = !DILocation(line: 164, column: 13, scope: !80, atomGroup: 70, atomRank: 1)
!329 = !DILocation(line: 165, column: 1, scope: !80)
!330 = !DILocation(line: 165, column: 1, scope: !80, atomGroup: 71, atomRank: 1)
!331 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !5, file: !5, line: 69, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!332 = !DISubroutineType(types: !333)
!333 = !{!68, !334, !335, !83}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 64)
!336 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !61, line: 27, baseType: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !61, line: 25, size: 512, elements: !338)
!338 = !{!339}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !337, file: !61, line: 26, baseType: !340, size: 512)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 512, elements: !341)
!341 = !{!46, !46}
!342 = !DISubprogram(name: "EftSpr_IsOffScreen", scope: !5, file: !5, line: 70, type: !343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubroutineType(types: !344)
!344 = !{!68, !68, !68, !68}
!345 = distinct !DISubprogram(name: "EftSpr_DrawRot", scope: !5, file: !5, line: 175, type: !346, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !348, keyInstructions: true)
!346 = !DISubroutineType(types: !347)
!347 = !{null, !23, !23, !23, !23, !29, !29, !29, !29, !29, !29, !29, !29, !68, !68, !9, !9, !68, !9, !68, !68, !84}
!348 = !{!349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !373, !381, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394}
!349 = !DILocalVariable(name: "r", arg: 1, scope: !345, file: !5, line: 175, type: !23)
!350 = !DILocalVariable(name: "g", arg: 2, scope: !345, file: !5, line: 175, type: !23)
!351 = !DILocalVariable(name: "b", arg: 3, scope: !345, file: !5, line: 175, type: !23)
!352 = !DILocalVariable(name: "a", arg: 4, scope: !345, file: !5, line: 175, type: !23)
!353 = !DILocalVariable(name: "x", arg: 5, scope: !345, file: !5, line: 175, type: !29)
!354 = !DILocalVariable(name: "y", arg: 6, scope: !345, file: !5, line: 175, type: !29)
!355 = !DILocalVariable(name: "z", arg: 7, scope: !345, file: !5, line: 175, type: !29)
!356 = !DILocalVariable(name: "u0", arg: 8, scope: !345, file: !5, line: 175, type: !29)
!357 = !DILocalVariable(name: "v0", arg: 9, scope: !345, file: !5, line: 175, type: !29)
!358 = !DILocalVariable(name: "u1", arg: 10, scope: !345, file: !5, line: 175, type: !29)
!359 = !DILocalVariable(name: "v1", arg: 11, scope: !345, file: !5, line: 175, type: !29)
!360 = !DILocalVariable(name: "rot", arg: 12, scope: !345, file: !5, line: 175, type: !29)
!361 = !DILocalVariable(name: "ofsX", arg: 13, scope: !345, file: !5, line: 175, type: !68)
!362 = !DILocalVariable(name: "ofsY", arg: 14, scope: !345, file: !5, line: 176, type: !68)
!363 = !DILocalVariable(name: "w", arg: 15, scope: !345, file: !5, line: 176, type: !9)
!364 = !DILocalVariable(name: "h", arg: 16, scope: !345, file: !5, line: 176, type: !9)
!365 = !DILocalVariable(name: "unused", arg: 17, scope: !345, file: !5, line: 176, type: !68)
!366 = !DILocalVariable(name: "size", arg: 18, scope: !345, file: !5, line: 176, type: !9)
!367 = !DILocalVariable(name: "ctx", arg: 19, scope: !345, file: !5, line: 176, type: !68)
!368 = !DILocalVariable(name: "layer", arg: 20, scope: !345, file: !5, line: 176, type: !68)
!369 = !DILocalVariable(name: "tex0", arg: 21, scope: !345, file: !5, line: 176, type: !84)
!370 = !DILocalVariable(name: "scr", scope: !345, file: !5, line: 177, type: !101)
!371 = !DILocalVariable(name: "c", scope: !345, file: !5, line: 178, type: !372)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !101, size: 512, align: 128, elements: !45)
!373 = !DILocalVariable(name: "pos", scope: !345, file: !5, line: 179, type: !374)
!374 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdVec", file: !102, line: 20, baseType: !375)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdVec", file: !102, line: 18, size: 128, align: 128, elements: !376)
!376 = !{!377, !378, !379, !380}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !375, file: !102, line: 19, baseType: !29, size: 32)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !375, file: !102, line: 19, baseType: !29, size: 32, offset: 32)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !375, file: !102, line: 19, baseType: !29, size: 32, offset: 64)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !375, file: !102, line: 19, baseType: !29, size: 32, offset: 96)
!381 = !DILocalVariable(name: "f", scope: !345, file: !5, line: 180, type: !382)
!382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !374, size: 512, align: 128, elements: !45)
!383 = !DILocalVariable(name: "m", scope: !345, file: !5, line: 181, type: !336)
!384 = !DILocalVariable(name: "p", scope: !345, file: !5, line: 182, type: !3)
!385 = !DILocalVariable(name: "e", scope: !345, file: !5, line: 183, type: !111)
!386 = !DILocalVariable(name: "scale", scope: !345, file: !5, line: 184, type: !29)
!387 = !DILocalVariable(name: "k", scope: !345, file: !5, line: 185, type: !9)
!388 = !DILocalVariable(name: "ox", scope: !345, file: !5, line: 186, type: !68)
!389 = !DILocalVariable(name: "oy", scope: !345, file: !5, line: 187, type: !68)
!390 = !DILocalVariable(name: "i", scope: !345, file: !5, line: 188, type: !68)
!391 = !DILocalVariable(name: "sz", scope: !345, file: !5, line: 189, type: !68)
!392 = !DILocalVariable(name: "l", scope: !345, file: !5, line: 190, type: !68)
!393 = !DILocalVariable(name: "cc", scope: !345, file: !5, line: 191, type: !51)
!394 = !DILocalVariable(name: "abe", scope: !345, file: !5, line: 192, type: !49)
!395 = distinct !DIAssignID()
!396 = !DILocation(line: 0, scope: !345)
!397 = distinct !DIAssignID()
!398 = distinct !DIAssignID()
!399 = distinct !DIAssignID()
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 177, column: 5, scope: !345)
!402 = !DILocation(line: 178, column: 5, scope: !345)
!403 = !DILocation(line: 179, column: 5, scope: !345)
!404 = !DILocation(line: 180, column: 5, scope: !345)
!405 = !DILocation(line: 181, column: 5, scope: !345)
!406 = !DILocation(line: 184, column: 17, scope: !345)
!407 = !DILocation(line: 184, column: 30, scope: !345)
!408 = !DILocation(line: 184, column: 30, scope: !345, atomGroup: 1, atomRank: 2)
!409 = !DILocation(line: 194, column: 5, scope: !345)
!410 = !DILocation(line: 195, column: 29, scope: !345)
!411 = !DILocation(line: 195, column: 42, scope: !345)
!412 = !DILocation(line: 195, column: 28, scope: !345)
!413 = !DILocation(line: 195, column: 5, scope: !345)
!414 = !DILocation(line: 196, column: 9, scope: !345)
!415 = !DILocation(line: 196, column: 14, scope: !345)
!416 = !DILocation(line: 196, column: 28, scope: !345)
!417 = !DILocation(line: 196, column: 24, scope: !345)
!418 = !DILocation(line: 196, column: 22, scope: !345, atomGroup: 3, atomRank: 3)
!419 = !DILocation(line: 196, column: 9, scope: !345, atomGroup: 3, atomRank: 2)
!420 = !DILocation(line: 197, column: 12, scope: !345)
!421 = !DILocation(line: 197, column: 17, scope: !345, atomGroup: 4, atomRank: 2)
!422 = !DILocation(line: 198, column: 12, scope: !345)
!423 = !DILocation(line: 198, column: 17, scope: !345, atomGroup: 5, atomRank: 2)
!424 = !DILocation(line: 199, column: 11, scope: !425, atomGroup: 6, atomRank: 2)
!425 = distinct !DILexicalBlock(scope: !345, file: !5, line: 199, column: 9)
!426 = !DILocation(line: 199, column: 15, scope: !425, atomGroup: 6, atomRank: 1)
!427 = !DILocation(line: 202, column: 13, scope: !428, atomGroup: 9, atomRank: 2)
!428 = distinct !DILexicalBlock(scope: !345, file: !5, line: 202, column: 9)
!429 = !DILocation(line: 202, column: 13, scope: !428, atomGroup: 9, atomRank: 1)
!430 = !DILocation(line: 203, column: 13, scope: !431, atomGroup: 10, atomRank: 2)
!431 = distinct !DILexicalBlock(scope: !428, file: !5, line: 202, column: 30)
!432 = !DILocation(line: 204, column: 5, scope: !431)
!433 = !DILocation(line: 204, column: 20, scope: !434, atomGroup: 11, atomRank: 2)
!434 = distinct !DILexicalBlock(scope: !428, file: !5, line: 204, column: 16)
!435 = !DILocation(line: 204, column: 20, scope: !434, atomGroup: 11, atomRank: 1)
!436 = !DILocation(line: 205, column: 13, scope: !437, atomGroup: 12, atomRank: 2)
!437 = distinct !DILexicalBlock(scope: !434, file: !5, line: 204, column: 40)
!438 = !DILocation(line: 206, column: 5, scope: !437)
!439 = !DILocation(line: 207, column: 5, scope: !345)
!440 = !DILocation(line: 208, column: 5, scope: !345)
!441 = !DILocation(line: 0, scope: !442)
!442 = distinct !DILexicalBlock(scope: !345, file: !5, line: 209, column: 9)
!443 = !DILocation(line: 209, column: 14, scope: !442, atomGroup: 13, atomRank: 1)
!444 = !DILocation(line: 0, scope: !445)
!445 = distinct !DILexicalBlock(scope: !345, file: !5, line: 214, column: 9)
!446 = !DILocation(line: 214, column: 14, scope: !445, atomGroup: 16, atomRank: 1)
!447 = !DILocation(line: 219, column: 17, scope: !345, atomGroup: 19, atomRank: 2)
!448 = !DILocation(line: 219, column: 12, scope: !345, atomGroup: 19, atomRank: 1)
!449 = distinct !DIAssignID()
!450 = !DILocation(line: 220, column: 17, scope: !345, atomGroup: 20, atomRank: 2)
!451 = !DILocation(line: 220, column: 10, scope: !345)
!452 = !DILocation(line: 220, column: 12, scope: !345, atomGroup: 20, atomRank: 1)
!453 = distinct !DIAssignID()
!454 = !DILocation(line: 221, column: 10, scope: !345)
!455 = !DILocation(line: 221, column: 12, scope: !345, atomGroup: 21, atomRank: 1)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 222, column: 10, scope: !345)
!458 = !DILocation(line: 222, column: 12, scope: !345, atomGroup: 22, atomRank: 1)
!459 = distinct !DIAssignID()
!460 = !DILocation(line: 223, column: 5, scope: !345)
!461 = !DILocation(line: 223, column: 12, scope: !345, atomGroup: 23, atomRank: 1)
!462 = distinct !DIAssignID()
!463 = !DILocation(line: 224, column: 16, scope: !345, atomGroup: 24, atomRank: 2)
!464 = !DILocation(line: 224, column: 10, scope: !345)
!465 = !DILocation(line: 224, column: 12, scope: !345, atomGroup: 24, atomRank: 1)
!466 = distinct !DIAssignID()
!467 = !DILocation(line: 225, column: 10, scope: !345)
!468 = !DILocation(line: 225, column: 12, scope: !345, atomGroup: 25, atomRank: 1)
!469 = distinct !DIAssignID()
!470 = !DILocation(line: 226, column: 10, scope: !345)
!471 = !DILocation(line: 226, column: 12, scope: !345, atomGroup: 26, atomRank: 1)
!472 = distinct !DIAssignID()
!473 = !DILocation(line: 227, column: 16, scope: !345, atomGroup: 27, atomRank: 2)
!474 = !DILocation(line: 227, column: 5, scope: !345)
!475 = !DILocation(line: 227, column: 12, scope: !345, atomGroup: 27, atomRank: 1)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 228, column: 10, scope: !345)
!478 = !DILocation(line: 228, column: 12, scope: !345, atomGroup: 28, atomRank: 1)
!479 = distinct !DIAssignID()
!480 = !DILocation(line: 229, column: 10, scope: !345)
!481 = !DILocation(line: 229, column: 12, scope: !345, atomGroup: 29, atomRank: 1)
!482 = distinct !DIAssignID()
!483 = !DILocation(line: 230, column: 10, scope: !345)
!484 = !DILocation(line: 230, column: 12, scope: !345, atomGroup: 30, atomRank: 1)
!485 = distinct !DIAssignID()
!486 = !DILocation(line: 231, column: 5, scope: !345)
!487 = !DILocation(line: 231, column: 12, scope: !345, atomGroup: 31, atomRank: 1)
!488 = distinct !DIAssignID()
!489 = !DILocation(line: 232, column: 10, scope: !345)
!490 = !DILocation(line: 232, column: 12, scope: !345, atomGroup: 32, atomRank: 1)
!491 = distinct !DIAssignID()
!492 = !DILocation(line: 233, column: 10, scope: !345)
!493 = !DILocation(line: 233, column: 12, scope: !345, atomGroup: 33, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 234, column: 10, scope: !345)
!496 = !DILocation(line: 234, column: 12, scope: !345, atomGroup: 34, atomRank: 1)
!497 = distinct !DIAssignID()
!498 = !DILocation(line: 236, column: 84, scope: !499, atomGroup: 38, atomRank: 2)
!499 = distinct !DILexicalBlock(scope: !500, file: !5, line: 235, column: 29)
!500 = distinct !DILexicalBlock(scope: !345, file: !5, line: 235, column: 5)
!501 = !DILocation(line: 236, column: 82, scope: !499, atomGroup: 38, atomRank: 1)
!502 = !DILocation(line: 237, column: 84, scope: !499, atomGroup: 39, atomRank: 2)
!503 = !DILocation(line: 237, column: 82, scope: !499, atomGroup: 39, atomRank: 1)
!504 = !DILocation(line: 238, column: 82, scope: !499, atomGroup: 40, atomRank: 1)
!505 = !DILocation(line: 239, column: 82, scope: !499, atomGroup: 41, atomRank: 1)
!506 = !DILocation(line: 240, column: 9, scope: !499)
!507 = !DILocation(line: 241, column: 9, scope: !499)
!508 = !DILocation(line: 242, column: 9, scope: !499)
!509 = !DILocation(line: 236, column: 85, scope: !499)
!510 = !DILocation(line: 236, column: 85, scope: !499, atomGroup: 106, atomRank: 3)
!511 = !DILocation(line: 236, column: 84, scope: !499, atomGroup: 106, atomRank: 2)
!512 = !DILocation(line: 236, column: 10, scope: !499)
!513 = !DILocation(line: 236, column: 82, scope: !499, atomGroup: 106, atomRank: 1)
!514 = !DILocation(line: 237, column: 85, scope: !499)
!515 = !DILocation(line: 237, column: 85, scope: !499, atomGroup: 107, atomRank: 3)
!516 = !DILocation(line: 237, column: 84, scope: !499, atomGroup: 107, atomRank: 2)
!517 = !DILocation(line: 237, column: 10, scope: !499)
!518 = !DILocation(line: 237, column: 82, scope: !499, atomGroup: 107, atomRank: 1)
!519 = !DILocation(line: 238, column: 85, scope: !499)
!520 = !DILocation(line: 238, column: 85, scope: !499, atomGroup: 108, atomRank: 3)
!521 = !DILocation(line: 238, column: 84, scope: !499, atomGroup: 108, atomRank: 2)
!522 = !DILocation(line: 238, column: 10, scope: !499)
!523 = !DILocation(line: 238, column: 82, scope: !499, atomGroup: 108, atomRank: 1)
!524 = !DILocation(line: 239, column: 85, scope: !499)
!525 = !DILocation(line: 239, column: 85, scope: !499, atomGroup: 109, atomRank: 3)
!526 = !DILocation(line: 239, column: 84, scope: !499, atomGroup: 109, atomRank: 2)
!527 = !DILocation(line: 239, column: 10, scope: !499)
!528 = !DILocation(line: 239, column: 82, scope: !499, atomGroup: 109, atomRank: 1)
!529 = !DILocation(line: 240, column: 46, scope: !499)
!530 = !DILocation(line: 236, column: 85, scope: !499, atomGroup: 113, atomRank: 3)
!531 = !DILocation(line: 236, column: 84, scope: !499, atomGroup: 113, atomRank: 2)
!532 = !DILocation(line: 236, column: 82, scope: !499, atomGroup: 113, atomRank: 1)
!533 = !DILocation(line: 237, column: 85, scope: !499, atomGroup: 114, atomRank: 3)
!534 = !DILocation(line: 237, column: 84, scope: !499, atomGroup: 114, atomRank: 2)
!535 = !DILocation(line: 237, column: 82, scope: !499, atomGroup: 114, atomRank: 1)
!536 = !DILocation(line: 238, column: 85, scope: !499, atomGroup: 115, atomRank: 3)
!537 = !DILocation(line: 238, column: 84, scope: !499, atomGroup: 115, atomRank: 2)
!538 = !DILocation(line: 238, column: 82, scope: !499, atomGroup: 115, atomRank: 1)
!539 = !DILocation(line: 239, column: 85, scope: !499, atomGroup: 116, atomRank: 3)
!540 = !DILocation(line: 239, column: 84, scope: !499, atomGroup: 116, atomRank: 2)
!541 = !DILocation(line: 239, column: 82, scope: !499, atomGroup: 116, atomRank: 1)
!542 = !DILocation(line: 236, column: 85, scope: !499, atomGroup: 120, atomRank: 3)
!543 = !DILocation(line: 236, column: 84, scope: !499, atomGroup: 120, atomRank: 2)
!544 = !DILocation(line: 236, column: 82, scope: !499, atomGroup: 120, atomRank: 1)
!545 = !DILocation(line: 237, column: 85, scope: !499, atomGroup: 121, atomRank: 3)
!546 = !DILocation(line: 237, column: 84, scope: !499, atomGroup: 121, atomRank: 2)
!547 = !DILocation(line: 237, column: 82, scope: !499, atomGroup: 121, atomRank: 1)
!548 = !DILocation(line: 238, column: 85, scope: !499, atomGroup: 122, atomRank: 3)
!549 = !DILocation(line: 238, column: 84, scope: !499, atomGroup: 122, atomRank: 2)
!550 = !DILocation(line: 238, column: 82, scope: !499, atomGroup: 122, atomRank: 1)
!551 = !DILocation(line: 239, column: 85, scope: !499, atomGroup: 123, atomRank: 3)
!552 = !DILocation(line: 239, column: 84, scope: !499, atomGroup: 123, atomRank: 2)
!553 = !DILocation(line: 239, column: 82, scope: !499, atomGroup: 123, atomRank: 1)
!554 = !DILocation(line: 244, column: 32, scope: !555)
!555 = distinct !DILexicalBlock(scope: !345, file: !5, line: 244, column: 9)
!556 = !DILocation(line: 244, column: 41, scope: !555)
!557 = !DILocation(line: 244, column: 34, scope: !555)
!558 = !DILocation(line: 244, column: 48, scope: !555)
!559 = !DILocation(line: 244, column: 57, scope: !555)
!560 = !DILocation(line: 244, column: 50, scope: !555)
!561 = !DILocation(line: 244, column: 64, scope: !555)
!562 = !DILocation(line: 244, column: 9, scope: !555)
!563 = !DILocation(line: 244, column: 9, scope: !555, atomGroup: 44, atomRank: 2)
!564 = !DILocation(line: 244, column: 9, scope: !555, atomGroup: 44, atomRank: 1)
!565 = !DILocation(line: 247, column: 32, scope: !566)
!566 = distinct !DILexicalBlock(scope: !345, file: !5, line: 247, column: 9)
!567 = !DILocation(line: 247, column: 41, scope: !566)
!568 = !DILocation(line: 247, column: 34, scope: !566)
!569 = !DILocation(line: 247, column: 48, scope: !566)
!570 = !DILocation(line: 247, column: 57, scope: !566)
!571 = !DILocation(line: 247, column: 50, scope: !566)
!572 = !DILocation(line: 247, column: 64, scope: !566)
!573 = !DILocation(line: 247, column: 9, scope: !566)
!574 = !DILocation(line: 247, column: 9, scope: !566, atomGroup: 46, atomRank: 2)
!575 = !DILocation(line: 247, column: 9, scope: !566, atomGroup: 46, atomRank: 1)
!576 = !DILocation(line: 250, column: 32, scope: !577)
!577 = distinct !DILexicalBlock(scope: !345, file: !5, line: 250, column: 9)
!578 = !DILocation(line: 250, column: 41, scope: !577)
!579 = !DILocation(line: 250, column: 34, scope: !577)
!580 = !DILocation(line: 250, column: 48, scope: !577)
!581 = !DILocation(line: 250, column: 57, scope: !577)
!582 = !DILocation(line: 250, column: 50, scope: !577)
!583 = !DILocation(line: 250, column: 64, scope: !577)
!584 = !DILocation(line: 250, column: 9, scope: !577)
!585 = !DILocation(line: 250, column: 9, scope: !577, atomGroup: 48, atomRank: 2)
!586 = !DILocation(line: 250, column: 9, scope: !577, atomGroup: 48, atomRank: 1)
!587 = !DILocation(line: 253, column: 32, scope: !588)
!588 = distinct !DILexicalBlock(scope: !345, file: !5, line: 253, column: 9)
!589 = !DILocation(line: 253, column: 41, scope: !588)
!590 = !DILocation(line: 253, column: 34, scope: !588)
!591 = !DILocation(line: 253, column: 48, scope: !588)
!592 = !DILocation(line: 253, column: 57, scope: !588)
!593 = !DILocation(line: 253, column: 50, scope: !588)
!594 = !DILocation(line: 253, column: 64, scope: !588)
!595 = !DILocation(line: 253, column: 9, scope: !588)
!596 = !DILocation(line: 253, column: 9, scope: !588, atomGroup: 50, atomRank: 2)
!597 = !DILocation(line: 253, column: 9, scope: !588, atomGroup: 50, atomRank: 1)
!598 = !DILocation(line: 256, column: 38, scope: !345, atomGroup: 52, atomRank: 2)
!599 = !DILocation(line: 257, column: 39, scope: !345, atomGroup: 53, atomRank: 2)
!600 = !DILocation(line: 257, column: 12, scope: !345, atomGroup: 53, atomRank: 1)
!601 = !DILocation(line: 258, column: 10, scope: !345, atomGroup: 54, atomRank: 2)
!602 = !DILocation(line: 259, column: 16, scope: !345)
!603 = !DILocation(line: 259, column: 28, scope: !345)
!604 = !DILocation(line: 259, column: 47, scope: !345, atomGroup: 55, atomRank: 2)
!605 = !DILocation(line: 259, column: 8, scope: !345)
!606 = !DILocation(line: 259, column: 13, scope: !345, atomGroup: 55, atomRank: 1)
!607 = !DILocation(line: 260, column: 15, scope: !345, atomGroup: 56, atomRank: 1)
!608 = !DILocation(line: 261, column: 8, scope: !345)
!609 = !DILocation(line: 261, column: 13, scope: !345, atomGroup: 57, atomRank: 1)
!610 = !DILocation(line: 262, column: 8, scope: !345)
!611 = !DILocation(line: 262, column: 13, scope: !345, atomGroup: 58, atomRank: 1)
!612 = !DILocation(line: 263, column: 8, scope: !345)
!613 = !DILocation(line: 263, column: 15, scope: !345, atomGroup: 59, atomRank: 1)
!614 = !DILocation(line: 264, column: 21, scope: !345)
!615 = !DILocation(line: 264, column: 24, scope: !345)
!616 = !DILocation(line: 264, column: 15, scope: !345)
!617 = !DILocation(line: 264, column: 30, scope: !345, atomGroup: 60, atomRank: 2)
!618 = !DILocation(line: 264, column: 8, scope: !345)
!619 = !DILocation(line: 264, column: 13, scope: !345, atomGroup: 60, atomRank: 1)
!620 = !DILocation(line: 265, column: 8, scope: !345)
!621 = !DILocation(line: 265, column: 13, scope: !345, atomGroup: 61, atomRank: 1)
!622 = !DILocation(line: 267, column: 11, scope: !623, atomGroup: 63, atomRank: 2)
!623 = distinct !DILexicalBlock(scope: !345, file: !5, line: 267, column: 9)
!624 = !DILocation(line: 267, column: 11, scope: !623, atomGroup: 63, atomRank: 1)
!625 = !DILocation(line: 270, column: 15, scope: !345, atomGroup: 65, atomRank: 2)
!626 = !DILocation(line: 270, column: 8, scope: !345)
!627 = !DILocation(line: 270, column: 13, scope: !345, atomGroup: 65, atomRank: 1)
!628 = !DILocation(line: 271, column: 8, scope: !345)
!629 = !DILocation(line: 271, column: 10, scope: !345, atomGroup: 66, atomRank: 1)
!630 = !DILocation(line: 272, column: 8, scope: !345)
!631 = !DILocation(line: 272, column: 10, scope: !345, atomGroup: 67, atomRank: 1)
!632 = !DILocation(line: 273, column: 8, scope: !345)
!633 = !DILocation(line: 273, column: 10, scope: !345, atomGroup: 68, atomRank: 1)
!634 = !DILocation(line: 274, column: 8, scope: !345)
!635 = !DILocation(line: 274, column: 10, scope: !345, atomGroup: 69, atomRank: 1)
!636 = !DILocation(line: 275, column: 8, scope: !345)
!637 = !DILocation(line: 275, column: 10, scope: !345, atomGroup: 70, atomRank: 1)
!638 = !DILocation(line: 276, column: 8, scope: !345)
!639 = !DILocation(line: 276, column: 15, scope: !345, atomGroup: 71, atomRank: 1)
!640 = !DILocation(line: 277, column: 13, scope: !345)
!641 = !DILocation(line: 277, column: 15, scope: !345, atomGroup: 72, atomRank: 1)
!642 = !DILocation(line: 278, column: 5, scope: !345)
!643 = !DILocation(line: 278, column: 15, scope: !345, atomGroup: 73, atomRank: 1)
!644 = !DILocation(line: 279, column: 13, scope: !345)
!645 = !DILocation(line: 279, column: 15, scope: !345, atomGroup: 74, atomRank: 1)
!646 = !DILocation(line: 280, column: 5, scope: !345)
!647 = !DILocation(line: 280, column: 15, scope: !345, atomGroup: 75, atomRank: 1)
!648 = !DILocation(line: 281, column: 13, scope: !345)
!649 = !DILocation(line: 281, column: 15, scope: !345, atomGroup: 76, atomRank: 1)
!650 = !DILocation(line: 282, column: 5, scope: !345)
!651 = !DILocation(line: 282, column: 15, scope: !345, atomGroup: 77, atomRank: 1)
!652 = !DILocation(line: 283, column: 13, scope: !345)
!653 = !DILocation(line: 283, column: 15, scope: !345, atomGroup: 78, atomRank: 1)
!654 = !DILocation(line: 284, column: 25, scope: !345)
!655 = !DILocation(line: 284, column: 34, scope: !345)
!656 = !DILocation(line: 284, column: 27, scope: !345)
!657 = !DILocation(line: 284, column: 13, scope: !345)
!658 = !DILocation(line: 284, column: 19, scope: !345)
!659 = !DILocation(line: 284, column: 19, scope: !345, atomGroup: 79, atomRank: 2)
!660 = !DILocation(line: 284, column: 19, scope: !345, atomGroup: 79, atomRank: 1)
!661 = !DILocation(line: 285, column: 25, scope: !345)
!662 = !DILocation(line: 285, column: 34, scope: !345)
!663 = !DILocation(line: 285, column: 27, scope: !345)
!664 = !DILocation(line: 285, column: 19, scope: !345)
!665 = !DILocation(line: 285, column: 19, scope: !345, atomGroup: 80, atomRank: 2)
!666 = !DILocation(line: 285, column: 19, scope: !345, atomGroup: 80, atomRank: 1)
!667 = !DILocation(line: 286, column: 25, scope: !345)
!668 = !DILocation(line: 286, column: 19, scope: !345)
!669 = !DILocation(line: 286, column: 19, scope: !345, atomGroup: 81, atomRank: 2)
!670 = !DILocation(line: 287, column: 19, scope: !345, atomGroup: 82, atomRank: 2)
!671 = !DILocation(line: 287, column: 19, scope: !345, atomGroup: 82, atomRank: 1)
!672 = !DILocation(line: 288, column: 25, scope: !345)
!673 = !DILocation(line: 288, column: 34, scope: !345)
!674 = !DILocation(line: 288, column: 27, scope: !345)
!675 = !DILocation(line: 288, column: 13, scope: !345)
!676 = !DILocation(line: 288, column: 19, scope: !345)
!677 = !DILocation(line: 288, column: 19, scope: !345, atomGroup: 83, atomRank: 2)
!678 = !DILocation(line: 288, column: 19, scope: !345, atomGroup: 83, atomRank: 1)
!679 = !DILocation(line: 289, column: 25, scope: !345)
!680 = !DILocation(line: 289, column: 34, scope: !345)
!681 = !DILocation(line: 289, column: 27, scope: !345)
!682 = !DILocation(line: 289, column: 19, scope: !345)
!683 = !DILocation(line: 289, column: 19, scope: !345, atomGroup: 84, atomRank: 2)
!684 = !DILocation(line: 289, column: 19, scope: !345, atomGroup: 84, atomRank: 1)
!685 = !DILocation(line: 290, column: 25, scope: !345)
!686 = !DILocation(line: 290, column: 19, scope: !345)
!687 = !DILocation(line: 290, column: 19, scope: !345, atomGroup: 85, atomRank: 2)
!688 = !DILocation(line: 291, column: 19, scope: !345, atomGroup: 86, atomRank: 2)
!689 = !DILocation(line: 291, column: 19, scope: !345, atomGroup: 86, atomRank: 1)
!690 = !DILocation(line: 292, column: 25, scope: !345)
!691 = !DILocation(line: 292, column: 34, scope: !345)
!692 = !DILocation(line: 292, column: 27, scope: !345)
!693 = !DILocation(line: 292, column: 13, scope: !345)
!694 = !DILocation(line: 292, column: 19, scope: !345)
!695 = !DILocation(line: 292, column: 19, scope: !345, atomGroup: 87, atomRank: 2)
!696 = !DILocation(line: 292, column: 19, scope: !345, atomGroup: 87, atomRank: 1)
!697 = !DILocation(line: 293, column: 25, scope: !345)
!698 = !DILocation(line: 293, column: 34, scope: !345)
!699 = !DILocation(line: 293, column: 27, scope: !345)
!700 = !DILocation(line: 293, column: 19, scope: !345)
!701 = !DILocation(line: 293, column: 19, scope: !345, atomGroup: 88, atomRank: 2)
!702 = !DILocation(line: 293, column: 19, scope: !345, atomGroup: 88, atomRank: 1)
!703 = !DILocation(line: 294, column: 25, scope: !345)
!704 = !DILocation(line: 294, column: 19, scope: !345)
!705 = !DILocation(line: 294, column: 19, scope: !345, atomGroup: 89, atomRank: 2)
!706 = !DILocation(line: 295, column: 19, scope: !345, atomGroup: 90, atomRank: 2)
!707 = !DILocation(line: 295, column: 19, scope: !345, atomGroup: 90, atomRank: 1)
!708 = !DILocation(line: 296, column: 25, scope: !345)
!709 = !DILocation(line: 296, column: 34, scope: !345)
!710 = !DILocation(line: 296, column: 27, scope: !345)
!711 = !DILocation(line: 296, column: 13, scope: !345)
!712 = !DILocation(line: 296, column: 19, scope: !345)
!713 = !DILocation(line: 296, column: 19, scope: !345, atomGroup: 91, atomRank: 2)
!714 = !DILocation(line: 296, column: 19, scope: !345, atomGroup: 91, atomRank: 1)
!715 = !DILocation(line: 297, column: 25, scope: !345)
!716 = !DILocation(line: 297, column: 34, scope: !345)
!717 = !DILocation(line: 297, column: 27, scope: !345)
!718 = !DILocation(line: 297, column: 19, scope: !345)
!719 = !DILocation(line: 297, column: 19, scope: !345, atomGroup: 92, atomRank: 2)
!720 = !DILocation(line: 297, column: 19, scope: !345, atomGroup: 92, atomRank: 1)
!721 = !DILocation(line: 298, column: 25, scope: !345)
!722 = !DILocation(line: 298, column: 19, scope: !345)
!723 = !DILocation(line: 298, column: 19, scope: !345, atomGroup: 93, atomRank: 2)
!724 = !DILocation(line: 299, column: 19, scope: !345, atomGroup: 94, atomRank: 2)
!725 = !DILocation(line: 299, column: 19, scope: !345, atomGroup: 94, atomRank: 1)
!726 = !DILocation(line: 300, column: 14, scope: !345)
!727 = !DILocation(line: 300, column: 16, scope: !345, atomGroup: 95, atomRank: 2)
!728 = !DILocation(line: 301, column: 12, scope: !729, atomGroup: 96, atomRank: 2)
!729 = distinct !DILexicalBlock(scope: !345, file: !5, line: 301, column: 9)
!730 = !DILocation(line: 301, column: 12, scope: !729, atomGroup: 96, atomRank: 1)
!731 = !DILocation(line: 302, column: 14, scope: !732)
!732 = distinct !DILexicalBlock(scope: !729, file: !5, line: 301, column: 17)
!733 = !DILocation(line: 303, column: 5, scope: !732)
!734 = !DILocation(line: 303, column: 19, scope: !735, atomGroup: 98, atomRank: 2)
!735 = distinct !DILexicalBlock(scope: !729, file: !5, line: 303, column: 16)
!736 = !DILocation(line: 0, scope: !735)
!737 = !DILocation(line: 303, column: 19, scope: !735, atomGroup: 98, atomRank: 1)
!738 = !DILocation(line: 304, column: 14, scope: !739)
!739 = distinct !DILexicalBlock(scope: !735, file: !5, line: 303, column: 30)
!740 = !DILocation(line: 305, column: 5, scope: !739)
!741 = !DILocation(line: 306, column: 14, scope: !742)
!742 = distinct !DILexicalBlock(scope: !735, file: !5, line: 305, column: 12)
!743 = !DILocation(line: 0, scope: !729)
!744 = !DILocation(line: 308, column: 8, scope: !345)
!745 = !DILocation(line: 308, column: 14, scope: !345)
!746 = !DILocation(line: 308, column: 19, scope: !345, atomGroup: 101, atomRank: 1)
!747 = !DILocation(line: 309, column: 13, scope: !345, atomGroup: 102, atomRank: 1)
!748 = !DILocation(line: 310, column: 1, scope: !345)
!749 = !DILocation(line: 310, column: 1, scope: !345, atomGroup: 103, atomRank: 1)
!750 = !DISubprogram(name: "Vec4_Set", scope: !5, file: !5, line: 63, type: !751, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!751 = !DISubroutineType(types: !752)
!752 = !{null, !83, !29, !29, !29, !29}
!753 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !5, file: !5, line: 64, type: !754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubroutineType(types: !755)
!755 = !{null, !335}
!756 = !DISubprogram(name: "Mtx_RotateZ", scope: !5, file: !5, line: 66, type: !757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = !DISubroutineType(types: !758)
!758 = !{null, !335, !335, !29}
!759 = !DISubprogram(name: "Mtx_MulVec4", scope: !5, file: !5, line: 65, type: !760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!760 = !DISubroutineType(types: !761)
!761 = !{null, !83, !335, !83}
!762 = !DISubprogram(name: "Vec4_Mul", scope: !5, file: !5, line: 67, type: !763, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!763 = !DISubroutineType(types: !764)
!764 = !{null, !83, !83, !83}
!765 = !DISubprogram(name: "Vec4_ToInt", scope: !5, file: !5, line: 68, type: !766, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!766 = !DISubroutineType(types: !767)
!767 = !{null, !334, !83}
