; ModuleID = '/src/port/src/quit_dialog.c'
source_filename = "/src/port/src/quit_dialog.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { [2 x i32], [80 x i16] }

@sQuitState = internal unnamed_addr global i32 0, align 4, !dbg !0
@sQuitAction = internal unnamed_addr global i32 0, align 4, !dbg !77
@sQuitWaitFrames = internal unnamed_addr global i32 0, align 4, !dbg !81
@sQuitDialog = internal unnamed_addr global ptr null, align 8, !dbg !21
@gDialog = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !14
@sQuitFrames = internal unnamed_addr global i32 0, align 4, !dbg !79
@sQuitResource = internal unnamed_addr global ptr null, align 8, !dbg !83
@sQuitArchive = internal unnamed_addr global ptr null, align 8, !dbg !85
@quit_init.message = internal unnamed_addr constant [47 x i8] c"Close the game?\0AUnsaved progress will be lost.\00", align 16, !dbg !87
@gProgress = external local_unnamed_addr global i32, align 4
@sQuitMessage = internal global %struct.anon zeroinitializer, align 4, !dbg !99

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PortQuit_Request() local_unnamed_addr #0 !dbg !119 {
  %1 = load i32, ptr @sQuitState, align 4, !dbg !122
  %2 = icmp eq i32 %1, 0, !dbg !124
  br i1 %2, label %3, label %4, !dbg !125

3:                                                ; preds = %0
  store i32 0, ptr @sQuitAction, align 4, !dbg !126
  store i32 0, ptr @sQuitWaitFrames, align 4, !dbg !128
  store i32 1, ptr @sQuitState, align 4, !dbg !129
  br label %4, !dbg !130

4:                                                ; preds = %3, %0
  ret void, !dbg !131
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PortQuit_Active() local_unnamed_addr #1 !dbg !132 {
  %1 = load i32, ptr @sQuitState, align 4, !dbg !133
  %2 = icmp sgt i32 %1, 0, !dbg !134
  %3 = icmp ne i32 %1, 5, !dbg !135
  %4 = and i1 %2, %3, !dbg !135
  %5 = zext i1 %4 to i32, !dbg !136
  ret i32 %5, !dbg !137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PortQuit_Failed() local_unnamed_addr #1 !dbg !138 {
  %1 = load i32, ptr @sQuitState, align 4, !dbg !139
  %2 = icmp eq i32 %1, 5, !dbg !140
  %3 = zext i1 %2 to i32, !dbg !141
  ret i32 %3, !dbg !142
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PortQuit_Ready() local_unnamed_addr #2 !dbg !143 {
  %1 = load i32, ptr @sQuitState, align 4, !dbg !144
  %2 = icmp eq i32 %1, 2, !dbg !145
  %3 = load ptr, ptr @sQuitDialog, align 8
  %4 = icmp ne ptr %3, null
  %5 = select i1 %2, i1 %4, i1 false, !dbg !146
  br i1 %5, label %6, label %11, !dbg !146

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !147
  %8 = load i32, ptr %7, align 4, !dbg !147
  %9 = lshr i32 %8, 1, !dbg !148
  %10 = and i32 %9, 1, !dbg !148
  br label %11

11:                                               ; preds = %6, %0
  %12 = phi i32 [ %10, %6 ], [ 0, %0 ], !dbg !149
  ret i32 %12, !dbg !150
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @PortQuit_Cursor() local_unnamed_addr #2 !dbg !151 {
  %1 = load ptr, ptr @sQuitDialog, align 8, !dbg !152
  %2 = icmp eq ptr %1, null, !dbg !153
  br i1 %2, label %6, label %3, !dbg !154

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !155
  %5 = load i32, ptr %4, align 4, !dbg !155
  br label %6, !dbg !152

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 1, %0 ], !dbg !156
  ret i32 %7, !dbg !157
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PortQuit_Dismiss() local_unnamed_addr #0 !dbg !158 {
  %1 = load i32, ptr @sQuitState, align 4, !dbg !159
  %2 = icmp eq i32 %1, 5, !dbg !161
  br i1 %2, label %3, label %4, !dbg !162

3:                                                ; preds = %0
  store i32 0, ptr @sQuitState, align 4, !dbg !163
  br label %4, !dbg !165

4:                                                ; preds = %3, %0
  ret void, !dbg !166
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PortQuit_Action(i32 noundef %0) local_unnamed_addr #0 !dbg !167 {
    #dbg_value(i32 %0, !171, !DIExpression(), !172)
  %2 = load i32, ptr @sQuitState, align 4, !dbg !173
  %3 = add i32 %2, -1, !dbg !175
  %4 = icmp ult i32 %3, 2, !dbg !175
  br i1 %4, label %5, label %6, !dbg !175

5:                                                ; preds = %1
  store i32 %0, ptr @sQuitAction, align 4, !dbg !176
  br label %6, !dbg !178

6:                                                ; preds = %1, %5
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortQuit_Draw(i32 noundef %0) local_unnamed_addr #3 !dbg !180 {
    #dbg_value(i32 %0, !182, !DIExpression(), !191)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 1), !dbg !192
  %3 = tail call i32 @llvm.umin.i32(i32 %2, i32 4), !dbg !192
    #dbg_value(i32 %3, !182, !DIExpression(), !191)
  %4 = load i32, ptr @sQuitState, align 4, !dbg !193
  switch i32 %4, label %5 [
    i32 5, label %181
    i32 0, label %181
  ], !dbg !195

5:                                                ; preds = %1
  %6 = add i32 %4, -7, !dbg !196
  %7 = icmp ult i32 %6, 2, !dbg !196
  br i1 %7, label %8, label %28, !dbg !196

8:                                                ; preds = %5
  %9 = icmp eq i32 %4, 8
    #dbg_value(i1 %9, !185, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !197)
  %10 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !198
  %11 = load ptr, ptr @sQuitDialog, align 8, !dbg !199
  %12 = icmp eq ptr %11, null, !dbg !205
  br i1 %12, label %18, label %13, !dbg !206

13:                                               ; preds = %8
    #dbg_value(ptr poison, !207, !DIExpression(), !213)
  %14 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !216
    #dbg_value(ptr poison, !203, !DIExpression(), !217)
  %15 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !218
  store ptr addrspace(271) %15, ptr @gDialog, align 4, !dbg !219
  tail call void @Dialog_Term() #7, !dbg !220
    #dbg_value(ptr poison, !221, !DIExpression(), !226)
  %16 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !228
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !229
  store ptr %17, ptr @sQuitDialog, align 8, !dbg !230
  store ptr addrspace(271) %14, ptr @gDialog, align 4, !dbg !231
  br label %18, !dbg !232

18:                                               ; preds = %13, %8
  %19 = load ptr, ptr @sQuitResource, align 8, !dbg !233
  %20 = icmp eq ptr %19, null, !dbg !235
  br i1 %20, label %22, label %21, !dbg !236

21:                                               ; preds = %18
  tail call void @Heap_Free(ptr noundef nonnull %19) #7, !dbg !237
  store ptr null, ptr @sQuitResource, align 8, !dbg !239
  br label %22, !dbg !240

22:                                               ; preds = %21, %18
  %23 = load ptr, ptr @sQuitArchive, align 8, !dbg !241
  %24 = icmp eq ptr %23, null, !dbg !243
  br i1 %24, label %26, label %25, !dbg !244

25:                                               ; preds = %22
  tail call void @Heap_Free(ptr noundef nonnull %23) #7, !dbg !245
  store ptr null, ptr @sQuitArchive, align 8, !dbg !247
  br label %26, !dbg !248

26:                                               ; preds = %22, %25
  store i32 0, ptr @sQuitState, align 4, !dbg !249
  br i1 %9, label %27, label %181, !dbg !250

27:                                               ; preds = %26
  tail call void @exit(i32 noundef 0) #8, !dbg !252
  unreachable, !dbg !252

28:                                               ; preds = %5
  %29 = icmp eq i32 %4, 1, !dbg !254
  br i1 %29, label %34, label %30, !dbg !255

30:                                               ; preds = %28
  %31 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !256
  %32 = load ptr, ptr @sQuitDialog, align 8, !dbg !258
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !259
  br label %126, !dbg !255

34:                                               ; preds = %28
  %35 = tail call i32 @Port_NetActive() #7, !dbg !260
  %36 = icmp eq i32 %35, 0, !dbg !263
  br i1 %36, label %37, label %108, !dbg !264

37:                                               ; preds = %34
  %38 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !265
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !267
  br i1 %39, label %104, label %40, !dbg !268

40:                                               ; preds = %37
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !269
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !269
  %43 = icmp slt i32 %42, 1, !dbg !270
  br i1 %43, label %104, label %44, !dbg !271

44:                                               ; preds = %40
  %45 = tail call i32 @File_IsPartitionLoaded(i32 noundef 1) #7, !dbg !272
  %46 = icmp eq i32 %45, 0, !dbg !273
  br i1 %46, label %104, label %47, !dbg !274

47:                                               ; preds = %44
  %48 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !275
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !275
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !275
  %51 = add nsw i32 %50, 25, !dbg !276
  %52 = tail call ptr @File_LoadSync(i32 noundef %51, ptr noundef null, i32 noundef 0) #7, !dbg !277
  store ptr %52, ptr @sQuitArchive, align 8, !dbg !278
  %53 = icmp eq ptr %52, null, !dbg !279
  br i1 %53, label %108, label %54, !dbg !281

54:                                               ; preds = %47
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 8, !dbg !282
  %56 = load i32, ptr %55, align 4, !dbg !282
  %57 = and i32 %56, -4, !dbg !283
  %58 = zext i32 %57 to i64, !dbg !284
  %59 = getelementptr inbounds nuw i8, ptr %52, i64 %58, !dbg !284
  %60 = tail call ptr @Sprite_Unpack(ptr noundef nonnull %59, ptr noundef null, ptr noundef null) #7, !dbg !285
  store ptr %60, ptr @sQuitResource, align 8, !dbg !286
  %61 = icmp eq ptr %60, null, !dbg !287
  br i1 %61, label %108, label %62, !dbg !289

62:                                               ; preds = %54
  store i32 0, ptr @sQuitMessage, align 4, !dbg !290
  store i32 8, ptr getelementptr inbounds nuw (i8, ptr @sQuitMessage, i64 4), align 4, !dbg !291
    #dbg_value(i32 0, !94, !DIExpression(), !292)
  br label %63, !dbg !293

63:                                               ; preds = %80, %62
  %64 = phi i64 [ 0, %62 ], [ %86, %80 ]
    #dbg_value(i64 %64, !94, !DIExpression(), !292)
  %65 = getelementptr inbounds nuw i8, ptr @quit_init.message, i64 %64, !dbg !295
  %66 = load i8, ptr %65, align 4, !dbg !298
  %67 = zext i8 %66 to i16, !dbg !299
  %68 = getelementptr inbounds nuw i16, ptr getelementptr inbounds nuw (i8, ptr @sQuitMessage, i64 8), i64 %64, !dbg !300
  store i16 %67, ptr %68, align 4, !dbg !301
  %69 = or disjoint i64 %64, 1, !dbg !302
    #dbg_value(i64 %69, !94, !DIExpression(), !292)
  %70 = getelementptr inbounds nuw i8, ptr @quit_init.message, i64 %69, !dbg !295
  %71 = load i8, ptr %70, align 1, !dbg !303
  %72 = zext i8 %71 to i16, !dbg !304
  %73 = getelementptr inbounds nuw i16, ptr getelementptr inbounds nuw (i8, ptr @sQuitMessage, i64 8), i64 %69, !dbg !300
  store i16 %72, ptr %73, align 2, !dbg !305
  %74 = or disjoint i64 %64, 2, !dbg !306
    #dbg_value(i64 %74, !94, !DIExpression(), !292)
  %75 = getelementptr inbounds nuw i8, ptr @quit_init.message, i64 %74, !dbg !295
  %76 = load i8, ptr %75, align 2, !dbg !307
  %77 = zext i8 %76 to i16, !dbg !308
  %78 = getelementptr inbounds nuw i16, ptr getelementptr inbounds nuw (i8, ptr @sQuitMessage, i64 8), i64 %74, !dbg !300
  store i16 %77, ptr %78, align 4, !dbg !309
    #dbg_value(i64 %64, !94, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !292)
  %79 = icmp eq i64 %64, 44, !dbg !310
  br i1 %79, label %87, label %80, !dbg !311, !llvm.loop !312

80:                                               ; preds = %63
  %81 = or disjoint i64 %64, 3, !dbg !315
    #dbg_value(i64 %81, !94, !DIExpression(), !292)
    #dbg_value(i64 %81, !94, !DIExpression(), !292)
  %82 = getelementptr inbounds nuw i8, ptr @quit_init.message, i64 %81, !dbg !295
  %83 = load i8, ptr %82, align 1, !dbg !316
  %84 = zext i8 %83 to i16, !dbg !317
  %85 = getelementptr inbounds nuw i16, ptr getelementptr inbounds nuw (i8, ptr @sQuitMessage, i64 8), i64 %81, !dbg !300
  store i16 %84, ptr %85, align 2, !dbg !318
  %86 = add nuw nsw i64 %64, 4, !dbg !319
    #dbg_value(i64 %86, !94, !DIExpression(), !292)
  br label %63, !dbg !320

87:                                               ; preds = %63
    #dbg_value(ptr poison, !207, !DIExpression(), !321)
  %88 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !323
    #dbg_value(ptr poison, !93, !DIExpression(), !292)
  %89 = load ptr, ptr @sQuitDialog, align 8, !dbg !324
  %90 = addrspacecast ptr %89 to ptr addrspace(271), !dbg !325
  store ptr addrspace(271) %90, ptr @gDialog, align 4, !dbg !326
  %91 = getelementptr inbounds nuw i8, ptr %60, i64 4, !dbg !327
  %92 = load i32, ptr %91, align 4, !dbg !327
  %93 = and i32 %92, -4, !dbg !328
  %94 = zext i32 %93 to i64, !dbg !329
  %95 = getelementptr inbounds nuw i8, ptr %60, i64 %94, !dbg !329
  tail call void @Dialog_Init(ptr noundef nonnull %95, ptr noundef nonnull @sQuitMessage, i32 noundef 0) #7, !dbg !330
  %96 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !331
  %97 = icmp eq ptr addrspace(271) %96, null, !dbg !333
  br i1 %97, label %100, label %98, !dbg !334

98:                                               ; preds = %87
  tail call void @Dialog_SetLayout(i32 noundef 0) #7, !dbg !335
  tail call void @Dialog_SetMsg(i32 noundef 0) #7, !dbg !337
  tail call void @Dialog_SetChoices(i32 noundef 1) #7, !dbg !338
  tail call void @Dialog_SetCursor(i32 noundef 1) #7, !dbg !339
  tail call void @Dialog_Start(i32 noundef 0) #7, !dbg !340
  %99 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !341
  br label %100, !dbg !343

100:                                              ; preds = %98, %87
  %101 = phi ptr addrspace(271) [ %99, %98 ], [ null, %87 ], !dbg !341
    #dbg_value(ptr poison, !221, !DIExpression(), !344)
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !345
  store ptr %102, ptr @sQuitDialog, align 8, !dbg !346
  store ptr addrspace(271) %88, ptr @gDialog, align 4, !dbg !347
  %103 = icmp eq ptr %102, null, !dbg !348
  br i1 %103, label %116, label %125, !dbg !349

104:                                              ; preds = %44, %40, %37
    #dbg_value(i32 poison, !188, !DIExpression(), !350)
  %105 = load i32, ptr @sQuitWaitFrames, align 4, !dbg !351
  %106 = add nsw i32 %105, 1, !dbg !353
  store i32 %106, ptr @sQuitWaitFrames, align 4, !dbg !354
  %107 = icmp slt i32 %105, 599, !dbg !355
  br i1 %107, label %181, label %108, !dbg !356

108:                                              ; preds = %34, %47, %54, %104
  %109 = load ptr, ptr @sQuitDialog, align 8, !dbg !357
  %110 = icmp eq ptr %109, null, !dbg !361
  br i1 %110, label %116, label %111, !dbg !362

111:                                              ; preds = %108
    #dbg_value(ptr poison, !207, !DIExpression(), !363)
  %112 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !365
    #dbg_value(ptr poison, !203, !DIExpression(), !366)
  %113 = addrspacecast ptr %109 to ptr addrspace(271), !dbg !367
  store ptr addrspace(271) %113, ptr @gDialog, align 4, !dbg !368
  tail call void @Dialog_Term() #7, !dbg !369
    #dbg_value(ptr poison, !221, !DIExpression(), !370)
  %114 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !372
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !373
  store ptr %115, ptr @sQuitDialog, align 8, !dbg !374
  store ptr addrspace(271) %112, ptr @gDialog, align 4, !dbg !375
  br label %116, !dbg !376

116:                                              ; preds = %100, %111, %108
  %117 = load ptr, ptr @sQuitResource, align 8, !dbg !377
  %118 = icmp eq ptr %117, null, !dbg !378
  br i1 %118, label %120, label %119, !dbg !379

119:                                              ; preds = %116
  tail call void @Heap_Free(ptr noundef nonnull %117) #7, !dbg !380
  store ptr null, ptr @sQuitResource, align 8, !dbg !381
  br label %120, !dbg !382

120:                                              ; preds = %119, %116
  %121 = load ptr, ptr @sQuitArchive, align 8, !dbg !383
  %122 = icmp eq ptr %121, null, !dbg !384
  br i1 %122, label %124, label %123, !dbg !385

123:                                              ; preds = %120
  tail call void @Heap_Free(ptr noundef nonnull %121) #7, !dbg !386
  store ptr null, ptr @sQuitArchive, align 8, !dbg !387
  br label %124, !dbg !388

124:                                              ; preds = %120, %123
  store i32 5, ptr @sQuitState, align 4, !dbg !389
  br label %181, !dbg !390

125:                                              ; preds = %100
    #dbg_value(i32 1, !188, !DIExpression(), !350)
  store i32 2, ptr @sQuitState, align 4, !dbg !391
  br label %126

126:                                              ; preds = %30, %125
  %127 = phi ptr addrspace(271) [ %33, %30 ], [ %101, %125 ], !dbg !258
  %128 = phi ptr addrspace(271) [ %31, %30 ], [ %88, %125 ], !dbg !256
    #dbg_value(ptr poison, !207, !DIExpression(), !392)
    #dbg_value(ptr poison, !183, !DIExpression(), !191)
  store ptr addrspace(271) %127, ptr @gDialog, align 4, !dbg !393
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 28, !dbg !394
  store i32 %3, ptr addrspace(271) %129, align 4, !dbg !395
  %130 = load i32, ptr @sQuitAction, align 4, !dbg !396
    #dbg_value(i32 %130, !184, !DIExpression(), !191)
  %131 = load i32, ptr @sQuitState, align 4, !dbg !397
  %132 = icmp eq i32 %131, 2, !dbg !399
  br i1 %132, label %133, label %158, !dbg !400

133:                                              ; preds = %126
  %134 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !401
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !402
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !402
  %137 = and i32 %136, 2, !dbg !403
  %138 = icmp eq i32 %137, 0, !dbg !404
  br i1 %138, label %158, label %139, !dbg !405

139:                                              ; preds = %133
  store i32 0, ptr @sQuitAction, align 4, !dbg !406
  switch i32 %130, label %151 [
    i32 1, label %140
    i32 2, label %145
  ], !dbg !408

140:                                              ; preds = %139
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 104, !dbg !410
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !410
  %143 = sub nsw i32 1, %142, !dbg !412
  tail call void @Dialog_SetCursor(i32 noundef %143) #7, !dbg !413
  %144 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !414
  br label %158, !dbg !415

145:                                              ; preds = %139
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 104, !dbg !416
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !416
  %148 = icmp eq i32 %147, 0, !dbg !418
  br i1 %148, label %149, label %154, !dbg !419

149:                                              ; preds = %145
  tail call void @Dialog_PlayCursorPlate(i32 noundef 0, ptr noundef nonnull @.str) #7, !dbg !420
  %150 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !422
  store i32 4, ptr @sQuitState, align 4, !dbg !423
  store i32 12, ptr @sQuitFrames, align 4, !dbg !424
  br label %158, !dbg !425

151:                                              ; preds = %139
  %152 = and i32 %130, -2, !dbg !426
  %153 = icmp eq i32 %152, 2, !dbg !426
  br i1 %153, label %154, label %158, !dbg !426

154:                                              ; preds = %145, %151
  %155 = icmp eq i32 %130, 3, !dbg !428
  %156 = select i1 %155, i32 2, i32 1, !dbg !429
  %157 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %156) #7, !dbg !431
  tail call void @Dialog_SetChoices(i32 noundef 0) #7, !dbg !432
  tail call void @Dialog_Start(i32 noundef 1) #7, !dbg !433
  store i32 3, ptr @sQuitState, align 4, !dbg !434
  br label %158, !dbg !435

158:                                              ; preds = %140, %154, %151, %149, %133, %126
  tail call void @Dialog_Draw(i32 noundef 1) #7, !dbg !436
  %159 = load i32, ptr @sQuitState, align 4, !dbg !437
  %160 = icmp eq i32 %159, 3, !dbg !439
  br i1 %160, label %161, label %166, !dbg !440

161:                                              ; preds = %158
  %162 = tail call i32 @Dialog_IsClosed() #7, !dbg !441
  %163 = icmp eq i32 %162, 0, !dbg !442
  br i1 %163, label %164, label %176, !dbg !443

164:                                              ; preds = %161
  %165 = load i32, ptr @sQuitState, align 4, !dbg !444
  br label %166, !dbg !444

166:                                              ; preds = %164, %158
  %167 = phi i32 [ %165, %164 ], [ %159, %158 ], !dbg !444
  switch i32 %167, label %178 [
    i32 4, label %168
    i32 6, label %173
  ], !dbg !446

168:                                              ; preds = %166
  %169 = load i32, ptr @sQuitFrames, align 4, !dbg !447
  %170 = sub nsw i32 %169, %3, !dbg !448
  store i32 %170, ptr @sQuitFrames, align 4, !dbg !449
  %171 = icmp slt i32 %170, 1, !dbg !450
  br i1 %171, label %172, label %178, !dbg !451

172:                                              ; preds = %168
  tail call void @Dialog_SetChoices(i32 noundef 0) #7, !dbg !452
  tail call void @Dialog_Start(i32 noundef 1) #7, !dbg !454
  store i32 6, ptr @sQuitState, align 4, !dbg !455
  br label %173, !dbg !456

173:                                              ; preds = %166, %172
  %174 = tail call i32 @Dialog_IsClosed() #7, !dbg !458
  %175 = icmp eq i32 %174, 0, !dbg !459
  br i1 %175, label %178, label %176, !dbg !460

176:                                              ; preds = %173, %161
  %177 = phi i32 [ 7, %161 ], [ 8, %173 ]
  store i32 %177, ptr @sQuitState, align 4, !dbg !191
  br label %178, !dbg !461

178:                                              ; preds = %176, %166, %168, %173
    #dbg_value(ptr poison, !221, !DIExpression(), !463)
  %179 = load ptr addrspace(271), ptr @gDialog, align 4, !dbg !461
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !464
  store ptr %180, ptr @sQuitDialog, align 8, !dbg !465
  store ptr addrspace(271) %128, ptr @gDialog, align 4, !dbg !466
  br label %181, !dbg !467

181:                                              ; preds = %124, %104, %26, %1, %1, %178
  ret void, !dbg !468
}

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat noreturn nounwind
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !472 dso_local void @Dialog_SetCursor(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @Dialog_PlayCursorPlate(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local void @Dialog_SetChoices(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local void @Dialog_Start(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !484 dso_local void @Dialog_Draw(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local i32 @Dialog_IsClosed() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local void @Dialog_Term() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local i32 @Port_NetActive() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !494 dso_local i32 @File_IsPartitionLoaded(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !501 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local void @Dialog_SetLayout(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @Dialog_SetMsg(i32 noundef) local_unnamed_addr #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat noreturn nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat noreturn nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!111, !112, !113, !114, !115, !116, !117}
!llvm.ident = !{!118}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sQuitState", scope: !2, file: !16, line: 19, type: !39, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/quit_dialog.c", directory: "/src")
!4 = !{!5, !6, !10, !7}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 5, baseType: !9)
!8 = !DIFile(filename: "include/types.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 9, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !{!14, !21, !0, !77, !79, !81, !83, !85, !87, !99}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !16, line: 135, type: !17, isLocal: true, isDefinition: true)
!16 = !DIFile(filename: "port/src/quit_dialog.c", directory: "/src")
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 48, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !{!20}
!20 = !DISubrange(count: 6)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "sQuitDialog", scope: !2, file: !16, line: 17, type: !23, isLocal: true, isDefinition: true)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "Dialog", file: !25, line: 79, baseType: !26)
!25 = !DIFile(filename: "include/sys/dialog.h", directory: "/src")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Dialog", file: !25, line: 63, size: 1120, elements: !27)
!27 = !{!28, !30, !31, !49, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "titleTbl", scope: !26, file: !25, line: 64, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "msgTbl", scope: !26, file: !25, line: 65, baseType: !29, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !26, file: !25, line: 66, baseType: !32, size: 352, offset: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 352, elements: !47)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogFlash", file: !25, line: 24, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogFlash", file: !25, line: 20, size: 352, elements: !35)
!35 = !{!36, !42, !43}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !34, file: !25, line: 21, baseType: !37, size: 64)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 64, elements: !40)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 8, baseType: !39)
!39 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!40 = !{!41}
!41 = !DISubrange(count: 2)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !34, file: !25, line: 22, baseType: !38, size: 32, offset: 64)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !34, file: !25, line: 23, baseType: !44, size: 256, offset: 96)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 256, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 8)
!47 = !{!48}
!48 = !DISubrange(count: 1)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !26, file: !25, line: 67, baseType: !50, size: 352, offset: 416)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "DialogFlashRes", file: !25, line: 43, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DialogFlashRes", file: !25, line: 33, size: 352, elements: !52)
!52 = !{!53, !55, !56, !57, !61, !62, !63, !64, !65}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !51, file: !25, line: 34, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tex1", scope: !51, file: !25, line: 35, baseType: !54, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "clut1", scope: !51, file: !25, line: 36, baseType: !54, size: 32, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !51, file: !25, line: 37, baseType: !58, size: 96, offset: 96)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 96, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 3)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tex2", scope: !51, file: !25, line: 38, baseType: !54, size: 32, offset: 192)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "tex3", scope: !51, file: !25, line: 39, baseType: !54, size: 32, offset: 224)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "clut2", scope: !51, file: !25, line: 40, baseType: !54, size: 32, offset: 256)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "clut3", scope: !51, file: !25, line: 41, baseType: !54, size: 32, offset: 288)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !51, file: !25, line: 42, baseType: !38, size: 32, offset: 320)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !26, file: !25, line: 68, baseType: !54, size: 32, offset: 768)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !26, file: !25, line: 69, baseType: !38, size: 32, offset: 800)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !26, file: !25, line: 70, baseType: !38, size: 32, offset: 832)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "msgIdx", scope: !26, file: !25, line: 71, baseType: !38, size: 32, offset: 864)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "defCursor", scope: !26, file: !25, line: 72, baseType: !38, size: 32, offset: 896)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !25, line: 73, baseType: !38, size: 32, offset: 928)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "layout", scope: !26, file: !25, line: 74, baseType: !38, size: 32, offset: 960)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "titleIdx", scope: !26, file: !25, line: 75, baseType: !38, size: 32, offset: 992)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !26, file: !25, line: 76, baseType: !38, size: 32, offset: 1024)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "choices", scope: !26, file: !25, line: 77, baseType: !38, size: 32, offset: 1056)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "port", scope: !26, file: !25, line: 78, baseType: !38, size: 32, offset: 1088)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "sQuitAction", scope: !2, file: !16, line: 21, type: !39, isLocal: true, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(name: "sQuitFrames", scope: !2, file: !16, line: 22, type: !39, isLocal: true, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "sQuitWaitFrames", scope: !2, file: !16, line: 23, type: !39, isLocal: true, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(name: "sQuitResource", scope: !2, file: !16, line: 18, type: !5, isLocal: true, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "sQuitArchive", scope: !2, file: !16, line: 18, type: !5, isLocal: true, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "message", scope: !89, file: !16, line: 71, type: !95, isLocal: true, isDefinition: true)
!89 = distinct !DISubprogram(name: "quit_init", scope: !16, file: !16, line: 70, type: !90, scopeLine: 70, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !92, keyInstructions: true)
!90 = !DISubroutineType(types: !91)
!91 = !{!39}
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "previous", scope: !89, file: !16, line: 72, type: !23)
!94 = !DILocalVariable(name: "i", scope: !89, file: !16, line: 73, type: !12)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 376, elements: !97)
!96 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!97 = !{!98}
!98 = !DISubrange(count: 47)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(name: "sQuitMessage", scope: !2, file: !16, line: 27, type: !101, isLocal: true, isDefinition: true)
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !16, line: 24, size: 1344, elements: !102)
!102 = !{!103, !105}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "offsets", scope: !101, file: !16, line: 25, baseType: !104, size: 64)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !40)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !101, file: !16, line: 26, baseType: !106, size: 1280, offset: 64)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !107, size: 1280, elements: !109)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 7, baseType: !108)
!108 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!109 = !{!110}
!110 = !DISubrange(count: 80)
!111 = !{i32 7, !"Dwarf Version", i32 4}
!112 = !{i32 2, !"Debug Info Version", i32 3}
!113 = !{i32 1, !"wchar_size", i32 2}
!114 = !{i32 8, !"PIC Level", i32 2}
!115 = !{i32 7, !"uwtable", i32 2}
!116 = !{i32 1, !"MaxTLSAlign", i32 65536}
!117 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!118 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!119 = distinct !DISubprogram(name: "PortQuit_Request", scope: !16, file: !16, line: 50, type: !120, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!120 = !DISubroutineType(types: !121)
!121 = !{null}
!122 = !DILocation(line: 51, column: 9, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !16, line: 51, column: 9)
!124 = !DILocation(line: 51, column: 20, scope: !123, atomGroup: 1, atomRank: 2)
!125 = !DILocation(line: 51, column: 20, scope: !123, atomGroup: 1, atomRank: 1)
!126 = !DILocation(line: 52, column: 21, scope: !127, atomGroup: 2, atomRank: 1)
!127 = distinct !DILexicalBlock(scope: !123, file: !16, line: 51, column: 26)
!128 = !DILocation(line: 53, column: 25, scope: !127, atomGroup: 3, atomRank: 1)
!129 = !DILocation(line: 54, column: 20, scope: !127, atomGroup: 4, atomRank: 1)
!130 = !DILocation(line: 55, column: 5, scope: !127)
!131 = !DILocation(line: 56, column: 1, scope: !119, atomGroup: 5, atomRank: 1)
!132 = distinct !DISubprogram(name: "PortQuit_Active", scope: !16, file: !16, line: 58, type: !90, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!133 = !DILocation(line: 58, column: 36, scope: !132)
!134 = !DILocation(line: 58, column: 47, scope: !132, atomGroup: 2, atomRank: 2)
!135 = !DILocation(line: 58, column: 52, scope: !132, atomGroup: 2, atomRank: 1)
!136 = !DILocation(line: 58, column: 52, scope: !132, atomGroup: 1, atomRank: 2)
!137 = !DILocation(line: 58, column: 29, scope: !132, atomGroup: 1, atomRank: 1)
!138 = distinct !DISubprogram(name: "PortQuit_Failed", scope: !16, file: !16, line: 59, type: !90, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!139 = !DILocation(line: 59, column: 36, scope: !138)
!140 = !DILocation(line: 59, column: 47, scope: !138, atomGroup: 1, atomRank: 3)
!141 = !DILocation(line: 59, column: 47, scope: !138, atomGroup: 1, atomRank: 2)
!142 = !DILocation(line: 59, column: 29, scope: !138, atomGroup: 1, atomRank: 1)
!143 = distinct !DISubprogram(name: "PortQuit_Ready", scope: !16, file: !16, line: 60, type: !90, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!144 = !DILocation(line: 60, column: 35, scope: !143)
!145 = !DILocation(line: 60, column: 46, scope: !143, atomGroup: 2, atomRank: 2)
!146 = !DILocation(line: 60, column: 51, scope: !143, atomGroup: 2, atomRank: 1)
!147 = !DILocation(line: 60, column: 107, scope: !143)
!148 = !DILocation(line: 60, column: 81, scope: !143, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 0, scope: !143)
!150 = !DILocation(line: 60, column: 28, scope: !143, atomGroup: 1, atomRank: 1)
!151 = distinct !DISubprogram(name: "PortQuit_Cursor", scope: !16, file: !16, line: 61, type: !90, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!152 = !DILocation(line: 61, column: 36, scope: !151)
!153 = !DILocation(line: 61, column: 48, scope: !151, atomGroup: 2, atomRank: 2)
!154 = !DILocation(line: 61, column: 36, scope: !151, atomGroup: 2, atomRank: 1)
!155 = !DILocation(line: 61, column: 78, scope: !151)
!156 = !DILocation(line: 61, column: 36, scope: !151, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 61, column: 29, scope: !151, atomGroup: 1, atomRank: 1)
!158 = distinct !DISubprogram(name: "PortQuit_Dismiss", scope: !16, file: !16, line: 62, type: !120, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!159 = !DILocation(line: 62, column: 35, scope: !160)
!160 = distinct !DILexicalBlock(scope: !158, file: !16, line: 62, column: 35)
!161 = !DILocation(line: 62, column: 46, scope: !160, atomGroup: 1, atomRank: 2)
!162 = !DILocation(line: 62, column: 46, scope: !160, atomGroup: 1, atomRank: 1)
!163 = !DILocation(line: 62, column: 65, scope: !164, atomGroup: 2, atomRank: 1)
!164 = distinct !DILexicalBlock(scope: !160, file: !16, line: 62, column: 52)
!165 = !DILocation(line: 62, column: 70, scope: !164)
!166 = !DILocation(line: 62, column: 72, scope: !158, atomGroup: 3, atomRank: 1)
!167 = distinct !DISubprogram(name: "PortQuit_Action", scope: !16, file: !16, line: 64, type: !168, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !170, keyInstructions: true)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !39}
!170 = !{!171}
!171 = !DILocalVariable(name: "action", arg: 1, scope: !167, file: !16, line: 64, type: !39)
!172 = !DILocation(line: 0, scope: !167)
!173 = !DILocation(line: 65, column: 9, scope: !174)
!174 = distinct !DILexicalBlock(scope: !167, file: !16, line: 65, column: 9)
!175 = !DILocation(line: 65, column: 25, scope: !174, atomGroup: 1, atomRank: 1)
!176 = !DILocation(line: 65, column: 59, scope: !177, atomGroup: 3, atomRank: 1)
!177 = distinct !DILexicalBlock(scope: !174, file: !16, line: 65, column: 45)
!178 = !DILocation(line: 65, column: 69, scope: !177)
!179 = !DILocation(line: 66, column: 1, scope: !167, atomGroup: 4, atomRank: 1)
!180 = distinct !DISubprogram(name: "PortQuit_Draw", scope: !16, file: !16, line: 102, type: !168, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !181, keyInstructions: true)
!181 = !{!182, !183, !184, !185, !188}
!182 = !DILocalVariable(name: "vsyncs", arg: 1, scope: !180, file: !16, line: 102, type: !39)
!183 = !DILocalVariable(name: "previous", scope: !180, file: !16, line: 103, type: !23)
!184 = !DILocalVariable(name: "action", scope: !180, file: !16, line: 104, type: !39)
!185 = !DILocalVariable(name: "exitGame", scope: !186, file: !16, line: 109, type: !39)
!186 = distinct !DILexicalBlock(scope: !187, file: !16, line: 108, column: 45)
!187 = distinct !DILexicalBlock(scope: !180, file: !16, line: 108, column: 9)
!188 = !DILocalVariable(name: "init", scope: !189, file: !16, line: 117, type: !39)
!189 = distinct !DILexicalBlock(scope: !190, file: !16, line: 116, column: 26)
!190 = distinct !DILexicalBlock(scope: !180, file: !16, line: 116, column: 9)
!191 = !DILocation(line: 0, scope: !180)
!192 = !DILocation(line: 106, column: 14, scope: !180, atomGroup: 2, atomRank: 1)
!193 = !DILocation(line: 107, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !180, file: !16, line: 107, column: 9)
!195 = !DILocation(line: 107, column: 25, scope: !194, atomGroup: 4, atomRank: 1)
!196 = !DILocation(line: 108, column: 25, scope: !187, atomGroup: 7, atomRank: 1)
!197 = !DILocation(line: 0, scope: !186)
!198 = !DILocation(line: 110, column: 9, scope: !186)
!199 = !DILocation(line: 41, column: 9, scope: !200, inlinedAt: !204)
!200 = distinct !DILexicalBlock(scope: !201, file: !16, line: 41, column: 9)
!201 = distinct !DISubprogram(name: "quit_free", scope: !16, file: !16, line: 39, type: !120, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !202, keyInstructions: true)
!202 = !{!203}
!203 = !DILocalVariable(name: "previous", scope: !201, file: !16, line: 40, type: !23)
!204 = distinct !DILocation(line: 111, column: 9, scope: !186)
!205 = !DILocation(line: 41, column: 21, scope: !200, inlinedAt: !204, atomGroup: 1, atomRank: 2)
!206 = !DILocation(line: 41, column: 21, scope: !200, inlinedAt: !204, atomGroup: 1, atomRank: 1)
!207 = !DILocalVariable(name: "previous", arg: 1, scope: !208, file: !16, line: 29, type: !211)
!208 = distinct !DISubprogram(name: "quit_select", scope: !16, file: !16, line: 29, type: !209, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !212, keyInstructions: true)
!209 = !DISubroutineType(types: !210)
!210 = !{null, !211}
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!212 = !{!207}
!213 = !DILocation(line: 0, scope: !208, inlinedAt: !214)
!214 = distinct !DILocation(line: 42, column: 9, scope: !215, inlinedAt: !204)
!215 = distinct !DILexicalBlock(scope: !200, file: !16, line: 41, column: 37)
!216 = !DILocation(line: 30, column: 17, scope: !208, inlinedAt: !214, atomGroup: 1, atomRank: 3)
!217 = !DILocation(line: 0, scope: !201, inlinedAt: !204)
!218 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !214, atomGroup: 2, atomRank: 2)
!219 = !DILocation(line: 31, column: 13, scope: !208, inlinedAt: !214, atomGroup: 2, atomRank: 1)
!220 = !DILocation(line: 43, column: 9, scope: !215, inlinedAt: !204)
!221 = !DILocalVariable(name: "previous", arg: 1, scope: !222, file: !16, line: 34, type: !23)
!222 = distinct !DISubprogram(name: "quit_restore", scope: !16, file: !16, line: 34, type: !223, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !225, keyInstructions: true)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !23}
!225 = !{!221}
!226 = !DILocation(line: 0, scope: !222, inlinedAt: !227)
!227 = distinct !DILocation(line: 44, column: 9, scope: !215, inlinedAt: !204)
!228 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !227, atomGroup: 1, atomRank: 3)
!229 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !227, atomGroup: 1, atomRank: 2)
!230 = !DILocation(line: 35, column: 17, scope: !222, inlinedAt: !227, atomGroup: 1, atomRank: 1)
!231 = !DILocation(line: 36, column: 13, scope: !222, inlinedAt: !227, atomGroup: 2, atomRank: 1)
!232 = !DILocation(line: 45, column: 5, scope: !215, inlinedAt: !204)
!233 = !DILocation(line: 46, column: 9, scope: !234, inlinedAt: !204)
!234 = distinct !DILexicalBlock(scope: !201, file: !16, line: 46, column: 9)
!235 = !DILocation(line: 46, column: 23, scope: !234, inlinedAt: !204, atomGroup: 2, atomRank: 2)
!236 = !DILocation(line: 46, column: 23, scope: !234, inlinedAt: !204, atomGroup: 2, atomRank: 1)
!237 = !DILocation(line: 46, column: 41, scope: !238, inlinedAt: !204)
!238 = distinct !DILexicalBlock(scope: !234, file: !16, line: 46, column: 39)
!239 = !DILocation(line: 46, column: 81, scope: !238, inlinedAt: !204, atomGroup: 3, atomRank: 1)
!240 = !DILocation(line: 46, column: 96, scope: !238, inlinedAt: !204)
!241 = !DILocation(line: 47, column: 9, scope: !242, inlinedAt: !204)
!242 = distinct !DILexicalBlock(scope: !201, file: !16, line: 47, column: 9)
!243 = !DILocation(line: 47, column: 22, scope: !242, inlinedAt: !204, atomGroup: 4, atomRank: 2)
!244 = !DILocation(line: 47, column: 22, scope: !242, inlinedAt: !204, atomGroup: 4, atomRank: 1)
!245 = !DILocation(line: 47, column: 40, scope: !246, inlinedAt: !204)
!246 = distinct !DILexicalBlock(scope: !242, file: !16, line: 47, column: 38)
!247 = !DILocation(line: 47, column: 78, scope: !246, inlinedAt: !204, atomGroup: 5, atomRank: 1)
!248 = !DILocation(line: 47, column: 93, scope: !246, inlinedAt: !204)
!249 = !DILocation(line: 112, column: 20, scope: !186, atomGroup: 10, atomRank: 1)
!250 = !DILocation(line: 113, column: 13, scope: !251, atomGroup: 11, atomRank: 1)
!251 = distinct !DILexicalBlock(scope: !186, file: !16, line: 113, column: 13)
!252 = !DILocation(line: 113, column: 25, scope: !253)
!253 = distinct !DILexicalBlock(scope: !251, file: !16, line: 113, column: 23)
!254 = !DILocation(line: 116, column: 20, scope: !190, atomGroup: 13, atomRank: 2)
!255 = !DILocation(line: 116, column: 20, scope: !190, atomGroup: 13, atomRank: 1)
!256 = !DILocation(line: 30, column: 17, scope: !208, inlinedAt: !257, atomGroup: 1, atomRank: 3)
!257 = distinct !DILocation(line: 126, column: 5, scope: !180)
!258 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !257, atomGroup: 2, atomRank: 3)
!259 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !257, atomGroup: 2, atomRank: 2)
!260 = !DILocation(line: 76, column: 9, scope: !261, inlinedAt: !262)
!261 = distinct !DILexicalBlock(scope: !89, file: !16, line: 76, column: 9)
!262 = distinct !DILocation(line: 117, column: 20, scope: !189)
!263 = !DILocation(line: 76, column: 9, scope: !261, inlinedAt: !262, atomGroup: 1, atomRank: 2)
!264 = !DILocation(line: 76, column: 9, scope: !261, inlinedAt: !262, atomGroup: 1, atomRank: 1)
!265 = !DILocation(line: 77, column: 9, scope: !266, inlinedAt: !262)
!266 = distinct !DILexicalBlock(scope: !89, file: !16, line: 77, column: 9)
!267 = !DILocation(line: 77, column: 19, scope: !266, inlinedAt: !262, atomGroup: 3, atomRank: 2)
!268 = !DILocation(line: 77, column: 34, scope: !266, inlinedAt: !262, atomGroup: 3, atomRank: 1)
!269 = !DILocation(line: 77, column: 37, scope: !266, inlinedAt: !262)
!270 = !DILocation(line: 77, column: 56, scope: !266, inlinedAt: !262, atomGroup: 4, atomRank: 2)
!271 = !DILocation(line: 77, column: 61, scope: !266, inlinedAt: !262, atomGroup: 4, atomRank: 1)
!272 = !DILocation(line: 77, column: 65, scope: !266, inlinedAt: !262)
!273 = !DILocation(line: 77, column: 65, scope: !266, inlinedAt: !262, atomGroup: 5, atomRank: 2)
!274 = !DILocation(line: 77, column: 61, scope: !266, inlinedAt: !262, atomGroup: 5, atomRank: 1)
!275 = !DILocation(line: 78, column: 34, scope: !89, inlinedAt: !262)
!276 = !DILocation(line: 78, column: 53, scope: !89, inlinedAt: !262)
!277 = !DILocation(line: 78, column: 20, scope: !89, inlinedAt: !262, atomGroup: 7, atomRank: 2)
!278 = !DILocation(line: 78, column: 18, scope: !89, inlinedAt: !262, atomGroup: 7, atomRank: 1)
!279 = !DILocation(line: 79, column: 22, scope: !280, inlinedAt: !262, atomGroup: 8, atomRank: 2)
!280 = distinct !DILexicalBlock(scope: !89, file: !16, line: 79, column: 9)
!281 = !DILocation(line: 79, column: 22, scope: !280, inlinedAt: !262, atomGroup: 8, atomRank: 1)
!282 = !DILocation(line: 80, column: 61, scope: !89, inlinedAt: !262)
!283 = !DILocation(line: 80, column: 94, scope: !89, inlinedAt: !262)
!284 = !DILocation(line: 80, column: 57, scope: !89, inlinedAt: !262)
!285 = !DILocation(line: 80, column: 21, scope: !89, inlinedAt: !262, atomGroup: 10, atomRank: 2)
!286 = !DILocation(line: 80, column: 19, scope: !89, inlinedAt: !262, atomGroup: 10, atomRank: 1)
!287 = !DILocation(line: 81, column: 23, scope: !288, inlinedAt: !262, atomGroup: 11, atomRank: 2)
!288 = distinct !DILexicalBlock(scope: !89, file: !16, line: 81, column: 9)
!289 = !DILocation(line: 81, column: 23, scope: !288, inlinedAt: !262, atomGroup: 11, atomRank: 1)
!290 = !DILocation(line: 82, column: 29, scope: !89, inlinedAt: !262, atomGroup: 13, atomRank: 1)
!291 = !DILocation(line: 83, column: 29, scope: !89, inlinedAt: !262, atomGroup: 14, atomRank: 1)
!292 = !DILocation(line: 0, scope: !89, inlinedAt: !262)
!293 = !DILocation(line: 84, column: 5, scope: !294, inlinedAt: !262, atomGroup: 48, atomRank: 1)
!294 = distinct !DILexicalBlock(scope: !89, file: !16, line: 84, column: 5)
!295 = !DILocation(line: 85, column: 36, scope: !296, inlinedAt: !262)
!296 = distinct !DILexicalBlock(scope: !297, file: !16, line: 84, column: 107)
!297 = distinct !DILexicalBlock(scope: !294, file: !16, line: 84, column: 5)
!298 = !DILocation(line: 85, column: 36, scope: !296, inlinedAt: !262, atomGroup: 18, atomRank: 3)
!299 = !DILocation(line: 85, column: 32, scope: !296, inlinedAt: !262, atomGroup: 18, atomRank: 2)
!300 = !DILocation(line: 85, column: 9, scope: !296, inlinedAt: !262)
!301 = !DILocation(line: 85, column: 30, scope: !296, inlinedAt: !262, atomGroup: 18, atomRank: 1)
!302 = !DILocation(line: 84, column: 103, scope: !297, inlinedAt: !262, atomGroup: 19, atomRank: 2)
!303 = !DILocation(line: 85, column: 36, scope: !296, inlinedAt: !262, atomGroup: 58, atomRank: 3)
!304 = !DILocation(line: 85, column: 32, scope: !296, inlinedAt: !262, atomGroup: 58, atomRank: 2)
!305 = !DILocation(line: 85, column: 30, scope: !296, inlinedAt: !262, atomGroup: 58, atomRank: 1)
!306 = !DILocation(line: 84, column: 103, scope: !297, inlinedAt: !262, atomGroup: 59, atomRank: 2)
!307 = !DILocation(line: 85, column: 36, scope: !296, inlinedAt: !262, atomGroup: 62, atomRank: 3)
!308 = !DILocation(line: 85, column: 32, scope: !296, inlinedAt: !262, atomGroup: 62, atomRank: 2)
!309 = !DILocation(line: 85, column: 30, scope: !296, inlinedAt: !262, atomGroup: 62, atomRank: 1)
!310 = !DILocation(line: 84, column: 19, scope: !297, inlinedAt: !262, atomGroup: 64, atomRank: 2)
!311 = !DILocation(line: 84, column: 5, scope: !294, inlinedAt: !262, atomGroup: 65, atomRank: 1)
!312 = distinct !{!312, !313, !314}
!313 = !DILocation(line: 84, column: 5, scope: !294, inlinedAt: !262)
!314 = !DILocation(line: 86, column: 5, scope: !294, inlinedAt: !262)
!315 = !DILocation(line: 84, column: 103, scope: !297, inlinedAt: !262, atomGroup: 63, atomRank: 2)
!316 = !DILocation(line: 85, column: 36, scope: !296, inlinedAt: !262, atomGroup: 66, atomRank: 3)
!317 = !DILocation(line: 85, column: 32, scope: !296, inlinedAt: !262, atomGroup: 66, atomRank: 2)
!318 = !DILocation(line: 85, column: 30, scope: !296, inlinedAt: !262, atomGroup: 66, atomRank: 1)
!319 = !DILocation(line: 84, column: 103, scope: !297, inlinedAt: !262, atomGroup: 67, atomRank: 2)
!320 = !DILocation(line: 84, column: 5, scope: !294, inlinedAt: !262, atomGroup: 69, atomRank: 1)
!321 = !DILocation(line: 0, scope: !208, inlinedAt: !322)
!322 = distinct !DILocation(line: 87, column: 5, scope: !89, inlinedAt: !262)
!323 = !DILocation(line: 30, column: 17, scope: !208, inlinedAt: !322, atomGroup: 1, atomRank: 3)
!324 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !322, atomGroup: 2, atomRank: 3)
!325 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !322, atomGroup: 2, atomRank: 2)
!326 = !DILocation(line: 31, column: 13, scope: !208, inlinedAt: !322, atomGroup: 2, atomRank: 1)
!327 = !DILocation(line: 88, column: 51, scope: !89, inlinedAt: !262)
!328 = !DILocation(line: 88, column: 85, scope: !89, inlinedAt: !262)
!329 = !DILocation(line: 88, column: 47, scope: !89, inlinedAt: !262)
!330 = !DILocation(line: 88, column: 5, scope: !89, inlinedAt: !262)
!331 = !DILocation(line: 89, column: 9, scope: !332, inlinedAt: !262)
!332 = distinct !DILexicalBlock(scope: !89, file: !16, line: 89, column: 9)
!333 = !DILocation(line: 89, column: 17, scope: !332, inlinedAt: !262, atomGroup: 21, atomRank: 2)
!334 = !DILocation(line: 89, column: 17, scope: !332, inlinedAt: !262, atomGroup: 21, atomRank: 1)
!335 = !DILocation(line: 90, column: 9, scope: !336, inlinedAt: !262)
!336 = distinct !DILexicalBlock(scope: !332, file: !16, line: 89, column: 33)
!337 = !DILocation(line: 91, column: 9, scope: !336, inlinedAt: !262)
!338 = !DILocation(line: 92, column: 9, scope: !336, inlinedAt: !262)
!339 = !DILocation(line: 93, column: 9, scope: !336, inlinedAt: !262)
!340 = !DILocation(line: 94, column: 9, scope: !336, inlinedAt: !262)
!341 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !342, atomGroup: 1, atomRank: 3)
!342 = distinct !DILocation(line: 96, column: 5, scope: !89, inlinedAt: !262)
!343 = !DILocation(line: 95, column: 5, scope: !336, inlinedAt: !262)
!344 = !DILocation(line: 0, scope: !222, inlinedAt: !342)
!345 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !342, atomGroup: 1, atomRank: 2)
!346 = !DILocation(line: 35, column: 17, scope: !222, inlinedAt: !342, atomGroup: 1, atomRank: 1)
!347 = !DILocation(line: 36, column: 13, scope: !222, inlinedAt: !342, atomGroup: 2, atomRank: 1)
!348 = !DILocation(line: 97, column: 24, scope: !89, inlinedAt: !262)
!349 = !DILocation(line: 97, scope: !89, inlinedAt: !262, atomGroup: 22, atomRank: 1)
!350 = !DILocation(line: 0, scope: !189)
!351 = !DILocation(line: 118, column: 26, scope: !352)
!352 = distinct !DILexicalBlock(scope: !189, file: !16, line: 118, column: 13)
!353 = !DILocation(line: 118, column: 26, scope: !352, atomGroup: 16, atomRank: 2)
!354 = !DILocation(line: 118, column: 26, scope: !352, atomGroup: 16, atomRank: 1)
!355 = !DILocation(line: 118, column: 44, scope: !352, atomGroup: 17, atomRank: 2)
!356 = !DILocation(line: 118, column: 23, scope: !352, atomGroup: 17, atomRank: 1)
!357 = !DILocation(line: 41, column: 9, scope: !200, inlinedAt: !358)
!358 = distinct !DILocation(line: 120, column: 13, scope: !359)
!359 = distinct !DILexicalBlock(scope: !360, file: !16, line: 119, column: 24)
!360 = distinct !DILexicalBlock(scope: !189, file: !16, line: 119, column: 13)
!361 = !DILocation(line: 41, column: 21, scope: !200, inlinedAt: !358, atomGroup: 1, atomRank: 2)
!362 = !DILocation(line: 41, column: 21, scope: !200, inlinedAt: !358, atomGroup: 1, atomRank: 1)
!363 = !DILocation(line: 0, scope: !208, inlinedAt: !364)
!364 = distinct !DILocation(line: 42, column: 9, scope: !215, inlinedAt: !358)
!365 = !DILocation(line: 30, column: 17, scope: !208, inlinedAt: !364, atomGroup: 1, atomRank: 3)
!366 = !DILocation(line: 0, scope: !201, inlinedAt: !358)
!367 = !DILocation(line: 31, column: 15, scope: !208, inlinedAt: !364, atomGroup: 2, atomRank: 2)
!368 = !DILocation(line: 31, column: 13, scope: !208, inlinedAt: !364, atomGroup: 2, atomRank: 1)
!369 = !DILocation(line: 43, column: 9, scope: !215, inlinedAt: !358)
!370 = !DILocation(line: 0, scope: !222, inlinedAt: !371)
!371 = distinct !DILocation(line: 44, column: 9, scope: !215, inlinedAt: !358)
!372 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !371, atomGroup: 1, atomRank: 3)
!373 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !371, atomGroup: 1, atomRank: 2)
!374 = !DILocation(line: 35, column: 17, scope: !222, inlinedAt: !371, atomGroup: 1, atomRank: 1)
!375 = !DILocation(line: 36, column: 13, scope: !222, inlinedAt: !371, atomGroup: 2, atomRank: 1)
!376 = !DILocation(line: 45, column: 5, scope: !215, inlinedAt: !358)
!377 = !DILocation(line: 46, column: 9, scope: !234, inlinedAt: !358)
!378 = !DILocation(line: 46, column: 23, scope: !234, inlinedAt: !358, atomGroup: 2, atomRank: 2)
!379 = !DILocation(line: 46, column: 23, scope: !234, inlinedAt: !358, atomGroup: 2, atomRank: 1)
!380 = !DILocation(line: 46, column: 41, scope: !238, inlinedAt: !358)
!381 = !DILocation(line: 46, column: 81, scope: !238, inlinedAt: !358, atomGroup: 3, atomRank: 1)
!382 = !DILocation(line: 46, column: 96, scope: !238, inlinedAt: !358)
!383 = !DILocation(line: 47, column: 9, scope: !242, inlinedAt: !358)
!384 = !DILocation(line: 47, column: 22, scope: !242, inlinedAt: !358, atomGroup: 4, atomRank: 2)
!385 = !DILocation(line: 47, column: 22, scope: !242, inlinedAt: !358, atomGroup: 4, atomRank: 1)
!386 = !DILocation(line: 47, column: 40, scope: !246, inlinedAt: !358)
!387 = !DILocation(line: 47, column: 78, scope: !246, inlinedAt: !358, atomGroup: 5, atomRank: 1)
!388 = !DILocation(line: 47, column: 93, scope: !246, inlinedAt: !358)
!389 = !DILocation(line: 121, column: 24, scope: !359, atomGroup: 20, atomRank: 1)
!390 = !DILocation(line: 122, column: 13, scope: !359, atomGroup: 21, atomRank: 1)
!391 = !DILocation(line: 124, column: 20, scope: !189, atomGroup: 22, atomRank: 1)
!392 = !DILocation(line: 0, scope: !208, inlinedAt: !257)
!393 = !DILocation(line: 31, column: 13, scope: !208, inlinedAt: !257, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 127, column: 5, scope: !180)
!395 = !DILocation(line: 127, column: 31, scope: !180, atomGroup: 23, atomRank: 1)
!396 = !DILocation(line: 128, column: 14, scope: !180, atomGroup: 24, atomRank: 2)
!397 = !DILocation(line: 129, column: 9, scope: !398)
!398 = distinct !DILexicalBlock(scope: !180, file: !16, line: 129, column: 9)
!399 = !DILocation(line: 129, column: 20, scope: !398, atomGroup: 25, atomRank: 2)
!400 = !DILocation(line: 129, column: 25, scope: !398, atomGroup: 25, atomRank: 1)
!401 = !DILocation(line: 129, column: 29, scope: !398)
!402 = !DILocation(line: 129, column: 47, scope: !398)
!403 = !DILocation(line: 129, column: 53, scope: !398)
!404 = !DILocation(line: 129, column: 53, scope: !398, atomGroup: 26, atomRank: 2)
!405 = !DILocation(line: 129, column: 25, scope: !398, atomGroup: 26, atomRank: 1)
!406 = !DILocation(line: 130, column: 21, scope: !407, atomGroup: 27, atomRank: 1)
!407 = distinct !DILexicalBlock(scope: !398, file: !16, line: 129, column: 59)
!408 = !DILocation(line: 131, column: 20, scope: !409, atomGroup: 28, atomRank: 1)
!409 = distinct !DILexicalBlock(scope: !407, file: !16, line: 131, column: 13)
!410 = !DILocation(line: 132, column: 43, scope: !411)
!411 = distinct !DILexicalBlock(scope: !409, file: !16, line: 131, column: 26)
!412 = !DILocation(line: 132, column: 32, scope: !411)
!413 = !DILocation(line: 132, column: 13, scope: !411)
!414 = !DILocation(line: 133, column: 13, scope: !411)
!415 = !DILocation(line: 134, column: 9, scope: !411)
!416 = !DILocation(line: 134, column: 44, scope: !417)
!417 = distinct !DILexicalBlock(scope: !409, file: !16, line: 134, column: 20)
!418 = !DILocation(line: 134, column: 51, scope: !417, atomGroup: 30, atomRank: 2)
!419 = !DILocation(line: 134, column: 32, scope: !417, atomGroup: 30, atomRank: 1)
!420 = !DILocation(line: 135, column: 13, scope: !421)
!421 = distinct !DILexicalBlock(scope: !417, file: !16, line: 134, column: 57)
!422 = !DILocation(line: 136, column: 13, scope: !421)
!423 = !DILocation(line: 137, column: 24, scope: !421, atomGroup: 31, atomRank: 1)
!424 = !DILocation(line: 138, column: 25, scope: !421, atomGroup: 32, atomRank: 1)
!425 = !DILocation(line: 139, column: 9, scope: !421)
!426 = !DILocation(line: 139, column: 32, scope: !427, atomGroup: 33, atomRank: 1)
!427 = distinct !DILexicalBlock(scope: !417, file: !16, line: 139, column: 20)
!428 = !DILocation(line: 139, column: 27, scope: !427, atomGroup: 33, atomRank: 2)
!429 = !DILocation(line: 140, column: 27, scope: !430)
!430 = distinct !DILexicalBlock(scope: !427, file: !16, line: 139, column: 48)
!431 = !DILocation(line: 140, column: 13, scope: !430)
!432 = !DILocation(line: 141, column: 13, scope: !430)
!433 = !DILocation(line: 142, column: 13, scope: !430)
!434 = !DILocation(line: 143, column: 24, scope: !430, atomGroup: 35, atomRank: 1)
!435 = !DILocation(line: 144, column: 9, scope: !430)
!436 = !DILocation(line: 146, column: 5, scope: !180)
!437 = !DILocation(line: 147, column: 9, scope: !438)
!438 = distinct !DILexicalBlock(scope: !180, file: !16, line: 147, column: 9)
!439 = !DILocation(line: 147, column: 20, scope: !438, atomGroup: 36, atomRank: 2)
!440 = !DILocation(line: 147, column: 25, scope: !438, atomGroup: 36, atomRank: 1)
!441 = !DILocation(line: 147, column: 28, scope: !438)
!442 = !DILocation(line: 147, column: 28, scope: !438, atomGroup: 37, atomRank: 2)
!443 = !DILocation(line: 147, column: 25, scope: !438, atomGroup: 37, atomRank: 1)
!444 = !DILocation(line: 150, column: 9, scope: !445)
!445 = distinct !DILexicalBlock(scope: !180, file: !16, line: 150, column: 9)
!446 = !DILocation(line: 150, column: 25, scope: !445, atomGroup: 39, atomRank: 1)
!447 = !DILocation(line: 150, column: 41, scope: !445)
!448 = !DILocation(line: 150, column: 41, scope: !445, atomGroup: 40, atomRank: 2)
!449 = !DILocation(line: 150, column: 41, scope: !445, atomGroup: 40, atomRank: 1)
!450 = !DILocation(line: 150, column: 52, scope: !445, atomGroup: 41, atomRank: 2)
!451 = !DILocation(line: 150, column: 25, scope: !445, atomGroup: 41, atomRank: 1)
!452 = !DILocation(line: 151, column: 9, scope: !453)
!453 = distinct !DILexicalBlock(scope: !445, file: !16, line: 150, column: 58)
!454 = !DILocation(line: 152, column: 9, scope: !453)
!455 = !DILocation(line: 153, column: 20, scope: !453, atomGroup: 42, atomRank: 1)
!456 = !DILocation(line: 155, column: 25, scope: !457, atomGroup: 54, atomRank: 1)
!457 = distinct !DILexicalBlock(scope: !180, file: !16, line: 155, column: 9)
!458 = !DILocation(line: 155, column: 28, scope: !457)
!459 = !DILocation(line: 155, column: 28, scope: !457, atomGroup: 44, atomRank: 2)
!460 = !DILocation(line: 155, column: 25, scope: !457, atomGroup: 44, atomRank: 1)
!461 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !462, atomGroup: 1, atomRank: 3)
!462 = distinct !DILocation(line: 158, column: 5, scope: !180)
!463 = !DILocation(line: 0, scope: !222, inlinedAt: !462)
!464 = !DILocation(line: 35, column: 19, scope: !222, inlinedAt: !462, atomGroup: 1, atomRank: 2)
!465 = !DILocation(line: 35, column: 17, scope: !222, inlinedAt: !462, atomGroup: 1, atomRank: 1)
!466 = !DILocation(line: 36, column: 13, scope: !222, inlinedAt: !462, atomGroup: 2, atomRank: 1)
!467 = !DILocation(line: 159, column: 1, scope: !180)
!468 = !DILocation(line: 159, column: 1, scope: !180, atomGroup: 46, atomRank: 1)
!469 = !DISubprogram(name: "sceGsSyncPath", scope: !16, file: !16, line: 14, type: !470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubroutineType(types: !471)
!471 = !{!38, !38, !107}
!472 = !DISubprogram(name: "Dialog_SetCursor", scope: !25, file: !25, line: 98, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !38}
!475 = !DISubprogram(name: "Snd_PlaySe", scope: !16, file: !16, line: 11, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{!38, !11, !38}
!478 = !DISubprogram(name: "Dialog_PlayCursorPlate", scope: !25, file: !25, line: 86, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !38, !481}
!481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!482 = !DISubprogram(name: "Dialog_SetChoices", scope: !25, file: !25, line: 92, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DISubprogram(name: "Dialog_Start", scope: !25, file: !25, line: 90, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubprogram(name: "Dialog_Draw", scope: !25, file: !25, line: 89, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubprogram(name: "Dialog_IsClosed", scope: !25, file: !25, line: 99, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubroutineType(types: !487)
!487 = !{!38}
!488 = !DISubprogram(name: "Dialog_Term", scope: !25, file: !25, line: 88, type: !120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubprogram(name: "Heap_Free", scope: !490, file: !490, line: 24, type: !491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!491 = !DISubroutineType(types: !492)
!492 = !{null, !5}
!493 = !DISubprogram(name: "Port_NetActive", scope: !16, file: !16, line: 13, type: !90, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = !DISubprogram(name: "File_IsPartitionLoaded", scope: !495, file: !495, line: 93, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!495 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!496 = !DISubroutineType(types: !497)
!497 = !{!38, !38}
!498 = !DISubprogram(name: "File_LoadSync", scope: !495, file: !495, line: 113, type: !499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = !DISubroutineType(types: !500)
!500 = !{!5, !38, !5, !38}
!501 = !DISubprogram(name: "Sprite_Unpack", scope: !16, file: !16, line: 12, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!502 = !DISubroutineType(types: !503)
!503 = !{!5, !5, !5, !504}
!504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!505 = !DISubprogram(name: "Dialog_Init", scope: !25, file: !25, line: 87, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !10, !10, !38}
!508 = !DISubprogram(name: "Dialog_SetLayout", scope: !25, file: !25, line: 94, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = !DISubprogram(name: "Dialog_SetMsg", scope: !25, file: !25, line: 96, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
