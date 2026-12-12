; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlChangeReq = type { i32, i32, %union.anon, i32, i32, i32, i32, i32, i32 }
%union.anon = type { i32 }

@gBtlChars = external local_unnamed_addr global i32, align 4
@sPortChangeMoreCount = internal unnamed_addr global i32 0, align 4, !dbg !0
@sPortChangeMore = internal global [32 x %struct.BtlChangeReq] zeroinitializer, align 16, !dbg !78
@BtlChange_Update.state = internal unnamed_addr global i32 -1, align 4, !dbg !20
@BtlChange_Update.player = internal unnamed_addr global i32 -1, align 4, !dbg !64
@BtlChange_Update.kind = internal unnamed_addr global i32 -1, align 4, !dbg !66
@BtlChange_Update.id = internal unnamed_addr global i32 -1, align 4, !dbg !68
@BtlChange_Update.n = internal unnamed_addr global i32 0, align 4, !dbg !70
@.str = private unnamed_addr constant [43 x i8] c"change request: state / player / kind / id\00", align 1, !dbg !72
@sPortChangeReq = internal unnamed_addr global [12 x i32] [i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1], align 16, !dbg !83

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_ChangeOwner() local_unnamed_addr #0 !dbg !96 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !101
    #dbg_value(ptr addrspace(271) %1, !100, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !102)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !103
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !103
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !104
  br i1 %4, label %7, label %5, !dbg !105

5:                                                ; preds = %0
  %6 = load i32, ptr addrspace(271) %3, align 4, !dbg !106
  br label %7, !dbg !107

7:                                                ; preds = %0, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %0 ], !dbg !108
  ret i32 %8, !dbg !109
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChange_Alloc() local_unnamed_addr #1 !dbg !110 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !117
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !118
    #dbg_value(ptr addrspace(271) %2, !115, !DIExpression(), !119)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 604, !dbg !120
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !121
    #dbg_value(i32 %4, !116, !DIExpression(), !119)
  %5 = load i32, ptr @sPortChangeMoreCount, align 4, !dbg !122
  %6 = icmp sgt i32 %5, 0, !dbg !124
  br i1 %6, label %13, label %7, !dbg !125

7:                                                ; preds = %0
  %8 = add nsw i32 %4, 1, !dbg !126
  %9 = srem i32 %8, 8, !dbg !127
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 608, !dbg !128
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !128
  %12 = icmp eq i32 %9, %11, !dbg !129
  br i1 %12, label %15, label %19, !dbg !130

13:                                               ; preds = %0
  %14 = icmp samesign ult i32 %5, 32, !dbg !131
  br i1 %14, label %15, label %22, !dbg !133

15:                                               ; preds = %7, %13
  %16 = add nsw i32 %5, 1, !dbg !134
  store i32 %16, ptr @sPortChangeMoreCount, align 4, !dbg !135
  %17 = sext i32 %5 to i64, !dbg !136
  %18 = getelementptr inbounds %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %17, !dbg !136
  br label %22, !dbg !137

19:                                               ; preds = %7
  store i32 %9, ptr addrspace(271) %3, align 4, !dbg !138
  %20 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %2, i32 %4, !dbg !139
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !140
  br label %22, !dbg !141

22:                                               ; preds = %15, %13, %19
  %23 = phi ptr [ %21, %19 ], [ %18, %15 ], [ null, %13 ], !dbg !119
  ret ptr %23, !dbg !142
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlChange_Pop() local_unnamed_addr #1 !dbg !143 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !147
    #dbg_value(ptr addrspace(271) %1, !145, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !148)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 608, !dbg !149
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !150
    #dbg_value(i32 %3, !146, !DIExpression(), !148)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 604, !dbg !151
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !151
  %6 = icmp eq i32 %5, %3, !dbg !153
  br i1 %6, label %13, label %7, !dbg !154

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !155
    #dbg_value(ptr addrspace(271) %8, !145, !DIExpression(), !148)
  %9 = add nsw i32 %3, 1, !dbg !156
  %10 = srem i32 %9, 8, !dbg !157
  store i32 %10, ptr addrspace(271) %2, align 4, !dbg !158
  %11 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %8, i32 %3, !dbg !159
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !160
  br label %13, !dbg !161

13:                                               ; preds = %0, %7
  %14 = phi ptr [ %12, %7 ], [ null, %0 ], !dbg !148
  ret ptr %14, !dbg !162
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChange_Reset() local_unnamed_addr #2 !dbg !163 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !164
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !165
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !166
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 320) #6, !dbg !167
  store i32 0, ptr @sPortChangeMoreCount, align 4, !dbg !168
  tail call void @Port_StoryNappaOutfitReset() #6, !dbg !169
  tail call void @Port_BodyChangeReset() #6, !dbg !171
  ret void, !dbg !173
}

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !179 dso_local void @Port_StoryNappaOutfitReset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local void @Port_BodyChangeReset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChange_Update() local_unnamed_addr #2 !dbg !22 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !181
    #dbg_value(ptr addrspace(271) %1, !27, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !182)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !183
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !183
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !185
  br i1 %4, label %7, label %5, !dbg !186

5:                                                ; preds = %0
  %6 = load i32, ptr addrspace(271) %3, align 4, !dbg !187
  br label %7, !dbg !188

7:                                                ; preds = %0, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %0 ], !dbg !188
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 612, !dbg !189
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !189
  tail call void @Port_BodyChangeQueue(i32 noundef %8, i32 noundef %10) #6, !dbg !190
  %11 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !191
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !194
  br i1 %12, label %43, label %13, !dbg !195

13:                                               ; preds = %7
  %14 = load i32, ptr addrspace(271) %9, align 4, !dbg !196
  %15 = load i32, ptr @BtlChange_Update.state, align 4, !dbg !199
  %16 = icmp eq i32 %14, %15, !dbg !200
  %17 = load i32, ptr addrspace(271) %11, align 4, !dbg !201
  %18 = load i32, ptr @BtlChange_Update.player, align 4
  %19 = icmp eq i32 %17, %18
  %20 = select i1 %16, i1 %19, i1 false, !dbg !203
  br i1 %20, label %21, label %31, !dbg !203

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !204
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !204
  %24 = load i32, ptr @BtlChange_Update.kind, align 4, !dbg !205
  %25 = icmp eq i32 %23, %24, !dbg !206
  br i1 %25, label %26, label %31, !dbg !207

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !208
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !208
  %29 = load i32, ptr @BtlChange_Update.id, align 4, !dbg !209
  %30 = icmp eq i32 %28, %29, !dbg !210
  br i1 %30, label %37, label %31, !dbg !211

31:                                               ; preds = %26, %21, %13
  store i32 %14, ptr @BtlChange_Update.state, align 4, !dbg !212
  store i32 %17, ptr @BtlChange_Update.player, align 4, !dbg !213
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !214
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !215
  store i32 %33, ptr @BtlChange_Update.kind, align 4, !dbg !216
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !217
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !218
  store i32 %35, ptr @BtlChange_Update.id, align 4, !dbg !219
  tail call void @Port_FusionChangeLog(i32 noundef %17, i32 noundef %14, i32 noundef %33, i32 noundef %35) #6, !dbg !220
  %36 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !221
  br label %37, !dbg !224

37:                                               ; preds = %26, %31
  %38 = phi ptr addrspace(271) [ %11, %26 ], [ %36, %31 ], !dbg !221
  %39 = load i32, ptr @BtlChange_Update.n, align 4, !dbg !225
  %40 = add nsw i32 %39, 1, !dbg !228
  store i32 %40, ptr @BtlChange_Update.n, align 4, !dbg !229
  %41 = srem i32 %40, 150, !dbg !230
  %42 = icmp eq i32 %41, 0, !dbg !231
  br i1 %42, label %46, label %56, !dbg !232

43:                                               ; preds = %7
  store i32 -1, ptr @BtlChange_Update.state, align 4, !dbg !233
  %44 = load i32, ptr @BtlChange_Update.n, align 4, !dbg !225
  %45 = add nsw i32 %44, 1, !dbg !234
  store i32 %45, ptr @BtlChange_Update.n, align 4, !dbg !235
  br label %113, !dbg !236

46:                                               ; preds = %37
  %47 = icmp eq ptr addrspace(271) %38, null, !dbg !237
  br i1 %47, label %113, label %48, !dbg !238

48:                                               ; preds = %46
  %49 = load i32, ptr addrspace(271) %9, align 4, !dbg !239
  %50 = load i32, ptr addrspace(271) %38, align 4, !dbg !241
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !242
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !242
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !243
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !243
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %49, i32 noundef %50, i32 noundef %52, i32 noundef %54) #6, !dbg !244
  %55 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !221
  br label %56, !dbg !245

56:                                               ; preds = %48, %37
  %57 = phi ptr addrspace(271) [ %55, %48 ], [ %38, %37 ], !dbg !221
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !246
  br i1 %58, label %113, label %59, !dbg !247

59:                                               ; preds = %56
  %60 = load i32, ptr addrspace(271) %9, align 4, !dbg !248
  %61 = icmp eq i32 %60, 3, !dbg !249
  br i1 %61, label %62, label %75, !dbg !250

62:                                               ; preds = %59
  %63 = load i32, ptr addrspace(271) %57, align 4, !dbg !251
  %64 = tail call i32 @Port_StoryRetired(i32 noundef %63) #6, !dbg !252
  %65 = icmp eq i32 %64, 0, !dbg !253
  br i1 %65, label %66, label %71, !dbg !254

66:                                               ; preds = %62
  %67 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !255
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !256
  %69 = tail call i32 @Port_StorySceneParked(i32 noundef %68) #6, !dbg !257
  %70 = icmp eq i32 %69, 0, !dbg !258
  br i1 %70, label %72, label %71, !dbg !259

71:                                               ; preds = %66, %62
  store i32 4, ptr addrspace(271) %9, align 4, !dbg !260
  br label %72, !dbg !261

72:                                               ; preds = %71, %66
  %73 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !262
  %74 = icmp eq ptr addrspace(271) %73, null, !dbg !265
  br i1 %74, label %113, label %75, !dbg !266

75:                                               ; preds = %59, %72
  %76 = phi ptr addrspace(271) [ %73, %72 ], [ %57, %59 ]
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 4, !dbg !267
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !267
  %79 = icmp eq i32 %78, 0, !dbg !268
  br i1 %79, label %80, label %94, !dbg !269

80:                                               ; preds = %75
  %81 = load i32, ptr addrspace(271) %9, align 4, !dbg !270
  %82 = icmp eq i32 %81, 3, !dbg !271
  br i1 %82, label %83, label %94, !dbg !272

83:                                               ; preds = %80
  %84 = load i32, ptr addrspace(271) %76, align 4, !dbg !273
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !274
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !274
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 12, !dbg !275
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !275
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 16, !dbg !276
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !276
  %91 = tail call i32 @Port_StoryAdoptWardrobeLoad(i32 noundef %84, i32 noundef %86, i32 noundef %88, i32 noundef %90) #6, !dbg !277
  %92 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !278
  %93 = icmp eq ptr addrspace(271) %92, null, !dbg !281
  br i1 %93, label %113, label %94, !dbg !282

94:                                               ; preds = %75, %80, %83
  %95 = phi ptr addrspace(271) [ %92, %83 ], [ %76, %80 ], [ %76, %75 ]
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !283
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !283
  %98 = icmp eq i32 %97, 0, !dbg !284
  br i1 %98, label %99, label %113, !dbg !285

99:                                               ; preds = %94
  %100 = load i32, ptr addrspace(271) %9, align 4, !dbg !286
  %101 = icmp eq i32 %100, 3, !dbg !287
  br i1 %101, label %102, label %113, !dbg !288

102:                                              ; preds = %99
  %103 = load i32, ptr addrspace(271) %95, align 4, !dbg !289
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 8, !dbg !290
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !290
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 12, !dbg !291
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !291
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !292
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !292
  %110 = tail call i32 @Port_StoryNappaOutfitOwns(i32 noundef %103, i32 noundef %105, i32 noundef %107, i32 noundef %109) #6, !dbg !293
  %111 = icmp eq i32 %110, 0, !dbg !294
  br i1 %111, label %113, label %112, !dbg !295

112:                                              ; preds = %102
  store i32 4, ptr addrspace(271) %9, align 4, !dbg !296
  br label %113, !dbg !297

113:                                              ; preds = %43, %56, %46, %72, %112, %102, %99, %94, %83
  %114 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !298
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 312, !dbg !304
    #dbg_value(ptr addrspace(271) %115, !301, !DIExpression(), !305)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 604, !dbg !306
  %117 = load i32, ptr @sPortChangeMoreCount, align 4
  %118 = icmp sgt i32 %117, 0, !dbg !307
  br i1 %118, label %119, label %175, !dbg !308

119:                                              ; preds = %113
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 608
  %121 = load i32, ptr addrspace(271) %116, align 4, !dbg !306
  %122 = add nsw i32 %121, 1, !dbg !309
  %123 = srem i32 %122, 8, !dbg !310
  %124 = load i32, ptr addrspace(271) %120, align 4, !dbg !311
  %125 = icmp eq i32 %123, %124, !dbg !312
  br i1 %125, label %175, label %126, !dbg !313

126:                                              ; preds = %119
  %127 = add nsw i32 %117, -1, !dbg !308
  %128 = zext i32 %127 to i64, !dbg !308
  %129 = add nsw i64 %128, -1
  br label %146, !dbg !314

130:                                              ; preds = %162
  %131 = icmp eq i64 %158, 0, !dbg !316
  br i1 %131, label %138, label %132, !dbg !316

132:                                              ; preds = %130, %157
  %133 = phi i64 [ 0, %157 ], [ %169, %130 ]
  %134 = icmp ne i64 %158, 0, !dbg !317
  tail call void @llvm.assume(i1 %134), !dbg !317
    #dbg_value(i64 %133, !302, !DIExpression(), !305)
  %135 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %133, !dbg !318
  %136 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %133, !dbg !321
  %137 = getelementptr inbounds nuw i8, ptr %136, i64 36, !dbg !321
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %135, ptr noundef nonnull align 4 dereferenceable(36) %137, i64 36, i1 false), !dbg !322
    #dbg_value(i64 %133, !302, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !305)
  br label %138, !dbg !323

138:                                              ; preds = %130, %132
  %139 = add nsw i64 %150, -1, !dbg !323
  %140 = load i32, ptr addrspace(271) %116, align 4, !dbg !306
  %141 = add nsw i32 %140, 1, !dbg !309
  %142 = srem i32 %141, 8, !dbg !310
  %143 = load i32, ptr addrspace(271) %120, align 4, !dbg !311
  %144 = icmp eq i32 %142, %143, !dbg !312
  %145 = add i64 %147, 1, !dbg !324
  br i1 %144, label %173, label %146, !dbg !324

146:                                              ; preds = %126, %138
  %147 = phi i64 [ 0, %126 ], [ %145, %138 ]
  %148 = phi i32 [ %121, %126 ], [ %140, %138 ]
  %149 = phi i32 [ %117, %126 ], [ %155, %138 ]
  %150 = phi i64 [ %128, %126 ], [ %139, %138 ]
  %151 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %115, i32 %148, !dbg !325
  %p32fix.1 = addrspacecast ptr addrspace(271) %151 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(36) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(36) @sPortChangeMore, i64 36, i1 false), !dbg !326
  %152 = load i32, ptr addrspace(271) %116, align 4, !dbg !327
  %153 = add nsw i32 %152, 1, !dbg !328
  %154 = srem i32 %153, 8, !dbg !329
  store i32 %154, ptr addrspace(271) %116, align 4, !dbg !330
  %155 = add nsw i32 %149, -1, !dbg !331
    #dbg_value(i32 0, !302, !DIExpression(), !305)
  %156 = icmp samesign ugt i32 %149, 1, !dbg !332
  br i1 %156, label %157, label %173, !dbg !314

157:                                              ; preds = %146
  %158 = and i64 %150, 1, !dbg !316
  %159 = icmp eq i64 %147, %129, !dbg !316
  br i1 %159, label %132, label %160, !dbg !316

160:                                              ; preds = %157
  %161 = and i64 %150, -2, !dbg !316
  br label %162, !dbg !316

162:                                              ; preds = %162, %160
  %163 = phi i64 [ 0, %160 ], [ %169, %162 ]
  %164 = phi i64 [ 0, %160 ], [ %171, %162 ]
    #dbg_value(i64 %163, !302, !DIExpression(), !305)
  %165 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %163, !dbg !318
  %166 = or disjoint i64 %163, 1, !dbg !333
  %167 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %166, !dbg !321
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(36) %165, ptr noundef nonnull align 4 dereferenceable(36) %167, i64 36, i1 false), !dbg !334
    #dbg_value(i64 %166, !302, !DIExpression(), !305)
  %168 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %166, !dbg !318
  %169 = add nuw nsw i64 %163, 2, !dbg !333
  %170 = getelementptr inbounds nuw %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %169, !dbg !321
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %168, ptr noundef nonnull align 8 dereferenceable(36) %170, i64 36, i1 false), !dbg !335
    #dbg_value(i64 %169, !302, !DIExpression(), !305)
  %171 = add i64 %164, 2, !dbg !336
  %172 = icmp eq i64 %171, %161, !dbg !336
  br i1 %172, label %130, label %162, !dbg !336, !llvm.loop !337

173:                                              ; preds = %138, %146
  %174 = phi i32 [ 0, %146 ], [ %155, %138 ]
  store i32 %174, ptr @sPortChangeMoreCount, align 4, !dbg !339
  br label %175, !dbg !340

175:                                              ; preds = %173, %119, %113
  %176 = load i32, ptr addrspace(271) %9, align 4, !dbg !340
  %177 = icmp eq i32 %176, 5, !dbg !342
  br i1 %177, label %178, label %180, !dbg !343

178:                                              ; preds = %175
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !344
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 616, !dbg !346
  store i32 0, ptr addrspace(271) %179, align 4, !dbg !347
  store ptr addrspace(271) null, ptr addrspace(271) %2, align 4, !dbg !348
  br label %183, !dbg !349

180:                                              ; preds = %175
  %181 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !351
  %182 = icmp eq ptr addrspace(271) %181, null, !dbg !352
  br i1 %182, label %183, label %202, !dbg !353

183:                                              ; preds = %178, %180
  %184 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !354
    #dbg_value(ptr addrspace(271) %184, !145, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !357)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 608, !dbg !358
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !359
    #dbg_value(i32 %186, !146, !DIExpression(), !357)
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 604, !dbg !360
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !360
  %189 = icmp eq i32 %188, %186, !dbg !361
  br i1 %189, label %196, label %190, !dbg !362

190:                                              ; preds = %183
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 312, !dbg !363
    #dbg_value(ptr addrspace(271) %191, !145, !DIExpression(), !357)
  %192 = add nsw i32 %186, 1, !dbg !364
  %193 = srem i32 %192, 8, !dbg !365
  store i32 %193, ptr addrspace(271) %185, align 4, !dbg !366
  %194 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %191, i32 %186, !dbg !367
  %195 = addrspacecast ptr addrspace(271) %194 to ptr, !dbg !368
  br label %196, !dbg !369

196:                                              ; preds = %183, %190
  %197 = phi ptr [ %195, %190 ], [ null, %183 ], !dbg !357
  %198 = addrspacecast ptr %197 to ptr addrspace(271), !dbg !370
  store ptr addrspace(271) %198, ptr addrspace(271) %2, align 4, !dbg !371
  %199 = icmp eq ptr addrspace(271) %198, null, !dbg !372
  br i1 %199, label %202, label %200, !dbg !374

200:                                              ; preds = %196
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !375
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 616, !dbg !377
  store i32 0, ptr addrspace(271) %201, align 4, !dbg !378
  br label %202

202:                                              ; preds = %180, %196, %200
  %203 = phi i32 [ 0, %196 ], [ 1, %200 ], [ 1, %180 ]
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 628, !dbg !379
  store i32 %203, ptr addrspace(271) %204, align 4, !dbg !379
  ret void, !dbg !380
}

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local void @Port_BodyChangeQueue(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local void @Port_FusionChangeLog(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !387 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local i32 @Port_StoryRetired(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local i32 @Port_StoryAdoptWardrobeLoad(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local i32 @Port_StoryNappaOutfitOwns(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ChangeWaited(i32 noundef %0) local_unnamed_addr #2 !dbg !400 {
    #dbg_value(i32 %0, !404, !DIExpression(), !405)
  %2 = icmp ult i32 %0, 12, !dbg !406
  br i1 %2, label %3, label %12, !dbg !406

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !407
  %5 = getelementptr inbounds nuw i32, ptr @sPortChangeReq, i64 %4, !dbg !407
  %6 = load i32, ptr %5, align 4, !dbg !407
  %7 = icmp sgt i32 %6, -1, !dbg !408
  br i1 %7, label %8, label %12, !dbg !409

8:                                                ; preds = %3
  %9 = tail call i32 @BtlChar_FrameMod(i32 noundef 2147483647) #6, !dbg !410
  %10 = load i32, ptr %5, align 4, !dbg !411
  %11 = sub nsw i32 %9, %10, !dbg !412
  br label %12, !dbg !413

12:                                               ; preds = %1, %3, %8
  %13 = phi i32 [ %11, %8 ], [ -1, %3 ], [ -1, %1 ], !dbg !414
  ret i32 %13, !dbg !415
}

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChange_RequestChara(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #2 !dbg !417 {
    #dbg_value(i32 %0, !421, !DIExpression(), !429)
    #dbg_value(i32 %1, !422, !DIExpression(), !429)
    #dbg_value(i32 %2, !423, !DIExpression(), !429)
    #dbg_value(i32 %3, !424, !DIExpression(), !429)
    #dbg_value(i32 %4, !425, !DIExpression(), !429)
    #dbg_value(i32 %5, !426, !DIExpression(), !429)
    #dbg_value(i32 %6, !427, !DIExpression(), !429)
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !430
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 312, !dbg !432
    #dbg_value(ptr addrspace(271) %9, !115, !DIExpression(), !433)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 604, !dbg !434
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !435
    #dbg_value(i32 %11, !116, !DIExpression(), !433)
  %12 = load i32, ptr @sPortChangeMoreCount, align 4, !dbg !436
  %13 = icmp sgt i32 %12, 0, !dbg !437
  br i1 %13, label %20, label %14, !dbg !438

14:                                               ; preds = %7
  %15 = add nsw i32 %11, 1, !dbg !439
  %16 = srem i32 %15, 8, !dbg !440
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 608, !dbg !441
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !441
  %19 = icmp eq i32 %16, %18, !dbg !442
  br i1 %19, label %22, label %26, !dbg !443

20:                                               ; preds = %7
  %21 = icmp samesign ult i32 %12, 32, !dbg !444
  br i1 %21, label %22, label %29, !dbg !445

22:                                               ; preds = %20, %14
  %23 = add nsw i32 %12, 1, !dbg !446
  store i32 %23, ptr @sPortChangeMoreCount, align 4, !dbg !447
  %24 = sext i32 %12 to i64, !dbg !448
  %25 = getelementptr inbounds %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %24, !dbg !448
  br label %29, !dbg !449

26:                                               ; preds = %14
  store i32 %16, ptr addrspace(271) %10, align 4, !dbg !450
  %27 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %9, i32 %11, !dbg !451
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !452
  br label %29, !dbg !453

29:                                               ; preds = %20, %22, %26
  %30 = phi ptr [ %28, %26 ], [ %25, %22 ], [ null, %20 ], !dbg !433
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !454
    #dbg_value(ptr addrspace(271) %31, !428, !DIExpression(), !429)
  %32 = icmp ult i32 %0, 12, !dbg !455
  br i1 %32, label %33, label %37, !dbg !455

33:                                               ; preds = %29
  %34 = tail call i32 @BtlChar_FrameMod(i32 noundef 2147483647) #6, !dbg !457
  %35 = zext nneg i32 %0 to i64, !dbg !459
  %36 = getelementptr inbounds nuw i32, ptr @sPortChangeReq, i64 %35, !dbg !459
  store i32 %34, ptr %36, align 4, !dbg !460
  br label %37, !dbg !461

37:                                               ; preds = %33, %29
  %38 = icmp eq ptr addrspace(271) %31, null, !dbg !462
  br i1 %38, label %48, label %39, !dbg !464

39:                                               ; preds = %37
  store i32 %0, ptr addrspace(271) %31, align 4, !dbg !465
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !467
  store i32 %1, ptr addrspace(271) %40, align 4, !dbg !468
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !469
  store i32 %2, ptr addrspace(271) %41, align 4, !dbg !470
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !471
  store i32 %3, ptr addrspace(271) %42, align 4, !dbg !472
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 20, !dbg !473
  store i32 %4, ptr addrspace(271) %43, align 4, !dbg !474
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !475
  store i32 %5, ptr addrspace(271) %44, align 4, !dbg !476
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 28, !dbg !477
  store i32 %6, ptr addrspace(271) %45, align 4, !dbg !478
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !479
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !480
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !481
  store i32 0, ptr addrspace(271) %47, align 4, !dbg !482
  br label %48, !dbg !483

48:                                               ; preds = %39, %37
  ret void, !dbg !484
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_RequestObject(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !485 {
    #dbg_value(i32 %0, !489, !DIExpression(), !494)
    #dbg_value(i32 %1, !490, !DIExpression(), !494)
    #dbg_value(i32 %2, !491, !DIExpression(), !494)
    #dbg_value(i32 %3, !492, !DIExpression(), !494)
    #dbg_value(i32 %4, !493, !DIExpression(), !494)
    #dbg_value(i32 %0, !495, !DIExpression(), !506)
    #dbg_value(i32 %1, !500, !DIExpression(), !506)
    #dbg_value(i32 %2, !501, !DIExpression(), !506)
    #dbg_value(i32 %3, !502, !DIExpression(), !506)
    #dbg_value(i32 %4, !503, !DIExpression(), !506)
    #dbg_value(i32 -1, !504, !DIExpression(), !506)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !508
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 312, !dbg !510
    #dbg_value(ptr addrspace(271) %7, !115, !DIExpression(), !511)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 604, !dbg !512
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !513
    #dbg_value(i32 %9, !116, !DIExpression(), !511)
  %10 = load i32, ptr @sPortChangeMoreCount, align 4, !dbg !514
  %11 = icmp sgt i32 %10, 0, !dbg !515
  br i1 %11, label %18, label %12, !dbg !516

12:                                               ; preds = %5
  %13 = add nsw i32 %9, 1, !dbg !517
  %14 = srem i32 %13, 8, !dbg !518
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 608, !dbg !519
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !519
  %17 = icmp eq i32 %14, %16, !dbg !520
  br i1 %17, label %20, label %24, !dbg !521

18:                                               ; preds = %5
  %19 = icmp samesign ult i32 %10, 32, !dbg !522
  br i1 %19, label %20, label %27, !dbg !523

20:                                               ; preds = %18, %12
  %21 = add nsw i32 %10, 1, !dbg !524
  store i32 %21, ptr @sPortChangeMoreCount, align 4, !dbg !525
  %22 = sext i32 %10 to i64, !dbg !526
  %23 = getelementptr inbounds %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %22, !dbg !526
  br label %27, !dbg !527

24:                                               ; preds = %12
  store i32 %14, ptr addrspace(271) %8, align 4, !dbg !528
  %25 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %7, i32 %9, !dbg !529
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !530
  br label %27, !dbg !531

27:                                               ; preds = %24, %20, %18
  %28 = phi ptr [ %26, %24 ], [ %23, %20 ], [ null, %18 ], !dbg !511
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !532
    #dbg_value(ptr addrspace(271) %29, !505, !DIExpression(), !506)
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !533
  br i1 %30, label %40, label %31, !dbg !535

31:                                               ; preds = %27
  store i32 %0, ptr addrspace(271) %29, align 4, !dbg !536
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !538
  store i32 1, ptr addrspace(271) %32, align 4, !dbg !539
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !540
  store i32 %1, ptr addrspace(271) %33, align 4, !dbg !541
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !542
  store i32 %2, ptr addrspace(271) %34, align 4, !dbg !543
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !544
  store i32 %3, ptr addrspace(271) %35, align 4, !dbg !545
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !546
  store i32 -1, ptr addrspace(271) %36, align 4, !dbg !547
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !548
  store i32 -1, ptr addrspace(271) %37, align 4, !dbg !549
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !550
  store i32 -1, ptr addrspace(271) %38, align 4, !dbg !551
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !552
  store i32 %4, ptr addrspace(271) %39, align 4, !dbg !553
  br label %40, !dbg !554

40:                                               ; preds = %27, %31
  ret void, !dbg !555
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ChangeRequestTechniqueObject(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !556 {
    #dbg_value(i32 %0, !558, !DIExpression(), !565)
    #dbg_value(i32 %1, !559, !DIExpression(), !565)
    #dbg_value(i32 %2, !560, !DIExpression(), !565)
    #dbg_value(i32 %3, !561, !DIExpression(), !565)
    #dbg_value(i32 %4, !562, !DIExpression(), !565)
    #dbg_value(i32 %5, !563, !DIExpression(), !565)
  %7 = add i32 %1, -256, !dbg !566
  %8 = icmp ult i32 %7, 44, !dbg !566
  %9 = select i1 %8, i32 1, i32 -1, !dbg !567
    #dbg_value(i32 %9, !564, !DIExpression(), !565)
  %10 = icmp eq i32 %5, 0, !dbg !568
  %11 = select i1 %10, i32 %9, i32 2, !dbg !570
    #dbg_value(i32 %11, !564, !DIExpression(), !565)
    #dbg_value(i32 %0, !495, !DIExpression(), !571)
    #dbg_value(i32 %1, !500, !DIExpression(), !571)
    #dbg_value(i32 %2, !501, !DIExpression(), !571)
    #dbg_value(i32 %3, !502, !DIExpression(), !571)
    #dbg_value(i32 %4, !503, !DIExpression(), !571)
    #dbg_value(i32 %11, !504, !DIExpression(), !571)
  %12 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !573
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 312, !dbg !575
    #dbg_value(ptr addrspace(271) %13, !115, !DIExpression(), !576)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 604, !dbg !577
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !578
    #dbg_value(i32 %15, !116, !DIExpression(), !576)
  %16 = load i32, ptr @sPortChangeMoreCount, align 4, !dbg !579
  %17 = icmp sgt i32 %16, 0, !dbg !580
  br i1 %17, label %24, label %18, !dbg !581

18:                                               ; preds = %6
  %19 = add nsw i32 %15, 1, !dbg !582
  %20 = srem i32 %19, 8, !dbg !583
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 608, !dbg !584
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !584
  %23 = icmp eq i32 %20, %22, !dbg !585
  br i1 %23, label %26, label %30, !dbg !586

24:                                               ; preds = %6
  %25 = icmp samesign ult i32 %16, 32, !dbg !587
  br i1 %25, label %26, label %33, !dbg !588

26:                                               ; preds = %24, %18
  %27 = add nsw i32 %16, 1, !dbg !589
  store i32 %27, ptr @sPortChangeMoreCount, align 4, !dbg !590
  %28 = sext i32 %16 to i64, !dbg !591
  %29 = getelementptr inbounds %struct.BtlChangeReq, ptr @sPortChangeMore, i64 %28, !dbg !591
  br label %33, !dbg !592

30:                                               ; preds = %18
  store i32 %20, ptr addrspace(271) %14, align 4, !dbg !593
  %31 = getelementptr inbounds %struct.BtlChangeReq, ptr addrspace(271) %13, i32 %15, !dbg !594
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !595
  br label %33, !dbg !596

33:                                               ; preds = %30, %26, %24
  %34 = phi ptr [ %32, %30 ], [ %29, %26 ], [ null, %24 ], !dbg !576
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !597
    #dbg_value(ptr addrspace(271) %35, !505, !DIExpression(), !571)
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !598
  br i1 %36, label %46, label %37, !dbg !599

37:                                               ; preds = %33
  store i32 %0, ptr addrspace(271) %35, align 4, !dbg !600
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !601
  store i32 1, ptr addrspace(271) %38, align 4, !dbg !602
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !603
  store i32 %1, ptr addrspace(271) %39, align 4, !dbg !604
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !605
  store i32 %2, ptr addrspace(271) %40, align 4, !dbg !606
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !607
  store i32 %3, ptr addrspace(271) %41, align 4, !dbg !608
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 20, !dbg !609
  store i32 %11, ptr addrspace(271) %42, align 4, !dbg !610
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 24, !dbg !611
  store i32 -1, ptr addrspace(271) %43, align 4, !dbg !612
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 28, !dbg !613
  store i32 -1, ptr addrspace(271) %44, align 4, !dbg !614
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 32, !dbg !615
  store i32 %4, ptr addrspace(271) %45, align 4, !dbg !616
  br label %46, !dbg !617

46:                                               ; preds = %33, %37
  ret void, !dbg !618
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_SetTaken() local_unnamed_addr #1 !dbg !619 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !622
    #dbg_value(ptr addrspace(271) %1, !621, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !623)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !624
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !624
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !626
  br i1 %4, label %7, label %5, !dbg !627

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !621, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !623)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 612, !dbg !628
  store i32 2, ptr addrspace(271) %6, align 4, !dbg !630
  br label %7, !dbg !631

7:                                                ; preds = %5, %0
  ret void, !dbg !632
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_SetLoaded() local_unnamed_addr #1 !dbg !633 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !636
    #dbg_value(ptr addrspace(271) %1, !635, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !637)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !638
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !638
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !640
  br i1 %4, label %8, label %5, !dbg !641

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !635, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !637)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 612, !dbg !642
  store i32 3, ptr addrspace(271) %6, align 4, !dbg !644
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 616, !dbg !645
  store i32 1, ptr addrspace(271) %7, align 4, !dbg !646
  br label %8, !dbg !647

8:                                                ; preds = %5, %0
  ret void, !dbg !648
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChange_IsLoadedFor(i32 noundef %0) local_unnamed_addr #0 !dbg !649 {
    #dbg_value(i32 %0, !651, !DIExpression(), !653)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !654
    #dbg_value(ptr addrspace(271) %2, !652, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !653)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !655
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !655
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !657
  br i1 %5, label %12, label %6, !dbg !658

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !659
  %8 = icmp eq i32 %7, %0, !dbg !661
  br i1 %8, label %9, label %12, !dbg !662

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 616, !dbg !663
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !664
  br label %12, !dbg !665

12:                                               ; preds = %6, %1, %9
  %13 = phi i32 [ %11, %9 ], [ 0, %1 ], [ 0, %6 ], !dbg !653
  ret i32 %13, !dbg !666
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChange_IsLoaded() local_unnamed_addr #0 !dbg !667 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !670
    #dbg_value(ptr addrspace(271) %1, !669, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !671)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !672
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !672
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !674
  br i1 %4, label %8, label %5, !dbg !675

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !669, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !671)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 616, !dbg !676
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !678
  br label %8, !dbg !679

8:                                                ; preds = %0, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %0 ], !dbg !671
  ret i32 %9, !dbg !680
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #0 !dbg !681 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !682
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 628, !dbg !683
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !684
  ret i32 %3, !dbg !685
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlChange_GetPlayer() local_unnamed_addr #0 !dbg !686 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !689
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !690
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !691
    #dbg_value(ptr addrspace(271) %3, !688, !DIExpression(), !692)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !693
  br i1 %4, label %7, label %5, !dbg !695

5:                                                ; preds = %0
  %6 = load i32, ptr addrspace(271) %3, align 4, !dbg !696
  br label %7, !dbg !698

7:                                                ; preds = %0, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %0 ], !dbg !692
  ret i32 %8, !dbg !699
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_SetReady(i32 noundef %0) local_unnamed_addr #1 !dbg !700 {
    #dbg_value(i32 %0, !704, !DIExpression(), !706)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !707
    #dbg_value(ptr addrspace(271) %2, !705, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !706)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !708
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !708
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !710
  br i1 %5, label %11, label %6, !dbg !711

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !712
  %8 = icmp eq i32 %7, %0, !dbg !713
  br i1 %8, label %9, label %11, !dbg !714

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 612, !dbg !715
  store i32 4, ptr addrspace(271) %10, align 4, !dbg !717
  br label %11, !dbg !718

11:                                               ; preds = %9, %6, %1
  ret void, !dbg !719
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlChange_SetDone(i32 noundef %0) local_unnamed_addr #1 !dbg !720 {
    #dbg_value(i32 %0, !722, !DIExpression(), !724)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !725
    #dbg_value(ptr addrspace(271) %2, !723, !DIExpression(DW_OP_plus_uconst, 312, DW_OP_stack_value), !724)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !726
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !726
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !728
  br i1 %5, label %11, label %6, !dbg !729

6:                                                ; preds = %1
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !730
  %8 = icmp eq i32 %7, %0, !dbg !731
  br i1 %8, label %9, label %11, !dbg !732

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 612, !dbg !733
  store i32 5, ptr addrspace(271) %10, align 4, !dbg !735
  br label %11, !dbg !736

11:                                               ; preds = %9, %6, %1
  ret void, !dbg !737
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #5

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!88, !89, !90, !91, !92, !93, !94}
!llvm.ident = !{!95}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPortChangeMoreCount", scope: !2, file: !23, line: 34, type: !38, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!4 = !{!5, !15}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 24, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/battle/btl_char_ctl.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14}
!9 = !DIEnumerator(name: "BTL_CHANGE_IDLE", value: 0)
!10 = !DIEnumerator(name: "BTL_CHANGE_STARTED", value: 1)
!11 = !DIEnumerator(name: "BTL_CHANGE_TAKEN", value: 2)
!12 = !DIEnumerator(name: "BTL_CHANGE_LOADED", value: 3)
!13 = !DIEnumerator(name: "BTL_CHANGE_READY", value: 4)
!14 = !DIEnumerator(name: "BTL_CHANGE_DONE", value: 5)
!15 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 33, baseType: !7, size: 32, elements: !16)
!16 = !{!17, !18}
!17 = !DIEnumerator(name: "BTL_CHANGE_KIND_CHARA", value: 0)
!18 = !DIEnumerator(name: "BTL_CHANGE_KIND_OBJECT", value: 1)
!19 = !{!20, !64, !66, !68, !70, !72, !78, !0, !83}
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "state", scope: !22, file: !23, line: 111, type: !40, isLocal: true, isDefinition: true)
!22 = distinct !DISubprogram(name: "BtlChange_Update", scope: !23, file: !23, line: 103, type: !24, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !26, keyInstructions: true)
!23 = !DIFile(filename: "src/battle/btl_char_ctl_b.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!24 = !DISubroutineType(types: !25)
!25 = !{null}
!26 = !{!27}
!27 = !DILocalVariable(name: "q", scope: !22, file: !23, line: 104, type: !28)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlChangeQueue", file: !6, line: 63, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlChangeQueue", file: !6, line: 53, size: 2560, elements: !31)
!31 = !{!32, !55, !57, !58, !59, !60, !61, !62, !63}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "req", scope: !30, file: !6, line: 54, baseType: !33, size: 2304)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 2304, elements: !53)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlChangeReq", file: !6, line: 51, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlChangeReq", file: !6, line: 38, size: 288, elements: !36)
!36 = !{!37, !41, !42, !47, !48, !49, !50, !51, !52}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !35, file: !6, line: 39, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !39, line: 17, baseType: !40)
!39 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!40 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !35, file: !6, line: 40, baseType: !38, size: 32, offset: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, scope: !35, file: !6, line: 41, baseType: !43, size: 32, offset: 64)
!43 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !35, file: !6, line: 41, size: 32, elements: !44)
!44 = !{!45, !46}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !43, file: !6, line: 42, baseType: !38, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !43, file: !6, line: 43, baseType: !38, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !35, file: !6, line: 45, baseType: !38, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !35, file: !6, line: 46, baseType: !38, size: 32, offset: 128)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "animChara", scope: !35, file: !6, line: 47, baseType: !38, size: 32, offset: 160)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !35, file: !6, line: 48, baseType: !38, size: 32, offset: 192)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "voiceChara", scope: !35, file: !6, line: 49, baseType: !38, size: 32, offset: 224)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !35, file: !6, line: 50, baseType: !38, size: 32, offset: 256)
!53 = !{!54}
!54 = !DISubrange(count: 8)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !30, file: !6, line: 55, baseType: !56, size: 32, offset: 2304)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "write", scope: !30, file: !6, line: 56, baseType: !38, size: 32, offset: 2336)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "read", scope: !30, file: !6, line: 57, baseType: !38, size: 32, offset: 2368)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !30, file: !6, line: 58, baseType: !38, size: 32, offset: 2400)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !30, file: !6, line: 59, baseType: !38, size: 32, offset: 2432)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !30, file: !6, line: 60, baseType: !38, size: 32, offset: 2464)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !30, file: !6, line: 61, baseType: !38, size: 32, offset: 2496)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "timeStop", scope: !30, file: !6, line: 62, baseType: !38, size: 32, offset: 2528)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "player", scope: !22, file: !23, line: 111, type: !40, isLocal: true, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "kind", scope: !22, file: !23, line: 111, type: !40, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "id", scope: !22, file: !23, line: 111, type: !40, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(name: "n", scope: !22, file: !23, line: 120, type: !38, isLocal: true, isDefinition: true)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !23, line: 122, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 344, elements: !76)
!75 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!76 = !{!77}
!77 = !DISubrange(count: 43)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(name: "sPortChangeMore", scope: !2, file: !23, line: 33, type: !80, isLocal: true, isDefinition: true)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 9216, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 32)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(name: "sPortChangeReq", scope: !2, file: !23, line: 165, type: !85, isLocal: true, isDefinition: true)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 384, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 12)
!88 = !{i32 7, !"Dwarf Version", i32 4}
!89 = !{i32 2, !"Debug Info Version", i32 3}
!90 = !{i32 1, !"wchar_size", i32 2}
!91 = !{i32 8, !"PIC Level", i32 2}
!92 = !{i32 7, !"uwtable", i32 2}
!93 = !{i32 1, !"MaxTLSAlign", i32 65536}
!94 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!95 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!96 = distinct !DISubprogram(name: "Port_ChangeOwner", scope: !23, file: !23, line: 56, type: !97, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !99, keyInstructions: true)
!97 = !DISubroutineType(types: !98)
!98 = !{!38}
!99 = !{!100}
!100 = !DILocalVariable(name: "q", scope: !96, file: !23, line: 57, type: !28)
!101 = !DILocation(line: 57, column: 42, scope: !96)
!102 = !DILocation(line: 0, scope: !96)
!103 = !DILocation(line: 59, column: 15, scope: !96)
!104 = !DILocation(line: 59, column: 19, scope: !96, atomGroup: 3, atomRank: 2)
!105 = !DILocation(line: 59, column: 12, scope: !96, atomGroup: 3, atomRank: 1)
!106 = !DILocation(line: 59, column: 34, scope: !96)
!107 = !DILocation(line: 59, column: 12, scope: !96)
!108 = !DILocation(line: 59, column: 12, scope: !96, atomGroup: 4, atomRank: 2)
!109 = !DILocation(line: 59, column: 5, scope: !96, atomGroup: 4, atomRank: 1)
!110 = distinct !DISubprogram(name: "BtlChange_Alloc", scope: !23, file: !23, line: 64, type: !111, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !114, keyInstructions: true)
!111 = !DISubroutineType(types: !112)
!112 = !{!113}
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "q", scope: !110, file: !23, line: 65, type: !28)
!116 = !DILocalVariable(name: "w", scope: !110, file: !23, line: 66, type: !38)
!117 = !DILocation(line: 65, column: 42, scope: !110)
!118 = !DILocation(line: 65, column: 53, scope: !110, atomGroup: 1, atomRank: 2)
!119 = !DILocation(line: 0, scope: !110)
!120 = !DILocation(line: 66, column: 16, scope: !110)
!121 = !DILocation(line: 66, column: 16, scope: !110, atomGroup: 2, atomRank: 2)
!122 = !DILocation(line: 69, column: 9, scope: !123)
!123 = distinct !DILexicalBlock(scope: !110, file: !23, line: 69, column: 9)
!124 = !DILocation(line: 69, column: 30, scope: !123, atomGroup: 3, atomRank: 2)
!125 = !DILocation(line: 69, column: 34, scope: !123, atomGroup: 3, atomRank: 1)
!126 = !DILocation(line: 69, column: 40, scope: !123)
!127 = !DILocation(line: 69, column: 45, scope: !123)
!128 = !DILocation(line: 69, column: 55, scope: !123)
!129 = !DILocation(line: 69, column: 49, scope: !123, atomGroup: 4, atomRank: 2)
!130 = !DILocation(line: 69, column: 34, scope: !123, atomGroup: 4, atomRank: 1)
!131 = !DILocation(line: 70, column: 37, scope: !132, atomGroup: 6, atomRank: 2)
!132 = distinct !DILexicalBlock(scope: !123, file: !23, line: 69, column: 61)
!133 = !DILocation(line: 70, column: 16, scope: !132, atomGroup: 6, atomRank: 1)
!134 = !DILocation(line: 70, column: 81, scope: !132, atomGroup: 7, atomRank: 2)
!135 = !DILocation(line: 70, column: 81, scope: !132, atomGroup: 7, atomRank: 1)
!136 = !DILocation(line: 70, column: 45, scope: !132)
!137 = !DILocation(line: 70, column: 16, scope: !132)
!138 = !DILocation(line: 76, column: 14, scope: !110, atomGroup: 10, atomRank: 1)
!139 = !DILocation(line: 77, column: 13, scope: !110, atomGroup: 11, atomRank: 3)
!140 = !DILocation(line: 77, column: 12, scope: !110, atomGroup: 11, atomRank: 2)
!141 = !DILocation(line: 77, column: 5, scope: !110, atomGroup: 11, atomRank: 1)
!142 = !DILocation(line: 78, column: 1, scope: !110, atomGroup: 12, atomRank: 1)
!143 = distinct !DISubprogram(name: "BtlChange_Pop", scope: !23, file: !23, line: 81, type: !111, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !144, keyInstructions: true)
!144 = !{!145, !146}
!145 = !DILocalVariable(name: "q", scope: !143, file: !23, line: 82, type: !28)
!146 = !DILocalVariable(name: "r", scope: !143, file: !23, line: 83, type: !38)
!147 = !DILocation(line: 82, column: 42, scope: !143)
!148 = !DILocation(line: 0, scope: !143)
!149 = !DILocation(line: 83, column: 16, scope: !143)
!150 = !DILocation(line: 83, column: 16, scope: !143, atomGroup: 2, atomRank: 2)
!151 = !DILocation(line: 85, column: 12, scope: !152)
!152 = distinct !DILexicalBlock(scope: !143, file: !23, line: 85, column: 9)
!153 = !DILocation(line: 85, column: 18, scope: !152, atomGroup: 3, atomRank: 2)
!154 = !DILocation(line: 85, column: 18, scope: !152, atomGroup: 3, atomRank: 1)
!155 = !DILocation(line: 82, column: 53, scope: !143, atomGroup: 1, atomRank: 2)
!156 = !DILocation(line: 88, column: 18, scope: !143)
!157 = !DILocation(line: 88, column: 23, scope: !143, atomGroup: 5, atomRank: 2)
!158 = !DILocation(line: 88, column: 13, scope: !143, atomGroup: 5, atomRank: 1)
!159 = !DILocation(line: 89, column: 13, scope: !143, atomGroup: 6, atomRank: 3)
!160 = !DILocation(line: 89, column: 12, scope: !143, atomGroup: 6, atomRank: 2)
!161 = !DILocation(line: 89, column: 5, scope: !143, atomGroup: 6, atomRank: 1)
!162 = !DILocation(line: 90, column: 1, scope: !143, atomGroup: 7, atomRank: 1)
!163 = distinct !DISubprogram(name: "BtlChange_Reset", scope: !23, file: !23, line: 93, type: !24, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!164 = !DILocation(line: 94, column: 13, scope: !163)
!165 = !DILocation(line: 94, column: 24, scope: !163)
!166 = !DILocation(line: 94, column: 12, scope: !163)
!167 = !DILocation(line: 94, column: 5, scope: !163)
!168 = !DILocation(line: 96, column: 26, scope: !163, atomGroup: 1, atomRank: 1)
!169 = !DILocation(line: 97, column: 51, scope: !170)
!170 = distinct !DILexicalBlock(scope: !163, file: !23, line: 97, column: 5)
!171 = !DILocation(line: 98, column: 45, scope: !172)
!172 = distinct !DILexicalBlock(scope: !163, file: !23, line: 98, column: 5)
!173 = !DILocation(line: 100, column: 1, scope: !163, atomGroup: 2, atomRank: 1)
!174 = !DISubprogram(name: "memset", scope: !23, file: !23, line: 23, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{!177, !177, !38, !178}
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !39, line: 18, baseType: !7)
!179 = !DISubprogram(name: "Port_StoryNappaOutfitReset", scope: !23, file: !23, line: 97, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!180 = !DISubprogram(name: "Port_BodyChangeReset", scope: !23, file: !23, line: 98, type: !24, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DILocation(line: 104, column: 42, scope: !22)
!182 = !DILocation(line: 0, scope: !22)
!183 = !DILocation(line: 106, column: 72, scope: !184)
!184 = distinct !DILexicalBlock(scope: !22, file: !23, line: 106, column: 5)
!185 = !DILocation(line: 106, column: 69, scope: !184, atomGroup: 2, atomRank: 2)
!186 = !DILocation(line: 106, column: 69, scope: !184, atomGroup: 2, atomRank: 1)
!187 = !DILocation(line: 106, column: 84, scope: !184)
!188 = !DILocation(line: 106, column: 69, scope: !184)
!189 = !DILocation(line: 106, column: 97, scope: !184)
!190 = !DILocation(line: 106, column: 48, scope: !184)
!191 = !DILocation(line: 112, column: 12, scope: !192)
!192 = distinct !DILexicalBlock(scope: !193, file: !23, line: 112, column: 9)
!193 = distinct !DILexicalBlock(scope: !22, file: !23, line: 110, column: 5)
!194 = !DILocation(line: 112, column: 9, scope: !192, atomGroup: 3, atomRank: 2)
!195 = !DILocation(line: 112, column: 9, scope: !192, atomGroup: 3, atomRank: 1)
!196 = !DILocation(line: 112, column: 23, scope: !197)
!197 = distinct !DILexicalBlock(scope: !198, file: !23, line: 112, column: 20)
!198 = distinct !DILexicalBlock(scope: !192, file: !23, line: 112, column: 16)
!199 = !DILocation(line: 112, column: 30, scope: !197)
!200 = !DILocation(line: 112, column: 28, scope: !197, atomGroup: 4, atomRank: 2)
!201 = !DILocation(line: 113, column: 37, scope: !202, atomGroup: 9, atomRank: 2)
!202 = distinct !DILexicalBlock(scope: !197, file: !23, line: 112, column: 96)
!203 = !DILocation(line: 112, column: 35, scope: !197, atomGroup: 4, atomRank: 1)
!204 = !DILocation(line: 112, column: 69, scope: !197)
!205 = !DILocation(line: 112, column: 75, scope: !197)
!206 = !DILocation(line: 112, column: 73, scope: !197, atomGroup: 6, atomRank: 2)
!207 = !DILocation(line: 112, column: 79, scope: !197, atomGroup: 6, atomRank: 1)
!208 = !DILocation(line: 112, column: 89, scope: !197)
!209 = !DILocation(line: 112, column: 93, scope: !197)
!210 = !DILocation(line: 112, column: 91, scope: !197, atomGroup: 7, atomRank: 2)
!211 = !DILocation(line: 112, column: 79, scope: !197, atomGroup: 7, atomRank: 1)
!212 = !DILocation(line: 113, column: 12, scope: !202, atomGroup: 8, atomRank: 1)
!213 = !DILocation(line: 113, column: 28, scope: !202, atomGroup: 9, atomRank: 1)
!214 = !DILocation(line: 113, column: 57, scope: !202)
!215 = !DILocation(line: 113, column: 57, scope: !202, atomGroup: 10, atomRank: 2)
!216 = !DILocation(line: 113, column: 48, scope: !202, atomGroup: 10, atomRank: 1)
!217 = !DILocation(line: 113, column: 73, scope: !202)
!218 = !DILocation(line: 113, column: 73, scope: !202, atomGroup: 11, atomRank: 2)
!219 = !DILocation(line: 113, column: 64, scope: !202, atomGroup: 11, atomRank: 1)
!220 = !DILocation(line: 113, column: 76, scope: !202)
!221 = !DILocation(line: 131, column: 12, scope: !222)
!222 = distinct !DILexicalBlock(scope: !223, file: !23, line: 131, column: 9)
!223 = distinct !DILexicalBlock(scope: !22, file: !23, line: 130, column: 5)
!224 = !DILocation(line: 114, column: 6, scope: !202)
!225 = !DILocation(line: 121, column: 13, scope: !226)
!226 = distinct !DILexicalBlock(scope: !227, file: !23, line: 121, column: 13)
!227 = distinct !DILexicalBlock(scope: !22, file: !23, line: 117, column: 5)
!228 = !DILocation(line: 121, column: 13, scope: !226, atomGroup: 13, atomRank: 2)
!229 = !DILocation(line: 121, column: 13, scope: !226, atomGroup: 13, atomRank: 1)
!230 = !DILocation(line: 121, column: 17, scope: !226)
!231 = !DILocation(line: 121, column: 23, scope: !226, atomGroup: 14, atomRank: 2)
!232 = !DILocation(line: 121, column: 28, scope: !226, atomGroup: 14, atomRank: 1)
!233 = !DILocation(line: 114, column: 18, scope: !192, atomGroup: 12, atomRank: 1)
!234 = !DILocation(line: 121, column: 13, scope: !226, atomGroup: 54, atomRank: 2)
!235 = !DILocation(line: 121, column: 13, scope: !226, atomGroup: 54, atomRank: 1)
!236 = !DILocation(line: 121, column: 28, scope: !226, atomGroup: 55, atomRank: 1)
!237 = !DILocation(line: 121, column: 38, scope: !226, atomGroup: 15, atomRank: 2)
!238 = !DILocation(line: 121, column: 28, scope: !226, atomGroup: 15, atomRank: 1)
!239 = !DILocation(line: 122, column: 72, scope: !240)
!240 = distinct !DILexicalBlock(scope: !226, file: !23, line: 121, column: 44)
!241 = !DILocation(line: 122, column: 87, scope: !240)
!242 = !DILocation(line: 122, column: 103, scope: !240)
!243 = !DILocation(line: 122, column: 117, scope: !240)
!244 = !DILocation(line: 122, column: 13, scope: !240)
!245 = !DILocation(line: 123, column: 9, scope: !240)
!246 = !DILocation(line: 131, column: 9, scope: !222, atomGroup: 16, atomRank: 2)
!247 = !DILocation(line: 131, column: 15, scope: !222, atomGroup: 16, atomRank: 1)
!248 = !DILocation(line: 131, column: 20, scope: !222)
!249 = !DILocation(line: 131, column: 25, scope: !222, atomGroup: 17, atomRank: 2)
!250 = !DILocation(line: 131, column: 44, scope: !222, atomGroup: 17, atomRank: 1)
!251 = !DILocation(line: 131, column: 73, scope: !222)
!252 = !DILocation(line: 131, column: 47, scope: !222)
!253 = !DILocation(line: 131, column: 47, scope: !222, atomGroup: 18, atomRank: 2)
!254 = !DILocation(line: 131, column: 80, scope: !222, atomGroup: 18, atomRank: 1)
!255 = !DILocation(line: 131, column: 107, scope: !222)
!256 = !DILocation(line: 131, column: 112, scope: !222)
!257 = !DILocation(line: 131, column: 82, scope: !222)
!258 = !DILocation(line: 131, column: 82, scope: !222, atomGroup: 19, atomRank: 2)
!259 = !DILocation(line: 131, column: 44, scope: !222, atomGroup: 19, atomRank: 1)
!260 = !DILocation(line: 131, column: 129, scope: !222, atomGroup: 20, atomRank: 1)
!261 = !DILocation(line: 131, column: 121, scope: !222)
!262 = !DILocation(line: 134, column: 12, scope: !263)
!263 = distinct !DILexicalBlock(scope: !264, file: !23, line: 134, column: 9)
!264 = distinct !DILexicalBlock(scope: !22, file: !23, line: 133, column: 5)
!265 = !DILocation(line: 134, column: 9, scope: !263, atomGroup: 21, atomRank: 2)
!266 = !DILocation(line: 134, column: 15, scope: !263, atomGroup: 21, atomRank: 1)
!267 = !DILocation(line: 134, column: 25, scope: !263)
!268 = !DILocation(line: 134, column: 29, scope: !263, atomGroup: 22, atomRank: 2)
!269 = !DILocation(line: 134, column: 52, scope: !263, atomGroup: 22, atomRank: 1)
!270 = !DILocation(line: 134, column: 57, scope: !263)
!271 = !DILocation(line: 134, column: 62, scope: !263, atomGroup: 23, atomRank: 2)
!272 = !DILocation(line: 134, column: 52, scope: !263, atomGroup: 23, atomRank: 1)
!273 = !DILocation(line: 135, column: 44, scope: !263)
!274 = !DILocation(line: 135, column: 59, scope: !263)
!275 = !DILocation(line: 135, column: 73, scope: !263)
!276 = !DILocation(line: 135, column: 89, scope: !263)
!277 = !DILocation(line: 135, column: 8, scope: !263)
!278 = !DILocation(line: 138, column: 12, scope: !279)
!279 = distinct !DILexicalBlock(scope: !280, file: !23, line: 138, column: 9)
!280 = distinct !DILexicalBlock(scope: !22, file: !23, line: 137, column: 5)
!281 = !DILocation(line: 138, column: 9, scope: !279, atomGroup: 24, atomRank: 2)
!282 = !DILocation(line: 138, column: 15, scope: !279, atomGroup: 24, atomRank: 1)
!283 = !DILocation(line: 138, column: 25, scope: !279)
!284 = !DILocation(line: 138, column: 29, scope: !279, atomGroup: 25, atomRank: 2)
!285 = !DILocation(line: 138, column: 52, scope: !279, atomGroup: 25, atomRank: 1)
!286 = !DILocation(line: 138, column: 57, scope: !279)
!287 = !DILocation(line: 138, column: 62, scope: !279, atomGroup: 26, atomRank: 2)
!288 = !DILocation(line: 138, column: 81, scope: !279, atomGroup: 26, atomRank: 1)
!289 = !DILocation(line: 139, column: 43, scope: !279)
!290 = !DILocation(line: 139, column: 58, scope: !279)
!291 = !DILocation(line: 139, column: 72, scope: !279)
!292 = !DILocation(line: 139, column: 88, scope: !279)
!293 = !DILocation(line: 139, column: 9, scope: !279)
!294 = !DILocation(line: 139, column: 9, scope: !279, atomGroup: 27, atomRank: 2)
!295 = !DILocation(line: 138, column: 81, scope: !279, atomGroup: 27, atomRank: 1)
!296 = !DILocation(line: 140, column: 16, scope: !279, atomGroup: 28, atomRank: 1)
!297 = !DILocation(line: 140, column: 8, scope: !279)
!298 = !DILocation(line: 37, column: 42, scope: !299, inlinedAt: !303)
!299 = distinct !DISubprogram(name: "Port_ChangeRefill", scope: !23, file: !23, line: 36, type: !24, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !300, keyInstructions: true)
!300 = !{!301, !302}
!301 = !DILocalVariable(name: "q", scope: !299, file: !23, line: 37, type: !28)
!302 = !DILocalVariable(name: "i", scope: !299, file: !23, line: 38, type: !38)
!303 = distinct !DILocation(line: 141, column: 5, scope: !22)
!304 = !DILocation(line: 37, column: 53, scope: !299, inlinedAt: !303, atomGroup: 1, atomRank: 2)
!305 = !DILocation(line: 0, scope: !299, inlinedAt: !303)
!306 = !DILocation(line: 40, column: 44, scope: !299, inlinedAt: !303)
!307 = !DILocation(line: 40, column: 33, scope: !299, inlinedAt: !303, atomGroup: 45, atomRank: 2)
!308 = !DILocation(line: 40, column: 37, scope: !299, inlinedAt: !303, atomGroup: 45, atomRank: 1)
!309 = !DILocation(line: 40, column: 50, scope: !299, inlinedAt: !303)
!310 = !DILocation(line: 40, column: 55, scope: !299, inlinedAt: !303)
!311 = !DILocation(line: 40, column: 65, scope: !299, inlinedAt: !303)
!312 = !DILocation(line: 40, column: 59, scope: !299, inlinedAt: !303)
!313 = !DILocation(line: 40, column: 5, scope: !299, inlinedAt: !303, atomGroup: 53, atomRank: 1)
!314 = !DILocation(line: 44, column: 9, scope: !315, inlinedAt: !303, atomGroup: 44, atomRank: 1)
!315 = distinct !DILexicalBlock(scope: !299, file: !23, line: 40, column: 71)
!316 = !DILocation(line: 44, column: 9, scope: !315, inlinedAt: !303)
!317 = !DILocation(line: 44, column: 9, scope: !315, inlinedAt: !303, atomGroup: 9, atomRank: 1)
!318 = !DILocation(line: 45, column: 13, scope: !319, inlinedAt: !303)
!319 = distinct !DILexicalBlock(scope: !320, file: !23, line: 44, column: 52)
!320 = distinct !DILexicalBlock(scope: !315, file: !23, line: 44, column: 9)
!321 = !DILocation(line: 45, column: 34, scope: !319, inlinedAt: !303)
!322 = !DILocation(line: 45, column: 34, scope: !319, inlinedAt: !303, atomGroup: 59, atomRank: 1)
!323 = !DILocation(line: 40, column: 37, scope: !299, inlinedAt: !303, atomGroup: 2, atomRank: 1)
!324 = !DILocation(line: 40, column: 5, scope: !299, inlinedAt: !303, atomGroup: 3, atomRank: 1)
!325 = !DILocation(line: 41, column: 9, scope: !315, inlinedAt: !303)
!326 = !DILocation(line: 41, column: 28, scope: !315, inlinedAt: !303, atomGroup: 4, atomRank: 1)
!327 = !DILocation(line: 42, column: 24, scope: !315, inlinedAt: !303)
!328 = !DILocation(line: 42, column: 30, scope: !315, inlinedAt: !303)
!329 = !DILocation(line: 42, column: 35, scope: !315, inlinedAt: !303, atomGroup: 5, atomRank: 2)
!330 = !DILocation(line: 42, column: 18, scope: !315, inlinedAt: !303, atomGroup: 5, atomRank: 1)
!331 = !DILocation(line: 43, column: 29, scope: !315, inlinedAt: !303, atomGroup: 6, atomRank: 2)
!332 = !DILocation(line: 44, column: 23, scope: !320, inlinedAt: !303, atomGroup: 43, atomRank: 1)
!333 = !DILocation(line: 45, column: 52, scope: !319, inlinedAt: !303)
!334 = !DILocation(line: 45, column: 34, scope: !319, inlinedAt: !303, atomGroup: 10, atomRank: 1)
!335 = !DILocation(line: 45, column: 34, scope: !319, inlinedAt: !303, atomGroup: 62, atomRank: 1)
!336 = !DILocation(line: 44, column: 9, scope: !315, inlinedAt: !303, atomGroup: 64, atomRank: 1)
!337 = distinct !{!337, !316, !338}
!338 = !DILocation(line: 46, column: 9, scope: !315, inlinedAt: !303)
!339 = !DILocation(line: 43, column: 29, scope: !315, inlinedAt: !303, atomGroup: 6, atomRank: 1)
!340 = !DILocation(line: 143, column: 12, scope: !341)
!341 = distinct !DILexicalBlock(scope: !22, file: !23, line: 143, column: 9)
!342 = !DILocation(line: 143, column: 18, scope: !341, atomGroup: 29, atomRank: 2)
!343 = !DILocation(line: 143, column: 18, scope: !341, atomGroup: 29, atomRank: 1)
!344 = !DILocation(line: 144, column: 18, scope: !345, atomGroup: 30, atomRank: 1)
!345 = distinct !DILexicalBlock(scope: !341, file: !23, line: 143, column: 38)
!346 = !DILocation(line: 145, column: 12, scope: !345)
!347 = !DILocation(line: 145, column: 19, scope: !345, atomGroup: 31, atomRank: 1)
!348 = !DILocation(line: 146, column: 16, scope: !345, atomGroup: 32, atomRank: 1)
!349 = !DILocation(line: 148, column: 16, scope: !350, atomGroup: 51, atomRank: 1)
!350 = distinct !DILexicalBlock(scope: !22, file: !23, line: 148, column: 9)
!351 = !DILocation(line: 148, column: 12, scope: !350)
!352 = !DILocation(line: 148, column: 16, scope: !350, atomGroup: 33, atomRank: 2)
!353 = !DILocation(line: 148, column: 16, scope: !350, atomGroup: 33, atomRank: 1)
!354 = !DILocation(line: 82, column: 42, scope: !143, inlinedAt: !355)
!355 = distinct !DILocation(line: 149, column: 18, scope: !356)
!356 = distinct !DILexicalBlock(scope: !350, file: !23, line: 148, column: 22)
!357 = !DILocation(line: 0, scope: !143, inlinedAt: !355)
!358 = !DILocation(line: 83, column: 16, scope: !143, inlinedAt: !355)
!359 = !DILocation(line: 83, column: 16, scope: !143, inlinedAt: !355, atomGroup: 2, atomRank: 2)
!360 = !DILocation(line: 85, column: 12, scope: !152, inlinedAt: !355)
!361 = !DILocation(line: 85, column: 18, scope: !152, inlinedAt: !355, atomGroup: 3, atomRank: 2)
!362 = !DILocation(line: 85, column: 18, scope: !152, inlinedAt: !355, atomGroup: 3, atomRank: 1)
!363 = !DILocation(line: 82, column: 53, scope: !143, inlinedAt: !355, atomGroup: 1, atomRank: 2)
!364 = !DILocation(line: 88, column: 18, scope: !143, inlinedAt: !355)
!365 = !DILocation(line: 88, column: 23, scope: !143, inlinedAt: !355, atomGroup: 5, atomRank: 2)
!366 = !DILocation(line: 88, column: 13, scope: !143, inlinedAt: !355, atomGroup: 5, atomRank: 1)
!367 = !DILocation(line: 89, column: 13, scope: !143, inlinedAt: !355, atomGroup: 6, atomRank: 3)
!368 = !DILocation(line: 89, column: 12, scope: !143, inlinedAt: !355, atomGroup: 6, atomRank: 2)
!369 = !DILocation(line: 89, column: 5, scope: !143, inlinedAt: !355, atomGroup: 6, atomRank: 1)
!370 = !DILocation(line: 149, column: 18, scope: !356, atomGroup: 34, atomRank: 2)
!371 = !DILocation(line: 149, column: 16, scope: !356, atomGroup: 34, atomRank: 1)
!372 = !DILocation(line: 150, column: 20, scope: !373, atomGroup: 35, atomRank: 2)
!373 = distinct !DILexicalBlock(scope: !356, file: !23, line: 150, column: 13)
!374 = !DILocation(line: 150, column: 20, scope: !373, atomGroup: 35, atomRank: 1)
!375 = !DILocation(line: 153, column: 22, scope: !376, atomGroup: 37, atomRank: 1)
!376 = distinct !DILexicalBlock(scope: !373, file: !23, line: 152, column: 16)
!377 = !DILocation(line: 154, column: 16, scope: !376)
!378 = !DILocation(line: 154, column: 23, scope: !376, atomGroup: 38, atomRank: 1)
!379 = !DILocation(line: 0, scope: !350)
!380 = !DILocation(line: 160, column: 1, scope: !22, atomGroup: 41, atomRank: 1)
!381 = !DISubprogram(name: "Port_BodyChangeQueue", scope: !23, file: !23, line: 106, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{null, !40, !40}
!384 = !DISubprogram(name: "Port_FusionChangeLog", scope: !23, file: !23, line: 110, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubroutineType(types: !386)
!386 = !{null, !40, !40, !40, !40}
!387 = !DISubprogram(name: "Port_Dbg3", scope: !23, file: !23, line: 119, type: !388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!388 = !DISubroutineType(types: !389)
!389 = !{null, !390, !40, !40, !40, !40}
!390 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !391, size: 64)
!391 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !75)
!392 = !DISubprogram(name: "Port_StoryRetired", scope: !23, file: !23, line: 130, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubroutineType(types: !394)
!394 = !{!38, !38}
!395 = !DISubprogram(name: "Port_StorySceneParked", scope: !23, file: !23, line: 130, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubprogram(name: "Port_StoryAdoptWardrobeLoad", scope: !23, file: !23, line: 133, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DISubroutineType(types: !398)
!398 = !{!40, !40, !40, !40, !40}
!399 = !DISubprogram(name: "Port_StoryNappaOutfitOwns", scope: !23, file: !23, line: 137, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = distinct !DISubprogram(name: "Port_ChangeWaited", scope: !23, file: !23, line: 166, type: !401, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !403, keyInstructions: true)
!401 = !DISubroutineType(types: !402)
!402 = !{!40, !38}
!403 = !{!404}
!404 = !DILocalVariable(name: "player", arg: 1, scope: !400, file: !23, line: 166, type: !38)
!405 = !DILocation(line: 0, scope: !400)
!406 = !DILocation(line: 166, column: 84, scope: !400, atomGroup: 2, atomRank: 1)
!407 = !DILocation(line: 166, column: 97, scope: !400)
!408 = !DILocation(line: 166, column: 119, scope: !400, atomGroup: 4, atomRank: 2)
!409 = !DILocation(line: 166, column: 75, scope: !400, atomGroup: 4, atomRank: 1)
!410 = !DILocation(line: 166, column: 123, scope: !400)
!411 = !DILocation(line: 166, column: 152, scope: !400)
!412 = !DILocation(line: 166, column: 151, scope: !400)
!413 = !DILocation(line: 166, column: 75, scope: !400)
!414 = !DILocation(line: 166, column: 75, scope: !400, atomGroup: 1, atomRank: 2)
!415 = !DILocation(line: 166, column: 68, scope: !400, atomGroup: 1, atomRank: 1)
!416 = !DISubprogram(name: "BtlChar_FrameMod", scope: !23, file: !23, line: 166, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = distinct !DISubprogram(name: "BtlChange_RequestChara", scope: !23, file: !23, line: 170, type: !418, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !420, keyInstructions: true)
!418 = !DISubroutineType(types: !419)
!419 = !{null, !38, !38, !38, !38, !38, !38, !38}
!420 = !{!421, !422, !423, !424, !425, !426, !427, !428}
!421 = !DILocalVariable(name: "player", arg: 1, scope: !417, file: !23, line: 170, type: !38)
!422 = !DILocalVariable(name: "chara", arg: 2, scope: !417, file: !23, line: 170, type: !38)
!423 = !DILocalVariable(name: "costume", arg: 3, scope: !417, file: !23, line: 170, type: !38)
!424 = !DILocalVariable(name: "variant", arg: 4, scope: !417, file: !23, line: 170, type: !38)
!425 = !DILocalVariable(name: "animChara", arg: 5, scope: !417, file: !23, line: 170, type: !38)
!426 = !DILocalVariable(name: "unk18", arg: 6, scope: !417, file: !23, line: 170, type: !38)
!427 = !DILocalVariable(name: "voiceChara", arg: 7, scope: !417, file: !23, line: 170, type: !38)
!428 = !DILocalVariable(name: "req", scope: !417, file: !23, line: 171, type: !56)
!429 = !DILocation(line: 0, scope: !417)
!430 = !DILocation(line: 65, column: 42, scope: !110, inlinedAt: !431)
!431 = distinct !DILocation(line: 171, column: 41, scope: !417)
!432 = !DILocation(line: 65, column: 53, scope: !110, inlinedAt: !431, atomGroup: 1, atomRank: 2)
!433 = !DILocation(line: 0, scope: !110, inlinedAt: !431)
!434 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !431)
!435 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !431, atomGroup: 2, atomRank: 2)
!436 = !DILocation(line: 69, column: 9, scope: !123, inlinedAt: !431)
!437 = !DILocation(line: 69, column: 30, scope: !123, inlinedAt: !431, atomGroup: 3, atomRank: 2)
!438 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !431, atomGroup: 3, atomRank: 1)
!439 = !DILocation(line: 69, column: 40, scope: !123, inlinedAt: !431)
!440 = !DILocation(line: 69, column: 45, scope: !123, inlinedAt: !431)
!441 = !DILocation(line: 69, column: 55, scope: !123, inlinedAt: !431)
!442 = !DILocation(line: 69, column: 49, scope: !123, inlinedAt: !431, atomGroup: 4, atomRank: 2)
!443 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !431, atomGroup: 4, atomRank: 1)
!444 = !DILocation(line: 70, column: 37, scope: !132, inlinedAt: !431, atomGroup: 6, atomRank: 2)
!445 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !431, atomGroup: 6, atomRank: 1)
!446 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !431, atomGroup: 7, atomRank: 2)
!447 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !431, atomGroup: 7, atomRank: 1)
!448 = !DILocation(line: 70, column: 45, scope: !132, inlinedAt: !431)
!449 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !431)
!450 = !DILocation(line: 76, column: 14, scope: !110, inlinedAt: !431, atomGroup: 10, atomRank: 1)
!451 = !DILocation(line: 77, column: 13, scope: !110, inlinedAt: !431, atomGroup: 11, atomRank: 3)
!452 = !DILocation(line: 77, column: 12, scope: !110, inlinedAt: !431, atomGroup: 11, atomRank: 2)
!453 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !431, atomGroup: 11, atomRank: 1)
!454 = !DILocation(line: 171, column: 41, scope: !417, atomGroup: 1, atomRank: 2)
!455 = !DILocation(line: 173, column: 21, scope: !456, atomGroup: 2, atomRank: 1)
!456 = distinct !DILexicalBlock(scope: !417, file: !23, line: 173, column: 9)
!457 = !DILocation(line: 173, column: 98, scope: !458, atomGroup: 4, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !456, file: !23, line: 173, column: 37)
!459 = !DILocation(line: 173, column: 73, scope: !458)
!460 = !DILocation(line: 173, column: 96, scope: !458, atomGroup: 4, atomRank: 1)
!461 = !DILocation(line: 173, column: 128, scope: !458)
!462 = !DILocation(line: 176, column: 13, scope: !463, atomGroup: 5, atomRank: 2)
!463 = distinct !DILexicalBlock(scope: !417, file: !23, line: 176, column: 9)
!464 = !DILocation(line: 176, column: 13, scope: !463, atomGroup: 5, atomRank: 1)
!465 = !DILocation(line: 177, column: 21, scope: !466, atomGroup: 6, atomRank: 1)
!466 = distinct !DILexicalBlock(scope: !463, file: !23, line: 176, column: 19)
!467 = !DILocation(line: 178, column: 14, scope: !466)
!468 = !DILocation(line: 178, column: 20, scope: !466, atomGroup: 7, atomRank: 1)
!469 = !DILocation(line: 179, column: 14, scope: !466)
!470 = !DILocation(line: 179, column: 22, scope: !466, atomGroup: 8, atomRank: 1)
!471 = !DILocation(line: 180, column: 14, scope: !466)
!472 = !DILocation(line: 180, column: 22, scope: !466, atomGroup: 9, atomRank: 1)
!473 = !DILocation(line: 181, column: 14, scope: !466)
!474 = !DILocation(line: 181, column: 24, scope: !466, atomGroup: 10, atomRank: 1)
!475 = !DILocation(line: 182, column: 14, scope: !466)
!476 = !DILocation(line: 182, column: 20, scope: !466, atomGroup: 11, atomRank: 1)
!477 = !DILocation(line: 183, column: 14, scope: !466)
!478 = !DILocation(line: 183, column: 25, scope: !466, atomGroup: 12, atomRank: 1)
!479 = !DILocation(line: 184, column: 14, scope: !466)
!480 = !DILocation(line: 184, column: 19, scope: !466, atomGroup: 13, atomRank: 1)
!481 = !DILocation(line: 185, column: 14, scope: !466)
!482 = !DILocation(line: 185, column: 19, scope: !466, atomGroup: 14, atomRank: 1)
!483 = !DILocation(line: 186, column: 5, scope: !466)
!484 = !DILocation(line: 187, column: 1, scope: !417, atomGroup: 15, atomRank: 1)
!485 = distinct !DISubprogram(name: "BtlChange_RequestObject", scope: !23, file: !23, line: 206, type: !486, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !488, keyInstructions: true)
!486 = !DISubroutineType(types: !487)
!487 = !{null, !38, !38, !38, !38, !38}
!488 = !{!489, !490, !491, !492, !493}
!489 = !DILocalVariable(name: "player", arg: 1, scope: !485, file: !23, line: 206, type: !38)
!490 = !DILocalVariable(name: "id", arg: 2, scope: !485, file: !23, line: 206, type: !38)
!491 = !DILocalVariable(name: "costume", arg: 3, scope: !485, file: !23, line: 206, type: !38)
!492 = !DILocalVariable(name: "variant", arg: 4, scope: !485, file: !23, line: 206, type: !38)
!493 = !DILocalVariable(name: "slot", arg: 5, scope: !485, file: !23, line: 206, type: !38)
!494 = !DILocation(line: 0, scope: !485)
!495 = !DILocalVariable(name: "player", arg: 1, scope: !496, file: !23, line: 190, type: !38)
!496 = distinct !DISubprogram(name: "request_object", scope: !23, file: !23, line: 190, type: !497, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !499, keyInstructions: true)
!497 = !DISubroutineType(types: !498)
!498 = !{null, !38, !38, !38, !38, !38, !38}
!499 = !{!495, !500, !501, !502, !503, !504, !505}
!500 = !DILocalVariable(name: "id", arg: 2, scope: !496, file: !23, line: 190, type: !38)
!501 = !DILocalVariable(name: "costume", arg: 3, scope: !496, file: !23, line: 190, type: !38)
!502 = !DILocalVariable(name: "variant", arg: 4, scope: !496, file: !23, line: 190, type: !38)
!503 = !DILocalVariable(name: "slot", arg: 5, scope: !496, file: !23, line: 190, type: !38)
!504 = !DILocalVariable(name: "nativeObject", arg: 6, scope: !496, file: !23, line: 190, type: !38)
!505 = !DILocalVariable(name: "req", scope: !496, file: !23, line: 191, type: !56)
!506 = !DILocation(line: 0, scope: !496, inlinedAt: !507)
!507 = distinct !DILocation(line: 207, column: 5, scope: !485)
!508 = !DILocation(line: 65, column: 42, scope: !110, inlinedAt: !509)
!509 = distinct !DILocation(line: 191, column: 41, scope: !496, inlinedAt: !507)
!510 = !DILocation(line: 65, column: 53, scope: !110, inlinedAt: !509, atomGroup: 1, atomRank: 2)
!511 = !DILocation(line: 0, scope: !110, inlinedAt: !509)
!512 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !509)
!513 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !509, atomGroup: 2, atomRank: 2)
!514 = !DILocation(line: 69, column: 9, scope: !123, inlinedAt: !509)
!515 = !DILocation(line: 69, column: 30, scope: !123, inlinedAt: !509, atomGroup: 3, atomRank: 2)
!516 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !509, atomGroup: 3, atomRank: 1)
!517 = !DILocation(line: 69, column: 40, scope: !123, inlinedAt: !509)
!518 = !DILocation(line: 69, column: 45, scope: !123, inlinedAt: !509)
!519 = !DILocation(line: 69, column: 55, scope: !123, inlinedAt: !509)
!520 = !DILocation(line: 69, column: 49, scope: !123, inlinedAt: !509, atomGroup: 4, atomRank: 2)
!521 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !509, atomGroup: 4, atomRank: 1)
!522 = !DILocation(line: 70, column: 37, scope: !132, inlinedAt: !509, atomGroup: 6, atomRank: 2)
!523 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !509, atomGroup: 6, atomRank: 1)
!524 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !509, atomGroup: 7, atomRank: 2)
!525 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !509, atomGroup: 7, atomRank: 1)
!526 = !DILocation(line: 70, column: 45, scope: !132, inlinedAt: !509)
!527 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !509)
!528 = !DILocation(line: 76, column: 14, scope: !110, inlinedAt: !509, atomGroup: 10, atomRank: 1)
!529 = !DILocation(line: 77, column: 13, scope: !110, inlinedAt: !509, atomGroup: 11, atomRank: 3)
!530 = !DILocation(line: 77, column: 12, scope: !110, inlinedAt: !509, atomGroup: 11, atomRank: 2)
!531 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !509, atomGroup: 11, atomRank: 1)
!532 = !DILocation(line: 191, column: 41, scope: !496, inlinedAt: !507, atomGroup: 1, atomRank: 2)
!533 = !DILocation(line: 193, column: 13, scope: !534, inlinedAt: !507, atomGroup: 2, atomRank: 2)
!534 = distinct !DILexicalBlock(scope: !496, file: !23, line: 193, column: 9)
!535 = !DILocation(line: 193, column: 13, scope: !534, inlinedAt: !507, atomGroup: 2, atomRank: 1)
!536 = !DILocation(line: 194, column: 21, scope: !537, inlinedAt: !507, atomGroup: 3, atomRank: 1)
!537 = distinct !DILexicalBlock(scope: !534, file: !23, line: 193, column: 19)
!538 = !DILocation(line: 195, column: 14, scope: !537, inlinedAt: !507)
!539 = !DILocation(line: 195, column: 19, scope: !537, inlinedAt: !507, atomGroup: 4, atomRank: 1)
!540 = !DILocation(line: 196, column: 14, scope: !537, inlinedAt: !507)
!541 = !DILocation(line: 196, column: 17, scope: !537, inlinedAt: !507, atomGroup: 5, atomRank: 1)
!542 = !DILocation(line: 197, column: 14, scope: !537, inlinedAt: !507)
!543 = !DILocation(line: 197, column: 22, scope: !537, inlinedAt: !507, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 198, column: 14, scope: !537, inlinedAt: !507)
!545 = !DILocation(line: 198, column: 22, scope: !537, inlinedAt: !507, atomGroup: 7, atomRank: 1)
!546 = !DILocation(line: 199, column: 14, scope: !537, inlinedAt: !507)
!547 = !DILocation(line: 199, column: 24, scope: !537, inlinedAt: !507, atomGroup: 8, atomRank: 1)
!548 = !DILocation(line: 200, column: 14, scope: !537, inlinedAt: !507)
!549 = !DILocation(line: 200, column: 20, scope: !537, inlinedAt: !507, atomGroup: 9, atomRank: 1)
!550 = !DILocation(line: 201, column: 14, scope: !537, inlinedAt: !507)
!551 = !DILocation(line: 201, column: 25, scope: !537, inlinedAt: !507, atomGroup: 10, atomRank: 1)
!552 = !DILocation(line: 202, column: 14, scope: !537, inlinedAt: !507)
!553 = !DILocation(line: 202, column: 19, scope: !537, inlinedAt: !507, atomGroup: 11, atomRank: 1)
!554 = !DILocation(line: 203, column: 5, scope: !537, inlinedAt: !507)
!555 = !DILocation(line: 208, column: 1, scope: !485, atomGroup: 1, atomRank: 1)
!556 = distinct !DISubprogram(name: "Port_ChangeRequestTechniqueObject", scope: !23, file: !23, line: 213, type: !497, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !557, keyInstructions: true)
!557 = !{!558, !559, !560, !561, !562, !563, !564}
!558 = !DILocalVariable(name: "player", arg: 1, scope: !556, file: !23, line: 213, type: !38)
!559 = !DILocalVariable(name: "id", arg: 2, scope: !556, file: !23, line: 213, type: !38)
!560 = !DILocalVariable(name: "costume", arg: 3, scope: !556, file: !23, line: 213, type: !38)
!561 = !DILocalVariable(name: "variant", arg: 4, scope: !556, file: !23, line: 213, type: !38)
!562 = !DILocalVariable(name: "slot", arg: 5, scope: !556, file: !23, line: 213, type: !38)
!563 = !DILocalVariable(name: "shortChocolate", arg: 6, scope: !556, file: !23, line: 214, type: !38)
!564 = !DILocalVariable(name: "nativeObject", scope: !556, file: !23, line: 215, type: !38)
!565 = !DILocation(line: 0, scope: !556)
!566 = !DILocation(line: 215, column: 37, scope: !556, atomGroup: 2, atomRank: 1)
!567 = !DILocation(line: 215, column: 24, scope: !556, atomGroup: 1, atomRank: 2)
!568 = !DILocation(line: 216, column: 9, scope: !569, atomGroup: 3, atomRank: 2)
!569 = distinct !DILexicalBlock(scope: !556, file: !23, line: 216, column: 9)
!570 = !DILocation(line: 216, column: 9, scope: !569, atomGroup: 3, atomRank: 1)
!571 = !DILocation(line: 0, scope: !496, inlinedAt: !572)
!572 = distinct !DILocation(line: 219, column: 5, scope: !556)
!573 = !DILocation(line: 65, column: 42, scope: !110, inlinedAt: !574)
!574 = distinct !DILocation(line: 191, column: 41, scope: !496, inlinedAt: !572)
!575 = !DILocation(line: 65, column: 53, scope: !110, inlinedAt: !574, atomGroup: 1, atomRank: 2)
!576 = !DILocation(line: 0, scope: !110, inlinedAt: !574)
!577 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !574)
!578 = !DILocation(line: 66, column: 16, scope: !110, inlinedAt: !574, atomGroup: 2, atomRank: 2)
!579 = !DILocation(line: 69, column: 9, scope: !123, inlinedAt: !574)
!580 = !DILocation(line: 69, column: 30, scope: !123, inlinedAt: !574, atomGroup: 3, atomRank: 2)
!581 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !574, atomGroup: 3, atomRank: 1)
!582 = !DILocation(line: 69, column: 40, scope: !123, inlinedAt: !574)
!583 = !DILocation(line: 69, column: 45, scope: !123, inlinedAt: !574)
!584 = !DILocation(line: 69, column: 55, scope: !123, inlinedAt: !574)
!585 = !DILocation(line: 69, column: 49, scope: !123, inlinedAt: !574, atomGroup: 4, atomRank: 2)
!586 = !DILocation(line: 69, column: 34, scope: !123, inlinedAt: !574, atomGroup: 4, atomRank: 1)
!587 = !DILocation(line: 70, column: 37, scope: !132, inlinedAt: !574, atomGroup: 6, atomRank: 2)
!588 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !574, atomGroup: 6, atomRank: 1)
!589 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !574, atomGroup: 7, atomRank: 2)
!590 = !DILocation(line: 70, column: 81, scope: !132, inlinedAt: !574, atomGroup: 7, atomRank: 1)
!591 = !DILocation(line: 70, column: 45, scope: !132, inlinedAt: !574)
!592 = !DILocation(line: 70, column: 16, scope: !132, inlinedAt: !574)
!593 = !DILocation(line: 76, column: 14, scope: !110, inlinedAt: !574, atomGroup: 10, atomRank: 1)
!594 = !DILocation(line: 77, column: 13, scope: !110, inlinedAt: !574, atomGroup: 11, atomRank: 3)
!595 = !DILocation(line: 77, column: 12, scope: !110, inlinedAt: !574, atomGroup: 11, atomRank: 2)
!596 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !574, atomGroup: 11, atomRank: 1)
!597 = !DILocation(line: 191, column: 41, scope: !496, inlinedAt: !572, atomGroup: 1, atomRank: 2)
!598 = !DILocation(line: 193, column: 13, scope: !534, inlinedAt: !572, atomGroup: 2, atomRank: 2)
!599 = !DILocation(line: 193, column: 13, scope: !534, inlinedAt: !572, atomGroup: 2, atomRank: 1)
!600 = !DILocation(line: 194, column: 21, scope: !537, inlinedAt: !572, atomGroup: 3, atomRank: 1)
!601 = !DILocation(line: 195, column: 14, scope: !537, inlinedAt: !572)
!602 = !DILocation(line: 195, column: 19, scope: !537, inlinedAt: !572, atomGroup: 4, atomRank: 1)
!603 = !DILocation(line: 196, column: 14, scope: !537, inlinedAt: !572)
!604 = !DILocation(line: 196, column: 17, scope: !537, inlinedAt: !572, atomGroup: 5, atomRank: 1)
!605 = !DILocation(line: 197, column: 14, scope: !537, inlinedAt: !572)
!606 = !DILocation(line: 197, column: 22, scope: !537, inlinedAt: !572, atomGroup: 6, atomRank: 1)
!607 = !DILocation(line: 198, column: 14, scope: !537, inlinedAt: !572)
!608 = !DILocation(line: 198, column: 22, scope: !537, inlinedAt: !572, atomGroup: 7, atomRank: 1)
!609 = !DILocation(line: 199, column: 14, scope: !537, inlinedAt: !572)
!610 = !DILocation(line: 199, column: 24, scope: !537, inlinedAt: !572, atomGroup: 8, atomRank: 1)
!611 = !DILocation(line: 200, column: 14, scope: !537, inlinedAt: !572)
!612 = !DILocation(line: 200, column: 20, scope: !537, inlinedAt: !572, atomGroup: 9, atomRank: 1)
!613 = !DILocation(line: 201, column: 14, scope: !537, inlinedAt: !572)
!614 = !DILocation(line: 201, column: 25, scope: !537, inlinedAt: !572, atomGroup: 10, atomRank: 1)
!615 = !DILocation(line: 202, column: 14, scope: !537, inlinedAt: !572)
!616 = !DILocation(line: 202, column: 19, scope: !537, inlinedAt: !572, atomGroup: 11, atomRank: 1)
!617 = !DILocation(line: 203, column: 5, scope: !537, inlinedAt: !572)
!618 = !DILocation(line: 220, column: 1, scope: !556, atomGroup: 5, atomRank: 1)
!619 = distinct !DISubprogram(name: "BtlChange_SetTaken", scope: !23, file: !23, line: 224, type: !24, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !620, keyInstructions: true)
!620 = !{!621}
!621 = !DILocalVariable(name: "q", scope: !619, file: !23, line: 225, type: !28)
!622 = !DILocation(line: 225, column: 42, scope: !619)
!623 = !DILocation(line: 0, scope: !619)
!624 = !DILocation(line: 227, column: 12, scope: !625)
!625 = distinct !DILexicalBlock(scope: !619, file: !23, line: 227, column: 9)
!626 = !DILocation(line: 227, column: 16, scope: !625, atomGroup: 2, atomRank: 2)
!627 = !DILocation(line: 227, column: 16, scope: !625, atomGroup: 2, atomRank: 1)
!628 = !DILocation(line: 228, column: 12, scope: !629)
!629 = distinct !DILexicalBlock(scope: !625, file: !23, line: 227, column: 22)
!630 = !DILocation(line: 228, column: 18, scope: !629, atomGroup: 3, atomRank: 1)
!631 = !DILocation(line: 229, column: 5, scope: !629)
!632 = !DILocation(line: 230, column: 1, scope: !619, atomGroup: 4, atomRank: 1)
!633 = distinct !DISubprogram(name: "BtlChange_SetLoaded", scope: !23, file: !23, line: 233, type: !24, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !634, keyInstructions: true)
!634 = !{!635}
!635 = !DILocalVariable(name: "q", scope: !633, file: !23, line: 234, type: !28)
!636 = !DILocation(line: 234, column: 42, scope: !633)
!637 = !DILocation(line: 0, scope: !633)
!638 = !DILocation(line: 236, column: 12, scope: !639)
!639 = distinct !DILexicalBlock(scope: !633, file: !23, line: 236, column: 9)
!640 = !DILocation(line: 236, column: 16, scope: !639, atomGroup: 2, atomRank: 2)
!641 = !DILocation(line: 236, column: 16, scope: !639, atomGroup: 2, atomRank: 1)
!642 = !DILocation(line: 237, column: 12, scope: !643)
!643 = distinct !DILexicalBlock(scope: !639, file: !23, line: 236, column: 22)
!644 = !DILocation(line: 237, column: 18, scope: !643, atomGroup: 3, atomRank: 1)
!645 = !DILocation(line: 238, column: 12, scope: !643)
!646 = !DILocation(line: 238, column: 19, scope: !643, atomGroup: 4, atomRank: 1)
!647 = !DILocation(line: 239, column: 5, scope: !643)
!648 = !DILocation(line: 240, column: 1, scope: !633, atomGroup: 5, atomRank: 1)
!649 = distinct !DISubprogram(name: "BtlChange_IsLoadedFor", scope: !23, file: !23, line: 243, type: !393, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !650, keyInstructions: true)
!650 = !{!651, !652}
!651 = !DILocalVariable(name: "player", arg: 1, scope: !649, file: !23, line: 243, type: !38)
!652 = !DILocalVariable(name: "q", scope: !649, file: !23, line: 244, type: !28)
!653 = !DILocation(line: 0, scope: !649)
!654 = !DILocation(line: 244, column: 42, scope: !649)
!655 = !DILocation(line: 246, column: 12, scope: !656)
!656 = distinct !DILexicalBlock(scope: !649, file: !23, line: 246, column: 9)
!657 = !DILocation(line: 246, column: 16, scope: !656, atomGroup: 2, atomRank: 2)
!658 = !DILocation(line: 246, column: 16, scope: !656, atomGroup: 2, atomRank: 1)
!659 = !DILocation(line: 249, column: 17, scope: !660)
!660 = distinct !DILexicalBlock(scope: !649, file: !23, line: 249, column: 9)
!661 = !DILocation(line: 249, column: 24, scope: !660, atomGroup: 4, atomRank: 2)
!662 = !DILocation(line: 249, column: 24, scope: !660, atomGroup: 4, atomRank: 1)
!663 = !DILocation(line: 252, column: 15, scope: !649)
!664 = !DILocation(line: 252, column: 15, scope: !649, atomGroup: 6, atomRank: 2)
!665 = !DILocation(line: 252, column: 5, scope: !649, atomGroup: 6, atomRank: 1)
!666 = !DILocation(line: 253, column: 1, scope: !649, atomGroup: 7, atomRank: 1)
!667 = distinct !DISubprogram(name: "BtlChange_IsLoaded", scope: !23, file: !23, line: 256, type: !97, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !668, keyInstructions: true)
!668 = !{!669}
!669 = !DILocalVariable(name: "q", scope: !667, file: !23, line: 257, type: !28)
!670 = !DILocation(line: 257, column: 42, scope: !667)
!671 = !DILocation(line: 0, scope: !667)
!672 = !DILocation(line: 259, column: 12, scope: !673)
!673 = distinct !DILexicalBlock(scope: !667, file: !23, line: 259, column: 9)
!674 = !DILocation(line: 259, column: 16, scope: !673, atomGroup: 2, atomRank: 2)
!675 = !DILocation(line: 259, column: 16, scope: !673, atomGroup: 2, atomRank: 1)
!676 = !DILocation(line: 260, column: 19, scope: !677)
!677 = distinct !DILexicalBlock(scope: !673, file: !23, line: 259, column: 22)
!678 = !DILocation(line: 260, column: 19, scope: !677, atomGroup: 3, atomRank: 2)
!679 = !DILocation(line: 260, column: 9, scope: !677, atomGroup: 3, atomRank: 1)
!680 = !DILocation(line: 263, column: 1, scope: !667, atomGroup: 5, atomRank: 1)
!681 = distinct !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !23, file: !23, line: 266, type: !97, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!682 = !DILocation(line: 267, column: 12, scope: !681)
!683 = !DILocation(line: 267, column: 30, scope: !681)
!684 = !DILocation(line: 267, column: 30, scope: !681, atomGroup: 1, atomRank: 2)
!685 = !DILocation(line: 267, column: 5, scope: !681, atomGroup: 1, atomRank: 1)
!686 = distinct !DISubprogram(name: "BtlChange_GetPlayer", scope: !23, file: !23, line: 271, type: !97, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !687, keyInstructions: true)
!687 = !{!688}
!688 = !DILocalVariable(name: "cur", scope: !686, file: !23, line: 272, type: !56)
!689 = !DILocation(line: 272, column: 41, scope: !686)
!690 = !DILocation(line: 272, column: 59, scope: !686)
!691 = !DILocation(line: 272, column: 59, scope: !686, atomGroup: 1, atomRank: 2)
!692 = !DILocation(line: 0, scope: !686)
!693 = !DILocation(line: 274, column: 13, scope: !694, atomGroup: 2, atomRank: 2)
!694 = distinct !DILexicalBlock(scope: !686, file: !23, line: 274, column: 9)
!695 = !DILocation(line: 274, column: 13, scope: !694, atomGroup: 2, atomRank: 1)
!696 = !DILocation(line: 275, column: 21, scope: !697, atomGroup: 3, atomRank: 2)
!697 = distinct !DILexicalBlock(scope: !694, file: !23, line: 274, column: 19)
!698 = !DILocation(line: 275, column: 9, scope: !697, atomGroup: 3, atomRank: 1)
!699 = !DILocation(line: 278, column: 1, scope: !686, atomGroup: 5, atomRank: 1)
!700 = distinct !DISubprogram(name: "BtlChange_SetReady", scope: !23, file: !23, line: 281, type: !701, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !703, keyInstructions: true)
!701 = !DISubroutineType(types: !702)
!702 = !{null, !38}
!703 = !{!704, !705}
!704 = !DILocalVariable(name: "player", arg: 1, scope: !700, file: !23, line: 281, type: !38)
!705 = !DILocalVariable(name: "q", scope: !700, file: !23, line: 282, type: !28)
!706 = !DILocation(line: 0, scope: !700)
!707 = !DILocation(line: 282, column: 42, scope: !700)
!708 = !DILocation(line: 284, column: 12, scope: !709)
!709 = distinct !DILexicalBlock(scope: !700, file: !23, line: 284, column: 9)
!710 = !DILocation(line: 284, column: 16, scope: !709, atomGroup: 2, atomRank: 2)
!711 = !DILocation(line: 284, column: 21, scope: !709, atomGroup: 2, atomRank: 1)
!712 = !DILocation(line: 284, column: 32, scope: !709)
!713 = !DILocation(line: 284, column: 39, scope: !709, atomGroup: 3, atomRank: 2)
!714 = !DILocation(line: 284, column: 21, scope: !709, atomGroup: 3, atomRank: 1)
!715 = !DILocation(line: 285, column: 12, scope: !716)
!716 = distinct !DILexicalBlock(scope: !709, file: !23, line: 284, column: 50)
!717 = !DILocation(line: 285, column: 18, scope: !716, atomGroup: 4, atomRank: 1)
!718 = !DILocation(line: 286, column: 5, scope: !716)
!719 = !DILocation(line: 287, column: 1, scope: !700, atomGroup: 5, atomRank: 1)
!720 = distinct !DISubprogram(name: "BtlChange_SetDone", scope: !23, file: !23, line: 290, type: !701, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !721, keyInstructions: true)
!721 = !{!722, !723}
!722 = !DILocalVariable(name: "player", arg: 1, scope: !720, file: !23, line: 290, type: !38)
!723 = !DILocalVariable(name: "q", scope: !720, file: !23, line: 291, type: !28)
!724 = !DILocation(line: 0, scope: !720)
!725 = !DILocation(line: 291, column: 42, scope: !720)
!726 = !DILocation(line: 293, column: 12, scope: !727)
!727 = distinct !DILexicalBlock(scope: !720, file: !23, line: 293, column: 9)
!728 = !DILocation(line: 293, column: 16, scope: !727, atomGroup: 2, atomRank: 2)
!729 = !DILocation(line: 293, column: 21, scope: !727, atomGroup: 2, atomRank: 1)
!730 = !DILocation(line: 293, column: 32, scope: !727)
!731 = !DILocation(line: 293, column: 39, scope: !727, atomGroup: 3, atomRank: 2)
!732 = !DILocation(line: 293, column: 21, scope: !727, atomGroup: 3, atomRank: 1)
!733 = !DILocation(line: 294, column: 12, scope: !734)
!734 = distinct !DILexicalBlock(scope: !727, file: !23, line: 293, column: 50)
!735 = !DILocation(line: 294, column: 18, scope: !734, atomGroup: 4, atomRank: 1)
!736 = !DILocation(line: 295, column: 5, scope: !734)
!737 = !DILocation(line: 296, column: 1, scope: !720, atomGroup: 5, atomRank: 1)
