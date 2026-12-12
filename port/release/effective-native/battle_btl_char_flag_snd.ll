; ModuleID = '/src/src/battle/btl_char_flag_snd.c'
source_filename = "/src/src/battle/btl_char_flag_snd.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { i32, i32, i32 }
%struct.BtlFlagSoundSet = type { [4 x %struct.BtlFlagSound], i32 }
%struct.BtlFlagSound = type { i32, i32, i8 }
%struct.BtlFlagSndReq = type { %struct.Vec4, %struct.BtlFlagSndParam }
%struct.Vec4 = type { float, float, float, float }
%struct.BtlFlagSndParam = type { float, float, i32, i8, i8 }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gBtlSndBankMask = dso_local local_unnamed_addr constant [8 x i32] [i32 4, i32 8, i32 16, i32 32, i32 -1, i32 -1, i32 -1, i32 -1], align 16, !dbg !0
@gBtlChars = external local_unnamed_addr global i32, align 4
@sPortSndOverN = internal unnamed_addr global i32 0, align 4, !dbg !34
@sPortSndOver = internal unnamed_addr global [32 x %struct.anon] zeroinitializer, align 16, !dbg !23
@gBtlCamView = external local_unnamed_addr global i32, align 4
@switch.table.BtlCharSnd_PlayRequests = private unnamed_addr constant [8 x i32] [i32 51, i32 52, i32 poison, i32 poison, i32 52, i32 52, i32 poison, i32 52], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlCharSnd_GetSet(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !48 {
    #dbg_value(ptr %0, !144, !DIExpression(), !145)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !146
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !148
  br i1 %3, label %10, label %4, !dbg !149

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !150
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !150
  %7 = load i32, ptr %0, align 8, !dbg !152
  %8 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %6, i32 %7, !dbg !153
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !154
  br label %10, !dbg !155

10:                                               ; preds = %1, %4
  %11 = phi ptr [ %9, %4 ], [ null, %1 ], !dbg !145
  ret ptr %11, !dbg !156
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlCharSnd_GetLoopSet(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !157 {
    #dbg_value(ptr %0, !159, !DIExpression(), !160)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !161
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !163
  br i1 %3, label %10, label %4, !dbg !164

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !165
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !165
  %7 = load i32, ptr %0, align 8, !dbg !167
  %8 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %6, i32 %7, !dbg !168
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !169
  br label %10, !dbg !170

10:                                               ; preds = %1, %4
  %11 = phi ptr [ %9, %4 ], [ null, %1 ], !dbg !160
  ret ptr %11, !dbg !171
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharSnd_IsLoopPlaying(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !172 {
    #dbg_value(i32 %0, !176, !DIExpression(), !184)
    #dbg_value(i32 %1, !177, !DIExpression(), !184)
    #dbg_value(i32 %2, !178, !DIExpression(), !184)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !185
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !186
    #dbg_value(ptr addrspace(271) %5, !179, !DIExpression(), !184)
    #dbg_value(ptr %4, !159, !DIExpression(), !187)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !189
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !190
  br i1 %7, label %14, label %8, !dbg !191

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !192
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !192
  %11 = load i32, ptr %4, align 8, !dbg !193
  %12 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %10, i32 %11, !dbg !194
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !195
  br label %14, !dbg !196

14:                                               ; preds = %3, %8
  %15 = phi ptr [ %13, %8 ], [ null, %3 ], !dbg !187
    #dbg_value(ptr addrspace(271) poison, !181, !DIExpression(), !184)
  %16 = icmp eq ptr addrspace(271) %5, null, !dbg !197
  br i1 %16, label %70, label %17, !dbg !199

17:                                               ; preds = %14
  %18 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !200
    #dbg_value(i32 0, !183, !DIExpression(), !184)
    #dbg_value(ptr addrspace(271) %18, !181, !DIExpression(), !184)
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !201
  %20 = icmp sgt i32 %19, -1, !dbg !205
  br i1 %20, label %21, label %30, !dbg !206

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !207
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !207
  %24 = icmp eq i32 %2, %23, !dbg !208
  br i1 %24, label %25, label %30, !dbg !209

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !210
  %27 = load i8, ptr addrspace(271) %26, align 4, !dbg !210
  %28 = zext i8 %27 to i32, !dbg !211
  %29 = icmp eq i32 %1, %28, !dbg !212
  br i1 %29, label %70, label %30, !dbg !213

30:                                               ; preds = %17, %21, %25
    #dbg_value(i32 1, !183, !DIExpression(), !184)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !214
    #dbg_value(ptr addrspace(271) %31, !181, !DIExpression(), !184)
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !201
  %33 = icmp sgt i32 %32, -1, !dbg !215
  br i1 %33, label %34, label %43, !dbg !216

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !207
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !207
  %37 = icmp eq i32 %2, %36, !dbg !217
  br i1 %37, label %38, label %43, !dbg !218

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !210
  %40 = load i8, ptr addrspace(271) %39, align 4, !dbg !210
  %41 = zext i8 %40 to i32, !dbg !211
  %42 = icmp eq i32 %1, %41, !dbg !219
  br i1 %42, label %70, label %43, !dbg !220

43:                                               ; preds = %38, %34, %30
    #dbg_value(i32 2, !183, !DIExpression(), !184)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !221
    #dbg_value(ptr addrspace(271) %44, !181, !DIExpression(), !184)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !201
  %46 = icmp sgt i32 %45, -1, !dbg !222
  br i1 %46, label %47, label %56, !dbg !223

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28, !dbg !207
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !207
  %50 = icmp eq i32 %2, %49, !dbg !224
  br i1 %50, label %51, label %56, !dbg !225

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 32, !dbg !210
  %53 = load i8, ptr addrspace(271) %52, align 4, !dbg !210
  %54 = zext i8 %53 to i32, !dbg !211
  %55 = icmp eq i32 %1, %54, !dbg !226
  br i1 %55, label %70, label %56, !dbg !227

56:                                               ; preds = %51, %47, %43
    #dbg_value(i32 3, !183, !DIExpression(), !184)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 36, !dbg !228
    #dbg_value(ptr addrspace(271) %57, !181, !DIExpression(), !184)
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !201
  %59 = icmp sgt i32 %58, -1, !dbg !229
  br i1 %59, label %60, label %69, !dbg !230

60:                                               ; preds = %56
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 40, !dbg !207
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !207
  %63 = icmp eq i32 %2, %62, !dbg !231
  br i1 %63, label %64, label %69, !dbg !232

64:                                               ; preds = %60
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 44, !dbg !210
  %66 = load i8, ptr addrspace(271) %65, align 4, !dbg !210
  %67 = zext i8 %66 to i32, !dbg !211
  %68 = icmp eq i32 %1, %67, !dbg !233
  br i1 %68, label %70, label %69, !dbg !234

69:                                               ; preds = %64, %60, %56
    #dbg_value(i32 4, !183, !DIExpression(), !184)
    #dbg_value(ptr addrspace(271) %57, !181, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !184)
  br label %70, !dbg !235

70:                                               ; preds = %25, %38, %51, %64, %69, %14
  %71 = phi i32 [ 0, %14 ], [ 1, %25 ], [ 0, %69 ], [ 1, %38 ], [ 1, %64 ], [ 1, %51 ], !dbg !184
  ret i32 %71, !dbg !236
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlCharSnd_IsRequested(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !240 {
    #dbg_value(i32 %0, !242, !DIExpression(), !270)
    #dbg_value(i32 %1, !243, !DIExpression(), !270)
    #dbg_value(i32 %2, !244, !DIExpression(), !270)
  %4 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !271
    #dbg_value(ptr addrspace(271) %4, !245, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !270)
    #dbg_value(i32 0, !269, !DIExpression(), !270)
  %5 = load i32, ptr @sPortSndOverN, align 4
  %6 = icmp sgt i32 %5, 0, !dbg !272
  br i1 %6, label %7, label %9, !dbg !274

7:                                                ; preds = %3
  %8 = zext nneg i32 %5 to i64, !dbg !275
  br label %13, !dbg !276

9:                                                ; preds = %26, %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288
  %11 = load i32, ptr addrspace(271) %10, align 4
    #dbg_value(i32 0, !269, !DIExpression(), !270)
  %12 = icmp sgt i32 %11, 0, !dbg !277
  br i1 %12, label %29, label %48, !dbg !279

13:                                               ; preds = %7, %26
  %14 = phi i64 [ 0, %7 ], [ %27, %26 ]
    #dbg_value(i64 %14, !269, !DIExpression(), !270)
  %15 = getelementptr inbounds nuw %struct.anon, ptr @sPortSndOver, i64 %14, !dbg !280
  %16 = load i32, ptr %15, align 4, !dbg !283
  %17 = icmp eq i32 %16, %0, !dbg !284
  br i1 %17, label %18, label %26, !dbg !285

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !286
  %20 = load i32, ptr %19, align 4, !dbg !286
  %21 = icmp eq i32 %20, %1, !dbg !287
  br i1 %21, label %22, label %26, !dbg !288

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !289
  %24 = load i32, ptr %23, align 4, !dbg !289
  %25 = icmp eq i32 %24, %2, !dbg !290
  br i1 %25, label %48, label %26, !dbg !291

26:                                               ; preds = %13, %18, %22
  %27 = add nuw nsw i64 %14, 1, !dbg !292
    #dbg_value(i64 %27, !269, !DIExpression(), !270)
  %28 = icmp eq i64 %27, %8, !dbg !275
  br i1 %28, label %9, label %13, !dbg !293, !llvm.loop !294

29:                                               ; preds = %9, %45
  %30 = phi i32 [ %46, %45 ], [ 0, %9 ]
    #dbg_value(i32 %30, !269, !DIExpression(), !270)
  %31 = getelementptr inbounds nuw %struct.BtlFlagSndReq, ptr addrspace(271) %4, i32 %30, !dbg !296
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 188, !dbg !299
  %33 = load i8, ptr addrspace(271) %32, align 4, !dbg !299
  %34 = sext i8 %33 to i32, !dbg !296
  %35 = icmp eq i32 %0, %34, !dbg !300
  br i1 %35, label %36, label %45, !dbg !301

36:                                               ; preds = %29
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 184, !dbg !302
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !302
  %39 = icmp eq i32 %2, %38, !dbg !303
  br i1 %39, label %40, label %45, !dbg !304

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 189, !dbg !305
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !305
  %43 = zext i8 %42 to i32, !dbg !306
  %44 = icmp eq i32 %1, %43, !dbg !307
  br i1 %44, label %48, label %45, !dbg !308

45:                                               ; preds = %29, %36, %40
  %46 = add nuw nsw i32 %30, 1, !dbg !309
    #dbg_value(i32 %46, !269, !DIExpression(), !270)
  %47 = icmp eq i32 %46, %11, !dbg !310
  br i1 %47, label %48, label %29, !dbg !311, !llvm.loop !312

48:                                               ; preds = %22, %40, %45, %9
  %49 = phi i32 [ 0, %9 ], [ 0, %45 ], [ 1, %40 ], [ 1, %22 ], !dbg !270
  ret i32 %49, !dbg !315
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_Request(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !316 {
    #dbg_value(ptr %0, !321, !DIExpression(), !331)
    #dbg_value(i32 %1, !322, !DIExpression(), !331)
    #dbg_value(i32 %2, !323, !DIExpression(), !331)
    #dbg_value(float %3, !324, !DIExpression(), !331)
    #dbg_value(float %4, !325, !DIExpression(), !331)
    #dbg_value(i32 %5, !326, !DIExpression(), !331)
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !332
    #dbg_value(ptr addrspace(271) %7, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !331)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !333
  br i1 %8, label %37, label %9, !dbg !335

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !336
    #dbg_value(ptr addrspace(271) %10, !327, !DIExpression(), !331)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !337
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !337
  %13 = icmp sgt i32 %12, 3, !dbg !339
    #dbg_value(i1 %13, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !331)
  %14 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %10, i32 %12, !dbg !340
    #dbg_value(ptr addrspace(271) %14, !328, !DIExpression(), !331)
  %15 = load i32, ptr @sPortSndOverN, align 4
  %16 = icmp slt i32 %15, 32
  %17 = select i1 %13, i1 %16, i1 false, !dbg !341
  br i1 %17, label %18, label %25, !dbg !341

18:                                               ; preds = %9
  %19 = sext i32 %15 to i64, !dbg !343
  %20 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %19, !dbg !343
  store i32 %1, ptr %20, align 4, !dbg !345
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !346
  store i32 %2, ptr %21, align 4, !dbg !347
  %22 = and i32 %5, 255, !dbg !348
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !349
  store i32 %22, ptr %23, align 4, !dbg !350
  %24 = add nsw i32 %15, 1, !dbg !351
  store i32 %24, ptr @sPortSndOverN, align 4, !dbg !352
  br label %37, !dbg !353

25:                                               ; preds = %9
  br i1 %13, label %37, label %26, !dbg !353

26:                                               ; preds = %25
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !355
  tail call void @Vec4_Copy(ptr noundef %27, ptr noundef %0) #9, !dbg !357
  %28 = trunc i32 %1 to i8, !dbg !358
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !359
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !360
  store i8 %28, ptr addrspace(271) %30, align 4, !dbg !361
  %31 = trunc i32 %2 to i8, !dbg !362
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 29, !dbg !363
  store i8 %31, ptr addrspace(271) %32, align 1, !dbg !364
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !365
  store i32 %5, ptr addrspace(271) %33, align 4, !dbg !366
  store float %3, ptr addrspace(271) %29, align 4, !dbg !367
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !368
  store float %4, ptr addrspace(271) %34, align 4, !dbg !369
  %35 = load i32, ptr addrspace(271) %11, align 4, !dbg !370
  %36 = add nsw i32 %35, 1, !dbg !371
  store i32 %36, ptr addrspace(271) %11, align 4, !dbg !372
  br label %37, !dbg !373

37:                                               ; preds = %18, %25, %26, %6
  ret void, !dbg !374
}

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_StoreHandle(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !378 {
    #dbg_value(ptr %0, !382, !DIExpression(), !394)
    #dbg_value(i32 %1, !383, !DIExpression(), !394)
    #dbg_value(i32 %2, !384, !DIExpression(), !394)
    #dbg_value(i32 %3, !385, !DIExpression(), !394)
    #dbg_value(i32 %4, !386, !DIExpression(), !394)
    #dbg_value(i32 %5, !387, !DIExpression(), !394)
  %7 = tail call ptr @BtlChar_Get(i32 noundef %2) #9, !dbg !395
  %8 = icmp eq ptr %7, null, !dbg !396
  br i1 %8, label %46, label %9, !dbg !397

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %11 = load i32, ptr %10, align 4
  %12 = icmp ne i32 %5, 0
    #dbg_value(i32 0, !388, !DIExpression(), !394)
  %13 = srem i32 %11, 4, !dbg !398
    #dbg_value(i32 %13, !389, !DIExpression(), !399)
  %14 = sext i32 %13 to i64, !dbg !400
  %15 = getelementptr inbounds %struct.BtlFlagSound, ptr %0, i64 %14, !dbg !400
  %16 = load i32, ptr %15, align 4, !dbg !402
  %17 = icmp slt i32 %16, 0, !dbg !403
  %18 = or i1 %12, %17, !dbg !404
    #dbg_value(i32 0, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !394)
  %19 = add nsw i32 %11, 1, !dbg !399
  %20 = srem i32 %19, 4, !dbg !399
  br i1 %18, label %40, label %21, !dbg !404

21:                                               ; preds = %9
    #dbg_value(i32 1, !388, !DIExpression(), !394)
    #dbg_value(i32 %20, !389, !DIExpression(), !399)
  %22 = sext i32 %20 to i64, !dbg !400
  %23 = getelementptr inbounds %struct.BtlFlagSound, ptr %0, i64 %22, !dbg !400
  %24 = load i32, ptr %23, align 4, !dbg !402
  %25 = icmp slt i32 %24, 0, !dbg !405
    #dbg_value(i32 1, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !394)
  br i1 %25, label %40, label %26, !dbg !406

26:                                               ; preds = %21
    #dbg_value(i32 2, !388, !DIExpression(), !394)
  %27 = add nsw i32 %11, 2, !dbg !407
  %28 = srem i32 %27, 4, !dbg !408
    #dbg_value(i32 %28, !389, !DIExpression(), !399)
  %29 = sext i32 %28 to i64, !dbg !400
  %30 = getelementptr inbounds %struct.BtlFlagSound, ptr %0, i64 %29, !dbg !400
  %31 = load i32, ptr %30, align 4, !dbg !402
  %32 = icmp slt i32 %31, 0, !dbg !409
    #dbg_value(i32 2, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !394)
  br i1 %32, label %40, label %33, !dbg !410

33:                                               ; preds = %26
    #dbg_value(i32 3, !388, !DIExpression(), !394)
  %34 = add nsw i32 %11, 3, !dbg !407
  %35 = srem i32 %34, 4, !dbg !411
    #dbg_value(i32 %35, !389, !DIExpression(), !399)
  %36 = sext i32 %35 to i64, !dbg !400
  %37 = getelementptr inbounds %struct.BtlFlagSound, ptr %0, i64 %36, !dbg !400
  %38 = load i32, ptr %37, align 4, !dbg !402
  %39 = icmp slt i32 %38, 0, !dbg !412
    #dbg_value(i32 3, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !394)
  br i1 %39, label %40, label %46, !dbg !413

40:                                               ; preds = %9, %33, %26, %21
  %41 = phi ptr [ %23, %21 ], [ %37, %33 ], [ %30, %26 ], [ %15, %9 ], !dbg !400
  store i32 %1, ptr %41, align 4, !dbg !414
  %42 = trunc i32 %3 to i8, !dbg !416
  %43 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !417
  store i8 %42, ptr %43, align 4, !dbg !418
  %44 = and i32 %4, 255, !dbg !419
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 4, !dbg !420
  store i32 %44, ptr %45, align 4, !dbg !421
  store i32 %20, ptr %10, align 4, !dbg !422
  br label %46

46:                                               ; preds = %33, %40, %6
  ret void, !dbg !423
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_StopUnrequestedLoops(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !424 {
    #dbg_value(ptr %0, !428, !DIExpression(), !431)
    #dbg_value(ptr %0, !159, !DIExpression(), !432)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !434
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !435
  br i1 %3, label %10, label %4, !dbg !436

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !437
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !437
  %7 = load i32, ptr %0, align 8, !dbg !438
  %8 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %6, i32 %7, !dbg !439
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !440
  br label %10, !dbg !441

10:                                               ; preds = %1, %4
  %11 = phi ptr [ %9, %4 ], [ null, %1 ], !dbg !432
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !442
    #dbg_value(ptr addrspace(271) %12, !429, !DIExpression(), !431)
    #dbg_value(i32 0, !430, !DIExpression(), !431)
  br label %13, !dbg !443

13:                                               ; preds = %10, %69
  %14 = phi i32 [ 0, %10 ], [ %70, %69 ]
  %15 = phi ptr addrspace(271) [ %12, %10 ], [ %71, %69 ]
    #dbg_value(i32 %14, !430, !DIExpression(), !431)
    #dbg_value(ptr addrspace(271) %15, !429, !DIExpression(), !431)
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !444
  %17 = icmp sgt i32 %16, -1, !dbg !448
  br i1 %17, label %18, label %69, !dbg !449

18:                                               ; preds = %13
  %19 = load i32, ptr %0, align 8, !dbg !450
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !451
  %21 = load i8, ptr addrspace(271) %20, align 4, !dbg !451
  %22 = zext i8 %21 to i32, !dbg !452
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !453
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !453
    #dbg_value(i32 %19, !242, !DIExpression(), !454)
    #dbg_value(i32 %22, !243, !DIExpression(), !454)
    #dbg_value(i32 %24, !244, !DIExpression(), !454)
  %25 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !456
    #dbg_value(ptr addrspace(271) %25, !245, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !454)
    #dbg_value(i32 0, !269, !DIExpression(), !454)
  %26 = load i32, ptr @sPortSndOverN, align 4
  %27 = icmp sgt i32 %26, 0, !dbg !457
  br i1 %27, label %28, label %30, !dbg !458

28:                                               ; preds = %18
  %29 = zext nneg i32 %26 to i64, !dbg !459
  br label %34, !dbg !460

30:                                               ; preds = %47, %18
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 288
  %32 = load i32, ptr addrspace(271) %31, align 4
    #dbg_value(i32 0, !269, !DIExpression(), !454)
  %33 = icmp sgt i32 %32, 0, !dbg !461
  br i1 %33, label %50, label %68, !dbg !462

34:                                               ; preds = %47, %28
  %35 = phi i64 [ 0, %28 ], [ %48, %47 ]
    #dbg_value(i64 %35, !269, !DIExpression(), !454)
  %36 = getelementptr inbounds nuw %struct.anon, ptr @sPortSndOver, i64 %35, !dbg !463
  %37 = load i32, ptr %36, align 4, !dbg !464
  %38 = icmp eq i32 %37, %19, !dbg !465
  br i1 %38, label %39, label %47, !dbg !466

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !467
  %41 = load i32, ptr %40, align 4, !dbg !467
  %42 = icmp eq i32 %41, %22, !dbg !468
  br i1 %42, label %43, label %47, !dbg !469

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !470
  %45 = load i32, ptr %44, align 4, !dbg !470
  %46 = icmp eq i32 %45, %24, !dbg !471
  br i1 %46, label %69, label %47, !dbg !472

47:                                               ; preds = %43, %39, %34
  %48 = add nuw nsw i64 %35, 1, !dbg !473
    #dbg_value(i64 %48, !269, !DIExpression(), !454)
  %49 = icmp eq i64 %48, %29, !dbg !459
  br i1 %49, label %30, label %34, !dbg !474, !llvm.loop !475

50:                                               ; preds = %30, %65
  %51 = phi i32 [ %66, %65 ], [ 0, %30 ]
    #dbg_value(i32 %51, !269, !DIExpression(), !454)
  %52 = getelementptr inbounds nuw %struct.BtlFlagSndReq, ptr addrspace(271) %25, i32 %51, !dbg !477
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 188, !dbg !478
  %54 = load i8, ptr addrspace(271) %53, align 4, !dbg !478
  %55 = sext i8 %54 to i32, !dbg !477
  %56 = icmp eq i32 %19, %55, !dbg !479
  br i1 %56, label %57, label %65, !dbg !480

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 184, !dbg !481
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !481
  %60 = icmp eq i32 %24, %59, !dbg !482
  br i1 %60, label %61, label %65, !dbg !483

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 189, !dbg !484
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !484
  %64 = icmp eq i8 %21, %63, !dbg !485
  br i1 %64, label %69, label %65, !dbg !486

65:                                               ; preds = %61, %57, %50
  %66 = add nuw nsw i32 %51, 1, !dbg !487
    #dbg_value(i32 %66, !269, !DIExpression(), !454)
  %67 = icmp eq i32 %66, %32, !dbg !488
  br i1 %67, label %68, label %50, !dbg !489, !llvm.loop !490

68:                                               ; preds = %65, %30
  tail call void @Snd_StopHandle(i32 noundef %16) #9, !dbg !493
  store i32 -1, ptr addrspace(271) %15, align 4, !dbg !495
  br label %69, !dbg !496

69:                                               ; preds = %43, %61, %13, %68
  %70 = add nuw nsw i32 %14, 1, !dbg !497
    #dbg_value(i32 %70, !430, !DIExpression(), !431)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !498
    #dbg_value(ptr addrspace(271) %71, !429, !DIExpression(), !431)
  %72 = icmp eq i32 %70, 4, !dbg !499
  br i1 %72, label %73, label %13, !dbg !500, !llvm.loop !501

73:                                               ; preds = %69
  ret void, !dbg !504
}

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Snd_StopHandle(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_CalcVolPan(ptr noundef %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2, float noundef %3, float noundef %4) local_unnamed_addr #1 !dbg !509 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !534
    #dbg_assign(i1 poison, !519, !DIExpression(), !534, ptr %6, !DIExpression(), !535)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !536
    #dbg_assign(i1 poison, !520, !DIExpression(), !536, ptr %7, !DIExpression(), !535)
  %8 = alloca %struct.Mtx44, align 4, !DIAssignID !537
    #dbg_assign(i1 poison, !521, !DIExpression(), !537, ptr %8, !DIExpression(), !535)
    #dbg_value(ptr %0, !514, !DIExpression(), !535)
    #dbg_value(ptr %1, !515, !DIExpression(), !535)
    #dbg_value(ptr %2, !516, !DIExpression(), !535)
    #dbg_value(float %3, !517, !DIExpression(), !535)
    #dbg_value(float %4, !518, !DIExpression(), !535)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !538
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !539
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !540
  %9 = tail call i32 @Battle_IsSplitScreen() #9, !dbg !541
  %10 = icmp eq i32 %9, 0, !dbg !543
  br i1 %10, label %11, label %66, !dbg !544

11:                                               ; preds = %5
  %12 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !545
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !546
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !547
  call void @Mtx_InverseRT(ptr noundef nonnull %8, ptr noundef %14) #9, !dbg !548
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !549
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %0, ptr noundef nonnull %15) #9, !dbg !550
  %16 = call float @Vec3_Length(ptr noundef nonnull %6) #9, !dbg !551
    #dbg_value(float %16, !528, !DIExpression(), !535)
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !552
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %17) #9, !dbg !553
  %18 = load float, ptr %6, align 4, !dbg !554
  %19 = call float @llvm.fabs.f32(float %18), !dbg !556
  %20 = fcmp olt float %19, 0x3F50624DC0000000, !dbg !557
  br i1 %20, label %21, label %26, !dbg !558

21:                                               ; preds = %11
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !559
  %23 = load float, ptr %22, align 4, !dbg !559
  %24 = call float @llvm.fabs.f32(float %23), !dbg !560
  %25 = fcmp olt float %24, 0x3F50624DC0000000, !dbg !561
  br i1 %25, label %45, label %26, !dbg !562

26:                                               ; preds = %21, %11
  %27 = load float, ptr %7, align 4, !dbg !563
  %28 = call float @llvm.fabs.f32(float %27), !dbg !565
  %29 = fcmp olt float %28, 0x3F50624DC0000000, !dbg !566
  br i1 %29, label %30, label %35, !dbg !567

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !568
  %32 = load float, ptr %31, align 4, !dbg !568
  %33 = call float @llvm.fabs.f32(float %32), !dbg !569
  %34 = fcmp olt float %33, 0x3F50624DC0000000, !dbg !570
  br i1 %34, label %45, label %35, !dbg !571

35:                                               ; preds = %30, %26
  %36 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !572
  %37 = load float, ptr %36, align 4, !dbg !572
  %38 = call float @Port_atan2f(float noundef %18, float noundef %37) #9, !dbg !574
    #dbg_value(float %38, !529, !DIExpression(), !535)
  %39 = load float, ptr %7, align 4, !dbg !575
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !576
  %41 = load float, ptr %40, align 4, !dbg !576
  %42 = call float @Port_atan2f(float noundef %39, float noundef %41) #9, !dbg !577
  %43 = fsub float %38, %42, !dbg !578
  %44 = call float @BtlUtil_WrapAngle(float noundef %43) #9, !dbg !579
    #dbg_value(float %44, !529, !DIExpression(), !535)
  br label %45

45:                                               ; preds = %30, %21, %35
  %46 = phi float [ %44, %35 ], [ 0.000000e+00, %21 ], [ 0.000000e+00, %30 ], !dbg !580
    #dbg_value(float %46, !529, !DIExpression(), !535)
  %47 = fsub float %16, %3, !dbg !581
  %48 = fsub float %4, %3, !dbg !582
  %49 = fdiv float %47, %48, !dbg !583
  %50 = fsub float 1.000000e+00, %49, !dbg !584
  %51 = fmul float %50, 1.280000e+02, !dbg !585
  %52 = fptosi float %51 to i32, !dbg !586
  %53 = call i32 @BtlUtil_Clamp(i32 noundef %52, i32 noundef 0, i32 noundef 128) #9, !dbg !587
    #dbg_value(i32 %53, !530, !DIExpression(), !535)
  %54 = call float @Mathf_Sin(float noundef %46) #9, !dbg !588
  %55 = fmul float %54, 6.400000e+01, !dbg !589
    #dbg_value(float %55, !532, !DIExpression(), !590)
  %56 = fptosi float %55 to i32, !dbg !591
  %57 = call i32 @BtlUtil_Clamp(i32 noundef %56, i32 noundef -64, i32 noundef 64) #9, !dbg !592
    #dbg_value(i32 %57, !531, !DIExpression(), !535)
  %58 = call i32 @Battle_GetMode() #9, !dbg !593
  %59 = icmp eq i32 %58, 1, !dbg !595
  br i1 %59, label %60, label %66, !dbg !596

60:                                               ; preds = %45
  %61 = call i32 @BtlScript_IsTextShown() #9, !dbg !597
  %62 = icmp eq i32 %61, 0, !dbg !600
  br i1 %62, label %66, label %63, !dbg !601

63:                                               ; preds = %60
  %64 = add nsw i32 %53, -32, !dbg !602
  %65 = call i32 @BtlUtil_Max(i32 noundef %64, i32 noundef 0) #9, !dbg !604
    #dbg_value(i32 %65, !530, !DIExpression(), !535)
  br label %66, !dbg !605

66:                                               ; preds = %45, %63, %60, %5
  %67 = phi i32 [ 64, %5 ], [ %65, %63 ], [ %53, %60 ], [ %53, %45 ], !dbg !535
  %68 = phi i32 [ 0, %5 ], [ %57, %63 ], [ %57, %60 ], [ %57, %45 ], !dbg !535
  store i32 %67, ptr %1, align 4, !dbg !535
  store i32 %68, ptr %2, align 4, !dbg !535
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !606
  ret void, !dbg !607
}

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !611 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !615 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !618 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #5

; Function Attrs: noimplicitfloat
declare !dbg !621 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !624 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !627 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !629 dso_local i32 @Battle_GetMode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !630 dso_local i32 @BtlScript_IsTextShown() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local i32 @BtlUtil_Max(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_Init() local_unnamed_addr #1 !dbg !634 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !651
    #dbg_value(ptr addrspace(271) %1, !638, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !652)
    #dbg_value(i32 0, !639, !DIExpression(), !652)
    #dbg_value(ptr addrspace(271) %1, !641, !DIExpression(DW_OP_plus_uconst, 176, DW_OP_stack_value), !653)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 189, !dbg !654
  store i8 -1, ptr addrspace(271) %2, align 1, !dbg !655
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184, !dbg !656
  store i32 255, ptr addrspace(271) %3, align 4, !dbg !657
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 188, !dbg !658
  store i8 -1, ptr addrspace(271) %4, align 4, !dbg !659
    #dbg_value(i32 1, !639, !DIExpression(), !652)
    #dbg_value(ptr addrspace(271) %1, !641, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !653)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 221, !dbg !654
  store i8 -1, ptr addrspace(271) %5, align 1, !dbg !660
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 216, !dbg !656
  store i32 255, ptr addrspace(271) %6, align 4, !dbg !661
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 220, !dbg !658
  store i8 -1, ptr addrspace(271) %7, align 4, !dbg !662
    #dbg_value(i32 2, !639, !DIExpression(), !652)
    #dbg_value(ptr addrspace(271) %1, !641, !DIExpression(DW_OP_plus_uconst, 240, DW_OP_stack_value), !653)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 253, !dbg !654
  store i8 -1, ptr addrspace(271) %8, align 1, !dbg !663
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 248, !dbg !656
  store i32 255, ptr addrspace(271) %9, align 4, !dbg !664
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 252, !dbg !658
  store i8 -1, ptr addrspace(271) %10, align 4, !dbg !665
    #dbg_value(i32 3, !639, !DIExpression(), !652)
    #dbg_value(ptr addrspace(271) %1, !641, !DIExpression(DW_OP_plus_uconst, 272, DW_OP_stack_value), !653)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 285, !dbg !654
  store i8 -1, ptr addrspace(271) %11, align 1, !dbg !666
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 280, !dbg !656
  store i32 255, ptr addrspace(271) %12, align 4, !dbg !667
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 284, !dbg !658
  store i8 -1, ptr addrspace(271) %13, align 4, !dbg !668
    #dbg_value(i32 0, !639, !DIExpression(), !652)
  %14 = tail call i32 @BtlChar_GetCount() #9, !dbg !669
  %15 = icmp sgt i32 %14, 0, !dbg !670
  br i1 %15, label %16, label %43, !dbg !671

16:                                               ; preds = %0, %30
  %17 = phi i32 [ %40, %30 ], [ 0, %0 ]
    #dbg_value(i32 %17, !639, !DIExpression(), !652)
  %18 = tail call ptr @BtlChar_Get(i32 noundef %17) #9, !dbg !672
    #dbg_value(ptr addrspace(271) poison, !645, !DIExpression(), !673)
    #dbg_value(ptr %18, !144, !DIExpression(), !674)
  %19 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !676
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !677
  br i1 %20, label %30, label %21, !dbg !678

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !679
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !679
  %24 = load i32, ptr %18, align 8, !dbg !680
  %25 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %23, i32 %24, !dbg !681
    #dbg_value(ptr addrspace(271) %25, !648, !DIExpression(), !673)
    #dbg_value(ptr %18, !159, !DIExpression(), !682)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !684
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !684
  %28 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %27, i32 %24, !dbg !685
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !686
  br label %30, !dbg !687

30:                                               ; preds = %16, %21
  %31 = phi ptr addrspace(271) [ %25, %21 ], [ addrspacecast (ptr null to ptr addrspace(271)), %16 ]
  %32 = phi ptr [ %29, %21 ], [ null, %16 ], !dbg !682
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !688
    #dbg_value(ptr addrspace(271) %33, !650, !DIExpression(), !673)
    #dbg_value(i32 0, !640, !DIExpression(), !652)
  store i32 -1, ptr addrspace(271) %31, align 4, !dbg !689
  store i32 -1, ptr addrspace(271) %33, align 4, !dbg !692
    #dbg_value(i32 1, !640, !DIExpression(), !652)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !693
  store i32 -1, ptr addrspace(271) %34, align 4, !dbg !694
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !695
  store i32 -1, ptr addrspace(271) %35, align 4, !dbg !696
    #dbg_value(i32 2, !640, !DIExpression(), !652)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !693
  store i32 -1, ptr addrspace(271) %36, align 4, !dbg !697
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !695
  store i32 -1, ptr addrspace(271) %37, align 4, !dbg !698
    #dbg_value(i32 3, !640, !DIExpression(), !652)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !693
  store i32 -1, ptr addrspace(271) %38, align 4, !dbg !699
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 36, !dbg !695
  store i32 -1, ptr addrspace(271) %39, align 4, !dbg !700
    #dbg_value(i32 4, !640, !DIExpression(), !652)
  %40 = add nuw nsw i32 %17, 1, !dbg !701
    #dbg_value(i32 %40, !639, !DIExpression(), !652)
  %41 = tail call i32 @BtlChar_GetCount() #9, !dbg !669
  %42 = icmp slt i32 %40, %41, !dbg !702
  br i1 %42, label %16, label %43, !dbg !703, !llvm.loop !704

43:                                               ; preds = %30, %0
  ret void, !dbg !707
}

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlCharSnd_ClearRequests() local_unnamed_addr #6 !dbg !709 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !716
    #dbg_value(ptr addrspace(271) %1, !711, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !717)
    #dbg_value(i32 0, !712, !DIExpression(), !717)
    #dbg_value(i32 0, !712, !DIExpression(), !717)
    #dbg_value(ptr addrspace(271) %1, !713, !DIExpression(DW_OP_plus_uconst, 176, DW_OP_stack_value), !718)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 189, !dbg !719
  store i8 -1, ptr addrspace(271) %2, align 1, !dbg !720
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184, !dbg !721
  store i32 255, ptr addrspace(271) %3, align 4, !dbg !722
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 188, !dbg !723
  store i8 -1, ptr addrspace(271) %4, align 4, !dbg !724
    #dbg_value(i32 1, !712, !DIExpression(), !717)
    #dbg_value(ptr addrspace(271) %1, !713, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !718)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 221, !dbg !719
  store i8 -1, ptr addrspace(271) %5, align 1, !dbg !725
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 216, !dbg !721
  store i32 255, ptr addrspace(271) %6, align 4, !dbg !726
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 220, !dbg !723
  store i8 -1, ptr addrspace(271) %7, align 4, !dbg !727
    #dbg_value(i32 2, !712, !DIExpression(), !717)
    #dbg_value(ptr addrspace(271) %1, !713, !DIExpression(DW_OP_plus_uconst, 240, DW_OP_stack_value), !718)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 253, !dbg !719
  store i8 -1, ptr addrspace(271) %8, align 1, !dbg !728
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 248, !dbg !721
  store i32 255, ptr addrspace(271) %9, align 4, !dbg !729
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 252, !dbg !723
  store i8 -1, ptr addrspace(271) %10, align 4, !dbg !730
    #dbg_value(i32 3, !712, !DIExpression(), !717)
    #dbg_value(ptr addrspace(271) %1, !713, !DIExpression(DW_OP_plus_uconst, 272, DW_OP_stack_value), !718)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 285, !dbg !719
  store i8 -1, ptr addrspace(271) %11, align 1, !dbg !731
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 280, !dbg !721
  store i32 255, ptr addrspace(271) %12, align 4, !dbg !732
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 284, !dbg !723
  store i8 -1, ptr addrspace(271) %13, align 4, !dbg !733
    #dbg_value(i32 4, !712, !DIExpression(), !717)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 288, !dbg !734
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !735
  store i32 0, ptr @sPortSndOverN, align 4, !dbg !736
  ret void, !dbg !737
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayRequests() local_unnamed_addr #1 !dbg !738 {
  %1 = alloca i32, align 4, !DIAssignID !772
    #dbg_assign(i1 poison, !745, !DIExpression(), !772, ptr %1, !DIExpression(), !773)
  %2 = alloca i32, align 4, !DIAssignID !774
    #dbg_assign(i1 poison, !746, !DIExpression(), !774, ptr %2, !DIExpression(), !773)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !775
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !776
    #dbg_value(ptr addrspace(271) %4, !740, !DIExpression(), !777)
    #dbg_value(i32 0, !741, !DIExpression(), !777)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 288
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !778
  %7 = icmp sgt i32 %6, 0, !dbg !779
  br i1 %7, label %8, label %192, !dbg !780

8:                                                ; preds = %0, %188
  %9 = phi i32 [ %189, %188 ], [ 0, %0 ]
    #dbg_value(i32 %9, !741, !DIExpression(), !777)
  %10 = getelementptr inbounds nuw %struct.BtlFlagSndReq, ptr addrspace(271) %4, i32 %9, !dbg !781
    #dbg_value(ptr addrspace(271) %10, !742, !DIExpression(), !773)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !782
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !783
    #dbg_value(i32 0, !747, !DIExpression(), !773)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !784
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !786
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !786
  %14 = tail call i8 @llvm.smax.i8(i8 %13, i8 0), !dbg !787
  %15 = zext nneg i8 %14 to i32, !dbg !787
    #dbg_value(i32 %15, !747, !DIExpression(), !773)
  %16 = tail call ptr @BtlChar_Get(i32 noundef %15) #9, !dbg !788
    #dbg_value(ptr addrspace(271) poison, !748, !DIExpression(), !773)
  %17 = tail call ptr @BtlChar_GetObj(ptr noundef %16) #9, !dbg !789
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !790
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !791
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !792
    #dbg_value(i32 %20, !749, !DIExpression(), !773)
  %21 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef %16) #9, !dbg !793
  %22 = icmp eq i32 %21, 0, !dbg !795
  %23 = select i1 %22, i32 %20, i32 86, !dbg !796
    #dbg_value(i32 %23, !749, !DIExpression(), !773)
  %24 = icmp sgt i8 %13, 1, !dbg !797
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 29
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !773
  %27 = icmp ugt i8 %26, 3
  %28 = select i1 %24, i1 %27, i1 false, !dbg !799
  br i1 %28, label %188, label %29, !dbg !799

29:                                               ; preds = %8
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 29, !dbg !800
  switch i8 %26, label %75 [
    i8 4, label %31
    i8 5, label %40
    i8 6, label %40
    i8 7, label %66
  ], !dbg !801

31:                                               ; preds = %29
  %32 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !802
  %33 = load float, ptr addrspace(271) %11, align 4, !dbg !803
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !804
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !804
  call void @BtlCharSnd_CalcVolPan(ptr noundef %32, ptr noundef nonnull %1, ptr noundef nonnull %2, float noundef %33, float noundef %35) #11, !dbg !805
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !806
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !806
  %38 = load i32, ptr %1, align 4, !dbg !807
  %39 = load i32, ptr %2, align 4, !dbg !808
  tail call void @StreamSe_Play(i32 noundef %15, i32 noundef %37, i32 noundef %38, i32 noundef %39) #9, !dbg !809
  br label %188, !dbg !810

40:                                               ; preds = %29, %29
  %41 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !811
  %42 = load float, ptr addrspace(271) %11, align 4, !dbg !812
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !813
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !813
  call void @BtlCharSnd_CalcVolPan(ptr noundef %41, ptr noundef nonnull %1, ptr noundef nonnull %2, float noundef %42, float noundef %44) #11, !dbg !814
  %45 = tail call ptr @BtlMember_GetActive(ptr noundef %16) #9, !dbg !815
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !816
    #dbg_value(ptr addrspace(271) %46, !751, !DIExpression(), !817)
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !818
  br i1 %47, label %60, label %48, !dbg !820

48:                                               ; preds = %40
  %49 = load i32, ptr addrspace(271) %46, align 4, !dbg !821
    #dbg_value(i32 %49, !822, !DIExpression(), !829)
    #dbg_value(i32 %23, !828, !DIExpression(), !829)
  %50 = add i32 %49, -234, !dbg !831
  %51 = icmp ult i32 %50, 8, !dbg !831
  %52 = trunc i32 %50 to i8, !dbg !832
  %53 = lshr i8 -77, %52, !dbg !832
  %54 = trunc i8 %53 to i1, !dbg !832
  %55 = select i1 %51, i1 %54, i1 false, !dbg !831
  br i1 %55, label %56, label %60, !dbg !831

56:                                               ; preds = %48
  %57 = zext nneg i32 %50 to i64, !dbg !831
  %58 = getelementptr inbounds nuw i32, ptr @switch.table.BtlCharSnd_PlayRequests, i64 %57, !dbg !831
  %59 = load i32, ptr %58, align 4, !dbg !831
  br label %60, !dbg !831

60:                                               ; preds = %48, %56, %40
  %61 = phi i32 [ %23, %40 ], [ %59, %56 ], [ %23, %48 ], !dbg !773
    #dbg_value(i32 %61, !749, !DIExpression(), !773)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !833
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !833
  %64 = load i32, ptr %1, align 4, !dbg !834
  %65 = load i32, ptr %2, align 4, !dbg !835
  tail call void @Voice_PlayCharaEx(i32 noundef %15, i32 noundef %61, i32 noundef %63, i32 noundef %64, i32 noundef %65) #9, !dbg !836
  br label %188, !dbg !837

66:                                               ; preds = %29
  %67 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !838
  %68 = load float, ptr addrspace(271) %11, align 4, !dbg !839
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !840
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !840
  call void @BtlCharSnd_CalcVolPan(ptr noundef %67, ptr noundef nonnull %1, ptr noundef nonnull %2, float noundef %68, float noundef %70) #11, !dbg !841
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !842
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !842
  %73 = load i32, ptr %1, align 4, !dbg !843
  %74 = load i32, ptr %2, align 4, !dbg !844
  tail call void @Voice_Play(i32 noundef %15, i32 noundef %72, i32 noundef %73, i32 noundef %74) #9, !dbg !845
  br label %188, !dbg !846

75:                                               ; preds = %29
  %76 = zext i8 %26 to i64, !dbg !847
  %77 = getelementptr inbounds nuw i32, ptr @gBtlSndBankMask, i64 %76, !dbg !847
  %78 = load i32, ptr %77, align 4, !dbg !847
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !848
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !848
  %81 = tail call i32 @Snd_IsLoopSe(i32 noundef %78, i32 noundef %80) #9, !dbg !849
  %82 = icmp eq i32 %81, 0, !dbg !850
  br i1 %82, label %150, label %83, !dbg !851

83:                                               ; preds = %75
  %84 = load i8, ptr addrspace(271) %30, align 1, !dbg !852
  %85 = zext i8 %84 to i32, !dbg !853
  %86 = load i32, ptr addrspace(271) %79, align 4, !dbg !854
  %87 = tail call i32 @BtlCharSnd_IsLoopPlaying(i32 noundef %15, i32 noundef %85, i32 noundef %86) #11, !dbg !855
  %88 = icmp eq i32 %87, 0, !dbg !856
  br i1 %88, label %89, label %188, !dbg !857

89:                                               ; preds = %83
  %90 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !858
  %91 = load float, ptr addrspace(271) %11, align 4, !dbg !859
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !860
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !860
  call void @BtlCharSnd_CalcVolPan(ptr noundef %90, ptr noundef nonnull %1, ptr noundef nonnull %2, float noundef %91, float noundef %93) #11, !dbg !861
  %94 = load i8, ptr addrspace(271) %30, align 1, !dbg !862
  %95 = zext i8 %94 to i64, !dbg !863
  %96 = getelementptr inbounds nuw i32, ptr @gBtlSndBankMask, i64 %95, !dbg !863
  %97 = load i32, ptr %96, align 4, !dbg !863
  %98 = load i32, ptr addrspace(271) %79, align 4, !dbg !864
  %99 = load i32, ptr %1, align 4, !dbg !865
  %100 = load i32, ptr %2, align 4, !dbg !866
  %101 = tail call i32 @Snd_PlaySeEx(i32 noundef %97, i32 noundef %98, i32 noundef %99, i32 noundef %100, i32 noundef 0) #9, !dbg !867
    #dbg_value(i32 %101, !750, !DIExpression(), !773)
  %102 = load i32, ptr addrspace(271) %79, align 4, !dbg !868
    #dbg_value(i32 %102, !755, !DIExpression(), !869)
  %103 = load i8, ptr addrspace(271) %30, align 1, !dbg !870
    #dbg_value(i8 %103, !761, !DIExpression(), !869)
    #dbg_value(i32 %15, !762, !DIExpression(), !869)
    #dbg_value(i32 %101, !763, !DIExpression(), !869)
    #dbg_value(ptr %16, !159, !DIExpression(), !871)
  %104 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !873
  %105 = icmp eq ptr addrspace(271) %104, null, !dbg !874
  br i1 %105, label %112, label %106, !dbg !875

106:                                              ; preds = %89
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 12, !dbg !876
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !876
  %109 = load i32, ptr %16, align 8, !dbg !877
  %110 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %108, i32 %109, !dbg !878
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !879
  br label %112, !dbg !880

112:                                              ; preds = %89, %106
  %113 = phi ptr [ %111, %106 ], [ null, %89 ], !dbg !871
    #dbg_value(ptr %113, !764, !DIExpression(), !869)
    #dbg_value(ptr %113, !382, !DIExpression(), !881)
    #dbg_value(i32 %101, !383, !DIExpression(), !881)
    #dbg_value(i32 %15, !384, !DIExpression(), !881)
    #dbg_value(i8 %103, !385, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !881)
    #dbg_value(i32 %102, !386, !DIExpression(), !881)
    #dbg_value(i32 0, !387, !DIExpression(), !881)
  %114 = tail call ptr @BtlChar_Get(i32 noundef %15) #9, !dbg !883
  %115 = icmp eq ptr %114, null, !dbg !884
  br i1 %115, label %188, label %116, !dbg !885

116:                                              ; preds = %112
  %117 = getelementptr inbounds nuw i8, ptr %113, i64 48
  %118 = load i32, ptr %117, align 4
    #dbg_value(i32 0, !388, !DIExpression(), !881)
  %119 = srem i32 %118, 4, !dbg !886
    #dbg_value(i32 %119, !389, !DIExpression(), !887)
  %120 = sext i32 %119 to i64, !dbg !888
  %121 = getelementptr inbounds %struct.BtlFlagSound, ptr %113, i64 %120, !dbg !888
  %122 = load i32, ptr %121, align 4, !dbg !889
  %123 = icmp slt i32 %122, 0, !dbg !890
    #dbg_value(i32 0, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !881)
  %124 = add nsw i32 %118, 1, !dbg !887
  %125 = srem i32 %124, 4, !dbg !887
  br i1 %123, label %145, label %126, !dbg !891

126:                                              ; preds = %116
    #dbg_value(i32 1, !388, !DIExpression(), !881)
    #dbg_value(i32 %125, !389, !DIExpression(), !887)
  %127 = sext i32 %125 to i64, !dbg !888
  %128 = getelementptr inbounds %struct.BtlFlagSound, ptr %113, i64 %127, !dbg !888
  %129 = load i32, ptr %128, align 4, !dbg !889
  %130 = icmp slt i32 %129, 0, !dbg !892
    #dbg_value(i32 1, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !881)
  br i1 %130, label %145, label %131, !dbg !893

131:                                              ; preds = %126
    #dbg_value(i32 2, !388, !DIExpression(), !881)
  %132 = add nsw i32 %118, 2, !dbg !894
  %133 = srem i32 %132, 4, !dbg !895
    #dbg_value(i32 %133, !389, !DIExpression(), !887)
  %134 = sext i32 %133 to i64, !dbg !888
  %135 = getelementptr inbounds %struct.BtlFlagSound, ptr %113, i64 %134, !dbg !888
  %136 = load i32, ptr %135, align 4, !dbg !889
  %137 = icmp slt i32 %136, 0, !dbg !896
    #dbg_value(i32 2, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !881)
  br i1 %137, label %145, label %138, !dbg !897

138:                                              ; preds = %131
    #dbg_value(i32 3, !388, !DIExpression(), !881)
  %139 = add nsw i32 %118, 3, !dbg !894
  %140 = srem i32 %139, 4, !dbg !898
    #dbg_value(i32 %140, !389, !DIExpression(), !887)
  %141 = sext i32 %140 to i64, !dbg !888
  %142 = getelementptr inbounds %struct.BtlFlagSound, ptr %113, i64 %141, !dbg !888
  %143 = load i32, ptr %142, align 4, !dbg !889
  %144 = icmp slt i32 %143, 0, !dbg !899
    #dbg_value(i32 3, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !881)
  br i1 %144, label %145, label %188, !dbg !900

145:                                              ; preds = %138, %131, %126, %116
  %146 = phi ptr [ %128, %126 ], [ %142, %138 ], [ %135, %131 ], [ %121, %116 ], !dbg !888
  store i32 %101, ptr %146, align 4, !dbg !901
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 8, !dbg !902
  store i8 %103, ptr %147, align 4, !dbg !903
  %148 = and i32 %102, 255, !dbg !904
  %149 = getelementptr inbounds nuw i8, ptr %146, i64 4, !dbg !905
  store i32 %148, ptr %149, align 4, !dbg !906
  store i32 %125, ptr %117, align 4, !dbg !907
  br label %188

150:                                              ; preds = %75
  %151 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !908
  %152 = load float, ptr addrspace(271) %11, align 4, !dbg !909
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !910
  %154 = load float, ptr addrspace(271) %153, align 4, !dbg !910
  call void @BtlCharSnd_CalcVolPan(ptr noundef %151, ptr noundef nonnull %1, ptr noundef nonnull %2, float noundef %152, float noundef %154) #11, !dbg !911
  %155 = load i8, ptr addrspace(271) %30, align 1, !dbg !912
  %156 = zext i8 %155 to i64, !dbg !913
  %157 = getelementptr inbounds nuw i32, ptr @gBtlSndBankMask, i64 %156, !dbg !913
  %158 = load i32, ptr %157, align 4, !dbg !913
  %159 = load i32, ptr addrspace(271) %79, align 4, !dbg !914
  %160 = load i32, ptr %1, align 4, !dbg !915
  %161 = load i32, ptr %2, align 4, !dbg !916
  %162 = tail call i32 @Snd_PlaySeEx(i32 noundef %158, i32 noundef %159, i32 noundef %160, i32 noundef %161, i32 noundef 0) #9, !dbg !917
    #dbg_value(i32 %162, !750, !DIExpression(), !773)
  %163 = load i32, ptr addrspace(271) %79, align 4, !dbg !918
    #dbg_value(i32 %163, !765, !DIExpression(), !919)
  %164 = load i8, ptr addrspace(271) %30, align 1, !dbg !920
    #dbg_value(i8 %164, !768, !DIExpression(), !919)
    #dbg_value(i32 %15, !769, !DIExpression(), !919)
    #dbg_value(i32 %162, !770, !DIExpression(), !919)
    #dbg_value(ptr %16, !144, !DIExpression(), !921)
  %165 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !923
  %166 = icmp eq ptr addrspace(271) %165, null, !dbg !924
  br i1 %166, label %173, label %167, !dbg !925

167:                                              ; preds = %150
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 8, !dbg !926
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !926
  %170 = load i32, ptr %16, align 8, !dbg !927
  %171 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %169, i32 %170, !dbg !928
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !929
  br label %173, !dbg !930

173:                                              ; preds = %150, %167
  %174 = phi ptr [ %172, %167 ], [ null, %150 ], !dbg !921
    #dbg_value(ptr %174, !771, !DIExpression(), !919)
    #dbg_value(ptr %174, !382, !DIExpression(), !931)
    #dbg_value(i32 %162, !383, !DIExpression(), !931)
    #dbg_value(i32 %15, !384, !DIExpression(), !931)
    #dbg_value(i8 %164, !385, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !931)
    #dbg_value(i32 %163, !386, !DIExpression(), !931)
    #dbg_value(i32 1, !387, !DIExpression(), !931)
  %175 = tail call ptr @BtlChar_Get(i32 noundef %15) #9, !dbg !933
  %176 = icmp eq ptr %175, null, !dbg !934
  br i1 %176, label %188, label %177, !dbg !935

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i8, ptr %174, i64 48
  %179 = load i32, ptr %178, align 4
    #dbg_value(i32 0, !388, !DIExpression(), !931)
  %180 = srem i32 %179, 4, !dbg !936
    #dbg_value(i32 %180, !389, !DIExpression(), !937)
  %181 = sext i32 %180 to i64, !dbg !938
  %182 = getelementptr inbounds %struct.BtlFlagSound, ptr %174, i64 %181, !dbg !938
    #dbg_value(i32 0, !388, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !931)
  %183 = add nsw i32 %179, 1, !dbg !937
  %184 = srem i32 %183, 4, !dbg !937
  store i32 %162, ptr %182, align 4, !dbg !939
  %185 = getelementptr inbounds nuw i8, ptr %182, i64 8, !dbg !940
  store i8 %164, ptr %185, align 4, !dbg !941
  %186 = and i32 %163, 255, !dbg !942
  %187 = getelementptr inbounds nuw i8, ptr %182, i64 4, !dbg !943
  store i32 %186, ptr %187, align 4, !dbg !944
  store i32 %184, ptr %178, align 4, !dbg !945
  br label %188

188:                                              ; preds = %8, %177, %173, %145, %138, %112, %31, %60, %66, %83
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !946
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !946
  %189 = add nuw nsw i32 %9, 1, !dbg !947
    #dbg_value(i32 %189, !741, !DIExpression(), !777)
  %190 = load i32, ptr addrspace(271) %5, align 4, !dbg !778
  %191 = icmp slt i32 %189, %190, !dbg !948
  br i1 %191, label %8, label %192, !dbg !949, !llvm.loop !950

192:                                              ; preds = %188, %0
  %193 = tail call ptr @BtlChar_Get(i32 noundef 0) #9, !dbg !953
  tail call void @BtlCharSnd_StopUnrequestedLoops(ptr noundef %193) #11, !dbg !954
  %194 = tail call ptr @BtlChar_Get(i32 noundef 1) #9, !dbg !955
  tail call void @BtlCharSnd_StopUnrequestedLoops(ptr noundef %194) #11, !dbg !956
    #dbg_value(i32 2, !741, !DIExpression(), !777)
  %195 = tail call i32 @BtlChar_GetCount() #9, !dbg !957
  %196 = icmp sgt i32 %195, 2, !dbg !960
  br i1 %196, label %197, label %207, !dbg !961

197:                                              ; preds = %192, %203
  %198 = phi i32 [ %204, %203 ], [ 2, %192 ]
    #dbg_value(i32 %198, !741, !DIExpression(), !777)
  %199 = tail call ptr @BtlChar_Get(i32 noundef %198) #9, !dbg !962
  %200 = icmp eq ptr %199, null, !dbg !965
  br i1 %200, label %203, label %201, !dbg !966

201:                                              ; preds = %197
  %202 = tail call ptr @BtlChar_Get(i32 noundef %198) #9, !dbg !967
  tail call void @BtlCharSnd_StopUnrequestedLoops(ptr noundef %202) #11, !dbg !969
  br label %203, !dbg !970

203:                                              ; preds = %197, %201
  %204 = add nuw nsw i32 %198, 1, !dbg !971
    #dbg_value(i32 %204, !741, !DIExpression(), !777)
  %205 = tail call i32 @BtlChar_GetCount() #9, !dbg !957
  %206 = icmp slt i32 %204, %205, !dbg !972
  br i1 %206, label %197, label %207, !dbg !973, !llvm.loop !974

207:                                              ; preds = %203, %192
  ret void, !dbg !977
}

; Function Attrs: noimplicitfloat
declare !dbg !978 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !982 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !985 dso_local void @StreamSe_Play(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !989 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local void @Voice_PlayCharaEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local void @Voice_Play(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local i32 @Snd_IsLoopSe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1001 dso_local i32 @Snd_PlaySeEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_RequestAt(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #1 !dbg !1004 {
    #dbg_value(ptr %0, !1008, !DIExpression(), !1013)
    #dbg_value(i32 %1, !1009, !DIExpression(), !1013)
    #dbg_value(i32 %2, !1010, !DIExpression(), !1013)
    #dbg_value(float %3, !1011, !DIExpression(), !1013)
    #dbg_value(float %4, !1012, !DIExpression(), !1013)
    #dbg_value(ptr %0, !321, !DIExpression(), !1014)
    #dbg_value(i32 -1, !322, !DIExpression(), !1014)
    #dbg_value(i32 %1, !323, !DIExpression(), !1014)
    #dbg_value(float %3, !324, !DIExpression(), !1014)
    #dbg_value(float %4, !325, !DIExpression(), !1014)
    #dbg_value(i32 %2, !326, !DIExpression(), !1014)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1016
    #dbg_value(ptr addrspace(271) %6, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1014)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1017
  br i1 %7, label %35, label %8, !dbg !1018

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !1019
    #dbg_value(ptr addrspace(271) %9, !327, !DIExpression(), !1014)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !1020
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1020
  %12 = icmp sgt i32 %11, 3, !dbg !1021
    #dbg_value(i1 %12, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1014)
  %13 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %9, i32 %11, !dbg !1022
    #dbg_value(ptr addrspace(271) %13, !328, !DIExpression(), !1014)
  %14 = load i32, ptr @sPortSndOverN, align 4
  %15 = icmp slt i32 %14, 32
  %16 = select i1 %12, i1 %15, i1 false, !dbg !1023
  br i1 %16, label %17, label %24, !dbg !1023

17:                                               ; preds = %8
  %18 = sext i32 %14 to i64, !dbg !1024
  %19 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %18, !dbg !1024
  store i32 -1, ptr %19, align 4, !dbg !1025
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !1026
  store i32 %1, ptr %20, align 4, !dbg !1027
  %21 = and i32 %2, 255, !dbg !1028
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !1029
  store i32 %21, ptr %22, align 4, !dbg !1030
  %23 = add nsw i32 %14, 1, !dbg !1031
  store i32 %23, ptr @sPortSndOverN, align 4, !dbg !1032
  br label %35, !dbg !1033

24:                                               ; preds = %8
  br i1 %12, label %35, label %25, !dbg !1033

25:                                               ; preds = %24
  %26 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1034
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef %0) #9, !dbg !1035
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !1036
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !1037
  store i8 -1, ptr addrspace(271) %28, align 4, !dbg !1038
  %29 = trunc i32 %1 to i8, !dbg !1039
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 29, !dbg !1040
  store i8 %29, ptr addrspace(271) %30, align 1, !dbg !1041
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !1042
  store i32 %2, ptr addrspace(271) %31, align 4, !dbg !1043
  store float %3, ptr addrspace(271) %27, align 4, !dbg !1044
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !1045
  store float %4, ptr addrspace(271) %32, align 4, !dbg !1046
  %33 = load i32, ptr addrspace(271) %10, align 4, !dbg !1047
  %34 = add nsw i32 %33, 1, !dbg !1048
  store i32 %34, ptr addrspace(271) %10, align 4, !dbg !1049
  br label %35, !dbg !1050

35:                                               ; preds = %5, %17, %24, %25
  ret void, !dbg !1051
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayCommon(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1052 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1059
    #dbg_assign(i1 poison, !1058, !DIExpression(), !1059, ptr %3, !DIExpression(), !1060)
    #dbg_value(ptr %0, !1056, !DIExpression(), !1060)
    #dbg_value(i32 %1, !1057, !DIExpression(), !1060)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1061
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1062
  %5 = load i32, ptr %4, align 4, !dbg !1062
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !1063
  %6 = load i32, ptr %0, align 8, !dbg !1064
    #dbg_value(ptr %3, !321, !DIExpression(), !1065)
    #dbg_value(i32 %6, !322, !DIExpression(), !1065)
    #dbg_value(i32 0, !323, !DIExpression(), !1065)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1065)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1065)
    #dbg_value(i32 %1, !326, !DIExpression(), !1065)
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1067
    #dbg_value(ptr addrspace(271) %7, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1065)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1068
  br i1 %8, label %36, label %9, !dbg !1069

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !1070
    #dbg_value(ptr addrspace(271) %10, !327, !DIExpression(), !1065)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !1071
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1071
  %13 = icmp sgt i32 %12, 3, !dbg !1072
    #dbg_value(i1 %13, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1065)
  %14 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %10, i32 %12, !dbg !1073
    #dbg_value(ptr addrspace(271) %14, !328, !DIExpression(), !1065)
  %15 = load i32, ptr @sPortSndOverN, align 4
  %16 = icmp slt i32 %15, 32
  %17 = select i1 %13, i1 %16, i1 false, !dbg !1074
  br i1 %17, label %18, label %25, !dbg !1074

18:                                               ; preds = %9
  %19 = sext i32 %15 to i64, !dbg !1075
  %20 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %19, !dbg !1075
  store i32 %6, ptr %20, align 4, !dbg !1076
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !1077
  store i32 0, ptr %21, align 4, !dbg !1078
  %22 = and i32 %1, 255, !dbg !1079
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !1080
  store i32 %22, ptr %23, align 4, !dbg !1081
  %24 = add nsw i32 %15, 1, !dbg !1082
  store i32 %24, ptr @sPortSndOverN, align 4, !dbg !1083
  br label %36, !dbg !1084

25:                                               ; preds = %9
  br i1 %13, label %36, label %26, !dbg !1084

26:                                               ; preds = %25
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1085
  call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %3) #9, !dbg !1086
  %28 = trunc i32 %6 to i8, !dbg !1087
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1088
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !1089
  store i8 %28, ptr addrspace(271) %30, align 4, !dbg !1090
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 29, !dbg !1091
  store i8 0, ptr addrspace(271) %31, align 1, !dbg !1092
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !1093
  store i32 %1, ptr addrspace(271) %32, align 4, !dbg !1094
  store float 2.000000e+02, ptr addrspace(271) %29, align 4, !dbg !1095
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !1096
  store float 1.500000e+03, ptr addrspace(271) %33, align 4, !dbg !1097
  %34 = load i32, ptr addrspace(271) %11, align 4, !dbg !1098
  %35 = add nsw i32 %34, 1, !dbg !1099
  store i32 %35, ptr addrspace(271) %11, align 4, !dbg !1100
  br label %36, !dbg !1101

36:                                               ; preds = %2, %18, %25, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1102
  ret void, !dbg !1103
}

; Function Attrs: noimplicitfloat
declare !dbg !1104 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayCommonFar(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1107 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1112
    #dbg_assign(i1 poison, !1111, !DIExpression(), !1112, ptr %3, !DIExpression(), !1113)
    #dbg_value(ptr %0, !1109, !DIExpression(), !1113)
    #dbg_value(i32 %1, !1110, !DIExpression(), !1113)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1114
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1115
  %5 = load i32, ptr %4, align 4, !dbg !1115
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !1116
  %6 = load i32, ptr %0, align 8, !dbg !1117
    #dbg_value(ptr %3, !321, !DIExpression(), !1118)
    #dbg_value(i32 %6, !322, !DIExpression(), !1118)
    #dbg_value(i32 0, !323, !DIExpression(), !1118)
    #dbg_value(float 1.000000e+05, !324, !DIExpression(), !1118)
    #dbg_value(float 1.000000e+05, !325, !DIExpression(), !1118)
    #dbg_value(i32 %1, !326, !DIExpression(), !1118)
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1120
    #dbg_value(ptr addrspace(271) %7, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1118)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1121
  br i1 %8, label %36, label %9, !dbg !1122

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !1123
    #dbg_value(ptr addrspace(271) %10, !327, !DIExpression(), !1118)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !1124
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1124
  %13 = icmp sgt i32 %12, 3, !dbg !1125
    #dbg_value(i1 %13, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1118)
  %14 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %10, i32 %12, !dbg !1126
    #dbg_value(ptr addrspace(271) %14, !328, !DIExpression(), !1118)
  %15 = load i32, ptr @sPortSndOverN, align 4
  %16 = icmp slt i32 %15, 32
  %17 = select i1 %13, i1 %16, i1 false, !dbg !1127
  br i1 %17, label %18, label %25, !dbg !1127

18:                                               ; preds = %9
  %19 = sext i32 %15 to i64, !dbg !1128
  %20 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %19, !dbg !1128
  store i32 %6, ptr %20, align 4, !dbg !1129
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !1130
  store i32 0, ptr %21, align 4, !dbg !1131
  %22 = and i32 %1, 255, !dbg !1132
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !1133
  store i32 %22, ptr %23, align 4, !dbg !1134
  %24 = add nsw i32 %15, 1, !dbg !1135
  store i32 %24, ptr @sPortSndOverN, align 4, !dbg !1136
  br label %36, !dbg !1137

25:                                               ; preds = %9
  br i1 %13, label %36, label %26, !dbg !1137

26:                                               ; preds = %25
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1138
  call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %3) #9, !dbg !1139
  %28 = trunc i32 %6 to i8, !dbg !1140
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1141
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !1142
  store i8 %28, ptr addrspace(271) %30, align 4, !dbg !1143
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 29, !dbg !1144
  store i8 0, ptr addrspace(271) %31, align 1, !dbg !1145
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !1146
  store i32 %1, ptr addrspace(271) %32, align 4, !dbg !1147
  store float 1.000000e+05, ptr addrspace(271) %29, align 4, !dbg !1148
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !1149
  store float 1.000000e+05, ptr addrspace(271) %33, align 4, !dbg !1150
  %34 = load i32, ptr addrspace(271) %11, align 4, !dbg !1151
  %35 = add nsw i32 %34, 1, !dbg !1152
  store i32 %35, ptr addrspace(271) %11, align 4, !dbg !1153
  br label %36, !dbg !1154

36:                                               ; preds = %2, %18, %25, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1155
  ret void, !dbg !1156
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayBank8(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1157 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1162
    #dbg_assign(i1 poison, !1161, !DIExpression(), !1162, ptr %3, !DIExpression(), !1163)
    #dbg_value(ptr %0, !1159, !DIExpression(), !1163)
    #dbg_value(i32 %1, !1160, !DIExpression(), !1163)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1164
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1165
  %5 = load i32, ptr %4, align 4, !dbg !1165
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !1166
  %6 = load i32, ptr %0, align 8, !dbg !1167
    #dbg_value(ptr %3, !321, !DIExpression(), !1168)
    #dbg_value(i32 %6, !322, !DIExpression(), !1168)
    #dbg_value(i32 1, !323, !DIExpression(), !1168)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1168)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1168)
    #dbg_value(i32 %1, !326, !DIExpression(), !1168)
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1170
    #dbg_value(ptr addrspace(271) %7, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1168)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1171
  br i1 %8, label %36, label %9, !dbg !1172

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !1173
    #dbg_value(ptr addrspace(271) %10, !327, !DIExpression(), !1168)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !1174
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1174
  %13 = icmp sgt i32 %12, 3, !dbg !1175
    #dbg_value(i1 %13, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1168)
  %14 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %10, i32 %12, !dbg !1176
    #dbg_value(ptr addrspace(271) %14, !328, !DIExpression(), !1168)
  %15 = load i32, ptr @sPortSndOverN, align 4
  %16 = icmp slt i32 %15, 32
  %17 = select i1 %13, i1 %16, i1 false, !dbg !1177
  br i1 %17, label %18, label %25, !dbg !1177

18:                                               ; preds = %9
  %19 = sext i32 %15 to i64, !dbg !1178
  %20 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %19, !dbg !1178
  store i32 %6, ptr %20, align 4, !dbg !1179
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !1180
  store i32 1, ptr %21, align 4, !dbg !1181
  %22 = and i32 %1, 255, !dbg !1182
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !1183
  store i32 %22, ptr %23, align 4, !dbg !1184
  %24 = add nsw i32 %15, 1, !dbg !1185
  store i32 %24, ptr @sPortSndOverN, align 4, !dbg !1186
  br label %36, !dbg !1187

25:                                               ; preds = %9
  br i1 %13, label %36, label %26, !dbg !1187

26:                                               ; preds = %25
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1188
  call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %3) #9, !dbg !1189
  %28 = trunc i32 %6 to i8, !dbg !1190
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1191
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !1192
  store i8 %28, ptr addrspace(271) %30, align 4, !dbg !1193
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 29, !dbg !1194
  store i8 1, ptr addrspace(271) %31, align 1, !dbg !1195
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !1196
  store i32 %1, ptr addrspace(271) %32, align 4, !dbg !1197
  store float 2.000000e+02, ptr addrspace(271) %29, align 4, !dbg !1198
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !1199
  store float 1.500000e+03, ptr addrspace(271) %33, align 4, !dbg !1200
  %34 = load i32, ptr addrspace(271) %11, align 4, !dbg !1201
  %35 = add nsw i32 %34, 1, !dbg !1202
  store i32 %35, ptr addrspace(271) %11, align 4, !dbg !1203
  br label %36, !dbg !1204

36:                                               ; preds = %2, %18, %25, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1205
  ret void, !dbg !1206
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayOwn(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1207 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1212
    #dbg_assign(i1 poison, !1211, !DIExpression(), !1212, ptr %3, !DIExpression(), !1213)
    #dbg_value(ptr %0, !1209, !DIExpression(), !1213)
    #dbg_value(i32 %1, !1210, !DIExpression(), !1213)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1214
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1215
  %5 = load i32, ptr %4, align 4, !dbg !1215
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 48, ptr noundef nonnull %3) #9, !dbg !1216
  %6 = load i32, ptr %0, align 8, !dbg !1217
  %7 = add nsw i32 %6, 2, !dbg !1218
    #dbg_value(ptr %3, !321, !DIExpression(), !1219)
    #dbg_value(i32 %6, !322, !DIExpression(), !1219)
    #dbg_value(i32 %7, !323, !DIExpression(), !1219)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1219)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1219)
    #dbg_value(i32 %1, !326, !DIExpression(), !1219)
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1221
    #dbg_value(ptr addrspace(271) %8, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1219)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1222
  br i1 %9, label %38, label %10, !dbg !1223

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !1224
    #dbg_value(ptr addrspace(271) %11, !327, !DIExpression(), !1219)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 288, !dbg !1225
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1225
  %14 = icmp sgt i32 %13, 3, !dbg !1226
    #dbg_value(i1 %14, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1219)
  %15 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %11, i32 %13, !dbg !1227
    #dbg_value(ptr addrspace(271) %15, !328, !DIExpression(), !1219)
  %16 = load i32, ptr @sPortSndOverN, align 4
  %17 = icmp slt i32 %16, 32
  %18 = select i1 %14, i1 %17, i1 false, !dbg !1228
  br i1 %18, label %19, label %26, !dbg !1228

19:                                               ; preds = %10
  %20 = sext i32 %16 to i64, !dbg !1229
  %21 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %20, !dbg !1229
  store i32 %6, ptr %21, align 4, !dbg !1230
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !1231
  store i32 %7, ptr %22, align 4, !dbg !1232
  %23 = and i32 %1, 255, !dbg !1233
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !1234
  store i32 %23, ptr %24, align 4, !dbg !1235
  %25 = add nsw i32 %16, 1, !dbg !1236
  store i32 %25, ptr @sPortSndOverN, align 4, !dbg !1237
  br label %38, !dbg !1238

26:                                               ; preds = %10
  br i1 %14, label %38, label %27, !dbg !1238

27:                                               ; preds = %26
  %28 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1239
  call void @Vec4_Copy(ptr noundef %28, ptr noundef nonnull %3) #9, !dbg !1240
  %29 = trunc i32 %6 to i8, !dbg !1241
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1242
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28, !dbg !1243
  store i8 %29, ptr addrspace(271) %31, align 4, !dbg !1244
  %32 = trunc i32 %7 to i8, !dbg !1245
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 29, !dbg !1246
  store i8 %32, ptr addrspace(271) %33, align 1, !dbg !1247
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !1248
  store i32 %1, ptr addrspace(271) %34, align 4, !dbg !1249
  store float 2.000000e+02, ptr addrspace(271) %30, align 4, !dbg !1250
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !1251
  store float 1.500000e+03, ptr addrspace(271) %35, align 4, !dbg !1252
  %36 = load i32, ptr addrspace(271) %12, align 4, !dbg !1253
  %37 = add nsw i32 %36, 1, !dbg !1254
  store i32 %37, ptr addrspace(271) %12, align 4, !dbg !1255
  br label %38, !dbg !1256

38:                                               ; preds = %2, %19, %26, %27
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1257
  ret void, !dbg !1258
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayStream(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1259 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1264
    #dbg_assign(i1 poison, !1263, !DIExpression(), !1264, ptr %3, !DIExpression(), !1265)
    #dbg_value(ptr %0, !1261, !DIExpression(), !1265)
    #dbg_value(i32 %1, !1262, !DIExpression(), !1265)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1266
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1267
  %5 = load i32, ptr %4, align 4, !dbg !1267
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !1268
  %6 = load i32, ptr %0, align 8, !dbg !1269
    #dbg_value(ptr %3, !321, !DIExpression(), !1270)
    #dbg_value(i32 %6, !322, !DIExpression(), !1270)
    #dbg_value(i32 4, !323, !DIExpression(), !1270)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1270)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1270)
    #dbg_value(i32 %1, !326, !DIExpression(), !1270)
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1272
    #dbg_value(ptr addrspace(271) %7, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1270)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1273
  br i1 %8, label %36, label %9, !dbg !1274

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !1275
    #dbg_value(ptr addrspace(271) %10, !327, !DIExpression(), !1270)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !1276
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1276
  %13 = icmp sgt i32 %12, 3, !dbg !1277
    #dbg_value(i1 %13, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1270)
  %14 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %10, i32 %12, !dbg !1278
    #dbg_value(ptr addrspace(271) %14, !328, !DIExpression(), !1270)
  %15 = load i32, ptr @sPortSndOverN, align 4
  %16 = icmp slt i32 %15, 32
  %17 = select i1 %13, i1 %16, i1 false, !dbg !1279
  br i1 %17, label %18, label %25, !dbg !1279

18:                                               ; preds = %9
  %19 = sext i32 %15 to i64, !dbg !1280
  %20 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %19, !dbg !1280
  store i32 %6, ptr %20, align 4, !dbg !1281
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !1282
  store i32 4, ptr %21, align 4, !dbg !1283
  %22 = and i32 %1, 255, !dbg !1284
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !1285
  store i32 %22, ptr %23, align 4, !dbg !1286
  %24 = add nsw i32 %15, 1, !dbg !1287
  store i32 %24, ptr @sPortSndOverN, align 4, !dbg !1288
  br label %36, !dbg !1289

25:                                               ; preds = %9
  br i1 %13, label %36, label %26, !dbg !1289

26:                                               ; preds = %25
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1290
  call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %3) #9, !dbg !1291
  %28 = trunc i32 %6 to i8, !dbg !1292
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1293
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !1294
  store i8 %28, ptr addrspace(271) %30, align 4, !dbg !1295
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 29, !dbg !1296
  store i8 4, ptr addrspace(271) %31, align 1, !dbg !1297
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !1298
  store i32 %1, ptr addrspace(271) %32, align 4, !dbg !1299
  store float 2.000000e+02, ptr addrspace(271) %29, align 4, !dbg !1300
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !1301
  store float 1.500000e+03, ptr addrspace(271) %33, align 4, !dbg !1302
  %34 = load i32, ptr addrspace(271) %11, align 4, !dbg !1303
  %35 = add nsw i32 %34, 1, !dbg !1304
  store i32 %35, ptr addrspace(271) %11, align 4, !dbg !1305
  br label %36, !dbg !1306

36:                                               ; preds = %2, %18, %25, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1307
  ret void, !dbg !1308
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayVoice(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1309 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1314
    #dbg_assign(i1 poison, !1313, !DIExpression(), !1314, ptr %3, !DIExpression(), !1315)
    #dbg_value(ptr %0, !1311, !DIExpression(), !1315)
    #dbg_value(i32 %1, !1312, !DIExpression(), !1315)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1316
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1317
  %5 = load i32, ptr %4, align 4, !dbg !1317
  call void @BtlCharApi_GetNodePos(i32 noundef %5, i32 noundef 48, ptr noundef nonnull %3) #9, !dbg !1318
  %6 = load i32, ptr %0, align 8, !dbg !1319
  %7 = add nsw i32 %6, 5, !dbg !1320
    #dbg_value(ptr %3, !321, !DIExpression(), !1321)
    #dbg_value(i32 %6, !322, !DIExpression(), !1321)
    #dbg_value(i32 %7, !323, !DIExpression(), !1321)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1321)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1321)
    #dbg_value(i32 %1, !326, !DIExpression(), !1321)
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1323
    #dbg_value(ptr addrspace(271) %8, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1321)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1324
  br i1 %9, label %38, label %10, !dbg !1325

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !1326
    #dbg_value(ptr addrspace(271) %11, !327, !DIExpression(), !1321)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 288, !dbg !1327
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1327
  %14 = icmp sgt i32 %13, 3, !dbg !1328
    #dbg_value(i1 %14, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1321)
  %15 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %11, i32 %13, !dbg !1329
    #dbg_value(ptr addrspace(271) %15, !328, !DIExpression(), !1321)
  %16 = load i32, ptr @sPortSndOverN, align 4
  %17 = icmp slt i32 %16, 32
  %18 = select i1 %14, i1 %17, i1 false, !dbg !1330
  br i1 %18, label %19, label %26, !dbg !1330

19:                                               ; preds = %10
  %20 = sext i32 %16 to i64, !dbg !1331
  %21 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %20, !dbg !1331
  store i32 %6, ptr %21, align 4, !dbg !1332
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !1333
  store i32 %7, ptr %22, align 4, !dbg !1334
  %23 = and i32 %1, 255, !dbg !1335
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !1336
  store i32 %23, ptr %24, align 4, !dbg !1337
  %25 = add nsw i32 %16, 1, !dbg !1338
  store i32 %25, ptr @sPortSndOverN, align 4, !dbg !1339
  br label %38, !dbg !1340

26:                                               ; preds = %10
  br i1 %14, label %38, label %27, !dbg !1340

27:                                               ; preds = %26
  %28 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1341
  call void @Vec4_Copy(ptr noundef %28, ptr noundef nonnull %3) #9, !dbg !1342
  %29 = trunc i32 %6 to i8, !dbg !1343
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1344
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28, !dbg !1345
  store i8 %29, ptr addrspace(271) %31, align 4, !dbg !1346
  %32 = trunc i32 %7 to i8, !dbg !1347
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 29, !dbg !1348
  store i8 %32, ptr addrspace(271) %33, align 1, !dbg !1349
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !1350
  store i32 %1, ptr addrspace(271) %34, align 4, !dbg !1351
  store float 2.000000e+02, ptr addrspace(271) %30, align 4, !dbg !1352
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !1353
  store float 1.500000e+03, ptr addrspace(271) %35, align 4, !dbg !1354
  %36 = load i32, ptr addrspace(271) %12, align 4, !dbg !1355
  %37 = add nsw i32 %36, 1, !dbg !1356
  store i32 %37, ptr addrspace(271) %12, align 4, !dbg !1357
  br label %38, !dbg !1358

38:                                               ; preds = %2, %19, %26, %27
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1359
  ret void, !dbg !1360
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_PlayTechSounds(ptr noundef %0) local_unnamed_addr #1 !dbg !1361 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1369
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1370
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1371
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1372
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1373
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1374
    #dbg_value(ptr %0, !1363, !DIExpression(), !1375)
    #dbg_value(i32 -1, !1364, !DIExpression(), !1375)
    #dbg_value(i32 -1, !1365, !DIExpression(), !1375)
  %8 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #9, !dbg !1376
    #dbg_value(ptr addrspace(271) poison, !1366, !DIExpression(), !1375)
  %9 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #9, !dbg !1377
    #dbg_value(i32 %9, !1368, !DIExpression(), !1375)
  %10 = icmp slt i32 %9, 0, !dbg !1378
  br i1 %10, label %266, label %11, !dbg !1380

11:                                               ; preds = %1
  switch i32 %9, label %266 [
    i32 0, label %188
    i32 1, label %12
    i32 2, label %15
    i32 3, label %13
    i32 4, label %14
  ], !dbg !1381

12:                                               ; preds = %11
    #dbg_value(i32 -1, !1365, !DIExpression(), !1375)
    #dbg_value(i32 85, !1364, !DIExpression(), !1375)
  br label %188, !dbg !1382

13:                                               ; preds = %11
    #dbg_value(i32 49, !1365, !DIExpression(), !1375)
    #dbg_value(i32 89, !1364, !DIExpression(), !1375)
  br label %15, !dbg !1384

14:                                               ; preds = %11
    #dbg_value(i32 53, !1365, !DIExpression(), !1375)
    #dbg_value(i32 91, !1364, !DIExpression(), !1375)
  br label %15, !dbg !1385

15:                                               ; preds = %11, %13, %14
  %16 = phi i32 [ 53, %14 ], [ 49, %13 ], [ 45, %11 ]
  %17 = phi i32 [ 91, %14 ], [ 89, %13 ], [ 87, %11 ]
    #dbg_value(i32 %17, !1364, !DIExpression(), !1375)
    #dbg_value(i32 %16, !1365, !DIExpression(), !1375)
  %18 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 65536) #9, !dbg !1386
  %19 = icmp eq i32 %18, 0, !dbg !1390
  br i1 %19, label %55, label %20, !dbg !1391

20:                                               ; preds = %15
    #dbg_assign(i1 poison, !1211, !DIExpression(), !1374, ptr %7, !DIExpression(), !1392)
    #dbg_value(ptr %0, !1209, !DIExpression(), !1392)
    #dbg_value(i32 %16, !1210, !DIExpression(), !1392)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1395
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1396
  %22 = load i32, ptr %21, align 4, !dbg !1396
  call void @BtlCharApi_GetNodePos(i32 noundef %22, i32 noundef 48, ptr noundef nonnull %7) #9, !dbg !1397
  %23 = load i32, ptr %0, align 8, !dbg !1398
  %24 = add nsw i32 %23, 2, !dbg !1399
    #dbg_value(ptr %7, !321, !DIExpression(), !1400)
    #dbg_value(i32 %23, !322, !DIExpression(), !1400)
    #dbg_value(i32 %24, !323, !DIExpression(), !1400)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1400)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1400)
    #dbg_value(i32 %16, !326, !DIExpression(), !1400)
  %25 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1402
    #dbg_value(ptr addrspace(271) %25, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1400)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !1403
  br i1 %26, label %54, label %27, !dbg !1404

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 160, !dbg !1405
    #dbg_value(ptr addrspace(271) %28, !327, !DIExpression(), !1400)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 288, !dbg !1406
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1406
  %31 = icmp sgt i32 %30, 3, !dbg !1407
    #dbg_value(i1 %31, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1400)
  %32 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %28, i32 %30, !dbg !1408
    #dbg_value(ptr addrspace(271) %32, !328, !DIExpression(), !1400)
  %33 = load i32, ptr @sPortSndOverN, align 4
  %34 = icmp slt i32 %33, 32
  %35 = select i1 %31, i1 %34, i1 false, !dbg !1409
  br i1 %35, label %36, label %42, !dbg !1409

36:                                               ; preds = %27
  %37 = sext i32 %33 to i64, !dbg !1410
  %38 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %37, !dbg !1410
  store i32 %23, ptr %38, align 4, !dbg !1411
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 4, !dbg !1412
  store i32 %24, ptr %39, align 4, !dbg !1413
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !1414
  store i32 %16, ptr %40, align 4, !dbg !1415
  %41 = add nsw i32 %33, 1, !dbg !1416
  store i32 %41, ptr @sPortSndOverN, align 4, !dbg !1417
  br label %54, !dbg !1418

42:                                               ; preds = %27
  br i1 %31, label %54, label %43, !dbg !1418

43:                                               ; preds = %42
  %44 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1419
  call void @Vec4_Copy(ptr noundef %44, ptr noundef nonnull %7) #9, !dbg !1420
  %45 = trunc i32 %23 to i8, !dbg !1421
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !1422
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !1423
  store i8 %45, ptr addrspace(271) %47, align 4, !dbg !1424
  %48 = trunc i32 %24 to i8, !dbg !1425
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 29, !dbg !1426
  store i8 %48, ptr addrspace(271) %49, align 1, !dbg !1427
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 24, !dbg !1428
  store i32 %16, ptr addrspace(271) %50, align 4, !dbg !1429
  store float 2.000000e+02, ptr addrspace(271) %46, align 4, !dbg !1430
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !1431
  store float 1.500000e+03, ptr addrspace(271) %51, align 4, !dbg !1432
  %52 = load i32, ptr addrspace(271) %29, align 4, !dbg !1433
  %53 = add nsw i32 %52, 1, !dbg !1434
  store i32 %53, ptr addrspace(271) %29, align 4, !dbg !1435
  br label %54, !dbg !1436

54:                                               ; preds = %20, %36, %42, %43
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1437
  br label %55, !dbg !1438

55:                                               ; preds = %54, %15
  %56 = call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 131072) #9, !dbg !1439
  %57 = icmp eq i32 %56, 0, !dbg !1441
  br i1 %57, label %102, label %58, !dbg !1442

58:                                               ; preds = %55
  %59 = call i32 @BtlOpp_GetParamWord0(ptr noundef %0) #9, !dbg !1443
  %60 = and i32 %59, 128, !dbg !1446
  %61 = icmp eq i32 %60, 0, !dbg !1447
  br i1 %61, label %66, label %62, !dbg !1448

62:                                               ; preds = %58
  %63 = call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %9) #9, !dbg !1449
  %64 = and i32 %63, 32, !dbg !1450
  %65 = icmp eq i32 %64, 0, !dbg !1451
  br i1 %65, label %66, label %102, !dbg !1452

66:                                               ; preds = %62, %58
  %67 = add nuw nsw i32 %16, 1, !dbg !1453
    #dbg_assign(i1 poison, !1211, !DIExpression(), !1373, ptr %6, !DIExpression(), !1455)
    #dbg_value(ptr %0, !1209, !DIExpression(), !1455)
    #dbg_value(i32 %67, !1210, !DIExpression(), !1455)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1457
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1458
  %69 = load i32, ptr %68, align 4, !dbg !1458
  call void @BtlCharApi_GetNodePos(i32 noundef %69, i32 noundef 48, ptr noundef nonnull %6) #9, !dbg !1459
  %70 = load i32, ptr %0, align 8, !dbg !1460
  %71 = add nsw i32 %70, 2, !dbg !1461
    #dbg_value(ptr %6, !321, !DIExpression(), !1462)
    #dbg_value(i32 %70, !322, !DIExpression(), !1462)
    #dbg_value(i32 %71, !323, !DIExpression(), !1462)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1462)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1462)
    #dbg_value(i32 %67, !326, !DIExpression(), !1462)
  %72 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1464
    #dbg_value(ptr addrspace(271) %72, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1462)
  %73 = icmp eq ptr addrspace(271) %72, null, !dbg !1465
  br i1 %73, label %101, label %74, !dbg !1466

74:                                               ; preds = %66
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 160, !dbg !1467
    #dbg_value(ptr addrspace(271) %75, !327, !DIExpression(), !1462)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 288, !dbg !1468
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1468
  %78 = icmp sgt i32 %77, 3, !dbg !1469
    #dbg_value(i1 %78, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1462)
  %79 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %75, i32 %77, !dbg !1470
    #dbg_value(ptr addrspace(271) %79, !328, !DIExpression(), !1462)
  %80 = load i32, ptr @sPortSndOverN, align 4
  %81 = icmp slt i32 %80, 32
  %82 = select i1 %78, i1 %81, i1 false, !dbg !1471
  br i1 %82, label %83, label %89, !dbg !1471

83:                                               ; preds = %74
  %84 = sext i32 %80 to i64, !dbg !1472
  %85 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %84, !dbg !1472
  store i32 %70, ptr %85, align 4, !dbg !1473
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 4, !dbg !1474
  store i32 %71, ptr %86, align 4, !dbg !1475
  %87 = getelementptr inbounds nuw i8, ptr %85, i64 8, !dbg !1476
  store i32 %67, ptr %87, align 4, !dbg !1477
  %88 = add nsw i32 %80, 1, !dbg !1478
  store i32 %88, ptr @sPortSndOverN, align 4, !dbg !1479
  br label %101, !dbg !1480

89:                                               ; preds = %74
  br i1 %78, label %101, label %90, !dbg !1480

90:                                               ; preds = %89
  %91 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1481
  call void @Vec4_Copy(ptr noundef %91, ptr noundef nonnull %6) #9, !dbg !1482
  %92 = trunc i32 %70 to i8, !dbg !1483
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1484
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 28, !dbg !1485
  store i8 %92, ptr addrspace(271) %94, align 4, !dbg !1486
  %95 = trunc i32 %71 to i8, !dbg !1487
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 29, !dbg !1488
  store i8 %95, ptr addrspace(271) %96, align 1, !dbg !1489
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 24, !dbg !1490
  store i32 %67, ptr addrspace(271) %97, align 4, !dbg !1491
  store float 2.000000e+02, ptr addrspace(271) %93, align 4, !dbg !1492
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 20, !dbg !1493
  store float 1.500000e+03, ptr addrspace(271) %98, align 4, !dbg !1494
  %99 = load i32, ptr addrspace(271) %76, align 4, !dbg !1495
  %100 = add nsw i32 %99, 1, !dbg !1496
  store i32 %100, ptr addrspace(271) %76, align 4, !dbg !1497
  br label %101, !dbg !1498

101:                                              ; preds = %66, %83, %89, %90
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1499
  br label %102, !dbg !1500

102:                                              ; preds = %62, %101, %55
  %103 = call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 262144) #9, !dbg !1501
  %104 = icmp eq i32 %103, 0, !dbg !1503
  br i1 %104, label %149, label %105, !dbg !1504

105:                                              ; preds = %102
  %106 = call i32 @BtlOpp_GetParamWord0(ptr noundef %0) #9, !dbg !1505
  %107 = and i32 %106, 128, !dbg !1508
  %108 = icmp eq i32 %107, 0, !dbg !1509
  br i1 %108, label %113, label %109, !dbg !1510

109:                                              ; preds = %105
  %110 = call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %9) #9, !dbg !1511
  %111 = and i32 %110, 64, !dbg !1512
  %112 = icmp eq i32 %111, 0, !dbg !1513
  br i1 %112, label %113, label %149, !dbg !1514

113:                                              ; preds = %109, %105
  %114 = or disjoint i32 %16, 2, !dbg !1515
    #dbg_assign(i1 poison, !1211, !DIExpression(), !1372, ptr %5, !DIExpression(), !1517)
    #dbg_value(ptr %0, !1209, !DIExpression(), !1517)
    #dbg_value(i32 %114, !1210, !DIExpression(), !1517)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1519
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1520
  %116 = load i32, ptr %115, align 4, !dbg !1520
  call void @BtlCharApi_GetNodePos(i32 noundef %116, i32 noundef 48, ptr noundef nonnull %5) #9, !dbg !1521
  %117 = load i32, ptr %0, align 8, !dbg !1522
  %118 = add nsw i32 %117, 2, !dbg !1523
    #dbg_value(ptr %5, !321, !DIExpression(), !1524)
    #dbg_value(i32 %117, !322, !DIExpression(), !1524)
    #dbg_value(i32 %118, !323, !DIExpression(), !1524)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1524)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1524)
    #dbg_value(i32 %114, !326, !DIExpression(), !1524)
  %119 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1526
    #dbg_value(ptr addrspace(271) %119, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1524)
  %120 = icmp eq ptr addrspace(271) %119, null, !dbg !1527
  br i1 %120, label %148, label %121, !dbg !1528

121:                                              ; preds = %113
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 160, !dbg !1529
    #dbg_value(ptr addrspace(271) %122, !327, !DIExpression(), !1524)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 288, !dbg !1530
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1530
  %125 = icmp sgt i32 %124, 3, !dbg !1531
    #dbg_value(i1 %125, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1524)
  %126 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %122, i32 %124, !dbg !1532
    #dbg_value(ptr addrspace(271) %126, !328, !DIExpression(), !1524)
  %127 = load i32, ptr @sPortSndOverN, align 4
  %128 = icmp slt i32 %127, 32
  %129 = select i1 %125, i1 %128, i1 false, !dbg !1533
  br i1 %129, label %130, label %136, !dbg !1533

130:                                              ; preds = %121
  %131 = sext i32 %127 to i64, !dbg !1534
  %132 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %131, !dbg !1534
  store i32 %117, ptr %132, align 4, !dbg !1535
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 4, !dbg !1536
  store i32 %118, ptr %133, align 4, !dbg !1537
  %134 = getelementptr inbounds nuw i8, ptr %132, i64 8, !dbg !1538
  store i32 %114, ptr %134, align 4, !dbg !1539
  %135 = add nsw i32 %127, 1, !dbg !1540
  store i32 %135, ptr @sPortSndOverN, align 4, !dbg !1541
  br label %148, !dbg !1542

136:                                              ; preds = %121
  br i1 %125, label %148, label %137, !dbg !1542

137:                                              ; preds = %136
  %138 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1543
  call void @Vec4_Copy(ptr noundef %138, ptr noundef nonnull %5) #9, !dbg !1544
  %139 = trunc i32 %117 to i8, !dbg !1545
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !1546
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 28, !dbg !1547
  store i8 %139, ptr addrspace(271) %141, align 4, !dbg !1548
  %142 = trunc i32 %118 to i8, !dbg !1549
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 29, !dbg !1550
  store i8 %142, ptr addrspace(271) %143, align 1, !dbg !1551
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 24, !dbg !1552
  store i32 %114, ptr addrspace(271) %144, align 4, !dbg !1553
  store float 2.000000e+02, ptr addrspace(271) %140, align 4, !dbg !1554
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 20, !dbg !1555
  store float 1.500000e+03, ptr addrspace(271) %145, align 4, !dbg !1556
  %146 = load i32, ptr addrspace(271) %123, align 4, !dbg !1557
  %147 = add nsw i32 %146, 1, !dbg !1558
  store i32 %147, ptr addrspace(271) %123, align 4, !dbg !1559
  br label %148, !dbg !1560

148:                                              ; preds = %113, %130, %136, %137
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1561
  br label %149, !dbg !1562

149:                                              ; preds = %109, %148, %102
  %150 = call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 524288) #9, !dbg !1563
  %151 = icmp eq i32 %150, 0, !dbg !1565
  br i1 %151, label %188, label %152, !dbg !1566

152:                                              ; preds = %149
  %153 = add nuw nsw i32 %16, 3, !dbg !1567
    #dbg_assign(i1 poison, !1211, !DIExpression(), !1371, ptr %4, !DIExpression(), !1569)
    #dbg_value(ptr %0, !1209, !DIExpression(), !1569)
    #dbg_value(i32 %153, !1210, !DIExpression(), !1569)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1571
  %154 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1572
  %155 = load i32, ptr %154, align 4, !dbg !1572
  call void @BtlCharApi_GetNodePos(i32 noundef %155, i32 noundef 48, ptr noundef nonnull %4) #9, !dbg !1573
  %156 = load i32, ptr %0, align 8, !dbg !1574
  %157 = add nsw i32 %156, 2, !dbg !1575
    #dbg_value(ptr %4, !321, !DIExpression(), !1576)
    #dbg_value(i32 %156, !322, !DIExpression(), !1576)
    #dbg_value(i32 %157, !323, !DIExpression(), !1576)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1576)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1576)
    #dbg_value(i32 %153, !326, !DIExpression(), !1576)
  %158 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1578
    #dbg_value(ptr addrspace(271) %158, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1576)
  %159 = icmp eq ptr addrspace(271) %158, null, !dbg !1579
  br i1 %159, label %187, label %160, !dbg !1580

160:                                              ; preds = %152
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 160, !dbg !1581
    #dbg_value(ptr addrspace(271) %161, !327, !DIExpression(), !1576)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 288, !dbg !1582
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !1582
  %164 = icmp sgt i32 %163, 3, !dbg !1583
    #dbg_value(i1 %164, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1576)
  %165 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %161, i32 %163, !dbg !1584
    #dbg_value(ptr addrspace(271) %165, !328, !DIExpression(), !1576)
  %166 = load i32, ptr @sPortSndOverN, align 4
  %167 = icmp slt i32 %166, 32
  %168 = select i1 %164, i1 %167, i1 false, !dbg !1585
  br i1 %168, label %169, label %175, !dbg !1585

169:                                              ; preds = %160
  %170 = sext i32 %166 to i64, !dbg !1586
  %171 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %170, !dbg !1586
  store i32 %156, ptr %171, align 4, !dbg !1587
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 4, !dbg !1588
  store i32 %157, ptr %172, align 4, !dbg !1589
  %173 = getelementptr inbounds nuw i8, ptr %171, i64 8, !dbg !1590
  store i32 %153, ptr %173, align 4, !dbg !1591
  %174 = add nsw i32 %166, 1, !dbg !1592
  store i32 %174, ptr @sPortSndOverN, align 4, !dbg !1593
  br label %187, !dbg !1594

175:                                              ; preds = %160
  br i1 %164, label %187, label %176, !dbg !1594

176:                                              ; preds = %175
  %177 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !1595
  call void @Vec4_Copy(ptr noundef %177, ptr noundef nonnull %4) #9, !dbg !1596
  %178 = trunc i32 %156 to i8, !dbg !1597
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 16, !dbg !1598
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 28, !dbg !1599
  store i8 %178, ptr addrspace(271) %180, align 4, !dbg !1600
  %181 = trunc i32 %157 to i8, !dbg !1601
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 29, !dbg !1602
  store i8 %181, ptr addrspace(271) %182, align 1, !dbg !1603
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 24, !dbg !1604
  store i32 %153, ptr addrspace(271) %183, align 4, !dbg !1605
  store float 2.000000e+02, ptr addrspace(271) %179, align 4, !dbg !1606
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 20, !dbg !1607
  store float 1.500000e+03, ptr addrspace(271) %184, align 4, !dbg !1608
  %185 = load i32, ptr addrspace(271) %162, align 4, !dbg !1609
  %186 = add nsw i32 %185, 1, !dbg !1610
  store i32 %186, ptr addrspace(271) %162, align 4, !dbg !1611
  br label %187, !dbg !1612

187:                                              ; preds = %152, %169, %175, %176
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1613
  br label %188, !dbg !1614

188:                                              ; preds = %11, %149, %187, %12
  %189 = phi i32 [ 85, %12 ], [ %17, %149 ], [ %17, %187 ], [ 83, %11 ]
  %190 = call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 32768) #9, !dbg !1615
  %191 = icmp eq i32 %190, 0, !dbg !1619
  br i1 %191, label %227, label %192, !dbg !1620

192:                                              ; preds = %188
    #dbg_assign(i1 poison, !1313, !DIExpression(), !1370, ptr %3, !DIExpression(), !1621)
    #dbg_value(ptr %0, !1311, !DIExpression(), !1621)
    #dbg_value(i32 %189, !1312, !DIExpression(), !1621)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1624
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1625
  %194 = load i32, ptr %193, align 4, !dbg !1625
  call void @BtlCharApi_GetNodePos(i32 noundef %194, i32 noundef 48, ptr noundef nonnull %3) #9, !dbg !1626
  %195 = load i32, ptr %0, align 8, !dbg !1627
  %196 = add nsw i32 %195, 5, !dbg !1628
    #dbg_value(ptr %3, !321, !DIExpression(), !1629)
    #dbg_value(i32 %195, !322, !DIExpression(), !1629)
    #dbg_value(i32 %196, !323, !DIExpression(), !1629)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1629)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1629)
    #dbg_value(i32 %189, !326, !DIExpression(), !1629)
  %197 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1631
    #dbg_value(ptr addrspace(271) %197, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1629)
  %198 = icmp eq ptr addrspace(271) %197, null, !dbg !1632
  br i1 %198, label %226, label %199, !dbg !1633

199:                                              ; preds = %192
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 160, !dbg !1634
    #dbg_value(ptr addrspace(271) %200, !327, !DIExpression(), !1629)
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 288, !dbg !1635
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1635
  %203 = icmp sgt i32 %202, 3, !dbg !1636
    #dbg_value(i1 %203, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1629)
  %204 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %200, i32 %202, !dbg !1637
    #dbg_value(ptr addrspace(271) %204, !328, !DIExpression(), !1629)
  %205 = load i32, ptr @sPortSndOverN, align 4
  %206 = icmp slt i32 %205, 32
  %207 = select i1 %203, i1 %206, i1 false, !dbg !1638
  br i1 %207, label %208, label %214, !dbg !1638

208:                                              ; preds = %199
  %209 = sext i32 %205 to i64, !dbg !1639
  %210 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %209, !dbg !1639
  store i32 %195, ptr %210, align 4, !dbg !1640
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 4, !dbg !1641
  store i32 %196, ptr %211, align 4, !dbg !1642
  %212 = getelementptr inbounds nuw i8, ptr %210, i64 8, !dbg !1643
  store i32 %189, ptr %212, align 4, !dbg !1644
  %213 = add nsw i32 %205, 1, !dbg !1645
  store i32 %213, ptr @sPortSndOverN, align 4, !dbg !1646
  br label %226, !dbg !1647

214:                                              ; preds = %199
  br i1 %203, label %226, label %215, !dbg !1647

215:                                              ; preds = %214
  %216 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !1648
  call void @Vec4_Copy(ptr noundef %216, ptr noundef nonnull %3) #9, !dbg !1649
  %217 = trunc i32 %195 to i8, !dbg !1650
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 16, !dbg !1651
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 28, !dbg !1652
  store i8 %217, ptr addrspace(271) %219, align 4, !dbg !1653
  %220 = trunc i32 %196 to i8, !dbg !1654
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 29, !dbg !1655
  store i8 %220, ptr addrspace(271) %221, align 1, !dbg !1656
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 24, !dbg !1657
  store i32 %189, ptr addrspace(271) %222, align 4, !dbg !1658
  store float 2.000000e+02, ptr addrspace(271) %218, align 4, !dbg !1659
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 20, !dbg !1660
  store float 1.500000e+03, ptr addrspace(271) %223, align 4, !dbg !1661
  %224 = load i32, ptr addrspace(271) %201, align 4, !dbg !1662
  %225 = add nsw i32 %224, 1, !dbg !1663
  store i32 %225, ptr addrspace(271) %201, align 4, !dbg !1664
  br label %226, !dbg !1665

226:                                              ; preds = %192, %208, %214, %215
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1666
  call void @BtlObj_SetSubState(ptr noundef %8, i32 noundef 2, i32 noundef %189) #9, !dbg !1667
  br label %227, !dbg !1668

227:                                              ; preds = %226, %188
  %228 = call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 549755813888) #9, !dbg !1669
  %229 = icmp eq i32 %228, 0, !dbg !1671
  br i1 %229, label %266, label %230, !dbg !1672

230:                                              ; preds = %227
  %231 = add nuw nsw i32 %189, 1, !dbg !1673
    #dbg_assign(i1 poison, !1313, !DIExpression(), !1369, ptr %2, !DIExpression(), !1675)
    #dbg_value(ptr %0, !1311, !DIExpression(), !1675)
    #dbg_value(i32 %231, !1312, !DIExpression(), !1675)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1677
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1678
  %233 = load i32, ptr %232, align 4, !dbg !1678
  call void @BtlCharApi_GetNodePos(i32 noundef %233, i32 noundef 48, ptr noundef nonnull %2) #9, !dbg !1679
  %234 = load i32, ptr %0, align 8, !dbg !1680
  %235 = add nsw i32 %234, 5, !dbg !1681
    #dbg_value(ptr %2, !321, !DIExpression(), !1682)
    #dbg_value(i32 %234, !322, !DIExpression(), !1682)
    #dbg_value(i32 %235, !323, !DIExpression(), !1682)
    #dbg_value(float 2.000000e+02, !324, !DIExpression(), !1682)
    #dbg_value(float 1.500000e+03, !325, !DIExpression(), !1682)
    #dbg_value(i32 %231, !326, !DIExpression(), !1682)
  %236 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1684
    #dbg_value(ptr addrspace(271) %236, !327, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1682)
  %237 = icmp eq ptr addrspace(271) %236, null, !dbg !1685
  br i1 %237, label %265, label %238, !dbg !1686

238:                                              ; preds = %230
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 160, !dbg !1687
    #dbg_value(ptr addrspace(271) %239, !327, !DIExpression(), !1682)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 288, !dbg !1688
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !1688
  %242 = icmp sgt i32 %241, 3, !dbg !1689
    #dbg_value(i1 %242, !330, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1682)
  %243 = getelementptr inbounds %struct.BtlFlagSndReq, ptr addrspace(271) %239, i32 %241, !dbg !1690
    #dbg_value(ptr addrspace(271) %243, !328, !DIExpression(), !1682)
  %244 = load i32, ptr @sPortSndOverN, align 4
  %245 = icmp slt i32 %244, 32
  %246 = select i1 %242, i1 %245, i1 false, !dbg !1691
  br i1 %246, label %247, label %253, !dbg !1691

247:                                              ; preds = %238
  %248 = sext i32 %244 to i64, !dbg !1692
  %249 = getelementptr inbounds %struct.anon, ptr @sPortSndOver, i64 %248, !dbg !1692
  store i32 %234, ptr %249, align 4, !dbg !1693
  %250 = getelementptr inbounds nuw i8, ptr %249, i64 4, !dbg !1694
  store i32 %235, ptr %250, align 4, !dbg !1695
  %251 = getelementptr inbounds nuw i8, ptr %249, i64 8, !dbg !1696
  store i32 %231, ptr %251, align 4, !dbg !1697
  %252 = add nsw i32 %244, 1, !dbg !1698
  store i32 %252, ptr @sPortSndOverN, align 4, !dbg !1699
  br label %265, !dbg !1700

253:                                              ; preds = %238
  br i1 %242, label %265, label %254, !dbg !1700

254:                                              ; preds = %253
  %255 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !1701
  call void @Vec4_Copy(ptr noundef %255, ptr noundef nonnull %2) #9, !dbg !1702
  %256 = trunc i32 %234 to i8, !dbg !1703
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 16, !dbg !1704
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 28, !dbg !1705
  store i8 %256, ptr addrspace(271) %258, align 4, !dbg !1706
  %259 = trunc i32 %235 to i8, !dbg !1707
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 29, !dbg !1708
  store i8 %259, ptr addrspace(271) %260, align 1, !dbg !1709
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 24, !dbg !1710
  store i32 %231, ptr addrspace(271) %261, align 4, !dbg !1711
  store float 2.000000e+02, ptr addrspace(271) %257, align 4, !dbg !1712
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 20, !dbg !1713
  store float 1.500000e+03, ptr addrspace(271) %262, align 4, !dbg !1714
  %263 = load i32, ptr addrspace(271) %240, align 4, !dbg !1715
  %264 = add nsw i32 %263, 1, !dbg !1716
  store i32 %264, ptr addrspace(271) %240, align 4, !dbg !1717
  br label %265, !dbg !1718

265:                                              ; preds = %230, %247, %253, %254
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1719
  call void @BtlObj_SetSubState(ptr noundef %8, i32 noundef 2, i32 noundef %231) #9, !dbg !1720
  br label %266, !dbg !1721

266:                                              ; preds = %11, %265, %227, %1
  ret void, !dbg !1722
}

; Function Attrs: noimplicitfloat
declare !dbg !1723 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1724 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1727 dso_local i32 @BtlOpp_GetParamWord0(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1731 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_Stop(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1734 {
    #dbg_value(ptr %0, !1738, !DIExpression(), !1743)
    #dbg_value(i32 %1, !1739, !DIExpression(), !1743)
    #dbg_value(i32 %2, !1740, !DIExpression(), !1743)
    #dbg_value(ptr %0, !144, !DIExpression(), !1744)
  %4 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1746
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1747
  br i1 %5, label %12, label %6, !dbg !1748

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1749
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1749
  %9 = load i32, ptr %0, align 8, !dbg !1750
  %10 = getelementptr inbounds %struct.BtlFlagSoundSet, ptr addrspace(271) %8, i32 %9, !dbg !1751
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1752
  br label %12, !dbg !1753

12:                                               ; preds = %3, %6
  %13 = phi ptr [ %11, %6 ], [ null, %3 ], !dbg !1744
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1754
    #dbg_value(ptr addrspace(271) %14, !1741, !DIExpression(), !1743)
    #dbg_value(i32 0, !1742, !DIExpression(), !1743)
  br label %15, !dbg !1755

15:                                               ; preds = %12, %75
  %16 = phi i32 [ 0, %12 ], [ %76, %75 ]
  %17 = phi ptr addrspace(271) [ %14, %12 ], [ %77, %75 ]
    #dbg_value(i32 %16, !1742, !DIExpression(), !1743)
    #dbg_value(ptr addrspace(271) %17, !1741, !DIExpression(), !1743)
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1756
  %19 = icmp sgt i32 %18, -1, !dbg !1760
  br i1 %19, label %20, label %75, !dbg !1761

20:                                               ; preds = %15
  %21 = load i32, ptr %0, align 8, !dbg !1762
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !1763
  %23 = load i8, ptr addrspace(271) %22, align 4, !dbg !1763
  %24 = zext i8 %23 to i32, !dbg !1764
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !1765
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1765
    #dbg_value(i32 %21, !242, !DIExpression(), !1766)
    #dbg_value(i32 %24, !243, !DIExpression(), !1766)
    #dbg_value(i32 %26, !244, !DIExpression(), !1766)
  %27 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1768
    #dbg_value(ptr addrspace(271) %27, !245, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1766)
    #dbg_value(i32 0, !269, !DIExpression(), !1766)
  %28 = load i32, ptr @sPortSndOverN, align 4
  %29 = icmp sgt i32 %28, 0, !dbg !1769
  br i1 %29, label %30, label %32, !dbg !1770

30:                                               ; preds = %20
  %31 = zext nneg i32 %28 to i64, !dbg !1771
  br label %36, !dbg !1772

32:                                               ; preds = %49, %20
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 288
  %34 = load i32, ptr addrspace(271) %33, align 4
    #dbg_value(i32 0, !269, !DIExpression(), !1766)
  %35 = icmp sgt i32 %34, 0, !dbg !1773
  br i1 %35, label %52, label %70, !dbg !1774

36:                                               ; preds = %49, %30
  %37 = phi i64 [ 0, %30 ], [ %50, %49 ]
    #dbg_value(i64 %37, !269, !DIExpression(), !1766)
  %38 = getelementptr inbounds nuw %struct.anon, ptr @sPortSndOver, i64 %37, !dbg !1775
  %39 = load i32, ptr %38, align 4, !dbg !1776
  %40 = icmp eq i32 %39, %21, !dbg !1777
  br i1 %40, label %41, label %49, !dbg !1778

41:                                               ; preds = %36
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 4, !dbg !1779
  %43 = load i32, ptr %42, align 4, !dbg !1779
  %44 = icmp eq i32 %43, %24, !dbg !1780
  br i1 %44, label %45, label %49, !dbg !1781

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !1782
  %47 = load i32, ptr %46, align 4, !dbg !1782
  %48 = icmp eq i32 %47, %26, !dbg !1783
  br i1 %48, label %75, label %49, !dbg !1784

49:                                               ; preds = %45, %41, %36
  %50 = add nuw nsw i64 %37, 1, !dbg !1785
    #dbg_value(i64 %50, !269, !DIExpression(), !1766)
  %51 = icmp eq i64 %50, %31, !dbg !1771
  br i1 %51, label %32, label %36, !dbg !1786, !llvm.loop !1787

52:                                               ; preds = %32, %67
  %53 = phi i32 [ %68, %67 ], [ 0, %32 ]
    #dbg_value(i32 %53, !269, !DIExpression(), !1766)
  %54 = getelementptr inbounds nuw %struct.BtlFlagSndReq, ptr addrspace(271) %27, i32 %53, !dbg !1789
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 188, !dbg !1790
  %56 = load i8, ptr addrspace(271) %55, align 4, !dbg !1790
  %57 = sext i8 %56 to i32, !dbg !1789
  %58 = icmp eq i32 %21, %57, !dbg !1791
  br i1 %58, label %59, label %67, !dbg !1792

59:                                               ; preds = %52
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 184, !dbg !1793
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1793
  %62 = icmp eq i32 %26, %61, !dbg !1794
  br i1 %62, label %63, label %67, !dbg !1795

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 189, !dbg !1796
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !1796
  %66 = icmp eq i8 %23, %65, !dbg !1797
  br i1 %66, label %75, label %67, !dbg !1798

67:                                               ; preds = %63, %59, %52
  %68 = add nuw nsw i32 %53, 1, !dbg !1799
    #dbg_value(i32 %68, !269, !DIExpression(), !1766)
  %69 = icmp eq i32 %68, %34, !dbg !1800
  br i1 %69, label %70, label %52, !dbg !1801, !llvm.loop !1802

70:                                               ; preds = %67, %32
  %71 = icmp eq i32 %1, %24, !dbg !1805
  %72 = icmp eq i32 %26, %2
  %73 = select i1 %71, i1 %72, i1 false, !dbg !1806
  br i1 %73, label %74, label %75, !dbg !1806

74:                                               ; preds = %70
  tail call void @Snd_StopHandle(i32 noundef %18) #9, !dbg !1807
  store i32 -1, ptr addrspace(271) %17, align 4, !dbg !1809
  br label %75, !dbg !1810

75:                                               ; preds = %45, %63, %15, %70, %74
  %76 = add nuw nsw i32 %16, 1, !dbg !1811
    #dbg_value(i32 %76, !1742, !DIExpression(), !1743)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1812
    #dbg_value(ptr addrspace(271) %77, !1741, !DIExpression(), !1743)
  %78 = icmp eq i32 %76, 4, !dbg !1813
  br i1 %78, label %79, label %15, !dbg !1814, !llvm.loop !1815

79:                                               ; preds = %75
  ret void, !dbg !1818
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_StopCommon(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1819 {
    #dbg_value(ptr %0, !1821, !DIExpression(), !1823)
    #dbg_value(i32 %1, !1822, !DIExpression(), !1823)
  tail call void @BtlCharSnd_Stop(ptr noundef %0, i32 noundef 0, i32 noundef %1) #11, !dbg !1824
  ret void, !dbg !1825
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharSnd_StopOwn(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1826 {
    #dbg_value(ptr %0, !1828, !DIExpression(), !1830)
    #dbg_value(i32 %1, !1829, !DIExpression(), !1830)
  %3 = load i32, ptr %0, align 8, !dbg !1831
  %4 = add nsw i32 %3, 2, !dbg !1832
  tail call void @BtlCharSnd_Stop(ptr noundef nonnull %0, i32 noundef %4, i32 noundef %1) #11, !dbg !1833
  ret void, !dbg !1834
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @BtlCharSnd_GetBankMask(i32 noundef %0) local_unnamed_addr #7 !dbg !1835 {
    #dbg_value(i32 %0, !1839, !DIExpression(), !1840)
  %2 = sext i32 %0 to i64, !dbg !1841
  %3 = getelementptr inbounds i32, ptr @gBtlSndBankMask, i64 %2, !dbg !1841
  %4 = load i32, ptr %3, align 4, !dbg !1842
  ret i32 %4, !dbg !1843
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.smax.i8(i8, i8) #8

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!40, !41, !42, !43, !44, !45, !46}
!llvm.ident = !{!47}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gBtlSndBankMask", scope: !2, file: !25, line: 46, type: !36, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_char_flag_snd.c", directory: "/src")
!4 = !{!5, !8, !18, !21}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !10, line: 13, baseType: !11)
!10 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !10, line: 8, size: 128, elements: !12)
!12 = !{!13, !15, !16, !17}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !11, file: !10, line: 9, baseType: !14, size: 32)
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !11, file: !10, line: 10, baseType: !14, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !11, file: !10, line: 11, baseType: !14, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !11, file: !10, line: 12, baseType: !14, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!22 = !{!0, !23, !34}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "sPortSndOver", scope: !2, file: !25, line: 86, type: !26, isLocal: true, isDefinition: true)
!25 = !DIFile(filename: "src/battle/btl_char_flag_snd.c", directory: "/src")
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 3072, elements: !32)
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !25, line: 86, size: 96, elements: !28)
!28 = !{!29, !30, !31}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !27, file: !25, line: 86, baseType: !19, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !27, file: !25, line: 86, baseType: !19, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !27, file: !25, line: 86, baseType: !19, size: 32, offset: 64)
!32 = !{!33}
!33 = !DISubrange(count: 32)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "sPortSndOverN", scope: !2, file: !25, line: 87, type: !19, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 256, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!38 = !{!39}
!39 = !DISubrange(count: 8)
!40 = !{i32 7, !"Dwarf Version", i32 4}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 2}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"uwtable", i32 2}
!45 = !{i32 1, !"MaxTLSAlign", i32 65536}
!46 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!47 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!48 = distinct !DISubprogram(name: "BtlCharSnd_GetSet", scope: !25, file: !25, line: 49, type: !49, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !143, keyInstructions: true)
!49 = !DISubroutineType(types: !50)
!50 = !{!51, !67}
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSoundSet", file: !53, line: 54, baseType: !54)
!53 = !DIFile(filename: "include/battle/btl_char_flag.h", directory: "/src")
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSoundSet", file: !53, line: 51, size: 416, elements: !55)
!55 = !{!56, !66}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !54, file: !53, line: 52, baseType: !57, size: 384)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !58, size: 384, elements: !64)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSound", file: !53, line: 49, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSound", file: !53, line: 45, size: 96, elements: !60)
!60 = !{!61, !62, !63}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !59, file: !53, line: 46, baseType: !19, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !59, file: !53, line: 47, baseType: !19, size: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !59, file: !53, line: 48, baseType: !5, size: 8, offset: 64)
!64 = !{!65}
!65 = !DISubrange(count: 4)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !54, file: !53, line: 53, baseType: !19, size: 32, offset: 384)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagChr", file: !53, line: 160, baseType: !69)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagChr", file: !53, line: 129, size: 45056, elements: !70)
!70 = !{!71, !72, !73, !74, !75, !79, !80, !84, !85, !86, !90, !91, !95, !96, !97, !99, !100, !104, !105, !109, !110, !114, !115, !116, !117, !121, !125, !134, !138, !139}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !69, file: !53, line: 130, baseType: !19, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !69, file: !53, line: 131, baseType: !19, size: 32, offset: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !69, file: !53, line: 132, baseType: !19, size: 32, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !69, file: !53, line: 133, baseType: !19, size: 32, offset: 96)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !69, file: !53, line: 134, baseType: !76, size: 18944, offset: 128)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 18944, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 2368)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !69, file: !53, line: 135, baseType: !19, size: 32, offset: 19072)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !69, file: !53, line: 136, baseType: !81, size: 128, offset: 19104)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 16)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !69, file: !53, line: 137, baseType: !19, size: 32, offset: 19232)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !69, file: !53, line: 138, baseType: !19, size: 32, offset: 19264)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !69, file: !53, line: 139, baseType: !87, size: 8416, offset: 19296)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 8416, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 1052)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !69, file: !53, line: 140, baseType: !19, size: 32, offset: 27712)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !69, file: !53, line: 141, baseType: !92, size: 1536, offset: 27744)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 1536, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 192)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountA", scope: !69, file: !53, line: 142, baseType: !19, size: 32, offset: 29280)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !69, file: !53, line: 143, baseType: !19, size: 32, offset: 29312)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !69, file: !53, line: 144, baseType: !98, size: 32, offset: 29344)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 32, elements: !64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unkE58", scope: !69, file: !53, line: 145, baseType: !19, size: 32, offset: 29376)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !69, file: !53, line: 146, baseType: !101, size: 2720, offset: 29408)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 2720, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 340)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !69, file: !53, line: 147, baseType: !19, size: 32, offset: 32128)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !69, file: !53, line: 148, baseType: !106, size: 1664, offset: 32160)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 1664, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 208)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !69, file: !53, line: 149, baseType: !5, size: 8, offset: 33824)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !69, file: !53, line: 150, baseType: !111, size: 320, offset: 33832)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 320, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 40)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !69, file: !53, line: 151, baseType: !111, size: 320, offset: 34152)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "prevHeld", scope: !69, file: !53, line: 152, baseType: !111, size: 320, offset: 34472)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "prevPulse", scope: !69, file: !53, line: 153, baseType: !111, size: 320, offset: 34792)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !69, file: !53, line: 154, baseType: !118, size: 2536, offset: 35112)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 2536, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 317)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !69, file: !53, line: 155, baseType: !122, size: 5808, offset: 37648)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 5808, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 726)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !69, file: !53, line: 156, baseType: !126, size: 128, offset: 43456)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagBits", file: !53, line: 113, baseType: !127)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagBits", file: !53, line: 110, size: 128, elements: !128)
!128 = !{!129, !132}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !127, file: !53, line: 111, baseType: !130, size: 64)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !131)
!131 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !127, file: !53, line: 112, baseType: !133, size: 64, offset: 64)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !38)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk1548", scope: !69, file: !53, line: 157, baseType: !135, size: 704, offset: 43584)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 704, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 88)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk15A0", scope: !69, file: !53, line: 158, baseType: !9, size: 128, offset: 44288)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk15B0", scope: !69, file: !53, line: 159, baseType: !140, size: 640, offset: 44416)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 640, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 80)
!143 = !{!144}
!144 = !DILocalVariable(name: "chr", arg: 1, scope: !48, file: !25, line: 49, type: !67)
!145 = !DILocation(line: 0, scope: !48)
!146 = !DILocation(line: 50, column: 9, scope: !147)
!147 = distinct !DILexicalBlock(scope: !48, file: !25, line: 50, column: 9)
!148 = !DILocation(line: 50, column: 19, scope: !147, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 50, column: 19, scope: !147, atomGroup: 1, atomRank: 1)
!150 = !DILocation(line: 51, column: 28, scope: !151)
!151 = distinct !DILexicalBlock(scope: !147, file: !25, line: 50, column: 25)
!152 = !DILocation(line: 51, column: 40, scope: !151)
!153 = !DILocation(line: 51, column: 17, scope: !151, atomGroup: 2, atomRank: 3)
!154 = !DILocation(line: 51, column: 16, scope: !151, atomGroup: 2, atomRank: 2)
!155 = !DILocation(line: 51, column: 9, scope: !151, atomGroup: 2, atomRank: 1)
!156 = !DILocation(line: 54, column: 1, scope: !48, atomGroup: 4, atomRank: 1)
!157 = distinct !DISubprogram(name: "BtlCharSnd_GetLoopSet", scope: !25, file: !25, line: 57, type: !49, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !158, keyInstructions: true)
!158 = !{!159}
!159 = !DILocalVariable(name: "chr", arg: 1, scope: !157, file: !25, line: 57, type: !67)
!160 = !DILocation(line: 0, scope: !157)
!161 = !DILocation(line: 58, column: 9, scope: !162)
!162 = distinct !DILexicalBlock(scope: !157, file: !25, line: 58, column: 9)
!163 = !DILocation(line: 58, column: 19, scope: !162, atomGroup: 1, atomRank: 2)
!164 = !DILocation(line: 58, column: 19, scope: !162, atomGroup: 1, atomRank: 1)
!165 = !DILocation(line: 59, column: 28, scope: !166)
!166 = distinct !DILexicalBlock(scope: !162, file: !25, line: 58, column: 25)
!167 = !DILocation(line: 59, column: 44, scope: !166)
!168 = !DILocation(line: 59, column: 17, scope: !166, atomGroup: 2, atomRank: 3)
!169 = !DILocation(line: 59, column: 16, scope: !166, atomGroup: 2, atomRank: 2)
!170 = !DILocation(line: 59, column: 9, scope: !166, atomGroup: 2, atomRank: 1)
!171 = !DILocation(line: 62, column: 1, scope: !157, atomGroup: 4, atomRank: 1)
!172 = distinct !DISubprogram(name: "BtlCharSnd_IsLoopPlaying", scope: !25, file: !25, line: 65, type: !173, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !175, keyInstructions: true)
!173 = !DISubroutineType(types: !174)
!174 = !{!19, !19, !19, !19}
!175 = !{!176, !177, !178, !179, !181, !183}
!176 = !DILocalVariable(name: "player", arg: 1, scope: !172, file: !25, line: 65, type: !19)
!177 = !DILocalVariable(name: "kind", arg: 2, scope: !172, file: !25, line: 65, type: !19)
!178 = !DILocalVariable(name: "id", arg: 3, scope: !172, file: !25, line: 65, type: !19)
!179 = !DILocalVariable(name: "chr", scope: !172, file: !25, line: 66, type: !180)
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!181 = !DILocalVariable(name: "slot", scope: !172, file: !25, line: 67, type: !182)
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!183 = !DILocalVariable(name: "i", scope: !172, file: !25, line: 68, type: !19)
!184 = !DILocation(line: 0, scope: !172)
!185 = !DILocation(line: 66, column: 39, scope: !172, atomGroup: 1, atomRank: 3)
!186 = !DILocation(line: 66, column: 39, scope: !172, atomGroup: 1, atomRank: 2)
!187 = !DILocation(line: 0, scope: !157, inlinedAt: !188)
!188 = distinct !DILocation(line: 67, column: 42, scope: !172)
!189 = !DILocation(line: 58, column: 9, scope: !162, inlinedAt: !188)
!190 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !188, atomGroup: 1, atomRank: 2)
!191 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !188, atomGroup: 1, atomRank: 1)
!192 = !DILocation(line: 59, column: 28, scope: !166, inlinedAt: !188)
!193 = !DILocation(line: 59, column: 44, scope: !166, inlinedAt: !188)
!194 = !DILocation(line: 59, column: 17, scope: !166, inlinedAt: !188, atomGroup: 2, atomRank: 3)
!195 = !DILocation(line: 59, column: 16, scope: !166, inlinedAt: !188, atomGroup: 2, atomRank: 2)
!196 = !DILocation(line: 59, column: 9, scope: !166, inlinedAt: !188, atomGroup: 2, atomRank: 1)
!197 = !DILocation(line: 70, column: 13, scope: !198, atomGroup: 3, atomRank: 2)
!198 = distinct !DILexicalBlock(scope: !172, file: !25, line: 70, column: 9)
!199 = !DILocation(line: 70, column: 13, scope: !198, atomGroup: 3, atomRank: 1)
!200 = !DILocation(line: 67, column: 42, scope: !172, atomGroup: 2, atomRank: 2)
!201 = !DILocation(line: 74, column: 19, scope: !202)
!202 = distinct !DILexicalBlock(scope: !203, file: !25, line: 74, column: 13)
!203 = distinct !DILexicalBlock(scope: !204, file: !25, line: 73, column: 37)
!204 = distinct !DILexicalBlock(scope: !172, file: !25, line: 73, column: 5)
!205 = !DILocation(line: 74, column: 26, scope: !202, atomGroup: 8, atomRank: 2)
!206 = !DILocation(line: 74, column: 31, scope: !202, atomGroup: 8, atomRank: 1)
!207 = !DILocation(line: 74, column: 46, scope: !202)
!208 = !DILocation(line: 74, column: 37, scope: !202, atomGroup: 9, atomRank: 2)
!209 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 9, atomRank: 1)
!210 = !DILocation(line: 74, column: 66, scope: !202)
!211 = !DILocation(line: 74, column: 60, scope: !202)
!212 = !DILocation(line: 74, column: 57, scope: !202, atomGroup: 10, atomRank: 2)
!213 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 10, atomRank: 1)
!214 = !DILocation(line: 73, column: 33, scope: !204, atomGroup: 13, atomRank: 2)
!215 = !DILocation(line: 74, column: 26, scope: !202, atomGroup: 49, atomRank: 2)
!216 = !DILocation(line: 74, column: 31, scope: !202, atomGroup: 49, atomRank: 1)
!217 = !DILocation(line: 74, column: 37, scope: !202, atomGroup: 50, atomRank: 2)
!218 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 50, atomRank: 1)
!219 = !DILocation(line: 74, column: 57, scope: !202, atomGroup: 51, atomRank: 2)
!220 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 51, atomRank: 1)
!221 = !DILocation(line: 73, column: 33, scope: !204, atomGroup: 53, atomRank: 2)
!222 = !DILocation(line: 74, column: 26, scope: !202, atomGroup: 56, atomRank: 2)
!223 = !DILocation(line: 74, column: 31, scope: !202, atomGroup: 56, atomRank: 1)
!224 = !DILocation(line: 74, column: 37, scope: !202, atomGroup: 57, atomRank: 2)
!225 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 57, atomRank: 1)
!226 = !DILocation(line: 74, column: 57, scope: !202, atomGroup: 58, atomRank: 2)
!227 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 58, atomRank: 1)
!228 = !DILocation(line: 73, column: 33, scope: !204, atomGroup: 60, atomRank: 2)
!229 = !DILocation(line: 74, column: 26, scope: !202, atomGroup: 63, atomRank: 2)
!230 = !DILocation(line: 74, column: 31, scope: !202, atomGroup: 63, atomRank: 1)
!231 = !DILocation(line: 74, column: 37, scope: !202, atomGroup: 64, atomRank: 2)
!232 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 64, atomRank: 1)
!233 = !DILocation(line: 74, column: 57, scope: !202, atomGroup: 65, atomRank: 2)
!234 = !DILocation(line: 74, column: 49, scope: !202, atomGroup: 65, atomRank: 1)
!235 = !DILocation(line: 73, column: 5, scope: !172, atomGroup: 69, atomRank: 1)
!236 = !DILocation(line: 79, column: 1, scope: !172, atomGroup: 16, atomRank: 1)
!237 = !DISubprogram(name: "BtlChar_Get", scope: !25, file: !25, line: 28, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubroutineType(types: !239)
!239 = !{!67, !19}
!240 = distinct !DISubprogram(name: "BtlCharSnd_IsRequested", scope: !25, file: !25, line: 91, type: !173, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !241, keyInstructions: true)
!241 = !{!242, !243, !244, !245, !269}
!242 = !DILocalVariable(name: "owner", arg: 1, scope: !240, file: !25, line: 91, type: !19)
!243 = !DILocalVariable(name: "kind", arg: 2, scope: !240, file: !25, line: 91, type: !19)
!244 = !DILocalVariable(name: "id", arg: 3, scope: !240, file: !25, line: 91, type: !19)
!245 = !DILocalVariable(name: "list", scope: !240, file: !25, line: 92, type: !246)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !247, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndReqList", file: !53, line: 74, baseType: !248)
!248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndReqList", file: !53, line: 71, size: 1056, elements: !249)
!249 = !{!250, !268}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "req", scope: !248, file: !53, line: 72, baseType: !251, size: 1024)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !252, size: 1024, elements: !64)
!252 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndReq", file: !53, line: 69, baseType: !253)
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndReq", file: !53, line: 66, size: 256, elements: !254)
!254 = !{!255, !256}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !253, file: !53, line: 67, baseType: !9, size: 128)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !253, file: !53, line: 68, baseType: !257, size: 128, offset: 128)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndParam", file: !53, line: 63, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndParam", file: !53, line: 57, size: 128, elements: !259)
!259 = !{!260, !262, !263, !264, !267}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !258, file: !53, line: 58, baseType: !261, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !14)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "far", scope: !258, file: !53, line: 59, baseType: !261, size: 32, offset: 32)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !258, file: !53, line: 60, baseType: !19, size: 32, offset: 64)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !258, file: !53, line: 61, baseType: !265, size: 8, offset: 96)
!265 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !6, line: 13, baseType: !266)
!266 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !258, file: !53, line: 62, baseType: !5, size: 8, offset: 104)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !248, file: !53, line: 73, baseType: !19, size: 32, offset: 1024)
!269 = !DILocalVariable(name: "i", scope: !240, file: !25, line: 93, type: !19)
!270 = !DILocation(line: 0, scope: !240)
!271 = !DILocation(line: 92, column: 48, scope: !240)
!272 = !DILocation(line: 96, column: 19, scope: !273, atomGroup: 70, atomRank: 1)
!273 = distinct !DILexicalBlock(scope: !240, file: !25, line: 96, column: 5)
!274 = !DILocation(line: 96, column: 5, scope: !240, atomGroup: 71, atomRank: 1)
!275 = !DILocation(line: 96, column: 19, scope: !273, atomGroup: 3, atomRank: 1)
!276 = !DILocation(line: 96, column: 5, scope: !240)
!277 = !DILocation(line: 102, column: 19, scope: !278, atomGroup: 72, atomRank: 1)
!278 = distinct !DILexicalBlock(scope: !240, file: !25, line: 102, column: 5)
!279 = !DILocation(line: 102, column: 5, scope: !240, atomGroup: 73, atomRank: 1)
!280 = !DILocation(line: 97, column: 13, scope: !281)
!281 = distinct !DILexicalBlock(scope: !282, file: !25, line: 97, column: 13)
!282 = distinct !DILexicalBlock(scope: !273, file: !25, line: 96, column: 41)
!283 = !DILocation(line: 97, column: 29, scope: !281)
!284 = !DILocation(line: 97, column: 35, scope: !281, atomGroup: 5, atomRank: 2)
!285 = !DILocation(line: 97, column: 44, scope: !281, atomGroup: 5, atomRank: 1)
!286 = !DILocation(line: 97, column: 63, scope: !281)
!287 = !DILocation(line: 97, column: 68, scope: !281, atomGroup: 6, atomRank: 2)
!288 = !DILocation(line: 97, column: 76, scope: !281, atomGroup: 6, atomRank: 1)
!289 = !DILocation(line: 97, column: 95, scope: !281)
!290 = !DILocation(line: 97, column: 98, scope: !281, atomGroup: 7, atomRank: 2)
!291 = !DILocation(line: 97, column: 76, scope: !281, atomGroup: 7, atomRank: 1)
!292 = !DILocation(line: 96, column: 37, scope: !273, atomGroup: 9, atomRank: 2)
!293 = !DILocation(line: 96, column: 5, scope: !240, atomGroup: 4, atomRank: 1)
!294 = distinct !{!294, !276, !295}
!295 = !DILocation(line: 100, column: 5, scope: !240)
!296 = !DILocation(line: 103, column: 22, scope: !297)
!297 = distinct !DILexicalBlock(scope: !298, file: !25, line: 103, column: 13)
!298 = distinct !DILexicalBlock(scope: !278, file: !25, line: 102, column: 39)
!299 = !DILocation(line: 103, column: 37, scope: !297)
!300 = !DILocation(line: 103, column: 19, scope: !297, atomGroup: 14, atomRank: 2)
!301 = !DILocation(line: 103, column: 43, scope: !297, atomGroup: 14, atomRank: 1)
!302 = !DILocation(line: 103, column: 67, scope: !297)
!303 = !DILocation(line: 103, column: 49, scope: !297, atomGroup: 15, atomRank: 2)
!304 = !DILocation(line: 103, column: 70, scope: !297, atomGroup: 15, atomRank: 1)
!305 = !DILocation(line: 103, column: 96, scope: !297)
!306 = !DILocation(line: 103, column: 81, scope: !297)
!307 = !DILocation(line: 103, column: 78, scope: !297, atomGroup: 16, atomRank: 2)
!308 = !DILocation(line: 103, column: 70, scope: !297, atomGroup: 16, atomRank: 1)
!309 = !DILocation(line: 102, column: 35, scope: !278, atomGroup: 18, atomRank: 2)
!310 = !DILocation(line: 102, column: 19, scope: !278, atomGroup: 12, atomRank: 1)
!311 = !DILocation(line: 102, column: 5, scope: !240, atomGroup: 13, atomRank: 1)
!312 = distinct !{!312, !313, !314}
!313 = !DILocation(line: 102, column: 5, scope: !240)
!314 = !DILocation(line: 106, column: 5, scope: !240)
!315 = !DILocation(line: 108, column: 1, scope: !240, atomGroup: 21, atomRank: 1)
!316 = distinct !DISubprogram(name: "BtlCharSnd_Request", scope: !25, file: !25, line: 111, type: !317, scopeLine: 111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !320, keyInstructions: true)
!317 = !DISubroutineType(types: !318)
!318 = !{null, !319, !19, !19, !261, !261, !19}
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!320 = !{!321, !322, !323, !324, !325, !326, !327, !328, !330}
!321 = !DILocalVariable(name: "pos", arg: 1, scope: !316, file: !25, line: 111, type: !319)
!322 = !DILocalVariable(name: "owner", arg: 2, scope: !316, file: !25, line: 111, type: !19)
!323 = !DILocalVariable(name: "kind", arg: 3, scope: !316, file: !25, line: 111, type: !19)
!324 = !DILocalVariable(name: "near", arg: 4, scope: !316, file: !25, line: 111, type: !261)
!325 = !DILocalVariable(name: "far", arg: 5, scope: !316, file: !25, line: 111, type: !261)
!326 = !DILocalVariable(name: "id", arg: 6, scope: !316, file: !25, line: 111, type: !19)
!327 = !DILocalVariable(name: "list", scope: !316, file: !25, line: 112, type: !246)
!328 = !DILocalVariable(name: "req", scope: !316, file: !25, line: 113, type: !329)
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !252, size: 32)
!330 = !DILocalVariable(name: "ok", scope: !316, file: !25, line: 114, type: !19)
!331 = !DILocation(line: 0, scope: !316)
!332 = !DILocation(line: 112, column: 48, scope: !316)
!333 = !DILocation(line: 116, column: 19, scope: !334, atomGroup: 2, atomRank: 2)
!334 = distinct !DILexicalBlock(scope: !316, file: !25, line: 116, column: 9)
!335 = !DILocation(line: 116, column: 19, scope: !334, atomGroup: 2, atomRank: 1)
!336 = !DILocation(line: 112, column: 59, scope: !316, atomGroup: 1, atomRank: 2)
!337 = !DILocation(line: 117, column: 20, scope: !338)
!338 = distinct !DILexicalBlock(scope: !334, file: !25, line: 116, column: 25)
!339 = !DILocation(line: 117, column: 26, scope: !338, atomGroup: 3, atomRank: 3)
!340 = !DILocation(line: 118, column: 16, scope: !338, atomGroup: 4, atomRank: 2)
!341 = !DILocation(line: 120, column: 17, scope: !342, atomGroup: 5, atomRank: 1)
!342 = distinct !DILexicalBlock(scope: !338, file: !25, line: 120, column: 13)
!343 = !DILocation(line: 121, column: 13, scope: !344)
!344 = distinct !DILexicalBlock(scope: !342, file: !25, line: 120, column: 40)
!345 = !DILocation(line: 121, column: 47, scope: !344, atomGroup: 7, atomRank: 1)
!346 = !DILocation(line: 122, column: 41, scope: !344)
!347 = !DILocation(line: 122, column: 46, scope: !344, atomGroup: 8, atomRank: 1)
!348 = !DILocation(line: 123, column: 46, scope: !344, atomGroup: 9, atomRank: 2)
!349 = !DILocation(line: 123, column: 41, scope: !344)
!350 = !DILocation(line: 123, column: 44, scope: !344, atomGroup: 9, atomRank: 1)
!351 = !DILocation(line: 124, column: 26, scope: !344, atomGroup: 10, atomRank: 2)
!352 = !DILocation(line: 124, column: 26, scope: !344, atomGroup: 10, atomRank: 1)
!353 = !DILocation(line: 127, column: 13, scope: !354, atomGroup: 11, atomRank: 1)
!354 = distinct !DILexicalBlock(scope: !338, file: !25, line: 127, column: 13)
!355 = !DILocation(line: 128, column: 23, scope: !356)
!356 = distinct !DILexicalBlock(scope: !354, file: !25, line: 127, column: 17)
!357 = !DILocation(line: 128, column: 13, scope: !356)
!358 = !DILocation(line: 129, column: 28, scope: !356, atomGroup: 12, atomRank: 2)
!359 = !DILocation(line: 129, column: 18, scope: !356)
!360 = !DILocation(line: 129, column: 20, scope: !356)
!361 = !DILocation(line: 129, column: 26, scope: !356, atomGroup: 12, atomRank: 1)
!362 = !DILocation(line: 130, column: 27, scope: !356, atomGroup: 13, atomRank: 2)
!363 = !DILocation(line: 130, column: 20, scope: !356)
!364 = !DILocation(line: 130, column: 25, scope: !356, atomGroup: 13, atomRank: 1)
!365 = !DILocation(line: 131, column: 20, scope: !356)
!366 = !DILocation(line: 131, column: 23, scope: !356, atomGroup: 14, atomRank: 1)
!367 = !DILocation(line: 132, column: 25, scope: !356, atomGroup: 15, atomRank: 1)
!368 = !DILocation(line: 133, column: 20, scope: !356)
!369 = !DILocation(line: 133, column: 24, scope: !356, atomGroup: 16, atomRank: 1)
!370 = !DILocation(line: 134, column: 24, scope: !356)
!371 = !DILocation(line: 134, column: 24, scope: !356, atomGroup: 17, atomRank: 2)
!372 = !DILocation(line: 134, column: 24, scope: !356, atomGroup: 17, atomRank: 1)
!373 = !DILocation(line: 135, column: 9, scope: !356)
!374 = !DILocation(line: 137, column: 1, scope: !316, atomGroup: 18, atomRank: 1)
!375 = !DISubprogram(name: "Vec4_Copy", scope: !25, file: !25, line: 20, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{null, !319, !319}
!378 = distinct !DISubprogram(name: "BtlCharSnd_StoreHandle", scope: !25, file: !25, line: 140, type: !379, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !381, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !51, !19, !19, !19, !19, !19}
!381 = !{!382, !383, !384, !385, !386, !387, !388, !389}
!382 = !DILocalVariable(name: "set", arg: 1, scope: !378, file: !25, line: 140, type: !51)
!383 = !DILocalVariable(name: "handle", arg: 2, scope: !378, file: !25, line: 140, type: !19)
!384 = !DILocalVariable(name: "player", arg: 3, scope: !378, file: !25, line: 140, type: !19)
!385 = !DILocalVariable(name: "kind", arg: 4, scope: !378, file: !25, line: 140, type: !19)
!386 = !DILocalVariable(name: "id", arg: 5, scope: !378, file: !25, line: 140, type: !19)
!387 = !DILocalVariable(name: "force", arg: 6, scope: !378, file: !25, line: 140, type: !19)
!388 = !DILocalVariable(name: "i", scope: !378, file: !25, line: 141, type: !19)
!389 = !DILocalVariable(name: "n", scope: !390, file: !25, line: 145, type: !19)
!390 = distinct !DILexicalBlock(scope: !391, file: !25, line: 144, column: 33)
!391 = distinct !DILexicalBlock(scope: !392, file: !25, line: 144, column: 9)
!392 = distinct !DILexicalBlock(scope: !393, file: !25, line: 143, column: 35)
!393 = distinct !DILexicalBlock(scope: !378, file: !25, line: 143, column: 9)
!394 = !DILocation(line: 0, scope: !378)
!395 = !DILocation(line: 143, column: 9, scope: !393)
!396 = !DILocation(line: 143, column: 29, scope: !393, atomGroup: 1, atomRank: 2)
!397 = !DILocation(line: 143, column: 29, scope: !393, atomGroup: 1, atomRank: 1)
!398 = !DILocation(line: 145, column: 37, scope: !390, atomGroup: 5, atomRank: 2)
!399 = !DILocation(line: 0, scope: !390)
!400 = !DILocation(line: 147, column: 17, scope: !401)
!401 = distinct !DILexicalBlock(scope: !390, file: !25, line: 147, column: 17)
!402 = !DILocation(line: 147, column: 30, scope: !401)
!403 = !DILocation(line: 147, column: 37, scope: !401, atomGroup: 6, atomRank: 2)
!404 = !DILocation(line: 147, column: 41, scope: !401, atomGroup: 6, atomRank: 1)
!405 = !DILocation(line: 147, column: 37, scope: !401, atomGroup: 77, atomRank: 2)
!406 = !DILocation(line: 147, column: 41, scope: !401, atomGroup: 77, atomRank: 1)
!407 = !DILocation(line: 145, column: 32, scope: !390)
!408 = !DILocation(line: 145, column: 37, scope: !390, atomGroup: 81, atomRank: 2)
!409 = !DILocation(line: 147, column: 37, scope: !401, atomGroup: 82, atomRank: 2)
!410 = !DILocation(line: 147, column: 41, scope: !401, atomGroup: 82, atomRank: 1)
!411 = !DILocation(line: 145, column: 37, scope: !390, atomGroup: 86, atomRank: 2)
!412 = !DILocation(line: 147, column: 37, scope: !401, atomGroup: 87, atomRank: 2)
!413 = !DILocation(line: 147, column: 41, scope: !401, atomGroup: 87, atomRank: 1)
!414 = !DILocation(line: 148, column: 37, scope: !415, atomGroup: 8, atomRank: 1)
!415 = distinct !DILexicalBlock(scope: !401, file: !25, line: 147, column: 51)
!416 = !DILocation(line: 149, column: 37, scope: !415, atomGroup: 9, atomRank: 2)
!417 = !DILocation(line: 149, column: 30, scope: !415)
!418 = !DILocation(line: 149, column: 35, scope: !415, atomGroup: 9, atomRank: 1)
!419 = !DILocation(line: 150, column: 35, scope: !415, atomGroup: 10, atomRank: 2)
!420 = !DILocation(line: 150, column: 30, scope: !415)
!421 = !DILocation(line: 150, column: 33, scope: !415, atomGroup: 10, atomRank: 1)
!422 = !DILocation(line: 151, column: 27, scope: !415, atomGroup: 11, atomRank: 1)
!423 = !DILocation(line: 156, column: 1, scope: !378, atomGroup: 15, atomRank: 1)
!424 = distinct !DISubprogram(name: "BtlCharSnd_StopUnrequestedLoops", scope: !25, file: !25, line: 159, type: !425, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !427, keyInstructions: true)
!425 = !DISubroutineType(types: !426)
!426 = !{null, !67}
!427 = !{!428, !429, !430}
!428 = !DILocalVariable(name: "chr", arg: 1, scope: !424, file: !25, line: 159, type: !67)
!429 = !DILocalVariable(name: "slot", scope: !424, file: !25, line: 160, type: !182)
!430 = !DILocalVariable(name: "i", scope: !424, file: !25, line: 161, type: !19)
!431 = !DILocation(line: 0, scope: !424)
!432 = !DILocation(line: 0, scope: !157, inlinedAt: !433)
!433 = distinct !DILocation(line: 160, column: 42, scope: !424)
!434 = !DILocation(line: 58, column: 9, scope: !162, inlinedAt: !433)
!435 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !433, atomGroup: 1, atomRank: 2)
!436 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !433, atomGroup: 1, atomRank: 1)
!437 = !DILocation(line: 59, column: 28, scope: !166, inlinedAt: !433)
!438 = !DILocation(line: 59, column: 44, scope: !166, inlinedAt: !433)
!439 = !DILocation(line: 59, column: 17, scope: !166, inlinedAt: !433, atomGroup: 2, atomRank: 3)
!440 = !DILocation(line: 59, column: 16, scope: !166, inlinedAt: !433, atomGroup: 2, atomRank: 2)
!441 = !DILocation(line: 59, column: 9, scope: !166, inlinedAt: !433, atomGroup: 2, atomRank: 1)
!442 = !DILocation(line: 160, column: 42, scope: !424, atomGroup: 1, atomRank: 2)
!443 = !DILocation(line: 163, column: 5, scope: !424, atomGroup: 93, atomRank: 1)
!444 = !DILocation(line: 164, column: 19, scope: !445)
!445 = distinct !DILexicalBlock(scope: !446, file: !25, line: 164, column: 13)
!446 = distinct !DILexicalBlock(scope: !447, file: !25, line: 163, column: 37)
!447 = distinct !DILexicalBlock(scope: !424, file: !25, line: 163, column: 5)
!448 = !DILocation(line: 164, column: 26, scope: !445, atomGroup: 5, atomRank: 2)
!449 = !DILocation(line: 164, column: 31, scope: !445, atomGroup: 5, atomRank: 1)
!450 = !DILocation(line: 164, column: 63, scope: !445)
!451 = !DILocation(line: 164, column: 77, scope: !445)
!452 = !DILocation(line: 164, column: 71, scope: !445)
!453 = !DILocation(line: 164, column: 89, scope: !445)
!454 = !DILocation(line: 0, scope: !240, inlinedAt: !455)
!455 = distinct !DILocation(line: 164, column: 35, scope: !445)
!456 = !DILocation(line: 92, column: 48, scope: !240, inlinedAt: !455)
!457 = !DILocation(line: 96, column: 19, scope: !273, inlinedAt: !455, atomGroup: 70, atomRank: 1)
!458 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !455, atomGroup: 71, atomRank: 1)
!459 = !DILocation(line: 96, column: 19, scope: !273, inlinedAt: !455, atomGroup: 3, atomRank: 1)
!460 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !455)
!461 = !DILocation(line: 102, column: 19, scope: !278, inlinedAt: !455, atomGroup: 72, atomRank: 1)
!462 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !455, atomGroup: 73, atomRank: 1)
!463 = !DILocation(line: 97, column: 13, scope: !281, inlinedAt: !455)
!464 = !DILocation(line: 97, column: 29, scope: !281, inlinedAt: !455)
!465 = !DILocation(line: 97, column: 35, scope: !281, inlinedAt: !455, atomGroup: 5, atomRank: 2)
!466 = !DILocation(line: 97, column: 44, scope: !281, inlinedAt: !455, atomGroup: 5, atomRank: 1)
!467 = !DILocation(line: 97, column: 63, scope: !281, inlinedAt: !455)
!468 = !DILocation(line: 97, column: 68, scope: !281, inlinedAt: !455, atomGroup: 6, atomRank: 2)
!469 = !DILocation(line: 97, column: 76, scope: !281, inlinedAt: !455, atomGroup: 6, atomRank: 1)
!470 = !DILocation(line: 97, column: 95, scope: !281, inlinedAt: !455)
!471 = !DILocation(line: 97, column: 98, scope: !281, inlinedAt: !455, atomGroup: 7, atomRank: 2)
!472 = !DILocation(line: 97, column: 76, scope: !281, inlinedAt: !455, atomGroup: 7, atomRank: 1)
!473 = !DILocation(line: 96, column: 37, scope: !273, inlinedAt: !455, atomGroup: 9, atomRank: 2)
!474 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !455, atomGroup: 4, atomRank: 1)
!475 = distinct !{!475, !460, !476}
!476 = !DILocation(line: 100, column: 5, scope: !240, inlinedAt: !455)
!477 = !DILocation(line: 103, column: 22, scope: !297, inlinedAt: !455)
!478 = !DILocation(line: 103, column: 37, scope: !297, inlinedAt: !455)
!479 = !DILocation(line: 103, column: 19, scope: !297, inlinedAt: !455, atomGroup: 14, atomRank: 2)
!480 = !DILocation(line: 103, column: 43, scope: !297, inlinedAt: !455, atomGroup: 14, atomRank: 1)
!481 = !DILocation(line: 103, column: 67, scope: !297, inlinedAt: !455)
!482 = !DILocation(line: 103, column: 49, scope: !297, inlinedAt: !455, atomGroup: 15, atomRank: 2)
!483 = !DILocation(line: 103, column: 70, scope: !297, inlinedAt: !455, atomGroup: 15, atomRank: 1)
!484 = !DILocation(line: 103, column: 96, scope: !297, inlinedAt: !455)
!485 = !DILocation(line: 103, column: 78, scope: !297, inlinedAt: !455, atomGroup: 16, atomRank: 2)
!486 = !DILocation(line: 103, column: 70, scope: !297, inlinedAt: !455, atomGroup: 16, atomRank: 1)
!487 = !DILocation(line: 102, column: 35, scope: !278, inlinedAt: !455, atomGroup: 18, atomRank: 2)
!488 = !DILocation(line: 102, column: 19, scope: !278, inlinedAt: !455, atomGroup: 12, atomRank: 1)
!489 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !455, atomGroup: 13, atomRank: 1)
!490 = distinct !{!490, !491, !492}
!491 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !455)
!492 = !DILocation(line: 106, column: 5, scope: !240, inlinedAt: !455)
!493 = !DILocation(line: 165, column: 13, scope: !494)
!494 = distinct !DILexicalBlock(scope: !445, file: !25, line: 164, column: 94)
!495 = !DILocation(line: 166, column: 26, scope: !494, atomGroup: 7, atomRank: 1)
!496 = !DILocation(line: 167, column: 9, scope: !494)
!497 = !DILocation(line: 163, column: 25, scope: !447, atomGroup: 8, atomRank: 2)
!498 = !DILocation(line: 163, column: 33, scope: !447, atomGroup: 9, atomRank: 2)
!499 = !DILocation(line: 163, column: 19, scope: !447, atomGroup: 3, atomRank: 1)
!500 = !DILocation(line: 163, column: 5, scope: !424, atomGroup: 4, atomRank: 1)
!501 = distinct !{!501, !502, !503}
!502 = !DILocation(line: 163, column: 5, scope: !424)
!503 = !DILocation(line: 168, column: 5, scope: !424)
!504 = !DILocation(line: 169, column: 1, scope: !424, atomGroup: 11, atomRank: 1)
!505 = !DISubprogram(name: "Snd_StopHandle", scope: !506, file: !506, line: 202, type: !507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!507 = !DISubroutineType(types: !508)
!508 = !{null, !19}
!509 = distinct !DISubprogram(name: "BtlCharSnd_CalcVolPan", scope: !25, file: !25, line: 172, type: !510, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !513, keyInstructions: true)
!510 = !DISubroutineType(types: !511)
!511 = !{null, !319, !512, !512, !261, !261}
!512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!513 = !{!514, !515, !516, !517, !518, !519, !520, !521, !528, !529, !530, !531, !532}
!514 = !DILocalVariable(name: "pos", arg: 1, scope: !509, file: !25, line: 172, type: !319)
!515 = !DILocalVariable(name: "vol", arg: 2, scope: !509, file: !25, line: 172, type: !512)
!516 = !DILocalVariable(name: "pan", arg: 3, scope: !509, file: !25, line: 172, type: !512)
!517 = !DILocalVariable(name: "near", arg: 4, scope: !509, file: !25, line: 172, type: !261)
!518 = !DILocalVariable(name: "far", arg: 5, scope: !509, file: !25, line: 172, type: !261)
!519 = !DILocalVariable(name: "d", scope: !509, file: !25, line: 173, type: !9)
!520 = !DILocalVariable(name: "fwd", scope: !509, file: !25, line: 174, type: !9)
!521 = !DILocalVariable(name: "cam", scope: !509, file: !25, line: 175, type: !522)
!522 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !10, line: 27, baseType: !523)
!523 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !10, line: 25, size: 512, elements: !524)
!524 = !{!525}
!525 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !523, file: !10, line: 26, baseType: !526, size: 512)
!526 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 512, elements: !527)
!527 = !{!65, !65}
!528 = !DILocalVariable(name: "dist", scope: !509, file: !25, line: 176, type: !261)
!529 = !DILocalVariable(name: "ang", scope: !509, file: !25, line: 177, type: !261)
!530 = !DILocalVariable(name: "v", scope: !509, file: !25, line: 178, type: !19)
!531 = !DILocalVariable(name: "p", scope: !509, file: !25, line: 179, type: !19)
!532 = !DILocalVariable(name: "__r2l1", scope: !533, file: !25, line: 199, type: !14)
!533 = distinct !DILexicalBlock(scope: !509, file: !25, line: 199, column: 10)
!534 = distinct !DIAssignID()
!535 = !DILocation(line: 0, scope: !509)
!536 = distinct !DIAssignID()
!537 = distinct !DIAssignID()
!538 = !DILocation(line: 173, column: 5, scope: !509)
!539 = !DILocation(line: 174, column: 5, scope: !509)
!540 = !DILocation(line: 175, column: 5, scope: !509)
!541 = !DILocation(line: 181, column: 9, scope: !542)
!542 = distinct !DILexicalBlock(scope: !509, file: !25, line: 181, column: 9)
!543 = !DILocation(line: 181, column: 9, scope: !542, atomGroup: 1, atomRank: 2)
!544 = !DILocation(line: 181, column: 9, scope: !542, atomGroup: 1, atomRank: 1)
!545 = !DILocation(line: 186, column: 26, scope: !509)
!546 = !DILocation(line: 186, column: 39, scope: !509)
!547 = !DILocation(line: 186, column: 25, scope: !509)
!548 = !DILocation(line: 186, column: 5, scope: !509)
!549 = !DILocation(line: 187, column: 47, scope: !509)
!550 = !DILocation(line: 187, column: 5, scope: !509)
!551 = !DILocation(line: 188, column: 12, scope: !509, atomGroup: 5, atomRank: 2)
!552 = !DILocation(line: 189, column: 45, scope: !509)
!553 = !DILocation(line: 189, column: 5, scope: !509)
!554 = !DILocation(line: 190, column: 27, scope: !555)
!555 = distinct !DILexicalBlock(scope: !509, file: !25, line: 190, column: 9)
!556 = !DILocation(line: 190, column: 9, scope: !555)
!557 = !DILocation(line: 190, column: 30, scope: !555, atomGroup: 6, atomRank: 2)
!558 = !DILocation(line: 190, column: 46, scope: !555, atomGroup: 6, atomRank: 1)
!559 = !DILocation(line: 190, column: 67, scope: !555)
!560 = !DILocation(line: 190, column: 49, scope: !555)
!561 = !DILocation(line: 190, column: 70, scope: !555, atomGroup: 7, atomRank: 2)
!562 = !DILocation(line: 190, column: 46, scope: !555, atomGroup: 7, atomRank: 1)
!563 = !DILocation(line: 192, column: 36, scope: !564)
!564 = distinct !DILexicalBlock(scope: !555, file: !25, line: 192, column: 16)
!565 = !DILocation(line: 192, column: 16, scope: !564)
!566 = !DILocation(line: 192, column: 39, scope: !564, atomGroup: 9, atomRank: 2)
!567 = !DILocation(line: 192, column: 55, scope: !564, atomGroup: 9, atomRank: 1)
!568 = !DILocation(line: 192, column: 78, scope: !564)
!569 = !DILocation(line: 192, column: 58, scope: !564)
!570 = !DILocation(line: 192, column: 81, scope: !564, atomGroup: 10, atomRank: 2)
!571 = !DILocation(line: 192, column: 55, scope: !564, atomGroup: 10, atomRank: 1)
!572 = !DILocation(line: 195, column: 34, scope: !573)
!573 = distinct !DILexicalBlock(scope: !564, file: !25, line: 194, column: 12)
!574 = !DILocation(line: 195, column: 15, scope: !573, atomGroup: 12, atomRank: 2)
!575 = !DILocation(line: 196, column: 55, scope: !573)
!576 = !DILocation(line: 196, column: 62, scope: !573)
!577 = !DILocation(line: 196, column: 39, scope: !573)
!578 = !DILocation(line: 196, column: 37, scope: !573)
!579 = !DILocation(line: 196, column: 15, scope: !573, atomGroup: 13, atomRank: 2)
!580 = !DILocation(line: 0, scope: !555)
!581 = !DILocation(line: 198, column: 46, scope: !509)
!582 = !DILocation(line: 198, column: 61, scope: !509)
!583 = !DILocation(line: 198, column: 54, scope: !509)
!584 = !DILocation(line: 198, column: 38, scope: !509)
!585 = !DILocation(line: 198, column: 70, scope: !509)
!586 = !DILocation(line: 198, column: 23, scope: !509)
!587 = !DILocation(line: 198, column: 9, scope: !509, atomGroup: 14, atomRank: 2)
!588 = !DILocation(line: 199, column: 34, scope: !533)
!589 = !DILocation(line: 199, column: 49, scope: !533, atomGroup: 16, atomRank: 2)
!590 = !DILocation(line: 0, scope: !533)
!591 = !DILocation(line: 199, column: 81, scope: !533)
!592 = !DILocation(line: 199, column: 67, scope: !533, atomGroup: 15, atomRank: 2)
!593 = !DILocation(line: 200, column: 9, scope: !594)
!594 = distinct !DILexicalBlock(scope: !509, file: !25, line: 200, column: 9)
!595 = !DILocation(line: 200, column: 26, scope: !594, atomGroup: 17, atomRank: 2)
!596 = !DILocation(line: 200, column: 26, scope: !594, atomGroup: 17, atomRank: 1)
!597 = !DILocation(line: 201, column: 13, scope: !598)
!598 = distinct !DILexicalBlock(scope: !599, file: !25, line: 201, column: 13)
!599 = distinct !DILexicalBlock(scope: !594, file: !25, line: 200, column: 32)
!600 = !DILocation(line: 201, column: 13, scope: !598, atomGroup: 18, atomRank: 2)
!601 = !DILocation(line: 201, column: 13, scope: !598, atomGroup: 18, atomRank: 1)
!602 = !DILocation(line: 202, column: 31, scope: !603)
!603 = distinct !DILexicalBlock(scope: !598, file: !25, line: 201, column: 38)
!604 = !DILocation(line: 202, column: 17, scope: !603, atomGroup: 19, atomRank: 2)
!605 = !DILocation(line: 203, column: 9, scope: !603)
!606 = !DILocation(line: 207, column: 1, scope: !509)
!607 = !DILocation(line: 207, column: 1, scope: !509, atomGroup: 22, atomRank: 1)
!608 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !25, file: !25, line: 32, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{!19}
!611 = !DISubprogram(name: "Mtx_InverseRT", scope: !25, file: !25, line: 23, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!612 = !DISubroutineType(types: !613)
!613 = !{null, !614, !614}
!614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !522, size: 64)
!615 = !DISubprogram(name: "Vec4_Sub", scope: !25, file: !25, line: 21, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!616 = !DISubroutineType(types: !617)
!617 = !{null, !319, !319, !319}
!618 = !DISubprogram(name: "Vec3_Length", scope: !25, file: !25, line: 22, type: !619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!619 = !DISubroutineType(types: !620)
!620 = !{!261, !319}
!621 = !DISubprogram(name: "Port_atan2f", scope: !25, file: !25, line: 18, type: !622, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!622 = !DISubroutineType(types: !623)
!623 = !{!14, !261, !261}
!624 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !25, file: !25, line: 24, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!625 = !DISubroutineType(types: !626)
!626 = !{!261, !261}
!627 = !DISubprogram(name: "BtlUtil_Clamp", scope: !25, file: !25, line: 25, type: !173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!628 = !DISubprogram(name: "Mathf_Sin", scope: !25, file: !25, line: 19, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubprogram(name: "Battle_GetMode", scope: !25, file: !25, line: 33, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!630 = !DISubprogram(name: "BtlScript_IsTextShown", scope: !25, file: !25, line: 34, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!631 = !DISubprogram(name: "BtlUtil_Max", scope: !25, file: !25, line: 26, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DISubroutineType(types: !633)
!633 = !{!19, !19, !19}
!634 = distinct !DISubprogram(name: "BtlCharSnd_Init", scope: !25, file: !25, line: 210, type: !635, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{null}
!637 = !{!638, !639, !640, !641, !645, !648, !650}
!638 = !DILocalVariable(name: "list", scope: !634, file: !25, line: 211, type: !246)
!639 = !DILocalVariable(name: "i", scope: !634, file: !25, line: 212, type: !19)
!640 = !DILocalVariable(name: "j", scope: !634, file: !25, line: 213, type: !19)
!641 = !DILocalVariable(name: "p", scope: !642, file: !25, line: 216, type: !644)
!642 = distinct !DILexicalBlock(scope: !643, file: !25, line: 215, column: 29)
!643 = distinct !DILexicalBlock(scope: !634, file: !25, line: 215, column: 5)
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!645 = !DILocalVariable(name: "chr", scope: !646, file: !25, line: 223, type: !180)
!646 = distinct !DILexicalBlock(scope: !647, file: !25, line: 222, column: 46)
!647 = distinct !DILexicalBlock(scope: !634, file: !25, line: 222, column: 5)
!648 = !DILocalVariable(name: "set", scope: !646, file: !25, line: 224, type: !649)
!649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!650 = !DILocalVariable(name: "loop", scope: !646, file: !25, line: 225, type: !649)
!651 = !DILocation(line: 211, column: 48, scope: !634)
!652 = !DILocation(line: 0, scope: !634)
!653 = !DILocation(line: 0, scope: !642)
!654 = !DILocation(line: 218, column: 12, scope: !642)
!655 = !DILocation(line: 218, column: 17, scope: !642, atomGroup: 6, atomRank: 1)
!656 = !DILocation(line: 219, column: 12, scope: !642)
!657 = !DILocation(line: 219, column: 15, scope: !642, atomGroup: 7, atomRank: 1)
!658 = !DILocation(line: 220, column: 12, scope: !642)
!659 = !DILocation(line: 220, column: 18, scope: !642, atomGroup: 8, atomRank: 1)
!660 = !DILocation(line: 218, column: 17, scope: !642, atomGroup: 101, atomRank: 1)
!661 = !DILocation(line: 219, column: 15, scope: !642, atomGroup: 102, atomRank: 1)
!662 = !DILocation(line: 220, column: 18, scope: !642, atomGroup: 103, atomRank: 1)
!663 = !DILocation(line: 218, column: 17, scope: !642, atomGroup: 107, atomRank: 1)
!664 = !DILocation(line: 219, column: 15, scope: !642, atomGroup: 108, atomRank: 1)
!665 = !DILocation(line: 220, column: 18, scope: !642, atomGroup: 109, atomRank: 1)
!666 = !DILocation(line: 218, column: 17, scope: !642, atomGroup: 113, atomRank: 1)
!667 = !DILocation(line: 219, column: 15, scope: !642, atomGroup: 114, atomRank: 1)
!668 = !DILocation(line: 220, column: 18, scope: !642, atomGroup: 115, atomRank: 1)
!669 = !DILocation(line: 222, column: 21, scope: !647)
!670 = !DILocation(line: 222, column: 19, scope: !647, atomGroup: 99, atomRank: 1)
!671 = !DILocation(line: 222, column: 5, scope: !634, atomGroup: 100, atomRank: 1)
!672 = !DILocation(line: 223, column: 43, scope: !646, atomGroup: 14, atomRank: 3)
!673 = !DILocation(line: 0, scope: !646)
!674 = !DILocation(line: 0, scope: !48, inlinedAt: !675)
!675 = distinct !DILocation(line: 224, column: 48, scope: !646)
!676 = !DILocation(line: 50, column: 9, scope: !147, inlinedAt: !675)
!677 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !675, atomGroup: 1, atomRank: 2)
!678 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !675, atomGroup: 1, atomRank: 1)
!679 = !DILocation(line: 51, column: 28, scope: !151, inlinedAt: !675)
!680 = !DILocation(line: 51, column: 40, scope: !151, inlinedAt: !675)
!681 = !DILocation(line: 51, column: 17, scope: !151, inlinedAt: !675, atomGroup: 2, atomRank: 3)
!682 = !DILocation(line: 0, scope: !157, inlinedAt: !683)
!683 = distinct !DILocation(line: 225, column: 49, scope: !646)
!684 = !DILocation(line: 59, column: 28, scope: !166, inlinedAt: !683)
!685 = !DILocation(line: 59, column: 17, scope: !166, inlinedAt: !683, atomGroup: 2, atomRank: 3)
!686 = !DILocation(line: 59, column: 16, scope: !166, inlinedAt: !683, atomGroup: 2, atomRank: 2)
!687 = !DILocation(line: 59, column: 9, scope: !166, inlinedAt: !683, atomGroup: 2, atomRank: 1)
!688 = !DILocation(line: 225, column: 49, scope: !646, atomGroup: 16, atomRank: 2)
!689 = !DILocation(line: 228, column: 33, scope: !690, atomGroup: 20, atomRank: 1)
!690 = distinct !DILexicalBlock(scope: !691, file: !25, line: 227, column: 33)
!691 = distinct !DILexicalBlock(scope: !646, file: !25, line: 227, column: 9)
!692 = !DILocation(line: 229, column: 34, scope: !690, atomGroup: 21, atomRank: 1)
!693 = !DILocation(line: 228, column: 13, scope: !690)
!694 = !DILocation(line: 228, column: 33, scope: !690, atomGroup: 119, atomRank: 1)
!695 = !DILocation(line: 229, column: 13, scope: !690)
!696 = !DILocation(line: 229, column: 34, scope: !690, atomGroup: 120, atomRank: 1)
!697 = !DILocation(line: 228, column: 33, scope: !690, atomGroup: 124, atomRank: 1)
!698 = !DILocation(line: 229, column: 34, scope: !690, atomGroup: 125, atomRank: 1)
!699 = !DILocation(line: 228, column: 33, scope: !690, atomGroup: 129, atomRank: 1)
!700 = !DILocation(line: 229, column: 34, scope: !690, atomGroup: 130, atomRank: 1)
!701 = !DILocation(line: 222, column: 42, scope: !647, atomGroup: 24, atomRank: 2)
!702 = !DILocation(line: 222, column: 19, scope: !647, atomGroup: 12, atomRank: 1)
!703 = !DILocation(line: 222, column: 5, scope: !634, atomGroup: 13, atomRank: 1)
!704 = distinct !{!704, !705, !706}
!705 = !DILocation(line: 222, column: 5, scope: !634)
!706 = !DILocation(line: 231, column: 5, scope: !634)
!707 = !DILocation(line: 232, column: 1, scope: !634, atomGroup: 26, atomRank: 1)
!708 = !DISubprogram(name: "BtlChar_GetCount", scope: !25, file: !25, line: 27, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = distinct !DISubprogram(name: "BtlCharSnd_ClearRequests", scope: !25, file: !25, line: 235, type: !635, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !710, keyInstructions: true)
!710 = !{!711, !712, !713}
!711 = !DILocalVariable(name: "list", scope: !709, file: !25, line: 236, type: !246)
!712 = !DILocalVariable(name: "i", scope: !709, file: !25, line: 237, type: !19)
!713 = !DILocalVariable(name: "p", scope: !714, file: !25, line: 240, type: !644)
!714 = distinct !DILexicalBlock(scope: !715, file: !25, line: 239, column: 29)
!715 = distinct !DILexicalBlock(scope: !709, file: !25, line: 239, column: 5)
!716 = !DILocation(line: 236, column: 48, scope: !709)
!717 = !DILocation(line: 0, scope: !709)
!718 = !DILocation(line: 0, scope: !714)
!719 = !DILocation(line: 242, column: 12, scope: !714)
!720 = !DILocation(line: 242, column: 17, scope: !714, atomGroup: 6, atomRank: 1)
!721 = !DILocation(line: 243, column: 12, scope: !714)
!722 = !DILocation(line: 243, column: 15, scope: !714, atomGroup: 7, atomRank: 1)
!723 = !DILocation(line: 244, column: 12, scope: !714)
!724 = !DILocation(line: 244, column: 18, scope: !714, atomGroup: 8, atomRank: 1)
!725 = !DILocation(line: 242, column: 17, scope: !714, atomGroup: 136, atomRank: 1)
!726 = !DILocation(line: 243, column: 15, scope: !714, atomGroup: 137, atomRank: 1)
!727 = !DILocation(line: 244, column: 18, scope: !714, atomGroup: 138, atomRank: 1)
!728 = !DILocation(line: 242, column: 17, scope: !714, atomGroup: 142, atomRank: 1)
!729 = !DILocation(line: 243, column: 15, scope: !714, atomGroup: 143, atomRank: 1)
!730 = !DILocation(line: 244, column: 18, scope: !714, atomGroup: 144, atomRank: 1)
!731 = !DILocation(line: 242, column: 17, scope: !714, atomGroup: 148, atomRank: 1)
!732 = !DILocation(line: 243, column: 15, scope: !714, atomGroup: 149, atomRank: 1)
!733 = !DILocation(line: 244, column: 18, scope: !714, atomGroup: 150, atomRank: 1)
!734 = !DILocation(line: 246, column: 11, scope: !709)
!735 = !DILocation(line: 246, column: 17, scope: !709, atomGroup: 11, atomRank: 1)
!736 = !DILocation(line: 248, column: 19, scope: !709, atomGroup: 12, atomRank: 1)
!737 = !DILocation(line: 250, column: 1, scope: !709, atomGroup: 13, atomRank: 1)
!738 = distinct !DISubprogram(name: "BtlCharSnd_PlayRequests", scope: !25, file: !25, line: 253, type: !635, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !739, keyInstructions: true)
!739 = !{!740, !741, !742, !745, !746, !747, !748, !749, !750, !751, !755, !761, !762, !763, !764, !765, !768, !769, !770, !771}
!740 = !DILocalVariable(name: "list", scope: !738, file: !25, line: 254, type: !246)
!741 = !DILocalVariable(name: "i", scope: !738, file: !25, line: 255, type: !19)
!742 = !DILocalVariable(name: "req", scope: !743, file: !25, line: 258, type: !329)
!743 = distinct !DILexicalBlock(scope: !744, file: !25, line: 257, column: 39)
!744 = distinct !DILexicalBlock(scope: !738, file: !25, line: 257, column: 5)
!745 = !DILocalVariable(name: "vol", scope: !743, file: !25, line: 259, type: !19)
!746 = !DILocalVariable(name: "pan", scope: !743, file: !25, line: 260, type: !19)
!747 = !DILocalVariable(name: "owner", scope: !743, file: !25, line: 261, type: !19)
!748 = !DILocalVariable(name: "chr", scope: !743, file: !25, line: 262, type: !180)
!749 = !DILocalVariable(name: "chara", scope: !743, file: !25, line: 263, type: !19)
!750 = !DILocalVariable(name: "handle", scope: !743, file: !25, line: 264, type: !19)
!751 = !DILocalVariable(name: "member", scope: !752, file: !25, line: 291, type: !754)
!752 = distinct !DILexicalBlock(scope: !753, file: !25, line: 291, column: 13)
!753 = distinct !DILexicalBlock(scope: !743, file: !25, line: 282, column: 30)
!754 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!755 = !DILocalVariable(name: "__r2l2", scope: !756, file: !25, line: 304, type: !19)
!756 = distinct !DILexicalBlock(scope: !757, file: !25, line: 304, column: 22)
!757 = distinct !DILexicalBlock(scope: !758, file: !25, line: 301, column: 79)
!758 = distinct !DILexicalBlock(scope: !759, file: !25, line: 301, column: 21)
!759 = distinct !DILexicalBlock(scope: !760, file: !25, line: 300, column: 72)
!760 = distinct !DILexicalBlock(scope: !753, file: !25, line: 300, column: 17)
!761 = !DILocalVariable(name: "__r2l3", scope: !756, file: !25, line: 304, type: !5)
!762 = !DILocalVariable(name: "__r2l4", scope: !756, file: !25, line: 304, type: !19)
!763 = !DILocalVariable(name: "__r2l5", scope: !756, file: !25, line: 304, type: !19)
!764 = !DILocalVariable(name: "__r2l6", scope: !756, file: !25, line: 304, type: !51)
!765 = !DILocalVariable(name: "__r2l7", scope: !766, file: !25, line: 309, type: !19)
!766 = distinct !DILexicalBlock(scope: !767, file: !25, line: 309, column: 18)
!767 = distinct !DILexicalBlock(scope: !760, file: !25, line: 306, column: 20)
!768 = !DILocalVariable(name: "__r2l8", scope: !766, file: !25, line: 309, type: !5)
!769 = !DILocalVariable(name: "__r2l9", scope: !766, file: !25, line: 309, type: !19)
!770 = !DILocalVariable(name: "__r2l10", scope: !766, file: !25, line: 309, type: !19)
!771 = !DILocalVariable(name: "__r2l11", scope: !766, file: !25, line: 309, type: !51)
!772 = distinct !DIAssignID()
!773 = !DILocation(line: 0, scope: !743)
!774 = distinct !DIAssignID()
!775 = !DILocation(line: 254, column: 48, scope: !738)
!776 = !DILocation(line: 254, column: 59, scope: !738, atomGroup: 1, atomRank: 2)
!777 = !DILocation(line: 0, scope: !738)
!778 = !DILocation(line: 257, column: 27, scope: !744)
!779 = !DILocation(line: 257, column: 19, scope: !744, atomGroup: 154, atomRank: 1)
!780 = !DILocation(line: 257, column: 5, scope: !738, atomGroup: 155, atomRank: 1)
!781 = !DILocation(line: 258, column: 47, scope: !743, atomGroup: 5, atomRank: 2)
!782 = !DILocation(line: 259, column: 9, scope: !743)
!783 = !DILocation(line: 260, column: 9, scope: !743)
!784 = !DILocation(line: 267, column: 18, scope: !785)
!785 = distinct !DILexicalBlock(scope: !743, file: !25, line: 267, column: 13)
!786 = !DILocation(line: 267, column: 20, scope: !785)
!787 = !DILocation(line: 267, column: 26, scope: !785, atomGroup: 7, atomRank: 1)
!788 = !DILocation(line: 270, column: 15, scope: !743, atomGroup: 9, atomRank: 3)
!789 = !DILocation(line: 271, column: 64, scope: !743)
!790 = !DILocation(line: 271, column: 42, scope: !743)
!791 = !DILocation(line: 271, column: 17, scope: !743)
!792 = !DILocation(line: 271, column: 17, scope: !743, atomGroup: 10, atomRank: 2)
!793 = !DILocation(line: 272, column: 13, scope: !794)
!794 = distinct !DILexicalBlock(scope: !743, file: !25, line: 272, column: 13)
!795 = !DILocation(line: 272, column: 13, scope: !794, atomGroup: 11, atomRank: 2)
!796 = !DILocation(line: 272, column: 13, scope: !794, atomGroup: 11, atomRank: 1)
!797 = !DILocation(line: 278, column: 19, scope: !798, atomGroup: 13, atomRank: 2)
!798 = distinct !DILexicalBlock(scope: !743, file: !25, line: 278, column: 13)
!799 = !DILocation(line: 278, column: 24, scope: !798, atomGroup: 13, atomRank: 1)
!800 = !DILocation(line: 282, column: 24, scope: !743)
!801 = !DILocation(line: 282, column: 9, scope: !743, atomGroup: 16, atomRank: 1)
!802 = !DILocation(line: 284, column: 35, scope: !753)
!803 = !DILocation(line: 284, column: 65, scope: !753)
!804 = !DILocation(line: 284, column: 78, scope: !753)
!805 = !DILocation(line: 284, column: 13, scope: !753)
!806 = !DILocation(line: 285, column: 41, scope: !753)
!807 = !DILocation(line: 285, column: 45, scope: !753)
!808 = !DILocation(line: 285, column: 50, scope: !753)
!809 = !DILocation(line: 285, column: 13, scope: !753)
!810 = !DILocation(line: 286, column: 13, scope: !753, atomGroup: 17, atomRank: 1)
!811 = !DILocation(line: 289, column: 35, scope: !753)
!812 = !DILocation(line: 289, column: 65, scope: !753)
!813 = !DILocation(line: 289, column: 78, scope: !753)
!814 = !DILocation(line: 289, column: 13, scope: !753)
!815 = !DILocation(line: 291, column: 41, scope: !752, atomGroup: 18, atomRank: 3)
!816 = !DILocation(line: 291, column: 41, scope: !752, atomGroup: 18, atomRank: 2)
!817 = !DILocation(line: 0, scope: !752)
!818 = !DILocation(line: 291, column: 69, scope: !819, atomGroup: 19, atomRank: 2)
!819 = distinct !DILexicalBlock(scope: !752, file: !25, line: 291, column: 69)
!820 = !DILocation(line: 291, column: 69, scope: !819, atomGroup: 19, atomRank: 1)
!821 = !DILocation(line: 291, column: 97, scope: !819)
!822 = !DILocalVariable(name: "logical", arg: 1, scope: !823, file: !824, line: 6, type: !20)
!823 = distinct !DISubprogram(name: "GV_StreamDonor", scope: !824, file: !824, line: 6, type: !825, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !827, keyInstructions: true)
!824 = !DIFile(filename: "port/include/mod_gogetto_voice.h", directory: "/src")
!825 = !DISubroutineType(types: !826)
!826 = !{!20, !20, !20}
!827 = !{!822, !828}
!828 = !DILocalVariable(name: "original", arg: 2, scope: !823, file: !824, line: 6, type: !20)
!829 = !DILocation(line: 0, scope: !823, inlinedAt: !830)
!830 = distinct !DILocation(line: 291, column: 82, scope: !819)
!831 = !DILocation(line: 6, column: 53, scope: !823, inlinedAt: !830, atomGroup: 1, atomRank: 1)
!832 = !DILocation(line: 6, column: 53, scope: !823, inlinedAt: !830, atomGroup: 161, atomRank: 1)
!833 = !DILocation(line: 293, column: 52, scope: !753)
!834 = !DILocation(line: 293, column: 56, scope: !753)
!835 = !DILocation(line: 293, column: 61, scope: !753)
!836 = !DILocation(line: 293, column: 13, scope: !753)
!837 = !DILocation(line: 294, column: 13, scope: !753, atomGroup: 21, atomRank: 1)
!838 = !DILocation(line: 296, column: 35, scope: !753)
!839 = !DILocation(line: 296, column: 65, scope: !753)
!840 = !DILocation(line: 296, column: 78, scope: !753)
!841 = !DILocation(line: 296, column: 13, scope: !753)
!842 = !DILocation(line: 297, column: 38, scope: !753)
!843 = !DILocation(line: 297, column: 42, scope: !753)
!844 = !DILocation(line: 297, column: 47, scope: !753)
!845 = !DILocation(line: 297, column: 13, scope: !753)
!846 = !DILocation(line: 298, column: 13, scope: !753, atomGroup: 22, atomRank: 1)
!847 = !DILocation(line: 300, column: 30, scope: !760)
!848 = !DILocation(line: 300, column: 67, scope: !760)
!849 = !DILocation(line: 300, column: 17, scope: !760)
!850 = !DILocation(line: 300, column: 17, scope: !760, atomGroup: 23, atomRank: 2)
!851 = !DILocation(line: 300, column: 17, scope: !760, atomGroup: 23, atomRank: 1)
!852 = !DILocation(line: 301, column: 61, scope: !758)
!853 = !DILocation(line: 301, column: 54, scope: !758)
!854 = !DILocation(line: 301, column: 74, scope: !758)
!855 = !DILocation(line: 301, column: 22, scope: !758)
!856 = !DILocation(line: 301, column: 22, scope: !758, atomGroup: 24, atomRank: 2)
!857 = !DILocation(line: 301, column: 21, scope: !758, atomGroup: 24, atomRank: 1)
!858 = !DILocation(line: 302, column: 43, scope: !757)
!859 = !DILocation(line: 302, column: 73, scope: !757)
!860 = !DILocation(line: 302, column: 86, scope: !757)
!861 = !DILocation(line: 302, column: 21, scope: !757)
!862 = !DILocation(line: 303, column: 66, scope: !757)
!863 = !DILocation(line: 303, column: 43, scope: !757)
!864 = !DILocation(line: 303, column: 80, scope: !757)
!865 = !DILocation(line: 303, column: 84, scope: !757)
!866 = !DILocation(line: 303, column: 89, scope: !757)
!867 = !DILocation(line: 303, column: 30, scope: !757, atomGroup: 25, atomRank: 2)
!868 = !DILocation(line: 304, column: 53, scope: !756, atomGroup: 26, atomRank: 2)
!869 = !DILocation(line: 0, scope: !756)
!870 = !DILocation(line: 304, column: 87, scope: !756, atomGroup: 27, atomRank: 2)
!871 = !DILocation(line: 0, scope: !157, inlinedAt: !872)
!872 = distinct !DILocation(line: 304, column: 177, scope: !756)
!873 = !DILocation(line: 58, column: 9, scope: !162, inlinedAt: !872)
!874 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !872, atomGroup: 1, atomRank: 2)
!875 = !DILocation(line: 58, column: 19, scope: !162, inlinedAt: !872, atomGroup: 1, atomRank: 1)
!876 = !DILocation(line: 59, column: 28, scope: !166, inlinedAt: !872)
!877 = !DILocation(line: 59, column: 44, scope: !166, inlinedAt: !872)
!878 = !DILocation(line: 59, column: 17, scope: !166, inlinedAt: !872, atomGroup: 2, atomRank: 3)
!879 = !DILocation(line: 59, column: 16, scope: !166, inlinedAt: !872, atomGroup: 2, atomRank: 2)
!880 = !DILocation(line: 59, column: 9, scope: !166, inlinedAt: !872, atomGroup: 2, atomRank: 1)
!881 = !DILocation(line: 0, scope: !378, inlinedAt: !882)
!882 = distinct !DILocation(line: 304, column: 206, scope: !756)
!883 = !DILocation(line: 143, column: 9, scope: !393, inlinedAt: !882)
!884 = !DILocation(line: 143, column: 29, scope: !393, inlinedAt: !882, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 143, column: 29, scope: !393, inlinedAt: !882, atomGroup: 1, atomRank: 1)
!886 = !DILocation(line: 145, column: 37, scope: !390, inlinedAt: !882, atomGroup: 5, atomRank: 2)
!887 = !DILocation(line: 0, scope: !390, inlinedAt: !882)
!888 = !DILocation(line: 147, column: 17, scope: !401, inlinedAt: !882)
!889 = !DILocation(line: 147, column: 30, scope: !401, inlinedAt: !882)
!890 = !DILocation(line: 147, column: 37, scope: !401, inlinedAt: !882, atomGroup: 6, atomRank: 2)
!891 = !DILocation(line: 147, column: 41, scope: !401, inlinedAt: !882, atomGroup: 6, atomRank: 1)
!892 = !DILocation(line: 147, column: 37, scope: !401, inlinedAt: !882, atomGroup: 77, atomRank: 2)
!893 = !DILocation(line: 147, column: 41, scope: !401, inlinedAt: !882, atomGroup: 77, atomRank: 1)
!894 = !DILocation(line: 145, column: 32, scope: !390, inlinedAt: !882)
!895 = !DILocation(line: 145, column: 37, scope: !390, inlinedAt: !882, atomGroup: 81, atomRank: 2)
!896 = !DILocation(line: 147, column: 37, scope: !401, inlinedAt: !882, atomGroup: 82, atomRank: 2)
!897 = !DILocation(line: 147, column: 41, scope: !401, inlinedAt: !882, atomGroup: 82, atomRank: 1)
!898 = !DILocation(line: 145, column: 37, scope: !390, inlinedAt: !882, atomGroup: 86, atomRank: 2)
!899 = !DILocation(line: 147, column: 37, scope: !401, inlinedAt: !882, atomGroup: 87, atomRank: 2)
!900 = !DILocation(line: 147, column: 41, scope: !401, inlinedAt: !882, atomGroup: 87, atomRank: 1)
!901 = !DILocation(line: 148, column: 37, scope: !415, inlinedAt: !882, atomGroup: 8, atomRank: 1)
!902 = !DILocation(line: 149, column: 30, scope: !415, inlinedAt: !882)
!903 = !DILocation(line: 149, column: 35, scope: !415, inlinedAt: !882, atomGroup: 9, atomRank: 1)
!904 = !DILocation(line: 150, column: 35, scope: !415, inlinedAt: !882, atomGroup: 10, atomRank: 2)
!905 = !DILocation(line: 150, column: 30, scope: !415, inlinedAt: !882)
!906 = !DILocation(line: 150, column: 33, scope: !415, inlinedAt: !882, atomGroup: 10, atomRank: 1)
!907 = !DILocation(line: 151, column: 27, scope: !415, inlinedAt: !882, atomGroup: 11, atomRank: 1)
!908 = !DILocation(line: 307, column: 39, scope: !767)
!909 = !DILocation(line: 307, column: 69, scope: !767)
!910 = !DILocation(line: 307, column: 82, scope: !767)
!911 = !DILocation(line: 307, column: 17, scope: !767)
!912 = !DILocation(line: 308, column: 62, scope: !767)
!913 = !DILocation(line: 308, column: 39, scope: !767)
!914 = !DILocation(line: 308, column: 76, scope: !767)
!915 = !DILocation(line: 308, column: 80, scope: !767)
!916 = !DILocation(line: 308, column: 85, scope: !767)
!917 = !DILocation(line: 308, column: 26, scope: !767, atomGroup: 31, atomRank: 2)
!918 = !DILocation(line: 309, column: 49, scope: !766, atomGroup: 32, atomRank: 2)
!919 = !DILocation(line: 0, scope: !766)
!920 = !DILocation(line: 309, column: 83, scope: !766, atomGroup: 33, atomRank: 2)
!921 = !DILocation(line: 0, scope: !48, inlinedAt: !922)
!922 = distinct !DILocation(line: 309, column: 175, scope: !766)
!923 = !DILocation(line: 50, column: 9, scope: !147, inlinedAt: !922)
!924 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !922, atomGroup: 1, atomRank: 2)
!925 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !922, atomGroup: 1, atomRank: 1)
!926 = !DILocation(line: 51, column: 28, scope: !151, inlinedAt: !922)
!927 = !DILocation(line: 51, column: 40, scope: !151, inlinedAt: !922)
!928 = !DILocation(line: 51, column: 17, scope: !151, inlinedAt: !922, atomGroup: 2, atomRank: 3)
!929 = !DILocation(line: 51, column: 16, scope: !151, inlinedAt: !922, atomGroup: 2, atomRank: 2)
!930 = !DILocation(line: 51, column: 9, scope: !151, inlinedAt: !922, atomGroup: 2, atomRank: 1)
!931 = !DILocation(line: 0, scope: !378, inlinedAt: !932)
!932 = distinct !DILocation(line: 309, column: 200, scope: !766)
!933 = !DILocation(line: 143, column: 9, scope: !393, inlinedAt: !932)
!934 = !DILocation(line: 143, column: 29, scope: !393, inlinedAt: !932, atomGroup: 1, atomRank: 2)
!935 = !DILocation(line: 143, column: 29, scope: !393, inlinedAt: !932, atomGroup: 1, atomRank: 1)
!936 = !DILocation(line: 145, column: 37, scope: !390, inlinedAt: !932, atomGroup: 5, atomRank: 2)
!937 = !DILocation(line: 0, scope: !390, inlinedAt: !932)
!938 = !DILocation(line: 147, column: 17, scope: !401, inlinedAt: !932)
!939 = !DILocation(line: 148, column: 37, scope: !415, inlinedAt: !932, atomGroup: 8, atomRank: 1)
!940 = !DILocation(line: 149, column: 30, scope: !415, inlinedAt: !932)
!941 = !DILocation(line: 149, column: 35, scope: !415, inlinedAt: !932, atomGroup: 9, atomRank: 1)
!942 = !DILocation(line: 150, column: 35, scope: !415, inlinedAt: !932, atomGroup: 10, atomRank: 2)
!943 = !DILocation(line: 150, column: 30, scope: !415, inlinedAt: !932)
!944 = !DILocation(line: 150, column: 33, scope: !415, inlinedAt: !932, atomGroup: 10, atomRank: 1)
!945 = !DILocation(line: 151, column: 27, scope: !415, inlinedAt: !932, atomGroup: 11, atomRank: 1)
!946 = !DILocation(line: 313, column: 5, scope: !744)
!947 = !DILocation(line: 257, column: 35, scope: !744, atomGroup: 38, atomRank: 2)
!948 = !DILocation(line: 257, column: 19, scope: !744, atomGroup: 3, atomRank: 1)
!949 = !DILocation(line: 257, column: 5, scope: !738, atomGroup: 4, atomRank: 1)
!950 = distinct !{!950, !951, !952}
!951 = !DILocation(line: 257, column: 5, scope: !738)
!952 = !DILocation(line: 313, column: 5, scope: !738)
!953 = !DILocation(line: 314, column: 37, scope: !738)
!954 = !DILocation(line: 314, column: 5, scope: !738)
!955 = !DILocation(line: 315, column: 37, scope: !738)
!956 = !DILocation(line: 315, column: 5, scope: !738)
!957 = !DILocation(line: 321, column: 25, scope: !958)
!958 = distinct !DILexicalBlock(scope: !959, file: !25, line: 321, column: 9)
!959 = distinct !DILexicalBlock(scope: !738, file: !25, line: 317, column: 5)
!960 = !DILocation(line: 321, column: 23, scope: !958, atomGroup: 156, atomRank: 1)
!961 = !DILocation(line: 321, column: 9, scope: !959, atomGroup: 157, atomRank: 1)
!962 = !DILocation(line: 322, column: 17, scope: !963)
!963 = distinct !DILexicalBlock(scope: !964, file: !25, line: 322, column: 17)
!964 = distinct !DILexicalBlock(scope: !958, file: !25, line: 321, column: 50)
!965 = !DILocation(line: 322, column: 32, scope: !963, atomGroup: 43, atomRank: 2)
!966 = !DILocation(line: 322, column: 32, scope: !963, atomGroup: 43, atomRank: 1)
!967 = !DILocation(line: 323, column: 49, scope: !968)
!968 = distinct !DILexicalBlock(scope: !963, file: !25, line: 322, column: 38)
!969 = !DILocation(line: 323, column: 17, scope: !968)
!970 = !DILocation(line: 324, column: 13, scope: !968)
!971 = !DILocation(line: 321, column: 46, scope: !958, atomGroup: 44, atomRank: 2)
!972 = !DILocation(line: 321, column: 23, scope: !958, atomGroup: 41, atomRank: 1)
!973 = !DILocation(line: 321, column: 9, scope: !959, atomGroup: 42, atomRank: 1)
!974 = distinct !{!974, !975, !976}
!975 = !DILocation(line: 321, column: 9, scope: !959)
!976 = !DILocation(line: 325, column: 9, scope: !959)
!977 = !DILocation(line: 328, column: 1, scope: !738, atomGroup: 46, atomRank: 1)
!978 = !DISubprogram(name: "BtlChar_GetObj", scope: !25, file: !25, line: 29, type: !979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!979 = !DISubroutineType(types: !980)
!980 = !{!981, !67}
!981 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!982 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !25, file: !25, line: 30, type: !983, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!983 = !DISubroutineType(types: !984)
!984 = !{!19, !67}
!985 = !DISubprogram(name: "StreamSe_Play", scope: !986, file: !986, line: 93, type: !987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!986 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!987 = !DISubroutineType(types: !988)
!988 = !{null, !19, !19, !19, !19}
!989 = !DISubprogram(name: "BtlMember_GetActive", scope: !25, file: !25, line: 42, type: !990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!990 = !DISubroutineType(types: !991)
!991 = !{!981, !981}
!992 = !DISubprogram(name: "Voice_PlayCharaEx", scope: !986, file: !986, line: 81, type: !993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = !DISubroutineType(types: !994)
!994 = !{null, !19, !19, !19, !19, !19}
!995 = !DISubprogram(name: "Voice_Play", scope: !986, file: !986, line: 83, type: !987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubprogram(name: "Snd_IsLoopSe", scope: !506, file: !506, line: 209, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubroutineType(types: !998)
!998 = !{!19, !999, !19}
!999 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !1000)
!1000 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!1001 = !DISubprogram(name: "Snd_PlaySeEx", scope: !506, file: !506, line: 200, type: !1002, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{!19, !999, !19, !19, !19, !19}
!1004 = distinct !DISubprogram(name: "BtlCharSnd_RequestAt", scope: !25, file: !25, line: 331, type: !1005, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1007, keyInstructions: true)
!1005 = !DISubroutineType(types: !1006)
!1006 = !{null, !319, !19, !19, !261, !261}
!1007 = !{!1008, !1009, !1010, !1011, !1012}
!1008 = !DILocalVariable(name: "pos", arg: 1, scope: !1004, file: !25, line: 331, type: !319)
!1009 = !DILocalVariable(name: "kind", arg: 2, scope: !1004, file: !25, line: 331, type: !19)
!1010 = !DILocalVariable(name: "id", arg: 3, scope: !1004, file: !25, line: 331, type: !19)
!1011 = !DILocalVariable(name: "near", arg: 4, scope: !1004, file: !25, line: 331, type: !261)
!1012 = !DILocalVariable(name: "far", arg: 5, scope: !1004, file: !25, line: 331, type: !261)
!1013 = !DILocation(line: 0, scope: !1004)
!1014 = !DILocation(line: 0, scope: !316, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 332, column: 5, scope: !1004)
!1016 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1015)
!1017 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1015, atomGroup: 2, atomRank: 2)
!1018 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1015, atomGroup: 2, atomRank: 1)
!1019 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1015, atomGroup: 1, atomRank: 2)
!1020 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1015)
!1021 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1015, atomGroup: 3, atomRank: 3)
!1022 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1015, atomGroup: 4, atomRank: 2)
!1023 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1015, atomGroup: 5, atomRank: 1)
!1024 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1015)
!1025 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1015, atomGroup: 7, atomRank: 1)
!1026 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1015)
!1027 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1015, atomGroup: 8, atomRank: 1)
!1028 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1015, atomGroup: 9, atomRank: 2)
!1029 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1015)
!1030 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1015, atomGroup: 9, atomRank: 1)
!1031 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1015, atomGroup: 10, atomRank: 2)
!1032 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1015, atomGroup: 10, atomRank: 1)
!1033 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1015, atomGroup: 11, atomRank: 1)
!1034 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1015)
!1035 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1015)
!1036 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1015)
!1037 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1015)
!1038 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1015, atomGroup: 12, atomRank: 1)
!1039 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1015, atomGroup: 13, atomRank: 2)
!1040 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1015)
!1041 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1015, atomGroup: 13, atomRank: 1)
!1042 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1015)
!1043 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1015, atomGroup: 14, atomRank: 1)
!1044 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1015, atomGroup: 15, atomRank: 1)
!1045 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1015)
!1046 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1015, atomGroup: 16, atomRank: 1)
!1047 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1015)
!1048 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1015, atomGroup: 17, atomRank: 2)
!1049 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1015, atomGroup: 17, atomRank: 1)
!1050 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1015)
!1051 = !DILocation(line: 333, column: 1, scope: !1004, atomGroup: 1, atomRank: 1)
!1052 = distinct !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !25, file: !25, line: 336, type: !1053, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1055, keyInstructions: true)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{null, !67, !19}
!1055 = !{!1056, !1057, !1058}
!1056 = !DILocalVariable(name: "chr", arg: 1, scope: !1052, file: !25, line: 336, type: !67)
!1057 = !DILocalVariable(name: "id", arg: 2, scope: !1052, file: !25, line: 336, type: !19)
!1058 = !DILocalVariable(name: "pos", scope: !1052, file: !25, line: 337, type: !9)
!1059 = distinct !DIAssignID()
!1060 = !DILocation(line: 0, scope: !1052)
!1061 = !DILocation(line: 337, column: 5, scope: !1052)
!1062 = !DILocation(line: 339, column: 32, scope: !1052)
!1063 = !DILocation(line: 339, column: 5, scope: !1052)
!1064 = !DILocation(line: 340, column: 35, scope: !1052)
!1065 = !DILocation(line: 0, scope: !316, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 340, column: 5, scope: !1052)
!1067 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1066)
!1068 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1066, atomGroup: 2, atomRank: 2)
!1069 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1066, atomGroup: 2, atomRank: 1)
!1070 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1066, atomGroup: 1, atomRank: 2)
!1071 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1066)
!1072 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1066, atomGroup: 3, atomRank: 3)
!1073 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1066, atomGroup: 4, atomRank: 2)
!1074 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1066, atomGroup: 5, atomRank: 1)
!1075 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1066)
!1076 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1066, atomGroup: 7, atomRank: 1)
!1077 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1066)
!1078 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1066, atomGroup: 8, atomRank: 1)
!1079 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1066, atomGroup: 9, atomRank: 2)
!1080 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1066)
!1081 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1066, atomGroup: 9, atomRank: 1)
!1082 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1066, atomGroup: 10, atomRank: 2)
!1083 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1066, atomGroup: 10, atomRank: 1)
!1084 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1066, atomGroup: 11, atomRank: 1)
!1085 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1066)
!1086 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1066)
!1087 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1066, atomGroup: 12, atomRank: 2)
!1088 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1066)
!1089 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1066)
!1090 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1066, atomGroup: 12, atomRank: 1)
!1091 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1066)
!1092 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1066, atomGroup: 13, atomRank: 1)
!1093 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1066)
!1094 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1066, atomGroup: 14, atomRank: 1)
!1095 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1066, atomGroup: 15, atomRank: 1)
!1096 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1066)
!1097 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1066, atomGroup: 16, atomRank: 1)
!1098 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1066)
!1099 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1066, atomGroup: 17, atomRank: 2)
!1100 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1066, atomGroup: 17, atomRank: 1)
!1101 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1066)
!1102 = !DILocation(line: 341, column: 1, scope: !1052)
!1103 = !DILocation(line: 341, column: 1, scope: !1052, atomGroup: 1, atomRank: 1)
!1104 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !25, file: !25, line: 37, type: !1105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{null, !19, !19, !319}
!1107 = distinct !DISubprogram(name: "BtlCharSnd_PlayCommonFar", scope: !25, file: !25, line: 344, type: !1053, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1108, keyInstructions: true)
!1108 = !{!1109, !1110, !1111}
!1109 = !DILocalVariable(name: "chr", arg: 1, scope: !1107, file: !25, line: 344, type: !67)
!1110 = !DILocalVariable(name: "id", arg: 2, scope: !1107, file: !25, line: 344, type: !19)
!1111 = !DILocalVariable(name: "pos", scope: !1107, file: !25, line: 345, type: !9)
!1112 = distinct !DIAssignID()
!1113 = !DILocation(line: 0, scope: !1107)
!1114 = !DILocation(line: 345, column: 5, scope: !1107)
!1115 = !DILocation(line: 347, column: 32, scope: !1107)
!1116 = !DILocation(line: 347, column: 5, scope: !1107)
!1117 = !DILocation(line: 348, column: 35, scope: !1107)
!1118 = !DILocation(line: 0, scope: !316, inlinedAt: !1119)
!1119 = distinct !DILocation(line: 348, column: 5, scope: !1107)
!1120 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1119)
!1121 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1119, atomGroup: 2, atomRank: 2)
!1122 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1119, atomGroup: 2, atomRank: 1)
!1123 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1119, atomGroup: 1, atomRank: 2)
!1124 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1119)
!1125 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1119, atomGroup: 3, atomRank: 3)
!1126 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1119, atomGroup: 4, atomRank: 2)
!1127 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1119, atomGroup: 5, atomRank: 1)
!1128 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1119)
!1129 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1119, atomGroup: 7, atomRank: 1)
!1130 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1119)
!1131 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1119, atomGroup: 8, atomRank: 1)
!1132 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1119, atomGroup: 9, atomRank: 2)
!1133 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1119)
!1134 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1119, atomGroup: 9, atomRank: 1)
!1135 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1119, atomGroup: 10, atomRank: 2)
!1136 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1119, atomGroup: 10, atomRank: 1)
!1137 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1119, atomGroup: 11, atomRank: 1)
!1138 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1119)
!1139 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1119)
!1140 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1119, atomGroup: 12, atomRank: 2)
!1141 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1119)
!1142 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1119)
!1143 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1119, atomGroup: 12, atomRank: 1)
!1144 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1119)
!1145 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1119, atomGroup: 13, atomRank: 1)
!1146 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1119)
!1147 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1119, atomGroup: 14, atomRank: 1)
!1148 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1119, atomGroup: 15, atomRank: 1)
!1149 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1119)
!1150 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1119, atomGroup: 16, atomRank: 1)
!1151 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1119)
!1152 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1119, atomGroup: 17, atomRank: 2)
!1153 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1119, atomGroup: 17, atomRank: 1)
!1154 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1119)
!1155 = !DILocation(line: 349, column: 1, scope: !1107)
!1156 = !DILocation(line: 349, column: 1, scope: !1107, atomGroup: 1, atomRank: 1)
!1157 = distinct !DISubprogram(name: "BtlCharSnd_PlayBank8", scope: !25, file: !25, line: 352, type: !1053, scopeLine: 352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1158, keyInstructions: true)
!1158 = !{!1159, !1160, !1161}
!1159 = !DILocalVariable(name: "chr", arg: 1, scope: !1157, file: !25, line: 352, type: !67)
!1160 = !DILocalVariable(name: "id", arg: 2, scope: !1157, file: !25, line: 352, type: !19)
!1161 = !DILocalVariable(name: "pos", scope: !1157, file: !25, line: 353, type: !9)
!1162 = distinct !DIAssignID()
!1163 = !DILocation(line: 0, scope: !1157)
!1164 = !DILocation(line: 353, column: 5, scope: !1157)
!1165 = !DILocation(line: 355, column: 32, scope: !1157)
!1166 = !DILocation(line: 355, column: 5, scope: !1157)
!1167 = !DILocation(line: 356, column: 35, scope: !1157)
!1168 = !DILocation(line: 0, scope: !316, inlinedAt: !1169)
!1169 = distinct !DILocation(line: 356, column: 5, scope: !1157)
!1170 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1169)
!1171 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1169, atomGroup: 2, atomRank: 2)
!1172 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1169, atomGroup: 2, atomRank: 1)
!1173 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1169, atomGroup: 1, atomRank: 2)
!1174 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1169)
!1175 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1169, atomGroup: 3, atomRank: 3)
!1176 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1169, atomGroup: 4, atomRank: 2)
!1177 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1169, atomGroup: 5, atomRank: 1)
!1178 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1169)
!1179 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1169, atomGroup: 7, atomRank: 1)
!1180 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1169)
!1181 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1169, atomGroup: 8, atomRank: 1)
!1182 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1169, atomGroup: 9, atomRank: 2)
!1183 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1169)
!1184 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1169, atomGroup: 9, atomRank: 1)
!1185 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1169, atomGroup: 10, atomRank: 2)
!1186 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1169, atomGroup: 10, atomRank: 1)
!1187 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1169, atomGroup: 11, atomRank: 1)
!1188 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1169)
!1189 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1169)
!1190 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1169, atomGroup: 12, atomRank: 2)
!1191 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1169)
!1192 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1169)
!1193 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1169, atomGroup: 12, atomRank: 1)
!1194 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1169)
!1195 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1169, atomGroup: 13, atomRank: 1)
!1196 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1169)
!1197 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1169, atomGroup: 14, atomRank: 1)
!1198 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1169, atomGroup: 15, atomRank: 1)
!1199 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1169)
!1200 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1169, atomGroup: 16, atomRank: 1)
!1201 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1169)
!1202 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1169, atomGroup: 17, atomRank: 2)
!1203 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1169, atomGroup: 17, atomRank: 1)
!1204 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1169)
!1205 = !DILocation(line: 357, column: 1, scope: !1157)
!1206 = !DILocation(line: 357, column: 1, scope: !1157, atomGroup: 1, atomRank: 1)
!1207 = distinct !DISubprogram(name: "BtlCharSnd_PlayOwn", scope: !25, file: !25, line: 360, type: !1053, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1208, keyInstructions: true)
!1208 = !{!1209, !1210, !1211}
!1209 = !DILocalVariable(name: "chr", arg: 1, scope: !1207, file: !25, line: 360, type: !67)
!1210 = !DILocalVariable(name: "id", arg: 2, scope: !1207, file: !25, line: 360, type: !19)
!1211 = !DILocalVariable(name: "pos", scope: !1207, file: !25, line: 361, type: !9)
!1212 = distinct !DIAssignID()
!1213 = !DILocation(line: 0, scope: !1207)
!1214 = !DILocation(line: 361, column: 5, scope: !1207)
!1215 = !DILocation(line: 363, column: 32, scope: !1207)
!1216 = !DILocation(line: 363, column: 5, scope: !1207)
!1217 = !DILocation(line: 364, column: 35, scope: !1207)
!1218 = !DILocation(line: 364, column: 55, scope: !1207)
!1219 = !DILocation(line: 0, scope: !316, inlinedAt: !1220)
!1220 = distinct !DILocation(line: 364, column: 5, scope: !1207)
!1221 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1220)
!1222 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1220, atomGroup: 2, atomRank: 2)
!1223 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1220, atomGroup: 2, atomRank: 1)
!1224 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1220, atomGroup: 1, atomRank: 2)
!1225 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1220)
!1226 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1220, atomGroup: 3, atomRank: 3)
!1227 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1220, atomGroup: 4, atomRank: 2)
!1228 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1220, atomGroup: 5, atomRank: 1)
!1229 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1220)
!1230 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1220, atomGroup: 7, atomRank: 1)
!1231 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1220)
!1232 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1220, atomGroup: 8, atomRank: 1)
!1233 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1220, atomGroup: 9, atomRank: 2)
!1234 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1220)
!1235 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1220, atomGroup: 9, atomRank: 1)
!1236 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1220, atomGroup: 10, atomRank: 2)
!1237 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1220, atomGroup: 10, atomRank: 1)
!1238 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1220, atomGroup: 11, atomRank: 1)
!1239 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1220)
!1240 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1220)
!1241 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1220, atomGroup: 12, atomRank: 2)
!1242 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1220)
!1243 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1220)
!1244 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1220, atomGroup: 12, atomRank: 1)
!1245 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1220, atomGroup: 13, atomRank: 2)
!1246 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1220)
!1247 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1220, atomGroup: 13, atomRank: 1)
!1248 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1220)
!1249 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1220, atomGroup: 14, atomRank: 1)
!1250 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1220, atomGroup: 15, atomRank: 1)
!1251 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1220)
!1252 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1220, atomGroup: 16, atomRank: 1)
!1253 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1220)
!1254 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1220, atomGroup: 17, atomRank: 2)
!1255 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1220, atomGroup: 17, atomRank: 1)
!1256 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1220)
!1257 = !DILocation(line: 365, column: 1, scope: !1207)
!1258 = !DILocation(line: 365, column: 1, scope: !1207, atomGroup: 1, atomRank: 1)
!1259 = distinct !DISubprogram(name: "BtlCharSnd_PlayStream", scope: !25, file: !25, line: 368, type: !1053, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1260, keyInstructions: true)
!1260 = !{!1261, !1262, !1263}
!1261 = !DILocalVariable(name: "chr", arg: 1, scope: !1259, file: !25, line: 368, type: !67)
!1262 = !DILocalVariable(name: "id", arg: 2, scope: !1259, file: !25, line: 368, type: !19)
!1263 = !DILocalVariable(name: "pos", scope: !1259, file: !25, line: 369, type: !9)
!1264 = distinct !DIAssignID()
!1265 = !DILocation(line: 0, scope: !1259)
!1266 = !DILocation(line: 369, column: 5, scope: !1259)
!1267 = !DILocation(line: 371, column: 32, scope: !1259)
!1268 = !DILocation(line: 371, column: 5, scope: !1259)
!1269 = !DILocation(line: 372, column: 35, scope: !1259)
!1270 = !DILocation(line: 0, scope: !316, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 372, column: 5, scope: !1259)
!1272 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1271)
!1273 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1271, atomGroup: 2, atomRank: 2)
!1274 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1271, atomGroup: 2, atomRank: 1)
!1275 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1271, atomGroup: 1, atomRank: 2)
!1276 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1271)
!1277 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1271, atomGroup: 3, atomRank: 3)
!1278 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1271, atomGroup: 4, atomRank: 2)
!1279 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1271, atomGroup: 5, atomRank: 1)
!1280 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1271)
!1281 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1271, atomGroup: 7, atomRank: 1)
!1282 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1271)
!1283 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1271, atomGroup: 8, atomRank: 1)
!1284 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1271, atomGroup: 9, atomRank: 2)
!1285 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1271)
!1286 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1271, atomGroup: 9, atomRank: 1)
!1287 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1271, atomGroup: 10, atomRank: 2)
!1288 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1271, atomGroup: 10, atomRank: 1)
!1289 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1271, atomGroup: 11, atomRank: 1)
!1290 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1271)
!1291 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1271)
!1292 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1271, atomGroup: 12, atomRank: 2)
!1293 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1271)
!1294 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1271)
!1295 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1271, atomGroup: 12, atomRank: 1)
!1296 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1271)
!1297 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1271, atomGroup: 13, atomRank: 1)
!1298 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1271)
!1299 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1271, atomGroup: 14, atomRank: 1)
!1300 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1271, atomGroup: 15, atomRank: 1)
!1301 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1271)
!1302 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1271, atomGroup: 16, atomRank: 1)
!1303 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1271)
!1304 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1271, atomGroup: 17, atomRank: 2)
!1305 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1271, atomGroup: 17, atomRank: 1)
!1306 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1271)
!1307 = !DILocation(line: 373, column: 1, scope: !1259)
!1308 = !DILocation(line: 373, column: 1, scope: !1259, atomGroup: 1, atomRank: 1)
!1309 = distinct !DISubprogram(name: "BtlCharSnd_PlayVoice", scope: !25, file: !25, line: 376, type: !1053, scopeLine: 376, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1310, keyInstructions: true)
!1310 = !{!1311, !1312, !1313}
!1311 = !DILocalVariable(name: "chr", arg: 1, scope: !1309, file: !25, line: 376, type: !67)
!1312 = !DILocalVariable(name: "line", arg: 2, scope: !1309, file: !25, line: 376, type: !19)
!1313 = !DILocalVariable(name: "pos", scope: !1309, file: !25, line: 377, type: !9)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 0, scope: !1309)
!1316 = !DILocation(line: 377, column: 5, scope: !1309)
!1317 = !DILocation(line: 379, column: 32, scope: !1309)
!1318 = !DILocation(line: 379, column: 5, scope: !1309)
!1319 = !DILocation(line: 380, column: 35, scope: !1309)
!1320 = !DILocation(line: 380, column: 55, scope: !1309)
!1321 = !DILocation(line: 0, scope: !316, inlinedAt: !1322)
!1322 = distinct !DILocation(line: 380, column: 5, scope: !1309)
!1323 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1322)
!1324 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1322, atomGroup: 2, atomRank: 2)
!1325 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1322, atomGroup: 2, atomRank: 1)
!1326 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1322, atomGroup: 1, atomRank: 2)
!1327 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1322)
!1328 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1322, atomGroup: 3, atomRank: 3)
!1329 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1322, atomGroup: 4, atomRank: 2)
!1330 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1322, atomGroup: 5, atomRank: 1)
!1331 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1322)
!1332 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1322, atomGroup: 7, atomRank: 1)
!1333 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1322)
!1334 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1322, atomGroup: 8, atomRank: 1)
!1335 = !DILocation(line: 123, column: 46, scope: !344, inlinedAt: !1322, atomGroup: 9, atomRank: 2)
!1336 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1322)
!1337 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1322, atomGroup: 9, atomRank: 1)
!1338 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1322, atomGroup: 10, atomRank: 2)
!1339 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1322, atomGroup: 10, atomRank: 1)
!1340 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1322, atomGroup: 11, atomRank: 1)
!1341 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1322)
!1342 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1322)
!1343 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1322, atomGroup: 12, atomRank: 2)
!1344 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1322)
!1345 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1322)
!1346 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1322, atomGroup: 12, atomRank: 1)
!1347 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1322, atomGroup: 13, atomRank: 2)
!1348 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1322)
!1349 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1322, atomGroup: 13, atomRank: 1)
!1350 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1322)
!1351 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1322, atomGroup: 14, atomRank: 1)
!1352 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1322, atomGroup: 15, atomRank: 1)
!1353 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1322)
!1354 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1322, atomGroup: 16, atomRank: 1)
!1355 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1322)
!1356 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1322, atomGroup: 17, atomRank: 2)
!1357 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1322, atomGroup: 17, atomRank: 1)
!1358 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1322)
!1359 = !DILocation(line: 381, column: 1, scope: !1309)
!1360 = !DILocation(line: 381, column: 1, scope: !1309, atomGroup: 1, atomRank: 1)
!1361 = distinct !DISubprogram(name: "BtlCharSnd_PlayTechSounds", scope: !25, file: !25, line: 384, type: !425, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1362, keyInstructions: true)
!1362 = !{!1363, !1364, !1365, !1366, !1368}
!1363 = !DILocalVariable(name: "chr", arg: 1, scope: !1361, file: !25, line: 384, type: !67)
!1364 = !DILocalVariable(name: "line", scope: !1361, file: !25, line: 385, type: !19)
!1365 = !DILocalVariable(name: "se", scope: !1361, file: !25, line: 386, type: !19)
!1366 = !DILocalVariable(name: "obj", scope: !1361, file: !25, line: 387, type: !1367)
!1367 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1368 = !DILocalVariable(name: "slot", scope: !1361, file: !25, line: 388, type: !19)
!1369 = distinct !DIAssignID()
!1370 = distinct !DIAssignID()
!1371 = distinct !DIAssignID()
!1372 = distinct !DIAssignID()
!1373 = distinct !DIAssignID()
!1374 = distinct !DIAssignID()
!1375 = !DILocation(line: 0, scope: !1361)
!1376 = !DILocation(line: 387, column: 33, scope: !1361, atomGroup: 3, atomRank: 3)
!1377 = !DILocation(line: 388, column: 16, scope: !1361, atomGroup: 4, atomRank: 2)
!1378 = !DILocation(line: 390, column: 14, scope: !1379, atomGroup: 5, atomRank: 2)
!1379 = distinct !DILexicalBlock(scope: !1361, file: !25, line: 390, column: 9)
!1380 = !DILocation(line: 390, column: 14, scope: !1379, atomGroup: 5, atomRank: 1)
!1381 = !DILocation(line: 393, column: 5, scope: !1361, atomGroup: 7, atomRank: 1)
!1382 = !DILocation(line: 401, column: 9, scope: !1383, atomGroup: 13, atomRank: 1)
!1383 = distinct !DILexicalBlock(scope: !1361, file: !25, line: 393, column: 19)
!1384 = !DILocation(line: 409, column: 9, scope: !1383, atomGroup: 19, atomRank: 1)
!1385 = !DILocation(line: 413, column: 9, scope: !1383, atomGroup: 22, atomRank: 1)
!1386 = !DILocation(line: 416, column: 13, scope: !1387)
!1387 = distinct !DILexicalBlock(scope: !1388, file: !25, line: 416, column: 13)
!1388 = distinct !DILexicalBlock(scope: !1389, file: !25, line: 415, column: 18)
!1389 = distinct !DILexicalBlock(scope: !1361, file: !25, line: 415, column: 9)
!1390 = !DILocation(line: 416, column: 13, scope: !1387, atomGroup: 24, atomRank: 2)
!1391 = !DILocation(line: 416, column: 13, scope: !1387, atomGroup: 24, atomRank: 1)
!1392 = !DILocation(line: 0, scope: !1207, inlinedAt: !1393)
!1393 = distinct !DILocation(line: 417, column: 13, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1387, file: !25, line: 416, column: 45)
!1395 = !DILocation(line: 361, column: 5, scope: !1207, inlinedAt: !1393)
!1396 = !DILocation(line: 363, column: 32, scope: !1207, inlinedAt: !1393)
!1397 = !DILocation(line: 363, column: 5, scope: !1207, inlinedAt: !1393)
!1398 = !DILocation(line: 364, column: 35, scope: !1207, inlinedAt: !1393)
!1399 = !DILocation(line: 364, column: 55, scope: !1207, inlinedAt: !1393)
!1400 = !DILocation(line: 0, scope: !316, inlinedAt: !1401)
!1401 = distinct !DILocation(line: 364, column: 5, scope: !1207, inlinedAt: !1393)
!1402 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1401)
!1403 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1401, atomGroup: 2, atomRank: 2)
!1404 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1401, atomGroup: 2, atomRank: 1)
!1405 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1401, atomGroup: 1, atomRank: 2)
!1406 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1401)
!1407 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1401, atomGroup: 3, atomRank: 3)
!1408 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1401, atomGroup: 4, atomRank: 2)
!1409 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1401, atomGroup: 5, atomRank: 1)
!1410 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1401)
!1411 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1401, atomGroup: 7, atomRank: 1)
!1412 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1401)
!1413 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1401, atomGroup: 8, atomRank: 1)
!1414 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1401)
!1415 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1401, atomGroup: 9, atomRank: 1)
!1416 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1401, atomGroup: 10, atomRank: 2)
!1417 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1401, atomGroup: 10, atomRank: 1)
!1418 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1401, atomGroup: 11, atomRank: 1)
!1419 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1401)
!1420 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1401)
!1421 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1401, atomGroup: 12, atomRank: 2)
!1422 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1401)
!1423 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1401)
!1424 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1401, atomGroup: 12, atomRank: 1)
!1425 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1401, atomGroup: 13, atomRank: 2)
!1426 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1401)
!1427 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1401, atomGroup: 13, atomRank: 1)
!1428 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1401)
!1429 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1401, atomGroup: 14, atomRank: 1)
!1430 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1401, atomGroup: 15, atomRank: 1)
!1431 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1401)
!1432 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1401, atomGroup: 16, atomRank: 1)
!1433 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1401)
!1434 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1401, atomGroup: 17, atomRank: 2)
!1435 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1401, atomGroup: 17, atomRank: 1)
!1436 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1401)
!1437 = !DILocation(line: 365, column: 1, scope: !1207, inlinedAt: !1393)
!1438 = !DILocation(line: 418, column: 9, scope: !1394)
!1439 = !DILocation(line: 419, column: 13, scope: !1440)
!1440 = distinct !DILexicalBlock(scope: !1388, file: !25, line: 419, column: 13)
!1441 = !DILocation(line: 419, column: 13, scope: !1440, atomGroup: 25, atomRank: 2)
!1442 = !DILocation(line: 419, column: 13, scope: !1440, atomGroup: 25, atomRank: 1)
!1443 = !DILocation(line: 420, column: 19, scope: !1444)
!1444 = distinct !DILexicalBlock(scope: !1445, file: !25, line: 420, column: 17)
!1445 = distinct !DILexicalBlock(scope: !1440, file: !25, line: 419, column: 45)
!1446 = !DILocation(line: 420, column: 45, scope: !1444)
!1447 = !DILocation(line: 420, column: 45, scope: !1444, atomGroup: 26, atomRank: 2)
!1448 = !DILocation(line: 420, column: 53, scope: !1444, atomGroup: 26, atomRank: 1)
!1449 = !DILocation(line: 420, column: 58, scope: !1444)
!1450 = !DILocation(line: 420, column: 87, scope: !1444)
!1451 = !DILocation(line: 420, column: 87, scope: !1444, atomGroup: 27, atomRank: 2)
!1452 = !DILocation(line: 420, column: 53, scope: !1444, atomGroup: 27, atomRank: 1)
!1453 = !DILocation(line: 421, column: 44, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1444, file: !25, line: 420, column: 96)
!1455 = !DILocation(line: 0, scope: !1207, inlinedAt: !1456)
!1456 = distinct !DILocation(line: 421, column: 17, scope: !1454)
!1457 = !DILocation(line: 361, column: 5, scope: !1207, inlinedAt: !1456)
!1458 = !DILocation(line: 363, column: 32, scope: !1207, inlinedAt: !1456)
!1459 = !DILocation(line: 363, column: 5, scope: !1207, inlinedAt: !1456)
!1460 = !DILocation(line: 364, column: 35, scope: !1207, inlinedAt: !1456)
!1461 = !DILocation(line: 364, column: 55, scope: !1207, inlinedAt: !1456)
!1462 = !DILocation(line: 0, scope: !316, inlinedAt: !1463)
!1463 = distinct !DILocation(line: 364, column: 5, scope: !1207, inlinedAt: !1456)
!1464 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1463)
!1465 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1463, atomGroup: 2, atomRank: 2)
!1466 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1463, atomGroup: 2, atomRank: 1)
!1467 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1463, atomGroup: 1, atomRank: 2)
!1468 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1463)
!1469 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1463, atomGroup: 3, atomRank: 3)
!1470 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1463, atomGroup: 4, atomRank: 2)
!1471 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1463, atomGroup: 5, atomRank: 1)
!1472 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1463)
!1473 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1463, atomGroup: 7, atomRank: 1)
!1474 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1463)
!1475 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1463, atomGroup: 8, atomRank: 1)
!1476 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1463)
!1477 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1463, atomGroup: 9, atomRank: 1)
!1478 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1463, atomGroup: 10, atomRank: 2)
!1479 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1463, atomGroup: 10, atomRank: 1)
!1480 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1463, atomGroup: 11, atomRank: 1)
!1481 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1463)
!1482 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1463)
!1483 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1463, atomGroup: 12, atomRank: 2)
!1484 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1463)
!1485 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1463)
!1486 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1463, atomGroup: 12, atomRank: 1)
!1487 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1463, atomGroup: 13, atomRank: 2)
!1488 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1463)
!1489 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1463, atomGroup: 13, atomRank: 1)
!1490 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1463)
!1491 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1463, atomGroup: 14, atomRank: 1)
!1492 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1463, atomGroup: 15, atomRank: 1)
!1493 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1463)
!1494 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1463, atomGroup: 16, atomRank: 1)
!1495 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1463)
!1496 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1463, atomGroup: 17, atomRank: 2)
!1497 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1463, atomGroup: 17, atomRank: 1)
!1498 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1463)
!1499 = !DILocation(line: 365, column: 1, scope: !1207, inlinedAt: !1456)
!1500 = !DILocation(line: 422, column: 13, scope: !1454)
!1501 = !DILocation(line: 424, column: 13, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1388, file: !25, line: 424, column: 13)
!1503 = !DILocation(line: 424, column: 13, scope: !1502, atomGroup: 28, atomRank: 2)
!1504 = !DILocation(line: 424, column: 13, scope: !1502, atomGroup: 28, atomRank: 1)
!1505 = !DILocation(line: 425, column: 19, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1507, file: !25, line: 425, column: 17)
!1507 = distinct !DILexicalBlock(scope: !1502, file: !25, line: 424, column: 45)
!1508 = !DILocation(line: 425, column: 45, scope: !1506)
!1509 = !DILocation(line: 425, column: 45, scope: !1506, atomGroup: 29, atomRank: 2)
!1510 = !DILocation(line: 425, column: 53, scope: !1506, atomGroup: 29, atomRank: 1)
!1511 = !DILocation(line: 425, column: 58, scope: !1506)
!1512 = !DILocation(line: 425, column: 87, scope: !1506)
!1513 = !DILocation(line: 425, column: 87, scope: !1506, atomGroup: 30, atomRank: 2)
!1514 = !DILocation(line: 425, column: 53, scope: !1506, atomGroup: 30, atomRank: 1)
!1515 = !DILocation(line: 426, column: 44, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1506, file: !25, line: 425, column: 96)
!1517 = !DILocation(line: 0, scope: !1207, inlinedAt: !1518)
!1518 = distinct !DILocation(line: 426, column: 17, scope: !1516)
!1519 = !DILocation(line: 361, column: 5, scope: !1207, inlinedAt: !1518)
!1520 = !DILocation(line: 363, column: 32, scope: !1207, inlinedAt: !1518)
!1521 = !DILocation(line: 363, column: 5, scope: !1207, inlinedAt: !1518)
!1522 = !DILocation(line: 364, column: 35, scope: !1207, inlinedAt: !1518)
!1523 = !DILocation(line: 364, column: 55, scope: !1207, inlinedAt: !1518)
!1524 = !DILocation(line: 0, scope: !316, inlinedAt: !1525)
!1525 = distinct !DILocation(line: 364, column: 5, scope: !1207, inlinedAt: !1518)
!1526 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1525)
!1527 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1525, atomGroup: 2, atomRank: 2)
!1528 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1525, atomGroup: 2, atomRank: 1)
!1529 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1525, atomGroup: 1, atomRank: 2)
!1530 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1525)
!1531 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1525, atomGroup: 3, atomRank: 3)
!1532 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1525, atomGroup: 4, atomRank: 2)
!1533 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1525, atomGroup: 5, atomRank: 1)
!1534 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1525)
!1535 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1525, atomGroup: 7, atomRank: 1)
!1536 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1525)
!1537 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1525, atomGroup: 8, atomRank: 1)
!1538 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1525)
!1539 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1525, atomGroup: 9, atomRank: 1)
!1540 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1525, atomGroup: 10, atomRank: 2)
!1541 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1525, atomGroup: 10, atomRank: 1)
!1542 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1525, atomGroup: 11, atomRank: 1)
!1543 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1525)
!1544 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1525)
!1545 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1525, atomGroup: 12, atomRank: 2)
!1546 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1525)
!1547 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1525)
!1548 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1525, atomGroup: 12, atomRank: 1)
!1549 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1525, atomGroup: 13, atomRank: 2)
!1550 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1525)
!1551 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1525, atomGroup: 13, atomRank: 1)
!1552 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1525)
!1553 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1525, atomGroup: 14, atomRank: 1)
!1554 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1525, atomGroup: 15, atomRank: 1)
!1555 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1525)
!1556 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1525, atomGroup: 16, atomRank: 1)
!1557 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1525)
!1558 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1525, atomGroup: 17, atomRank: 2)
!1559 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1525, atomGroup: 17, atomRank: 1)
!1560 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1525)
!1561 = !DILocation(line: 365, column: 1, scope: !1207, inlinedAt: !1518)
!1562 = !DILocation(line: 427, column: 13, scope: !1516)
!1563 = !DILocation(line: 429, column: 13, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !1388, file: !25, line: 429, column: 13)
!1565 = !DILocation(line: 429, column: 13, scope: !1564, atomGroup: 31, atomRank: 2)
!1566 = !DILocation(line: 429, column: 13, scope: !1564, atomGroup: 31, atomRank: 1)
!1567 = !DILocation(line: 430, column: 40, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1564, file: !25, line: 429, column: 45)
!1569 = !DILocation(line: 0, scope: !1207, inlinedAt: !1570)
!1570 = distinct !DILocation(line: 430, column: 13, scope: !1568)
!1571 = !DILocation(line: 361, column: 5, scope: !1207, inlinedAt: !1570)
!1572 = !DILocation(line: 363, column: 32, scope: !1207, inlinedAt: !1570)
!1573 = !DILocation(line: 363, column: 5, scope: !1207, inlinedAt: !1570)
!1574 = !DILocation(line: 364, column: 35, scope: !1207, inlinedAt: !1570)
!1575 = !DILocation(line: 364, column: 55, scope: !1207, inlinedAt: !1570)
!1576 = !DILocation(line: 0, scope: !316, inlinedAt: !1577)
!1577 = distinct !DILocation(line: 364, column: 5, scope: !1207, inlinedAt: !1570)
!1578 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1577)
!1579 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1577, atomGroup: 2, atomRank: 2)
!1580 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1577, atomGroup: 2, atomRank: 1)
!1581 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1577, atomGroup: 1, atomRank: 2)
!1582 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1577)
!1583 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1577, atomGroup: 3, atomRank: 3)
!1584 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1577, atomGroup: 4, atomRank: 2)
!1585 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1577, atomGroup: 5, atomRank: 1)
!1586 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1577)
!1587 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1577, atomGroup: 7, atomRank: 1)
!1588 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1577)
!1589 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1577, atomGroup: 8, atomRank: 1)
!1590 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1577)
!1591 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1577, atomGroup: 9, atomRank: 1)
!1592 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1577, atomGroup: 10, atomRank: 2)
!1593 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1577, atomGroup: 10, atomRank: 1)
!1594 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1577, atomGroup: 11, atomRank: 1)
!1595 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1577)
!1596 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1577)
!1597 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1577, atomGroup: 12, atomRank: 2)
!1598 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1577)
!1599 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1577)
!1600 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1577, atomGroup: 12, atomRank: 1)
!1601 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1577, atomGroup: 13, atomRank: 2)
!1602 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1577)
!1603 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1577, atomGroup: 13, atomRank: 1)
!1604 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1577)
!1605 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1577, atomGroup: 14, atomRank: 1)
!1606 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1577, atomGroup: 15, atomRank: 1)
!1607 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1577)
!1608 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1577, atomGroup: 16, atomRank: 1)
!1609 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1577)
!1610 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1577, atomGroup: 17, atomRank: 2)
!1611 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1577, atomGroup: 17, atomRank: 1)
!1612 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1577)
!1613 = !DILocation(line: 365, column: 1, scope: !1207, inlinedAt: !1570)
!1614 = !DILocation(line: 431, column: 9, scope: !1568)
!1615 = !DILocation(line: 434, column: 13, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1617, file: !25, line: 434, column: 13)
!1617 = distinct !DILexicalBlock(scope: !1618, file: !25, line: 433, column: 20)
!1618 = distinct !DILexicalBlock(scope: !1361, file: !25, line: 433, column: 9)
!1619 = !DILocation(line: 434, column: 13, scope: !1616, atomGroup: 33, atomRank: 2)
!1620 = !DILocation(line: 434, column: 13, scope: !1616, atomGroup: 33, atomRank: 1)
!1621 = !DILocation(line: 0, scope: !1309, inlinedAt: !1622)
!1622 = distinct !DILocation(line: 435, column: 13, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1616, file: !25, line: 434, column: 44)
!1624 = !DILocation(line: 377, column: 5, scope: !1309, inlinedAt: !1622)
!1625 = !DILocation(line: 379, column: 32, scope: !1309, inlinedAt: !1622)
!1626 = !DILocation(line: 379, column: 5, scope: !1309, inlinedAt: !1622)
!1627 = !DILocation(line: 380, column: 35, scope: !1309, inlinedAt: !1622)
!1628 = !DILocation(line: 380, column: 55, scope: !1309, inlinedAt: !1622)
!1629 = !DILocation(line: 0, scope: !316, inlinedAt: !1630)
!1630 = distinct !DILocation(line: 380, column: 5, scope: !1309, inlinedAt: !1622)
!1631 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1630)
!1632 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1630, atomGroup: 2, atomRank: 2)
!1633 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1630, atomGroup: 2, atomRank: 1)
!1634 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1630, atomGroup: 1, atomRank: 2)
!1635 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1630)
!1636 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1630, atomGroup: 3, atomRank: 3)
!1637 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1630, atomGroup: 4, atomRank: 2)
!1638 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1630, atomGroup: 5, atomRank: 1)
!1639 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1630)
!1640 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1630, atomGroup: 7, atomRank: 1)
!1641 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1630)
!1642 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1630, atomGroup: 8, atomRank: 1)
!1643 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1630)
!1644 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1630, atomGroup: 9, atomRank: 1)
!1645 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1630, atomGroup: 10, atomRank: 2)
!1646 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1630, atomGroup: 10, atomRank: 1)
!1647 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1630, atomGroup: 11, atomRank: 1)
!1648 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1630)
!1649 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1630)
!1650 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1630, atomGroup: 12, atomRank: 2)
!1651 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1630)
!1652 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1630)
!1653 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1630, atomGroup: 12, atomRank: 1)
!1654 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1630, atomGroup: 13, atomRank: 2)
!1655 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1630)
!1656 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1630, atomGroup: 13, atomRank: 1)
!1657 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1630)
!1658 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1630, atomGroup: 14, atomRank: 1)
!1659 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1630, atomGroup: 15, atomRank: 1)
!1660 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1630)
!1661 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1630, atomGroup: 16, atomRank: 1)
!1662 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1630)
!1663 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1630, atomGroup: 17, atomRank: 2)
!1664 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1630, atomGroup: 17, atomRank: 1)
!1665 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1630)
!1666 = !DILocation(line: 381, column: 1, scope: !1309, inlinedAt: !1622)
!1667 = !DILocation(line: 436, column: 13, scope: !1623)
!1668 = !DILocation(line: 437, column: 9, scope: !1623)
!1669 = !DILocation(line: 438, column: 13, scope: !1670)
!1670 = distinct !DILexicalBlock(scope: !1617, file: !25, line: 438, column: 13)
!1671 = !DILocation(line: 438, column: 13, scope: !1670, atomGroup: 34, atomRank: 2)
!1672 = !DILocation(line: 438, column: 13, scope: !1670, atomGroup: 34, atomRank: 1)
!1673 = !DILocation(line: 439, column: 44, scope: !1674)
!1674 = distinct !DILexicalBlock(scope: !1670, file: !25, line: 438, column: 50)
!1675 = !DILocation(line: 0, scope: !1309, inlinedAt: !1676)
!1676 = distinct !DILocation(line: 439, column: 13, scope: !1674)
!1677 = !DILocation(line: 377, column: 5, scope: !1309, inlinedAt: !1676)
!1678 = !DILocation(line: 379, column: 32, scope: !1309, inlinedAt: !1676)
!1679 = !DILocation(line: 379, column: 5, scope: !1309, inlinedAt: !1676)
!1680 = !DILocation(line: 380, column: 35, scope: !1309, inlinedAt: !1676)
!1681 = !DILocation(line: 380, column: 55, scope: !1309, inlinedAt: !1676)
!1682 = !DILocation(line: 0, scope: !316, inlinedAt: !1683)
!1683 = distinct !DILocation(line: 380, column: 5, scope: !1309, inlinedAt: !1676)
!1684 = !DILocation(line: 112, column: 48, scope: !316, inlinedAt: !1683)
!1685 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1683, atomGroup: 2, atomRank: 2)
!1686 = !DILocation(line: 116, column: 19, scope: !334, inlinedAt: !1683, atomGroup: 2, atomRank: 1)
!1687 = !DILocation(line: 112, column: 59, scope: !316, inlinedAt: !1683, atomGroup: 1, atomRank: 2)
!1688 = !DILocation(line: 117, column: 20, scope: !338, inlinedAt: !1683)
!1689 = !DILocation(line: 117, column: 26, scope: !338, inlinedAt: !1683, atomGroup: 3, atomRank: 3)
!1690 = !DILocation(line: 118, column: 16, scope: !338, inlinedAt: !1683, atomGroup: 4, atomRank: 2)
!1691 = !DILocation(line: 120, column: 17, scope: !342, inlinedAt: !1683, atomGroup: 5, atomRank: 1)
!1692 = !DILocation(line: 121, column: 13, scope: !344, inlinedAt: !1683)
!1693 = !DILocation(line: 121, column: 47, scope: !344, inlinedAt: !1683, atomGroup: 7, atomRank: 1)
!1694 = !DILocation(line: 122, column: 41, scope: !344, inlinedAt: !1683)
!1695 = !DILocation(line: 122, column: 46, scope: !344, inlinedAt: !1683, atomGroup: 8, atomRank: 1)
!1696 = !DILocation(line: 123, column: 41, scope: !344, inlinedAt: !1683)
!1697 = !DILocation(line: 123, column: 44, scope: !344, inlinedAt: !1683, atomGroup: 9, atomRank: 1)
!1698 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1683, atomGroup: 10, atomRank: 2)
!1699 = !DILocation(line: 124, column: 26, scope: !344, inlinedAt: !1683, atomGroup: 10, atomRank: 1)
!1700 = !DILocation(line: 127, column: 13, scope: !354, inlinedAt: !1683, atomGroup: 11, atomRank: 1)
!1701 = !DILocation(line: 128, column: 23, scope: !356, inlinedAt: !1683)
!1702 = !DILocation(line: 128, column: 13, scope: !356, inlinedAt: !1683)
!1703 = !DILocation(line: 129, column: 28, scope: !356, inlinedAt: !1683, atomGroup: 12, atomRank: 2)
!1704 = !DILocation(line: 129, column: 18, scope: !356, inlinedAt: !1683)
!1705 = !DILocation(line: 129, column: 20, scope: !356, inlinedAt: !1683)
!1706 = !DILocation(line: 129, column: 26, scope: !356, inlinedAt: !1683, atomGroup: 12, atomRank: 1)
!1707 = !DILocation(line: 130, column: 27, scope: !356, inlinedAt: !1683, atomGroup: 13, atomRank: 2)
!1708 = !DILocation(line: 130, column: 20, scope: !356, inlinedAt: !1683)
!1709 = !DILocation(line: 130, column: 25, scope: !356, inlinedAt: !1683, atomGroup: 13, atomRank: 1)
!1710 = !DILocation(line: 131, column: 20, scope: !356, inlinedAt: !1683)
!1711 = !DILocation(line: 131, column: 23, scope: !356, inlinedAt: !1683, atomGroup: 14, atomRank: 1)
!1712 = !DILocation(line: 132, column: 25, scope: !356, inlinedAt: !1683, atomGroup: 15, atomRank: 1)
!1713 = !DILocation(line: 133, column: 20, scope: !356, inlinedAt: !1683)
!1714 = !DILocation(line: 133, column: 24, scope: !356, inlinedAt: !1683, atomGroup: 16, atomRank: 1)
!1715 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1683)
!1716 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1683, atomGroup: 17, atomRank: 2)
!1717 = !DILocation(line: 134, column: 24, scope: !356, inlinedAt: !1683, atomGroup: 17, atomRank: 1)
!1718 = !DILocation(line: 135, column: 9, scope: !356, inlinedAt: !1683)
!1719 = !DILocation(line: 381, column: 1, scope: !1309, inlinedAt: !1676)
!1720 = !DILocation(line: 440, column: 13, scope: !1674)
!1721 = !DILocation(line: 441, column: 9, scope: !1674)
!1722 = !DILocation(line: 443, column: 1, scope: !1361, atomGroup: 35, atomRank: 1)
!1723 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !25, file: !25, line: 36, type: !983, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1724 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !25, file: !25, line: 35, type: !1725, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1725 = !DISubroutineType(types: !1726)
!1726 = !{!19, !67, !130}
!1727 = !DISubprogram(name: "BtlOpp_GetParamWord0", scope: !53, file: !53, line: 263, type: !983, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1728 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !25, file: !25, line: 38, type: !1729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubroutineType(types: !1730)
!1730 = !{!19, !67, !19}
!1731 = !DISubprogram(name: "BtlObj_SetSubState", scope: !25, file: !25, line: 31, type: !1732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1732 = !DISubroutineType(types: !1733)
!1733 = !{null, !981, !19, !19}
!1734 = distinct !DISubprogram(name: "BtlCharSnd_Stop", scope: !25, file: !25, line: 446, type: !1735, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1737, keyInstructions: true)
!1735 = !DISubroutineType(types: !1736)
!1736 = !{null, !67, !19, !19}
!1737 = !{!1738, !1739, !1740, !1741, !1742}
!1738 = !DILocalVariable(name: "chr", arg: 1, scope: !1734, file: !25, line: 446, type: !67)
!1739 = !DILocalVariable(name: "kind", arg: 2, scope: !1734, file: !25, line: 446, type: !19)
!1740 = !DILocalVariable(name: "id", arg: 3, scope: !1734, file: !25, line: 446, type: !19)
!1741 = !DILocalVariable(name: "slot", scope: !1734, file: !25, line: 447, type: !182)
!1742 = !DILocalVariable(name: "i", scope: !1734, file: !25, line: 448, type: !19)
!1743 = !DILocation(line: 0, scope: !1734)
!1744 = !DILocation(line: 0, scope: !48, inlinedAt: !1745)
!1745 = distinct !DILocation(line: 447, column: 42, scope: !1734)
!1746 = !DILocation(line: 50, column: 9, scope: !147, inlinedAt: !1745)
!1747 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !1745, atomGroup: 1, atomRank: 2)
!1748 = !DILocation(line: 50, column: 19, scope: !147, inlinedAt: !1745, atomGroup: 1, atomRank: 1)
!1749 = !DILocation(line: 51, column: 28, scope: !151, inlinedAt: !1745)
!1750 = !DILocation(line: 51, column: 40, scope: !151, inlinedAt: !1745)
!1751 = !DILocation(line: 51, column: 17, scope: !151, inlinedAt: !1745, atomGroup: 2, atomRank: 3)
!1752 = !DILocation(line: 51, column: 16, scope: !151, inlinedAt: !1745, atomGroup: 2, atomRank: 2)
!1753 = !DILocation(line: 51, column: 9, scope: !151, inlinedAt: !1745, atomGroup: 2, atomRank: 1)
!1754 = !DILocation(line: 447, column: 42, scope: !1734, atomGroup: 1, atomRank: 2)
!1755 = !DILocation(line: 450, column: 5, scope: !1734, atomGroup: 160, atomRank: 1)
!1756 = !DILocation(line: 451, column: 19, scope: !1757)
!1757 = distinct !DILexicalBlock(scope: !1758, file: !25, line: 451, column: 13)
!1758 = distinct !DILexicalBlock(scope: !1759, file: !25, line: 450, column: 37)
!1759 = distinct !DILexicalBlock(scope: !1734, file: !25, line: 450, column: 5)
!1760 = !DILocation(line: 451, column: 26, scope: !1757, atomGroup: 5, atomRank: 2)
!1761 = !DILocation(line: 451, column: 31, scope: !1757, atomGroup: 5, atomRank: 1)
!1762 = !DILocation(line: 451, column: 63, scope: !1757)
!1763 = !DILocation(line: 451, column: 77, scope: !1757)
!1764 = !DILocation(line: 451, column: 71, scope: !1757)
!1765 = !DILocation(line: 451, column: 89, scope: !1757)
!1766 = !DILocation(line: 0, scope: !240, inlinedAt: !1767)
!1767 = distinct !DILocation(line: 451, column: 35, scope: !1757)
!1768 = !DILocation(line: 92, column: 48, scope: !240, inlinedAt: !1767)
!1769 = !DILocation(line: 96, column: 19, scope: !273, inlinedAt: !1767, atomGroup: 70, atomRank: 1)
!1770 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !1767, atomGroup: 71, atomRank: 1)
!1771 = !DILocation(line: 96, column: 19, scope: !273, inlinedAt: !1767, atomGroup: 3, atomRank: 1)
!1772 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !1767)
!1773 = !DILocation(line: 102, column: 19, scope: !278, inlinedAt: !1767, atomGroup: 72, atomRank: 1)
!1774 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !1767, atomGroup: 73, atomRank: 1)
!1775 = !DILocation(line: 97, column: 13, scope: !281, inlinedAt: !1767)
!1776 = !DILocation(line: 97, column: 29, scope: !281, inlinedAt: !1767)
!1777 = !DILocation(line: 97, column: 35, scope: !281, inlinedAt: !1767, atomGroup: 5, atomRank: 2)
!1778 = !DILocation(line: 97, column: 44, scope: !281, inlinedAt: !1767, atomGroup: 5, atomRank: 1)
!1779 = !DILocation(line: 97, column: 63, scope: !281, inlinedAt: !1767)
!1780 = !DILocation(line: 97, column: 68, scope: !281, inlinedAt: !1767, atomGroup: 6, atomRank: 2)
!1781 = !DILocation(line: 97, column: 76, scope: !281, inlinedAt: !1767, atomGroup: 6, atomRank: 1)
!1782 = !DILocation(line: 97, column: 95, scope: !281, inlinedAt: !1767)
!1783 = !DILocation(line: 97, column: 98, scope: !281, inlinedAt: !1767, atomGroup: 7, atomRank: 2)
!1784 = !DILocation(line: 97, column: 76, scope: !281, inlinedAt: !1767, atomGroup: 7, atomRank: 1)
!1785 = !DILocation(line: 96, column: 37, scope: !273, inlinedAt: !1767, atomGroup: 9, atomRank: 2)
!1786 = !DILocation(line: 96, column: 5, scope: !240, inlinedAt: !1767, atomGroup: 4, atomRank: 1)
!1787 = distinct !{!1787, !1772, !1788}
!1788 = !DILocation(line: 100, column: 5, scope: !240, inlinedAt: !1767)
!1789 = !DILocation(line: 103, column: 22, scope: !297, inlinedAt: !1767)
!1790 = !DILocation(line: 103, column: 37, scope: !297, inlinedAt: !1767)
!1791 = !DILocation(line: 103, column: 19, scope: !297, inlinedAt: !1767, atomGroup: 14, atomRank: 2)
!1792 = !DILocation(line: 103, column: 43, scope: !297, inlinedAt: !1767, atomGroup: 14, atomRank: 1)
!1793 = !DILocation(line: 103, column: 67, scope: !297, inlinedAt: !1767)
!1794 = !DILocation(line: 103, column: 49, scope: !297, inlinedAt: !1767, atomGroup: 15, atomRank: 2)
!1795 = !DILocation(line: 103, column: 70, scope: !297, inlinedAt: !1767, atomGroup: 15, atomRank: 1)
!1796 = !DILocation(line: 103, column: 96, scope: !297, inlinedAt: !1767)
!1797 = !DILocation(line: 103, column: 78, scope: !297, inlinedAt: !1767, atomGroup: 16, atomRank: 2)
!1798 = !DILocation(line: 103, column: 70, scope: !297, inlinedAt: !1767, atomGroup: 16, atomRank: 1)
!1799 = !DILocation(line: 102, column: 35, scope: !278, inlinedAt: !1767, atomGroup: 18, atomRank: 2)
!1800 = !DILocation(line: 102, column: 19, scope: !278, inlinedAt: !1767, atomGroup: 12, atomRank: 1)
!1801 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !1767, atomGroup: 13, atomRank: 1)
!1802 = distinct !{!1802, !1803, !1804}
!1803 = !DILocation(line: 102, column: 5, scope: !240, inlinedAt: !1767)
!1804 = !DILocation(line: 106, column: 5, scope: !240, inlinedAt: !1767)
!1805 = !DILocation(line: 451, column: 107, scope: !1757, atomGroup: 7, atomRank: 2)
!1806 = !DILocation(line: 451, column: 115, scope: !1757, atomGroup: 7, atomRank: 1)
!1807 = !DILocation(line: 453, column: 13, scope: !1808)
!1808 = distinct !DILexicalBlock(scope: !1757, file: !25, line: 452, column: 29)
!1809 = !DILocation(line: 454, column: 26, scope: !1808, atomGroup: 9, atomRank: 1)
!1810 = !DILocation(line: 455, column: 9, scope: !1808)
!1811 = !DILocation(line: 450, column: 25, scope: !1759, atomGroup: 10, atomRank: 2)
!1812 = !DILocation(line: 450, column: 33, scope: !1759, atomGroup: 11, atomRank: 2)
!1813 = !DILocation(line: 450, column: 19, scope: !1759, atomGroup: 3, atomRank: 1)
!1814 = !DILocation(line: 450, column: 5, scope: !1734, atomGroup: 4, atomRank: 1)
!1815 = distinct !{!1815, !1816, !1817}
!1816 = !DILocation(line: 450, column: 5, scope: !1734)
!1817 = !DILocation(line: 456, column: 5, scope: !1734)
!1818 = !DILocation(line: 457, column: 1, scope: !1734, atomGroup: 13, atomRank: 1)
!1819 = distinct !DISubprogram(name: "BtlCharSnd_StopCommon", scope: !25, file: !25, line: 460, type: !1053, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1820, keyInstructions: true)
!1820 = !{!1821, !1822}
!1821 = !DILocalVariable(name: "chr", arg: 1, scope: !1819, file: !25, line: 460, type: !67)
!1822 = !DILocalVariable(name: "id", arg: 2, scope: !1819, file: !25, line: 460, type: !19)
!1823 = !DILocation(line: 0, scope: !1819)
!1824 = !DILocation(line: 461, column: 5, scope: !1819)
!1825 = !DILocation(line: 462, column: 1, scope: !1819, atomGroup: 1, atomRank: 1)
!1826 = distinct !DISubprogram(name: "BtlCharSnd_StopOwn", scope: !25, file: !25, line: 465, type: !1053, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1827, keyInstructions: true)
!1827 = !{!1828, !1829}
!1828 = !DILocalVariable(name: "chr", arg: 1, scope: !1826, file: !25, line: 465, type: !67)
!1829 = !DILocalVariable(name: "id", arg: 2, scope: !1826, file: !25, line: 465, type: !19)
!1830 = !DILocation(line: 0, scope: !1826)
!1831 = !DILocation(line: 466, column: 31, scope: !1826)
!1832 = !DILocation(line: 466, column: 38, scope: !1826)
!1833 = !DILocation(line: 466, column: 5, scope: !1826)
!1834 = !DILocation(line: 467, column: 1, scope: !1826, atomGroup: 1, atomRank: 1)
!1835 = distinct !DISubprogram(name: "BtlCharSnd_GetBankMask", scope: !25, file: !25, line: 471, type: !1836, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1838, keyInstructions: true)
!1836 = !DISubroutineType(types: !1837)
!1837 = !{!19, !19}
!1838 = !{!1839}
!1839 = !DILocalVariable(name: "kind", arg: 1, scope: !1835, file: !25, line: 471, type: !19)
!1840 = !DILocation(line: 0, scope: !1835)
!1841 = !DILocation(line: 472, column: 12, scope: !1835)
!1842 = !DILocation(line: 472, column: 12, scope: !1835, atomGroup: 1, atomRank: 2)
!1843 = !DILocation(line: 472, column: 5, scope: !1835, atomGroup: 1, atomRank: 1)
