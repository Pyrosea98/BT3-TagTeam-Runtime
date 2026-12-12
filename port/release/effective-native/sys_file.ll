; ModuleID = '/src/src/sys/file.c'
source_filename = "/src/src/sys/file.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AfsPartition = type { i32, i32, i32 }
%struct.AdxDvdFsParam = type { i32, [4 x i32] }
%struct.AdxFcacheParam = type { i32, i32, i32, i32 }
%struct.AdxPlayer = type { i32, i32, i32, i32, i32 }
%struct.FileReqQueue = type { i32, i32, %struct.List, %struct.List, [32 x %struct.FileReq] }
%struct.List = type { i32, i32, %union.anon }
%union.anon = type { i32 }
%struct.FileReq = type { %struct.ListNode, i32, i32, i32, i32 }
%struct.ListNode = type { i32, i32 }

@gVsyncCount = external local_unnamed_addr global i32, align 4
@gAfsPartitionTbl = external local_unnamed_addr global [0 x %struct.AfsPartition], align 4
@File_LoadPartitionNw.kPortPartitionNames = internal unnamed_addr constant [3 x i32] [i32 ptrtoint (ptr @.str to i32), i32 ptrtoint (ptr @.str.1 to i32), i32 ptrtoint (ptr @.str.2 to i32)], align 4, !dbg !0
@.str = private unnamed_addr constant [12 x i8] c"pzs3us0.afs\00", align 1, !dbg !41
@.str.1 = private unnamed_addr constant [12 x i8] c"pzs3us1.afs\00", align 1, !dbg !47
@.str.2 = private unnamed_addr constant [12 x i8] c"pzs3us2.afs\00", align 1, !dbg !49
@gAdxDvdFsParam = external global %struct.AdxDvdFsParam, align 4
@gFileRootDir = external global [0 x i8], align 1
@gAdxFcacheParam = external global %struct.AdxFcacheParam, align 4
@gFileDirName = external global [0 x i8], align 1
@gAdxPlayerTbl = external local_unnamed_addr global [0 x %struct.AdxPlayer], align 4
@gDiscExeNameTbl = external local_unnamed_addr global [0 x i32], align 4
@gFileReq = external global %struct.FileReqQueue, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @File_Stub264A50() local_unnamed_addr #0 !dbg !120 {
  ret i32 0, !dbg !123
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Vsync_Handler(i32 %0) #1 !dbg !124 {
    #dbg_value(i32 poison, !126, !DIExpression(), !127)
  %2 = load i32, ptr @gVsyncCount, align 4, !dbg !128
  %3 = add i32 %2, 1, !dbg !129
  store i32 %3, ptr @gVsyncCount, align 4, !dbg !130
  tail call void @ADXPS2_ExecVint(i32 noundef 0) #5, !dbg !131
  ret i32 0, !dbg !132
}

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local void @ADXPS2_ExecVint(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vsync_InstallHandler() local_unnamed_addr #1 !dbg !136 {
  %1 = tail call ptr @sceGsSyncVCallback(ptr noundef nonnull @Vsync_Handler) #5, !dbg !137
  ret void, !dbg !138
}

; Function Attrs: noimplicitfloat
declare !dbg !139 dso_local ptr @sceGsSyncVCallback(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @File_AdxErrorCallback(ptr readnone captures(none) %0, ptr readnone captures(none) %1) #0 !dbg !144 {
    #dbg_value(ptr poison, !149, !DIExpression(), !151)
    #dbg_value(ptr poison, !150, !DIExpression(), !151)
  ret void, !dbg !152
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @File_LoadPartitionNw(i32 noundef %0) local_unnamed_addr #1 !dbg !2 {
    #dbg_value(i32 %0, !109, !DIExpression(), !153)
  %2 = sext i32 %0 to i64, !dbg !154
  %3 = getelementptr inbounds %struct.AfsPartition, ptr @gAfsPartitionTbl, i64 %2, !dbg !155
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !156
    #dbg_value(ptr addrspace(271) %4, !110, !DIExpression(), !153)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !157
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !159
  %7 = icmp ult i32 %0, 3
  %8 = and i1 %7, %6, !dbg !160
  br i1 %8, label %9, label %12, !dbg !160

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw ptr addrspace(271), ptr @File_LoadPartitionNw.kPortPartitionNames, i64 %2, !dbg !161
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !165
  store ptr addrspace(271) %11, ptr addrspace(271) %4, align 4, !dbg !166
  br label %12, !dbg !167

12:                                               ; preds = %9, %1
  %13 = phi ptr addrspace(271) [ %11, %9 ], [ %5, %1 ], !dbg !168
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !169
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !170
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !170
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !171
  %18 = tail call i32 @ADXF_LoadPartitionNw(i32 noundef %0, ptr noundef %14, ptr noundef null, ptr noundef %17) #5, !dbg !172
  ret i32 %18, !dbg !173
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local i32 @ADXF_LoadPartitionNw(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @File_IsPartitionLoaded(i32 noundef %0) local_unnamed_addr #1 !dbg !177 {
    #dbg_value(i32 %0, !179, !DIExpression(), !180)
  %2 = tail call i32 @ADXF_GetPtStat(i32 noundef %0) #5, !dbg !181
  %3 = icmp eq i32 %2, 3, !dbg !182
  %4 = zext i1 %3 to i32, !dbg !183
  ret i32 %4, !dbg !184
}

; Function Attrs: noimplicitfloat
declare !dbg !185 dso_local i32 @ADXF_GetPtStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @File_WaitPartition(i32 noundef %0) local_unnamed_addr #1 !dbg !186 {
    #dbg_value(i32 %0, !188, !DIExpression(), !189)
  %2 = tail call i32 @ADXF_GetPtStat(i32 noundef %0) #5, !dbg !190
  %3 = icmp eq i32 %2, 3, !dbg !191
  br i1 %3, label %7, label %4, !dbg !192

4:                                                ; preds = %1, %4
  tail call void @ADXM_ExecMain() #5, !dbg !193
  %5 = tail call i32 @ADXF_GetPtStat(i32 noundef %0) #5, !dbg !190
  %6 = icmp eq i32 %5, 3, !dbg !195
  br i1 %6, label %7, label %4, !dbg !196, !llvm.loop !197

7:                                                ; preds = %4, %1
  ret i32 1, !dbg !200
}

; Function Attrs: noimplicitfloat
declare !dbg !201 dso_local void @ADXM_ExecMain() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_WaitPartitionTimeout(i32 noundef %0) local_unnamed_addr #1 !dbg !202 {
    #dbg_value(i32 %0, !204, !DIExpression(), !206)
    #dbg_value(i32 0, !205, !DIExpression(), !206)
  br label %2, !dbg !207

2:                                                ; preds = %1, %6
  %3 = phi i32 [ 0, %1 ], [ %7, %6 ]
    #dbg_value(i32 %3, !205, !DIExpression(), !206)
  %4 = tail call i32 @ADXF_GetPtStat(i32 noundef %0) #5, !dbg !208
  %5 = icmp eq i32 %4, 3, !dbg !212
  br i1 %5, label %9, label %6, !dbg !213

6:                                                ; preds = %2
  tail call void @ADXM_ExecMain() #5, !dbg !214
  %7 = add nuw nsw i32 %3, 1, !dbg !215
    #dbg_value(i32 %7, !205, !DIExpression(), !206)
  %8 = icmp eq i32 %7, 2400, !dbg !216
  br i1 %8, label %9, label %2, !dbg !217, !llvm.loop !218

9:                                                ; preds = %2, %6
  ret void, !dbg !221
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_Init() local_unnamed_addr #1 !dbg !222 {
  tail call void @File_InitAdx() #6, !dbg !223
    #dbg_value(i32 1, !109, !DIExpression(), !224)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), !110, !DIExpression(), !224)
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), align 4, !dbg !228
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !229
  br i1 %2, label %3, label %4, !dbg !230

3:                                                ; preds = %0
  store ptr addrspace(271) addrspacecast (ptr @.str.1 to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), align 4, !dbg !231
  br label %4, !dbg !232

4:                                                ; preds = %3, %0
  %5 = phi ptr addrspace(271) [ addrspacecast (ptr @.str.1 to ptr addrspace(271)), %3 ], [ %1, %0 ], !dbg !233
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !234
  %7 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), i32 8), align 4, !dbg !235
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !236
  %9 = tail call i32 @ADXF_LoadPartitionNw(i32 noundef 1, ptr noundef %6, ptr noundef null, ptr noundef %8) #5, !dbg !237
    #dbg_value(i32 1, !188, !DIExpression(), !238)
  %10 = tail call i32 @ADXF_GetPtStat(i32 noundef 1) #5, !dbg !240
  %11 = icmp eq i32 %10, 3, !dbg !241
  br i1 %11, label %15, label %12, !dbg !242

12:                                               ; preds = %4, %12
  tail call void @ADXM_ExecMain() #5, !dbg !243
  %13 = tail call i32 @ADXF_GetPtStat(i32 noundef 1) #5, !dbg !240
  %14 = icmp eq i32 %13, 3, !dbg !244
  br i1 %14, label %15, label %12, !dbg !245, !llvm.loop !246

15:                                               ; preds = %12, %4
  ret void, !dbg !249
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_InitAdx() local_unnamed_addr #1 !dbg !53 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gAdxDvdFsParam to ptr addrspace(271)), !57, !DIExpression(), !250)
  %1 = tail call ptr @memset(ptr noundef nonnull @gAdxDvdFsParam, i32 noundef 0, i32 noundef 20) #5, !dbg !251
  store ptr addrspace(271) addrspacecast (ptr @gFileRootDir to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @gAdxDvdFsParam to ptr addrspace(271)), align 4, !dbg !252
  tail call void @ADXPS2_SetupDvdFs(ptr noundef nonnull @gAdxDvdFsParam) #5, !dbg !253
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gAdxFcacheParam to ptr addrspace(271)), !68, !DIExpression(), !250)
  %2 = tail call ptr @memset(ptr noundef nonnull @gAdxFcacheParam, i32 noundef 0, i32 noundef 16) #5, !dbg !254
  store ptr addrspace(271) addrspacecast (ptr @gFileDirName to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @gAdxFcacheParam to ptr addrspace(271)), align 4, !dbg !255
  store i32 16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxFcacheParam to ptr addrspace(271)), i32 4), align 4, !dbg !256
  store i32 400, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxFcacheParam to ptr addrspace(271)), i32 12), align 4, !dbg !257
  %3 = tail call ptr @Heap_Alloc(i32 noundef 400, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !258
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !259
  store ptr addrspace(271) %4, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxFcacheParam to ptr addrspace(271)), i32 8), align 4, !dbg !260
  tail call void @ADXPS2_LoadFcacheDvd(ptr noundef nonnull @gAdxFcacheParam) #5, !dbg !261
  tail call void @ADXPS2_SetupThrd(ptr noundef null, i32 noundef 0) #5, !dbg !262
  tail call void @ADXT_Init() #5, !dbg !263
  %5 = tail call ptr @sceGsSyncVCallback(ptr noundef nonnull @Vsync_Handler) #5, !dbg !264
  tail call void @ADXERR_EntryErrFunc(ptr noundef nonnull @File_AdxErrorCallback, ptr noundef null) #5, !dbg !266
    #dbg_value(i64 0, !96, !DIExpression(), !250)
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 4), align 4, !dbg !267
  %7 = icmp eq i32 %6, 0, !dbg !272
  br i1 %7, label %8, label %9, !dbg !273

8:                                                ; preds = %0
  store i32 284, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 4), align 4, !dbg !274
  br label %9, !dbg !275

9:                                                ; preds = %0, %8
    #dbg_value(i64 1, !96, !DIExpression(), !250)
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 16), align 4, !dbg !267
  %11 = icmp eq i32 %10, 0, !dbg !276
  br i1 %11, label %12, label %13, !dbg !277

12:                                               ; preds = %9
  store i32 7080, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 16), align 4, !dbg !278
  br label %13, !dbg !275

13:                                               ; preds = %12, %9
    #dbg_value(i64 2, !96, !DIExpression(), !250)
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 28), align 4, !dbg !267
  %15 = icmp eq i32 %14, 0, !dbg !279
  br i1 %15, label %16, label %17, !dbg !280

16:                                               ; preds = %13
  store i32 130684, ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 28), align 4, !dbg !281
  br label %17, !dbg !275

17:                                               ; preds = %16, %13
    #dbg_value(i64 0, !96, !DIExpression(), !250)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 4), align 4, !dbg !282
  %19 = icmp eq i32 %18, 0, !dbg !286
  br i1 %19, label %20, label %21, !dbg !287

20:                                               ; preds = %17
  store i32 416228, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 4), align 4, !dbg !288
  br label %21, !dbg !289

21:                                               ; preds = %20, %17
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 8), align 4, !dbg !290
  %23 = icmp eq i32 %22, 0, !dbg !292
  br i1 %23, label %24, label %25, !dbg !293

24:                                               ; preds = %21
  store i32 40, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 8), align 4, !dbg !294
  br label %25, !dbg !295

25:                                               ; preds = %21, %24
    #dbg_value(i64 1, !96, !DIExpression(), !250)
  %26 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 24), align 4, !dbg !282
  %27 = icmp eq i32 %26, 0, !dbg !296
  br i1 %27, label %28, label %29, !dbg !297

28:                                               ; preds = %25
  store i32 170468, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 24), align 4, !dbg !298
  br label %29, !dbg !289

29:                                               ; preds = %28, %25
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 28), align 4, !dbg !290
  %31 = icmp eq i32 %30, 0, !dbg !299
  br i1 %31, label %32, label %33, !dbg !300

32:                                               ; preds = %29
  store i32 20, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 28), align 4, !dbg !301
  br label %33, !dbg !295

33:                                               ; preds = %32, %29
    #dbg_value(i64 2, !96, !DIExpression(), !250)
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 44), align 4, !dbg !282
  %35 = icmp eq i32 %34, 0, !dbg !302
  br i1 %35, label %36, label %37, !dbg !303

36:                                               ; preds = %33
  store i32 197092, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 44), align 4, !dbg !304
  br label %37, !dbg !289

37:                                               ; preds = %36, %33
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 48), align 4, !dbg !290
  %39 = icmp eq i32 %38, 0, !dbg !305
  br i1 %39, label %40, label %41, !dbg !306

40:                                               ; preds = %37
  store i32 40, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 48), align 4, !dbg !307
  br label %41, !dbg !295

41:                                               ; preds = %40, %37
    #dbg_value(i64 3, !96, !DIExpression(), !250)
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 64), align 4, !dbg !282
  %43 = icmp eq i32 %42, 0, !dbg !308
  br i1 %43, label %44, label %45, !dbg !309

44:                                               ; preds = %41
  store i32 197092, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 64), align 4, !dbg !310
  br label %45, !dbg !289

45:                                               ; preds = %44, %41
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 68), align 4, !dbg !290
  %47 = icmp eq i32 %46, 0, !dbg !311
  br i1 %47, label %48, label %49, !dbg !312

48:                                               ; preds = %45
  store i32 40, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 68), align 4, !dbg !313
  br label %49, !dbg !295

49:                                               ; preds = %48, %45
    #dbg_value(i64 4, !96, !DIExpression(), !250)
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 84), align 4, !dbg !282
  %51 = icmp eq i32 %50, 0, !dbg !314
  br i1 %51, label %52, label %53, !dbg !315

52:                                               ; preds = %49
  store i32 197092, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 84), align 4, !dbg !316
  br label %53, !dbg !289

53:                                               ; preds = %52, %49
  %54 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 88), align 4, !dbg !290
  %55 = icmp eq i32 %54, 0, !dbg !317
  br i1 %55, label %56, label %57, !dbg !318

56:                                               ; preds = %53
  store i32 40, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 88), align 4, !dbg !319
  br label %57, !dbg !295

57:                                               ; preds = %56, %53
    #dbg_value(i64 5, !96, !DIExpression(), !250)
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 104), align 4, !dbg !282
  %59 = icmp eq i32 %58, 0, !dbg !320
  br i1 %59, label %60, label %61, !dbg !321

60:                                               ; preds = %57
  store i32 197092, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 104), align 4, !dbg !322
  br label %61, !dbg !289

61:                                               ; preds = %60, %57
  %62 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 108), align 4, !dbg !290
  %63 = icmp eq i32 %62, 0, !dbg !323
  br i1 %63, label %64, label %65, !dbg !324

64:                                               ; preds = %61
  store i32 40, ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 108), align 4, !dbg !325
  br label %65, !dbg !295

65:                                               ; preds = %64, %61
    #dbg_value(i32 0, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), !77, !DIExpression(), !250)
  %66 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 4), align 4, !dbg !326
  %67 = tail call ptr @Heap_Alloc(i32 noundef %66, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !329
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !330
  store ptr addrspace(271) %68, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 8), align 4, !dbg !331
    #dbg_value(i32 1, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 12), !77, !DIExpression(), !250)
  %69 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 16), align 4, !dbg !326
  %70 = tail call ptr @Heap_Alloc(i32 noundef %69, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !332
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !333
  store ptr addrspace(271) %71, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 20), align 4, !dbg !334
    #dbg_value(i32 2, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 24), !77, !DIExpression(), !250)
  %72 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 28), align 4, !dbg !326
  %73 = tail call ptr @Heap_Alloc(i32 noundef %72, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !335
  %74 = addrspacecast ptr %73 to ptr addrspace(271), !dbg !336
  store ptr addrspace(271) %74, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 32), align 4, !dbg !337
    #dbg_value(ptr addrspace(271) poison, !77, !DIExpression(), !250)
    #dbg_value(i32 0, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), !85, !DIExpression(), !250)
  %75 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 4), align 4, !dbg !338
  %76 = tail call ptr @Heap_Alloc(i32 noundef %75, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !341
  %77 = addrspacecast ptr %76 to ptr addrspace(271), !dbg !342
  store ptr addrspace(271) %77, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 12), align 4, !dbg !343
  %78 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 4), align 4, !dbg !344
  %79 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %76, i32 noundef %78) #5, !dbg !345
  store ptr addrspace(271) %79, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 16), align 4, !dbg !346
  %80 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 8), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %79, i32 noundef %80) #5, !dbg !348
  %81 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 16), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %81, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 1, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 20), !85, !DIExpression(), !250)
  %82 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 24), align 4, !dbg !338
  %83 = tail call ptr @Heap_Alloc(i32 noundef %82, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !351
  %84 = addrspacecast ptr %83 to ptr addrspace(271), !dbg !352
  store ptr addrspace(271) %84, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 32), align 4, !dbg !353
  %85 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 24), align 4, !dbg !344
  %86 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %83, i32 noundef %85) #5, !dbg !354
  store ptr addrspace(271) %86, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 36), align 4, !dbg !355
  %87 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 28), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %86, i32 noundef %87) #5, !dbg !348
  %88 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 36), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %88, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 2, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 40), !85, !DIExpression(), !250)
  %89 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 44), align 4, !dbg !338
  %90 = tail call ptr @Heap_Alloc(i32 noundef %89, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !356
  %91 = addrspacecast ptr %90 to ptr addrspace(271), !dbg !357
  store ptr addrspace(271) %91, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 52), align 4, !dbg !358
  %92 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 44), align 4, !dbg !344
  %93 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %90, i32 noundef %92) #5, !dbg !359
  store ptr addrspace(271) %93, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 56), align 4, !dbg !360
  %94 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 48), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %93, i32 noundef %94) #5, !dbg !348
  %95 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 56), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %95, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 3, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 60), !85, !DIExpression(), !250)
  %96 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 64), align 4, !dbg !338
  %97 = tail call ptr @Heap_Alloc(i32 noundef %96, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !361
  %98 = addrspacecast ptr %97 to ptr addrspace(271), !dbg !362
  store ptr addrspace(271) %98, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 72), align 4, !dbg !363
  %99 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 64), align 4, !dbg !344
  %100 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %97, i32 noundef %99) #5, !dbg !364
  store ptr addrspace(271) %100, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 76), align 4, !dbg !365
  %101 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 68), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %100, i32 noundef %101) #5, !dbg !348
  %102 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 76), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %102, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 4, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 80), !85, !DIExpression(), !250)
  %103 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 84), align 4, !dbg !338
  %104 = tail call ptr @Heap_Alloc(i32 noundef %103, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !366
  %105 = addrspacecast ptr %104 to ptr addrspace(271), !dbg !367
  store ptr addrspace(271) %105, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 92), align 4, !dbg !368
  %106 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 84), align 4, !dbg !344
  %107 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %104, i32 noundef %106) #5, !dbg !369
  store ptr addrspace(271) %107, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 96), align 4, !dbg !370
  %108 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 88), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %107, i32 noundef %108) #5, !dbg !348
  %109 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 96), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %109, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 5, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 100), !85, !DIExpression(), !250)
  %110 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 104), align 4, !dbg !338
  %111 = tail call ptr @Heap_Alloc(i32 noundef %110, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !371
  %112 = addrspacecast ptr %111 to ptr addrspace(271), !dbg !372
  store ptr addrspace(271) %112, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 112), align 4, !dbg !373
  %113 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 104), align 4, !dbg !344
  %114 = tail call ptr addrspace(271) @ADXT_Create(i32 noundef 2, ptr noundef %111, i32 noundef %113) #5, !dbg !374
  store ptr addrspace(271) %114, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 116), align 4, !dbg !375
  %115 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 108), align 4, !dbg !347
  tail call void @ADXT_SetReloadSct(ptr addrspace(271) noundef %114, i32 noundef %115) #5, !dbg !348
  %116 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAdxPlayerTbl to ptr addrspace(271)), i32 116), align 4, !dbg !349
  tail call void @ADXT_SetSvrFreq(ptr addrspace(271) noundef %116, i32 noundef 30) #5, !dbg !350
    #dbg_value(i32 6, !96, !DIExpression(), !250)
    #dbg_value(ptr addrspace(271) poison, !85, !DIExpression(), !250)
    #dbg_value(i32 0, !109, !DIExpression(), !376)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), !110, !DIExpression(), !376)
  %117 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), align 4, !dbg !378
  %118 = icmp eq ptr addrspace(271) %117, null, !dbg !379
  br i1 %118, label %119, label %120, !dbg !380

119:                                              ; preds = %65
  store ptr addrspace(271) addrspacecast (ptr @.str to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), align 4, !dbg !381
  br label %120, !dbg !382

120:                                              ; preds = %65, %119
  %121 = phi ptr addrspace(271) [ addrspacecast (ptr @.str to ptr addrspace(271)), %119 ], [ %117, %65 ], !dbg !383
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !384
  %123 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gAfsPartitionTbl to ptr addrspace(271)), i32 8), align 4, !dbg !385
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !386
  %125 = tail call i32 @ADXF_LoadPartitionNw(i32 noundef 0, ptr noundef %122, ptr noundef null, ptr noundef %124) #5, !dbg !387
    #dbg_value(i32 0, !188, !DIExpression(), !388)
  %126 = tail call i32 @ADXF_GetPtStat(i32 noundef 0) #5, !dbg !390
  %127 = icmp eq i32 %126, 3, !dbg !391
  br i1 %127, label %131, label %128, !dbg !392

128:                                              ; preds = %120, %128
  tail call void @ADXM_ExecMain() #5, !dbg !393
  %129 = tail call i32 @ADXF_GetPtStat(i32 noundef 0) #5, !dbg !390
  %130 = icmp eq i32 %129, 3, !dbg !394
  br i1 %130, label %131, label %128, !dbg !395, !llvm.loop !396

131:                                              ; preds = %128, %120
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), !399, !DIExpression(), !430)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8), !402, !DIExpression(), !430)
  tail call void @List_Init(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr)) #5, !dbg !432
  tail call void @List_Init(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr)) #5, !dbg !433
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), !415, !DIExpression(), !430)
    #dbg_value(i32 0, !416, !DIExpression(), !430)
  br label %132, !dbg !434

132:                                              ; preds = %132, %131
  %133 = phi i32 [ 0, %131 ], [ %137, %132 ]
  %134 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), %131 ], [ %138, %132 ]
    #dbg_value(i32 %133, !416, !DIExpression(), !430)
    #dbg_value(ptr addrspace(271) %134, !415, !DIExpression(), !430)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 8, !dbg !435
  store i32 0, ptr addrspace(271) %135, align 4, !dbg !438
  %136 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !439
  tail call void @List_PushBack(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr), ptr noundef %136) #5, !dbg !440
  %137 = add nuw nsw i32 %133, 1, !dbg !441
    #dbg_value(i32 %137, !416, !DIExpression(), !430)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 24, !dbg !442
    #dbg_value(ptr addrspace(271) %138, !415, !DIExpression(), !430)
  %139 = icmp eq i32 %137, 32, !dbg !443
  br i1 %139, label %140, label %132, !dbg !444, !llvm.loop !445

140:                                              ; preds = %132
  store i32 0, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !448
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !449
  ret void, !dbg !450
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_LoadPartition1() local_unnamed_addr #1 !dbg !226 {
    #dbg_value(i32 1, !109, !DIExpression(), !451)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), !110, !DIExpression(), !451)
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), align 4, !dbg !453
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !454
  br i1 %2, label %3, label %4, !dbg !455

3:                                                ; preds = %0
  store ptr addrspace(271) addrspacecast (ptr @.str.1 to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), align 4, !dbg !456
  br label %4, !dbg !457

4:                                                ; preds = %0, %3
  %5 = phi ptr addrspace(271) [ addrspacecast (ptr @.str.1 to ptr addrspace(271)), %3 ], [ %1, %0 ], !dbg !458
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !459
  %7 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gAfsPartitionTbl, i64 12) to ptr addrspace(271)), i32 8), align 4, !dbg !460
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !461
  %9 = tail call i32 @ADXF_LoadPartitionNw(i32 noundef 1, ptr noundef %6, ptr noundef null, ptr noundef %8) #5, !dbg !462
    #dbg_value(i32 1, !188, !DIExpression(), !463)
  %10 = tail call i32 @ADXF_GetPtStat(i32 noundef 1) #5, !dbg !465
  %11 = icmp eq i32 %10, 3, !dbg !466
  br i1 %11, label %15, label %12, !dbg !467

12:                                               ; preds = %4, %12
  tail call void @ADXM_ExecMain() #5, !dbg !468
  %13 = tail call i32 @ADXF_GetPtStat(i32 noundef 1) #5, !dbg !465
  %14 = icmp eq i32 %13, 3, !dbg !469
  br i1 %14, label %15, label %12, !dbg !470, !llvm.loop !471

15:                                               ; preds = %12, %4
  ret void, !dbg !474
}

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @ADXPS2_SetupDvdFs(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local void @ADXPS2_LoadFcacheDvd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local void @ADXPS2_SetupThrd(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local void @ADXT_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !494 dso_local void @ADXERR_EntryErrFunc(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local ptr addrspace(271) @ADXT_Create(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !501 dso_local void @ADXT_SetReloadSct(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local void @ADXT_SetSvrFreq(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_InitRequests() local_unnamed_addr #1 !dbg !400 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), !399, !DIExpression(), !505)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8), !402, !DIExpression(), !505)
  tail call void @List_Init(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr)) #5, !dbg !506
  tail call void @List_Init(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr)) #5, !dbg !507
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), !415, !DIExpression(), !505)
    #dbg_value(i32 0, !416, !DIExpression(), !505)
  br label %1, !dbg !508

1:                                                ; preds = %0, %1
  %2 = phi i32 [ 0, %0 ], [ %6, %1 ]
  %3 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), %0 ], [ %7, %1 ]
    #dbg_value(i32 %2, !416, !DIExpression(), !505)
    #dbg_value(ptr addrspace(271) %3, !415, !DIExpression(), !505)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !509
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !510
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !511
  tail call void @List_PushBack(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr), ptr noundef %5) #5, !dbg !512
  %6 = add nuw nsw i32 %2, 1, !dbg !513
    #dbg_value(i32 %6, !416, !DIExpression(), !505)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !514
    #dbg_value(ptr addrspace(271) %7, !415, !DIExpression(), !505)
  %8 = icmp eq i32 %6, 32, !dbg !515
  br i1 %8, label %9, label %1, !dbg !516, !llvm.loop !517

9:                                                ; preds = %1
  store i32 0, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !520
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !521
  ret void, !dbg !522
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @File_Stub264D90() local_unnamed_addr #0 !dbg !523 {
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Vsync_Wait(i32 noundef %0) local_unnamed_addr #1 !dbg !525 {
    #dbg_value(i32 %0, !529, !DIExpression(), !531)
    #dbg_value(i32 0, !530, !DIExpression(), !531)
  %2 = add i32 %0, -1
    #dbg_value(i32 poison, !530, !DIExpression(), !531)
  %3 = load i32, ptr @gVsyncCount, align 4, !dbg !532
  %4 = icmp ult i32 %3, %2, !dbg !533
  br i1 %4, label %5, label %10, !dbg !534

5:                                                ; preds = %1, %5
  tail call void @ADXM_WaitVsync() #5, !dbg !535
    #dbg_value(i32 poison, !530, !DIExpression(), !531)
  %6 = load i32, ptr @gVsyncCount, align 4, !dbg !532
  %7 = icmp ult i32 %6, %2, !dbg !537
  br i1 %7, label %5, label %8, !dbg !538, !llvm.loop !539

8:                                                ; preds = %5
  %9 = icmp ult i32 %6, %0, !dbg !542
  br i1 %9, label %10, label %11, !dbg !544

10:                                               ; preds = %1, %8
  tail call void @ADXM_WaitVsync() #5, !dbg !545
  br label %11, !dbg !547

11:                                               ; preds = %8, %10
  store i32 0, ptr @gVsyncCount, align 4, !dbg !548
  ret void, !dbg !549
}

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @ADXM_WaitVsync() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -3, 3) i32 @Disc_Identify() local_unnamed_addr #1 !dbg !551 {
  %1 = alloca [36 x i8], align 16, !DIAssignID !561
    #dbg_assign(i1 poison, !553, !DIExpression(), !561, ptr %1, !DIExpression(), !562)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #7, !dbg !563
  %2 = tail call i32 @sceCdGetDiskTypeSafe() #5, !dbg !564
  switch i32 %2, label %8 [
    i32 1, label %20
    i32 20, label %3
  ], !dbg !565

3:                                                ; preds = %0
    #dbg_value(i64 0, !560, !DIExpression(), !562)
  %4 = load ptr addrspace(271), ptr @gDiscExeNameTbl, align 4, !dbg !566
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !566
  %6 = call i32 @sceCdSearchFile(ptr noundef nonnull %1, ptr noundef %5) #5, !dbg !572
  %7 = icmp eq i32 %6, 1, !dbg !573
  br i1 %7, label %20, label %9, !dbg !574

8:                                                ; preds = %0
    #dbg_value(i32 -3, !559, !DIExpression(), !562)
  br label %20, !dbg !575

9:                                                ; preds = %3
    #dbg_value(i64 1, !560, !DIExpression(), !562)
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gDiscExeNameTbl, i64 4), align 4, !dbg !566
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !566
  %12 = call i32 @sceCdSearchFile(ptr noundef nonnull %1, ptr noundef %11) #5, !dbg !572
  %13 = icmp eq i32 %12, 1, !dbg !577
  br i1 %13, label %20, label %14, !dbg !578

14:                                               ; preds = %9
    #dbg_value(i64 2, !560, !DIExpression(), !562)
  %15 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gDiscExeNameTbl, i64 8), align 4, !dbg !566
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !566
  %17 = call i32 @sceCdSearchFile(ptr noundef nonnull %1, ptr noundef %16) #5, !dbg !572
  %18 = icmp eq i32 %17, 1, !dbg !579
  %19 = select i1 %18, i32 2, i32 -1, !dbg !580
  br label %20, !dbg !580

20:                                               ; preds = %14, %3, %9, %0, %8
  %21 = phi i32 [ -2, %0 ], [ -3, %8 ], [ 0, %3 ], [ %19, %14 ], [ 1, %9 ], !dbg !562
    #dbg_value(i32 %21, !559, !DIExpression(), !562)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #7, !dbg !581
  ret i32 %21, !dbg !582
}

; Function Attrs: noimplicitfloat
declare !dbg !583 dso_local i32 @sceCdGetDiskTypeSafe() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !584 dso_local i32 @sceCdSearchFile(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 8) i32 @Disc_GetDriveState() local_unnamed_addr #1 !dbg !587 {
  %1 = tail call i32 @sceCdStatus() #5, !dbg !590
  switch i32 %1, label %5 [
    i32 0, label %6
    i32 1, label %11
    i32 2, label %6
    i32 6, label %2
    i32 10, label %3
    i32 18, label %4
  ], !dbg !591

2:                                                ; preds = %0
    #dbg_value(i32 3, !589, !DIExpression(), !592)
  br label %6, !dbg !593

3:                                                ; preds = %0
    #dbg_value(i32 4, !589, !DIExpression(), !592)
  br label %6, !dbg !595

4:                                                ; preds = %0
    #dbg_value(i32 5, !589, !DIExpression(), !592)
  br label %6, !dbg !596

5:                                                ; preds = %0
    #dbg_value(i32 6, !589, !DIExpression(), !592)
  br label %11, !dbg !597

6:                                                ; preds = %0, %4, %2, %3, %0
  %7 = phi i32 [ %1, %0 ], [ 4, %3 ], [ 3, %2 ], [ 5, %4 ], [ %1, %0 ]
    #dbg_value(i32 %7, !589, !DIExpression(), !592)
  %8 = tail call i32 @sceCdGetDiskTypeSafe() #5, !dbg !598
  %9 = icmp eq i32 %8, 0, !dbg !602
  %10 = select i1 %9, i32 7, i32 %7, !dbg !603
  br label %11, !dbg !603

11:                                               ; preds = %0, %5, %6
  %12 = phi i32 [ %10, %6 ], [ 6, %5 ], [ %1, %0 ], !dbg !592
    #dbg_value(i32 %12, !589, !DIExpression(), !592)
  ret i32 %12, !dbg !604
}

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local i32 @sceCdStatus() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @File_Stub264F70() local_unnamed_addr #0 !dbg !606 {
  ret i32 0, !dbg !607
}

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @List_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !612 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @File_LoadSyncEx(i32 noundef %0, ptr noundef %1, ptr noundef %2, i32 %3) local_unnamed_addr #1 !dbg !616 {
    #dbg_value(i32 %0, !620, !DIExpression(), !627)
    #dbg_value(ptr %1, !621, !DIExpression(), !627)
    #dbg_value(ptr %2, !622, !DIExpression(), !627)
    #dbg_value(i32 poison, !623, !DIExpression(), !627)
  %5 = icmp sgt i32 %0, -1
  %6 = and i32 %0, 1879048192
  %7 = icmp eq i32 %6, 1073741824
  %8 = icmp eq i32 %0, 0
  %9 = icmp samesign ult i32 %0, 3400
  %10 = select i1 %9, i32 1, i32 2
  %11 = select i1 %8, i32 0, i32 %10
  %12 = select i1 %9, i32 -1, i32 -3400
  %13 = select i1 %8, i32 0, i32 %12
  %14 = add nsw i32 %13, %0
  %15 = lshr i32 %0, 24
  %16 = and i32 %15, 15
  %17 = and i32 %0, 16777215
  br label %18, !dbg !628

18:                                               ; preds = %26, %4
  br i1 %5, label %19, label %24, !dbg !629

19:                                               ; preds = %18
    #dbg_value(i32 %0, !632, !DIExpression(), !637)
  br i1 %7, label %20, label %22, !dbg !640

20:                                               ; preds = %19
  %21 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %16, i32 noundef %17) #5, !dbg !642
  br label %26, !dbg !644

22:                                               ; preds = %19
  %23 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %11, i32 noundef %14) #5, !dbg !645
  br label %26, !dbg !646

24:                                               ; preds = %18
  %25 = tail call ptr addrspace(271) @ADXF_Open(ptr noundef %1, ptr noundef null) #5, !dbg !647
    #dbg_value(ptr addrspace(271) %25, !624, !DIExpression(), !627)
  br label %26

26:                                               ; preds = %22, %20, %24
  %27 = phi ptr addrspace(271) [ %25, %24 ], [ %21, %20 ], [ %23, %22 ], !dbg !649
    #dbg_value(ptr addrspace(271) %27, !624, !DIExpression(), !627)
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !650
  br i1 %28, label %18, label %29, !dbg !651, !llvm.loop !652

29:                                               ; preds = %26
  %30 = tail call i32 @ADXF_GetFsizeSct(ptr addrspace(271) noundef nonnull %27) #5, !dbg !654
    #dbg_value(i32 %30, !625, !DIExpression(), !627)
    #dbg_value(ptr addrspace(271) poison, !626, !DIExpression(), !627)
  %31 = icmp eq ptr %2, null, !dbg !655
  br i1 %31, label %32, label %35, !dbg !657

32:                                               ; preds = %29
  %33 = shl nsw i32 %30, 11, !dbg !658
  %34 = tail call ptr @Heap_Alloc(i32 noundef %33, i32 noundef 64, i32 noundef 0, i32 noundef 2) #5, !dbg !660
    #dbg_value(ptr addrspace(271) poison, !626, !DIExpression(), !627)
  br label %35, !dbg !661

35:                                               ; preds = %32, %29
  %36 = phi ptr [ %34, %32 ], [ %2, %29 ]
    #dbg_value(ptr addrspace(271) poison, !626, !DIExpression(), !627)
  br label %37, !dbg !662

37:                                               ; preds = %37, %35
  %38 = tail call i32 @ADXF_ReadNw(ptr addrspace(271) noundef nonnull %27, i32 noundef %30, ptr noundef %36) #5, !dbg !663
  %39 = icmp eq i32 %38, %30, !dbg !664
  br i1 %39, label %40, label %37, !dbg !665

40:                                               ; preds = %37, %40
  tail call void @ADXM_ExecMain() #5, !dbg !666
  %41 = tail call i32 @ADXF_GetStat(ptr addrspace(271) noundef nonnull %27) #5, !dbg !668
  %42 = icmp eq i32 %41, 3, !dbg !669
  br i1 %42, label %43, label %40, !dbg !670, !llvm.loop !671

43:                                               ; preds = %40
  tail call void @ADXF_Close(ptr addrspace(271) noundef nonnull %27) #5, !dbg !674
    #dbg_value(ptr %36, !622, !DIExpression(), !627)
  ret ptr %36, !dbg !675
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr addrspace(271) @File_OpenById(i32 noundef %0) local_unnamed_addr #1 !dbg !633 {
    #dbg_value(i32 %0, !632, !DIExpression(), !676)
  %2 = and i32 %0, -268435456, !dbg !677
  %3 = icmp eq i32 %2, 1073741824, !dbg !678
  br i1 %3, label %4, label %9, !dbg !679

4:                                                ; preds = %1
  %5 = lshr i32 %0, 24, !dbg !680
  %6 = and i32 %5, 15, !dbg !681
  %7 = and i32 %0, 16777215, !dbg !682
  %8 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %6, i32 noundef %7) #5, !dbg !683
  br label %18, !dbg !684

9:                                                ; preds = %1
  %10 = icmp slt i32 %0, 1, !dbg !685
  %11 = icmp slt i32 %0, 3400, !dbg !686
  %12 = select i1 %11, i32 1, i32 2, !dbg !686
  %13 = select i1 %10, i32 0, i32 %12, !dbg !686
  %14 = select i1 %11, i32 -1, i32 -3400, !dbg !687
  %15 = select i1 %10, i32 0, i32 %14, !dbg !687
  %16 = add nsw i32 %15, %0, !dbg !687
  %17 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %13, i32 noundef %16) #5, !dbg !688
  br label %18, !dbg !689

18:                                               ; preds = %9, %4
  %19 = phi ptr addrspace(271) [ %8, %4 ], [ %17, %9 ], !dbg !676
  ret ptr addrspace(271) %19, !dbg !690
}

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local ptr addrspace(271) @ADXF_Open(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !694 dso_local i32 @ADXF_GetFsizeSct(ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !697 dso_local i32 @ADXF_ReadNw(ptr addrspace(271) noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !700 dso_local i32 @ADXF_GetStat(ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !701 dso_local void @ADXF_Close(ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @File_IsBusy() local_unnamed_addr #4 !dbg !704 {
  %1 = load i32, ptr @gFileReq, align 4, !dbg !705
  %2 = icmp ne i32 %1, 0, !dbg !706
  %3 = zext i1 %2 to i32, !dbg !707
  ret i32 %3, !dbg !708
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @File_GetPendingCount() local_unnamed_addr #1 !dbg !709 {
  %1 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !710
  ret i32 %1, !dbg !711
}

; Function Attrs: noimplicitfloat
declare !dbg !712 dso_local i32 @List_GetCount(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_FileKeepRequestBuffer(ptr noundef readnone captures(address) %0) local_unnamed_addr #1 !dbg !715 {
    #dbg_value(ptr %0, !719, !DIExpression(), !721)
  %2 = icmp eq ptr %0, null, !dbg !722
  br i1 %2, label %23, label %3, !dbg !724

3:                                                ; preds = %1
  %4 = tail call ptr @List_GetHead(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !725
    #dbg_value(ptr addrspace(271) poison, !720, !DIExpression(), !721)
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !721
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !726
  br i1 %6, label %23, label %7, !dbg !728

7:                                                ; preds = %3
  %8 = addrspacecast ptr %0 to ptr addrspace(271)
  br label %9, !dbg !728

9:                                                ; preds = %7, %19
  %10 = phi ptr addrspace(271) [ %5, %7 ], [ %21, %19 ]
  %11 = phi ptr [ %4, %7 ], [ %20, %19 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !729
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !729
  %14 = icmp eq ptr addrspace(271) %13, %8, !dbg !732
  br i1 %14, label %15, label %19, !dbg !733

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !734
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !735
  %18 = and i32 %17, -2, !dbg !736
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !737
  br label %19, !dbg !738

19:                                               ; preds = %9, %15
  %20 = tail call ptr @List_GetNext(ptr noundef %11) #5, !dbg !739
    #dbg_value(ptr addrspace(271) poison, !720, !DIExpression(), !721)
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !721
    #dbg_value(ptr addrspace(271) %21, !720, !DIExpression(), !721)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !740
  br i1 %22, label %23, label %9, !dbg !741, !llvm.loop !742

23:                                               ; preds = %19, %3, %1
  ret void, !dbg !745
}

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_CancelRequests() local_unnamed_addr #1 !dbg !752 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), !754, !DIExpression(), !756)
  %1 = load i32, ptr @gFileReq, align 4, !dbg !757
  %2 = icmp eq i32 %1, 0, !dbg !760
  br i1 %2, label %28, label %3, !dbg !761

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !762
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !765
  br i1 %5, label %9, label %6, !dbg !766

6:                                                ; preds = %3
  %7 = tail call i32 @ADXF_Stop(ptr addrspace(271) noundef nonnull %4) #5, !dbg !767
  %8 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !769
  tail call void @ADXF_Close(ptr addrspace(271) noundef %8) #5, !dbg !770
  br label %9, !dbg !771

9:                                                ; preds = %6, %3
  %10 = tail call ptr @List_GetHead(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr)) #5, !dbg !772
    #dbg_value(ptr addrspace(271) poison, !755, !DIExpression(), !756)
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !773
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !774
  br i1 %12, label %28, label %13, !dbg !776

13:                                               ; preds = %9, %24
  %14 = phi ptr addrspace(271) [ %26, %24 ], [ %11, %9 ]
  %15 = phi ptr [ %25, %24 ], [ %10, %9 ]
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !777
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !777
  %18 = and i32 %17, 1, !dbg !780
  %19 = icmp eq i32 %18, 0, !dbg !781
  br i1 %19, label %24, label %20, !dbg !782

20:                                               ; preds = %13
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !783
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !783
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !785
  tail call void @Heap_Free(ptr noundef %23) #5, !dbg !786
  br label %24, !dbg !787

24:                                               ; preds = %20, %13
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !788
  %25 = tail call ptr @List_GetNext(ptr noundef %15) #5, !dbg !789
    #dbg_value(ptr addrspace(271) poison, !755, !DIExpression(), !756)
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !790
    #dbg_value(ptr addrspace(271) %26, !755, !DIExpression(), !756)
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !791
  br i1 %27, label %28, label %13, !dbg !792, !llvm.loop !793

28:                                               ; preds = %24, %9, %0
  store i32 0, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !796
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !797
  tail call void @List_AppendList(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr), ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr)) #5, !dbg !798
  ret void, !dbg !799
}

; Function Attrs: noimplicitfloat
declare !dbg !800 dso_local i32 @ADXF_Stop(ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !801 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local void @List_AppendList(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @File_Request(i32 noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !805 {
    #dbg_value(i32 %0, !809, !DIExpression(), !817)
    #dbg_value(ptr %1, !810, !DIExpression(), !817)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), !811, !DIExpression(), !817)
    #dbg_value(i32 0, !812, !DIExpression(), !817)
  %3 = and i32 %0, -268435456
  %4 = icmp eq i32 %3, 1073741824
  %5 = icmp slt i32 %0, 1
  %6 = icmp slt i32 %0, 3400
  %7 = select i1 %6, i32 1, i32 2
  %8 = select i1 %5, i32 0, i32 %7
  %9 = select i1 %6, i32 -1, i32 -3400
  %10 = select i1 %5, i32 0, i32 %9
  %11 = add nsw i32 %10, %0
  %12 = lshr i32 %0, 24
  %13 = and i32 %12, 15
  %14 = and i32 %0, 16777215
  br label %15, !dbg !818

15:                                               ; preds = %20, %2
    #dbg_value(i32 %0, !632, !DIExpression(), !819)
  br i1 %4, label %16, label %18, !dbg !822

16:                                               ; preds = %15
  %17 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %13, i32 noundef %14) #5, !dbg !823
  br label %20, !dbg !824

18:                                               ; preds = %15
  %19 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %8, i32 noundef %11) #5, !dbg !825
  br label %20, !dbg !826

20:                                               ; preds = %16, %18
  %21 = phi ptr addrspace(271) [ %17, %16 ], [ %19, %18 ], !dbg !819
    #dbg_value(ptr addrspace(271) %21, !813, !DIExpression(), !817)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !827
  br i1 %22, label %15, label %23, !dbg !828, !llvm.loop !829

23:                                               ; preds = %20
  %24 = tail call i32 @ADXF_GetFsizeSct(ptr addrspace(271) noundef nonnull %21) #5, !dbg !831
    #dbg_value(i32 %24, !814, !DIExpression(), !817)
    #dbg_value(ptr addrspace(271) poison, !815, !DIExpression(), !817)
  %25 = icmp eq ptr %1, null, !dbg !832
  br i1 %25, label %26, label %29, !dbg !834

26:                                               ; preds = %23
  %27 = shl nsw i32 %24, 11, !dbg !835
  %28 = tail call ptr @Heap_Alloc(i32 noundef %27, i32 noundef 64, i32 noundef 0, i32 noundef 2) #5, !dbg !837
    #dbg_value(ptr addrspace(271) poison, !815, !DIExpression(), !817)
    #dbg_value(i32 1, !812, !DIExpression(), !817)
  br label %29, !dbg !838

29:                                               ; preds = %26, %23
  %30 = phi i32 [ 1, %26 ], [ 0, %23 ], !dbg !817
  %31 = phi ptr [ %28, %26 ], [ %1, %23 ]
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !817
    #dbg_value(ptr addrspace(271) %32, !815, !DIExpression(), !817)
    #dbg_value(i32 %30, !812, !DIExpression(), !817)
  tail call void @ADXF_Close(ptr addrspace(271) noundef nonnull %21) #5, !dbg !839
  %33 = tail call ptr @List_PopFront(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr)) #5, !dbg !840
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !841
    #dbg_value(ptr addrspace(271) %34, !816, !DIExpression(), !817)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !842
  store i32 %30, ptr addrspace(271) %35, align 4, !dbg !843
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 12, !dbg !844
  store i32 %0, ptr addrspace(271) %36, align 4, !dbg !845
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !846
  store i32 %24, ptr addrspace(271) %37, align 4, !dbg !847
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 20, !dbg !848
  store ptr addrspace(271) %32, ptr addrspace(271) %38, align 4, !dbg !849
  tail call void @List_PushBack(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr), ptr noundef %33) #5, !dbg !850
    #dbg_value(ptr %31, !810, !DIExpression(), !817)
  ret ptr %31, !dbg !851
}

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local ptr @List_PopFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483648, 2147481601) i32 @File_GetSize(i32 noundef %0) local_unnamed_addr #1 !dbg !853 {
    #dbg_value(i32 %0, !855, !DIExpression(), !858)
  %2 = and i32 %0, -268435456
  %3 = icmp eq i32 %2, 1073741824
  %4 = icmp slt i32 %0, 1
  %5 = icmp slt i32 %0, 3400
  %6 = select i1 %5, i32 1, i32 2
  %7 = select i1 %4, i32 0, i32 %6
  %8 = select i1 %5, i32 -1, i32 -3400
  %9 = select i1 %4, i32 0, i32 %8
  %10 = add nsw i32 %9, %0
  %11 = lshr i32 %0, 24
  %12 = and i32 %11, 15
  %13 = and i32 %0, 16777215
  br label %14, !dbg !859

14:                                               ; preds = %19, %1
    #dbg_value(i32 %0, !632, !DIExpression(), !860)
  br i1 %3, label %15, label %17, !dbg !863

15:                                               ; preds = %14
  %16 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %12, i32 noundef %13) #5, !dbg !864
  br label %19, !dbg !865

17:                                               ; preds = %14
  %18 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %7, i32 noundef %10) #5, !dbg !866
  br label %19, !dbg !867

19:                                               ; preds = %15, %17
  %20 = phi ptr addrspace(271) [ %16, %15 ], [ %18, %17 ], !dbg !860
    #dbg_value(ptr addrspace(271) %20, !856, !DIExpression(), !858)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !868
  br i1 %21, label %14, label %22, !dbg !869, !llvm.loop !870

22:                                               ; preds = %19
  %23 = tail call i32 @ADXF_GetFsizeSct(ptr addrspace(271) noundef nonnull %20) #5, !dbg !872
    #dbg_value(i32 %23, !857, !DIExpression(), !858)
  tail call void @ADXF_Close(ptr addrspace(271) noundef nonnull %20) #5, !dbg !873
  %24 = shl nsw i32 %23, 11, !dbg !874
  ret i32 %24, !dbg !875
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @File_LoadSyncByName(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !876 {
    #dbg_value(ptr %0, !880, !DIExpression(), !883)
    #dbg_value(ptr %1, !881, !DIExpression(), !883)
    #dbg_value(i32 %2, !882, !DIExpression(), !883)
  %4 = tail call ptr @File_LoadSyncEx(i32 noundef -1, ptr noundef %0, ptr noundef %1, i32 poison) #6, !dbg !884
  ret ptr %4, !dbg !885
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @File_LoadSync(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !886 {
    #dbg_value(i32 %0, !890, !DIExpression(), !893)
    #dbg_value(ptr %1, !891, !DIExpression(), !893)
    #dbg_value(i32 %2, !892, !DIExpression(), !893)
  %4 = tail call ptr @File_LoadSyncEx(i32 noundef %0, ptr noundef null, ptr noundef %1, i32 poison) #6, !dbg !894
  ret ptr %4, !dbg !895
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @File_UpdateRequests() local_unnamed_addr #1 !dbg !896 {
  %1 = tail call i32 @Port_StoryChapter() #5, !dbg !907
    #dbg_value(i32 %1, !898, !DIExpression(), !908)
  %2 = tail call i32 @Port_StoryActive() #5, !dbg !909
  %3 = icmp ne i32 %2, 0, !dbg !910
  %4 = add i32 %1, -17
  %5 = icmp ult i32 %4, 2
  %6 = select i1 %3, i1 %5, i1 false, !dbg !911
  br i1 %6, label %7, label %32, !dbg !911

7:                                                ; preds = %0
  %8 = load i32, ptr @gFileReq, align 4, !dbg !912
    #dbg_value(i32 0, !899, !DIExpression(), !908)
    #dbg_value(i32 %8, !900, !DIExpression(), !913)
  %9 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !914
  %10 = tail call fastcc i32 @File_UpdateRequestsOnce() #6, !dbg !916
  %11 = icmp eq i32 %10, 0, !dbg !917
  br i1 %11, label %12, label %34, !dbg !919

12:                                               ; preds = %7, %26
  %13 = phi i32 [ %29, %26 ], [ %9, %7 ]
  %14 = phi i32 [ %28, %26 ], [ 0, %7 ]
  %15 = phi i32 [ %27, %26 ], [ %8, %7 ]
    #dbg_value(i32 %14, !899, !DIExpression(), !908)
    #dbg_value(i32 %15, !900, !DIExpression(), !913)
  %16 = load i32, ptr @gFileReq, align 4, !dbg !920
  %17 = icmp eq i32 %15, %16, !dbg !922
  br i1 %17, label %18, label %24, !dbg !923

18:                                               ; preds = %12
  %19 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !924
  %20 = icmp ne i32 %13, %19, !dbg !926
    #dbg_value(i32 %14, !899, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !908)
  %21 = icmp samesign ult i32 %14, 31
  %22 = select i1 %20, i1 %21, i1 false, !dbg !927
  %23 = load i32, ptr @gFileReq, align 4, !dbg !912
  br i1 %22, label %26, label %34, !dbg !927

24:                                               ; preds = %12
    #dbg_value(i32 %14, !899, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !908)
  %25 = icmp samesign ult i32 %14, 31, !dbg !928
  br i1 %25, label %26, label %34, !dbg !929

26:                                               ; preds = %24, %18
  %27 = phi i32 [ %16, %24 ], [ %23, %18 ]
  %28 = add nuw nsw i32 %14, 1
    #dbg_value(i32 %28, !899, !DIExpression(), !908)
    #dbg_value(i32 %27, !900, !DIExpression(), !913)
  %29 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !930
    #dbg_value(i32 %29, !905, !DIExpression(), !913)
  %30 = tail call fastcc i32 @File_UpdateRequestsOnce() #6, !dbg !931
    #dbg_value(i32 %30, !906, !DIExpression(), !913)
  %31 = icmp eq i32 %30, 0, !dbg !932
  br i1 %31, label %12, label %34, !dbg !933, !llvm.loop !934

32:                                               ; preds = %0
  %33 = tail call fastcc i32 @File_UpdateRequestsOnce() #6, !dbg !937
  br label %34, !dbg !938

34:                                               ; preds = %24, %26, %18, %7, %32
  %35 = phi i32 [ %33, %32 ], [ 1, %7 ], [ 0, %18 ], [ 0, %24 ], [ 1, %26 ], !dbg !908
  ret i32 %35, !dbg !939
}

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local i32 @Port_StoryChapter() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !943 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @File_UpdateRequestsOnce() unnamed_addr #1 !dbg !944 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), !946, !DIExpression(), !952)
    #dbg_value(i32 0, !947, !DIExpression(), !952)
  %1 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !953
  %2 = icmp eq i32 %1, 0, !dbg !956
  br i1 %2, label %123, label %3, !dbg !957

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20), !948, !DIExpression(), !952)
  %4 = tail call ptr @List_GetHead(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr)) #5, !dbg !958
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !959
    #dbg_value(ptr addrspace(271) %5, !949, !DIExpression(), !952)
  %6 = load i32, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !960
  switch i32 %6, label %123 [
    i32 0, label %7
    i32 1, label %72
    i32 2, label %94
    i32 3, label %104
    i32 4, label %110
  ], !dbg !961

7:                                                ; preds = %3
  store i32 1, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !962
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), !950, !DIExpression(), !952)
    #dbg_value(i32 0, !951, !DIExpression(), !952)
    #dbg_value(i32 0, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 32), !950, !DIExpression(), !952)
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 40), align 4, !dbg !964
  %9 = and i32 %8, -17, !dbg !967
  store i32 %9, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 40), align 4, !dbg !968
    #dbg_value(i32 1, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 56), !950, !DIExpression(), !952)
  %10 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 64), align 4, !dbg !964
  %11 = and i32 %10, -17, !dbg !969
  store i32 %11, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 64), align 4, !dbg !970
    #dbg_value(i32 2, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 80), !950, !DIExpression(), !952)
  %12 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 88), align 4, !dbg !964
  %13 = and i32 %12, -17, !dbg !971
  store i32 %13, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 88), align 4, !dbg !972
    #dbg_value(i32 3, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 104), !950, !DIExpression(), !952)
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 112), align 4, !dbg !964
  %15 = and i32 %14, -17, !dbg !973
  store i32 %15, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 112), align 4, !dbg !974
    #dbg_value(i32 4, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 128), !950, !DIExpression(), !952)
  %16 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 136), align 4, !dbg !964
  %17 = and i32 %16, -17, !dbg !975
  store i32 %17, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 136), align 4, !dbg !976
    #dbg_value(i32 5, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 152), !950, !DIExpression(), !952)
  %18 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 160), align 4, !dbg !964
  %19 = and i32 %18, -17, !dbg !977
  store i32 %19, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 160), align 4, !dbg !978
    #dbg_value(i32 6, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 176), !950, !DIExpression(), !952)
  %20 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 184), align 4, !dbg !964
  %21 = and i32 %20, -17, !dbg !979
  store i32 %21, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 184), align 4, !dbg !980
    #dbg_value(i32 7, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 200), !950, !DIExpression(), !952)
  %22 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 208), align 4, !dbg !964
  %23 = and i32 %22, -17, !dbg !981
  store i32 %23, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 208), align 4, !dbg !982
    #dbg_value(i32 8, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 224), !950, !DIExpression(), !952)
  %24 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 232), align 4, !dbg !964
  %25 = and i32 %24, -17, !dbg !983
  store i32 %25, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 232), align 4, !dbg !984
    #dbg_value(i32 9, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 248), !950, !DIExpression(), !952)
  %26 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 256), align 4, !dbg !964
  %27 = and i32 %26, -17, !dbg !985
  store i32 %27, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 256), align 4, !dbg !986
    #dbg_value(i32 10, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 272), !950, !DIExpression(), !952)
  %28 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 280), align 4, !dbg !964
  %29 = and i32 %28, -17, !dbg !987
  store i32 %29, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 280), align 4, !dbg !988
    #dbg_value(i32 11, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 296), !950, !DIExpression(), !952)
  %30 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 304), align 4, !dbg !964
  %31 = and i32 %30, -17, !dbg !989
  store i32 %31, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 304), align 4, !dbg !990
    #dbg_value(i32 12, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 320), !950, !DIExpression(), !952)
  %32 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 328), align 4, !dbg !964
  %33 = and i32 %32, -17, !dbg !991
  store i32 %33, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 328), align 4, !dbg !992
    #dbg_value(i32 13, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 344), !950, !DIExpression(), !952)
  %34 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 352), align 4, !dbg !964
  %35 = and i32 %34, -17, !dbg !993
  store i32 %35, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 352), align 4, !dbg !994
    #dbg_value(i32 14, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 368), !950, !DIExpression(), !952)
  %36 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 376), align 4, !dbg !964
  %37 = and i32 %36, -17, !dbg !995
  store i32 %37, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 376), align 4, !dbg !996
    #dbg_value(i32 15, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 392), !950, !DIExpression(), !952)
  %38 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 400), align 4, !dbg !964
  %39 = and i32 %38, -17, !dbg !997
  store i32 %39, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 400), align 4, !dbg !998
    #dbg_value(i32 16, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 416), !950, !DIExpression(), !952)
  %40 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 424), align 4, !dbg !964
  %41 = and i32 %40, -17, !dbg !999
  store i32 %41, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 424), align 4, !dbg !1000
    #dbg_value(i32 17, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 440), !950, !DIExpression(), !952)
  %42 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 448), align 4, !dbg !964
  %43 = and i32 %42, -17, !dbg !1001
  store i32 %43, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 448), align 4, !dbg !1002
    #dbg_value(i32 18, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 464), !950, !DIExpression(), !952)
  %44 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 472), align 4, !dbg !964
  %45 = and i32 %44, -17, !dbg !1003
  store i32 %45, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 472), align 4, !dbg !1004
    #dbg_value(i32 19, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 488), !950, !DIExpression(), !952)
  %46 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 496), align 4, !dbg !964
  %47 = and i32 %46, -17, !dbg !1005
  store i32 %47, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 496), align 4, !dbg !1006
    #dbg_value(i32 20, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 512), !950, !DIExpression(), !952)
  %48 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 520), align 4, !dbg !964
  %49 = and i32 %48, -17, !dbg !1007
  store i32 %49, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 520), align 4, !dbg !1008
    #dbg_value(i32 21, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 536), !950, !DIExpression(), !952)
  %50 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 544), align 4, !dbg !964
  %51 = and i32 %50, -17, !dbg !1009
  store i32 %51, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 544), align 4, !dbg !1010
    #dbg_value(i32 22, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 560), !950, !DIExpression(), !952)
  %52 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 568), align 4, !dbg !964
  %53 = and i32 %52, -17, !dbg !1011
  store i32 %53, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 568), align 4, !dbg !1012
    #dbg_value(i32 23, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 584), !950, !DIExpression(), !952)
  %54 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 592), align 4, !dbg !964
  %55 = and i32 %54, -17, !dbg !1013
  store i32 %55, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 592), align 4, !dbg !1014
    #dbg_value(i32 24, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 608), !950, !DIExpression(), !952)
  %56 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 616), align 4, !dbg !964
  %57 = and i32 %56, -17, !dbg !1015
  store i32 %57, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 616), align 4, !dbg !1016
    #dbg_value(i32 25, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 632), !950, !DIExpression(), !952)
  %58 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 640), align 4, !dbg !964
  %59 = and i32 %58, -17, !dbg !1017
  store i32 %59, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 640), align 4, !dbg !1018
    #dbg_value(i32 26, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 656), !950, !DIExpression(), !952)
  %60 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 664), align 4, !dbg !964
  %61 = and i32 %60, -17, !dbg !1019
  store i32 %61, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 664), align 4, !dbg !1020
    #dbg_value(i32 27, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 680), !950, !DIExpression(), !952)
  %62 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 688), align 4, !dbg !964
  %63 = and i32 %62, -17, !dbg !1021
  store i32 %63, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 688), align 4, !dbg !1022
    #dbg_value(i32 28, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 704), !950, !DIExpression(), !952)
  %64 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 712), align 4, !dbg !964
  %65 = and i32 %64, -17, !dbg !1023
  store i32 %65, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 712), align 4, !dbg !1024
    #dbg_value(i32 29, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 728), !950, !DIExpression(), !952)
  %66 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 736), align 4, !dbg !964
  %67 = and i32 %66, -17, !dbg !1025
  store i32 %67, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 736), align 4, !dbg !1026
    #dbg_value(i32 30, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 752), !950, !DIExpression(), !952)
  %68 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 760), align 4, !dbg !964
  %69 = and i32 %68, -17, !dbg !1027
  store i32 %69, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 760), align 4, !dbg !1028
    #dbg_value(i32 31, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 776), !950, !DIExpression(), !952)
  %70 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 784), align 4, !dbg !964
  %71 = and i32 %70, -17, !dbg !1029
  store i32 %71, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 784), align 4, !dbg !1030
    #dbg_value(i32 32, !951, !DIExpression(), !952)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 800), !950, !DIExpression(), !952)
  br label %72, !dbg !1031

72:                                               ; preds = %7, %3
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !1031
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1031
    #dbg_value(i32 %74, !632, !DIExpression(), !1032)
  %75 = and i32 %74, -268435456, !dbg !1034
  %76 = icmp eq i32 %75, 1073741824, !dbg !1035
  br i1 %76, label %77, label %82, !dbg !1036

77:                                               ; preds = %72
  %78 = lshr i32 %74, 24, !dbg !1037
  %79 = and i32 %78, 15, !dbg !1038
  %80 = and i32 %74, 16777215, !dbg !1039
  %81 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %79, i32 noundef %80) #5, !dbg !1040
  br label %91, !dbg !1041

82:                                               ; preds = %72
  %83 = icmp slt i32 %74, 1, !dbg !1042
  %84 = icmp slt i32 %74, 3400, !dbg !1043
  %85 = select i1 %84, i32 1, i32 2, !dbg !1043
  %86 = select i1 %83, i32 0, i32 %85, !dbg !1043
  %87 = select i1 %84, i32 -1, i32 -3400, !dbg !1044
  %88 = select i1 %83, i32 0, i32 %87, !dbg !1044
  %89 = add nsw i32 %88, %74, !dbg !1044
  %90 = tail call ptr addrspace(271) @ADXF_OpenAfs(i32 noundef %86, i32 noundef %89) #5, !dbg !1045
  br label %91, !dbg !1046

91:                                               ; preds = %77, %82
  %92 = phi ptr addrspace(271) [ %81, %77 ], [ %90, %82 ], !dbg !1032
  store ptr addrspace(271) %92, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !1047
  %93 = icmp eq ptr addrspace(271) %92, null, !dbg !1048
  br i1 %93, label %123, label %120, !dbg !1050

94:                                               ; preds = %3
  %95 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !1051
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1053
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1053
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1054
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !1054
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1055
  %101 = tail call i32 @ADXF_ReadNw(ptr addrspace(271) noundef %95, i32 noundef %97, ptr noundef %100) #5, !dbg !1056
  %102 = load i32, ptr addrspace(271) %96, align 4, !dbg !1057
  %103 = icmp eq i32 %101, %102, !dbg !1058
  br i1 %103, label %120, label %123, !dbg !1059

104:                                              ; preds = %3
  %105 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !1060
  %106 = tail call i32 @ADXF_GetStat(ptr addrspace(271) noundef %105) #5, !dbg !1062
  %107 = icmp eq i32 %106, 3, !dbg !1063
  br i1 %107, label %108, label %123, !dbg !1064

108:                                              ; preds = %104
  %109 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !1065
  tail call void @ADXF_Close(ptr addrspace(271) noundef %109) #5, !dbg !1067
  store ptr addrspace(271) null, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 4), align 4, !dbg !1068
  br label %120, !dbg !1069

110:                                              ; preds = %3
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1070
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1071
  %113 = or i32 %112, 16, !dbg !1072
  store i32 %113, ptr addrspace(271) %111, align 4, !dbg !1073
  %114 = tail call ptr @List_Remove(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 20) to ptr), ptr noundef %4) #5, !dbg !1074
  tail call void @List_PushBack(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), i32 8) to ptr), ptr noundef %4) #5, !dbg !1075
  %115 = tail call i32 @List_GetCount(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gFileReq, i64 20)) #5, !dbg !1076
  %116 = icmp sgt i32 %115, 0, !dbg !1079
  %117 = zext i1 %116 to i32
  %118 = xor i1 %116, true
  %119 = zext i1 %118 to i32
  br label %120

120:                                              ; preds = %110, %94, %91, %108
  %121 = phi i32 [ %117, %110 ], [ 2, %91 ], [ 4, %108 ], [ 3, %94 ]
  %122 = phi i32 [ %119, %110 ], [ 0, %91 ], [ 0, %108 ], [ 0, %94 ]
  store i32 %121, ptr addrspace(271) addrspacecast (ptr @gFileReq to ptr addrspace(271)), align 4, !dbg !1080
  br label %123, !dbg !1081

123:                                              ; preds = %120, %3, %91, %94, %104, %0
  %124 = phi i32 [ 1, %0 ], [ 0, %3 ], [ 0, %94 ], [ 0, %91 ], [ 0, %104 ], [ %122, %120 ], !dbg !952
  ret i32 %124, !dbg !1081
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @File_GetRequestQueue() local_unnamed_addr #0 !dbg !1082 {
  ret ptr @gFileReq, !dbg !1086
}

; Function Attrs: noimplicitfloat
declare !dbg !1087 dso_local ptr addrspace(271) @ADXF_OpenAfs(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @File_StartAdxById(ptr addrspace(271) noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1090 {
    #dbg_value(ptr addrspace(271) %0, !1092, !DIExpression(), !1094)
    #dbg_value(i32 %1, !1093, !DIExpression(), !1094)
  %3 = icmp slt i32 %1, 1, !dbg !1095
  %4 = icmp slt i32 %1, 3400, !dbg !1096
  %5 = select i1 %4, i32 1, i32 2, !dbg !1096
  %6 = select i1 %3, i32 0, i32 %5, !dbg !1096
  %7 = select i1 %4, i32 -1, i32 -3400, !dbg !1097
  %8 = select i1 %3, i32 0, i32 %7, !dbg !1097
  %9 = add nsw i32 %8, %1, !dbg !1097
  tail call void @ADXT_StartAfs(ptr addrspace(271) noundef %0, i32 noundef %6, i32 noundef %9) #5, !dbg !1098
  ret void, !dbg !1099
}

; Function Attrs: noimplicitfloat
declare !dbg !1100 dso_local void @ADXT_StartAfs(ptr addrspace(271) noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1103 dso_local ptr @List_Remove(ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!112, !113, !114, !115, !116, !117, !118}
!llvm.ident = !{!119}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "kPortPartitionNames", scope: !2, file: !3, line: 81, type: !111, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "File_LoadPartitionNw", scope: !3, file: !3, line: 72, type: !4, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !108, keyInstructions: true)
!3 = !DIFile(filename: "src/sys/file.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !6}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = distinct !DICompileUnit(language: DW_LANG_C89, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !11, retainedTypes: !21, globals: !40, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/src/sys/file.c", directory: "/src")
!11 = !{!12}
!12 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !13, line: 68, baseType: !14, size: 32, elements: !15)
!13 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!14 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!15 = !{!16, !17, !18, !19, !20}
!16 = !DIEnumerator(name: "FILE_QUEUE_IDLE", value: 0)
!17 = !DIEnumerator(name: "FILE_QUEUE_OPEN", value: 1)
!18 = !DIEnumerator(name: "FILE_QUEUE_READ", value: 2)
!19 = !DIEnumerator(name: "FILE_QUEUE_WAIT", value: 3)
!20 = !DIEnumerator(name: "FILE_QUEUE_NEXT", value: 4)
!21 = !{!22, !39}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "FileReq", file: !13, line: 66, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FileReq", file: !13, line: 60, size: 192, elements: !25)
!25 = !{!26, !34, !35, !36, !37}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !24, file: !13, line: 61, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !28, line: 10, baseType: !29)
!28 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !28, line: 7, size: 64, elements: !30)
!30 = !{!31, !33}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !29, file: !28, line: 8, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !29, file: !28, line: 9, baseType: !32, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !24, file: !13, line: 62, baseType: !6, size: 32, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !24, file: !13, line: 63, baseType: !6, size: 32, offset: 96)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "sectors", scope: !24, file: !13, line: 64, baseType: !6, size: 32, offset: 128)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !24, file: !13, line: 65, baseType: !38, size: 32, offset: 160)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !14)
!40 = !{!41, !47, !49, !0, !51, !101, !106}
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 82, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 96, elements: !45)
!44 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!45 = !{!46}
!46 = !DISubrange(count: 12)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !3, line: 82, type: !43, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !3, line: 82, type: !43, isLocal: true, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "kPortInfoSize", scope: !53, file: !3, line: 154, type: !97, isLocal: true, isDefinition: true)
!53 = distinct !DISubprogram(name: "File_InitAdx", scope: !3, file: !3, line: 125, type: !54, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !56, keyInstructions: true)
!54 = !DISubroutineType(types: !55)
!55 = !{null}
!56 = !{!57, !68, !77, !85, !96}
!57 = !DILocalVariable(name: "dvd", scope: !53, file: !3, line: 126, type: !58)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "AdxDvdFsParam", file: !13, line: 46, baseType: !60)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AdxDvdFsParam", file: !13, line: 43, size: 160, elements: !61)
!61 = !{!62, !64}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "rootDir", scope: !60, file: !13, line: 44, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !60, file: !13, line: 45, baseType: !65, size: 128, offset: 32)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 4)
!68 = !DILocalVariable(name: "fc", scope: !53, file: !3, line: 127, type: !69)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "AdxFcacheParam", file: !13, line: 54, baseType: !71)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AdxFcacheParam", file: !13, line: 49, size: 128, elements: !72)
!72 = !{!73, !74, !75, !76}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "dirFile", scope: !71, file: !13, line: 50, baseType: !63, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "maxFiles", scope: !71, file: !13, line: 51, baseType: !6, size: 32, offset: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !71, file: !13, line: 52, baseType: !38, size: 32, offset: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "bufSize", scope: !71, file: !13, line: 53, baseType: !6, size: 32, offset: 96)
!77 = !DILocalVariable(name: "part", scope: !53, file: !3, line: 128, type: !78)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "AfsPartition", file: !13, line: 31, baseType: !80)
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AfsPartition", file: !13, line: 27, size: 96, elements: !81)
!81 = !{!82, !83, !84}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !80, file: !13, line: 28, baseType: !63, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "infoSize", scope: !80, file: !13, line: 29, baseType: !6, size: 32, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !80, file: !13, line: 30, baseType: !38, size: 32, offset: 64)
!85 = !DILocalVariable(name: "player", scope: !53, file: !3, line: 129, type: !86)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "AdxPlayer", file: !13, line: 40, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AdxPlayer", file: !13, line: 34, size: 160, elements: !89)
!89 = !{!90, !91, !92, !93, !94}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "label", scope: !88, file: !13, line: 35, baseType: !63, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "workSize", scope: !88, file: !13, line: 36, baseType: !6, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "reloadSct", scope: !88, file: !13, line: 37, baseType: !6, size: 32, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !88, file: !13, line: 38, baseType: !38, size: 32, offset: 96)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "adxt", scope: !88, file: !13, line: 39, baseType: !95, size: 32, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "ADXT_HN", file: !13, line: 24, baseType: !38)
!96 = !DILocalVariable(name: "i", scope: !53, file: !3, line: 130, type: !6)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 96, elements: !99)
!98 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6)
!99 = !{!100}
!100 = !DISubrange(count: 3)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(name: "kPortWorkSize", scope: !53, file: !3, line: 155, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 192, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 6)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(name: "kPortReloadSct", scope: !53, file: !3, line: 158, type: !103, isLocal: true, isDefinition: true)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "pt", arg: 1, scope: !2, file: !3, line: 72, type: !6)
!110 = !DILocalVariable(name: "part", scope: !2, file: !3, line: 73, type: !78)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !63, size: 96, elements: !99)
!112 = !{i32 7, !"Dwarf Version", i32 4}
!113 = !{i32 2, !"Debug Info Version", i32 3}
!114 = !{i32 1, !"wchar_size", i32 2}
!115 = !{i32 8, !"PIC Level", i32 2}
!116 = !{i32 7, !"uwtable", i32 2}
!117 = !{i32 1, !"MaxTLSAlign", i32 65536}
!118 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!119 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!120 = distinct !DISubprogram(name: "File_Stub264A50", scope: !3, file: !3, line: 48, type: !121, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!121 = !DISubroutineType(types: !122)
!122 = !{!6}
!123 = !DILocation(line: 49, column: 5, scope: !120, atomGroup: 1, atomRank: 1)
!124 = distinct !DISubprogram(name: "Vsync_Handler", scope: !3, file: !3, line: 53, type: !4, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !125, keyInstructions: true)
!125 = !{!126}
!126 = !DILocalVariable(name: "cause", arg: 1, scope: !124, file: !3, line: 53, type: !6)
!127 = !DILocation(line: 0, scope: !124)
!128 = !DILocation(line: 54, column: 16, scope: !124)
!129 = !DILocation(line: 54, column: 16, scope: !124, atomGroup: 1, atomRank: 2)
!130 = !DILocation(line: 54, column: 16, scope: !124, atomGroup: 1, atomRank: 1)
!131 = !DILocation(line: 55, column: 5, scope: !124)
!132 = !DILocation(line: 59, column: 5, scope: !124, atomGroup: 2, atomRank: 1)
!133 = !DISubprogram(name: "ADXPS2_ExecVint", scope: !3, file: !3, line: 15, type: !134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !6}
!136 = distinct !DISubprogram(name: "Vsync_InstallHandler", scope: !3, file: !3, line: 63, type: !54, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!137 = !DILocation(line: 64, column: 5, scope: !136)
!138 = !DILocation(line: 65, column: 1, scope: !136, atomGroup: 1, atomRank: 1)
!139 = !DISubprogram(name: "sceGsSyncVCallback", scope: !3, file: !3, line: 9, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!140 = !DISubroutineType(types: !141)
!141 = !{!142, !143}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!144 = distinct !DISubprogram(name: "File_AdxErrorCallback", scope: !3, file: !3, line: 68, type: !145, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !148, keyInstructions: true)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !142, !147}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "obj", arg: 1, scope: !144, file: !3, line: 68, type: !142)
!150 = !DILocalVariable(name: "msg", arg: 2, scope: !144, file: !3, line: 68, type: !147)
!151 = !DILocation(line: 0, scope: !144)
!152 = !DILocation(line: 69, column: 1, scope: !144, atomGroup: 1, atomRank: 1)
!153 = !DILocation(line: 0, scope: !2)
!154 = !DILocation(line: 73, column: 43, scope: !2)
!155 = !DILocation(line: 73, column: 43, scope: !2, atomGroup: 1, atomRank: 3)
!156 = !DILocation(line: 73, column: 42, scope: !2, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 80, column: 15, scope: !158)
!158 = distinct !DILexicalBlock(scope: !2, file: !3, line: 80, column: 9)
!159 = !DILocation(line: 80, column: 20, scope: !158, atomGroup: 2, atomRank: 2)
!160 = !DILocation(line: 80, column: 20, scope: !158, atomGroup: 2, atomRank: 1)
!161 = !DILocation(line: 85, column: 26, scope: !162)
!162 = distinct !DILexicalBlock(scope: !163, file: !3, line: 84, column: 32)
!163 = distinct !DILexicalBlock(scope: !164, file: !3, line: 84, column: 13)
!164 = distinct !DILexicalBlock(scope: !158, file: !3, line: 80, column: 26)
!165 = !DILocation(line: 85, column: 26, scope: !162, atomGroup: 5, atomRank: 2)
!166 = !DILocation(line: 85, column: 24, scope: !162, atomGroup: 5, atomRank: 1)
!167 = !DILocation(line: 86, column: 9, scope: !162)
!168 = !DILocation(line: 90, column: 43, scope: !2)
!169 = !DILocation(line: 90, column: 37, scope: !2)
!170 = !DILocation(line: 90, column: 58, scope: !2)
!171 = !DILocation(line: 90, column: 52, scope: !2)
!172 = !DILocation(line: 90, column: 12, scope: !2, atomGroup: 7, atomRank: 2)
!173 = !DILocation(line: 90, column: 5, scope: !2, atomGroup: 7, atomRank: 1)
!174 = !DISubprogram(name: "ADXF_LoadPartitionNw", scope: !3, file: !3, line: 22, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{!6, !6, !147, !142, !142}
!177 = distinct !DISubprogram(name: "File_IsPartitionLoaded", scope: !3, file: !3, line: 94, type: !4, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !178, keyInstructions: true)
!178 = !{!179}
!179 = !DILocalVariable(name: "pt", arg: 1, scope: !177, file: !3, line: 94, type: !6)
!180 = !DILocation(line: 0, scope: !177)
!181 = !DILocation(line: 95, column: 12, scope: !177)
!182 = !DILocation(line: 95, column: 31, scope: !177, atomGroup: 1, atomRank: 3)
!183 = !DILocation(line: 95, column: 31, scope: !177, atomGroup: 1, atomRank: 2)
!184 = !DILocation(line: 95, column: 5, scope: !177, atomGroup: 1, atomRank: 1)
!185 = !DISubprogram(name: "ADXF_GetPtStat", scope: !3, file: !3, line: 23, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!186 = distinct !DISubprogram(name: "File_WaitPartition", scope: !3, file: !3, line: 99, type: !4, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !187, keyInstructions: true)
!187 = !{!188}
!188 = !DILocalVariable(name: "pt", arg: 1, scope: !186, file: !3, line: 99, type: !6)
!189 = !DILocation(line: 0, scope: !186)
!190 = !DILocation(line: 100, column: 12, scope: !186)
!191 = !DILocation(line: 100, column: 31, scope: !186, atomGroup: 42, atomRank: 1)
!192 = !DILocation(line: 100, column: 5, scope: !186, atomGroup: 43, atomRank: 1)
!193 = !DILocation(line: 101, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !186, file: !3, line: 100, column: 37)
!195 = !DILocation(line: 100, column: 31, scope: !186, atomGroup: 1, atomRank: 1)
!196 = !DILocation(line: 100, column: 5, scope: !186, atomGroup: 2, atomRank: 1)
!197 = distinct !{!197, !198, !199}
!198 = !DILocation(line: 100, column: 5, scope: !186)
!199 = !DILocation(line: 102, column: 5, scope: !186)
!200 = !DILocation(line: 103, column: 5, scope: !186, atomGroup: 3, atomRank: 1)
!201 = !DISubprogram(name: "ADXM_ExecMain", scope: !3, file: !3, line: 19, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!202 = distinct !DISubprogram(name: "File_WaitPartitionTimeout", scope: !3, file: !3, line: 107, type: !134, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !203, keyInstructions: true)
!203 = !{!204, !205}
!204 = !DILocalVariable(name: "pt", arg: 1, scope: !202, file: !3, line: 107, type: !6)
!205 = !DILocalVariable(name: "i", scope: !202, file: !3, line: 108, type: !6)
!206 = !DILocation(line: 0, scope: !202)
!207 = !DILocation(line: 110, column: 5, scope: !202, atomGroup: 45, atomRank: 1)
!208 = !DILocation(line: 111, column: 13, scope: !209)
!209 = distinct !DILexicalBlock(scope: !210, file: !3, line: 111, column: 13)
!210 = distinct !DILexicalBlock(scope: !211, file: !3, line: 110, column: 32)
!211 = distinct !DILexicalBlock(scope: !202, file: !3, line: 110, column: 5)
!212 = !DILocation(line: 111, column: 32, scope: !209, atomGroup: 4, atomRank: 2)
!213 = !DILocation(line: 111, column: 32, scope: !209, atomGroup: 4, atomRank: 1)
!214 = !DILocation(line: 114, column: 9, scope: !210)
!215 = !DILocation(line: 110, column: 28, scope: !211, atomGroup: 6, atomRank: 2)
!216 = !DILocation(line: 110, column: 19, scope: !211, atomGroup: 2, atomRank: 1)
!217 = !DILocation(line: 110, column: 5, scope: !202, atomGroup: 3, atomRank: 1)
!218 = distinct !{!218, !219, !220}
!219 = !DILocation(line: 110, column: 5, scope: !202)
!220 = !DILocation(line: 115, column: 5, scope: !202)
!221 = !DILocation(line: 116, column: 1, scope: !202, atomGroup: 8, atomRank: 1)
!222 = distinct !DISubprogram(name: "File_Init", scope: !3, file: !3, line: 119, type: !54, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!223 = !DILocation(line: 120, column: 5, scope: !222)
!224 = !DILocation(line: 0, scope: !2, inlinedAt: !225)
!225 = distinct !DILocation(line: 188, column: 5, scope: !226, inlinedAt: !227)
!226 = distinct !DISubprogram(name: "File_LoadPartition1", scope: !3, file: !3, line: 187, type: !54, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!227 = distinct !DILocation(line: 121, column: 5, scope: !222)
!228 = !DILocation(line: 80, column: 15, scope: !158, inlinedAt: !225)
!229 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !225, atomGroup: 2, atomRank: 2)
!230 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !225, atomGroup: 2, atomRank: 1)
!231 = !DILocation(line: 85, column: 24, scope: !162, inlinedAt: !225, atomGroup: 5, atomRank: 1)
!232 = !DILocation(line: 86, column: 9, scope: !162, inlinedAt: !225)
!233 = !DILocation(line: 90, column: 43, scope: !2, inlinedAt: !225)
!234 = !DILocation(line: 90, column: 37, scope: !2, inlinedAt: !225)
!235 = !DILocation(line: 90, column: 58, scope: !2, inlinedAt: !225)
!236 = !DILocation(line: 90, column: 52, scope: !2, inlinedAt: !225)
!237 = !DILocation(line: 90, column: 12, scope: !2, inlinedAt: !225, atomGroup: 7, atomRank: 2)
!238 = !DILocation(line: 0, scope: !186, inlinedAt: !239)
!239 = distinct !DILocation(line: 189, column: 5, scope: !226, inlinedAt: !227)
!240 = !DILocation(line: 100, column: 12, scope: !186, inlinedAt: !239)
!241 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !239, atomGroup: 42, atomRank: 1)
!242 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !239, atomGroup: 43, atomRank: 1)
!243 = !DILocation(line: 101, column: 9, scope: !194, inlinedAt: !239)
!244 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !239, atomGroup: 1, atomRank: 1)
!245 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !239, atomGroup: 2, atomRank: 1)
!246 = distinct !{!246, !247, !248}
!247 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !239)
!248 = !DILocation(line: 102, column: 5, scope: !186, inlinedAt: !239)
!249 = !DILocation(line: 122, column: 1, scope: !222, atomGroup: 1, atomRank: 1)
!250 = !DILocation(line: 0, scope: !53)
!251 = !DILocation(line: 132, column: 5, scope: !53)
!252 = !DILocation(line: 133, column: 18, scope: !53, atomGroup: 2, atomRank: 1)
!253 = !DILocation(line: 134, column: 5, scope: !53)
!254 = !DILocation(line: 137, column: 5, scope: !53)
!255 = !DILocation(line: 138, column: 17, scope: !53, atomGroup: 4, atomRank: 1)
!256 = !DILocation(line: 139, column: 18, scope: !53, atomGroup: 5, atomRank: 1)
!257 = !DILocation(line: 140, column: 17, scope: !53, atomGroup: 6, atomRank: 1)
!258 = !DILocation(line: 141, column: 15, scope: !53, atomGroup: 7, atomRank: 3)
!259 = !DILocation(line: 141, column: 15, scope: !53, atomGroup: 7, atomRank: 2)
!260 = !DILocation(line: 141, column: 13, scope: !53, atomGroup: 7, atomRank: 1)
!261 = !DILocation(line: 142, column: 5, scope: !53)
!262 = !DILocation(line: 144, column: 5, scope: !53)
!263 = !DILocation(line: 145, column: 5, scope: !53)
!264 = !DILocation(line: 64, column: 5, scope: !136, inlinedAt: !265)
!265 = distinct !DILocation(line: 146, column: 5, scope: !53)
!266 = !DILocation(line: 147, column: 5, scope: !53)
!267 = !DILocation(line: 160, column: 37, scope: !268)
!268 = distinct !DILexicalBlock(scope: !269, file: !3, line: 160, column: 17)
!269 = distinct !DILexicalBlock(scope: !270, file: !3, line: 159, column: 33)
!270 = distinct !DILexicalBlock(scope: !271, file: !3, line: 159, column: 9)
!271 = distinct !DILexicalBlock(scope: !53, file: !3, line: 153, column: 5)
!272 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 11, atomRank: 2)
!273 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 11, atomRank: 1)
!274 = !DILocation(line: 160, column: 81, scope: !268, atomGroup: 12, atomRank: 1)
!275 = !DILocation(line: 160, column: 52, scope: !268)
!276 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 56, atomRank: 2)
!277 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 56, atomRank: 1)
!278 = !DILocation(line: 160, column: 81, scope: !268, atomGroup: 57, atomRank: 1)
!279 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 61, atomRank: 2)
!280 = !DILocation(line: 160, column: 46, scope: !268, atomGroup: 61, atomRank: 1)
!281 = !DILocation(line: 160, column: 81, scope: !268, atomGroup: 62, atomRank: 1)
!282 = !DILocation(line: 163, column: 34, scope: !283)
!283 = distinct !DILexicalBlock(scope: !284, file: !3, line: 163, column: 17)
!284 = distinct !DILexicalBlock(scope: !285, file: !3, line: 162, column: 33)
!285 = distinct !DILexicalBlock(scope: !271, file: !3, line: 162, column: 9)
!286 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 18, atomRank: 2)
!287 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 18, atomRank: 1)
!288 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 19, atomRank: 1)
!289 = !DILocation(line: 163, column: 49, scope: !283)
!290 = !DILocation(line: 164, column: 34, scope: !291)
!291 = distinct !DILexicalBlock(scope: !284, file: !3, line: 164, column: 17)
!292 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 20, atomRank: 2)
!293 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 20, atomRank: 1)
!294 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 21, atomRank: 1)
!295 = !DILocation(line: 164, column: 50, scope: !291)
!296 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 66, atomRank: 2)
!297 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 66, atomRank: 1)
!298 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 67, atomRank: 1)
!299 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 68, atomRank: 2)
!300 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 68, atomRank: 1)
!301 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 69, atomRank: 1)
!302 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 73, atomRank: 2)
!303 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 73, atomRank: 1)
!304 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 74, atomRank: 1)
!305 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 75, atomRank: 2)
!306 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 75, atomRank: 1)
!307 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 76, atomRank: 1)
!308 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 80, atomRank: 2)
!309 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 80, atomRank: 1)
!310 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 81, atomRank: 1)
!311 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 82, atomRank: 2)
!312 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 82, atomRank: 1)
!313 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 83, atomRank: 1)
!314 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 87, atomRank: 2)
!315 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 87, atomRank: 1)
!316 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 88, atomRank: 1)
!317 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 89, atomRank: 2)
!318 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 89, atomRank: 1)
!319 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 90, atomRank: 1)
!320 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 94, atomRank: 2)
!321 = !DILocation(line: 163, column: 43, scope: !283, atomGroup: 94, atomRank: 1)
!322 = !DILocation(line: 163, column: 75, scope: !283, atomGroup: 95, atomRank: 1)
!323 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 96, atomRank: 2)
!324 = !DILocation(line: 164, column: 44, scope: !291, atomGroup: 96, atomRank: 1)
!325 = !DILocation(line: 164, column: 77, scope: !291, atomGroup: 97, atomRank: 1)
!326 = !DILocation(line: 171, column: 39, scope: !327)
!327 = distinct !DILexicalBlock(scope: !328, file: !3, line: 170, column: 37)
!328 = distinct !DILexicalBlock(scope: !53, file: !3, line: 170, column: 5)
!329 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 28, atomRank: 3)
!330 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 28, atomRank: 2)
!331 = !DILocation(line: 171, column: 20, scope: !327, atomGroup: 28, atomRank: 1)
!332 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 101, atomRank: 3)
!333 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 101, atomRank: 2)
!334 = !DILocation(line: 171, column: 20, scope: !327, atomGroup: 101, atomRank: 1)
!335 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 106, atomRank: 3)
!336 = !DILocation(line: 171, column: 22, scope: !327, atomGroup: 106, atomRank: 2)
!337 = !DILocation(line: 171, column: 20, scope: !327, atomGroup: 106, atomRank: 1)
!338 = !DILocation(line: 175, column: 43, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 174, column: 39)
!340 = distinct !DILexicalBlock(scope: !53, file: !3, line: 174, column: 5)
!341 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 36, atomRank: 3)
!342 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 36, atomRank: 2)
!343 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 36, atomRank: 1)
!344 = !DILocation(line: 176, column: 61, scope: !339)
!345 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 37, atomRank: 2)
!346 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 37, atomRank: 1)
!347 = !DILocation(line: 177, column: 49, scope: !339)
!348 = !DILocation(line: 177, column: 9, scope: !339)
!349 = !DILocation(line: 178, column: 33, scope: !339)
!350 = !DILocation(line: 178, column: 9, scope: !339)
!351 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 111, atomRank: 3)
!352 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 111, atomRank: 2)
!353 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 111, atomRank: 1)
!354 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 112, atomRank: 2)
!355 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 112, atomRank: 1)
!356 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 117, atomRank: 3)
!357 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 117, atomRank: 2)
!358 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 117, atomRank: 1)
!359 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 118, atomRank: 2)
!360 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 118, atomRank: 1)
!361 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 123, atomRank: 3)
!362 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 123, atomRank: 2)
!363 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 123, atomRank: 1)
!364 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 124, atomRank: 2)
!365 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 124, atomRank: 1)
!366 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 129, atomRank: 3)
!367 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 129, atomRank: 2)
!368 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 129, atomRank: 1)
!369 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 130, atomRank: 2)
!370 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 130, atomRank: 1)
!371 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 135, atomRank: 3)
!372 = !DILocation(line: 175, column: 24, scope: !339, atomGroup: 135, atomRank: 2)
!373 = !DILocation(line: 175, column: 22, scope: !339, atomGroup: 135, atomRank: 1)
!374 = !DILocation(line: 176, column: 24, scope: !339, atomGroup: 136, atomRank: 2)
!375 = !DILocation(line: 176, column: 22, scope: !339, atomGroup: 136, atomRank: 1)
!376 = !DILocation(line: 0, scope: !2, inlinedAt: !377)
!377 = distinct !DILocation(line: 181, column: 5, scope: !53)
!378 = !DILocation(line: 80, column: 15, scope: !158, inlinedAt: !377)
!379 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !377, atomGroup: 2, atomRank: 2)
!380 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !377, atomGroup: 2, atomRank: 1)
!381 = !DILocation(line: 85, column: 24, scope: !162, inlinedAt: !377, atomGroup: 5, atomRank: 1)
!382 = !DILocation(line: 86, column: 9, scope: !162, inlinedAt: !377)
!383 = !DILocation(line: 90, column: 43, scope: !2, inlinedAt: !377)
!384 = !DILocation(line: 90, column: 37, scope: !2, inlinedAt: !377)
!385 = !DILocation(line: 90, column: 58, scope: !2, inlinedAt: !377)
!386 = !DILocation(line: 90, column: 52, scope: !2, inlinedAt: !377)
!387 = !DILocation(line: 90, column: 12, scope: !2, inlinedAt: !377, atomGroup: 7, atomRank: 2)
!388 = !DILocation(line: 0, scope: !186, inlinedAt: !389)
!389 = distinct !DILocation(line: 182, column: 5, scope: !53)
!390 = !DILocation(line: 100, column: 12, scope: !186, inlinedAt: !389)
!391 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !389, atomGroup: 42, atomRank: 1)
!392 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !389, atomGroup: 43, atomRank: 1)
!393 = !DILocation(line: 101, column: 9, scope: !194, inlinedAt: !389)
!394 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !389, atomGroup: 1, atomRank: 1)
!395 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !389, atomGroup: 2, atomRank: 1)
!396 = distinct !{!396, !397, !398}
!397 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !389)
!398 = !DILocation(line: 102, column: 5, scope: !186, inlinedAt: !389)
!399 = !DILocalVariable(name: "queue", scope: !400, file: !3, line: 281, type: !417)
!400 = distinct !DISubprogram(name: "File_InitRequests", scope: !3, file: !3, line: 280, type: !54, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !401, keyInstructions: true)
!401 = !{!399, !402, !415, !416}
!402 = !DILocalVariable(name: "free", scope: !400, file: !3, line: 282, type: !403)
!403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !404, size: 32)
!404 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !28, line: 20, baseType: !405)
!405 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !28, line: 16, size: 96, elements: !406)
!406 = !{!407, !409, !410}
!407 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !405, file: !28, line: 17, baseType: !408, size: 32)
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !405, file: !28, line: 18, baseType: !408, size: 32, offset: 32)
!410 = !DIDerivedType(tag: DW_TAG_member, scope: !405, file: !28, line: 19, baseType: !411, size: 32, offset: 64)
!411 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !405, file: !28, line: 19, size: 32, elements: !412)
!412 = !{!413, !414}
!413 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !411, file: !28, line: 19, baseType: !6, size: 32)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !411, file: !28, line: 19, baseType: !408, size: 32)
!415 = !DILocalVariable(name: "req", scope: !400, file: !3, line: 283, type: !22)
!416 = !DILocalVariable(name: "i", scope: !400, file: !3, line: 284, type: !6)
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 32)
!418 = !DIDerivedType(tag: DW_TAG_typedef, name: "FileReqQueue", file: !13, line: 83, baseType: !419)
!419 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FileReqQueue", file: !13, line: 77, size: 6400, elements: !420)
!420 = !{!421, !422, !424, !425, !426}
!421 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !419, file: !13, line: 78, baseType: !6, size: 32)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "adxf", scope: !419, file: !13, line: 79, baseType: !423, size: 32, offset: 32)
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "ADXF", file: !13, line: 23, baseType: !38)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !419, file: !13, line: 80, baseType: !404, size: 96, offset: 64)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !419, file: !13, line: 81, baseType: !404, size: 96, offset: 160)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !419, file: !13, line: 82, baseType: !427, size: 6144, offset: 256)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 6144, elements: !428)
!428 = !{!429}
!429 = !DISubrange(count: 32)
!430 = !DILocation(line: 0, scope: !400, inlinedAt: !431)
!431 = distinct !DILocation(line: 183, column: 5, scope: !53)
!432 = !DILocation(line: 286, column: 5, scope: !400, inlinedAt: !431)
!433 = !DILocation(line: 287, column: 5, scope: !400, inlinedAt: !431)
!434 = !DILocation(line: 289, column: 5, scope: !400, inlinedAt: !431, atomGroup: 47, atomRank: 1)
!435 = !DILocation(line: 290, column: 14, scope: !436, inlinedAt: !431)
!436 = distinct !DILexicalBlock(scope: !437, file: !3, line: 289, column: 37)
!437 = distinct !DILexicalBlock(scope: !400, file: !3, line: 289, column: 5)
!438 = !DILocation(line: 290, column: 20, scope: !436, inlinedAt: !431, atomGroup: 7, atomRank: 1)
!439 = !DILocation(line: 291, column: 29, scope: !436, inlinedAt: !431)
!440 = !DILocation(line: 291, column: 9, scope: !436, inlinedAt: !431)
!441 = !DILocation(line: 289, column: 26, scope: !437, inlinedAt: !431, atomGroup: 8, atomRank: 2)
!442 = !DILocation(line: 289, column: 33, scope: !437, inlinedAt: !431, atomGroup: 9, atomRank: 2)
!443 = !DILocation(line: 289, column: 19, scope: !437, inlinedAt: !431, atomGroup: 5, atomRank: 1)
!444 = !DILocation(line: 289, column: 5, scope: !400, inlinedAt: !431, atomGroup: 6, atomRank: 1)
!445 = distinct !{!445, !446, !447}
!446 = !DILocation(line: 289, column: 5, scope: !400, inlinedAt: !431)
!447 = !DILocation(line: 292, column: 5, scope: !400, inlinedAt: !431)
!448 = !DILocation(line: 293, column: 18, scope: !400, inlinedAt: !431, atomGroup: 11, atomRank: 1)
!449 = !DILocation(line: 294, column: 17, scope: !400, inlinedAt: !431, atomGroup: 12, atomRank: 1)
!450 = !DILocation(line: 184, column: 1, scope: !53, atomGroup: 41, atomRank: 1)
!451 = !DILocation(line: 0, scope: !2, inlinedAt: !452)
!452 = distinct !DILocation(line: 188, column: 5, scope: !226)
!453 = !DILocation(line: 80, column: 15, scope: !158, inlinedAt: !452)
!454 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !452, atomGroup: 2, atomRank: 2)
!455 = !DILocation(line: 80, column: 20, scope: !158, inlinedAt: !452, atomGroup: 2, atomRank: 1)
!456 = !DILocation(line: 85, column: 24, scope: !162, inlinedAt: !452, atomGroup: 5, atomRank: 1)
!457 = !DILocation(line: 86, column: 9, scope: !162, inlinedAt: !452)
!458 = !DILocation(line: 90, column: 43, scope: !2, inlinedAt: !452)
!459 = !DILocation(line: 90, column: 37, scope: !2, inlinedAt: !452)
!460 = !DILocation(line: 90, column: 58, scope: !2, inlinedAt: !452)
!461 = !DILocation(line: 90, column: 52, scope: !2, inlinedAt: !452)
!462 = !DILocation(line: 90, column: 12, scope: !2, inlinedAt: !452, atomGroup: 7, atomRank: 2)
!463 = !DILocation(line: 0, scope: !186, inlinedAt: !464)
!464 = distinct !DILocation(line: 189, column: 5, scope: !226)
!465 = !DILocation(line: 100, column: 12, scope: !186, inlinedAt: !464)
!466 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !464, atomGroup: 42, atomRank: 1)
!467 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !464, atomGroup: 43, atomRank: 1)
!468 = !DILocation(line: 101, column: 9, scope: !194, inlinedAt: !464)
!469 = !DILocation(line: 100, column: 31, scope: !186, inlinedAt: !464, atomGroup: 1, atomRank: 1)
!470 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !464, atomGroup: 2, atomRank: 1)
!471 = distinct !{!471, !472, !473}
!472 = !DILocation(line: 100, column: 5, scope: !186, inlinedAt: !464)
!473 = !DILocation(line: 102, column: 5, scope: !186, inlinedAt: !464)
!474 = !DILocation(line: 190, column: 1, scope: !226, atomGroup: 1, atomRank: 1)
!475 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 6, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{!142, !142, !6, !39}
!478 = !DISubprogram(name: "ADXPS2_SetupDvdFs", scope: !3, file: !3, line: 16, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !481}
!481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!482 = !DISubprogram(name: "Heap_Alloc", scope: !483, file: !483, line: 23, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!484 = !DISubroutineType(types: !485)
!485 = !{!142, !6, !39, !6, !6}
!486 = !DISubprogram(name: "ADXPS2_LoadFcacheDvd", scope: !3, file: !3, line: 17, type: !487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubroutineType(types: !488)
!488 = !{null, !489}
!489 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!490 = !DISubprogram(name: "ADXPS2_SetupThrd", scope: !3, file: !3, line: 18, type: !491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = !DISubroutineType(types: !492)
!492 = !{null, !142, !6}
!493 = !DISubprogram(name: "ADXT_Init", scope: !3, file: !3, line: 31, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = !DISubprogram(name: "ADXERR_EntryErrFunc", scope: !3, file: !3, line: 21, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!495 = !DISubroutineType(types: !496)
!496 = !{null, !497, !142}
!497 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!498 = !DISubprogram(name: "ADXT_Create", scope: !3, file: !3, line: 32, type: !499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = !DISubroutineType(types: !500)
!500 = !{!95, !6, !142, !6}
!501 = !DISubprogram(name: "ADXT_SetReloadSct", scope: !3, file: !3, line: 33, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!502 = !DISubroutineType(types: !503)
!503 = !{null, !95, !6}
!504 = !DISubprogram(name: "ADXT_SetSvrFreq", scope: !3, file: !3, line: 34, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DILocation(line: 0, scope: !400)
!506 = !DILocation(line: 286, column: 5, scope: !400)
!507 = !DILocation(line: 287, column: 5, scope: !400)
!508 = !DILocation(line: 289, column: 5, scope: !400, atomGroup: 47, atomRank: 1)
!509 = !DILocation(line: 290, column: 14, scope: !436)
!510 = !DILocation(line: 290, column: 20, scope: !436, atomGroup: 7, atomRank: 1)
!511 = !DILocation(line: 291, column: 29, scope: !436)
!512 = !DILocation(line: 291, column: 9, scope: !436)
!513 = !DILocation(line: 289, column: 26, scope: !437, atomGroup: 8, atomRank: 2)
!514 = !DILocation(line: 289, column: 33, scope: !437, atomGroup: 9, atomRank: 2)
!515 = !DILocation(line: 289, column: 19, scope: !437, atomGroup: 5, atomRank: 1)
!516 = !DILocation(line: 289, column: 5, scope: !400, atomGroup: 6, atomRank: 1)
!517 = distinct !{!517, !518, !519}
!518 = !DILocation(line: 289, column: 5, scope: !400)
!519 = !DILocation(line: 292, column: 5, scope: !400)
!520 = !DILocation(line: 293, column: 18, scope: !400, atomGroup: 11, atomRank: 1)
!521 = !DILocation(line: 294, column: 17, scope: !400, atomGroup: 12, atomRank: 1)
!522 = !DILocation(line: 295, column: 1, scope: !400, atomGroup: 13, atomRank: 1)
!523 = distinct !DISubprogram(name: "File_Stub264D90", scope: !3, file: !3, line: 193, type: !54, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!524 = !DILocation(line: 194, column: 1, scope: !523, atomGroup: 1, atomRank: 1)
!525 = distinct !DISubprogram(name: "Vsync_Wait", scope: !3, file: !3, line: 197, type: !526, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !528, keyInstructions: true)
!526 = !DISubroutineType(types: !527)
!527 = !{null, !39}
!528 = !{!529, !530}
!529 = !DILocalVariable(name: "count", arg: 1, scope: !525, file: !3, line: 197, type: !39)
!530 = !DILocalVariable(name: "waited", scope: !525, file: !3, line: 198, type: !6)
!531 = !DILocation(line: 0, scope: !525)
!532 = !DILocation(line: 200, column: 12, scope: !525)
!533 = !DILocation(line: 200, column: 24, scope: !525, atomGroup: 141, atomRank: 1)
!534 = !DILocation(line: 200, column: 5, scope: !525, atomGroup: 142, atomRank: 1)
!535 = !DILocation(line: 201, column: 9, scope: !536)
!536 = distinct !DILexicalBlock(scope: !525, file: !3, line: 200, column: 37)
!537 = !DILocation(line: 200, column: 24, scope: !525, atomGroup: 2, atomRank: 1)
!538 = !DILocation(line: 200, column: 5, scope: !525, atomGroup: 3, atomRank: 1)
!539 = distinct !{!539, !540, !541}
!540 = !DILocation(line: 200, column: 5, scope: !525)
!541 = !DILocation(line: 203, column: 5, scope: !525)
!542 = !DILocation(line: 204, column: 21, scope: !543, atomGroup: 5, atomRank: 2)
!543 = distinct !DILexicalBlock(scope: !525, file: !3, line: 204, column: 9)
!544 = !DILocation(line: 204, column: 29, scope: !543, atomGroup: 5, atomRank: 1)
!545 = !DILocation(line: 205, column: 9, scope: !546)
!546 = distinct !DILexicalBlock(scope: !543, file: !3, line: 204, column: 41)
!547 = !DILocation(line: 206, column: 5, scope: !546)
!548 = !DILocation(line: 207, column: 17, scope: !525, atomGroup: 7, atomRank: 1)
!549 = !DILocation(line: 208, column: 1, scope: !525, atomGroup: 8, atomRank: 1)
!550 = !DISubprogram(name: "ADXM_WaitVsync", scope: !3, file: !3, line: 20, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = distinct !DISubprogram(name: "Disc_Identify", scope: !3, file: !3, line: 211, type: !121, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !552, keyInstructions: true)
!552 = !{!553, !559, !560}
!553 = !DILocalVariable(name: "file", scope: !551, file: !3, line: 212, type: !554)
!554 = !DICompositeType(tag: DW_TAG_array_type, baseType: !555, size: 288, elements: !557)
!555 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !556)
!556 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!557 = !{!558}
!558 = !DISubrange(count: 36)
!559 = !DILocalVariable(name: "result", scope: !551, file: !3, line: 213, type: !6)
!560 = !DILocalVariable(name: "i", scope: !551, file: !3, line: 214, type: !39)
!561 = distinct !DIAssignID()
!562 = !DILocation(line: 0, scope: !551)
!563 = !DILocation(line: 212, column: 5, scope: !551)
!564 = !DILocation(line: 216, column: 13, scope: !551, atomGroup: 1, atomRank: 2)
!565 = !DILocation(line: 216, column: 5, scope: !551, atomGroup: 1, atomRank: 1)
!566 = !DILocation(line: 229, column: 39, scope: !567)
!567 = distinct !DILexicalBlock(scope: !568, file: !3, line: 229, column: 17)
!568 = distinct !DILexicalBlock(scope: !569, file: !3, line: 228, column: 33)
!569 = distinct !DILexicalBlock(scope: !570, file: !3, line: 228, column: 9)
!570 = distinct !DILexicalBlock(scope: !571, file: !3, line: 227, column: 23)
!571 = distinct !DILexicalBlock(scope: !551, file: !3, line: 227, column: 9)
!572 = !DILocation(line: 229, column: 17, scope: !567)
!573 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 12, atomRank: 2)
!574 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 12, atomRank: 1)
!575 = !DILocation(line: 225, column: 9, scope: !576, atomGroup: 7, atomRank: 1)
!576 = distinct !DILexicalBlock(scope: !551, file: !3, line: 216, column: 37)
!577 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 146, atomRank: 2)
!578 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 146, atomRank: 1)
!579 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 150, atomRank: 2)
!580 = !DILocation(line: 229, column: 59, scope: !567, atomGroup: 150, atomRank: 1)
!581 = !DILocation(line: 236, column: 1, scope: !551)
!582 = !DILocation(line: 235, column: 5, scope: !551, atomGroup: 18, atomRank: 1)
!583 = !DISubprogram(name: "sceCdGetDiskTypeSafe", scope: !3, file: !3, line: 10, type: !121, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!584 = !DISubprogram(name: "sceCdSearchFile", scope: !3, file: !3, line: 12, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!585 = !DISubroutineType(types: !586)
!586 = !{!6, !142, !147}
!587 = distinct !DISubprogram(name: "Disc_GetDriveState", scope: !3, file: !3, line: 239, type: !121, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !588, keyInstructions: true)
!588 = !{!589}
!589 = !DILocalVariable(name: "state", scope: !587, file: !3, line: 240, type: !6)
!590 = !DILocation(line: 242, column: 13, scope: !587, atomGroup: 1, atomRank: 2)
!591 = !DILocation(line: 242, column: 5, scope: !587, atomGroup: 1, atomRank: 1)
!592 = !DILocation(line: 0, scope: !587)
!593 = !DILocation(line: 254, column: 9, scope: !594, atomGroup: 9, atomRank: 1)
!594 = distinct !DILexicalBlock(scope: !587, file: !3, line: 242, column: 28)
!595 = !DILocation(line: 257, column: 9, scope: !594, atomGroup: 11, atomRank: 1)
!596 = !DILocation(line: 260, column: 9, scope: !594, atomGroup: 13, atomRank: 1)
!597 = !DILocation(line: 264, column: 9, scope: !594, atomGroup: 15, atomRank: 1)
!598 = !DILocation(line: 267, column: 13, scope: !599)
!599 = distinct !DILexicalBlock(scope: !600, file: !3, line: 267, column: 13)
!600 = distinct !DILexicalBlock(scope: !601, file: !3, line: 266, column: 35)
!601 = distinct !DILexicalBlock(scope: !587, file: !3, line: 266, column: 9)
!602 = !DILocation(line: 267, column: 36, scope: !599, atomGroup: 18, atomRank: 2)
!603 = !DILocation(line: 267, column: 36, scope: !599, atomGroup: 18, atomRank: 1)
!604 = !DILocation(line: 271, column: 5, scope: !587, atomGroup: 21, atomRank: 1)
!605 = !DISubprogram(name: "sceCdStatus", scope: !3, file: !3, line: 11, type: !121, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = distinct !DISubprogram(name: "File_Stub264F70", scope: !3, file: !3, line: 275, type: !121, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!607 = !DILocation(line: 276, column: 5, scope: !606, atomGroup: 1, atomRank: 1)
!608 = !DISubprogram(name: "List_Init", scope: !28, file: !28, line: 37, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !611}
!611 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !404, size: 64)
!612 = !DISubprogram(name: "List_PushBack", scope: !28, file: !28, line: 42, type: !613, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!613 = !DISubroutineType(types: !614)
!614 = !{null, !611, !615}
!615 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!616 = distinct !DISubprogram(name: "File_LoadSyncEx", scope: !3, file: !3, line: 298, type: !617, scopeLine: 298, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !619, keyInstructions: true)
!617 = !DISubroutineType(types: !618)
!618 = !{!142, !6, !147, !142, !6}
!619 = !{!620, !621, !622, !623, !624, !625, !626}
!620 = !DILocalVariable(name: "id", arg: 1, scope: !616, file: !3, line: 298, type: !6)
!621 = !DILocalVariable(name: "name", arg: 2, scope: !616, file: !3, line: 298, type: !147)
!622 = !DILocalVariable(name: "buf", arg: 3, scope: !616, file: !3, line: 298, type: !142)
!623 = !DILocalVariable(name: "unused", arg: 4, scope: !616, file: !3, line: 298, type: !6)
!624 = !DILocalVariable(name: "adxf", scope: !616, file: !3, line: 299, type: !423)
!625 = !DILocalVariable(name: "sectors", scope: !616, file: !3, line: 300, type: !6)
!626 = !DILocalVariable(name: "dst", scope: !616, file: !3, line: 301, type: !38)
!627 = !DILocation(line: 0, scope: !616)
!628 = !DILocation(line: 303, column: 5, scope: !616)
!629 = !DILocation(line: 304, column: 16, scope: !630, atomGroup: 1, atomRank: 1)
!630 = distinct !DILexicalBlock(scope: !631, file: !3, line: 304, column: 13)
!631 = distinct !DILexicalBlock(scope: !616, file: !3, line: 303, column: 8)
!632 = !DILocalVariable(name: "id", arg: 1, scope: !633, file: !3, line: 506, type: !6)
!633 = distinct !DISubprogram(name: "File_OpenById", scope: !3, file: !3, line: 506, type: !634, scopeLine: 506, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !636, keyInstructions: true)
!634 = !DISubroutineType(types: !635)
!635 = !{!423, !6}
!636 = !{!632}
!637 = !DILocation(line: 0, scope: !633, inlinedAt: !638)
!638 = distinct !DILocation(line: 305, column: 20, scope: !639)
!639 = distinct !DILexicalBlock(scope: !630, file: !3, line: 304, column: 22)
!640 = !DILocation(line: 509, column: 33, scope: !641, inlinedAt: !638, atomGroup: 1, atomRank: 1)
!641 = distinct !DILexicalBlock(scope: !633, file: !3, line: 509, column: 9)
!642 = !DILocation(line: 510, column: 16, scope: !643, inlinedAt: !638, atomGroup: 2, atomRank: 2)
!643 = distinct !DILexicalBlock(scope: !641, file: !3, line: 509, column: 49)
!644 = !DILocation(line: 510, column: 9, scope: !643, inlinedAt: !638, atomGroup: 2, atomRank: 1)
!645 = !DILocation(line: 513, column: 12, scope: !633, inlinedAt: !638, atomGroup: 3, atomRank: 2)
!646 = !DILocation(line: 513, column: 5, scope: !633, inlinedAt: !638, atomGroup: 3, atomRank: 1)
!647 = !DILocation(line: 307, column: 20, scope: !648, atomGroup: 3, atomRank: 2)
!648 = distinct !DILexicalBlock(scope: !630, file: !3, line: 306, column: 16)
!649 = !DILocation(line: 0, scope: !630)
!650 = !DILocation(line: 309, column: 19, scope: !616, atomGroup: 4, atomRank: 1)
!651 = !DILocation(line: 309, column: 5, scope: !631, atomGroup: 5, atomRank: 1)
!652 = distinct !{!652, !628, !653}
!653 = !DILocation(line: 309, column: 23, scope: !616)
!654 = !DILocation(line: 311, column: 15, scope: !616, atomGroup: 6, atomRank: 2)
!655 = !DILocation(line: 313, column: 13, scope: !656, atomGroup: 8, atomRank: 2)
!656 = distinct !DILexicalBlock(scope: !616, file: !3, line: 313, column: 9)
!657 = !DILocation(line: 313, column: 13, scope: !656, atomGroup: 8, atomRank: 1)
!658 = !DILocation(line: 314, column: 34, scope: !659)
!659 = distinct !DILexicalBlock(scope: !656, file: !3, line: 313, column: 19)
!660 = !DILocation(line: 314, column: 15, scope: !659, atomGroup: 9, atomRank: 3)
!661 = !DILocation(line: 315, column: 5, scope: !659)
!662 = !DILocation(line: 316, column: 5, scope: !616)
!663 = !DILocation(line: 316, column: 12, scope: !616)
!664 = !DILocation(line: 316, column: 44, scope: !616, atomGroup: 10, atomRank: 1)
!665 = !DILocation(line: 316, column: 5, scope: !616, atomGroup: 11, atomRank: 1)
!666 = !DILocation(line: 319, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !616, file: !3, line: 318, column: 8)
!668 = !DILocation(line: 320, column: 14, scope: !616)
!669 = !DILocation(line: 320, column: 33, scope: !616, atomGroup: 12, atomRank: 1)
!670 = !DILocation(line: 320, column: 5, scope: !667, atomGroup: 13, atomRank: 1)
!671 = distinct !{!671, !672, !673}
!672 = !DILocation(line: 318, column: 5, scope: !616)
!673 = !DILocation(line: 320, column: 37, scope: !616)
!674 = !DILocation(line: 321, column: 5, scope: !616)
!675 = !DILocation(line: 323, column: 5, scope: !616, atomGroup: 16, atomRank: 1)
!676 = !DILocation(line: 0, scope: !633)
!677 = !DILocation(line: 509, column: 18, scope: !641)
!678 = !DILocation(line: 509, column: 33, scope: !641, atomGroup: 1, atomRank: 2)
!679 = !DILocation(line: 509, column: 33, scope: !641, atomGroup: 1, atomRank: 1)
!680 = !DILocation(line: 510, column: 33, scope: !643)
!681 = !DILocation(line: 510, column: 40, scope: !643)
!682 = !DILocation(line: 510, column: 51, scope: !643)
!683 = !DILocation(line: 510, column: 16, scope: !643, atomGroup: 2, atomRank: 2)
!684 = !DILocation(line: 510, column: 9, scope: !643, atomGroup: 2, atomRank: 1)
!685 = !DILocation(line: 513, column: 28, scope: !633, atomGroup: 4, atomRank: 2)
!686 = !DILocation(line: 513, column: 25, scope: !633, atomGroup: 4, atomRank: 1)
!687 = !DILocation(line: 514, column: 25, scope: !633, atomGroup: 5, atomRank: 1)
!688 = !DILocation(line: 513, column: 12, scope: !633, atomGroup: 3, atomRank: 2)
!689 = !DILocation(line: 513, column: 5, scope: !633, atomGroup: 3, atomRank: 1)
!690 = !DILocation(line: 515, column: 1, scope: !633, atomGroup: 7, atomRank: 1)
!691 = !DISubprogram(name: "ADXF_Open", scope: !3, file: !3, line: 24, type: !692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubroutineType(types: !693)
!693 = !{!423, !147, !142}
!694 = !DISubprogram(name: "ADXF_GetFsizeSct", scope: !3, file: !3, line: 29, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!695 = !DISubroutineType(types: !696)
!696 = !{!6, !423}
!697 = !DISubprogram(name: "ADXF_ReadNw", scope: !3, file: !3, line: 27, type: !698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!698 = !DISubroutineType(types: !699)
!699 = !{!6, !423, !6, !142}
!700 = !DISubprogram(name: "ADXF_GetStat", scope: !3, file: !3, line: 30, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubprogram(name: "ADXF_Close", scope: !3, file: !3, line: 26, type: !702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!702 = !DISubroutineType(types: !703)
!703 = !{null, !423}
!704 = distinct !DISubprogram(name: "File_IsBusy", scope: !3, file: !3, line: 327, type: !121, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!705 = !DILocation(line: 328, column: 21, scope: !704)
!706 = !DILocation(line: 328, column: 27, scope: !704, atomGroup: 1, atomRank: 3)
!707 = !DILocation(line: 328, column: 27, scope: !704, atomGroup: 1, atomRank: 2)
!708 = !DILocation(line: 328, column: 5, scope: !704, atomGroup: 1, atomRank: 1)
!709 = distinct !DISubprogram(name: "File_GetPendingCount", scope: !3, file: !3, line: 332, type: !121, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!710 = !DILocation(line: 333, column: 12, scope: !709, atomGroup: 1, atomRank: 2)
!711 = !DILocation(line: 333, column: 5, scope: !709, atomGroup: 1, atomRank: 1)
!712 = !DISubprogram(name: "List_GetCount", scope: !28, file: !28, line: 40, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubroutineType(types: !714)
!714 = !{!6, !611}
!715 = distinct !DISubprogram(name: "Port_FileKeepRequestBuffer", scope: !3, file: !3, line: 339, type: !716, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !718, keyInstructions: true)
!716 = !DISubroutineType(types: !717)
!717 = !{null, !142}
!718 = !{!719, !720}
!719 = !DILocalVariable(name: "buffer", arg: 1, scope: !715, file: !3, line: 339, type: !142)
!720 = !DILocalVariable(name: "req", scope: !715, file: !3, line: 340, type: !22)
!721 = !DILocation(line: 0, scope: !715)
!722 = !DILocation(line: 341, column: 16, scope: !723, atomGroup: 1, atomRank: 2)
!723 = distinct !DILexicalBlock(scope: !715, file: !3, line: 341, column: 9)
!724 = !DILocation(line: 341, column: 16, scope: !723, atomGroup: 1, atomRank: 1)
!725 = !DILocation(line: 342, column: 43, scope: !715, atomGroup: 3, atomRank: 3)
!726 = !DILocation(line: 342, column: 80, scope: !727, atomGroup: 155, atomRank: 1)
!727 = distinct !DILexicalBlock(scope: !715, file: !3, line: 342, column: 5)
!728 = !DILocation(line: 342, column: 5, scope: !715, atomGroup: 156, atomRank: 1)
!729 = !DILocation(line: 344, column: 18, scope: !730)
!730 = distinct !DILexicalBlock(scope: !731, file: !3, line: 344, column: 13)
!731 = distinct !DILexicalBlock(scope: !727, file: !3, line: 343, column: 69)
!732 = !DILocation(line: 344, column: 22, scope: !730, atomGroup: 6, atomRank: 2)
!733 = !DILocation(line: 344, column: 22, scope: !730, atomGroup: 6, atomRank: 1)
!734 = !DILocation(line: 344, column: 38, scope: !730)
!735 = !DILocation(line: 344, column: 44, scope: !730)
!736 = !DILocation(line: 344, column: 44, scope: !730, atomGroup: 7, atomRank: 2)
!737 = !DILocation(line: 344, column: 44, scope: !730, atomGroup: 7, atomRank: 1)
!738 = !DILocation(line: 344, column: 33, scope: !730)
!739 = !DILocation(line: 343, column: 43, scope: !727, atomGroup: 8, atomRank: 3)
!740 = !DILocation(line: 342, column: 80, scope: !727, atomGroup: 4, atomRank: 1)
!741 = !DILocation(line: 342, column: 5, scope: !715, atomGroup: 5, atomRank: 1)
!742 = distinct !{!742, !743, !744}
!743 = !DILocation(line: 342, column: 5, scope: !715)
!744 = !DILocation(line: 345, column: 5, scope: !715)
!745 = !DILocation(line: 346, column: 1, scope: !715, atomGroup: 10, atomRank: 1)
!746 = !DISubprogram(name: "List_GetHead", scope: !28, file: !28, line: 38, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubroutineType(types: !748)
!748 = !{!615, !611}
!749 = !DISubprogram(name: "List_GetNext", scope: !28, file: !28, line: 51, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubroutineType(types: !751)
!751 = !{!615, !615}
!752 = distinct !DISubprogram(name: "File_CancelRequests", scope: !3, file: !3, line: 350, type: !54, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !753, keyInstructions: true)
!753 = !{!754, !755}
!754 = !DILocalVariable(name: "queue", scope: !752, file: !3, line: 351, type: !417)
!755 = !DILocalVariable(name: "req", scope: !752, file: !3, line: 352, type: !22)
!756 = !DILocation(line: 0, scope: !752)
!757 = !DILocation(line: 328, column: 21, scope: !704, inlinedAt: !758)
!758 = distinct !DILocation(line: 354, column: 9, scope: !759)
!759 = distinct !DILexicalBlock(scope: !752, file: !3, line: 354, column: 9)
!760 = !DILocation(line: 328, column: 27, scope: !704, inlinedAt: !758, atomGroup: 1, atomRank: 3)
!761 = !DILocation(line: 354, column: 9, scope: !759, atomGroup: 2, atomRank: 1)
!762 = !DILocation(line: 355, column: 20, scope: !763)
!763 = distinct !DILexicalBlock(scope: !764, file: !3, line: 355, column: 13)
!764 = distinct !DILexicalBlock(scope: !759, file: !3, line: 354, column: 24)
!765 = !DILocation(line: 355, column: 25, scope: !763, atomGroup: 3, atomRank: 2)
!766 = !DILocation(line: 355, column: 25, scope: !763, atomGroup: 3, atomRank: 1)
!767 = !DILocation(line: 356, column: 13, scope: !768)
!768 = distinct !DILexicalBlock(scope: !763, file: !3, line: 355, column: 31)
!769 = !DILocation(line: 357, column: 31, scope: !768)
!770 = !DILocation(line: 357, column: 13, scope: !768)
!771 = !DILocation(line: 358, column: 9, scope: !768)
!772 = !DILocation(line: 359, column: 47, scope: !764, atomGroup: 4, atomRank: 3)
!773 = !DILocation(line: 359, scope: !764, atomGroup: 157, atomRank: 2)
!774 = !DILocation(line: 359, column: 82, scope: !775, atomGroup: 158, atomRank: 1)
!775 = distinct !DILexicalBlock(scope: !764, file: !3, line: 359, column: 9)
!776 = !DILocation(line: 359, column: 9, scope: !764, atomGroup: 159, atomRank: 1)
!777 = !DILocation(line: 360, column: 22, scope: !778)
!778 = distinct !DILexicalBlock(scope: !779, file: !3, line: 360, column: 17)
!779 = distinct !DILexicalBlock(scope: !775, file: !3, line: 359, column: 147)
!780 = !DILocation(line: 360, column: 28, scope: !778)
!781 = !DILocation(line: 360, column: 28, scope: !778, atomGroup: 7, atomRank: 2)
!782 = !DILocation(line: 360, column: 28, scope: !778, atomGroup: 7, atomRank: 1)
!783 = !DILocation(line: 361, column: 32, scope: !784)
!784 = distinct !DILexicalBlock(scope: !778, file: !3, line: 360, column: 36)
!785 = !DILocation(line: 361, column: 27, scope: !784)
!786 = !DILocation(line: 361, column: 17, scope: !784)
!787 = !DILocation(line: 362, column: 13, scope: !784)
!788 = !DILocation(line: 363, column: 24, scope: !779, atomGroup: 8, atomRank: 1)
!789 = !DILocation(line: 359, column: 121, scope: !775, atomGroup: 9, atomRank: 3)
!790 = !DILocation(line: 359, scope: !764, atomGroup: 4, atomRank: 2)
!791 = !DILocation(line: 359, column: 82, scope: !775, atomGroup: 5, atomRank: 1)
!792 = !DILocation(line: 359, column: 9, scope: !764, atomGroup: 6, atomRank: 1)
!793 = distinct !{!793, !794, !795}
!794 = !DILocation(line: 359, column: 9, scope: !764)
!795 = !DILocation(line: 364, column: 9, scope: !764)
!796 = !DILocation(line: 366, column: 18, scope: !752, atomGroup: 11, atomRank: 1)
!797 = !DILocation(line: 367, column: 17, scope: !752, atomGroup: 12, atomRank: 1)
!798 = !DILocation(line: 368, column: 5, scope: !752)
!799 = !DILocation(line: 369, column: 1, scope: !752, atomGroup: 13, atomRank: 1)
!800 = !DISubprogram(name: "ADXF_Stop", scope: !3, file: !3, line: 28, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!801 = !DISubprogram(name: "Heap_Free", scope: !483, file: !483, line: 24, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!802 = !DISubprogram(name: "List_AppendList", scope: !28, file: !28, line: 44, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{null, !611, !611}
!805 = distinct !DISubprogram(name: "File_Request", scope: !3, file: !3, line: 372, type: !806, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !808, keyInstructions: true)
!806 = !DISubroutineType(types: !807)
!807 = !{!142, !6, !142}
!808 = !{!809, !810, !811, !812, !813, !814, !815, !816}
!809 = !DILocalVariable(name: "id", arg: 1, scope: !805, file: !3, line: 372, type: !6)
!810 = !DILocalVariable(name: "buf", arg: 2, scope: !805, file: !3, line: 372, type: !142)
!811 = !DILocalVariable(name: "queue", scope: !805, file: !3, line: 373, type: !417)
!812 = !DILocalVariable(name: "flags", scope: !805, file: !3, line: 374, type: !6)
!813 = !DILocalVariable(name: "adxf", scope: !805, file: !3, line: 375, type: !423)
!814 = !DILocalVariable(name: "sectors", scope: !805, file: !3, line: 376, type: !6)
!815 = !DILocalVariable(name: "dst", scope: !805, file: !3, line: 377, type: !38)
!816 = !DILocalVariable(name: "req", scope: !805, file: !3, line: 378, type: !22)
!817 = !DILocation(line: 0, scope: !805)
!818 = !DILocation(line: 380, column: 5, scope: !805)
!819 = !DILocation(line: 0, scope: !633, inlinedAt: !820)
!820 = distinct !DILocation(line: 381, column: 16, scope: !821)
!821 = distinct !DILexicalBlock(scope: !805, file: !3, line: 380, column: 8)
!822 = !DILocation(line: 509, column: 33, scope: !641, inlinedAt: !820, atomGroup: 1, atomRank: 1)
!823 = !DILocation(line: 510, column: 16, scope: !643, inlinedAt: !820, atomGroup: 2, atomRank: 2)
!824 = !DILocation(line: 510, column: 9, scope: !643, inlinedAt: !820, atomGroup: 2, atomRank: 1)
!825 = !DILocation(line: 513, column: 12, scope: !633, inlinedAt: !820, atomGroup: 3, atomRank: 2)
!826 = !DILocation(line: 513, column: 5, scope: !633, inlinedAt: !820, atomGroup: 3, atomRank: 1)
!827 = !DILocation(line: 382, column: 19, scope: !805, atomGroup: 4, atomRank: 1)
!828 = !DILocation(line: 382, column: 5, scope: !821, atomGroup: 5, atomRank: 1)
!829 = distinct !{!829, !818, !830}
!830 = !DILocation(line: 382, column: 23, scope: !805)
!831 = !DILocation(line: 384, column: 15, scope: !805, atomGroup: 6, atomRank: 2)
!832 = !DILocation(line: 386, column: 13, scope: !833, atomGroup: 8, atomRank: 2)
!833 = distinct !DILexicalBlock(scope: !805, file: !3, line: 386, column: 9)
!834 = !DILocation(line: 386, column: 13, scope: !833, atomGroup: 8, atomRank: 1)
!835 = !DILocation(line: 387, column: 34, scope: !836)
!836 = distinct !DILexicalBlock(scope: !833, file: !3, line: 386, column: 19)
!837 = !DILocation(line: 387, column: 15, scope: !836, atomGroup: 9, atomRank: 3)
!838 = !DILocation(line: 389, column: 5, scope: !836)
!839 = !DILocation(line: 390, column: 5, scope: !805)
!840 = !DILocation(line: 392, column: 38, scope: !805, atomGroup: 11, atomRank: 3)
!841 = !DILocation(line: 392, column: 11, scope: !805, atomGroup: 11, atomRank: 2)
!842 = !DILocation(line: 393, column: 10, scope: !805)
!843 = !DILocation(line: 393, column: 16, scope: !805, atomGroup: 12, atomRank: 1)
!844 = !DILocation(line: 394, column: 10, scope: !805)
!845 = !DILocation(line: 394, column: 13, scope: !805, atomGroup: 13, atomRank: 1)
!846 = !DILocation(line: 395, column: 10, scope: !805)
!847 = !DILocation(line: 395, column: 18, scope: !805, atomGroup: 14, atomRank: 1)
!848 = !DILocation(line: 396, column: 10, scope: !805)
!849 = !DILocation(line: 396, column: 14, scope: !805, atomGroup: 15, atomRank: 1)
!850 = !DILocation(line: 397, column: 5, scope: !805)
!851 = !DILocation(line: 399, column: 5, scope: !805, atomGroup: 18, atomRank: 1)
!852 = !DISubprogram(name: "List_PopFront", scope: !28, file: !28, line: 48, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = distinct !DISubprogram(name: "File_GetSize", scope: !3, file: !3, line: 458, type: !4, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !854, keyInstructions: true)
!854 = !{!855, !856, !857}
!855 = !DILocalVariable(name: "id", arg: 1, scope: !853, file: !3, line: 458, type: !6)
!856 = !DILocalVariable(name: "adxf", scope: !853, file: !3, line: 459, type: !423)
!857 = !DILocalVariable(name: "sectors", scope: !853, file: !3, line: 460, type: !6)
!858 = !DILocation(line: 0, scope: !853)
!859 = !DILocation(line: 462, column: 5, scope: !853)
!860 = !DILocation(line: 0, scope: !633, inlinedAt: !861)
!861 = distinct !DILocation(line: 463, column: 16, scope: !862)
!862 = distinct !DILexicalBlock(scope: !853, file: !3, line: 462, column: 8)
!863 = !DILocation(line: 509, column: 33, scope: !641, inlinedAt: !861, atomGroup: 1, atomRank: 1)
!864 = !DILocation(line: 510, column: 16, scope: !643, inlinedAt: !861, atomGroup: 2, atomRank: 2)
!865 = !DILocation(line: 510, column: 9, scope: !643, inlinedAt: !861, atomGroup: 2, atomRank: 1)
!866 = !DILocation(line: 513, column: 12, scope: !633, inlinedAt: !861, atomGroup: 3, atomRank: 2)
!867 = !DILocation(line: 513, column: 5, scope: !633, inlinedAt: !861, atomGroup: 3, atomRank: 1)
!868 = !DILocation(line: 464, column: 19, scope: !853, atomGroup: 2, atomRank: 1)
!869 = !DILocation(line: 464, column: 5, scope: !862, atomGroup: 3, atomRank: 1)
!870 = distinct !{!870, !859, !871}
!871 = !DILocation(line: 464, column: 23, scope: !853)
!872 = !DILocation(line: 465, column: 15, scope: !853, atomGroup: 4, atomRank: 2)
!873 = !DILocation(line: 466, column: 5, scope: !853)
!874 = !DILocation(line: 467, column: 20, scope: !853, atomGroup: 6, atomRank: 2)
!875 = !DILocation(line: 467, column: 5, scope: !853, atomGroup: 6, atomRank: 1)
!876 = distinct !DISubprogram(name: "File_LoadSyncByName", scope: !3, file: !3, line: 471, type: !877, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !879, keyInstructions: true)
!877 = !DISubroutineType(types: !878)
!878 = !{!142, !147, !142, !6}
!879 = !{!880, !881, !882}
!880 = !DILocalVariable(name: "name", arg: 1, scope: !876, file: !3, line: 471, type: !147)
!881 = !DILocalVariable(name: "buf", arg: 2, scope: !876, file: !3, line: 471, type: !142)
!882 = !DILocalVariable(name: "unused", arg: 3, scope: !876, file: !3, line: 471, type: !6)
!883 = !DILocation(line: 0, scope: !876)
!884 = !DILocation(line: 472, column: 12, scope: !876, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 472, column: 5, scope: !876, atomGroup: 1, atomRank: 1)
!886 = distinct !DISubprogram(name: "File_LoadSync", scope: !3, file: !3, line: 476, type: !887, scopeLine: 476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !889, keyInstructions: true)
!887 = !DISubroutineType(types: !888)
!888 = !{!142, !6, !142, !6}
!889 = !{!890, !891, !892}
!890 = !DILocalVariable(name: "id", arg: 1, scope: !886, file: !3, line: 476, type: !6)
!891 = !DILocalVariable(name: "buf", arg: 2, scope: !886, file: !3, line: 476, type: !142)
!892 = !DILocalVariable(name: "unused", arg: 3, scope: !886, file: !3, line: 476, type: !6)
!893 = !DILocation(line: 0, scope: !886)
!894 = !DILocation(line: 477, column: 12, scope: !886, atomGroup: 1, atomRank: 2)
!895 = !DILocation(line: 477, column: 5, scope: !886, atomGroup: 1, atomRank: 1)
!896 = distinct !DISubprogram(name: "File_UpdateRequests", scope: !3, file: !3, line: 484, type: !121, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !897, keyInstructions: true)
!897 = !{!898, !899, !900, !905, !906}
!898 = !DILocalVariable(name: "ch", scope: !896, file: !3, line: 487, type: !8)
!899 = !DILocalVariable(name: "i", scope: !896, file: !3, line: 487, type: !8)
!900 = !DILocalVariable(name: "state", scope: !901, file: !3, line: 490, type: !8)
!901 = distinct !DILexicalBlock(scope: !902, file: !3, line: 489, column: 20)
!902 = distinct !DILexicalBlock(scope: !903, file: !3, line: 489, column: 3)
!903 = distinct !DILexicalBlock(scope: !904, file: !3, line: 488, column: 42)
!904 = distinct !DILexicalBlock(scope: !896, file: !3, line: 488, column: 5)
!905 = !DILocalVariable(name: "count", scope: !901, file: !3, line: 490, type: !8)
!906 = !DILocalVariable(name: "done", scope: !901, file: !3, line: 491, type: !8)
!907 = !DILocation(line: 487, column: 9, scope: !896, atomGroup: 1, atomRank: 2)
!908 = !DILocation(line: 0, scope: !896)
!909 = !DILocation(line: 488, column: 5, scope: !904)
!910 = !DILocation(line: 488, column: 5, scope: !904, atomGroup: 2, atomRank: 2)
!911 = !DILocation(line: 488, column: 23, scope: !904, atomGroup: 2, atomRank: 1)
!912 = !DILocation(line: 490, column: 23, scope: !901, atomGroup: 8, atomRank: 2)
!913 = !DILocation(line: 0, scope: !901)
!914 = !DILocation(line: 333, column: 12, scope: !709, inlinedAt: !915, atomGroup: 319, atomRank: 2)
!915 = distinct !DILocation(line: 490, column: 35, scope: !901)
!916 = !DILocation(line: 491, column: 13, scope: !901, atomGroup: 320, atomRank: 2)
!917 = !DILocation(line: 492, column: 7, scope: !918, atomGroup: 321, atomRank: 2)
!918 = distinct !DILexicalBlock(scope: !901, file: !3, line: 492, column: 7)
!919 = !DILocation(line: 492, column: 7, scope: !918, atomGroup: 321, atomRank: 1)
!920 = !DILocation(line: 493, column: 23, scope: !921)
!921 = distinct !DILexicalBlock(scope: !901, file: !3, line: 493, column: 7)
!922 = !DILocation(line: 493, column: 12, scope: !921, atomGroup: 13, atomRank: 2)
!923 = !DILocation(line: 493, column: 28, scope: !921, atomGroup: 13, atomRank: 1)
!924 = !DILocation(line: 333, column: 12, scope: !709, inlinedAt: !925, atomGroup: 1, atomRank: 2)
!925 = distinct !DILocation(line: 493, column: 37, scope: !921)
!926 = !DILocation(line: 493, column: 35, scope: !921, atomGroup: 14, atomRank: 2)
!927 = !DILocation(line: 493, column: 28, scope: !921, atomGroup: 14, atomRank: 1)
!928 = !DILocation(line: 489, column: 12, scope: !902, atomGroup: 6, atomRank: 1)
!929 = !DILocation(line: 489, column: 3, scope: !903, atomGroup: 7, atomRank: 1)
!930 = !DILocation(line: 333, column: 12, scope: !709, inlinedAt: !915, atomGroup: 1, atomRank: 2)
!931 = !DILocation(line: 491, column: 13, scope: !901, atomGroup: 10, atomRank: 2)
!932 = !DILocation(line: 492, column: 7, scope: !918, atomGroup: 11, atomRank: 2)
!933 = !DILocation(line: 492, column: 7, scope: !918, atomGroup: 11, atomRank: 1)
!934 = distinct !{!934, !935, !936}
!935 = !DILocation(line: 489, column: 3, scope: !903)
!936 = !DILocation(line: 494, column: 3, scope: !903)
!937 = !DILocation(line: 498, column: 9, scope: !896, atomGroup: 19, atomRank: 2)
!938 = !DILocation(line: 498, column: 2, scope: !896, atomGroup: 19, atomRank: 1)
!939 = !DILocation(line: 499, column: 1, scope: !896, atomGroup: 20, atomRank: 1)
!940 = !DISubprogram(name: "Port_StoryChapter", scope: !3, file: !3, line: 486, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubroutineType(types: !942)
!942 = !{!8}
!943 = !DISubprogram(name: "Port_StoryActive", scope: !3, file: !3, line: 486, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!944 = distinct !DISubprogram(name: "File_UpdateRequestsOnce", scope: !3, file: !3, line: 403, type: !121, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !945, keyInstructions: true)
!945 = !{!946, !947, !948, !949, !950, !951}
!946 = !DILocalVariable(name: "queue", scope: !944, file: !3, line: 404, type: !417)
!947 = !DILocalVariable(name: "done", scope: !944, file: !3, line: 405, type: !6)
!948 = !DILocalVariable(name: "pending", scope: !944, file: !3, line: 406, type: !403)
!949 = !DILocalVariable(name: "req", scope: !944, file: !3, line: 407, type: !22)
!950 = !DILocalVariable(name: "entry", scope: !944, file: !3, line: 408, type: !22)
!951 = !DILocalVariable(name: "i", scope: !944, file: !3, line: 409, type: !6)
!952 = !DILocation(line: 0, scope: !944)
!953 = !DILocation(line: 333, column: 12, scope: !709, inlinedAt: !954, atomGroup: 1, atomRank: 2)
!954 = distinct !DILocation(line: 411, column: 9, scope: !955)
!955 = distinct !DILexicalBlock(scope: !944, file: !3, line: 411, column: 9)
!956 = !DILocation(line: 411, column: 32, scope: !955, atomGroup: 3, atomRank: 2)
!957 = !DILocation(line: 411, column: 32, scope: !955, atomGroup: 3, atomRank: 1)
!958 = !DILocation(line: 415, column: 38, scope: !944, atomGroup: 6, atomRank: 3)
!959 = !DILocation(line: 415, column: 11, scope: !944, atomGroup: 6, atomRank: 2)
!960 = !DILocation(line: 416, column: 20, scope: !944, atomGroup: 7, atomRank: 2)
!961 = !DILocation(line: 416, column: 5, scope: !944, atomGroup: 7, atomRank: 1)
!962 = !DILocation(line: 418, column: 22, scope: !963, atomGroup: 8, atomRank: 1)
!963 = distinct !DILexicalBlock(scope: !944, file: !3, line: 416, column: 27)
!964 = !DILocation(line: 421, column: 26, scope: !965)
!965 = distinct !DILexicalBlock(scope: !966, file: !3, line: 420, column: 43)
!966 = distinct !DILexicalBlock(scope: !963, file: !3, line: 420, column: 9)
!967 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 13, atomRank: 2)
!968 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 13, atomRank: 1)
!969 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 162, atomRank: 2)
!970 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 162, atomRank: 1)
!971 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 167, atomRank: 2)
!972 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 167, atomRank: 1)
!973 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 172, atomRank: 2)
!974 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 172, atomRank: 1)
!975 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 177, atomRank: 2)
!976 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 177, atomRank: 1)
!977 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 182, atomRank: 2)
!978 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 182, atomRank: 1)
!979 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 187, atomRank: 2)
!980 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 187, atomRank: 1)
!981 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 192, atomRank: 2)
!982 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 192, atomRank: 1)
!983 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 197, atomRank: 2)
!984 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 197, atomRank: 1)
!985 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 202, atomRank: 2)
!986 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 202, atomRank: 1)
!987 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 207, atomRank: 2)
!988 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 207, atomRank: 1)
!989 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 212, atomRank: 2)
!990 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 212, atomRank: 1)
!991 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 217, atomRank: 2)
!992 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 217, atomRank: 1)
!993 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 222, atomRank: 2)
!994 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 222, atomRank: 1)
!995 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 227, atomRank: 2)
!996 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 227, atomRank: 1)
!997 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 232, atomRank: 2)
!998 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 232, atomRank: 1)
!999 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 237, atomRank: 2)
!1000 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 237, atomRank: 1)
!1001 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 242, atomRank: 2)
!1002 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 242, atomRank: 1)
!1003 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 247, atomRank: 2)
!1004 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 247, atomRank: 1)
!1005 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 252, atomRank: 2)
!1006 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 252, atomRank: 1)
!1007 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 257, atomRank: 2)
!1008 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 257, atomRank: 1)
!1009 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 262, atomRank: 2)
!1010 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 262, atomRank: 1)
!1011 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 267, atomRank: 2)
!1012 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 267, atomRank: 1)
!1013 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 272, atomRank: 2)
!1014 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 272, atomRank: 1)
!1015 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 277, atomRank: 2)
!1016 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 277, atomRank: 1)
!1017 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 282, atomRank: 2)
!1018 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 282, atomRank: 1)
!1019 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 287, atomRank: 2)
!1020 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 287, atomRank: 1)
!1021 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 292, atomRank: 2)
!1022 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 292, atomRank: 1)
!1023 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 297, atomRank: 2)
!1024 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 297, atomRank: 1)
!1025 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 302, atomRank: 2)
!1026 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 302, atomRank: 1)
!1027 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 307, atomRank: 2)
!1028 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 307, atomRank: 1)
!1029 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 312, atomRank: 2)
!1030 = !DILocation(line: 421, column: 26, scope: !965, atomGroup: 312, atomRank: 1)
!1031 = !DILocation(line: 425, column: 42, scope: !963)
!1032 = !DILocation(line: 0, scope: !633, inlinedAt: !1033)
!1033 = distinct !DILocation(line: 425, column: 23, scope: !963)
!1034 = !DILocation(line: 509, column: 18, scope: !641, inlinedAt: !1033)
!1035 = !DILocation(line: 509, column: 33, scope: !641, inlinedAt: !1033, atomGroup: 1, atomRank: 2)
!1036 = !DILocation(line: 509, column: 33, scope: !641, inlinedAt: !1033, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 510, column: 33, scope: !643, inlinedAt: !1033)
!1038 = !DILocation(line: 510, column: 40, scope: !643, inlinedAt: !1033)
!1039 = !DILocation(line: 510, column: 51, scope: !643, inlinedAt: !1033)
!1040 = !DILocation(line: 510, column: 16, scope: !643, inlinedAt: !1033, atomGroup: 2, atomRank: 2)
!1041 = !DILocation(line: 510, column: 9, scope: !643, inlinedAt: !1033, atomGroup: 2, atomRank: 1)
!1042 = !DILocation(line: 513, column: 28, scope: !633, inlinedAt: !1033, atomGroup: 4, atomRank: 2)
!1043 = !DILocation(line: 513, column: 25, scope: !633, inlinedAt: !1033, atomGroup: 4, atomRank: 1)
!1044 = !DILocation(line: 514, column: 25, scope: !633, inlinedAt: !1033, atomGroup: 5, atomRank: 1)
!1045 = !DILocation(line: 513, column: 12, scope: !633, inlinedAt: !1033, atomGroup: 3, atomRank: 2)
!1046 = !DILocation(line: 513, column: 5, scope: !633, inlinedAt: !1033, atomGroup: 3, atomRank: 1)
!1047 = !DILocation(line: 425, column: 21, scope: !963, atomGroup: 17, atomRank: 1)
!1048 = !DILocation(line: 426, column: 25, scope: !1049, atomGroup: 18, atomRank: 2)
!1049 = distinct !DILexicalBlock(scope: !963, file: !3, line: 426, column: 13)
!1050 = !DILocation(line: 426, column: 25, scope: !1049, atomGroup: 18, atomRank: 1)
!1051 = !DILocation(line: 431, column: 32, scope: !1052)
!1052 = distinct !DILexicalBlock(scope: !963, file: !3, line: 431, column: 13)
!1053 = !DILocation(line: 431, column: 43, scope: !1052)
!1054 = !DILocation(line: 431, column: 57, scope: !1052)
!1055 = !DILocation(line: 431, column: 52, scope: !1052)
!1056 = !DILocation(line: 431, column: 13, scope: !1052)
!1057 = !DILocation(line: 431, column: 70, scope: !1052)
!1058 = !DILocation(line: 431, column: 62, scope: !1052, atomGroup: 21, atomRank: 2)
!1059 = !DILocation(line: 431, column: 62, scope: !1052, atomGroup: 21, atomRank: 1)
!1060 = !DILocation(line: 436, column: 33, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !963, file: !3, line: 436, column: 13)
!1062 = !DILocation(line: 436, column: 13, scope: !1061)
!1063 = !DILocation(line: 436, column: 39, scope: !1061, atomGroup: 24, atomRank: 2)
!1064 = !DILocation(line: 436, column: 39, scope: !1061, atomGroup: 24, atomRank: 1)
!1065 = !DILocation(line: 437, column: 31, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1061, file: !3, line: 436, column: 45)
!1067 = !DILocation(line: 437, column: 13, scope: !1066)
!1068 = !DILocation(line: 438, column: 25, scope: !1066, atomGroup: 25, atomRank: 1)
!1069 = !DILocation(line: 440, column: 9, scope: !1066)
!1070 = !DILocation(line: 443, column: 14, scope: !963)
!1071 = !DILocation(line: 443, column: 20, scope: !963)
!1072 = !DILocation(line: 443, column: 20, scope: !963, atomGroup: 28, atomRank: 2)
!1073 = !DILocation(line: 443, column: 20, scope: !963, atomGroup: 28, atomRank: 1)
!1074 = !DILocation(line: 444, column: 9, scope: !963)
!1075 = !DILocation(line: 445, column: 9, scope: !963)
!1076 = !DILocation(line: 333, column: 12, scope: !709, inlinedAt: !1077, atomGroup: 1, atomRank: 2)
!1077 = distinct !DILocation(line: 446, column: 13, scope: !1078)
!1078 = distinct !DILexicalBlock(scope: !963, file: !3, line: 446, column: 13)
!1079 = !DILocation(line: 446, column: 36, scope: !1078, atomGroup: 29, atomRank: 2)
!1080 = !DILocation(line: 0, scope: !963)
!1081 = !DILocation(line: 455, column: 1, scope: !944, atomGroup: 35, atomRank: 1)
!1082 = distinct !DISubprogram(name: "File_GetRequestQueue", scope: !3, file: !3, line: 501, type: !1083, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!1085}
!1085 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 64)
!1086 = !DILocation(line: 502, column: 5, scope: !1082, atomGroup: 1, atomRank: 1)
!1087 = !DISubprogram(name: "ADXF_OpenAfs", scope: !3, file: !3, line: 25, type: !1088, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!423, !6, !6}
!1090 = distinct !DISubprogram(name: "File_StartAdxById", scope: !3, file: !3, line: 518, type: !502, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1091, keyInstructions: true)
!1091 = !{!1092, !1093}
!1092 = !DILocalVariable(name: "adxt", arg: 1, scope: !1090, file: !3, line: 518, type: !95)
!1093 = !DILocalVariable(name: "id", arg: 2, scope: !1090, file: !3, line: 518, type: !6)
!1094 = !DILocation(line: 0, scope: !1090)
!1095 = !DILocation(line: 519, column: 28, scope: !1090, atomGroup: 1, atomRank: 2)
!1096 = !DILocation(line: 519, column: 25, scope: !1090, atomGroup: 1, atomRank: 1)
!1097 = !DILocation(line: 520, column: 19, scope: !1090, atomGroup: 2, atomRank: 1)
!1098 = !DILocation(line: 519, column: 5, scope: !1090)
!1099 = !DILocation(line: 521, column: 1, scope: !1090, atomGroup: 4, atomRank: 1)
!1100 = !DISubprogram(name: "ADXT_StartAfs", scope: !3, file: !3, line: 35, type: !1101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{null, !95, !6, !6}
!1103 = !DISubprogram(name: "List_Remove", scope: !28, file: !28, line: 47, type: !1104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1104 = !DISubroutineType(types: !1105)
!1105 = !{!615, !611, !615}
