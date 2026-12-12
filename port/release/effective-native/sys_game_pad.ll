; ModuleID = '/src/src/sys/game_pad.c'
source_filename = "/src/src/sys/game_pad.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@gPad = external global [2 x %struct.Pad], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_UpdateGameButtons(i32 noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !18, !DIExpression(), !88)
  %2 = sext i32 %0 to i64, !dbg !89
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !90
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !91
    #dbg_value(ptr addrspace(271) %4, !19, !DIExpression(), !88)
    #dbg_value(i32 0, !87, !DIExpression(), !88)
  %5 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 128) #4, !dbg !92
  %6 = icmp ne i32 %5, 0, !dbg !94
  %7 = zext i1 %6 to i32, !dbg !95
    #dbg_value(i32 %7, !87, !DIExpression(), !88)
  %8 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 32) #4, !dbg !96
  %9 = icmp eq i32 %8, 0, !dbg !98
  %10 = or disjoint i32 %7, 2, !dbg !99
  %11 = select i1 %9, i32 %7, i32 %10, !dbg !99
    #dbg_value(i32 %11, !87, !DIExpression(), !88)
  %12 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 64) #4, !dbg !100
  %13 = icmp eq i32 %12, 0, !dbg !102
  %14 = or disjoint i32 %11, 4, !dbg !103
  %15 = select i1 %13, i32 %11, i32 %14, !dbg !103
    #dbg_value(i32 %15, !87, !DIExpression(), !88)
  %16 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 16) #4, !dbg !104
  %17 = icmp eq i32 %16, 0, !dbg !106
  %18 = or disjoint i32 %15, 8, !dbg !107
  %19 = select i1 %17, i32 %15, i32 %18, !dbg !107
    #dbg_value(i32 %19, !87, !DIExpression(), !88)
  %20 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 1048576) #4, !dbg !108
  %21 = icmp eq i32 %20, 0, !dbg !110
  %22 = or i32 %19, 16, !dbg !111
  %23 = select i1 %21, i32 %19, i32 %22, !dbg !111
    #dbg_value(i32 %23, !87, !DIExpression(), !88)
  %24 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 2097152) #4, !dbg !112
  %25 = icmp eq i32 %24, 0, !dbg !114
  %26 = or i32 %23, 32, !dbg !115
  %27 = select i1 %25, i32 %23, i32 %26, !dbg !115
    #dbg_value(i32 %27, !87, !DIExpression(), !88)
  %28 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 4194304) #4, !dbg !116
  %29 = icmp eq i32 %28, 0, !dbg !118
  %30 = or i32 %27, 64, !dbg !119
  %31 = select i1 %29, i32 %27, i32 %30, !dbg !119
    #dbg_value(i32 %31, !87, !DIExpression(), !88)
  %32 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 8388608) #4, !dbg !120
  %33 = icmp eq i32 %32, 0, !dbg !122
  %34 = or i32 %31, 128, !dbg !123
  %35 = select i1 %33, i32 %31, i32 %34, !dbg !123
    #dbg_value(i32 %35, !87, !DIExpression(), !88)
  %36 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 8192) #4, !dbg !124
  %37 = icmp eq i32 %36, 0, !dbg !126
  %38 = or i32 %35, 256, !dbg !127
  %39 = select i1 %37, i32 %35, i32 %38, !dbg !127
    #dbg_value(i32 %39, !87, !DIExpression(), !88)
  %40 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 16384) #4, !dbg !128
  %41 = icmp eq i32 %40, 0, !dbg !130
  %42 = or i32 %39, 512, !dbg !131
  %43 = select i1 %41, i32 %39, i32 %42, !dbg !131
    #dbg_value(i32 %43, !87, !DIExpression(), !88)
  %44 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 4096) #4, !dbg !132
  %45 = icmp eq i32 %44, 0, !dbg !134
  %46 = or i32 %43, 1024, !dbg !135
  %47 = select i1 %45, i32 %43, i32 %46, !dbg !135
    #dbg_value(i32 %47, !87, !DIExpression(), !88)
  %48 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 32768) #4, !dbg !136
  %49 = icmp eq i32 %48, 0, !dbg !138
  %50 = or i32 %47, 2048, !dbg !139
  %51 = select i1 %49, i32 %47, i32 %50, !dbg !139
    #dbg_value(i32 %51, !87, !DIExpression(), !88)
  %52 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 8) #4, !dbg !140
  %53 = icmp eq i32 %52, 0, !dbg !142
  %54 = or i32 %51, 4096, !dbg !143
  %55 = select i1 %53, i32 %51, i32 %54, !dbg !143
    #dbg_value(i32 %55, !87, !DIExpression(), !88)
  %56 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 1) #4, !dbg !144
  %57 = icmp eq i32 %56, 0, !dbg !146
  %58 = or i32 %55, 8192, !dbg !147
  %59 = select i1 %57, i32 %55, i32 %58, !dbg !147
    #dbg_value(i32 %59, !87, !DIExpression(), !88)
  %60 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 1024) #4, !dbg !148
  %61 = icmp eq i32 %60, 0, !dbg !150
  %62 = or i32 %59, 16384, !dbg !151
  %63 = select i1 %61, i32 %59, i32 %62, !dbg !151
    #dbg_value(i32 %63, !87, !DIExpression(), !88)
  %64 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 256) #4, !dbg !152
  %65 = icmp eq i32 %64, 0, !dbg !154
  %66 = or i32 %63, 32768, !dbg !155
  %67 = select i1 %65, i32 %63, i32 %66, !dbg !155
    #dbg_value(i32 %67, !87, !DIExpression(), !88)
  %68 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 2048) #4, !dbg !156
  %69 = icmp eq i32 %68, 0, !dbg !158
  %70 = or i32 %67, 65536, !dbg !159
  %71 = select i1 %69, i32 %67, i32 %70, !dbg !159
    #dbg_value(i32 %71, !87, !DIExpression(), !88)
  %72 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 512) #4, !dbg !160
  %73 = icmp eq i32 %72, 0, !dbg !162
  %74 = or i32 %71, 131072, !dbg !163
  %75 = select i1 %73, i32 %71, i32 %74, !dbg !163
    #dbg_value(i32 %75, !87, !DIExpression(), !88)
  %76 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 2) #4, !dbg !164
  %77 = icmp eq i32 %76, 0, !dbg !166
  %78 = or i32 %75, 262144, !dbg !167
  %79 = select i1 %77, i32 %75, i32 %78, !dbg !167
    #dbg_value(i32 %79, !87, !DIExpression(), !88)
  %80 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 4) #4, !dbg !168
  %81 = icmp eq i32 %80, 0, !dbg !170
  %82 = or i32 %79, 524288, !dbg !171
  %83 = select i1 %81, i32 %79, i32 %82, !dbg !171
    #dbg_value(i32 %83, !87, !DIExpression(), !88)
  %84 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 0) #4, !dbg !172
  %85 = icmp eq i32 %84, 0, !dbg !174
  %86 = or i32 %83, 1048576, !dbg !175
  %87 = select i1 %85, i32 %83, i32 %86, !dbg !175
    #dbg_value(i32 %87, !87, !DIExpression(), !88)
  %88 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 128) #4, !dbg !176
  %89 = icmp eq i32 %88, 0, !dbg !178
  %90 = or i32 %87, 2097152, !dbg !179
  %91 = select i1 %89, i32 %87, i32 %90, !dbg !179
    #dbg_value(i32 %91, !87, !DIExpression(), !88)
  %92 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 32) #4, !dbg !180
  %93 = icmp eq i32 %92, 0, !dbg !182
  %94 = or i32 %91, 4194304, !dbg !183
  %95 = select i1 %93, i32 %91, i32 %94, !dbg !183
    #dbg_value(i32 %95, !87, !DIExpression(), !88)
  %96 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 64) #4, !dbg !184
  %97 = icmp eq i32 %96, 0, !dbg !186
  %98 = or i32 %95, 8388608, !dbg !187
  %99 = select i1 %97, i32 %95, i32 %98, !dbg !187
    #dbg_value(i32 %99, !87, !DIExpression(), !88)
  %100 = tail call i32 @Pad_IsHeld(i32 noundef %0, i32 noundef 16) #4, !dbg !188
  %101 = icmp eq i32 %100, 0, !dbg !190
  %102 = or i32 %99, 16777216, !dbg !191
  %103 = select i1 %101, i32 %99, i32 %102, !dbg !191
    #dbg_value(i32 %103, !87, !DIExpression(), !88)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !192
  %105 = load i32, ptr addrspace(271) %104, align 8, !dbg !192
  %106 = xor i32 %105, -1, !dbg !193
  %107 = and i32 %103, %106, !dbg !194
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 396, !dbg !195
  store i32 %107, ptr addrspace(271) %108, align 4, !dbg !196
  store i32 %103, ptr addrspace(271) %104, align 8, !dbg !197
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 404, !dbg !198
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !199
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 408, !dbg !200
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !201
    #dbg_value(i32 %103, !202, !DIExpression(), !215)
    #dbg_value(i32 %107, !209, !DIExpression(), !215)
    #dbg_value(ptr %110, !210, !DIExpression(), !215)
    #dbg_value(ptr %112, !211, !DIExpression(), !215)
    #dbg_value(i32 poison, !212, !DIExpression(), !215)
    #dbg_value(i32 poison, !213, !DIExpression(), !215)
    #dbg_value(i32 0, !214, !DIExpression(), !215)
  %113 = load i32, ptr %112, align 8, !dbg !217
  %114 = icmp eq i32 %103, %113, !dbg !219
  %115 = icmp ne i32 %103, 0
  %116 = and i1 %115, %114, !dbg !220
  br i1 %116, label %117, label %125, !dbg !220

117:                                              ; preds = %1
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 416, !dbg !221
  %119 = load i32, ptr addrspace(271) %118, align 16, !dbg !221
    #dbg_value(i32 %119, !213, !DIExpression(), !215)
  %120 = load i32, ptr %110, align 4, !dbg !222
  %121 = add nsw i32 %120, -1, !dbg !225
  %122 = icmp slt i32 %120, 1, !dbg !226
  %123 = select i1 %122, i32 %119, i32 %121, !dbg !227
  %124 = select i1 %122, i32 %103, i32 0, !dbg !227
  br label %128, !dbg !227

125:                                              ; preds = %1
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 412, !dbg !228
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !228
    #dbg_value(i32 %127, !212, !DIExpression(), !215)
  store i32 %103, ptr %112, align 4, !dbg !229
  br label %128

128:                                              ; preds = %117, %125
  %129 = phi i32 [ %123, %117 ], [ %127, %125 ], !dbg !231
  %130 = phi i32 [ %124, %117 ], [ 0, %125 ], !dbg !215
  store i32 %129, ptr %110, align 4, !dbg !231
    #dbg_value(i32 %130, !214, !DIExpression(), !215)
  %131 = icmp eq i32 %107, 0, !dbg !232
  %132 = select i1 %131, i32 %130, i32 %107, !dbg !234
    #dbg_value(i32 %132, !214, !DIExpression(), !215)
  %133 = getelementptr inbounds nuw i8, ptr %3, i64 400, !dbg !235
  store i32 %132, ptr %133, align 16, !dbg !236
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 420, !dbg !237
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !238
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 428, !dbg !239
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !240
  tail call void @Pad_GetSticks(i32 noundef %0, ptr noundef %135, ptr noundef %137) #4, !dbg !241
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !242
  %139 = load i32, ptr addrspace(271) %138, align 16, !dbg !242
  %140 = icmp slt i32 %139, 4, !dbg !244
  br i1 %140, label %141, label %143, !dbg !245

141:                                              ; preds = %128
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 388, !dbg !246
  store i32 %139, ptr addrspace(271) %142, align 4, !dbg !248
  br label %143, !dbg !249

143:                                              ; preds = %141, %128
  ret void, !dbg !250
}

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local i32 @Pad_IsHeld(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local i32 @Pad_CalcRepeat(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !203 {
    #dbg_value(i32 %0, !202, !DIExpression(), !254)
    #dbg_value(i32 %1, !209, !DIExpression(), !254)
    #dbg_value(ptr %2, !210, !DIExpression(), !254)
    #dbg_value(ptr %3, !211, !DIExpression(), !254)
    #dbg_value(i32 %4, !212, !DIExpression(), !254)
    #dbg_value(i32 %5, !213, !DIExpression(), !254)
    #dbg_value(i32 0, !214, !DIExpression(), !254)
  %7 = load i32, ptr %3, align 4, !dbg !255
  %8 = icmp eq i32 %0, %7, !dbg !256
  %9 = icmp ne i32 %0, 0
  %10 = and i1 %9, %8, !dbg !257
  br i1 %10, label %11, label %17, !dbg !257

11:                                               ; preds = %6
  %12 = load i32, ptr %2, align 4, !dbg !258
  %13 = add nsw i32 %12, -1, !dbg !259
  %14 = icmp slt i32 %12, 1, !dbg !260
  %15 = select i1 %14, i32 %5, i32 %13, !dbg !261
  %16 = select i1 %14, i32 %0, i32 0, !dbg !261
  br label %18, !dbg !261

17:                                               ; preds = %6
  store i32 %0, ptr %3, align 4, !dbg !262
  br label %18

18:                                               ; preds = %11, %17
  %19 = phi i32 [ %15, %11 ], [ %4, %17 ], !dbg !263
  %20 = phi i32 [ %16, %11 ], [ 0, %17 ], !dbg !254
  store i32 %19, ptr %2, align 4, !dbg !263
    #dbg_value(i32 %20, !214, !DIExpression(), !254)
  %21 = icmp eq i32 %1, 0, !dbg !264
  %22 = select i1 %21, i32 %20, i32 %1, !dbg !265
    #dbg_value(i32 %22, !214, !DIExpression(), !254)
  ret i32 %22, !dbg !266
}

; Function Attrs: noimplicitfloat
declare !dbg !267 dso_local void @Pad_GetSticks(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Pad_SetRepeat(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !271 {
    #dbg_value(i32 %0, !275, !DIExpression(), !278)
    #dbg_value(i32 %1, !276, !DIExpression(), !278)
    #dbg_value(i32 0, !277, !DIExpression(), !278)
    #dbg_value(i32 0, !277, !DIExpression(), !278)
  %3 = tail call ptr @Port_Pad(i32 noundef 0) #4, !dbg !279
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 412, !dbg !282
  store i32 %0, ptr %4, align 4, !dbg !283
  %5 = tail call ptr @Port_Pad(i32 noundef 0) #4, !dbg !284
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 416, !dbg !285
  store i32 %1, ptr %6, align 16, !dbg !286
    #dbg_value(i32 1, !277, !DIExpression(), !278)
  %7 = tail call ptr @Port_Pad(i32 noundef 1) #4, !dbg !279
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 412, !dbg !282
  store i32 %0, ptr %8, align 4, !dbg !287
  %9 = tail call ptr @Port_Pad(i32 noundef 1) #4, !dbg !284
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 416, !dbg !285
  store i32 %1, ptr %10, align 16, !dbg !288
    #dbg_value(i32 2, !277, !DIExpression(), !278)
  %11 = tail call ptr @Port_Pad(i32 noundef 2) #4, !dbg !279
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 412, !dbg !282
  store i32 %0, ptr %12, align 4, !dbg !289
  %13 = tail call ptr @Port_Pad(i32 noundef 2) #4, !dbg !284
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 416, !dbg !285
  store i32 %1, ptr %14, align 16, !dbg !290
    #dbg_value(i32 3, !277, !DIExpression(), !278)
  %15 = tail call ptr @Port_Pad(i32 noundef 3) #4, !dbg !279
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 412, !dbg !282
  store i32 %0, ptr %16, align 4, !dbg !291
  %17 = tail call ptr @Port_Pad(i32 noundef 3) #4, !dbg !284
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 416, !dbg !285
  store i32 %1, ptr %18, align 16, !dbg !292
    #dbg_value(i32 4, !277, !DIExpression(), !278)
  ret void, !dbg !293
}

; Function Attrs: noimplicitfloat
declare !dbg !294 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Pad_GetStatus(i32 noundef %0) local_unnamed_addr #3 !dbg !298 {
    #dbg_value(i32 %0, !302, !DIExpression(), !303)
  %2 = sext i32 %0 to i64, !dbg !304
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !304
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 384, !dbg !305
  %5 = load i32, ptr %4, align 16, !dbg !306
  ret i32 %5, !dbg !307
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Pad_GetLastStatus(i32 noundef %0) local_unnamed_addr #3 !dbg !308 {
    #dbg_value(i32 %0, !310, !DIExpression(), !311)
  %2 = sext i32 %0 to i64, !dbg !312
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !312
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 388, !dbg !313
  %5 = load i32, ptr %4, align 4, !dbg !314
  ret i32 %5, !dbg !315
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/game_pad.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Pad_UpdateGameButtons", scope: !11, file: !11, line: 6, type: !12, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/game_pad.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!18, !19, !87}
!18 = !DILocalVariable(name: "pad", arg: 1, scope: !10, file: !11, line: 6, type: !14)
!19 = !DILocalVariable(name: "p", scope: !10, file: !11, line: 7, type: !20)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !22, line: 129, baseType: !23)
!22 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !22, line: 93, size: 3584, align: 128, elements: !24)
!24 = !{!25, !31, !32, !33, !34, !38, !39, !43, !44, !47, !51, !55, !56, !57, !58, !61, !62, !63, !64, !65, !66, !67, !68, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !23, file: !22, line: 94, baseType: !26, size: 2048)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 2048, elements: !29)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !28)
!28 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!29 = !{!30}
!30 = !DISubrange(count: 256)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !23, file: !22, line: 95, baseType: !14, size: 32, offset: 2048)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !23, file: !22, line: 96, baseType: !14, size: 32, offset: 2080)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !23, file: !22, line: 97, baseType: !14, size: 32, offset: 2112)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !23, file: !22, line: 98, baseType: !35, size: 32, offset: 2144)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 32, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 4)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !23, file: !22, line: 99, baseType: !14, size: 32, offset: 2176)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !23, file: !22, line: 100, baseType: !40, size: 144, offset: 2208)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 144, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 18)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !23, file: !22, line: 101, baseType: !14, size: 32, offset: 2368)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !23, file: !22, line: 102, baseType: !45, size: 16, offset: 2400)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !46)
!46 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !23, file: !22, line: 103, baseType: !48, size: 16, offset: 2416)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 16, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 2)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !23, file: !22, line: 104, baseType: !52, size: 64, offset: 2432)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 64, elements: !49)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !54)
!54 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !23, file: !22, line: 105, baseType: !52, size: 64, offset: 2496)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !23, file: !22, line: 106, baseType: !14, size: 32, offset: 2560)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !23, file: !22, line: 107, baseType: !14, size: 32, offset: 2592)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !23, file: !22, line: 108, baseType: !59, size: 32, offset: 2624)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !60)
!60 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !23, file: !22, line: 109, baseType: !59, size: 32, offset: 2656)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !23, file: !22, line: 110, baseType: !59, size: 32, offset: 2688)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !23, file: !22, line: 111, baseType: !59, size: 32, offset: 2720)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !23, file: !22, line: 112, baseType: !14, size: 32, offset: 2752)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !23, file: !22, line: 113, baseType: !59, size: 32, offset: 2784)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !23, file: !22, line: 114, baseType: !53, size: 32, offset: 2816)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !23, file: !22, line: 115, baseType: !14, size: 32, offset: 2848)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !23, file: !22, line: 116, baseType: !69, size: 192, offset: 2880)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 192, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 24)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !23, file: !22, line: 117, baseType: !14, size: 32, offset: 3072)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !23, file: !22, line: 118, baseType: !14, size: 32, offset: 3104)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !23, file: !22, line: 119, baseType: !59, size: 32, offset: 3136)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !23, file: !22, line: 120, baseType: !59, size: 32, offset: 3168)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !23, file: !22, line: 121, baseType: !59, size: 32, offset: 3200)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !23, file: !22, line: 122, baseType: !14, size: 32, offset: 3232)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !23, file: !22, line: 123, baseType: !59, size: 32, offset: 3264)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !23, file: !22, line: 124, baseType: !14, size: 32, offset: 3296)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !23, file: !22, line: 125, baseType: !14, size: 32, offset: 3328)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !23, file: !22, line: 126, baseType: !52, size: 64, offset: 3360)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !23, file: !22, line: 127, baseType: !52, size: 64, offset: 3424)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !23, file: !22, line: 128, baseType: !84, size: 96, offset: 3488)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 96, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 12)
!87 = !DILocalVariable(name: "btn", scope: !10, file: !11, line: 8, type: !59)
!88 = !DILocation(line: 0, scope: !10)
!89 = !DILocation(line: 7, column: 31, scope: !10)
!90 = !DILocation(line: 7, column: 31, scope: !10, atomGroup: 1, atomRank: 3)
!91 = !DILocation(line: 7, column: 30, scope: !10, atomGroup: 1, atomRank: 2)
!92 = !DILocation(line: 10, column: 9, scope: !93)
!93 = distinct !DILexicalBlock(scope: !10, file: !11, line: 10, column: 9)
!94 = !DILocation(line: 10, column: 9, scope: !93, atomGroup: 3, atomRank: 2)
!95 = !DILocation(line: 10, column: 9, scope: !93, atomGroup: 3, atomRank: 1)
!96 = !DILocation(line: 13, column: 9, scope: !97)
!97 = distinct !DILexicalBlock(scope: !10, file: !11, line: 13, column: 9)
!98 = !DILocation(line: 13, column: 9, scope: !97, atomGroup: 5, atomRank: 2)
!99 = !DILocation(line: 13, column: 9, scope: !97, atomGroup: 5, atomRank: 1)
!100 = !DILocation(line: 16, column: 9, scope: !101)
!101 = distinct !DILexicalBlock(scope: !10, file: !11, line: 16, column: 9)
!102 = !DILocation(line: 16, column: 9, scope: !101, atomGroup: 7, atomRank: 2)
!103 = !DILocation(line: 16, column: 9, scope: !101, atomGroup: 7, atomRank: 1)
!104 = !DILocation(line: 19, column: 9, scope: !105)
!105 = distinct !DILexicalBlock(scope: !10, file: !11, line: 19, column: 9)
!106 = !DILocation(line: 19, column: 9, scope: !105, atomGroup: 9, atomRank: 2)
!107 = !DILocation(line: 19, column: 9, scope: !105, atomGroup: 9, atomRank: 1)
!108 = !DILocation(line: 22, column: 9, scope: !109)
!109 = distinct !DILexicalBlock(scope: !10, file: !11, line: 22, column: 9)
!110 = !DILocation(line: 22, column: 9, scope: !109, atomGroup: 11, atomRank: 2)
!111 = !DILocation(line: 22, column: 9, scope: !109, atomGroup: 11, atomRank: 1)
!112 = !DILocation(line: 25, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !10, file: !11, line: 25, column: 9)
!114 = !DILocation(line: 25, column: 9, scope: !113, atomGroup: 13, atomRank: 2)
!115 = !DILocation(line: 25, column: 9, scope: !113, atomGroup: 13, atomRank: 1)
!116 = !DILocation(line: 28, column: 9, scope: !117)
!117 = distinct !DILexicalBlock(scope: !10, file: !11, line: 28, column: 9)
!118 = !DILocation(line: 28, column: 9, scope: !117, atomGroup: 15, atomRank: 2)
!119 = !DILocation(line: 28, column: 9, scope: !117, atomGroup: 15, atomRank: 1)
!120 = !DILocation(line: 31, column: 9, scope: !121)
!121 = distinct !DILexicalBlock(scope: !10, file: !11, line: 31, column: 9)
!122 = !DILocation(line: 31, column: 9, scope: !121, atomGroup: 17, atomRank: 2)
!123 = !DILocation(line: 31, column: 9, scope: !121, atomGroup: 17, atomRank: 1)
!124 = !DILocation(line: 34, column: 9, scope: !125)
!125 = distinct !DILexicalBlock(scope: !10, file: !11, line: 34, column: 9)
!126 = !DILocation(line: 34, column: 9, scope: !125, atomGroup: 19, atomRank: 2)
!127 = !DILocation(line: 34, column: 9, scope: !125, atomGroup: 19, atomRank: 1)
!128 = !DILocation(line: 37, column: 9, scope: !129)
!129 = distinct !DILexicalBlock(scope: !10, file: !11, line: 37, column: 9)
!130 = !DILocation(line: 37, column: 9, scope: !129, atomGroup: 21, atomRank: 2)
!131 = !DILocation(line: 37, column: 9, scope: !129, atomGroup: 21, atomRank: 1)
!132 = !DILocation(line: 40, column: 9, scope: !133)
!133 = distinct !DILexicalBlock(scope: !10, file: !11, line: 40, column: 9)
!134 = !DILocation(line: 40, column: 9, scope: !133, atomGroup: 23, atomRank: 2)
!135 = !DILocation(line: 40, column: 9, scope: !133, atomGroup: 23, atomRank: 1)
!136 = !DILocation(line: 43, column: 9, scope: !137)
!137 = distinct !DILexicalBlock(scope: !10, file: !11, line: 43, column: 9)
!138 = !DILocation(line: 43, column: 9, scope: !137, atomGroup: 25, atomRank: 2)
!139 = !DILocation(line: 43, column: 9, scope: !137, atomGroup: 25, atomRank: 1)
!140 = !DILocation(line: 46, column: 9, scope: !141)
!141 = distinct !DILexicalBlock(scope: !10, file: !11, line: 46, column: 9)
!142 = !DILocation(line: 46, column: 9, scope: !141, atomGroup: 27, atomRank: 2)
!143 = !DILocation(line: 46, column: 9, scope: !141, atomGroup: 27, atomRank: 1)
!144 = !DILocation(line: 49, column: 9, scope: !145)
!145 = distinct !DILexicalBlock(scope: !10, file: !11, line: 49, column: 9)
!146 = !DILocation(line: 49, column: 9, scope: !145, atomGroup: 29, atomRank: 2)
!147 = !DILocation(line: 49, column: 9, scope: !145, atomGroup: 29, atomRank: 1)
!148 = !DILocation(line: 52, column: 9, scope: !149)
!149 = distinct !DILexicalBlock(scope: !10, file: !11, line: 52, column: 9)
!150 = !DILocation(line: 52, column: 9, scope: !149, atomGroup: 31, atomRank: 2)
!151 = !DILocation(line: 52, column: 9, scope: !149, atomGroup: 31, atomRank: 1)
!152 = !DILocation(line: 55, column: 9, scope: !153)
!153 = distinct !DILexicalBlock(scope: !10, file: !11, line: 55, column: 9)
!154 = !DILocation(line: 55, column: 9, scope: !153, atomGroup: 33, atomRank: 2)
!155 = !DILocation(line: 55, column: 9, scope: !153, atomGroup: 33, atomRank: 1)
!156 = !DILocation(line: 58, column: 9, scope: !157)
!157 = distinct !DILexicalBlock(scope: !10, file: !11, line: 58, column: 9)
!158 = !DILocation(line: 58, column: 9, scope: !157, atomGroup: 35, atomRank: 2)
!159 = !DILocation(line: 58, column: 9, scope: !157, atomGroup: 35, atomRank: 1)
!160 = !DILocation(line: 61, column: 9, scope: !161)
!161 = distinct !DILexicalBlock(scope: !10, file: !11, line: 61, column: 9)
!162 = !DILocation(line: 61, column: 9, scope: !161, atomGroup: 37, atomRank: 2)
!163 = !DILocation(line: 61, column: 9, scope: !161, atomGroup: 37, atomRank: 1)
!164 = !DILocation(line: 64, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !10, file: !11, line: 64, column: 9)
!166 = !DILocation(line: 64, column: 9, scope: !165, atomGroup: 39, atomRank: 2)
!167 = !DILocation(line: 64, column: 9, scope: !165, atomGroup: 39, atomRank: 1)
!168 = !DILocation(line: 67, column: 9, scope: !169)
!169 = distinct !DILexicalBlock(scope: !10, file: !11, line: 67, column: 9)
!170 = !DILocation(line: 67, column: 9, scope: !169, atomGroup: 41, atomRank: 2)
!171 = !DILocation(line: 67, column: 9, scope: !169, atomGroup: 41, atomRank: 1)
!172 = !DILocation(line: 70, column: 9, scope: !173)
!173 = distinct !DILexicalBlock(scope: !10, file: !11, line: 70, column: 9)
!174 = !DILocation(line: 70, column: 9, scope: !173, atomGroup: 43, atomRank: 2)
!175 = !DILocation(line: 70, column: 9, scope: !173, atomGroup: 43, atomRank: 1)
!176 = !DILocation(line: 73, column: 9, scope: !177)
!177 = distinct !DILexicalBlock(scope: !10, file: !11, line: 73, column: 9)
!178 = !DILocation(line: 73, column: 9, scope: !177, atomGroup: 45, atomRank: 2)
!179 = !DILocation(line: 73, column: 9, scope: !177, atomGroup: 45, atomRank: 1)
!180 = !DILocation(line: 76, column: 9, scope: !181)
!181 = distinct !DILexicalBlock(scope: !10, file: !11, line: 76, column: 9)
!182 = !DILocation(line: 76, column: 9, scope: !181, atomGroup: 47, atomRank: 2)
!183 = !DILocation(line: 76, column: 9, scope: !181, atomGroup: 47, atomRank: 1)
!184 = !DILocation(line: 79, column: 9, scope: !185)
!185 = distinct !DILexicalBlock(scope: !10, file: !11, line: 79, column: 9)
!186 = !DILocation(line: 79, column: 9, scope: !185, atomGroup: 49, atomRank: 2)
!187 = !DILocation(line: 79, column: 9, scope: !185, atomGroup: 49, atomRank: 1)
!188 = !DILocation(line: 82, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !10, file: !11, line: 82, column: 9)
!190 = !DILocation(line: 82, column: 9, scope: !189, atomGroup: 51, atomRank: 2)
!191 = !DILocation(line: 82, column: 9, scope: !189, atomGroup: 51, atomRank: 1)
!192 = !DILocation(line: 86, column: 32, scope: !10)
!193 = !DILocation(line: 86, column: 28, scope: !10)
!194 = !DILocation(line: 86, column: 26, scope: !10, atomGroup: 53, atomRank: 2)
!195 = !DILocation(line: 86, column: 8, scope: !10)
!196 = !DILocation(line: 86, column: 20, scope: !10, atomGroup: 53, atomRank: 1)
!197 = !DILocation(line: 87, column: 17, scope: !10, atomGroup: 54, atomRank: 1)
!198 = !DILocation(line: 88, column: 68, scope: !10)
!199 = !DILocation(line: 88, column: 64, scope: !10)
!200 = !DILocation(line: 88, column: 89, scope: !10)
!201 = !DILocation(line: 88, column: 85, scope: !10)
!202 = !DILocalVariable(name: "held", arg: 1, scope: !203, file: !11, line: 97, type: !59)
!203 = distinct !DISubprogram(name: "Pad_CalcRepeat", scope: !11, file: !11, line: 97, type: !204, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !208, keyInstructions: true)
!204 = !DISubroutineType(types: !205)
!205 = !{!59, !59, !59, !206, !207, !14, !14}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!208 = !{!202, !209, !210, !211, !212, !213, !214}
!209 = !DILocalVariable(name: "pressed", arg: 2, scope: !203, file: !11, line: 97, type: !59)
!210 = !DILocalVariable(name: "timer", arg: 3, scope: !203, file: !11, line: 97, type: !206)
!211 = !DILocalVariable(name: "last", arg: 4, scope: !203, file: !11, line: 97, type: !207)
!212 = !DILocalVariable(name: "delay", arg: 5, scope: !203, file: !11, line: 97, type: !14)
!213 = !DILocalVariable(name: "interval", arg: 6, scope: !203, file: !11, line: 97, type: !14)
!214 = !DILocalVariable(name: "result", scope: !203, file: !11, line: 98, type: !59)
!215 = !DILocation(line: 0, scope: !203, inlinedAt: !216)
!216 = distinct !DILocation(line: 88, column: 28, scope: !10)
!217 = !DILocation(line: 100, column: 17, scope: !218, inlinedAt: !216)
!218 = distinct !DILexicalBlock(scope: !203, file: !11, line: 100, column: 9)
!219 = !DILocation(line: 100, column: 14, scope: !218, inlinedAt: !216, atomGroup: 2, atomRank: 2)
!220 = !DILocation(line: 100, column: 23, scope: !218, inlinedAt: !216, atomGroup: 2, atomRank: 1)
!221 = !DILocation(line: 89, column: 62, scope: !10)
!222 = !DILocation(line: 101, column: 13, scope: !223, inlinedAt: !216)
!223 = distinct !DILexicalBlock(scope: !224, file: !11, line: 101, column: 13)
!224 = distinct !DILexicalBlock(scope: !218, file: !11, line: 100, column: 37)
!225 = !DILocation(line: 101, column: 13, scope: !223, inlinedAt: !216, atomGroup: 4, atomRank: 2)
!226 = !DILocation(line: 101, column: 22, scope: !223, inlinedAt: !216, atomGroup: 5, atomRank: 2)
!227 = !DILocation(line: 101, column: 22, scope: !223, inlinedAt: !216, atomGroup: 5, atomRank: 1)
!228 = !DILocation(line: 89, column: 46, scope: !10)
!229 = !DILocation(line: 106, column: 15, scope: !230, inlinedAt: !216, atomGroup: 8, atomRank: 1)
!230 = distinct !DILexicalBlock(scope: !218, file: !11, line: 105, column: 12)
!231 = !DILocation(line: 0, scope: !218, inlinedAt: !216)
!232 = !DILocation(line: 109, column: 17, scope: !233, inlinedAt: !216, atomGroup: 10, atomRank: 2)
!233 = distinct !DILexicalBlock(scope: !203, file: !11, line: 109, column: 9)
!234 = !DILocation(line: 109, column: 17, scope: !233, inlinedAt: !216, atomGroup: 10, atomRank: 1)
!235 = !DILocation(line: 88, column: 15, scope: !10)
!236 = !DILocation(line: 88, column: 26, scope: !10, atomGroup: 55, atomRank: 1)
!237 = !DILocation(line: 90, column: 27, scope: !10)
!238 = !DILocation(line: 90, column: 24, scope: !10)
!239 = !DILocation(line: 90, column: 40, scope: !10)
!240 = !DILocation(line: 90, column: 37, scope: !10)
!241 = !DILocation(line: 90, column: 5, scope: !10)
!242 = !DILocation(line: 91, column: 12, scope: !243)
!243 = distinct !DILexicalBlock(scope: !10, file: !11, line: 91, column: 9)
!244 = !DILocation(line: 91, column: 19, scope: !243, atomGroup: 56, atomRank: 2)
!245 = !DILocation(line: 91, column: 19, scope: !243, atomGroup: 56, atomRank: 1)
!246 = !DILocation(line: 92, column: 12, scope: !247)
!247 = distinct !DILexicalBlock(scope: !243, file: !11, line: 91, column: 24)
!248 = !DILocation(line: 92, column: 23, scope: !247, atomGroup: 57, atomRank: 1)
!249 = !DILocation(line: 93, column: 5, scope: !247)
!250 = !DILocation(line: 94, column: 1, scope: !10, atomGroup: 58, atomRank: 1)
!251 = !DISubprogram(name: "Pad_IsHeld", scope: !22, file: !22, line: 146, type: !252, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DISubroutineType(types: !253)
!253 = !{!14, !14, !59}
!254 = !DILocation(line: 0, scope: !203)
!255 = !DILocation(line: 100, column: 17, scope: !218)
!256 = !DILocation(line: 100, column: 14, scope: !218, atomGroup: 2, atomRank: 2)
!257 = !DILocation(line: 100, column: 23, scope: !218, atomGroup: 2, atomRank: 1)
!258 = !DILocation(line: 101, column: 13, scope: !223)
!259 = !DILocation(line: 101, column: 13, scope: !223, atomGroup: 4, atomRank: 2)
!260 = !DILocation(line: 101, column: 22, scope: !223, atomGroup: 5, atomRank: 2)
!261 = !DILocation(line: 101, column: 22, scope: !223, atomGroup: 5, atomRank: 1)
!262 = !DILocation(line: 106, column: 15, scope: !230, atomGroup: 8, atomRank: 1)
!263 = !DILocation(line: 0, scope: !218)
!264 = !DILocation(line: 109, column: 17, scope: !233, atomGroup: 10, atomRank: 2)
!265 = !DILocation(line: 109, column: 17, scope: !233, atomGroup: 10, atomRank: 1)
!266 = !DILocation(line: 112, column: 5, scope: !203, atomGroup: 13, atomRank: 1)
!267 = !DISubprogram(name: "Pad_GetSticks", scope: !22, file: !22, line: 149, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!268 = !DISubroutineType(types: !269)
!269 = !{null, !14, !270, !270}
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!271 = distinct !DISubprogram(name: "Pad_SetRepeat", scope: !11, file: !11, line: 116, type: !272, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !274, keyInstructions: true)
!272 = !DISubroutineType(types: !273)
!273 = !{null, !14, !14}
!274 = !{!275, !276, !277}
!275 = !DILocalVariable(name: "delay", arg: 1, scope: !271, file: !11, line: 116, type: !14)
!276 = !DILocalVariable(name: "interval", arg: 2, scope: !271, file: !11, line: 116, type: !14)
!277 = !DILocalVariable(name: "i", scope: !271, file: !11, line: 117, type: !14)
!278 = !DILocation(line: 0, scope: !271)
!279 = !DILocation(line: 121, column: 9, scope: !280)
!280 = distinct !DILexicalBlock(scope: !281, file: !11, line: 120, column: 33)
!281 = distinct !DILexicalBlock(scope: !271, file: !11, line: 120, column: 5)
!282 = !DILocation(line: 121, column: 22, scope: !280)
!283 = !DILocation(line: 121, column: 34, scope: !280, atomGroup: 4, atomRank: 1)
!284 = !DILocation(line: 122, column: 9, scope: !280)
!285 = !DILocation(line: 122, column: 22, scope: !280)
!286 = !DILocation(line: 122, column: 37, scope: !280, atomGroup: 5, atomRank: 1)
!287 = !DILocation(line: 121, column: 34, scope: !280, atomGroup: 61, atomRank: 1)
!288 = !DILocation(line: 122, column: 37, scope: !280, atomGroup: 62, atomRank: 1)
!289 = !DILocation(line: 121, column: 34, scope: !280, atomGroup: 66, atomRank: 1)
!290 = !DILocation(line: 122, column: 37, scope: !280, atomGroup: 67, atomRank: 1)
!291 = !DILocation(line: 121, column: 34, scope: !280, atomGroup: 71, atomRank: 1)
!292 = !DILocation(line: 122, column: 37, scope: !280, atomGroup: 72, atomRank: 1)
!293 = !DILocation(line: 130, column: 1, scope: !271, atomGroup: 8, atomRank: 1)
!294 = !DISubprogram(name: "Port_Pad", scope: !22, file: !22, line: 137, type: !295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!295 = !DISubroutineType(types: !296)
!296 = !{!297, !14}
!297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!298 = distinct !DISubprogram(name: "Pad_GetStatus", scope: !11, file: !11, line: 133, type: !299, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !301, keyInstructions: true)
!299 = !DISubroutineType(types: !300)
!300 = !{!14, !14}
!301 = !{!302}
!302 = !DILocalVariable(name: "pad", arg: 1, scope: !298, file: !11, line: 133, type: !14)
!303 = !DILocation(line: 0, scope: !298)
!304 = !DILocation(line: 134, column: 12, scope: !298)
!305 = !DILocation(line: 134, column: 22, scope: !298)
!306 = !DILocation(line: 134, column: 22, scope: !298, atomGroup: 1, atomRank: 2)
!307 = !DILocation(line: 134, column: 5, scope: !298, atomGroup: 1, atomRank: 1)
!308 = distinct !DISubprogram(name: "Pad_GetLastStatus", scope: !11, file: !11, line: 138, type: !299, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !309, keyInstructions: true)
!309 = !{!310}
!310 = !DILocalVariable(name: "pad", arg: 1, scope: !308, file: !11, line: 138, type: !14)
!311 = !DILocation(line: 0, scope: !308)
!312 = !DILocation(line: 139, column: 12, scope: !308)
!313 = !DILocation(line: 139, column: 22, scope: !308)
!314 = !DILocation(line: 139, column: 22, scope: !308, atomGroup: 1, atomRank: 2)
!315 = !DILocation(line: 139, column: 5, scope: !308, atomGroup: 1, atomRank: 1)
