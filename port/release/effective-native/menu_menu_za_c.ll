; ModuleID = '/src/src/menu/menu_za_c.c'
source_filename = "/src/src/menu/menu_za_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ZaChrPass = type { i32, [8 x i32], i32, i32 }
%struct.ZaChrEntry = type { [8 x i8], i16, [4 x i8], i16, [44 x i8] }
%struct.PassOldItem = type { i8, i8, i8, i8 }
%struct.PassChara = type { i16, i16 }
%struct.PassItem = type { i8, i8 }
%struct.ZaItemEntry = type { i8, i8, i8, i8, [16 x i8], i32, [16 x i8] }

@gPassChk = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassChk_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !78 {
    #dbg_value(ptr %0, !83, !DIExpression(), !84)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !85
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !86
  store ptr addrspace(271) %3, ptr @gPassChk, align 4, !dbg !87
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 20) #4, !dbg !88
    #dbg_value(ptr %0, !89, !DIExpression(), !101)
    #dbg_value(i32 1, !99, !DIExpression(), !101)
    #dbg_value(ptr poison, !100, !DIExpression(), !101)
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !103
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !104
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !104
  %8 = and i32 %7, -4, !dbg !105
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !106
  %10 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !107
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !108
  store ptr addrspace(271) %9, ptr addrspace(271) %11, align 4, !dbg !109
    #dbg_value(ptr %0, !89, !DIExpression(), !110)
    #dbg_value(i32 2, !99, !DIExpression(), !110)
    #dbg_value(ptr poison, !100, !DIExpression(), !110)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !112
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !112
  %14 = and i32 %13, -4, !dbg !113
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %14, !dbg !114
  %16 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !115
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 4, !dbg !116
    #dbg_value(ptr %0, !89, !DIExpression(), !117)
    #dbg_value(i32 3, !99, !DIExpression(), !117)
    #dbg_value(ptr poison, !100, !DIExpression(), !117)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !119
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !119
  %19 = and i32 %18, -4, !dbg !120
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %19, !dbg !121
  %21 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !122
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !123
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !124
    #dbg_value(ptr %0, !89, !DIExpression(), !125)
    #dbg_value(i32 5, !99, !DIExpression(), !125)
    #dbg_value(ptr poison, !100, !DIExpression(), !125)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !127
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !127
  %25 = and i32 %24, -4, !dbg !128
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %25, !dbg !129
  %27 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !130
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !131
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !132
    #dbg_value(ptr %0, !89, !DIExpression(), !133)
    #dbg_value(i32 4, !99, !DIExpression(), !133)
    #dbg_value(ptr poison, !100, !DIExpression(), !133)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !135
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !135
  %31 = and i32 %30, -4, !dbg !136
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %31, !dbg !137
  %33 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !138
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !139
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !140
  ret void, !dbg !141
}

; Function Attrs: noimplicitfloat
declare !dbg !142 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !146 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassChk_Term() local_unnamed_addr #0 !dbg !149 {
  %1 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !152
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !154
  br i1 %2, label %5, label %3, !dbg !155

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !156
  tail call void @Heap_Free(ptr noundef %4) #4, !dbg !158
  store ptr addrspace(271) null, ptr @gPassChk, align 4, !dbg !159
  br label %5, !dbg !160

5:                                                ; preds = %3, %0
  ret void, !dbg !161
}

; Function Attrs: noimplicitfloat
declare !dbg !162 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassChk_ConvertOld(ptr dead_on_unwind noalias writable sret(%struct.ZaChrPass) align 4 %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !165 {
    #dbg_value(ptr %0, !191, !DIExpression(DW_OP_deref), !215)
    #dbg_value(ptr %1, !190, !DIExpression(), !215)
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !216
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !216
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !216
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !217
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !217
  %8 = and i32 %7, -4, !dbg !218
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !219
    #dbg_value(ptr addrspace(271) %9, !192, !DIExpression(), !215)
    #dbg_value(i32 0, !193, !DIExpression(), !215)
    #dbg_value(i32 0, !194, !DIExpression(), !215)
    #dbg_value(i32 0, !195, !DIExpression(), !215)
  %10 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 44) #4, !dbg !220
  %11 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !221
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !222
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !222
  %14 = load i32, ptr %1, align 4, !dbg !223
  %15 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %14, !dbg !221
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !224
    #dbg_value(i32 %16, !196, !DIExpression(), !215)
  %17 = getelementptr inbounds %struct.ZaChrEntry, ptr addrspace(271) %9, i32 %16, !dbg !225
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 14, !dbg !226
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !226
  %20 = zext i16 %19 to i32, !dbg !225
  %21 = sub nsw i32 7, %20, !dbg !227
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !228
  store i32 %21, ptr %22, align 4, !dbg !229
    #dbg_value(i32 0, !201, !DIExpression(), !215)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 4
    #dbg_value(i64 0, !201, !DIExpression(), !215)
  %24 = load i32, ptr %23, align 4, !dbg !230
  %25 = add nsw i32 %24, -1, !dbg !231
  %26 = icmp ult i32 %25, 265, !dbg !232
  br i1 %26, label %27, label %39, !dbg !233

27:                                               ; preds = %2
  %28 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %29 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %28, i32 %25, !dbg !235
    #dbg_value(ptr addrspace(271) %29, !202, !DIExpression(), !236)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1, !dbg !237
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !237
  %32 = zext i8 %31 to i32, !dbg !238
    #dbg_value(i32 %32, !193, !DIExpression(), !215)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2, !dbg !239
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !239
  %35 = zext i8 %34 to i32, !dbg !240
    #dbg_value(i32 %35, !194, !DIExpression(), !215)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 3, !dbg !241
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !241
  %38 = zext i8 %37 to i32, !dbg !242
    #dbg_value(i32 %38, !195, !DIExpression(), !215)
  br label %39, !dbg !243

39:                                               ; preds = %2, %27
  %40 = phi i32 [ %38, %27 ], [ 0, %2 ], !dbg !215
  %41 = phi i32 [ %35, %27 ], [ 0, %2 ], !dbg !215
  %42 = phi i32 [ %32, %27 ], [ 0, %2 ], !dbg !215
    #dbg_value(i32 %42, !193, !DIExpression(), !215)
    #dbg_value(i32 %41, !194, !DIExpression(), !215)
    #dbg_value(i32 %40, !195, !DIExpression(), !215)
    #dbg_value(i64 1, !201, !DIExpression(), !215)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !230
  %44 = load i32, ptr %43, align 4, !dbg !230
  %45 = add nsw i32 %44, -1, !dbg !231
  %46 = icmp ult i32 %45, 265, !dbg !244
  br i1 %46, label %47, label %62, !dbg !245

47:                                               ; preds = %39
  %48 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %49 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %48, i32 %45, !dbg !246
    #dbg_value(ptr addrspace(271) %49, !202, !DIExpression(), !236)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 1, !dbg !237
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !237
  %52 = zext i8 %51 to i32, !dbg !238
  %53 = add nuw nsw i32 %42, %52, !dbg !247
    #dbg_value(i32 %53, !193, !DIExpression(), !215)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 2, !dbg !239
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !239
  %56 = zext i8 %55 to i32, !dbg !240
  %57 = add nuw nsw i32 %41, %56, !dbg !248
    #dbg_value(i32 %57, !194, !DIExpression(), !215)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 3, !dbg !241
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !241
  %60 = zext i8 %59 to i32, !dbg !242
  %61 = add nuw nsw i32 %40, %60, !dbg !249
    #dbg_value(i32 %61, !195, !DIExpression(), !215)
  br label %62, !dbg !243

62:                                               ; preds = %47, %39
  %63 = phi i32 [ %61, %47 ], [ %40, %39 ], !dbg !215
  %64 = phi i32 [ %57, %47 ], [ %41, %39 ], !dbg !215
  %65 = phi i32 [ %53, %47 ], [ %42, %39 ], !dbg !215
    #dbg_value(i32 %65, !193, !DIExpression(), !215)
    #dbg_value(i32 %64, !194, !DIExpression(), !215)
    #dbg_value(i32 %63, !195, !DIExpression(), !215)
    #dbg_value(i64 2, !201, !DIExpression(), !215)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !230
  %67 = load i32, ptr %66, align 4, !dbg !230
  %68 = add nsw i32 %67, -1, !dbg !231
  %69 = icmp ult i32 %68, 265, !dbg !250
  br i1 %69, label %70, label %85, !dbg !251

70:                                               ; preds = %62
  %71 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %72 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %71, i32 %68, !dbg !252
    #dbg_value(ptr addrspace(271) %72, !202, !DIExpression(), !236)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1, !dbg !237
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !237
  %75 = zext i8 %74 to i32, !dbg !238
  %76 = add nuw nsw i32 %65, %75, !dbg !253
    #dbg_value(i32 %76, !193, !DIExpression(), !215)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 2, !dbg !239
  %78 = load i8, ptr addrspace(271) %77, align 1, !dbg !239
  %79 = zext i8 %78 to i32, !dbg !240
  %80 = add nuw nsw i32 %64, %79, !dbg !254
    #dbg_value(i32 %80, !194, !DIExpression(), !215)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 3, !dbg !241
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !241
  %83 = zext i8 %82 to i32, !dbg !242
  %84 = add nuw nsw i32 %63, %83, !dbg !255
    #dbg_value(i32 %84, !195, !DIExpression(), !215)
  br label %85, !dbg !243

85:                                               ; preds = %70, %62
  %86 = phi i32 [ %84, %70 ], [ %63, %62 ], !dbg !215
  %87 = phi i32 [ %80, %70 ], [ %64, %62 ], !dbg !215
  %88 = phi i32 [ %76, %70 ], [ %65, %62 ], !dbg !215
    #dbg_value(i32 %88, !193, !DIExpression(), !215)
    #dbg_value(i32 %87, !194, !DIExpression(), !215)
    #dbg_value(i32 %86, !195, !DIExpression(), !215)
    #dbg_value(i64 3, !201, !DIExpression(), !215)
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !230
  %90 = load i32, ptr %89, align 4, !dbg !230
  %91 = add nsw i32 %90, -1, !dbg !231
  %92 = icmp ult i32 %91, 265, !dbg !256
  br i1 %92, label %93, label %108, !dbg !257

93:                                               ; preds = %85
  %94 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %95 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %94, i32 %91, !dbg !258
    #dbg_value(ptr addrspace(271) %95, !202, !DIExpression(), !236)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1, !dbg !237
  %97 = load i8, ptr addrspace(271) %96, align 1, !dbg !237
  %98 = zext i8 %97 to i32, !dbg !238
  %99 = add nuw nsw i32 %88, %98, !dbg !259
    #dbg_value(i32 %99, !193, !DIExpression(), !215)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 2, !dbg !239
  %101 = load i8, ptr addrspace(271) %100, align 1, !dbg !239
  %102 = zext i8 %101 to i32, !dbg !240
  %103 = add nuw nsw i32 %87, %102, !dbg !260
    #dbg_value(i32 %103, !194, !DIExpression(), !215)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 3, !dbg !241
  %105 = load i8, ptr addrspace(271) %104, align 1, !dbg !241
  %106 = zext i8 %105 to i32, !dbg !242
  %107 = add nuw nsw i32 %86, %106, !dbg !261
    #dbg_value(i32 %107, !195, !DIExpression(), !215)
  br label %108, !dbg !243

108:                                              ; preds = %93, %85
  %109 = phi i32 [ %107, %93 ], [ %86, %85 ], !dbg !215
  %110 = phi i32 [ %103, %93 ], [ %87, %85 ], !dbg !215
  %111 = phi i32 [ %99, %93 ], [ %88, %85 ], !dbg !215
    #dbg_value(i32 %111, !193, !DIExpression(), !215)
    #dbg_value(i32 %110, !194, !DIExpression(), !215)
    #dbg_value(i32 %109, !195, !DIExpression(), !215)
    #dbg_value(i64 4, !201, !DIExpression(), !215)
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !230
  %113 = load i32, ptr %112, align 4, !dbg !230
  %114 = add nsw i32 %113, -1, !dbg !231
  %115 = icmp ult i32 %114, 265, !dbg !262
  br i1 %115, label %116, label %131, !dbg !263

116:                                              ; preds = %108
  %117 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %118 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %117, i32 %114, !dbg !264
    #dbg_value(ptr addrspace(271) %118, !202, !DIExpression(), !236)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1, !dbg !237
  %120 = load i8, ptr addrspace(271) %119, align 1, !dbg !237
  %121 = zext i8 %120 to i32, !dbg !238
  %122 = add nuw nsw i32 %111, %121, !dbg !265
    #dbg_value(i32 %122, !193, !DIExpression(), !215)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 2, !dbg !239
  %124 = load i8, ptr addrspace(271) %123, align 1, !dbg !239
  %125 = zext i8 %124 to i32, !dbg !240
  %126 = add nuw nsw i32 %110, %125, !dbg !266
    #dbg_value(i32 %126, !194, !DIExpression(), !215)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 3, !dbg !241
  %128 = load i8, ptr addrspace(271) %127, align 1, !dbg !241
  %129 = zext i8 %128 to i32, !dbg !242
  %130 = add nuw nsw i32 %109, %129, !dbg !267
    #dbg_value(i32 %130, !195, !DIExpression(), !215)
  br label %131, !dbg !243

131:                                              ; preds = %116, %108
  %132 = phi i32 [ %130, %116 ], [ %109, %108 ], !dbg !215
  %133 = phi i32 [ %126, %116 ], [ %110, %108 ], !dbg !215
  %134 = phi i32 [ %122, %116 ], [ %111, %108 ], !dbg !215
    #dbg_value(i32 %134, !193, !DIExpression(), !215)
    #dbg_value(i32 %133, !194, !DIExpression(), !215)
    #dbg_value(i32 %132, !195, !DIExpression(), !215)
    #dbg_value(i64 5, !201, !DIExpression(), !215)
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !230
  %136 = load i32, ptr %135, align 4, !dbg !230
  %137 = add nsw i32 %136, -1, !dbg !231
  %138 = icmp ult i32 %137, 265, !dbg !268
  br i1 %138, label %139, label %154, !dbg !269

139:                                              ; preds = %131
  %140 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %141 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %140, i32 %137, !dbg !270
    #dbg_value(ptr addrspace(271) %141, !202, !DIExpression(), !236)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 1, !dbg !237
  %143 = load i8, ptr addrspace(271) %142, align 1, !dbg !237
  %144 = zext i8 %143 to i32, !dbg !238
  %145 = add nuw nsw i32 %134, %144, !dbg !271
    #dbg_value(i32 %145, !193, !DIExpression(), !215)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 2, !dbg !239
  %147 = load i8, ptr addrspace(271) %146, align 1, !dbg !239
  %148 = zext i8 %147 to i32, !dbg !240
  %149 = add nuw nsw i32 %133, %148, !dbg !272
    #dbg_value(i32 %149, !194, !DIExpression(), !215)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 3, !dbg !241
  %151 = load i8, ptr addrspace(271) %150, align 1, !dbg !241
  %152 = zext i8 %151 to i32, !dbg !242
  %153 = add nuw nsw i32 %132, %152, !dbg !273
    #dbg_value(i32 %153, !195, !DIExpression(), !215)
  br label %154, !dbg !243

154:                                              ; preds = %139, %131
  %155 = phi i32 [ %153, %139 ], [ %132, %131 ], !dbg !215
  %156 = phi i32 [ %149, %139 ], [ %133, %131 ], !dbg !215
  %157 = phi i32 [ %145, %139 ], [ %134, %131 ], !dbg !215
    #dbg_value(i32 %157, !193, !DIExpression(), !215)
    #dbg_value(i32 %156, !194, !DIExpression(), !215)
    #dbg_value(i32 %155, !195, !DIExpression(), !215)
    #dbg_value(i64 6, !201, !DIExpression(), !215)
  %158 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !230
  %159 = load i32, ptr %158, align 4, !dbg !230
  %160 = add nsw i32 %159, -1, !dbg !231
  %161 = icmp ult i32 %160, 265, !dbg !274
  br i1 %161, label %162, label %177, !dbg !275

162:                                              ; preds = %154
  %163 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !234
  %164 = getelementptr inbounds nuw %struct.PassOldItem, ptr addrspace(271) %163, i32 %160, !dbg !276
    #dbg_value(ptr addrspace(271) %164, !202, !DIExpression(), !236)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1, !dbg !237
  %166 = load i8, ptr addrspace(271) %165, align 1, !dbg !237
  %167 = zext i8 %166 to i32, !dbg !238
  %168 = add nuw nsw i32 %157, %167, !dbg !277
    #dbg_value(i32 %168, !193, !DIExpression(), !215)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 2, !dbg !239
  %170 = load i8, ptr addrspace(271) %169, align 1, !dbg !239
  %171 = zext i8 %170 to i32, !dbg !240
  %172 = add nuw nsw i32 %156, %171, !dbg !278
    #dbg_value(i32 %172, !194, !DIExpression(), !215)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 3, !dbg !241
  %174 = load i8, ptr addrspace(271) %173, align 1, !dbg !241
  %175 = zext i8 %174 to i32, !dbg !242
  %176 = add nuw nsw i32 %155, %175, !dbg !279
    #dbg_value(i32 %176, !195, !DIExpression(), !215)
  br label %177, !dbg !243

177:                                              ; preds = %162, %154
  %178 = phi i32 [ %176, %162 ], [ %155, %154 ], !dbg !215
  %179 = phi i32 [ %172, %162 ], [ %156, %154 ], !dbg !215
  %180 = phi i32 [ %168, %162 ], [ %157, %154 ], !dbg !215
    #dbg_value(i32 %180, !193, !DIExpression(), !215)
    #dbg_value(i32 %179, !194, !DIExpression(), !215)
    #dbg_value(i32 %178, !195, !DIExpression(), !215)
    #dbg_value(i64 7, !201, !DIExpression(), !215)
  %181 = icmp eq i32 %180, 0, !dbg !280
  br i1 %181, label %193, label %182, !dbg !282

182:                                              ; preds = %177
  %183 = icmp samesign ult i32 %180, 8
  br i1 %183, label %193, label %184, !dbg !283

184:                                              ; preds = %182
  %185 = icmp samesign ult i32 %180, 15
  br i1 %185, label %193, label %186, !dbg !285

186:                                              ; preds = %184
  %187 = icmp samesign ult i32 %180, 22
  br i1 %187, label %193, label %188, !dbg !287

188:                                              ; preds = %186
  %189 = icmp samesign ult i32 %180, 29
  br i1 %189, label %193, label %190, !dbg !289

190:                                              ; preds = %188
  %191 = icmp samesign ult i32 %180, 36
  %192 = select i1 %191, i32 5, i32 0
  br label %193

193:                                              ; preds = %190, %188, %186, %184, %182, %177
  %194 = phi i32 [ 4, %188 ], [ 0, %177 ], [ 1, %182 ], [ 2, %184 ], [ 3, %186 ], [ %192, %190 ], !dbg !291
    #dbg_value(i64 poison, !197, !DIExpression(), !215)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !292
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !292
  %197 = getelementptr inbounds nuw [3 x [7 x i32]], ptr addrspace(271) %196, i32 %194, !dbg !293
    #dbg_value(ptr addrspace(271) %197, !199, !DIExpression(), !215)
  %198 = icmp samesign ult i32 %178, %179, !dbg !294
  %199 = icmp samesign ult i32 %179, %178, !dbg !296
  %200 = select i1 %199, i32 1, i32 2, !dbg !296
  %201 = select i1 %198, i32 0, i32 %200, !dbg !296
    #dbg_value(i64 poison, !198, !DIExpression(), !215)
  store i32 %16, ptr %0, align 4, !dbg !297
    #dbg_value(i32 0, !201, !DIExpression(), !215)
  %202 = getelementptr inbounds nuw [7 x i32], ptr addrspace(271) %197, i32 %201
  %203 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i64 0, !201, !DIExpression(), !215)
  %204 = load i32, ptr addrspace(271) %202, align 4, !dbg !298
  %205 = icmp eq i32 %204, 999, !dbg !302
  %206 = add nsw i32 %204, 1
  %207 = select i1 %205, i32 0, i32 %206, !dbg !303
  store i32 %207, ptr %203, align 4, !dbg !304
    #dbg_value(i64 1, !201, !DIExpression(), !215)
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !298
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !298
  %210 = icmp eq i32 %209, 999, !dbg !305
  %211 = add nsw i32 %209, 1, !dbg !306
  %212 = select i1 %210, i32 0, i32 %211, !dbg !306
  %213 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !304
  store i32 %212, ptr %213, align 4, !dbg !304
    #dbg_value(i64 2, !201, !DIExpression(), !215)
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 8, !dbg !298
  %215 = load i32, ptr addrspace(271) %214, align 4, !dbg !298
  %216 = icmp eq i32 %215, 999, !dbg !307
  %217 = add nsw i32 %215, 1, !dbg !308
  %218 = select i1 %216, i32 0, i32 %217, !dbg !308
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !304
  store i32 %218, ptr %219, align 4, !dbg !304
    #dbg_value(i64 3, !201, !DIExpression(), !215)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 12, !dbg !298
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !298
  %222 = icmp eq i32 %221, 999, !dbg !309
  %223 = add nsw i32 %221, 1, !dbg !310
  %224 = select i1 %222, i32 0, i32 %223, !dbg !310
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !304
  store i32 %224, ptr %225, align 4, !dbg !304
    #dbg_value(i64 4, !201, !DIExpression(), !215)
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 16, !dbg !298
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !298
  %228 = icmp eq i32 %227, 999, !dbg !311
  %229 = add nsw i32 %227, 1, !dbg !312
  %230 = select i1 %228, i32 0, i32 %229, !dbg !312
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !304
  store i32 %230, ptr %231, align 4, !dbg !304
    #dbg_value(i64 5, !201, !DIExpression(), !215)
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 20, !dbg !298
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !298
  %234 = icmp eq i32 %233, 999, !dbg !313
  %235 = add nsw i32 %233, 1, !dbg !314
  %236 = select i1 %234, i32 0, i32 %235, !dbg !314
  %237 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !304
  store i32 %236, ptr %237, align 4, !dbg !304
    #dbg_value(i64 6, !201, !DIExpression(), !215)
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 24, !dbg !298
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !298
  %240 = icmp eq i32 %239, 999, !dbg !315
  %241 = add nsw i32 %239, 1, !dbg !316
  %242 = select i1 %240, i32 0, i32 %241, !dbg !316
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !304
  store i32 %242, ptr %243, align 4, !dbg !304
    #dbg_value(i64 7, !201, !DIExpression(), !215)
  ret void, !dbg !317
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PassChk_IsOldValid(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !318 {
    #dbg_value(ptr %0, !322, !DIExpression(), !330)
  %2 = load i32, ptr %0, align 4, !dbg !331
    #dbg_value(i32 %2, !323, !DIExpression(), !330)
  %3 = icmp ugt i32 %2, 201, !dbg !332
  br i1 %3, label %59, label %4, !dbg !334

4:                                                ; preds = %1
  %5 = trunc nuw i32 %2 to i8, !dbg !335
  switch i8 %5, label %6 [
    i8 -124, label %59
    i8 -126, label %59
    i8 -56, label %7
  ], !dbg !335

6:                                                ; preds = %4
    #dbg_value(i32 %2, !323, !DIExpression(), !330)
  br label %7

7:                                                ; preds = %4, %6
  %8 = phi i32 [ %2, %6 ], [ 130, %4 ], !dbg !337
    #dbg_value(i32 %8, !323, !DIExpression(), !330)
  %9 = load ptr addrspace(271), ptr @gPassChk, align 4, !dbg !339
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !341
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !341
  %12 = getelementptr inbounds nuw %struct.PassChara, ptr addrspace(271) %11, i32 %8, !dbg !339
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 2, !dbg !342
  %14 = load i16, ptr addrspace(271) %13, align 2, !dbg !342
  %15 = icmp eq i16 %14, 0, !dbg !343
  br i1 %15, label %59, label %16, !dbg !344

16:                                               ; preds = %7
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !345
  %18 = load i32, ptr %17, align 4, !dbg !345
  %19 = icmp ugt i32 %18, 2, !dbg !347
  br i1 %19, label %59, label %20, !dbg !348

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !349
  %22 = and i32 %8, 254, !dbg !351
    #dbg_value(i32 0, !324, !DIExpression(), !330)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %24 = icmp eq i32 %22, 118
  %25 = trunc nuw i32 %8 to i8
  br label %26, !dbg !355

26:                                               ; preds = %20, %56
  %27 = phi i64 [ 0, %20 ], [ %57, %56 ]
    #dbg_value(i64 %27, !324, !DIExpression(), !330)
  %28 = getelementptr inbounds nuw i32, ptr %23, i64 %27, !dbg !356
  %29 = load i32, ptr %28, align 4, !dbg !356
  %30 = icmp eq i32 %29, 0, !dbg !357
  br i1 %30, label %56, label %31, !dbg !358

31:                                               ; preds = %26
  %32 = add nsw i32 %29, -1, !dbg !359
    #dbg_value(i32 %32, !325, !DIExpression(), !360)
  %33 = icmp ugt i32 %32, 350, !dbg !361
  br i1 %33, label %59, label %34, !dbg !363

34:                                               ; preds = %31
  %35 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !349
  %36 = getelementptr inbounds nuw %struct.PassItem, ptr addrspace(271) %35, i32 %32, !dbg !364
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !365
  %38 = and i8 %37, 33, !dbg !366
  %39 = icmp eq i8 %38, 32, !dbg !366
  br i1 %39, label %40, label %59, !dbg !366

40:                                               ; preds = %34
  %41 = icmp eq i32 %32, 162, !dbg !367
  br i1 %41, label %42, label %44, !dbg !368

42:                                               ; preds = %40
  br i1 %24, label %59, label %43, !dbg !369

43:                                               ; preds = %42
  switch i8 %25, label %44 [
    i8 83, label %59
    i8 38, label %59
    i8 37, label %59
    i8 36, label %59
  ], !dbg !351

44:                                               ; preds = %43, %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1, !dbg !370
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !370
  %47 = icmp eq i8 %46, 0, !dbg !372
  br i1 %47, label %56, label %48, !dbg !373

48:                                               ; preds = %44
  %49 = zext i8 %46 to i32, !dbg !374
  %50 = load i16, ptr addrspace(271) %12, align 2, !dbg !375
  %51 = zext i16 %50 to i32, !dbg !378
  %52 = add nsw i32 %49, -1, !dbg !379
  %53 = shl nuw i32 1, %52, !dbg !380
  %54 = and i32 %53, %51, !dbg !381
  %55 = icmp eq i32 %54, 0, !dbg !382
  br i1 %55, label %59, label %56, !dbg !383

56:                                               ; preds = %44, %48, %26
  %57 = add nuw nsw i64 %27, 1, !dbg !384
    #dbg_value(i64 %57, !324, !DIExpression(), !330)
  %58 = icmp eq i64 %57, 7, !dbg !385
  br i1 %58, label %59, label %26, !dbg !386, !llvm.loop !387

59:                                               ; preds = %34, %31, %42, %43, %43, %43, %43, %48, %56, %16, %7, %4, %4, %1
  %60 = phi i32 [ 0, %16 ], [ 0, %1 ], [ 0, %4 ], [ 0, %7 ], [ 0, %4 ], [ 0, %31 ], [ 0, %34 ], [ 0, %42 ], [ 0, %43 ], [ 0, %43 ], [ 0, %43 ], [ 0, %43 ], [ 0, %48 ], [ 1, %56 ], !dbg !330
  ret i32 %60, !dbg !390
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PassChk_IsValid(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !391 {
    #dbg_value(ptr %0, !396, !DIExpression(), !416)
    #dbg_value(i32 0, !397, !DIExpression(), !416)
    #dbg_value(i32 0, !398, !DIExpression(), !416)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !417
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !417
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !417
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !418
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !418
  %7 = and i32 %6, -4, !dbg !419
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !420
    #dbg_value(ptr addrspace(271) %8, !399, !DIExpression(), !416)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !400, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !416)
  %9 = load i32, ptr %0, align 4, !dbg !421
    #dbg_value(i32 %9, !401, !DIExpression(), !416)
  %10 = icmp ugt i32 %9, 160, !dbg !422
  br i1 %10, label %170, label %11, !dbg !424

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !425
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !425
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %13), !400, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !416)
  %14 = and i32 %13, -4, !dbg !426
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %14), !400, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !416)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %14, !dbg !427
    #dbg_value(ptr addrspace(271) %15, !400, !DIExpression(), !416)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !428
  %17 = load i32, ptr %16, align 4, !dbg !429
    #dbg_value(i32 %17, !402, !DIExpression(), !416)
  %18 = getelementptr inbounds nuw %struct.ZaChrEntry, ptr addrspace(271) %15, i32 %9, !dbg !430
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 14, !dbg !432
  %20 = load i16, ptr addrspace(271) %19, align 2, !dbg !432
  %21 = zext i16 %20 to i32, !dbg !430
  %22 = add nsw i32 %17, %21, !dbg !433
  %23 = icmp sgt i32 %22, 7, !dbg !434
  br i1 %23, label %170, label %24, !dbg !435

24:                                               ; preds = %11
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 0, !397, !DIExpression(), !416)
    #dbg_value(i32 0, !398, !DIExpression(), !416)
    #dbg_value(i32 0, !403, !DIExpression(), !416)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 28
  br label %36, !dbg !436

36:                                               ; preds = %24, %154
  %37 = phi i64 [ 0, %24 ], [ %157, %154 ]
  %38 = phi i32 [ 0, %24 ], [ %156, %154 ]
  %39 = phi i32 [ 0, %24 ], [ %155, %154 ]
    #dbg_value(i32 %38, !397, !DIExpression(), !416)
    #dbg_value(i32 %39, !398, !DIExpression(), !416)
    #dbg_value(i64 %37, !403, !DIExpression(), !416)
  %40 = getelementptr inbounds nuw i32, ptr %25, i64 %37, !dbg !437
  %41 = load i32, ptr %40, align 4, !dbg !437
  %42 = icmp eq i32 %41, 0, !dbg !438
  br i1 %42, label %148, label %43, !dbg !439

43:                                               ; preds = %36
  %44 = add nsw i32 %41, -1, !dbg !440
    #dbg_value(i32 %44, !405, !DIExpression(), !441)
  %45 = getelementptr inbounds nuw %struct.ZaItemEntry, ptr addrspace(271) %8, i32 %44, !dbg !442
  %46 = load i8, ptr addrspace(271) %45, align 4, !dbg !444
  %47 = icmp eq i8 %46, 3, !dbg !445
  %48 = select i1 %47, i32 1, i32 %38, !dbg !446
    #dbg_value(i32 %48, !397, !DIExpression(), !416)
  %49 = icmp ugt i32 %44, 349, !dbg !447
  br i1 %49, label %170, label %50, !dbg !449

50:                                               ; preds = %43
    #dbg_value(i64 0, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %51 = icmp eq i64 %37, 0, !dbg !451
  br i1 %51, label %62, label %54, !dbg !453

52:                                               ; preds = %96
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1
  br label %98, !dbg !454

54:                                               ; preds = %50
  %55 = load i32, ptr %25, align 4, !dbg !455
    #dbg_value(i32 %55, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %56 = icmp eq i32 %41, %55, !dbg !456
  br i1 %56, label %170, label %57, !dbg !457

57:                                               ; preds = %54
    #dbg_value(i64 1, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %58 = icmp eq i64 %37, 1, !dbg !458
  br i1 %58, label %67, label %59, !dbg !459

59:                                               ; preds = %57
  %60 = load i32, ptr %27, align 4, !dbg !455
    #dbg_value(i32 %60, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %61 = icmp eq i32 %41, %60, !dbg !460
  br i1 %61, label %170, label %65, !dbg !461

62:                                               ; preds = %50
    #dbg_value(i64 1, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %63 = load i32, ptr %29, align 4, !dbg !455
    #dbg_value(i32 %63, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %64 = icmp eq i32 %41, %63, !dbg !462
  br i1 %64, label %170, label %67, !dbg !463

65:                                               ; preds = %59
    #dbg_value(i64 2, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %66 = icmp eq i64 %37, 2, !dbg !464
  br i1 %66, label %75, label %67, !dbg !465

67:                                               ; preds = %62, %57, %65
  %68 = load i32, ptr %30, align 4, !dbg !455
    #dbg_value(i32 %68, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %69 = icmp eq i32 %41, %68, !dbg !466
  br i1 %69, label %170, label %70, !dbg !467

70:                                               ; preds = %67
    #dbg_value(i64 3, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %71 = icmp eq i64 %37, 3, !dbg !468
  br i1 %71, label %80, label %72, !dbg !469

72:                                               ; preds = %70
  %73 = load i32, ptr %31, align 4, !dbg !455
    #dbg_value(i32 %73, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %74 = icmp eq i32 %41, %73, !dbg !470
  br i1 %74, label %170, label %78, !dbg !471

75:                                               ; preds = %65
    #dbg_value(i64 3, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %76 = load i32, ptr %28, align 4, !dbg !455
    #dbg_value(i32 %76, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %77 = icmp eq i32 %41, %76, !dbg !472
  br i1 %77, label %170, label %80, !dbg !473

78:                                               ; preds = %72
    #dbg_value(i64 4, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %79 = icmp eq i64 %37, 4, !dbg !474
  br i1 %79, label %88, label %80, !dbg !475

80:                                               ; preds = %75, %70, %78
  %81 = load i32, ptr %33, align 4, !dbg !455
    #dbg_value(i32 %81, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %82 = icmp eq i32 %41, %81, !dbg !476
  br i1 %82, label %170, label %83, !dbg !477

83:                                               ; preds = %80
    #dbg_value(i64 5, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %84 = icmp eq i64 %37, 5, !dbg !478
  br i1 %84, label %93, label %85, !dbg !479

85:                                               ; preds = %83
  %86 = load i32, ptr %34, align 4, !dbg !455
    #dbg_value(i32 %86, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %87 = icmp eq i32 %41, %86, !dbg !480
  br i1 %87, label %170, label %91, !dbg !481

88:                                               ; preds = %78
    #dbg_value(i64 5, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %89 = load i32, ptr %32, align 4, !dbg !455
    #dbg_value(i32 %89, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %90 = icmp eq i32 %41, %89, !dbg !482
  br i1 %90, label %170, label %93, !dbg !483

91:                                               ; preds = %85
    #dbg_value(i64 6, !404, !DIExpression(), !416)
    #dbg_value(i32 poison, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %92 = icmp eq i64 %37, 6, !dbg !484
  br i1 %92, label %120, label %93, !dbg !485

93:                                               ; preds = %88, %83, %91
  %94 = load i32, ptr %35, align 4, !dbg !455
    #dbg_value(i32 %94, !410, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !450)
  %95 = icmp eq i32 %41, %94, !dbg !486
  br i1 %95, label %170, label %96, !dbg !487

96:                                               ; preds = %93
    #dbg_value(i64 7, !404, !DIExpression(), !416)
  %97 = icmp samesign ult i64 %37, 6, !dbg !488
  br i1 %97, label %52, label %116, !dbg !454

98:                                               ; preds = %52, %114
  %99 = phi i64 [ %37, %52 ], [ %100, %114 ]
  %100 = add nuw nsw i64 %99, 1, !dbg !489
  %101 = getelementptr inbounds nuw i32, ptr %25, i64 %100, !dbg !490
  %102 = load i32, ptr %101, align 4, !dbg !490
  %103 = add nsw i32 %102, -1, !dbg !491
    #dbg_value(i32 %103, !413, !DIExpression(), !492)
  %104 = icmp ugt i32 %103, 349, !dbg !493
  br i1 %104, label %114, label %105, !dbg !495

105:                                              ; preds = %98
  %106 = getelementptr inbounds nuw %struct.ZaItemEntry, ptr addrspace(271) %8, i32 %103, !dbg !496
  %107 = load i8, ptr addrspace(271) %106, align 4, !dbg !499
  %108 = icmp eq i8 %46, %107, !dbg !500
  br i1 %108, label %109, label %114, !dbg !501

109:                                              ; preds = %105
  %110 = load i8, ptr addrspace(271) %53, align 1, !dbg !502
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 1, !dbg !505
  %112 = load i8, ptr addrspace(271) %111, align 1, !dbg !505
  %113 = icmp eq i8 %110, %112, !dbg !506
  br i1 %113, label %170, label %114, !dbg !507

114:                                              ; preds = %105, %109, %98
    #dbg_value(i64 %100, !404, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !416)
  %115 = icmp eq i64 %100, 6, !dbg !508
  br i1 %115, label %116, label %98, !dbg !509, !llvm.loop !510

116:                                              ; preds = %114, %96
  %117 = icmp eq i64 %37, 7, !dbg !513
  br i1 %117, label %118, label %120, !dbg !515

118:                                              ; preds = %116
  %119 = icmp eq i8 %46, 2, !dbg !516
  br i1 %119, label %122, label %170, !dbg !519

120:                                              ; preds = %91, %116
  %121 = icmp eq i8 %46, 2, !dbg !520
  br i1 %121, label %170, label %122, !dbg !522

122:                                              ; preds = %120, %118
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 20, !dbg !523
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !523
  %125 = and i32 %124, 5, !dbg !525
  %126 = icmp eq i32 %125, 0, !dbg !526
  br i1 %126, label %127, label %170, !dbg !527

127:                                              ; preds = %122
  %128 = and i32 %124, 24, !dbg !528
  %129 = icmp eq i32 %128, 24, !dbg !530
  br i1 %129, label %143, label %130, !dbg !531

130:                                              ; preds = %127
  %131 = load i16, ptr addrspace(271) %26, align 2, !dbg !532
  %132 = and i16 %131, 1, !dbg !535
  %133 = icmp eq i16 %132, 0, !dbg !536
  %134 = and i32 %124, 16
  %135 = icmp eq i32 %134, 0
  %136 = or i1 %135, %133, !dbg !537
  br i1 %136, label %137, label %170, !dbg !537

137:                                              ; preds = %130
  %138 = and i16 %131, 2, !dbg !538
  %139 = icmp eq i16 %138, 0, !dbg !540
  %140 = and i32 %124, 8
  %141 = icmp eq i32 %140, 0
  %142 = or i1 %141, %139, !dbg !541
  br i1 %142, label %143, label %170, !dbg !541

143:                                              ; preds = %137, %127
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 3, !dbg !542
  %145 = load i8, ptr addrspace(271) %144, align 1, !dbg !542
  %146 = zext i8 %145 to i32, !dbg !543
  %147 = add nsw i32 %39, %146, !dbg !544
    #dbg_value(i32 %147, !398, !DIExpression(), !416)
  br label %154

148:                                              ; preds = %36
  %149 = icmp samesign ult i64 %37, 6, !dbg !545
  br i1 %149, label %150, label %154, !dbg !547

150:                                              ; preds = %148
  %151 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !548
  %152 = load i32, ptr %151, align 4, !dbg !548
  %153 = icmp eq i32 %152, 0, !dbg !549
  br i1 %153, label %154, label %170, !dbg !550

154:                                              ; preds = %143, %150, %148
  %155 = phi i32 [ %147, %143 ], [ %39, %150 ], [ %39, %148 ], !dbg !551
  %156 = phi i32 [ %48, %143 ], [ %38, %150 ], [ %38, %148 ], !dbg !416
    #dbg_value(i32 %156, !397, !DIExpression(), !416)
    #dbg_value(i32 %155, !398, !DIExpression(), !416)
  %157 = add nuw nsw i64 %37, 1, !dbg !552
    #dbg_value(i64 %157, !403, !DIExpression(), !416)
  %158 = icmp eq i64 %157, 8, !dbg !553
  br i1 %158, label %159, label %36, !dbg !554, !llvm.loop !555

159:                                              ; preds = %154
  %160 = icmp eq i32 %156, 0, !dbg !558
  br i1 %160, label %166, label %161, !dbg !560

161:                                              ; preds = %159
  %162 = sub nsw i32 7, %21, !dbg !561
  store i32 %162, ptr %16, align 4, !dbg !563
    #dbg_value(i32 %162, !402, !DIExpression(), !416)
  %163 = load i16, ptr addrspace(271) %19, align 2, !dbg !564
  %164 = zext i16 %163 to i32, !dbg !566
  %165 = add nsw i32 %162, %164, !dbg !567
  br label %166, !dbg !568

166:                                              ; preds = %161, %159
  %167 = phi i32 [ %165, %161 ], [ %22, %159 ], !dbg !567
    #dbg_value(i32 poison, !402, !DIExpression(), !416)
  %168 = icmp sge i32 %167, %155, !dbg !569
  %169 = zext i1 %168 to i32, !dbg !416
  br label %170, !dbg !416

170:                                              ; preds = %137, %118, %43, %120, %122, %130, %150, %54, %59, %67, %72, %80, %85, %93, %62, %75, %88, %109, %166, %11, %1
  %171 = phi i32 [ 0, %109 ], [ 0, %1 ], [ %169, %166 ], [ 0, %11 ], [ 0, %88 ], [ 0, %75 ], [ 0, %62 ], [ 0, %93 ], [ 0, %85 ], [ 0, %80 ], [ 0, %72 ], [ 0, %67 ], [ 0, %59 ], [ 0, %54 ], [ 0, %150 ], [ 0, %130 ], [ 0, %122 ], [ 0, %120 ], [ 0, %43 ], [ 0, %118 ], [ 0, %137 ], !dbg !416
  ret i32 %171, !dbg !570
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!70, !71, !72, !73, !74, !75, !76}
!llvm.ident = !{!77}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !45, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/menu/menu_za_c.c", directory: "/src")
!2 = !{!3, !27, !28, !29, !31}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaChrEntry", file: !5, line: 97, baseType: !6)
!5 = !DIFile(filename: "include/menu/menu_za.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaChrEntry", file: !5, line: 91, size: 480, elements: !7)
!7 = !{!8, !15, !18, !22, !23}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 92, baseType: !9, size: 64)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 8)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 93, baseType: !16, size: 16, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !17)
!17 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !6, file: !5, line: 94, baseType: !19, size: 32, offset: 80)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 4)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !6, file: !5, line: 95, baseType: !16, size: 16, offset: 112)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !6, file: !5, line: 96, baseType: !24, size: 352, offset: 128)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 352, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 44)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !30)
!30 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaItemEntry", file: !5, line: 108, baseType: !33)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaItemEntry", file: !5, line: 100, size: 320, elements: !34)
!34 = !{!35, !36, !37, !38, !39, !43, !44}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !33, file: !5, line: 101, baseType: !10, size: 8)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !33, file: !5, line: 102, baseType: !10, size: 8, offset: 8)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !33, file: !5, line: 103, baseType: !10, size: 8, offset: 16)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !33, file: !5, line: 104, baseType: !10, size: 8, offset: 24)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !33, file: !5, line: 105, baseType: !40, size: 128, offset: 32)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 16)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !33, file: !5, line: 106, baseType: !29, size: 32, offset: 160)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !33, file: !5, line: 107, baseType: !40, size: 128, offset: 192)
!45 = !{!46, !53, !58, !63, !68}
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !48, line: 26, type: !49, isLocal: true, isDefinition: true)
!48 = !DIFile(filename: "src/menu/menu_za_c.c", directory: "/src")
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 544, elements: !51)
!50 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!51 = !{!52}
!52 = !DISubrange(count: 68)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !48, line: 27, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 560, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 70)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !48, line: 28, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 528, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 66)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !48, line: 29, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 568, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 71)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !48, line: 30, type: !60, isLocal: true, isDefinition: true)
!70 = !{i32 7, !"Dwarf Version", i32 4}
!71 = !{i32 2, !"Debug Info Version", i32 3}
!72 = !{i32 1, !"wchar_size", i32 2}
!73 = !{i32 8, !"PIC Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 1, !"MaxTLSAlign", i32 65536}
!76 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!77 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!78 = distinct !DISubprogram(name: "PassChk_Init", scope: !48, file: !48, line: 23, type: !79, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !82, keyInstructions: true)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !81}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!82 = !{!83}
!83 = !DILocalVariable(name: "pack", arg: 1, scope: !78, file: !48, line: 23, type: !81)
!84 = !DILocation(line: 0, scope: !78)
!85 = !DILocation(line: 24, column: 16, scope: !78, atomGroup: 1, atomRank: 3)
!86 = !DILocation(line: 24, column: 16, scope: !78, atomGroup: 1, atomRank: 2)
!87 = !DILocation(line: 24, column: 14, scope: !78, atomGroup: 1, atomRank: 1)
!88 = !DILocation(line: 25, column: 5, scope: !78)
!89 = !DILocalVariable(name: "pack", arg: 1, scope: !90, file: !48, line: 18, type: !81)
!90 = distinct !DISubprogram(name: "PassChk_Section", scope: !48, file: !48, line: 18, type: !91, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !98, keyInstructions: true)
!91 = !DISubroutineType(types: !92)
!92 = !{!93, !81, !94, !96}
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !95)
!95 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !50)
!98 = !{!89, !99, !100}
!99 = !DILocalVariable(name: "n", arg: 2, scope: !90, file: !48, line: 18, type: !94)
!100 = !DILocalVariable(name: "host", arg: 3, scope: !90, file: !48, line: 18, type: !96)
!101 = !DILocation(line: 0, scope: !90, inlinedAt: !102)
!102 = distinct !DILocation(line: 26, column: 26, scope: !78)
!103 = !DILocation(line: 19, column: 13, scope: !90, inlinedAt: !102)
!104 = !DILocation(line: 19, column: 46, scope: !90, inlinedAt: !102)
!105 = !DILocation(line: 19, column: 87, scope: !90, inlinedAt: !102)
!106 = !DILocation(line: 19, column: 42, scope: !90, inlinedAt: !102, atomGroup: 1, atomRank: 3)
!107 = !DILocation(line: 26, column: 5, scope: !78)
!108 = !DILocation(line: 26, column: 15, scope: !78)
!109 = !DILocation(line: 26, column: 24, scope: !78, atomGroup: 2, atomRank: 1)
!110 = !DILocation(line: 0, scope: !90, inlinedAt: !111)
!111 = distinct !DILocation(line: 27, column: 25, scope: !78)
!112 = !DILocation(line: 19, column: 46, scope: !90, inlinedAt: !111)
!113 = !DILocation(line: 19, column: 87, scope: !90, inlinedAt: !111)
!114 = !DILocation(line: 19, column: 42, scope: !90, inlinedAt: !111, atomGroup: 1, atomRank: 3)
!115 = !DILocation(line: 27, column: 5, scope: !78)
!116 = !DILocation(line: 27, column: 23, scope: !78, atomGroup: 3, atomRank: 1)
!117 = !DILocation(line: 0, scope: !90, inlinedAt: !118)
!118 = distinct !DILocation(line: 28, column: 24, scope: !78)
!119 = !DILocation(line: 19, column: 46, scope: !90, inlinedAt: !118)
!120 = !DILocation(line: 19, column: 87, scope: !90, inlinedAt: !118)
!121 = !DILocation(line: 19, column: 42, scope: !90, inlinedAt: !118, atomGroup: 1, atomRank: 3)
!122 = !DILocation(line: 28, column: 5, scope: !78)
!123 = !DILocation(line: 28, column: 15, scope: !78)
!124 = !DILocation(line: 28, column: 22, scope: !78, atomGroup: 4, atomRank: 1)
!125 = !DILocation(line: 0, scope: !90, inlinedAt: !126)
!126 = distinct !DILocation(line: 29, column: 23, scope: !78)
!127 = !DILocation(line: 19, column: 46, scope: !90, inlinedAt: !126)
!128 = !DILocation(line: 19, column: 87, scope: !90, inlinedAt: !126)
!129 = !DILocation(line: 19, column: 42, scope: !90, inlinedAt: !126, atomGroup: 1, atomRank: 3)
!130 = !DILocation(line: 29, column: 5, scope: !78)
!131 = !DILocation(line: 29, column: 15, scope: !78)
!132 = !DILocation(line: 29, column: 21, scope: !78, atomGroup: 5, atomRank: 1)
!133 = !DILocation(line: 0, scope: !90, inlinedAt: !134)
!134 = distinct !DILocation(line: 30, column: 22, scope: !78)
!135 = !DILocation(line: 19, column: 46, scope: !90, inlinedAt: !134)
!136 = !DILocation(line: 19, column: 87, scope: !90, inlinedAt: !134)
!137 = !DILocation(line: 19, column: 42, scope: !90, inlinedAt: !134, atomGroup: 1, atomRank: 3)
!138 = !DILocation(line: 30, column: 5, scope: !78)
!139 = !DILocation(line: 30, column: 15, scope: !78)
!140 = !DILocation(line: 30, column: 20, scope: !78, atomGroup: 6, atomRank: 1)
!141 = !DILocation(line: 31, column: 1, scope: !78, atomGroup: 7, atomRank: 1)
!142 = !DISubprogram(name: "Heap_Alloc", scope: !143, file: !143, line: 90, type: !144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!143 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!144 = !DISubroutineType(types: !145)
!145 = !{!93, !94, !29, !94, !94}
!146 = !DISubprogram(name: "memset", scope: !143, file: !143, line: 88, type: !147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!147 = !DISubroutineType(types: !148)
!148 = !{!93, !93, !94, !29}
!149 = distinct !DISubprogram(name: "PassChk_Term", scope: !48, file: !48, line: 34, type: !150, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!150 = !DISubroutineType(types: !151)
!151 = !{null}
!152 = !DILocation(line: 35, column: 9, scope: !153)
!153 = distinct !DILexicalBlock(scope: !149, file: !48, line: 35, column: 9)
!154 = !DILocation(line: 35, column: 18, scope: !153, atomGroup: 1, atomRank: 2)
!155 = !DILocation(line: 35, column: 18, scope: !153, atomGroup: 1, atomRank: 1)
!156 = !DILocation(line: 36, column: 19, scope: !157)
!157 = distinct !DILexicalBlock(scope: !153, file: !48, line: 35, column: 24)
!158 = !DILocation(line: 36, column: 9, scope: !157)
!159 = !DILocation(line: 37, column: 18, scope: !157, atomGroup: 2, atomRank: 1)
!160 = !DILocation(line: 38, column: 5, scope: !157)
!161 = !DILocation(line: 39, column: 1, scope: !149, atomGroup: 3, atomRank: 1)
!162 = !DISubprogram(name: "Heap_Free", scope: !143, file: !143, line: 91, type: !163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!163 = !DISubroutineType(types: !164)
!164 = !{null, !93}
!165 = distinct !DISubprogram(name: "PassChk_ConvertOld", scope: !48, file: !48, line: 46, type: !166, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !189, keyInstructions: true)
!166 = !DISubroutineType(types: !167)
!167 = !{!168, !176}
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaChrPass", file: !5, line: 72, baseType: !169)
!169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaChrPass", file: !5, line: 67, size: 352, elements: !170)
!170 = !{!171, !172, !174, !175}
!171 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !169, file: !5, line: 68, baseType: !94, size: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !169, file: !5, line: 69, baseType: !173, size: 256, offset: 32)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 256, elements: !13)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "extraSlots", scope: !169, file: !5, line: 70, baseType: !94, size: 32, offset: 288)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !169, file: !5, line: 71, baseType: !94, size: 32, offset: 320)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 64)
!177 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaOldPass", file: !5, line: 65, baseType: !178)
!178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaOldPass", file: !5, line: 58, size: 384, elements: !179)
!179 = !{!180, !181, !185, !186, !187, !188}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !178, file: !5, line: 59, baseType: !94, size: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !178, file: !5, line: 60, baseType: !182, size: 224, offset: 32)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 224, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 7)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !178, file: !5, line: 61, baseType: !94, size: 32, offset: 256)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !178, file: !5, line: 62, baseType: !94, size: 32, offset: 288)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !178, file: !5, line: 63, baseType: !94, size: 32, offset: 320)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !178, file: !5, line: 64, baseType: !94, size: 32, offset: 352)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !201, !202}
!190 = !DILocalVariable(name: "old", arg: 1, scope: !165, file: !48, line: 46, type: !176)
!191 = !DILocalVariable(name: "out", scope: !165, file: !48, line: 47, type: !168)
!192 = !DILocalVariable(name: "charaTbl", scope: !165, file: !48, line: 48, type: !3)
!193 = !DILocalVariable(name: "level", scope: !165, file: !48, line: 49, type: !29)
!194 = !DILocalVariable(name: "defense", scope: !165, file: !48, line: 50, type: !29)
!195 = !DILocalVariable(name: "attack", scope: !165, file: !48, line: 51, type: !29)
!196 = !DILocalVariable(name: "chara", scope: !165, file: !48, line: 52, type: !94)
!197 = !DILocalVariable(name: "cls", scope: !165, file: !48, line: 53, type: !94)
!198 = !DILocalVariable(name: "type", scope: !165, file: !48, line: 54, type: !94)
!199 = !DILocalVariable(name: "row", scope: !165, file: !48, line: 55, type: !200)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 32)
!201 = !DILocalVariable(name: "i", scope: !165, file: !48, line: 56, type: !94)
!202 = !DILocalVariable(name: "item", scope: !203, file: !48, line: 63, type: !207)
!203 = distinct !DILexicalBlock(scope: !204, file: !48, line: 62, column: 46)
!204 = distinct !DILexicalBlock(scope: !205, file: !48, line: 62, column: 13)
!205 = distinct !DILexicalBlock(scope: !206, file: !48, line: 61, column: 29)
!206 = distinct !DILexicalBlock(scope: !165, file: !48, line: 61, column: 5)
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !208, size: 32)
!208 = !DIDerivedType(tag: DW_TAG_typedef, name: "PassOldItem", file: !5, line: 124, baseType: !209)
!209 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PassOldItem", file: !5, line: 119, size: 32, elements: !210)
!210 = !{!211, !212, !213, !214}
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !209, file: !5, line: 120, baseType: !10, size: 8)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !209, file: !5, line: 121, baseType: !10, size: 8, offset: 8)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "defense", scope: !209, file: !5, line: 122, baseType: !10, size: 8, offset: 16)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !209, file: !5, line: 123, baseType: !10, size: 8, offset: 24)
!215 = !DILocation(line: 0, scope: !165)
!216 = !DILocation(line: 48, column: 98, scope: !165)
!217 = !DILocation(line: 48, column: 123, scope: !165)
!218 = !DILocation(line: 48, column: 179, scope: !165)
!219 = !DILocation(line: 48, column: 119, scope: !165, atomGroup: 1, atomRank: 2)
!220 = !DILocation(line: 58, column: 5, scope: !165)
!221 = !DILocation(line: 59, column: 13, scope: !165)
!222 = !DILocation(line: 59, column: 23, scope: !165)
!223 = !DILocation(line: 59, column: 37, scope: !165)
!224 = !DILocation(line: 59, column: 13, scope: !165, atomGroup: 5, atomRank: 2)
!225 = !DILocation(line: 60, column: 26, scope: !165)
!226 = !DILocation(line: 60, column: 42, scope: !165)
!227 = !DILocation(line: 60, column: 24, scope: !165, atomGroup: 6, atomRank: 2)
!228 = !DILocation(line: 60, column: 9, scope: !165)
!229 = !DILocation(line: 60, column: 20, scope: !165, atomGroup: 6, atomRank: 1)
!230 = !DILocation(line: 62, column: 19, scope: !204)
!231 = !DILocation(line: 62, column: 32, scope: !204)
!232 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 10, atomRank: 2)
!233 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 10, atomRank: 1)
!234 = !DILocation(line: 63, column: 60, scope: !203)
!235 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 11, atomRank: 2)
!236 = !DILocation(line: 0, scope: !203)
!237 = !DILocation(line: 65, column: 28, scope: !203)
!238 = !DILocation(line: 65, column: 22, scope: !203)
!239 = !DILocation(line: 66, column: 30, scope: !203)
!240 = !DILocation(line: 66, column: 24, scope: !203)
!241 = !DILocation(line: 67, column: 29, scope: !203)
!242 = !DILocation(line: 67, column: 23, scope: !203)
!243 = !DILocation(line: 68, column: 9, scope: !203)
!244 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 71, atomRank: 2)
!245 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 71, atomRank: 1)
!246 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 72, atomRank: 2)
!247 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 73, atomRank: 2)
!248 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 74, atomRank: 2)
!249 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 75, atomRank: 2)
!250 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 79, atomRank: 2)
!251 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 79, atomRank: 1)
!252 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 80, atomRank: 2)
!253 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 81, atomRank: 2)
!254 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 82, atomRank: 2)
!255 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 83, atomRank: 2)
!256 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 87, atomRank: 2)
!257 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 87, atomRank: 1)
!258 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 88, atomRank: 2)
!259 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 89, atomRank: 2)
!260 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 90, atomRank: 2)
!261 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 91, atomRank: 2)
!262 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 95, atomRank: 2)
!263 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 95, atomRank: 1)
!264 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 96, atomRank: 2)
!265 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 97, atomRank: 2)
!266 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 98, atomRank: 2)
!267 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 99, atomRank: 2)
!268 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 103, atomRank: 2)
!269 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 103, atomRank: 1)
!270 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 104, atomRank: 2)
!271 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 105, atomRank: 2)
!272 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 106, atomRank: 2)
!273 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 107, atomRank: 2)
!274 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 111, atomRank: 2)
!275 = !DILocation(line: 62, column: 37, scope: !204, atomGroup: 111, atomRank: 1)
!276 = !DILocation(line: 63, column: 50, scope: !203, atomGroup: 112, atomRank: 2)
!277 = !DILocation(line: 65, column: 19, scope: !203, atomGroup: 113, atomRank: 2)
!278 = !DILocation(line: 66, column: 21, scope: !203, atomGroup: 114, atomRank: 2)
!279 = !DILocation(line: 67, column: 20, scope: !203, atomGroup: 115, atomRank: 2)
!280 = !DILocation(line: 70, column: 15, scope: !281, atomGroup: 17, atomRank: 2)
!281 = distinct !DILexicalBlock(scope: !165, file: !48, line: 70, column: 9)
!282 = !DILocation(line: 70, column: 15, scope: !281, atomGroup: 17, atomRank: 1)
!283 = !DILocation(line: 72, column: 27, scope: !284, atomGroup: 19, atomRank: 1)
!284 = distinct !DILexicalBlock(scope: !281, file: !48, line: 72, column: 16)
!285 = !DILocation(line: 74, column: 27, scope: !286, atomGroup: 22, atomRank: 1)
!286 = distinct !DILexicalBlock(scope: !284, file: !48, line: 74, column: 16)
!287 = !DILocation(line: 76, column: 28, scope: !288, atomGroup: 25, atomRank: 1)
!288 = distinct !DILexicalBlock(scope: !286, file: !48, line: 76, column: 16)
!289 = !DILocation(line: 78, column: 28, scope: !290, atomGroup: 28, atomRank: 1)
!290 = distinct !DILexicalBlock(scope: !288, file: !48, line: 78, column: 16)
!291 = !DILocation(line: 0, scope: !281)
!292 = !DILocation(line: 85, column: 21, scope: !165)
!293 = !DILocation(line: 85, column: 11, scope: !165)
!294 = !DILocation(line: 86, column: 16, scope: !295, atomGroup: 36, atomRank: 2)
!295 = distinct !DILexicalBlock(scope: !165, file: !48, line: 86, column: 9)
!296 = !DILocation(line: 86, column: 16, scope: !295, atomGroup: 36, atomRank: 1)
!297 = !DILocation(line: 95, column: 16, scope: !165, atomGroup: 43, atomRank: 1)
!298 = !DILocation(line: 97, column: 13, scope: !299)
!299 = distinct !DILexicalBlock(scope: !300, file: !48, line: 97, column: 13)
!300 = distinct !DILexicalBlock(scope: !301, file: !48, line: 96, column: 29)
!301 = distinct !DILexicalBlock(scope: !165, file: !48, line: 96, column: 5)
!302 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 47, atomRank: 2)
!303 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 47, atomRank: 1)
!304 = !DILocation(line: 0, scope: !299)
!305 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 119, atomRank: 2)
!306 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 119, atomRank: 1)
!307 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 125, atomRank: 2)
!308 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 125, atomRank: 1)
!309 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 131, atomRank: 2)
!310 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 131, atomRank: 1)
!311 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 137, atomRank: 2)
!312 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 137, atomRank: 1)
!313 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 143, atomRank: 2)
!314 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 143, atomRank: 1)
!315 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 149, atomRank: 2)
!316 = !DILocation(line: 97, column: 26, scope: !299, atomGroup: 149, atomRank: 1)
!317 = !DILocation(line: 104, column: 1, scope: !165, atomGroup: 53, atomRank: 1)
!318 = distinct !DISubprogram(name: "PassChk_IsOldValid", scope: !48, file: !48, line: 107, type: !319, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !321, keyInstructions: true)
!319 = !DISubroutineType(types: !320)
!320 = !{!94, !176}
!321 = !{!322, !323, !324, !325}
!322 = !DILocalVariable(name: "old", arg: 1, scope: !318, file: !48, line: 107, type: !176)
!323 = !DILocalVariable(name: "chara", scope: !318, file: !48, line: 108, type: !29)
!324 = !DILocalVariable(name: "i", scope: !318, file: !48, line: 109, type: !94)
!325 = !DILocalVariable(name: "item", scope: !326, file: !48, line: 130, type: !29)
!326 = distinct !DILexicalBlock(scope: !327, file: !48, line: 129, column: 32)
!327 = distinct !DILexicalBlock(scope: !328, file: !48, line: 129, column: 13)
!328 = distinct !DILexicalBlock(scope: !329, file: !48, line: 128, column: 29)
!329 = distinct !DILexicalBlock(scope: !318, file: !48, line: 128, column: 5)
!330 = !DILocation(line: 0, scope: !318)
!331 = !DILocation(line: 108, column: 22, scope: !318, atomGroup: 1, atomRank: 2)
!332 = !DILocation(line: 111, column: 15, scope: !333, atomGroup: 2, atomRank: 2)
!333 = distinct !DILexicalBlock(scope: !318, file: !48, line: 111, column: 9)
!334 = !DILocation(line: 111, column: 15, scope: !333, atomGroup: 2, atomRank: 1)
!335 = !DILocation(line: 114, column: 23, scope: !336, atomGroup: 4, atomRank: 1)
!336 = distinct !DILexicalBlock(scope: !318, file: !48, line: 114, column: 9)
!337 = !DILocation(line: 0, scope: !338)
!338 = distinct !DILexicalBlock(scope: !318, file: !48, line: 117, column: 9)
!339 = !DILocation(line: 122, column: 9, scope: !340)
!340 = distinct !DILexicalBlock(scope: !318, file: !48, line: 122, column: 9)
!341 = !DILocation(line: 122, column: 19, scope: !340)
!342 = !DILocation(line: 122, column: 32, scope: !340)
!343 = !DILocation(line: 122, column: 38, scope: !340, atomGroup: 11, atomRank: 2)
!344 = !DILocation(line: 122, column: 38, scope: !340, atomGroup: 11, atomRank: 1)
!345 = !DILocation(line: 125, column: 19, scope: !346)
!346 = distinct !DILexicalBlock(scope: !318, file: !48, line: 125, column: 9)
!347 = !DILocation(line: 125, column: 25, scope: !346, atomGroup: 13, atomRank: 2)
!348 = !DILocation(line: 125, column: 25, scope: !346, atomGroup: 13, atomRank: 1)
!349 = !DILocation(line: 135, column: 27, scope: !350)
!350 = distinct !DILexicalBlock(scope: !326, file: !48, line: 135, column: 17)
!351 = !DILocation(line: 142, column: 35, scope: !352, atomGroup: 27, atomRank: 1)
!352 = distinct !DILexicalBlock(scope: !353, file: !48, line: 142, column: 21)
!353 = distinct !DILexicalBlock(scope: !354, file: !48, line: 141, column: 31)
!354 = distinct !DILexicalBlock(scope: !326, file: !48, line: 141, column: 17)
!355 = !DILocation(line: 128, column: 5, scope: !318, atomGroup: 156, atomRank: 1)
!356 = !DILocation(line: 129, column: 13, scope: !327)
!357 = !DILocation(line: 129, column: 26, scope: !327, atomGroup: 18, atomRank: 2)
!358 = !DILocation(line: 129, column: 26, scope: !327, atomGroup: 18, atomRank: 1)
!359 = !DILocation(line: 130, column: 37, scope: !326, atomGroup: 19, atomRank: 2)
!360 = !DILocation(line: 0, scope: !326)
!361 = !DILocation(line: 132, column: 22, scope: !362, atomGroup: 20, atomRank: 2)
!362 = distinct !DILexicalBlock(scope: !326, file: !48, line: 132, column: 17)
!363 = !DILocation(line: 132, column: 22, scope: !362, atomGroup: 20, atomRank: 1)
!364 = !DILocation(line: 135, column: 17, scope: !350)
!365 = !DILocation(line: 135, column: 38, scope: !350)
!366 = !DILocation(line: 135, column: 44, scope: !350, atomGroup: 22, atomRank: 1)
!367 = !DILocation(line: 141, column: 22, scope: !354, atomGroup: 26, atomRank: 2)
!368 = !DILocation(line: 141, column: 22, scope: !354, atomGroup: 26, atomRank: 1)
!369 = !DILocation(line: 142, column: 35, scope: !352)
!370 = !DILocation(line: 146, column: 38, scope: !371)
!371 = distinct !DILexicalBlock(scope: !326, file: !48, line: 146, column: 17)
!372 = !DILocation(line: 146, column: 44, scope: !371, atomGroup: 33, atomRank: 2)
!373 = !DILocation(line: 146, column: 44, scope: !371, atomGroup: 33, atomRank: 1)
!374 = !DILocation(line: 146, column: 17, scope: !371)
!375 = !DILocation(line: 147, column: 46, scope: !376)
!376 = distinct !DILexicalBlock(scope: !377, file: !48, line: 147, column: 21)
!377 = distinct !DILexicalBlock(scope: !371, file: !48, line: 146, column: 50)
!378 = !DILocation(line: 147, column: 23, scope: !376)
!379 = !DILocation(line: 147, column: 87, scope: !376)
!380 = !DILocation(line: 147, column: 56, scope: !376)
!381 = !DILocation(line: 147, column: 51, scope: !376)
!382 = !DILocation(line: 147, column: 51, scope: !376, atomGroup: 34, atomRank: 2)
!383 = !DILocation(line: 147, column: 21, scope: !376, atomGroup: 34, atomRank: 1)
!384 = !DILocation(line: 128, column: 25, scope: !329, atomGroup: 36, atomRank: 2)
!385 = !DILocation(line: 128, column: 19, scope: !329, atomGroup: 16, atomRank: 1)
!386 = !DILocation(line: 128, column: 5, scope: !318, atomGroup: 17, atomRank: 1)
!387 = distinct !{!387, !388, !389}
!388 = !DILocation(line: 128, column: 5, scope: !318)
!389 = !DILocation(line: 152, column: 5, scope: !318)
!390 = !DILocation(line: 154, column: 1, scope: !318, atomGroup: 39, atomRank: 1)
!391 = distinct !DISubprogram(name: "PassChk_IsValid", scope: !48, file: !48, line: 162, type: !392, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !395, keyInstructions: true)
!392 = !DISubroutineType(types: !393)
!393 = !{!94, !394}
!394 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64)
!395 = !{!396, !397, !398, !399, !400, !401, !402, !403, !404, !405, !410, !413}
!396 = !DILocalVariable(name: "pass", arg: 1, scope: !391, file: !48, line: 162, type: !394)
!397 = !DILocalVariable(name: "fill", scope: !391, file: !48, line: 163, type: !94)
!398 = !DILocalVariable(name: "cost", scope: !391, file: !48, line: 164, type: !94)
!399 = !DILocalVariable(name: "itemTbl", scope: !391, file: !48, line: 165, type: !31)
!400 = !DILocalVariable(name: "charaTbl", scope: !391, file: !48, line: 166, type: !3)
!401 = !DILocalVariable(name: "chara", scope: !391, file: !48, line: 167, type: !29)
!402 = !DILocalVariable(name: "extra", scope: !391, file: !48, line: 168, type: !94)
!403 = !DILocalVariable(name: "i", scope: !391, file: !48, line: 169, type: !94)
!404 = !DILocalVariable(name: "j", scope: !391, file: !48, line: 170, type: !94)
!405 = !DILocalVariable(name: "item", scope: !406, file: !48, line: 181, type: !29)
!406 = distinct !DILexicalBlock(scope: !407, file: !48, line: 180, column: 33)
!407 = distinct !DILexicalBlock(scope: !408, file: !48, line: 180, column: 13)
!408 = distinct !DILexicalBlock(scope: !409, file: !48, line: 179, column: 29)
!409 = distinct !DILexicalBlock(scope: !391, file: !48, line: 179, column: 5)
!410 = !DILocalVariable(name: "other", scope: !411, file: !48, line: 190, type: !29)
!411 = distinct !DILexicalBlock(scope: !412, file: !48, line: 189, column: 37)
!412 = distinct !DILexicalBlock(scope: !406, file: !48, line: 189, column: 13)
!413 = !DILocalVariable(name: "other", scope: !414, file: !48, line: 197, type: !29)
!414 = distinct !DILexicalBlock(scope: !415, file: !48, line: 196, column: 41)
!415 = distinct !DILexicalBlock(scope: !406, file: !48, line: 196, column: 13)
!416 = !DILocation(line: 0, scope: !391)
!417 = !DILocation(line: 165, column: 99, scope: !391)
!418 = !DILocation(line: 165, column: 124, scope: !391)
!419 = !DILocation(line: 165, column: 180, scope: !391)
!420 = !DILocation(line: 165, column: 120, scope: !391, atomGroup: 3, atomRank: 2)
!421 = !DILocation(line: 167, column: 23, scope: !391, atomGroup: 5, atomRank: 2)
!422 = !DILocation(line: 172, column: 15, scope: !423, atomGroup: 6, atomRank: 2)
!423 = distinct !DILexicalBlock(scope: !391, file: !48, line: 172, column: 9)
!424 = !DILocation(line: 172, column: 15, scope: !423, atomGroup: 6, atomRank: 1)
!425 = !DILocation(line: 166, column: 123, scope: !391)
!426 = !DILocation(line: 166, column: 179, scope: !391)
!427 = !DILocation(line: 166, column: 119, scope: !391, atomGroup: 4, atomRank: 2)
!428 = !DILocation(line: 175, column: 19, scope: !391)
!429 = !DILocation(line: 175, column: 19, scope: !391, atomGroup: 8, atomRank: 2)
!430 = !DILocation(line: 176, column: 9, scope: !431)
!431 = distinct !DILexicalBlock(scope: !391, file: !48, line: 176, column: 9)
!432 = !DILocation(line: 176, column: 25, scope: !431)
!433 = !DILocation(line: 176, column: 31, scope: !431)
!434 = !DILocation(line: 176, column: 39, scope: !431, atomGroup: 9, atomRank: 2)
!435 = !DILocation(line: 176, column: 39, scope: !431, atomGroup: 9, atomRank: 1)
!436 = !DILocation(line: 179, column: 5, scope: !391, atomGroup: 163, atomRank: 1)
!437 = !DILocation(line: 180, column: 13, scope: !407)
!438 = !DILocation(line: 180, column: 27, scope: !407, atomGroup: 14, atomRank: 2)
!439 = !DILocation(line: 180, column: 27, scope: !407, atomGroup: 14, atomRank: 1)
!440 = !DILocation(line: 181, column: 38, scope: !406, atomGroup: 15, atomRank: 2)
!441 = !DILocation(line: 0, scope: !406)
!442 = !DILocation(line: 183, column: 17, scope: !443)
!443 = distinct !DILexicalBlock(scope: !406, file: !48, line: 183, column: 17)
!444 = !DILocation(line: 183, column: 31, scope: !443)
!445 = !DILocation(line: 183, column: 36, scope: !443, atomGroup: 16, atomRank: 2)
!446 = !DILocation(line: 183, column: 36, scope: !443, atomGroup: 16, atomRank: 1)
!447 = !DILocation(line: 186, column: 22, scope: !448, atomGroup: 18, atomRank: 2)
!448 = distinct !DILexicalBlock(scope: !406, file: !48, line: 186, column: 17)
!449 = !DILocation(line: 186, column: 22, scope: !448, atomGroup: 18, atomRank: 1)
!450 = !DILocation(line: 0, scope: !411)
!451 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 24, atomRank: 2)
!452 = distinct !DILexicalBlock(scope: !411, file: !48, line: 192, column: 21)
!453 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 24, atomRank: 1)
!454 = !DILocation(line: 196, column: 13, scope: !406, atomGroup: 161, atomRank: 1)
!455 = !DILocation(line: 190, column: 29, scope: !411)
!456 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 25, atomRank: 2)
!457 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 25, atomRank: 1)
!458 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 164, atomRank: 2)
!459 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 164, atomRank: 1)
!460 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 165, atomRank: 2)
!461 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 165, atomRank: 1)
!462 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 196, atomRank: 2)
!463 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 196, atomRank: 1)
!464 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 169, atomRank: 2)
!465 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 169, atomRank: 1)
!466 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 170, atomRank: 2)
!467 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 170, atomRank: 1)
!468 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 174, atomRank: 2)
!469 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 174, atomRank: 1)
!470 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 175, atomRank: 2)
!471 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 175, atomRank: 1)
!472 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 200, atomRank: 2)
!473 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 200, atomRank: 1)
!474 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 179, atomRank: 2)
!475 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 179, atomRank: 1)
!476 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 180, atomRank: 2)
!477 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 180, atomRank: 1)
!478 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 184, atomRank: 2)
!479 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 184, atomRank: 1)
!480 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 185, atomRank: 2)
!481 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 185, atomRank: 1)
!482 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 204, atomRank: 2)
!483 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 204, atomRank: 1)
!484 = !DILocation(line: 192, column: 23, scope: !452, atomGroup: 189, atomRank: 2)
!485 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 189, atomRank: 1)
!486 = !DILocation(line: 192, column: 36, scope: !452, atomGroup: 190, atomRank: 2)
!487 = !DILocation(line: 192, column: 28, scope: !452, atomGroup: 190, atomRank: 1)
!488 = !DILocation(line: 196, column: 31, scope: !415, atomGroup: 160, atomRank: 1)
!489 = !DILocation(line: 196, scope: !406, atomGroup: 29, atomRank: 2)
!490 = !DILocation(line: 197, column: 29, scope: !414)
!491 = !DILocation(line: 197, column: 43, scope: !414, atomGroup: 32, atomRank: 2)
!492 = !DILocation(line: 0, scope: !414)
!493 = !DILocation(line: 199, column: 27, scope: !494, atomGroup: 33, atomRank: 2)
!494 = distinct !DILexicalBlock(scope: !414, file: !48, line: 199, column: 21)
!495 = !DILocation(line: 199, column: 35, scope: !494, atomGroup: 33, atomRank: 1)
!496 = !DILocation(line: 200, column: 47, scope: !497)
!497 = distinct !DILexicalBlock(scope: !498, file: !48, line: 200, column: 25)
!498 = distinct !DILexicalBlock(scope: !494, file: !48, line: 199, column: 46)
!499 = !DILocation(line: 200, column: 62, scope: !497)
!500 = !DILocation(line: 200, column: 44, scope: !497, atomGroup: 35, atomRank: 2)
!501 = !DILocation(line: 200, column: 44, scope: !497, atomGroup: 35, atomRank: 1)
!502 = !DILocation(line: 201, column: 43, scope: !503)
!503 = distinct !DILexicalBlock(scope: !504, file: !48, line: 201, column: 29)
!504 = distinct !DILexicalBlock(scope: !497, file: !48, line: 200, column: 68)
!505 = !DILocation(line: 201, column: 66, scope: !503)
!506 = !DILocation(line: 201, column: 48, scope: !503, atomGroup: 36, atomRank: 2)
!507 = !DILocation(line: 201, column: 48, scope: !503, atomGroup: 36, atomRank: 1)
!508 = !DILocation(line: 196, column: 31, scope: !415, atomGroup: 30, atomRank: 1)
!509 = !DILocation(line: 196, column: 13, scope: !406, atomGroup: 31, atomRank: 1)
!510 = distinct !{!510, !511, !512}
!511 = !DILocation(line: 196, column: 13, scope: !406)
!512 = !DILocation(line: 206, column: 13, scope: !406)
!513 = !DILocation(line: 207, column: 19, scope: !514, atomGroup: 40, atomRank: 2)
!514 = distinct !DILexicalBlock(scope: !406, file: !48, line: 207, column: 17)
!515 = !DILocation(line: 207, column: 19, scope: !514, atomGroup: 40, atomRank: 1)
!516 = !DILocation(line: 208, column: 40, scope: !517, atomGroup: 41, atomRank: 2)
!517 = distinct !DILexicalBlock(scope: !518, file: !48, line: 208, column: 21)
!518 = distinct !DILexicalBlock(scope: !514, file: !48, line: 207, column: 25)
!519 = !DILocation(line: 208, column: 40, scope: !517, atomGroup: 41, atomRank: 1)
!520 = !DILocation(line: 211, column: 43, scope: !521, atomGroup: 43, atomRank: 2)
!521 = distinct !DILexicalBlock(scope: !514, file: !48, line: 211, column: 24)
!522 = !DILocation(line: 211, column: 43, scope: !521, atomGroup: 43, atomRank: 1)
!523 = !DILocation(line: 214, column: 31, scope: !524)
!524 = distinct !DILexicalBlock(scope: !406, file: !48, line: 214, column: 17)
!525 = !DILocation(line: 214, column: 37, scope: !524)
!526 = !DILocation(line: 214, column: 37, scope: !524, atomGroup: 45, atomRank: 2)
!527 = !DILocation(line: 214, column: 37, scope: !524, atomGroup: 45, atomRank: 1)
!528 = !DILocation(line: 217, column: 38, scope: !529)
!529 = distinct !DILexicalBlock(scope: !406, file: !48, line: 217, column: 17)
!530 = !DILocation(line: 217, column: 46, scope: !529, atomGroup: 47, atomRank: 2)
!531 = !DILocation(line: 217, column: 46, scope: !529, atomGroup: 47, atomRank: 1)
!532 = !DILocation(line: 218, column: 38, scope: !533)
!533 = distinct !DILexicalBlock(scope: !534, file: !48, line: 218, column: 21)
!534 = distinct !DILexicalBlock(scope: !529, file: !48, line: 217, column: 55)
!535 = !DILocation(line: 218, column: 44, scope: !533)
!536 = !DILocation(line: 218, column: 44, scope: !533, atomGroup: 48, atomRank: 2)
!537 = !DILocation(line: 218, column: 49, scope: !533, atomGroup: 48, atomRank: 1)
!538 = !DILocation(line: 221, column: 44, scope: !539)
!539 = distinct !DILexicalBlock(scope: !534, file: !48, line: 221, column: 21)
!540 = !DILocation(line: 221, column: 44, scope: !539, atomGroup: 51, atomRank: 2)
!541 = !DILocation(line: 221, column: 49, scope: !539, atomGroup: 51, atomRank: 1)
!542 = !DILocation(line: 225, column: 35, scope: !406)
!543 = !DILocation(line: 225, column: 21, scope: !406)
!544 = !DILocation(line: 225, column: 18, scope: !406, atomGroup: 54, atomRank: 2)
!545 = !DILocation(line: 226, column: 22, scope: !546, atomGroup: 55, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !407, file: !48, line: 226, column: 20)
!547 = !DILocation(line: 226, column: 26, scope: !546, atomGroup: 55, atomRank: 1)
!548 = !DILocation(line: 226, column: 29, scope: !546)
!549 = !DILocation(line: 226, column: 47, scope: !546, atomGroup: 56, atomRank: 2)
!550 = !DILocation(line: 226, column: 26, scope: !546, atomGroup: 56, atomRank: 1)
!551 = !DILocation(line: 164, column: 9, scope: !391, atomGroup: 2, atomRank: 1)
!552 = !DILocation(line: 179, column: 25, scope: !409, atomGroup: 58, atomRank: 2)
!553 = !DILocation(line: 179, column: 19, scope: !409, atomGroup: 12, atomRank: 1)
!554 = !DILocation(line: 179, column: 5, scope: !391, atomGroup: 13, atomRank: 1)
!555 = distinct !{!555, !556, !557}
!556 = !DILocation(line: 179, column: 5, scope: !391)
!557 = !DILocation(line: 229, column: 5, scope: !391)
!558 = !DILocation(line: 230, column: 9, scope: !559, atomGroup: 60, atomRank: 2)
!559 = distinct !DILexicalBlock(scope: !391, file: !48, line: 230, column: 9)
!560 = !DILocation(line: 230, column: 9, scope: !559, atomGroup: 60, atomRank: 1)
!561 = !DILocation(line: 231, column: 38, scope: !562, atomGroup: 61, atomRank: 2)
!562 = distinct !DILexicalBlock(scope: !559, file: !48, line: 230, column: 15)
!563 = !DILocation(line: 231, column: 34, scope: !562, atomGroup: 62, atomRank: 1)
!564 = !DILocation(line: 233, column: 33, scope: !565)
!565 = distinct !DILexicalBlock(scope: !391, file: !48, line: 233, column: 9)
!566 = !DILocation(line: 233, column: 17, scope: !565)
!567 = !DILocation(line: 233, column: 15, scope: !565)
!568 = !DILocation(line: 232, column: 5, scope: !562)
!569 = !DILocation(line: 233, column: 39, scope: !565, atomGroup: 63, atomRank: 2)
!570 = !DILocation(line: 237, column: 1, scope: !391, atomGroup: 66, atomRank: 1)
