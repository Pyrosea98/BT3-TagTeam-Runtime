; ModuleID = '/src/src/sys/vu1_packet.c'
source_filename = "/src/src/sys/vu1_packet.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vu1Key = type { [3 x float], i32, [4 x float] }

@D_002C2D30 = external global [0 x i8], align 1
@D_002C3080 = external global [0 x i8], align 1
@D_002BF6B0 = external global [0 x i8], align 1
@D_002BFAB0 = external global [0 x i8], align 1
@D_002BFEA0 = external global [0 x i8], align 1
@D_002C01C0 = external global [0 x i8], align 1
@D_002C04F0 = external global [0 x i8], align 1
@D_002C1180 = external global [0 x i8], align 1
@D_002C1F00 = external global [0 x i8], align 1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_CallProg7(i32 noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !72 {
    #dbg_value(i32 %0, !78, !DIExpression(), !82)
    #dbg_value(float %1, !79, !DIExpression(), !82)
  %3 = tail call ptr @Dma_Alloc(i32 noundef 240) #3, !dbg !83
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !84
    #dbg_value(ptr addrspace(271) %4, !80, !DIExpression(), !82)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !85
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !86
  tail call void @Vu0Cur_StoreMtx(ptr noundef %6) #3, !dbg !87
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !88
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !89
  tail call void @Vu0Screen_StoreMtx(ptr noundef %8) #3, !dbg !90
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !91
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !92
  tail call void @Vu0Clip_StoreMtx(ptr noundef %10) #3, !dbg !93
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !94
  store float %1, ptr addrspace(271) %11, align 4, !dbg !95
  store i32 1342177294, ptr addrspace(271) %4, align 4, !dbg !96
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !97
  store i32 %0, ptr addrspace(271) %12, align 4, !dbg !98
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !99
  store i32 268435456, ptr addrspace(271) %13, align 4, !dbg !100
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !101
  store i32 1812791296, ptr addrspace(271) %14, align 4, !dbg !102
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !103
  store i32 352321536, ptr addrspace(271) %15, align 4, !dbg !104
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !105
  store i32 50331661, ptr addrspace(271) %16, align 4, !dbg !106
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !107
  store i32 33554937, ptr addrspace(271) %17, align 4, !dbg !108
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !109
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !110
  ret ptr %3, !dbg !111
}

; Function Attrs: noimplicitfloat
declare !dbg !112 dso_local ptr @Dma_Alloc(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !117 dso_local void @Vu0Cur_StoreMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !120 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !121 dso_local void @Vu0Clip_StoreMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_LoadProg7() local_unnamed_addr #0 !dbg !122 {
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C2D30, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C3080 to i64), i64 ptrtoint (ptr @D_002C2D30 to i64)) to i32)) #3, !dbg !127
  %1 = tail call ptr @Dma_Alloc(i32 noundef 240) #3, !dbg !128
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !129
    #dbg_value(ptr addrspace(271) %2, !126, !DIExpression(), !130)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !131
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !132
  tail call void @Vu0Screen_StoreMtx(ptr noundef %4) #3, !dbg !133
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !134
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !135
  tail call void @Vu0Clip_StoreMtx(ptr noundef %6) #3, !dbg !136
  store i32 268435470, ptr addrspace(271) %2, align 4, !dbg !137
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !138
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !139
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !140
  store i32 268435456, ptr addrspace(271) %8, align 4, !dbg !141
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !142
  store i32 1812791296, ptr addrspace(271) %9, align 4, !dbg !143
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !144
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !145
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 228, !dbg !146
  store i32 50331661, ptr addrspace(271) %11, align 4, !dbg !147
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !148
  store i32 33554937, ptr addrspace(271) %12, align 4, !dbg !149
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 236, !dbg !150
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !151
  ret ptr %1, !dbg !152
}

; Function Attrs: noimplicitfloat
declare !dbg !153 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_CallProg0(i32 noundef %0) local_unnamed_addr #0 !dbg !156 {
    #dbg_value(i32 %0, !160, !DIExpression(), !162)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 576) #3, !dbg !163
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !164
    #dbg_value(ptr addrspace(271) %3, !161, !DIExpression(), !162)
  store i32 1342177315, ptr addrspace(271) %3, align 4, !dbg !165
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !166
  store i32 %0, ptr addrspace(271) %4, align 4, !dbg !167
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !168
  store i32 268435456, ptr addrspace(271) %5, align 4, !dbg !169
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !170
  store i32 1814167552, ptr addrspace(271) %6, align 4, !dbg !171
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !172
  store i32 352321536, ptr addrspace(271) %7, align 4, !dbg !173
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 564, !dbg !174
  store i32 50331682, ptr addrspace(271) %8, align 4, !dbg !175
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 568, !dbg !176
  store i32 33554927, ptr addrspace(271) %9, align 4, !dbg !177
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 572, !dbg !178
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !179
  ret ptr %2, !dbg !180
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_LoadProg0() local_unnamed_addr #0 !dbg !181 {
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002BF6B0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002BFAB0 to i64), i64 ptrtoint (ptr @D_002BF6B0 to i64)) to i32)) #3, !dbg !184
  %1 = tail call ptr @Dma_Alloc(i32 noundef 576) #3, !dbg !185
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !186
    #dbg_value(ptr addrspace(271) %2, !183, !DIExpression(), !187)
  store i32 268435491, ptr addrspace(271) %2, align 4, !dbg !188
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !189
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !190
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !191
  store i32 268435456, ptr addrspace(271) %4, align 4, !dbg !192
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !193
  store i32 1814167552, ptr addrspace(271) %5, align 4, !dbg !194
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 560, !dbg !195
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !196
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 564, !dbg !197
  store i32 50331682, ptr addrspace(271) %7, align 4, !dbg !198
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 568, !dbg !199
  store i32 33554927, ptr addrspace(271) %8, align 4, !dbg !200
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 572, !dbg !201
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !202
  ret ptr %1, !dbg !203
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_CallProg1(i32 noundef %0) local_unnamed_addr #0 !dbg !204 {
    #dbg_value(i32 %0, !206, !DIExpression(), !208)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 576) #3, !dbg !209
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !210
    #dbg_value(ptr addrspace(271) %3, !207, !DIExpression(), !208)
  store i32 1342177315, ptr addrspace(271) %3, align 4, !dbg !211
  %4 = add i32 %0, 96, !dbg !212
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !213
  store i32 %4, ptr addrspace(271) %5, align 4, !dbg !214
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !215
  store i32 268435456, ptr addrspace(271) %6, align 4, !dbg !216
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !217
  store i32 1814167552, ptr addrspace(271) %7, align 4, !dbg !218
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !219
  store i32 352321536, ptr addrspace(271) %8, align 4, !dbg !220
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 564, !dbg !221
  store i32 50331682, ptr addrspace(271) %9, align 4, !dbg !222
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 568, !dbg !223
  store i32 33554927, ptr addrspace(271) %10, align 4, !dbg !224
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 572, !dbg !225
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !226
  ret ptr %2, !dbg !227
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_LoadProg1() local_unnamed_addr #0 !dbg !228 {
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002BFAB0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002BFEA0 to i64), i64 ptrtoint (ptr @D_002BFAB0 to i64)) to i32)) #3, !dbg !231
  %1 = tail call ptr @Dma_Alloc(i32 noundef 576) #3, !dbg !232
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !233
    #dbg_value(ptr addrspace(271) %2, !230, !DIExpression(), !234)
  store i32 268435491, ptr addrspace(271) %2, align 4, !dbg !235
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !236
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !237
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !238
  store i32 268435456, ptr addrspace(271) %4, align 4, !dbg !239
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !240
  store i32 1814167552, ptr addrspace(271) %5, align 4, !dbg !241
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 560, !dbg !242
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !243
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 564, !dbg !244
  store i32 50331682, ptr addrspace(271) %7, align 4, !dbg !245
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 568, !dbg !246
  store i32 33554927, ptr addrspace(271) %8, align 4, !dbg !247
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 572, !dbg !248
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !249
  ret ptr %1, !dbg !250
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_CallProg2(i32 noundef %0) local_unnamed_addr #0 !dbg !251 {
    #dbg_value(i32 %0, !253, !DIExpression(), !255)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 208) #3, !dbg !256
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !257
    #dbg_value(ptr addrspace(271) %3, !254, !DIExpression(), !255)
  store i32 1342177292, ptr addrspace(271) %3, align 4, !dbg !258
  %4 = add i32 %0, 96, !dbg !259
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !260
  store i32 %4, ptr addrspace(271) %5, align 4, !dbg !261
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !262
  store i32 268435456, ptr addrspace(271) %6, align 4, !dbg !263
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !264
  store i32 1812660224, ptr addrspace(271) %7, align 4, !dbg !265
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !266
  store i32 352321536, ptr addrspace(271) %8, align 4, !dbg !267
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 196, !dbg !268
  store i32 50331667, ptr addrspace(271) %9, align 4, !dbg !269
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 200, !dbg !270
  store i32 33554934, ptr addrspace(271) %10, align 4, !dbg !271
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !272
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !273
  ret ptr %2, !dbg !274
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_LoadProg2(i32 noundef %0) local_unnamed_addr #0 !dbg !275 {
    #dbg_value(i32 %0, !279, !DIExpression(), !281)
  %2 = icmp eq i32 %0, 0, !dbg !282
  br i1 %2, label %4, label %3, !dbg !284

3:                                                ; preds = %1
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C01C0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C04F0 to i64), i64 ptrtoint (ptr @D_002C01C0 to i64)) to i32)) #3, !dbg !285
  br label %5, !dbg !287

4:                                                ; preds = %1
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002BFEA0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C01C0 to i64), i64 ptrtoint (ptr @D_002BFEA0 to i64)) to i32)) #3, !dbg !288
  br label %5

5:                                                ; preds = %4, %3
  %6 = tail call ptr @Dma_Alloc(i32 noundef 336) #3, !dbg !290
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !291
    #dbg_value(ptr addrspace(271) %7, !280, !DIExpression(), !281)
  store i32 268435476, ptr addrspace(271) %7, align 4, !dbg !292
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !293
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !294
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !295
  store i32 268435456, ptr addrspace(271) %9, align 4, !dbg !296
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !297
  store i32 1813184512, ptr addrspace(271) %10, align 4, !dbg !298
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 320, !dbg !299
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !300
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 324, !dbg !301
  store i32 50331667, ptr addrspace(271) %12, align 4, !dbg !302
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 328, !dbg !303
  store i32 33554934, ptr addrspace(271) %13, align 4, !dbg !304
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 332, !dbg !305
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !306
  ret ptr %6, !dbg !307
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_CallProg4(i32 noundef %0) local_unnamed_addr #0 !dbg !308 {
    #dbg_value(i32 %0, !312, !DIExpression(), !314)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 32) #3, !dbg !315
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !316
    #dbg_value(ptr addrspace(271) %3, !313, !DIExpression(), !314)
  store i32 1342177281, ptr addrspace(271) %3, align 4, !dbg !317
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !318
  store i32 %0, ptr addrspace(271) %4, align 4, !dbg !319
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !320
  store i32 268435456, ptr addrspace(271) %5, align 4, !dbg !321
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !322
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !323
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !324
  store i32 352321536, ptr addrspace(271) %7, align 4, !dbg !325
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !326
  store i32 50331789, ptr addrspace(271) %8, align 4, !dbg !327
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !328
  store i32 33554868, ptr addrspace(271) %9, align 4, !dbg !329
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !330
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !331
  ret void, !dbg !332
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_LoadProg4(ptr noundef %0) local_unnamed_addr #0 !dbg !333 {
    #dbg_value(ptr %0, !335, !DIExpression(), !336)
    #dbg_value(ptr %0, !337, !DIExpression(), !344)
    #dbg_value(ptr null, !342, !DIExpression(), !344)
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C04F0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C1180 to i64), i64 ptrtoint (ptr @D_002C04F0 to i64)) to i32)) #3, !dbg !346
  %2 = tail call ptr @Dma_Alloc(i32 noundef 224) #3, !dbg !347
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !348
    #dbg_value(ptr addrspace(271) %3, !343, !DIExpression(), !344)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !349
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !350
  tail call void @Mtx_Copy(ptr noundef %5, ptr noundef %0) #3, !dbg !351
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !352
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !353
  tail call void @Vu0Screen_StoreMtx(ptr noundef %7) #3, !dbg !354
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !355
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !356
  tail call void @Vu0Clip_StoreMtx(ptr noundef %9) #3, !dbg !357
  store i32 268435469, ptr addrspace(271) %3, align 4, !dbg !358
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !359
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !360
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !361
  store i32 268435456, ptr addrspace(271) %11, align 4, !dbg !362
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !363
  store i32 1812725760, ptr addrspace(271) %12, align 4, !dbg !364
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !365
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !366
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !367
  store i32 50331789, ptr addrspace(271) %14, align 4, !dbg !368
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 216, !dbg !369
  store i32 33554868, ptr addrspace(271) %15, align 4, !dbg !370
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 220, !dbg !371
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !372
  ret void, !dbg !373
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_LoadProg4Prop(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !374 {
    #dbg_value(ptr %0, !376, !DIExpression(), !378)
    #dbg_value(ptr %1, !377, !DIExpression(), !378)
    #dbg_value(ptr %0, !337, !DIExpression(), !379)
    #dbg_value(ptr %1, !342, !DIExpression(), !379)
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C04F0, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C1180 to i64), i64 ptrtoint (ptr @D_002C04F0 to i64)) to i32)) #3, !dbg !381
  %3 = tail call ptr @Dma_Alloc(i32 noundef 224) #3, !dbg !382
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !383
    #dbg_value(ptr addrspace(271) %4, !343, !DIExpression(), !379)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !384
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !385
  tail call void @Mtx_Copy(ptr noundef %6, ptr noundef %0) #3, !dbg !386
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !387
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !388
  tail call void @Vu0Screen_StoreMtx(ptr noundef %8) #3, !dbg !389
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !390
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !391
  tail call void @Vu0Clip_StoreMtx(ptr noundef %10) #3, !dbg !392
  %11 = icmp eq ptr %1, null, !dbg !393
  br i1 %11, label %13, label %12, !dbg !395

12:                                               ; preds = %2
  tail call void @Mtx_Mul(ptr noundef %8, ptr noundef %8, ptr noundef nonnull %1) #3, !dbg !396
  tail call void @Mtx_Mul(ptr noundef %10, ptr noundef %10, ptr noundef nonnull %1) #3, !dbg !398
  br label %13, !dbg !399

13:                                               ; preds = %2, %12
  store i32 268435469, ptr addrspace(271) %4, align 4, !dbg !400
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !401
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !402
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !403
  store i32 268435456, ptr addrspace(271) %15, align 4, !dbg !404
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !405
  store i32 1812725760, ptr addrspace(271) %16, align 4, !dbg !406
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !407
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !408
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !409
  store i32 50331789, ptr addrspace(271) %18, align 4, !dbg !410
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !411
  store i32 33554868, ptr addrspace(271) %19, align 4, !dbg !412
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !413
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !414
  ret void, !dbg !415
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_CallProg5(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !416 {
    #dbg_value(i32 %0, !420, !DIExpression(), !423)
    #dbg_value(ptr %1, !421, !DIExpression(), !423)
  %3 = tail call ptr @Dma_Alloc(i32 noundef 96) #3, !dbg !424
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !425
    #dbg_value(ptr addrspace(271) %4, !422, !DIExpression(), !423)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !426
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !427
  tail call void @Mtx_Copy(ptr noundef %6, ptr noundef %1) #3, !dbg !428
  store i32 1342177285, ptr addrspace(271) %4, align 4, !dbg !429
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !430
  store i32 %0, ptr addrspace(271) %7, align 4, !dbg !431
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !432
  store i32 268435456, ptr addrspace(271) %8, align 4, !dbg !433
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !434
  store i32 1812201472, ptr addrspace(271) %9, align 4, !dbg !435
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !436
  store i32 352321536, ptr addrspace(271) %10, align 4, !dbg !437
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !438
  store i32 50331789, ptr addrspace(271) %11, align 4, !dbg !439
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !440
  store i32 33554868, ptr addrspace(271) %12, align 4, !dbg !441
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !442
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !443
  ret void, !dbg !444
}

; Function Attrs: noimplicitfloat
declare !dbg !445 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_LoadProg5(ptr noundef %0) local_unnamed_addr #0 !dbg !446 {
    #dbg_value(ptr %0, !448, !DIExpression(), !450)
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C1180, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C1F00 to i64), i64 ptrtoint (ptr @D_002C1180 to i64)) to i32)) #3, !dbg !451
  %2 = tail call ptr @Dma_Alloc(i32 noundef 288) #3, !dbg !452
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !453
    #dbg_value(ptr addrspace(271) %3, !449, !DIExpression(), !450)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !454
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !455
  tail call void @Mtx_StoreIdentity(ptr noundef %5) #3, !dbg !456
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !457
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !458
  tail call void @Mtx_Copy(ptr noundef %7, ptr noundef %0) #3, !dbg !459
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !460
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !461
  tail call void @Vu0Screen_StoreMtx(ptr noundef %9) #3, !dbg !462
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !463
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !464
  tail call void @Vu0Clip_StoreMtx(ptr noundef %11) #3, !dbg !465
  store i32 268435473, ptr addrspace(271) %3, align 4, !dbg !466
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !467
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !468
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !469
  store i32 268435456, ptr addrspace(271) %13, align 4, !dbg !470
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !471
  store i32 1812987904, ptr addrspace(271) %14, align 4, !dbg !472
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 272, !dbg !473
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !474
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 276, !dbg !475
  store i32 50331789, ptr addrspace(271) %16, align 4, !dbg !476
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 280, !dbg !477
  store i32 33554868, ptr addrspace(271) %17, align 4, !dbg !478
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 284, !dbg !479
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @Vu1Node_OrFlags(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !483 {
    #dbg_value(ptr %0, !488, !DIExpression(), !492)
    #dbg_value(i32 %1, !489, !DIExpression(), !492)
    #dbg_value(i32 %2, !490, !DIExpression(), !492)
  %4 = shl i32 %2, 5
  br label %5, !dbg !493

5:                                                ; preds = %29, %3
  %6 = phi ptr [ %0, %3 ], [ %33, %29 ]
    #dbg_value(ptr %6, !488, !DIExpression(), !492)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !494
  %8 = load i32, ptr %7, align 4, !dbg !494
  %9 = icmp eq i32 %8, 0, !dbg !497
  br i1 %9, label %25, label %10, !dbg !498

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 240, !dbg !499
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !501
    #dbg_value(ptr addrspace(271) %12, !491, !DIExpression(), !492)
  br label %13, !dbg !502

13:                                               ; preds = %23, %10
  %14 = phi ptr addrspace(271) [ %12, %10 ], [ %24, %23 ], !dbg !503
    #dbg_value(ptr addrspace(271) %14, !491, !DIExpression(), !492)
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !504
  switch i32 %15, label %23 [
    i32 1879048192, label %25
    i32 1812168704, label %16
  ], !dbg !506

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !507
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !511
  %19 = or i32 %18, %1, !dbg !512
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !513
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !514
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !515
  %22 = or i32 %21, %4, !dbg !516
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !517
  br label %23, !dbg !518

23:                                               ; preds = %13, %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !519
    #dbg_value(ptr addrspace(271) %24, !491, !DIExpression(), !492)
  br label %13, !dbg !520, !llvm.loop !521

25:                                               ; preds = %13, %5
  %26 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !524
  %27 = load i32, ptr %26, align 4, !dbg !524
  %28 = icmp eq i32 %27, 0, !dbg !526
  br i1 %28, label %29, label %34, !dbg !527

29:                                               ; preds = %25
  %30 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !528
  %31 = load i32, ptr %6, align 4, !dbg !529
  %32 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %31, !dbg !530
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !531
    #dbg_value(ptr %33, !488, !DIExpression(), !492)
  br label %5, !dbg !493, !llvm.loop !532

34:                                               ; preds = %25
  ret void, !dbg !534
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Node_Animate(ptr noundef %0, ptr noundef readonly captures(address) %1, ptr noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !535 {
    #dbg_value(ptr %0, !540, !DIExpression(), !549)
    #dbg_value(ptr %1, !541, !DIExpression(), !549)
    #dbg_value(ptr %2, !542, !DIExpression(), !549)
    #dbg_value(float %3, !543, !DIExpression(), !549)
  tail call void @Vu0Cur_ResetStack() #3, !dbg !550
  tail call void @Vu0Cur_LoadMtx(ptr noundef %2) #3, !dbg !551
  br label %5, !dbg !552

5:                                                ; preds = %152, %4
  %6 = phi ptr [ %1, %4 ], [ %153, %152 ]
  %7 = phi ptr [ %0, %4 ], [ %145, %152 ]
    #dbg_value(ptr %7, !540, !DIExpression(), !549)
    #dbg_value(ptr %6, !541, !DIExpression(), !549)
  tail call void @Vu0Cur_Push() #3, !dbg !553
  %8 = icmp eq ptr %6, null, !dbg !555
  br i1 %8, label %122, label %9, !dbg !557

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 10, !dbg !558
  %11 = load i16, ptr %10, align 2, !dbg !560
  %12 = zext i16 %11 to i32, !dbg !561
    #dbg_value(i32 %12, !547, !DIExpression(), !549)
    #dbg_value(ptr addrspace(271) poison, !544, !DIExpression(), !549)
    #dbg_value(i32 1, !546, !DIExpression(), !549)
  %13 = icmp ugt i16 %11, 1, !dbg !562
  br i1 %13, label %14, label %122, !dbg !564

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !565
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !566
    #dbg_value(ptr addrspace(271) %16, !544, !DIExpression(), !549)
  br label %20, !dbg !567

17:                                               ; preds = %103
  %18 = add nuw nsw i32 %21, 1, !dbg !568
    #dbg_value(i32 poison, !546, !DIExpression(), !549)
    #dbg_value(ptr addrspace(271) poison, !544, !DIExpression(), !549)
  %19 = icmp eq i32 %18, %12, !dbg !569
  br i1 %19, label %122, label %20, !dbg !570, !llvm.loop !571

20:                                               ; preds = %14, %17
  %21 = phi i32 [ %18, %17 ], [ 1, %14 ]
  %22 = phi ptr addrspace(271) [ %23, %17 ], [ %16, %14 ]
    #dbg_value(i32 %21, !546, !DIExpression(), !549)
    #dbg_value(ptr addrspace(271) %22, !544, !DIExpression(), !549)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !573
    #dbg_value(ptr addrspace(271) %23, !544, !DIExpression(), !549)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !575
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !575
  %26 = uitofp i32 %25 to float, !dbg !577
  %27 = fcmp oeq float %3, %26, !dbg !578
  br i1 %27, label %28, label %45, !dbg !579

28:                                               ; preds = %20
  %29 = bitcast i32 %25 to float, !dbg !579
  %30 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !580
  %31 = load float, ptr addrspace(271) %22, align 4, !dbg !582
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !583
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !583
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !584
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !584
  tail call void @Vec4_Set(ptr noundef nonnull %30, float noundef %31, float noundef %33, float noundef %35, float noundef %29) #3, !dbg !585
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !586
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !587
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !588
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !589
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !589
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !590
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !590
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 28, !dbg !591
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !591
  tail call void @Vec4_Set(ptr noundef nonnull %36, float noundef %38, float noundef %40, float noundef %42, float noundef %44) #3, !dbg !592
  br label %122, !dbg !593

45:                                               ; preds = %20
  %46 = fcmp ogt float %3, %26, !dbg !594
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 44
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !596
  %49 = uitofp i32 %48 to float, !dbg !596
  %50 = fcmp olt float %3, %49
  %51 = select i1 %46, i1 %50, i1 false, !dbg !597
  br i1 %51, label %52, label %103, !dbg !597

52:                                               ; preds = %45
  %53 = fsub float %3, %26, !dbg !598
  %54 = sub i32 %48, %25, !dbg !600
  %55 = uitofp i32 %54 to float, !dbg !601
  %56 = fdiv float %53, %55, !dbg !602
    #dbg_value(float %56, !548, !DIExpression(), !549)
  %57 = load float, ptr addrspace(271) %23, align 4, !dbg !603
  %58 = load float, ptr addrspace(271) %22, align 4, !dbg !604
  %59 = fsub float %57, %58, !dbg !605
  %60 = fmul float %56, %59, !dbg !606
  %61 = fadd float %58, %60, !dbg !607
  %62 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !608
  store float %61, ptr %62, align 4, !dbg !609
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 36, !dbg !610
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !610
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !611
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !611
  %67 = fsub float %64, %66, !dbg !612
  %68 = fmul float %56, %67, !dbg !613
  %69 = fadd float %66, %68, !dbg !614
  %70 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !615
  store float %69, ptr %70, align 4, !dbg !616
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 40, !dbg !617
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !617
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !618
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !618
  %75 = fsub float %72, %74, !dbg !619
  %76 = fmul float %56, %75, !dbg !620
  %77 = fadd float %74, %76, !dbg !621
  %78 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !622
  store float %77, ptr %78, align 4, !dbg !623
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !624
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !625
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !626
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !627
  %83 = fsub float %80, %82, !dbg !628
  %84 = fmul float %56, %83, !dbg !629
  %85 = fadd float %82, %84, !dbg !630
  %86 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !631
  store float %85, ptr %86, align 4, !dbg !632
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 52, !dbg !633
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !633
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !634
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !634
  %91 = fsub float %88, %90, !dbg !635
  %92 = fmul float %56, %91, !dbg !636
  %93 = fadd float %90, %92, !dbg !637
  %94 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !638
  store float %93, ptr %94, align 4, !dbg !639
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 56, !dbg !640
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !640
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !641
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !641
  %99 = fsub float %96, %98, !dbg !642
  %100 = fmul float %56, %99, !dbg !643
  %101 = fadd float %98, %100, !dbg !644
  %102 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !645
  store float %101, ptr %102, align 4, !dbg !646
  br label %122, !dbg !647

103:                                              ; preds = %45
  %104 = fcmp oeq float %3, %49, !dbg !648
    #dbg_value(i32 %21, !546, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !549)
  br i1 %104, label %105, label %17, !dbg !650

105:                                              ; preds = %103
  %106 = bitcast i32 %48 to float, !dbg !597
  %107 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !651
  %108 = load float, ptr addrspace(271) %23, align 4, !dbg !653
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 36, !dbg !654
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !654
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 40, !dbg !655
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !655
  tail call void @Vec4_Set(ptr noundef nonnull %107, float noundef %108, float noundef %110, float noundef %112, float noundef %106) #3, !dbg !656
  %113 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !657
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !658
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !659
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 52, !dbg !660
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !660
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 56, !dbg !661
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !661
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 60, !dbg !662
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !662
  tail call void @Vec4_Set(ptr noundef nonnull %113, float noundef %115, float noundef %117, float noundef %119, float noundef %121) #3, !dbg !663
  br label %122, !dbg !664

122:                                              ; preds = %17, %9, %28, %52, %105, %5
  %123 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !665
  %124 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !666
  store float 1.000000e+00, ptr %124, align 4, !dbg !667
  %125 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !668
  %126 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !669
  store float 1.000000e+00, ptr %126, align 4, !dbg !670
  %127 = getelementptr inbounds nuw i8, ptr %7, i64 80, !dbg !671
  tail call void @Vu0Cur_StoreMtx(ptr noundef nonnull %127) #3, !dbg !672
  tail call void @Vu0Cur_TranslateLocal(ptr noundef nonnull %123) #3, !dbg !673
  tail call void @Vu0Cur_RotateYXZ(ptr noundef nonnull %125) #3, !dbg !674
  %128 = getelementptr inbounds nuw i8, ptr %7, i64 144, !dbg !675
  tail call void @Vu0Cur_StoreMtx(ptr noundef nonnull %128) #3, !dbg !676
  %129 = getelementptr inbounds nuw i8, ptr %7, i64 208, !dbg !677
  %130 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !678
  tail call void @Vec4_Copy(ptr noundef nonnull %129, ptr noundef nonnull %130) #3, !dbg !679
  %131 = getelementptr inbounds nuw i8, ptr %7, i64 224, !dbg !680
  %132 = getelementptr inbounds nuw i8, ptr %7, i64 64, !dbg !681
  tail call void @Vec4_Copy(ptr noundef nonnull %131, ptr noundef nonnull %132) #3, !dbg !682
  %133 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !683
  %134 = load i32, ptr %133, align 4, !dbg !683
  %135 = icmp eq i32 %134, 0, !dbg !685
  br i1 %135, label %137, label %136, !dbg !686

136:                                              ; preds = %122
  tail call void @Vu0Cur_PopN(i32 noundef %134) #3, !dbg !687
  br label %137, !dbg !689

137:                                              ; preds = %136, %122
  %138 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !690
  %139 = load i32, ptr %138, align 4, !dbg !690
  %140 = icmp eq i32 %139, 0, !dbg !692
  br i1 %140, label %141, label %154, !dbg !693

141:                                              ; preds = %137
  %142 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !694
  %143 = load i32, ptr %7, align 4, !dbg !695
  %144 = getelementptr inbounds i8, ptr addrspace(271) %142, i32 %143, !dbg !696
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !697
    #dbg_value(ptr %145, !540, !DIExpression(), !549)
  br i1 %8, label %152, label %146, !dbg !698

146:                                              ; preds = %141
  %147 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !700
  %148 = getelementptr inbounds nuw i8, ptr %6, i64 10, !dbg !702
  %149 = load i16, ptr %148, align 2, !dbg !702
  %150 = zext i16 %149 to i64, !dbg !703
  %151 = getelementptr inbounds nuw %struct.Vu1Key, ptr %147, i64 %150, !dbg !704
    #dbg_value(ptr %151, !541, !DIExpression(), !549)
  br label %152, !dbg !705

152:                                              ; preds = %146, %141
  %153 = phi ptr [ %151, %146 ], [ null, %141 ]
  br label %5, !dbg !553

154:                                              ; preds = %137
  ret void, !dbg !706
}

; Function Attrs: noimplicitfloat
declare !dbg !707 dso_local void @Vu0Cur_ResetStack() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !711 dso_local void @Vu0Cur_Push() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !712 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local void @Vu0Cur_TranslateLocal(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !716 dso_local void @Vu0Cur_RotateYXZ(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !717 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local void @Vu0Cur_PopN(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Node_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !721 {
    #dbg_value(ptr %0, !725, !DIExpression(), !727)
  br label %2, !dbg !728

2:                                                ; preds = %36, %1
  %3 = phi ptr [ %0, %1 ], [ %40, %36 ]
    #dbg_value(ptr %3, !725, !DIExpression(), !727)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !729
  %5 = load i32, ptr %4, align 4, !dbg !729
  %6 = icmp eq i32 %5, 0, !dbg !732
  br i1 %6, label %32, label %7, !dbg !733

7:                                                ; preds = %2
    #dbg_value(ptr %3, !734, !DIExpression(), !740)
  %8 = tail call ptr @Dma_Alloc(i32 noundef 192) #3, !dbg !743
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !744
    #dbg_value(ptr addrspace(271) %9, !739, !DIExpression(), !740)
  store i32 1342177291, ptr addrspace(271) %9, align 4, !dbg !745
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 240, !dbg !746
  %11 = ptrtoint ptr %10 to i64, !dbg !747
  %12 = trunc i64 %11 to i32, !dbg !747
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !748
  store i32 %12, ptr addrspace(271) %13, align 4, !dbg !749
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !750
  store i32 268435456, ptr addrspace(271) %14, align 4, !dbg !751
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !752
  store i32 1812594688, ptr addrspace(271) %15, align 4, !dbg !753
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 176, !dbg !754
  store i32 352321536, ptr addrspace(271) %16, align 4, !dbg !755
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 180, !dbg !756
  store i32 50331666, ptr addrspace(271) %17, align 4, !dbg !757
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 184, !dbg !758
  store i32 33554935, ptr addrspace(271) %18, align 4, !dbg !759
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 188, !dbg !760
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !761
    #dbg_value(ptr addrspace(271) %9, !726, !DIExpression(), !727)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !762
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !763
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !764
  tail call void @Mtx_Copy(ptr noundef %21, ptr noundef nonnull %22) #3, !dbg !765
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !766
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !767
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 144, !dbg !768
  tail call void @Mtx_Copy(ptr noundef %24, ptr noundef nonnull %25) #3, !dbg !769
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 144, !dbg !770
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !771
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 208, !dbg !772
  tail call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %28) #3, !dbg !773
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 160, !dbg !774
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !775
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 224, !dbg !776
  tail call void @Vec4_Copy(ptr noundef %30, ptr noundef nonnull %31) #3, !dbg !777
  br label %32, !dbg !778

32:                                               ; preds = %7, %2
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !779
  %34 = load i32, ptr %33, align 4, !dbg !779
  %35 = icmp eq i32 %34, 0, !dbg !781
  br i1 %35, label %36, label %41, !dbg !782

36:                                               ; preds = %32
  %37 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !783
  %38 = load i32, ptr %3, align 4, !dbg !784
  %39 = getelementptr inbounds i8, ptr addrspace(271) %37, i32 %38, !dbg !785
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !786
    #dbg_value(ptr %40, !725, !DIExpression(), !727)
  br label %2, !dbg !728, !llvm.loop !787

41:                                               ; preds = %32
  ret void, !dbg !789
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_CallProg8(ptr noundef %0) local_unnamed_addr #0 !dbg !735 {
    #dbg_value(ptr %0, !734, !DIExpression(), !790)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 192) #3, !dbg !791
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !792
    #dbg_value(ptr addrspace(271) %3, !739, !DIExpression(), !790)
  store i32 1342177291, ptr addrspace(271) %3, align 4, !dbg !793
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !794
  %5 = ptrtoint ptr %4 to i64, !dbg !795
  %6 = trunc i64 %5 to i32, !dbg !795
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !796
  store i32 %6, ptr addrspace(271) %7, align 4, !dbg !797
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !798
  store i32 268435456, ptr addrspace(271) %8, align 4, !dbg !799
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !800
  store i32 1812594688, ptr addrspace(271) %9, align 4, !dbg !801
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !802
  store i32 352321536, ptr addrspace(271) %10, align 4, !dbg !803
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !804
  store i32 50331666, ptr addrspace(271) %11, align 4, !dbg !805
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !806
  store i32 33554935, ptr addrspace(271) %12, align 4, !dbg !807
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 188, !dbg !808
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !809
  ret ptr %2, !dbg !810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Vu1Pkt_LoadProg8() local_unnamed_addr #0 !dbg !811 {
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C3080, i32 noundef 768) #3, !dbg !814
  %1 = tail call ptr @Dma_Alloc(i32 noundef 320) #3, !dbg !815
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !816
    #dbg_value(ptr addrspace(271) %2, !813, !DIExpression(), !817)
  store i32 268435475, ptr addrspace(271) %2, align 4, !dbg !818
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !819
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !820
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !821
  store i32 268435456, ptr addrspace(271) %4, align 4, !dbg !822
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !823
  store i32 1813118976, ptr addrspace(271) %5, align 4, !dbg !824
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 304, !dbg !825
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !826
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 308, !dbg !827
  store i32 50331666, ptr addrspace(271) %7, align 4, !dbg !828
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 312, !dbg !829
  store i32 33554935, ptr addrspace(271) %8, align 4, !dbg !830
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 316, !dbg !831
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !832
  ret ptr %1, !dbg !833
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_CallProg6(i32 noundef %0) local_unnamed_addr #0 !dbg !834 {
    #dbg_value(i32 %0, !836, !DIExpression(), !838)
  %2 = tail call ptr @Dma_Alloc(i32 noundef 32) #3, !dbg !839
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !840
    #dbg_value(ptr addrspace(271) %3, !837, !DIExpression(), !838)
  store i32 1342177281, ptr addrspace(271) %3, align 4, !dbg !841
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !842
  store i32 %0, ptr addrspace(271) %4, align 4, !dbg !843
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !844
  store i32 268435456, ptr addrspace(271) %5, align 4, !dbg !845
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !846
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !847
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !848
  store i32 352321536, ptr addrspace(271) %7, align 4, !dbg !849
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !850
  store i32 50331794, ptr addrspace(271) %8, align 4, !dbg !851
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !852
  store i32 33554866, ptr addrspace(271) %9, align 4, !dbg !853
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !854
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !855
  ret void, !dbg !856
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vu1Pkt_LoadProg6(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !857 {
    #dbg_value(ptr %0, !863, !DIExpression(), !867)
    #dbg_value(ptr %1, !864, !DIExpression(), !867)
    #dbg_value(ptr %2, !865, !DIExpression(), !867)
  tail call void @Dma_AddRef(ptr noundef nonnull @D_002C1F00, i32 noundef trunc (i64 sub (i64 ptrtoint (ptr @D_002C2D30 to i64), i64 ptrtoint (ptr @D_002C1F00 to i64)) to i32)) #3, !dbg !868
  %4 = tail call ptr @Dma_Alloc(i32 noundef 304) #3, !dbg !869
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !870
    #dbg_value(ptr addrspace(271) %5, !866, !DIExpression(), !867)
  %6 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 304) #3, !dbg !871
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !872
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !873
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !874
  tail call void @Mtx_Copy(ptr noundef %8, ptr noundef nonnull %9) #3, !dbg !875
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !876
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !877
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !878
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !879
  tail call void @Mtx_Mul(ptr noundef %11, ptr noundef nonnull %12, ptr noundef nonnull %13) #3, !dbg !880
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !881
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !882
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !883
  tail call void @Mtx_Mul(ptr noundef %15, ptr noundef nonnull %16, ptr noundef nonnull %13) #3, !dbg !884
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !885
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !886
  tail call void @Mtx_Copy(ptr noundef %18, ptr noundef %1) #3, !dbg !887
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 272, !dbg !888
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !889
  tail call void @Vec4_Copy(ptr noundef %20, ptr noundef %2) #3, !dbg !890
  store i32 268435474, ptr addrspace(271) %5, align 4, !dbg !891
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !892
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !893
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !894
  store i32 268435456, ptr addrspace(271) %22, align 4, !dbg !895
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !896
  store i32 1813053440, ptr addrspace(271) %23, align 4, !dbg !897
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !898
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !899
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 292, !dbg !900
  store i32 50331794, ptr addrspace(271) %25, align 4, !dbg !901
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 296, !dbg !902
  store i32 33554866, ptr addrspace(271) %26, align 4, !dbg !903
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 300, !dbg !904
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !905
  ret void, !dbg !906
}

; Function Attrs: noimplicitfloat
declare !dbg !907 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/vu1_packet.c", directory: "/src")
!2 = !{!3, !7, !38, !4, !41, !34}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !5, line: 21, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Node", file: !9, line: 48, baseType: !10)
!9 = !DIFile(filename: "include/sys/vu1_packet.h", directory: "/src")
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Node", file: !9, line: 34, size: 1952, elements: !11)
!11 = !{!12, !15, !16, !17, !18, !22, !23, !24, !25, !29, !30, !31, !32}
!12 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !10, file: !9, line: 35, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !14)
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "popCount", scope: !10, file: !9, line: 36, baseType: !13, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !10, file: !9, line: 37, baseType: !13, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "hasMesh", scope: !10, file: !9, line: 38, baseType: !13, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !10, file: !9, line: 39, baseType: !19, size: 128, offset: 128)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 4)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !10, file: !9, line: 40, baseType: !19, size: 128, offset: 256)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !10, file: !9, line: 41, baseType: !19, size: 128, offset: 384)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !10, file: !9, line: 42, baseType: !19, size: 128, offset: 512)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !10, file: !9, line: 43, baseType: !26, size: 512, offset: 640)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 16)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !10, file: !9, line: 44, baseType: !26, size: 512, offset: 1152)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !10, file: !9, line: 45, baseType: !19, size: 128, offset: 1664)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !10, file: !9, line: 46, baseType: !19, size: 128, offset: 1792)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !10, file: !9, line: 47, baseType: !33, size: 32, offset: 1920)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 32, elements: !36)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !35)
!35 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!36 = !{!37}
!37 = !DISubrange(count: 1)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !40)
!40 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Track", file: !9, line: 63, baseType: !43)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Track", file: !9, line: 58, size: 384, elements: !44)
!44 = !{!45, !49, !52, !53}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !43, file: !9, line: 59, baseType: !46, size: 80)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 80, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 10)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !43, file: !9, line: 60, baseType: !50, size: 16, offset: 80)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !51)
!51 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !43, file: !9, line: 61, baseType: !34, size: 32, offset: 96)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !43, file: !9, line: 62, baseType: !54, size: 256, offset: 128)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 256, elements: !36)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Key", file: !9, line: 55, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Key", file: !9, line: 51, size: 256, elements: !57)
!57 = !{!58, !62, !63}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !56, file: !9, line: 52, baseType: !59, size: 96)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 3)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !56, file: !9, line: 53, baseType: !34, size: 32, offset: 96)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !56, file: !9, line: 54, baseType: !19, size: 128, offset: 128)
!64 = !{i32 7, !"Dwarf Version", i32 4}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 2}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"uwtable", i32 2}
!69 = !{i32 1, !"MaxTLSAlign", i32 65536}
!70 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!71 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!72 = distinct !DISubprogram(name: "Vu1Pkt_CallProg7", scope: !73, file: !73, line: 46, type: !74, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !77, keyInstructions: true)
!73 = !DIFile(filename: "src/sys/vu1_packet.c", directory: "/src")
!74 = !DISubroutineType(types: !75)
!75 = !{!76, !34, !4}
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!77 = !{!78, !79, !80}
!78 = !DILocalVariable(name: "chain", arg: 1, scope: !72, file: !73, line: 46, type: !34)
!79 = !DILocalVariable(name: "w", arg: 2, scope: !72, file: !73, line: 46, type: !4)
!80 = !DILocalVariable(name: "p", scope: !72, file: !73, line: 47, type: !81)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!82 = !DILocation(line: 0, scope: !72)
!83 = !DILocation(line: 47, column: 30, scope: !72, atomGroup: 1, atomRank: 3)
!84 = !DILocation(line: 47, column: 30, scope: !72, atomGroup: 1, atomRank: 2)
!85 = !DILocation(line: 49, column: 23, scope: !72)
!86 = !DILocation(line: 49, column: 21, scope: !72)
!87 = !DILocation(line: 49, column: 5, scope: !72)
!88 = !DILocation(line: 50, column: 26, scope: !72)
!89 = !DILocation(line: 50, column: 24, scope: !72)
!90 = !DILocation(line: 50, column: 5, scope: !72)
!91 = !DILocation(line: 51, column: 24, scope: !72)
!92 = !DILocation(line: 51, column: 22, scope: !72)
!93 = !DILocation(line: 51, column: 5, scope: !72)
!94 = !DILocation(line: 52, column: 5, scope: !72)
!95 = !DILocation(line: 52, column: 38, scope: !72, atomGroup: 2, atomRank: 1)
!96 = !DILocation(line: 53, column: 10, scope: !72, atomGroup: 3, atomRank: 1)
!97 = !DILocation(line: 54, column: 5, scope: !72)
!98 = !DILocation(line: 54, column: 10, scope: !72, atomGroup: 4, atomRank: 1)
!99 = !DILocation(line: 55, column: 5, scope: !72)
!100 = !DILocation(line: 55, column: 10, scope: !72, atomGroup: 5, atomRank: 1)
!101 = !DILocation(line: 56, column: 5, scope: !72)
!102 = !DILocation(line: 56, column: 10, scope: !72, atomGroup: 6, atomRank: 1)
!103 = !DILocation(line: 57, column: 5, scope: !72)
!104 = !DILocation(line: 57, column: 13, scope: !72, atomGroup: 7, atomRank: 1)
!105 = !DILocation(line: 58, column: 5, scope: !72)
!106 = !DILocation(line: 58, column: 13, scope: !72, atomGroup: 8, atomRank: 1)
!107 = !DILocation(line: 59, column: 5, scope: !72)
!108 = !DILocation(line: 59, column: 13, scope: !72, atomGroup: 9, atomRank: 1)
!109 = !DILocation(line: 60, column: 5, scope: !72)
!110 = !DILocation(line: 60, column: 13, scope: !72, atomGroup: 10, atomRank: 1)
!111 = !DILocation(line: 61, column: 5, scope: !72, atomGroup: 12, atomRank: 1)
!112 = !DISubprogram(name: "Dma_Alloc", scope: !113, file: !113, line: 124, type: !114, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!113 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!114 = !DISubroutineType(types: !115)
!115 = !{!116, !13}
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!117 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !73, file: !73, line: 39, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!118 = !DISubroutineType(types: !119)
!119 = !{null, !116}
!120 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !73, file: !73, line: 43, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!121 = !DISubprogram(name: "Vu0Clip_StoreMtx", scope: !73, file: !73, line: 42, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!122 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg7", scope: !73, file: !73, line: 65, type: !123, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !125, keyInstructions: true)
!123 = !DISubroutineType(types: !124)
!124 = !{!76}
!125 = !{!126}
!126 = !DILocalVariable(name: "p", scope: !122, file: !73, line: 66, type: !81)
!127 = !DILocation(line: 68, column: 5, scope: !122)
!128 = !DILocation(line: 69, column: 9, scope: !122, atomGroup: 1, atomRank: 3)
!129 = !DILocation(line: 69, column: 9, scope: !122, atomGroup: 1, atomRank: 2)
!130 = !DILocation(line: 0, scope: !122)
!131 = !DILocation(line: 70, column: 26, scope: !122)
!132 = !DILocation(line: 70, column: 24, scope: !122)
!133 = !DILocation(line: 70, column: 5, scope: !122)
!134 = !DILocation(line: 71, column: 24, scope: !122)
!135 = !DILocation(line: 71, column: 22, scope: !122)
!136 = !DILocation(line: 71, column: 5, scope: !122)
!137 = !DILocation(line: 72, column: 10, scope: !122, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 73, column: 5, scope: !122)
!139 = !DILocation(line: 73, column: 10, scope: !122, atomGroup: 3, atomRank: 1)
!140 = !DILocation(line: 74, column: 5, scope: !122)
!141 = !DILocation(line: 74, column: 10, scope: !122, atomGroup: 4, atomRank: 1)
!142 = !DILocation(line: 75, column: 5, scope: !122)
!143 = !DILocation(line: 75, column: 10, scope: !122, atomGroup: 5, atomRank: 1)
!144 = !DILocation(line: 76, column: 5, scope: !122)
!145 = !DILocation(line: 76, column: 13, scope: !122, atomGroup: 6, atomRank: 1)
!146 = !DILocation(line: 77, column: 5, scope: !122)
!147 = !DILocation(line: 77, column: 13, scope: !122, atomGroup: 7, atomRank: 1)
!148 = !DILocation(line: 78, column: 5, scope: !122)
!149 = !DILocation(line: 78, column: 13, scope: !122, atomGroup: 8, atomRank: 1)
!150 = !DILocation(line: 79, column: 5, scope: !122)
!151 = !DILocation(line: 79, column: 13, scope: !122, atomGroup: 9, atomRank: 1)
!152 = !DILocation(line: 80, column: 5, scope: !122, atomGroup: 11, atomRank: 1)
!153 = !DISubprogram(name: "Dma_AddRef", scope: !113, file: !113, line: 121, type: !154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!154 = !DISubroutineType(types: !155)
!155 = !{null, !116, !13}
!156 = distinct !DISubprogram(name: "Vu1Pkt_CallProg0", scope: !73, file: !73, line: 84, type: !157, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !159, keyInstructions: true)
!157 = !DISubroutineType(types: !158)
!158 = !{!76, !34}
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "chain", arg: 1, scope: !156, file: !73, line: 84, type: !34)
!161 = !DILocalVariable(name: "p", scope: !156, file: !73, line: 85, type: !81)
!162 = !DILocation(line: 0, scope: !156)
!163 = !DILocation(line: 85, column: 30, scope: !156, atomGroup: 1, atomRank: 3)
!164 = !DILocation(line: 85, column: 30, scope: !156, atomGroup: 1, atomRank: 2)
!165 = !DILocation(line: 87, column: 10, scope: !156, atomGroup: 2, atomRank: 1)
!166 = !DILocation(line: 88, column: 5, scope: !156)
!167 = !DILocation(line: 88, column: 10, scope: !156, atomGroup: 3, atomRank: 1)
!168 = !DILocation(line: 89, column: 5, scope: !156)
!169 = !DILocation(line: 89, column: 10, scope: !156, atomGroup: 4, atomRank: 1)
!170 = !DILocation(line: 90, column: 5, scope: !156)
!171 = !DILocation(line: 90, column: 10, scope: !156, atomGroup: 5, atomRank: 1)
!172 = !DILocation(line: 91, column: 5, scope: !156)
!173 = !DILocation(line: 91, column: 13, scope: !156, atomGroup: 6, atomRank: 1)
!174 = !DILocation(line: 92, column: 5, scope: !156)
!175 = !DILocation(line: 92, column: 13, scope: !156, atomGroup: 7, atomRank: 1)
!176 = !DILocation(line: 93, column: 5, scope: !156)
!177 = !DILocation(line: 93, column: 13, scope: !156, atomGroup: 8, atomRank: 1)
!178 = !DILocation(line: 94, column: 5, scope: !156)
!179 = !DILocation(line: 94, column: 13, scope: !156, atomGroup: 9, atomRank: 1)
!180 = !DILocation(line: 95, column: 5, scope: !156, atomGroup: 11, atomRank: 1)
!181 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg0", scope: !73, file: !73, line: 99, type: !123, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !182, keyInstructions: true)
!182 = !{!183}
!183 = !DILocalVariable(name: "p", scope: !181, file: !73, line: 100, type: !81)
!184 = !DILocation(line: 102, column: 5, scope: !181)
!185 = !DILocation(line: 103, column: 9, scope: !181, atomGroup: 1, atomRank: 3)
!186 = !DILocation(line: 103, column: 9, scope: !181, atomGroup: 1, atomRank: 2)
!187 = !DILocation(line: 0, scope: !181)
!188 = !DILocation(line: 104, column: 10, scope: !181, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 105, column: 5, scope: !181)
!190 = !DILocation(line: 105, column: 10, scope: !181, atomGroup: 3, atomRank: 1)
!191 = !DILocation(line: 106, column: 5, scope: !181)
!192 = !DILocation(line: 106, column: 10, scope: !181, atomGroup: 4, atomRank: 1)
!193 = !DILocation(line: 107, column: 5, scope: !181)
!194 = !DILocation(line: 107, column: 10, scope: !181, atomGroup: 5, atomRank: 1)
!195 = !DILocation(line: 108, column: 5, scope: !181)
!196 = !DILocation(line: 108, column: 13, scope: !181, atomGroup: 6, atomRank: 1)
!197 = !DILocation(line: 109, column: 5, scope: !181)
!198 = !DILocation(line: 109, column: 13, scope: !181, atomGroup: 7, atomRank: 1)
!199 = !DILocation(line: 110, column: 5, scope: !181)
!200 = !DILocation(line: 110, column: 13, scope: !181, atomGroup: 8, atomRank: 1)
!201 = !DILocation(line: 111, column: 5, scope: !181)
!202 = !DILocation(line: 111, column: 13, scope: !181, atomGroup: 9, atomRank: 1)
!203 = !DILocation(line: 112, column: 5, scope: !181, atomGroup: 11, atomRank: 1)
!204 = distinct !DISubprogram(name: "Vu1Pkt_CallProg1", scope: !73, file: !73, line: 116, type: !157, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !205, keyInstructions: true)
!205 = !{!206, !207}
!206 = !DILocalVariable(name: "obj", arg: 1, scope: !204, file: !73, line: 116, type: !34)
!207 = !DILocalVariable(name: "p", scope: !204, file: !73, line: 117, type: !81)
!208 = !DILocation(line: 0, scope: !204)
!209 = !DILocation(line: 117, column: 30, scope: !204, atomGroup: 1, atomRank: 3)
!210 = !DILocation(line: 117, column: 30, scope: !204, atomGroup: 1, atomRank: 2)
!211 = !DILocation(line: 119, column: 10, scope: !204, atomGroup: 2, atomRank: 1)
!212 = !DILocation(line: 120, column: 17, scope: !204)
!213 = !DILocation(line: 120, column: 5, scope: !204)
!214 = !DILocation(line: 120, column: 10, scope: !204, atomGroup: 3, atomRank: 1)
!215 = !DILocation(line: 121, column: 5, scope: !204)
!216 = !DILocation(line: 121, column: 10, scope: !204, atomGroup: 4, atomRank: 1)
!217 = !DILocation(line: 122, column: 5, scope: !204)
!218 = !DILocation(line: 122, column: 10, scope: !204, atomGroup: 5, atomRank: 1)
!219 = !DILocation(line: 123, column: 5, scope: !204)
!220 = !DILocation(line: 123, column: 13, scope: !204, atomGroup: 6, atomRank: 1)
!221 = !DILocation(line: 124, column: 5, scope: !204)
!222 = !DILocation(line: 124, column: 13, scope: !204, atomGroup: 7, atomRank: 1)
!223 = !DILocation(line: 125, column: 5, scope: !204)
!224 = !DILocation(line: 125, column: 13, scope: !204, atomGroup: 8, atomRank: 1)
!225 = !DILocation(line: 126, column: 5, scope: !204)
!226 = !DILocation(line: 126, column: 13, scope: !204, atomGroup: 9, atomRank: 1)
!227 = !DILocation(line: 127, column: 5, scope: !204, atomGroup: 11, atomRank: 1)
!228 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg1", scope: !73, file: !73, line: 131, type: !123, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !229, keyInstructions: true)
!229 = !{!230}
!230 = !DILocalVariable(name: "p", scope: !228, file: !73, line: 132, type: !81)
!231 = !DILocation(line: 134, column: 5, scope: !228)
!232 = !DILocation(line: 135, column: 9, scope: !228, atomGroup: 1, atomRank: 3)
!233 = !DILocation(line: 135, column: 9, scope: !228, atomGroup: 1, atomRank: 2)
!234 = !DILocation(line: 0, scope: !228)
!235 = !DILocation(line: 136, column: 10, scope: !228, atomGroup: 2, atomRank: 1)
!236 = !DILocation(line: 137, column: 5, scope: !228)
!237 = !DILocation(line: 137, column: 10, scope: !228, atomGroup: 3, atomRank: 1)
!238 = !DILocation(line: 138, column: 5, scope: !228)
!239 = !DILocation(line: 138, column: 10, scope: !228, atomGroup: 4, atomRank: 1)
!240 = !DILocation(line: 139, column: 5, scope: !228)
!241 = !DILocation(line: 139, column: 10, scope: !228, atomGroup: 5, atomRank: 1)
!242 = !DILocation(line: 140, column: 5, scope: !228)
!243 = !DILocation(line: 140, column: 13, scope: !228, atomGroup: 6, atomRank: 1)
!244 = !DILocation(line: 141, column: 5, scope: !228)
!245 = !DILocation(line: 141, column: 13, scope: !228, atomGroup: 7, atomRank: 1)
!246 = !DILocation(line: 142, column: 5, scope: !228)
!247 = !DILocation(line: 142, column: 13, scope: !228, atomGroup: 8, atomRank: 1)
!248 = !DILocation(line: 143, column: 5, scope: !228)
!249 = !DILocation(line: 143, column: 13, scope: !228, atomGroup: 9, atomRank: 1)
!250 = !DILocation(line: 144, column: 5, scope: !228, atomGroup: 11, atomRank: 1)
!251 = distinct !DISubprogram(name: "Vu1Pkt_CallProg2", scope: !73, file: !73, line: 148, type: !157, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !252, keyInstructions: true)
!252 = !{!253, !254}
!253 = !DILocalVariable(name: "obj", arg: 1, scope: !251, file: !73, line: 148, type: !34)
!254 = !DILocalVariable(name: "p", scope: !251, file: !73, line: 149, type: !81)
!255 = !DILocation(line: 0, scope: !251)
!256 = !DILocation(line: 149, column: 30, scope: !251, atomGroup: 1, atomRank: 3)
!257 = !DILocation(line: 149, column: 30, scope: !251, atomGroup: 1, atomRank: 2)
!258 = !DILocation(line: 151, column: 10, scope: !251, atomGroup: 2, atomRank: 1)
!259 = !DILocation(line: 152, column: 17, scope: !251)
!260 = !DILocation(line: 152, column: 5, scope: !251)
!261 = !DILocation(line: 152, column: 10, scope: !251, atomGroup: 3, atomRank: 1)
!262 = !DILocation(line: 153, column: 5, scope: !251)
!263 = !DILocation(line: 153, column: 10, scope: !251, atomGroup: 4, atomRank: 1)
!264 = !DILocation(line: 154, column: 5, scope: !251)
!265 = !DILocation(line: 154, column: 10, scope: !251, atomGroup: 5, atomRank: 1)
!266 = !DILocation(line: 155, column: 5, scope: !251)
!267 = !DILocation(line: 155, column: 13, scope: !251, atomGroup: 6, atomRank: 1)
!268 = !DILocation(line: 156, column: 5, scope: !251)
!269 = !DILocation(line: 156, column: 13, scope: !251, atomGroup: 7, atomRank: 1)
!270 = !DILocation(line: 157, column: 5, scope: !251)
!271 = !DILocation(line: 157, column: 13, scope: !251, atomGroup: 8, atomRank: 1)
!272 = !DILocation(line: 158, column: 5, scope: !251)
!273 = !DILocation(line: 158, column: 13, scope: !251, atomGroup: 9, atomRank: 1)
!274 = !DILocation(line: 159, column: 5, scope: !251, atomGroup: 11, atomRank: 1)
!275 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg2", scope: !73, file: !73, line: 163, type: !276, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !278, keyInstructions: true)
!276 = !DISubroutineType(types: !277)
!277 = !{!76, !13}
!278 = !{!279, !280}
!279 = !DILocalVariable(name: "alt", arg: 1, scope: !275, file: !73, line: 163, type: !13)
!280 = !DILocalVariable(name: "p", scope: !275, file: !73, line: 164, type: !81)
!281 = !DILocation(line: 0, scope: !275)
!282 = !DILocation(line: 166, column: 9, scope: !283, atomGroup: 1, atomRank: 2)
!283 = distinct !DILexicalBlock(scope: !275, file: !73, line: 166, column: 9)
!284 = !DILocation(line: 166, column: 9, scope: !283, atomGroup: 1, atomRank: 1)
!285 = !DILocation(line: 167, column: 9, scope: !286)
!286 = distinct !DILexicalBlock(scope: !283, file: !73, line: 166, column: 14)
!287 = !DILocation(line: 168, column: 5, scope: !286)
!288 = !DILocation(line: 169, column: 9, scope: !289)
!289 = distinct !DILexicalBlock(scope: !283, file: !73, line: 168, column: 12)
!290 = !DILocation(line: 171, column: 9, scope: !275, atomGroup: 2, atomRank: 3)
!291 = !DILocation(line: 171, column: 9, scope: !275, atomGroup: 2, atomRank: 2)
!292 = !DILocation(line: 172, column: 10, scope: !275, atomGroup: 3, atomRank: 1)
!293 = !DILocation(line: 173, column: 5, scope: !275)
!294 = !DILocation(line: 173, column: 10, scope: !275, atomGroup: 4, atomRank: 1)
!295 = !DILocation(line: 174, column: 5, scope: !275)
!296 = !DILocation(line: 174, column: 10, scope: !275, atomGroup: 5, atomRank: 1)
!297 = !DILocation(line: 175, column: 5, scope: !275)
!298 = !DILocation(line: 175, column: 10, scope: !275, atomGroup: 6, atomRank: 1)
!299 = !DILocation(line: 176, column: 5, scope: !275)
!300 = !DILocation(line: 176, column: 13, scope: !275, atomGroup: 7, atomRank: 1)
!301 = !DILocation(line: 177, column: 5, scope: !275)
!302 = !DILocation(line: 177, column: 13, scope: !275, atomGroup: 8, atomRank: 1)
!303 = !DILocation(line: 178, column: 5, scope: !275)
!304 = !DILocation(line: 178, column: 13, scope: !275, atomGroup: 9, atomRank: 1)
!305 = !DILocation(line: 179, column: 5, scope: !275)
!306 = !DILocation(line: 179, column: 13, scope: !275, atomGroup: 10, atomRank: 1)
!307 = !DILocation(line: 180, column: 5, scope: !275, atomGroup: 12, atomRank: 1)
!308 = distinct !DISubprogram(name: "Vu1Pkt_CallProg4", scope: !73, file: !73, line: 184, type: !309, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !311, keyInstructions: true)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !34}
!311 = !{!312, !313}
!312 = !DILocalVariable(name: "chain", arg: 1, scope: !308, file: !73, line: 184, type: !34)
!313 = !DILocalVariable(name: "p", scope: !308, file: !73, line: 185, type: !81)
!314 = !DILocation(line: 0, scope: !308)
!315 = !DILocation(line: 185, column: 30, scope: !308, atomGroup: 1, atomRank: 3)
!316 = !DILocation(line: 185, column: 30, scope: !308, atomGroup: 1, atomRank: 2)
!317 = !DILocation(line: 187, column: 10, scope: !308, atomGroup: 2, atomRank: 1)
!318 = !DILocation(line: 188, column: 5, scope: !308)
!319 = !DILocation(line: 188, column: 10, scope: !308, atomGroup: 3, atomRank: 1)
!320 = !DILocation(line: 189, column: 5, scope: !308)
!321 = !DILocation(line: 189, column: 10, scope: !308, atomGroup: 4, atomRank: 1)
!322 = !DILocation(line: 190, column: 5, scope: !308)
!323 = !DILocation(line: 190, column: 10, scope: !308, atomGroup: 5, atomRank: 1)
!324 = !DILocation(line: 191, column: 5, scope: !308)
!325 = !DILocation(line: 191, column: 10, scope: !308, atomGroup: 6, atomRank: 1)
!326 = !DILocation(line: 192, column: 5, scope: !308)
!327 = !DILocation(line: 192, column: 10, scope: !308, atomGroup: 7, atomRank: 1)
!328 = !DILocation(line: 193, column: 5, scope: !308)
!329 = !DILocation(line: 193, column: 10, scope: !308, atomGroup: 8, atomRank: 1)
!330 = !DILocation(line: 194, column: 5, scope: !308)
!331 = !DILocation(line: 194, column: 10, scope: !308, atomGroup: 9, atomRank: 1)
!332 = !DILocation(line: 195, column: 1, scope: !308, atomGroup: 10, atomRank: 1)
!333 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg4", scope: !73, file: !73, line: 227, type: !118, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !334, keyInstructions: true)
!334 = !{!335}
!335 = !DILocalVariable(name: "mtx", arg: 1, scope: !333, file: !73, line: 227, type: !116)
!336 = !DILocation(line: 0, scope: !333)
!337 = !DILocalVariable(name: "mtx", arg: 1, scope: !338, file: !73, line: 199, type: !116)
!338 = distinct !DISubprogram(name: "vu1_prog4_setup", scope: !73, file: !73, line: 199, type: !339, scopeLine: 199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !341, keyInstructions: true)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !116, !116}
!341 = !{!337, !342, !343}
!342 = !DILocalVariable(name: "prop", arg: 2, scope: !338, file: !73, line: 199, type: !116)
!343 = !DILocalVariable(name: "p", scope: !338, file: !73, line: 203, type: !81)
!344 = !DILocation(line: 0, scope: !338, inlinedAt: !345)
!345 = distinct !DILocation(line: 228, column: 5, scope: !333)
!346 = !DILocation(line: 205, column: 5, scope: !338, inlinedAt: !345)
!347 = !DILocation(line: 206, column: 9, scope: !338, inlinedAt: !345, atomGroup: 1, atomRank: 3)
!348 = !DILocation(line: 206, column: 9, scope: !338, inlinedAt: !345, atomGroup: 1, atomRank: 2)
!349 = !DILocation(line: 207, column: 16, scope: !338, inlinedAt: !345)
!350 = !DILocation(line: 207, column: 14, scope: !338, inlinedAt: !345)
!351 = !DILocation(line: 207, column: 5, scope: !338, inlinedAt: !345)
!352 = !DILocation(line: 208, column: 26, scope: !338, inlinedAt: !345)
!353 = !DILocation(line: 208, column: 24, scope: !338, inlinedAt: !345)
!354 = !DILocation(line: 208, column: 5, scope: !338, inlinedAt: !345)
!355 = !DILocation(line: 209, column: 24, scope: !338, inlinedAt: !345)
!356 = !DILocation(line: 209, column: 22, scope: !338, inlinedAt: !345)
!357 = !DILocation(line: 209, column: 5, scope: !338, inlinedAt: !345)
!358 = !DILocation(line: 216, column: 10, scope: !338, inlinedAt: !345, atomGroup: 3, atomRank: 1)
!359 = !DILocation(line: 217, column: 5, scope: !338, inlinedAt: !345)
!360 = !DILocation(line: 217, column: 10, scope: !338, inlinedAt: !345, atomGroup: 4, atomRank: 1)
!361 = !DILocation(line: 218, column: 5, scope: !338, inlinedAt: !345)
!362 = !DILocation(line: 218, column: 10, scope: !338, inlinedAt: !345, atomGroup: 5, atomRank: 1)
!363 = !DILocation(line: 219, column: 5, scope: !338, inlinedAt: !345)
!364 = !DILocation(line: 219, column: 10, scope: !338, inlinedAt: !345, atomGroup: 6, atomRank: 1)
!365 = !DILocation(line: 220, column: 5, scope: !338, inlinedAt: !345)
!366 = !DILocation(line: 220, column: 13, scope: !338, inlinedAt: !345, atomGroup: 7, atomRank: 1)
!367 = !DILocation(line: 221, column: 5, scope: !338, inlinedAt: !345)
!368 = !DILocation(line: 221, column: 13, scope: !338, inlinedAt: !345, atomGroup: 8, atomRank: 1)
!369 = !DILocation(line: 222, column: 5, scope: !338, inlinedAt: !345)
!370 = !DILocation(line: 222, column: 13, scope: !338, inlinedAt: !345, atomGroup: 9, atomRank: 1)
!371 = !DILocation(line: 223, column: 5, scope: !338, inlinedAt: !345)
!372 = !DILocation(line: 223, column: 13, scope: !338, inlinedAt: !345, atomGroup: 10, atomRank: 1)
!373 = !DILocation(line: 229, column: 1, scope: !333, atomGroup: 1, atomRank: 1)
!374 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg4Prop", scope: !73, file: !73, line: 231, type: !339, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !375, keyInstructions: true)
!375 = !{!376, !377}
!376 = !DILocalVariable(name: "mtx", arg: 1, scope: !374, file: !73, line: 231, type: !116)
!377 = !DILocalVariable(name: "prop", arg: 2, scope: !374, file: !73, line: 231, type: !116)
!378 = !DILocation(line: 0, scope: !374)
!379 = !DILocation(line: 0, scope: !338, inlinedAt: !380)
!380 = distinct !DILocation(line: 232, column: 5, scope: !374)
!381 = !DILocation(line: 205, column: 5, scope: !338, inlinedAt: !380)
!382 = !DILocation(line: 206, column: 9, scope: !338, inlinedAt: !380, atomGroup: 1, atomRank: 3)
!383 = !DILocation(line: 206, column: 9, scope: !338, inlinedAt: !380, atomGroup: 1, atomRank: 2)
!384 = !DILocation(line: 207, column: 16, scope: !338, inlinedAt: !380)
!385 = !DILocation(line: 207, column: 14, scope: !338, inlinedAt: !380)
!386 = !DILocation(line: 207, column: 5, scope: !338, inlinedAt: !380)
!387 = !DILocation(line: 208, column: 26, scope: !338, inlinedAt: !380)
!388 = !DILocation(line: 208, column: 24, scope: !338, inlinedAt: !380)
!389 = !DILocation(line: 208, column: 5, scope: !338, inlinedAt: !380)
!390 = !DILocation(line: 209, column: 24, scope: !338, inlinedAt: !380)
!391 = !DILocation(line: 209, column: 22, scope: !338, inlinedAt: !380)
!392 = !DILocation(line: 209, column: 5, scope: !338, inlinedAt: !380)
!393 = !DILocation(line: 211, column: 14, scope: !394, inlinedAt: !380, atomGroup: 2, atomRank: 2)
!394 = distinct !DILexicalBlock(scope: !338, file: !73, line: 211, column: 9)
!395 = !DILocation(line: 211, column: 14, scope: !394, inlinedAt: !380, atomGroup: 2, atomRank: 1)
!396 = !DILocation(line: 212, column: 9, scope: !397, inlinedAt: !380)
!397 = distinct !DILexicalBlock(scope: !394, file: !73, line: 211, column: 20)
!398 = !DILocation(line: 213, column: 9, scope: !397, inlinedAt: !380)
!399 = !DILocation(line: 214, column: 5, scope: !397, inlinedAt: !380)
!400 = !DILocation(line: 216, column: 10, scope: !338, inlinedAt: !380, atomGroup: 3, atomRank: 1)
!401 = !DILocation(line: 217, column: 5, scope: !338, inlinedAt: !380)
!402 = !DILocation(line: 217, column: 10, scope: !338, inlinedAt: !380, atomGroup: 4, atomRank: 1)
!403 = !DILocation(line: 218, column: 5, scope: !338, inlinedAt: !380)
!404 = !DILocation(line: 218, column: 10, scope: !338, inlinedAt: !380, atomGroup: 5, atomRank: 1)
!405 = !DILocation(line: 219, column: 5, scope: !338, inlinedAt: !380)
!406 = !DILocation(line: 219, column: 10, scope: !338, inlinedAt: !380, atomGroup: 6, atomRank: 1)
!407 = !DILocation(line: 220, column: 5, scope: !338, inlinedAt: !380)
!408 = !DILocation(line: 220, column: 13, scope: !338, inlinedAt: !380, atomGroup: 7, atomRank: 1)
!409 = !DILocation(line: 221, column: 5, scope: !338, inlinedAt: !380)
!410 = !DILocation(line: 221, column: 13, scope: !338, inlinedAt: !380, atomGroup: 8, atomRank: 1)
!411 = !DILocation(line: 222, column: 5, scope: !338, inlinedAt: !380)
!412 = !DILocation(line: 222, column: 13, scope: !338, inlinedAt: !380, atomGroup: 9, atomRank: 1)
!413 = !DILocation(line: 223, column: 5, scope: !338, inlinedAt: !380)
!414 = !DILocation(line: 223, column: 13, scope: !338, inlinedAt: !380, atomGroup: 10, atomRank: 1)
!415 = !DILocation(line: 233, column: 1, scope: !374, atomGroup: 1, atomRank: 1)
!416 = distinct !DISubprogram(name: "Vu1Pkt_CallProg5", scope: !73, file: !73, line: 237, type: !417, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !419, keyInstructions: true)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !34, !116}
!419 = !{!420, !421, !422}
!420 = !DILocalVariable(name: "chain", arg: 1, scope: !416, file: !73, line: 237, type: !34)
!421 = !DILocalVariable(name: "mtx", arg: 2, scope: !416, file: !73, line: 237, type: !116)
!422 = !DILocalVariable(name: "p", scope: !416, file: !73, line: 238, type: !81)
!423 = !DILocation(line: 0, scope: !416)
!424 = !DILocation(line: 238, column: 30, scope: !416, atomGroup: 1, atomRank: 3)
!425 = !DILocation(line: 238, column: 30, scope: !416, atomGroup: 1, atomRank: 2)
!426 = !DILocation(line: 240, column: 16, scope: !416)
!427 = !DILocation(line: 240, column: 14, scope: !416)
!428 = !DILocation(line: 240, column: 5, scope: !416)
!429 = !DILocation(line: 241, column: 10, scope: !416, atomGroup: 2, atomRank: 1)
!430 = !DILocation(line: 242, column: 5, scope: !416)
!431 = !DILocation(line: 242, column: 10, scope: !416, atomGroup: 3, atomRank: 1)
!432 = !DILocation(line: 243, column: 5, scope: !416)
!433 = !DILocation(line: 243, column: 10, scope: !416, atomGroup: 4, atomRank: 1)
!434 = !DILocation(line: 244, column: 5, scope: !416)
!435 = !DILocation(line: 244, column: 10, scope: !416, atomGroup: 5, atomRank: 1)
!436 = !DILocation(line: 245, column: 5, scope: !416)
!437 = !DILocation(line: 245, column: 13, scope: !416, atomGroup: 6, atomRank: 1)
!438 = !DILocation(line: 246, column: 5, scope: !416)
!439 = !DILocation(line: 246, column: 13, scope: !416, atomGroup: 7, atomRank: 1)
!440 = !DILocation(line: 247, column: 5, scope: !416)
!441 = !DILocation(line: 247, column: 13, scope: !416, atomGroup: 8, atomRank: 1)
!442 = !DILocation(line: 248, column: 5, scope: !416)
!443 = !DILocation(line: 248, column: 13, scope: !416, atomGroup: 9, atomRank: 1)
!444 = !DILocation(line: 249, column: 1, scope: !416, atomGroup: 10, atomRank: 1)
!445 = !DISubprogram(name: "Mtx_Copy", scope: !73, file: !73, line: 34, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!446 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg5", scope: !73, file: !73, line: 252, type: !118, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !447, keyInstructions: true)
!447 = !{!448, !449}
!448 = !DILocalVariable(name: "mtx", arg: 1, scope: !446, file: !73, line: 252, type: !116)
!449 = !DILocalVariable(name: "p", scope: !446, file: !73, line: 253, type: !81)
!450 = !DILocation(line: 0, scope: !446)
!451 = !DILocation(line: 255, column: 5, scope: !446)
!452 = !DILocation(line: 256, column: 9, scope: !446, atomGroup: 1, atomRank: 3)
!453 = !DILocation(line: 256, column: 9, scope: !446, atomGroup: 1, atomRank: 2)
!454 = !DILocation(line: 257, column: 25, scope: !446)
!455 = !DILocation(line: 257, column: 23, scope: !446)
!456 = !DILocation(line: 257, column: 5, scope: !446)
!457 = !DILocation(line: 258, column: 16, scope: !446)
!458 = !DILocation(line: 258, column: 14, scope: !446)
!459 = !DILocation(line: 258, column: 5, scope: !446)
!460 = !DILocation(line: 259, column: 26, scope: !446)
!461 = !DILocation(line: 259, column: 24, scope: !446)
!462 = !DILocation(line: 259, column: 5, scope: !446)
!463 = !DILocation(line: 260, column: 24, scope: !446)
!464 = !DILocation(line: 260, column: 22, scope: !446)
!465 = !DILocation(line: 260, column: 5, scope: !446)
!466 = !DILocation(line: 261, column: 10, scope: !446, atomGroup: 2, atomRank: 1)
!467 = !DILocation(line: 262, column: 5, scope: !446)
!468 = !DILocation(line: 262, column: 10, scope: !446, atomGroup: 3, atomRank: 1)
!469 = !DILocation(line: 263, column: 5, scope: !446)
!470 = !DILocation(line: 263, column: 10, scope: !446, atomGroup: 4, atomRank: 1)
!471 = !DILocation(line: 264, column: 5, scope: !446)
!472 = !DILocation(line: 264, column: 10, scope: !446, atomGroup: 5, atomRank: 1)
!473 = !DILocation(line: 265, column: 5, scope: !446)
!474 = !DILocation(line: 265, column: 13, scope: !446, atomGroup: 6, atomRank: 1)
!475 = !DILocation(line: 266, column: 5, scope: !446)
!476 = !DILocation(line: 266, column: 13, scope: !446, atomGroup: 7, atomRank: 1)
!477 = !DILocation(line: 267, column: 5, scope: !446)
!478 = !DILocation(line: 267, column: 13, scope: !446, atomGroup: 8, atomRank: 1)
!479 = !DILocation(line: 268, column: 5, scope: !446)
!480 = !DILocation(line: 268, column: 13, scope: !446, atomGroup: 9, atomRank: 1)
!481 = !DILocation(line: 269, column: 1, scope: !446, atomGroup: 10, atomRank: 1)
!482 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !73, file: !73, line: 32, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = distinct !DISubprogram(name: "Vu1Node_OrFlags", scope: !73, file: !73, line: 272, type: !484, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !487, keyInstructions: true)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !486, !34, !34}
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!487 = !{!488, !489, !490, !491}
!488 = !DILocalVariable(name: "node", arg: 1, scope: !483, file: !73, line: 272, type: !486)
!489 = !DILocalVariable(name: "bits0", arg: 2, scope: !483, file: !73, line: 272, type: !34)
!490 = !DILocalVariable(name: "bits1", arg: 3, scope: !483, file: !73, line: 272, type: !34)
!491 = !DILocalVariable(name: "p", scope: !483, file: !73, line: 273, type: !81)
!492 = !DILocation(line: 0, scope: !483)
!493 = !DILocation(line: 275, column: 5, scope: !483)
!494 = !DILocation(line: 276, column: 19, scope: !495)
!495 = distinct !DILexicalBlock(scope: !496, file: !73, line: 276, column: 13)
!496 = distinct !DILexicalBlock(scope: !483, file: !73, line: 275, column: 15)
!497 = !DILocation(line: 276, column: 13, scope: !495, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 276, column: 13, scope: !495, atomGroup: 1, atomRank: 1)
!499 = !DILocation(line: 277, column: 28, scope: !500)
!500 = distinct !DILexicalBlock(scope: !495, file: !73, line: 276, column: 28)
!501 = !DILocation(line: 277, column: 22, scope: !500, atomGroup: 2, atomRank: 2)
!502 = !DILocation(line: 277, column: 18, scope: !500)
!503 = !DILocation(line: 277, scope: !500, atomGroup: 2, atomRank: 1)
!504 = !DILocation(line: 277, column: 33, scope: !505)
!505 = distinct !DILexicalBlock(scope: !500, file: !73, line: 277, column: 13)
!506 = !DILocation(line: 277, column: 13, scope: !500, atomGroup: 4, atomRank: 1)
!507 = !DILocation(line: 279, column: 21, scope: !508)
!508 = distinct !DILexicalBlock(scope: !509, file: !73, line: 278, column: 39)
!509 = distinct !DILexicalBlock(scope: !510, file: !73, line: 278, column: 21)
!510 = distinct !DILexicalBlock(scope: !505, file: !73, line: 277, column: 56)
!511 = !DILocation(line: 279, column: 26, scope: !508)
!512 = !DILocation(line: 279, column: 26, scope: !508, atomGroup: 6, atomRank: 2)
!513 = !DILocation(line: 279, column: 26, scope: !508, atomGroup: 6, atomRank: 1)
!514 = !DILocation(line: 280, column: 21, scope: !508)
!515 = !DILocation(line: 280, column: 26, scope: !508)
!516 = !DILocation(line: 280, column: 26, scope: !508, atomGroup: 7, atomRank: 2)
!517 = !DILocation(line: 280, column: 26, scope: !508, atomGroup: 7, atomRank: 1)
!518 = !DILocation(line: 281, column: 17, scope: !508)
!519 = !DILocation(line: 277, column: 52, scope: !505, atomGroup: 8, atomRank: 2)
!520 = !DILocation(line: 277, column: 13, scope: !505)
!521 = distinct !{!521, !522, !523}
!522 = !DILocation(line: 277, column: 13, scope: !500)
!523 = !DILocation(line: 282, column: 13, scope: !500)
!524 = !DILocation(line: 284, column: 19, scope: !525)
!525 = distinct !DILexicalBlock(scope: !496, file: !73, line: 284, column: 13)
!526 = !DILocation(line: 284, column: 13, scope: !525, atomGroup: 10, atomRank: 2)
!527 = !DILocation(line: 284, column: 13, scope: !525, atomGroup: 10, atomRank: 1)
!528 = !DILocation(line: 287, column: 44, scope: !496)
!529 = !DILocation(line: 287, column: 79, scope: !496)
!530 = !DILocation(line: 287, column: 71, scope: !496, atomGroup: 12, atomRank: 3)
!531 = !DILocation(line: 287, column: 16, scope: !496, atomGroup: 12, atomRank: 2)
!532 = distinct !{!532, !493, !533}
!533 = !DILocation(line: 288, column: 5, scope: !483)
!534 = !DILocation(line: 289, column: 1, scope: !483, atomGroup: 13, atomRank: 1)
!535 = distinct !DISubprogram(name: "Vu1Node_Animate", scope: !73, file: !73, line: 296, type: !536, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !539, keyInstructions: true)
!536 = !DISubroutineType(types: !537)
!537 = !{null, !486, !538, !116, !4}
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!539 = !{!540, !541, !542, !543, !544, !546, !547, !548}
!540 = !DILocalVariable(name: "node", arg: 1, scope: !535, file: !73, line: 296, type: !486)
!541 = !DILocalVariable(name: "track", arg: 2, scope: !535, file: !73, line: 296, type: !538)
!542 = !DILocalVariable(name: "mtx", arg: 3, scope: !535, file: !73, line: 296, type: !116)
!543 = !DILocalVariable(name: "frame", arg: 4, scope: !535, file: !73, line: 296, type: !4)
!544 = !DILocalVariable(name: "next", scope: !535, file: !73, line: 297, type: !545)
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!546 = !DILocalVariable(name: "i", scope: !535, file: !73, line: 298, type: !13)
!547 = !DILocalVariable(name: "count", scope: !535, file: !73, line: 299, type: !13)
!548 = !DILocalVariable(name: "t", scope: !535, file: !73, line: 300, type: !4)
!549 = !DILocation(line: 0, scope: !535)
!550 = !DILocation(line: 302, column: 5, scope: !535)
!551 = !DILocation(line: 303, column: 5, scope: !535)
!552 = !DILocation(line: 304, column: 5, scope: !535)
!553 = !DILocation(line: 305, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !535, file: !73, line: 304, column: 15)
!555 = !DILocation(line: 306, column: 19, scope: !556, atomGroup: 1, atomRank: 2)
!556 = distinct !DILexicalBlock(scope: !554, file: !73, line: 306, column: 13)
!557 = !DILocation(line: 306, column: 19, scope: !556, atomGroup: 1, atomRank: 1)
!558 = !DILocation(line: 307, column: 28, scope: !559)
!559 = distinct !DILexicalBlock(scope: !556, file: !73, line: 306, column: 25)
!560 = !DILocation(line: 307, column: 28, scope: !559, atomGroup: 2, atomRank: 3)
!561 = !DILocation(line: 307, column: 21, scope: !559, atomGroup: 2, atomRank: 2)
!562 = !DILocation(line: 309, column: 27, scope: !563, atomGroup: 33, atomRank: 1)
!563 = distinct !DILexicalBlock(scope: !559, file: !73, line: 309, column: 13)
!564 = !DILocation(line: 309, column: 13, scope: !559, atomGroup: 34, atomRank: 1)
!565 = !DILocation(line: 308, column: 27, scope: !559)
!566 = !DILocation(line: 308, column: 20, scope: !559, atomGroup: 3, atomRank: 2)
!567 = !DILocation(line: 309, column: 13, scope: !559)
!568 = !DILocation(line: 309, column: 37, scope: !563, atomGroup: 22, atomRank: 2)
!569 = !DILocation(line: 309, column: 27, scope: !563, atomGroup: 5, atomRank: 1)
!570 = !DILocation(line: 309, column: 13, scope: !559, atomGroup: 6, atomRank: 1)
!571 = distinct !{!571, !567, !572}
!572 = !DILocation(line: 331, column: 13, scope: !559)
!573 = !DILocation(line: 310, column: 21, scope: !574, atomGroup: 7, atomRank: 2)
!574 = distinct !DILexicalBlock(scope: !563, file: !73, line: 309, column: 41)
!575 = !DILocation(line: 311, column: 38, scope: !576)
!576 = distinct !DILexicalBlock(scope: !574, file: !73, line: 311, column: 21)
!577 = !DILocation(line: 311, column: 21, scope: !576)
!578 = !DILocation(line: 311, column: 44, scope: !576, atomGroup: 8, atomRank: 2)
!579 = !DILocation(line: 311, column: 44, scope: !576, atomGroup: 8, atomRank: 1)
!580 = !DILocation(line: 312, column: 36, scope: !581)
!581 = distinct !DILexicalBlock(scope: !576, file: !73, line: 311, column: 54)
!582 = !DILocation(line: 312, column: 41, scope: !581)
!583 = !DILocation(line: 312, column: 61, scope: !581)
!584 = !DILocation(line: 312, column: 81, scope: !581)
!585 = !DILocation(line: 312, column: 21, scope: !581)
!586 = !DILocation(line: 313, column: 36, scope: !581)
!587 = !DILocation(line: 313, column: 53, scope: !581)
!588 = !DILocation(line: 313, column: 41, scope: !581)
!589 = !DILocation(line: 313, column: 61, scope: !581)
!590 = !DILocation(line: 313, column: 81, scope: !581)
!591 = !DILocation(line: 313, column: 101, scope: !581)
!592 = !DILocation(line: 313, column: 21, scope: !581)
!593 = !DILocation(line: 314, column: 21, scope: !581, atomGroup: 9, atomRank: 1)
!594 = !DILocation(line: 316, column: 44, scope: !595, atomGroup: 10, atomRank: 2)
!595 = distinct !DILexicalBlock(scope: !574, file: !73, line: 316, column: 21)
!596 = !DILocation(line: 0, scope: !574)
!597 = !DILocation(line: 316, column: 52, scope: !595, atomGroup: 10, atomRank: 1)
!598 = !DILocation(line: 317, column: 32, scope: !599)
!599 = distinct !DILexicalBlock(scope: !595, file: !73, line: 316, column: 81)
!600 = !DILocation(line: 317, column: 78, scope: !599)
!601 = !DILocation(line: 317, column: 60, scope: !599)
!602 = !DILocation(line: 317, column: 58, scope: !599, atomGroup: 12, atomRank: 2)
!603 = !DILocation(line: 318, column: 37, scope: !599)
!604 = !DILocation(line: 318, column: 52, scope: !599)
!605 = !DILocation(line: 318, column: 50, scope: !599)
!606 = !DILocation(line: 318, column: 72, scope: !599)
!607 = !DILocation(line: 318, column: 76, scope: !599, atomGroup: 13, atomRank: 2)
!608 = !DILocation(line: 318, column: 27, scope: !599)
!609 = !DILocation(line: 318, column: 34, scope: !599, atomGroup: 13, atomRank: 1)
!610 = !DILocation(line: 319, column: 37, scope: !599)
!611 = !DILocation(line: 319, column: 52, scope: !599)
!612 = !DILocation(line: 319, column: 50, scope: !599)
!613 = !DILocation(line: 319, column: 72, scope: !599)
!614 = !DILocation(line: 319, column: 76, scope: !599, atomGroup: 14, atomRank: 2)
!615 = !DILocation(line: 319, column: 21, scope: !599)
!616 = !DILocation(line: 319, column: 34, scope: !599, atomGroup: 14, atomRank: 1)
!617 = !DILocation(line: 320, column: 37, scope: !599)
!618 = !DILocation(line: 320, column: 52, scope: !599)
!619 = !DILocation(line: 320, column: 50, scope: !599)
!620 = !DILocation(line: 320, column: 72, scope: !599)
!621 = !DILocation(line: 320, column: 76, scope: !599, atomGroup: 15, atomRank: 2)
!622 = !DILocation(line: 320, column: 21, scope: !599)
!623 = !DILocation(line: 320, column: 34, scope: !599, atomGroup: 15, atomRank: 1)
!624 = !DILocation(line: 321, column: 43, scope: !599)
!625 = !DILocation(line: 321, column: 37, scope: !599)
!626 = !DILocation(line: 321, column: 64, scope: !599)
!627 = !DILocation(line: 321, column: 52, scope: !599)
!628 = !DILocation(line: 321, column: 50, scope: !599)
!629 = !DILocation(line: 321, column: 72, scope: !599)
!630 = !DILocation(line: 321, column: 76, scope: !599, atomGroup: 16, atomRank: 2)
!631 = !DILocation(line: 321, column: 27, scope: !599)
!632 = !DILocation(line: 321, column: 34, scope: !599, atomGroup: 16, atomRank: 1)
!633 = !DILocation(line: 322, column: 37, scope: !599)
!634 = !DILocation(line: 322, column: 52, scope: !599)
!635 = !DILocation(line: 322, column: 50, scope: !599)
!636 = !DILocation(line: 322, column: 72, scope: !599)
!637 = !DILocation(line: 322, column: 76, scope: !599, atomGroup: 17, atomRank: 2)
!638 = !DILocation(line: 322, column: 21, scope: !599)
!639 = !DILocation(line: 322, column: 34, scope: !599, atomGroup: 17, atomRank: 1)
!640 = !DILocation(line: 323, column: 37, scope: !599)
!641 = !DILocation(line: 323, column: 52, scope: !599)
!642 = !DILocation(line: 323, column: 50, scope: !599)
!643 = !DILocation(line: 323, column: 72, scope: !599)
!644 = !DILocation(line: 323, column: 76, scope: !599, atomGroup: 18, atomRank: 2)
!645 = !DILocation(line: 323, column: 21, scope: !599)
!646 = !DILocation(line: 323, column: 34, scope: !599, atomGroup: 18, atomRank: 1)
!647 = !DILocation(line: 324, column: 21, scope: !599, atomGroup: 19, atomRank: 1)
!648 = !DILocation(line: 326, column: 38, scope: !649, atomGroup: 20, atomRank: 2)
!649 = distinct !DILexicalBlock(scope: !574, file: !73, line: 326, column: 21)
!650 = !DILocation(line: 326, column: 38, scope: !649, atomGroup: 20, atomRank: 1)
!651 = !DILocation(line: 327, column: 36, scope: !652)
!652 = distinct !DILexicalBlock(scope: !649, file: !73, line: 326, column: 48)
!653 = !DILocation(line: 327, column: 41, scope: !652)
!654 = !DILocation(line: 327, column: 55, scope: !652)
!655 = !DILocation(line: 327, column: 69, scope: !652)
!656 = !DILocation(line: 327, column: 21, scope: !652)
!657 = !DILocation(line: 328, column: 36, scope: !652)
!658 = !DILocation(line: 328, column: 47, scope: !652)
!659 = !DILocation(line: 328, column: 41, scope: !652)
!660 = !DILocation(line: 328, column: 55, scope: !652)
!661 = !DILocation(line: 328, column: 69, scope: !652)
!662 = !DILocation(line: 328, column: 83, scope: !652)
!663 = !DILocation(line: 328, column: 21, scope: !652)
!664 = !DILocation(line: 329, column: 21, scope: !652, atomGroup: 21, atomRank: 1)
!665 = !DILocation(line: 333, column: 15, scope: !554)
!666 = !DILocation(line: 333, column: 9, scope: !554)
!667 = !DILocation(line: 333, column: 22, scope: !554, atomGroup: 24, atomRank: 1)
!668 = !DILocation(line: 334, column: 15, scope: !554)
!669 = !DILocation(line: 334, column: 9, scope: !554)
!670 = !DILocation(line: 334, column: 22, scope: !554, atomGroup: 25, atomRank: 1)
!671 = !DILocation(line: 335, column: 31, scope: !554)
!672 = !DILocation(line: 335, column: 9, scope: !554)
!673 = !DILocation(line: 336, column: 9, scope: !554)
!674 = !DILocation(line: 337, column: 9, scope: !554)
!675 = !DILocation(line: 338, column: 31, scope: !554)
!676 = !DILocation(line: 338, column: 9, scope: !554)
!677 = !DILocation(line: 339, column: 25, scope: !554)
!678 = !DILocation(line: 339, column: 38, scope: !554)
!679 = !DILocation(line: 339, column: 9, scope: !554)
!680 = !DILocation(line: 340, column: 25, scope: !554)
!681 = !DILocation(line: 340, column: 38, scope: !554)
!682 = !DILocation(line: 340, column: 9, scope: !554)
!683 = !DILocation(line: 341, column: 19, scope: !684)
!684 = distinct !DILexicalBlock(scope: !554, file: !73, line: 341, column: 13)
!685 = !DILocation(line: 341, column: 13, scope: !684, atomGroup: 26, atomRank: 2)
!686 = !DILocation(line: 341, column: 13, scope: !684, atomGroup: 26, atomRank: 1)
!687 = !DILocation(line: 342, column: 13, scope: !688)
!688 = distinct !DILexicalBlock(scope: !684, file: !73, line: 341, column: 29)
!689 = !DILocation(line: 343, column: 9, scope: !688)
!690 = !DILocation(line: 344, column: 19, scope: !691)
!691 = distinct !DILexicalBlock(scope: !554, file: !73, line: 344, column: 13)
!692 = !DILocation(line: 344, column: 13, scope: !691, atomGroup: 27, atomRank: 2)
!693 = !DILocation(line: 344, column: 13, scope: !691, atomGroup: 27, atomRank: 1)
!694 = !DILocation(line: 347, column: 44, scope: !554)
!695 = !DILocation(line: 347, column: 79, scope: !554)
!696 = !DILocation(line: 347, column: 71, scope: !554, atomGroup: 29, atomRank: 3)
!697 = !DILocation(line: 347, column: 16, scope: !554, atomGroup: 29, atomRank: 2)
!698 = !DILocation(line: 348, column: 19, scope: !699, atomGroup: 30, atomRank: 1)
!699 = distinct !DILexicalBlock(scope: !554, file: !73, line: 348, column: 13)
!700 = !DILocation(line: 349, column: 57, scope: !701)
!701 = distinct !DILexicalBlock(scope: !699, file: !73, line: 348, column: 25)
!702 = !DILocation(line: 349, column: 68, scope: !701)
!703 = !DILocation(line: 349, column: 50, scope: !701)
!704 = !DILocation(line: 349, column: 50, scope: !701, atomGroup: 31, atomRank: 4)
!705 = !DILocation(line: 350, column: 9, scope: !701)
!706 = !DILocation(line: 352, column: 1, scope: !535, atomGroup: 32, atomRank: 1)
!707 = !DISubprogram(name: "Vu0Cur_ResetStack", scope: !73, file: !73, line: 37, type: !708, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!708 = !DISubroutineType(types: !709)
!709 = !{null}
!710 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !73, file: !73, line: 38, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubprogram(name: "Vu0Cur_Push", scope: !73, file: !73, line: 35, type: !708, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!712 = !DISubprogram(name: "Vec4_Set", scope: !73, file: !73, line: 30, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubroutineType(types: !714)
!714 = !{null, !116, !4, !4, !4, !4}
!715 = !DISubprogram(name: "Vu0Cur_TranslateLocal", scope: !73, file: !73, line: 40, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubprogram(name: "Vu0Cur_RotateYXZ", scope: !73, file: !73, line: 41, type: !118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubprogram(name: "Vec4_Copy", scope: !73, file: !73, line: 31, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!718 = !DISubprogram(name: "Vu0Cur_PopN", scope: !73, file: !73, line: 36, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{null, !13}
!721 = distinct !DISubprogram(name: "Vu1Node_Draw", scope: !73, file: !73, line: 355, type: !722, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !724, keyInstructions: true)
!722 = !DISubroutineType(types: !723)
!723 = !{null, !486}
!724 = !{!725, !726}
!725 = !DILocalVariable(name: "node", arg: 1, scope: !721, file: !73, line: 355, type: !486)
!726 = !DILocalVariable(name: "p", scope: !721, file: !73, line: 356, type: !81)
!727 = !DILocation(line: 0, scope: !721)
!728 = !DILocation(line: 358, column: 5, scope: !721)
!729 = !DILocation(line: 359, column: 19, scope: !730)
!730 = distinct !DILexicalBlock(scope: !731, file: !73, line: 359, column: 13)
!731 = distinct !DILexicalBlock(scope: !721, file: !73, line: 358, column: 15)
!732 = !DILocation(line: 359, column: 13, scope: !730, atomGroup: 1, atomRank: 2)
!733 = !DILocation(line: 359, column: 13, scope: !730, atomGroup: 1, atomRank: 1)
!734 = !DILocalVariable(name: "node", arg: 1, scope: !735, file: !73, line: 374, type: !486)
!735 = distinct !DISubprogram(name: "Vu1Pkt_CallProg8", scope: !73, file: !73, line: 374, type: !736, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !738, keyInstructions: true)
!736 = !DISubroutineType(types: !737)
!737 = !{!76, !486}
!738 = !{!734, !739}
!739 = !DILocalVariable(name: "p", scope: !735, file: !73, line: 375, type: !81)
!740 = !DILocation(line: 0, scope: !735, inlinedAt: !741)
!741 = distinct !DILocation(line: 360, column: 17, scope: !742)
!742 = distinct !DILexicalBlock(scope: !730, file: !73, line: 359, column: 28)
!743 = !DILocation(line: 375, column: 30, scope: !735, inlinedAt: !741, atomGroup: 1, atomRank: 3)
!744 = !DILocation(line: 375, column: 30, scope: !735, inlinedAt: !741, atomGroup: 1, atomRank: 2)
!745 = !DILocation(line: 377, column: 10, scope: !735, inlinedAt: !741, atomGroup: 2, atomRank: 1)
!746 = !DILocation(line: 378, column: 23, scope: !735, inlinedAt: !741)
!747 = !DILocation(line: 378, column: 12, scope: !735, inlinedAt: !741)
!748 = !DILocation(line: 378, column: 5, scope: !735, inlinedAt: !741)
!749 = !DILocation(line: 378, column: 10, scope: !735, inlinedAt: !741, atomGroup: 3, atomRank: 1)
!750 = !DILocation(line: 379, column: 5, scope: !735, inlinedAt: !741)
!751 = !DILocation(line: 379, column: 10, scope: !735, inlinedAt: !741, atomGroup: 4, atomRank: 1)
!752 = !DILocation(line: 380, column: 5, scope: !735, inlinedAt: !741)
!753 = !DILocation(line: 380, column: 10, scope: !735, inlinedAt: !741, atomGroup: 5, atomRank: 1)
!754 = !DILocation(line: 381, column: 5, scope: !735, inlinedAt: !741)
!755 = !DILocation(line: 381, column: 13, scope: !735, inlinedAt: !741, atomGroup: 6, atomRank: 1)
!756 = !DILocation(line: 382, column: 5, scope: !735, inlinedAt: !741)
!757 = !DILocation(line: 382, column: 13, scope: !735, inlinedAt: !741, atomGroup: 7, atomRank: 1)
!758 = !DILocation(line: 383, column: 5, scope: !735, inlinedAt: !741)
!759 = !DILocation(line: 383, column: 13, scope: !735, inlinedAt: !741, atomGroup: 8, atomRank: 1)
!760 = !DILocation(line: 384, column: 5, scope: !735, inlinedAt: !741)
!761 = !DILocation(line: 384, column: 13, scope: !735, inlinedAt: !741, atomGroup: 9, atomRank: 1)
!762 = !DILocation(line: 361, column: 24, scope: !742)
!763 = !DILocation(line: 361, column: 22, scope: !742)
!764 = !DILocation(line: 361, column: 38, scope: !742)
!765 = !DILocation(line: 361, column: 13, scope: !742)
!766 = !DILocation(line: 362, column: 24, scope: !742)
!767 = !DILocation(line: 362, column: 22, scope: !742)
!768 = !DILocation(line: 362, column: 35, scope: !742)
!769 = !DILocation(line: 362, column: 13, scope: !742)
!770 = !DILocation(line: 363, column: 25, scope: !742)
!771 = !DILocation(line: 363, column: 23, scope: !742)
!772 = !DILocation(line: 363, column: 39, scope: !742)
!773 = !DILocation(line: 363, column: 13, scope: !742)
!774 = !DILocation(line: 364, column: 25, scope: !742)
!775 = !DILocation(line: 364, column: 23, scope: !742)
!776 = !DILocation(line: 364, column: 39, scope: !742)
!777 = !DILocation(line: 364, column: 13, scope: !742)
!778 = !DILocation(line: 365, column: 9, scope: !742)
!779 = !DILocation(line: 366, column: 19, scope: !780)
!780 = distinct !DILexicalBlock(scope: !731, file: !73, line: 366, column: 13)
!781 = !DILocation(line: 366, column: 13, scope: !780, atomGroup: 3, atomRank: 2)
!782 = !DILocation(line: 366, column: 13, scope: !780, atomGroup: 3, atomRank: 1)
!783 = !DILocation(line: 369, column: 44, scope: !731)
!784 = !DILocation(line: 369, column: 79, scope: !731)
!785 = !DILocation(line: 369, column: 71, scope: !731, atomGroup: 5, atomRank: 3)
!786 = !DILocation(line: 369, column: 16, scope: !731, atomGroup: 5, atomRank: 2)
!787 = distinct !{!787, !728, !788}
!788 = !DILocation(line: 370, column: 5, scope: !721)
!789 = !DILocation(line: 371, column: 1, scope: !721, atomGroup: 6, atomRank: 1)
!790 = !DILocation(line: 0, scope: !735)
!791 = !DILocation(line: 375, column: 30, scope: !735, atomGroup: 1, atomRank: 3)
!792 = !DILocation(line: 375, column: 30, scope: !735, atomGroup: 1, atomRank: 2)
!793 = !DILocation(line: 377, column: 10, scope: !735, atomGroup: 2, atomRank: 1)
!794 = !DILocation(line: 378, column: 23, scope: !735)
!795 = !DILocation(line: 378, column: 12, scope: !735)
!796 = !DILocation(line: 378, column: 5, scope: !735)
!797 = !DILocation(line: 378, column: 10, scope: !735, atomGroup: 3, atomRank: 1)
!798 = !DILocation(line: 379, column: 5, scope: !735)
!799 = !DILocation(line: 379, column: 10, scope: !735, atomGroup: 4, atomRank: 1)
!800 = !DILocation(line: 380, column: 5, scope: !735)
!801 = !DILocation(line: 380, column: 10, scope: !735, atomGroup: 5, atomRank: 1)
!802 = !DILocation(line: 381, column: 5, scope: !735)
!803 = !DILocation(line: 381, column: 13, scope: !735, atomGroup: 6, atomRank: 1)
!804 = !DILocation(line: 382, column: 5, scope: !735)
!805 = !DILocation(line: 382, column: 13, scope: !735, atomGroup: 7, atomRank: 1)
!806 = !DILocation(line: 383, column: 5, scope: !735)
!807 = !DILocation(line: 383, column: 13, scope: !735, atomGroup: 8, atomRank: 1)
!808 = !DILocation(line: 384, column: 5, scope: !735)
!809 = !DILocation(line: 384, column: 13, scope: !735, atomGroup: 9, atomRank: 1)
!810 = !DILocation(line: 385, column: 5, scope: !735, atomGroup: 11, atomRank: 1)
!811 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg8", scope: !73, file: !73, line: 389, type: !123, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !812, keyInstructions: true)
!812 = !{!813}
!813 = !DILocalVariable(name: "p", scope: !811, file: !73, line: 390, type: !81)
!814 = !DILocation(line: 395, column: 5, scope: !811)
!815 = !DILocation(line: 399, column: 9, scope: !811, atomGroup: 1, atomRank: 3)
!816 = !DILocation(line: 399, column: 9, scope: !811, atomGroup: 1, atomRank: 2)
!817 = !DILocation(line: 0, scope: !811)
!818 = !DILocation(line: 400, column: 10, scope: !811, atomGroup: 2, atomRank: 1)
!819 = !DILocation(line: 401, column: 5, scope: !811)
!820 = !DILocation(line: 401, column: 10, scope: !811, atomGroup: 3, atomRank: 1)
!821 = !DILocation(line: 402, column: 5, scope: !811)
!822 = !DILocation(line: 402, column: 10, scope: !811, atomGroup: 4, atomRank: 1)
!823 = !DILocation(line: 403, column: 5, scope: !811)
!824 = !DILocation(line: 403, column: 10, scope: !811, atomGroup: 5, atomRank: 1)
!825 = !DILocation(line: 404, column: 5, scope: !811)
!826 = !DILocation(line: 404, column: 13, scope: !811, atomGroup: 6, atomRank: 1)
!827 = !DILocation(line: 405, column: 5, scope: !811)
!828 = !DILocation(line: 405, column: 13, scope: !811, atomGroup: 7, atomRank: 1)
!829 = !DILocation(line: 406, column: 5, scope: !811)
!830 = !DILocation(line: 406, column: 13, scope: !811, atomGroup: 8, atomRank: 1)
!831 = !DILocation(line: 407, column: 5, scope: !811)
!832 = !DILocation(line: 407, column: 13, scope: !811, atomGroup: 9, atomRank: 1)
!833 = !DILocation(line: 408, column: 5, scope: !811, atomGroup: 11, atomRank: 1)
!834 = distinct !DISubprogram(name: "Vu1Pkt_CallProg6", scope: !73, file: !73, line: 412, type: !309, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !835, keyInstructions: true)
!835 = !{!836, !837}
!836 = !DILocalVariable(name: "chain", arg: 1, scope: !834, file: !73, line: 412, type: !34)
!837 = !DILocalVariable(name: "p", scope: !834, file: !73, line: 413, type: !81)
!838 = !DILocation(line: 0, scope: !834)
!839 = !DILocation(line: 413, column: 30, scope: !834, atomGroup: 1, atomRank: 3)
!840 = !DILocation(line: 413, column: 30, scope: !834, atomGroup: 1, atomRank: 2)
!841 = !DILocation(line: 415, column: 10, scope: !834, atomGroup: 2, atomRank: 1)
!842 = !DILocation(line: 416, column: 5, scope: !834)
!843 = !DILocation(line: 416, column: 10, scope: !834, atomGroup: 3, atomRank: 1)
!844 = !DILocation(line: 417, column: 5, scope: !834)
!845 = !DILocation(line: 417, column: 10, scope: !834, atomGroup: 4, atomRank: 1)
!846 = !DILocation(line: 418, column: 5, scope: !834)
!847 = !DILocation(line: 418, column: 10, scope: !834, atomGroup: 5, atomRank: 1)
!848 = !DILocation(line: 419, column: 5, scope: !834)
!849 = !DILocation(line: 419, column: 10, scope: !834, atomGroup: 6, atomRank: 1)
!850 = !DILocation(line: 420, column: 5, scope: !834)
!851 = !DILocation(line: 420, column: 10, scope: !834, atomGroup: 7, atomRank: 1)
!852 = !DILocation(line: 421, column: 5, scope: !834)
!853 = !DILocation(line: 421, column: 10, scope: !834, atomGroup: 8, atomRank: 1)
!854 = !DILocation(line: 422, column: 5, scope: !834)
!855 = !DILocation(line: 422, column: 10, scope: !834, atomGroup: 9, atomRank: 1)
!856 = !DILocation(line: 423, column: 1, scope: !834, atomGroup: 10, atomRank: 1)
!857 = distinct !DISubprogram(name: "Vu1Pkt_LoadProg6", scope: !73, file: !73, line: 426, type: !858, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !862, keyInstructions: true)
!858 = !DISubroutineType(types: !859)
!859 = !{null, !860, !116, !861}
!860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!861 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!862 = !{!863, !864, !865, !866}
!863 = !DILocalVariable(name: "obj", arg: 1, scope: !857, file: !73, line: 426, type: !860)
!864 = !DILocalVariable(name: "mtx", arg: 2, scope: !857, file: !73, line: 426, type: !116)
!865 = !DILocalVariable(name: "vec", arg: 3, scope: !857, file: !73, line: 426, type: !861)
!866 = !DILocalVariable(name: "p", scope: !857, file: !73, line: 427, type: !81)
!867 = !DILocation(line: 0, scope: !857)
!868 = !DILocation(line: 429, column: 5, scope: !857)
!869 = !DILocation(line: 430, column: 9, scope: !857, atomGroup: 1, atomRank: 3)
!870 = !DILocation(line: 430, column: 9, scope: !857, atomGroup: 1, atomRank: 2)
!871 = !DILocation(line: 431, column: 5, scope: !857)
!872 = !DILocation(line: 432, column: 16, scope: !857)
!873 = !DILocation(line: 432, column: 14, scope: !857)
!874 = !DILocation(line: 432, column: 28, scope: !857)
!875 = !DILocation(line: 432, column: 5, scope: !857)
!876 = !DILocation(line: 433, column: 15, scope: !857)
!877 = !DILocation(line: 433, column: 13, scope: !857)
!878 = !DILocation(line: 433, column: 24, scope: !857)
!879 = !DILocation(line: 433, column: 36, scope: !857)
!880 = !DILocation(line: 433, column: 5, scope: !857)
!881 = !DILocation(line: 434, column: 15, scope: !857)
!882 = !DILocation(line: 434, column: 13, scope: !857)
!883 = !DILocation(line: 434, column: 27, scope: !857)
!884 = !DILocation(line: 434, column: 5, scope: !857)
!885 = !DILocation(line: 435, column: 16, scope: !857)
!886 = !DILocation(line: 435, column: 14, scope: !857)
!887 = !DILocation(line: 435, column: 5, scope: !857)
!888 = !DILocation(line: 436, column: 17, scope: !857)
!889 = !DILocation(line: 436, column: 15, scope: !857)
!890 = !DILocation(line: 436, column: 5, scope: !857)
!891 = !DILocation(line: 437, column: 10, scope: !857, atomGroup: 2, atomRank: 1)
!892 = !DILocation(line: 438, column: 5, scope: !857)
!893 = !DILocation(line: 438, column: 10, scope: !857, atomGroup: 3, atomRank: 1)
!894 = !DILocation(line: 439, column: 5, scope: !857)
!895 = !DILocation(line: 439, column: 10, scope: !857, atomGroup: 4, atomRank: 1)
!896 = !DILocation(line: 440, column: 5, scope: !857)
!897 = !DILocation(line: 440, column: 10, scope: !857, atomGroup: 5, atomRank: 1)
!898 = !DILocation(line: 441, column: 5, scope: !857)
!899 = !DILocation(line: 441, column: 13, scope: !857, atomGroup: 6, atomRank: 1)
!900 = !DILocation(line: 442, column: 5, scope: !857)
!901 = !DILocation(line: 442, column: 13, scope: !857, atomGroup: 7, atomRank: 1)
!902 = !DILocation(line: 443, column: 5, scope: !857)
!903 = !DILocation(line: 443, column: 13, scope: !857, atomGroup: 8, atomRank: 1)
!904 = !DILocation(line: 444, column: 5, scope: !857)
!905 = !DILocation(line: 444, column: 13, scope: !857, atomGroup: 9, atomRank: 1)
!906 = !DILocation(line: 445, column: 1, scope: !857, atomGroup: 10, atomRank: 1)
!907 = !DISubprogram(name: "memset", scope: !73, file: !73, line: 29, type: !908, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!908 = !DISubroutineType(types: !909)
!909 = !{!116, !116, !13, !34}
!910 = !DISubprogram(name: "Mtx_Mul", scope: !73, file: !73, line: 33, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DISubroutineType(types: !912)
!912 = !{null, !116, !116, !116}
