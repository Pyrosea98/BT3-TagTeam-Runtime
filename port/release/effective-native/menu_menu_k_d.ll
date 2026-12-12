; ModuleID = '/src/src/menu/menu_k_d.c'
source_filename = "/src/src/menu/menu_k_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gTourBg = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [20 x i8] c"mc_bg_move_obj_kumo\00", align 1, !dbg !25
@switch.table.TourBg_Init = private unnamed_addr constant [5 x i32] [i32 64, i32 80, i32 64, i32 64, i32 64], align 4
@switch.table.TourBg_Init.1 = private unnamed_addr constant [5 x i32] [i32 68, i32 84, i32 68, i32 68, i32 68], align 4
@switch.table.TourBg_Init.2 = private unnamed_addr constant [5 x i32] [i32 72, i32 88, i32 72, i32 72, i32 72], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourBg_Init(ptr noundef %0, i32 noundef %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #0 !dbg !73 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !83
    #dbg_assign(i1 poison, !82, !DIExpression(), !83, ptr %4, !DIExpression(), !84)
    #dbg_value(ptr %0, !79, !DIExpression(), !84)
    #dbg_value(i32 %1, !80, !DIExpression(), !84)
    #dbg_value(ptr %2, !81, !DIExpression(), !84)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !85
    #dbg_assign(ptr addrspace(271) null, !82, !DIExpression(), !86, ptr %4, !DIExpression(), !84)
  %5 = tail call ptr @Heap_Alloc(i32 noundef 104, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !87
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !88
  store ptr addrspace(271) %6, ptr @gTourBg, align 4, !dbg !89
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 104) #4, !dbg !90
  %8 = tail call ptr @Sprite_Unpack(ptr noundef %0, ptr noundef null, ptr noundef null) #4, !dbg !91
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !92
  %10 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !93
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 4, !dbg !94
  %11 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !95
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !96
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !97
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !97
  %15 = and i32 %14, -4, !dbg !98
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %15, !dbg !99
  store ptr addrspace(271) %16, ptr %4, align 4, !dbg !100, !DIAssignID !101
    #dbg_assign(ptr addrspace(271) %16, !82, !DIExpression(), !101, ptr %4, !DIExpression(), !84)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !102
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %17, ptr noundef %17) #4, !dbg !103
  %18 = load ptr addrspace(271), ptr %4, align 4, !dbg !104
  %19 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !105
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !106
  store ptr addrspace(271) %18, ptr addrspace(271) %20, align 4, !dbg !107
  %21 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !108
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !109
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !110
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !110
  %25 = and i32 %24, -4, !dbg !111
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %25, !dbg !112
  store ptr addrspace(271) %26, ptr %4, align 4, !dbg !113, !DIAssignID !114
    #dbg_assign(ptr addrspace(271) %26, !82, !DIExpression(), !114, ptr %4, !DIExpression(), !84)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !115
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %27, ptr noundef %27) #4, !dbg !116
  switch i32 %1, label %85 [
    i32 0, label %28
    i32 2, label %28
    i32 4, label %28
    i32 1, label %32
    i32 3, label %60
  ], !dbg !117

28:                                               ; preds = %3, %3, %3
  %29 = load ptr addrspace(271), ptr %4, align 4, !dbg !118
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !120
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !120
  br label %64, !dbg !121

32:                                               ; preds = %3
  %33 = load ptr addrspace(271), ptr %4, align 4, !dbg !122
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !123
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !123
  %36 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !124
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 52, !dbg !125
  store ptr addrspace(271) %35, ptr addrspace(271) %37, align 4, !dbg !126
  %38 = load ptr addrspace(271), ptr %4, align 4, !dbg !127
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !128
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !128
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 64, !dbg !129
  %42 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !130
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 68, !dbg !130
  store ptr addrspace(271) %41, ptr addrspace(271) %43, align 4, !dbg !131
  %44 = load ptr addrspace(271), ptr %4, align 4, !dbg !132
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !133
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !133
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 128, !dbg !134
  %48 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !135
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 64, !dbg !135
  store ptr addrspace(271) %47, ptr addrspace(271) %49, align 4, !dbg !136
  %50 = load ptr addrspace(271), ptr %4, align 4, !dbg !137
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !138
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !138
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 192, !dbg !139
  %54 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !140
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 60, !dbg !140
  store ptr addrspace(271) %53, ptr addrspace(271) %55, align 4, !dbg !141
  %56 = load ptr addrspace(271), ptr %4, align 4, !dbg !142
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !143
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !143
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 256, !dbg !144
  br label %64, !dbg !145

60:                                               ; preds = %3
  %61 = load ptr addrspace(271), ptr %4, align 4, !dbg !146
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !147
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !147
  br label %64, !dbg !148

64:                                               ; preds = %28, %32, %60
  %65 = phi i32 [ 52, %60 ], [ 56, %32 ], [ 52, %28 ]
  %66 = phi ptr addrspace(271) [ %63, %60 ], [ %59, %32 ], [ %31, %28 ]
  %67 = phi i32 [ 64, %60 ], [ 320, %32 ], [ 64, %28 ]
  %68 = phi i32 [ 56, %60 ], [ 76, %32 ], [ 60, %28 ]
  %69 = phi i32 [ 128, %60 ], [ 384, %32 ], [ 128, %28 ]
  %70 = phi i32 [ 60, %60 ], [ 72, %32 ], [ 56, %28 ]
  %71 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !149
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 %65, !dbg !149
  store ptr addrspace(271) %66, ptr addrspace(271) %72, align 4, !dbg !149
  %73 = load ptr addrspace(271), ptr %4, align 4, !dbg !149
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !149
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !149
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 %67, !dbg !149
  %77 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !149
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 %68, !dbg !149
  store ptr addrspace(271) %76, ptr addrspace(271) %78, align 4, !dbg !149
  %79 = load ptr addrspace(271), ptr %4, align 4, !dbg !149
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !149
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !149
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 %69, !dbg !149
  %83 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !149
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 %70, !dbg !149
  store ptr addrspace(271) %82, ptr addrspace(271) %84, align 4, !dbg !149
  br label %85, !dbg !150

85:                                               ; preds = %64, %3
  %86 = icmp ne ptr %2, null, !dbg !150
  %87 = icmp ult i32 %1, 5
  %88 = and i1 %86, %87, !dbg !152
  br i1 %88, label %89, label %110, !dbg !152

89:                                               ; preds = %85
  %90 = zext nneg i32 %1 to i64, !dbg !153
  %91 = getelementptr inbounds nuw i32, ptr @switch.table.TourBg_Init, i64 %90, !dbg !153
  %92 = load i32, ptr %91, align 4, !dbg !153
  %93 = zext nneg i32 %1 to i64, !dbg !153
  %94 = getelementptr inbounds nuw i32, ptr @switch.table.TourBg_Init.1, i64 %93, !dbg !153
  %95 = load i32, ptr %94, align 4, !dbg !153
  %96 = zext nneg i32 %1 to i64, !dbg !153
  %97 = getelementptr inbounds nuw i32, ptr @switch.table.TourBg_Init.2, i64 %96, !dbg !153
  %98 = load i32, ptr %97, align 4, !dbg !153
  %99 = load ptr addrspace(271), ptr %2, align 4, !dbg !155
  %100 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !155
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 %92, !dbg !155
  store ptr addrspace(271) %99, ptr addrspace(271) %101, align 4, !dbg !155
  %102 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !155
  %103 = load ptr addrspace(271), ptr %102, align 4, !dbg !155
  %104 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !155
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 %95, !dbg !155
  store ptr addrspace(271) %103, ptr addrspace(271) %105, align 4, !dbg !155
  %106 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !155
  %107 = load ptr addrspace(271), ptr %106, align 4, !dbg !155
  %108 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !155
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 %98, !dbg !155
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !155
  br label %110, !dbg !157

110:                                              ; preds = %89, %85
  %111 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !157
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 4, !dbg !158
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !159
  %114 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !160
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 12, !dbg !161
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !161
  %117 = and i32 %116, -4, !dbg !162
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 %117, !dbg !163
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !164
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 52, !dbg !165
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !166
  call void @Flash_Create(ptr noundef %113, ptr noundef %119, ptr noundef %121) #4, !dbg !167
  %122 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !168
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 4, !dbg !169
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !170
  call void @Flash_Play(ptr noundef %124, i32 noundef 1) #4, !dbg !171
  %125 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !172
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 96, !dbg !173
  store i32 %1, ptr addrspace(271) %126, align 4, !dbg !174
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !175
  ret void, !dbg !176
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !177 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !183 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !190 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourBg_Term() local_unnamed_addr #0 !dbg !197 {
    #dbg_value(i32 0, !201, !DIExpression(), !202)
    #dbg_value(i32 poison, !201, !DIExpression(), !202)
  %1 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !203
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !206
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !207
  tail call void @Flash_Destroy(ptr noundef %3) #4, !dbg !208
    #dbg_value(i32 poison, !201, !DIExpression(), !202)
  %4 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !209
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !211
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !212
  br i1 %6, label %11, label %7, !dbg !213

7:                                                ; preds = %0
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !214
  tail call void @Heap_Free(ptr noundef %8) #4, !dbg !216
  %9 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !217
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !218
  %10 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !219
  br label %11, !dbg !221

11:                                               ; preds = %7, %0
  %12 = phi ptr addrspace(271) [ %10, %7 ], [ %4, %0 ], !dbg !219
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !222
  br i1 %13, label %16, label %14, !dbg !223

14:                                               ; preds = %11
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !224
  tail call void @Heap_Free(ptr noundef %15) #4, !dbg !226
  store ptr addrspace(271) null, ptr @gTourBg, align 4, !dbg !227
  br label %16, !dbg !228

16:                                               ; preds = %14, %11
  ret void, !dbg !229
}

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourBg_Draw() local_unnamed_addr #0 !dbg !236 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !256
    #dbg_assign(i1 poison, !238, !DIExpression(), !256, ptr %1, !DIExpression(), !257)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !258
    #dbg_assign(i1 poison, !244, !DIExpression(), !258, ptr %2, !DIExpression(), !257)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !259
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !260
    #dbg_value(i32 0, !255, !DIExpression(), !257)
    #dbg_value(i32 poison, !255, !DIExpression(), !257)
  %3 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !261
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !264
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !265
  tail call void @Flash_Advance(ptr noundef %5) #4, !dbg !266
    #dbg_value(i32 poison, !255, !DIExpression(), !257)
  %6 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !267
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !268
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !268
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !267
  tail call void @Sprite_DrawPicture(ptr noundef %9, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !269
  %10 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !270
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !271
    #dbg_value(ptr addrspace(271) %11, !253, !DIExpression(), !257)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !272
  store i32 256, ptr %12, align 4, !dbg !273, !DIAssignID !274
    #dbg_assign(i32 256, !244, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !274, ptr %12, !DIExpression(), !257)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !275
  store i32 512, ptr %13, align 4, !dbg !276, !DIAssignID !277
    #dbg_assign(i32 512, !244, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !277, ptr %13, !DIExpression(), !257)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !278
  store i32 0, ptr %14, align 4, !dbg !279, !DIAssignID !280
    #dbg_assign(i32 0, !244, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !280, ptr %14, !DIExpression(), !257)
  store i32 0, ptr %2, align 4, !dbg !281, !DIAssignID !282
    #dbg_assign(i32 0, !244, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !282, ptr %2, !DIExpression(), !257)
  %15 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !283
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %1) #4, !dbg !284
  %16 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !285
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 96, !dbg !286
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !287
  switch i32 %18, label %25 [
    i32 0, label %21
    i32 2, label %19
    i32 4, label %20
  ], !dbg !288

19:                                               ; preds = %0
  br label %21, !dbg !289

20:                                               ; preds = %0
  br label %21, !dbg !291

21:                                               ; preds = %0, %19, %20
  %22 = phi float [ 0x3FC3DC0120000000, %20 ], [ 0xBFC5D867C0000000, %19 ], [ 0xBFC2345660000000, %0 ]
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 100, !dbg !292
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !292
  call void @FlashAnim_Scroll(ptr noundef %15, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %24, ptr noundef null, float noundef %22, float noundef 0.000000e+00) #4, !dbg !292
  br label %25, !dbg !293

25:                                               ; preds = %21, %0
  %26 = load ptr addrspace(271), ptr @gTourBg, align 4, !dbg !293
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !294
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !295
  call void @Flash_Draw(ptr noundef %28) #4, !dbg !296
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !297
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !297
  ret void, !dbg !298
}

; Function Attrs: noimplicitfloat
declare !dbg !299 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !300 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !303 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!65, !66, !67, !68, !69, !70, !71}
!llvm.ident = !{!72}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gTourBg", scope: !2, file: !27, line: 9, type: !32, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_k_d.c", directory: "/src")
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
!24 = !{!0, !25}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !27, line: 118, type: !28, isLocal: true, isDefinition: true)
!27 = !DIFile(filename: "src/menu/menu_k_d.c", directory: "/src")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 160, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !{!31}
!31 = !DISubrange(count: 20)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourBg", file: !34, line: 291, baseType: !35)
!34 = !DIFile(filename: "include/menu/menu_k.h", directory: "/src")
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourBg", file: !34, line: 284, size: 832, elements: !36)
!36 = !{!37, !38, !56, !57, !61, !62}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !35, file: !34, line: 285, baseType: !21, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !35, file: !34, line: 286, baseType: !39, size: 352, offset: 32)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 352, elements: !54)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !7, line: 27, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !7, line: 20, size: 352, elements: !42)
!42 = !{!43, !44, !47, !48, !49, !50}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !41, file: !7, line: 21, baseType: !18, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !41, file: !7, line: 22, baseType: !45, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !41, file: !7, line: 23, baseType: !22, size: 32, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !41, file: !7, line: 24, baseType: !22, size: 32, offset: 96)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !41, file: !7, line: 25, baseType: !22, size: 32, offset: 128)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !41, file: !7, line: 26, baseType: !51, size: 192, offset: 160)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 192, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 6)
!54 = !{!55}
!55 = !DISubrange(count: 1)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !35, file: !34, line: 287, baseType: !46, size: 32, offset: 384)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !35, file: !34, line: 288, baseType: !58, size: 352, offset: 416)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 352, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 11)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !35, file: !34, line: 289, baseType: !12, size: 32, offset: 768)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !35, file: !34, line: 290, baseType: !63, size: 32, offset: 800)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !13, line: 21, baseType: !64)
!64 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!65 = !{i32 7, !"Dwarf Version", i32 4}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 2}
!68 = !{i32 8, !"PIC Level", i32 2}
!69 = !{i32 7, !"uwtable", i32 2}
!70 = !{i32 1, !"MaxTLSAlign", i32 65536}
!71 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!72 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!73 = distinct !DISubprogram(name: "TourBg_Init", scope: !27, file: !27, line: 19, type: !74, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !78, keyInstructions: true)
!74 = !DISubroutineType(types: !75)
!75 = !{null, !76, !22, !77}
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!78 = !{!79, !80, !81, !82}
!79 = !DILocalVariable(name: "file", arg: 1, scope: !73, file: !27, line: 19, type: !76)
!80 = !DILocalVariable(name: "kind", arg: 2, scope: !73, file: !27, line: 19, type: !22)
!81 = !DILocalVariable(name: "tex", arg: 3, scope: !73, file: !27, line: 19, type: !77)
!82 = !DILocalVariable(name: "res", scope: !73, file: !27, line: 20, type: !5)
!83 = distinct !DIAssignID()
!84 = !DILocation(line: 0, scope: !73)
!85 = !DILocation(line: 20, column: 5, scope: !73)
!86 = distinct !DIAssignID()
!87 = !DILocation(line: 22, column: 15, scope: !73, atomGroup: 2, atomRank: 3)
!88 = !DILocation(line: 22, column: 15, scope: !73, atomGroup: 2, atomRank: 2)
!89 = !DILocation(line: 22, column: 13, scope: !73, atomGroup: 2, atomRank: 1)
!90 = !DILocation(line: 23, column: 5, scope: !73)
!91 = !DILocation(line: 24, column: 20, scope: !73, atomGroup: 3, atomRank: 3)
!92 = !DILocation(line: 24, column: 20, scope: !73, atomGroup: 3, atomRank: 2)
!93 = !DILocation(line: 24, column: 5, scope: !73)
!94 = !DILocation(line: 24, column: 18, scope: !73, atomGroup: 3, atomRank: 1)
!95 = !DILocation(line: 25, column: 62, scope: !73)
!96 = !DILocation(line: 25, column: 71, scope: !73)
!97 = !DILocation(line: 25, column: 80, scope: !73)
!98 = !DILocation(line: 25, column: 129, scope: !73)
!99 = !DILocation(line: 25, column: 76, scope: !73, atomGroup: 4, atomRank: 2)
!100 = !DILocation(line: 25, column: 9, scope: !73, atomGroup: 4, atomRank: 1)
!101 = distinct !DIAssignID()
!102 = !DILocation(line: 25, column: 163, scope: !73)
!103 = !DILocation(line: 25, column: 137, scope: !73)
!104 = !DILocation(line: 26, column: 19, scope: !73, atomGroup: 5, atomRank: 2)
!105 = !DILocation(line: 26, column: 5, scope: !73)
!106 = !DILocation(line: 26, column: 14, scope: !73)
!107 = !DILocation(line: 26, column: 17, scope: !73, atomGroup: 5, atomRank: 1)
!108 = !DILocation(line: 27, column: 62, scope: !73)
!109 = !DILocation(line: 27, column: 71, scope: !73)
!110 = !DILocation(line: 27, column: 80, scope: !73)
!111 = !DILocation(line: 27, column: 129, scope: !73)
!112 = !DILocation(line: 27, column: 76, scope: !73, atomGroup: 6, atomRank: 2)
!113 = !DILocation(line: 27, column: 9, scope: !73, atomGroup: 6, atomRank: 1)
!114 = distinct !DIAssignID()
!115 = !DILocation(line: 27, column: 163, scope: !73)
!116 = !DILocation(line: 27, column: 137, scope: !73)
!117 = !DILocation(line: 28, column: 5, scope: !73, atomGroup: 7, atomRank: 1)
!118 = !DILocation(line: 32, column: 29, scope: !119)
!119 = distinct !DILexicalBlock(scope: !73, file: !27, line: 28, column: 19)
!120 = !DILocation(line: 32, column: 35, scope: !119)
!121 = !DILocation(line: 35, column: 9, scope: !119, atomGroup: 11, atomRank: 1)
!122 = !DILocation(line: 37, column: 29, scope: !119)
!123 = !DILocation(line: 37, column: 35, scope: !119)
!124 = !DILocation(line: 37, column: 9, scope: !119)
!125 = !DILocation(line: 37, column: 18, scope: !119)
!126 = !DILocation(line: 37, column: 25, scope: !119, atomGroup: 12, atomRank: 1)
!127 = !DILocation(line: 38, column: 29, scope: !119)
!128 = !DILocation(line: 38, column: 35, scope: !119)
!129 = !DILocation(line: 38, column: 39, scope: !119, atomGroup: 13, atomRank: 2)
!130 = !DILocation(line: 38, column: 9, scope: !119)
!131 = !DILocation(line: 38, column: 25, scope: !119, atomGroup: 13, atomRank: 1)
!132 = !DILocation(line: 39, column: 29, scope: !119)
!133 = !DILocation(line: 39, column: 35, scope: !119)
!134 = !DILocation(line: 39, column: 39, scope: !119, atomGroup: 14, atomRank: 2)
!135 = !DILocation(line: 39, column: 9, scope: !119)
!136 = !DILocation(line: 39, column: 25, scope: !119, atomGroup: 14, atomRank: 1)
!137 = !DILocation(line: 40, column: 29, scope: !119)
!138 = !DILocation(line: 40, column: 35, scope: !119)
!139 = !DILocation(line: 40, column: 39, scope: !119, atomGroup: 15, atomRank: 2)
!140 = !DILocation(line: 40, column: 9, scope: !119)
!141 = !DILocation(line: 40, column: 25, scope: !119, atomGroup: 15, atomRank: 1)
!142 = !DILocation(line: 41, column: 29, scope: !119)
!143 = !DILocation(line: 41, column: 35, scope: !119)
!144 = !DILocation(line: 41, column: 39, scope: !119, atomGroup: 16, atomRank: 2)
!145 = !DILocation(line: 44, column: 9, scope: !119, atomGroup: 19, atomRank: 1)
!146 = !DILocation(line: 46, column: 29, scope: !119)
!147 = !DILocation(line: 46, column: 35, scope: !119)
!148 = !DILocation(line: 49, column: 9, scope: !119, atomGroup: 23, atomRank: 1)
!149 = !DILocation(line: 0, scope: !119)
!150 = !DILocation(line: 51, column: 13, scope: !151, atomGroup: 24, atomRank: 2)
!151 = distinct !DILexicalBlock(scope: !73, file: !27, line: 51, column: 9)
!152 = !DILocation(line: 51, column: 13, scope: !151, atomGroup: 24, atomRank: 1)
!153 = !DILocation(line: 52, column: 9, scope: !154, atomGroup: 25, atomRank: 1)
!154 = distinct !DILexicalBlock(scope: !151, file: !27, line: 51, column: 19)
!155 = !DILocation(line: 0, scope: !156)
!156 = distinct !DILexicalBlock(scope: !154, file: !27, line: 52, column: 23)
!157 = !DILocation(line: 80, column: 19, scope: !73)
!158 = !DILocation(line: 80, column: 28, scope: !73)
!159 = !DILocation(line: 80, column: 18, scope: !73)
!160 = !DILocation(line: 80, column: 71, scope: !73)
!161 = !DILocation(line: 80, column: 80, scope: !73)
!162 = !DILocation(line: 80, column: 129, scope: !73)
!163 = !DILocation(line: 80, column: 76, scope: !73)
!164 = !DILocation(line: 80, column: 38, scope: !73)
!165 = !DILocation(line: 80, column: 146, scope: !73)
!166 = !DILocation(line: 80, column: 137, scope: !73)
!167 = !DILocation(line: 80, column: 5, scope: !73)
!168 = !DILocation(line: 81, column: 17, scope: !73)
!169 = !DILocation(line: 81, column: 26, scope: !73)
!170 = !DILocation(line: 81, column: 16, scope: !73)
!171 = !DILocation(line: 81, column: 5, scope: !73)
!172 = !DILocation(line: 82, column: 5, scope: !73)
!173 = !DILocation(line: 82, column: 14, scope: !73)
!174 = !DILocation(line: 82, column: 19, scope: !73, atomGroup: 46, atomRank: 1)
!175 = !DILocation(line: 83, column: 1, scope: !73)
!176 = !DILocation(line: 83, column: 1, scope: !73, atomGroup: 47, atomRank: 1)
!177 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!178 = !DISubroutineType(types: !179)
!179 = !{!76, !12, !22, !12, !12}
!180 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DISubroutineType(types: !182)
!182 = !{!76, !76, !12, !22}
!183 = !DISubprogram(name: "Sprite_Unpack", scope: !7, file: !7, line: 92, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!184 = !DISubroutineType(types: !185)
!185 = !{!76, !76, !76, !186}
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!187 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = !DISubroutineType(types: !189)
!189 = !{null, !76, !76, !76}
!190 = !DISubprogram(name: "Flash_Create", scope: !7, file: !7, line: 99, type: !191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!191 = !DISubroutineType(types: !192)
!192 = !{null, !193, !76, !76}
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!194 = !DISubprogram(name: "Flash_Play", scope: !7, file: !7, line: 103, type: !195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = !DISubroutineType(types: !196)
!196 = !{null, !193, !12}
!197 = distinct !DISubprogram(name: "TourBg_Term", scope: !27, file: !27, line: 86, type: !198, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !200, keyInstructions: true)
!198 = !DISubroutineType(types: !199)
!199 = !{null}
!200 = !{!201}
!201 = !DILocalVariable(name: "i", scope: !197, file: !27, line: 87, type: !12)
!202 = !DILocation(line: 0, scope: !197)
!203 = !DILocation(line: 90, column: 24, scope: !204)
!204 = distinct !DILexicalBlock(scope: !205, file: !27, line: 89, column: 29)
!205 = distinct !DILexicalBlock(scope: !197, file: !27, line: 89, column: 5)
!206 = !DILocation(line: 90, column: 33, scope: !204)
!207 = !DILocation(line: 90, column: 23, scope: !204)
!208 = !DILocation(line: 90, column: 9, scope: !204)
!209 = !DILocation(line: 92, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !197, file: !27, line: 92, column: 9)
!211 = !DILocation(line: 92, column: 18, scope: !210)
!212 = !DILocation(line: 92, column: 22, scope: !210, atomGroup: 6, atomRank: 2)
!213 = !DILocation(line: 92, column: 22, scope: !210, atomGroup: 6, atomRank: 1)
!214 = !DILocation(line: 93, column: 19, scope: !215)
!215 = distinct !DILexicalBlock(scope: !210, file: !27, line: 92, column: 28)
!216 = !DILocation(line: 93, column: 9, scope: !215)
!217 = !DILocation(line: 94, column: 9, scope: !215)
!218 = !DILocation(line: 94, column: 22, scope: !215, atomGroup: 7, atomRank: 1)
!219 = !DILocation(line: 96, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !197, file: !27, line: 96, column: 9)
!221 = !DILocation(line: 95, column: 5, scope: !215)
!222 = !DILocation(line: 96, column: 17, scope: !220, atomGroup: 8, atomRank: 2)
!223 = !DILocation(line: 96, column: 17, scope: !220, atomGroup: 8, atomRank: 1)
!224 = !DILocation(line: 97, column: 19, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !27, line: 96, column: 23)
!226 = !DILocation(line: 97, column: 9, scope: !225)
!227 = !DILocation(line: 98, column: 17, scope: !225, atomGroup: 9, atomRank: 1)
!228 = !DILocation(line: 99, column: 5, scope: !225)
!229 = !DILocation(line: 100, column: 1, scope: !197, atomGroup: 10, atomRank: 1)
!230 = !DISubprogram(name: "Flash_Destroy", scope: !7, file: !7, line: 100, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubroutineType(types: !232)
!232 = !{null, !193}
!233 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !234, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !76}
!236 = distinct !DISubprogram(name: "TourBg_Draw", scope: !27, file: !27, line: 103, type: !198, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !237, keyInstructions: true)
!237 = !{!238, !244, !253, !255}
!238 = !DILocalVariable(name: "ref", scope: !236, file: !27, line: 104, type: !239)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !7, line: 35, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !7, line: 32, size: 64, elements: !241)
!241 = !{!242, !243}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !240, file: !7, line: 33, baseType: !12, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !240, file: !7, line: 34, baseType: !12, size: 32, offset: 32)
!244 = !DILocalVariable(name: "uv", scope: !236, file: !27, line: 105, type: !245)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !7, line: 44, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !7, line: 38, size: 160, elements: !247)
!247 = !{!248, !249, !250, !251, !252}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !246, file: !7, line: 39, baseType: !12, size: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !246, file: !7, line: 40, baseType: !12, size: 32, offset: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !246, file: !7, line: 41, baseType: !12, size: 32, offset: 64)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !246, file: !7, line: 42, baseType: !12, size: 32, offset: 96)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !246, file: !7, line: 43, baseType: !12, size: 32, offset: 128)
!253 = !DILocalVariable(name: "flash", scope: !236, file: !27, line: 106, type: !254)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!255 = !DILocalVariable(name: "i", scope: !236, file: !27, line: 107, type: !12)
!256 = distinct !DIAssignID()
!257 = !DILocation(line: 0, scope: !236)
!258 = distinct !DIAssignID()
!259 = !DILocation(line: 104, column: 5, scope: !236)
!260 = !DILocation(line: 105, column: 5, scope: !236)
!261 = !DILocation(line: 110, column: 24, scope: !262)
!262 = distinct !DILexicalBlock(scope: !263, file: !27, line: 109, column: 29)
!263 = distinct !DILexicalBlock(scope: !236, file: !27, line: 109, column: 5)
!264 = !DILocation(line: 110, column: 33, scope: !262)
!265 = !DILocation(line: 110, column: 23, scope: !262)
!266 = !DILocation(line: 110, column: 9, scope: !262)
!267 = !DILocation(line: 112, column: 24, scope: !236)
!268 = !DILocation(line: 112, column: 33, scope: !236)
!269 = !DILocation(line: 112, column: 5, scope: !236)
!270 = !DILocation(line: 113, column: 14, scope: !236)
!271 = !DILocation(line: 113, column: 23, scope: !236)
!272 = !DILocation(line: 114, column: 8, scope: !236)
!273 = !DILocation(line: 114, column: 11, scope: !236, atomGroup: 7, atomRank: 1)
!274 = distinct !DIAssignID()
!275 = !DILocation(line: 115, column: 8, scope: !236)
!276 = !DILocation(line: 115, column: 11, scope: !236, atomGroup: 8, atomRank: 1)
!277 = distinct !DIAssignID()
!278 = !DILocation(line: 116, column: 8, scope: !236)
!279 = !DILocation(line: 116, column: 11, scope: !236, atomGroup: 9, atomRank: 1)
!280 = distinct !DIAssignID()
!281 = !DILocation(line: 117, column: 11, scope: !236, atomGroup: 10, atomRank: 1)
!282 = distinct !DIAssignID()
!283 = !DILocation(line: 118, column: 21, scope: !236)
!284 = !DILocation(line: 118, column: 5, scope: !236)
!285 = !DILocation(line: 119, column: 13, scope: !236)
!286 = !DILocation(line: 119, column: 22, scope: !236)
!287 = !DILocation(line: 119, column: 22, scope: !236, atomGroup: 11, atomRank: 2)
!288 = !DILocation(line: 119, column: 5, scope: !236, atomGroup: 11, atomRank: 1)
!289 = !DILocation(line: 125, column: 9, scope: !290, atomGroup: 13, atomRank: 1)
!290 = distinct !DILexicalBlock(scope: !236, file: !27, line: 119, column: 28)
!291 = !DILocation(line: 128, column: 9, scope: !290, atomGroup: 14, atomRank: 1)
!292 = !DILocation(line: 0, scope: !290)
!293 = !DILocation(line: 130, column: 17, scope: !236)
!294 = !DILocation(line: 130, column: 26, scope: !236)
!295 = !DILocation(line: 130, column: 16, scope: !236)
!296 = !DILocation(line: 130, column: 5, scope: !236)
!297 = !DILocation(line: 131, column: 1, scope: !236)
!298 = !DILocation(line: 131, column: 1, scope: !236, atomGroup: 15, atomRank: 1)
!299 = !DISubprogram(name: "Flash_Advance", scope: !7, file: !7, line: 101, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!300 = !DISubprogram(name: "Sprite_DrawPicture", scope: !7, file: !7, line: 93, type: !301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !76, !12, !12, !12}
!303 = !DISubprogram(name: "Flash_FindLabel", scope: !7, file: !7, line: 105, type: !304, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !193, !306, !306, !307}
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!308 = !DISubprogram(name: "FlashAnim_Scroll", scope: !7, file: !7, line: 115, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !193, !307, !311, !312, !312, !63, !63}
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!313 = !DISubprogram(name: "Flash_Draw", scope: !7, file: !7, line: 102, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
