; ModuleID = '/src/src/battle/stg_d.c'
source_filename = "/src/src/battle/stg_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.RigidSphere = type { %struct.Vec4, float, float, i64 }
%struct.Vec4 = type { float, float, float, float }
%struct.StgRigidTri = type { [3 x %struct.Vec4], %struct.Vec4 }
%struct.StgRigidNode = type { i32, i32, float, i32, %struct.RigidBody, i32, [3 x i32] }
%struct.RigidBody = type { i32, i32, float, i32, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Mtx44, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, i32, [2 x i32], %struct.Vec4, %struct.Mtx44, float, [140 x i8], %struct.RigidSphere, %struct.RigidSphere, i64, float, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gStgRigid = external local_unnamed_addr global i32, align 4
@gStgRigidRestitution = external local_unnamed_addr global float, align 4
@gStgRigidFriction = external local_unnamed_addr global float, align 4
@gStgRigidDensity = external local_unnamed_addr global float, align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @StgRigidList_Last(ptr addrspace(271) noundef readonly captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #0 !dbg !45 {
    #dbg_value(ptr addrspace(271) %0, !119, !DIExpression(), !123)
    #dbg_value(ptr addrspace(271) null, !122, !DIExpression(), !123)
    #dbg_value(ptr addrspace(271) poison, !120, !DIExpression(), !123)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !124
  br i1 %2, label %8, label %3, !dbg !125

3:                                                ; preds = %1, %3
  %4 = phi ptr addrspace(271) [ %6, %3 ], [ %0, %1 ]
    #dbg_value(ptr addrspace(271) %4, !122, !DIExpression(), !123)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !126
    #dbg_value(ptr addrspace(271) %5, !120, !DIExpression(), !123)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !128
    #dbg_value(ptr addrspace(271) poison, !120, !DIExpression(), !123)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !129
  br i1 %7, label %8, label %3, !dbg !130, !llvm.loop !131

8:                                                ; preds = %3, %1
  %9 = phi ptr addrspace(271) [ null, %1 ], [ %4, %3 ], !dbg !123
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !133
  ret ptr %10, !dbg !134
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @StgRigid_Find(i32 noundef %0) local_unnamed_addr #0 !dbg !135 {
    #dbg_value(i32 %0, !139, !DIExpression(), !143)
  %2 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !144
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 73732, !dbg !145
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !143)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !143)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !143
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !146
  br i1 %5, label %17, label %6, !dbg !147

6:                                                ; preds = %1, %13
  %7 = phi ptr addrspace(271) [ %15, %13 ], [ %4, %1 ]
    #dbg_value(ptr addrspace(271) %7, !142, !DIExpression(), !143)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !148
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !148
  %10 = icmp eq i32 %9, %0, !dbg !151
  br i1 %10, label %11, label %13, !dbg !152

11:                                               ; preds = %6
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !153
  br label %17, !dbg !155

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !156
    #dbg_value(ptr addrspace(271) %14, !141, !DIExpression(), !143)
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !143
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !143)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !157
  br i1 %16, label %17, label %6, !dbg !158, !llvm.loop !159

17:                                               ; preds = %13, %1, %11
  %18 = phi ptr [ %12, %11 ], [ null, %1 ], [ null, %13 ], !dbg !143
  ret ptr %18, !dbg !162
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_ClampToStage(ptr noundef %0) local_unnamed_addr #2 !dbg !163 {
    #dbg_value(ptr %0, !168, !DIExpression(), !175)
    #dbg_value(float 0.000000e+00, !169, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !175)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !176
  %3 = load float, ptr %2, align 8, !dbg !177
    #dbg_value(float %3, !169, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !175)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !178
  %5 = load float, ptr %4, align 8, !dbg !179
    #dbg_value(float %5, !169, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !175)
  %6 = fmul float %3, %3, !dbg !180
  %7 = fmul float %5, %5, !dbg !181
  %8 = fadd float %6, %7, !dbg !182
  %9 = tail call float @Port_sqrtf(float noundef %8) #7, !dbg !183
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !184
  %11 = load float, ptr %10, align 8, !dbg !184
  %12 = fadd float %9, %11, !dbg !185
    #dbg_value(float %12, !170, !DIExpression(), !175)
  %13 = tail call float @BtlStage_GetInnerRadius() #7, !dbg !186
    #dbg_value(float %13, !171, !DIExpression(), !175)
  %14 = fcmp olt float %13, %12, !dbg !187
  br i1 %14, label %15, label %39, !dbg !188

15:                                               ; preds = %1
  %16 = fdiv float %13, %12, !dbg !189
    #dbg_value(float %16, !172, !DIExpression(), !190)
  %17 = load float, ptr %2, align 8, !dbg !191
  %18 = fmul float %16, %17, !dbg !192
  store float %18, ptr %2, align 8, !dbg !193
  %19 = load float, ptr %4, align 8, !dbg !194
  %20 = fmul float %16, %19, !dbg !195
  store float %20, ptr %4, align 8, !dbg !196
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !197
  %22 = load float, ptr %21, align 8, !dbg !198
  %23 = fmul float %22, 5.000000e-01, !dbg !199
  store float %23, ptr %21, align 8, !dbg !200
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !201
  %25 = load float, ptr %24, align 4, !dbg !202
  %26 = fmul float %25, 5.000000e-01, !dbg !203
  store float %26, ptr %24, align 4, !dbg !204
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !205
  %28 = load float, ptr %27, align 8, !dbg !206
  %29 = fmul float %28, 5.000000e-01, !dbg !207
  store float %29, ptr %27, align 8, !dbg !208
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !209
  %31 = load float, ptr %30, align 8, !dbg !210
  %32 = fmul float %31, 5.000000e-01, !dbg !211
  store float %32, ptr %30, align 8, !dbg !212
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !213
  %34 = load float, ptr %33, align 4, !dbg !214
  %35 = fmul float %34, 5.000000e-01, !dbg !215
  store float %35, ptr %33, align 4, !dbg !216
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !217
  %37 = load float, ptr %36, align 8, !dbg !218
  %38 = fmul float %37, 5.000000e-01, !dbg !219
  store float %38, ptr %36, align 8, !dbg !220
  tail call void @Rigid_SyncSpheres(ptr noundef nonnull %0) #7, !dbg !221
  br label %39, !dbg !222

39:                                               ; preds = %15, %1
  ret void, !dbg !223
}

; Function Attrs: noimplicitfloat
declare !dbg !224 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !227 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @Rigid_SyncSpheres(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_BeginFrame(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !231 {
  %2 = alloca %struct.RigidSphere, align 8, !DIAssignID !241
    #dbg_assign(i1 poison, !236, !DIExpression(), !241, ptr %2, !DIExpression(), !242)
  %3 = alloca float, align 4, !DIAssignID !243
    #dbg_assign(i1 poison, !237, !DIExpression(), !243, ptr %3, !DIExpression(), !242)
    #dbg_value(ptr addrspace(271) %0, !235, !DIExpression(), !242)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !244
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !245
  %4 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %3) #7, !dbg !246
    #dbg_value(i32 %4, !240, !DIExpression(), !242)
    #dbg_value(ptr addrspace(271) poison, !239, !DIExpression(), !242)
  %5 = icmp eq ptr addrspace(271) %0, null, !dbg !247
  br i1 %5, label %50, label %6, !dbg !249

6:                                                ; preds = %1
  %7 = icmp ne i32 %4, 0
  br label %8, !dbg !249

8:                                                ; preds = %6, %46
  %9 = phi ptr addrspace(271) [ %0, %6 ], [ %48, %46 ]
    #dbg_value(ptr addrspace(271) %9, !238, !DIExpression(), !242)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !250
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !252
  call void @Rigid_BeginFrame(ptr noundef %11) #7, !dbg !253
  call void @Rigid_SyncSpheres(ptr noundef %11) #7, !dbg !254
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 560, !dbg !255
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !255
  %14 = icmp eq i32 %13, 0, !dbg !257
  br i1 %14, label %15, label %46, !dbg !258

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 244, !dbg !259
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !259
  %18 = icmp eq i32 %17, 0, !dbg !261
  br i1 %18, label %32, label %19, !dbg !262

19:                                               ; preds = %15
  %20 = call i32 @BtlStage_IsReady() #7, !dbg !263
  %21 = icmp eq i32 %20, 0, !dbg !264
  br i1 %21, label %32, label %22, !dbg !265

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 480, !dbg !266
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !268
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 496, !dbg !269
  %26 = load float, ptr addrspace(271) %25, align 8, !dbg !269
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 336, !dbg !270
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !270
  %29 = fadd float %26, %28, !dbg !271
  %30 = fadd float %29, 0x3FB9999980000000, !dbg !272
  call void @ColSphere_Set(ptr noundef nonnull %2, ptr noundef %24, float noundef %30) #7, !dbg !273
  %31 = load i32, ptr addrspace(271) %16, align 4, !dbg !274
  call void @StgCol_CollectSphere(ptr noundef nonnull %2, i32 noundef %31) #7, !dbg !275
  br label %32, !dbg !276

32:                                               ; preds = %22, %19, %15
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !277
  store float 0x3F589374A0000000, ptr addrspace(271) %33, align 8, !dbg !278
  %34 = call i32 @BtlStage_IsReady() #7, !dbg !279
  %35 = icmp ne i32 %34, 0, !dbg !281
  %36 = select i1 %35, i1 %7, i1 false, !dbg !282
  br i1 %36, label %37, label %46, !dbg !282

37:                                               ; preds = %32
  %38 = load i32, ptr addrspace(271) %16, align 4, !dbg !283
  %39 = icmp eq i32 %38, 0, !dbg !286
  br i1 %39, label %46, label %40, !dbg !287

40:                                               ; preds = %37
  %41 = load float, ptr %3, align 4, !dbg !288
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 484, !dbg !289
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !289
  %44 = fcmp olt float %41, %43, !dbg !290
  br i1 %44, label %45, label %46, !dbg !291

45:                                               ; preds = %40
  store float 0x3FBC8B4380000000, ptr addrspace(271) %33, align 8, !dbg !292
  br label %46, !dbg !294

46:                                               ; preds = %32, %45, %40, %37, %8
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !295
    #dbg_value(ptr addrspace(271) %47, !239, !DIExpression(), !242)
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !296
    #dbg_value(ptr addrspace(271) poison, !239, !DIExpression(), !242)
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !297
  br i1 %49, label %50, label %8, !dbg !298, !llvm.loop !299

50:                                               ; preds = %46, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !302
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !302
  ret void, !dbg !303
}

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local void @Rigid_BeginFrame(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !309 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !312 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !317 dso_local void @StgCol_CollectSphere(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_UpdateCenters(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !320 {
    #dbg_value(ptr addrspace(271) %0, !322, !DIExpression(), !325)
    #dbg_value(ptr addrspace(271) poison, !324, !DIExpression(), !325)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !326
  br i1 %2, label %15, label %3, !dbg !328

3:                                                ; preds = %1, %11
  %4 = phi ptr addrspace(271) [ %13, %11 ], [ %0, %1 ]
    #dbg_value(ptr addrspace(271) %4, !323, !DIExpression(), !325)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !329
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !329
  %7 = icmp eq i32 %6, 0, !dbg !332
  br i1 %7, label %8, label %11, !dbg !333

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !334
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !335
  tail call void @Rigid_UpdateCenter(ptr noundef %10) #7, !dbg !336
  tail call void @Rigid_SyncSpheres(ptr noundef %10) #7, !dbg !337
  br label %11, !dbg !338

11:                                               ; preds = %3, %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !339
    #dbg_value(ptr addrspace(271) %12, !324, !DIExpression(), !325)
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !340
    #dbg_value(ptr addrspace(271) poison, !324, !DIExpression(), !325)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !341
  br i1 %14, label %15, label %3, !dbg !342, !llvm.loop !343

15:                                               ; preds = %11, %1
  ret void, !dbg !346
}

; Function Attrs: noimplicitfloat
declare !dbg !347 dso_local void @Rigid_UpdateCenter(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_Collide(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !348 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !364
    #dbg_assign(i1 poison, !351, !DIExpression(), !364, ptr %2, !DIExpression(), !365)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !366
    #dbg_assign(i1 poison, !352, !DIExpression(), !366, ptr %3, !DIExpression(), !365)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !367
    #dbg_assign(i1 poison, !353, !DIExpression(), !367, ptr %4, !DIExpression(), !365)
    #dbg_value(ptr addrspace(271) %0, !350, !DIExpression(), !365)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !368
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !369
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !370
    #dbg_value(ptr addrspace(271) poison, !355, !DIExpression(), !365)
  %5 = icmp eq ptr addrspace(271) %0, null, !dbg !371
  br i1 %5, label %91, label %6, !dbg !372

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
  br label %10, !dbg !372

10:                                               ; preds = %6, %87
  %11 = phi ptr addrspace(271) [ %0, %6 ], [ %89, %87 ]
    #dbg_value(ptr addrspace(271) %11, !354, !DIExpression(), !365)
  %12 = call i32 @BtlStage_IsReady() #7, !dbg !373
  %13 = icmp eq i32 %12, 0, !dbg !375
  br i1 %13, label %87, label %14, !dbg !376

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 560, !dbg !377
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !377
  %17 = icmp eq i32 %16, 0, !dbg !379
  br i1 %17, label %18, label %87, !dbg !380

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !381
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 244, !dbg !383
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !383
  %22 = icmp eq i32 %21, 0, !dbg !384
  br i1 %22, label %87, label %23, !dbg !385

23:                                               ; preds = %18
    #dbg_value(i32 0, !356, !DIExpression(), !365)
  %24 = inttoptr i32 %21 to ptr addrspace(271), !dbg !386
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !387
  %26 = icmp eq i32 %25, 0, !dbg !388
  br i1 %26, label %87, label %27, !dbg !389

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 480
  %29 = addrspacecast ptr addrspace(271) %28 to ptr
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 496
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 484
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 488
  %33 = addrspacecast ptr addrspace(271) %19 to ptr
  br label %34, !dbg !389

34:                                               ; preds = %27, %81
  %35 = phi ptr addrspace(271) [ %24, %27 ], [ %84, %81 ]
  %36 = phi i32 [ 0, %27 ], [ %82, %81 ]
    #dbg_value(i32 %36, !356, !DIExpression(), !365)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !390
  %38 = getelementptr inbounds nuw %struct.StgRigidTri, ptr addrspace(271) %37, i32 %36, !dbg !391
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !392
  %40 = call i32 @ColSphere_TestTri(ptr noundef nonnull %2, ptr noundef %29, ptr noundef %39) #7, !dbg !393
  %41 = icmp eq i32 %40, 0, !dbg !394
  br i1 %41, label %81, label %42, !dbg !395

42:                                               ; preds = %34
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %29, ptr noundef nonnull %2) #7, !dbg !396
  %43 = load float, ptr addrspace(271) %30, align 8, !dbg !397
  %44 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !398
  %45 = call float @Port_sqrtf(float noundef %44) #7, !dbg !399
  %46 = fsub float %43, %45, !dbg !400
    #dbg_value(float %46, !357, !DIExpression(), !401)
  %47 = load float, ptr addrspace(271) %28, align 8, !dbg !402
  %48 = load i32, ptr addrspace(271) %20, align 4, !dbg !403
  %49 = inttoptr i32 %48 to ptr addrspace(271), !dbg !404
  %50 = getelementptr inbounds nuw %struct.StgRigidTri, ptr addrspace(271) %49, i32 %36, !dbg !405
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !406
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !407
  %53 = load float, ptr addrspace(271) %30, align 8, !dbg !408
  %54 = fmul float %52, %53, !dbg !409
  %55 = fsub float %47, %54, !dbg !409
  store float %55, ptr %4, align 4, !dbg !410, !DIAssignID !411
    #dbg_assign(float %55, !353, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !411, ptr %4, !DIExpression(), !365)
  %56 = load float, ptr addrspace(271) %31, align 4, !dbg !412
  %57 = load i32, ptr addrspace(271) %20, align 4, !dbg !413
  %58 = inttoptr i32 %57 to ptr addrspace(271), !dbg !414
  %59 = getelementptr inbounds nuw %struct.StgRigidTri, ptr addrspace(271) %58, i32 %36, !dbg !415
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 68, !dbg !416
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !416
  %62 = load float, ptr addrspace(271) %30, align 8, !dbg !417
  %63 = fmul float %61, %62, !dbg !418
  %64 = fsub float %56, %63, !dbg !418
  store float %64, ptr %7, align 4, !dbg !419, !DIAssignID !420
    #dbg_assign(float %64, !353, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !420, ptr %7, !DIExpression(), !365)
  %65 = load float, ptr addrspace(271) %32, align 8, !dbg !421
  %66 = load i32, ptr addrspace(271) %20, align 4, !dbg !422
  %67 = inttoptr i32 %66 to ptr addrspace(271), !dbg !423
  %68 = getelementptr inbounds nuw %struct.StgRigidTri, ptr addrspace(271) %67, i32 %36, !dbg !424
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 72, !dbg !425
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !425
  %71 = load float, ptr addrspace(271) %30, align 8, !dbg !426
  %72 = fmul float %70, %71, !dbg !427
  %73 = fsub float %65, %72, !dbg !427
  store float %73, ptr %8, align 4, !dbg !428, !DIAssignID !429
    #dbg_assign(float %73, !353, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !429, ptr %8, !DIExpression(), !365)
  store float 1.000000e+00, ptr %9, align 4, !dbg !430, !DIAssignID !431
    #dbg_assign(float 1.000000e+00, !353, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !431, ptr %9, !DIExpression(), !365)
  %74 = load i32, ptr addrspace(271) %20, align 4, !dbg !432
  %75 = inttoptr i32 %74 to ptr addrspace(271), !dbg !433
  %76 = getelementptr inbounds nuw %struct.StgRigidTri, ptr addrspace(271) %75, i32 %36, !dbg !434
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 64, !dbg !435
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !436
  %79 = load float, ptr @gStgRigidRestitution, align 4, !dbg !437
  %80 = load float, ptr @gStgRigidFriction, align 4, !dbg !438
  call void @Rigid_AddContact(ptr noundef %33, ptr noundef nonnull %4, ptr noundef %78, float noundef %79, float noundef %80, float noundef %46) #7, !dbg !439
  br label %81, !dbg !440

81:                                               ; preds = %34, %42
  %82 = add nuw i32 %36, 1, !dbg !441
    #dbg_value(i32 %82, !356, !DIExpression(), !365)
  %83 = load i32, ptr addrspace(271) %20, align 4, !dbg !442
  %84 = inttoptr i32 %83 to ptr addrspace(271), !dbg !386
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !387
  %86 = icmp ult i32 %82, %85, !dbg !443
  br i1 %86, label %34, label %87, !dbg !444, !llvm.loop !445

87:                                               ; preds = %81, %23, %18, %14, %10
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !448
    #dbg_value(ptr addrspace(271) %88, !355, !DIExpression(), !365)
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !449
    #dbg_value(ptr addrspace(271) poison, !355, !DIExpression(), !365)
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !450
  br i1 %90, label %91, label %10, !dbg !451, !llvm.loop !452

91:                                               ; preds = %87, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !455
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !455
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !455
  ret void, !dbg !456
}

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local i32 @ColSphere_TestTri(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !467 dso_local void @Rigid_AddContact(ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_AddForces(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !470 {
    #dbg_value(ptr addrspace(271) %0, !472, !DIExpression(), !475)
    #dbg_value(ptr addrspace(271) poison, !474, !DIExpression(), !475)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !476
  br i1 %2, label %17, label %3, !dbg !478

3:                                                ; preds = %1, %13
  %4 = phi ptr addrspace(271) [ %15, %13 ], [ %0, %1 ]
    #dbg_value(ptr addrspace(271) %4, !473, !DIExpression(), !475)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !479
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !479
  %7 = icmp eq i32 %6, 0, !dbg !482
  br i1 %7, label %8, label %13, !dbg !483

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !484
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !485
  tail call void @Rigid_AddGravity(ptr noundef %10) #7, !dbg !486
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !487
  %12 = load float, ptr addrspace(271) %11, align 8, !dbg !487
  tail call void @Rigid_Damp(ptr noundef %10, float noundef %12) #7, !dbg !488
  br label %13, !dbg !489

13:                                               ; preds = %3, %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !490
    #dbg_value(ptr addrspace(271) %14, !474, !DIExpression(), !475)
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !491
    #dbg_value(ptr addrspace(271) poison, !474, !DIExpression(), !475)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !492
  br i1 %16, label %17, label %3, !dbg !493, !llvm.loop !494

17:                                               ; preds = %13, %1
  ret void, !dbg !497
}

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local void @Rigid_AddGravity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local void @Rigid_Damp(ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_Step(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !502 {
    #dbg_value(ptr addrspace(271) %0, !504, !DIExpression(), !507)
    #dbg_value(ptr addrspace(271) poison, !506, !DIExpression(), !507)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !508
  br i1 %2, label %15, label %3, !dbg !510

3:                                                ; preds = %1, %11
  %4 = phi ptr addrspace(271) [ %13, %11 ], [ %0, %1 ]
    #dbg_value(ptr addrspace(271) %4, !505, !DIExpression(), !507)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !511
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !511
  %7 = icmp eq i32 %6, 0, !dbg !514
  br i1 %7, label %8, label %11, !dbg !515

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !516
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !517
  tail call void @Rigid_Step(ptr noundef %10, float noundef 0x3F9113B000000000) #7, !dbg !518
  br label %11, !dbg !519

11:                                               ; preds = %3, %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !520
    #dbg_value(ptr addrspace(271) %12, !506, !DIExpression(), !507)
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !521
    #dbg_value(ptr addrspace(271) poison, !506, !DIExpression(), !507)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !522
  br i1 %14, label %15, label %3, !dbg !523, !llvm.loop !524

15:                                               ; preds = %11, %1
  ret void, !dbg !527
}

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local void @Rigid_Step(ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigidList_EndFrame(ptr addrspace(271) noundef %0) local_unnamed_addr #2 !dbg !529 {
    #dbg_value(ptr addrspace(271) %0, !531, !DIExpression(), !534)
    #dbg_value(ptr addrspace(271) poison, !533, !DIExpression(), !534)
  %2 = icmp eq ptr addrspace(271) %0, null, !dbg !535
  br i1 %2, label %22, label %3, !dbg !537

3:                                                ; preds = %1, %18
  %4 = phi ptr addrspace(271) [ %20, %18 ], [ %0, %1 ]
    #dbg_value(ptr addrspace(271) %4, !532, !DIExpression(), !534)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !538
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !538
  %7 = icmp eq i32 %6, 0, !dbg !541
  br i1 %7, label %8, label %18, !dbg !542

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !543
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !544
  tail call void @StgRigid_ClampToStage(ptr noundef %10) #9, !dbg !545
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 244, !dbg !546
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !546
  %13 = icmp eq i32 %12, 0, !dbg !548
  br i1 %13, label %16, label %14, !dbg !549

14:                                               ; preds = %8
  %15 = tail call i32 @Rigid_CheckRest(ptr noundef %10) #7, !dbg !550
  br label %16, !dbg !552

16:                                               ; preds = %8, %14
  %17 = phi i32 [ %15, %14 ], [ 0, %8 ]
  store i32 %17, ptr addrspace(271) %5, align 8, !dbg !553
  br label %18, !dbg !554

18:                                               ; preds = %16, %3
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !554
    #dbg_value(ptr addrspace(271) %19, !533, !DIExpression(), !534)
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !555
    #dbg_value(ptr addrspace(271) poison, !533, !DIExpression(), !534)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !556
  br i1 %21, label %22, label %3, !dbg !557, !llvm.loop !558

22:                                               ; preds = %18, %1
  ret void, !dbg !561
}

; Function Attrs: noimplicitfloat
declare !dbg !562 dso_local i32 @Rigid_CheckRest(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgRigid_Reset() local_unnamed_addr #4 !dbg !565 {
  %1 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !568
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 73736, !dbg !569
  store i32 0, ptr addrspace(271) %2, align 8, !dbg !570
  %3 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !571
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 73728, !dbg !572
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 8, !dbg !573
  %5 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !574
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 73732, !dbg !575
  store ptr addrspace(271) null, ptr addrspace(271) %6, align 4, !dbg !576
  ret void, !dbg !577
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_Init() local_unnamed_addr #2 !dbg !578 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 73744, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !581
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !582
  store ptr addrspace(271) %2, ptr @gStgRigid, align 4, !dbg !583
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 73744) #7, !dbg !584
    #dbg_value(i32 0, !580, !DIExpression(), !585)
  br label %4, !dbg !586

4:                                                ; preds = %4, %0
  %5 = phi i32 [ 0, %0 ], [ %18, %4 ]
    #dbg_value(i32 %5, !580, !DIExpression(), !585)
  %6 = or disjoint i32 %5, 1, !dbg !587
  %7 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !590
  %8 = getelementptr inbounds nuw %struct.StgRigidNode, ptr addrspace(271) %7, i32 %5, !dbg !590
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !591
  store i32 %6, ptr addrspace(271) %9, align 4, !dbg !592
    #dbg_value(i32 %6, !580, !DIExpression(), !585)
  %10 = or disjoint i32 %5, 2, !dbg !593
  %11 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !590
  %12 = getelementptr inbounds nuw %struct.StgRigidNode, ptr addrspace(271) %11, i32 %6, !dbg !590
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !591
  store i32 %10, ptr addrspace(271) %13, align 4, !dbg !594
    #dbg_value(i32 %10, !580, !DIExpression(), !585)
  %14 = or disjoint i32 %5, 3, !dbg !595
  %15 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !590
  %16 = getelementptr inbounds nuw %struct.StgRigidNode, ptr addrspace(271) %15, i32 %10, !dbg !590
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !591
  store i32 %14, ptr addrspace(271) %17, align 4, !dbg !596
    #dbg_value(i32 %14, !580, !DIExpression(), !585)
  %18 = add nuw nsw i32 %5, 4, !dbg !597
  %19 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !590
  %20 = getelementptr inbounds nuw %struct.StgRigidNode, ptr addrspace(271) %19, i32 %14, !dbg !590
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !591
  store i32 %18, ptr addrspace(271) %21, align 4, !dbg !598
    #dbg_value(i32 %18, !580, !DIExpression(), !585)
  %22 = icmp eq i32 %18, 128, !dbg !599
  br i1 %22, label %23, label %4, !dbg !600, !llvm.loop !601

23:                                               ; preds = %4
  %24 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !604
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 73736, !dbg !606
  store i32 0, ptr addrspace(271) %25, align 8, !dbg !607
  %26 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !608
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 73728, !dbg !609
  store ptr addrspace(271) null, ptr addrspace(271) %27, align 8, !dbg !610
  %28 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !611
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 73732, !dbg !612
  store ptr addrspace(271) null, ptr addrspace(271) %29, align 4, !dbg !613
  ret void, !dbg !614
}

; Function Attrs: noimplicitfloat
declare !dbg !615 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !620 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_Term() local_unnamed_addr #2 !dbg !623 {
  %1 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !624
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !626
  br i1 %2, label %5, label %3, !dbg !627

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !628
  tail call void @Heap_Free(ptr noundef %4) #7, !dbg !630
  store ptr addrspace(271) null, ptr @gStgRigid, align 4, !dbg !631
  br label %5, !dbg !632

5:                                                ; preds = %3, %0
  ret void, !dbg !633
}

; Function Attrs: noimplicitfloat
declare !dbg !634 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgRigid_Create(ptr noundef %0, float noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !637 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !648
    #dbg_assign(i1 poison, !644, !DIExpression(), !648, ptr %4, !DIExpression(), !649)
    #dbg_value(ptr %0, !641, !DIExpression(), !649)
    #dbg_value(float %1, !642, !DIExpression(), !649)
    #dbg_value(i32 %2, !643, !DIExpression(), !649)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !650
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 64) #7, !dbg !651
  store float 1.000000e+00, ptr %4, align 4, !dbg !652, !DIAssignID !653
    #dbg_assign(float 1.000000e+00, !644, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !653, ptr %4, !DIExpression(), !649)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !654
  store float 1.000000e+00, ptr %6, align 4, !dbg !655, !DIAssignID !656
    #dbg_assign(float 1.000000e+00, !644, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !656, ptr %6, !DIExpression(), !649)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !657
  store float 1.000000e+00, ptr %7, align 4, !dbg !658, !DIAssignID !659
    #dbg_assign(float 1.000000e+00, !644, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !659, ptr %7, !DIExpression(), !649)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !660
  store float 1.000000e+00, ptr %8, align 4, !dbg !661, !DIAssignID !662
    #dbg_assign(float 1.000000e+00, !644, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !662, ptr %8, !DIExpression(), !649)
  %9 = call ptr @StgRigid_AllocNode() #7, !dbg !663
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !664
    #dbg_value(ptr addrspace(271) %10, !645, !DIExpression(), !649)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !665
  br i1 %11, label %34, label %12, !dbg !667

12:                                               ; preds = %3
  %13 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !668
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 73732, !dbg !669
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !669
    #dbg_value(ptr addrspace(271) %15, !119, !DIExpression(), !670)
    #dbg_value(ptr addrspace(271) null, !122, !DIExpression(), !670)
    #dbg_value(ptr addrspace(271) poison, !120, !DIExpression(), !670)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !672
  br i1 %16, label %22, label %17, !dbg !673

17:                                               ; preds = %12, %17
  %18 = phi ptr addrspace(271) [ %20, %17 ], [ %15, %12 ]
    #dbg_value(ptr addrspace(271) %18, !122, !DIExpression(), !670)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !674
    #dbg_value(ptr addrspace(271) %19, !120, !DIExpression(), !670)
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !675
    #dbg_value(ptr addrspace(271) poison, !120, !DIExpression(), !670)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !676
  br i1 %21, label %23, label %17, !dbg !677, !llvm.loop !678

22:                                               ; preds = %12
    #dbg_value(ptr addrspace(271) null, !647, !DIExpression(), !649)
  store ptr addrspace(271) %10, ptr addrspace(271) %14, align 4, !dbg !680
  br label %25, !dbg !683

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4
    #dbg_value(ptr addrspace(271) %18, !647, !DIExpression(), !649)
  store ptr addrspace(271) %10, ptr addrspace(271) %24, align 4, !dbg !684
  br label %25

25:                                               ; preds = %23, %22
  %26 = phi ptr addrspace(271) [ %18, %23 ], [ null, %22 ], !dbg !686
  store ptr addrspace(271) %26, ptr addrspace(271) %10, align 8, !dbg !686
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !687
  store ptr addrspace(271) null, ptr addrspace(271) %27, align 4, !dbg !688
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !689
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !690
  %30 = load float, ptr @gStgRigidDensity, align 4, !dbg !691
  call void @Rigid_Init(ptr noundef %29, i32 noundef %2, float noundef %1, float noundef %30) #7, !dbg !692
  call void @Rigid_SetTransform(ptr noundef %29, ptr noundef %0, ptr noundef nonnull %4) #7, !dbg !693
  call void @Rigid_SyncSpheres(ptr noundef %29) #7, !dbg !694
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !695
  store float 0x3F589374A0000000, ptr addrspace(271) %31, align 8, !dbg !696
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !697
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !698
  br label %34, !dbg !699

34:                                               ; preds = %3, %25
  %35 = phi i32 [ %33, %25 ], [ -1, %3 ], !dbg !649
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !700
  ret i32 %35, !dbg !701
}

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local ptr @StgRigid_AllocNode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @Rigid_Init(ptr noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local void @Rigid_SetTransform(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_Launch(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !712 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !725
    #dbg_assign(i1 poison, !719, !DIExpression(), !725, ptr %4, !DIExpression(), !726)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !727
    #dbg_assign(i1 poison, !720, !DIExpression(), !727, ptr %5, !DIExpression(), !726)
    #dbg_value(i32 %0, !716, !DIExpression(), !726)
    #dbg_value(ptr %1, !717, !DIExpression(), !726)
    #dbg_value(i32 %2, !718, !DIExpression(), !726)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !728
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !729
  %6 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 16) #7, !dbg !730
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !731
  store float 1.000000e+00, ptr %7, align 4, !dbg !732, !DIAssignID !733
    #dbg_assign(float 1.000000e+00, !720, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !733, ptr %7, !DIExpression(), !726)
  %8 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !734
  %9 = fmul float %8, 0xBFD3333320000000, !dbg !735
  store float %9, ptr %4, align 4, !dbg !736, !DIAssignID !737
    #dbg_assign(float %9, !719, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !737, ptr %4, !DIExpression(), !726)
  %10 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !738
  %11 = fmul float %10, 0xBFD6666660000000, !dbg !739
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !740
  store float %11, ptr %12, align 4, !dbg !741, !DIAssignID !742
    #dbg_assign(float %11, !719, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !742, ptr %12, !DIExpression(), !726)
  %13 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !743
  %14 = fmul float %13, -2.500000e-01, !dbg !744
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !745
  store float %14, ptr %15, align 4, !dbg !746, !DIAssignID !747
    #dbg_assign(float %14, !719, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !747, ptr %15, !DIExpression(), !726)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !748
  store float 1.000000e+00, ptr %16, align 4, !dbg !749, !DIAssignID !750
    #dbg_assign(float 1.000000e+00, !719, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !750, ptr %16, !DIExpression(), !726)
    #dbg_value(i32 %0, !139, !DIExpression(), !751)
  %17 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !753
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 73732, !dbg !754
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !751)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !751)
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !751
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !755
  br i1 %20, label %32, label %21, !dbg !756

21:                                               ; preds = %3, %28
  %22 = phi ptr addrspace(271) [ %30, %28 ], [ %19, %3 ]
    #dbg_value(ptr addrspace(271) %22, !142, !DIExpression(), !751)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !757
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !757
  %25 = icmp eq i32 %24, %0, !dbg !758
  br i1 %25, label %26, label %28, !dbg !759

26:                                               ; preds = %21
  %27 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !760
  br label %32, !dbg !761

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !762
    #dbg_value(ptr addrspace(271) %29, !141, !DIExpression(), !751)
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !751
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !751)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !763
  br i1 %31, label %32, label %21, !dbg !764, !llvm.loop !765

32:                                               ; preds = %28, %3, %26
  %33 = phi ptr [ %27, %26 ], [ null, %3 ], [ null, %28 ], !dbg !751
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !768
    #dbg_value(ptr addrspace(271) %34, !721, !DIExpression(), !726)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !769
  br i1 %35, label %36, label %38, !dbg !771

36:                                               ; preds = %32
  %37 = call i32 @BtlStage_IsReady() #7, !dbg !772
  br label %112, !dbg !774

38:                                               ; preds = %32
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %1) #7, !dbg !775
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !776
  store float 0.000000e+00, ptr %39, align 4, !dbg !777, !DIAssignID !778
    #dbg_assign(float 0.000000e+00, !720, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !778, ptr %39, !DIExpression(), !726)
  %40 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !779
    #dbg_value(float %40, !724, !DIExpression(), !726)
  %41 = fcmp ogt float %40, 1.200000e+03, !dbg !780
  br i1 %41, label %42, label %49, !dbg !782

42:                                               ; preds = %38
  %43 = fdiv float 1.200000e+03, %40, !dbg !783
    #dbg_value(float %43, !724, !DIExpression(), !726)
  %44 = load float, ptr %5, align 4, !dbg !785
  %45 = fmul float %43, %44, !dbg !786
  store float %45, ptr %5, align 4, !dbg !787, !DIAssignID !788
    #dbg_assign(float %45, !720, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !788, ptr %5, !DIExpression(), !726)
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !789
  %47 = load float, ptr %46, align 4, !dbg !790
  %48 = fmul float %43, %47, !dbg !791
  store float %48, ptr %46, align 4, !dbg !792, !DIAssignID !793
    #dbg_assign(float %48, !720, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !793, ptr %46, !DIExpression(), !726)
  br label %49, !dbg !794

49:                                               ; preds = %42, %38
  switch i32 %2, label %53 [
    i32 3, label %52
    i32 1, label %50
    i32 2, label %51
  ], !dbg !795

50:                                               ; preds = %49
    #dbg_value(float -1.700000e+01, !723, !DIExpression(), !726)
  br label %53, !dbg !796

51:                                               ; preds = %49
    #dbg_value(float -2.100000e+01, !723, !DIExpression(), !726)
  br label %53, !dbg !798

52:                                               ; preds = %49
  store float 0.000000e+00, ptr %15, align 4, !dbg !799, !DIAssignID !800
    #dbg_assign(float 0.000000e+00, !719, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !800, ptr %15, !DIExpression(), !726)
  store float 0.000000e+00, ptr %12, align 4, !dbg !801, !DIAssignID !802
    #dbg_assign(float 0.000000e+00, !719, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !802, ptr %12, !DIExpression(), !726)
  store float 0.000000e+00, ptr %4, align 4, !dbg !803, !DIAssignID !804
    #dbg_assign(float 0.000000e+00, !719, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !804, ptr %4, !DIExpression(), !726)
  br label %53, !dbg !805

53:                                               ; preds = %52, %49, %51, %50
  %54 = phi float [ 0.000000e+00, %52 ], [ %14, %51 ], [ %14, %50 ], [ %14, %49 ]
  %55 = phi float [ 0.000000e+00, %52 ], [ %11, %51 ], [ %11, %50 ], [ %11, %49 ]
  %56 = phi float [ 0.000000e+00, %52 ], [ %9, %51 ], [ %9, %50 ], [ %9, %49 ]
  %57 = phi float [ -5.000000e+00, %52 ], [ -1.050000e+01, %51 ], [ -8.500000e+00, %50 ], [ -5.000000e+00, %49 ], !dbg !806
    #dbg_value(float %57, !723, !DIExpression(), !726)
  %58 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !807
  %59 = fmul float %57, %58, !dbg !808
  %60 = fadd float %57, %59, !dbg !809
  store float %60, ptr %39, align 4, !dbg !810, !DIAssignID !811
    #dbg_assign(float %60, !720, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !811, ptr %39, !DIExpression(), !726)
  %61 = call i32 @Port_Rand() #7, !dbg !812
  %62 = and i32 %61, 1, !dbg !814
  %63 = icmp eq i32 %62, 0, !dbg !815
  br i1 %63, label %66, label %64, !dbg !816

64:                                               ; preds = %53
  %65 = fneg float %56, !dbg !817
  store float %65, ptr %4, align 4, !dbg !819, !DIAssignID !820
    #dbg_assign(float %65, !719, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !820, ptr %4, !DIExpression(), !726)
  br label %66, !dbg !821

66:                                               ; preds = %64, %53
  %67 = call i32 @Port_Rand() #7, !dbg !822
  %68 = and i32 %67, 1, !dbg !824
  %69 = icmp eq i32 %68, 0, !dbg !825
  br i1 %69, label %72, label %70, !dbg !826

70:                                               ; preds = %66
  %71 = fneg float %55, !dbg !827
  store float %71, ptr %12, align 4, !dbg !829, !DIAssignID !830
    #dbg_assign(float %71, !719, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !830, ptr %12, !DIExpression(), !726)
  br label %72, !dbg !831

72:                                               ; preds = %70, %66
  %73 = call i32 @Port_Rand() #7, !dbg !832
  %74 = and i32 %73, 1, !dbg !834
  %75 = icmp eq i32 %74, 0, !dbg !835
  br i1 %75, label %78, label %76, !dbg !836

76:                                               ; preds = %72
  %77 = fneg float %54, !dbg !837
  store float %77, ptr %15, align 4, !dbg !839, !DIAssignID !840
    #dbg_assign(float %77, !719, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !840, ptr %15, !DIExpression(), !726)
  br label %78, !dbg !841

78:                                               ; preds = %76, %72
  %79 = call i32 @Port_Rand() #7, !dbg !842
  %80 = and i32 %79, 1, !dbg !844
  %81 = icmp eq i32 %80, 0, !dbg !845
  br i1 %81, label %88, label %82, !dbg !846

82:                                               ; preds = %78
  %83 = load float, ptr %5, align 4, !dbg !847
  %84 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !849
  %85 = fmul float %83, %84, !dbg !850
  %86 = load float, ptr %5, align 4, !dbg !851
  %87 = fadd float %86, %85, !dbg !852
  store float %87, ptr %5, align 4, !dbg !853, !DIAssignID !854
    #dbg_assign(float %87, !720, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !854, ptr %5, !DIExpression(), !726)
  br label %88, !dbg !855

88:                                               ; preds = %82, %78
  %89 = call i32 @Port_Rand() #7, !dbg !856
  %90 = and i32 %89, 1, !dbg !858
  %91 = icmp eq i32 %90, 0, !dbg !859
  br i1 %91, label %98, label %92, !dbg !860

92:                                               ; preds = %88
  %93 = load float, ptr %39, align 4, !dbg !861
  %94 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !863
  %95 = fmul float %93, %94, !dbg !864
  %96 = load float, ptr %39, align 4, !dbg !865
  %97 = fadd float %96, %95, !dbg !866
  store float %97, ptr %39, align 4, !dbg !867, !DIAssignID !868
    #dbg_assign(float %97, !720, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !868, ptr %39, !DIExpression(), !726)
  br label %98, !dbg !869

98:                                               ; preds = %92, %88
  %99 = call i32 @Port_Rand() #7, !dbg !870
  %100 = and i32 %99, 1, !dbg !872
  %101 = icmp eq i32 %100, 0, !dbg !873
  br i1 %101, label %109, label %102, !dbg !874

102:                                              ; preds = %98
  %103 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !875
  %104 = load float, ptr %103, align 4, !dbg !875
  %105 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !877
  %106 = fmul float %104, %105, !dbg !878
  %107 = load float, ptr %103, align 4, !dbg !879
  %108 = fadd float %107, %106, !dbg !880
  store float %108, ptr %103, align 4, !dbg !881, !DIAssignID !882
    #dbg_assign(float %108, !720, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !882, ptr %103, !DIExpression(), !726)
  br label %109, !dbg !883

109:                                              ; preds = %102, %98
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !884
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !885
  call void @Rigid_SetVelocity(ptr noundef %111, ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !886
  br label %112, !dbg !887

112:                                              ; preds = %109, %36
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !887
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !887
  ret void, !dbg !888
}

; Function Attrs: noimplicitfloat
declare !dbg !889 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !893 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !896 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !897 dso_local void @Rigid_SetVelocity(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_LaunchSpin(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !900 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !911
    #dbg_assign(i1 poison, !907, !DIExpression(), !911, ptr %4, !DIExpression(), !912)
    #dbg_value(i32 %0, !904, !DIExpression(), !912)
    #dbg_value(ptr %1, !905, !DIExpression(), !912)
    #dbg_value(ptr %2, !906, !DIExpression(), !912)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !913
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #7, !dbg !914
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !915
  store float 1.000000e+00, ptr %6, align 4, !dbg !916, !DIAssignID !917
    #dbg_assign(float 1.000000e+00, !907, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !917, ptr %6, !DIExpression(), !912)
    #dbg_value(i32 %0, !139, !DIExpression(), !918)
  %7 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !920
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 73732, !dbg !921
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !918)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !918)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !918
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !922
  br i1 %10, label %22, label %11, !dbg !923

11:                                               ; preds = %3, %18
  %12 = phi ptr addrspace(271) [ %20, %18 ], [ %9, %3 ]
    #dbg_value(ptr addrspace(271) %12, !142, !DIExpression(), !918)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !924
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !924
  %15 = icmp eq i32 %14, %0, !dbg !925
  br i1 %15, label %16, label %18, !dbg !926

16:                                               ; preds = %11
  %17 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !927
  br label %22, !dbg !928

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !929
    #dbg_value(ptr addrspace(271) %19, !141, !DIExpression(), !918)
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !918
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !918)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !930
  br i1 %21, label %22, label %11, !dbg !931, !llvm.loop !932

22:                                               ; preds = %18, %3, %16
  %23 = phi ptr [ %17, %16 ], [ null, %3 ], [ null, %18 ], !dbg !918
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !935
    #dbg_value(ptr addrspace(271) %24, !908, !DIExpression(), !912)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !936
  br i1 %25, label %26, label %28, !dbg !938

26:                                               ; preds = %22
  %27 = call i32 @BtlStage_IsReady() #7, !dbg !939
  br label %76, !dbg !941

28:                                               ; preds = %22
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #7, !dbg !942
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !943
  store float 0.000000e+00, ptr %29, align 4, !dbg !944, !DIAssignID !945
    #dbg_assign(float 0.000000e+00, !907, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !945, ptr %29, !DIExpression(), !912)
  %30 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #7, !dbg !946
    #dbg_value(float %30, !910, !DIExpression(), !912)
  %31 = fcmp ogt float %30, 1.200000e+03, !dbg !947
  br i1 %31, label %32, label %39, !dbg !949

32:                                               ; preds = %28
  %33 = fdiv float 1.200000e+03, %30, !dbg !950
    #dbg_value(float %33, !910, !DIExpression(), !912)
  %34 = load float, ptr %4, align 4, !dbg !952
  %35 = fmul float %33, %34, !dbg !953
  store float %35, ptr %4, align 4, !dbg !954, !DIAssignID !955
    #dbg_assign(float %35, !907, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !955, ptr %4, !DIExpression(), !912)
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !956
  %37 = load float, ptr %36, align 4, !dbg !957
  %38 = fmul float %33, %37, !dbg !958
  store float %38, ptr %36, align 4, !dbg !959, !DIAssignID !960
    #dbg_assign(float %38, !907, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !960, ptr %36, !DIExpression(), !912)
  br label %39, !dbg !961

39:                                               ; preds = %32, %28
  %40 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !962
  %41 = fmul float %40, 5.000000e+00, !dbg !963
  %42 = fsub float -5.000000e+00, %41, !dbg !964
  store float %42, ptr %29, align 4, !dbg !965, !DIAssignID !966
    #dbg_assign(float %42, !907, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !966, ptr %29, !DIExpression(), !912)
  %43 = call i32 @Port_Rand() #7, !dbg !967
  %44 = and i32 %43, 1, !dbg !969
  %45 = icmp eq i32 %44, 0, !dbg !970
  br i1 %45, label %52, label %46, !dbg !971

46:                                               ; preds = %39
  %47 = load float, ptr %4, align 4, !dbg !972
  %48 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !974
  %49 = fmul float %47, %48, !dbg !975
  %50 = load float, ptr %4, align 4, !dbg !976
  %51 = fadd float %50, %49, !dbg !977
  store float %51, ptr %4, align 4, !dbg !978, !DIAssignID !979
    #dbg_assign(float %51, !907, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !979, ptr %4, !DIExpression(), !912)
  br label %52, !dbg !980

52:                                               ; preds = %46, %39
  %53 = call i32 @Port_Rand() #7, !dbg !981
  %54 = and i32 %53, 1, !dbg !983
  %55 = icmp eq i32 %54, 0, !dbg !984
  br i1 %55, label %62, label %56, !dbg !985

56:                                               ; preds = %52
  %57 = load float, ptr %29, align 4, !dbg !986
  %58 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !988
  %59 = fmul float %57, %58, !dbg !989
  %60 = load float, ptr %29, align 4, !dbg !990
  %61 = fadd float %60, %59, !dbg !991
  store float %61, ptr %29, align 4, !dbg !992, !DIAssignID !993
    #dbg_assign(float %61, !907, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !993, ptr %29, !DIExpression(), !912)
  br label %62, !dbg !994

62:                                               ; preds = %56, %52
  %63 = call i32 @Port_Rand() #7, !dbg !995
  %64 = and i32 %63, 1, !dbg !997
  %65 = icmp eq i32 %64, 0, !dbg !998
  br i1 %65, label %73, label %66, !dbg !999

66:                                               ; preds = %62
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1000
  %68 = load float, ptr %67, align 4, !dbg !1000
  %69 = call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1002
  %70 = fmul float %68, %69, !dbg !1003
  %71 = load float, ptr %67, align 4, !dbg !1004
  %72 = fadd float %71, %70, !dbg !1005
  store float %72, ptr %67, align 4, !dbg !1006, !DIAssignID !1007
    #dbg_assign(float %72, !907, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1007, ptr %67, !DIExpression(), !912)
  br label %73, !dbg !1008

73:                                               ; preds = %66, %62
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !1009
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1010
  call void @Rigid_SetVelocity(ptr noundef %75, ptr noundef nonnull %4, ptr noundef %2) #7, !dbg !1011
  br label %76, !dbg !1012

76:                                               ; preds = %73, %26
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1012
  ret void, !dbg !1013
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgRigid_Release(i32 noundef %0) local_unnamed_addr #5 !dbg !1014 {
    #dbg_value(i32 %0, !1018, !DIExpression(), !1020)
    #dbg_value(i32 %0, !139, !DIExpression(), !1021)
  %2 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1023
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 73732, !dbg !1024
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !1021)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !1021)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1021
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1025
  br i1 %5, label %17, label %6, !dbg !1026

6:                                                ; preds = %1, %13
  %7 = phi ptr addrspace(271) [ %15, %13 ], [ %4, %1 ]
    #dbg_value(ptr addrspace(271) %7, !142, !DIExpression(), !1021)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1027
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1027
  %10 = icmp eq i32 %9, %0, !dbg !1028
  br i1 %10, label %11, label %13, !dbg !1029

11:                                               ; preds = %6
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1030
  br label %17, !dbg !1031

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1032
    #dbg_value(ptr addrspace(271) %14, !141, !DIExpression(), !1021)
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1021
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !1021)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1033
  br i1 %16, label %17, label %6, !dbg !1034, !llvm.loop !1035

17:                                               ; preds = %13, %1, %11
  %18 = phi ptr [ %12, %11 ], [ null, %1 ], [ null, %13 ], !dbg !1021
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1038
    #dbg_value(ptr addrspace(271) %19, !1019, !DIExpression(), !1020)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1039
  br i1 %20, label %44, label %21, !dbg !1041

21:                                               ; preds = %17
  %22 = icmp eq ptr addrspace(271) %4, %19, !dbg !1042
  br i1 %22, label %23, label %26, !dbg !1044

23:                                               ; preds = %21
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !1045
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1047
  store ptr addrspace(271) %25, ptr addrspace(271) %3, align 4, !dbg !1048
  br label %37, !dbg !1049

26:                                               ; preds = %21
  %27 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !1050
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1053
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1054
  br i1 %28, label %33, label %31, !dbg !1055

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1056
  store ptr addrspace(271) %30, ptr addrspace(271) %32, align 4, !dbg !1058
  br label %33, !dbg !1059

33:                                               ; preds = %26, %31
  %34 = icmp eq ptr addrspace(271) %30, null, !dbg !1060
  br i1 %34, label %37, label %35, !dbg !1062

35:                                               ; preds = %33
  %36 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !1063
  store ptr addrspace(271) %36, ptr addrspace(271) %30, align 8, !dbg !1065
  br label %37, !dbg !1066

37:                                               ; preds = %33, %35, %23
  %38 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1067
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 73728, !dbg !1068
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 8, !dbg !1069
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !1070
  store ptr addrspace(271) %40, ptr addrspace(271) %41, align 4, !dbg !1071
  %42 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1072
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 73728, !dbg !1073
  store ptr addrspace(271) %19, ptr addrspace(271) %43, align 8, !dbg !1074
  br label %44, !dbg !1075

44:                                               ; preds = %17, %37
  ret void, !dbg !1076
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgRigid_Update() local_unnamed_addr #2 !dbg !1077 {
    #dbg_value(float 0.000000e+00, !1079, !DIExpression(), !1080)
  %1 = tail call ptr @Battle_GetWork() #7, !dbg !1081
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1083
  %3 = load i64, ptr %2, align 8, !dbg !1083
  %4 = and i64 %3, 256, !dbg !1084
  %5 = icmp eq i64 %4, 0, !dbg !1085
  br i1 %5, label %6, label %106, !dbg !1086

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1087
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 73732, !dbg !1088
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1088
  tail call void @StgRigidList_BeginFrame(ptr addrspace(271) noundef %9) #9, !dbg !1089
  br label %10, !dbg !1090

10:                                               ; preds = %70, %6
  %11 = phi float [ 0.000000e+00, %6 ], [ %12, %70 ], !dbg !1080
    #dbg_value(float %11, !1079, !DIExpression(), !1080)
  %12 = fadd float %11, 0x3F9113B000000000, !dbg !1091
    #dbg_value(float %12, !1079, !DIExpression(), !1080)
  %13 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1093
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 73732, !dbg !1094
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1094
    #dbg_value(ptr addrspace(271) %15, !322, !DIExpression(), !1095)
    #dbg_value(ptr addrspace(271) poison, !324, !DIExpression(), !1095)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1097
  br i1 %16, label %33, label %17, !dbg !1098

17:                                               ; preds = %10, %25
  %18 = phi ptr addrspace(271) [ %27, %25 ], [ %15, %10 ]
    #dbg_value(ptr addrspace(271) %18, !323, !DIExpression(), !1095)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 560, !dbg !1099
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !1099
  %21 = icmp eq i32 %20, 0, !dbg !1100
  br i1 %21, label %22, label %25, !dbg !1101

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !1102
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1103
  tail call void @Rigid_UpdateCenter(ptr noundef %24) #7, !dbg !1104
  tail call void @Rigid_SyncSpheres(ptr noundef %24) #7, !dbg !1105
  br label %25, !dbg !1106

25:                                               ; preds = %22, %17
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1107
    #dbg_value(ptr addrspace(271) %26, !324, !DIExpression(), !1095)
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1108
    #dbg_value(ptr addrspace(271) poison, !324, !DIExpression(), !1095)
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1109
  br i1 %28, label %29, label %17, !dbg !1110, !llvm.loop !1111

29:                                               ; preds = %25
  %30 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1114
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 73732
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1115
  br label %33, !dbg !1114

33:                                               ; preds = %29, %10
  %34 = phi ptr addrspace(271) [ %32, %29 ], [ null, %10 ], !dbg !1115
  tail call void @StgRigidList_Collide(ptr addrspace(271) noundef %34) #9, !dbg !1116
  %35 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1117
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 73732, !dbg !1118
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1118
    #dbg_value(ptr addrspace(271) %37, !472, !DIExpression(), !1119)
    #dbg_value(ptr addrspace(271) poison, !474, !DIExpression(), !1119)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1121
  br i1 %38, label %70, label %39, !dbg !1122

39:                                               ; preds = %33, %49
  %40 = phi ptr addrspace(271) [ %51, %49 ], [ %37, %33 ]
    #dbg_value(ptr addrspace(271) %40, !473, !DIExpression(), !1119)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 560, !dbg !1123
  %42 = load i32, ptr addrspace(271) %41, align 8, !dbg !1123
  %43 = icmp eq i32 %42, 0, !dbg !1124
  br i1 %43, label %44, label %49, !dbg !1125

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !1126
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1127
  tail call void @Rigid_AddGravity(ptr noundef %46) #7, !dbg !1128
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !1129
  %48 = load float, ptr addrspace(271) %47, align 8, !dbg !1129
  tail call void @Rigid_Damp(ptr noundef %46, float noundef %48) #7, !dbg !1130
  br label %49, !dbg !1131

49:                                               ; preds = %44, %39
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !1132
    #dbg_value(ptr addrspace(271) %50, !474, !DIExpression(), !1119)
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !1133
    #dbg_value(ptr addrspace(271) poison, !474, !DIExpression(), !1119)
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !1134
  br i1 %52, label %53, label %39, !dbg !1135, !llvm.loop !1136

53:                                               ; preds = %49
  %54 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1139
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 73732
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1140
    #dbg_value(ptr addrspace(271) %56, !504, !DIExpression(), !1141)
    #dbg_value(ptr addrspace(271) poison, !506, !DIExpression(), !1141)
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !1143
  br i1 %57, label %70, label %58, !dbg !1144

58:                                               ; preds = %53, %66
  %59 = phi ptr addrspace(271) [ %68, %66 ], [ %56, %53 ]
    #dbg_value(ptr addrspace(271) %59, !505, !DIExpression(), !1141)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 560, !dbg !1145
  %61 = load i32, ptr addrspace(271) %60, align 8, !dbg !1145
  %62 = icmp eq i32 %61, 0, !dbg !1146
  br i1 %62, label %63, label %66, !dbg !1147

63:                                               ; preds = %58
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !1148
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1149
  tail call void @Rigid_Step(ptr noundef %65, float noundef 0x3F9113B000000000) #7, !dbg !1150
  br label %66, !dbg !1151

66:                                               ; preds = %63, %58
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1152
    #dbg_value(ptr addrspace(271) %67, !506, !DIExpression(), !1141)
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !1153
    #dbg_value(ptr addrspace(271) poison, !506, !DIExpression(), !1141)
  %69 = icmp eq ptr addrspace(271) %68, null, !dbg !1154
  br i1 %69, label %70, label %58, !dbg !1155, !llvm.loop !1156

70:                                               ; preds = %66, %33, %53
  %71 = fcmp ugt float %12, 0x3FC5555540000000, !dbg !1159
  br i1 %71, label %72, label %10, !dbg !1160, !llvm.loop !1161

72:                                               ; preds = %70
  %73 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1163
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 73732, !dbg !1164
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !1164
    #dbg_value(ptr addrspace(271) %75, !531, !DIExpression(), !1165)
    #dbg_value(ptr addrspace(271) poison, !533, !DIExpression(), !1165)
  %76 = icmp eq ptr addrspace(271) %75, null, !dbg !1167
  br i1 %76, label %100, label %77, !dbg !1168

77:                                               ; preds = %72, %92
  %78 = phi ptr addrspace(271) [ %94, %92 ], [ %75, %72 ]
    #dbg_value(ptr addrspace(271) %78, !532, !DIExpression(), !1165)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 560, !dbg !1169
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !1169
  %81 = icmp eq i32 %80, 0, !dbg !1170
  br i1 %81, label %82, label %92, !dbg !1171

82:                                               ; preds = %77
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 16, !dbg !1172
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1173
  tail call void @StgRigid_ClampToStage(ptr noundef %84) #9, !dbg !1174
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 244, !dbg !1175
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1175
  %87 = icmp eq i32 %86, 0, !dbg !1176
  br i1 %87, label %90, label %88, !dbg !1177

88:                                               ; preds = %82
  %89 = tail call i32 @Rigid_CheckRest(ptr noundef %84) #7, !dbg !1178
  br label %90, !dbg !1179

90:                                               ; preds = %88, %82
  %91 = phi i32 [ %89, %88 ], [ 0, %82 ]
  store i32 %91, ptr addrspace(271) %79, align 8, !dbg !1180
  br label %92, !dbg !1181

92:                                               ; preds = %90, %77
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !1181
    #dbg_value(ptr addrspace(271) %93, !533, !DIExpression(), !1165)
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !1182
    #dbg_value(ptr addrspace(271) poison, !533, !DIExpression(), !1165)
  %95 = icmp eq ptr addrspace(271) %94, null, !dbg !1183
  br i1 %95, label %96, label %77, !dbg !1184, !llvm.loop !1185

96:                                               ; preds = %92
  %97 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1188
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 73732
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !1189
  br label %100, !dbg !1188

100:                                              ; preds = %96, %72
  %101 = phi ptr addrspace(271) [ %99, %96 ], [ null, %72 ], !dbg !1189
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !1188
  %103 = tail call i32 @StgRigidList_Count(ptr noundef %102) #7, !dbg !1190
  %104 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1191
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 73740, !dbg !1192
  store i32 %103, ptr addrspace(271) %105, align 4, !dbg !1193
  br label %106, !dbg !1194

106:                                              ; preds = %0, %100
  ret void, !dbg !1195
}

; Function Attrs: noimplicitfloat
declare !dbg !1196 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1210 dso_local i32 @StgRigidList_Count(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgRigid_GetMatrix(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1213 {
    #dbg_value(ptr %0, !1217, !DIExpression(), !1220)
    #dbg_value(i32 %1, !1218, !DIExpression(), !1220)
    #dbg_value(i32 %1, !139, !DIExpression(), !1221)
  %3 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1223
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 73732, !dbg !1224
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !1221)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !1221)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1221
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1225
  br i1 %6, label %18, label %7, !dbg !1226

7:                                                ; preds = %2, %14
  %8 = phi ptr addrspace(271) [ %16, %14 ], [ %5, %2 ]
    #dbg_value(ptr addrspace(271) %8, !142, !DIExpression(), !1221)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1227
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1227
  %11 = icmp eq i32 %10, %1, !dbg !1228
  br i1 %11, label %12, label %14, !dbg !1229

12:                                               ; preds = %7
  %13 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1230
  br label %18, !dbg !1231

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1232
    #dbg_value(ptr addrspace(271) %15, !141, !DIExpression(), !1221)
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1221
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !1221)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1233
  br i1 %17, label %18, label %7, !dbg !1234, !llvm.loop !1235

18:                                               ; preds = %14, %2, %12
  %19 = phi ptr [ %13, %12 ], [ null, %2 ], [ null, %14 ], !dbg !1221
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1238
    #dbg_value(ptr addrspace(271) %20, !1219, !DIExpression(), !1220)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !1239
  br i1 %21, label %25, label %22, !dbg !1241

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !1242
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1244
  tail call void @Rigid_GetMatrix(ptr noundef %0, ptr noundef %24) #7, !dbg !1245
  br label %25, !dbg !1246

25:                                               ; preds = %18, %22
  %26 = phi i32 [ 1, %22 ], [ 0, %18 ], !dbg !1220
  ret i32 %26, !dbg !1247
}

; Function Attrs: noimplicitfloat
declare !dbg !1248 dso_local void @Rigid_GetMatrix(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @StgRigid_GetSphere(i32 noundef %0) local_unnamed_addr #0 !dbg !1251 {
    #dbg_value(i32 %0, !1255, !DIExpression(), !1257)
    #dbg_value(i32 %0, !139, !DIExpression(), !1258)
  %2 = load ptr addrspace(271), ptr @gStgRigid, align 4, !dbg !1260
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 73732, !dbg !1261
    #dbg_value(ptr addrspace(271) poison, !140, !DIExpression(), !1258)
    #dbg_value(ptr addrspace(271) undef, !141, !DIExpression(), !1258)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1258
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1262
  br i1 %5, label %17, label %6, !dbg !1263

6:                                                ; preds = %1, %13
  %7 = phi ptr addrspace(271) [ %15, %13 ], [ %4, %1 ]
    #dbg_value(ptr addrspace(271) %7, !142, !DIExpression(), !1258)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1264
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1264
  %10 = icmp eq i32 %9, %0, !dbg !1265
  br i1 %10, label %11, label %13, !dbg !1266

11:                                               ; preds = %6
  %12 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1267
  br label %17, !dbg !1268

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1269
    #dbg_value(ptr addrspace(271) %14, !141, !DIExpression(), !1258)
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1258
    #dbg_value(ptr addrspace(271) poison, !141, !DIExpression(), !1258)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1270
  br i1 %16, label %17, label %6, !dbg !1271, !llvm.loop !1272

17:                                               ; preds = %13, %1, %11
  %18 = phi ptr [ %12, %11 ], [ null, %1 ], [ null, %13 ], !dbg !1258
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1275
    #dbg_value(ptr addrspace(271) %19, !1256, !DIExpression(), !1257)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1276
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 480, !dbg !1278
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1278
  %23 = select i1 %20, ptr null, ptr %22, !dbg !1278
  ret ptr %23, !dbg !1279
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @StgAabb_SetEmpty(ptr noundef writeonly captures(none) initializes((0, 24)) %0) local_unnamed_addr #6 !dbg !1280 {
    #dbg_value(ptr %0, !1291, !DIExpression(), !1293)
    #dbg_value(float 1.000000e+10, !1292, !DIExpression(), !1293)
  store float 1.000000e+10, ptr %0, align 4, !dbg !1294
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1295
  store float 1.000000e+10, ptr %2, align 4, !dbg !1296
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1297
  store float 1.000000e+10, ptr %3, align 4, !dbg !1298
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1299
  store float -1.000000e+10, ptr %4, align 4, !dbg !1300
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1301
  store float -1.000000e+10, ptr %5, align 4, !dbg !1302
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1303
  store float -1.000000e+10, ptr %6, align 4, !dbg !1304
  ret void, !dbg !1305
}

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!37, !38, !39, !40, !41, !42, !43}
!llvm.ident = !{!44}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/stg_d.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRigidHits", file: !5, line: 39, baseType: !6)
!5 = !DIFile(filename: "include/battle/stg_d.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRigidHits", file: !5, line: 35, size: 640, elements: !7)
!7 = !{!8, !12, !18}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !6, file: !5, line: 36, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !6, file: !5, line: 37, baseType: !13, size: 96, offset: 32)
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !16)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !15)
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !{!17}
!17 = !DISubrange(count: 3)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "tri", scope: !6, file: !5, line: 38, baseType: !19, size: 512, offset: 128)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 512, elements: !35)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRigidTri", file: !5, line: 33, baseType: !21)
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRigidTri", file: !5, line: 30, size: 512, elements: !22)
!22 = !{!23, !34}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !21, file: !5, line: 31, baseType: !24, size: 384)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 384, elements: !16)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !26, line: 13, baseType: !27)
!26 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !26, line: 8, size: 128, elements: !28)
!28 = !{!29, !31, !32, !33}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !27, file: !26, line: 9, baseType: !30, size: 32)
!30 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !27, file: !26, line: 10, baseType: !30, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !27, file: !26, line: 11, baseType: !30, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !27, file: !26, line: 12, baseType: !30, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !21, file: !5, line: 32, baseType: !25, size: 128, offset: 384)
!35 = !{!36}
!36 = !DISubrange(count: 1)
!37 = !{i32 7, !"Dwarf Version", i32 4}
!38 = !{i32 2, !"Debug Info Version", i32 3}
!39 = !{i32 1, !"wchar_size", i32 2}
!40 = !{i32 8, !"PIC Level", i32 2}
!41 = !{i32 7, !"uwtable", i32 2}
!42 = !{i32 1, !"MaxTLSAlign", i32 65536}
!43 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!44 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!45 = distinct !DISubprogram(name: "StgRigidList_Last", scope: !46, file: !46, line: 50, type: !47, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !118, keyInstructions: true)
!46 = !DIFile(filename: "src/battle/stg_d.c", directory: "/src")
!47 = !DISubroutineType(types: !48)
!48 = !{!49, !117}
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRigidNode", file: !5, line: 49, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRigidNode", file: !5, line: 41, size: 4608, elements: !52)
!52 = !{!53, !55, !56, !58, !59, !115, !116}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !51, file: !5, line: 42, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !51, file: !5, line: 43, baseType: !54, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "damp", scope: !51, file: !5, line: 44, baseType: !57, size: 32, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !30)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !51, file: !5, line: 45, baseType: !14, size: 32, offset: 96)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !51, file: !5, line: 46, baseType: !60, size: 4352, offset: 128)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidBody", file: !61, line: 85, baseType: !62)
!61 = !DIFile(filename: "include/sys/rigid.h", directory: "/src")
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidBody", file: !61, line: 58, size: 4352, elements: !63)
!63 = !{!64, !65, !66, !67, !68, !69, !70, !71, !72, !81, !82, !83, !84, !85, !86, !87, !88, !92, !93, !94, !95, !101, !111, !112, !113, !114}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !62, file: !61, line: 59, baseType: !14, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "prevFlags", scope: !62, file: !61, line: 60, baseType: !14, size: 32, offset: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "mass", scope: !62, file: !61, line: 61, baseType: !57, size: 32, offset: 64)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !62, file: !61, line: 62, baseType: !14, size: 32, offset: 96)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "inertia", scope: !62, file: !61, line: 63, baseType: !25, size: 128, offset: 128)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "localCenter", scope: !62, file: !61, line: 64, baseType: !25, size: 128, offset: 256)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !62, file: !61, line: 65, baseType: !25, size: 128, offset: 384)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !62, file: !61, line: 66, baseType: !25, size: 128, offset: 512)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !62, file: !61, line: 67, baseType: !73, size: 512, offset: 640)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mat3", file: !61, line: 47, baseType: !74)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !26, line: 27, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !26, line: 25, size: 512, elements: !76)
!76 = !{!77}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !75, file: !26, line: 26, baseType: !78, size: 512)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 512, elements: !79)
!79 = !{!80, !80}
!80 = !DISubrange(count: 4)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !62, file: !61, line: 68, baseType: !25, size: 128, offset: 1152)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "angVel", scope: !62, file: !61, line: 69, baseType: !25, size: 128, offset: 1280)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "force", scope: !62, file: !61, line: 70, baseType: !25, size: 128, offset: 1408)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "torque", scope: !62, file: !61, line: 71, baseType: !25, size: 128, offset: 1536)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "angVelBody", scope: !62, file: !61, line: 72, baseType: !25, size: 128, offset: 1664)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !62, file: !61, line: 73, baseType: !14, size: 32, offset: 1792)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !62, file: !61, line: 74, baseType: !14, size: 32, offset: 1824)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !62, file: !61, line: 75, baseType: !89, size: 64, offset: 1856)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 2)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !62, file: !61, line: 76, baseType: !25, size: 128, offset: 1920)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "prevRot", scope: !62, file: !61, line: 77, baseType: !73, size: 512, offset: 2048)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "moved", scope: !62, file: !61, line: 78, baseType: !57, size: 32, offset: 2560)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !62, file: !61, line: 79, baseType: !96, size: 1120, offset: 2592)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 1120, elements: !99)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !98)
!98 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!99 = !{!100}
!100 = !DISubrange(count: 140)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "prevSphere", scope: !62, file: !61, line: 80, baseType: !102, size: 256, offset: 3712)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "RigidSphere", file: !61, line: 56, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RigidSphere", file: !61, line: 51, size: 256, elements: !104)
!104 = !{!105, !106, !107, !108}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !103, file: !61, line: 52, baseType: !25, size: 128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !103, file: !61, line: 53, baseType: !57, size: 32, offset: 128)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !103, file: !61, line: 54, baseType: !57, size: 32, offset: 160)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "pad18", scope: !103, file: !61, line: 55, baseType: !109, size: 64, offset: 192)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !10, line: 19, baseType: !110)
!110 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !62, file: !61, line: 81, baseType: !102, size: 256, offset: 3968)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !62, file: !61, line: 82, baseType: !109, size: 64, offset: 4224)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "forceSum", scope: !62, file: !61, line: 83, baseType: !57, size: 32, offset: 4288)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk21C", scope: !62, file: !61, line: 84, baseType: !14, size: 32, offset: 4320)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "resting", scope: !51, file: !5, line: 47, baseType: !14, size: 32, offset: 4480)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !51, file: !5, line: 48, baseType: !13, size: 96, offset: 4512)
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!118 = !{!119, !120, !122}
!119 = !DILocalVariable(name: "head", arg: 1, scope: !45, file: !46, line: 50, type: !117)
!120 = !DILocalVariable(name: "link", scope: !45, file: !46, line: 51, type: !121)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!122 = !DILocalVariable(name: "last", scope: !45, file: !46, line: 52, type: !117)
!123 = !DILocation(line: 0, scope: !45)
!124 = !DILocation(line: 54, column: 18, scope: !45, atomGroup: 41, atomRank: 1)
!125 = !DILocation(line: 54, column: 5, scope: !45, atomGroup: 42, atomRank: 1)
!126 = !DILocation(line: 56, column: 23, scope: !127, atomGroup: 6, atomRank: 2)
!127 = distinct !DILexicalBlock(scope: !45, file: !46, line: 54, column: 24)
!128 = !DILocation(line: 54, column: 5, scope: !45)
!129 = !DILocation(line: 54, column: 18, scope: !45, atomGroup: 3, atomRank: 1)
!130 = !DILocation(line: 54, column: 5, scope: !45, atomGroup: 4, atomRank: 1)
!131 = distinct !{!131, !128, !132}
!132 = !DILocation(line: 57, column: 5, scope: !45)
!133 = !DILocation(line: 58, column: 12, scope: !45, atomGroup: 8, atomRank: 2)
!134 = !DILocation(line: 58, column: 5, scope: !45, atomGroup: 8, atomRank: 1)
!135 = distinct !DISubprogram(name: "StgRigid_Find", scope: !46, file: !46, line: 62, type: !136, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !138, keyInstructions: true)
!136 = !DISubroutineType(types: !137)
!137 = !{!49, !14}
!138 = !{!139, !140, !141, !142}
!139 = !DILocalVariable(name: "id", arg: 1, scope: !135, file: !46, line: 62, type: !14)
!140 = !DILocalVariable(name: "head", scope: !135, file: !46, line: 63, type: !117)
!141 = !DILocalVariable(name: "link", scope: !135, file: !46, line: 64, type: !121)
!142 = !DILocalVariable(name: "n", scope: !135, file: !46, line: 65, type: !117)
!143 = !DILocation(line: 0, scope: !135)
!144 = !DILocation(line: 63, column: 42, scope: !135)
!145 = !DILocation(line: 63, column: 53, scope: !135)
!146 = !DILocation(line: 67, column: 18, scope: !135, atomGroup: 43, atomRank: 1)
!147 = !DILocation(line: 67, column: 5, scope: !135, atomGroup: 44, atomRank: 1)
!148 = !DILocation(line: 69, column: 16, scope: !149)
!149 = distinct !DILexicalBlock(scope: !150, file: !46, line: 69, column: 13)
!150 = distinct !DILexicalBlock(scope: !135, file: !46, line: 67, column: 24)
!151 = !DILocation(line: 69, column: 19, scope: !149, atomGroup: 6, atomRank: 2)
!152 = !DILocation(line: 69, column: 19, scope: !149, atomGroup: 6, atomRank: 1)
!153 = !DILocation(line: 70, column: 20, scope: !154, atomGroup: 7, atomRank: 2)
!154 = distinct !DILexicalBlock(scope: !149, file: !46, line: 69, column: 26)
!155 = !DILocation(line: 70, column: 13, scope: !154, atomGroup: 7, atomRank: 1)
!156 = !DILocation(line: 72, column: 20, scope: !150, atomGroup: 8, atomRank: 2)
!157 = !DILocation(line: 67, column: 18, scope: !135, atomGroup: 3, atomRank: 1)
!158 = !DILocation(line: 67, column: 5, scope: !135, atomGroup: 4, atomRank: 1)
!159 = distinct !{!159, !160, !161}
!160 = !DILocation(line: 67, column: 5, scope: !135)
!161 = !DILocation(line: 73, column: 5, scope: !135)
!162 = !DILocation(line: 75, column: 1, scope: !135, atomGroup: 10, atomRank: 1)
!163 = distinct !DISubprogram(name: "StgRigid_ClampToStage", scope: !46, file: !46, line: 79, type: !164, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !167, keyInstructions: true)
!164 = !DISubroutineType(types: !165)
!165 = !{null, !166}
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!167 = !{!168, !169, !170, !171, !172}
!168 = !DILocalVariable(name: "body", arg: 1, scope: !163, file: !46, line: 79, type: !166)
!169 = !DILocalVariable(name: "v", scope: !163, file: !46, line: 80, type: !25)
!170 = !DILocalVariable(name: "dist", scope: !163, file: !46, line: 81, type: !57)
!171 = !DILocalVariable(name: "limit", scope: !163, file: !46, line: 82, type: !57)
!172 = !DILocalVariable(name: "k", scope: !173, file: !46, line: 90, type: !57)
!173 = distinct !DILexicalBlock(scope: !174, file: !46, line: 89, column: 23)
!174 = distinct !DILexicalBlock(scope: !163, file: !46, line: 89, column: 9)
!175 = !DILocation(line: 0, scope: !163)
!176 = !DILocation(line: 85, column: 17, scope: !163)
!177 = !DILocation(line: 85, column: 21, scope: !163, atomGroup: 2, atomRank: 2)
!178 = !DILocation(line: 86, column: 21, scope: !163)
!179 = !DILocation(line: 86, column: 21, scope: !163, atomGroup: 3, atomRank: 2)
!180 = !DILocation(line: 87, column: 27, scope: !163)
!181 = !DILocation(line: 87, column: 39, scope: !163)
!182 = !DILocation(line: 87, column: 33, scope: !163)
!183 = !DILocation(line: 87, column: 12, scope: !163)
!184 = !DILocation(line: 87, column: 65, scope: !163)
!185 = !DILocation(line: 87, column: 46, scope: !163, atomGroup: 4, atomRank: 2)
!186 = !DILocation(line: 88, column: 13, scope: !163, atomGroup: 5, atomRank: 2)
!187 = !DILocation(line: 89, column: 15, scope: !174, atomGroup: 6, atomRank: 2)
!188 = !DILocation(line: 89, column: 15, scope: !174, atomGroup: 6, atomRank: 1)
!189 = !DILocation(line: 90, column: 23, scope: !173, atomGroup: 7, atomRank: 2)
!190 = !DILocation(line: 0, scope: !173)
!191 = !DILocation(line: 92, column: 21, scope: !173)
!192 = !DILocation(line: 92, column: 21, scope: !173, atomGroup: 8, atomRank: 2)
!193 = !DILocation(line: 92, column: 21, scope: !173, atomGroup: 8, atomRank: 1)
!194 = !DILocation(line: 93, column: 21, scope: !173)
!195 = !DILocation(line: 93, column: 21, scope: !173, atomGroup: 9, atomRank: 2)
!196 = !DILocation(line: 93, column: 21, scope: !173, atomGroup: 9, atomRank: 1)
!197 = !DILocation(line: 94, column: 15, scope: !173)
!198 = !DILocation(line: 94, column: 24, scope: !173)
!199 = !DILocation(line: 94, column: 24, scope: !173, atomGroup: 10, atomRank: 2)
!200 = !DILocation(line: 94, column: 24, scope: !173, atomGroup: 10, atomRank: 1)
!201 = !DILocation(line: 95, column: 22, scope: !173)
!202 = !DILocation(line: 95, column: 24, scope: !173)
!203 = !DILocation(line: 95, column: 24, scope: !173, atomGroup: 11, atomRank: 2)
!204 = !DILocation(line: 95, column: 24, scope: !173, atomGroup: 11, atomRank: 1)
!205 = !DILocation(line: 96, column: 22, scope: !173)
!206 = !DILocation(line: 96, column: 24, scope: !173)
!207 = !DILocation(line: 96, column: 24, scope: !173, atomGroup: 12, atomRank: 2)
!208 = !DILocation(line: 96, column: 24, scope: !173, atomGroup: 12, atomRank: 1)
!209 = !DILocation(line: 97, column: 15, scope: !173)
!210 = !DILocation(line: 97, column: 28, scope: !173)
!211 = !DILocation(line: 97, column: 28, scope: !173, atomGroup: 13, atomRank: 2)
!212 = !DILocation(line: 97, column: 28, scope: !173, atomGroup: 13, atomRank: 1)
!213 = !DILocation(line: 98, column: 26, scope: !173)
!214 = !DILocation(line: 98, column: 28, scope: !173)
!215 = !DILocation(line: 98, column: 28, scope: !173, atomGroup: 14, atomRank: 2)
!216 = !DILocation(line: 98, column: 28, scope: !173, atomGroup: 14, atomRank: 1)
!217 = !DILocation(line: 99, column: 26, scope: !173)
!218 = !DILocation(line: 99, column: 28, scope: !173)
!219 = !DILocation(line: 99, column: 28, scope: !173, atomGroup: 15, atomRank: 2)
!220 = !DILocation(line: 99, column: 28, scope: !173, atomGroup: 15, atomRank: 1)
!221 = !DILocation(line: 100, column: 9, scope: !173)
!222 = !DILocation(line: 101, column: 5, scope: !173)
!223 = !DILocation(line: 102, column: 1, scope: !163, atomGroup: 16, atomRank: 1)
!224 = !DISubprogram(name: "Port_sqrtf", scope: !46, file: !46, line: 21, type: !225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!225 = !DISubroutineType(types: !226)
!226 = !{!30, !57}
!227 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !46, file: !46, line: 31, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!228 = !DISubroutineType(types: !229)
!229 = !{!57}
!230 = !DISubprogram(name: "Rigid_SyncSpheres", scope: !61, file: !61, line: 110, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = distinct !DISubprogram(name: "StgRigidList_BeginFrame", scope: !46, file: !46, line: 106, type: !232, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !234, keyInstructions: true)
!232 = !DISubroutineType(types: !233)
!233 = !{null, !117}
!234 = !{!235, !236, !237, !238, !239, !240}
!235 = !DILocalVariable(name: "head", arg: 1, scope: !231, file: !46, line: 106, type: !117)
!236 = !DILocalVariable(name: "sphere", scope: !231, file: !46, line: 107, type: !102)
!237 = !DILocalVariable(name: "water", scope: !231, file: !46, line: 108, type: !57)
!238 = !DILocalVariable(name: "n", scope: !231, file: !46, line: 109, type: !117)
!239 = !DILocalVariable(name: "link", scope: !231, file: !46, line: 110, type: !121)
!240 = !DILocalVariable(name: "hasWater", scope: !231, file: !46, line: 111, type: !14)
!241 = distinct !DIAssignID()
!242 = !DILocation(line: 0, scope: !231)
!243 = distinct !DIAssignID()
!244 = !DILocation(line: 107, column: 5, scope: !231)
!245 = !DILocation(line: 108, column: 5, scope: !231)
!246 = !DILocation(line: 113, column: 16, scope: !231, atomGroup: 1, atomRank: 2)
!247 = !DILocation(line: 114, column: 30, scope: !248, atomGroup: 45, atomRank: 1)
!248 = distinct !DILexicalBlock(scope: !231, file: !46, line: 114, column: 5)
!249 = !DILocation(line: 114, column: 5, scope: !231, atomGroup: 46, atomRank: 1)
!250 = !DILocation(line: 116, column: 30, scope: !251)
!251 = distinct !DILexicalBlock(scope: !248, file: !46, line: 114, column: 53)
!252 = !DILocation(line: 116, column: 26, scope: !251)
!253 = !DILocation(line: 116, column: 9, scope: !251)
!254 = !DILocation(line: 117, column: 9, scope: !251)
!255 = !DILocation(line: 118, column: 16, scope: !256)
!256 = distinct !DILexicalBlock(scope: !251, file: !46, line: 118, column: 13)
!257 = !DILocation(line: 118, column: 13, scope: !256, atomGroup: 6, atomRank: 2)
!258 = !DILocation(line: 118, column: 13, scope: !256, atomGroup: 6, atomRank: 1)
!259 = !DILocation(line: 121, column: 21, scope: !260)
!260 = distinct !DILexicalBlock(scope: !251, file: !46, line: 121, column: 13)
!261 = !DILocation(line: 121, column: 26, scope: !260, atomGroup: 8, atomRank: 2)
!262 = !DILocation(line: 121, column: 31, scope: !260, atomGroup: 8, atomRank: 1)
!263 = !DILocation(line: 121, column: 34, scope: !260)
!264 = !DILocation(line: 121, column: 34, scope: !260, atomGroup: 9, atomRank: 2)
!265 = !DILocation(line: 121, column: 31, scope: !260, atomGroup: 9, atomRank: 1)
!266 = !DILocation(line: 122, column: 45, scope: !267)
!267 = distinct !DILexicalBlock(scope: !260, file: !46, line: 121, column: 54)
!268 = !DILocation(line: 122, column: 36, scope: !267)
!269 = !DILocation(line: 122, column: 83, scope: !267)
!270 = !DILocation(line: 122, column: 100, scope: !267)
!271 = !DILocation(line: 122, column: 90, scope: !267)
!272 = !DILocation(line: 122, column: 106, scope: !267)
!273 = !DILocation(line: 122, column: 13, scope: !267)
!274 = !DILocation(line: 123, column: 51, scope: !267)
!275 = !DILocation(line: 123, column: 13, scope: !267)
!276 = !DILocation(line: 124, column: 9, scope: !267)
!277 = !DILocation(line: 125, column: 12, scope: !251)
!278 = !DILocation(line: 125, column: 17, scope: !251, atomGroup: 10, atomRank: 1)
!279 = !DILocation(line: 126, column: 13, scope: !280)
!280 = distinct !DILexicalBlock(scope: !251, file: !46, line: 126, column: 13)
!281 = !DILocation(line: 126, column: 13, scope: !280, atomGroup: 11, atomRank: 2)
!282 = !DILocation(line: 126, column: 32, scope: !280, atomGroup: 11, atomRank: 1)
!283 = !DILocation(line: 127, column: 25, scope: !284)
!284 = distinct !DILexicalBlock(scope: !285, file: !46, line: 127, column: 17)
!285 = distinct !DILexicalBlock(scope: !280, file: !46, line: 126, column: 45)
!286 = !DILocation(line: 127, column: 30, scope: !284, atomGroup: 13, atomRank: 2)
!287 = !DILocation(line: 127, column: 35, scope: !284, atomGroup: 13, atomRank: 1)
!288 = !DILocation(line: 127, column: 38, scope: !284)
!289 = !DILocation(line: 127, column: 72, scope: !284)
!290 = !DILocation(line: 127, column: 44, scope: !284, atomGroup: 14, atomRank: 2)
!291 = !DILocation(line: 127, column: 35, scope: !284, atomGroup: 14, atomRank: 1)
!292 = !DILocation(line: 128, column: 25, scope: !293, atomGroup: 15, atomRank: 1)
!293 = distinct !DILexicalBlock(scope: !284, file: !46, line: 127, column: 75)
!294 = !DILocation(line: 129, column: 13, scope: !293)
!295 = !DILocation(line: 114, column: 47, scope: !248, atomGroup: 16, atomRank: 2)
!296 = !DILocation(line: 114, column: 5, scope: !248)
!297 = !DILocation(line: 114, column: 30, scope: !248, atomGroup: 3, atomRank: 1)
!298 = !DILocation(line: 114, column: 5, scope: !231, atomGroup: 4, atomRank: 1)
!299 = distinct !{!299, !300, !301}
!300 = !DILocation(line: 114, column: 5, scope: !231)
!301 = !DILocation(line: 131, column: 5, scope: !231)
!302 = !DILocation(line: 132, column: 1, scope: !231)
!303 = !DILocation(line: 132, column: 1, scope: !231, atomGroup: 18, atomRank: 1)
!304 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !46, file: !46, line: 32, type: !305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DISubroutineType(types: !306)
!306 = !{!14, !307}
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!308 = !DISubprogram(name: "Rigid_BeginFrame", scope: !61, file: !61, line: 107, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubprogram(name: "BtlStage_IsReady", scope: !46, file: !46, line: 30, type: !310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!310 = !DISubroutineType(types: !311)
!311 = !{!14}
!312 = !DISubprogram(name: "ColSphere_Set", scope: !46, file: !46, line: 26, type: !313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!313 = !DISubroutineType(types: !314)
!314 = !{null, !315, !316, !57}
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!317 = !DISubprogram(name: "StgCol_CollectSphere", scope: !46, file: !46, line: 28, type: !318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!318 = !DISubroutineType(types: !319)
!319 = !{null, !315, !14}
!320 = distinct !DISubprogram(name: "StgRigidList_UpdateCenters", scope: !46, file: !46, line: 135, type: !232, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !321, keyInstructions: true)
!321 = !{!322, !323, !324}
!322 = !DILocalVariable(name: "head", arg: 1, scope: !320, file: !46, line: 135, type: !117)
!323 = !DILocalVariable(name: "n", scope: !320, file: !46, line: 136, type: !117)
!324 = !DILocalVariable(name: "link", scope: !320, file: !46, line: 137, type: !121)
!325 = !DILocation(line: 0, scope: !320)
!326 = !DILocation(line: 139, column: 30, scope: !327, atomGroup: 47, atomRank: 1)
!327 = distinct !DILexicalBlock(scope: !320, file: !46, line: 139, column: 5)
!328 = !DILocation(line: 139, column: 5, scope: !320, atomGroup: 48, atomRank: 1)
!329 = !DILocation(line: 141, column: 16, scope: !330)
!330 = distinct !DILexicalBlock(scope: !331, file: !46, line: 141, column: 13)
!331 = distinct !DILexicalBlock(scope: !327, file: !46, line: 139, column: 53)
!332 = !DILocation(line: 141, column: 13, scope: !330, atomGroup: 5, atomRank: 2)
!333 = !DILocation(line: 141, column: 13, scope: !330, atomGroup: 5, atomRank: 1)
!334 = !DILocation(line: 144, column: 32, scope: !331)
!335 = !DILocation(line: 144, column: 28, scope: !331)
!336 = !DILocation(line: 144, column: 9, scope: !331)
!337 = !DILocation(line: 145, column: 9, scope: !331)
!338 = !DILocation(line: 146, column: 5, scope: !331, atomGroup: 8, atomRank: 1)
!339 = !DILocation(line: 139, column: 47, scope: !327, atomGroup: 7, atomRank: 2)
!340 = !DILocation(line: 139, column: 5, scope: !327)
!341 = !DILocation(line: 139, column: 30, scope: !327, atomGroup: 2, atomRank: 1)
!342 = !DILocation(line: 139, column: 5, scope: !320, atomGroup: 3, atomRank: 1)
!343 = distinct !{!343, !344, !345}
!344 = !DILocation(line: 139, column: 5, scope: !320)
!345 = !DILocation(line: 146, column: 5, scope: !320)
!346 = !DILocation(line: 147, column: 1, scope: !320, atomGroup: 9, atomRank: 1)
!347 = !DISubprogram(name: "Rigid_UpdateCenter", scope: !61, file: !61, line: 101, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!348 = distinct !DISubprogram(name: "StgRigidList_Collide", scope: !46, file: !46, line: 150, type: !232, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !349, keyInstructions: true)
!349 = !{!350, !351, !352, !353, !354, !355, !356, !357}
!350 = !DILocalVariable(name: "head", arg: 1, scope: !348, file: !46, line: 150, type: !117)
!351 = !DILocalVariable(name: "hit", scope: !348, file: !46, line: 151, type: !25)
!352 = !DILocalVariable(name: "d", scope: !348, file: !46, line: 152, type: !25)
!353 = !DILocalVariable(name: "point", scope: !348, file: !46, line: 153, type: !25)
!354 = !DILocalVariable(name: "n", scope: !348, file: !46, line: 154, type: !117)
!355 = !DILocalVariable(name: "link", scope: !348, file: !46, line: 155, type: !121)
!356 = !DILocalVariable(name: "i", scope: !348, file: !46, line: 156, type: !9)
!357 = !DILocalVariable(name: "depth", scope: !358, file: !46, line: 171, type: !57)
!358 = distinct !DILexicalBlock(scope: !359, file: !46, line: 170, column: 120)
!359 = distinct !DILexicalBlock(scope: !360, file: !46, line: 170, column: 17)
!360 = distinct !DILexicalBlock(scope: !361, file: !46, line: 169, column: 85)
!361 = distinct !DILexicalBlock(scope: !362, file: !46, line: 169, column: 9)
!362 = distinct !DILexicalBlock(scope: !363, file: !46, line: 158, column: 53)
!363 = distinct !DILexicalBlock(scope: !348, file: !46, line: 158, column: 5)
!364 = distinct !DIAssignID()
!365 = !DILocation(line: 0, scope: !348)
!366 = distinct !DIAssignID()
!367 = distinct !DIAssignID()
!368 = !DILocation(line: 151, column: 5, scope: !348)
!369 = !DILocation(line: 152, column: 5, scope: !348)
!370 = !DILocation(line: 153, column: 5, scope: !348)
!371 = !DILocation(line: 158, column: 30, scope: !363, atomGroup: 51, atomRank: 1)
!372 = !DILocation(line: 158, column: 5, scope: !348, atomGroup: 52, atomRank: 1)
!373 = !DILocation(line: 160, column: 14, scope: !374)
!374 = distinct !DILexicalBlock(scope: !362, file: !46, line: 160, column: 13)
!375 = !DILocation(line: 160, column: 14, scope: !374, atomGroup: 5, atomRank: 2)
!376 = !DILocation(line: 160, column: 13, scope: !374, atomGroup: 5, atomRank: 1)
!377 = !DILocation(line: 163, column: 16, scope: !378)
!378 = distinct !DILexicalBlock(scope: !362, file: !46, line: 163, column: 13)
!379 = !DILocation(line: 163, column: 13, scope: !378, atomGroup: 7, atomRank: 2)
!380 = !DILocation(line: 163, column: 13, scope: !378, atomGroup: 7, atomRank: 1)
!381 = !DILocation(line: 166, column: 16, scope: !382)
!382 = distinct !DILexicalBlock(scope: !362, file: !46, line: 166, column: 13)
!383 = !DILocation(line: 166, column: 21, scope: !382)
!384 = !DILocation(line: 166, column: 26, scope: !382, atomGroup: 9, atomRank: 2)
!385 = !DILocation(line: 166, column: 26, scope: !382, atomGroup: 9, atomRank: 1)
!386 = !DILocation(line: 169, column: 26, scope: !361)
!387 = !DILocation(line: 169, column: 73, scope: !361)
!388 = !DILocation(line: 169, column: 23, scope: !361, atomGroup: 49, atomRank: 1)
!389 = !DILocation(line: 169, column: 9, scope: !362, atomGroup: 50, atomRank: 1)
!390 = !DILocation(line: 170, column: 111, scope: !359)
!391 = !DILocation(line: 170, column: 63, scope: !359)
!392 = !DILocation(line: 170, column: 62, scope: !359)
!393 = !DILocation(line: 170, column: 17, scope: !359)
!394 = !DILocation(line: 170, column: 17, scope: !359, atomGroup: 14, atomRank: 2)
!395 = !DILocation(line: 170, column: 17, scope: !359, atomGroup: 14, atomRank: 1)
!396 = !DILocation(line: 173, column: 17, scope: !358)
!397 = !DILocation(line: 174, column: 44, scope: !358)
!398 = !DILocation(line: 174, column: 64, scope: !358)
!399 = !DILocation(line: 174, column: 53, scope: !358)
!400 = !DILocation(line: 174, column: 51, scope: !358, atomGroup: 15, atomRank: 2)
!401 = !DILocation(line: 0, scope: !358)
!402 = !DILocation(line: 175, column: 53, scope: !358)
!403 = !DILocation(line: 175, column: 99, scope: !358)
!404 = !DILocation(line: 175, column: 59, scope: !358)
!405 = !DILocation(line: 175, column: 58, scope: !358)
!406 = !DILocation(line: 175, column: 113, scope: !358)
!407 = !DILocation(line: 175, column: 120, scope: !358)
!408 = !DILocation(line: 175, column: 143, scope: !358)
!409 = !DILocation(line: 175, column: 55, scope: !358, atomGroup: 16, atomRank: 2)
!410 = !DILocation(line: 175, column: 25, scope: !358, atomGroup: 16, atomRank: 1)
!411 = distinct !DIAssignID()
!412 = !DILocation(line: 176, column: 53, scope: !358)
!413 = !DILocation(line: 176, column: 99, scope: !358)
!414 = !DILocation(line: 176, column: 59, scope: !358)
!415 = !DILocation(line: 176, column: 58, scope: !358)
!416 = !DILocation(line: 176, column: 120, scope: !358)
!417 = !DILocation(line: 176, column: 143, scope: !358)
!418 = !DILocation(line: 176, column: 55, scope: !358, atomGroup: 17, atomRank: 2)
!419 = !DILocation(line: 176, column: 25, scope: !358, atomGroup: 17, atomRank: 1)
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 177, column: 53, scope: !358)
!422 = !DILocation(line: 177, column: 99, scope: !358)
!423 = !DILocation(line: 177, column: 59, scope: !358)
!424 = !DILocation(line: 177, column: 58, scope: !358)
!425 = !DILocation(line: 177, column: 120, scope: !358)
!426 = !DILocation(line: 177, column: 143, scope: !358)
!427 = !DILocation(line: 177, column: 55, scope: !358, atomGroup: 18, atomRank: 2)
!428 = !DILocation(line: 177, column: 25, scope: !358, atomGroup: 18, atomRank: 1)
!429 = distinct !DIAssignID()
!430 = !DILocation(line: 178, column: 25, scope: !358, atomGroup: 19, atomRank: 1)
!431 = distinct !DIAssignID()
!432 = !DILocation(line: 179, column: 94, scope: !358)
!433 = !DILocation(line: 179, column: 54, scope: !358)
!434 = !DILocation(line: 179, column: 53, scope: !358)
!435 = !DILocation(line: 179, column: 108, scope: !358)
!436 = !DILocation(line: 179, column: 52, scope: !358)
!437 = !DILocation(line: 179, column: 116, scope: !358)
!438 = !DILocation(line: 180, column: 34, scope: !358)
!439 = !DILocation(line: 179, column: 17, scope: !358)
!440 = !DILocation(line: 181, column: 13, scope: !358)
!441 = !DILocation(line: 169, column: 81, scope: !361, atomGroup: 20, atomRank: 2)
!442 = !DILocation(line: 169, column: 66, scope: !361)
!443 = !DILocation(line: 169, column: 23, scope: !361, atomGroup: 12, atomRank: 1)
!444 = !DILocation(line: 169, column: 9, scope: !362, atomGroup: 13, atomRank: 1)
!445 = distinct !{!445, !446, !447}
!446 = !DILocation(line: 169, column: 9, scope: !362)
!447 = !DILocation(line: 182, column: 9, scope: !362)
!448 = !DILocation(line: 158, column: 47, scope: !363, atomGroup: 22, atomRank: 2)
!449 = !DILocation(line: 158, column: 5, scope: !363)
!450 = !DILocation(line: 158, column: 30, scope: !363, atomGroup: 2, atomRank: 1)
!451 = !DILocation(line: 158, column: 5, scope: !348, atomGroup: 3, atomRank: 1)
!452 = distinct !{!452, !453, !454}
!453 = !DILocation(line: 158, column: 5, scope: !348)
!454 = !DILocation(line: 183, column: 5, scope: !348)
!455 = !DILocation(line: 184, column: 1, scope: !348)
!456 = !DILocation(line: 184, column: 1, scope: !348, atomGroup: 24, atomRank: 1)
!457 = !DISubprogram(name: "ColSphere_TestTri", scope: !46, file: !46, line: 27, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{!14, !316, !315, !460}
!460 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!461 = !DISubprogram(name: "Vec4_Sub", scope: !46, file: !46, line: 24, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{null, !316, !316, !316}
!464 = !DISubprogram(name: "Vec3_Dot", scope: !46, file: !46, line: 25, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{!57, !316, !316}
!467 = !DISubprogram(name: "Rigid_AddContact", scope: !61, file: !61, line: 102, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !166, !316, !316, !57, !57, !57}
!470 = distinct !DISubprogram(name: "StgRigidList_AddForces", scope: !46, file: !46, line: 187, type: !232, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !471, keyInstructions: true)
!471 = !{!472, !473, !474}
!472 = !DILocalVariable(name: "head", arg: 1, scope: !470, file: !46, line: 187, type: !117)
!473 = !DILocalVariable(name: "n", scope: !470, file: !46, line: 188, type: !117)
!474 = !DILocalVariable(name: "link", scope: !470, file: !46, line: 189, type: !121)
!475 = !DILocation(line: 0, scope: !470)
!476 = !DILocation(line: 191, column: 30, scope: !477, atomGroup: 53, atomRank: 1)
!477 = distinct !DILexicalBlock(scope: !470, file: !46, line: 191, column: 5)
!478 = !DILocation(line: 191, column: 5, scope: !470, atomGroup: 54, atomRank: 1)
!479 = !DILocation(line: 193, column: 16, scope: !480)
!480 = distinct !DILexicalBlock(scope: !481, file: !46, line: 193, column: 13)
!481 = distinct !DILexicalBlock(scope: !477, file: !46, line: 191, column: 53)
!482 = !DILocation(line: 193, column: 13, scope: !480, atomGroup: 5, atomRank: 2)
!483 = !DILocation(line: 193, column: 13, scope: !480, atomGroup: 5, atomRank: 1)
!484 = !DILocation(line: 196, column: 30, scope: !481)
!485 = !DILocation(line: 196, column: 26, scope: !481)
!486 = !DILocation(line: 196, column: 9, scope: !481)
!487 = !DILocation(line: 197, column: 33, scope: !481)
!488 = !DILocation(line: 197, column: 9, scope: !481)
!489 = !DILocation(line: 198, column: 5, scope: !481, atomGroup: 8, atomRank: 1)
!490 = !DILocation(line: 191, column: 47, scope: !477, atomGroup: 7, atomRank: 2)
!491 = !DILocation(line: 191, column: 5, scope: !477)
!492 = !DILocation(line: 191, column: 30, scope: !477, atomGroup: 2, atomRank: 1)
!493 = !DILocation(line: 191, column: 5, scope: !470, atomGroup: 3, atomRank: 1)
!494 = distinct !{!494, !495, !496}
!495 = !DILocation(line: 191, column: 5, scope: !470)
!496 = !DILocation(line: 198, column: 5, scope: !470)
!497 = !DILocation(line: 199, column: 1, scope: !470, atomGroup: 9, atomRank: 1)
!498 = !DISubprogram(name: "Rigid_AddGravity", scope: !61, file: !61, line: 99, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = !DISubprogram(name: "Rigid_Damp", scope: !61, file: !61, line: 100, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !166, !57}
!502 = distinct !DISubprogram(name: "StgRigidList_Step", scope: !46, file: !46, line: 202, type: !232, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !503, keyInstructions: true)
!503 = !{!504, !505, !506}
!504 = !DILocalVariable(name: "head", arg: 1, scope: !502, file: !46, line: 202, type: !117)
!505 = !DILocalVariable(name: "n", scope: !502, file: !46, line: 203, type: !117)
!506 = !DILocalVariable(name: "link", scope: !502, file: !46, line: 204, type: !121)
!507 = !DILocation(line: 0, scope: !502)
!508 = !DILocation(line: 206, column: 30, scope: !509, atomGroup: 55, atomRank: 1)
!509 = distinct !DILexicalBlock(scope: !502, file: !46, line: 206, column: 5)
!510 = !DILocation(line: 206, column: 5, scope: !502, atomGroup: 56, atomRank: 1)
!511 = !DILocation(line: 208, column: 16, scope: !512)
!512 = distinct !DILexicalBlock(scope: !513, file: !46, line: 208, column: 13)
!513 = distinct !DILexicalBlock(scope: !509, file: !46, line: 206, column: 53)
!514 = !DILocation(line: 208, column: 13, scope: !512, atomGroup: 5, atomRank: 2)
!515 = !DILocation(line: 208, column: 13, scope: !512, atomGroup: 5, atomRank: 1)
!516 = !DILocation(line: 211, column: 24, scope: !513)
!517 = !DILocation(line: 211, column: 20, scope: !513)
!518 = !DILocation(line: 211, column: 9, scope: !513)
!519 = !DILocation(line: 212, column: 5, scope: !513, atomGroup: 8, atomRank: 1)
!520 = !DILocation(line: 206, column: 47, scope: !509, atomGroup: 7, atomRank: 2)
!521 = !DILocation(line: 206, column: 5, scope: !509)
!522 = !DILocation(line: 206, column: 30, scope: !509, atomGroup: 2, atomRank: 1)
!523 = !DILocation(line: 206, column: 5, scope: !502, atomGroup: 3, atomRank: 1)
!524 = distinct !{!524, !525, !526}
!525 = !DILocation(line: 206, column: 5, scope: !502)
!526 = !DILocation(line: 212, column: 5, scope: !502)
!527 = !DILocation(line: 213, column: 1, scope: !502, atomGroup: 9, atomRank: 1)
!528 = !DISubprogram(name: "Rigid_Step", scope: !61, file: !61, line: 104, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = distinct !DISubprogram(name: "StgRigidList_EndFrame", scope: !46, file: !46, line: 216, type: !232, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !530, keyInstructions: true)
!530 = !{!531, !532, !533}
!531 = !DILocalVariable(name: "head", arg: 1, scope: !529, file: !46, line: 216, type: !117)
!532 = !DILocalVariable(name: "n", scope: !529, file: !46, line: 217, type: !117)
!533 = !DILocalVariable(name: "link", scope: !529, file: !46, line: 218, type: !121)
!534 = !DILocation(line: 0, scope: !529)
!535 = !DILocation(line: 220, column: 30, scope: !536, atomGroup: 57, atomRank: 1)
!536 = distinct !DILexicalBlock(scope: !529, file: !46, line: 220, column: 5)
!537 = !DILocation(line: 220, column: 5, scope: !529, atomGroup: 58, atomRank: 1)
!538 = !DILocation(line: 222, column: 16, scope: !539)
!539 = distinct !DILexicalBlock(scope: !540, file: !46, line: 222, column: 13)
!540 = distinct !DILexicalBlock(scope: !536, file: !46, line: 220, column: 53)
!541 = !DILocation(line: 222, column: 13, scope: !539, atomGroup: 5, atomRank: 2)
!542 = !DILocation(line: 222, column: 13, scope: !539, atomGroup: 5, atomRank: 1)
!543 = !DILocation(line: 225, column: 35, scope: !540)
!544 = !DILocation(line: 225, column: 31, scope: !540)
!545 = !DILocation(line: 225, column: 9, scope: !540)
!546 = !DILocation(line: 226, column: 21, scope: !547)
!547 = distinct !DILexicalBlock(scope: !540, file: !46, line: 226, column: 13)
!548 = !DILocation(line: 226, column: 26, scope: !547, atomGroup: 7, atomRank: 2)
!549 = !DILocation(line: 226, column: 26, scope: !547, atomGroup: 7, atomRank: 1)
!550 = !DILocation(line: 227, column: 26, scope: !551, atomGroup: 8, atomRank: 2)
!551 = distinct !DILexicalBlock(scope: !547, file: !46, line: 226, column: 32)
!552 = !DILocation(line: 228, column: 9, scope: !551)
!553 = !DILocation(line: 0, scope: !547)
!554 = !DILocation(line: 220, column: 47, scope: !536, atomGroup: 10, atomRank: 2)
!555 = !DILocation(line: 220, column: 5, scope: !536)
!556 = !DILocation(line: 220, column: 30, scope: !536, atomGroup: 2, atomRank: 1)
!557 = !DILocation(line: 220, column: 5, scope: !529, atomGroup: 3, atomRank: 1)
!558 = distinct !{!558, !559, !560}
!559 = !DILocation(line: 220, column: 5, scope: !529)
!560 = !DILocation(line: 231, column: 5, scope: !529)
!561 = !DILocation(line: 232, column: 1, scope: !529, atomGroup: 12, atomRank: 1)
!562 = !DISubprogram(name: "Rigid_CheckRest", scope: !61, file: !61, line: 109, type: !563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!563 = !DISubroutineType(types: !564)
!564 = !{!14, !166}
!565 = distinct !DISubprogram(name: "StgRigid_Reset", scope: !46, file: !46, line: 235, type: !566, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!566 = !DISubroutineType(types: !567)
!567 = !{null}
!568 = !DILocation(line: 236, column: 5, scope: !565)
!569 = !DILocation(line: 236, column: 16, scope: !565)
!570 = !DILocation(line: 236, column: 21, scope: !565, atomGroup: 1, atomRank: 1)
!571 = !DILocation(line: 237, column: 5, scope: !565)
!572 = !DILocation(line: 237, column: 16, scope: !565)
!573 = !DILocation(line: 237, column: 21, scope: !565, atomGroup: 2, atomRank: 1)
!574 = !DILocation(line: 238, column: 5, scope: !565)
!575 = !DILocation(line: 238, column: 16, scope: !565)
!576 = !DILocation(line: 238, column: 23, scope: !565, atomGroup: 3, atomRank: 1)
!577 = !DILocation(line: 239, column: 1, scope: !565, atomGroup: 4, atomRank: 1)
!578 = distinct !DISubprogram(name: "StgRigid_Init", scope: !46, file: !46, line: 242, type: !566, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !579, keyInstructions: true)
!579 = !{!580}
!580 = !DILocalVariable(name: "i", scope: !578, file: !46, line: 243, type: !14)
!581 = !DILocation(line: 245, column: 17, scope: !578, atomGroup: 1, atomRank: 3)
!582 = !DILocation(line: 245, column: 17, scope: !578, atomGroup: 1, atomRank: 2)
!583 = !DILocation(line: 245, column: 15, scope: !578, atomGroup: 1, atomRank: 1)
!584 = !DILocation(line: 246, column: 5, scope: !578)
!585 = !DILocation(line: 0, scope: !578)
!586 = !DILocation(line: 247, column: 5, scope: !578, atomGroup: 60, atomRank: 1)
!587 = !DILocation(line: 248, column: 36, scope: !588, atomGroup: 5, atomRank: 2)
!588 = distinct !DILexicalBlock(scope: !589, file: !46, line: 247, column: 31)
!589 = distinct !DILexicalBlock(scope: !578, file: !46, line: 247, column: 5)
!590 = !DILocation(line: 248, column: 9, scope: !588)
!591 = !DILocation(line: 248, column: 29, scope: !588)
!592 = !DILocation(line: 248, column: 32, scope: !588, atomGroup: 5, atomRank: 1)
!593 = !DILocation(line: 248, column: 36, scope: !588, atomGroup: 64, atomRank: 2)
!594 = !DILocation(line: 248, column: 32, scope: !588, atomGroup: 64, atomRank: 1)
!595 = !DILocation(line: 248, column: 36, scope: !588, atomGroup: 67, atomRank: 2)
!596 = !DILocation(line: 248, column: 32, scope: !588, atomGroup: 67, atomRank: 1)
!597 = !DILocation(line: 248, column: 36, scope: !588, atomGroup: 70, atomRank: 2)
!598 = !DILocation(line: 248, column: 32, scope: !588, atomGroup: 70, atomRank: 1)
!599 = !DILocation(line: 247, column: 19, scope: !589, atomGroup: 71, atomRank: 1)
!600 = !DILocation(line: 247, column: 5, scope: !578, atomGroup: 72, atomRank: 1)
!601 = distinct !{!601, !602, !603}
!602 = !DILocation(line: 247, column: 5, scope: !578)
!603 = !DILocation(line: 249, column: 5, scope: !578)
!604 = !DILocation(line: 236, column: 5, scope: !565, inlinedAt: !605)
!605 = distinct !DILocation(line: 250, column: 5, scope: !578)
!606 = !DILocation(line: 236, column: 16, scope: !565, inlinedAt: !605)
!607 = !DILocation(line: 236, column: 21, scope: !565, inlinedAt: !605, atomGroup: 1, atomRank: 1)
!608 = !DILocation(line: 237, column: 5, scope: !565, inlinedAt: !605)
!609 = !DILocation(line: 237, column: 16, scope: !565, inlinedAt: !605)
!610 = !DILocation(line: 237, column: 21, scope: !565, inlinedAt: !605, atomGroup: 2, atomRank: 1)
!611 = !DILocation(line: 238, column: 5, scope: !565, inlinedAt: !605)
!612 = !DILocation(line: 238, column: 16, scope: !565, inlinedAt: !605)
!613 = !DILocation(line: 238, column: 23, scope: !565, inlinedAt: !605, atomGroup: 3, atomRank: 1)
!614 = !DILocation(line: 251, column: 1, scope: !578, atomGroup: 8, atomRank: 1)
!615 = !DISubprogram(name: "Heap_Alloc", scope: !616, file: !616, line: 23, type: !617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!616 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!617 = !DISubroutineType(types: !618)
!618 = !{!619, !14, !9, !14, !14}
!619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!620 = !DISubprogram(name: "memset", scope: !46, file: !46, line: 19, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!621 = !DISubroutineType(types: !622)
!622 = !{!619, !619, !14, !9}
!623 = distinct !DISubprogram(name: "StgRigid_Term", scope: !46, file: !46, line: 254, type: !566, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!624 = !DILocation(line: 255, column: 9, scope: !625)
!625 = distinct !DILexicalBlock(scope: !623, file: !46, line: 255, column: 9)
!626 = !DILocation(line: 255, column: 19, scope: !625, atomGroup: 1, atomRank: 2)
!627 = !DILocation(line: 255, column: 19, scope: !625, atomGroup: 1, atomRank: 1)
!628 = !DILocation(line: 256, column: 19, scope: !629)
!629 = distinct !DILexicalBlock(scope: !625, file: !46, line: 255, column: 25)
!630 = !DILocation(line: 256, column: 9, scope: !629)
!631 = !DILocation(line: 257, column: 19, scope: !629, atomGroup: 2, atomRank: 1)
!632 = !DILocation(line: 258, column: 5, scope: !629)
!633 = !DILocation(line: 259, column: 1, scope: !623, atomGroup: 3, atomRank: 1)
!634 = !DISubprogram(name: "Heap_Free", scope: !616, file: !616, line: 24, type: !635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !619}
!637 = distinct !DISubprogram(name: "StgRigid_Create", scope: !46, file: !46, line: 262, type: !638, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !640, keyInstructions: true)
!638 = !DISubroutineType(types: !639)
!639 = !{!14, !316, !57, !14}
!640 = !{!641, !642, !643, !644, !645, !646, !647}
!641 = !DILocalVariable(name: "pos", arg: 1, scope: !637, file: !46, line: 262, type: !316)
!642 = !DILocalVariable(name: "radius", arg: 2, scope: !637, file: !46, line: 262, type: !57)
!643 = !DILocalVariable(name: "user", arg: 3, scope: !637, file: !46, line: 262, type: !14)
!644 = !DILocalVariable(name: "rot", scope: !637, file: !46, line: 263, type: !74)
!645 = !DILocalVariable(name: "n", scope: !637, file: !46, line: 264, type: !117)
!646 = !DILocalVariable(name: "link", scope: !637, file: !46, line: 265, type: !121)
!647 = !DILocalVariable(name: "last", scope: !637, file: !46, line: 266, type: !117)
!648 = distinct !DIAssignID()
!649 = !DILocation(line: 0, scope: !637)
!650 = !DILocation(line: 263, column: 5, scope: !637)
!651 = !DILocation(line: 268, column: 5, scope: !637)
!652 = !DILocation(line: 269, column: 17, scope: !637, atomGroup: 1, atomRank: 1)
!653 = distinct !DIAssignID()
!654 = !DILocation(line: 270, column: 5, scope: !637)
!655 = !DILocation(line: 270, column: 17, scope: !637, atomGroup: 2, atomRank: 1)
!656 = distinct !DIAssignID()
!657 = !DILocation(line: 271, column: 5, scope: !637)
!658 = !DILocation(line: 271, column: 17, scope: !637, atomGroup: 3, atomRank: 1)
!659 = distinct !DIAssignID()
!660 = !DILocation(line: 272, column: 5, scope: !637)
!661 = !DILocation(line: 272, column: 17, scope: !637, atomGroup: 4, atomRank: 1)
!662 = distinct !DIAssignID()
!663 = !DILocation(line: 273, column: 9, scope: !637, atomGroup: 5, atomRank: 3)
!664 = !DILocation(line: 273, column: 9, scope: !637, atomGroup: 5, atomRank: 2)
!665 = !DILocation(line: 274, column: 11, scope: !666, atomGroup: 6, atomRank: 2)
!666 = distinct !DILexicalBlock(scope: !637, file: !46, line: 274, column: 9)
!667 = !DILocation(line: 274, column: 11, scope: !666, atomGroup: 6, atomRank: 1)
!668 = !DILocation(line: 277, column: 30, scope: !637)
!669 = !DILocation(line: 277, column: 41, scope: !637)
!670 = !DILocation(line: 0, scope: !45, inlinedAt: !671)
!671 = distinct !DILocation(line: 277, column: 12, scope: !637)
!672 = !DILocation(line: 54, column: 18, scope: !45, inlinedAt: !671, atomGroup: 41, atomRank: 1)
!673 = !DILocation(line: 54, column: 5, scope: !45, inlinedAt: !671, atomGroup: 42, atomRank: 1)
!674 = !DILocation(line: 56, column: 23, scope: !127, inlinedAt: !671, atomGroup: 6, atomRank: 2)
!675 = !DILocation(line: 54, column: 5, scope: !45, inlinedAt: !671)
!676 = !DILocation(line: 54, column: 18, scope: !45, inlinedAt: !671, atomGroup: 3, atomRank: 1)
!677 = !DILocation(line: 54, column: 5, scope: !45, inlinedAt: !671, atomGroup: 4, atomRank: 1)
!678 = distinct !{!678, !675, !679}
!679 = !DILocation(line: 57, column: 5, scope: !45, inlinedAt: !671)
!680 = !DILocation(line: 279, column: 27, scope: !681, atomGroup: 10, atomRank: 1)
!681 = distinct !DILexicalBlock(scope: !682, file: !46, line: 278, column: 20)
!682 = distinct !DILexicalBlock(scope: !637, file: !46, line: 278, column: 9)
!683 = !DILocation(line: 281, column: 5, scope: !681)
!684 = !DILocation(line: 282, column: 20, scope: !685, atomGroup: 12, atomRank: 1)
!685 = distinct !DILexicalBlock(scope: !682, file: !46, line: 281, column: 12)
!686 = !DILocation(line: 0, scope: !682)
!687 = !DILocation(line: 285, column: 8, scope: !637)
!688 = !DILocation(line: 285, column: 13, scope: !637, atomGroup: 14, atomRank: 1)
!689 = !DILocation(line: 286, column: 20, scope: !637)
!690 = !DILocation(line: 286, column: 16, scope: !637)
!691 = !DILocation(line: 286, column: 40, scope: !637)
!692 = !DILocation(line: 286, column: 5, scope: !637)
!693 = !DILocation(line: 287, column: 5, scope: !637)
!694 = !DILocation(line: 288, column: 5, scope: !637)
!695 = !DILocation(line: 289, column: 8, scope: !637)
!696 = !DILocation(line: 289, column: 13, scope: !637, atomGroup: 15, atomRank: 1)
!697 = !DILocation(line: 290, column: 15, scope: !637)
!698 = !DILocation(line: 290, column: 15, scope: !637, atomGroup: 16, atomRank: 2)
!699 = !DILocation(line: 290, column: 5, scope: !637, atomGroup: 16, atomRank: 1)
!700 = !DILocation(line: 291, column: 1, scope: !637)
!701 = !DILocation(line: 291, column: 1, scope: !637, atomGroup: 17, atomRank: 1)
!702 = !DISubprogram(name: "StgRigid_AllocNode", scope: !46, file: !46, line: 40, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{!49}
!705 = !DISubprogram(name: "Rigid_Init", scope: !61, file: !61, line: 111, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{null, !166, !14, !57, !57}
!708 = !DISubprogram(name: "Rigid_SetTransform", scope: !61, file: !61, line: 105, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubroutineType(types: !710)
!710 = !{null, !166, !316, !711}
!711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!712 = distinct !DISubprogram(name: "StgRigid_Launch", scope: !46, file: !46, line: 295, type: !713, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !715, keyInstructions: true)
!713 = !DISubroutineType(types: !714)
!714 = !{null, !14, !316, !14}
!715 = !{!716, !717, !718, !719, !720, !721, !722, !723, !724}
!716 = !DILocalVariable(name: "id", arg: 1, scope: !712, file: !46, line: 295, type: !14)
!717 = !DILocalVariable(name: "push", arg: 2, scope: !712, file: !46, line: 295, type: !316)
!718 = !DILocalVariable(name: "material", arg: 3, scope: !712, file: !46, line: 295, type: !14)
!719 = !DILocalVariable(name: "spin", scope: !712, file: !46, line: 296, type: !25)
!720 = !DILocalVariable(name: "vel", scope: !712, file: !46, line: 297, type: !25)
!721 = !DILocalVariable(name: "n", scope: !712, file: !46, line: 298, type: !117)
!722 = !DILocalVariable(name: "link", scope: !712, file: !46, line: 299, type: !121)
!723 = !DILocalVariable(name: "up", scope: !712, file: !46, line: 300, type: !57)
!724 = !DILocalVariable(name: "d", scope: !712, file: !46, line: 301, type: !57)
!725 = distinct !DIAssignID()
!726 = !DILocation(line: 0, scope: !712)
!727 = distinct !DIAssignID()
!728 = !DILocation(line: 296, column: 5, scope: !712)
!729 = !DILocation(line: 297, column: 5, scope: !712)
!730 = !DILocation(line: 303, column: 5, scope: !712)
!731 = !DILocation(line: 304, column: 9, scope: !712)
!732 = !DILocation(line: 304, column: 11, scope: !712, atomGroup: 1, atomRank: 1)
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 305, column: 14, scope: !712)
!735 = !DILocation(line: 305, column: 53, scope: !712, atomGroup: 2, atomRank: 2)
!736 = !DILocation(line: 305, column: 12, scope: !712, atomGroup: 2, atomRank: 1)
!737 = distinct !DIAssignID()
!738 = !DILocation(line: 306, column: 14, scope: !712)
!739 = !DILocation(line: 306, column: 53, scope: !712, atomGroup: 3, atomRank: 2)
!740 = !DILocation(line: 306, column: 10, scope: !712)
!741 = !DILocation(line: 306, column: 12, scope: !712, atomGroup: 3, atomRank: 1)
!742 = distinct !DIAssignID()
!743 = !DILocation(line: 307, column: 14, scope: !712)
!744 = !DILocation(line: 307, column: 53, scope: !712, atomGroup: 4, atomRank: 2)
!745 = !DILocation(line: 307, column: 10, scope: !712)
!746 = !DILocation(line: 307, column: 12, scope: !712, atomGroup: 4, atomRank: 1)
!747 = distinct !DIAssignID()
!748 = !DILocation(line: 308, column: 10, scope: !712)
!749 = !DILocation(line: 308, column: 12, scope: !712, atomGroup: 5, atomRank: 1)
!750 = distinct !DIAssignID()
!751 = !DILocation(line: 0, scope: !135, inlinedAt: !752)
!752 = distinct !DILocation(line: 309, column: 9, scope: !712)
!753 = !DILocation(line: 63, column: 42, scope: !135, inlinedAt: !752)
!754 = !DILocation(line: 63, column: 53, scope: !135, inlinedAt: !752)
!755 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !752, atomGroup: 43, atomRank: 1)
!756 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !752, atomGroup: 44, atomRank: 1)
!757 = !DILocation(line: 69, column: 16, scope: !149, inlinedAt: !752)
!758 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !752, atomGroup: 6, atomRank: 2)
!759 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !752, atomGroup: 6, atomRank: 1)
!760 = !DILocation(line: 70, column: 20, scope: !154, inlinedAt: !752, atomGroup: 7, atomRank: 2)
!761 = !DILocation(line: 70, column: 13, scope: !154, inlinedAt: !752, atomGroup: 7, atomRank: 1)
!762 = !DILocation(line: 72, column: 20, scope: !150, inlinedAt: !752, atomGroup: 8, atomRank: 2)
!763 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !752, atomGroup: 3, atomRank: 1)
!764 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !752, atomGroup: 4, atomRank: 1)
!765 = distinct !{!765, !766, !767}
!766 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !752)
!767 = !DILocation(line: 73, column: 5, scope: !135, inlinedAt: !752)
!768 = !DILocation(line: 309, column: 9, scope: !712, atomGroup: 6, atomRank: 2)
!769 = !DILocation(line: 310, column: 11, scope: !770, atomGroup: 7, atomRank: 2)
!770 = distinct !DILexicalBlock(scope: !712, file: !46, line: 310, column: 9)
!771 = !DILocation(line: 310, column: 11, scope: !770, atomGroup: 7, atomRank: 1)
!772 = !DILocation(line: 311, column: 9, scope: !773)
!773 = distinct !DILexicalBlock(scope: !770, file: !46, line: 310, column: 17)
!774 = !DILocation(line: 312, column: 9, scope: !773, atomGroup: 8, atomRank: 1)
!775 = !DILocation(line: 314, column: 5, scope: !712)
!776 = !DILocation(line: 315, column: 9, scope: !712)
!777 = !DILocation(line: 315, column: 11, scope: !712, atomGroup: 9, atomRank: 1)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 316, column: 9, scope: !712, atomGroup: 10, atomRank: 2)
!780 = !DILocation(line: 317, column: 23, scope: !781, atomGroup: 11, atomRank: 2)
!781 = distinct !DILexicalBlock(scope: !712, file: !46, line: 317, column: 9)
!782 = !DILocation(line: 317, column: 23, scope: !781, atomGroup: 11, atomRank: 1)
!783 = !DILocation(line: 318, column: 27, scope: !784, atomGroup: 12, atomRank: 2)
!784 = distinct !DILexicalBlock(scope: !781, file: !46, line: 317, column: 28)
!785 = !DILocation(line: 319, column: 15, scope: !784)
!786 = !DILocation(line: 319, column: 15, scope: !784, atomGroup: 13, atomRank: 2)
!787 = !DILocation(line: 319, column: 15, scope: !784, atomGroup: 13, atomRank: 1)
!788 = distinct !DIAssignID()
!789 = !DILocation(line: 320, column: 13, scope: !784)
!790 = !DILocation(line: 320, column: 15, scope: !784)
!791 = !DILocation(line: 320, column: 15, scope: !784, atomGroup: 14, atomRank: 2)
!792 = !DILocation(line: 320, column: 15, scope: !784, atomGroup: 14, atomRank: 1)
!793 = distinct !DIAssignID()
!794 = !DILocation(line: 321, column: 5, scope: !784)
!795 = !DILocation(line: 322, column: 5, scope: !712, atomGroup: 15, atomRank: 1)
!796 = !DILocation(line: 328, column: 9, scope: !797, atomGroup: 19, atomRank: 1)
!797 = distinct !DILexicalBlock(scope: !712, file: !46, line: 322, column: 23)
!798 = !DILocation(line: 331, column: 9, scope: !797, atomGroup: 21, atomRank: 1)
!799 = !DILocation(line: 333, column: 16, scope: !797, atomGroup: 22, atomRank: 1)
!800 = distinct !DIAssignID()
!801 = !DILocation(line: 334, column: 16, scope: !797, atomGroup: 23, atomRank: 1)
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 335, column: 16, scope: !797, atomGroup: 24, atomRank: 1)
!804 = distinct !DIAssignID()
!805 = !DILocation(line: 335, column: 9, scope: !797)
!806 = !DILocation(line: 0, scope: !797)
!807 = !DILocation(line: 340, column: 34, scope: !712)
!808 = !DILocation(line: 340, column: 32, scope: !712)
!809 = !DILocation(line: 340, column: 73, scope: !712, atomGroup: 27, atomRank: 2)
!810 = !DILocation(line: 340, column: 11, scope: !712, atomGroup: 27, atomRank: 1)
!811 = distinct !DIAssignID()
!812 = !DILocation(line: 341, column: 9, scope: !813)
!813 = distinct !DILexicalBlock(scope: !712, file: !46, line: 341, column: 9)
!814 = !DILocation(line: 341, column: 21, scope: !813)
!815 = !DILocation(line: 341, column: 21, scope: !813, atomGroup: 28, atomRank: 2)
!816 = !DILocation(line: 341, column: 21, scope: !813, atomGroup: 28, atomRank: 1)
!817 = !DILocation(line: 342, column: 18, scope: !818, atomGroup: 29, atomRank: 2)
!818 = distinct !DILexicalBlock(scope: !813, file: !46, line: 341, column: 26)
!819 = !DILocation(line: 342, column: 16, scope: !818, atomGroup: 29, atomRank: 1)
!820 = distinct !DIAssignID()
!821 = !DILocation(line: 343, column: 5, scope: !818)
!822 = !DILocation(line: 344, column: 9, scope: !823)
!823 = distinct !DILexicalBlock(scope: !712, file: !46, line: 344, column: 9)
!824 = !DILocation(line: 344, column: 21, scope: !823)
!825 = !DILocation(line: 344, column: 21, scope: !823, atomGroup: 30, atomRank: 2)
!826 = !DILocation(line: 344, column: 21, scope: !823, atomGroup: 30, atomRank: 1)
!827 = !DILocation(line: 345, column: 18, scope: !828, atomGroup: 31, atomRank: 2)
!828 = distinct !DILexicalBlock(scope: !823, file: !46, line: 344, column: 26)
!829 = !DILocation(line: 345, column: 16, scope: !828, atomGroup: 31, atomRank: 1)
!830 = distinct !DIAssignID()
!831 = !DILocation(line: 346, column: 5, scope: !828)
!832 = !DILocation(line: 347, column: 9, scope: !833)
!833 = distinct !DILexicalBlock(scope: !712, file: !46, line: 347, column: 9)
!834 = !DILocation(line: 347, column: 21, scope: !833)
!835 = !DILocation(line: 347, column: 21, scope: !833, atomGroup: 32, atomRank: 2)
!836 = !DILocation(line: 347, column: 21, scope: !833, atomGroup: 32, atomRank: 1)
!837 = !DILocation(line: 348, column: 18, scope: !838, atomGroup: 33, atomRank: 2)
!838 = distinct !DILexicalBlock(scope: !833, file: !46, line: 347, column: 26)
!839 = !DILocation(line: 348, column: 16, scope: !838, atomGroup: 33, atomRank: 1)
!840 = distinct !DIAssignID()
!841 = !DILocation(line: 349, column: 5, scope: !838)
!842 = !DILocation(line: 350, column: 9, scope: !843)
!843 = distinct !DILexicalBlock(scope: !712, file: !46, line: 350, column: 9)
!844 = !DILocation(line: 350, column: 21, scope: !843)
!845 = !DILocation(line: 350, column: 21, scope: !843, atomGroup: 34, atomRank: 2)
!846 = !DILocation(line: 350, column: 21, scope: !843, atomGroup: 34, atomRank: 1)
!847 = !DILocation(line: 351, column: 22, scope: !848)
!848 = distinct !DILexicalBlock(scope: !843, file: !46, line: 350, column: 26)
!849 = !DILocation(line: 351, column: 26, scope: !848)
!850 = !DILocation(line: 351, column: 24, scope: !848)
!851 = !DILocation(line: 351, column: 15, scope: !848)
!852 = !DILocation(line: 351, column: 15, scope: !848, atomGroup: 35, atomRank: 2)
!853 = !DILocation(line: 351, column: 15, scope: !848, atomGroup: 35, atomRank: 1)
!854 = distinct !DIAssignID()
!855 = !DILocation(line: 352, column: 5, scope: !848)
!856 = !DILocation(line: 353, column: 9, scope: !857)
!857 = distinct !DILexicalBlock(scope: !712, file: !46, line: 353, column: 9)
!858 = !DILocation(line: 353, column: 21, scope: !857)
!859 = !DILocation(line: 353, column: 21, scope: !857, atomGroup: 36, atomRank: 2)
!860 = !DILocation(line: 353, column: 21, scope: !857, atomGroup: 36, atomRank: 1)
!861 = !DILocation(line: 354, column: 22, scope: !862)
!862 = distinct !DILexicalBlock(scope: !857, file: !46, line: 353, column: 26)
!863 = !DILocation(line: 354, column: 26, scope: !862)
!864 = !DILocation(line: 354, column: 24, scope: !862)
!865 = !DILocation(line: 354, column: 15, scope: !862)
!866 = !DILocation(line: 354, column: 15, scope: !862, atomGroup: 37, atomRank: 2)
!867 = !DILocation(line: 354, column: 15, scope: !862, atomGroup: 37, atomRank: 1)
!868 = distinct !DIAssignID()
!869 = !DILocation(line: 355, column: 5, scope: !862)
!870 = !DILocation(line: 356, column: 9, scope: !871)
!871 = distinct !DILexicalBlock(scope: !712, file: !46, line: 356, column: 9)
!872 = !DILocation(line: 356, column: 21, scope: !871)
!873 = !DILocation(line: 356, column: 21, scope: !871, atomGroup: 38, atomRank: 2)
!874 = !DILocation(line: 356, column: 21, scope: !871, atomGroup: 38, atomRank: 1)
!875 = !DILocation(line: 357, column: 22, scope: !876)
!876 = distinct !DILexicalBlock(scope: !871, file: !46, line: 356, column: 26)
!877 = !DILocation(line: 357, column: 26, scope: !876)
!878 = !DILocation(line: 357, column: 24, scope: !876)
!879 = !DILocation(line: 357, column: 15, scope: !876)
!880 = !DILocation(line: 357, column: 15, scope: !876, atomGroup: 39, atomRank: 2)
!881 = !DILocation(line: 357, column: 15, scope: !876, atomGroup: 39, atomRank: 1)
!882 = distinct !DIAssignID()
!883 = !DILocation(line: 358, column: 5, scope: !876)
!884 = !DILocation(line: 359, column: 27, scope: !712)
!885 = !DILocation(line: 359, column: 23, scope: !712)
!886 = !DILocation(line: 359, column: 5, scope: !712)
!887 = !DILocation(line: 360, column: 1, scope: !712)
!888 = !DILocation(line: 360, column: 1, scope: !712, atomGroup: 40, atomRank: 1)
!889 = !DISubprogram(name: "Rand_FloatRange", scope: !890, file: !890, line: 10, type: !891, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!890 = !DIFile(filename: "include/sys/randf.h", directory: "/src")
!891 = !DISubroutineType(types: !892)
!892 = !{!57, !57, !57}
!893 = !DISubprogram(name: "Vec4_Copy", scope: !46, file: !46, line: 23, type: !894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!894 = !DISubroutineType(types: !895)
!895 = !{null, !316, !316}
!896 = !DISubprogram(name: "Port_Rand", scope: !46, file: !46, line: 20, type: !310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!897 = !DISubprogram(name: "Rigid_SetVelocity", scope: !61, file: !61, line: 108, type: !898, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!898 = !DISubroutineType(types: !899)
!899 = !{null, !166, !316, !316}
!900 = distinct !DISubprogram(name: "StgRigid_LaunchSpin", scope: !46, file: !46, line: 363, type: !901, scopeLine: 363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !903, keyInstructions: true)
!901 = !DISubroutineType(types: !902)
!902 = !{null, !14, !316, !316}
!903 = !{!904, !905, !906, !907, !908, !909, !910}
!904 = !DILocalVariable(name: "id", arg: 1, scope: !900, file: !46, line: 363, type: !14)
!905 = !DILocalVariable(name: "push", arg: 2, scope: !900, file: !46, line: 363, type: !316)
!906 = !DILocalVariable(name: "angVel", arg: 3, scope: !900, file: !46, line: 363, type: !316)
!907 = !DILocalVariable(name: "vel", scope: !900, file: !46, line: 364, type: !25)
!908 = !DILocalVariable(name: "n", scope: !900, file: !46, line: 365, type: !117)
!909 = !DILocalVariable(name: "link", scope: !900, file: !46, line: 366, type: !121)
!910 = !DILocalVariable(name: "d", scope: !900, file: !46, line: 367, type: !57)
!911 = distinct !DIAssignID()
!912 = !DILocation(line: 0, scope: !900)
!913 = !DILocation(line: 364, column: 5, scope: !900)
!914 = !DILocation(line: 369, column: 5, scope: !900)
!915 = !DILocation(line: 370, column: 9, scope: !900)
!916 = !DILocation(line: 370, column: 11, scope: !900, atomGroup: 1, atomRank: 1)
!917 = distinct !DIAssignID()
!918 = !DILocation(line: 0, scope: !135, inlinedAt: !919)
!919 = distinct !DILocation(line: 371, column: 9, scope: !900)
!920 = !DILocation(line: 63, column: 42, scope: !135, inlinedAt: !919)
!921 = !DILocation(line: 63, column: 53, scope: !135, inlinedAt: !919)
!922 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !919, atomGroup: 43, atomRank: 1)
!923 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !919, atomGroup: 44, atomRank: 1)
!924 = !DILocation(line: 69, column: 16, scope: !149, inlinedAt: !919)
!925 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !919, atomGroup: 6, atomRank: 2)
!926 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !919, atomGroup: 6, atomRank: 1)
!927 = !DILocation(line: 70, column: 20, scope: !154, inlinedAt: !919, atomGroup: 7, atomRank: 2)
!928 = !DILocation(line: 70, column: 13, scope: !154, inlinedAt: !919, atomGroup: 7, atomRank: 1)
!929 = !DILocation(line: 72, column: 20, scope: !150, inlinedAt: !919, atomGroup: 8, atomRank: 2)
!930 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !919, atomGroup: 3, atomRank: 1)
!931 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !919, atomGroup: 4, atomRank: 1)
!932 = distinct !{!932, !933, !934}
!933 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !919)
!934 = !DILocation(line: 73, column: 5, scope: !135, inlinedAt: !919)
!935 = !DILocation(line: 371, column: 9, scope: !900, atomGroup: 2, atomRank: 2)
!936 = !DILocation(line: 372, column: 11, scope: !937, atomGroup: 3, atomRank: 2)
!937 = distinct !DILexicalBlock(scope: !900, file: !46, line: 372, column: 9)
!938 = !DILocation(line: 372, column: 11, scope: !937, atomGroup: 3, atomRank: 1)
!939 = !DILocation(line: 373, column: 9, scope: !940)
!940 = distinct !DILexicalBlock(scope: !937, file: !46, line: 372, column: 17)
!941 = !DILocation(line: 374, column: 9, scope: !940, atomGroup: 4, atomRank: 1)
!942 = !DILocation(line: 376, column: 5, scope: !900)
!943 = !DILocation(line: 377, column: 9, scope: !900)
!944 = !DILocation(line: 377, column: 11, scope: !900, atomGroup: 5, atomRank: 1)
!945 = distinct !DIAssignID()
!946 = !DILocation(line: 378, column: 9, scope: !900, atomGroup: 6, atomRank: 2)
!947 = !DILocation(line: 379, column: 23, scope: !948, atomGroup: 7, atomRank: 2)
!948 = distinct !DILexicalBlock(scope: !900, file: !46, line: 379, column: 9)
!949 = !DILocation(line: 379, column: 23, scope: !948, atomGroup: 7, atomRank: 1)
!950 = !DILocation(line: 380, column: 27, scope: !951, atomGroup: 8, atomRank: 2)
!951 = distinct !DILexicalBlock(scope: !948, file: !46, line: 379, column: 28)
!952 = !DILocation(line: 381, column: 15, scope: !951)
!953 = !DILocation(line: 381, column: 15, scope: !951, atomGroup: 9, atomRank: 2)
!954 = !DILocation(line: 381, column: 15, scope: !951, atomGroup: 9, atomRank: 1)
!955 = distinct !DIAssignID()
!956 = !DILocation(line: 382, column: 13, scope: !951)
!957 = !DILocation(line: 382, column: 15, scope: !951)
!958 = !DILocation(line: 382, column: 15, scope: !951, atomGroup: 10, atomRank: 2)
!959 = !DILocation(line: 382, column: 15, scope: !951, atomGroup: 10, atomRank: 1)
!960 = distinct !DIAssignID()
!961 = !DILocation(line: 383, column: 5, scope: !951)
!962 = !DILocation(line: 384, column: 13, scope: !900)
!963 = !DILocation(line: 384, column: 52, scope: !900)
!964 = !DILocation(line: 384, column: 71, scope: !900, atomGroup: 11, atomRank: 2)
!965 = !DILocation(line: 384, column: 11, scope: !900, atomGroup: 11, atomRank: 1)
!966 = distinct !DIAssignID()
!967 = !DILocation(line: 385, column: 9, scope: !968)
!968 = distinct !DILexicalBlock(scope: !900, file: !46, line: 385, column: 9)
!969 = !DILocation(line: 385, column: 21, scope: !968)
!970 = !DILocation(line: 385, column: 21, scope: !968, atomGroup: 12, atomRank: 2)
!971 = !DILocation(line: 385, column: 21, scope: !968, atomGroup: 12, atomRank: 1)
!972 = !DILocation(line: 386, column: 22, scope: !973)
!973 = distinct !DILexicalBlock(scope: !968, file: !46, line: 385, column: 26)
!974 = !DILocation(line: 386, column: 26, scope: !973)
!975 = !DILocation(line: 386, column: 24, scope: !973)
!976 = !DILocation(line: 386, column: 15, scope: !973)
!977 = !DILocation(line: 386, column: 15, scope: !973, atomGroup: 13, atomRank: 2)
!978 = !DILocation(line: 386, column: 15, scope: !973, atomGroup: 13, atomRank: 1)
!979 = distinct !DIAssignID()
!980 = !DILocation(line: 387, column: 5, scope: !973)
!981 = !DILocation(line: 388, column: 9, scope: !982)
!982 = distinct !DILexicalBlock(scope: !900, file: !46, line: 388, column: 9)
!983 = !DILocation(line: 388, column: 21, scope: !982)
!984 = !DILocation(line: 388, column: 21, scope: !982, atomGroup: 14, atomRank: 2)
!985 = !DILocation(line: 388, column: 21, scope: !982, atomGroup: 14, atomRank: 1)
!986 = !DILocation(line: 389, column: 22, scope: !987)
!987 = distinct !DILexicalBlock(scope: !982, file: !46, line: 388, column: 26)
!988 = !DILocation(line: 389, column: 26, scope: !987)
!989 = !DILocation(line: 389, column: 24, scope: !987)
!990 = !DILocation(line: 389, column: 15, scope: !987)
!991 = !DILocation(line: 389, column: 15, scope: !987, atomGroup: 15, atomRank: 2)
!992 = !DILocation(line: 389, column: 15, scope: !987, atomGroup: 15, atomRank: 1)
!993 = distinct !DIAssignID()
!994 = !DILocation(line: 390, column: 5, scope: !987)
!995 = !DILocation(line: 391, column: 9, scope: !996)
!996 = distinct !DILexicalBlock(scope: !900, file: !46, line: 391, column: 9)
!997 = !DILocation(line: 391, column: 21, scope: !996)
!998 = !DILocation(line: 391, column: 21, scope: !996, atomGroup: 16, atomRank: 2)
!999 = !DILocation(line: 391, column: 21, scope: !996, atomGroup: 16, atomRank: 1)
!1000 = !DILocation(line: 392, column: 22, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !996, file: !46, line: 391, column: 26)
!1002 = !DILocation(line: 392, column: 26, scope: !1001)
!1003 = !DILocation(line: 392, column: 24, scope: !1001)
!1004 = !DILocation(line: 392, column: 15, scope: !1001)
!1005 = !DILocation(line: 392, column: 15, scope: !1001, atomGroup: 17, atomRank: 2)
!1006 = !DILocation(line: 392, column: 15, scope: !1001, atomGroup: 17, atomRank: 1)
!1007 = distinct !DIAssignID()
!1008 = !DILocation(line: 393, column: 5, scope: !1001)
!1009 = !DILocation(line: 394, column: 27, scope: !900)
!1010 = !DILocation(line: 394, column: 23, scope: !900)
!1011 = !DILocation(line: 394, column: 5, scope: !900)
!1012 = !DILocation(line: 395, column: 1, scope: !900)
!1013 = !DILocation(line: 395, column: 1, scope: !900, atomGroup: 18, atomRank: 1)
!1014 = distinct !DISubprogram(name: "StgRigid_Release", scope: !46, file: !46, line: 398, type: !1015, scopeLine: 398, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1017, keyInstructions: true)
!1015 = !DISubroutineType(types: !1016)
!1016 = !{null, !14}
!1017 = !{!1018, !1019}
!1018 = !DILocalVariable(name: "id", arg: 1, scope: !1014, file: !46, line: 398, type: !14)
!1019 = !DILocalVariable(name: "n", scope: !1014, file: !46, line: 399, type: !117)
!1020 = !DILocation(line: 0, scope: !1014)
!1021 = !DILocation(line: 0, scope: !135, inlinedAt: !1022)
!1022 = distinct !DILocation(line: 399, column: 39, scope: !1014)
!1023 = !DILocation(line: 63, column: 42, scope: !135, inlinedAt: !1022)
!1024 = !DILocation(line: 63, column: 53, scope: !135, inlinedAt: !1022)
!1025 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1022, atomGroup: 43, atomRank: 1)
!1026 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1022, atomGroup: 44, atomRank: 1)
!1027 = !DILocation(line: 69, column: 16, scope: !149, inlinedAt: !1022)
!1028 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1022, atomGroup: 6, atomRank: 2)
!1029 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1022, atomGroup: 6, atomRank: 1)
!1030 = !DILocation(line: 70, column: 20, scope: !154, inlinedAt: !1022, atomGroup: 7, atomRank: 2)
!1031 = !DILocation(line: 70, column: 13, scope: !154, inlinedAt: !1022, atomGroup: 7, atomRank: 1)
!1032 = !DILocation(line: 72, column: 20, scope: !150, inlinedAt: !1022, atomGroup: 8, atomRank: 2)
!1033 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1022, atomGroup: 3, atomRank: 1)
!1034 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1022, atomGroup: 4, atomRank: 1)
!1035 = distinct !{!1035, !1036, !1037}
!1036 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1022)
!1037 = !DILocation(line: 73, column: 5, scope: !135, inlinedAt: !1022)
!1038 = !DILocation(line: 399, column: 39, scope: !1014, atomGroup: 1, atomRank: 2)
!1039 = !DILocation(line: 401, column: 11, scope: !1040, atomGroup: 2, atomRank: 2)
!1040 = distinct !DILexicalBlock(scope: !1014, file: !46, line: 401, column: 9)
!1041 = !DILocation(line: 401, column: 11, scope: !1040, atomGroup: 2, atomRank: 1)
!1042 = !DILocation(line: 404, column: 27, scope: !1043, atomGroup: 4, atomRank: 2)
!1043 = distinct !DILexicalBlock(scope: !1014, file: !46, line: 404, column: 9)
!1044 = !DILocation(line: 404, column: 27, scope: !1043, atomGroup: 4, atomRank: 1)
!1045 = !DILocation(line: 405, column: 32, scope: !1046)
!1046 = distinct !DILexicalBlock(scope: !1043, file: !46, line: 404, column: 33)
!1047 = !DILocation(line: 405, column: 32, scope: !1046, atomGroup: 5, atomRank: 2)
!1048 = !DILocation(line: 405, column: 27, scope: !1046, atomGroup: 5, atomRank: 1)
!1049 = !DILocation(line: 406, column: 5, scope: !1046)
!1050 = !DILocation(line: 407, column: 16, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1052, file: !46, line: 407, column: 13)
!1052 = distinct !DILexicalBlock(scope: !1043, file: !46, line: 406, column: 12)
!1053 = !DILocation(line: 407, column: 21, scope: !1051, atomGroup: 6, atomRank: 2)
!1054 = !DILocation(line: 0, scope: !1052)
!1055 = !DILocation(line: 407, column: 21, scope: !1051, atomGroup: 6, atomRank: 1)
!1056 = !DILocation(line: 408, column: 22, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1051, file: !46, line: 407, column: 27)
!1058 = !DILocation(line: 408, column: 27, scope: !1057, atomGroup: 7, atomRank: 1)
!1059 = !DILocation(line: 409, column: 9, scope: !1057)
!1060 = !DILocation(line: 410, column: 21, scope: !1061, atomGroup: 8, atomRank: 2)
!1061 = distinct !DILexicalBlock(scope: !1052, file: !46, line: 410, column: 13)
!1062 = !DILocation(line: 410, column: 21, scope: !1061, atomGroup: 8, atomRank: 1)
!1063 = !DILocation(line: 411, column: 32, scope: !1064, atomGroup: 9, atomRank: 2)
!1064 = distinct !DILexicalBlock(scope: !1061, file: !46, line: 410, column: 27)
!1065 = !DILocation(line: 411, column: 27, scope: !1064, atomGroup: 9, atomRank: 1)
!1066 = !DILocation(line: 412, column: 9, scope: !1064)
!1067 = !DILocation(line: 414, column: 15, scope: !1014)
!1068 = !DILocation(line: 414, column: 26, scope: !1014)
!1069 = !DILocation(line: 414, column: 26, scope: !1014, atomGroup: 10, atomRank: 2)
!1070 = !DILocation(line: 414, column: 8, scope: !1014)
!1071 = !DILocation(line: 414, column: 13, scope: !1014, atomGroup: 10, atomRank: 1)
!1072 = !DILocation(line: 415, column: 5, scope: !1014)
!1073 = !DILocation(line: 415, column: 16, scope: !1014)
!1074 = !DILocation(line: 415, column: 21, scope: !1014, atomGroup: 11, atomRank: 1)
!1075 = !DILocation(line: 416, column: 1, scope: !1014)
!1076 = !DILocation(line: 416, column: 1, scope: !1014, atomGroup: 12, atomRank: 1)
!1077 = distinct !DISubprogram(name: "StgRigid_Update", scope: !46, file: !46, line: 419, type: !566, scopeLine: 419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1078, keyInstructions: true)
!1078 = !{!1079}
!1079 = !DILocalVariable(name: "t", scope: !1077, file: !46, line: 420, type: !57)
!1080 = !DILocation(line: 0, scope: !1077)
!1081 = !DILocation(line: 422, column: 9, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1077, file: !46, line: 422, column: 9)
!1083 = !DILocation(line: 422, column: 27, scope: !1082)
!1084 = !DILocation(line: 422, column: 33, scope: !1082)
!1085 = !DILocation(line: 422, column: 33, scope: !1082, atomGroup: 2, atomRank: 2)
!1086 = !DILocation(line: 422, column: 33, scope: !1082, atomGroup: 2, atomRank: 1)
!1087 = !DILocation(line: 425, column: 29, scope: !1077)
!1088 = !DILocation(line: 425, column: 40, scope: !1077)
!1089 = !DILocation(line: 425, column: 5, scope: !1077)
!1090 = !DILocation(line: 426, column: 5, scope: !1077)
!1091 = !DILocation(line: 427, column: 11, scope: !1092, atomGroup: 4, atomRank: 2)
!1092 = distinct !DILexicalBlock(scope: !1077, file: !46, line: 426, column: 8)
!1093 = !DILocation(line: 428, column: 36, scope: !1092)
!1094 = !DILocation(line: 428, column: 47, scope: !1092)
!1095 = !DILocation(line: 0, scope: !320, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 428, column: 9, scope: !1092)
!1097 = !DILocation(line: 139, column: 30, scope: !327, inlinedAt: !1096, atomGroup: 47, atomRank: 1)
!1098 = !DILocation(line: 139, column: 5, scope: !320, inlinedAt: !1096, atomGroup: 48, atomRank: 1)
!1099 = !DILocation(line: 141, column: 16, scope: !330, inlinedAt: !1096)
!1100 = !DILocation(line: 141, column: 13, scope: !330, inlinedAt: !1096, atomGroup: 5, atomRank: 2)
!1101 = !DILocation(line: 141, column: 13, scope: !330, inlinedAt: !1096, atomGroup: 5, atomRank: 1)
!1102 = !DILocation(line: 144, column: 32, scope: !331, inlinedAt: !1096)
!1103 = !DILocation(line: 144, column: 28, scope: !331, inlinedAt: !1096)
!1104 = !DILocation(line: 144, column: 9, scope: !331, inlinedAt: !1096)
!1105 = !DILocation(line: 145, column: 9, scope: !331, inlinedAt: !1096)
!1106 = !DILocation(line: 146, column: 5, scope: !331, inlinedAt: !1096, atomGroup: 8, atomRank: 1)
!1107 = !DILocation(line: 139, column: 47, scope: !327, inlinedAt: !1096, atomGroup: 7, atomRank: 2)
!1108 = !DILocation(line: 139, column: 5, scope: !327, inlinedAt: !1096)
!1109 = !DILocation(line: 139, column: 30, scope: !327, inlinedAt: !1096, atomGroup: 2, atomRank: 1)
!1110 = !DILocation(line: 139, column: 5, scope: !320, inlinedAt: !1096, atomGroup: 3, atomRank: 1)
!1111 = distinct !{!1111, !1112, !1113}
!1112 = !DILocation(line: 139, column: 5, scope: !320, inlinedAt: !1096)
!1113 = !DILocation(line: 146, column: 5, scope: !320, inlinedAt: !1096)
!1114 = !DILocation(line: 429, column: 30, scope: !1092)
!1115 = !DILocation(line: 429, column: 41, scope: !1092)
!1116 = !DILocation(line: 429, column: 9, scope: !1092)
!1117 = !DILocation(line: 430, column: 32, scope: !1092)
!1118 = !DILocation(line: 430, column: 43, scope: !1092)
!1119 = !DILocation(line: 0, scope: !470, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 430, column: 9, scope: !1092)
!1121 = !DILocation(line: 191, column: 30, scope: !477, inlinedAt: !1120, atomGroup: 53, atomRank: 1)
!1122 = !DILocation(line: 191, column: 5, scope: !470, inlinedAt: !1120, atomGroup: 54, atomRank: 1)
!1123 = !DILocation(line: 193, column: 16, scope: !480, inlinedAt: !1120)
!1124 = !DILocation(line: 193, column: 13, scope: !480, inlinedAt: !1120, atomGroup: 5, atomRank: 2)
!1125 = !DILocation(line: 193, column: 13, scope: !480, inlinedAt: !1120, atomGroup: 5, atomRank: 1)
!1126 = !DILocation(line: 196, column: 30, scope: !481, inlinedAt: !1120)
!1127 = !DILocation(line: 196, column: 26, scope: !481, inlinedAt: !1120)
!1128 = !DILocation(line: 196, column: 9, scope: !481, inlinedAt: !1120)
!1129 = !DILocation(line: 197, column: 33, scope: !481, inlinedAt: !1120)
!1130 = !DILocation(line: 197, column: 9, scope: !481, inlinedAt: !1120)
!1131 = !DILocation(line: 198, column: 5, scope: !481, inlinedAt: !1120, atomGroup: 8, atomRank: 1)
!1132 = !DILocation(line: 191, column: 47, scope: !477, inlinedAt: !1120, atomGroup: 7, atomRank: 2)
!1133 = !DILocation(line: 191, column: 5, scope: !477, inlinedAt: !1120)
!1134 = !DILocation(line: 191, column: 30, scope: !477, inlinedAt: !1120, atomGroup: 2, atomRank: 1)
!1135 = !DILocation(line: 191, column: 5, scope: !470, inlinedAt: !1120, atomGroup: 3, atomRank: 1)
!1136 = distinct !{!1136, !1137, !1138}
!1137 = !DILocation(line: 191, column: 5, scope: !470, inlinedAt: !1120)
!1138 = !DILocation(line: 198, column: 5, scope: !470, inlinedAt: !1120)
!1139 = !DILocation(line: 431, column: 27, scope: !1092)
!1140 = !DILocation(line: 431, column: 38, scope: !1092)
!1141 = !DILocation(line: 0, scope: !502, inlinedAt: !1142)
!1142 = distinct !DILocation(line: 431, column: 9, scope: !1092)
!1143 = !DILocation(line: 206, column: 30, scope: !509, inlinedAt: !1142, atomGroup: 55, atomRank: 1)
!1144 = !DILocation(line: 206, column: 5, scope: !502, inlinedAt: !1142, atomGroup: 56, atomRank: 1)
!1145 = !DILocation(line: 208, column: 16, scope: !512, inlinedAt: !1142)
!1146 = !DILocation(line: 208, column: 13, scope: !512, inlinedAt: !1142, atomGroup: 5, atomRank: 2)
!1147 = !DILocation(line: 208, column: 13, scope: !512, inlinedAt: !1142, atomGroup: 5, atomRank: 1)
!1148 = !DILocation(line: 211, column: 24, scope: !513, inlinedAt: !1142)
!1149 = !DILocation(line: 211, column: 20, scope: !513, inlinedAt: !1142)
!1150 = !DILocation(line: 211, column: 9, scope: !513, inlinedAt: !1142)
!1151 = !DILocation(line: 212, column: 5, scope: !513, inlinedAt: !1142, atomGroup: 8, atomRank: 1)
!1152 = !DILocation(line: 206, column: 47, scope: !509, inlinedAt: !1142, atomGroup: 7, atomRank: 2)
!1153 = !DILocation(line: 206, column: 5, scope: !509, inlinedAt: !1142)
!1154 = !DILocation(line: 206, column: 30, scope: !509, inlinedAt: !1142, atomGroup: 2, atomRank: 1)
!1155 = !DILocation(line: 206, column: 5, scope: !502, inlinedAt: !1142, atomGroup: 3, atomRank: 1)
!1156 = distinct !{!1156, !1157, !1158}
!1157 = !DILocation(line: 206, column: 5, scope: !502, inlinedAt: !1142)
!1158 = !DILocation(line: 212, column: 5, scope: !502, inlinedAt: !1142)
!1159 = !DILocation(line: 432, column: 16, scope: !1077, atomGroup: 5, atomRank: 1)
!1160 = !DILocation(line: 432, column: 5, scope: !1092, atomGroup: 6, atomRank: 1)
!1161 = distinct !{!1161, !1090, !1162}
!1162 = !DILocation(line: 432, column: 32, scope: !1077)
!1163 = !DILocation(line: 433, column: 27, scope: !1077)
!1164 = !DILocation(line: 433, column: 38, scope: !1077)
!1165 = !DILocation(line: 0, scope: !529, inlinedAt: !1166)
!1166 = distinct !DILocation(line: 433, column: 5, scope: !1077)
!1167 = !DILocation(line: 220, column: 30, scope: !536, inlinedAt: !1166, atomGroup: 57, atomRank: 1)
!1168 = !DILocation(line: 220, column: 5, scope: !529, inlinedAt: !1166, atomGroup: 58, atomRank: 1)
!1169 = !DILocation(line: 222, column: 16, scope: !539, inlinedAt: !1166)
!1170 = !DILocation(line: 222, column: 13, scope: !539, inlinedAt: !1166, atomGroup: 5, atomRank: 2)
!1171 = !DILocation(line: 222, column: 13, scope: !539, inlinedAt: !1166, atomGroup: 5, atomRank: 1)
!1172 = !DILocation(line: 225, column: 35, scope: !540, inlinedAt: !1166)
!1173 = !DILocation(line: 225, column: 31, scope: !540, inlinedAt: !1166)
!1174 = !DILocation(line: 225, column: 9, scope: !540, inlinedAt: !1166)
!1175 = !DILocation(line: 226, column: 21, scope: !547, inlinedAt: !1166)
!1176 = !DILocation(line: 226, column: 26, scope: !547, inlinedAt: !1166, atomGroup: 7, atomRank: 2)
!1177 = !DILocation(line: 226, column: 26, scope: !547, inlinedAt: !1166, atomGroup: 7, atomRank: 1)
!1178 = !DILocation(line: 227, column: 26, scope: !551, inlinedAt: !1166, atomGroup: 8, atomRank: 2)
!1179 = !DILocation(line: 228, column: 9, scope: !551, inlinedAt: !1166)
!1180 = !DILocation(line: 0, scope: !547, inlinedAt: !1166)
!1181 = !DILocation(line: 220, column: 47, scope: !536, inlinedAt: !1166, atomGroup: 10, atomRank: 2)
!1182 = !DILocation(line: 220, column: 5, scope: !536, inlinedAt: !1166)
!1183 = !DILocation(line: 220, column: 30, scope: !536, inlinedAt: !1166, atomGroup: 2, atomRank: 1)
!1184 = !DILocation(line: 220, column: 5, scope: !529, inlinedAt: !1166, atomGroup: 3, atomRank: 1)
!1185 = distinct !{!1185, !1186, !1187}
!1186 = !DILocation(line: 220, column: 5, scope: !529, inlinedAt: !1166)
!1187 = !DILocation(line: 231, column: 5, scope: !529, inlinedAt: !1166)
!1188 = !DILocation(line: 434, column: 43, scope: !1077)
!1189 = !DILocation(line: 434, column: 54, scope: !1077)
!1190 = !DILocation(line: 434, column: 24, scope: !1077, atomGroup: 7, atomRank: 2)
!1191 = !DILocation(line: 434, column: 5, scope: !1077)
!1192 = !DILocation(line: 434, column: 16, scope: !1077)
!1193 = !DILocation(line: 434, column: 22, scope: !1077, atomGroup: 7, atomRank: 1)
!1194 = !DILocation(line: 435, column: 1, scope: !1077)
!1195 = !DILocation(line: 435, column: 1, scope: !1077, atomGroup: 8, atomRank: 1)
!1196 = !DISubprogram(name: "Battle_GetWork", scope: !46, file: !46, line: 47, type: !1197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1197 = !DISubroutineType(types: !1198)
!1198 = !{!1199}
!1199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1200, size: 64)
!1200 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRigidWork", file: !46, line: 46, baseType: !1201)
!1201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRigidWork", file: !46, line: 43, size: 53184, elements: !1202)
!1202 = !{!1203, !1207}
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1201, file: !46, line: 44, baseType: !1204, size: 53120)
!1204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 53120, elements: !1205)
!1205 = !{!1206}
!1206 = !DISubrange(count: 6640)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1201, file: !46, line: 45, baseType: !1208, size: 64, offset: 53120)
!1208 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !1209)
!1209 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1210 = !DISubprogram(name: "StgRigidList_Count", scope: !46, file: !46, line: 39, type: !1211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1211 = !DISubroutineType(types: !1212)
!1212 = !{!14, !49}
!1213 = distinct !DISubprogram(name: "StgRigid_GetMatrix", scope: !46, file: !46, line: 438, type: !1214, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1216, keyInstructions: true)
!1214 = !DISubroutineType(types: !1215)
!1215 = !{!14, !711, !14}
!1216 = !{!1217, !1218, !1219}
!1217 = !DILocalVariable(name: "out", arg: 1, scope: !1213, file: !46, line: 438, type: !711)
!1218 = !DILocalVariable(name: "id", arg: 2, scope: !1213, file: !46, line: 438, type: !14)
!1219 = !DILocalVariable(name: "n", scope: !1213, file: !46, line: 439, type: !117)
!1220 = !DILocation(line: 0, scope: !1213)
!1221 = !DILocation(line: 0, scope: !135, inlinedAt: !1222)
!1222 = distinct !DILocation(line: 439, column: 39, scope: !1213)
!1223 = !DILocation(line: 63, column: 42, scope: !135, inlinedAt: !1222)
!1224 = !DILocation(line: 63, column: 53, scope: !135, inlinedAt: !1222)
!1225 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1222, atomGroup: 43, atomRank: 1)
!1226 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1222, atomGroup: 44, atomRank: 1)
!1227 = !DILocation(line: 69, column: 16, scope: !149, inlinedAt: !1222)
!1228 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1222, atomGroup: 6, atomRank: 2)
!1229 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1222, atomGroup: 6, atomRank: 1)
!1230 = !DILocation(line: 70, column: 20, scope: !154, inlinedAt: !1222, atomGroup: 7, atomRank: 2)
!1231 = !DILocation(line: 70, column: 13, scope: !154, inlinedAt: !1222, atomGroup: 7, atomRank: 1)
!1232 = !DILocation(line: 72, column: 20, scope: !150, inlinedAt: !1222, atomGroup: 8, atomRank: 2)
!1233 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1222, atomGroup: 3, atomRank: 1)
!1234 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1222, atomGroup: 4, atomRank: 1)
!1235 = distinct !{!1235, !1236, !1237}
!1236 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1222)
!1237 = !DILocation(line: 73, column: 5, scope: !135, inlinedAt: !1222)
!1238 = !DILocation(line: 439, column: 39, scope: !1213, atomGroup: 1, atomRank: 2)
!1239 = !DILocation(line: 441, column: 11, scope: !1240, atomGroup: 2, atomRank: 2)
!1240 = distinct !DILexicalBlock(scope: !1213, file: !46, line: 441, column: 9)
!1241 = !DILocation(line: 441, column: 11, scope: !1240, atomGroup: 2, atomRank: 1)
!1242 = !DILocation(line: 442, column: 34, scope: !1243)
!1243 = distinct !DILexicalBlock(scope: !1240, file: !46, line: 441, column: 17)
!1244 = !DILocation(line: 442, column: 30, scope: !1243)
!1245 = !DILocation(line: 442, column: 9, scope: !1243)
!1246 = !DILocation(line: 443, column: 9, scope: !1243, atomGroup: 3, atomRank: 1)
!1247 = !DILocation(line: 446, column: 1, scope: !1213, atomGroup: 5, atomRank: 1)
!1248 = !DISubprogram(name: "Rigid_GetMatrix", scope: !61, file: !61, line: 98, type: !1249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1249 = !DISubroutineType(types: !1250)
!1250 = !{null, !711, !166}
!1251 = distinct !DISubprogram(name: "StgRigid_GetSphere", scope: !46, file: !46, line: 449, type: !1252, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1254, keyInstructions: true)
!1252 = !DISubroutineType(types: !1253)
!1253 = !{!315, !14}
!1254 = !{!1255, !1256}
!1255 = !DILocalVariable(name: "id", arg: 1, scope: !1251, file: !46, line: 449, type: !14)
!1256 = !DILocalVariable(name: "n", scope: !1251, file: !46, line: 450, type: !117)
!1257 = !DILocation(line: 0, scope: !1251)
!1258 = !DILocation(line: 0, scope: !135, inlinedAt: !1259)
!1259 = distinct !DILocation(line: 450, column: 39, scope: !1251)
!1260 = !DILocation(line: 63, column: 42, scope: !135, inlinedAt: !1259)
!1261 = !DILocation(line: 63, column: 53, scope: !135, inlinedAt: !1259)
!1262 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1259, atomGroup: 43, atomRank: 1)
!1263 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1259, atomGroup: 44, atomRank: 1)
!1264 = !DILocation(line: 69, column: 16, scope: !149, inlinedAt: !1259)
!1265 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1259, atomGroup: 6, atomRank: 2)
!1266 = !DILocation(line: 69, column: 19, scope: !149, inlinedAt: !1259, atomGroup: 6, atomRank: 1)
!1267 = !DILocation(line: 70, column: 20, scope: !154, inlinedAt: !1259, atomGroup: 7, atomRank: 2)
!1268 = !DILocation(line: 70, column: 13, scope: !154, inlinedAt: !1259, atomGroup: 7, atomRank: 1)
!1269 = !DILocation(line: 72, column: 20, scope: !150, inlinedAt: !1259, atomGroup: 8, atomRank: 2)
!1270 = !DILocation(line: 67, column: 18, scope: !135, inlinedAt: !1259, atomGroup: 3, atomRank: 1)
!1271 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1259, atomGroup: 4, atomRank: 1)
!1272 = distinct !{!1272, !1273, !1274}
!1273 = !DILocation(line: 67, column: 5, scope: !135, inlinedAt: !1259)
!1274 = !DILocation(line: 73, column: 5, scope: !135, inlinedAt: !1259)
!1275 = !DILocation(line: 450, column: 39, scope: !1251, atomGroup: 1, atomRank: 2)
!1276 = !DILocation(line: 452, column: 11, scope: !1277, atomGroup: 2, atomRank: 2)
!1277 = distinct !DILexicalBlock(scope: !1251, file: !46, line: 452, column: 9)
!1278 = !DILocation(line: 452, column: 11, scope: !1277, atomGroup: 2, atomRank: 1)
!1279 = !DILocation(line: 456, column: 1, scope: !1251, atomGroup: 5, atomRank: 1)
!1280 = distinct !DISubprogram(name: "StgAabb_SetEmpty", scope: !46, file: !46, line: 459, type: !1281, scopeLine: 459, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1290, keyInstructions: true)
!1281 = !DISubroutineType(types: !1282)
!1282 = !{null, !1283}
!1283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1284, size: 64)
!1284 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAabb", file: !5, line: 66, baseType: !1285)
!1285 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAabb", file: !5, line: 63, size: 192, elements: !1286)
!1286 = !{!1287, !1289}
!1287 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !1285, file: !5, line: 64, baseType: !1288, size: 96)
!1288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 96, elements: !16)
!1289 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !1285, file: !5, line: 65, baseType: !1288, size: 96, offset: 96)
!1290 = !{!1291, !1292}
!1291 = !DILocalVariable(name: "box", arg: 1, scope: !1280, file: !46, line: 459, type: !1283)
!1292 = !DILocalVariable(name: "big", scope: !1280, file: !46, line: 460, type: !57)
!1293 = !DILocation(line: 0, scope: !1280)
!1294 = !DILocation(line: 462, column: 17, scope: !1280, atomGroup: 2, atomRank: 1)
!1295 = !DILocation(line: 463, column: 5, scope: !1280)
!1296 = !DILocation(line: 463, column: 17, scope: !1280, atomGroup: 3, atomRank: 1)
!1297 = !DILocation(line: 464, column: 5, scope: !1280)
!1298 = !DILocation(line: 464, column: 17, scope: !1280, atomGroup: 4, atomRank: 1)
!1299 = !DILocation(line: 465, column: 10, scope: !1280)
!1300 = !DILocation(line: 465, column: 17, scope: !1280, atomGroup: 5, atomRank: 1)
!1301 = !DILocation(line: 466, column: 5, scope: !1280)
!1302 = !DILocation(line: 466, column: 17, scope: !1280, atomGroup: 6, atomRank: 1)
!1303 = !DILocation(line: 467, column: 5, scope: !1280)
!1304 = !DILocation(line: 467, column: 17, scope: !1280, atomGroup: 7, atomRank: 1)
!1305 = !DILocation(line: 468, column: 1, scope: !1280, atomGroup: 8, atomRank: 1)
