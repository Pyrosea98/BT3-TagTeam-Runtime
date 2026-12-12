; ModuleID = '/src/src/sys/fade.c'
source_filename = "/src/src/sys/fade.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Fade = type { [4 x float], [4 x float], [4 x float], [4 x float], %struct.Ramp, i32, i32 }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.FadeColors = type { [4 x float], [4 x float] }

@gFade = external global [3 x %struct.Fade], align 16
@gFadeColors = external global [3 x %struct.FadeColors], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_DrawRect(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !18 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !56
    #dbg_assign(i1 poison, !52, !DIExpression(), !56, ptr %2, !DIExpression(), !57)
    #dbg_value(ptr %0, !51, !DIExpression(), !57)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !58
  %3 = tail call ptr @Dma_BeginDirect() #9, !dbg !59
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !60
  store ptr addrspace(271) %4, ptr %2, align 4, !dbg !61, !DIAssignID !62
    #dbg_assign(ptr addrspace(271) %4, !52, !DIExpression(), !62, ptr %2, !DIExpression(), !57)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %2) #9, !dbg !63
  %5 = load float, ptr %0, align 4, !dbg !64
  %6 = fptoui float %5 to i32, !dbg !65
  %7 = and i32 %6, 255, !dbg !66
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !67
  %9 = load float, ptr %8, align 4, !dbg !67
  %10 = fptoui float %9 to i32, !dbg !68
  %11 = shl i32 %10, 8, !dbg !69
  %12 = and i32 %11, 65280, !dbg !69
  %13 = or disjoint i32 %12, %7, !dbg !70
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !71
  %15 = load float, ptr %14, align 4, !dbg !71
  %16 = fptoui float %15 to i32, !dbg !72
  %17 = shl i32 %16, 16, !dbg !73
  %18 = and i32 %17, 16711680, !dbg !73
  %19 = or disjoint i32 %13, %18, !dbg !74
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !75
  %21 = load float, ptr %20, align 4, !dbg !75
  %22 = fptoui float %21 to i32, !dbg !76
  %23 = shl i32 %22, 24, !dbg !77
  %24 = or disjoint i32 %19, %23, !dbg !78
    #dbg_value(i32 %24, !54, !DIExpression(), !57)
  %25 = load ptr addrspace(271), ptr %2, align 4, !dbg !79
  store i64 1152921504606846980, ptr addrspace(271) %25, align 8, !dbg !80
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !81
  store i64 14, ptr addrspace(271) %26, align 8, !dbg !82
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !83
    #dbg_assign(ptr addrspace(271) %27, !52, !DIExpression(), !84, ptr %2, !DIExpression(), !57)
  store i64 196608, ptr addrspace(271) %27, align 8, !dbg !85
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24, !dbg !86
  store i64 71, ptr addrspace(271) %28, align 8, !dbg !87
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 32, !dbg !88
    #dbg_assign(ptr addrspace(271) %29, !52, !DIExpression(), !89, ptr %2, !DIExpression(), !57)
  store i64 5117051104, ptr addrspace(271) %29, align 8, !dbg !90
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 40, !dbg !91
  store i64 78, ptr addrspace(271) %30, align 8, !dbg !92
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !93
    #dbg_assign(ptr addrspace(271) %31, !52, !DIExpression(), !94, ptr %2, !DIExpression(), !57)
  store i64 70, ptr addrspace(271) %31, align 8, !dbg !95
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 56, !dbg !96
  store i64 0, ptr addrspace(271) %32, align 8, !dbg !97
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !98
    #dbg_assign(ptr addrspace(271) %33, !52, !DIExpression(), !99, ptr %2, !DIExpression(), !57)
  %34 = zext i32 %24 to i64, !dbg !100
  %35 = or disjoint i64 %34, 4575657221408423936, !dbg !101
  store i64 %35, ptr addrspace(271) %33, align 8, !dbg !102
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 72, !dbg !103
  store i64 1, ptr addrspace(271) %36, align 8, !dbg !104
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 80, !dbg !105
    #dbg_assign(ptr addrspace(271) %37, !52, !DIExpression(), !106, ptr %2, !DIExpression(), !57)
  store i64 2594073385365438480, ptr addrspace(271) %37, align 8, !dbg !107
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 88, !dbg !108
  store i64 85, ptr addrspace(271) %38, align 8, !dbg !109
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 96, !dbg !110
    #dbg_assign(ptr addrspace(271) %39, !52, !DIExpression(), !111, ptr %2, !DIExpression(), !57)
    #dbg_value(i32 0, !55, !DIExpression(), !57)
    #dbg_value(i32 0, !55, !DIExpression(), !57)
    #dbg_value(i64 0, !55, !DIExpression(), !57)
  store i64 1912631296, ptr addrspace(271) %39, align 8, !dbg !112
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 104, !dbg !115
  store i64 2382393856, ptr addrspace(271) %40, align 8, !dbg !116
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 112, !dbg !117
    #dbg_assign(ptr addrspace(271) %41, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 1, !55, !DIExpression(), !57)
  store i64 1912631808, ptr addrspace(271) %41, align 8, !dbg !119
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 120, !dbg !115
  store i64 2382394368, ptr addrspace(271) %42, align 8, !dbg !120
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !121
    #dbg_assign(ptr addrspace(271) %43, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 2, !55, !DIExpression(), !57)
  store i64 1912632320, ptr addrspace(271) %43, align 8, !dbg !122
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 136, !dbg !115
  store i64 2382394880, ptr addrspace(271) %44, align 8, !dbg !123
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 144, !dbg !124
    #dbg_assign(ptr addrspace(271) %45, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 3, !55, !DIExpression(), !57)
  store i64 1912632832, ptr addrspace(271) %45, align 8, !dbg !125
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 152, !dbg !115
  store i64 2382395392, ptr addrspace(271) %46, align 8, !dbg !126
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 160, !dbg !127
    #dbg_assign(ptr addrspace(271) %47, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 4, !55, !DIExpression(), !57)
  store i64 1912633344, ptr addrspace(271) %47, align 8, !dbg !128
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 168, !dbg !115
  store i64 2382395904, ptr addrspace(271) %48, align 8, !dbg !129
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 176, !dbg !130
    #dbg_assign(ptr addrspace(271) %49, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 5, !55, !DIExpression(), !57)
  store i64 1912633856, ptr addrspace(271) %49, align 8, !dbg !131
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 184, !dbg !115
  store i64 2382396416, ptr addrspace(271) %50, align 8, !dbg !132
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 192, !dbg !133
    #dbg_assign(ptr addrspace(271) %51, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 6, !55, !DIExpression(), !57)
  store i64 1912634368, ptr addrspace(271) %51, align 8, !dbg !134
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 200, !dbg !115
  store i64 2382396928, ptr addrspace(271) %52, align 8, !dbg !135
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 208, !dbg !136
    #dbg_assign(ptr addrspace(271) %53, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 7, !55, !DIExpression(), !57)
  store i64 1912634880, ptr addrspace(271) %53, align 8, !dbg !137
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 216, !dbg !115
  store i64 2382397440, ptr addrspace(271) %54, align 8, !dbg !138
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 224, !dbg !139
    #dbg_assign(ptr addrspace(271) %55, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 8, !55, !DIExpression(), !57)
  store i64 1912635392, ptr addrspace(271) %55, align 8, !dbg !140
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 232, !dbg !115
  store i64 2382397952, ptr addrspace(271) %56, align 8, !dbg !141
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 240, !dbg !142
    #dbg_assign(ptr addrspace(271) %57, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 9, !55, !DIExpression(), !57)
  store i64 1912635904, ptr addrspace(271) %57, align 8, !dbg !143
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 248, !dbg !115
  store i64 2382398464, ptr addrspace(271) %58, align 8, !dbg !144
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 256, !dbg !145
    #dbg_assign(ptr addrspace(271) %59, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 10, !55, !DIExpression(), !57)
  store i64 1912636416, ptr addrspace(271) %59, align 8, !dbg !146
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 264, !dbg !115
  store i64 2382398976, ptr addrspace(271) %60, align 8, !dbg !147
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 272, !dbg !148
    #dbg_assign(ptr addrspace(271) %61, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 11, !55, !DIExpression(), !57)
  store i64 1912636928, ptr addrspace(271) %61, align 8, !dbg !149
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 280, !dbg !115
  store i64 2382399488, ptr addrspace(271) %62, align 8, !dbg !150
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 288, !dbg !151
    #dbg_assign(ptr addrspace(271) %63, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 12, !55, !DIExpression(), !57)
  store i64 1912637440, ptr addrspace(271) %63, align 8, !dbg !152
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 296, !dbg !115
  store i64 2382400000, ptr addrspace(271) %64, align 8, !dbg !153
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 304, !dbg !154
    #dbg_assign(ptr addrspace(271) %65, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 13, !55, !DIExpression(), !57)
  store i64 1912637952, ptr addrspace(271) %65, align 8, !dbg !155
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 312, !dbg !115
  store i64 2382400512, ptr addrspace(271) %66, align 8, !dbg !156
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 320, !dbg !157
    #dbg_assign(ptr addrspace(271) %67, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 14, !55, !DIExpression(), !57)
  store i64 1912638464, ptr addrspace(271) %67, align 8, !dbg !158
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 328, !dbg !115
  store i64 2382401024, ptr addrspace(271) %68, align 8, !dbg !159
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 336, !dbg !160
    #dbg_assign(ptr addrspace(271) %69, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 15, !55, !DIExpression(), !57)
  store i64 1912638976, ptr addrspace(271) %69, align 8, !dbg !161
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 344, !dbg !115
  store i64 2382401536, ptr addrspace(271) %70, align 8, !dbg !162
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 352, !dbg !163
    #dbg_assign(ptr addrspace(271) %71, !52, !DIExpression(), !118, ptr %2, !DIExpression(), !57)
    #dbg_value(i64 16, !55, !DIExpression(), !57)
  store ptr addrspace(271) %71, ptr %2, align 4, !dbg !164, !DIAssignID !118
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !165
  call void @Dma_EndDirect(ptr noundef %72) #9, !dbg !166
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !167
  ret void, !dbg !168
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !169 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local void @Gfx_PutDefaultEnv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FadeSlot_Reset(ptr noundef initializes((88, 92)) %0) local_unnamed_addr #0 !dbg !181 {
    #dbg_value(ptr %0, !183, !DIExpression(), !184)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !185
  store i32 0, ptr %2, align 4, !dbg !186
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !187
  tail call void @Ramp_Stop(ptr noundef nonnull %3) #9, !dbg !188
  ret void, !dbg !189
}

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local void @Ramp_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @FadeSlot_SetPause(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !194 {
    #dbg_value(ptr %0, !198, !DIExpression(), !200)
    #dbg_value(i32 %1, !199, !DIExpression(), !200)
    #dbg_value(ptr %0, !201, !DIExpression(), !206)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !209
  %4 = load i32, ptr %3, align 4, !dbg !209
  %5 = icmp eq i32 %4, 0, !dbg !210
  br i1 %5, label %11, label %6, !dbg !211

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 0, !dbg !212
  %8 = and i32 %4, -9, !dbg !215
  %9 = select i1 %7, i32 0, i32 8, !dbg !215
  %10 = or disjoint i32 %8, %9, !dbg !215
  store i32 %10, ptr %3, align 4, !dbg !216
  br label %11, !dbg !217

11:                                               ; preds = %6, %2
  ret void, !dbg !217
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @FadeSlot_IsActive(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !202 {
    #dbg_value(ptr %0, !201, !DIExpression(), !218)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !219
  %3 = load i32, ptr %2, align 4, !dbg !219
  %4 = icmp ne i32 %3, 0, !dbg !220
  %5 = zext i1 %4 to i32, !dbg !221
  ret i32 %5, !dbg !222
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FadeSlot_CalcColor(ptr noundef %0) local_unnamed_addr #0 !dbg !223 {
    #dbg_value(ptr %0, !225, !DIExpression(), !226)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !227
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !228
  %4 = load float, ptr %3, align 4, !dbg !228
  tail call void @Vec4_Scale(ptr noundef %0, ptr noundef nonnull %2, float noundef %4) #9, !dbg !229
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !230
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %5) #9, !dbg !231
  ret void, !dbg !232
}

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @FadeSlot_IsPaused(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !240 {
    #dbg_value(ptr %0, !242, !DIExpression(), !243)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !244
  %3 = load i32, ptr %2, align 4, !dbg !244
  %4 = lshr i32 %3, 3, !dbg !245
  %5 = and i32 %4, 1, !dbg !246
  ret i32 %5, !dbg !247
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @FadeSlot_IsDone(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !248 {
    #dbg_value(ptr %0, !250, !DIExpression(), !252)
    #dbg_value(i32 0, !251, !DIExpression(), !252)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !253
  %3 = load i32, ptr %2, align 4, !dbg !253
  %4 = and i32 %3, 4, !dbg !255
  %5 = icmp ne i32 %4, 0, !dbg !256
  %6 = icmp eq i32 %3, 0
  %7 = or i1 %6, %5, !dbg !257
  %8 = zext i1 %7 to i32, !dbg !257
    #dbg_value(i32 %8, !251, !DIExpression(), !252)
  ret i32 %8, !dbg !258
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FadeSlot_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !259 {
    #dbg_value(ptr %0, !261, !DIExpression(), !262)
    #dbg_value(ptr %0, !201, !DIExpression(), !263)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !266
  %3 = load i32, ptr %2, align 4, !dbg !266
  %4 = icmp ne i32 %3, 0, !dbg !267
  %5 = and i32 %3, 8
  %6 = icmp eq i32 %5, 0
  %7 = and i1 %4, %6, !dbg !268
  br i1 %7, label %8, label %30, !dbg !268

8:                                                ; preds = %1
    #dbg_value(ptr %0, !225, !DIExpression(), !269)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !272
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !273
  %11 = load float, ptr %10, align 4, !dbg !273
  tail call void @Vec4_Scale(ptr noundef nonnull %0, ptr noundef nonnull %9, float noundef %11) #9, !dbg !274
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !275
  tail call void @Vec4_Add(ptr noundef nonnull %0, ptr noundef nonnull %0, ptr noundef nonnull %12) #9, !dbg !276
  %13 = load i32, ptr %2, align 4, !dbg !277
  %14 = and i32 %13, 4, !dbg !279
  %15 = icmp eq i32 %14, 0, !dbg !280
  br i1 %15, label %23, label %16, !dbg !281

16:                                               ; preds = %8
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !282
  %18 = load float, ptr %17, align 4, !dbg !282
  %19 = fptosi float %18 to i32, !dbg !285
  %20 = icmp eq i32 %19, 0, !dbg !286
  br i1 %20, label %21, label %30, !dbg !287

21:                                               ; preds = %16
    #dbg_value(ptr %0, !183, !DIExpression(), !288)
  store i32 0, ptr %2, align 4, !dbg !291
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !292
  tail call void @Ramp_Stop(ptr noundef nonnull %22) #9, !dbg !293
  br label %30, !dbg !294

23:                                               ; preds = %8
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !295
  %25 = tail call i32 @Ramp_Step(ptr noundef nonnull %24) #9, !dbg !297
  %26 = icmp eq i32 %25, 0, !dbg !298
  br i1 %26, label %30, label %27, !dbg !299

27:                                               ; preds = %23
  %28 = load i32, ptr %2, align 4, !dbg !300
  %29 = or i32 %28, 4, !dbg !302
  store i32 %29, ptr %2, align 4, !dbg !303
  br label %30, !dbg !304

30:                                               ; preds = %21, %16, %27, %23, %1
  ret void, !dbg !305
}

; Function Attrs: noimplicitfloat
declare !dbg !306 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FadeSlot_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !309 {
    #dbg_value(ptr %0, !311, !DIExpression(), !312)
    #dbg_value(ptr %0, !201, !DIExpression(), !313)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !316
  %3 = load i32, ptr %2, align 4, !dbg !316
  %4 = icmp eq i32 %3, 0, !dbg !317
  br i1 %4, label %6, label %5, !dbg !318

5:                                                ; preds = %1
  tail call void @Fade_DrawRect(ptr noundef nonnull %0) #10, !dbg !319
  br label %6, !dbg !321

6:                                                ; preds = %5, %1
  ret void, !dbg !322
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_Init() local_unnamed_addr #0 !dbg !323 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gFade, i32 noundef 0, i32 noundef 96) #9, !dbg !326
    #dbg_value(i32 0, !327, !DIExpression(), !330)
    #dbg_value(i64 0, !327, !DIExpression(), !330)
    #dbg_value(ptr @gFade, !183, !DIExpression(), !332)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 88), align 8, !dbg !336
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 64)) #9, !dbg !337
    #dbg_value(i64 1, !327, !DIExpression(), !330)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 96), !183, !DIExpression(), !332)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 184), align 8, !dbg !338
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 160)) #9, !dbg !337
    #dbg_value(i64 2, !327, !DIExpression(), !330)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !183, !DIExpression(), !332)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 280), align 8, !dbg !339
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 256)) #9, !dbg !337
    #dbg_value(i64 3, !327, !DIExpression(), !330)
  ret void, !dbg !340
}

; Function Attrs: noimplicitfloat
declare !dbg !341 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_ResetAll() local_unnamed_addr #0 !dbg !328 {
    #dbg_value(i32 0, !327, !DIExpression(), !345)
    #dbg_value(i64 0, !327, !DIExpression(), !345)
    #dbg_value(ptr @gFade, !183, !DIExpression(), !346)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 88), align 8, !dbg !348
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 64)) #9, !dbg !349
    #dbg_value(i64 1, !327, !DIExpression(), !345)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 96), !183, !DIExpression(), !346)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 184), align 8, !dbg !350
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 160)) #9, !dbg !349
    #dbg_value(i64 2, !327, !DIExpression(), !345)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !183, !DIExpression(), !346)
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 280), align 8, !dbg !351
  tail call void @Ramp_Stop(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 256)) #9, !dbg !349
    #dbg_value(i64 3, !327, !DIExpression(), !345)
  ret void, !dbg !352
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Fade_Term() local_unnamed_addr #5 !dbg !353 {
  ret void, !dbg !354
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_Reset(i32 noundef %0) local_unnamed_addr #0 !dbg !355 {
    #dbg_value(i32 %0, !359, !DIExpression(), !360)
  %2 = sext i32 %0 to i64, !dbg !361
  %3 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %2, !dbg !361
    #dbg_value(ptr %3, !183, !DIExpression(), !362)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !364
  store i32 0, ptr %4, align 8, !dbg !365
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !366
  tail call void @Ramp_Stop(ptr noundef nonnull %5) #9, !dbg !367
  ret void, !dbg !368
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Fade_PauseAll(i32 noundef %0) local_unnamed_addr #6 !dbg !369 {
    #dbg_value(i32 %0, !371, !DIExpression(), !373)
    #dbg_value(i32 0, !372, !DIExpression(), !373)
  %2 = icmp eq i32 %0, 0
  %3 = select i1 %2, i32 0, i32 8
    #dbg_value(i64 0, !372, !DIExpression(), !373)
    #dbg_value(ptr @gFade, !198, !DIExpression(), !374)
    #dbg_value(i32 %0, !199, !DIExpression(), !374)
    #dbg_value(ptr @gFade, !201, !DIExpression(), !378)
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 88), align 8, !dbg !380
  %5 = icmp eq i32 %4, 0, !dbg !381
  br i1 %5, label %9, label %6, !dbg !382

6:                                                ; preds = %1
  %7 = and i32 %4, -9, !dbg !383
  %8 = or disjoint i32 %7, %3, !dbg !383
  store i32 %8, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 88), align 8, !dbg !384
  br label %9, !dbg !385

9:                                                ; preds = %1, %6
    #dbg_value(i64 1, !372, !DIExpression(), !373)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 96), !198, !DIExpression(), !374)
    #dbg_value(i32 %0, !199, !DIExpression(), !374)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 96), !201, !DIExpression(), !378)
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 184), align 8, !dbg !380
  %11 = icmp eq i32 %10, 0, !dbg !386
  br i1 %11, label %15, label %12, !dbg !387

12:                                               ; preds = %9
  %13 = and i32 %10, -9, !dbg !388
  %14 = or disjoint i32 %13, %3, !dbg !388
  store i32 %14, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 184), align 8, !dbg !384
  br label %15, !dbg !389

15:                                               ; preds = %12, %9
    #dbg_value(i64 2, !372, !DIExpression(), !373)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !198, !DIExpression(), !374)
    #dbg_value(i32 %0, !199, !DIExpression(), !374)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !201, !DIExpression(), !378)
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 280), align 8, !dbg !380
  %17 = icmp eq i32 %16, 0, !dbg !390
  br i1 %17, label %21, label %18, !dbg !391

18:                                               ; preds = %15
  %19 = and i32 %16, -9, !dbg !392
  %20 = or disjoint i32 %19, %3, !dbg !392
  store i32 %20, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 280), align 8, !dbg !384
  br label %21, !dbg !393

21:                                               ; preds = %18, %15
    #dbg_value(i64 3, !372, !DIExpression(), !373)
  ret void, !dbg !394
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Fade_Pause(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !395 {
    #dbg_value(i32 %0, !399, !DIExpression(), !401)
    #dbg_value(i32 %1, !400, !DIExpression(), !401)
  %3 = sext i32 %0 to i64, !dbg !402
  %4 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %3, !dbg !402
    #dbg_value(ptr %4, !198, !DIExpression(), !403)
    #dbg_value(i32 %1, !199, !DIExpression(), !403)
    #dbg_value(ptr %4, !201, !DIExpression(), !405)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 88, !dbg !407
  %6 = load i32, ptr %5, align 8, !dbg !407
  %7 = icmp eq i32 %6, 0, !dbg !408
  br i1 %7, label %13, label %8, !dbg !409

8:                                                ; preds = %2
  %9 = icmp eq i32 %1, 0, !dbg !410
  %10 = and i32 %6, -9, !dbg !411
  %11 = select i1 %9, i32 0, i32 8, !dbg !411
  %12 = or disjoint i32 %10, %11, !dbg !411
  store i32 %12, ptr %5, align 8, !dbg !412
  br label %13, !dbg !413

13:                                               ; preds = %2, %8
  ret void, !dbg !414
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Fade_IsPaused(i32 noundef %0) local_unnamed_addr #7 !dbg !415 {
    #dbg_value(i32 %0, !419, !DIExpression(), !420)
  %2 = sext i32 %0 to i64, !dbg !421
  %3 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %2, !dbg !421
    #dbg_value(ptr %3, !242, !DIExpression(), !422)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !424
  %5 = load i32, ptr %4, align 8, !dbg !424
  %6 = lshr i32 %5, 3, !dbg !425
  %7 = and i32 %6, 1, !dbg !426
  ret i32 %7, !dbg !427
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Fade_IsActive(i32 noundef %0) local_unnamed_addr #7 !dbg !428 {
    #dbg_value(i32 %0, !430, !DIExpression(), !431)
  %2 = sext i32 %0 to i64, !dbg !432
  %3 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %2, !dbg !432
    #dbg_value(ptr %3, !201, !DIExpression(), !433)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !435
  %5 = load i32, ptr %4, align 8, !dbg !435
  %6 = icmp ne i32 %5, 0, !dbg !436
  %7 = zext i1 %6 to i32, !dbg !437
  ret i32 %7, !dbg !438
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Fade_IsDone(i32 noundef %0) local_unnamed_addr #7 !dbg !439 {
    #dbg_value(i32 %0, !441, !DIExpression(), !442)
  %2 = sext i32 %0 to i64, !dbg !443
  %3 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %2, !dbg !443
    #dbg_value(ptr %3, !250, !DIExpression(), !444)
    #dbg_value(i32 0, !251, !DIExpression(), !444)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !446
  %5 = load i32, ptr %4, align 8, !dbg !446
  %6 = and i32 %5, 4, !dbg !447
  %7 = icmp ne i32 %6, 0, !dbg !448
  %8 = icmp eq i32 %5, 0
  %9 = or i1 %8, %7, !dbg !449
  %10 = zext i1 %9 to i32, !dbg !449
    #dbg_value(i32 %10, !251, !DIExpression(), !444)
  ret i32 %10, !dbg !450
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_Start(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !451 {
    #dbg_value(i32 %0, !455, !DIExpression(), !460)
    #dbg_value(i32 %1, !456, !DIExpression(), !460)
    #dbg_value(float %2, !457, !DIExpression(), !460)
  %4 = sext i32 %0 to i64, !dbg !461
  %5 = getelementptr inbounds %struct.Fade, ptr @gFade, i64 %4, !dbg !462
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !463
    #dbg_value(ptr addrspace(271) %6, !458, !DIExpression(), !460)
  switch i32 %1, label %23 [
    i32 0, label %7
    i32 1, label %15
  ], !dbg !464

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !465
  store i32 1, ptr addrspace(271) %8, align 4, !dbg !467
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !468
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !469
  %11 = getelementptr inbounds %struct.FadeColors, ptr @gFadeColors, i64 %4, !dbg !470
  tail call void @Vec4_Copy(ptr noundef %10, ptr noundef nonnull %11) #9, !dbg !471
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !472
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !473
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !474
  tail call void @Vec4_Copy(ptr noundef %13, ptr noundef nonnull %14) #9, !dbg !475
  br label %23, !dbg !476

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !477
  store i32 2, ptr addrspace(271) %16, align 4, !dbg !478
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !479
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !480
  %19 = getelementptr inbounds %struct.FadeColors, ptr @gFadeColors, i64 %4, !dbg !481
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !482
  tail call void @Vec4_Copy(ptr noundef %18, ptr noundef nonnull %20) #9, !dbg !483
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !484
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !485
  tail call void @Vec4_Copy(ptr noundef %22, ptr noundef nonnull %19) #9, !dbg !486
  br label %23, !dbg !487

23:                                               ; preds = %3, %15, %7
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !488
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !489
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !490
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !491
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !492
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !493
  tail call void @Vec4_Sub(ptr noundef %25, ptr noundef %27, ptr noundef %29) #9, !dbg !494
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !495
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !496
  tail call void @Ramp_Start(ptr noundef %31, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !497
  tail call void @FadeSlot_Update(ptr noundef nonnull %5) #10, !dbg !498
  ret void, !dbg !499
}

; Function Attrs: noimplicitfloat
declare !dbg !500 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_UpdateAll() local_unnamed_addr #0 !dbg !507 {
    #dbg_value(i32 0, !509, !DIExpression(), !510)
    #dbg_value(i64 0, !509, !DIExpression(), !510)
  tail call void @FadeSlot_Update(ptr noundef nonnull @gFade) #10, !dbg !511
    #dbg_value(i64 1, !509, !DIExpression(), !510)
  tail call void @FadeSlot_Update(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 96)) #10, !dbg !511
    #dbg_value(i64 2, !509, !DIExpression(), !510)
  tail call void @FadeSlot_Update(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFade, i64 192)) #10, !dbg !511
    #dbg_value(i64 3, !509, !DIExpression(), !510)
  ret void, !dbg !514
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_DrawScreen() local_unnamed_addr #0 !dbg !515 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), !517, !DIExpression(), !518)
    #dbg_value(ptr @gFade, !311, !DIExpression(), !519)
    #dbg_value(ptr @gFade, !201, !DIExpression(), !521)
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 88), align 8, !dbg !523
  %2 = icmp eq i32 %1, 0, !dbg !524
  br i1 %2, label %4, label %3, !dbg !525

3:                                                ; preds = %0
  tail call void @Fade_DrawRect(ptr noundef nonnull @gFade) #10, !dbg !526
  br label %4, !dbg !527

4:                                                ; preds = %0, %3
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96), !517, !DIExpression(), !518)
    #dbg_value(ptr addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96) to ptr), !311, !DIExpression(), !528)
    #dbg_value(ptr addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96) to ptr), !201, !DIExpression(), !530)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96) to ptr), i64 88), align 4, !dbg !532
  %6 = icmp eq i32 %5, 0, !dbg !533
  br i1 %6, label %8, label %7, !dbg !534

7:                                                ; preds = %4
  tail call void @Fade_DrawRect(ptr noundef nonnull readonly addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96) to ptr)) #10, !dbg !535
  br label %8, !dbg !536

8:                                                ; preds = %4, %7
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFade to ptr addrspace(271)), i32 96), !517, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !518)
  ret void, !dbg !537
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Fade_DrawSlot2() local_unnamed_addr #0 !dbg !538 {
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !311, !DIExpression(), !539)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 192), !201, !DIExpression(), !541)
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gFade, i64 280), align 8, !dbg !543
  %2 = icmp eq i32 %1, 0, !dbg !544
  br i1 %2, label %4, label %3, !dbg !545

3:                                                ; preds = %0
  tail call void @Fade_DrawRect(ptr noundef nonnull readonly getelementptr inbounds nuw (i8, ptr @gFade, i64 192)) #10, !dbg !546
  br label %4, !dbg !547

4:                                                ; preds = %0, %3
  ret void, !dbg !548
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/fade.c", directory: "/src")
!2 = !{!3, !6, !8}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !7)
!7 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !9)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "Fade_DrawRect", scope: !19, file: !19, line: 19, type: !20, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !50, keyInstructions: true)
!19 = !DIFile(filename: "src/sys/fade.c", directory: "/src")
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "Fade", file: !24, line: 58, baseType: !25)
!24 = !DIFile(filename: "include/sys/fade.h", directory: "/src")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Fade", file: !24, line: 50, size: 768, elements: !26)
!26 = !{!27, !33, !34, !35, !36, !48, !49}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !25, file: !24, line: 51, baseType: !28, size: 128)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !31)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !30)
!30 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!31 = !{!32}
!32 = !DISubrange(count: 4)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !25, file: !24, line: 52, baseType: !28, size: 128, offset: 128)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "to", scope: !25, file: !24, line: 53, baseType: !28, size: 128, offset: 256)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !25, file: !24, line: 54, baseType: !28, size: 128, offset: 384)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !25, file: !24, line: 55, baseType: !37, size: 192, offset: 512)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "FadeRamp", file: !24, line: 47, baseType: !38)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !39, line: 37, baseType: !40)
!39 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !39, line: 30, size: 192, elements: !41)
!41 = !{!42, !43, !44, !45, !46, !47}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !40, file: !39, line: 31, baseType: !8, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !40, file: !39, line: 32, baseType: !8, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !40, file: !39, line: 33, baseType: !29, size: 32, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !40, file: !39, line: 34, baseType: !29, size: 32, offset: 96)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !40, file: !39, line: 35, baseType: !29, size: 32, offset: 128)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !40, file: !39, line: 36, baseType: !29, size: 32, offset: 160)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !25, file: !24, line: 56, baseType: !8, size: 32, offset: 704)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !25, file: !24, line: 57, baseType: !8, size: 32, offset: 736)
!50 = !{!51, !52, !54, !55}
!51 = !DILocalVariable(name: "fade", arg: 1, scope: !18, file: !19, line: 19, type: !22)
!52 = !DILocalVariable(name: "p", scope: !18, file: !19, line: 20, type: !53)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!54 = !DILocalVariable(name: "rgba", scope: !18, file: !19, line: 21, type: !3)
!55 = !DILocalVariable(name: "i", scope: !18, file: !19, line: 22, type: !8)
!56 = distinct !DIAssignID()
!57 = !DILocation(line: 0, scope: !18)
!58 = !DILocation(line: 20, column: 5, scope: !18)
!59 = !DILocation(line: 24, column: 9, scope: !18, atomGroup: 1, atomRank: 3)
!60 = !DILocation(line: 24, column: 9, scope: !18, atomGroup: 1, atomRank: 2)
!61 = !DILocation(line: 24, column: 7, scope: !18, atomGroup: 1, atomRank: 1)
!62 = distinct !DIAssignID()
!63 = !DILocation(line: 25, column: 5, scope: !18)
!64 = !DILocation(line: 26, column: 18, scope: !18)
!65 = !DILocation(line: 26, column: 13, scope: !18)
!66 = !DILocation(line: 26, column: 33, scope: !18)
!67 = !DILocation(line: 26, column: 50, scope: !18)
!68 = !DILocation(line: 26, column: 45, scope: !18)
!69 = !DILocation(line: 26, column: 73, scope: !18)
!70 = !DILocation(line: 26, column: 41, scope: !18)
!71 = !DILocation(line: 26, column: 88, scope: !18)
!72 = !DILocation(line: 26, column: 83, scope: !18)
!73 = !DILocation(line: 26, column: 111, scope: !18)
!74 = !DILocation(line: 26, column: 79, scope: !18)
!75 = !DILocation(line: 27, column: 18, scope: !18)
!76 = !DILocation(line: 27, column: 13, scope: !18)
!77 = !DILocation(line: 27, column: 33, scope: !18)
!78 = !DILocation(line: 26, column: 118, scope: !18, atomGroup: 2, atomRank: 2)
!79 = !DILocation(line: 28, column: 5, scope: !18)
!80 = !DILocation(line: 28, column: 10, scope: !18, atomGroup: 3, atomRank: 1)
!81 = !DILocation(line: 29, column: 5, scope: !18)
!82 = !DILocation(line: 29, column: 10, scope: !18, atomGroup: 4, atomRank: 1)
!83 = !DILocation(line: 30, column: 7, scope: !18, atomGroup: 5, atomRank: 2)
!84 = distinct !DIAssignID()
!85 = !DILocation(line: 31, column: 10, scope: !18, atomGroup: 6, atomRank: 1)
!86 = !DILocation(line: 32, column: 5, scope: !18)
!87 = !DILocation(line: 32, column: 10, scope: !18, atomGroup: 7, atomRank: 1)
!88 = !DILocation(line: 33, column: 7, scope: !18, atomGroup: 8, atomRank: 2)
!89 = distinct !DIAssignID()
!90 = !DILocation(line: 34, column: 10, scope: !18, atomGroup: 9, atomRank: 1)
!91 = !DILocation(line: 35, column: 5, scope: !18)
!92 = !DILocation(line: 35, column: 10, scope: !18, atomGroup: 10, atomRank: 1)
!93 = !DILocation(line: 36, column: 7, scope: !18, atomGroup: 11, atomRank: 2)
!94 = distinct !DIAssignID()
!95 = !DILocation(line: 37, column: 10, scope: !18, atomGroup: 12, atomRank: 1)
!96 = !DILocation(line: 38, column: 5, scope: !18)
!97 = !DILocation(line: 38, column: 10, scope: !18, atomGroup: 13, atomRank: 1)
!98 = !DILocation(line: 39, column: 7, scope: !18, atomGroup: 14, atomRank: 2)
!99 = distinct !DIAssignID()
!100 = !DILocation(line: 40, column: 12, scope: !18)
!101 = !DILocation(line: 40, column: 22, scope: !18, atomGroup: 15, atomRank: 2)
!102 = !DILocation(line: 40, column: 10, scope: !18, atomGroup: 15, atomRank: 1)
!103 = !DILocation(line: 41, column: 5, scope: !18)
!104 = !DILocation(line: 41, column: 10, scope: !18, atomGroup: 16, atomRank: 1)
!105 = !DILocation(line: 42, column: 7, scope: !18, atomGroup: 17, atomRank: 2)
!106 = distinct !DIAssignID()
!107 = !DILocation(line: 43, column: 10, scope: !18, atomGroup: 18, atomRank: 1)
!108 = !DILocation(line: 44, column: 5, scope: !18)
!109 = !DILocation(line: 44, column: 10, scope: !18, atomGroup: 19, atomRank: 1)
!110 = !DILocation(line: 45, column: 7, scope: !18, atomGroup: 20, atomRank: 2)
!111 = distinct !DIAssignID()
!112 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 24, atomRank: 1)
!113 = distinct !DILexicalBlock(scope: !114, file: !19, line: 46, column: 30)
!114 = distinct !DILexicalBlock(scope: !18, file: !19, line: 46, column: 5)
!115 = !DILocation(line: 48, column: 9, scope: !113)
!116 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 25, atomRank: 1)
!117 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 26, atomRank: 2)
!118 = distinct !DIAssignID()
!119 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 32, atomRank: 1)
!120 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 33, atomRank: 1)
!121 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 34, atomRank: 2)
!122 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 38, atomRank: 1)
!123 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 39, atomRank: 1)
!124 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 40, atomRank: 2)
!125 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 44, atomRank: 1)
!126 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 45, atomRank: 1)
!127 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 46, atomRank: 2)
!128 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 50, atomRank: 1)
!129 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 51, atomRank: 1)
!130 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 52, atomRank: 2)
!131 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 56, atomRank: 1)
!132 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 57, atomRank: 1)
!133 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 58, atomRank: 2)
!134 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 62, atomRank: 1)
!135 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 63, atomRank: 1)
!136 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 64, atomRank: 2)
!137 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 68, atomRank: 1)
!138 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 69, atomRank: 1)
!139 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 70, atomRank: 2)
!140 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 74, atomRank: 1)
!141 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 75, atomRank: 1)
!142 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 76, atomRank: 2)
!143 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 80, atomRank: 1)
!144 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 81, atomRank: 1)
!145 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 82, atomRank: 2)
!146 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 86, atomRank: 1)
!147 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 87, atomRank: 1)
!148 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 88, atomRank: 2)
!149 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 92, atomRank: 1)
!150 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 93, atomRank: 1)
!151 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 94, atomRank: 2)
!152 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 98, atomRank: 1)
!153 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 99, atomRank: 1)
!154 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 100, atomRank: 2)
!155 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 104, atomRank: 1)
!156 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 105, atomRank: 1)
!157 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 106, atomRank: 2)
!158 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 110, atomRank: 1)
!159 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 111, atomRank: 1)
!160 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 112, atomRank: 2)
!161 = !DILocation(line: 47, column: 14, scope: !113, atomGroup: 116, atomRank: 1)
!162 = !DILocation(line: 48, column: 14, scope: !113, atomGroup: 117, atomRank: 1)
!163 = !DILocation(line: 49, column: 11, scope: !113, atomGroup: 118, atomRank: 2)
!164 = !DILocation(line: 0, scope: !113)
!165 = !DILocation(line: 51, column: 19, scope: !18)
!166 = !DILocation(line: 51, column: 5, scope: !18)
!167 = !DILocation(line: 52, column: 1, scope: !18)
!168 = !DILocation(line: 52, column: 1, scope: !18, atomGroup: 29, atomRank: 1)
!169 = !DISubprogram(name: "Dma_BeginDirect", scope: !170, file: !170, line: 125, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!170 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!171 = !DISubroutineType(types: !172)
!172 = !{!173}
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!174 = !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !19, file: !19, line: 10, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{null, !177}
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!178 = !DISubprogram(name: "Dma_EndDirect", scope: !170, file: !170, line: 126, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{null, !173}
!181 = distinct !DISubprogram(name: "FadeSlot_Reset", scope: !19, file: !19, line: 55, type: !20, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !182, keyInstructions: true)
!182 = !{!183}
!183 = !DILocalVariable(name: "fade", arg: 1, scope: !181, file: !19, line: 55, type: !22)
!184 = !DILocation(line: 0, scope: !181)
!185 = !DILocation(line: 56, column: 11, scope: !181)
!186 = !DILocation(line: 56, column: 17, scope: !181, atomGroup: 1, atomRank: 1)
!187 = !DILocation(line: 57, column: 22, scope: !181)
!188 = !DILocation(line: 57, column: 5, scope: !181)
!189 = !DILocation(line: 58, column: 1, scope: !181, atomGroup: 2, atomRank: 1)
!190 = !DISubprogram(name: "Ramp_Stop", scope: !39, file: !39, line: 39, type: !191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DISubroutineType(types: !192)
!192 = !{null, !193}
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!194 = distinct !DISubprogram(name: "FadeSlot_SetPause", scope: !19, file: !19, line: 61, type: !195, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !197, keyInstructions: true)
!195 = !DISubroutineType(types: !196)
!196 = !{null, !22, !8}
!197 = !{!198, !199}
!198 = !DILocalVariable(name: "fade", arg: 1, scope: !194, file: !19, line: 61, type: !22)
!199 = !DILocalVariable(name: "pause", arg: 2, scope: !194, file: !19, line: 61, type: !8)
!200 = !DILocation(line: 0, scope: !194)
!201 = !DILocalVariable(name: "fade", arg: 1, scope: !202, file: !19, line: 83, type: !22)
!202 = distinct !DISubprogram(name: "FadeSlot_IsActive", scope: !19, file: !19, line: 83, type: !203, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !205, keyInstructions: true)
!203 = !DISubroutineType(types: !204)
!204 = !{!8, !22}
!205 = !{!201}
!206 = !DILocation(line: 0, scope: !202, inlinedAt: !207)
!207 = distinct !DILocation(line: 62, column: 9, scope: !208)
!208 = distinct !DILexicalBlock(scope: !194, file: !19, line: 62, column: 9)
!209 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !207)
!210 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !207, atomGroup: 1, atomRank: 3)
!211 = !DILocation(line: 62, column: 9, scope: !208, atomGroup: 1, atomRank: 1)
!212 = !DILocation(line: 63, column: 13, scope: !213, atomGroup: 2, atomRank: 2)
!213 = distinct !DILexicalBlock(scope: !214, file: !19, line: 63, column: 13)
!214 = distinct !DILexicalBlock(scope: !208, file: !19, line: 62, column: 34)
!215 = !DILocation(line: 63, column: 13, scope: !213, atomGroup: 2, atomRank: 1)
!216 = !DILocation(line: 0, scope: !213)
!217 = !DILocation(line: 69, column: 1, scope: !194, atomGroup: 5, atomRank: 1)
!218 = !DILocation(line: 0, scope: !202)
!219 = !DILocation(line: 84, column: 18, scope: !202)
!220 = !DILocation(line: 84, column: 24, scope: !202, atomGroup: 1, atomRank: 3)
!221 = !DILocation(line: 84, column: 24, scope: !202, atomGroup: 1, atomRank: 2)
!222 = !DILocation(line: 84, column: 5, scope: !202, atomGroup: 1, atomRank: 1)
!223 = distinct !DISubprogram(name: "FadeSlot_CalcColor", scope: !19, file: !19, line: 72, type: !20, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !224, keyInstructions: true)
!224 = !{!225}
!225 = !DILocalVariable(name: "fade", arg: 1, scope: !223, file: !19, line: 72, type: !22)
!226 = !DILocation(line: 0, scope: !223)
!227 = !DILocation(line: 73, column: 35, scope: !223)
!228 = !DILocation(line: 73, column: 53, scope: !223)
!229 = !DILocation(line: 73, column: 5, scope: !223)
!230 = !DILocation(line: 74, column: 46, scope: !223)
!231 = !DILocation(line: 74, column: 5, scope: !223)
!232 = !DILocation(line: 75, column: 1, scope: !223, atomGroup: 1, atomRank: 1)
!233 = !DISubprogram(name: "Vec4_Scale", scope: !19, file: !19, line: 9, type: !234, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !236, !236, !29}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!237 = !DISubprogram(name: "Vec4_Add", scope: !19, file: !19, line: 7, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubroutineType(types: !239)
!239 = !{null, !236, !236, !236}
!240 = distinct !DISubprogram(name: "FadeSlot_IsPaused", scope: !19, file: !19, line: 78, type: !203, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !241, keyInstructions: true)
!241 = !{!242}
!242 = !DILocalVariable(name: "fade", arg: 1, scope: !240, file: !19, line: 78, type: !22)
!243 = !DILocation(line: 0, scope: !240)
!244 = !DILocation(line: 79, column: 19, scope: !240)
!245 = !DILocation(line: 79, column: 25, scope: !240)
!246 = !DILocation(line: 79, column: 31, scope: !240, atomGroup: 1, atomRank: 2)
!247 = !DILocation(line: 79, column: 5, scope: !240, atomGroup: 1, atomRank: 1)
!248 = distinct !DISubprogram(name: "FadeSlot_IsDone", scope: !19, file: !19, line: 88, type: !203, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !249, keyInstructions: true)
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "fade", arg: 1, scope: !248, file: !19, line: 88, type: !22)
!251 = !DILocalVariable(name: "done", scope: !248, file: !19, line: 89, type: !8)
!252 = !DILocation(line: 0, scope: !248)
!253 = !DILocation(line: 91, column: 15, scope: !254)
!254 = distinct !DILexicalBlock(scope: !248, file: !19, line: 91, column: 9)
!255 = !DILocation(line: 91, column: 21, scope: !254)
!256 = !DILocation(line: 91, column: 21, scope: !254, atomGroup: 2, atomRank: 2)
!257 = !DILocation(line: 91, column: 25, scope: !254, atomGroup: 2, atomRank: 1)
!258 = !DILocation(line: 94, column: 5, scope: !248, atomGroup: 6, atomRank: 1)
!259 = distinct !DISubprogram(name: "FadeSlot_Update", scope: !19, file: !19, line: 98, type: !20, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !260, keyInstructions: true)
!260 = !{!261}
!261 = !DILocalVariable(name: "fade", arg: 1, scope: !259, file: !19, line: 98, type: !22)
!262 = !DILocation(line: 0, scope: !259)
!263 = !DILocation(line: 0, scope: !202, inlinedAt: !264)
!264 = distinct !DILocation(line: 99, column: 9, scope: !265)
!265 = distinct !DILexicalBlock(scope: !259, file: !19, line: 99, column: 9)
!266 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !264)
!267 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !264, atomGroup: 1, atomRank: 3)
!268 = !DILocation(line: 99, column: 33, scope: !265, atomGroup: 1, atomRank: 1)
!269 = !DILocation(line: 0, scope: !223, inlinedAt: !270)
!270 = distinct !DILocation(line: 100, column: 9, scope: !271)
!271 = distinct !DILexicalBlock(scope: !265, file: !19, line: 99, column: 62)
!272 = !DILocation(line: 73, column: 35, scope: !223, inlinedAt: !270)
!273 = !DILocation(line: 73, column: 53, scope: !223, inlinedAt: !270)
!274 = !DILocation(line: 73, column: 5, scope: !223, inlinedAt: !270)
!275 = !DILocation(line: 74, column: 46, scope: !223, inlinedAt: !270)
!276 = !DILocation(line: 74, column: 5, scope: !223, inlinedAt: !270)
!277 = !DILocation(line: 101, column: 19, scope: !278)
!278 = distinct !DILexicalBlock(scope: !271, file: !19, line: 101, column: 13)
!279 = !DILocation(line: 101, column: 25, scope: !278)
!280 = !DILocation(line: 101, column: 25, scope: !278, atomGroup: 3, atomRank: 2)
!281 = !DILocation(line: 101, column: 25, scope: !278, atomGroup: 3, atomRank: 1)
!282 = !DILocation(line: 102, column: 22, scope: !283)
!283 = distinct !DILexicalBlock(scope: !284, file: !19, line: 102, column: 17)
!284 = distinct !DILexicalBlock(scope: !278, file: !19, line: 101, column: 30)
!285 = !DILocation(line: 102, column: 17, scope: !283)
!286 = !DILocation(line: 102, column: 37, scope: !283, atomGroup: 4, atomRank: 2)
!287 = !DILocation(line: 102, column: 37, scope: !283, atomGroup: 4, atomRank: 1)
!288 = !DILocation(line: 0, scope: !181, inlinedAt: !289)
!289 = distinct !DILocation(line: 103, column: 17, scope: !290)
!290 = distinct !DILexicalBlock(scope: !283, file: !19, line: 102, column: 43)
!291 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !289, atomGroup: 1, atomRank: 1)
!292 = !DILocation(line: 57, column: 22, scope: !181, inlinedAt: !289)
!293 = !DILocation(line: 57, column: 5, scope: !181, inlinedAt: !289)
!294 = !DILocation(line: 104, column: 13, scope: !290)
!295 = !DILocation(line: 105, column: 37, scope: !296)
!296 = distinct !DILexicalBlock(scope: !278, file: !19, line: 105, column: 20)
!297 = !DILocation(line: 105, column: 20, scope: !296)
!298 = !DILocation(line: 105, column: 20, scope: !296, atomGroup: 5, atomRank: 2)
!299 = !DILocation(line: 105, column: 20, scope: !296, atomGroup: 5, atomRank: 1)
!300 = !DILocation(line: 106, column: 25, scope: !301)
!301 = distinct !DILexicalBlock(scope: !296, file: !19, line: 105, column: 44)
!302 = !DILocation(line: 106, column: 25, scope: !301, atomGroup: 6, atomRank: 2)
!303 = !DILocation(line: 106, column: 25, scope: !301, atomGroup: 6, atomRank: 1)
!304 = !DILocation(line: 107, column: 9, scope: !301)
!305 = !DILocation(line: 111, column: 1, scope: !259, atomGroup: 7, atomRank: 1)
!306 = !DISubprogram(name: "Ramp_Step", scope: !39, file: !39, line: 41, type: !307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!307 = !DISubroutineType(types: !308)
!308 = !{!8, !193}
!309 = distinct !DISubprogram(name: "FadeSlot_Draw", scope: !19, file: !19, line: 114, type: !20, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !310, keyInstructions: true)
!310 = !{!311}
!311 = !DILocalVariable(name: "fade", arg: 1, scope: !309, file: !19, line: 114, type: !22)
!312 = !DILocation(line: 0, scope: !309)
!313 = !DILocation(line: 0, scope: !202, inlinedAt: !314)
!314 = distinct !DILocation(line: 115, column: 9, scope: !315)
!315 = distinct !DILexicalBlock(scope: !309, file: !19, line: 115, column: 9)
!316 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !314)
!317 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !314, atomGroup: 1, atomRank: 3)
!318 = !DILocation(line: 115, column: 9, scope: !315, atomGroup: 1, atomRank: 1)
!319 = !DILocation(line: 116, column: 9, scope: !320)
!320 = distinct !DILexicalBlock(scope: !315, file: !19, line: 115, column: 34)
!321 = !DILocation(line: 117, column: 5, scope: !320)
!322 = !DILocation(line: 118, column: 1, scope: !309, atomGroup: 2, atomRank: 1)
!323 = distinct !DISubprogram(name: "Fade_Init", scope: !19, file: !19, line: 121, type: !324, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!324 = !DISubroutineType(types: !325)
!325 = !{null}
!326 = !DILocation(line: 122, column: 5, scope: !323)
!327 = !DILocalVariable(name: "i", scope: !328, file: !19, line: 132, type: !8)
!328 = distinct !DISubprogram(name: "Fade_ResetAll", scope: !19, file: !19, line: 131, type: !324, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !329, keyInstructions: true)
!329 = !{!327}
!330 = !DILocation(line: 0, scope: !328, inlinedAt: !331)
!331 = distinct !DILocation(line: 123, column: 5, scope: !323)
!332 = !DILocation(line: 0, scope: !181, inlinedAt: !333)
!333 = distinct !DILocation(line: 135, column: 9, scope: !334, inlinedAt: !331)
!334 = distinct !DILexicalBlock(scope: !335, file: !19, line: 134, column: 29)
!335 = distinct !DILexicalBlock(scope: !328, file: !19, line: 134, column: 5)
!336 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !333, atomGroup: 1, atomRank: 1)
!337 = !DILocation(line: 57, column: 5, scope: !181, inlinedAt: !333)
!338 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !333, atomGroup: 124, atomRank: 1)
!339 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !333, atomGroup: 128, atomRank: 1)
!340 = !DILocation(line: 124, column: 1, scope: !323, atomGroup: 1, atomRank: 1)
!341 = !DISubprogram(name: "memset", scope: !19, file: !19, line: 5, type: !342, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!342 = !DISubroutineType(types: !343)
!343 = !{!344, !344, !8, !3}
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!345 = !DILocation(line: 0, scope: !328)
!346 = !DILocation(line: 0, scope: !181, inlinedAt: !347)
!347 = distinct !DILocation(line: 135, column: 9, scope: !334)
!348 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !347, atomGroup: 1, atomRank: 1)
!349 = !DILocation(line: 57, column: 5, scope: !181, inlinedAt: !347)
!350 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !347, atomGroup: 124, atomRank: 1)
!351 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !347, atomGroup: 128, atomRank: 1)
!352 = !DILocation(line: 137, column: 1, scope: !328, atomGroup: 6, atomRank: 1)
!353 = distinct !DISubprogram(name: "Fade_Term", scope: !19, file: !19, line: 127, type: !324, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!354 = !DILocation(line: 128, column: 1, scope: !353, atomGroup: 1, atomRank: 1)
!355 = distinct !DISubprogram(name: "Fade_Reset", scope: !19, file: !19, line: 140, type: !356, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !358, keyInstructions: true)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !8}
!358 = !{!359}
!359 = !DILocalVariable(name: "idx", arg: 1, scope: !355, file: !19, line: 140, type: !8)
!360 = !DILocation(line: 0, scope: !355)
!361 = !DILocation(line: 141, column: 21, scope: !355)
!362 = !DILocation(line: 0, scope: !181, inlinedAt: !363)
!363 = distinct !DILocation(line: 141, column: 5, scope: !355)
!364 = !DILocation(line: 56, column: 11, scope: !181, inlinedAt: !363)
!365 = !DILocation(line: 56, column: 17, scope: !181, inlinedAt: !363, atomGroup: 1, atomRank: 1)
!366 = !DILocation(line: 57, column: 22, scope: !181, inlinedAt: !363)
!367 = !DILocation(line: 57, column: 5, scope: !181, inlinedAt: !363)
!368 = !DILocation(line: 142, column: 1, scope: !355, atomGroup: 1, atomRank: 1)
!369 = distinct !DISubprogram(name: "Fade_PauseAll", scope: !19, file: !19, line: 145, type: !356, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !370, keyInstructions: true)
!370 = !{!371, !372}
!371 = !DILocalVariable(name: "pause", arg: 1, scope: !369, file: !19, line: 145, type: !8)
!372 = !DILocalVariable(name: "i", scope: !369, file: !19, line: 146, type: !8)
!373 = !DILocation(line: 0, scope: !369)
!374 = !DILocation(line: 0, scope: !194, inlinedAt: !375)
!375 = distinct !DILocation(line: 149, column: 9, scope: !376)
!376 = distinct !DILexicalBlock(scope: !377, file: !19, line: 148, column: 29)
!377 = distinct !DILexicalBlock(scope: !369, file: !19, line: 148, column: 5)
!378 = !DILocation(line: 0, scope: !202, inlinedAt: !379)
!379 = distinct !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !375)
!380 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !379)
!381 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !379, atomGroup: 1, atomRank: 3)
!382 = !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !375, atomGroup: 1, atomRank: 1)
!383 = !DILocation(line: 63, column: 13, scope: !213, inlinedAt: !375, atomGroup: 2, atomRank: 1)
!384 = !DILocation(line: 0, scope: !213, inlinedAt: !375)
!385 = !DILocation(line: 69, column: 1, scope: !194, inlinedAt: !375, atomGroup: 5, atomRank: 1)
!386 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !379, atomGroup: 134, atomRank: 3)
!387 = !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !375, atomGroup: 135, atomRank: 1)
!388 = !DILocation(line: 63, column: 13, scope: !213, inlinedAt: !375, atomGroup: 136, atomRank: 1)
!389 = !DILocation(line: 69, column: 1, scope: !194, inlinedAt: !375, atomGroup: 137, atomRank: 1)
!390 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !379, atomGroup: 141, atomRank: 3)
!391 = !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !375, atomGroup: 142, atomRank: 1)
!392 = !DILocation(line: 63, column: 13, scope: !213, inlinedAt: !375, atomGroup: 143, atomRank: 1)
!393 = !DILocation(line: 69, column: 1, scope: !194, inlinedAt: !375, atomGroup: 144, atomRank: 1)
!394 = !DILocation(line: 151, column: 1, scope: !369, atomGroup: 6, atomRank: 1)
!395 = distinct !DISubprogram(name: "Fade_Pause", scope: !19, file: !19, line: 154, type: !396, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !398, keyInstructions: true)
!396 = !DISubroutineType(types: !397)
!397 = !{null, !8, !8}
!398 = !{!399, !400}
!399 = !DILocalVariable(name: "idx", arg: 1, scope: !395, file: !19, line: 154, type: !8)
!400 = !DILocalVariable(name: "pause", arg: 2, scope: !395, file: !19, line: 154, type: !8)
!401 = !DILocation(line: 0, scope: !395)
!402 = !DILocation(line: 155, column: 24, scope: !395)
!403 = !DILocation(line: 0, scope: !194, inlinedAt: !404)
!404 = distinct !DILocation(line: 155, column: 5, scope: !395)
!405 = !DILocation(line: 0, scope: !202, inlinedAt: !406)
!406 = distinct !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !404)
!407 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !406)
!408 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !406, atomGroup: 1, atomRank: 3)
!409 = !DILocation(line: 62, column: 9, scope: !208, inlinedAt: !404, atomGroup: 1, atomRank: 1)
!410 = !DILocation(line: 63, column: 13, scope: !213, inlinedAt: !404, atomGroup: 2, atomRank: 2)
!411 = !DILocation(line: 63, column: 13, scope: !213, inlinedAt: !404, atomGroup: 2, atomRank: 1)
!412 = !DILocation(line: 0, scope: !213, inlinedAt: !404)
!413 = !DILocation(line: 69, column: 1, scope: !194, inlinedAt: !404, atomGroup: 5, atomRank: 1)
!414 = !DILocation(line: 156, column: 1, scope: !395, atomGroup: 1, atomRank: 1)
!415 = distinct !DISubprogram(name: "Fade_IsPaused", scope: !19, file: !19, line: 159, type: !416, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !418, keyInstructions: true)
!416 = !DISubroutineType(types: !417)
!417 = !{!8, !8}
!418 = !{!419}
!419 = !DILocalVariable(name: "idx", arg: 1, scope: !415, file: !19, line: 159, type: !8)
!420 = !DILocation(line: 0, scope: !415)
!421 = !DILocation(line: 160, column: 31, scope: !415)
!422 = !DILocation(line: 0, scope: !240, inlinedAt: !423)
!423 = distinct !DILocation(line: 160, column: 12, scope: !415)
!424 = !DILocation(line: 79, column: 19, scope: !240, inlinedAt: !423)
!425 = !DILocation(line: 79, column: 25, scope: !240, inlinedAt: !423)
!426 = !DILocation(line: 79, column: 31, scope: !240, inlinedAt: !423, atomGroup: 1, atomRank: 2)
!427 = !DILocation(line: 160, column: 5, scope: !415, atomGroup: 1, atomRank: 1)
!428 = distinct !DISubprogram(name: "Fade_IsActive", scope: !19, file: !19, line: 164, type: !416, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !429, keyInstructions: true)
!429 = !{!430}
!430 = !DILocalVariable(name: "idx", arg: 1, scope: !428, file: !19, line: 164, type: !8)
!431 = !DILocation(line: 0, scope: !428)
!432 = !DILocation(line: 165, column: 31, scope: !428)
!433 = !DILocation(line: 0, scope: !202, inlinedAt: !434)
!434 = distinct !DILocation(line: 165, column: 12, scope: !428)
!435 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !434)
!436 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !434, atomGroup: 1, atomRank: 3)
!437 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !434, atomGroup: 1, atomRank: 2)
!438 = !DILocation(line: 165, column: 5, scope: !428, atomGroup: 1, atomRank: 1)
!439 = distinct !DISubprogram(name: "Fade_IsDone", scope: !19, file: !19, line: 169, type: !416, scopeLine: 169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !440, keyInstructions: true)
!440 = !{!441}
!441 = !DILocalVariable(name: "idx", arg: 1, scope: !439, file: !19, line: 169, type: !8)
!442 = !DILocation(line: 0, scope: !439)
!443 = !DILocation(line: 170, column: 29, scope: !439)
!444 = !DILocation(line: 0, scope: !248, inlinedAt: !445)
!445 = distinct !DILocation(line: 170, column: 12, scope: !439)
!446 = !DILocation(line: 91, column: 15, scope: !254, inlinedAt: !445)
!447 = !DILocation(line: 91, column: 21, scope: !254, inlinedAt: !445)
!448 = !DILocation(line: 91, column: 21, scope: !254, inlinedAt: !445, atomGroup: 2, atomRank: 2)
!449 = !DILocation(line: 91, column: 25, scope: !254, inlinedAt: !445, atomGroup: 2, atomRank: 1)
!450 = !DILocation(line: 170, column: 5, scope: !439, atomGroup: 1, atomRank: 1)
!451 = distinct !DISubprogram(name: "Fade_Start", scope: !19, file: !19, line: 174, type: !452, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !454, keyInstructions: true)
!452 = !DISubroutineType(types: !453)
!453 = !{null, !8, !8, !29}
!454 = !{!455, !456, !457, !458}
!455 = !DILocalVariable(name: "idx", arg: 1, scope: !451, file: !19, line: 174, type: !8)
!456 = !DILocalVariable(name: "dir", arg: 2, scope: !451, file: !19, line: 174, type: !8)
!457 = !DILocalVariable(name: "seconds", arg: 3, scope: !451, file: !19, line: 174, type: !29)
!458 = !DILocalVariable(name: "fade", scope: !451, file: !19, line: 175, type: !459)
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!460 = !DILocation(line: 0, scope: !451)
!461 = !DILocation(line: 175, column: 35, scope: !451)
!462 = !DILocation(line: 175, column: 35, scope: !451, atomGroup: 1, atomRank: 3)
!463 = !DILocation(line: 175, column: 34, scope: !451, atomGroup: 1, atomRank: 2)
!464 = !DILocation(line: 177, column: 5, scope: !451, atomGroup: 2, atomRank: 1)
!465 = !DILocation(line: 179, column: 15, scope: !466)
!466 = distinct !DILexicalBlock(scope: !451, file: !19, line: 177, column: 18)
!467 = !DILocation(line: 179, column: 21, scope: !466, atomGroup: 3, atomRank: 1)
!468 = !DILocation(line: 180, column: 25, scope: !466)
!469 = !DILocation(line: 180, column: 19, scope: !466)
!470 = !DILocation(line: 180, column: 31, scope: !466)
!471 = !DILocation(line: 180, column: 9, scope: !466)
!472 = !DILocation(line: 181, column: 25, scope: !466)
!473 = !DILocation(line: 181, column: 19, scope: !466)
!474 = !DILocation(line: 181, column: 46, scope: !466)
!475 = !DILocation(line: 181, column: 9, scope: !466)
!476 = !DILocation(line: 182, column: 9, scope: !466, atomGroup: 4, atomRank: 1)
!477 = !DILocation(line: 184, column: 15, scope: !466)
!478 = !DILocation(line: 184, column: 21, scope: !466, atomGroup: 5, atomRank: 1)
!479 = !DILocation(line: 185, column: 25, scope: !466)
!480 = !DILocation(line: 185, column: 19, scope: !466)
!481 = !DILocation(line: 185, column: 31, scope: !466)
!482 = !DILocation(line: 185, column: 48, scope: !466)
!483 = !DILocation(line: 185, column: 9, scope: !466)
!484 = !DILocation(line: 186, column: 25, scope: !466)
!485 = !DILocation(line: 186, column: 19, scope: !466)
!486 = !DILocation(line: 186, column: 9, scope: !466)
!487 = !DILocation(line: 187, column: 9, scope: !466, atomGroup: 6, atomRank: 1)
!488 = !DILocation(line: 189, column: 20, scope: !451)
!489 = !DILocation(line: 189, column: 14, scope: !451)
!490 = !DILocation(line: 189, column: 33, scope: !451)
!491 = !DILocation(line: 189, column: 27, scope: !451)
!492 = !DILocation(line: 189, column: 43, scope: !451)
!493 = !DILocation(line: 189, column: 37, scope: !451)
!494 = !DILocation(line: 189, column: 5, scope: !451)
!495 = !DILocation(line: 190, column: 23, scope: !451)
!496 = !DILocation(line: 190, column: 16, scope: !451)
!497 = !DILocation(line: 190, column: 5, scope: !451)
!498 = !DILocation(line: 191, column: 5, scope: !451)
!499 = !DILocation(line: 192, column: 1, scope: !451, atomGroup: 7, atomRank: 1)
!500 = !DISubprogram(name: "Vec4_Copy", scope: !19, file: !19, line: 6, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !236, !236}
!503 = !DISubprogram(name: "Vec4_Sub", scope: !19, file: !19, line: 8, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubprogram(name: "Ramp_Start", scope: !39, file: !39, line: 40, type: !505, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubroutineType(types: !506)
!506 = !{null, !193, !29, !29, !29}
!507 = distinct !DISubprogram(name: "Fade_UpdateAll", scope: !19, file: !19, line: 195, type: !324, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !508, keyInstructions: true)
!508 = !{!509}
!509 = !DILocalVariable(name: "i", scope: !507, file: !19, line: 196, type: !8)
!510 = !DILocation(line: 0, scope: !507)
!511 = !DILocation(line: 199, column: 9, scope: !512)
!512 = distinct !DILexicalBlock(scope: !513, file: !19, line: 198, column: 29)
!513 = distinct !DILexicalBlock(scope: !507, file: !19, line: 198, column: 5)
!514 = !DILocation(line: 201, column: 1, scope: !507, atomGroup: 6, atomRank: 1)
!515 = distinct !DISubprogram(name: "Fade_DrawScreen", scope: !19, file: !19, line: 204, type: !324, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !516, keyInstructions: true)
!516 = !{!517}
!517 = !DILocalVariable(name: "fade", scope: !515, file: !19, line: 205, type: !459)
!518 = !DILocation(line: 0, scope: !515)
!519 = !DILocation(line: 0, scope: !309, inlinedAt: !520)
!520 = distinct !DILocation(line: 207, column: 5, scope: !515)
!521 = !DILocation(line: 0, scope: !202, inlinedAt: !522)
!522 = distinct !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !520)
!523 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !522)
!524 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !522, atomGroup: 1, atomRank: 3)
!525 = !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !520, atomGroup: 1, atomRank: 1)
!526 = !DILocation(line: 116, column: 9, scope: !320, inlinedAt: !520)
!527 = !DILocation(line: 117, column: 5, scope: !320, inlinedAt: !520)
!528 = !DILocation(line: 0, scope: !309, inlinedAt: !529)
!529 = distinct !DILocation(line: 209, column: 5, scope: !515)
!530 = !DILocation(line: 0, scope: !202, inlinedAt: !531)
!531 = distinct !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !529)
!532 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !531)
!533 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !531, atomGroup: 1, atomRank: 3)
!534 = !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !529, atomGroup: 1, atomRank: 1)
!535 = !DILocation(line: 116, column: 9, scope: !320, inlinedAt: !529)
!536 = !DILocation(line: 117, column: 5, scope: !320, inlinedAt: !529)
!537 = !DILocation(line: 211, column: 1, scope: !515, atomGroup: 4, atomRank: 1)
!538 = distinct !DISubprogram(name: "Fade_DrawSlot2", scope: !19, file: !19, line: 214, type: !324, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!539 = !DILocation(line: 0, scope: !309, inlinedAt: !540)
!540 = distinct !DILocation(line: 215, column: 5, scope: !538)
!541 = !DILocation(line: 0, scope: !202, inlinedAt: !542)
!542 = distinct !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !540)
!543 = !DILocation(line: 84, column: 18, scope: !202, inlinedAt: !542)
!544 = !DILocation(line: 84, column: 24, scope: !202, inlinedAt: !542, atomGroup: 1, atomRank: 3)
!545 = !DILocation(line: 115, column: 9, scope: !315, inlinedAt: !540, atomGroup: 1, atomRank: 1)
!546 = !DILocation(line: 116, column: 9, scope: !320, inlinedAt: !540)
!547 = !DILocation(line: 117, column: 5, scope: !320, inlinedAt: !540)
!548 = !DILocation(line: 216, column: 1, scope: !538, atomGroup: 1, atomRank: 1)
