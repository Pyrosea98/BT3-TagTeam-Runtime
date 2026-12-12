; ModuleID = '/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c'
source_filename = "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.View = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, i32, i32, i32, i32, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.Vec4 = type { float, float, float, float }

@gDemoCam = external local_unnamed_addr global i32, align 4
@sPortHeldView = internal unnamed_addr global %struct.View zeroinitializer, align 16, !dbg !0
@sPortHold = internal unnamed_addr global i1 false, align 4, !dbg !122

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_FixupAnim(ptr noundef %0) local_unnamed_addr #0 !dbg !131 {
    #dbg_value(ptr %0, !136, !DIExpression(), !139)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !140
  %3 = load i32, ptr %2, align 4, !dbg !140
  %4 = icmp eq i32 %3, 0, !dbg !142
  br i1 %4, label %39, label %5, !dbg !143

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !144
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !144
  %8 = ptrtoint ptr %0 to i64, !dbg !146
  %9 = trunc i64 %8 to i32, !dbg !146
  %10 = getelementptr inbounds i8, ptr addrspace(271) %7, i32 %9, !dbg !147
  store ptr addrspace(271) %10, ptr %6, align 4, !dbg !148
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !149
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !149
  %13 = getelementptr inbounds i8, ptr addrspace(271) %12, i32 %9, !dbg !150
  store ptr addrspace(271) %13, ptr %11, align 4, !dbg !151
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !152
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !152
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !154
  br i1 %16, label %19, label %17, !dbg !155

17:                                               ; preds = %5
  %18 = getelementptr inbounds i8, ptr addrspace(271) %15, i32 %9, !dbg !156
  store ptr addrspace(271) %18, ptr %14, align 4, !dbg !158
  br label %19, !dbg !159

19:                                               ; preds = %17, %5
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !160
  %21 = load i32, ptr %20, align 4, !dbg !160
  %22 = icmp slt i32 %21, 2, !dbg !162
  br i1 %22, label %23, label %24, !dbg !163

23:                                               ; preds = %19
  store ptr addrspace(271) null, ptr %14, align 4, !dbg !164
  br label %24, !dbg !166

24:                                               ; preds = %23, %19
    #dbg_value(ptr addrspace(271) %10, !138, !DIExpression(), !139)
    #dbg_value(i32 0, !137, !DIExpression(), !139)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %26 = load i32, ptr %25, align 4, !dbg !167
  %27 = icmp sgt i32 %26, 0, !dbg !169
  br i1 %27, label %28, label %38, !dbg !170

28:                                               ; preds = %24, %28
  %29 = phi ptr addrspace(271) [ %34, %28 ], [ %10, %24 ]
  %30 = phi i32 [ %35, %28 ], [ 0, %24 ]
    #dbg_value(ptr addrspace(271) %29, !138, !DIExpression(), !139)
    #dbg_value(i32 %30, !137, !DIExpression(), !139)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !171
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !171
  %33 = getelementptr inbounds i8, ptr addrspace(271) %32, i32 %9, !dbg !173
  store ptr addrspace(271) %33, ptr addrspace(271) %31, align 4, !dbg !174
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !175
    #dbg_value(ptr addrspace(271) %34, !138, !DIExpression(), !139)
  %35 = add nuw nsw i32 %30, 1, !dbg !176
    #dbg_value(i32 %35, !137, !DIExpression(), !139)
  %36 = load i32, ptr %25, align 4, !dbg !167
  %37 = icmp slt i32 %35, %36, !dbg !177
  br i1 %37, label %28, label %38, !dbg !178, !llvm.loop !179

38:                                               ; preds = %28, %24
  store i32 0, ptr %2, align 4, !dbg !182
  br label %39, !dbg !183

39:                                               ; preds = %38, %1
  ret void, !dbg !184
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_EvalAnim(ptr noundef writeonly captures(none) initializes((0, 32)) %0, float noundef %1) local_unnamed_addr #0 !dbg !185 {
    #dbg_value(ptr %0, !190, !DIExpression(), !201)
    #dbg_value(float %1, !191, !DIExpression(), !201)
  %3 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !202
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 704, !dbg !203
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !204
    #dbg_value(ptr addrspace(271) %5, !192, !DIExpression(), !201)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !205
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !206
    #dbg_value(ptr addrspace(271) %7, !193, !DIExpression(), !201)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !207
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !207
  %p32fix.1 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(32) %0, ptr noundef align 4 dereferenceable(32) %p32fix.1, i64 32, i1 false), !dbg !208
    #dbg_value(i32 0, !194, !DIExpression(), !201)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !209
  %12 = icmp sgt i32 %11, 0, !dbg !210
  br i1 %12, label %13, label %87, !dbg !211

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %15, !dbg !211

15:                                               ; preds = %13, %82
  %16 = phi i32 [ 0, %13 ], [ %84, %82 ]
  %17 = phi ptr addrspace(271) [ %7, %13 ], [ %83, %82 ]
    #dbg_value(i32 %16, !194, !DIExpression(), !201)
    #dbg_value(ptr addrspace(271) %17, !193, !DIExpression(), !201)
    #dbg_value(ptr addrspace(271) poison, !195, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) null, !198, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) null, !199, !DIExpression(), !212)
    #dbg_value(i32 0, !200, !DIExpression(), !212)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8
  %19 = load i32, ptr addrspace(271) %18, align 4
  %20 = icmp sgt i32 %19, 0, !dbg !213
  br i1 %20, label %21, label %82, !dbg !215

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !216
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !217
    #dbg_value(ptr addrspace(271) %23, !195, !DIExpression(), !212)
  br label %24, !dbg !218

24:                                               ; preds = %21, %37
  %25 = phi i32 [ %39, %37 ], [ 0, %21 ]
  %26 = phi ptr addrspace(271) [ %35, %37 ], [ null, %21 ]
  %27 = phi ptr addrspace(271) [ %38, %37 ], [ %23, %21 ]
    #dbg_value(i32 %25, !200, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) %26, !198, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) %27, !195, !DIExpression(), !212)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !219
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !219
  %30 = fcmp oeq float %29, %1, !dbg !222
  br i1 %30, label %31, label %33, !dbg !223

31:                                               ; preds = %24
  %32 = fptosi float %29 to i32, !dbg !224
  store i32 %32, ptr %14, align 4, !dbg !226
    #dbg_value(ptr addrspace(271) %27, !198, !DIExpression(), !212)
  br label %41, !dbg !227

33:                                               ; preds = %24
  %34 = fcmp olt float %29, %1, !dbg !228
  %35 = select i1 %34, ptr addrspace(271) %27, ptr addrspace(271) %26, !dbg !230
    #dbg_value(ptr addrspace(271) %35, !198, !DIExpression(), !212)
  %36 = fcmp olt float %1, %29, !dbg !231
  br i1 %36, label %44, label %37, !dbg !233

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 32, !dbg !234
    #dbg_value(ptr addrspace(271) %38, !195, !DIExpression(), !212)
  %39 = add nuw nsw i32 %25, 1, !dbg !235
    #dbg_value(i32 %39, !200, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) %35, !198, !DIExpression(), !212)
  %40 = icmp eq i32 %39, %19, !dbg !236
  br i1 %40, label %41, label %24, !dbg !237, !llvm.loop !238

41:                                               ; preds = %37, %31
  %42 = phi ptr addrspace(271) [ %27, %31 ], [ %35, %37 ]
    #dbg_value(ptr addrspace(271) null, !199, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) %42, !198, !DIExpression(), !212)
  %43 = icmp eq ptr addrspace(271) %42, null
  br i1 %43, label %82, label %69, !dbg !240

44:                                               ; preds = %33
    #dbg_value(ptr addrspace(271) %27, !199, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) %35, !198, !DIExpression(), !212)
  %45 = icmp ne ptr addrspace(271) %27, null, !dbg !243
  %46 = icmp ne ptr addrspace(271) %35, null
  %47 = select i1 %45, i1 %46, i1 false, !dbg !244
  br i1 %47, label %48, label %68, !dbg !244

48:                                               ; preds = %44
  %49 = load i32, ptr addrspace(271) %35, align 4, !dbg !245
  %50 = and i32 %49, 16, !dbg !248
  %51 = icmp eq i32 %50, 0, !dbg !249
  br i1 %51, label %55, label %52, !dbg !250

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !251
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !253
  br label %77, !dbg !254

55:                                               ; preds = %48
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !255
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !255
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !257
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !257
  %60 = fsub float %57, %59, !dbg !258
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !259
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !259
  %63 = fsub float %1, %62, !dbg !260
  %64 = fsub float %29, %62, !dbg !261
  %65 = fdiv float %63, %64, !dbg !262
  %66 = fmul float %60, %65, !dbg !263
  %67 = fadd float %59, %66, !dbg !264
  br label %77

68:                                               ; preds = %44
  br i1 %46, label %69, label %73, !dbg !265

69:                                               ; preds = %41, %68
  %70 = phi ptr addrspace(271) [ %42, %41 ], [ %35, %68 ]
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !266
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !268
  br label %77, !dbg !269

73:                                               ; preds = %68
  br i1 %45, label %74, label %82, !dbg !270

74:                                               ; preds = %73
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !272
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !274
  br label %77, !dbg !275

77:                                               ; preds = %55, %52, %74, %69
  %78 = phi float [ %72, %69 ], [ %76, %74 ], [ %54, %52 ], [ %67, %55 ]
  %79 = load i32, ptr addrspace(271) %17, align 4, !dbg !276
  %80 = sext i32 %79 to i64, !dbg !276
  %81 = getelementptr inbounds float, ptr %0, i64 %80, !dbg !276
  store float %78, ptr %81, align 4, !dbg !276
  br label %82, !dbg !277

82:                                               ; preds = %77, %15, %41, %73
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !277
    #dbg_value(ptr addrspace(271) %83, !193, !DIExpression(), !201)
  %84 = add nuw nsw i32 %16, 1, !dbg !278
    #dbg_value(i32 %84, !194, !DIExpression(), !201)
  %85 = load i32, ptr addrspace(271) %10, align 4, !dbg !209
  %86 = icmp slt i32 %84, %85, !dbg !279
  br i1 %86, label %15, label %87, !dbg !280, !llvm.loop !281

87:                                               ; preds = %82, %2
  ret void, !dbg !284
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @DemoCam_Get() local_unnamed_addr #3 !dbg !285 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !320
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !321
  ret ptr %2, !dbg !322
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_Reset() local_unnamed_addr #4 !dbg !323 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !326
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 608, !dbg !327
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !328
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 224) #9, !dbg !329
  %5 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !330
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !331
  tail call void @View_InitLayout(ptr noundef %6, i32 noundef 0) #9, !dbg !332
  %7 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !333
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 608, !dbg !334
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !335
  tail call void @Mtx_StoreIdentity(ptr noundef %9) #9, !dbg !336
  %10 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !337
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 720, !dbg !338
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !339
  tail call void @Vec4_SetZeroW1(ptr noundef %12) #9, !dbg !340
  %13 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !341
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 736, !dbg !342
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !343
  tail call void @Vec4_SetZeroW1(ptr noundef %15) #9, !dbg !344
  ret void, !dbg !345
}

; Function Attrs: noimplicitfloat
declare !dbg !346 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local void @View_InitLayout(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !358 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_Init() local_unnamed_addr #4 !dbg !362 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 832, i32 noundef 32, i32 noundef 0, i32 noundef 2) #9, !dbg !363
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !364
  store ptr addrspace(271) %2, ptr @gDemoCam, align 4, !dbg !365
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 832) #9, !dbg !366
  %4 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !367
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !368
  tail call void @View_InitLayout(ptr noundef %5, i32 noundef 0) #9, !dbg !369
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !370
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 608, !dbg !372
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !373
  %9 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 224) #9, !dbg !374
  %10 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !375
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !376
  tail call void @View_InitLayout(ptr noundef %11, i32 noundef 0) #9, !dbg !377
  %12 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !378
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 608, !dbg !379
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !380
  tail call void @Mtx_StoreIdentity(ptr noundef %14) #9, !dbg !381
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !382
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 720, !dbg !383
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !384
  tail call void @Vec4_SetZeroW1(ptr noundef %17) #9, !dbg !385
  %18 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !386
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 736, !dbg !387
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !388
  tail call void @Vec4_SetZeroW1(ptr noundef %20) #9, !dbg !389
  ret void, !dbg !390
}

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_Term() local_unnamed_addr #4 !dbg !395 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !396
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !396
  tail call void @Heap_Free(ptr noundef %2) #9, !dbg !397
  store ptr addrspace(271) null, ptr @gDemoCam, align 4, !dbg !398
  ret void, !dbg !399
}

; Function Attrs: noimplicitfloat
declare !dbg !400 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_SetAnim(ptr noundef %0) local_unnamed_addr #4 !dbg !403 {
    #dbg_value(ptr %0, !405, !DIExpression(), !406)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !407
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 812, !dbg !410
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !410
  %5 = icmp eq i32 %4, 0, !dbg !411
  br i1 %5, label %11, label %6, !dbg !412

6:                                                ; preds = %1
  %7 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !413
  %8 = icmp eq i32 %7, 0, !dbg !414
  br i1 %8, label %9, label %71, !dbg !415

9:                                                ; preds = %6
  %10 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !416
  br label %11, !dbg !415

11:                                               ; preds = %9, %1
  %12 = phi ptr addrspace(271) [ %10, %9 ], [ %2, %1 ], !dbg !416
  %13 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !417
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 704, !dbg !418
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 16, !dbg !419
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !420
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 704, !dbg !421
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 16, !dbg !421
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !420
    #dbg_value(ptr %18, !136, !DIExpression(), !422)
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !424
  %20 = load i32, ptr %19, align 4, !dbg !424
  %21 = icmp eq i32 %20, 0, !dbg !425
  br i1 %21, label %59, label %22, !dbg !426

22:                                               ; preds = %11
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !427
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !427
  %25 = ptrtoint ptr %18 to i64, !dbg !428
  %26 = trunc i64 %25 to i32, !dbg !428
  %27 = getelementptr inbounds i8, ptr addrspace(271) %24, i32 %26, !dbg !429
  store ptr addrspace(271) %27, ptr %23, align 4, !dbg !430
  %28 = getelementptr inbounds nuw i8, ptr %18, i64 24, !dbg !431
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !431
  %30 = getelementptr inbounds i8, ptr addrspace(271) %29, i32 %26, !dbg !432
  store ptr addrspace(271) %30, ptr %28, align 4, !dbg !433
  %31 = getelementptr inbounds nuw i8, ptr %18, i64 28, !dbg !434
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !434
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !435
  br i1 %33, label %36, label %34, !dbg !436

34:                                               ; preds = %22
  %35 = getelementptr inbounds i8, ptr addrspace(271) %32, i32 %26, !dbg !437
  store ptr addrspace(271) %35, ptr %31, align 4, !dbg !438
  br label %36, !dbg !439

36:                                               ; preds = %34, %22
  %37 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !440
  %38 = load i32, ptr %37, align 4, !dbg !440
  %39 = icmp slt i32 %38, 2, !dbg !441
  br i1 %39, label %40, label %41, !dbg !442

40:                                               ; preds = %36
  store ptr addrspace(271) null, ptr %31, align 4, !dbg !443
  br label %41, !dbg !444

41:                                               ; preds = %40, %36
    #dbg_value(ptr addrspace(271) %27, !138, !DIExpression(), !422)
    #dbg_value(i32 0, !137, !DIExpression(), !422)
  %42 = getelementptr inbounds nuw i8, ptr %18, i64 12
  %43 = load i32, ptr %42, align 4, !dbg !445
  %44 = icmp sgt i32 %43, 0, !dbg !446
  br i1 %44, label %45, label %57, !dbg !447

45:                                               ; preds = %41, %45
  %46 = phi ptr addrspace(271) [ %51, %45 ], [ %27, %41 ]
  %47 = phi i32 [ %52, %45 ], [ 0, %41 ]
    #dbg_value(ptr addrspace(271) %46, !138, !DIExpression(), !422)
    #dbg_value(i32 %47, !137, !DIExpression(), !422)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !448
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !448
  %50 = getelementptr inbounds i8, ptr addrspace(271) %49, i32 %26, !dbg !449
  store ptr addrspace(271) %50, ptr addrspace(271) %48, align 4, !dbg !450
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !451
    #dbg_value(ptr addrspace(271) %51, !138, !DIExpression(), !422)
  %52 = add nuw nsw i32 %47, 1, !dbg !452
    #dbg_value(i32 %52, !137, !DIExpression(), !422)
  %53 = load i32, ptr %42, align 4, !dbg !445
  %54 = icmp slt i32 %52, %53, !dbg !453
  br i1 %54, label %45, label %55, !dbg !454, !llvm.loop !455

55:                                               ; preds = %45
  %56 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !458
  br label %57, !dbg !459

57:                                               ; preds = %55, %41
  %58 = phi ptr addrspace(271) [ %56, %55 ], [ %15, %41 ], !dbg !458
  store i32 0, ptr %19, align 4, !dbg !459
  br label %59, !dbg !460

59:                                               ; preds = %11, %57
  %60 = phi ptr addrspace(271) [ %15, %11 ], [ %58, %57 ], !dbg !458
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 760, !dbg !461
  store i32 0, ptr addrspace(271) %61, align 8, !dbg !462
  %62 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !463
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 764, !dbg !464
  store i32 0, ptr addrspace(271) %63, align 4, !dbg !465
  %64 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !466
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 768, !dbg !467
  store ptr addrspace(271) null, ptr addrspace(271) %65, align 16, !dbg !468
  %66 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !469
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 772, !dbg !470
  store ptr addrspace(271) null, ptr addrspace(271) %67, align 4, !dbg !471
  %68 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !472
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 608, !dbg !473
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !474
  tail call void @Mtx_StoreIdentity(ptr noundef %70) #9, !dbg !475
  br label %71, !dbg !476

71:                                               ; preds = %6, %59
  ret void, !dbg !477
}

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local i32 @Port_StoryFixedCameraOwned() local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_DemoCamHold(i32 noundef %0) local_unnamed_addr #6 !dbg !481 {
    #dbg_value(i32 %0, !485, !DIExpression(), !486)
  %2 = icmp eq i32 %0, 0, !dbg !487
  br i1 %2, label %8, label %3, !dbg !489

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !490
  %p32fix.2 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) @sPortHeldView, ptr noundef align 16 dereferenceable(608) %p32fix.2, i64 608, i1 false), !dbg !492
  store i1 true, ptr @sPortHold, align 4, !dbg !493
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 704, !dbg !494
  store ptr addrspace(271) null, ptr addrspace(271) %5, align 16, !dbg !495
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !496
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 776, !dbg !497
  store i32 0, ptr addrspace(271) %7, align 8, !dbg !498
  br label %11, !dbg !499

8:                                                ; preds = %1
  %9 = load i1, ptr @sPortHold, align 4, !dbg !500
  br i1 %9, label %10, label %15, !dbg !502

10:                                               ; preds = %8
  store i1 false, ptr @sPortHold, align 4, !dbg !503
  br label %11, !dbg !505

11:                                               ; preds = %3, %10
  %12 = phi i32 [ 0, %10 ], [ 1, %3 ]
  %13 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !506
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 812, !dbg !506
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !506
  br label %15, !dbg !507

15:                                               ; preds = %11, %8
  ret void, !dbg !507
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @DemoCam_Update() local_unnamed_addr #4 !dbg !508 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !538
    #dbg_assign(i1 poison, !512, !DIExpression(), !538, ptr %1, !DIExpression(), !539)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !540
    #dbg_assign(i1 poison, !515, !DIExpression(), !540, ptr %2, !DIExpression(), !539)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !541
    #dbg_assign(i1 poison, !516, !DIExpression(), !541, ptr %3, !DIExpression(), !539)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !542
    #dbg_assign(i1 poison, !517, !DIExpression(), !542, ptr %4, !DIExpression(), !539)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !543
    #dbg_assign(i1 poison, !518, !DIExpression(), !543, ptr %5, !DIExpression(), !544)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !545
    #dbg_assign(i1 poison, !520, !DIExpression(), !545, ptr %6, !DIExpression(), !544)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !546
    #dbg_assign(i1 poison, !521, !DIExpression(), !546, ptr %7, !DIExpression(), !544)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !547
    #dbg_assign(i1 poison, !522, !DIExpression(), !547, ptr %8, !DIExpression(), !544)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !548
    #dbg_assign(i1 poison, !523, !DIExpression(), !548, ptr %9, !DIExpression(), !544)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !549
    #dbg_assign(i1 poison, !524, !DIExpression(), !549, ptr %10, !DIExpression(), !544)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !550
    #dbg_assign(i1 poison, !525, !DIExpression(), !550, ptr %11, !DIExpression(), !544)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !551
    #dbg_assign(i1 poison, !526, !DIExpression(), !551, ptr %12, !DIExpression(), !544)
  %13 = alloca float, align 4, !DIAssignID !552
    #dbg_assign(i1 poison, !527, !DIExpression(), !552, ptr %13, !DIExpression(), !544)
  %14 = load i1, ptr @sPortHold, align 4, !dbg !553
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !555
  br i1 %14, label %16, label %19, !dbg !556

16:                                               ; preds = %0
  %p32fix.3 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(608) %p32fix.3, ptr noundef nonnull align 16 dereferenceable(608) @sPortHeldView, i64 608, i1 false), !dbg !557
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !559
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !560
  tail call void @View_Apply(ptr noundef %18, i32 noundef 1) #9, !dbg !561
  br label %413, !dbg !562

19:                                               ; preds = %0
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 812, !dbg !563
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !563
  %22 = icmp eq i32 %21, 0, !dbg !564
  br i1 %22, label %89, label %23, !dbg !565

23:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !566
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !567
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !568
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !569
  %24 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #9, !dbg !570
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !571
  store float 1.000000e+00, ptr %25, align 4, !dbg !572, !DIAssignID !573
    #dbg_assign(float 1.000000e+00, !512, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !573, ptr %25, !DIExpression(), !539)
  %26 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #9, !dbg !574
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !575
  store float 1.000000e+00, ptr %27, align 4, !dbg !576, !DIAssignID !577
    #dbg_assign(float 1.000000e+00, !515, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !577, ptr %27, !DIExpression(), !539)
  %28 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 16) #9, !dbg !578
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !579
  store float 1.000000e+00, ptr %29, align 4, !dbg !580, !DIAssignID !581
    #dbg_assign(float 1.000000e+00, !516, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !581, ptr %29, !DIExpression(), !539)
  %30 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #9, !dbg !582
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !583
  store float 1.000000e+00, ptr %31, align 4, !dbg !584, !DIAssignID !585
    #dbg_assign(float 1.000000e+00, !517, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !585, ptr %31, !DIExpression(), !539)
  %32 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !586
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 720, !dbg !587
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !588
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %34) #9, !dbg !589
  %35 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !590
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 736, !dbg !591
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !592
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %37) #9, !dbg !593
  %38 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !594
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 780, !dbg !595
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !596
  call void @CamShake_Calc(ptr noundef %40, ptr noundef nonnull %1, ptr noundef nonnull %2) #9, !dbg !597
  %41 = load float, ptr %1, align 4, !dbg !598
  %42 = load float, ptr %3, align 4, !dbg !599
  %43 = fadd float %41, %42, !dbg !600
  store float %43, ptr %3, align 4, !dbg !601, !DIAssignID !602
    #dbg_assign(float %43, !516, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !602, ptr %3, !DIExpression(), !539)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !603
  %45 = load float, ptr %44, align 4, !dbg !603
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !604
  %47 = load float, ptr %46, align 4, !dbg !605
  %48 = fadd float %45, %47, !dbg !606
  store float %48, ptr %46, align 4, !dbg !607, !DIAssignID !608
    #dbg_assign(float %48, !516, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !608, ptr %46, !DIExpression(), !539)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !609
  %50 = load float, ptr %49, align 4, !dbg !609
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !610
  %52 = load float, ptr %51, align 4, !dbg !611
  %53 = fadd float %50, %52, !dbg !612
  store float %53, ptr %51, align 4, !dbg !613, !DIAssignID !614
    #dbg_assign(float %53, !516, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !614, ptr %51, !DIExpression(), !539)
  %54 = load float, ptr %2, align 4, !dbg !615
  %55 = load float, ptr %4, align 4, !dbg !616
  %56 = fadd float %54, %55, !dbg !617
  store float %56, ptr %4, align 4, !dbg !618, !DIAssignID !619
    #dbg_assign(float %56, !517, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !619, ptr %4, !DIExpression(), !539)
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !620
  %58 = load float, ptr %57, align 4, !dbg !620
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !621
  %60 = load float, ptr %59, align 4, !dbg !622
  %61 = fadd float %58, %60, !dbg !623
  store float %61, ptr %59, align 4, !dbg !624, !DIAssignID !625
    #dbg_assign(float %61, !517, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !625, ptr %59, !DIExpression(), !539)
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !626
  %63 = load float, ptr %62, align 4, !dbg !626
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !627
  %65 = load float, ptr %64, align 4, !dbg !628
  %66 = fadd float %63, %65, !dbg !629
  store float %66, ptr %64, align 4, !dbg !630, !DIAssignID !631
    #dbg_assign(float %66, !517, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !631, ptr %64, !DIExpression(), !539)
  %67 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !632
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 780, !dbg !633
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !634
  call void @CamShake_Tick(ptr noundef %69) #9, !dbg !635
    #dbg_value(ptr %3, !636, !DIExpression(), !641)
  %70 = call i32 @BtlStage_IsReady() #9, !dbg !643
  %71 = icmp eq i32 %70, 0, !dbg !645
  br i1 %71, label %80, label %72, !dbg !646

72:                                               ; preds = %23
  %73 = call i32 @Battle_GetStage() #9, !dbg !647
  %74 = call i32 @PortStages_ImportedArena(i32 noundef %73) #9, !dbg !648
  %75 = icmp eq i32 %74, 2, !dbg !649
  %76 = load float, ptr %46, align 4
  %77 = fcmp ugt float %76, -8.000000e+00
  %78 = select i1 %75, i1 %77, i1 false, !dbg !650
  br i1 %78, label %79, label %80, !dbg !650

79:                                               ; preds = %72
  store float -8.000000e+00, ptr %46, align 4, !dbg !651, !DIAssignID !652
    #dbg_assign(float -8.000000e+00, !516, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !652, ptr %46, !DIExpression(), !539)
  br label %80, !dbg !653

80:                                               ; preds = %23, %72, %79
  %81 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !654
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !655
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 64, !dbg !656
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !657
  call void @View_SetTransform(ptr noundef %82, ptr noundef %84, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !658
  %85 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !659
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !660
  call void @View_UpdateMatrices(ptr noundef %86, ptr noundef nonnull %3) #9, !dbg !661
  %87 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !662
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !663
  call void @View_Apply(ptr noundef %88, i32 noundef 1) #9, !dbg !664
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !665
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !665
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !665
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !665
  br label %413

89:                                               ; preds = %19
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !666
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !667
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !668
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !669
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !670
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !671
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !672
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !673
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !674
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 704, !dbg !675
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 16, !dbg !675
  %92 = icmp eq ptr addrspace(271) %91, null, !dbg !677
  br i1 %92, label %411, label %93, !dbg !678

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 776, !dbg !679
  %95 = load i32, ptr addrspace(271) %94, align 8, !dbg !679
  %96 = and i32 %95, 4, !dbg !681
  %97 = icmp eq i32 %96, 0, !dbg !682
  br i1 %97, label %148, label %98, !dbg !683

98:                                               ; preds = %93
  %99 = tail call ptr @Battle_GetWork() #9, !dbg !684
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 6640, !dbg !687
  %101 = load i64, ptr %100, align 8, !dbg !687
  %102 = and i64 %101, 256, !dbg !688
  %103 = icmp eq i64 %102, 0, !dbg !689
  br i1 %103, label %104, label %148, !dbg !690

104:                                              ; preds = %98
    #dbg_value(float 0.000000e+00, !691, !DIExpression(), !696)
  %105 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !699
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 704, !dbg !701
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 16, !dbg !701
  %108 = icmp eq ptr addrspace(271) %107, null, !dbg !702
  br i1 %108, label %148, label %109, !dbg !703

109:                                              ; preds = %104
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 752, !dbg !704
  %111 = load float, ptr addrspace(271) %110, align 16, !dbg !706
    #dbg_value(float %111, !691, !DIExpression(), !696)
  %112 = fadd float %111, 2.000000e+00, !dbg !707
    #dbg_value(float %112, !530, !DIExpression(), !544)
    #dbg_value(ptr addrspace(271) %107, !708, !DIExpression(), !712)
    #dbg_value(float 0.000000e+00, !711, !DIExpression(), !712)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 20, !dbg !715
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !718
    #dbg_value(float %114, !711, !DIExpression(), !712)
  %115 = fcmp olt float %114, %112, !dbg !719
  br i1 %115, label %116, label %138, !dbg !720

116:                                              ; preds = %109
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 776, !dbg !721
  %118 = load i32, ptr addrspace(271) %117, align 8, !dbg !721
  %119 = and i32 %118, 8, !dbg !724
  %120 = icmp eq i32 %119, 0, !dbg !725
  %121 = icmp eq ptr addrspace(271) %105, null
  %122 = or i1 %121, %120, !dbg !726
  br i1 %122, label %129, label %123, !dbg !726

123:                                              ; preds = %116
  %124 = or i32 %118, 2, !dbg !727
  store i32 %124, ptr addrspace(271) %117, align 8, !dbg !733
  %125 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !734
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 704
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 16, !dbg !736
    #dbg_value(ptr addrspace(271) %127, !708, !DIExpression(), !737)
    #dbg_value(float 0.000000e+00, !711, !DIExpression(), !737)
  %128 = icmp eq ptr addrspace(271) %127, null, !dbg !738
  br i1 %128, label %148, label %129, !dbg !739

129:                                              ; preds = %116, %123
  %130 = phi ptr addrspace(271) [ %125, %123 ], [ %105, %116 ]
  %131 = phi ptr addrspace(271) [ %127, %123 ], [ %107, %116 ]
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 20, !dbg !740
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !741
    #dbg_value(float %133, !711, !DIExpression(), !737)
    #dbg_value(float %133, !742, !DIExpression(), !747)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 752, !dbg !749
  %135 = load float, ptr addrspace(271) %134, align 16, !dbg !749
  %136 = fcmp ole float %135, %133, !dbg !753
  %137 = select i1 %136, float %135, float %133, !dbg !753
  br label %141, !dbg !754

138:                                              ; preds = %109
    #dbg_value(float %112, !742, !DIExpression(), !755)
  %139 = fcmp ole float %111, %112, !dbg !758
  %140 = select i1 %139, float %111, float %112, !dbg !758
  br label %141

141:                                              ; preds = %138, %129
  %142 = phi ptr addrspace(271) [ %130, %129 ], [ %105, %138 ]
  %143 = phi float [ %137, %129 ], [ %140, %138 ]
  %144 = phi float [ %133, %129 ], [ %112, %138 ]
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 756, !dbg !759
  store float %143, ptr addrspace(271) %145, align 4, !dbg !759
  %146 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !761
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 752, !dbg !762
  store float %144, ptr addrspace(271) %147, align 16, !dbg !763
  br label %148, !dbg !764

148:                                              ; preds = %141, %104, %123, %98, %93
  %149 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !764
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 768, !dbg !766
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 16, !dbg !766
  %152 = icmp eq ptr addrspace(271) %151, null, !dbg !767
  br i1 %152, label %162, label %153, !dbg !768

153:                                              ; preds = %148
  %154 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !769
  %155 = tail call ptr @BtlObj_GetNode(ptr noundef %154, i32 noundef 0) #9, !dbg !771
    #dbg_value(ptr %155, !772, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !775)
  %156 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !777
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 704, !dbg !779
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 16, !dbg !779
  %159 = icmp eq ptr addrspace(271) %158, null, !dbg !780
  br i1 %159, label %178, label %160, !dbg !781

160:                                              ; preds = %153
  %161 = getelementptr inbounds nuw i8, ptr %155, i64 16, !dbg !782
    #dbg_value(ptr %161, !772, !DIExpression(), !775)
  br label %173, !dbg !783

162:                                              ; preds = %148
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 772, !dbg !785
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !785
  %165 = icmp eq ptr addrspace(271) %164, null, !dbg !787
  br i1 %165, label %178, label %166, !dbg !788

166:                                              ; preds = %162
    #dbg_value(ptr poison, !772, !DIExpression(), !789)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 704, !dbg !792
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 16, !dbg !792
  %169 = icmp eq ptr addrspace(271) %168, null, !dbg !793
  br i1 %169, label %178, label %170, !dbg !794

170:                                              ; preds = %166
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 2464, !dbg !795
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !796
    #dbg_value(ptr %172, !772, !DIExpression(), !789)
  br label %173, !dbg !797

173:                                              ; preds = %160, %170
  %174 = phi ptr addrspace(271) [ %149, %170 ], [ %156, %160 ]
  %175 = phi ptr [ %172, %170 ], [ %161, %160 ]
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 608, !dbg !798
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !800
  tail call void @Mtx_Copy(ptr noundef %177, ptr noundef %175) #9, !dbg !801
  br label %178, !dbg !802

178:                                              ; preds = %173, %166, %153, %162
  %179 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !802
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 672, !dbg !803
    #dbg_value(ptr addrspace(271) %180, !528, !DIExpression(), !544)
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !804
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 752, !dbg !805
  %183 = load float, ptr addrspace(271) %182, align 16, !dbg !805
  tail call void @DemoCam_EvalAnim(ptr noundef %181, float noundef %183) #11, !dbg !806
  %184 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 16) #9, !dbg !807
  %185 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !808
  store float 1.000000e+00, ptr %185, align 4, !dbg !809, !DIAssignID !810
    #dbg_assign(float 1.000000e+00, !522, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !810, ptr %185, !DIExpression(), !544)
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 684, !dbg !811
  %187 = load float, ptr addrspace(271) %186, align 4, !dbg !812
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 688, !dbg !813
  %189 = load float, ptr addrspace(271) %188, align 16, !dbg !813
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 692, !dbg !814
  %191 = load float, ptr addrspace(271) %190, align 4, !dbg !814
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef %187, float noundef %189, float noundef %191, float noundef 0.000000e+00) #9, !dbg !815
  %192 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !816
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 780, !dbg !817
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !818
  call void @CamShake_Calc(ptr noundef %194, ptr noundef nonnull %8, ptr noundef nonnull %9) #9, !dbg !819
  %195 = load float, ptr %9, align 4, !dbg !820
  %196 = load float, ptr %7, align 4, !dbg !821
  %197 = fadd float %195, %196, !dbg !822
  store float %197, ptr %7, align 4, !dbg !823, !DIAssignID !824
    #dbg_assign(float %197, !521, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !824, ptr %7, !DIExpression(), !544)
  %198 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !825
  %199 = load float, ptr %198, align 4, !dbg !825
  %200 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !826
  %201 = load float, ptr %200, align 4, !dbg !827
  %202 = fadd float %199, %201, !dbg !828
  store float %202, ptr %200, align 4, !dbg !829, !DIAssignID !830
    #dbg_assign(float %202, !521, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !830, ptr %200, !DIExpression(), !544)
  %203 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !831
  %204 = load float, ptr %203, align 4, !dbg !831
  %205 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !832
  %206 = load float, ptr %205, align 4, !dbg !833
  %207 = fadd float %204, %206, !dbg !834
  store float %207, ptr %205, align 4, !dbg !835, !DIAssignID !836
    #dbg_assign(float %207, !521, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !836, ptr %205, !DIExpression(), !544)
  %208 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !837
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 780, !dbg !838
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !839
  call void @CamShake_Tick(ptr noundef %210) #9, !dbg !840
    #dbg_value(i32 0, !531, !DIExpression(), !544)
  %211 = addrspacecast ptr %7 to ptr addrspace(271)
    #dbg_value(ptr addrspace(271) %211, !532, !DIExpression(), !841)
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !842
  %213 = fcmp ogt float %212, 0x400921FB40000000, !dbg !844
  %214 = fadd float %212, 0xC01921FB40000000, !dbg !845
  %215 = select i1 %213, float %214, float %212, !dbg !845
  %216 = fcmp olt float %215, 0xC00921FB40000000, !dbg !846
  %217 = fadd float %215, 0x401921FB40000000, !dbg !848
  %218 = select i1 %216, float %217, float %215, !dbg !848
  %219 = or i1 %213, %216, !dbg !849
  %220 = fcmp ogt float %218, 0x400921FB40000000, !dbg !849
  %221 = fadd float %218, 0xC01921FB40000000, !dbg !851
  %222 = select i1 %220, float %221, float %218, !dbg !851
  %223 = or i1 %219, %220, !dbg !852
  %224 = fcmp olt float %222, 0xC00921FB40000000, !dbg !852
  %225 = or i1 %223, %224, !dbg !854
  br i1 %225, label %226, label %229, !dbg !855

226:                                              ; preds = %178
  %227 = fadd float %222, 0x401921FB40000000, !dbg !856
  %228 = select i1 %224, float %227, float %222, !dbg !856
  store float %228, ptr addrspace(271) %211, align 4, !dbg !854
  br label %229, !dbg !854

229:                                              ; preds = %178, %226
    #dbg_value(i32 1, !531, !DIExpression(), !544)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 4, !dbg !854
    #dbg_value(ptr addrspace(271) %230, !532, !DIExpression(), !841)
  %231 = load float, ptr addrspace(271) %230, align 4, !dbg !842
  %232 = fcmp ogt float %231, 0x400921FB40000000, !dbg !857
  %233 = fadd float %231, 0xC01921FB40000000, !dbg !858
  %234 = select i1 %232, float %233, float %231, !dbg !858
  %235 = fcmp olt float %234, 0xC00921FB40000000, !dbg !859
  %236 = fadd float %234, 0x401921FB40000000, !dbg !860
  %237 = select i1 %235, float %236, float %234, !dbg !860
  %238 = or i1 %232, %235, !dbg !861
  %239 = fcmp ogt float %237, 0x400921FB40000000, !dbg !861
  %240 = fadd float %237, 0xC01921FB40000000, !dbg !862
  %241 = select i1 %239, float %240, float %237, !dbg !862
  %242 = or i1 %238, %239, !dbg !863
  %243 = fcmp olt float %241, 0xC00921FB40000000, !dbg !863
  %244 = or i1 %242, %243, !dbg !864
  br i1 %244, label %245, label %248, !dbg !855

245:                                              ; preds = %229
  %246 = fadd float %241, 0x401921FB40000000, !dbg !865
  %247 = select i1 %243, float %246, float %241, !dbg !865
  store float %247, ptr addrspace(271) %230, align 4, !dbg !864
  br label %248, !dbg !864

248:                                              ; preds = %229, %245
    #dbg_value(i32 2, !531, !DIExpression(), !544)
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 8, !dbg !864
    #dbg_value(ptr addrspace(271) %249, !532, !DIExpression(), !841)
  %250 = load float, ptr addrspace(271) %249, align 4, !dbg !842
  %251 = fcmp ogt float %250, 0x400921FB40000000, !dbg !866
  %252 = fadd float %250, 0xC01921FB40000000, !dbg !867
  %253 = select i1 %251, float %252, float %250, !dbg !867
  %254 = fcmp olt float %253, 0xC00921FB40000000, !dbg !868
  %255 = fadd float %253, 0x401921FB40000000, !dbg !869
  %256 = select i1 %254, float %255, float %253, !dbg !869
  %257 = or i1 %251, %254, !dbg !870
  %258 = fcmp ogt float %256, 0x400921FB40000000, !dbg !870
  %259 = fadd float %256, 0xC01921FB40000000, !dbg !871
  %260 = select i1 %258, float %259, float %256, !dbg !871
  %261 = or i1 %257, %258, !dbg !872
  %262 = fcmp olt float %260, 0xC00921FB40000000, !dbg !872
  %263 = or i1 %261, %262, !dbg !873
  br i1 %263, label %264, label %267, !dbg !873

264:                                              ; preds = %248
  %265 = fadd float %260, 0x401921FB40000000, !dbg !874
  %266 = select i1 %262, float %265, float %260, !dbg !874
  store float %266, ptr addrspace(271) %249, align 4, !dbg !873
  br label %267, !dbg !873

267:                                              ; preds = %248, %264
    #dbg_value(i32 3, !531, !DIExpression(), !544)
  %268 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !873
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 64, !dbg !875
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !876
  call void @Mtx_StoreIdentity(ptr noundef %270) #9, !dbg !877
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #9, !dbg !878
  %271 = load float, ptr %7, align 4, !dbg !879
  call void @Mtx_RotateX(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %271) #9, !dbg !880
  %272 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !881
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 64, !dbg !882
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !883
  call void @Mtx_Mul(ptr noundef %274, ptr noundef nonnull %6, ptr noundef %274) #9, !dbg !884
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #9, !dbg !885
  %275 = load float, ptr %200, align 4, !dbg !886
  call void @Mtx_RotateY(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %275) #9, !dbg !887
  %276 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !888
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 64, !dbg !889
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !890
  call void @Mtx_Mul(ptr noundef %278, ptr noundef nonnull %6, ptr noundef %278) #9, !dbg !891
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #9, !dbg !892
  %279 = load float, ptr %205, align 4, !dbg !893
  call void @Mtx_RotateZ(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %279) #9, !dbg !894
  %280 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !895
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 64, !dbg !896
  %282 = addrspacecast ptr addrspace(271) %281 to ptr, !dbg !897
  call void @Mtx_Mul(ptr noundef %282, ptr noundef nonnull %6, ptr noundef %282) #9, !dbg !898
  %283 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !899
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 768, !dbg !901
  %285 = load ptr addrspace(271), ptr addrspace(271) %284, align 16, !dbg !901
  %286 = icmp eq ptr addrspace(271) %285, null, !dbg !902
  br i1 %286, label %287, label %291, !dbg !903

287:                                              ; preds = %267
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 772, !dbg !904
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !906
    #dbg_value(ptr addrspace(271) %289, !529, !DIExpression(), !544)
  %290 = icmp eq ptr addrspace(271) %289, null, !dbg !907
  br i1 %290, label %317, label %291, !dbg !908

291:                                              ; preds = %267, %287
  %292 = phi ptr addrspace(271) [ %289, %287 ], [ %285, %267 ]
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 16, !dbg !909
  %294 = load ptr addrspace(271), ptr addrspace(271) %293, align 4, !dbg !909
  %295 = addrspacecast ptr addrspace(271) %294 to ptr, !dbg !909
  %296 = call ptr @BtlCharApi_GetPlayer(ptr noundef %295) #9, !dbg !910
  %297 = call i32 @BtlCharApi_HasMemberUnk70(ptr noundef %296) #9, !dbg !911
  %298 = icmp eq i32 %297, 0, !dbg !912
  %299 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !913
  br i1 %298, label %317, label %300, !dbg !915

300:                                              ; preds = %291
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 816, !dbg !916
  %302 = load i32, ptr addrspace(271) %301, align 16, !dbg !916
  %303 = icmp eq i32 %302, 0, !dbg !917
  br i1 %303, label %317, label %304, !dbg !918

304:                                              ; preds = %300
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 2332, !dbg !919
  %306 = load ptr addrspace(271), ptr addrspace(271) %305, align 4, !dbg !919
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !920
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !920
  %309 = fdiv float %308, 0x3FF1999980000000, !dbg !921
    #dbg_value(float %309, !535, !DIExpression(), !922)
  %310 = load float, ptr addrspace(271) %180, align 4, !dbg !923
  %311 = load float, ptr %8, align 4, !dbg !924
  %312 = fadd float %310, %311, !dbg !925
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 112, !dbg !926
  store float %312, ptr addrspace(271) %313, align 16, !dbg !927
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 676, !dbg !928
  %315 = load float, ptr addrspace(271) %314, align 4, !dbg !928
  %316 = fmul float %309, %315, !dbg !929
  br label %325, !dbg !930

317:                                              ; preds = %300, %291, %287
  %318 = phi ptr addrspace(271) [ %299, %300 ], [ %299, %291 ], [ %283, %287 ], !dbg !913
  %319 = load float, ptr addrspace(271) %180, align 4, !dbg !931
  %320 = load float, ptr %8, align 4, !dbg !932
  %321 = fadd float %319, %320, !dbg !933
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 112, !dbg !913
  store float %321, ptr addrspace(271) %322, align 16, !dbg !934
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 676, !dbg !935
  %324 = load float, ptr addrspace(271) %323, align 4, !dbg !935
  br label %325

325:                                              ; preds = %317, %304
  %326 = phi float [ %324, %317 ], [ %316, %304 ]
  %327 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !936
  %328 = load float, ptr %327, align 4, !dbg !936
  %329 = fadd float %326, %328, !dbg !936
  %330 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !936
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 116, !dbg !936
  store float %329, ptr addrspace(271) %331, align 4, !dbg !936
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 680, !dbg !936
  %333 = load float, ptr addrspace(271) %332, align 4, !dbg !936
  %334 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !936
  %335 = load float, ptr %334, align 4, !dbg !936
  %336 = fadd float %333, %335, !dbg !936
  %337 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !936
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 120, !dbg !936
  store float %336, ptr addrspace(271) %338, align 8, !dbg !936
  %339 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !937
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 64, !dbg !938
  %341 = addrspacecast ptr addrspace(271) %340 to ptr, !dbg !939
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 608, !dbg !940
  %343 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !941
  call void @Mtx_Mul(ptr noundef %341, ptr noundef %343, ptr noundef %341) #9, !dbg !942
  %344 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !943
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 64, !dbg !944
  %346 = addrspacecast ptr addrspace(271) %345 to ptr, !dbg !945
  call void @Mtx_InverseRT(ptr noundef %346, ptr noundef %346) #9, !dbg !946
  %347 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !947
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 64, !dbg !948
  %349 = addrspacecast ptr addrspace(271) %348 to ptr, !dbg !949
  call void @Vu0View_LoadMtx(ptr noundef %349) #9, !dbg !950
  %350 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !951
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 64, !dbg !952
  %352 = addrspacecast ptr addrspace(271) %351 to ptr, !dbg !953
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef %352) #9, !dbg !954
  %353 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !955
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 768, !dbg !957
  %355 = load ptr addrspace(271), ptr addrspace(271) %354, align 16, !dbg !957
  %356 = icmp eq ptr addrspace(271) %355, null, !dbg !958
  br i1 %356, label %357, label %361, !dbg !959

357:                                              ; preds = %325
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 772, !dbg !960
  %359 = load ptr addrspace(271), ptr addrspace(271) %358, align 4, !dbg !960
  %360 = icmp eq ptr addrspace(271) %359, null, !dbg !961
  br i1 %360, label %387, label %361, !dbg !962

361:                                              ; preds = %357, %325
  %362 = call i32 @BtlStage_IsReady() #9, !dbg !963
  %363 = icmp eq i32 %362, 0, !dbg !966
  br i1 %363, label %387, label %364, !dbg !967

364:                                              ; preds = %361
  %365 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !968
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %365) #9, !dbg !970
  %366 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !971
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 768, !dbg !973
  %368 = load ptr addrspace(271), ptr addrspace(271) %367, align 16, !dbg !973
  %369 = icmp eq ptr addrspace(271) %368, null, !dbg !974
  br i1 %369, label %370, label %373, !dbg !975

370:                                              ; preds = %364
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 772, !dbg !976
  %372 = load ptr addrspace(271), ptr addrspace(271) %371, align 4, !dbg !976
  br label %373

373:                                              ; preds = %364, %370
  %374 = phi ptr addrspace(271) [ %372, %370 ], [ %368, %364 ]
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 16, !dbg !978
  %376 = load ptr addrspace(271), ptr addrspace(271) %375, align 4, !dbg !978
  %377 = addrspacecast ptr addrspace(271) %376 to ptr, !dbg !978
  call void @BtlCharApi_GetCamUnk460(ptr noundef %377, ptr noundef nonnull %11) #9, !dbg !978
  %378 = call i32 @BtlCam_TraceStage(ptr noundef nonnull %12, ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef nonnull %13, ptr noundef null) #9, !dbg !979
  %379 = icmp eq i32 %378, 0, !dbg !981
  br i1 %379, label %387, label %380, !dbg !982

380:                                              ; preds = %373
  call void @Vec4_Copy(ptr noundef nonnull %365, ptr noundef nonnull %12) #9, !dbg !983
  %381 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !985
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 64, !dbg !986
  %383 = addrspacecast ptr addrspace(271) %382 to ptr, !dbg !987
  call void @Mtx_InverseRT(ptr noundef %383, ptr noundef nonnull %5) #9, !dbg !988
  %384 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !989
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 64, !dbg !990
  %386 = addrspacecast ptr addrspace(271) %385 to ptr, !dbg !991
  call void @Vu0View_LoadMtx(ptr noundef %386) #9, !dbg !992
  br label %387, !dbg !993

387:                                              ; preds = %361, %380, %373, %357
  %388 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !994
    #dbg_value(ptr %388, !636, !DIExpression(), !996)
  %389 = call i32 @BtlStage_IsReady() #9, !dbg !998
  %390 = icmp eq i32 %389, 0, !dbg !999
  br i1 %390, label %406, label %391, !dbg !1000

391:                                              ; preds = %387
  %392 = call i32 @Battle_GetStage() #9, !dbg !1001
  %393 = call i32 @PortStages_ImportedArena(i32 noundef %392) #9, !dbg !1002
  %394 = icmp eq i32 %393, 2, !dbg !1003
  br i1 %394, label %395, label %406, !dbg !1004

395:                                              ; preds = %391
  %396 = getelementptr inbounds nuw i8, ptr %5, i64 52, !dbg !1005
  %397 = load float, ptr %396, align 4, !dbg !1005
  %398 = fcmp ugt float %397, -8.000000e+00, !dbg !1006
  br i1 %398, label %399, label %406, !dbg !1007

399:                                              ; preds = %395
  store float -8.000000e+00, ptr %396, align 4, !dbg !1008, !DIAssignID !1009
    #dbg_assign(float -8.000000e+00, !518, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1009, ptr %396, !DIExpression(), !544)
  %400 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1010
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 64, !dbg !1012
  %402 = addrspacecast ptr addrspace(271) %401 to ptr, !dbg !1013
  call void @Mtx_InverseRT(ptr noundef %402, ptr noundef nonnull %5) #9, !dbg !1014
  %403 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1015
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 64, !dbg !1016
  %405 = addrspacecast ptr addrspace(271) %404 to ptr, !dbg !1017
  call void @Vu0View_LoadMtx(ptr noundef %405) #9, !dbg !1018
  br label %406, !dbg !1019

406:                                              ; preds = %387, %391, %395, %399
  %407 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1020
  %408 = addrspacecast ptr addrspace(271) %407 to ptr, !dbg !1021
  call void @View_UpdateMatrices(ptr noundef %408, ptr noundef nonnull %388) #9, !dbg !1022
  %409 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1023
  %410 = addrspacecast ptr addrspace(271) %409 to ptr, !dbg !1024
  call void @View_Apply(ptr noundef %410, i32 noundef 1) #9, !dbg !1025
  br label %411, !dbg !1026

411:                                              ; preds = %89, %406
  %412 = phi i32 [ 0, %406 ], [ 1, %89 ], !dbg !544
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1027
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1027
  br label %413

413:                                              ; preds = %411, %80, %16
  %414 = phi i32 [ 0, %16 ], [ 0, %80 ], [ %412, %411 ], !dbg !555
  ret i32 %414, !dbg !1028
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat
declare !dbg !1029 dso_local void @View_Apply(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1030 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1033 dso_local void @CamShake_Calc(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1037 dso_local void @CamShake_Tick(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1040 dso_local void @View_SetTransform(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local void @View_UpdateMatrices(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1046 dso_local ptr @Battle_GetWork() local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @DemoCam_GetTime() local_unnamed_addr #7 !dbg !692 {
    #dbg_value(float 0.000000e+00, !691, !DIExpression(), !1208)
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1209
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1210
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 16, !dbg !1210
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1211
  br i1 %4, label %8, label %5, !dbg !1212

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 752, !dbg !1213
  %7 = load float, ptr addrspace(271) %6, align 16, !dbg !1214
    #dbg_value(float %7, !691, !DIExpression(), !1208)
  br label %8, !dbg !1215

8:                                                ; preds = %5, %0
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %0 ], !dbg !1208
    #dbg_value(float %9, !691, !DIExpression(), !1208)
  ret float %9, !dbg !1216
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @DemoCam_GetLength() local_unnamed_addr #7 !dbg !709 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1217
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1218
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 16, !dbg !1219
    #dbg_value(ptr addrspace(271) %3, !708, !DIExpression(), !1220)
    #dbg_value(float 0.000000e+00, !711, !DIExpression(), !1220)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1221
  br i1 %4, label %8, label %5, !dbg !1222

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1223
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1224
    #dbg_value(float %7, !711, !DIExpression(), !1220)
  br label %8, !dbg !1225

8:                                                ; preds = %5, %0
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %0 ], !dbg !1220
    #dbg_value(float %9, !711, !DIExpression(), !1220)
  ret float %9, !dbg !1226
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_Stop() local_unnamed_addr #6 !dbg !730 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1227
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1229
  br i1 %2, label %11, label %3, !dbg !1230

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1231
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !1231
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1232
  br i1 %6, label %11, label %7, !dbg !1233

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 776, !dbg !1234
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !1235
  %10 = or i32 %9, 2, !dbg !1236
  store i32 %10, ptr addrspace(271) %8, align 8, !dbg !1237
  br label %11, !dbg !1238

11:                                               ; preds = %0, %7, %3
  ret void, !dbg !1239
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_SetTime(float noundef %0) local_unnamed_addr #6 !dbg !743 {
    #dbg_value(float %0, !742, !DIExpression(), !1240)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1241
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 704, !dbg !1242
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !1242
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1243
  br i1 %5, label %14, label %6, !dbg !1244

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 752, !dbg !1245
  %8 = load float, ptr addrspace(271) %7, align 16, !dbg !1245
  %9 = fcmp ole float %8, %0, !dbg !1246
  %10 = select i1 %9, float %8, float %0, !dbg !1246
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 756, !dbg !1247
  store float %10, ptr addrspace(271) %11, align 4, !dbg !1247
  %12 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1248
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 752, !dbg !1249
  store float %0, ptr addrspace(271) %13, align 16, !dbg !1250
  br label %14, !dbg !1251

14:                                               ; preds = %6, %1
  ret void, !dbg !1252
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_SetBase(ptr noundef %0) local_unnamed_addr #4 !dbg !773 {
    #dbg_value(ptr %0, !772, !DIExpression(), !1253)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1254
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 704, !dbg !1255
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !1255
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1256
  br i1 %5, label %9, label %6, !dbg !1257

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 608, !dbg !1258
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1259
  tail call void @Mtx_Copy(ptr noundef %8, ptr noundef %0) #9, !dbg !1260
  br label %9, !dbg !1261

9:                                                ; preds = %6, %1
  ret void, !dbg !1262
}

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1270 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1273 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1277 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1278 dso_local i32 @BtlCharApi_HasMemberUnk70(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local ptr @BtlCharApi_GetPlayer(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1287 dso_local void @Vu0View_LoadMtx(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1288 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1289 dso_local void @BtlCharApi_GetCamUnk460(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1292 dso_local i32 @BtlCam_TraceStage(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1297 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @DemoCam_IsActive() local_unnamed_addr #4 !dbg !1298 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1302
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1304
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1304
  %4 = icmp eq i32 %3, 0, !dbg !1305
  br i1 %4, label %5, label %33, !dbg !1306

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1307
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !1307
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1309
  br i1 %8, label %32, label %9, !dbg !1310

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 776, !dbg !1311
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !1313
    #dbg_value(i32 %11, !1301, !DIExpression(), !1314)
    #dbg_value(i32 %11, !1300, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1314)
  %12 = and i32 %11, 2, !dbg !1315
    #dbg_value(i32 %12, !1301, !DIExpression(), !1314)
  %13 = icmp eq i32 %12, 0, !dbg !1316
  br i1 %13, label %29, label %14, !dbg !1318

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 608, !dbg !1319
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1322
  %17 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 224) #9, !dbg !1323
  %18 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1324
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1325
  tail call void @View_InitLayout(ptr noundef %19, i32 noundef 0) #9, !dbg !1326
  %20 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1327
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 608, !dbg !1328
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1329
  tail call void @Mtx_StoreIdentity(ptr noundef %22) #9, !dbg !1330
  %23 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1331
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 720, !dbg !1332
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1333
  tail call void @Vec4_SetZeroW1(ptr noundef %25) #9, !dbg !1334
  %26 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1335
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 736, !dbg !1336
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1337
  tail call void @Vec4_SetZeroW1(ptr noundef %28) #9, !dbg !1338
  br label %32, !dbg !1339

29:                                               ; preds = %9
  %30 = and i32 %11, 1, !dbg !1340
    #dbg_value(i32 %30, !1300, !DIExpression(), !1314)
  %31 = icmp eq i32 %30, 0, !dbg !1341
  br i1 %31, label %32, label %33, !dbg !1343

32:                                               ; preds = %14, %29, %5
  br label %33, !dbg !1344

33:                                               ; preds = %29, %0, %32
  %34 = phi i32 [ 1, %0 ], [ 0, %32 ], [ 1, %29 ], !dbg !1314
  ret i32 %34, !dbg !1345
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @DemoCam_IsInUse() local_unnamed_addr #7 !dbg !1346 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1347
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !1349
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 16, !dbg !1349
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1350
  br i1 %4, label %5, label %10, !dbg !1351

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1352
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1352
  %8 = icmp ne i32 %7, 0, !dbg !1353
  %9 = zext i1 %8 to i32, !dbg !1354
  br label %10, !dbg !1355

10:                                               ; preds = %0, %5
  %11 = phi i32 [ %9, %5 ], [ 1, %0 ], !dbg !1356
  ret i32 %11, !dbg !1357
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_Start() local_unnamed_addr #4 !dbg !1358 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1359
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1362
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1362
  %4 = icmp eq i32 %3, 0, !dbg !1363
  br i1 %4, label %10, label %5, !dbg !1364

5:                                                ; preds = %0
  %6 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1365
  %7 = icmp eq i32 %6, 0, !dbg !1366
  br i1 %7, label %8, label %19, !dbg !1367

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1368
  br label %10, !dbg !1367

10:                                               ; preds = %8, %0
  %11 = phi ptr addrspace(271) [ %9, %8 ], [ %1, %0 ], !dbg !1368
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 704, !dbg !1370
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1370
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1371
  br i1 %14, label %19, label %15, !dbg !1372

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 812, !dbg !1373
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1375
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1376
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 776, !dbg !1377
  store i32 1, ptr addrspace(271) %18, align 8, !dbg !1378
  br label %19, !dbg !1379

19:                                               ; preds = %5, %15, %10
  ret void, !dbg !1380
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_StartAuto() local_unnamed_addr #4 !dbg !1381 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1382
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1385
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1385
  %4 = icmp eq i32 %3, 0, !dbg !1386
  br i1 %4, label %10, label %5, !dbg !1387

5:                                                ; preds = %0
  %6 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1388
  %7 = icmp eq i32 %6, 0, !dbg !1389
  br i1 %7, label %8, label %19, !dbg !1390

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1391
  br label %10, !dbg !1390

10:                                               ; preds = %8, %0
  %11 = phi ptr addrspace(271) [ %9, %8 ], [ %1, %0 ], !dbg !1391
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 704, !dbg !1393
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1393
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1394
  br i1 %14, label %19, label %15, !dbg !1395

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 812, !dbg !1396
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1398
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1399
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 776, !dbg !1400
  store i32 5, ptr addrspace(271) %18, align 8, !dbg !1401
  br label %19, !dbg !1402

19:                                               ; preds = %5, %15, %10
  ret void, !dbg !1403
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_StartAutoOnce() local_unnamed_addr #4 !dbg !1404 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1405
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1408
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1408
  %4 = icmp eq i32 %3, 0, !dbg !1409
  br i1 %4, label %10, label %5, !dbg !1410

5:                                                ; preds = %0
  %6 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1411
  %7 = icmp eq i32 %6, 0, !dbg !1412
  br i1 %7, label %8, label %19, !dbg !1413

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1414
  br label %10, !dbg !1413

10:                                               ; preds = %8, %0
  %11 = phi ptr addrspace(271) [ %9, %8 ], [ %1, %0 ], !dbg !1414
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 704, !dbg !1416
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1416
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1417
  br i1 %14, label %19, label %15, !dbg !1418

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 812, !dbg !1419
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1421
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1422
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 776, !dbg !1423
  store i32 13, ptr addrspace(271) %18, align 8, !dbg !1424
  br label %19, !dbg !1425

19:                                               ; preds = %5, %15, %10
  ret void, !dbg !1426
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_SetObj(ptr noundef %0) local_unnamed_addr #6 !dbg !1427 {
    #dbg_value(ptr %0, !1429, !DIExpression(), !1430)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1431
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 704, !dbg !1433
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !1433
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1434
  br i1 %5, label %11, label %6, !dbg !1435

6:                                                ; preds = %1
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1436
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 768, !dbg !1438
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 16, !dbg !1439
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1440
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 772, !dbg !1441
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !1442
  br label %11, !dbg !1443

11:                                               ; preds = %6, %1
  ret void, !dbg !1444
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_SetChr(ptr noundef %0) local_unnamed_addr #6 !dbg !1445 {
    #dbg_value(ptr %0, !1447, !DIExpression(), !1448)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1449
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 704, !dbg !1451
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !1451
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1452
  br i1 %5, label %11, label %6, !dbg !1453

6:                                                ; preds = %1
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1454
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 772, !dbg !1456
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !1457
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1458
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 768, !dbg !1459
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 16, !dbg !1460
  br label %11, !dbg !1461

11:                                               ; preds = %6, %1
  ret void, !dbg !1462
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_AddShake(float noundef %0) local_unnamed_addr #4 !dbg !1463 {
    #dbg_value(float %0, !1465, !DIExpression(), !1466)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1467
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 780, !dbg !1468
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1469
  tail call void @CamShake_Add(ptr noundef %4, float noundef 1.000000e+00, float noundef %0) #9, !dbg !1470
  ret void, !dbg !1471
}

; Function Attrs: noimplicitfloat
declare !dbg !1472 dso_local void @CamShake_Add(ptr noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @DemoCam_GetShakeTime() local_unnamed_addr #4 !dbg !1475 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1476
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 780, !dbg !1477
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1478
  %4 = tail call float @CamShake_GetTime(ptr noundef %3) #9, !dbg !1479
  ret float %4, !dbg !1480
}

; Function Attrs: noimplicitfloat
declare !dbg !1481 dso_local float @CamShake_GetTime(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_SetFixedPose(ptr noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !1484 {
    #dbg_value(ptr %0, !1486, !DIExpression(), !1488)
    #dbg_value(ptr %1, !1487, !DIExpression(), !1488)
  %3 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1489
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 704, !dbg !1491
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !1491
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1492
  br i1 %6, label %12, label %7, !dbg !1493

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 776, !dbg !1494
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !1496
  %10 = or i32 %9, 2, !dbg !1497
  store i32 %10, ptr addrspace(271) %8, align 8, !dbg !1498
  %11 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1499
  br label %12, !dbg !1500

12:                                               ; preds = %7, %2
  %13 = phi ptr addrspace(271) [ %11, %7 ], [ %3, %2 ], !dbg !1499
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 812, !dbg !1501
  store i32 1, ptr addrspace(271) %14, align 4, !dbg !1502
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1503
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 720, !dbg !1504
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1505
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef %0) #9, !dbg !1506
  %18 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1507
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 736, !dbg !1508
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1509
  tail call void @Vec4_Copy(ptr noundef %20, ptr noundef %1) #9, !dbg !1510
  %21 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1511
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 732, !dbg !1512
  store float 1.000000e+00, ptr addrspace(271) %22, align 4, !dbg !1513
  %23 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1514
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 748, !dbg !1515
  store float 1.000000e+00, ptr addrspace(271) %24, align 4, !dbg !1516
  ret void, !dbg !1517
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_GetFixedPose(ptr noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !1518 {
    #dbg_value(ptr %0, !1520, !DIExpression(), !1522)
    #dbg_value(ptr %1, !1521, !DIExpression(), !1522)
  %3 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1523
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 720, !dbg !1524
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1525
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %5) #9, !dbg !1526
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1527
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 736, !dbg !1528
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1529
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %8) #9, !dbg !1530
  ret void, !dbg !1531
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_SetScaleHeight(i32 noundef %0) local_unnamed_addr #8 !dbg !1532 {
    #dbg_value(i32 %0, !1534, !DIExpression(), !1535)
  %2 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1536
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 816, !dbg !1537
  store i32 %0, ptr addrspace(271) %3, align 16, !dbg !1538
  ret void, !dbg !1539
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DemoCam_ClearFixed() local_unnamed_addr #8 !dbg !1540 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1541
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1542
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1543
  ret void, !dbg !1544
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @DemoCam_IsFixed() local_unnamed_addr #7 !dbg !1545 {
  %1 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1546
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 812, !dbg !1547
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1548
  ret i32 %3, !dbg !1549
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_PlayObjAnim(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1550 {
    #dbg_value(i32 %0, !1554, !DIExpression(), !1558)
    #dbg_value(i32 %1, !1555, !DIExpression(), !1558)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #9, !dbg !1559
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1560
    #dbg_value(ptr addrspace(271) %4, !1556, !DIExpression(), !1558)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !1561
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %1, !dbg !1561
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1562
    #dbg_value(ptr addrspace(271) %7, !1557, !DIExpression(), !1558)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1563
  br i1 %8, label %51, label %9, !dbg !1565

9:                                                ; preds = %2
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1566
  tail call void @DemoCam_SetAnim(ptr noundef %10) #11, !dbg !1568
    #dbg_value(ptr %3, !1429, !DIExpression(), !1569)
  %11 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1571
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 704, !dbg !1572
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1572
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1573
  br i1 %14, label %32, label %15, !dbg !1574

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 768, !dbg !1575
  store ptr addrspace(271) %4, ptr addrspace(271) %16, align 16, !dbg !1576
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1577
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 772, !dbg !1578
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !1579
  %19 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1580
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 704
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 16, !dbg !1582
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !1583
    #dbg_value(float 0.000000e+00, !742, !DIExpression(), !1584)
  br i1 %22, label %32, label %23, !dbg !1585

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 752, !dbg !1586
  %25 = load float, ptr addrspace(271) %24, align 16, !dbg !1586
  %26 = fcmp ole float %25, 0.000000e+00, !dbg !1587
  %27 = select i1 %26, float %25, float 0.000000e+00, !dbg !1587
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 756, !dbg !1588
  store float %27, ptr addrspace(271) %28, align 4, !dbg !1588
  %29 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1589
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 752, !dbg !1590
  store float 0.000000e+00, ptr addrspace(271) %30, align 16, !dbg !1591
  %31 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1592
  br label %32, !dbg !1594

32:                                               ; preds = %9, %15, %23
  %33 = phi ptr addrspace(271) [ %19, %15 ], [ %31, %23 ], [ %11, %9 ], !dbg !1592
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 812, !dbg !1595
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1595
  %36 = icmp eq i32 %35, 0, !dbg !1596
  br i1 %36, label %42, label %37, !dbg !1597

37:                                               ; preds = %32
  %38 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1598
  %39 = icmp eq i32 %38, 0, !dbg !1599
  br i1 %39, label %40, label %51, !dbg !1600

40:                                               ; preds = %37
  %41 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1601
  br label %42, !dbg !1600

42:                                               ; preds = %40, %32
  %43 = phi ptr addrspace(271) [ %41, %40 ], [ %33, %32 ], !dbg !1601
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 704, !dbg !1602
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 16, !dbg !1602
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !1603
  br i1 %46, label %51, label %47, !dbg !1604

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 812, !dbg !1605
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !1606
  %49 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1607
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 776, !dbg !1608
  store i32 5, ptr addrspace(271) %50, align 8, !dbg !1609
  br label %51, !dbg !1610

51:                                               ; preds = %47, %42, %37, %2
  ret void, !dbg !1611
}

; Function Attrs: noimplicitfloat
declare !dbg !1612 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_PlayCharAnim0(i32 noundef %0) local_unnamed_addr #4 !dbg !1615 {
    #dbg_value(i32 %0, !1617, !DIExpression(), !1620)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #9, !dbg !1621
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1622
    #dbg_value(ptr addrspace(271) %3, !1618, !DIExpression(), !1620)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2312, !dbg !1623
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1624
    #dbg_value(ptr addrspace(271) %5, !1619, !DIExpression(), !1620)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1625
  br i1 %6, label %49, label %7, !dbg !1627

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1628
  tail call void @DemoCam_SetAnim(ptr noundef %8) #11, !dbg !1630
    #dbg_value(ptr %2, !1447, !DIExpression(), !1631)
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1633
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 704, !dbg !1634
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1634
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1635
  br i1 %12, label %30, label %13, !dbg !1636

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 772, !dbg !1637
  store ptr addrspace(271) %3, ptr addrspace(271) %14, align 4, !dbg !1638
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1639
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 768, !dbg !1640
  store ptr addrspace(271) null, ptr addrspace(271) %16, align 16, !dbg !1641
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1642
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 704
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 16, !dbg !1644
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1645
    #dbg_value(float 0.000000e+00, !742, !DIExpression(), !1646)
  br i1 %20, label %30, label %21, !dbg !1647

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 752, !dbg !1648
  %23 = load float, ptr addrspace(271) %22, align 16, !dbg !1648
  %24 = fcmp ole float %23, 0.000000e+00, !dbg !1649
  %25 = select i1 %24, float %23, float 0.000000e+00, !dbg !1649
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 756, !dbg !1650
  store float %25, ptr addrspace(271) %26, align 4, !dbg !1650
  %27 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1651
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 752, !dbg !1652
  store float 0.000000e+00, ptr addrspace(271) %28, align 16, !dbg !1653
  %29 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1654
  br label %30, !dbg !1656

30:                                               ; preds = %7, %13, %21
  %31 = phi ptr addrspace(271) [ %17, %13 ], [ %29, %21 ], [ %9, %7 ], !dbg !1654
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 812, !dbg !1657
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1657
  %34 = icmp eq i32 %33, 0, !dbg !1658
  br i1 %34, label %40, label %35, !dbg !1659

35:                                               ; preds = %30
  %36 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1660
  %37 = icmp eq i32 %36, 0, !dbg !1661
  br i1 %37, label %38, label %49, !dbg !1662

38:                                               ; preds = %35
  %39 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1663
  br label %40, !dbg !1662

40:                                               ; preds = %38, %30
  %41 = phi ptr addrspace(271) [ %39, %38 ], [ %31, %30 ], !dbg !1663
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 704, !dbg !1664
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 16, !dbg !1664
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !1665
  br i1 %44, label %49, label %45, !dbg !1666

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 812, !dbg !1667
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !1668
  %47 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1669
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 776, !dbg !1670
  store i32 5, ptr addrspace(271) %48, align 8, !dbg !1671
  br label %49, !dbg !1672

49:                                               ; preds = %45, %40, %35, %1
  ret void, !dbg !1673
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_PlayCharAnim1(i32 noundef %0) local_unnamed_addr #4 !dbg !1674 {
    #dbg_value(i32 %0, !1676, !DIExpression(), !1679)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #9, !dbg !1680
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1681
    #dbg_value(ptr addrspace(271) %3, !1677, !DIExpression(), !1679)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2316, !dbg !1682
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1683
    #dbg_value(ptr addrspace(271) %5, !1678, !DIExpression(), !1679)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1684
  br i1 %6, label %49, label %7, !dbg !1686

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1687
  tail call void @DemoCam_SetAnim(ptr noundef %8) #11, !dbg !1689
    #dbg_value(ptr %2, !1447, !DIExpression(), !1690)
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1692
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 704, !dbg !1693
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1693
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1694
  br i1 %12, label %30, label %13, !dbg !1695

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 772, !dbg !1696
  store ptr addrspace(271) %3, ptr addrspace(271) %14, align 4, !dbg !1697
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1698
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 768, !dbg !1699
  store ptr addrspace(271) null, ptr addrspace(271) %16, align 16, !dbg !1700
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1701
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 704
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 16, !dbg !1703
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1704
    #dbg_value(float 0.000000e+00, !742, !DIExpression(), !1705)
  br i1 %20, label %30, label %21, !dbg !1706

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 752, !dbg !1707
  %23 = load float, ptr addrspace(271) %22, align 16, !dbg !1707
  %24 = fcmp ole float %23, 0.000000e+00, !dbg !1708
  %25 = select i1 %24, float %23, float 0.000000e+00, !dbg !1708
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 756, !dbg !1709
  store float %25, ptr addrspace(271) %26, align 4, !dbg !1709
  %27 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1710
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 752, !dbg !1711
  store float 0.000000e+00, ptr addrspace(271) %28, align 16, !dbg !1712
  %29 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1713
  br label %30, !dbg !1715

30:                                               ; preds = %7, %13, %21
  %31 = phi ptr addrspace(271) [ %17, %13 ], [ %29, %21 ], [ %9, %7 ], !dbg !1713
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 812, !dbg !1716
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1716
  %34 = icmp eq i32 %33, 0, !dbg !1717
  br i1 %34, label %40, label %35, !dbg !1718

35:                                               ; preds = %30
  %36 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1719
  %37 = icmp eq i32 %36, 0, !dbg !1720
  br i1 %37, label %38, label %49, !dbg !1721

38:                                               ; preds = %35
  %39 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1722
  br label %40, !dbg !1721

40:                                               ; preds = %38, %30
  %41 = phi ptr addrspace(271) [ %39, %38 ], [ %31, %30 ], !dbg !1722
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 704, !dbg !1723
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 16, !dbg !1723
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !1724
  br i1 %44, label %49, label %45, !dbg !1725

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 812, !dbg !1726
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !1727
  %47 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1728
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 776, !dbg !1729
  store i32 5, ptr addrspace(271) %48, align 8, !dbg !1730
  br label %49, !dbg !1731

49:                                               ; preds = %45, %40, %35, %1
  ret void, !dbg !1732
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DemoCam_PlayCharAnim2(i32 noundef %0) local_unnamed_addr #4 !dbg !1733 {
    #dbg_value(i32 %0, !1735, !DIExpression(), !1738)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #9, !dbg !1739
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1740
    #dbg_value(ptr addrspace(271) %3, !1736, !DIExpression(), !1738)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2320, !dbg !1741
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1742
    #dbg_value(ptr addrspace(271) %5, !1737, !DIExpression(), !1738)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1743
  br i1 %6, label %49, label %7, !dbg !1745

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1746
  tail call void @DemoCam_SetAnim(ptr noundef %8) #11, !dbg !1748
    #dbg_value(ptr %2, !1429, !DIExpression(), !1749)
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1751
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 704, !dbg !1752
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1752
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1753
  br i1 %12, label %30, label %13, !dbg !1754

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 768, !dbg !1755
  store ptr addrspace(271) %3, ptr addrspace(271) %14, align 16, !dbg !1756
  %15 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1757
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 772, !dbg !1758
  store ptr addrspace(271) null, ptr addrspace(271) %16, align 4, !dbg !1759
  %17 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1760
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 704
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 16, !dbg !1762
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1763
    #dbg_value(float 0.000000e+00, !742, !DIExpression(), !1764)
  br i1 %20, label %30, label %21, !dbg !1765

21:                                               ; preds = %13
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 752, !dbg !1766
  %23 = load float, ptr addrspace(271) %22, align 16, !dbg !1766
  %24 = fcmp ole float %23, 0.000000e+00, !dbg !1767
  %25 = select i1 %24, float %23, float 0.000000e+00, !dbg !1767
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 756, !dbg !1768
  store float %25, ptr addrspace(271) %26, align 4, !dbg !1768
  %27 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1769
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 752, !dbg !1770
  store float 0.000000e+00, ptr addrspace(271) %28, align 16, !dbg !1771
  %29 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1772
  br label %30, !dbg !1774

30:                                               ; preds = %7, %13, %21
  %31 = phi ptr addrspace(271) [ %17, %13 ], [ %29, %21 ], [ %9, %7 ], !dbg !1772
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 812, !dbg !1775
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1775
  %34 = icmp eq i32 %33, 0, !dbg !1776
  br i1 %34, label %40, label %35, !dbg !1777

35:                                               ; preds = %30
  %36 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1778
  %37 = icmp eq i32 %36, 0, !dbg !1779
  br i1 %37, label %38, label %49, !dbg !1780

38:                                               ; preds = %35
  %39 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1781
  br label %40, !dbg !1780

40:                                               ; preds = %38, %30
  %41 = phi ptr addrspace(271) [ %39, %38 ], [ %31, %30 ], !dbg !1781
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 704, !dbg !1782
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 16, !dbg !1782
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !1783
  br i1 %44, label %49, label %45, !dbg !1784

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 812, !dbg !1785
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !1786
  %47 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1787
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 776, !dbg !1788
  store i32 5, ptr addrspace(271) %48, align 8, !dbg !1789
  br label %49, !dbg !1790

49:                                               ; preds = %45, %40, %35, %1
  ret void, !dbg !1791
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @DemoCam_PlayStageAnim(i32 noundef %0) local_unnamed_addr #4 !dbg !1792 {
    #dbg_value(i32 %0, !1796, !DIExpression(), !1798)
  %2 = tail call ptr @BtlStage_GetFileMember(i32 noundef %0) #9, !dbg !1799
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1800
    #dbg_value(ptr addrspace(271) %3, !1797, !DIExpression(), !1798)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1801
  br i1 %4, label %38, label %5, !dbg !1803

5:                                                ; preds = %1
  tail call void @DemoCam_SetAnim(ptr noundef %2) #11, !dbg !1804
    #dbg_value(float 0.000000e+00, !742, !DIExpression(), !1806)
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1808
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 704, !dbg !1809
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !1809
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1810
  br i1 %9, label %19, label %10, !dbg !1811

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 752, !dbg !1812
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !1812
  %13 = fcmp ole float %12, 0.000000e+00, !dbg !1813
  %14 = select i1 %13, float %12, float 0.000000e+00, !dbg !1813
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 756, !dbg !1814
  store float %14, ptr addrspace(271) %15, align 4, !dbg !1814
  %16 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1815
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 752, !dbg !1816
  store float 0.000000e+00, ptr addrspace(271) %17, align 16, !dbg !1817
  %18 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1818
  br label %19, !dbg !1820

19:                                               ; preds = %5, %10
  %20 = phi ptr addrspace(271) [ %6, %5 ], [ %18, %10 ], !dbg !1818
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 812, !dbg !1821
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1821
  %23 = icmp eq i32 %22, 0, !dbg !1822
  br i1 %23, label %29, label %24, !dbg !1823

24:                                               ; preds = %19
  %25 = tail call i32 @Port_StoryFixedCameraOwned() #9, !dbg !1824
  %26 = icmp eq i32 %25, 0, !dbg !1825
  br i1 %26, label %27, label %38, !dbg !1826

27:                                               ; preds = %24
  %28 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1827
  br label %29, !dbg !1826

29:                                               ; preds = %27, %19
  %30 = phi ptr addrspace(271) [ %28, %27 ], [ %20, %19 ], !dbg !1827
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 704, !dbg !1828
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 16, !dbg !1828
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !1829
  br i1 %33, label %38, label %34, !dbg !1830

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 812, !dbg !1831
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !1832
  %36 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1833
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 776, !dbg !1834
  store i32 13, ptr addrspace(271) %37, align 8, !dbg !1835
  br label %38, !dbg !1836

38:                                               ; preds = %34, %29, %24, %1
  %39 = phi i32 [ 0, %1 ], [ 1, %24 ], [ 1, %29 ], [ 1, %34 ], !dbg !1798
  ret i32 %39, !dbg !1837
}

; Function Attrs: noimplicitfloat
declare !dbg !1838 dso_local ptr @BtlStage_GetFileMember(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SpaceWish_ApplyCamera(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #4 !dbg !1841 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1857
    #dbg_assign(i1 poison, !1852, !DIExpression(), !1857, ptr %6, !DIExpression(), !1858)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1859
    #dbg_assign(i1 poison, !1853, !DIExpression(), !1859, ptr %7, !DIExpression(), !1858)
    #dbg_value(float %0, !1845, !DIExpression(), !1858)
    #dbg_value(float %1, !1846, !DIExpression(), !1858)
    #dbg_value(float %2, !1847, !DIExpression(), !1858)
    #dbg_value(float %3, !1848, !DIExpression(), !1858)
    #dbg_value(float %4, !1849, !DIExpression(), !1858)
  %8 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1860
    #dbg_value(ptr addrspace(271) %8, !1850, !DIExpression(), !1858)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1861
  store float %0, ptr %6, align 4, !dbg !1862, !DIAssignID !1863
    #dbg_assign(float %0, !1852, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1863, ptr %6, !DIExpression(), !1858)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1864
  store float %1, ptr %9, align 4, !dbg !1862, !DIAssignID !1865
    #dbg_assign(float %1, !1852, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1865, ptr %9, !DIExpression(), !1858)
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1864
  store float %2, ptr %10, align 4, !dbg !1862, !DIAssignID !1866
    #dbg_assign(float %2, !1852, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1866, ptr %10, !DIExpression(), !1858)
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1864
  store float 1.000000e+00, ptr %11, align 4, !dbg !1862, !DIAssignID !1867
    #dbg_assign(float 1.000000e+00, !1852, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1867, ptr %11, !DIExpression(), !1858)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1861
  store float %3, ptr %7, align 4, !dbg !1868, !DIAssignID !1869
    #dbg_assign(float %3, !1853, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1869, ptr %7, !DIExpression(), !1858)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1870
  store float %4, ptr %12, align 4, !dbg !1868, !DIAssignID !1871
    #dbg_assign(float %4, !1853, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1871, ptr %12, !DIExpression(), !1858)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1870
  store float 0.000000e+00, ptr %13, align 4, !dbg !1868, !DIAssignID !1872
    #dbg_assign(float 0.000000e+00, !1853, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1872, ptr %13, !DIExpression(), !1858)
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1870
  store float 1.000000e+00, ptr %14, align 4, !dbg !1868, !DIAssignID !1873
    #dbg_assign(float 1.000000e+00, !1853, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1873, ptr %14, !DIExpression(), !1858)
  %15 = tail call i32 @Port_PageAspectMilli() #9, !dbg !1874
    #dbg_value(i32 %15, !1855, !DIExpression(), !1858)
  %16 = icmp sgt i32 %15, 0, !dbg !1875
  br i1 %16, label %17, label %20, !dbg !1876

17:                                               ; preds = %5
  %18 = uitofp nneg i32 %15 to float, !dbg !1877
  %19 = fdiv float 0x4094D55540000000, %18, !dbg !1878
  br label %20, !dbg !1879

20:                                               ; preds = %5, %17
  %21 = phi float [ %19, %17 ], [ 1.000000e+00, %5 ], !dbg !1880
    #dbg_value(float %21, !1856, !DIExpression(), !1858)
  %22 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1881
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !1882
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1883
  call void @View_SetTransform(ptr noundef %22, ptr noundef %24, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !1884
    #dbg_value(i32 0, !1854, !DIExpression(), !1858)
    #dbg_value(i32 0, !1854, !DIExpression(), !1858)
  %25 = load float, ptr addrspace(271) %8, align 16, !dbg !1885
  %26 = fmul float %21, %25, !dbg !1888
  store float %26, ptr addrspace(271) %8, align 16, !dbg !1889
  %27 = load float, ptr addrspace(271) %23, align 16, !dbg !1890
  %28 = fmul float %21, %27, !dbg !1891
  store float %28, ptr addrspace(271) %23, align 16, !dbg !1892
    #dbg_value(i32 1, !1854, !DIExpression(), !1858)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1893
  %30 = load float, ptr addrspace(271) %29, align 16, !dbg !1885
  %31 = fmul float %21, %30, !dbg !1894
  store float %31, ptr addrspace(271) %29, align 16, !dbg !1895
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !1896
  %33 = load float, ptr addrspace(271) %32, align 16, !dbg !1890
  %34 = fmul float %21, %33, !dbg !1897
  store float %34, ptr addrspace(271) %32, align 16, !dbg !1898
    #dbg_value(i32 2, !1854, !DIExpression(), !1858)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !1893
  %36 = load float, ptr addrspace(271) %35, align 16, !dbg !1885
  %37 = fmul float %21, %36, !dbg !1899
  store float %37, ptr addrspace(271) %35, align 16, !dbg !1900
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !1896
  %39 = load float, ptr addrspace(271) %38, align 16, !dbg !1890
  %40 = fmul float %21, %39, !dbg !1901
  store float %40, ptr addrspace(271) %38, align 16, !dbg !1902
    #dbg_value(i32 3, !1854, !DIExpression(), !1858)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1893
  %42 = load float, ptr addrspace(271) %41, align 16, !dbg !1885
  %43 = fmul float %21, %42, !dbg !1903
  store float %43, ptr addrspace(271) %41, align 16, !dbg !1904
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !1896
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !1890
  %46 = fmul float %21, %45, !dbg !1905
  store float %46, ptr addrspace(271) %44, align 16, !dbg !1906
    #dbg_value(i32 4, !1854, !DIExpression(), !1858)
  call void @View_UpdateMatrices(ptr noundef %22, ptr noundef nonnull %6) #9, !dbg !1907
  call void @View_Apply(ptr noundef %22, i32 noundef 1) #9, !dbg !1908
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1909
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1909
  ret void, !dbg !1910
}

; Function Attrs: noimplicitfloat
declare !dbg !1911 dso_local i32 @Port_PageAspectMilli() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1912 dso_local i32 @PortStages_ImportedArena(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1915 dso_local i32 @Battle_GetStage() local_unnamed_addr #5

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!123, !124, !125, !126, !127, !128, !129}
!llvm.ident = !{!130}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPortHeldView", scope: !2, file: !91, line: 154, type: !92, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !88, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c", directory: "/tmp/bt3-wish-pomulos")
!4 = !{!5, !34, !11, !35, !15, !53, !62, !63, !65, !66, !74}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "DemoCamChannel", file: !7, line: 38, baseType: !8)
!7 = !DIFile(filename: "include/battle/btl_demo_cam.h", directory: "/tmp/bt3-wish-pomulos")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DemoCamChannel", file: !7, line: 33, size: 128, elements: !9)
!9 = !{!10, !14, !32, !33}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !8, file: !7, line: 34, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-wish-pomulos")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !8, file: !7, line: 35, baseType: !15, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "DemoCamKey", file: !7, line: 30, baseType: !17)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DemoCamKey", file: !7, line: 25, size: 256, elements: !18)
!18 = !{!19, !22, !25, !26}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !17, file: !7, line: 26, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !21)
!21 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !17, file: !7, line: 27, baseType: !23, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !24)
!24 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !17, file: !7, line: 28, baseType: !23, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !17, file: !7, line: 29, baseType: !27, size: 160, offset: 96)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 160, elements: !30)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !29)
!29 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 20)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !8, file: !7, line: 36, baseType: !11, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !8, file: !7, line: 37, baseType: !11, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "DemoCamPose", file: !7, line: 49, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "DemoCamPose", file: !7, line: 41, size: 256, elements: !38)
!38 = !{!39, !43}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !37, file: !7, line: 42, baseType: !40, size: 256)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 256, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 8)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !37, file: !7, line: 48, baseType: !44, size: 256)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !37, file: !7, line: 43, size: 256, elements: !45)
!45 = !{!46, !50, !51, !52}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !44, file: !7, line: 44, baseType: !47, size: 96)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 96, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 3)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !44, file: !7, line: 45, baseType: !47, size: 96, offset: 96)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !44, file: !7, line: 46, baseType: !11, size: 32, offset: 192)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !44, file: !7, line: 47, baseType: !23, size: 32, offset: 224)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !55, line: 27, baseType: !56)
!55 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-wish-pomulos")
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !55, line: 25, size: 512, elements: !57)
!57 = !{!58}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !56, file: !55, line: 26, baseType: !59, size: 512)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 512, elements: !60)
!60 = !{!61, !61}
!61 = !DISubrange(count: 4)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !55, line: 13, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !55, line: 8, size: 128, elements: !69)
!69 = !{!70, !71, !72, !73}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !68, file: !55, line: 9, baseType: !24, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !68, file: !55, line: 10, baseType: !24, size: 32, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !68, file: !55, line: 11, baseType: !24, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !68, file: !55, line: 12, baseType: !24, size: 32, offset: 96)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "DemoCamAnim", file: !7, line: 62, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DemoCamAnim", file: !7, line: 52, size: 288, elements: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !77, file: !7, line: 53, baseType: !11, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "needsFixup", scope: !77, file: !7, line: 54, baseType: !11, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "channels", scope: !77, file: !7, line: 55, baseType: !5, size: 32, offset: 64)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "channelCount", scope: !77, file: !7, line: 56, baseType: !11, size: 32, offset: 96)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !77, file: !7, line: 57, baseType: !11, size: 32, offset: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !77, file: !7, line: 58, baseType: !23, size: 32, offset: 160)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "defaults", scope: !77, file: !7, line: 59, baseType: !35, size: 32, offset: 192)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !77, file: !7, line: 60, baseType: !34, size: 32, offset: 224)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !77, file: !7, line: 61, baseType: !11, size: 32, offset: 256)
!88 = !{!0, !89}
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "sPortHold", scope: !2, file: !91, line: 155, type: !11, isLocal: true, isDefinition: true)
!91 = !DIFile(filename: "port/build/gen/src/src/battle/btl_demo_cam.c", directory: "/tmp/bt3-wish-pomulos")
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !93, line: 92, baseType: !94)
!93 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/tmp/bt3-wish-pomulos")
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !93, line: 65, size: 4864, align: 128, elements: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !94, file: !93, line: 66, baseType: !54, size: 512)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !94, file: !93, line: 67, baseType: !54, size: 512, offset: 512)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !94, file: !93, line: 68, baseType: !54, size: 512, offset: 1024)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !94, file: !93, line: 69, baseType: !54, size: 512, offset: 1536)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !94, file: !93, line: 70, baseType: !54, size: 512, offset: 2048)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !94, file: !93, line: 71, baseType: !54, size: 512, offset: 2560)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !94, file: !93, line: 72, baseType: !54, size: 512, offset: 3072)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !94, file: !93, line: 73, baseType: !54, size: 512, offset: 3584)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !94, file: !93, line: 74, baseType: !11, size: 32, offset: 4096)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !94, file: !93, line: 75, baseType: !11, size: 32, offset: 4128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !94, file: !93, line: 76, baseType: !11, size: 32, offset: 4160)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !94, file: !93, line: 77, baseType: !11, size: 32, offset: 4192)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !94, file: !93, line: 78, baseType: !67, size: 128, offset: 4224)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !94, file: !93, line: 79, baseType: !67, size: 128, offset: 4352)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !94, file: !93, line: 80, baseType: !23, size: 32, offset: 4480)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !94, file: !93, line: 81, baseType: !23, size: 32, offset: 4512)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !94, file: !93, line: 82, baseType: !23, size: 32, offset: 4544)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !94, file: !93, line: 83, baseType: !23, size: 32, offset: 4576)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !94, file: !93, line: 84, baseType: !23, size: 32, offset: 4608)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !94, file: !93, line: 85, baseType: !23, size: 32, offset: 4640)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !94, file: !93, line: 86, baseType: !23, size: 32, offset: 4672)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !94, file: !93, line: 87, baseType: !23, size: 32, offset: 4704)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !94, file: !93, line: 88, baseType: !23, size: 32, offset: 4736)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !94, file: !93, line: 89, baseType: !23, size: 32, offset: 4768)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !94, file: !93, line: 90, baseType: !23, size: 32, offset: 4800)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !94, file: !93, line: 91, baseType: !23, size: 32, offset: 4832)
!122 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!123 = !{i32 7, !"Dwarf Version", i32 4}
!124 = !{i32 2, !"Debug Info Version", i32 3}
!125 = !{i32 1, !"wchar_size", i32 2}
!126 = !{i32 8, !"PIC Level", i32 2}
!127 = !{i32 7, !"uwtable", i32 2}
!128 = !{i32 1, !"MaxTLSAlign", i32 65536}
!129 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!130 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!131 = distinct !DISubprogram(name: "DemoCam_FixupAnim", scope: !91, file: !91, line: 31, type: !132, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !135, keyInstructions: true)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !134}
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!135 = !{!136, !137, !138}
!136 = !DILocalVariable(name: "anim", arg: 1, scope: !131, file: !91, line: 31, type: !134)
!137 = !DILocalVariable(name: "i", scope: !131, file: !91, line: 32, type: !11)
!138 = !DILocalVariable(name: "ch", scope: !131, file: !91, line: 33, type: !5)
!139 = !DILocation(line: 0, scope: !131)
!140 = !DILocation(line: 35, column: 15, scope: !141)
!141 = distinct !DILexicalBlock(scope: !131, file: !91, line: 35, column: 9)
!142 = !DILocation(line: 35, column: 26, scope: !141, atomGroup: 1, atomRank: 2)
!143 = !DILocation(line: 35, column: 26, scope: !141, atomGroup: 1, atomRank: 1)
!144 = !DILocation(line: 36, column: 89, scope: !145)
!145 = distinct !DILexicalBlock(scope: !141, file: !91, line: 35, column: 32)
!146 = !DILocation(line: 36, column: 100, scope: !145)
!147 = !DILocation(line: 36, column: 98, scope: !145, atomGroup: 2, atomRank: 2)
!148 = !DILocation(line: 36, column: 24, scope: !145, atomGroup: 2, atomRank: 1)
!149 = !DILocation(line: 37, column: 86, scope: !145)
!150 = !DILocation(line: 37, column: 95, scope: !145, atomGroup: 3, atomRank: 2)
!151 = !DILocation(line: 37, column: 24, scope: !145, atomGroup: 3, atomRank: 1)
!152 = !DILocation(line: 38, column: 19, scope: !153)
!153 = distinct !DILexicalBlock(scope: !145, file: !91, line: 38, column: 13)
!154 = !DILocation(line: 38, column: 25, scope: !153, atomGroup: 4, atomRank: 2)
!155 = !DILocation(line: 38, column: 25, scope: !153, atomGroup: 4, atomRank: 1)
!156 = !DILocation(line: 39, column: 39, scope: !157, atomGroup: 5, atomRank: 2)
!157 = distinct !DILexicalBlock(scope: !153, file: !91, line: 38, column: 31)
!158 = !DILocation(line: 39, column: 25, scope: !157, atomGroup: 5, atomRank: 1)
!159 = !DILocation(line: 40, column: 9, scope: !157)
!160 = !DILocation(line: 41, column: 19, scope: !161)
!161 = distinct !DILexicalBlock(scope: !145, file: !91, line: 41, column: 13)
!162 = !DILocation(line: 41, column: 27, scope: !161, atomGroup: 6, atomRank: 2)
!163 = !DILocation(line: 41, column: 27, scope: !161, atomGroup: 6, atomRank: 1)
!164 = !DILocation(line: 42, column: 25, scope: !165, atomGroup: 7, atomRank: 1)
!165 = distinct !DILexicalBlock(scope: !161, file: !91, line: 41, column: 32)
!166 = !DILocation(line: 43, column: 9, scope: !165)
!167 = !DILocation(line: 45, column: 31, scope: !168)
!168 = distinct !DILexicalBlock(scope: !145, file: !91, line: 45, column: 9)
!169 = !DILocation(line: 45, column: 23, scope: !168, atomGroup: 65, atomRank: 1)
!170 = !DILocation(line: 45, column: 9, scope: !145, atomGroup: 66, atomRank: 1)
!171 = !DILocation(line: 46, column: 81, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !91, line: 45, column: 50)
!173 = !DILocation(line: 46, column: 86, scope: !172, atomGroup: 12, atomRank: 2)
!174 = !DILocation(line: 46, column: 22, scope: !172, atomGroup: 12, atomRank: 1)
!175 = !DILocation(line: 47, column: 15, scope: !172, atomGroup: 13, atomRank: 2)
!176 = !DILocation(line: 45, column: 46, scope: !168, atomGroup: 14, atomRank: 2)
!177 = !DILocation(line: 45, column: 23, scope: !168, atomGroup: 10, atomRank: 1)
!178 = !DILocation(line: 45, column: 9, scope: !145, atomGroup: 11, atomRank: 1)
!179 = distinct !{!179, !180, !181}
!180 = !DILocation(line: 45, column: 9, scope: !145)
!181 = !DILocation(line: 48, column: 9, scope: !145)
!182 = !DILocation(line: 49, column: 26, scope: !145, atomGroup: 16, atomRank: 1)
!183 = !DILocation(line: 50, column: 5, scope: !145)
!184 = !DILocation(line: 51, column: 1, scope: !131, atomGroup: 17, atomRank: 1)
!185 = distinct !DISubprogram(name: "DemoCam_EvalAnim", scope: !91, file: !91, line: 54, type: !186, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !189, keyInstructions: true)
!186 = !DISubroutineType(types: !187)
!187 = !{null, !188, !23}
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!189 = !{!190, !191, !192, !193, !194, !195, !198, !199, !200}
!190 = !DILocalVariable(name: "out", arg: 1, scope: !185, file: !91, line: 54, type: !188)
!191 = !DILocalVariable(name: "time", arg: 2, scope: !185, file: !91, line: 54, type: !23)
!192 = !DILocalVariable(name: "anim", scope: !185, file: !91, line: 55, type: !75)
!193 = !DILocalVariable(name: "ch", scope: !185, file: !91, line: 56, type: !5)
!194 = !DILocalVariable(name: "i", scope: !185, file: !91, line: 57, type: !11)
!195 = !DILocalVariable(name: "key", scope: !196, file: !91, line: 61, type: !15)
!196 = distinct !DILexicalBlock(scope: !197, file: !91, line: 60, column: 46)
!197 = distinct !DILexicalBlock(scope: !185, file: !91, line: 60, column: 5)
!198 = !DILocalVariable(name: "prev", scope: !196, file: !91, line: 62, type: !15)
!199 = !DILocalVariable(name: "next", scope: !196, file: !91, line: 63, type: !15)
!200 = !DILocalVariable(name: "j", scope: !196, file: !91, line: 64, type: !11)
!201 = !DILocation(line: 0, scope: !185)
!202 = !DILocation(line: 55, column: 41, scope: !185)
!203 = !DILocation(line: 55, column: 51, scope: !185)
!204 = !DILocation(line: 55, column: 51, scope: !185, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 56, column: 48, scope: !185)
!206 = !DILocation(line: 56, column: 48, scope: !185, atomGroup: 2, atomRank: 2)
!207 = !DILocation(line: 59, column: 19, scope: !185)
!208 = !DILocation(line: 59, column: 12, scope: !185, atomGroup: 3, atomRank: 1)
!209 = !DILocation(line: 60, column: 27, scope: !197)
!210 = !DILocation(line: 60, column: 19, scope: !197, atomGroup: 71, atomRank: 1)
!211 = !DILocation(line: 60, column: 5, scope: !185, atomGroup: 72, atomRank: 1)
!212 = !DILocation(line: 0, scope: !196)
!213 = !DILocation(line: 66, column: 23, scope: !214, atomGroup: 69, atomRank: 1)
!214 = distinct !DILexicalBlock(scope: !196, file: !91, line: 66, column: 9)
!215 = !DILocation(line: 66, column: 9, scope: !196, atomGroup: 70, atomRank: 1)
!216 = !DILocation(line: 61, column: 47, scope: !196)
!217 = !DILocation(line: 61, column: 47, scope: !196, atomGroup: 7, atomRank: 2)
!218 = !DILocation(line: 66, column: 9, scope: !196)
!219 = !DILocation(line: 67, column: 22, scope: !220)
!220 = distinct !DILexicalBlock(scope: !221, file: !91, line: 67, column: 17)
!221 = distinct !DILexicalBlock(scope: !214, file: !91, line: 66, column: 44)
!222 = !DILocation(line: 67, column: 27, scope: !220, atomGroup: 13, atomRank: 2)
!223 = !DILocation(line: 67, column: 27, scope: !220, atomGroup: 13, atomRank: 1)
!224 = !DILocation(line: 68, column: 32, scope: !225, atomGroup: 14, atomRank: 2)
!225 = distinct !DILexicalBlock(scope: !220, file: !91, line: 67, column: 36)
!226 = !DILocation(line: 68, column: 30, scope: !225, atomGroup: 14, atomRank: 1)
!227 = !DILocation(line: 70, column: 17, scope: !225, atomGroup: 16, atomRank: 1)
!228 = !DILocation(line: 72, column: 27, scope: !229, atomGroup: 17, atomRank: 2)
!229 = distinct !DILexicalBlock(scope: !221, file: !91, line: 72, column: 17)
!230 = !DILocation(line: 72, column: 27, scope: !229, atomGroup: 17, atomRank: 1)
!231 = !DILocation(line: 75, column: 22, scope: !232, atomGroup: 19, atomRank: 2)
!232 = distinct !DILexicalBlock(scope: !221, file: !91, line: 75, column: 17)
!233 = !DILocation(line: 75, column: 22, scope: !232, atomGroup: 19, atomRank: 1)
!234 = !DILocation(line: 79, column: 16, scope: !221, atomGroup: 22, atomRank: 2)
!235 = !DILocation(line: 66, column: 40, scope: !214, atomGroup: 23, atomRank: 2)
!236 = !DILocation(line: 66, column: 23, scope: !214, atomGroup: 11, atomRank: 1)
!237 = !DILocation(line: 66, column: 9, scope: !196, atomGroup: 12, atomRank: 1)
!238 = distinct !{!238, !218, !239}
!239 = !DILocation(line: 80, column: 9, scope: !196)
!240 = !DILocation(line: 88, column: 25, scope: !241, atomGroup: 68, atomRank: 1)
!241 = distinct !DILexicalBlock(scope: !242, file: !91, line: 88, column: 20)
!242 = distinct !DILexicalBlock(scope: !196, file: !91, line: 81, column: 13)
!243 = !DILocation(line: 81, column: 18, scope: !242, atomGroup: 25, atomRank: 2)
!244 = !DILocation(line: 81, column: 23, scope: !242, atomGroup: 25, atomRank: 1)
!245 = !DILocation(line: 82, column: 23, scope: !246)
!246 = distinct !DILexicalBlock(scope: !247, file: !91, line: 82, column: 17)
!247 = distinct !DILexicalBlock(scope: !242, file: !91, line: 81, column: 37)
!248 = !DILocation(line: 82, column: 29, scope: !246)
!249 = !DILocation(line: 82, column: 29, scope: !246, atomGroup: 27, atomRank: 2)
!250 = !DILocation(line: 82, column: 29, scope: !246, atomGroup: 27, atomRank: 1)
!251 = !DILocation(line: 83, column: 43, scope: !252)
!252 = distinct !DILexicalBlock(scope: !246, file: !91, line: 82, column: 37)
!253 = !DILocation(line: 83, column: 43, scope: !252, atomGroup: 28, atomRank: 2)
!254 = !DILocation(line: 84, column: 13, scope: !252)
!255 = !DILocation(line: 86, column: 28, scope: !256)
!256 = distinct !DILexicalBlock(scope: !246, file: !91, line: 84, column: 20)
!257 = !DILocation(line: 86, column: 42, scope: !256)
!258 = !DILocation(line: 86, column: 34, scope: !256)
!259 = !DILocation(line: 86, column: 66, scope: !256)
!260 = !DILocation(line: 86, column: 58, scope: !256)
!261 = !DILocation(line: 86, column: 86, scope: !256)
!262 = !DILocation(line: 86, column: 72, scope: !256)
!263 = !DILocation(line: 86, column: 49, scope: !256)
!264 = !DILocation(line: 86, column: 101, scope: !256, atomGroup: 29, atomRank: 2)
!265 = !DILocation(line: 88, column: 25, scope: !241, atomGroup: 30, atomRank: 1)
!266 = !DILocation(line: 89, column: 39, scope: !267)
!267 = distinct !DILexicalBlock(scope: !241, file: !91, line: 88, column: 31)
!268 = !DILocation(line: 89, column: 39, scope: !267, atomGroup: 31, atomRank: 2)
!269 = !DILocation(line: 90, column: 9, scope: !267)
!270 = !DILocation(line: 90, column: 25, scope: !271, atomGroup: 32, atomRank: 1)
!271 = distinct !DILexicalBlock(scope: !241, file: !91, line: 90, column: 20)
!272 = !DILocation(line: 91, column: 39, scope: !273)
!273 = distinct !DILexicalBlock(scope: !271, file: !91, line: 90, column: 31)
!274 = !DILocation(line: 91, column: 39, scope: !273, atomGroup: 33, atomRank: 2)
!275 = !DILocation(line: 92, column: 9, scope: !273)
!276 = !DILocation(line: 0, scope: !242)
!277 = !DILocation(line: 93, column: 11, scope: !196, atomGroup: 34, atomRank: 2)
!278 = !DILocation(line: 60, column: 42, scope: !197, atomGroup: 35, atomRank: 2)
!279 = !DILocation(line: 60, column: 19, scope: !197, atomGroup: 5, atomRank: 1)
!280 = !DILocation(line: 60, column: 5, scope: !185, atomGroup: 6, atomRank: 1)
!281 = distinct !{!281, !282, !283}
!282 = !DILocation(line: 60, column: 5, scope: !185)
!283 = !DILocation(line: 94, column: 5, scope: !185)
!284 = !DILocation(line: 95, column: 1, scope: !185, atomGroup: 37, atomRank: 1)
!285 = distinct !DISubprogram(name: "DemoCam_Get", scope: !91, file: !91, line: 98, type: !286, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!286 = !DISubroutineType(types: !287)
!287 = !{!288}
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 64)
!289 = !DIDerivedType(tag: DW_TAG_typedef, name: "DemoCam", file: !7, line: 90, baseType: !290)
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DemoCam", file: !7, line: 71, size: 6656, elements: !291)
!291 = !{!292, !293, !294, !295, !296, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !317, !318, !319}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !290, file: !7, line: 72, baseType: !92, size: 4864, align: 128)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !290, file: !7, line: 73, baseType: !54, size: 512, offset: 4864)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !290, file: !7, line: 74, baseType: !36, size: 256, offset: 5376)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !290, file: !7, line: 75, baseType: !75, size: 32, offset: 5632)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C4", scope: !290, file: !7, line: 76, baseType: !297, size: 96, offset: 5664)
!297 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 96, elements: !298)
!298 = !{!299}
!299 = !DISubrange(count: 12)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "fixedPos", scope: !290, file: !7, line: 77, baseType: !67, size: 128, offset: 5760)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "fixedRot", scope: !290, file: !7, line: 78, baseType: !67, size: 128, offset: 5888)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !290, file: !7, line: 79, baseType: !23, size: 32, offset: 6016)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "prevTime", scope: !290, file: !7, line: 80, baseType: !23, size: 32, offset: 6048)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "unk2F8", scope: !290, file: !7, line: 81, baseType: !11, size: 32, offset: 6080)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "unk2FC", scope: !290, file: !7, line: 82, baseType: !11, size: 32, offset: 6112)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !290, file: !7, line: 83, baseType: !64, size: 32, offset: 6144)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !290, file: !7, line: 84, baseType: !64, size: 32, offset: 6176)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !290, file: !7, line: 85, baseType: !11, size: 32, offset: 6208)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !290, file: !7, line: 86, baseType: !310, size: 256, offset: 6240)
!310 = !DIDerivedType(tag: DW_TAG_typedef, name: "CamShake", file: !93, line: 122, baseType: !311)
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CamShake", file: !93, line: 119, size: 256, elements: !312)
!312 = !{!313, !316}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !311, file: !93, line: 120, baseType: !314, size: 128)
!314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 128, elements: !315)
!315 = !{!61}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !311, file: !93, line: 121, baseType: !314, size: 128, offset: 128)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "fixed", scope: !290, file: !7, line: 87, baseType: !11, size: 32, offset: 6496)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "scaleHeight", scope: !290, file: !7, line: 88, baseType: !11, size: 32, offset: 6528)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk334", scope: !290, file: !7, line: 89, baseType: !297, size: 96, offset: 6560)
!320 = !DILocation(line: 99, column: 12, scope: !285, atomGroup: 1, atomRank: 3)
!321 = !DILocation(line: 99, column: 12, scope: !285, atomGroup: 1, atomRank: 2)
!322 = !DILocation(line: 99, column: 5, scope: !285, atomGroup: 1, atomRank: 1)
!323 = distinct !DISubprogram(name: "DemoCam_Reset", scope: !91, file: !91, line: 103, type: !324, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!324 = !DISubroutineType(types: !325)
!325 = !{null}
!326 = !DILocation(line: 104, column: 13, scope: !323)
!327 = !DILocation(line: 104, column: 23, scope: !323)
!328 = !DILocation(line: 104, column: 12, scope: !323)
!329 = !DILocation(line: 104, column: 5, scope: !323)
!330 = !DILocation(line: 105, column: 22, scope: !323)
!331 = !DILocation(line: 105, column: 21, scope: !323)
!332 = !DILocation(line: 105, column: 5, scope: !323)
!333 = !DILocation(line: 106, column: 24, scope: !323)
!334 = !DILocation(line: 106, column: 34, scope: !323)
!335 = !DILocation(line: 106, column: 23, scope: !323)
!336 = !DILocation(line: 106, column: 5, scope: !323)
!337 = !DILocation(line: 107, column: 21, scope: !323)
!338 = !DILocation(line: 107, column: 31, scope: !323)
!339 = !DILocation(line: 107, column: 20, scope: !323)
!340 = !DILocation(line: 107, column: 5, scope: !323)
!341 = !DILocation(line: 108, column: 21, scope: !323)
!342 = !DILocation(line: 108, column: 31, scope: !323)
!343 = !DILocation(line: 108, column: 20, scope: !323)
!344 = !DILocation(line: 108, column: 5, scope: !323)
!345 = !DILocation(line: 109, column: 1, scope: !323, atomGroup: 1, atomRank: 1)
!346 = !DISubprogram(name: "memset", scope: !91, file: !91, line: 8, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DISubroutineType(types: !348)
!348 = !{!349, !349, !11, !20}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!350 = !DISubprogram(name: "View_InitLayout", scope: !93, file: !93, line: 134, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubroutineType(types: !352)
!352 = !{null, !353, !11}
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!354 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !91, file: !91, line: 13, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = !DISubroutineType(types: !356)
!356 = !{null, !357}
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 64)
!358 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !91, file: !91, line: 12, type: !359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!359 = !DISubroutineType(types: !360)
!360 = !{null, !361}
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!362 = distinct !DISubprogram(name: "DemoCam_Init", scope: !91, file: !91, line: 112, type: !324, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!363 = !DILocation(line: 113, column: 16, scope: !362, atomGroup: 1, atomRank: 3)
!364 = !DILocation(line: 113, column: 16, scope: !362, atomGroup: 1, atomRank: 2)
!365 = !DILocation(line: 113, column: 14, scope: !362, atomGroup: 1, atomRank: 1)
!366 = !DILocation(line: 114, column: 5, scope: !362)
!367 = !DILocation(line: 115, column: 22, scope: !362)
!368 = !DILocation(line: 115, column: 21, scope: !362)
!369 = !DILocation(line: 115, column: 5, scope: !362)
!370 = !DILocation(line: 104, column: 13, scope: !323, inlinedAt: !371)
!371 = distinct !DILocation(line: 116, column: 5, scope: !362)
!372 = !DILocation(line: 104, column: 23, scope: !323, inlinedAt: !371)
!373 = !DILocation(line: 104, column: 12, scope: !323, inlinedAt: !371)
!374 = !DILocation(line: 104, column: 5, scope: !323, inlinedAt: !371)
!375 = !DILocation(line: 105, column: 22, scope: !323, inlinedAt: !371)
!376 = !DILocation(line: 105, column: 21, scope: !323, inlinedAt: !371)
!377 = !DILocation(line: 105, column: 5, scope: !323, inlinedAt: !371)
!378 = !DILocation(line: 106, column: 24, scope: !323, inlinedAt: !371)
!379 = !DILocation(line: 106, column: 34, scope: !323, inlinedAt: !371)
!380 = !DILocation(line: 106, column: 23, scope: !323, inlinedAt: !371)
!381 = !DILocation(line: 106, column: 5, scope: !323, inlinedAt: !371)
!382 = !DILocation(line: 107, column: 21, scope: !323, inlinedAt: !371)
!383 = !DILocation(line: 107, column: 31, scope: !323, inlinedAt: !371)
!384 = !DILocation(line: 107, column: 20, scope: !323, inlinedAt: !371)
!385 = !DILocation(line: 107, column: 5, scope: !323, inlinedAt: !371)
!386 = !DILocation(line: 108, column: 21, scope: !323, inlinedAt: !371)
!387 = !DILocation(line: 108, column: 31, scope: !323, inlinedAt: !371)
!388 = !DILocation(line: 108, column: 20, scope: !323, inlinedAt: !371)
!389 = !DILocation(line: 108, column: 5, scope: !323, inlinedAt: !371)
!390 = !DILocation(line: 117, column: 1, scope: !362, atomGroup: 2, atomRank: 1)
!391 = !DISubprogram(name: "Heap_Alloc", scope: !392, file: !392, line: 23, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-wish-pomulos")
!393 = !DISubroutineType(types: !394)
!394 = !{!349, !11, !20, !11, !11}
!395 = distinct !DISubprogram(name: "DemoCam_Term", scope: !91, file: !91, line: 120, type: !324, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!396 = !DILocation(line: 121, column: 15, scope: !395)
!397 = !DILocation(line: 121, column: 5, scope: !395)
!398 = !DILocation(line: 122, column: 14, scope: !395, atomGroup: 1, atomRank: 1)
!399 = !DILocation(line: 123, column: 1, scope: !395, atomGroup: 2, atomRank: 1)
!400 = !DISubprogram(name: "Heap_Free", scope: !392, file: !392, line: 24, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!401 = !DISubroutineType(types: !402)
!402 = !{null, !349}
!403 = distinct !DISubprogram(name: "DemoCam_SetAnim", scope: !91, file: !91, line: 126, type: !132, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !404, keyInstructions: true)
!404 = !{!405}
!405 = !DILocalVariable(name: "anim", arg: 1, scope: !403, file: !91, line: 126, type: !134)
!406 = !DILocation(line: 0, scope: !403)
!407 = !DILocation(line: 129, column: 53, scope: !408)
!408 = distinct !DILexicalBlock(scope: !409, file: !91, line: 129, column: 53)
!409 = distinct !DILexicalBlock(scope: !403, file: !91, line: 129, column: 5)
!410 = !DILocation(line: 129, column: 63, scope: !408)
!411 = !DILocation(line: 129, column: 53, scope: !408, atomGroup: 1, atomRank: 2)
!412 = !DILocation(line: 129, column: 68, scope: !408, atomGroup: 1, atomRank: 1)
!413 = !DILocation(line: 129, column: 70, scope: !408)
!414 = !DILocation(line: 129, column: 70, scope: !408, atomGroup: 2, atomRank: 2)
!415 = !DILocation(line: 129, column: 68, scope: !408, atomGroup: 2, atomRank: 1)
!416 = !DILocation(line: 131, column: 5, scope: !403)
!417 = !DILocation(line: 131, column: 22, scope: !403, atomGroup: 4, atomRank: 2)
!418 = !DILocation(line: 131, column: 15, scope: !403)
!419 = !DILocation(line: 131, column: 20, scope: !403, atomGroup: 4, atomRank: 1)
!420 = !DILocation(line: 132, column: 23, scope: !403)
!421 = !DILocation(line: 132, column: 33, scope: !403)
!422 = !DILocation(line: 0, scope: !131, inlinedAt: !423)
!423 = distinct !DILocation(line: 132, column: 5, scope: !403)
!424 = !DILocation(line: 35, column: 15, scope: !141, inlinedAt: !423)
!425 = !DILocation(line: 35, column: 26, scope: !141, inlinedAt: !423, atomGroup: 1, atomRank: 2)
!426 = !DILocation(line: 35, column: 26, scope: !141, inlinedAt: !423, atomGroup: 1, atomRank: 1)
!427 = !DILocation(line: 36, column: 89, scope: !145, inlinedAt: !423)
!428 = !DILocation(line: 36, column: 100, scope: !145, inlinedAt: !423)
!429 = !DILocation(line: 36, column: 98, scope: !145, inlinedAt: !423, atomGroup: 2, atomRank: 2)
!430 = !DILocation(line: 36, column: 24, scope: !145, inlinedAt: !423, atomGroup: 2, atomRank: 1)
!431 = !DILocation(line: 37, column: 86, scope: !145, inlinedAt: !423)
!432 = !DILocation(line: 37, column: 95, scope: !145, inlinedAt: !423, atomGroup: 3, atomRank: 2)
!433 = !DILocation(line: 37, column: 24, scope: !145, inlinedAt: !423, atomGroup: 3, atomRank: 1)
!434 = !DILocation(line: 38, column: 19, scope: !153, inlinedAt: !423)
!435 = !DILocation(line: 38, column: 25, scope: !153, inlinedAt: !423, atomGroup: 4, atomRank: 2)
!436 = !DILocation(line: 38, column: 25, scope: !153, inlinedAt: !423, atomGroup: 4, atomRank: 1)
!437 = !DILocation(line: 39, column: 39, scope: !157, inlinedAt: !423, atomGroup: 5, atomRank: 2)
!438 = !DILocation(line: 39, column: 25, scope: !157, inlinedAt: !423, atomGroup: 5, atomRank: 1)
!439 = !DILocation(line: 40, column: 9, scope: !157, inlinedAt: !423)
!440 = !DILocation(line: 41, column: 19, scope: !161, inlinedAt: !423)
!441 = !DILocation(line: 41, column: 27, scope: !161, inlinedAt: !423, atomGroup: 6, atomRank: 2)
!442 = !DILocation(line: 41, column: 27, scope: !161, inlinedAt: !423, atomGroup: 6, atomRank: 1)
!443 = !DILocation(line: 42, column: 25, scope: !165, inlinedAt: !423, atomGroup: 7, atomRank: 1)
!444 = !DILocation(line: 43, column: 9, scope: !165, inlinedAt: !423)
!445 = !DILocation(line: 45, column: 31, scope: !168, inlinedAt: !423)
!446 = !DILocation(line: 45, column: 23, scope: !168, inlinedAt: !423, atomGroup: 65, atomRank: 1)
!447 = !DILocation(line: 45, column: 9, scope: !145, inlinedAt: !423, atomGroup: 66, atomRank: 1)
!448 = !DILocation(line: 46, column: 81, scope: !172, inlinedAt: !423)
!449 = !DILocation(line: 46, column: 86, scope: !172, inlinedAt: !423, atomGroup: 12, atomRank: 2)
!450 = !DILocation(line: 46, column: 22, scope: !172, inlinedAt: !423, atomGroup: 12, atomRank: 1)
!451 = !DILocation(line: 47, column: 15, scope: !172, inlinedAt: !423, atomGroup: 13, atomRank: 2)
!452 = !DILocation(line: 45, column: 46, scope: !168, inlinedAt: !423, atomGroup: 14, atomRank: 2)
!453 = !DILocation(line: 45, column: 23, scope: !168, inlinedAt: !423, atomGroup: 10, atomRank: 1)
!454 = !DILocation(line: 45, column: 9, scope: !145, inlinedAt: !423, atomGroup: 11, atomRank: 1)
!455 = distinct !{!455, !456, !457}
!456 = !DILocation(line: 45, column: 9, scope: !145, inlinedAt: !423)
!457 = !DILocation(line: 48, column: 9, scope: !145, inlinedAt: !423)
!458 = !DILocation(line: 133, column: 5, scope: !403)
!459 = !DILocation(line: 49, column: 26, scope: !145, inlinedAt: !423, atomGroup: 16, atomRank: 1)
!460 = !DILocation(line: 50, column: 5, scope: !145, inlinedAt: !423)
!461 = !DILocation(line: 133, column: 15, scope: !403)
!462 = !DILocation(line: 133, column: 22, scope: !403, atomGroup: 5, atomRank: 1)
!463 = !DILocation(line: 134, column: 5, scope: !403)
!464 = !DILocation(line: 134, column: 15, scope: !403)
!465 = !DILocation(line: 134, column: 22, scope: !403, atomGroup: 6, atomRank: 1)
!466 = !DILocation(line: 135, column: 5, scope: !403)
!467 = !DILocation(line: 135, column: 15, scope: !403)
!468 = !DILocation(line: 135, column: 19, scope: !403, atomGroup: 7, atomRank: 1)
!469 = !DILocation(line: 136, column: 5, scope: !403)
!470 = !DILocation(line: 136, column: 15, scope: !403)
!471 = !DILocation(line: 136, column: 19, scope: !403, atomGroup: 8, atomRank: 1)
!472 = !DILocation(line: 137, column: 24, scope: !403)
!473 = !DILocation(line: 137, column: 34, scope: !403)
!474 = !DILocation(line: 137, column: 23, scope: !403)
!475 = !DILocation(line: 137, column: 5, scope: !403)
!476 = !DILocation(line: 138, column: 1, scope: !403)
!477 = !DILocation(line: 138, column: 1, scope: !403, atomGroup: 9, atomRank: 1)
!478 = !DISubprogram(name: "Port_StoryFixedCameraOwned", scope: !91, file: !91, line: 129, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{!13}
!481 = distinct !DISubprogram(name: "Port_DemoCamHold", scope: !91, file: !91, line: 156, type: !482, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !484, keyInstructions: true)
!482 = !DISubroutineType(types: !483)
!483 = !{null, !11}
!484 = !{!485}
!485 = !DILocalVariable(name: "on", arg: 1, scope: !481, file: !91, line: 156, type: !11)
!486 = !DILocation(line: 0, scope: !481)
!487 = !DILocation(line: 157, column: 9, scope: !488, atomGroup: 1, atomRank: 2)
!488 = distinct !DILexicalBlock(scope: !481, file: !91, line: 157, column: 9)
!489 = !DILocation(line: 157, column: 9, scope: !488, atomGroup: 1, atomRank: 1)
!490 = !DILocation(line: 158, column: 25, scope: !491)
!491 = distinct !DILexicalBlock(scope: !488, file: !91, line: 157, column: 13)
!492 = !DILocation(line: 158, column: 35, scope: !491, atomGroup: 2, atomRank: 1)
!493 = !DILocation(line: 159, column: 19, scope: !491, atomGroup: 3, atomRank: 1)
!494 = !DILocation(line: 160, column: 19, scope: !491)
!495 = !DILocation(line: 160, column: 24, scope: !491, atomGroup: 4, atomRank: 1)
!496 = !DILocation(line: 161, column: 9, scope: !491)
!497 = !DILocation(line: 161, column: 19, scope: !491)
!498 = !DILocation(line: 161, column: 25, scope: !491, atomGroup: 5, atomRank: 1)
!499 = !DILocation(line: 163, column: 5, scope: !491)
!500 = !DILocation(line: 163, column: 16, scope: !501)
!501 = distinct !DILexicalBlock(scope: !488, file: !91, line: 163, column: 16)
!502 = !DILocation(line: 163, column: 16, scope: !501, atomGroup: 7, atomRank: 1)
!503 = !DILocation(line: 164, column: 19, scope: !504, atomGroup: 8, atomRank: 1)
!504 = distinct !DILexicalBlock(scope: !501, file: !91, line: 163, column: 27)
!505 = !DILocation(line: 166, column: 5, scope: !504)
!506 = !DILocation(line: 0, scope: !488)
!507 = !DILocation(line: 167, column: 1, scope: !481, atomGroup: 10, atomRank: 1)
!508 = distinct !DISubprogram(name: "DemoCam_Update", scope: !91, file: !91, line: 181, type: !509, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !511, keyInstructions: true)
!509 = !DISubroutineType(types: !510)
!510 = !{!11}
!511 = !{!512, !515, !516, !517, !518, !520, !521, !522, !523, !524, !525, !526, !527, !528, !529, !530, !531, !532, !535}
!512 = !DILocalVariable(name: "posOfs", scope: !513, file: !91, line: 190, type: !67)
!513 = distinct !DILexicalBlock(scope: !514, file: !91, line: 189, column: 31)
!514 = distinct !DILexicalBlock(scope: !508, file: !91, line: 189, column: 9)
!515 = !DILocalVariable(name: "rotOfs", scope: !513, file: !91, line: 191, type: !67)
!516 = !DILocalVariable(name: "pos", scope: !513, file: !91, line: 192, type: !67)
!517 = !DILocalVariable(name: "rot", scope: !513, file: !91, line: 193, type: !67)
!518 = !DILocalVariable(name: "inv", scope: !519, file: !91, line: 221, type: !54)
!519 = distinct !DILexicalBlock(scope: !514, file: !91, line: 220, column: 12)
!520 = !DILocalVariable(name: "m", scope: !519, file: !91, line: 222, type: !54)
!521 = !DILocalVariable(name: "rot", scope: !519, file: !91, line: 223, type: !67)
!522 = !DILocalVariable(name: "shakePos", scope: !519, file: !91, line: 224, type: !67)
!523 = !DILocalVariable(name: "shakeRot", scope: !519, file: !91, line: 225, type: !67)
!524 = !DILocalVariable(name: "from", scope: !519, file: !91, line: 226, type: !67)
!525 = !DILocalVariable(name: "to", scope: !519, file: !91, line: 227, type: !67)
!526 = !DILocalVariable(name: "hit", scope: !519, file: !91, line: 228, type: !67)
!527 = !DILocalVariable(name: "frac", scope: !519, file: !91, line: 229, type: !23)
!528 = !DILocalVariable(name: "pose", scope: !519, file: !91, line: 230, type: !35)
!529 = !DILocalVariable(name: "owner", scope: !519, file: !91, line: 231, type: !64)
!530 = !DILocalVariable(name: "t", scope: !519, file: !91, line: 232, type: !23)
!531 = !DILocalVariable(name: "i", scope: !519, file: !91, line: 233, type: !11)
!532 = !DILocalVariable(name: "a", scope: !533, file: !91, line: 267, type: !62)
!533 = distinct !DILexicalBlock(scope: !534, file: !91, line: 266, column: 33)
!534 = distinct !DILexicalBlock(scope: !519, file: !91, line: 266, column: 9)
!535 = !DILocalVariable(name: "scale", scope: !536, file: !91, line: 299, type: !23)
!536 = distinct !DILexicalBlock(scope: !537, file: !91, line: 298, column: 41)
!537 = distinct !DILexicalBlock(scope: !519, file: !91, line: 297, column: 13)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 0, scope: !513)
!540 = distinct !DIAssignID()
!541 = distinct !DIAssignID()
!542 = distinct !DIAssignID()
!543 = distinct !DIAssignID()
!544 = !DILocation(line: 0, scope: !519)
!545 = distinct !DIAssignID()
!546 = distinct !DIAssignID()
!547 = distinct !DIAssignID()
!548 = distinct !DIAssignID()
!549 = distinct !DIAssignID()
!550 = distinct !DIAssignID()
!551 = distinct !DIAssignID()
!552 = distinct !DIAssignID()
!553 = !DILocation(line: 183, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !508, file: !91, line: 183, column: 9)
!555 = !DILocation(line: 0, scope: !508)
!556 = !DILocation(line: 183, column: 9, scope: !554, atomGroup: 1, atomRank: 1)
!557 = !DILocation(line: 184, column: 26, scope: !558, atomGroup: 2, atomRank: 1)
!558 = distinct !DILexicalBlock(scope: !554, file: !91, line: 183, column: 20)
!559 = !DILocation(line: 185, column: 21, scope: !558)
!560 = !DILocation(line: 185, column: 20, scope: !558)
!561 = !DILocation(line: 185, column: 9, scope: !558)
!562 = !DILocation(line: 186, column: 9, scope: !558, atomGroup: 3, atomRank: 1)
!563 = !DILocation(line: 189, column: 19, scope: !514)
!564 = !DILocation(line: 189, column: 25, scope: !514, atomGroup: 4, atomRank: 2)
!565 = !DILocation(line: 189, column: 25, scope: !514, atomGroup: 4, atomRank: 1)
!566 = !DILocation(line: 190, column: 9, scope: !513)
!567 = !DILocation(line: 191, column: 9, scope: !513)
!568 = !DILocation(line: 192, column: 9, scope: !513)
!569 = !DILocation(line: 193, column: 9, scope: !513)
!570 = !DILocation(line: 195, column: 9, scope: !513)
!571 = !DILocation(line: 196, column: 16, scope: !513)
!572 = !DILocation(line: 196, column: 18, scope: !513, atomGroup: 5, atomRank: 1)
!573 = distinct !DIAssignID()
!574 = !DILocation(line: 197, column: 9, scope: !513)
!575 = !DILocation(line: 198, column: 16, scope: !513)
!576 = !DILocation(line: 198, column: 18, scope: !513, atomGroup: 6, atomRank: 1)
!577 = distinct !DIAssignID()
!578 = !DILocation(line: 199, column: 9, scope: !513)
!579 = !DILocation(line: 200, column: 13, scope: !513)
!580 = !DILocation(line: 200, column: 15, scope: !513, atomGroup: 7, atomRank: 1)
!581 = distinct !DIAssignID()
!582 = !DILocation(line: 201, column: 9, scope: !513)
!583 = !DILocation(line: 202, column: 13, scope: !513)
!584 = !DILocation(line: 202, column: 15, scope: !513, atomGroup: 8, atomRank: 1)
!585 = distinct !DIAssignID()
!586 = !DILocation(line: 203, column: 26, scope: !513)
!587 = !DILocation(line: 203, column: 36, scope: !513)
!588 = !DILocation(line: 203, column: 25, scope: !513)
!589 = !DILocation(line: 203, column: 9, scope: !513)
!590 = !DILocation(line: 204, column: 26, scope: !513)
!591 = !DILocation(line: 204, column: 36, scope: !513)
!592 = !DILocation(line: 204, column: 25, scope: !513)
!593 = !DILocation(line: 204, column: 9, scope: !513)
!594 = !DILocation(line: 205, column: 24, scope: !513)
!595 = !DILocation(line: 205, column: 34, scope: !513)
!596 = !DILocation(line: 205, column: 23, scope: !513)
!597 = !DILocation(line: 205, column: 9, scope: !513)
!598 = !DILocation(line: 206, column: 25, scope: !513)
!599 = !DILocation(line: 206, column: 15, scope: !513)
!600 = !DILocation(line: 206, column: 15, scope: !513, atomGroup: 9, atomRank: 2)
!601 = !DILocation(line: 206, column: 15, scope: !513, atomGroup: 9, atomRank: 1)
!602 = distinct !DIAssignID()
!603 = !DILocation(line: 207, column: 25, scope: !513)
!604 = !DILocation(line: 207, column: 13, scope: !513)
!605 = !DILocation(line: 207, column: 15, scope: !513)
!606 = !DILocation(line: 207, column: 15, scope: !513, atomGroup: 10, atomRank: 2)
!607 = !DILocation(line: 207, column: 15, scope: !513, atomGroup: 10, atomRank: 1)
!608 = distinct !DIAssignID()
!609 = !DILocation(line: 208, column: 25, scope: !513)
!610 = !DILocation(line: 208, column: 13, scope: !513)
!611 = !DILocation(line: 208, column: 15, scope: !513)
!612 = !DILocation(line: 208, column: 15, scope: !513, atomGroup: 11, atomRank: 2)
!613 = !DILocation(line: 208, column: 15, scope: !513, atomGroup: 11, atomRank: 1)
!614 = distinct !DIAssignID()
!615 = !DILocation(line: 209, column: 25, scope: !513)
!616 = !DILocation(line: 209, column: 15, scope: !513)
!617 = !DILocation(line: 209, column: 15, scope: !513, atomGroup: 12, atomRank: 2)
!618 = !DILocation(line: 209, column: 15, scope: !513, atomGroup: 12, atomRank: 1)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 210, column: 25, scope: !513)
!621 = !DILocation(line: 210, column: 13, scope: !513)
!622 = !DILocation(line: 210, column: 15, scope: !513)
!623 = !DILocation(line: 210, column: 15, scope: !513, atomGroup: 13, atomRank: 2)
!624 = !DILocation(line: 210, column: 15, scope: !513, atomGroup: 13, atomRank: 1)
!625 = distinct !DIAssignID()
!626 = !DILocation(line: 211, column: 25, scope: !513)
!627 = !DILocation(line: 211, column: 13, scope: !513)
!628 = !DILocation(line: 211, column: 15, scope: !513)
!629 = !DILocation(line: 211, column: 15, scope: !513, atomGroup: 14, atomRank: 2)
!630 = !DILocation(line: 211, column: 15, scope: !513, atomGroup: 14, atomRank: 1)
!631 = distinct !DIAssignID()
!632 = !DILocation(line: 212, column: 24, scope: !513)
!633 = !DILocation(line: 212, column: 34, scope: !513)
!634 = !DILocation(line: 212, column: 23, scope: !513)
!635 = !DILocation(line: 212, column: 9, scope: !513)
!636 = !DILocalVariable(name: "eye", arg: 1, scope: !637, file: !91, line: 170, type: !361)
!637 = distinct !DISubprogram(name: "DemoCam_KeepRedRibbonEyeAboveFloor", scope: !91, file: !91, line: 170, type: !638, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !640, keyInstructions: true)
!638 = !DISubroutineType(types: !639)
!639 = !{!13, !361}
!640 = !{!636}
!641 = !DILocation(line: 0, scope: !637, inlinedAt: !642)
!642 = distinct !DILocation(line: 214, column: 9, scope: !513)
!643 = !DILocation(line: 172, column: 10, scope: !644, inlinedAt: !642)
!644 = distinct !DILexicalBlock(scope: !637, file: !91, line: 172, column: 9)
!645 = !DILocation(line: 172, column: 10, scope: !644, inlinedAt: !642, atomGroup: 1, atomRank: 2)
!646 = !DILocation(line: 172, column: 29, scope: !644, inlinedAt: !642, atomGroup: 1, atomRank: 1)
!647 = !DILocation(line: 172, column: 57, scope: !644, inlinedAt: !642)
!648 = !DILocation(line: 172, column: 32, scope: !644, inlinedAt: !642)
!649 = !DILocation(line: 172, column: 76, scope: !644, inlinedAt: !642, atomGroup: 2, atomRank: 2)
!650 = !DILocation(line: 173, column: 9, scope: !644, inlinedAt: !642, atomGroup: 2, atomRank: 1)
!651 = !DILocation(line: 177, column: 12, scope: !637, inlinedAt: !642, atomGroup: 5, atomRank: 1)
!652 = distinct !DIAssignID()
!653 = !DILocation(line: 178, column: 5, scope: !637, inlinedAt: !642, atomGroup: 6, atomRank: 1)
!654 = !DILocation(line: 216, column: 28, scope: !513)
!655 = !DILocation(line: 216, column: 27, scope: !513)
!656 = !DILocation(line: 216, column: 71, scope: !513)
!657 = !DILocation(line: 216, column: 55, scope: !513)
!658 = !DILocation(line: 216, column: 9, scope: !513)
!659 = !DILocation(line: 217, column: 30, scope: !513)
!660 = !DILocation(line: 217, column: 29, scope: !513)
!661 = !DILocation(line: 217, column: 9, scope: !513)
!662 = !DILocation(line: 218, column: 21, scope: !513)
!663 = !DILocation(line: 218, column: 20, scope: !513)
!664 = !DILocation(line: 218, column: 9, scope: !513)
!665 = !DILocation(line: 220, column: 5, scope: !514)
!666 = !DILocation(line: 221, column: 9, scope: !519)
!667 = !DILocation(line: 222, column: 9, scope: !519)
!668 = !DILocation(line: 223, column: 9, scope: !519)
!669 = !DILocation(line: 224, column: 9, scope: !519)
!670 = !DILocation(line: 225, column: 9, scope: !519)
!671 = !DILocation(line: 226, column: 9, scope: !519)
!672 = !DILocation(line: 227, column: 9, scope: !519)
!673 = !DILocation(line: 228, column: 9, scope: !519)
!674 = !DILocation(line: 229, column: 9, scope: !519)
!675 = !DILocation(line: 235, column: 23, scope: !676)
!676 = distinct !DILexicalBlock(scope: !519, file: !91, line: 235, column: 13)
!677 = !DILocation(line: 235, column: 28, scope: !676, atomGroup: 16, atomRank: 2)
!678 = !DILocation(line: 235, column: 28, scope: !676, atomGroup: 16, atomRank: 1)
!679 = !DILocation(line: 238, column: 23, scope: !680)
!680 = distinct !DILexicalBlock(scope: !519, file: !91, line: 238, column: 13)
!681 = !DILocation(line: 238, column: 29, scope: !680)
!682 = !DILocation(line: 238, column: 29, scope: !680, atomGroup: 18, atomRank: 2)
!683 = !DILocation(line: 238, column: 29, scope: !680, atomGroup: 18, atomRank: 1)
!684 = !DILocation(line: 239, column: 19, scope: !685)
!685 = distinct !DILexicalBlock(scope: !686, file: !91, line: 239, column: 17)
!686 = distinct !DILexicalBlock(scope: !680, file: !91, line: 238, column: 34)
!687 = !DILocation(line: 239, column: 37, scope: !685)
!688 = !DILocation(line: 239, column: 43, scope: !685)
!689 = !DILocation(line: 239, column: 43, scope: !685, atomGroup: 19, atomRank: 2)
!690 = !DILocation(line: 239, column: 17, scope: !685, atomGroup: 19, atomRank: 1)
!691 = !DILocalVariable(name: "ret", scope: !692, file: !91, line: 363, type: !23)
!692 = distinct !DISubprogram(name: "DemoCam_GetTime", scope: !91, file: !91, line: 362, type: !693, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !695, keyInstructions: true)
!693 = !DISubroutineType(types: !694)
!694 = !{!23}
!695 = !{!691}
!696 = !DILocation(line: 0, scope: !692, inlinedAt: !697)
!697 = distinct !DILocation(line: 240, column: 21, scope: !698)
!698 = distinct !DILexicalBlock(scope: !685, file: !91, line: 239, column: 53)
!699 = !DILocation(line: 365, column: 9, scope: !700, inlinedAt: !697)
!700 = distinct !DILexicalBlock(scope: !692, file: !91, line: 365, column: 9)
!701 = !DILocation(line: 365, column: 19, scope: !700, inlinedAt: !697)
!702 = !DILocation(line: 365, column: 24, scope: !700, inlinedAt: !697, atomGroup: 2, atomRank: 2)
!703 = !DILocation(line: 365, column: 24, scope: !700, inlinedAt: !697, atomGroup: 2, atomRank: 1)
!704 = !DILocation(line: 366, column: 25, scope: !705, inlinedAt: !697)
!705 = distinct !DILexicalBlock(scope: !700, file: !91, line: 365, column: 30)
!706 = !DILocation(line: 366, column: 25, scope: !705, inlinedAt: !697, atomGroup: 3, atomRank: 2)
!707 = !DILocation(line: 240, column: 39, scope: !698, atomGroup: 20, atomRank: 2)
!708 = !DILocalVariable(name: "anim", scope: !709, file: !91, line: 352, type: !75)
!709 = distinct !DISubprogram(name: "DemoCam_GetLength", scope: !91, file: !91, line: 351, type: !693, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !710, keyInstructions: true)
!710 = !{!708, !711}
!711 = !DILocalVariable(name: "ret", scope: !709, file: !91, line: 353, type: !23)
!712 = !DILocation(line: 0, scope: !709, inlinedAt: !713)
!713 = distinct !DILocation(line: 241, column: 21, scope: !714)
!714 = distinct !DILexicalBlock(scope: !698, file: !91, line: 241, column: 21)
!715 = !DILocation(line: 356, column: 21, scope: !716, inlinedAt: !713)
!716 = distinct !DILexicalBlock(scope: !717, file: !91, line: 355, column: 20)
!717 = distinct !DILexicalBlock(scope: !709, file: !91, line: 355, column: 9)
!718 = !DILocation(line: 356, column: 21, scope: !716, inlinedAt: !713, atomGroup: 4, atomRank: 2)
!719 = !DILocation(line: 241, column: 41, scope: !714, atomGroup: 21, atomRank: 2)
!720 = !DILocation(line: 241, column: 41, scope: !714, atomGroup: 21, atomRank: 1)
!721 = !DILocation(line: 242, column: 35, scope: !722)
!722 = distinct !DILexicalBlock(scope: !723, file: !91, line: 242, column: 25)
!723 = distinct !DILexicalBlock(scope: !714, file: !91, line: 241, column: 46)
!724 = !DILocation(line: 242, column: 41, scope: !722)
!725 = !DILocation(line: 242, column: 41, scope: !722, atomGroup: 22, atomRank: 2)
!726 = !DILocation(line: 242, column: 41, scope: !722, atomGroup: 22, atomRank: 1)
!727 = !DILocation(line: 455, column: 25, scope: !728, inlinedAt: !731, atomGroup: 4, atomRank: 2)
!728 = distinct !DILexicalBlock(scope: !729, file: !91, line: 454, column: 30)
!729 = distinct !DILexicalBlock(scope: !730, file: !91, line: 454, column: 9)
!730 = distinct !DISubprogram(name: "DemoCam_Stop", scope: !91, file: !91, line: 449, type: !324, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!731 = distinct !DILocation(line: 243, column: 25, scope: !732)
!732 = distinct !DILexicalBlock(scope: !722, file: !91, line: 242, column: 46)
!733 = !DILocation(line: 455, column: 25, scope: !728, inlinedAt: !731, atomGroup: 4, atomRank: 1)
!734 = !DILocation(line: 352, column: 41, scope: !709, inlinedAt: !735)
!735 = distinct !DILocation(line: 245, column: 37, scope: !723)
!736 = !DILocation(line: 352, column: 51, scope: !709, inlinedAt: !735, atomGroup: 1, atomRank: 2)
!737 = !DILocation(line: 0, scope: !709, inlinedAt: !735)
!738 = !DILocation(line: 355, column: 14, scope: !717, inlinedAt: !735, atomGroup: 3, atomRank: 2)
!739 = !DILocation(line: 355, column: 14, scope: !717, inlinedAt: !735, atomGroup: 3, atomRank: 1)
!740 = !DILocation(line: 356, column: 21, scope: !716, inlinedAt: !735)
!741 = !DILocation(line: 356, column: 21, scope: !716, inlinedAt: !735, atomGroup: 4, atomRank: 2)
!742 = !DILocalVariable(name: "time", arg: 1, scope: !743, file: !91, line: 372, type: !23)
!743 = distinct !DISubprogram(name: "DemoCam_SetTime", scope: !91, file: !91, line: 372, type: !744, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !746, keyInstructions: true)
!744 = !DISubroutineType(types: !745)
!745 = !{null, !23}
!746 = !{!742}
!747 = !DILocation(line: 0, scope: !743, inlinedAt: !748)
!748 = distinct !DILocation(line: 245, column: 21, scope: !723)
!749 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !748)
!750 = distinct !DILexicalBlock(scope: !751, file: !91, line: 374, column: 13)
!751 = distinct !DILexicalBlock(scope: !752, file: !91, line: 373, column: 30)
!752 = distinct !DILexicalBlock(scope: !743, file: !91, line: 373, column: 9)
!753 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !748, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !748)
!755 = !DILocation(line: 0, scope: !743, inlinedAt: !756)
!756 = distinct !DILocation(line: 247, column: 21, scope: !757)
!757 = distinct !DILexicalBlock(scope: !714, file: !91, line: 246, column: 24)
!758 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !756, atomGroup: 2, atomRank: 1)
!759 = !DILocation(line: 0, scope: !750, inlinedAt: !760)
!760 = !DILocation(line: 0, scope: !714)
!761 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !760)
!762 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !760)
!763 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !760, atomGroup: 108, atomRank: 1)
!764 = !DILocation(line: 251, column: 13, scope: !765)
!765 = distinct !DILexicalBlock(scope: !519, file: !91, line: 251, column: 13)
!766 = !DILocation(line: 251, column: 23, scope: !765)
!767 = !DILocation(line: 251, column: 27, scope: !765, atomGroup: 23, atomRank: 2)
!768 = !DILocation(line: 251, column: 27, scope: !765, atomGroup: 23, atomRank: 1)
!769 = !DILocation(line: 252, column: 70, scope: !770)
!770 = distinct !DILexicalBlock(scope: !765, file: !91, line: 251, column: 33)
!771 = !DILocation(line: 252, column: 55, scope: !770)
!772 = !DILocalVariable(name: "base", arg: 1, scope: !773, file: !91, line: 344, type: !357)
!773 = distinct !DISubprogram(name: "DemoCam_SetBase", scope: !91, file: !91, line: 344, type: !355, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !774, keyInstructions: true)
!774 = !{!772}
!775 = !DILocation(line: 0, scope: !773, inlinedAt: !776)
!776 = distinct !DILocation(line: 252, column: 13, scope: !770)
!777 = !DILocation(line: 345, column: 9, scope: !778, inlinedAt: !776)
!778 = distinct !DILexicalBlock(scope: !773, file: !91, line: 345, column: 9)
!779 = !DILocation(line: 345, column: 19, scope: !778, inlinedAt: !776)
!780 = !DILocation(line: 345, column: 24, scope: !778, inlinedAt: !776, atomGroup: 1, atomRank: 2)
!781 = !DILocation(line: 345, column: 24, scope: !778, inlinedAt: !776, atomGroup: 1, atomRank: 1)
!782 = !DILocation(line: 252, column: 88, scope: !770)
!783 = !DILocation(line: 347, column: 5, scope: !784, inlinedAt: !776)
!784 = distinct !DILexicalBlock(scope: !778, file: !91, line: 345, column: 30)
!785 = !DILocation(line: 253, column: 30, scope: !786)
!786 = distinct !DILexicalBlock(scope: !765, file: !91, line: 253, column: 20)
!787 = !DILocation(line: 253, column: 34, scope: !786, atomGroup: 24, atomRank: 2)
!788 = !DILocation(line: 253, column: 34, scope: !786, atomGroup: 24, atomRank: 1)
!789 = !DILocation(line: 0, scope: !773, inlinedAt: !790)
!790 = distinct !DILocation(line: 254, column: 13, scope: !791)
!791 = distinct !DILexicalBlock(scope: !786, file: !91, line: 253, column: 40)
!792 = !DILocation(line: 345, column: 19, scope: !778, inlinedAt: !790)
!793 = !DILocation(line: 345, column: 24, scope: !778, inlinedAt: !790, atomGroup: 1, atomRank: 2)
!794 = !DILocation(line: 345, column: 24, scope: !778, inlinedAt: !790, atomGroup: 1, atomRank: 1)
!795 = !DILocation(line: 254, column: 91, scope: !791)
!796 = !DILocation(line: 254, column: 29, scope: !791)
!797 = !DILocation(line: 347, column: 5, scope: !784, inlinedAt: !790)
!798 = !DILocation(line: 346, column: 29, scope: !784, inlinedAt: !799)
!799 = !DILocation(line: 0, scope: !765)
!800 = !DILocation(line: 346, column: 18, scope: !784, inlinedAt: !799)
!801 = !DILocation(line: 346, column: 9, scope: !784, inlinedAt: !799)
!802 = !DILocation(line: 256, column: 17, scope: !519)
!803 = !DILocation(line: 256, column: 27, scope: !519, atomGroup: 25, atomRank: 2)
!804 = !DILocation(line: 257, column: 26, scope: !519)
!805 = !DILocation(line: 257, column: 42, scope: !519)
!806 = !DILocation(line: 257, column: 9, scope: !519)
!807 = !DILocation(line: 258, column: 9, scope: !519)
!808 = !DILocation(line: 259, column: 18, scope: !519)
!809 = !DILocation(line: 259, column: 20, scope: !519, atomGroup: 26, atomRank: 1)
!810 = distinct !DIAssignID()
!811 = !DILocation(line: 260, column: 32, scope: !519)
!812 = !DILocation(line: 260, column: 24, scope: !519)
!813 = !DILocation(line: 260, column: 40, scope: !519)
!814 = !DILocation(line: 260, column: 56, scope: !519)
!815 = !DILocation(line: 260, column: 9, scope: !519)
!816 = !DILocation(line: 261, column: 24, scope: !519)
!817 = !DILocation(line: 261, column: 34, scope: !519)
!818 = !DILocation(line: 261, column: 23, scope: !519)
!819 = !DILocation(line: 261, column: 9, scope: !519)
!820 = !DILocation(line: 262, column: 27, scope: !519)
!821 = !DILocation(line: 262, column: 15, scope: !519)
!822 = !DILocation(line: 262, column: 15, scope: !519, atomGroup: 27, atomRank: 2)
!823 = !DILocation(line: 262, column: 15, scope: !519, atomGroup: 27, atomRank: 1)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 263, column: 27, scope: !519)
!826 = !DILocation(line: 263, column: 13, scope: !519)
!827 = !DILocation(line: 263, column: 15, scope: !519)
!828 = !DILocation(line: 263, column: 15, scope: !519, atomGroup: 28, atomRank: 2)
!829 = !DILocation(line: 263, column: 15, scope: !519, atomGroup: 28, atomRank: 1)
!830 = distinct !DIAssignID()
!831 = !DILocation(line: 264, column: 27, scope: !519)
!832 = !DILocation(line: 264, column: 13, scope: !519)
!833 = !DILocation(line: 264, column: 15, scope: !519)
!834 = !DILocation(line: 264, column: 15, scope: !519, atomGroup: 29, atomRank: 2)
!835 = !DILocation(line: 264, column: 15, scope: !519, atomGroup: 29, atomRank: 1)
!836 = distinct !DIAssignID()
!837 = !DILocation(line: 265, column: 24, scope: !519)
!838 = !DILocation(line: 265, column: 34, scope: !519)
!839 = !DILocation(line: 265, column: 23, scope: !519)
!840 = !DILocation(line: 265, column: 9, scope: !519)
!841 = !DILocation(line: 0, scope: !533)
!842 = !DILocation(line: 269, column: 17, scope: !843)
!843 = distinct !DILexicalBlock(scope: !533, file: !91, line: 269, column: 17)
!844 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 34, atomRank: 2)
!845 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 34, atomRank: 1)
!846 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 36, atomRank: 2)
!847 = distinct !DILexicalBlock(scope: !533, file: !91, line: 272, column: 17)
!848 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 36, atomRank: 1)
!849 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 38, atomRank: 2)
!850 = distinct !DILexicalBlock(scope: !533, file: !91, line: 275, column: 17)
!851 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 38, atomRank: 1)
!852 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 40, atomRank: 2)
!853 = distinct !DILexicalBlock(scope: !533, file: !91, line: 278, column: 17)
!854 = !DILocation(line: 267, column: 39, scope: !533, atomGroup: 79, atomRank: 2)
!855 = !DILocation(line: 267, column: 39, scope: !533)
!856 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 40, atomRank: 1)
!857 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 80, atomRank: 2)
!858 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 80, atomRank: 1)
!859 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 82, atomRank: 2)
!860 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 82, atomRank: 1)
!861 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 84, atomRank: 2)
!862 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 84, atomRank: 1)
!863 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 86, atomRank: 2)
!864 = !DILocation(line: 267, column: 39, scope: !533, atomGroup: 91, atomRank: 2)
!865 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 86, atomRank: 1)
!866 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 92, atomRank: 2)
!867 = !DILocation(line: 269, column: 20, scope: !843, atomGroup: 92, atomRank: 1)
!868 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 94, atomRank: 2)
!869 = !DILocation(line: 272, column: 20, scope: !847, atomGroup: 94, atomRank: 1)
!870 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 96, atomRank: 2)
!871 = !DILocation(line: 275, column: 20, scope: !850, atomGroup: 96, atomRank: 1)
!872 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 98, atomRank: 2)
!873 = !DILocation(line: 282, column: 28, scope: !519)
!874 = !DILocation(line: 278, column: 20, scope: !853, atomGroup: 98, atomRank: 1)
!875 = !DILocation(line: 282, column: 43, scope: !519)
!876 = !DILocation(line: 282, column: 27, scope: !519)
!877 = !DILocation(line: 282, column: 9, scope: !519)
!878 = !DILocation(line: 283, column: 9, scope: !519)
!879 = !DILocation(line: 284, column: 33, scope: !519)
!880 = !DILocation(line: 284, column: 9, scope: !519)
!881 = !DILocation(line: 285, column: 18, scope: !519)
!882 = !DILocation(line: 285, column: 33, scope: !519)
!883 = !DILocation(line: 285, column: 17, scope: !519)
!884 = !DILocation(line: 285, column: 9, scope: !519)
!885 = !DILocation(line: 286, column: 9, scope: !519)
!886 = !DILocation(line: 287, column: 33, scope: !519)
!887 = !DILocation(line: 287, column: 9, scope: !519)
!888 = !DILocation(line: 288, column: 18, scope: !519)
!889 = !DILocation(line: 288, column: 33, scope: !519)
!890 = !DILocation(line: 288, column: 17, scope: !519)
!891 = !DILocation(line: 288, column: 9, scope: !519)
!892 = !DILocation(line: 289, column: 9, scope: !519)
!893 = !DILocation(line: 290, column: 33, scope: !519)
!894 = !DILocation(line: 290, column: 9, scope: !519)
!895 = !DILocation(line: 291, column: 18, scope: !519)
!896 = !DILocation(line: 291, column: 33, scope: !519)
!897 = !DILocation(line: 291, column: 17, scope: !519)
!898 = !DILocation(line: 291, column: 9, scope: !519)
!899 = !DILocation(line: 292, column: 13, scope: !900)
!900 = distinct !DILexicalBlock(scope: !519, file: !91, line: 292, column: 13)
!901 = !DILocation(line: 292, column: 23, scope: !900)
!902 = !DILocation(line: 292, column: 27, scope: !900, atomGroup: 44, atomRank: 2)
!903 = !DILocation(line: 292, column: 27, scope: !900, atomGroup: 44, atomRank: 1)
!904 = !DILocation(line: 295, column: 31, scope: !905)
!905 = distinct !DILexicalBlock(scope: !900, file: !91, line: 294, column: 16)
!906 = !DILocation(line: 295, column: 31, scope: !905, atomGroup: 46, atomRank: 2)
!907 = !DILocation(line: 297, column: 19, scope: !537, atomGroup: 47, atomRank: 2)
!908 = !DILocation(line: 297, column: 24, scope: !537, atomGroup: 47, atomRank: 1)
!909 = !DILocation(line: 297, column: 74, scope: !537)
!910 = !DILocation(line: 297, column: 53, scope: !537)
!911 = !DILocation(line: 297, column: 27, scope: !537)
!912 = !DILocation(line: 297, column: 155, scope: !537, atomGroup: 48, atomRank: 2)
!913 = !DILocation(line: 305, column: 13, scope: !914)
!914 = distinct !DILexicalBlock(scope: !537, file: !91, line: 304, column: 16)
!915 = !DILocation(line: 297, column: 160, scope: !537, atomGroup: 48, atomRank: 1)
!916 = !DILocation(line: 298, column: 23, scope: !537)
!917 = !DILocation(line: 298, column: 35, scope: !537, atomGroup: 49, atomRank: 2)
!918 = !DILocation(line: 297, column: 160, scope: !537, atomGroup: 49, atomRank: 1)
!919 = !DILocation(line: 299, column: 26, scope: !536)
!920 = !DILocation(line: 299, column: 25, scope: !536)
!921 = !DILocation(line: 299, column: 109, scope: !536, atomGroup: 50, atomRank: 2)
!922 = !DILocation(line: 0, scope: !536)
!923 = !DILocation(line: 301, column: 50, scope: !536)
!924 = !DILocation(line: 301, column: 76, scope: !536)
!925 = !DILocation(line: 301, column: 65, scope: !536, atomGroup: 51, atomRank: 2)
!926 = !DILocation(line: 301, column: 13, scope: !536)
!927 = !DILocation(line: 301, column: 48, scope: !536, atomGroup: 51, atomRank: 1)
!928 = !DILocation(line: 302, column: 50, scope: !536)
!929 = !DILocation(line: 302, column: 65, scope: !536)
!930 = !DILocation(line: 304, column: 9, scope: !536)
!931 = !DILocation(line: 305, column: 50, scope: !914)
!932 = !DILocation(line: 305, column: 76, scope: !914)
!933 = !DILocation(line: 305, column: 65, scope: !914, atomGroup: 54, atomRank: 2)
!934 = !DILocation(line: 305, column: 48, scope: !914, atomGroup: 54, atomRank: 1)
!935 = !DILocation(line: 306, column: 50, scope: !914)
!936 = !DILocation(line: 0, scope: !537)
!937 = !DILocation(line: 309, column: 18, scope: !519)
!938 = !DILocation(line: 309, column: 33, scope: !519)
!939 = !DILocation(line: 309, column: 17, scope: !519)
!940 = !DILocation(line: 309, column: 57, scope: !519)
!941 = !DILocation(line: 309, column: 46, scope: !519)
!942 = !DILocation(line: 309, column: 9, scope: !519)
!943 = !DILocation(line: 310, column: 24, scope: !519)
!944 = !DILocation(line: 310, column: 39, scope: !519)
!945 = !DILocation(line: 310, column: 23, scope: !519)
!946 = !DILocation(line: 310, column: 9, scope: !519)
!947 = !DILocation(line: 311, column: 26, scope: !519)
!948 = !DILocation(line: 311, column: 41, scope: !519)
!949 = !DILocation(line: 311, column: 25, scope: !519)
!950 = !DILocation(line: 311, column: 9, scope: !519)
!951 = !DILocation(line: 312, column: 30, scope: !519)
!952 = !DILocation(line: 312, column: 45, scope: !519)
!953 = !DILocation(line: 312, column: 29, scope: !519)
!954 = !DILocation(line: 312, column: 9, scope: !519)
!955 = !DILocation(line: 313, column: 13, scope: !956)
!956 = distinct !DILexicalBlock(scope: !519, file: !91, line: 313, column: 13)
!957 = !DILocation(line: 313, column: 23, scope: !956)
!958 = !DILocation(line: 313, column: 27, scope: !956, atomGroup: 57, atomRank: 2)
!959 = !DILocation(line: 313, column: 32, scope: !956, atomGroup: 57, atomRank: 1)
!960 = !DILocation(line: 313, column: 45, scope: !956)
!961 = !DILocation(line: 313, column: 49, scope: !956, atomGroup: 58, atomRank: 2)
!962 = !DILocation(line: 313, column: 32, scope: !956, atomGroup: 58, atomRank: 1)
!963 = !DILocation(line: 314, column: 17, scope: !964)
!964 = distinct !DILexicalBlock(scope: !965, file: !91, line: 314, column: 17)
!965 = distinct !DILexicalBlock(scope: !956, file: !91, line: 313, column: 55)
!966 = !DILocation(line: 314, column: 36, scope: !964, atomGroup: 59, atomRank: 2)
!967 = !DILocation(line: 314, column: 36, scope: !964, atomGroup: 59, atomRank: 1)
!968 = !DILocation(line: 315, column: 58, scope: !969)
!969 = distinct !DILexicalBlock(scope: !964, file: !91, line: 314, column: 42)
!970 = !DILocation(line: 315, column: 17, scope: !969)
!971 = !DILocation(line: 316, column: 21, scope: !972)
!972 = distinct !DILexicalBlock(scope: !969, file: !91, line: 316, column: 21)
!973 = !DILocation(line: 316, column: 31, scope: !972)
!974 = !DILocation(line: 316, column: 35, scope: !972, atomGroup: 60, atomRank: 2)
!975 = !DILocation(line: 316, column: 35, scope: !972, atomGroup: 60, atomRank: 1)
!976 = !DILocation(line: 319, column: 120, scope: !977)
!977 = distinct !DILexicalBlock(scope: !972, file: !91, line: 318, column: 24)
!978 = !DILocation(line: 0, scope: !972)
!979 = !DILocation(line: 321, column: 21, scope: !980)
!980 = distinct !DILexicalBlock(scope: !969, file: !91, line: 321, column: 21)
!981 = !DILocation(line: 321, column: 67, scope: !980, atomGroup: 61, atomRank: 2)
!982 = !DILocation(line: 321, column: 67, scope: !980, atomGroup: 61, atomRank: 1)
!983 = !DILocation(line: 322, column: 21, scope: !984)
!984 = distinct !DILexicalBlock(scope: !980, file: !91, line: 321, column: 73)
!985 = !DILocation(line: 323, column: 36, scope: !984)
!986 = !DILocation(line: 323, column: 51, scope: !984)
!987 = !DILocation(line: 323, column: 35, scope: !984)
!988 = !DILocation(line: 323, column: 21, scope: !984)
!989 = !DILocation(line: 324, column: 38, scope: !984)
!990 = !DILocation(line: 324, column: 53, scope: !984)
!991 = !DILocation(line: 324, column: 37, scope: !984)
!992 = !DILocation(line: 324, column: 21, scope: !984)
!993 = !DILocation(line: 325, column: 17, scope: !984)
!994 = !DILocation(line: 329, column: 72, scope: !995)
!995 = distinct !DILexicalBlock(scope: !519, file: !91, line: 329, column: 13)
!996 = !DILocation(line: 0, scope: !637, inlinedAt: !997)
!997 = distinct !DILocation(line: 329, column: 13, scope: !995)
!998 = !DILocation(line: 172, column: 10, scope: !644, inlinedAt: !997)
!999 = !DILocation(line: 172, column: 10, scope: !644, inlinedAt: !997, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 172, column: 29, scope: !644, inlinedAt: !997, atomGroup: 1, atomRank: 1)
!1001 = !DILocation(line: 172, column: 57, scope: !644, inlinedAt: !997)
!1002 = !DILocation(line: 172, column: 32, scope: !644, inlinedAt: !997)
!1003 = !DILocation(line: 172, column: 76, scope: !644, inlinedAt: !997, atomGroup: 2, atomRank: 2)
!1004 = !DILocation(line: 173, column: 9, scope: !644, inlinedAt: !997, atomGroup: 2, atomRank: 1)
!1005 = !DILocation(line: 173, column: 17, scope: !644, inlinedAt: !997)
!1006 = !DILocation(line: 173, column: 19, scope: !644, inlinedAt: !997, atomGroup: 3, atomRank: 2)
!1007 = !DILocation(line: 173, column: 9, scope: !644, inlinedAt: !997, atomGroup: 3, atomRank: 1)
!1008 = !DILocation(line: 177, column: 12, scope: !637, inlinedAt: !997, atomGroup: 5, atomRank: 1)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 330, column: 28, scope: !1011)
!1011 = distinct !DILexicalBlock(scope: !995, file: !91, line: 329, column: 83)
!1012 = !DILocation(line: 330, column: 43, scope: !1011)
!1013 = !DILocation(line: 330, column: 27, scope: !1011)
!1014 = !DILocation(line: 330, column: 13, scope: !1011)
!1015 = !DILocation(line: 331, column: 30, scope: !1011)
!1016 = !DILocation(line: 331, column: 45, scope: !1011)
!1017 = !DILocation(line: 331, column: 29, scope: !1011)
!1018 = !DILocation(line: 331, column: 13, scope: !1011)
!1019 = !DILocation(line: 332, column: 9, scope: !1011)
!1020 = !DILocation(line: 334, column: 30, scope: !519)
!1021 = !DILocation(line: 334, column: 29, scope: !519)
!1022 = !DILocation(line: 334, column: 9, scope: !519)
!1023 = !DILocation(line: 335, column: 21, scope: !519)
!1024 = !DILocation(line: 335, column: 20, scope: !519)
!1025 = !DILocation(line: 335, column: 9, scope: !519)
!1026 = !DILocation(line: 336, column: 9, scope: !519, atomGroup: 63, atomRank: 1)
!1027 = !DILocation(line: 337, column: 5, scope: !514)
!1028 = !DILocation(line: 338, column: 1, scope: !508, atomGroup: 64, atomRank: 1)
!1029 = !DISubprogram(name: "View_Apply", scope: !93, file: !93, line: 132, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1030 = !DISubprogram(name: "Vec4_Copy", scope: !91, file: !91, line: 11, type: !1031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1031 = !DISubroutineType(types: !1032)
!1032 = !{null, !361, !361}
!1033 = !DISubprogram(name: "CamShake_Calc", scope: !93, file: !93, line: 157, type: !1034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1034 = !DISubroutineType(types: !1035)
!1035 = !{null, !1036, !361, !361}
!1036 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !310, size: 64)
!1037 = !DISubprogram(name: "CamShake_Tick", scope: !93, file: !93, line: 156, type: !1038, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{null, !1036}
!1040 = !DISubprogram(name: "View_SetTransform", scope: !93, file: !93, line: 131, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{null, !357, !357, !361, !361}
!1043 = !DISubprogram(name: "View_UpdateMatrices", scope: !93, file: !93, line: 130, type: !1044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{null, !353, !361}
!1046 = !DISubprogram(name: "Battle_GetWork", scope: !1047, file: !1047, line: 263, type: !1048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1047 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3-wish-pomulos")
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!1050}
!1050 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1051, size: 64)
!1051 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1047, line: 260, baseType: !1052)
!1052 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1047, line: 252, size: 53248, elements: !1053)
!1053 = !{!1054, !1150, !1160, !1188, !1205, !1206, !1207}
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1052, file: !1047, line: 253, baseType: !1055, size: 11584)
!1055 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1047, line: 210, baseType: !1056)
!1056 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1047, line: 201, size: 11584, elements: !1057)
!1057 = !{!1058, !1060, !1061, !1074, !1089, !1090, !1148, !1149}
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1056, file: !1047, line: 202, baseType: !1059, size: 32)
!1059 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 32, elements: !315)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1056, file: !1047, line: 203, baseType: !11, size: 32, offset: 32)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1056, file: !1047, line: 204, baseType: !1062, size: 288, offset: 64)
!1062 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1047, line: 189, baseType: !1063)
!1063 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1047, line: 179, size: 288, elements: !1064)
!1064 = !{!1065, !1066, !1067, !1068, !1069, !1070, !1071, !1072, !1073}
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1063, file: !1047, line: 180, baseType: !11, size: 32)
!1066 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1063, file: !1047, line: 181, baseType: !11, size: 32, offset: 32)
!1067 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1063, file: !1047, line: 182, baseType: !11, size: 32, offset: 64)
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1063, file: !1047, line: 183, baseType: !11, size: 32, offset: 96)
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1063, file: !1047, line: 184, baseType: !11, size: 32, offset: 128)
!1070 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1063, file: !1047, line: 185, baseType: !11, size: 32, offset: 160)
!1071 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1063, file: !1047, line: 186, baseType: !11, size: 32, offset: 192)
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1063, file: !1047, line: 187, baseType: !11, size: 32, offset: 224)
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1063, file: !1047, line: 188, baseType: !11, size: 32, offset: 256)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1056, file: !1047, line: 205, baseType: !1075, size: 1152, offset: 352)
!1075 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1047, line: 198, baseType: !1076)
!1076 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1047, line: 192, size: 1152, elements: !1077)
!1077 = !{!1078, !1079, !1083, !1084, !1085}
!1078 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1076, file: !1047, line: 193, baseType: !11, size: 32)
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1076, file: !1047, line: 194, baseType: !1080, size: 64, offset: 32)
!1080 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !1081)
!1081 = !{!1082}
!1082 = !DISubrange(count: 2)
!1083 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1076, file: !1047, line: 195, baseType: !1080, size: 64, offset: 96)
!1084 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1076, file: !1047, line: 196, baseType: !11, size: 32, offset: 160)
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1076, file: !1047, line: 197, baseType: !1086, size: 960, offset: 192)
!1086 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 960, elements: !1087)
!1087 = !{!1088}
!1088 = !DISubrange(count: 120)
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1056, file: !1047, line: 206, baseType: !11, size: 32, offset: 1504)
!1090 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1056, file: !1047, line: 207, baseType: !1091, size: 9984, offset: 1536)
!1091 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1092, size: 9984, elements: !1081)
!1092 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1047, line: 176, baseType: !1093)
!1093 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1047, line: 162, size: 4992, elements: !1094)
!1094 = !{!1095, !1096, !1124, !1125, !1126, !1127, !1128, !1129, !1130, !1138, !1145, !1146, !1147}
!1095 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1093, file: !1047, line: 163, baseType: !11, size: 32)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1093, file: !1047, line: 164, baseType: !1097, size: 4000, offset: 32)
!1097 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1098, size: 4000, elements: !1122)
!1098 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1047, line: 147, baseType: !1099)
!1099 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1047, line: 132, size: 800, elements: !1100)
!1100 = !{!1101, !1102, !1103, !1104, !1105, !1106, !1114, !1116, !1117, !1119, !1120}
!1101 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1099, file: !1047, line: 133, baseType: !11, size: 32)
!1102 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1099, file: !1047, line: 134, baseType: !11, size: 32, offset: 32)
!1103 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1099, file: !1047, line: 135, baseType: !11, size: 32, offset: 64)
!1104 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1099, file: !1047, line: 136, baseType: !11, size: 32, offset: 96)
!1105 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1099, file: !1047, line: 137, baseType: !23, size: 32, offset: 128)
!1106 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1099, file: !1047, line: 138, baseType: !1107, size: 128, offset: 160)
!1107 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1047, line: 129, baseType: !1108)
!1108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1047, line: 127, size: 128, elements: !1109)
!1109 = !{!1110}
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1108, file: !1047, line: 128, baseType: !1111, size: 128)
!1111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1112, size: 128, elements: !41)
!1112 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !1113)
!1113 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1099, file: !1047, line: 139, baseType: !1115, size: 256, offset: 288)
!1115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 256, elements: !41)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1099, file: !1047, line: 141, baseType: !11, size: 32, offset: 544)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1099, file: !1047, line: 143, baseType: !1118, size: 128, offset: 576)
!1118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !315)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1099, file: !1047, line: 144, baseType: !64, size: 32, offset: 704)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1099, file: !1047, line: 146, baseType: !1121, size: 64, offset: 736)
!1121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 64, elements: !1081)
!1122 = !{!1123}
!1123 = !DISubrange(count: 5)
!1124 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1093, file: !1047, line: 165, baseType: !11, size: 32, offset: 4032)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1093, file: !1047, line: 166, baseType: !11, size: 32, offset: 4064)
!1126 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1093, file: !1047, line: 167, baseType: !11, size: 32, offset: 4096)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1093, file: !1047, line: 168, baseType: !11, size: 32, offset: 4128)
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1093, file: !1047, line: 169, baseType: !11, size: 32, offset: 4160)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1093, file: !1047, line: 170, baseType: !11, size: 32, offset: 4192)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1093, file: !1047, line: 171, baseType: !1131, size: 512, offset: 4224)
!1131 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1047, line: 159, baseType: !1132)
!1132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1047, line: 157, size: 512, elements: !1133)
!1133 = !{!1134}
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1132, file: !1047, line: 158, baseType: !1135, size: 512)
!1135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1136, size: 512, elements: !41)
!1136 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !1137)
!1137 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1138 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1093, file: !1047, line: 172, baseType: !1139, size: 96, offset: 4736)
!1139 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1047, line: 154, baseType: !1140)
!1140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1047, line: 150, size: 96, elements: !1141)
!1141 = !{!1142, !1143, !1144}
!1142 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1140, file: !1047, line: 151, baseType: !11, size: 32)
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1140, file: !1047, line: 152, baseType: !11, size: 32, offset: 32)
!1144 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1140, file: !1047, line: 153, baseType: !11, size: 32, offset: 64)
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1093, file: !1047, line: 173, baseType: !1139, size: 96, offset: 4832)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1093, file: !1047, line: 174, baseType: !11, size: 32, offset: 4928)
!1147 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1093, file: !1047, line: 175, baseType: !11, size: 32, offset: 4960)
!1148 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1056, file: !1047, line: 208, baseType: !11, size: 32, offset: 11520)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1056, file: !1047, line: 209, baseType: !11, size: 32, offset: 11552)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1052, file: !1047, line: 254, baseType: !1151, size: 40064, offset: 11584)
!1151 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1047, line: 217, baseType: !1152)
!1152 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1047, line: 213, size: 40064, elements: !1153)
!1153 = !{!1154, !1155, !1156}
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1152, file: !1047, line: 214, baseType: !11, size: 32)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1152, file: !1047, line: 215, baseType: !11, size: 32, offset: 32)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1152, file: !1047, line: 216, baseType: !1157, size: 40000, offset: 64)
!1157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1098, size: 40000, elements: !1158)
!1158 = !{!1159}
!1159 = !DISubrange(count: 50)
!1160 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1052, file: !1047, line: 255, baseType: !1161, size: 576, offset: 51648)
!1161 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1047, line: 233, baseType: !1162)
!1162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1047, line: 221, size: 576, elements: !1163)
!1163 = !{!1164, !1165, !1166, !1167, !1168, !1169, !1170, !1171, !1172, !1174, !1187}
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1162, file: !1047, line: 222, baseType: !11, size: 32)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1162, file: !1047, line: 223, baseType: !11, size: 32, offset: 32)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1162, file: !1047, line: 224, baseType: !11, size: 32, offset: 64)
!1167 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1162, file: !1047, line: 225, baseType: !11, size: 32, offset: 96)
!1168 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1162, file: !1047, line: 226, baseType: !1136, size: 64, offset: 128)
!1169 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1162, file: !1047, line: 227, baseType: !11, size: 32, offset: 192)
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1162, file: !1047, line: 228, baseType: !1080, size: 64, offset: 224)
!1171 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1162, file: !1047, line: 229, baseType: !1080, size: 64, offset: 288)
!1172 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1162, file: !1047, line: 230, baseType: !1173, size: 64, offset: 352)
!1173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 64, elements: !1081)
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1162, file: !1047, line: 231, baseType: !1175, size: 128, offset: 416)
!1175 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1047, line: 124, baseType: !1176)
!1176 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1047, line: 116, size: 128, elements: !1177)
!1177 = !{!1178, !1179, !1182, !1183, !1184, !1185, !1186}
!1178 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1176, file: !1047, line: 117, baseType: !20, size: 32)
!1179 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1176, file: !1047, line: 118, baseType: !1180, size: 16, offset: 32)
!1180 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !12, line: 15, baseType: !1181)
!1181 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1182 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1176, file: !1047, line: 119, baseType: !1180, size: 16, offset: 48)
!1183 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1176, file: !1047, line: 120, baseType: !1180, size: 16, offset: 64)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1176, file: !1047, line: 121, baseType: !1180, size: 16, offset: 80)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1176, file: !1047, line: 122, baseType: !1180, size: 16, offset: 96)
!1186 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1176, file: !1047, line: 123, baseType: !1180, size: 16, offset: 112)
!1187 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1162, file: !1047, line: 232, baseType: !11, size: 32, offset: 544)
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1052, file: !1047, line: 256, baseType: !1189, size: 896, offset: 52224)
!1189 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1047, line: 249, baseType: !1190)
!1190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1047, line: 243, size: 896, elements: !1191)
!1191 = !{!1192, !1193, !1194, !1203, !1204}
!1192 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1190, file: !1047, line: 244, baseType: !11, size: 32)
!1193 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1190, file: !1047, line: 245, baseType: !11, size: 32, offset: 32)
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1190, file: !1047, line: 246, baseType: !1195, size: 768, offset: 64)
!1195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1196, size: 768, elements: !1081)
!1196 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1047, line: 240, baseType: !1197)
!1197 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1047, line: 236, size: 384, elements: !1198)
!1198 = !{!1199, !1201, !1202}
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1197, file: !1047, line: 237, baseType: !1200, size: 128)
!1200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1136, size: 128, elements: !1081)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1197, file: !1047, line: 238, baseType: !1200, size: 128, offset: 128)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1197, file: !1047, line: 239, baseType: !1200, size: 128, offset: 256)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1190, file: !1047, line: 247, baseType: !11, size: 32, offset: 832)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1190, file: !1047, line: 248, baseType: !11, size: 32, offset: 864)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1052, file: !1047, line: 257, baseType: !1136, size: 64, offset: 53120)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1052, file: !1047, line: 258, baseType: !11, size: 32, offset: 53184)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1052, file: !1047, line: 259, baseType: !11, size: 32, offset: 53216)
!1208 = !DILocation(line: 0, scope: !692)
!1209 = !DILocation(line: 365, column: 9, scope: !700)
!1210 = !DILocation(line: 365, column: 19, scope: !700)
!1211 = !DILocation(line: 365, column: 24, scope: !700, atomGroup: 2, atomRank: 2)
!1212 = !DILocation(line: 365, column: 24, scope: !700, atomGroup: 2, atomRank: 1)
!1213 = !DILocation(line: 366, column: 25, scope: !705)
!1214 = !DILocation(line: 366, column: 25, scope: !705, atomGroup: 3, atomRank: 2)
!1215 = !DILocation(line: 367, column: 5, scope: !705)
!1216 = !DILocation(line: 368, column: 5, scope: !692, atomGroup: 5, atomRank: 1)
!1217 = !DILocation(line: 352, column: 41, scope: !709)
!1218 = !DILocation(line: 352, column: 51, scope: !709)
!1219 = !DILocation(line: 352, column: 51, scope: !709, atomGroup: 1, atomRank: 2)
!1220 = !DILocation(line: 0, scope: !709)
!1221 = !DILocation(line: 355, column: 14, scope: !717, atomGroup: 3, atomRank: 2)
!1222 = !DILocation(line: 355, column: 14, scope: !717, atomGroup: 3, atomRank: 1)
!1223 = !DILocation(line: 356, column: 21, scope: !716)
!1224 = !DILocation(line: 356, column: 21, scope: !716, atomGroup: 4, atomRank: 2)
!1225 = !DILocation(line: 357, column: 5, scope: !716)
!1226 = !DILocation(line: 358, column: 5, scope: !709, atomGroup: 6, atomRank: 1)
!1227 = !DILocation(line: 452, column: 9, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !730, file: !91, line: 452, column: 9)
!1229 = !DILocation(line: 452, column: 18, scope: !1228, atomGroup: 1, atomRank: 2)
!1230 = !DILocation(line: 452, column: 18, scope: !1228, atomGroup: 1, atomRank: 1)
!1231 = !DILocation(line: 454, column: 19, scope: !729)
!1232 = !DILocation(line: 454, column: 24, scope: !729, atomGroup: 3, atomRank: 2)
!1233 = !DILocation(line: 454, column: 24, scope: !729, atomGroup: 3, atomRank: 1)
!1234 = !DILocation(line: 455, column: 19, scope: !728)
!1235 = !DILocation(line: 455, column: 25, scope: !728)
!1236 = !DILocation(line: 455, column: 25, scope: !728, atomGroup: 4, atomRank: 2)
!1237 = !DILocation(line: 455, column: 25, scope: !728, atomGroup: 4, atomRank: 1)
!1238 = !DILocation(line: 456, column: 5, scope: !728)
!1239 = !DILocation(line: 457, column: 1, scope: !730, atomGroup: 5, atomRank: 1)
!1240 = !DILocation(line: 0, scope: !743)
!1241 = !DILocation(line: 373, column: 9, scope: !752)
!1242 = !DILocation(line: 373, column: 19, scope: !752)
!1243 = !DILocation(line: 373, column: 24, scope: !752, atomGroup: 1, atomRank: 2)
!1244 = !DILocation(line: 373, column: 24, scope: !752, atomGroup: 1, atomRank: 1)
!1245 = !DILocation(line: 374, column: 25, scope: !750)
!1246 = !DILocation(line: 374, column: 13, scope: !750, atomGroup: 2, atomRank: 1)
!1247 = !DILocation(line: 0, scope: !750)
!1248 = !DILocation(line: 379, column: 9, scope: !751)
!1249 = !DILocation(line: 379, column: 19, scope: !751)
!1250 = !DILocation(line: 379, column: 24, scope: !751, atomGroup: 5, atomRank: 1)
!1251 = !DILocation(line: 380, column: 5, scope: !751)
!1252 = !DILocation(line: 381, column: 1, scope: !743, atomGroup: 6, atomRank: 1)
!1253 = !DILocation(line: 0, scope: !773)
!1254 = !DILocation(line: 345, column: 9, scope: !778)
!1255 = !DILocation(line: 345, column: 19, scope: !778)
!1256 = !DILocation(line: 345, column: 24, scope: !778, atomGroup: 1, atomRank: 2)
!1257 = !DILocation(line: 345, column: 24, scope: !778, atomGroup: 1, atomRank: 1)
!1258 = !DILocation(line: 346, column: 29, scope: !784)
!1259 = !DILocation(line: 346, column: 18, scope: !784)
!1260 = !DILocation(line: 346, column: 9, scope: !784)
!1261 = !DILocation(line: 347, column: 5, scope: !784)
!1262 = !DILocation(line: 348, column: 1, scope: !773, atomGroup: 2, atomRank: 1)
!1263 = !DISubprogram(name: "BtlObj_GetNode", scope: !91, file: !91, line: 28, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!1266, !349, !11}
!1266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!1267 = !DISubprogram(name: "Vec4_Set", scope: !91, file: !91, line: 10, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{null, !361, !23, !23, !23, !23}
!1270 = !DISubprogram(name: "Mtx_RotateX", scope: !91, file: !91, line: 18, type: !1271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1271 = !DISubroutineType(types: !1272)
!1272 = !{null, !357, !357, !23}
!1273 = !DISubprogram(name: "Mtx_Mul", scope: !91, file: !91, line: 14, type: !1274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{null, !357, !357, !357}
!1276 = !DISubprogram(name: "Mtx_RotateY", scope: !91, file: !91, line: 19, type: !1271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubprogram(name: "Mtx_RotateZ", scope: !91, file: !91, line: 17, type: !1271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1278 = !DISubprogram(name: "BtlCharApi_HasMemberUnk70", scope: !91, file: !91, line: 24, type: !1279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1279 = !DISubroutineType(types: !1280)
!1280 = !{!11, !349}
!1281 = !DISubprogram(name: "BtlCharApi_GetPlayer", scope: !91, file: !91, line: 23, type: !1282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubroutineType(types: !1283)
!1283 = !{!349, !349}
!1284 = !DISubprogram(name: "Mtx_InverseRT", scope: !91, file: !91, line: 16, type: !1285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = !DISubroutineType(types: !1286)
!1286 = !{null, !357, !357}
!1287 = !DISubprogram(name: "Vu0View_LoadMtx", scope: !91, file: !91, line: 20, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1288 = !DISubprogram(name: "BtlStage_IsReady", scope: !91, file: !91, line: 26, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1289 = !DISubprogram(name: "BtlCharApi_GetCamUnk460", scope: !91, file: !91, line: 25, type: !1290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1290 = !DISubroutineType(types: !1291)
!1291 = !{null, !349, !361}
!1292 = !DISubprogram(name: "BtlCam_TraceStage", scope: !93, file: !93, line: 143, type: !1293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1293 = !DISubroutineType(types: !1294)
!1294 = !{!11, !361, !361, !361, !1295, !1296}
!1295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!1296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!1297 = !DISubprogram(name: "Mtx_Copy", scope: !91, file: !91, line: 15, type: !1285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1298 = distinct !DISubprogram(name: "DemoCam_IsActive", scope: !91, file: !91, line: 384, type: !509, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1299, keyInstructions: true)
!1299 = !{!1300, !1301}
!1300 = !DILocalVariable(name: "playing", scope: !1298, file: !91, line: 385, type: !11)
!1301 = !DILocalVariable(name: "flags", scope: !1298, file: !91, line: 386, type: !11)
!1302 = !DILocation(line: 388, column: 9, scope: !1303)
!1303 = distinct !DILexicalBlock(scope: !1298, file: !91, line: 388, column: 9)
!1304 = !DILocation(line: 388, column: 19, scope: !1303)
!1305 = !DILocation(line: 388, column: 25, scope: !1303, atomGroup: 1, atomRank: 2)
!1306 = !DILocation(line: 388, column: 25, scope: !1303, atomGroup: 1, atomRank: 1)
!1307 = !DILocation(line: 391, column: 19, scope: !1308)
!1308 = distinct !DILexicalBlock(scope: !1298, file: !91, line: 391, column: 9)
!1309 = !DILocation(line: 391, column: 24, scope: !1308, atomGroup: 3, atomRank: 2)
!1310 = !DILocation(line: 391, column: 24, scope: !1308, atomGroup: 3, atomRank: 1)
!1311 = !DILocation(line: 392, column: 27, scope: !1312)
!1312 = distinct !DILexicalBlock(scope: !1308, file: !91, line: 391, column: 30)
!1313 = !DILocation(line: 392, column: 27, scope: !1312, atomGroup: 4, atomRank: 2)
!1314 = !DILocation(line: 0, scope: !1298)
!1315 = !DILocation(line: 394, column: 15, scope: !1312, atomGroup: 6, atomRank: 2)
!1316 = !DILocation(line: 395, column: 13, scope: !1317, atomGroup: 7, atomRank: 2)
!1317 = distinct !DILexicalBlock(scope: !1312, file: !91, line: 395, column: 13)
!1318 = !DILocation(line: 395, column: 13, scope: !1317, atomGroup: 7, atomRank: 1)
!1319 = !DILocation(line: 104, column: 23, scope: !323, inlinedAt: !1320)
!1320 = distinct !DILocation(line: 396, column: 13, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1317, file: !91, line: 395, column: 20)
!1322 = !DILocation(line: 104, column: 12, scope: !323, inlinedAt: !1320)
!1323 = !DILocation(line: 104, column: 5, scope: !323, inlinedAt: !1320)
!1324 = !DILocation(line: 105, column: 22, scope: !323, inlinedAt: !1320)
!1325 = !DILocation(line: 105, column: 21, scope: !323, inlinedAt: !1320)
!1326 = !DILocation(line: 105, column: 5, scope: !323, inlinedAt: !1320)
!1327 = !DILocation(line: 106, column: 24, scope: !323, inlinedAt: !1320)
!1328 = !DILocation(line: 106, column: 34, scope: !323, inlinedAt: !1320)
!1329 = !DILocation(line: 106, column: 23, scope: !323, inlinedAt: !1320)
!1330 = !DILocation(line: 106, column: 5, scope: !323, inlinedAt: !1320)
!1331 = !DILocation(line: 107, column: 21, scope: !323, inlinedAt: !1320)
!1332 = !DILocation(line: 107, column: 31, scope: !323, inlinedAt: !1320)
!1333 = !DILocation(line: 107, column: 20, scope: !323, inlinedAt: !1320)
!1334 = !DILocation(line: 107, column: 5, scope: !323, inlinedAt: !1320)
!1335 = !DILocation(line: 108, column: 21, scope: !323, inlinedAt: !1320)
!1336 = !DILocation(line: 108, column: 31, scope: !323, inlinedAt: !1320)
!1337 = !DILocation(line: 108, column: 20, scope: !323, inlinedAt: !1320)
!1338 = !DILocation(line: 108, column: 5, scope: !323, inlinedAt: !1320)
!1339 = !DILocation(line: 397, column: 9, scope: !1321)
!1340 = !DILocation(line: 393, column: 25, scope: !1312, atomGroup: 5, atomRank: 2)
!1341 = !DILocation(line: 397, column: 20, scope: !1342, atomGroup: 8, atomRank: 2)
!1342 = distinct !DILexicalBlock(scope: !1317, file: !91, line: 397, column: 20)
!1343 = !DILocation(line: 397, column: 20, scope: !1342, atomGroup: 8, atomRank: 1)
!1344 = !DILocation(line: 401, column: 5, scope: !1298, atomGroup: 10, atomRank: 1)
!1345 = !DILocation(line: 402, column: 1, scope: !1298, atomGroup: 11, atomRank: 1)
!1346 = distinct !DISubprogram(name: "DemoCam_IsInUse", scope: !91, file: !91, line: 405, type: !509, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1347 = !DILocation(line: 406, column: 9, scope: !1348)
!1348 = distinct !DILexicalBlock(scope: !1346, file: !91, line: 406, column: 9)
!1349 = !DILocation(line: 406, column: 19, scope: !1348)
!1350 = !DILocation(line: 406, column: 24, scope: !1348, atomGroup: 1, atomRank: 2)
!1351 = !DILocation(line: 406, column: 24, scope: !1348, atomGroup: 1, atomRank: 1)
!1352 = !DILocation(line: 409, column: 22, scope: !1346)
!1353 = !DILocation(line: 409, column: 28, scope: !1346, atomGroup: 3, atomRank: 3)
!1354 = !DILocation(line: 409, column: 28, scope: !1346, atomGroup: 3, atomRank: 2)
!1355 = !DILocation(line: 409, column: 5, scope: !1346, atomGroup: 3, atomRank: 1)
!1356 = !DILocation(line: 0, scope: !1346)
!1357 = !DILocation(line: 410, column: 1, scope: !1346, atomGroup: 4, atomRank: 1)
!1358 = distinct !DISubprogram(name: "DemoCam_Start", scope: !91, file: !91, line: 413, type: !324, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1359 = !DILocation(line: 416, column: 53, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1361, file: !91, line: 416, column: 53)
!1361 = distinct !DILexicalBlock(scope: !1358, file: !91, line: 416, column: 5)
!1362 = !DILocation(line: 416, column: 63, scope: !1360)
!1363 = !DILocation(line: 416, column: 53, scope: !1360, atomGroup: 1, atomRank: 2)
!1364 = !DILocation(line: 416, column: 68, scope: !1360, atomGroup: 1, atomRank: 1)
!1365 = !DILocation(line: 416, column: 70, scope: !1360)
!1366 = !DILocation(line: 416, column: 70, scope: !1360, atomGroup: 2, atomRank: 2)
!1367 = !DILocation(line: 416, column: 68, scope: !1360, atomGroup: 2, atomRank: 1)
!1368 = !DILocation(line: 418, column: 9, scope: !1369)
!1369 = distinct !DILexicalBlock(scope: !1358, file: !91, line: 418, column: 9)
!1370 = !DILocation(line: 418, column: 19, scope: !1369)
!1371 = !DILocation(line: 418, column: 24, scope: !1369, atomGroup: 4, atomRank: 2)
!1372 = !DILocation(line: 418, column: 24, scope: !1369, atomGroup: 4, atomRank: 1)
!1373 = !DILocation(line: 419, column: 19, scope: !1374)
!1374 = distinct !DILexicalBlock(scope: !1369, file: !91, line: 418, column: 30)
!1375 = !DILocation(line: 419, column: 25, scope: !1374, atomGroup: 5, atomRank: 1)
!1376 = !DILocation(line: 420, column: 9, scope: !1374)
!1377 = !DILocation(line: 420, column: 19, scope: !1374)
!1378 = !DILocation(line: 420, column: 25, scope: !1374, atomGroup: 6, atomRank: 1)
!1379 = !DILocation(line: 421, column: 5, scope: !1374)
!1380 = !DILocation(line: 422, column: 1, scope: !1358, atomGroup: 7, atomRank: 1)
!1381 = distinct !DISubprogram(name: "DemoCam_StartAuto", scope: !91, file: !91, line: 425, type: !324, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1382 = !DILocation(line: 428, column: 53, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1384, file: !91, line: 428, column: 53)
!1384 = distinct !DILexicalBlock(scope: !1381, file: !91, line: 428, column: 5)
!1385 = !DILocation(line: 428, column: 63, scope: !1383)
!1386 = !DILocation(line: 428, column: 53, scope: !1383, atomGroup: 1, atomRank: 2)
!1387 = !DILocation(line: 428, column: 68, scope: !1383, atomGroup: 1, atomRank: 1)
!1388 = !DILocation(line: 428, column: 70, scope: !1383)
!1389 = !DILocation(line: 428, column: 70, scope: !1383, atomGroup: 2, atomRank: 2)
!1390 = !DILocation(line: 428, column: 68, scope: !1383, atomGroup: 2, atomRank: 1)
!1391 = !DILocation(line: 430, column: 9, scope: !1392)
!1392 = distinct !DILexicalBlock(scope: !1381, file: !91, line: 430, column: 9)
!1393 = !DILocation(line: 430, column: 19, scope: !1392)
!1394 = !DILocation(line: 430, column: 24, scope: !1392, atomGroup: 4, atomRank: 2)
!1395 = !DILocation(line: 430, column: 24, scope: !1392, atomGroup: 4, atomRank: 1)
!1396 = !DILocation(line: 431, column: 19, scope: !1397)
!1397 = distinct !DILexicalBlock(scope: !1392, file: !91, line: 430, column: 30)
!1398 = !DILocation(line: 431, column: 25, scope: !1397, atomGroup: 5, atomRank: 1)
!1399 = !DILocation(line: 432, column: 9, scope: !1397)
!1400 = !DILocation(line: 432, column: 19, scope: !1397)
!1401 = !DILocation(line: 432, column: 25, scope: !1397, atomGroup: 6, atomRank: 1)
!1402 = !DILocation(line: 433, column: 5, scope: !1397)
!1403 = !DILocation(line: 434, column: 1, scope: !1381, atomGroup: 7, atomRank: 1)
!1404 = distinct !DISubprogram(name: "DemoCam_StartAutoOnce", scope: !91, file: !91, line: 437, type: !324, scopeLine: 437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1405 = !DILocation(line: 440, column: 53, scope: !1406)
!1406 = distinct !DILexicalBlock(scope: !1407, file: !91, line: 440, column: 53)
!1407 = distinct !DILexicalBlock(scope: !1404, file: !91, line: 440, column: 5)
!1408 = !DILocation(line: 440, column: 63, scope: !1406)
!1409 = !DILocation(line: 440, column: 53, scope: !1406, atomGroup: 1, atomRank: 2)
!1410 = !DILocation(line: 440, column: 68, scope: !1406, atomGroup: 1, atomRank: 1)
!1411 = !DILocation(line: 440, column: 70, scope: !1406)
!1412 = !DILocation(line: 440, column: 70, scope: !1406, atomGroup: 2, atomRank: 2)
!1413 = !DILocation(line: 440, column: 68, scope: !1406, atomGroup: 2, atomRank: 1)
!1414 = !DILocation(line: 442, column: 9, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1404, file: !91, line: 442, column: 9)
!1416 = !DILocation(line: 442, column: 19, scope: !1415)
!1417 = !DILocation(line: 442, column: 24, scope: !1415, atomGroup: 4, atomRank: 2)
!1418 = !DILocation(line: 442, column: 24, scope: !1415, atomGroup: 4, atomRank: 1)
!1419 = !DILocation(line: 443, column: 19, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1415, file: !91, line: 442, column: 30)
!1421 = !DILocation(line: 443, column: 25, scope: !1420, atomGroup: 5, atomRank: 1)
!1422 = !DILocation(line: 444, column: 9, scope: !1420)
!1423 = !DILocation(line: 444, column: 19, scope: !1420)
!1424 = !DILocation(line: 444, column: 25, scope: !1420, atomGroup: 6, atomRank: 1)
!1425 = !DILocation(line: 445, column: 5, scope: !1420)
!1426 = !DILocation(line: 446, column: 1, scope: !1404, atomGroup: 7, atomRank: 1)
!1427 = distinct !DISubprogram(name: "DemoCam_SetObj", scope: !91, file: !91, line: 460, type: !401, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1428, keyInstructions: true)
!1428 = !{!1429}
!1429 = !DILocalVariable(name: "obj", arg: 1, scope: !1427, file: !91, line: 460, type: !349)
!1430 = !DILocation(line: 0, scope: !1427)
!1431 = !DILocation(line: 461, column: 9, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !91, line: 461, column: 9)
!1433 = !DILocation(line: 461, column: 19, scope: !1432)
!1434 = !DILocation(line: 461, column: 24, scope: !1432, atomGroup: 1, atomRank: 2)
!1435 = !DILocation(line: 461, column: 24, scope: !1432, atomGroup: 1, atomRank: 1)
!1436 = !DILocation(line: 462, column: 25, scope: !1437, atomGroup: 2, atomRank: 2)
!1437 = distinct !DILexicalBlock(scope: !1432, file: !91, line: 461, column: 30)
!1438 = !DILocation(line: 462, column: 19, scope: !1437)
!1439 = !DILocation(line: 462, column: 23, scope: !1437, atomGroup: 2, atomRank: 1)
!1440 = !DILocation(line: 463, column: 9, scope: !1437)
!1441 = !DILocation(line: 463, column: 19, scope: !1437)
!1442 = !DILocation(line: 463, column: 23, scope: !1437, atomGroup: 3, atomRank: 1)
!1443 = !DILocation(line: 464, column: 5, scope: !1437)
!1444 = !DILocation(line: 465, column: 1, scope: !1427, atomGroup: 4, atomRank: 1)
!1445 = distinct !DISubprogram(name: "DemoCam_SetChr", scope: !91, file: !91, line: 468, type: !401, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1446, keyInstructions: true)
!1446 = !{!1447}
!1447 = !DILocalVariable(name: "chr", arg: 1, scope: !1445, file: !91, line: 468, type: !349)
!1448 = !DILocation(line: 0, scope: !1445)
!1449 = !DILocation(line: 469, column: 9, scope: !1450)
!1450 = distinct !DILexicalBlock(scope: !1445, file: !91, line: 469, column: 9)
!1451 = !DILocation(line: 469, column: 19, scope: !1450)
!1452 = !DILocation(line: 469, column: 24, scope: !1450, atomGroup: 1, atomRank: 2)
!1453 = !DILocation(line: 469, column: 24, scope: !1450, atomGroup: 1, atomRank: 1)
!1454 = !DILocation(line: 470, column: 25, scope: !1455, atomGroup: 2, atomRank: 2)
!1455 = distinct !DILexicalBlock(scope: !1450, file: !91, line: 469, column: 30)
!1456 = !DILocation(line: 470, column: 19, scope: !1455)
!1457 = !DILocation(line: 470, column: 23, scope: !1455, atomGroup: 2, atomRank: 1)
!1458 = !DILocation(line: 471, column: 9, scope: !1455)
!1459 = !DILocation(line: 471, column: 19, scope: !1455)
!1460 = !DILocation(line: 471, column: 23, scope: !1455, atomGroup: 3, atomRank: 1)
!1461 = !DILocation(line: 472, column: 5, scope: !1455)
!1462 = !DILocation(line: 473, column: 1, scope: !1445, atomGroup: 4, atomRank: 1)
!1463 = distinct !DISubprogram(name: "DemoCam_AddShake", scope: !91, file: !91, line: 476, type: !744, scopeLine: 476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1464, keyInstructions: true)
!1464 = !{!1465}
!1465 = !DILocalVariable(name: "time", arg: 1, scope: !1463, file: !91, line: 476, type: !23)
!1466 = !DILocation(line: 0, scope: !1463)
!1467 = !DILocation(line: 477, column: 19, scope: !1463)
!1468 = !DILocation(line: 477, column: 29, scope: !1463)
!1469 = !DILocation(line: 477, column: 18, scope: !1463)
!1470 = !DILocation(line: 477, column: 5, scope: !1463)
!1471 = !DILocation(line: 478, column: 1, scope: !1463, atomGroup: 1, atomRank: 1)
!1472 = !DISubprogram(name: "CamShake_Add", scope: !93, file: !93, line: 155, type: !1473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{null, !1036, !23, !23}
!1475 = distinct !DISubprogram(name: "DemoCam_GetShakeTime", scope: !91, file: !91, line: 481, type: !693, scopeLine: 481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1476 = !DILocation(line: 482, column: 30, scope: !1475)
!1477 = !DILocation(line: 482, column: 40, scope: !1475)
!1478 = !DILocation(line: 482, column: 29, scope: !1475)
!1479 = !DILocation(line: 482, column: 12, scope: !1475, atomGroup: 1, atomRank: 2)
!1480 = !DILocation(line: 482, column: 5, scope: !1475, atomGroup: 1, atomRank: 1)
!1481 = !DISubprogram(name: "CamShake_GetTime", scope: !93, file: !93, line: 158, type: !1482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1482 = !DISubroutineType(types: !1483)
!1483 = !{!23, !1036}
!1484 = distinct !DISubprogram(name: "DemoCam_SetFixedPose", scope: !91, file: !91, line: 486, type: !1031, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1485, keyInstructions: true)
!1485 = !{!1486, !1487}
!1486 = !DILocalVariable(name: "pos", arg: 1, scope: !1484, file: !91, line: 486, type: !361)
!1487 = !DILocalVariable(name: "rot", arg: 2, scope: !1484, file: !91, line: 486, type: !361)
!1488 = !DILocation(line: 0, scope: !1484)
!1489 = !DILocation(line: 487, column: 9, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1484, file: !91, line: 487, column: 9)
!1491 = !DILocation(line: 487, column: 19, scope: !1490)
!1492 = !DILocation(line: 487, column: 24, scope: !1490, atomGroup: 1, atomRank: 2)
!1493 = !DILocation(line: 487, column: 24, scope: !1490, atomGroup: 1, atomRank: 1)
!1494 = !DILocation(line: 488, column: 19, scope: !1495)
!1495 = distinct !DILexicalBlock(scope: !1490, file: !91, line: 487, column: 30)
!1496 = !DILocation(line: 488, column: 25, scope: !1495)
!1497 = !DILocation(line: 488, column: 25, scope: !1495, atomGroup: 2, atomRank: 2)
!1498 = !DILocation(line: 488, column: 25, scope: !1495, atomGroup: 2, atomRank: 1)
!1499 = !DILocation(line: 490, column: 5, scope: !1484)
!1500 = !DILocation(line: 489, column: 5, scope: !1495)
!1501 = !DILocation(line: 490, column: 15, scope: !1484)
!1502 = !DILocation(line: 490, column: 21, scope: !1484, atomGroup: 3, atomRank: 1)
!1503 = !DILocation(line: 491, column: 16, scope: !1484)
!1504 = !DILocation(line: 491, column: 26, scope: !1484)
!1505 = !DILocation(line: 491, column: 15, scope: !1484)
!1506 = !DILocation(line: 491, column: 5, scope: !1484)
!1507 = !DILocation(line: 492, column: 16, scope: !1484)
!1508 = !DILocation(line: 492, column: 26, scope: !1484)
!1509 = !DILocation(line: 492, column: 15, scope: !1484)
!1510 = !DILocation(line: 492, column: 5, scope: !1484)
!1511 = !DILocation(line: 493, column: 5, scope: !1484)
!1512 = !DILocation(line: 493, column: 24, scope: !1484)
!1513 = !DILocation(line: 493, column: 26, scope: !1484, atomGroup: 4, atomRank: 1)
!1514 = !DILocation(line: 494, column: 5, scope: !1484)
!1515 = !DILocation(line: 494, column: 24, scope: !1484)
!1516 = !DILocation(line: 494, column: 26, scope: !1484, atomGroup: 5, atomRank: 1)
!1517 = !DILocation(line: 495, column: 1, scope: !1484, atomGroup: 6, atomRank: 1)
!1518 = distinct !DISubprogram(name: "DemoCam_GetFixedPose", scope: !91, file: !91, line: 498, type: !1031, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1519, keyInstructions: true)
!1519 = !{!1520, !1521}
!1520 = !DILocalVariable(name: "pos", arg: 1, scope: !1518, file: !91, line: 498, type: !361)
!1521 = !DILocalVariable(name: "rot", arg: 2, scope: !1518, file: !91, line: 498, type: !361)
!1522 = !DILocation(line: 0, scope: !1518)
!1523 = !DILocation(line: 499, column: 21, scope: !1518)
!1524 = !DILocation(line: 499, column: 31, scope: !1518)
!1525 = !DILocation(line: 499, column: 20, scope: !1518)
!1526 = !DILocation(line: 499, column: 5, scope: !1518)
!1527 = !DILocation(line: 500, column: 21, scope: !1518)
!1528 = !DILocation(line: 500, column: 31, scope: !1518)
!1529 = !DILocation(line: 500, column: 20, scope: !1518)
!1530 = !DILocation(line: 500, column: 5, scope: !1518)
!1531 = !DILocation(line: 501, column: 1, scope: !1518, atomGroup: 1, atomRank: 1)
!1532 = distinct !DISubprogram(name: "DemoCam_SetScaleHeight", scope: !91, file: !91, line: 504, type: !482, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1533, keyInstructions: true)
!1533 = !{!1534}
!1534 = !DILocalVariable(name: "on", arg: 1, scope: !1532, file: !91, line: 504, type: !11)
!1535 = !DILocation(line: 0, scope: !1532)
!1536 = !DILocation(line: 505, column: 5, scope: !1532)
!1537 = !DILocation(line: 505, column: 15, scope: !1532)
!1538 = !DILocation(line: 505, column: 27, scope: !1532, atomGroup: 1, atomRank: 1)
!1539 = !DILocation(line: 506, column: 1, scope: !1532, atomGroup: 2, atomRank: 1)
!1540 = distinct !DISubprogram(name: "DemoCam_ClearFixed", scope: !91, file: !91, line: 509, type: !324, scopeLine: 509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1541 = !DILocation(line: 510, column: 5, scope: !1540)
!1542 = !DILocation(line: 510, column: 15, scope: !1540)
!1543 = !DILocation(line: 510, column: 21, scope: !1540, atomGroup: 1, atomRank: 1)
!1544 = !DILocation(line: 511, column: 1, scope: !1540, atomGroup: 2, atomRank: 1)
!1545 = distinct !DISubprogram(name: "DemoCam_IsFixed", scope: !91, file: !91, line: 514, type: !509, scopeLine: 514, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1546 = !DILocation(line: 515, column: 12, scope: !1545)
!1547 = !DILocation(line: 515, column: 22, scope: !1545)
!1548 = !DILocation(line: 515, column: 22, scope: !1545, atomGroup: 1, atomRank: 2)
!1549 = !DILocation(line: 515, column: 5, scope: !1545, atomGroup: 1, atomRank: 1)
!1550 = distinct !DISubprogram(name: "DemoCam_PlayObjAnim", scope: !91, file: !91, line: 519, type: !1551, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1553, keyInstructions: true)
!1551 = !DISubroutineType(types: !1552)
!1552 = !{null, !11, !11}
!1553 = !{!1554, !1555, !1556, !1557}
!1554 = !DILocalVariable(name: "objId", arg: 1, scope: !1550, file: !91, line: 519, type: !11)
!1555 = !DILocalVariable(name: "idx", arg: 2, scope: !1550, file: !91, line: 519, type: !11)
!1556 = !DILocalVariable(name: "obj", scope: !1550, file: !91, line: 520, type: !34)
!1557 = !DILocalVariable(name: "anim", scope: !1550, file: !91, line: 521, type: !75)
!1558 = !DILocation(line: 0, scope: !1550)
!1559 = !DILocation(line: 520, column: 31, scope: !1550, atomGroup: 1, atomRank: 3)
!1560 = !DILocation(line: 520, column: 31, scope: !1550, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 521, column: 41, scope: !1550)
!1562 = !DILocation(line: 521, column: 41, scope: !1550, atomGroup: 2, atomRank: 2)
!1563 = !DILocation(line: 523, column: 14, scope: !1564, atomGroup: 3, atomRank: 2)
!1564 = distinct !DILexicalBlock(scope: !1550, file: !91, line: 523, column: 9)
!1565 = !DILocation(line: 523, column: 14, scope: !1564, atomGroup: 3, atomRank: 1)
!1566 = !DILocation(line: 524, column: 25, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1564, file: !91, line: 523, column: 20)
!1568 = !DILocation(line: 524, column: 9, scope: !1567)
!1569 = !DILocation(line: 0, scope: !1427, inlinedAt: !1570)
!1570 = distinct !DILocation(line: 525, column: 9, scope: !1567)
!1571 = !DILocation(line: 461, column: 9, scope: !1432, inlinedAt: !1570)
!1572 = !DILocation(line: 461, column: 19, scope: !1432, inlinedAt: !1570)
!1573 = !DILocation(line: 461, column: 24, scope: !1432, inlinedAt: !1570, atomGroup: 1, atomRank: 2)
!1574 = !DILocation(line: 461, column: 24, scope: !1432, inlinedAt: !1570, atomGroup: 1, atomRank: 1)
!1575 = !DILocation(line: 462, column: 19, scope: !1437, inlinedAt: !1570)
!1576 = !DILocation(line: 462, column: 23, scope: !1437, inlinedAt: !1570, atomGroup: 2, atomRank: 1)
!1577 = !DILocation(line: 463, column: 9, scope: !1437, inlinedAt: !1570)
!1578 = !DILocation(line: 463, column: 19, scope: !1437, inlinedAt: !1570)
!1579 = !DILocation(line: 463, column: 23, scope: !1437, inlinedAt: !1570, atomGroup: 3, atomRank: 1)
!1580 = !DILocation(line: 373, column: 9, scope: !752, inlinedAt: !1581)
!1581 = distinct !DILocation(line: 526, column: 9, scope: !1567)
!1582 = !DILocation(line: 373, column: 19, scope: !752, inlinedAt: !1581)
!1583 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1581, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 0, scope: !743, inlinedAt: !1581)
!1585 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1581, atomGroup: 1, atomRank: 1)
!1586 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !1581)
!1587 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !1581, atomGroup: 2, atomRank: 1)
!1588 = !DILocation(line: 0, scope: !750, inlinedAt: !1581)
!1589 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !1581)
!1590 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !1581)
!1591 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !1581, atomGroup: 5, atomRank: 1)
!1592 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1593)
!1593 = distinct !DILocation(line: 527, column: 9, scope: !1567)
!1594 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !1581)
!1595 = !DILocation(line: 428, column: 63, scope: !1383, inlinedAt: !1593)
!1596 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1593, atomGroup: 1, atomRank: 2)
!1597 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1593, atomGroup: 1, atomRank: 1)
!1598 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1593)
!1599 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1593, atomGroup: 2, atomRank: 2)
!1600 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1593, atomGroup: 2, atomRank: 1)
!1601 = !DILocation(line: 430, column: 9, scope: !1392, inlinedAt: !1593)
!1602 = !DILocation(line: 430, column: 19, scope: !1392, inlinedAt: !1593)
!1603 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1593, atomGroup: 4, atomRank: 2)
!1604 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1593, atomGroup: 4, atomRank: 1)
!1605 = !DILocation(line: 431, column: 19, scope: !1397, inlinedAt: !1593)
!1606 = !DILocation(line: 431, column: 25, scope: !1397, inlinedAt: !1593, atomGroup: 5, atomRank: 1)
!1607 = !DILocation(line: 432, column: 9, scope: !1397, inlinedAt: !1593)
!1608 = !DILocation(line: 432, column: 19, scope: !1397, inlinedAt: !1593)
!1609 = !DILocation(line: 432, column: 25, scope: !1397, inlinedAt: !1593, atomGroup: 6, atomRank: 1)
!1610 = !DILocation(line: 433, column: 5, scope: !1397, inlinedAt: !1593)
!1611 = !DILocation(line: 529, column: 1, scope: !1550, atomGroup: 4, atomRank: 1)
!1612 = !DISubprogram(name: "BtlObj_Get", scope: !91, file: !91, line: 22, type: !1613, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1613 = !DISubroutineType(types: !1614)
!1614 = !{!349, !11}
!1615 = distinct !DISubprogram(name: "DemoCam_PlayCharAnim0", scope: !91, file: !91, line: 532, type: !482, scopeLine: 532, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1616, keyInstructions: true)
!1616 = !{!1617, !1618, !1619}
!1617 = !DILocalVariable(name: "objId", arg: 1, scope: !1615, file: !91, line: 532, type: !11)
!1618 = !DILocalVariable(name: "obj", scope: !1615, file: !91, line: 533, type: !34)
!1619 = !DILocalVariable(name: "anim", scope: !1615, file: !91, line: 534, type: !75)
!1620 = !DILocation(line: 0, scope: !1615)
!1621 = !DILocation(line: 533, column: 31, scope: !1615, atomGroup: 1, atomRank: 3)
!1622 = !DILocation(line: 533, column: 31, scope: !1615, atomGroup: 1, atomRank: 2)
!1623 = !DILocation(line: 534, column: 41, scope: !1615)
!1624 = !DILocation(line: 534, column: 41, scope: !1615, atomGroup: 2, atomRank: 2)
!1625 = !DILocation(line: 536, column: 14, scope: !1626, atomGroup: 3, atomRank: 2)
!1626 = distinct !DILexicalBlock(scope: !1615, file: !91, line: 536, column: 9)
!1627 = !DILocation(line: 536, column: 14, scope: !1626, atomGroup: 3, atomRank: 1)
!1628 = !DILocation(line: 537, column: 25, scope: !1629)
!1629 = distinct !DILexicalBlock(scope: !1626, file: !91, line: 536, column: 20)
!1630 = !DILocation(line: 537, column: 9, scope: !1629)
!1631 = !DILocation(line: 0, scope: !1445, inlinedAt: !1632)
!1632 = distinct !DILocation(line: 538, column: 9, scope: !1629)
!1633 = !DILocation(line: 469, column: 9, scope: !1450, inlinedAt: !1632)
!1634 = !DILocation(line: 469, column: 19, scope: !1450, inlinedAt: !1632)
!1635 = !DILocation(line: 469, column: 24, scope: !1450, inlinedAt: !1632, atomGroup: 1, atomRank: 2)
!1636 = !DILocation(line: 469, column: 24, scope: !1450, inlinedAt: !1632, atomGroup: 1, atomRank: 1)
!1637 = !DILocation(line: 470, column: 19, scope: !1455, inlinedAt: !1632)
!1638 = !DILocation(line: 470, column: 23, scope: !1455, inlinedAt: !1632, atomGroup: 2, atomRank: 1)
!1639 = !DILocation(line: 471, column: 9, scope: !1455, inlinedAt: !1632)
!1640 = !DILocation(line: 471, column: 19, scope: !1455, inlinedAt: !1632)
!1641 = !DILocation(line: 471, column: 23, scope: !1455, inlinedAt: !1632, atomGroup: 3, atomRank: 1)
!1642 = !DILocation(line: 373, column: 9, scope: !752, inlinedAt: !1643)
!1643 = distinct !DILocation(line: 539, column: 9, scope: !1629)
!1644 = !DILocation(line: 373, column: 19, scope: !752, inlinedAt: !1643)
!1645 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1643, atomGroup: 1, atomRank: 2)
!1646 = !DILocation(line: 0, scope: !743, inlinedAt: !1643)
!1647 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1643, atomGroup: 1, atomRank: 1)
!1648 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !1643)
!1649 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !1643, atomGroup: 2, atomRank: 1)
!1650 = !DILocation(line: 0, scope: !750, inlinedAt: !1643)
!1651 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !1643)
!1652 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !1643)
!1653 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !1643, atomGroup: 5, atomRank: 1)
!1654 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1655)
!1655 = distinct !DILocation(line: 540, column: 9, scope: !1629)
!1656 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !1643)
!1657 = !DILocation(line: 428, column: 63, scope: !1383, inlinedAt: !1655)
!1658 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1655, atomGroup: 1, atomRank: 2)
!1659 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1655, atomGroup: 1, atomRank: 1)
!1660 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1655)
!1661 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1655, atomGroup: 2, atomRank: 2)
!1662 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1655, atomGroup: 2, atomRank: 1)
!1663 = !DILocation(line: 430, column: 9, scope: !1392, inlinedAt: !1655)
!1664 = !DILocation(line: 430, column: 19, scope: !1392, inlinedAt: !1655)
!1665 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1655, atomGroup: 4, atomRank: 2)
!1666 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1655, atomGroup: 4, atomRank: 1)
!1667 = !DILocation(line: 431, column: 19, scope: !1397, inlinedAt: !1655)
!1668 = !DILocation(line: 431, column: 25, scope: !1397, inlinedAt: !1655, atomGroup: 5, atomRank: 1)
!1669 = !DILocation(line: 432, column: 9, scope: !1397, inlinedAt: !1655)
!1670 = !DILocation(line: 432, column: 19, scope: !1397, inlinedAt: !1655)
!1671 = !DILocation(line: 432, column: 25, scope: !1397, inlinedAt: !1655, atomGroup: 6, atomRank: 1)
!1672 = !DILocation(line: 433, column: 5, scope: !1397, inlinedAt: !1655)
!1673 = !DILocation(line: 542, column: 1, scope: !1615, atomGroup: 4, atomRank: 1)
!1674 = distinct !DISubprogram(name: "DemoCam_PlayCharAnim1", scope: !91, file: !91, line: 545, type: !482, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1675, keyInstructions: true)
!1675 = !{!1676, !1677, !1678}
!1676 = !DILocalVariable(name: "objId", arg: 1, scope: !1674, file: !91, line: 545, type: !11)
!1677 = !DILocalVariable(name: "obj", scope: !1674, file: !91, line: 546, type: !34)
!1678 = !DILocalVariable(name: "anim", scope: !1674, file: !91, line: 547, type: !75)
!1679 = !DILocation(line: 0, scope: !1674)
!1680 = !DILocation(line: 546, column: 31, scope: !1674, atomGroup: 1, atomRank: 3)
!1681 = !DILocation(line: 546, column: 31, scope: !1674, atomGroup: 1, atomRank: 2)
!1682 = !DILocation(line: 547, column: 41, scope: !1674)
!1683 = !DILocation(line: 547, column: 41, scope: !1674, atomGroup: 2, atomRank: 2)
!1684 = !DILocation(line: 549, column: 14, scope: !1685, atomGroup: 3, atomRank: 2)
!1685 = distinct !DILexicalBlock(scope: !1674, file: !91, line: 549, column: 9)
!1686 = !DILocation(line: 549, column: 14, scope: !1685, atomGroup: 3, atomRank: 1)
!1687 = !DILocation(line: 550, column: 25, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1685, file: !91, line: 549, column: 20)
!1689 = !DILocation(line: 550, column: 9, scope: !1688)
!1690 = !DILocation(line: 0, scope: !1445, inlinedAt: !1691)
!1691 = distinct !DILocation(line: 551, column: 9, scope: !1688)
!1692 = !DILocation(line: 469, column: 9, scope: !1450, inlinedAt: !1691)
!1693 = !DILocation(line: 469, column: 19, scope: !1450, inlinedAt: !1691)
!1694 = !DILocation(line: 469, column: 24, scope: !1450, inlinedAt: !1691, atomGroup: 1, atomRank: 2)
!1695 = !DILocation(line: 469, column: 24, scope: !1450, inlinedAt: !1691, atomGroup: 1, atomRank: 1)
!1696 = !DILocation(line: 470, column: 19, scope: !1455, inlinedAt: !1691)
!1697 = !DILocation(line: 470, column: 23, scope: !1455, inlinedAt: !1691, atomGroup: 2, atomRank: 1)
!1698 = !DILocation(line: 471, column: 9, scope: !1455, inlinedAt: !1691)
!1699 = !DILocation(line: 471, column: 19, scope: !1455, inlinedAt: !1691)
!1700 = !DILocation(line: 471, column: 23, scope: !1455, inlinedAt: !1691, atomGroup: 3, atomRank: 1)
!1701 = !DILocation(line: 373, column: 9, scope: !752, inlinedAt: !1702)
!1702 = distinct !DILocation(line: 552, column: 9, scope: !1688)
!1703 = !DILocation(line: 373, column: 19, scope: !752, inlinedAt: !1702)
!1704 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1702, atomGroup: 1, atomRank: 2)
!1705 = !DILocation(line: 0, scope: !743, inlinedAt: !1702)
!1706 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1702, atomGroup: 1, atomRank: 1)
!1707 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !1702)
!1708 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !1702, atomGroup: 2, atomRank: 1)
!1709 = !DILocation(line: 0, scope: !750, inlinedAt: !1702)
!1710 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !1702)
!1711 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !1702)
!1712 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !1702, atomGroup: 5, atomRank: 1)
!1713 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1714)
!1714 = distinct !DILocation(line: 553, column: 9, scope: !1688)
!1715 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !1702)
!1716 = !DILocation(line: 428, column: 63, scope: !1383, inlinedAt: !1714)
!1717 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1714, atomGroup: 1, atomRank: 2)
!1718 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1714, atomGroup: 1, atomRank: 1)
!1719 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1714)
!1720 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1714, atomGroup: 2, atomRank: 2)
!1721 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1714, atomGroup: 2, atomRank: 1)
!1722 = !DILocation(line: 430, column: 9, scope: !1392, inlinedAt: !1714)
!1723 = !DILocation(line: 430, column: 19, scope: !1392, inlinedAt: !1714)
!1724 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1714, atomGroup: 4, atomRank: 2)
!1725 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1714, atomGroup: 4, atomRank: 1)
!1726 = !DILocation(line: 431, column: 19, scope: !1397, inlinedAt: !1714)
!1727 = !DILocation(line: 431, column: 25, scope: !1397, inlinedAt: !1714, atomGroup: 5, atomRank: 1)
!1728 = !DILocation(line: 432, column: 9, scope: !1397, inlinedAt: !1714)
!1729 = !DILocation(line: 432, column: 19, scope: !1397, inlinedAt: !1714)
!1730 = !DILocation(line: 432, column: 25, scope: !1397, inlinedAt: !1714, atomGroup: 6, atomRank: 1)
!1731 = !DILocation(line: 433, column: 5, scope: !1397, inlinedAt: !1714)
!1732 = !DILocation(line: 555, column: 1, scope: !1674, atomGroup: 4, atomRank: 1)
!1733 = distinct !DISubprogram(name: "DemoCam_PlayCharAnim2", scope: !91, file: !91, line: 558, type: !482, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1734, keyInstructions: true)
!1734 = !{!1735, !1736, !1737}
!1735 = !DILocalVariable(name: "objId", arg: 1, scope: !1733, file: !91, line: 558, type: !11)
!1736 = !DILocalVariable(name: "obj", scope: !1733, file: !91, line: 559, type: !34)
!1737 = !DILocalVariable(name: "anim", scope: !1733, file: !91, line: 560, type: !75)
!1738 = !DILocation(line: 0, scope: !1733)
!1739 = !DILocation(line: 559, column: 31, scope: !1733, atomGroup: 1, atomRank: 3)
!1740 = !DILocation(line: 559, column: 31, scope: !1733, atomGroup: 1, atomRank: 2)
!1741 = !DILocation(line: 560, column: 41, scope: !1733)
!1742 = !DILocation(line: 560, column: 41, scope: !1733, atomGroup: 2, atomRank: 2)
!1743 = !DILocation(line: 562, column: 14, scope: !1744, atomGroup: 3, atomRank: 2)
!1744 = distinct !DILexicalBlock(scope: !1733, file: !91, line: 562, column: 9)
!1745 = !DILocation(line: 562, column: 14, scope: !1744, atomGroup: 3, atomRank: 1)
!1746 = !DILocation(line: 563, column: 25, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1744, file: !91, line: 562, column: 20)
!1748 = !DILocation(line: 563, column: 9, scope: !1747)
!1749 = !DILocation(line: 0, scope: !1427, inlinedAt: !1750)
!1750 = distinct !DILocation(line: 564, column: 9, scope: !1747)
!1751 = !DILocation(line: 461, column: 9, scope: !1432, inlinedAt: !1750)
!1752 = !DILocation(line: 461, column: 19, scope: !1432, inlinedAt: !1750)
!1753 = !DILocation(line: 461, column: 24, scope: !1432, inlinedAt: !1750, atomGroup: 1, atomRank: 2)
!1754 = !DILocation(line: 461, column: 24, scope: !1432, inlinedAt: !1750, atomGroup: 1, atomRank: 1)
!1755 = !DILocation(line: 462, column: 19, scope: !1437, inlinedAt: !1750)
!1756 = !DILocation(line: 462, column: 23, scope: !1437, inlinedAt: !1750, atomGroup: 2, atomRank: 1)
!1757 = !DILocation(line: 463, column: 9, scope: !1437, inlinedAt: !1750)
!1758 = !DILocation(line: 463, column: 19, scope: !1437, inlinedAt: !1750)
!1759 = !DILocation(line: 463, column: 23, scope: !1437, inlinedAt: !1750, atomGroup: 3, atomRank: 1)
!1760 = !DILocation(line: 373, column: 9, scope: !752, inlinedAt: !1761)
!1761 = distinct !DILocation(line: 565, column: 9, scope: !1747)
!1762 = !DILocation(line: 373, column: 19, scope: !752, inlinedAt: !1761)
!1763 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1761, atomGroup: 1, atomRank: 2)
!1764 = !DILocation(line: 0, scope: !743, inlinedAt: !1761)
!1765 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1761, atomGroup: 1, atomRank: 1)
!1766 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !1761)
!1767 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !1761, atomGroup: 2, atomRank: 1)
!1768 = !DILocation(line: 0, scope: !750, inlinedAt: !1761)
!1769 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !1761)
!1770 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !1761)
!1771 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !1761, atomGroup: 5, atomRank: 1)
!1772 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1773)
!1773 = distinct !DILocation(line: 566, column: 9, scope: !1747)
!1774 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !1761)
!1775 = !DILocation(line: 428, column: 63, scope: !1383, inlinedAt: !1773)
!1776 = !DILocation(line: 428, column: 53, scope: !1383, inlinedAt: !1773, atomGroup: 1, atomRank: 2)
!1777 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1773, atomGroup: 1, atomRank: 1)
!1778 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1773)
!1779 = !DILocation(line: 428, column: 70, scope: !1383, inlinedAt: !1773, atomGroup: 2, atomRank: 2)
!1780 = !DILocation(line: 428, column: 68, scope: !1383, inlinedAt: !1773, atomGroup: 2, atomRank: 1)
!1781 = !DILocation(line: 430, column: 9, scope: !1392, inlinedAt: !1773)
!1782 = !DILocation(line: 430, column: 19, scope: !1392, inlinedAt: !1773)
!1783 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1773, atomGroup: 4, atomRank: 2)
!1784 = !DILocation(line: 430, column: 24, scope: !1392, inlinedAt: !1773, atomGroup: 4, atomRank: 1)
!1785 = !DILocation(line: 431, column: 19, scope: !1397, inlinedAt: !1773)
!1786 = !DILocation(line: 431, column: 25, scope: !1397, inlinedAt: !1773, atomGroup: 5, atomRank: 1)
!1787 = !DILocation(line: 432, column: 9, scope: !1397, inlinedAt: !1773)
!1788 = !DILocation(line: 432, column: 19, scope: !1397, inlinedAt: !1773)
!1789 = !DILocation(line: 432, column: 25, scope: !1397, inlinedAt: !1773, atomGroup: 6, atomRank: 1)
!1790 = !DILocation(line: 433, column: 5, scope: !1397, inlinedAt: !1773)
!1791 = !DILocation(line: 568, column: 1, scope: !1733, atomGroup: 4, atomRank: 1)
!1792 = distinct !DISubprogram(name: "DemoCam_PlayStageAnim", scope: !91, file: !91, line: 571, type: !1793, scopeLine: 571, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1795, keyInstructions: true)
!1793 = !DISubroutineType(types: !1794)
!1794 = !{!11, !11}
!1795 = !{!1796, !1797}
!1796 = !DILocalVariable(name: "idx", arg: 1, scope: !1792, file: !91, line: 571, type: !11)
!1797 = !DILocalVariable(name: "anim", scope: !1792, file: !91, line: 572, type: !75)
!1798 = !DILocation(line: 0, scope: !1792)
!1799 = !DILocation(line: 572, column: 41, scope: !1792, atomGroup: 1, atomRank: 3)
!1800 = !DILocation(line: 572, column: 41, scope: !1792, atomGroup: 1, atomRank: 2)
!1801 = !DILocation(line: 574, column: 14, scope: !1802, atomGroup: 2, atomRank: 2)
!1802 = distinct !DILexicalBlock(scope: !1792, file: !91, line: 574, column: 9)
!1803 = !DILocation(line: 574, column: 14, scope: !1802, atomGroup: 2, atomRank: 1)
!1804 = !DILocation(line: 575, column: 9, scope: !1805)
!1805 = distinct !DILexicalBlock(scope: !1802, file: !91, line: 574, column: 20)
!1806 = !DILocation(line: 0, scope: !743, inlinedAt: !1807)
!1807 = distinct !DILocation(line: 576, column: 9, scope: !1805)
!1808 = !DILocation(line: 373, column: 9, scope: !752, inlinedAt: !1807)
!1809 = !DILocation(line: 373, column: 19, scope: !752, inlinedAt: !1807)
!1810 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1807, atomGroup: 1, atomRank: 2)
!1811 = !DILocation(line: 373, column: 24, scope: !752, inlinedAt: !1807, atomGroup: 1, atomRank: 1)
!1812 = !DILocation(line: 374, column: 25, scope: !750, inlinedAt: !1807)
!1813 = !DILocation(line: 374, column: 13, scope: !750, inlinedAt: !1807, atomGroup: 2, atomRank: 1)
!1814 = !DILocation(line: 0, scope: !750, inlinedAt: !1807)
!1815 = !DILocation(line: 379, column: 9, scope: !751, inlinedAt: !1807)
!1816 = !DILocation(line: 379, column: 19, scope: !751, inlinedAt: !1807)
!1817 = !DILocation(line: 379, column: 24, scope: !751, inlinedAt: !1807, atomGroup: 5, atomRank: 1)
!1818 = !DILocation(line: 440, column: 53, scope: !1406, inlinedAt: !1819)
!1819 = distinct !DILocation(line: 577, column: 9, scope: !1805)
!1820 = !DILocation(line: 380, column: 5, scope: !751, inlinedAt: !1807)
!1821 = !DILocation(line: 440, column: 63, scope: !1406, inlinedAt: !1819)
!1822 = !DILocation(line: 440, column: 53, scope: !1406, inlinedAt: !1819, atomGroup: 1, atomRank: 2)
!1823 = !DILocation(line: 440, column: 68, scope: !1406, inlinedAt: !1819, atomGroup: 1, atomRank: 1)
!1824 = !DILocation(line: 440, column: 70, scope: !1406, inlinedAt: !1819)
!1825 = !DILocation(line: 440, column: 70, scope: !1406, inlinedAt: !1819, atomGroup: 2, atomRank: 2)
!1826 = !DILocation(line: 440, column: 68, scope: !1406, inlinedAt: !1819, atomGroup: 2, atomRank: 1)
!1827 = !DILocation(line: 442, column: 9, scope: !1415, inlinedAt: !1819)
!1828 = !DILocation(line: 442, column: 19, scope: !1415, inlinedAt: !1819)
!1829 = !DILocation(line: 442, column: 24, scope: !1415, inlinedAt: !1819, atomGroup: 4, atomRank: 2)
!1830 = !DILocation(line: 442, column: 24, scope: !1415, inlinedAt: !1819, atomGroup: 4, atomRank: 1)
!1831 = !DILocation(line: 443, column: 19, scope: !1420, inlinedAt: !1819)
!1832 = !DILocation(line: 443, column: 25, scope: !1420, inlinedAt: !1819, atomGroup: 5, atomRank: 1)
!1833 = !DILocation(line: 444, column: 9, scope: !1420, inlinedAt: !1819)
!1834 = !DILocation(line: 444, column: 19, scope: !1420, inlinedAt: !1819)
!1835 = !DILocation(line: 444, column: 25, scope: !1420, inlinedAt: !1819, atomGroup: 6, atomRank: 1)
!1836 = !DILocation(line: 445, column: 5, scope: !1420, inlinedAt: !1819)
!1837 = !DILocation(line: 581, column: 1, scope: !1792, atomGroup: 5, atomRank: 1)
!1838 = !DISubprogram(name: "BtlStage_GetFileMember", scope: !91, file: !91, line: 27, type: !1839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1839 = !DISubroutineType(types: !1840)
!1840 = !{!134, !11}
!1841 = distinct !DISubprogram(name: "SpaceWish_ApplyCamera", scope: !91, file: !91, line: 584, type: !1842, scopeLine: 584, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1844, keyInstructions: true)
!1842 = !DISubroutineType(types: !1843)
!1843 = !{null, !24, !24, !24, !24, !24}
!1844 = !{!1845, !1846, !1847, !1848, !1849, !1850, !1852, !1853, !1854, !1855, !1856}
!1845 = !DILocalVariable(name: "x", arg: 1, scope: !1841, file: !91, line: 584, type: !24)
!1846 = !DILocalVariable(name: "y", arg: 2, scope: !1841, file: !91, line: 584, type: !24)
!1847 = !DILocalVariable(name: "z", arg: 3, scope: !1841, file: !91, line: 584, type: !24)
!1848 = !DILocalVariable(name: "pitch", arg: 4, scope: !1841, file: !91, line: 584, type: !24)
!1849 = !DILocalVariable(name: "yaw", arg: 5, scope: !1841, file: !91, line: 584, type: !24)
!1850 = !DILocalVariable(name: "view", scope: !1841, file: !91, line: 585, type: !1851)
!1851 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!1852 = !DILocalVariable(name: "eye", scope: !1841, file: !91, line: 586, type: !67)
!1853 = !DILocalVariable(name: "rot", scope: !1841, file: !91, line: 586, type: !67)
!1854 = !DILocalVariable(name: "row", scope: !1841, file: !91, line: 587, type: !13)
!1855 = !DILocalVariable(name: "aspect", scope: !1841, file: !91, line: 587, type: !13)
!1856 = !DILocalVariable(name: "horizontal", scope: !1841, file: !91, line: 588, type: !24)
!1857 = distinct !DIAssignID()
!1858 = !DILocation(line: 0, scope: !1841)
!1859 = distinct !DIAssignID()
!1860 = !DILocation(line: 585, column: 33, scope: !1841)
!1861 = !DILocation(line: 586, column: 5, scope: !1841)
!1862 = !DILocation(line: 586, column: 14, scope: !1841, atomGroup: 2, atomRank: 1)
!1863 = distinct !DIAssignID()
!1864 = !DILocation(line: 586, column: 14, scope: !1841)
!1865 = distinct !DIAssignID()
!1866 = distinct !DIAssignID()
!1867 = distinct !DIAssignID()
!1868 = !DILocation(line: 586, column: 29, scope: !1841, atomGroup: 3, atomRank: 1)
!1869 = distinct !DIAssignID()
!1870 = !DILocation(line: 586, column: 29, scope: !1841)
!1871 = distinct !DIAssignID()
!1872 = distinct !DIAssignID()
!1873 = distinct !DIAssignID()
!1874 = !DILocation(line: 587, column: 21, scope: !1841, atomGroup: 4, atomRank: 2)
!1875 = !DILocation(line: 588, column: 28, scope: !1841, atomGroup: 6, atomRank: 2)
!1876 = !DILocation(line: 588, column: 22, scope: !1841, atomGroup: 6, atomRank: 1)
!1877 = !DILocation(line: 588, column: 47, scope: !1841)
!1878 = !DILocation(line: 588, column: 46, scope: !1841)
!1879 = !DILocation(line: 588, column: 22, scope: !1841)
!1880 = !DILocation(line: 588, column: 22, scope: !1841, atomGroup: 5, atomRank: 2)
!1881 = !DILocation(line: 589, column: 23, scope: !1841)
!1882 = !DILocation(line: 589, column: 48, scope: !1841)
!1883 = !DILocation(line: 589, column: 41, scope: !1841)
!1884 = !DILocation(line: 589, column: 5, scope: !1841)
!1885 = !DILocation(line: 592, column: 35, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1887, file: !91, line: 591, column: 30)
!1887 = distinct !DILexicalBlock(scope: !1841, file: !91, line: 591, column: 5)
!1888 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 10, atomRank: 2)
!1889 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 10, atomRank: 1)
!1890 = !DILocation(line: 593, column: 36, scope: !1886)
!1891 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 11, atomRank: 2)
!1892 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 11, atomRank: 1)
!1893 = !DILocation(line: 592, column: 9, scope: !1886)
!1894 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 111, atomRank: 2)
!1895 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 111, atomRank: 1)
!1896 = !DILocation(line: 593, column: 9, scope: !1886)
!1897 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 112, atomRank: 2)
!1898 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 112, atomRank: 1)
!1899 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 116, atomRank: 2)
!1900 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 116, atomRank: 1)
!1901 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 117, atomRank: 2)
!1902 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 117, atomRank: 1)
!1903 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 121, atomRank: 2)
!1904 = !DILocation(line: 592, column: 35, scope: !1886, atomGroup: 121, atomRank: 1)
!1905 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 122, atomRank: 2)
!1906 = !DILocation(line: 593, column: 36, scope: !1886, atomGroup: 122, atomRank: 1)
!1907 = !DILocation(line: 595, column: 5, scope: !1841)
!1908 = !DILocation(line: 596, column: 5, scope: !1841)
!1909 = !DILocation(line: 597, column: 1, scope: !1841)
!1910 = !DILocation(line: 597, column: 1, scope: !1841, atomGroup: 14, atomRank: 1)
!1911 = !DISubprogram(name: "Port_PageAspectMilli", scope: !91, file: !91, line: 583, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1912 = !DISubprogram(name: "PortStages_ImportedArena", scope: !91, file: !91, line: 171, type: !1913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1913 = !DISubroutineType(types: !1914)
!1914 = !{!13, !13}
!1915 = !DISubprogram(name: "Battle_GetStage", scope: !91, file: !91, line: 171, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
