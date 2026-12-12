; ModuleID = '/src/src/sys/sprite.c'
source_filename = "/src/src/sys/sprite.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.SpriteTex = type { [16 x i8], i32, [28 x i8], i64, [8 x i8] }
%struct.LoadSprite = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Sprite_Unpack(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !14 {
    #dbg_value(ptr %0, !23, !DIExpression(), !26)
    #dbg_value(ptr %1, !24, !DIExpression(), !26)
    #dbg_value(ptr %2, !25, !DIExpression(), !26)
  %4 = tail call ptr @Bpe_Decode(ptr noundef %0, ptr noundef %1, ptr noundef %2) #3, !dbg !27
  ret ptr %4, !dbg !28
}

; Function Attrs: noimplicitfloat
declare !dbg !29 dso_local ptr @Bpe_Decode(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Sprite_ConvY(i32 noundef returned %0) local_unnamed_addr #2 !dbg !31 {
    #dbg_value(i32 %0, !35, !DIExpression(), !36)
  ret i32 %0, !dbg !37
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sprite_DrawPicture(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !38 {
    #dbg_value(ptr %0, !69, !DIExpression(), !81)
    #dbg_value(i32 %1, !70, !DIExpression(), !81)
    #dbg_value(i32 %2, !71, !DIExpression(), !81)
    #dbg_value(i32 %3, !72, !DIExpression(), !81)
  %5 = icmp eq i32 %3, 0, !dbg !82
  br i1 %5, label %127, label %6, !dbg !84

6:                                                ; preds = %4
  tail call void @Gfx_AddDefaultEnv() #3, !dbg !85
    #dbg_value(i32 %2, !78, !DIExpression(), !81)
  %7 = tail call ptr @Dma_BeginDirect() #3, !dbg !86
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !87
    #dbg_value(ptr addrspace(271) %8, !73, !DIExpression(), !81)
  store i64 1152921504606879749, ptr addrspace(271) %8, align 8, !dbg !88
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !89
  store i64 14, ptr addrspace(271) %9, align 8, !dbg !90
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !91
    #dbg_value(ptr addrspace(271) %10, !73, !DIExpression(), !81)
  store i64 68, ptr addrspace(271) %10, align 8, !dbg !92
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !93
  store i64 66, ptr addrspace(271) %11, align 8, !dbg !94
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !95
    #dbg_value(ptr addrspace(271) %12, !73, !DIExpression(), !81)
  store i64 0, ptr addrspace(271) %12, align 8, !dbg !96
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !97
  store i64 74, ptr addrspace(271) %13, align 8, !dbg !98
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !99
    #dbg_value(ptr addrspace(271) %14, !73, !DIExpression(), !81)
  store i64 196608, ptr addrspace(271) %14, align 8, !dbg !100
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !101
  store i64 71, ptr addrspace(271) %15, align 8, !dbg !102
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !103
    #dbg_value(ptr addrspace(271) %16, !73, !DIExpression(), !81)
  %17 = sext i32 %3 to i64, !dbg !104
  %18 = shl nsw i64 %17, 24, !dbg !105
  %19 = or disjoint i64 %18, 8421504, !dbg !106
  store i64 %19, ptr addrspace(271) %16, align 8, !dbg !107
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !108
  store i64 1, ptr addrspace(271) %20, align 8, !dbg !109
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !110
    #dbg_value(ptr addrspace(271) %21, !73, !DIExpression(), !81)
  store i64 5, ptr addrspace(271) %21, align 8, !dbg !111
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !112
  store i64 8, ptr addrspace(271) %22, align 8, !dbg !113
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !114
    #dbg_value(ptr addrspace(271) %23, !73, !DIExpression(), !81)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !115
  tail call void @Dma_EndDirect(ptr noundef %24) #3, !dbg !116
    #dbg_value(i32 0, !75, !DIExpression(), !81)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %26 = shl i32 %1, 4
    #dbg_value(i64 0, !75, !DIExpression(), !81)
    #dbg_value(i32 0, !76, !DIExpression(), !81)
  %27 = shl i32 %2, 4
  %28 = add i32 %27, 29184
  %29 = sext i32 %28 to i64
  %30 = shl nsw i64 %29, 16
  %31 = shl i32 %2, 4
  %32 = add i32 %31, 32768
  %33 = sext i32 %32 to i64
  %34 = shl nsw i64 %33, 16
  br label %35, !dbg !117

35:                                               ; preds = %6, %35
  %36 = phi i64 [ 0, %6 ], [ %74, %35 ]
    #dbg_value(i64 %36, !76, !DIExpression(), !81)
    #dbg_value(i64 %36, !77, !DIExpression(), !81)
  %37 = load ptr addrspace(271), ptr %25, align 4, !dbg !120
  %38 = trunc nuw nsw i64 %36 to i32, !dbg !123
  %39 = getelementptr inbounds nuw %struct.SpriteTex, ptr addrspace(271) %37, i32 %38, !dbg !123
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !124
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !124
  %42 = add nsw i32 %41, 12288, !dbg !125
  tail call void @TexFile_UploadOne(ptr noundef %0, i32 noundef %38, i32 noundef 12288, i32 noundef %42) #3, !dbg !126
  tail call void @Dma_AddTexFlush() #3, !dbg !127
  %43 = tail call ptr @Dma_BeginDirect() #3, !dbg !128
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !129
    #dbg_value(ptr addrspace(271) %44, !73, !DIExpression(), !81)
    #dbg_value(i32 %2, !80, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !81)
    #dbg_value(i32 %28, !79, !DIExpression(), !81)
  store i64 7205759403792826369, ptr addrspace(271) %44, align 8, !dbg !130
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !131
  store i64 5460742, ptr addrspace(271) %45, align 8, !dbg !132
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !133
    #dbg_value(ptr addrspace(271) %46, !73, !DIExpression(), !81)
  %47 = load ptr addrspace(271), ptr %25, align 4, !dbg !134
  %48 = getelementptr inbounds nuw %struct.SpriteTex, ptr addrspace(271) %47, i32 %38, !dbg !135
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 48, !dbg !136
  %50 = load i64, ptr addrspace(271) %49, align 8, !dbg !136
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !137
  %52 = load i32, ptr addrspace(271) %51, align 8, !dbg !137
  %53 = add nsw i32 %52, 12288, !dbg !138
  %54 = zext i32 %53 to i64, !dbg !139
  %55 = shl i64 %54, 37, !dbg !140
  %56 = or i64 %50, %55, !dbg !141
  %57 = or i64 %56, 17179881472, !dbg !141
  store i64 %57, ptr addrspace(271) %46, align 8, !dbg !142
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !143
  store i64 342, ptr addrspace(271) %58, align 8, !dbg !144
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !145
    #dbg_value(ptr addrspace(271) %59, !73, !DIExpression(), !81)
  store i64 0, ptr addrspace(271) %59, align 8, !dbg !146
  %60 = trunc i64 %36 to i32, !dbg !147
  %61 = shl i32 %60, 11, !dbg !147
  %62 = add i32 %61, %26, !dbg !147
  %63 = add i32 %62, 28672, !dbg !147
  %64 = sext i32 %63 to i64, !dbg !148
  %65 = or i64 %30, %64, !dbg !149
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !150
  store i64 %65, ptr addrspace(271) %66, align 8, !dbg !151
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !152
    #dbg_value(ptr addrspace(271) %67, !73, !DIExpression(), !81)
  store i64 268437504, ptr addrspace(271) %67, align 8, !dbg !153
  %68 = add i32 %62, 30720, !dbg !154
  %69 = sext i32 %68 to i64, !dbg !155
  %70 = or i64 %34, %69, !dbg !156
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !157
  store i64 %70, ptr addrspace(271) %71, align 8, !dbg !158
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !159
    #dbg_value(ptr addrspace(271) %72, !73, !DIExpression(), !81)
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !160
  tail call void @Dma_EndDirect(ptr noundef %73) #3, !dbg !161
  %74 = add nuw nsw i64 %36, 1, !dbg !162
    #dbg_value(i64 %74, !76, !DIExpression(), !81)
  %75 = icmp eq i64 %74, 4, !dbg !163
  br i1 %75, label %76, label %35, !dbg !164, !llvm.loop !165

76:                                               ; preds = %35
    #dbg_value(i32 %2, !78, !DIExpression(DW_OP_plus_uconst, 256, DW_OP_stack_value), !81)
    #dbg_value(i64 1, !75, !DIExpression(), !81)
    #dbg_value(i32 0, !76, !DIExpression(), !81)
  %77 = shl i32 %2, 4
  %78 = add i32 %77, 32768
  %79 = sext i32 %78 to i64
  %80 = shl nsw i64 %79, 16
  %81 = shl i32 %2, 4
  %82 = add i32 %81, 36352
  %83 = sext i32 %82 to i64
  %84 = shl nsw i64 %83, 16
  br label %85, !dbg !168

85:                                               ; preds = %85, %76
  %86 = phi i64 [ 0, %76 ], [ %125, %85 ]
    #dbg_value(i64 %86, !76, !DIExpression(), !81)
    #dbg_value(i64 %86, !77, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !81)
  %87 = load ptr addrspace(271), ptr %25, align 4, !dbg !120
  %88 = trunc i64 %86 to i32, !dbg !123
  %89 = add i32 %88, 4, !dbg !123
  %90 = getelementptr inbounds nuw %struct.SpriteTex, ptr addrspace(271) %87, i32 %89, !dbg !123
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !124
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !124
  %93 = add nsw i32 %92, 12288, !dbg !125
  tail call void @TexFile_UploadOne(ptr noundef nonnull %0, i32 noundef %89, i32 noundef 12288, i32 noundef %93) #3, !dbg !126
  tail call void @Dma_AddTexFlush() #3, !dbg !127
  %94 = tail call ptr @Dma_BeginDirect() #3, !dbg !169
  %95 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !170
    #dbg_value(ptr addrspace(271) %95, !73, !DIExpression(), !81)
    #dbg_value(i32 %2, !80, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !81)
    #dbg_value(i32 %78, !79, !DIExpression(), !81)
  store i64 7205759403792826369, ptr addrspace(271) %95, align 8, !dbg !171
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 8, !dbg !131
  store i64 5460742, ptr addrspace(271) %96, align 8, !dbg !172
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !173
    #dbg_value(ptr addrspace(271) %97, !73, !DIExpression(), !81)
  %98 = load ptr addrspace(271), ptr %25, align 4, !dbg !134
  %99 = getelementptr inbounds nuw %struct.SpriteTex, ptr addrspace(271) %98, i32 %89, !dbg !135
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 48, !dbg !136
  %101 = load i64, ptr addrspace(271) %100, align 8, !dbg !136
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !137
  %103 = load i32, ptr addrspace(271) %102, align 8, !dbg !137
  %104 = add nsw i32 %103, 12288, !dbg !138
  %105 = zext i32 %104 to i64, !dbg !139
  %106 = shl i64 %105, 37, !dbg !140
  %107 = or i64 %101, %106, !dbg !174
  %108 = or i64 %107, 17179881472, !dbg !174
  store i64 %108, ptr addrspace(271) %97, align 8, !dbg !175
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 24, !dbg !143
  store i64 342, ptr addrspace(271) %109, align 8, !dbg !176
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !177
    #dbg_value(ptr addrspace(271) %110, !73, !DIExpression(), !81)
  store i64 0, ptr addrspace(271) %110, align 8, !dbg !178
  %111 = trunc i64 %86 to i32, !dbg !147
  %112 = shl i32 %111, 11, !dbg !147
  %113 = add i32 %112, %26, !dbg !147
  %114 = add i32 %113, 28672, !dbg !147
  %115 = sext i32 %114 to i64, !dbg !148
  %116 = or i64 %80, %115, !dbg !179
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 40, !dbg !150
  store i64 %116, ptr addrspace(271) %117, align 8, !dbg !180
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 48, !dbg !181
    #dbg_value(ptr addrspace(271) %118, !73, !DIExpression(), !81)
  store i64 268437504, ptr addrspace(271) %118, align 8, !dbg !182
  %119 = add i32 %113, 30720, !dbg !154
  %120 = sext i32 %119 to i64, !dbg !155
  %121 = or i64 %84, %120, !dbg !183
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 56, !dbg !157
  store i64 %121, ptr addrspace(271) %122, align 8, !dbg !184
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 64, !dbg !185
    #dbg_value(ptr addrspace(271) %123, !73, !DIExpression(), !81)
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !160
  tail call void @Dma_EndDirect(ptr noundef %124) #3, !dbg !161
  %125 = add nuw nsw i64 %86, 1, !dbg !186
    #dbg_value(i64 %125, !76, !DIExpression(), !81)
  %126 = icmp eq i64 %125, 4, !dbg !187
  br i1 %126, label %127, label %85, !dbg !188, !llvm.loop !165

127:                                              ; preds = %85, %4
  ret void, !dbg !189
}

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !202 dso_local void @TexFile_UploadOne(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !203 dso_local void @Dma_AddTexFlush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sprite_DrawList(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !204 {
    #dbg_value(ptr %0, !227, !DIExpression(), !237)
    #dbg_value(i32 %1, !228, !DIExpression(), !237)
    #dbg_value(i32 %2, !229, !DIExpression(), !237)
    #dbg_value(ptr %3, !230, !DIExpression(), !237)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !238
  %6 = load i32, ptr %5, align 4, !dbg !238
  %7 = icmp eq i32 %6, 0, !dbg !240
  br i1 %7, label %149, label %8, !dbg !241

8:                                                ; preds = %4
  tail call void @Gfx_AddDefaultEnv() #3, !dbg !242
  %9 = tail call ptr @Dma_BeginDirect() #3, !dbg !243
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !244
    #dbg_value(ptr addrspace(271) %10, !231, !DIExpression(), !237)
  store i64 1152921504606879747, ptr addrspace(271) %10, align 8, !dbg !245
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !246
  store i64 14, ptr addrspace(271) %11, align 8, !dbg !247
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !248
    #dbg_value(ptr addrspace(271) %12, !231, !DIExpression(), !237)
  store i64 68, ptr addrspace(271) %12, align 8, !dbg !249
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !250
  store i64 66, ptr addrspace(271) %13, align 8, !dbg !251
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !252
    #dbg_value(ptr addrspace(271) %14, !231, !DIExpression(), !237)
  store i64 96, ptr addrspace(271) %14, align 8, !dbg !253
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !254
  store i64 20, ptr addrspace(271) %15, align 8, !dbg !255
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !256
    #dbg_value(ptr addrspace(271) %16, !231, !DIExpression(), !237)
  store i64 196608, ptr addrspace(271) %16, align 8, !dbg !257
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !258
  store i64 71, ptr addrspace(271) %17, align 8, !dbg !259
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !260
    #dbg_value(ptr addrspace(271) %18, !231, !DIExpression(), !237)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !261
  tail call void @Dma_EndDirect(ptr noundef %19) #3, !dbg !262
    #dbg_value(i32 0, !232, !DIExpression(), !237)
  %20 = load i32, ptr %3, align 4, !dbg !263
  %21 = and i32 %20, 2, !dbg !264
  %22 = icmp eq i32 %21, 0, !dbg !265
  br i1 %22, label %23, label %149, !dbg !266

23:                                               ; preds = %8
  %24 = icmp eq ptr %0, null
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %26, !dbg !266

26:                                               ; preds = %23, %143
  %27 = phi i64 [ 0, %23 ], [ %144, %143 ]
  %28 = getelementptr inbounds nuw %struct.LoadSprite, ptr %3, i64 %27, !dbg !267
    #dbg_value(i64 %27, !232, !DIExpression(), !237)
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !267
    #dbg_value(ptr addrspace(271) %29, !233, !DIExpression(), !268)
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !269
  %31 = and i32 %30, 1, !dbg !271
  %32 = icmp eq i32 %31, 0, !dbg !272
  br i1 %32, label %143, label %33, !dbg !273

33:                                               ; preds = %26
  br i1 %24, label %42, label %34, !dbg !274

34:                                               ; preds = %33
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !277
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !277
  %37 = load ptr addrspace(271), ptr %25, align 4, !dbg !279
  %38 = getelementptr inbounds %struct.SpriteTex, ptr addrspace(271) %37, i32 %36, !dbg !280
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !281
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !281
  %41 = add nsw i32 %40, 12352, !dbg !282
  tail call void @TexFile_UploadOne(ptr noundef nonnull %0, i32 noundef %36, i32 noundef 12288, i32 noundef %41) #3, !dbg !283
  tail call void @Dma_AddTexFlush() #3, !dbg !284
  br label %42, !dbg !285

42:                                               ; preds = %34, %33
  %43 = tail call ptr @Dma_BeginDirect() #3, !dbg !286
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !287
    #dbg_value(ptr addrspace(271) %44, !231, !DIExpression(), !237)
  store i64 -8935141660703031295, ptr addrspace(271) %44, align 8, !dbg !288
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !289
  store i64 1397950177, ptr addrspace(271) %45, align 8, !dbg !290
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !291
    #dbg_value(ptr addrspace(271) %46, !231, !DIExpression(), !237)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 40, !dbg !292
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !292
  %49 = sext i32 %48 to i64, !dbg !293
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 44, !dbg !294
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !294
  %52 = sext i32 %51 to i64, !dbg !295
  %53 = shl nsw i64 %52, 8, !dbg !296
  %54 = or i64 %53, %49, !dbg !297
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48, !dbg !298
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !298
  %57 = sext i32 %56 to i64, !dbg !299
  %58 = shl nsw i64 %57, 16, !dbg !300
  %59 = or i64 %54, %58, !dbg !301
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 52, !dbg !302
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !302
  %62 = sext i32 %61 to i64, !dbg !303
  %63 = shl nsw i64 %62, 24, !dbg !304
  %64 = or i64 %59, %63, !dbg !305
  store i64 %64, ptr addrspace(271) %46, align 8, !dbg !306
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !307
  store i64 0, ptr addrspace(271) %65, align 8, !dbg !308
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !309
    #dbg_value(ptr addrspace(271) %66, !231, !DIExpression(), !237)
  %67 = load i32, ptr addrspace(271) %29, align 4, !dbg !310
  %68 = and i32 %67, 4, !dbg !312
  %69 = icmp ne i32 %68, 0, !dbg !313
  %70 = or i1 %24, %69, !dbg !314
  br i1 %70, label %85, label %71, !dbg !314

71:                                               ; preds = %42
  %72 = load ptr addrspace(271), ptr %25, align 4, !dbg !315
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !317
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !317
  %75 = getelementptr inbounds %struct.SpriteTex, ptr addrspace(271) %72, i32 %74, !dbg !318
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 48, !dbg !319
  %77 = load i64, ptr addrspace(271) %76, align 8, !dbg !319
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 16, !dbg !320
  %79 = load i32, ptr addrspace(271) %78, align 8, !dbg !320
  %80 = add nsw i32 %79, 12352, !dbg !321
  %81 = zext i32 %80 to i64, !dbg !322
  %82 = shl i64 %81, 37, !dbg !323
  %83 = or i64 %77, %82, !dbg !324
  %84 = or i64 %83, 17179881472, !dbg !324
  br label %85

85:                                               ; preds = %42, %71
  %86 = phi i64 [ %84, %71 ], [ 0, %42 ], !dbg !325
  %87 = phi i64 [ 342, %71 ], [ 70, %42 ], !dbg !325
  store i64 %86, ptr addrspace(271) %66, align 8, !dbg !325
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !325
  store i64 %87, ptr addrspace(271) %88, align 8, !dbg !325
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !326
    #dbg_value(ptr addrspace(271) %89, !231, !DIExpression(), !237)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !327
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !327
  %92 = shl i32 %91, 4, !dbg !328
  %93 = sext i32 %92 to i64, !dbg !329
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !330
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !330
  %96 = shl i32 %95, 4, !dbg !331
  %97 = sext i32 %96 to i64, !dbg !332
  %98 = shl nsw i64 %97, 16, !dbg !333
  %99 = or i64 %98, %93, !dbg !334
  store i64 %99, ptr addrspace(271) %89, align 8, !dbg !335
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !336
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !336
  %102 = add nsw i32 %101, %1, !dbg !337
  %103 = shl i32 %102, 4, !dbg !338
  %104 = add nsw i32 %103, 28672, !dbg !339
  %105 = sext i32 %104 to i64, !dbg !340
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !341
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !341
  %108 = add nsw i32 %107, %2, !dbg !342
  %109 = shl i32 %108, 4, !dbg !343
  %110 = add nsw i32 %109, 29184, !dbg !344
  %111 = sext i32 %110 to i64, !dbg !345
  %112 = shl nsw i64 %111, 16, !dbg !346
  %113 = or i64 %112, %105, !dbg !347
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !348
  store i64 %113, ptr addrspace(271) %114, align 8, !dbg !349
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !350
    #dbg_value(ptr addrspace(271) %115, !231, !DIExpression(), !237)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !351
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !351
  %118 = shl i32 %117, 4, !dbg !352
  %119 = sext i32 %118 to i64, !dbg !353
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !354
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !354
  %122 = shl i32 %121, 4, !dbg !355
  %123 = sext i32 %122 to i64, !dbg !356
  %124 = shl nsw i64 %123, 16, !dbg !357
  %125 = or i64 %124, %119, !dbg !358
  store i64 %125, ptr addrspace(271) %115, align 8, !dbg !359
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !360
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !360
  %128 = add nsw i32 %127, %1, !dbg !361
  %129 = shl i32 %128, 4, !dbg !362
  %130 = add nsw i32 %129, 28672, !dbg !363
  %131 = sext i32 %130 to i64, !dbg !364
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !365
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !365
  %134 = add nsw i32 %133, %2, !dbg !366
  %135 = shl i32 %134, 4, !dbg !367
  %136 = add nsw i32 %135, 29184, !dbg !368
  %137 = sext i32 %136 to i64, !dbg !369
  %138 = shl nsw i64 %137, 16, !dbg !370
  %139 = or i64 %138, %131, !dbg !371
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !372
  store i64 %139, ptr addrspace(271) %140, align 8, !dbg !373
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !374
    #dbg_value(ptr addrspace(271) %141, !231, !DIExpression(), !237)
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !375
  tail call void @Dma_EndDirect(ptr noundef %142) #3, !dbg !376
  br label %143, !dbg !377

143:                                              ; preds = %85, %26
  %144 = add nuw nsw i64 %27, 1, !dbg !378
    #dbg_value(i64 %144, !232, !DIExpression(), !237)
  %145 = getelementptr inbounds nuw %struct.LoadSprite, ptr %3, i64 %144, !dbg !379
  %146 = load i32, ptr %145, align 4, !dbg !263
  %147 = and i32 %146, 2, !dbg !264
  %148 = icmp eq i32 %147, 0, !dbg !265
  br i1 %148, label %26, label %149, !dbg !380, !llvm.loop !381

149:                                              ; preds = %143, %8, %4
  ret void, !dbg !384
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Sprite_Stub126B08() local_unnamed_addr #2 !dbg !385 {
  ret i32 0, !dbg !388
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sprite_SetScissor(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !389 {
    #dbg_value(i32 %0, !393, !DIExpression(), !404)
    #dbg_value(i32 %1, !394, !DIExpression(), !404)
    #dbg_value(i32 %2, !395, !DIExpression(), !404)
    #dbg_value(i32 %3, !396, !DIExpression(), !404)
  %5 = icmp eq i32 %3, 448, !dbg !405
  %6 = select i1 %5, i32 447, i32 %3, !dbg !406
    #dbg_value(i32 %6, !397, !DIExpression(), !404)
  %7 = icmp eq i32 %1, 512, !dbg !407
  %8 = select i1 %7, i32 511, i32 %1, !dbg !408
    #dbg_value(i32 %8, !398, !DIExpression(), !404)
    #dbg_value(i32 %6, !399, !DIExpression(), !409)
    #dbg_value(i32 %2, !401, !DIExpression(), !409)
    #dbg_value(i32 %8, !402, !DIExpression(), !409)
    #dbg_value(i32 %0, !403, !DIExpression(), !409)
  tail call void @Dma_AddScissor(i32 noundef %0, i32 noundef %8, i32 noundef %2, i32 noundef %6) #3, !dbg !410
  ret void, !dbg !411
}

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @Dma_AddScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/sprite.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!13 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!14 = distinct !DISubprogram(name: "Sprite_Unpack", scope: !15, file: !15, line: 10, type: !16, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !22, keyInstructions: true)
!15 = !DIFile(filename: "src/sys/sprite.c", directory: "/src")
!16 = !DISubroutineType(types: !17)
!17 = !{!18, !18, !18, !19}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !21)
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !{!23, !24, !25}
!23 = !DILocalVariable(name: "src", arg: 1, scope: !14, file: !15, line: 10, type: !18)
!24 = !DILocalVariable(name: "dst", arg: 2, scope: !14, file: !15, line: 10, type: !18)
!25 = !DILocalVariable(name: "rawSize", arg: 3, scope: !14, file: !15, line: 10, type: !19)
!26 = !DILocation(line: 0, scope: !14)
!27 = !DILocation(line: 11, column: 12, scope: !14, atomGroup: 1, atomRank: 2)
!28 = !DILocation(line: 11, column: 5, scope: !14, atomGroup: 1, atomRank: 1)
!29 = !DISubprogram(name: "Bpe_Decode", scope: !30, file: !30, line: 12, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!30 = !DIFile(filename: "include/sys/bpe.h", directory: "/src")
!31 = distinct !DISubprogram(name: "Sprite_ConvY", scope: !15, file: !15, line: 15, type: !32, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !34, keyInstructions: true)
!32 = !DISubroutineType(types: !33)
!33 = !{!20, !20}
!34 = !{!35}
!35 = !DILocalVariable(name: "y", arg: 1, scope: !31, file: !15, line: 15, type: !20)
!36 = !DILocation(line: 0, scope: !31)
!37 = !DILocation(line: 16, column: 5, scope: !31, atomGroup: 1, atomRank: 1)
!38 = distinct !DISubprogram(name: "Sprite_DrawPicture", scope: !15, file: !15, line: 27, type: !39, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !68, keyInstructions: true)
!39 = !DISubroutineType(types: !40)
!40 = !{null, !41, !20, !20, !20}
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "SpriteRes", file: !43, line: 39, baseType: !44)
!43 = !DIFile(filename: "include/sys/sprite.h", directory: "/src")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SpriteRes", file: !43, line: 36, size: 160, elements: !45)
!45 = !{!46, !52}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !44, file: !43, line: 37, baseType: !47, size: 128)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 128, elements: !50)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !49)
!49 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!50 = !{!51}
!51 = !DISubrange(count: 16)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !44, file: !43, line: 38, baseType: !53, size: 32, offset: 128)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "SpriteTex", file: !43, line: 33, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SpriteTex", file: !43, line: 27, size: 512, elements: !56)
!56 = !{!57, !58, !59, !63, !64}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !55, file: !43, line: 28, baseType: !47, size: 128)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !55, file: !43, line: 29, baseType: !20, size: 32, offset: 128)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !55, file: !43, line: 30, baseType: !60, size: 224, offset: 160)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 224, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 28)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !55, file: !43, line: 31, baseType: !3, size: 64, offset: 384)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !55, file: !43, line: 32, baseType: !65, size: 64, offset: 448)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 8)
!68 = !{!69, !70, !71, !72, !73, !75, !76, !77, !78, !79, !80}
!69 = !DILocalVariable(name: "res", arg: 1, scope: !38, file: !15, line: 27, type: !41)
!70 = !DILocalVariable(name: "x", arg: 2, scope: !38, file: !15, line: 27, type: !20)
!71 = !DILocalVariable(name: "y", arg: 3, scope: !38, file: !15, line: 27, type: !20)
!72 = !DILocalVariable(name: "alpha", arg: 4, scope: !38, file: !15, line: 27, type: !20)
!73 = !DILocalVariable(name: "p", scope: !38, file: !15, line: 28, type: !74)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!75 = !DILocalVariable(name: "row", scope: !38, file: !15, line: 29, type: !20)
!76 = !DILocalVariable(name: "col", scope: !38, file: !15, line: 30, type: !20)
!77 = !DILocalVariable(name: "idx", scope: !38, file: !15, line: 31, type: !20)
!78 = !DILocalVariable(name: "yy", scope: !38, file: !15, line: 32, type: !20)
!79 = !DILocalVariable(name: "y0", scope: !38, file: !15, line: 33, type: !20)
!80 = !DILocalVariable(name: "y1", scope: !38, file: !15, line: 34, type: !20)
!81 = !DILocation(line: 0, scope: !38)
!82 = !DILocation(line: 36, column: 15, scope: !83, atomGroup: 1, atomRank: 2)
!83 = distinct !DILexicalBlock(scope: !38, file: !15, line: 36, column: 9)
!84 = !DILocation(line: 36, column: 15, scope: !83, atomGroup: 1, atomRank: 1)
!85 = !DILocation(line: 39, column: 5, scope: !38)
!86 = !DILocation(line: 41, column: 9, scope: !38, atomGroup: 4, atomRank: 3)
!87 = !DILocation(line: 41, column: 9, scope: !38, atomGroup: 4, atomRank: 2)
!88 = !DILocation(line: 42, column: 10, scope: !38, atomGroup: 5, atomRank: 1)
!89 = !DILocation(line: 43, column: 5, scope: !38)
!90 = !DILocation(line: 43, column: 10, scope: !38, atomGroup: 6, atomRank: 1)
!91 = !DILocation(line: 44, column: 7, scope: !38, atomGroup: 7, atomRank: 2)
!92 = !DILocation(line: 45, column: 10, scope: !38, atomGroup: 8, atomRank: 1)
!93 = !DILocation(line: 46, column: 5, scope: !38)
!94 = !DILocation(line: 46, column: 10, scope: !38, atomGroup: 9, atomRank: 1)
!95 = !DILocation(line: 47, column: 7, scope: !38, atomGroup: 10, atomRank: 2)
!96 = !DILocation(line: 48, column: 10, scope: !38, atomGroup: 11, atomRank: 1)
!97 = !DILocation(line: 49, column: 5, scope: !38)
!98 = !DILocation(line: 49, column: 10, scope: !38, atomGroup: 12, atomRank: 1)
!99 = !DILocation(line: 50, column: 7, scope: !38, atomGroup: 13, atomRank: 2)
!100 = !DILocation(line: 51, column: 10, scope: !38, atomGroup: 14, atomRank: 1)
!101 = !DILocation(line: 52, column: 5, scope: !38)
!102 = !DILocation(line: 52, column: 10, scope: !38, atomGroup: 15, atomRank: 1)
!103 = !DILocation(line: 53, column: 7, scope: !38, atomGroup: 16, atomRank: 2)
!104 = !DILocation(line: 54, column: 13, scope: !38)
!105 = !DILocation(line: 54, column: 24, scope: !38)
!106 = !DILocation(line: 54, column: 31, scope: !38, atomGroup: 17, atomRank: 2)
!107 = !DILocation(line: 54, column: 10, scope: !38, atomGroup: 17, atomRank: 1)
!108 = !DILocation(line: 55, column: 5, scope: !38)
!109 = !DILocation(line: 55, column: 10, scope: !38, atomGroup: 18, atomRank: 1)
!110 = !DILocation(line: 56, column: 7, scope: !38, atomGroup: 19, atomRank: 2)
!111 = !DILocation(line: 57, column: 10, scope: !38, atomGroup: 20, atomRank: 1)
!112 = !DILocation(line: 58, column: 5, scope: !38)
!113 = !DILocation(line: 58, column: 10, scope: !38, atomGroup: 21, atomRank: 1)
!114 = !DILocation(line: 59, column: 7, scope: !38, atomGroup: 22, atomRank: 2)
!115 = !DILocation(line: 60, column: 19, scope: !38)
!116 = !DILocation(line: 60, column: 5, scope: !38)
!117 = !DILocation(line: 62, column: 9, scope: !118, atomGroup: 56, atomRank: 1)
!118 = distinct !DILexicalBlock(scope: !119, file: !15, line: 61, column: 35)
!119 = distinct !DILexicalBlock(scope: !38, file: !15, line: 61, column: 5)
!120 = !DILocation(line: 64, column: 54, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !15, line: 62, column: 39)
!122 = distinct !DILexicalBlock(scope: !118, file: !15, line: 62, column: 9)
!123 = !DILocation(line: 64, column: 49, scope: !121)
!124 = !DILocation(line: 64, column: 63, scope: !121)
!125 = !DILocation(line: 64, column: 70, scope: !121)
!126 = !DILocation(line: 64, column: 13, scope: !121)
!127 = !DILocation(line: 65, column: 13, scope: !121)
!128 = !DILocation(line: 66, column: 17, scope: !121, atomGroup: 30, atomRank: 3)
!129 = !DILocation(line: 66, column: 17, scope: !121, atomGroup: 30, atomRank: 2)
!130 = !DILocation(line: 71, column: 18, scope: !121, atomGroup: 37, atomRank: 1)
!131 = !DILocation(line: 72, column: 13, scope: !121)
!132 = !DILocation(line: 72, column: 18, scope: !121, atomGroup: 38, atomRank: 1)
!133 = !DILocation(line: 73, column: 15, scope: !121, atomGroup: 39, atomRank: 2)
!134 = !DILocation(line: 74, column: 25, scope: !121)
!135 = !DILocation(line: 74, column: 20, scope: !121)
!136 = !DILocation(line: 74, column: 34, scope: !121)
!137 = !DILocation(line: 74, column: 62, scope: !121)
!138 = !DILocation(line: 74, column: 69, scope: !121)
!139 = !DILocation(line: 74, column: 42, scope: !121)
!140 = !DILocation(line: 74, column: 79, scope: !121)
!141 = !DILocation(line: 74, column: 86, scope: !121, atomGroup: 40, atomRank: 2)
!142 = !DILocation(line: 74, column: 18, scope: !121, atomGroup: 40, atomRank: 1)
!143 = !DILocation(line: 76, column: 13, scope: !121)
!144 = !DILocation(line: 76, column: 18, scope: !121, atomGroup: 41, atomRank: 1)
!145 = !DILocation(line: 77, column: 15, scope: !121, atomGroup: 42, atomRank: 2)
!146 = !DILocation(line: 78, column: 18, scope: !121, atomGroup: 43, atomRank: 1)
!147 = !DILocation(line: 79, column: 46, scope: !121)
!148 = !DILocation(line: 79, column: 20, scope: !121)
!149 = !DILocation(line: 79, column: 52, scope: !121, atomGroup: 44, atomRank: 2)
!150 = !DILocation(line: 79, column: 13, scope: !121)
!151 = !DILocation(line: 79, column: 18, scope: !121, atomGroup: 44, atomRank: 1)
!152 = !DILocation(line: 80, column: 15, scope: !121, atomGroup: 45, atomRank: 2)
!153 = !DILocation(line: 81, column: 18, scope: !121, atomGroup: 46, atomRank: 1)
!154 = !DILocation(line: 82, column: 46, scope: !121)
!155 = !DILocation(line: 82, column: 20, scope: !121)
!156 = !DILocation(line: 82, column: 52, scope: !121, atomGroup: 47, atomRank: 2)
!157 = !DILocation(line: 82, column: 13, scope: !121)
!158 = !DILocation(line: 82, column: 18, scope: !121, atomGroup: 47, atomRank: 1)
!159 = !DILocation(line: 83, column: 15, scope: !121, atomGroup: 48, atomRank: 2)
!160 = !DILocation(line: 84, column: 27, scope: !121)
!161 = !DILocation(line: 84, column: 13, scope: !121)
!162 = !DILocation(line: 62, column: 35, scope: !122, atomGroup: 49, atomRank: 2)
!163 = !DILocation(line: 62, column: 27, scope: !122, atomGroup: 27, atomRank: 1)
!164 = !DILocation(line: 62, column: 9, scope: !118, atomGroup: 28, atomRank: 1)
!165 = distinct !{!165, !166, !167}
!166 = !DILocation(line: 62, column: 9, scope: !118)
!167 = !DILocation(line: 85, column: 9, scope: !118)
!168 = !DILocation(line: 62, column: 9, scope: !118, atomGroup: 59, atomRank: 1)
!169 = !DILocation(line: 66, column: 17, scope: !121, atomGroup: 61, atomRank: 3)
!170 = !DILocation(line: 66, column: 17, scope: !121, atomGroup: 61, atomRank: 2)
!171 = !DILocation(line: 71, column: 18, scope: !121, atomGroup: 62, atomRank: 1)
!172 = !DILocation(line: 72, column: 18, scope: !121, atomGroup: 63, atomRank: 1)
!173 = !DILocation(line: 73, column: 15, scope: !121, atomGroup: 64, atomRank: 2)
!174 = !DILocation(line: 74, column: 86, scope: !121, atomGroup: 65, atomRank: 2)
!175 = !DILocation(line: 74, column: 18, scope: !121, atomGroup: 65, atomRank: 1)
!176 = !DILocation(line: 76, column: 18, scope: !121, atomGroup: 66, atomRank: 1)
!177 = !DILocation(line: 77, column: 15, scope: !121, atomGroup: 67, atomRank: 2)
!178 = !DILocation(line: 78, column: 18, scope: !121, atomGroup: 68, atomRank: 1)
!179 = !DILocation(line: 79, column: 52, scope: !121, atomGroup: 69, atomRank: 2)
!180 = !DILocation(line: 79, column: 18, scope: !121, atomGroup: 69, atomRank: 1)
!181 = !DILocation(line: 80, column: 15, scope: !121, atomGroup: 70, atomRank: 2)
!182 = !DILocation(line: 81, column: 18, scope: !121, atomGroup: 71, atomRank: 1)
!183 = !DILocation(line: 82, column: 52, scope: !121, atomGroup: 72, atomRank: 2)
!184 = !DILocation(line: 82, column: 18, scope: !121, atomGroup: 72, atomRank: 1)
!185 = !DILocation(line: 83, column: 15, scope: !121, atomGroup: 73, atomRank: 2)
!186 = !DILocation(line: 62, column: 35, scope: !122, atomGroup: 74, atomRank: 2)
!187 = !DILocation(line: 62, column: 27, scope: !122, atomGroup: 75, atomRank: 1)
!188 = !DILocation(line: 62, column: 9, scope: !118, atomGroup: 76, atomRank: 1)
!189 = !DILocation(line: 88, column: 1, scope: !38, atomGroup: 54, atomRank: 1)
!190 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !191, file: !191, line: 121, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!192 = !DISubroutineType(types: !193)
!193 = !{null}
!194 = !DISubprogram(name: "Dma_BeginDirect", scope: !195, file: !195, line: 125, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!196 = !DISubroutineType(types: !197)
!197 = !{!198}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!199 = !DISubprogram(name: "Dma_EndDirect", scope: !195, file: !195, line: 126, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !198}
!202 = !DISubprogram(name: "TexFile_UploadOne", scope: !15, file: !15, line: 7, type: !39, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!203 = !DISubprogram(name: "Dma_AddTexFlush", scope: !195, file: !195, line: 146, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!204 = distinct !DISubprogram(name: "Sprite_DrawList", scope: !15, file: !15, line: 91, type: !205, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !226, keyInstructions: true)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !41, !20, !20, !207}
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !208, size: 64)
!208 = !DIDerivedType(tag: DW_TAG_typedef, name: "LoadSprite", file: !209, line: 47, baseType: !210)
!209 = !DIFile(filename: "include/sys/loading.h", directory: "/src")
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LoadSprite", file: !209, line: 32, size: 448, elements: !211)
!211 = !{!212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !210, file: !209, line: 33, baseType: !20, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !210, file: !209, line: 34, baseType: !20, size: 32, offset: 32)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !210, file: !209, line: 35, baseType: !20, size: 32, offset: 64)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !210, file: !209, line: 36, baseType: !20, size: 32, offset: 96)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !210, file: !209, line: 37, baseType: !20, size: 32, offset: 128)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !210, file: !209, line: 38, baseType: !20, size: 32, offset: 160)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !210, file: !209, line: 39, baseType: !20, size: 32, offset: 192)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !210, file: !209, line: 40, baseType: !20, size: 32, offset: 224)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !210, file: !209, line: 41, baseType: !20, size: 32, offset: 256)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !210, file: !209, line: 42, baseType: !20, size: 32, offset: 288)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !210, file: !209, line: 43, baseType: !20, size: 32, offset: 320)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !210, file: !209, line: 44, baseType: !20, size: 32, offset: 352)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !210, file: !209, line: 45, baseType: !20, size: 32, offset: 384)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !210, file: !209, line: 46, baseType: !20, size: 32, offset: 416)
!226 = !{!227, !228, !229, !230, !231, !232, !233}
!227 = !DILocalVariable(name: "res", arg: 1, scope: !204, file: !15, line: 91, type: !41)
!228 = !DILocalVariable(name: "x", arg: 2, scope: !204, file: !15, line: 91, type: !20)
!229 = !DILocalVariable(name: "y", arg: 3, scope: !204, file: !15, line: 91, type: !20)
!230 = !DILocalVariable(name: "list", arg: 4, scope: !204, file: !15, line: 91, type: !207)
!231 = !DILocalVariable(name: "p", scope: !204, file: !15, line: 92, type: !74)
!232 = !DILocalVariable(name: "i", scope: !204, file: !15, line: 93, type: !20)
!233 = !DILocalVariable(name: "spr", scope: !234, file: !15, line: 114, type: !236)
!234 = distinct !DILexicalBlock(scope: !235, file: !15, line: 113, column: 44)
!235 = distinct !DILexicalBlock(scope: !204, file: !15, line: 113, column: 5)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !208, size: 32)
!237 = !DILocation(line: 0, scope: !204)
!238 = !DILocation(line: 95, column: 15, scope: !239)
!239 = distinct !DILexicalBlock(scope: !204, file: !15, line: 95, column: 9)
!240 = !DILocation(line: 95, column: 17, scope: !239, atomGroup: 1, atomRank: 2)
!241 = !DILocation(line: 95, column: 17, scope: !239, atomGroup: 1, atomRank: 1)
!242 = !DILocation(line: 98, column: 5, scope: !204)
!243 = !DILocation(line: 99, column: 9, scope: !204, atomGroup: 3, atomRank: 3)
!244 = !DILocation(line: 99, column: 9, scope: !204, atomGroup: 3, atomRank: 2)
!245 = !DILocation(line: 100, column: 10, scope: !204, atomGroup: 4, atomRank: 1)
!246 = !DILocation(line: 101, column: 5, scope: !204)
!247 = !DILocation(line: 101, column: 10, scope: !204, atomGroup: 5, atomRank: 1)
!248 = !DILocation(line: 102, column: 7, scope: !204, atomGroup: 6, atomRank: 2)
!249 = !DILocation(line: 103, column: 10, scope: !204, atomGroup: 7, atomRank: 1)
!250 = !DILocation(line: 104, column: 5, scope: !204)
!251 = !DILocation(line: 104, column: 10, scope: !204, atomGroup: 8, atomRank: 1)
!252 = !DILocation(line: 105, column: 7, scope: !204, atomGroup: 9, atomRank: 2)
!253 = !DILocation(line: 106, column: 10, scope: !204, atomGroup: 10, atomRank: 1)
!254 = !DILocation(line: 107, column: 5, scope: !204)
!255 = !DILocation(line: 107, column: 10, scope: !204, atomGroup: 11, atomRank: 1)
!256 = !DILocation(line: 108, column: 7, scope: !204, atomGroup: 12, atomRank: 2)
!257 = !DILocation(line: 109, column: 10, scope: !204, atomGroup: 13, atomRank: 1)
!258 = !DILocation(line: 110, column: 5, scope: !204)
!259 = !DILocation(line: 110, column: 10, scope: !204, atomGroup: 14, atomRank: 1)
!260 = !DILocation(line: 111, column: 7, scope: !204, atomGroup: 15, atomRank: 2)
!261 = !DILocation(line: 112, column: 19, scope: !204)
!262 = !DILocation(line: 112, column: 5, scope: !204)
!263 = !DILocation(line: 113, column: 27, scope: !235)
!264 = !DILocation(line: 113, column: 33, scope: !235)
!265 = !DILocation(line: 113, column: 17, scope: !235)
!266 = !DILocation(line: 113, column: 5, scope: !204, atomGroup: 81, atomRank: 1)
!267 = !DILocation(line: 114, column: 43, scope: !234, atomGroup: 19, atomRank: 2)
!268 = !DILocation(line: 0, scope: !234)
!269 = !DILocation(line: 116, column: 18, scope: !270)
!270 = distinct !DILexicalBlock(scope: !234, file: !15, line: 116, column: 13)
!271 = !DILocation(line: 116, column: 24, scope: !270)
!272 = !DILocation(line: 116, column: 24, scope: !270, atomGroup: 20, atomRank: 2)
!273 = !DILocation(line: 116, column: 24, scope: !270, atomGroup: 20, atomRank: 1)
!274 = !DILocation(line: 117, column: 21, scope: !275, atomGroup: 21, atomRank: 1)
!275 = distinct !DILexicalBlock(scope: !276, file: !15, line: 117, column: 17)
!276 = distinct !DILexicalBlock(scope: !270, file: !15, line: 116, column: 29)
!277 = !DILocation(line: 118, column: 45, scope: !278)
!278 = distinct !DILexicalBlock(scope: !275, file: !15, line: 117, column: 27)
!279 = !DILocation(line: 118, column: 63, scope: !278)
!280 = !DILocation(line: 118, column: 58, scope: !278)
!281 = !DILocation(line: 118, column: 77, scope: !278)
!282 = !DILocation(line: 118, column: 84, scope: !278)
!283 = !DILocation(line: 118, column: 17, scope: !278)
!284 = !DILocation(line: 119, column: 17, scope: !278)
!285 = !DILocation(line: 120, column: 13, scope: !278)
!286 = !DILocation(line: 121, column: 17, scope: !276, atomGroup: 22, atomRank: 3)
!287 = !DILocation(line: 121, column: 17, scope: !276, atomGroup: 22, atomRank: 2)
!288 = !DILocation(line: 122, column: 18, scope: !276, atomGroup: 23, atomRank: 1)
!289 = !DILocation(line: 123, column: 13, scope: !276)
!290 = !DILocation(line: 123, column: 18, scope: !276, atomGroup: 24, atomRank: 1)
!291 = !DILocation(line: 124, column: 15, scope: !276, atomGroup: 25, atomRank: 2)
!292 = !DILocation(line: 125, column: 30, scope: !276)
!293 = !DILocation(line: 125, column: 20, scope: !276)
!294 = !DILocation(line: 125, column: 45, scope: !276)
!295 = !DILocation(line: 125, column: 35, scope: !276)
!296 = !DILocation(line: 125, column: 47, scope: !276)
!297 = !DILocation(line: 125, column: 32, scope: !276)
!298 = !DILocation(line: 125, column: 66, scope: !276)
!299 = !DILocation(line: 125, column: 56, scope: !276)
!300 = !DILocation(line: 125, column: 68, scope: !276)
!301 = !DILocation(line: 125, column: 53, scope: !276)
!302 = !DILocation(line: 125, column: 88, scope: !276)
!303 = !DILocation(line: 125, column: 78, scope: !276)
!304 = !DILocation(line: 125, column: 90, scope: !276)
!305 = !DILocation(line: 125, column: 75, scope: !276, atomGroup: 26, atomRank: 2)
!306 = !DILocation(line: 125, column: 18, scope: !276, atomGroup: 26, atomRank: 1)
!307 = !DILocation(line: 126, column: 13, scope: !276)
!308 = !DILocation(line: 126, column: 18, scope: !276, atomGroup: 27, atomRank: 1)
!309 = !DILocation(line: 127, column: 15, scope: !276, atomGroup: 28, atomRank: 2)
!310 = !DILocation(line: 128, column: 23, scope: !311)
!311 = distinct !DILexicalBlock(scope: !276, file: !15, line: 128, column: 17)
!312 = !DILocation(line: 128, column: 29, scope: !311)
!313 = !DILocation(line: 128, column: 29, scope: !311, atomGroup: 29, atomRank: 2)
!314 = !DILocation(line: 128, column: 34, scope: !311, atomGroup: 29, atomRank: 1)
!315 = !DILocation(line: 132, column: 29, scope: !316)
!316 = distinct !DILexicalBlock(scope: !311, file: !15, line: 131, column: 20)
!317 = !DILocation(line: 132, column: 38, scope: !316)
!318 = !DILocation(line: 132, column: 24, scope: !316)
!319 = !DILocation(line: 132, column: 43, scope: !316)
!320 = !DILocation(line: 132, column: 76, scope: !316)
!321 = !DILocation(line: 132, column: 83, scope: !316)
!322 = !DILocation(line: 132, column: 51, scope: !316)
!323 = !DILocation(line: 132, column: 93, scope: !316)
!324 = !DILocation(line: 132, column: 100, scope: !316, atomGroup: 33, atomRank: 2)
!325 = !DILocation(line: 0, scope: !311)
!326 = !DILocation(line: 136, column: 15, scope: !276, atomGroup: 35, atomRank: 2)
!327 = !DILocation(line: 137, column: 26, scope: !276)
!328 = !DILocation(line: 137, column: 29, scope: !276)
!329 = !DILocation(line: 137, column: 20, scope: !276)
!330 = !DILocation(line: 137, column: 49, scope: !276)
!331 = !DILocation(line: 137, column: 52, scope: !276)
!332 = !DILocation(line: 137, column: 38, scope: !276)
!333 = !DILocation(line: 137, column: 58, scope: !276)
!334 = !DILocation(line: 137, column: 35, scope: !276, atomGroup: 36, atomRank: 2)
!335 = !DILocation(line: 137, column: 18, scope: !276, atomGroup: 36, atomRank: 1)
!336 = !DILocation(line: 138, column: 28, scope: !276)
!337 = !DILocation(line: 138, column: 31, scope: !276)
!338 = !DILocation(line: 138, column: 36, scope: !276)
!339 = !DILocation(line: 138, column: 42, scope: !276)
!340 = !DILocation(line: 138, column: 20, scope: !276)
!341 = !DILocation(line: 138, column: 80, scope: !276)
!342 = !DILocation(line: 138, column: 83, scope: !276)
!343 = !DILocation(line: 138, column: 88, scope: !276)
!344 = !DILocation(line: 138, column: 94, scope: !276)
!345 = !DILocation(line: 138, column: 55, scope: !276)
!346 = !DILocation(line: 138, column: 104, scope: !276)
!347 = !DILocation(line: 138, column: 52, scope: !276, atomGroup: 37, atomRank: 2)
!348 = !DILocation(line: 138, column: 13, scope: !276)
!349 = !DILocation(line: 138, column: 18, scope: !276, atomGroup: 37, atomRank: 1)
!350 = !DILocation(line: 139, column: 15, scope: !276, atomGroup: 38, atomRank: 2)
!351 = !DILocation(line: 140, column: 26, scope: !276)
!352 = !DILocation(line: 140, column: 29, scope: !276)
!353 = !DILocation(line: 140, column: 20, scope: !276)
!354 = !DILocation(line: 140, column: 49, scope: !276)
!355 = !DILocation(line: 140, column: 52, scope: !276)
!356 = !DILocation(line: 140, column: 38, scope: !276)
!357 = !DILocation(line: 140, column: 58, scope: !276)
!358 = !DILocation(line: 140, column: 35, scope: !276, atomGroup: 39, atomRank: 2)
!359 = !DILocation(line: 140, column: 18, scope: !276, atomGroup: 39, atomRank: 1)
!360 = !DILocation(line: 141, column: 28, scope: !276)
!361 = !DILocation(line: 141, column: 31, scope: !276)
!362 = !DILocation(line: 141, column: 36, scope: !276)
!363 = !DILocation(line: 141, column: 42, scope: !276)
!364 = !DILocation(line: 141, column: 20, scope: !276)
!365 = !DILocation(line: 141, column: 80, scope: !276)
!366 = !DILocation(line: 141, column: 83, scope: !276)
!367 = !DILocation(line: 141, column: 88, scope: !276)
!368 = !DILocation(line: 141, column: 94, scope: !276)
!369 = !DILocation(line: 141, column: 55, scope: !276)
!370 = !DILocation(line: 141, column: 104, scope: !276)
!371 = !DILocation(line: 141, column: 52, scope: !276, atomGroup: 40, atomRank: 2)
!372 = !DILocation(line: 141, column: 13, scope: !276)
!373 = !DILocation(line: 141, column: 18, scope: !276, atomGroup: 40, atomRank: 1)
!374 = !DILocation(line: 142, column: 15, scope: !276, atomGroup: 41, atomRank: 2)
!375 = !DILocation(line: 143, column: 27, scope: !276)
!376 = !DILocation(line: 143, column: 13, scope: !276)
!377 = !DILocation(line: 144, column: 9, scope: !276)
!378 = !DILocation(line: 113, column: 40, scope: !235, atomGroup: 42, atomRank: 2)
!379 = !DILocation(line: 113, column: 19, scope: !235)
!380 = !DILocation(line: 113, column: 5, scope: !204, atomGroup: 18, atomRank: 1)
!381 = distinct !{!381, !382, !383}
!382 = !DILocation(line: 113, column: 5, scope: !204)
!383 = !DILocation(line: 145, column: 5, scope: !204)
!384 = !DILocation(line: 146, column: 1, scope: !204, atomGroup: 44, atomRank: 1)
!385 = distinct !DISubprogram(name: "Sprite_Stub126B08", scope: !15, file: !15, line: 149, type: !386, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!386 = !DISubroutineType(types: !387)
!387 = !{!20}
!388 = !DILocation(line: 150, column: 5, scope: !385, atomGroup: 1, atomRank: 1)
!389 = distinct !DISubprogram(name: "Sprite_SetScissor", scope: !15, file: !15, line: 154, type: !390, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !392, keyInstructions: true)
!390 = !DISubroutineType(types: !391)
!391 = !{null, !20, !20, !20, !20}
!392 = !{!393, !394, !395, !396, !397, !398, !399, !401, !402, !403}
!393 = !DILocalVariable(name: "x0", arg: 1, scope: !389, file: !15, line: 154, type: !20)
!394 = !DILocalVariable(name: "x1", arg: 2, scope: !389, file: !15, line: 154, type: !20)
!395 = !DILocalVariable(name: "y0", arg: 3, scope: !389, file: !15, line: 154, type: !20)
!396 = !DILocalVariable(name: "y1", arg: 4, scope: !389, file: !15, line: 154, type: !20)
!397 = !DILocalVariable(name: "bottom", scope: !389, file: !15, line: 155, type: !20)
!398 = !DILocalVariable(name: "right", scope: !389, file: !15, line: 156, type: !20)
!399 = !DILocalVariable(name: "__r2l1", scope: !400, file: !15, line: 158, type: !20)
!400 = distinct !DILexicalBlock(scope: !389, file: !15, line: 158, column: 6)
!401 = !DILocalVariable(name: "__r2l2", scope: !400, file: !15, line: 158, type: !20)
!402 = !DILocalVariable(name: "__r2l3", scope: !400, file: !15, line: 158, type: !20)
!403 = !DILocalVariable(name: "__r2l4", scope: !400, file: !15, line: 158, type: !20)
!404 = !DILocation(line: 0, scope: !389)
!405 = !DILocation(line: 155, column: 22, scope: !389, atomGroup: 2, atomRank: 2)
!406 = !DILocation(line: 155, column: 18, scope: !389, atomGroup: 2, atomRank: 1)
!407 = !DILocation(line: 156, column: 21, scope: !389, atomGroup: 4, atomRank: 2)
!408 = !DILocation(line: 156, column: 17, scope: !389, atomGroup: 4, atomRank: 1)
!409 = !DILocation(line: 0, scope: !400)
!410 = !DILocation(line: 158, column: 151, scope: !400)
!411 = !DILocation(line: 159, column: 1, scope: !389, atomGroup: 9, atomRank: 1)
!412 = !DISubprogram(name: "Dma_AddScissor", scope: !195, file: !195, line: 149, type: !390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
