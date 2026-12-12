; ModuleID = '/tmp/bt3/src/sys/snd.c'
source_filename = "/tmp/bt3/src/sys/snd.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.SndRpcBuf = type { [98 x i32] }
%struct.SndCmd = type { i8, i8, i16, i8, i8, i8, i8, i32 }
%struct.SndBank = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i8, [19 x i8] }

@gSndRpc = external local_unnamed_addr global i32, align 4
@gSndRpcBuf = external global %union.SndRpcBuf, align 4
@gSndSerial = external local_unnamed_addr global i16, align 2
@gSndBankVolume = external local_unnamed_addr global [8 x i32], align 16
@gSaveData = external local_unnamed_addr global i32, align 4
@gSndMgr = external local_unnamed_addr global i32, align 4
@gPortSeSilent = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !0

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Snd_RpcCall(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !73 {
    #dbg_value(i32 %0, !77, !DIExpression(), !80)
    #dbg_value(ptr %1, !78, !DIExpression(), !80)
    #dbg_value(i32 %2, !79, !DIExpression(), !80)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !81
  %4 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !82
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !83
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !84
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !85
  %8 = tail call i32 @sceSifCallRpc(ptr noundef %6, i32 noundef %0, i32 noundef 0, ptr noundef %1, i32 noundef %2, ptr noundef %7, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !86
  %9 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !87
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !88
  ret i32 %10, !dbg !89
}

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local void @FlushCache(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !93 dso_local i32 @sceSifCallRpc(ptr noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Snd_RpcIsBusy() local_unnamed_addr #0 !dbg !111 {
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !114
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !115
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !116
  %4 = tail call i32 @func_002B4AF0(ptr noundef %3) #11, !dbg !117
  ret i32 %4, !dbg !118
}

; Function Attrs: noimplicitfloat
declare !dbg !119 dso_local i32 @func_002B4AF0(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcInit() local_unnamed_addr #0 !dbg !122 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 492, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !127
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !128
  store ptr addrspace(271) %2, ptr @gSndRpc, align 4, !dbg !129
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 492) #11, !dbg !130
  tail call void @sceSifInitRpc(i32 noundef 0) #11, !dbg !131
  %4 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !132
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !134
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !135
  %7 = tail call i32 @sceSifBindRpc(ptr noundef %6, i32 noundef 33554436, i32 noundef 0) #11, !dbg !136
  %8 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !137
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 100, !dbg !139
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !139
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !140
  br i1 %11, label %12, label %21, !dbg !141

12:                                               ; preds = %0, %12
  %13 = phi ptr addrspace(271) [ %17, %12 ], [ %8, %0 ], !dbg !132
    #dbg_value(i32 poison, !126, !DIExpression(), !142)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !134
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !135
  %16 = tail call i32 @sceSifBindRpc(ptr noundef %15, i32 noundef 33554436, i32 noundef 0) #11, !dbg !136
  %17 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !137
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 100, !dbg !139
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !139
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !143
  br i1 %20, label %12, label %21, !dbg !144

21:                                               ; preds = %12, %0
    #dbg_value(i32 0, !77, !DIExpression(), !145)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !145)
    #dbg_value(i32 4, !79, !DIExpression(), !145)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !147
  %22 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !148
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 64, !dbg !149
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !150
  %25 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !151
  %26 = tail call i32 @sceSifCallRpc(ptr noundef %24, i32 noundef 0, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %25, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !152
  ret void, !dbg !153
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !154 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !158 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !161 dso_local void @sceSifInitRpc(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !162 dso_local i32 @sceSifBindRpc(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcTerm() local_unnamed_addr #0 !dbg !165 {
    #dbg_value(i32 1, !77, !DIExpression(), !166)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !166)
    #dbg_value(i32 4, !79, !DIExpression(), !166)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !168
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !169
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !170
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !171
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !172
  %5 = tail call i32 @sceSifCallRpc(ptr noundef %3, i32 noundef 1, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %4, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !173
  ret void, !dbg !174
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcReset() local_unnamed_addr #0 !dbg !175 {
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !176
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 104, !dbg !177
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !178
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 388) #11, !dbg !179
    #dbg_value(i32 2, !77, !DIExpression(), !180)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !180)
    #dbg_value(i32 4, !79, !DIExpression(), !180)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !182
  %5 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !183
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !184
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !185
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !186
  %9 = tail call i32 @sceSifCallRpc(ptr noundef %7, i32 noundef 2, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %8, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !187
  ret void, !dbg !188
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcSetBank(i32 noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !189 {
    #dbg_value(i32 %0, !193, !DIExpression(), !197)
    #dbg_value(i32 %1, !194, !DIExpression(), !197)
    #dbg_value(ptr %2, !195, !DIExpression(), !197)
    #dbg_value(ptr %3, !196, !DIExpression(), !197)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !198
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !199
  %5 = ptrtoint ptr %2 to i64, !dbg !200
  %6 = trunc i64 %5 to i32, !dbg !200
  store i32 %6, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 8), align 4, !dbg !201
  %7 = ptrtoint ptr %3 to i64, !dbg !202
  %8 = trunc i64 %7 to i32, !dbg !202
  store i32 %8, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 12), align 4, !dbg !203
    #dbg_value(i32 3, !77, !DIExpression(), !204)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !204)
    #dbg_value(i32 16, !79, !DIExpression(), !204)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !206
  %9 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !207
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !208
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !209
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !210
  %13 = tail call i32 @sceSifCallRpc(ptr noundef %11, i32 noundef 3, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 16, ptr noundef %12, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !211
  ret void, !dbg !212
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcFreeBank(i32 noundef %0) local_unnamed_addr #0 !dbg !213 {
    #dbg_value(i32 %0, !215, !DIExpression(), !216)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !217
    #dbg_value(i32 4, !77, !DIExpression(), !218)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !218)
    #dbg_value(i32 4, !79, !DIExpression(), !218)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !220
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !221
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !222
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !223
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !224
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 4, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !225
  ret void, !dbg !226
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -1, 65536) i32 @Snd_QueuePlay(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #3 !dbg !227 {
    #dbg_value(i32 %0, !231, !DIExpression(), !250)
    #dbg_value(i32 %1, !232, !DIExpression(), !250)
    #dbg_value(i32 %2, !233, !DIExpression(), !250)
    #dbg_value(i32 %3, !234, !DIExpression(), !250)
    #dbg_value(i32 %4, !235, !DIExpression(), !250)
    #dbg_value(i32 %5, !236, !DIExpression(), !250)
  %7 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !251
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 104, !dbg !253
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !254
  %10 = icmp ugt i32 %9, 31, !dbg !255
  %11 = icmp ugt i32 %1, 255
  %12 = or i1 %11, %10, !dbg !256
  %13 = or i32 %3, %2, !dbg !256
  %14 = icmp ugt i32 %13, 127, !dbg !256
  %15 = or i1 %14, %12, !dbg !256
  %16 = add i32 %4, -1201
  %17 = icmp ult i32 %16, -2401
  %18 = or i1 %17, %15, !dbg !256
  br i1 %18, label %43, label %19, !dbg !256

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 108, !dbg !257
  %21 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %20, i32 %9, !dbg !258
    #dbg_value(ptr addrspace(271) %21, !237, !DIExpression(), !250)
  %22 = trunc i32 %5 to i8, !dbg !259
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1, !dbg !260
  store i8 %22, ptr addrspace(271) %23, align 1, !dbg !261
  %24 = trunc i32 %0 to i8, !dbg !262
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !263
  store i8 %24, ptr addrspace(271) %25, align 4, !dbg !264
  %26 = trunc nuw i32 %1 to i8, !dbg !265
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 5, !dbg !266
  store i8 %26, ptr addrspace(271) %27, align 1, !dbg !267
  %28 = trunc nuw nsw i32 %2 to i8, !dbg !268
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 6, !dbg !269
  store i8 %28, ptr addrspace(271) %29, align 2, !dbg !270
  %30 = trunc nuw nsw i32 %3 to i8, !dbg !271
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 7, !dbg !272
  store i8 %30, ptr addrspace(271) %31, align 1, !dbg !273
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !274
  store i32 %4, ptr addrspace(271) %32, align 4, !dbg !275
  store i8 0, ptr addrspace(271) %21, align 4, !dbg !276
  %33 = load i16, ptr @gSndSerial, align 2, !dbg !277
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !278
  store i16 %33, ptr addrspace(271) %34, align 2, !dbg !279
  %35 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !280
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 104, !dbg !281
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !282
  %38 = add i32 %37, 1, !dbg !283
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !284
  %39 = load i16, ptr @gSndSerial, align 2, !dbg !285
  %40 = add i16 %39, 1, !dbg !286
  store i16 %40, ptr @gSndSerial, align 2, !dbg !287
  %41 = load i16, ptr addrspace(271) %34, align 2, !dbg !288
  %42 = zext i16 %41 to i32, !dbg !289
  br label %43, !dbg !290

43:                                               ; preds = %6, %19
  %44 = phi i32 [ %42, %19 ], [ -1, %6 ], !dbg !250
  ret i32 %44, !dbg !291
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Snd_QueueStopId(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !292 {
    #dbg_value(i32 %0, !296, !DIExpression(), !299)
    #dbg_value(i32 %1, !297, !DIExpression(), !299)
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !300
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !302
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !303
  %6 = icmp ult i32 %5, 32, !dbg !304
  %7 = icmp ult i32 %1, 256
  %8 = and i1 %7, %6, !dbg !305
  br i1 %8, label %9, label %20, !dbg !305

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !306
  %11 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %10, i32 %5, !dbg !310
    #dbg_value(ptr addrspace(271) %11, !298, !DIExpression(), !299)
  store i8 1, ptr addrspace(271) %11, align 4, !dbg !311
  %12 = trunc i32 %0 to i8, !dbg !312
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !313
  store i8 %12, ptr addrspace(271) %13, align 4, !dbg !314
  %14 = trunc nuw i32 %1 to i8, !dbg !315
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5, !dbg !316
  store i8 %14, ptr addrspace(271) %15, align 1, !dbg !317
  %16 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !318
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 104, !dbg !319
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !320
  %19 = add i32 %18, 1, !dbg !321
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !322
  br label %20, !dbg !323

20:                                               ; preds = %9, %2
  ret void, !dbg !324
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Snd_QueueStopHandle(i32 noundef %0) local_unnamed_addr #3 !dbg !325 {
    #dbg_value(i32 %0, !327, !DIExpression(), !329)
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !330
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !332
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !333
  %5 = icmp ult i32 %4, 32, !dbg !334
  %6 = icmp sgt i32 %0, -1
  %7 = and i1 %6, %5, !dbg !335
  br i1 %7, label %8, label %17, !dbg !335

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 108, !dbg !336
  %10 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %9, i32 %4, !dbg !340
    #dbg_value(ptr addrspace(271) %10, !328, !DIExpression(), !329)
  store i8 2, ptr addrspace(271) %10, align 4, !dbg !341
  %11 = trunc i32 %0 to i16, !dbg !342
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2, !dbg !343
  store i16 %11, ptr addrspace(271) %12, align 2, !dbg !344
  %13 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !345
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 104, !dbg !346
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !347
  %16 = add i32 %15, 1, !dbg !348
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !349
  br label %17, !dbg !350

17:                                               ; preds = %8, %1
  ret void, !dbg !351
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcCmdB(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !352 {
    #dbg_value(i32 %0, !356, !DIExpression(), !358)
    #dbg_value(i32 %1, !357, !DIExpression(), !358)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !359
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !360
    #dbg_value(i32 11, !77, !DIExpression(), !361)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !361)
    #dbg_value(i32 8, !79, !DIExpression(), !361)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !363
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !364
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !365
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !366
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !367
  %7 = tail call i32 @sceSifCallRpc(ptr noundef %5, i32 noundef 11, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %6, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !368
  ret void, !dbg !369
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcCmdC(i32 noundef %0) local_unnamed_addr #0 !dbg !370 {
    #dbg_value(i32 %0, !372, !DIExpression(), !373)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !374
    #dbg_value(i32 12, !77, !DIExpression(), !375)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !375)
    #dbg_value(i32 4, !79, !DIExpression(), !375)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !377
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !378
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !379
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !380
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !381
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 12, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !382
  ret void, !dbg !383
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcFlush() local_unnamed_addr #0 !dbg !384 {
    #dbg_value(i32 9, !77, !DIExpression(), !385)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !385)
    #dbg_value(i32 4, !79, !DIExpression(), !385)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !387
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !388
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !389
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !390
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !391
  %5 = tail call i32 @sceSifCallRpc(ptr noundef %3, i32 noundef 9, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %4, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !392
  %6 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !393
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !394
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !396
  %9 = icmp eq i32 %8, 0, !dbg !397
  br i1 %9, label %19, label %10, !dbg !398

10:                                               ; preds = %0
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !399
  %11 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !401
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 104, !dbg !402
  %p32fix.1 = addrspacecast ptr addrspace(271) %12 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(388) @gSndRpcBuf, ptr noundef nonnull align 4 dereferenceable(388) %p32fix.1, i64 388, i1 false), !dbg !403
    #dbg_value(i32 13, !77, !DIExpression(), !404)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !404)
    #dbg_value(i32 388, !79, !DIExpression(), !404)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !406
  %13 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !407
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !408
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !409
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !410
  %17 = tail call i32 @sceSifCallRpc(ptr noundef %15, i32 noundef 13, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 388, ptr noundef %16, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !411
  %18 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !412
  br label %19, !dbg !413

19:                                               ; preds = %10, %0
  %20 = phi ptr addrspace(271) [ %18, %10 ], [ %6, %0 ], !dbg !412
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 104, !dbg !414
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !415
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 388) #11, !dbg !416
  ret void, !dbg !417
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcSetMono(i32 noundef %0) local_unnamed_addr #0 !dbg !418 {
    #dbg_value(i32 %0, !420, !DIExpression(), !421)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !422
    #dbg_value(i32 5, !77, !DIExpression(), !423)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !423)
    #dbg_value(i32 4, !79, !DIExpression(), !423)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !425
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !426
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !427
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !428
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !429
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 5, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !430
  ret void, !dbg !431
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcSetPause(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !432 {
    #dbg_value(i32 %0, !434, !DIExpression(), !436)
    #dbg_value(i32 %1, !435, !DIExpression(), !436)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !437
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !438
    #dbg_value(i32 6, !77, !DIExpression(), !439)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !439)
    #dbg_value(i32 8, !79, !DIExpression(), !439)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !441
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !442
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !443
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !444
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !445
  %7 = tail call i32 @sceSifCallRpc(ptr noundef %5, i32 noundef 6, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %6, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !446
  ret void, !dbg !447
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcStopBank(i32 noundef %0) local_unnamed_addr #0 !dbg !448 {
    #dbg_value(i32 %0, !450, !DIExpression(), !451)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !452
    #dbg_value(i32 10, !77, !DIExpression(), !453)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !453)
    #dbg_value(i32 4, !79, !DIExpression(), !453)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !455
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !456
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !457
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !458
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !459
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 10, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !460
  ret void, !dbg !461
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcSetVolume(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !462 {
    #dbg_value(i32 %0, !464, !DIExpression(), !466)
    #dbg_value(i32 %1, !465, !DIExpression(), !466)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !467
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !468
    #dbg_value(i32 7, !77, !DIExpression(), !469)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !469)
    #dbg_value(i32 8, !79, !DIExpression(), !469)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !471
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !472
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !473
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !474
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !475
  %7 = tail call i32 @sceSifCallRpc(ptr noundef %5, i32 noundef 7, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %6, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !476
  ret void, !dbg !477
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcCmd8(i32 noundef %0) local_unnamed_addr #0 !dbg !478 {
    #dbg_value(i32 %0, !480, !DIExpression(), !481)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !482
    #dbg_value(i32 8, !77, !DIExpression(), !483)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !483)
    #dbg_value(i32 4, !79, !DIExpression(), !483)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !485
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !486
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !487
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !488
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !489
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 8, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !490
  ret void, !dbg !491
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SpuTransfer(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !492 {
    #dbg_value(ptr %0, !496, !DIExpression(), !499)
    #dbg_value(i32 %1, !497, !DIExpression(), !499)
    #dbg_value(i32 %2, !498, !DIExpression(), !499)
  %4 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 32976, i32 noundef 1, i64 noundef 0, ptr noundef %0, i32 noundef %1, i32 noundef %2) #11, !dbg !500
  ret void, !dbg !501
}

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local i32 @func_002967C0(i32 noundef, i32 noundef, ...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Snd_SpuTransferWait() local_unnamed_addr #0 !dbg !505 {
  %1 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i32 noundef 1) #11, !dbg !506
  ret i32 %1, !dbg !507
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Snd_SpuTransferCheck() local_unnamed_addr #0 !dbg !508 {
  %1 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i64 noundef 0) #11, !dbg !509
  ret i32 %1, !dbg !510
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcCmdE() local_unnamed_addr #0 !dbg !511 {
    #dbg_value(i32 14, !77, !DIExpression(), !512)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !512)
    #dbg_value(i32 4, !79, !DIExpression(), !512)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !514
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !515
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !516
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !517
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !518
  %5 = tail call i32 @sceSifCallRpc(ptr noundef %3, i32 noundef 14, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %4, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !519
  ret void, !dbg !520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_RpcSetFighters(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !521 {
    #dbg_value(i32 %0, !526, !DIExpression(), !529)
    #dbg_value(ptr %1, !527, !DIExpression(), !529)
  %3 = trunc i32 %0 to i16, !dbg !530
  store i16 %3, ptr @gSndRpcBuf, align 4, !dbg !531
    #dbg_value(i32 0, !528, !DIExpression(), !529)
  %4 = icmp sgt i32 %0, 0, !dbg !532
  br i1 %4, label %5, label %51, !dbg !534

5:                                                ; preds = %2
  %6 = zext nneg i32 %0 to i64, !dbg !535
  %7 = and i64 %6, 3, !dbg !536
  %8 = icmp ult i32 %0, 4, !dbg !536
  br i1 %8, label %38, label %9, !dbg !536

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483644, !dbg !536
  br label %11, !dbg !536

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %32, %11 ]
  %13 = phi i64 [ 0, %9 ], [ %34, %11 ]
    #dbg_value(i64 %12, !528, !DIExpression(), !529)
  %14 = getelementptr inbounds nuw i32, ptr %1, i64 %12, !dbg !537
  %15 = load i32, ptr %14, align 4, !dbg !539
  %16 = trunc i32 %15 to i16, !dbg !540
  %17 = or disjoint i64 %12, 1, !dbg !541
  %18 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %17, !dbg !542
  store i16 %16, ptr %18, align 2, !dbg !543
    #dbg_value(i64 %17, !528, !DIExpression(), !529)
  %19 = getelementptr inbounds nuw i32, ptr %1, i64 %17, !dbg !537
  %20 = load i32, ptr %19, align 4, !dbg !544
  %21 = trunc i32 %20 to i16, !dbg !545
  %22 = or disjoint i64 %12, 2, !dbg !541
  %23 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %22, !dbg !542
  store i16 %21, ptr %23, align 4, !dbg !546
    #dbg_value(i64 %22, !528, !DIExpression(), !529)
  %24 = getelementptr inbounds nuw i32, ptr %1, i64 %22, !dbg !537
  %25 = load i32, ptr %24, align 4, !dbg !547
  %26 = trunc i32 %25 to i16, !dbg !548
  %27 = or disjoint i64 %12, 3, !dbg !541
  %28 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %27, !dbg !542
  store i16 %26, ptr %28, align 2, !dbg !549
    #dbg_value(i64 %27, !528, !DIExpression(), !529)
  %29 = getelementptr inbounds nuw i32, ptr %1, i64 %27, !dbg !537
  %30 = load i32, ptr %29, align 4, !dbg !550
  %31 = trunc i32 %30 to i16, !dbg !551
  %32 = add nuw nsw i64 %12, 4, !dbg !541
  %33 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %32, !dbg !542
  store i16 %31, ptr %33, align 4, !dbg !552
    #dbg_value(i64 %32, !528, !DIExpression(), !529)
  %34 = add i64 %13, 4, !dbg !553
  %35 = icmp eq i64 %34, %10, !dbg !553
  br i1 %35, label %36, label %11, !dbg !553, !llvm.loop !554

36:                                               ; preds = %11
  %37 = icmp eq i64 %7, 0, !dbg !536
  br i1 %37, label %51, label %38, !dbg !536

38:                                               ; preds = %36, %5
  %39 = phi i64 [ 0, %5 ], [ %32, %36 ]
  %40 = icmp ne i64 %7, 0, !dbg !556
  tail call void @llvm.assume(i1 %40), !dbg !556
  br label %41, !dbg !556

41:                                               ; preds = %41, %38
  %42 = phi i64 [ %39, %38 ], [ %47, %41 ]
  %43 = phi i64 [ 0, %38 ], [ %49, %41 ]
    #dbg_value(i64 %42, !528, !DIExpression(), !529)
  %44 = getelementptr inbounds nuw i32, ptr %1, i64 %42, !dbg !537
  %45 = load i32, ptr %44, align 4, !dbg !557
  %46 = trunc i32 %45 to i16, !dbg !558
  %47 = add nuw nsw i64 %42, 1, !dbg !541
  %48 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %47, !dbg !542
  store i16 %46, ptr %48, align 2, !dbg !559
    #dbg_value(i64 %47, !528, !DIExpression(), !529)
  %49 = add i64 %43, 1, !dbg !560
  %50 = icmp eq i64 %49, %7, !dbg !560
  br i1 %50, label %51, label %41, !dbg !560, !llvm.loop !561

51:                                               ; preds = %36, %41, %2
    #dbg_value(i32 15, !77, !DIExpression(), !563)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !563)
    #dbg_value(i32 24, !79, !DIExpression(), !563)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !565
  %52 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !566
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 64, !dbg !567
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !568
  %55 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !569
  %56 = tail call i32 @sceSifCallRpc(ptr noundef %54, i32 noundef 15, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 24, ptr noundef %55, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !570
  ret void, !dbg !571
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 8) i32 @Snd_BankIndex(i32 noundef %0) local_unnamed_addr #5 !dbg !572 {
    #dbg_value(i32 %0, !576, !DIExpression(), !579)
    #dbg_value(i32 0, !577, !DIExpression(), !579)
    #dbg_value(i32 0, !578, !DIExpression(), !579)
    #dbg_value(i32 0, !578, !DIExpression(), !579)
  %2 = and i32 %0, 1, !dbg !580
  %3 = icmp eq i32 %2, 0, !dbg !584
  br i1 %3, label %4, label %26, !dbg !585

4:                                                ; preds = %1
    #dbg_value(i32 1, !578, !DIExpression(), !579)
  %5 = and i32 %0, 2, !dbg !580
  %6 = icmp eq i32 %5, 0, !dbg !586
  br i1 %6, label %7, label %26, !dbg !587

7:                                                ; preds = %4
    #dbg_value(i32 2, !578, !DIExpression(), !579)
  %8 = and i32 %0, 4, !dbg !580
  %9 = icmp eq i32 %8, 0, !dbg !588
  br i1 %9, label %10, label %26, !dbg !589

10:                                               ; preds = %7
    #dbg_value(i32 3, !578, !DIExpression(), !579)
  %11 = and i32 %0, 8, !dbg !580
  %12 = icmp eq i32 %11, 0, !dbg !590
  br i1 %12, label %13, label %26, !dbg !591

13:                                               ; preds = %10
    #dbg_value(i32 4, !578, !DIExpression(), !579)
  %14 = and i32 %0, 16, !dbg !580
  %15 = icmp eq i32 %14, 0, !dbg !592
  br i1 %15, label %16, label %26, !dbg !593

16:                                               ; preds = %13
    #dbg_value(i32 5, !578, !DIExpression(), !579)
  %17 = and i32 %0, 32, !dbg !580
  %18 = icmp eq i32 %17, 0, !dbg !594
  br i1 %18, label %19, label %26, !dbg !595

19:                                               ; preds = %16
    #dbg_value(i32 6, !578, !DIExpression(), !579)
  %20 = and i32 %0, 64, !dbg !580
  %21 = icmp eq i32 %20, 0, !dbg !596
  br i1 %21, label %22, label %26, !dbg !597

22:                                               ; preds = %19
    #dbg_value(i32 7, !578, !DIExpression(), !579)
  %23 = and i32 %0, 128, !dbg !580
  %24 = icmp eq i32 %23, 0, !dbg !598
  %25 = select i1 %24, i32 0, i32 7, !dbg !599
  br label %26, !dbg !599

26:                                               ; preds = %22, %19, %16, %13, %10, %7, %4, %1
  %27 = phi i32 [ 4, %13 ], [ 0, %1 ], [ 1, %4 ], [ %25, %22 ], [ 2, %7 ], [ 5, %16 ], [ 3, %10 ], [ 6, %19 ], !dbg !579
    #dbg_value(i32 %27, !577, !DIExpression(), !579)
  ret i32 %27, !dbg !600
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 128) i32 @Snd_ScaleVolume(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !601 {
    #dbg_value(i32 %0, !605, !DIExpression(), !607)
    #dbg_value(i32 %1, !606, !DIExpression(), !607)
  %3 = sext i32 %0 to i64, !dbg !608
  %4 = getelementptr inbounds i32, ptr @gSndBankVolume, i64 %3, !dbg !608
  %5 = load i32, ptr %4, align 4, !dbg !608
  %6 = mul nsw i32 %5, %1, !dbg !609
    #dbg_value(i32 %6, !606, !DIExpression(), !607)
  %7 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !610
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5804, !dbg !611
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !611
  %10 = mul nsw i32 %6, %9, !dbg !612
    #dbg_value(i32 %10, !606, !DIExpression(), !607)
  %11 = sdiv i32 %10, 1152, !dbg !613
    #dbg_value(i32 %11, !606, !DIExpression(), !607)
    #dbg_value(i32 poison, !606, !DIExpression(), !607)
  %12 = tail call i32 @llvm.smax.i32(i32 %11, i32 0), !dbg !614
  %13 = tail call i32 @llvm.umin.i32(i32 %12, i32 127), !dbg !614
    #dbg_value(i32 %13, !606, !DIExpression(), !607)
  ret i32 %13, !dbg !616
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 128) i32 @Snd_ScalePan(i32 noundef %0) local_unnamed_addr #5 !dbg !617 {
    #dbg_value(i32 %0, !621, !DIExpression(), !623)
    #dbg_value(i32 %0, !622, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !623)
    #dbg_value(i32 poison, !622, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !623)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 -64), !dbg !624
  %3 = tail call i32 @llvm.smin.i32(i32 %2, i32 63), !dbg !624
  %4 = add nsw i32 %3, 64, !dbg !624
    #dbg_value(i32 %4, !622, !DIExpression(), !623)
  ret i32 %4, !dbg !626
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -1200, 1201) i32 @Snd_ScalePitch(i32 noundef %0) local_unnamed_addr #5 !dbg !627 {
    #dbg_value(i32 %0, !629, !DIExpression(), !631)
  %2 = sitofp i32 %0 to float, !dbg !632
  %3 = fmul float %2, 1.875000e+01, !dbg !633
  %4 = fptosi float %3 to i32, !dbg !634
    #dbg_value(i32 %4, !630, !DIExpression(), !631)
    #dbg_value(i32 poison, !630, !DIExpression(), !631)
  %5 = tail call i32 @llvm.smax.i32(i32 %4, i32 -1200), !dbg !635
  %6 = tail call i32 @llvm.smin.i32(i32 %5, i32 1200), !dbg !635
    #dbg_value(i32 %6, !630, !DIExpression(), !631)
  ret i32 %6, !dbg !637
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SetupBank(ptr noundef captures(none) initializes((12, 36), (56, 57)) %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !638 {
  %5 = alloca [128 x i8], align 16, !DIAssignID !679
    #dbg_value(ptr %0, !674, !DIExpression(), !680)
    #dbg_value(i32 %1, !675, !DIExpression(), !680)
    #dbg_value(ptr %2, !676, !DIExpression(), !680)
    #dbg_value(i32 %3, !677, !DIExpression(), !680)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !681
  %7 = load i32, ptr %6, align 4, !dbg !681
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !682
  %9 = load i32, ptr %8, align 4, !dbg !682
  %10 = sub i32 %7, %9, !dbg !683
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !684
  store i32 %10, ptr %11, align 4, !dbg !685
  %12 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !686
  %13 = load i32, ptr %8, align 4, !dbg !687
  %14 = lshr i32 %13, 2, !dbg !688
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %14, !dbg !689
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !690
  store ptr addrspace(271) %15, ptr %16, align 4, !dbg !691
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !692
  %18 = load i32, ptr %17, align 4, !dbg !692
  %19 = load i32, ptr %6, align 4, !dbg !693
  %20 = sub i32 %18, %19, !dbg !694
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !695
  store i32 %20, ptr %21, align 4, !dbg !696
  %22 = load i32, ptr %6, align 4, !dbg !697
  %23 = lshr i32 %22, 2, !dbg !698
  %24 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %23, !dbg !699
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !700
  store ptr addrspace(271) %24, ptr %25, align 4, !dbg !701
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !702
  %27 = load i32, ptr %26, align 4, !dbg !702
  %28 = load i32, ptr %17, align 4, !dbg !703
  %29 = sub i32 %27, %28, !dbg !704
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !705
  store i32 %29, ptr %30, align 4, !dbg !706
  %31 = load i32, ptr %17, align 4, !dbg !707
  %32 = lshr i32 %31, 2, !dbg !708
  %33 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %32, !dbg !709
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !710
  store ptr addrspace(271) %33, ptr %34, align 4, !dbg !711
  %35 = icmp eq i32 %3, 0, !dbg !712
  br i1 %35, label %72, label %36, !dbg !714

36:                                               ; preds = %4
  %37 = load i32, ptr %6, align 4, !dbg !715
  %38 = load i32, ptr %8, align 4, !dbg !717
  %39 = sub i32 %37, %38, !dbg !718
    #dbg_value(i32 %39, !678, !DIExpression(), !680)
  switch i32 %1, label %48 [
    i32 16, label %40
    i32 32, label %40
    i32 8, label %41
  ], !dbg !719

40:                                               ; preds = %36, %36
    #dbg_value(i32 585728, !678, !DIExpression(), !680)
  br label %48, !dbg !720

41:                                               ; preds = %36
    #dbg_value(i32 79872, !678, !DIExpression(), !680)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !722
  store i32 79872, ptr %42, align 4, !dbg !723
  %43 = tail call i32 @SpuHeap_Alloc(i32 noundef 79872) #11, !dbg !724
  store i32 %43, ptr %0, align 4, !dbg !725
    #dbg_value(i32 2048, !678, !DIExpression(), !680)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !726
  store i32 2048, ptr %44, align 4, !dbg !727
  %45 = tail call ptr @IopHeap_Alloc(i32 noundef 2048) #11, !dbg !728
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !729
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !730
  store ptr addrspace(271) %46, ptr %47, align 4, !dbg !731
    #dbg_value(!DIArgList(i32 poison, i32 poison), !678, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !680)
  br label %65, !dbg !732

48:                                               ; preds = %36, %40
  %49 = phi i32 [ %39, %36 ], [ 585728, %40 ], !dbg !733
    #dbg_value(i32 %49, !678, !DIExpression(), !680)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !722
  store i32 %49, ptr %50, align 4, !dbg !734
  %51 = tail call i32 @SpuHeap_Alloc(i32 noundef %49) #11, !dbg !735
  store i32 %51, ptr %0, align 4, !dbg !736
  %52 = load i32, ptr %17, align 4, !dbg !737
  %53 = load i32, ptr %6, align 4, !dbg !738
  %54 = sub i32 %52, %53, !dbg !739
    #dbg_value(i32 %54, !678, !DIExpression(), !680)
  switch i32 %1, label %56 [
    i32 16, label %55
    i32 32, label %55
  ], !dbg !740

55:                                               ; preds = %48, %48
    #dbg_value(i32 4096, !678, !DIExpression(), !680)
  br label %56, !dbg !741

56:                                               ; preds = %48, %55
  %57 = phi i32 [ %54, %48 ], [ 4096, %55 ], !dbg !733
    #dbg_value(i32 %57, !678, !DIExpression(), !680)
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !726
  store i32 %57, ptr %58, align 4, !dbg !743
  %59 = tail call ptr @IopHeap_Alloc(i32 noundef %57) #11, !dbg !744
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !745
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !730
  store ptr addrspace(271) %60, ptr %61, align 4, !dbg !746
  %62 = load i32, ptr %26, align 4, !dbg !747
  %63 = load i32, ptr %17, align 4, !dbg !748
  %64 = sub i32 %62, %63, !dbg !749
    #dbg_value(i32 %64, !678, !DIExpression(), !680)
  switch i32 %1, label %66 [
    i32 16, label %65
    i32 32, label %65
  ], !dbg !732

65:                                               ; preds = %41, %56, %56
    #dbg_value(i32 2048, !678, !DIExpression(), !680)
  br label %66, !dbg !750

66:                                               ; preds = %56, %65
  %67 = phi i32 [ %64, %56 ], [ 2048, %65 ], !dbg !733
    #dbg_value(i32 %67, !678, !DIExpression(), !680)
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !752
  store i32 %67, ptr %68, align 4, !dbg !753
  %69 = tail call ptr @IopHeap_Alloc(i32 noundef %67) #11, !dbg !754
  %70 = addrspacecast ptr %69 to ptr addrspace(271), !dbg !755
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !756
  store ptr addrspace(271) %70, ptr %71, align 4, !dbg !757
  br label %72, !dbg !758

72:                                               ; preds = %66, %4
    #dbg_value(ptr %2, !759, !DIExpression(), !764)
  %73 = load i32, ptr %6, align 4, !dbg !766
  %74 = lshr i32 %73, 2, !dbg !767
  %75 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %74, !dbg !768
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !769
    #dbg_value(ptr %76, !770, !DIExpression(), !777)
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 48, !dbg !779
  %78 = load i32, ptr %77, align 4, !dbg !779
  %79 = lshr i32 %78, 2, !dbg !780
  %80 = zext nneg i32 %79 to i64, !dbg !781
  %81 = getelementptr inbounds nuw i32, ptr %76, i64 %80, !dbg !782
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 12, !dbg !783
  %83 = load i32, ptr %82, align 4, !dbg !784
  %84 = trunc i32 %83 to i8, !dbg !785
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !786
  store i8 %84, ptr %85, align 4, !dbg !787
    #dbg_assign(i1 poison, !788, !DIExpression(), !679, ptr %5, !DIExpression(), !801)
    #dbg_value(ptr %2, !794, !DIExpression(), !801)
    #dbg_value(ptr %115, !795, !DIExpression(), !801)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !803
    #dbg_value(ptr %2, !759, !DIExpression(), !804)
  %86 = load i32, ptr %6, align 4, !dbg !806
  %87 = lshr i32 %86, 2, !dbg !807
  %88 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %87, !dbg !808
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !809
    #dbg_value(ptr %89, !770, !DIExpression(), !810)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 48, !dbg !812
  %91 = load i32, ptr %90, align 4, !dbg !812
  %92 = lshr i32 %91, 2, !dbg !813
  %93 = zext nneg i32 %92 to i64, !dbg !814
  %94 = getelementptr inbounds nuw i32, ptr %89, i64 %93, !dbg !815
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 12, !dbg !816
  %96 = load i32, ptr %95, align 4, !dbg !817
    #dbg_value(i32 %96, !796, !DIExpression(), !801)
    #dbg_value(ptr %2, !818, !DIExpression(), !825)
    #dbg_value(ptr %5, !821, !DIExpression(), !825)
    #dbg_value(ptr %89, !770, !DIExpression(), !827)
  %97 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !829
    #dbg_value(ptr addrspace(271) %97, !822, !DIExpression(), !825)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 12, !dbg !830
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !830
  %100 = getelementptr i8, ptr addrspace(271) %97, i32 20, !dbg !831
  %101 = getelementptr i32, ptr addrspace(271) %100, i32 %99, !dbg !831
    #dbg_value(ptr addrspace(271) %101, !823, !DIExpression(), !825)
    #dbg_value(i32 0, !824, !DIExpression(), !825)
  br label %102, !dbg !832

102:                                              ; preds = %102, %72
  %103 = phi i32 [ 0, %72 ], [ %112, %102 ]
  %104 = phi ptr addrspace(271) [ %101, %72 ], [ %110, %102 ]
  %105 = phi ptr [ %5, %72 ], [ %111, %102 ]
    #dbg_value(i32 %103, !824, !DIExpression(), !825)
    #dbg_value(ptr addrspace(271) %104, !823, !DIExpression(), !825)
    #dbg_value(ptr %105, !821, !DIExpression(), !825)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 6, !dbg !833
  %107 = load i8, ptr addrspace(271) %106, align 2, !dbg !833
  %108 = icmp ne i8 %107, 0, !dbg !837
  %109 = zext i1 %108 to i8
  store i8 %109, ptr %105, align 1, !dbg !838
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 8, !dbg !839
    #dbg_value(ptr addrspace(271) %110, !823, !DIExpression(), !825)
  %111 = getelementptr inbounds nuw i8, ptr %105, i64 1, !dbg !840
    #dbg_value(ptr %111, !821, !DIExpression(), !825)
  %112 = add i32 %103, 1, !dbg !841
    #dbg_value(i32 %112, !824, !DIExpression(), !825)
  %113 = icmp ugt i32 %112, %99, !dbg !842
  br i1 %113, label %114, label %102, !dbg !843, !llvm.loop !844

114:                                              ; preds = %102
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 57, !dbg !847
    #dbg_value(i32 0, !797, !DIExpression(), !801)
  %116 = icmp sgt i32 %96, 0, !dbg !848
  br i1 %116, label %117, label %173, !dbg !850

117:                                              ; preds = %114
  %118 = zext nneg i32 %96 to i64, !dbg !851
  %119 = and i64 %118, 1, !dbg !852
  %120 = icmp eq i32 %96, 1, !dbg !852
  br i1 %120, label %158, label %121, !dbg !852

121:                                              ; preds = %117
  %122 = and i64 %118, 2147483646, !dbg !852
  br label %123, !dbg !852

123:                                              ; preds = %152, %121
  %124 = phi i64 [ 0, %121 ], [ %153, %152 ]
  %125 = phi i64 [ 0, %121 ], [ %154, %152 ]
    #dbg_value(i64 %124, !797, !DIExpression(), !801)
  %126 = getelementptr inbounds nuw i8, ptr %5, i64 %124, !dbg !853
  %127 = load i8, ptr %126, align 2, !dbg !853
  %128 = icmp eq i8 %127, 0, !dbg !856
  br i1 %128, label %138, label %129, !dbg !857

129:                                              ; preds = %123
  %130 = trunc i64 %124 to i8, !dbg !858
  %131 = and i8 %130, 6, !dbg !858
  %132 = shl nuw nsw i8 1, %131, !dbg !860
  %133 = lshr i64 %124, 3, !dbg !861
  %134 = and i64 %133, 536870911, !dbg !862
  %135 = getelementptr inbounds nuw i8, ptr %115, i64 %134, !dbg !862
  %136 = load i8, ptr %135, align 1, !dbg !863
  %137 = or i8 %136, %132, !dbg !864
  store i8 %137, ptr %135, align 1, !dbg !865
  br label %138, !dbg !866

138:                                              ; preds = %129, %123
  %139 = or disjoint i64 %124, 1, !dbg !867
    #dbg_value(i64 %139, !797, !DIExpression(), !801)
  %140 = getelementptr inbounds nuw i8, ptr %5, i64 %139, !dbg !853
  %141 = load i8, ptr %140, align 1, !dbg !853
  %142 = icmp eq i8 %141, 0, !dbg !868
  br i1 %142, label %152, label %143, !dbg !869

143:                                              ; preds = %138
  %144 = trunc i64 %139 to i8, !dbg !858
  %145 = and i8 %144, 7, !dbg !858
  %146 = shl nuw i8 1, %145, !dbg !860
  %147 = lshr i64 %124, 3, !dbg !861
  %148 = and i64 %147, 536870911, !dbg !862
  %149 = getelementptr inbounds nuw i8, ptr %115, i64 %148, !dbg !862
  %150 = load i8, ptr %149, align 1, !dbg !863
  %151 = or i8 %150, %146, !dbg !870
  store i8 %151, ptr %149, align 1, !dbg !871
  br label %152, !dbg !866

152:                                              ; preds = %143, %138
  %153 = add nuw nsw i64 %124, 2, !dbg !872
    #dbg_value(i64 %153, !797, !DIExpression(), !801)
  %154 = add i64 %125, 2, !dbg !873
  %155 = icmp eq i64 %154, %122, !dbg !873
  br i1 %155, label %156, label %123, !dbg !873, !llvm.loop !874

156:                                              ; preds = %152
  %157 = icmp eq i64 %119, 0, !dbg !853
  br i1 %157, label %173, label %158, !dbg !853

158:                                              ; preds = %156, %117
  %159 = phi i64 [ 0, %117 ], [ %153, %156 ]
  %160 = icmp ne i64 %119, 0, !dbg !857
  tail call void @llvm.assume(i1 %160), !dbg !857
    #dbg_value(i64 %159, !797, !DIExpression(), !801)
  %161 = getelementptr inbounds nuw i8, ptr %5, i64 %159, !dbg !853
  %162 = load i8, ptr %161, align 1, !dbg !853
  %163 = icmp eq i8 %162, 0, !dbg !876
  br i1 %163, label %173, label %164, !dbg !877

164:                                              ; preds = %158
  %165 = trunc i64 %159 to i8, !dbg !858
  %166 = and i8 %165, 7, !dbg !858
  %167 = shl nuw i8 1, %166, !dbg !860
  %168 = lshr i64 %159, 3, !dbg !861
  %169 = and i64 %168, 536870911, !dbg !862
  %170 = getelementptr inbounds nuw i8, ptr %115, i64 %169, !dbg !862
  %171 = load i8, ptr %170, align 1, !dbg !863
  %172 = or i8 %171, %167, !dbg !878
  store i8 %172, ptr %170, align 1, !dbg !879
  br label %173, !dbg !866

173:                                              ; preds = %156, %164, %158, %114
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !880
  ret void, !dbg !881
}

; Function Attrs: noimplicitfloat
declare !dbg !882 dso_local i32 @SpuHeap_Alloc(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !883 dso_local ptr @IopHeap_Alloc(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @SndHd_GetVagMax(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !760 {
    #dbg_value(ptr %0, !759, !DIExpression(), !886)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !887
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !888
  %4 = load i32, ptr %3, align 4, !dbg !888
  %5 = lshr i32 %4, 2, !dbg !889
  %6 = getelementptr inbounds nuw i32, ptr addrspace(271) %2, i32 %5, !dbg !890
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !887
    #dbg_value(ptr %7, !770, !DIExpression(), !891)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !893
  %9 = load i32, ptr %8, align 4, !dbg !893
  %10 = lshr i32 %9, 2, !dbg !894
  %11 = zext nneg i32 %10 to i64, !dbg !895
  %12 = getelementptr inbounds nuw i32, ptr %7, i64 %11, !dbg !896
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !897
  %14 = load i32, ptr %13, align 4, !dbg !898
  ret i32 %14, !dbg !899
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @SndHd_GetLoopBits(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #8 !dbg !789 {
  %3 = alloca [128 x i8], align 16, !DIAssignID !900
    #dbg_assign(i1 poison, !788, !DIExpression(), !900, ptr %3, !DIExpression(), !901)
    #dbg_value(ptr %0, !794, !DIExpression(), !901)
    #dbg_value(ptr %1, !795, !DIExpression(), !901)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !902
    #dbg_value(ptr %0, !759, !DIExpression(), !903)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !905
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !906
  %6 = load i32, ptr %5, align 4, !dbg !906
  %7 = lshr i32 %6, 2, !dbg !907
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %7, !dbg !908
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !905
    #dbg_value(ptr %9, !770, !DIExpression(), !909)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !911
  %11 = load i32, ptr %10, align 4, !dbg !911
  %12 = lshr i32 %11, 2, !dbg !912
  %13 = zext nneg i32 %12 to i64, !dbg !913
  %14 = getelementptr inbounds nuw i32, ptr %9, i64 %13, !dbg !914
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !915
  %16 = load i32, ptr %15, align 4, !dbg !916
    #dbg_value(i32 %16, !796, !DIExpression(), !901)
    #dbg_value(ptr %0, !818, !DIExpression(), !917)
    #dbg_value(ptr %3, !821, !DIExpression(), !917)
    #dbg_value(ptr %9, !770, !DIExpression(), !919)
  %17 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !921
    #dbg_value(ptr addrspace(271) %17, !822, !DIExpression(), !917)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !922
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !922
  %20 = getelementptr i8, ptr addrspace(271) %17, i32 20, !dbg !923
  %21 = getelementptr i32, ptr addrspace(271) %20, i32 %19, !dbg !923
    #dbg_value(ptr addrspace(271) %21, !823, !DIExpression(), !917)
    #dbg_value(i32 0, !824, !DIExpression(), !917)
  br label %22, !dbg !924

22:                                               ; preds = %22, %2
  %23 = phi i32 [ 0, %2 ], [ %32, %22 ]
  %24 = phi ptr addrspace(271) [ %21, %2 ], [ %30, %22 ]
  %25 = phi ptr [ %3, %2 ], [ %31, %22 ]
    #dbg_value(i32 %23, !824, !DIExpression(), !917)
    #dbg_value(ptr addrspace(271) %24, !823, !DIExpression(), !917)
    #dbg_value(ptr %25, !821, !DIExpression(), !917)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6, !dbg !925
  %27 = load i8, ptr addrspace(271) %26, align 2, !dbg !925
  %28 = icmp ne i8 %27, 0, !dbg !926
  %29 = zext i1 %28 to i8
  store i8 %29, ptr %25, align 1, !dbg !927
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !928
    #dbg_value(ptr addrspace(271) %30, !823, !DIExpression(), !917)
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 1, !dbg !929
    #dbg_value(ptr %31, !821, !DIExpression(), !917)
  %32 = add i32 %23, 1, !dbg !930
    #dbg_value(i32 %32, !824, !DIExpression(), !917)
  %33 = icmp ugt i32 %32, %19, !dbg !931
  br i1 %33, label %34, label %22, !dbg !932, !llvm.loop !933

34:                                               ; preds = %22
    #dbg_value(i32 0, !797, !DIExpression(), !901)
  %35 = icmp sgt i32 %16, 0, !dbg !936
  br i1 %35, label %36, label %92, !dbg !937

36:                                               ; preds = %34
  %37 = zext nneg i32 %16 to i64, !dbg !938
  %38 = and i64 %37, 1, !dbg !939
  %39 = icmp eq i32 %16, 1, !dbg !939
  br i1 %39, label %77, label %40, !dbg !939

40:                                               ; preds = %36
  %41 = and i64 %37, 2147483646, !dbg !939
  br label %42, !dbg !939

42:                                               ; preds = %71, %40
  %43 = phi i64 [ 0, %40 ], [ %72, %71 ]
  %44 = phi i64 [ 0, %40 ], [ %73, %71 ]
    #dbg_value(i64 %43, !797, !DIExpression(), !901)
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 %43, !dbg !940
  %46 = load i8, ptr %45, align 2, !dbg !940
  %47 = icmp eq i8 %46, 0, !dbg !941
  br i1 %47, label %57, label %48, !dbg !942

48:                                               ; preds = %42
  %49 = trunc i64 %43 to i8, !dbg !943
  %50 = and i8 %49, 6, !dbg !943
  %51 = shl nuw nsw i8 1, %50, !dbg !944
  %52 = lshr i64 %43, 3, !dbg !945
  %53 = and i64 %52, 536870911, !dbg !946
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 %53, !dbg !946
  %55 = load i8, ptr %54, align 1, !dbg !947
  %56 = or i8 %55, %51, !dbg !948
  store i8 %56, ptr %54, align 1, !dbg !949
  br label %57, !dbg !950

57:                                               ; preds = %42, %48
  %58 = or disjoint i64 %43, 1, !dbg !951
    #dbg_value(i64 %58, !797, !DIExpression(), !901)
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 %58, !dbg !940
  %60 = load i8, ptr %59, align 1, !dbg !940
  %61 = icmp eq i8 %60, 0, !dbg !952
  br i1 %61, label %71, label %62, !dbg !953

62:                                               ; preds = %57
  %63 = trunc i64 %58 to i8, !dbg !943
  %64 = and i8 %63, 7, !dbg !943
  %65 = shl nuw i8 1, %64, !dbg !944
  %66 = lshr i64 %43, 3, !dbg !945
  %67 = and i64 %66, 536870911, !dbg !946
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 %67, !dbg !946
  %69 = load i8, ptr %68, align 1, !dbg !947
  %70 = or i8 %69, %65, !dbg !954
  store i8 %70, ptr %68, align 1, !dbg !955
  br label %71, !dbg !950

71:                                               ; preds = %62, %57
  %72 = add nuw nsw i64 %43, 2, !dbg !956
    #dbg_value(i64 %72, !797, !DIExpression(), !901)
  %73 = add i64 %44, 2, !dbg !957
  %74 = icmp eq i64 %73, %41, !dbg !957
  br i1 %74, label %75, label %42, !dbg !957, !llvm.loop !958

75:                                               ; preds = %71
  %76 = icmp eq i64 %38, 0, !dbg !940
  br i1 %76, label %92, label %77, !dbg !940

77:                                               ; preds = %75, %36
  %78 = phi i64 [ 0, %36 ], [ %72, %75 ]
  %79 = icmp ne i64 %38, 0, !dbg !942
  tail call void @llvm.assume(i1 %79), !dbg !942
    #dbg_value(i64 %78, !797, !DIExpression(), !901)
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 %78, !dbg !940
  %81 = load i8, ptr %80, align 1, !dbg !940
  %82 = icmp eq i8 %81, 0, !dbg !960
  br i1 %82, label %92, label %83, !dbg !961

83:                                               ; preds = %77
  %84 = trunc i64 %78 to i8, !dbg !943
  %85 = and i8 %84, 7, !dbg !943
  %86 = shl nuw i8 1, %85, !dbg !944
  %87 = lshr i64 %78, 3, !dbg !945
  %88 = and i64 %87, 536870911, !dbg !946
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 %88, !dbg !946
  %90 = load i8, ptr %89, align 1, !dbg !947
  %91 = or i8 %90, %86, !dbg !962
  store i8 %91, ptr %89, align 1, !dbg !963
  br label %92, !dbg !950

92:                                               ; preds = %75, %83, %77, %34
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !964
  ret void, !dbg !965
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SendBank(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !966 {
    #dbg_value(ptr %0, !970, !DIExpression(), !972)
    #dbg_value(i32 %1, !971, !DIExpression(), !972)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !973
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !973
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !974
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !975
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !975
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !976
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !977
  %10 = load i32, ptr %9, align 4, !dbg !977
  tail call void @Dma_SendToIop(ptr noundef %5, ptr noundef %8, i32 noundef %10) #11, !dbg !978
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !979
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !979
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !980
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !981
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !981
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !982
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !983
  %18 = load i32, ptr %17, align 4, !dbg !983
  tail call void @Dma_SendToIop(ptr noundef %13, ptr noundef %16, i32 noundef %18) #11, !dbg !984
  %19 = icmp eq i32 %1, 0, !dbg !985
  br i1 %19, label %29, label %20, !dbg !987

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !988
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !988
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !990
  %24 = load i32, ptr %0, align 4, !dbg !991
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !992
  %26 = load i32, ptr %25, align 4, !dbg !992
    #dbg_value(ptr %23, !496, !DIExpression(), !993)
    #dbg_value(i32 %24, !497, !DIExpression(), !993)
    #dbg_value(i32 %26, !498, !DIExpression(), !993)
  %27 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 32976, i32 noundef 1, i64 noundef 0, ptr noundef %23, i32 noundef %24, i32 noundef %26) #11, !dbg !995
  %28 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i32 noundef 1) #11, !dbg !996
  br label %32, !dbg !998

29:                                               ; preds = %2
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !999
  store i32 0, ptr %30, align 4, !dbg !1001
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1002
  store i32 1, ptr %31, align 4, !dbg !1003
  br label %32

32:                                               ; preds = %29, %20
  ret void, !dbg !1004
}

; Function Attrs: noimplicitfloat
declare !dbg !1005 dso_local void @Dma_SendToIop(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_Init() local_unnamed_addr #0 !dbg !1009 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 680, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !1010
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1011
  store ptr addrspace(271) %2, ptr @gSndMgr, align 4, !dbg !1012
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 680) #11, !dbg !1013
  %4 = tail call ptr @IopHeap_Alloc(i32 noundef 673792) #11, !dbg !1014
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1015
  %6 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1016
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 608, !dbg !1017
  store ptr addrspace(271) %5, ptr addrspace(271) %7, align 4, !dbg !1018
  tail call void @SpuHeap_Init() #11, !dbg !1019
  %8 = tail call i32 @sceSdRemoteInit() #11, !dbg !1020
  %9 = tail call i32 @func_00296B48(i32 noundef 5) #11, !dbg !1021
  tail call void @Snd_RpcInit() #13, !dbg !1022
    #dbg_value(i32 127, !1023, !DIExpression(), !1026)
    #dbg_value(i32 255, !464, !DIExpression(), !1028)
    #dbg_value(i32 127, !465, !DIExpression(), !1028)
  store i32 255, ptr @gSndRpcBuf, align 4, !dbg !1030
  store i32 127, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !1031
    #dbg_value(i32 7, !77, !DIExpression(), !1032)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1032)
    #dbg_value(i32 8, !79, !DIExpression(), !1032)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1034
  %10 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1035
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !1036
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1037
  %13 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1038
  %14 = tail call i32 @sceSifCallRpc(ptr noundef %12, i32 noundef 7, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %13, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1039
  ret void, !dbg !1040
}

; Function Attrs: noimplicitfloat
declare !dbg !1041 dso_local void @SpuHeap_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local i32 @sceSdRemoteInit() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local i32 @func_00296B48(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SetMasterVolume(i32 noundef %0) local_unnamed_addr #0 !dbg !1024 {
    #dbg_value(i32 %0, !1023, !DIExpression(), !1044)
    #dbg_value(i32 255, !464, !DIExpression(), !1045)
    #dbg_value(i32 %0, !465, !DIExpression(), !1045)
  store i32 255, ptr @gSndRpcBuf, align 4, !dbg !1047
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !1048
    #dbg_value(i32 7, !77, !DIExpression(), !1049)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1049)
    #dbg_value(i32 8, !79, !DIExpression(), !1049)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1051
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1052
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1053
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1054
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1055
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 7, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1056
  ret void, !dbg !1057
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_Term() local_unnamed_addr #0 !dbg !1058 {
    #dbg_value(i32 1, !77, !DIExpression(), !1063)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1063)
    #dbg_value(i32 4, !79, !DIExpression(), !1063)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1066
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1067
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !1068
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1069
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1070
  %5 = tail call i32 @sceSifCallRpc(ptr noundef %3, i32 noundef 1, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %4, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1071
    #dbg_value(i32 0, !1062, !DIExpression(), !1072)
  %6 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1073
    #dbg_value(ptr addrspace(271) %6, !1060, !DIExpression(), !1072)
    #dbg_value(i32 0, !1062, !DIExpression(), !1072)
    #dbg_value(i32 0, !1062, !DIExpression(), !1072)
    #dbg_value(ptr addrspace(271) %6, !1060, !DIExpression(), !1072)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1074
  %8 = icmp eq i32 %7, 0, !dbg !1078
  br i1 %8, label %9, label %10, !dbg !1079

9:                                                ; preds = %0
  tail call void @Snd_UnloadBank(i32 noundef 1) #13, !dbg !1080
  br label %10, !dbg !1082

10:                                               ; preds = %0, %9
    #dbg_value(i32 1, !1062, !DIExpression(), !1072)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76, !dbg !1083
    #dbg_value(ptr addrspace(271) %11, !1060, !DIExpression(), !1072)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1074
  %13 = icmp eq i32 %12, 0, !dbg !1084
  br i1 %13, label %14, label %15, !dbg !1085

14:                                               ; preds = %10
  tail call void @Snd_UnloadBank(i32 noundef 2) #13, !dbg !1080
  br label %15, !dbg !1082

15:                                               ; preds = %14, %10
    #dbg_value(i32 2, !1062, !DIExpression(), !1072)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !1086
    #dbg_value(ptr addrspace(271) %16, !1060, !DIExpression(), !1072)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1074
  %18 = icmp eq i32 %17, 0, !dbg !1087
  br i1 %18, label %19, label %20, !dbg !1088

19:                                               ; preds = %15
  tail call void @Snd_UnloadBank(i32 noundef 4) #13, !dbg !1080
  br label %20, !dbg !1082

20:                                               ; preds = %19, %15
    #dbg_value(i32 3, !1062, !DIExpression(), !1072)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 228, !dbg !1089
    #dbg_value(ptr addrspace(271) %21, !1060, !DIExpression(), !1072)
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1074
  %23 = icmp eq i32 %22, 0, !dbg !1090
  br i1 %23, label %24, label %25, !dbg !1091

24:                                               ; preds = %20
  tail call void @Snd_UnloadBank(i32 noundef 8) #13, !dbg !1080
  br label %25, !dbg !1082

25:                                               ; preds = %24, %20
    #dbg_value(i32 4, !1062, !DIExpression(), !1072)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 304, !dbg !1092
    #dbg_value(ptr addrspace(271) %26, !1060, !DIExpression(), !1072)
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1074
  %28 = icmp eq i32 %27, 0, !dbg !1093
  br i1 %28, label %29, label %30, !dbg !1094

29:                                               ; preds = %25
  tail call void @Snd_UnloadBank(i32 noundef 16) #13, !dbg !1080
  br label %30, !dbg !1082

30:                                               ; preds = %29, %25
    #dbg_value(i32 5, !1062, !DIExpression(), !1072)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 380, !dbg !1095
    #dbg_value(ptr addrspace(271) %31, !1060, !DIExpression(), !1072)
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1074
  %33 = icmp eq i32 %32, 0, !dbg !1096
  br i1 %33, label %34, label %35, !dbg !1097

34:                                               ; preds = %30
  tail call void @Snd_UnloadBank(i32 noundef 32) #13, !dbg !1080
  br label %35, !dbg !1082

35:                                               ; preds = %34, %30
    #dbg_value(i32 6, !1062, !DIExpression(), !1072)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 456, !dbg !1098
    #dbg_value(ptr addrspace(271) %36, !1060, !DIExpression(), !1072)
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1074
  %38 = icmp eq i32 %37, 0, !dbg !1099
  br i1 %38, label %39, label %40, !dbg !1100

39:                                               ; preds = %35
  tail call void @Snd_UnloadBank(i32 noundef 64) #13, !dbg !1080
  br label %40, !dbg !1082

40:                                               ; preds = %39, %35
    #dbg_value(i32 7, !1062, !DIExpression(), !1072)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 532, !dbg !1101
    #dbg_value(ptr addrspace(271) %41, !1060, !DIExpression(), !1072)
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1074
  %43 = icmp eq i32 %42, 0, !dbg !1102
  br i1 %43, label %44, label %45, !dbg !1103

44:                                               ; preds = %40
  tail call void @Snd_UnloadBank(i32 noundef 128) #13, !dbg !1080
  br label %45, !dbg !1082

45:                                               ; preds = %44, %40
    #dbg_value(i32 8, !1062, !DIExpression(), !1072)
    #dbg_value(ptr addrspace(271) %41, !1060, !DIExpression(DW_OP_plus_uconst, 76, DW_OP_stack_value), !1072)
  %46 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1104
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 608, !dbg !1105
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !1105
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1104
  tail call void @IopHeap_Free(ptr noundef %49) #11, !dbg !1106
  %50 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1107
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 608, !dbg !1108
  store ptr addrspace(271) null, ptr addrspace(271) %51, align 4, !dbg !1109
  %52 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1110
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1110
  tail call void @Heap_Free(ptr noundef %53) #11, !dbg !1111
  store ptr addrspace(271) null, ptr @gSndMgr, align 4, !dbg !1112
  ret void, !dbg !1113
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_UnloadBank(i32 noundef %0) local_unnamed_addr #0 !dbg !1114 {
    #dbg_value(i32 %0, !1118, !DIExpression(), !1121)
    #dbg_value(i32 %0, !576, !DIExpression(), !1122)
    #dbg_value(i32 0, !577, !DIExpression(), !1122)
    #dbg_value(i32 0, !578, !DIExpression(), !1122)
  %2 = and i32 %0, 1, !dbg !1124
  %3 = icmp eq i32 %2, 0, !dbg !1125
  br i1 %3, label %4, label %26, !dbg !1126

4:                                                ; preds = %1
    #dbg_value(i32 1, !578, !DIExpression(), !1122)
  %5 = and i32 %0, 2, !dbg !1124
  %6 = icmp eq i32 %5, 0, !dbg !1127
  br i1 %6, label %7, label %28, !dbg !1128

7:                                                ; preds = %4
    #dbg_value(i32 2, !578, !DIExpression(), !1122)
  %8 = and i32 %0, 4, !dbg !1124
  %9 = icmp eq i32 %8, 0, !dbg !1129
  br i1 %9, label %10, label %30, !dbg !1130

10:                                               ; preds = %7
    #dbg_value(i32 3, !578, !DIExpression(), !1122)
  %11 = and i32 %0, 8, !dbg !1124
  %12 = icmp eq i32 %11, 0, !dbg !1131
  br i1 %12, label %13, label %30, !dbg !1132

13:                                               ; preds = %10
    #dbg_value(i32 4, !578, !DIExpression(), !1122)
  %14 = and i32 %0, 16, !dbg !1124
  %15 = icmp eq i32 %14, 0, !dbg !1133
  br i1 %15, label %16, label %30, !dbg !1134

16:                                               ; preds = %13
    #dbg_value(i32 5, !578, !DIExpression(), !1122)
  %17 = and i32 %0, 32, !dbg !1124
  %18 = icmp eq i32 %17, 0, !dbg !1135
  br i1 %18, label %19, label %30, !dbg !1136

19:                                               ; preds = %16
    #dbg_value(i32 6, !578, !DIExpression(), !1122)
  %20 = and i32 %0, 64, !dbg !1124
  %21 = icmp eq i32 %20, 0, !dbg !1137
  br i1 %21, label %22, label %30, !dbg !1138

22:                                               ; preds = %19
    #dbg_value(i32 7, !578, !DIExpression(), !1122)
  %23 = and i32 %0, 128, !dbg !1124
  %24 = icmp eq i32 %23, 0, !dbg !1139
  %25 = select i1 %24, i32 0, i32 7, !dbg !1140
  br label %30, !dbg !1140

26:                                               ; preds = %1
    #dbg_value(i32 0, !577, !DIExpression(), !1122)
    #dbg_value(i32 0, !1119, !DIExpression(), !1121)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1144)
  %27 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1147
    #dbg_value(i32 %0, !576, !DIExpression(), !1148)
    #dbg_value(i32 0, !577, !DIExpression(), !1148)
    #dbg_value(i32 0, !578, !DIExpression(), !1148)
  br label %51, !dbg !1150

28:                                               ; preds = %4
    #dbg_value(i32 1, !577, !DIExpression(), !1122)
    #dbg_value(i32 1, !1119, !DIExpression(), !1121)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1144)
  %29 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1147
    #dbg_value(i32 %0, !576, !DIExpression(), !1148)
    #dbg_value(i32 0, !577, !DIExpression(), !1148)
    #dbg_value(i32 1, !578, !DIExpression(), !1148)
  br label %51, !dbg !1151

30:                                               ; preds = %7, %10, %13, %16, %19, %22
  %31 = phi i32 [ 4, %13 ], [ %25, %22 ], [ 2, %7 ], [ 5, %16 ], [ 3, %10 ], [ 6, %19 ]
    #dbg_value(i32 %31, !577, !DIExpression(), !1122)
    #dbg_value(i32 %31, !1119, !DIExpression(), !1121)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1144)
  %32 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1147
    #dbg_value(i32 %0, !576, !DIExpression(), !1148)
    #dbg_value(i32 0, !577, !DIExpression(), !1148)
    #dbg_value(i32 2, !578, !DIExpression(), !1148)
  %33 = and i32 %0, 4, !dbg !1152
  %34 = icmp eq i32 %33, 0, !dbg !1153
  br i1 %34, label %35, label %51, !dbg !1154

35:                                               ; preds = %30
    #dbg_value(i32 3, !578, !DIExpression(), !1148)
  %36 = and i32 %0, 8, !dbg !1152
  %37 = icmp eq i32 %36, 0, !dbg !1155
  br i1 %37, label %38, label %51, !dbg !1156

38:                                               ; preds = %35
    #dbg_value(i32 4, !578, !DIExpression(), !1148)
  %39 = and i32 %0, 16, !dbg !1152
  %40 = icmp eq i32 %39, 0, !dbg !1157
  br i1 %40, label %41, label %51, !dbg !1158

41:                                               ; preds = %38
    #dbg_value(i32 5, !578, !DIExpression(), !1148)
  %42 = and i32 %0, 32, !dbg !1152
  %43 = icmp eq i32 %42, 0, !dbg !1159
  br i1 %43, label %44, label %51, !dbg !1160

44:                                               ; preds = %41
    #dbg_value(i32 6, !578, !DIExpression(), !1148)
  %45 = and i32 %0, 64, !dbg !1152
  %46 = icmp eq i32 %45, 0, !dbg !1161
  br i1 %46, label %47, label %51, !dbg !1162

47:                                               ; preds = %44
    #dbg_value(i32 7, !578, !DIExpression(), !1148)
  %48 = and i32 %0, 128, !dbg !1152
  %49 = icmp eq i32 %48, 0, !dbg !1163
  %50 = select i1 %49, i32 0, i32 7, !dbg !1164
  br label %51, !dbg !1164

51:                                               ; preds = %28, %26, %30, %35, %38, %41, %44, %47
  %52 = phi ptr addrspace(271) [ %32, %38 ], [ %27, %26 ], [ %29, %28 ], [ %32, %47 ], [ %32, %30 ], [ %32, %41 ], [ %32, %35 ], [ %32, %44 ]
  %53 = phi i32 [ %31, %38 ], [ 0, %26 ], [ 1, %28 ], [ %31, %47 ], [ %31, %30 ], [ %31, %41 ], [ %31, %35 ], [ %31, %44 ]
  %54 = phi i32 [ 4, %38 ], [ 0, %26 ], [ 1, %28 ], [ %50, %47 ], [ 2, %30 ], [ 5, %41 ], [ 3, %35 ], [ 6, %44 ], !dbg !1148
    #dbg_value(i32 %54, !577, !DIExpression(), !1148)
  %55 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %52, i32 %54, !dbg !1147
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1165
  %57 = icmp eq i32 %56, 0, !dbg !1166
  br i1 %57, label %72, label %58, !dbg !1167

58:                                               ; preds = %51
  %59 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %52, i32 %53, !dbg !1168
    #dbg_value(ptr addrspace(271) %59, !1120, !DIExpression(), !1121)
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1170
  tail call void @SpuHeap_Free(i32 noundef %60) #11, !dbg !1171
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !1172
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 8, !dbg !1173
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1173
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1174
  tail call void @IopHeap_Free(ptr noundef %63) #11, !dbg !1175
  store ptr addrspace(271) null, ptr addrspace(271) %61, align 4, !dbg !1176
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1177
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !1177
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !1178
  tail call void @IopHeap_Free(ptr noundef %66) #11, !dbg !1179
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !1180
    #dbg_value(i32 %0, !215, !DIExpression(), !1181)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1183
    #dbg_value(i32 4, !77, !DIExpression(), !1184)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1184)
    #dbg_value(i32 4, !79, !DIExpression(), !1184)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1186
  %67 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1187
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 64, !dbg !1188
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1189
  %70 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1190
  %71 = tail call i32 @sceSifCallRpc(ptr noundef %69, i32 noundef 4, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %70, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1191
  br label %72, !dbg !1192

72:                                               ; preds = %58, %51
  ret void, !dbg !1193
}

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local void @IopHeap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1197 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_Reset() local_unnamed_addr #0 !dbg !1198 {
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1202
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 104, !dbg !1204
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1205
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 388) #11, !dbg !1206
    #dbg_value(i32 2, !77, !DIExpression(), !1207)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1207)
    #dbg_value(i32 4, !79, !DIExpression(), !1207)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1209
  %5 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1210
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1211
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1212
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1213
  %9 = tail call i32 @sceSifCallRpc(ptr noundef %7, i32 noundef 2, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %8, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1214
  %10 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i32 noundef 1) #11, !dbg !1215
    #dbg_value(i32 0, !1201, !DIExpression(), !1217)
  %11 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1218
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(), !1217)
    #dbg_value(i32 0, !1201, !DIExpression(), !1217)
    #dbg_value(i32 0, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(), !1217)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !1219
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !1222
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !1223
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !1224
    #dbg_value(i32 1, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 76, DW_OP_stack_value), !1217)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 124, !dbg !1219
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !1225
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 128, !dbg !1223
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !1226
    #dbg_value(i32 2, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 152, DW_OP_stack_value), !1217)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 200, !dbg !1219
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1227
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 204, !dbg !1223
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !1228
    #dbg_value(i32 3, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 228, DW_OP_stack_value), !1217)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 276, !dbg !1219
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1229
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 280, !dbg !1223
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !1230
    #dbg_value(i32 4, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 304, DW_OP_stack_value), !1217)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 352, !dbg !1219
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !1231
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 356, !dbg !1223
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !1232
    #dbg_value(i32 5, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 380, DW_OP_stack_value), !1217)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 428, !dbg !1219
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !1233
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 432, !dbg !1223
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !1234
    #dbg_value(i32 6, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 456, DW_OP_stack_value), !1217)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 504, !dbg !1219
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1235
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 508, !dbg !1223
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1236
    #dbg_value(i32 7, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 532, DW_OP_stack_value), !1217)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 580, !dbg !1219
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1237
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 584, !dbg !1223
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !1238
    #dbg_value(i32 8, !1201, !DIExpression(), !1217)
    #dbg_value(ptr addrspace(271) %11, !1200, !DIExpression(DW_OP_plus_uconst, 608, DW_OP_stack_value), !1217)
  ret void, !dbg !1239
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_Update() local_unnamed_addr #0 !dbg !1240 {
    #dbg_value(i32 0, !1243, !DIExpression(), !1252)
  tail call void @Snd_RpcFlush() #13, !dbg !1253
    #dbg_value(i32 0, !1244, !DIExpression(), !1252)
  %1 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1254
    #dbg_value(ptr addrspace(271) %1, !1242, !DIExpression(), !1252)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52, !dbg !1255
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1255
  %4 = icmp eq i32 %3, 0, !dbg !1259
  br i1 %4, label %13, label %5, !dbg !1260

5:                                                ; preds = %43, %38, %33, %28, %23, %18, %13, %0
  %6 = phi ptr addrspace(271) [ %1, %0 ], [ %14, %13 ], [ %19, %18 ], [ %24, %23 ], [ %29, %28 ], [ %34, %33 ], [ %39, %38 ], [ %44, %43 ]
  %7 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i64 noundef 0) #11, !dbg !1261
  %8 = icmp eq i32 %7, 1, !dbg !1265
  br i1 %8, label %9, label %103, !dbg !1266

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !1267
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !1269
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !1270
  %12 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1271
  br label %48, !dbg !1272

13:                                               ; preds = %0
    #dbg_value(i32 1, !1244, !DIExpression(), !1252)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 76, !dbg !1273
    #dbg_value(ptr addrspace(271) %14, !1242, !DIExpression(), !1252)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 128, !dbg !1255
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1255
  %17 = icmp eq i32 %16, 0, !dbg !1274
  br i1 %17, label %18, label %5, !dbg !1275

18:                                               ; preds = %13
    #dbg_value(i32 2, !1244, !DIExpression(), !1252)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 152, !dbg !1276
    #dbg_value(ptr addrspace(271) %19, !1242, !DIExpression(), !1252)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 204, !dbg !1255
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1255
  %22 = icmp eq i32 %21, 0, !dbg !1277
  br i1 %22, label %23, label %5, !dbg !1278

23:                                               ; preds = %18
    #dbg_value(i32 3, !1244, !DIExpression(), !1252)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 228, !dbg !1279
    #dbg_value(ptr addrspace(271) %24, !1242, !DIExpression(), !1252)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 280, !dbg !1255
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1255
  %27 = icmp eq i32 %26, 0, !dbg !1280
  br i1 %27, label %28, label %5, !dbg !1281

28:                                               ; preds = %23
    #dbg_value(i32 4, !1244, !DIExpression(), !1252)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !1282
    #dbg_value(ptr addrspace(271) %29, !1242, !DIExpression(), !1252)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 356, !dbg !1255
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1255
  %32 = icmp eq i32 %31, 0, !dbg !1283
  br i1 %32, label %33, label %5, !dbg !1284

33:                                               ; preds = %28
    #dbg_value(i32 5, !1244, !DIExpression(), !1252)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 380, !dbg !1285
    #dbg_value(ptr addrspace(271) %34, !1242, !DIExpression(), !1252)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 432, !dbg !1255
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1255
  %37 = icmp eq i32 %36, 0, !dbg !1286
  br i1 %37, label %38, label %5, !dbg !1287

38:                                               ; preds = %33
    #dbg_value(i32 6, !1244, !DIExpression(), !1252)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 456, !dbg !1288
    #dbg_value(ptr addrspace(271) %39, !1242, !DIExpression(), !1252)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 508, !dbg !1255
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1255
  %42 = icmp eq i32 %41, 0, !dbg !1289
  br i1 %42, label %43, label %5, !dbg !1290

43:                                               ; preds = %38
    #dbg_value(i32 7, !1244, !DIExpression(), !1252)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 532, !dbg !1291
    #dbg_value(ptr addrspace(271) %44, !1242, !DIExpression(), !1252)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 584, !dbg !1255
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1255
  %47 = icmp eq i32 %46, 0, !dbg !1292
  br i1 %47, label %48, label %5, !dbg !1293

48:                                               ; preds = %43, %9
  %49 = phi ptr addrspace(271) [ %12, %9 ], [ %1, %43 ], !dbg !1271
    #dbg_value(i32 poison, !1243, !DIExpression(), !1252)
    #dbg_value(ptr addrspace(271) %49, !1242, !DIExpression(), !1252)
    #dbg_value(i32 0, !1244, !DIExpression(), !1252)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 48, !dbg !1294
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1294
  %52 = icmp eq i32 %51, 0, !dbg !1295
  br i1 %52, label %68, label %53, !dbg !1296

53:                                               ; preds = %98, %93, %88, %83, %78, %73, %68, %48
  %54 = phi ptr addrspace(271) [ %49, %48 ], [ %69, %68 ], [ %74, %73 ], [ %79, %78 ], [ %84, %83 ], [ %89, %88 ], [ %94, %93 ], [ %99, %98 ]
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 52, !dbg !1297
  store i32 1, ptr addrspace(271) %55, align 4, !dbg !1298
  %56 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1299
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 608, !dbg !1300
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !1301
    #dbg_value(ptr addrspace(271) %58, !1245, !DIExpression(), !1302)
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1303
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 12, !dbg !1304
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1304
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1305
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !1306
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1306
  tail call void @Dma_SendToIop(ptr noundef %59, ptr noundef %62, i32 noundef %64) #11, !dbg !1307
  %65 = load i32, ptr addrspace(271) %54, align 4, !dbg !1308
  %66 = load i32, ptr addrspace(271) %63, align 4, !dbg !1309
    #dbg_value(ptr %59, !496, !DIExpression(), !1310)
    #dbg_value(i32 %65, !497, !DIExpression(), !1310)
    #dbg_value(i32 %66, !498, !DIExpression(), !1310)
  %67 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 32976, i32 noundef 1, i64 noundef 0, ptr noundef %59, i32 noundef %65, i32 noundef %66) #11, !dbg !1312
  br label %103

68:                                               ; preds = %48
    #dbg_value(i32 1, !1244, !DIExpression(), !1252)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 76, !dbg !1313
    #dbg_value(ptr addrspace(271) %69, !1242, !DIExpression(), !1252)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 124, !dbg !1294
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1294
  %72 = icmp eq i32 %71, 0, !dbg !1314
  br i1 %72, label %73, label %53, !dbg !1315

73:                                               ; preds = %68
    #dbg_value(i32 2, !1244, !DIExpression(), !1252)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 152, !dbg !1316
    #dbg_value(ptr addrspace(271) %74, !1242, !DIExpression(), !1252)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 200, !dbg !1294
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1294
  %77 = icmp eq i32 %76, 0, !dbg !1317
  br i1 %77, label %78, label %53, !dbg !1318

78:                                               ; preds = %73
    #dbg_value(i32 3, !1244, !DIExpression(), !1252)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 228, !dbg !1319
    #dbg_value(ptr addrspace(271) %79, !1242, !DIExpression(), !1252)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 276, !dbg !1294
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1294
  %82 = icmp eq i32 %81, 0, !dbg !1320
  br i1 %82, label %83, label %53, !dbg !1321

83:                                               ; preds = %78
    #dbg_value(i32 4, !1244, !DIExpression(), !1252)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 304, !dbg !1322
    #dbg_value(ptr addrspace(271) %84, !1242, !DIExpression(), !1252)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 352, !dbg !1294
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1294
  %87 = icmp eq i32 %86, 0, !dbg !1323
  br i1 %87, label %88, label %53, !dbg !1324

88:                                               ; preds = %83
    #dbg_value(i32 5, !1244, !DIExpression(), !1252)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 380, !dbg !1325
    #dbg_value(ptr addrspace(271) %89, !1242, !DIExpression(), !1252)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 428, !dbg !1294
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1294
  %92 = icmp eq i32 %91, 0, !dbg !1326
  br i1 %92, label %93, label %53, !dbg !1327

93:                                               ; preds = %88
    #dbg_value(i32 6, !1244, !DIExpression(), !1252)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 456, !dbg !1328
    #dbg_value(ptr addrspace(271) %94, !1242, !DIExpression(), !1252)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 504, !dbg !1294
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1294
  %97 = icmp eq i32 %96, 0, !dbg !1329
  br i1 %97, label %98, label %53, !dbg !1330

98:                                               ; preds = %93
    #dbg_value(i32 7, !1244, !DIExpression(), !1252)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 532, !dbg !1331
    #dbg_value(ptr addrspace(271) %99, !1242, !DIExpression(), !1252)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 580, !dbg !1294
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1294
  %102 = icmp eq i32 %101, 0, !dbg !1332
  br i1 %102, label %103, label %53, !dbg !1333

103:                                              ; preds = %98, %5, %53
  ret void, !dbg !1334
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_LoadBank(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1335 {
    #dbg_value(i32 %0, !1339, !DIExpression(), !1344)
    #dbg_value(ptr %1, !1340, !DIExpression(), !1344)
    #dbg_value(i32 %2, !1341, !DIExpression(), !1344)
    #dbg_value(i32 %0, !576, !DIExpression(), !1345)
    #dbg_value(i32 0, !577, !DIExpression(), !1345)
    #dbg_value(i32 0, !578, !DIExpression(), !1345)
  %4 = and i32 %0, 1, !dbg !1347
  %5 = icmp eq i32 %4, 0, !dbg !1348
  br i1 %5, label %6, label %28, !dbg !1349

6:                                                ; preds = %3
    #dbg_value(i32 1, !578, !DIExpression(), !1345)
  %7 = and i32 %0, 2, !dbg !1347
  %8 = icmp eq i32 %7, 0, !dbg !1350
  br i1 %8, label %9, label %30, !dbg !1351

9:                                                ; preds = %6
    #dbg_value(i32 2, !578, !DIExpression(), !1345)
  %10 = and i32 %0, 4, !dbg !1347
  %11 = icmp eq i32 %10, 0, !dbg !1352
  br i1 %11, label %12, label %32, !dbg !1353

12:                                               ; preds = %9
    #dbg_value(i32 3, !578, !DIExpression(), !1345)
  %13 = and i32 %0, 8, !dbg !1347
  %14 = icmp eq i32 %13, 0, !dbg !1354
  br i1 %14, label %15, label %32, !dbg !1355

15:                                               ; preds = %12
    #dbg_value(i32 4, !578, !DIExpression(), !1345)
  %16 = and i32 %0, 16, !dbg !1347
  %17 = icmp eq i32 %16, 0, !dbg !1356
  br i1 %17, label %18, label %32, !dbg !1357

18:                                               ; preds = %15
    #dbg_value(i32 5, !578, !DIExpression(), !1345)
  %19 = and i32 %0, 32, !dbg !1347
  %20 = icmp eq i32 %19, 0, !dbg !1358
  br i1 %20, label %21, label %32, !dbg !1359

21:                                               ; preds = %18
    #dbg_value(i32 6, !578, !DIExpression(), !1345)
  %22 = and i32 %0, 64, !dbg !1347
  %23 = icmp eq i32 %22, 0, !dbg !1360
  br i1 %23, label %24, label %32, !dbg !1361

24:                                               ; preds = %21
    #dbg_value(i32 7, !578, !DIExpression(), !1345)
  %25 = and i32 %0, 128, !dbg !1347
  %26 = icmp eq i32 %25, 0, !dbg !1362
  %27 = select i1 %26, i32 0, i32 7, !dbg !1363
  br label %32, !dbg !1363

28:                                               ; preds = %3
    #dbg_value(i32 0, !577, !DIExpression(), !1345)
    #dbg_value(i32 0, !1342, !DIExpression(), !1344)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1364)
  %29 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1367
    #dbg_value(i32 %0, !576, !DIExpression(), !1368)
    #dbg_value(i32 0, !577, !DIExpression(), !1368)
    #dbg_value(i32 0, !578, !DIExpression(), !1368)
  br label %53, !dbg !1370

30:                                               ; preds = %6
    #dbg_value(i32 1, !577, !DIExpression(), !1345)
    #dbg_value(i32 1, !1342, !DIExpression(), !1344)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1364)
  %31 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1367
    #dbg_value(i32 %0, !576, !DIExpression(), !1368)
    #dbg_value(i32 0, !577, !DIExpression(), !1368)
    #dbg_value(i32 1, !578, !DIExpression(), !1368)
  br label %53, !dbg !1371

32:                                               ; preds = %9, %12, %15, %18, %21, %24
  %33 = phi i32 [ 4, %15 ], [ %27, %24 ], [ 2, %9 ], [ 5, %18 ], [ 3, %12 ], [ 6, %21 ]
    #dbg_value(i32 %33, !577, !DIExpression(), !1345)
    #dbg_value(i32 %33, !1342, !DIExpression(), !1344)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1364)
  %34 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1367
    #dbg_value(i32 %0, !576, !DIExpression(), !1368)
    #dbg_value(i32 0, !577, !DIExpression(), !1368)
    #dbg_value(i32 2, !578, !DIExpression(), !1368)
  %35 = and i32 %0, 4, !dbg !1372
  %36 = icmp eq i32 %35, 0, !dbg !1373
  br i1 %36, label %37, label %53, !dbg !1374

37:                                               ; preds = %32
    #dbg_value(i32 3, !578, !DIExpression(), !1368)
  %38 = and i32 %0, 8, !dbg !1372
  %39 = icmp eq i32 %38, 0, !dbg !1375
  br i1 %39, label %40, label %53, !dbg !1376

40:                                               ; preds = %37
    #dbg_value(i32 4, !578, !DIExpression(), !1368)
  %41 = and i32 %0, 16, !dbg !1372
  %42 = icmp eq i32 %41, 0, !dbg !1377
  br i1 %42, label %43, label %53, !dbg !1378

43:                                               ; preds = %40
    #dbg_value(i32 5, !578, !DIExpression(), !1368)
  %44 = and i32 %0, 32, !dbg !1372
  %45 = icmp eq i32 %44, 0, !dbg !1379
  br i1 %45, label %46, label %53, !dbg !1380

46:                                               ; preds = %43
    #dbg_value(i32 6, !578, !DIExpression(), !1368)
  %47 = and i32 %0, 64, !dbg !1372
  %48 = icmp eq i32 %47, 0, !dbg !1381
  br i1 %48, label %49, label %53, !dbg !1382

49:                                               ; preds = %46
    #dbg_value(i32 7, !578, !DIExpression(), !1368)
  %50 = and i32 %0, 128, !dbg !1372
  %51 = icmp eq i32 %50, 0, !dbg !1383
  %52 = select i1 %51, i32 0, i32 7, !dbg !1384
  br label %53, !dbg !1384

53:                                               ; preds = %30, %28, %32, %37, %40, %43, %46, %49
  %54 = phi ptr addrspace(271) [ %34, %40 ], [ %29, %28 ], [ %31, %30 ], [ %34, %49 ], [ %34, %32 ], [ %34, %43 ], [ %34, %37 ], [ %34, %46 ]
  %55 = phi i32 [ %33, %40 ], [ 0, %28 ], [ 1, %30 ], [ %33, %49 ], [ %33, %32 ], [ %33, %43 ], [ %33, %37 ], [ %33, %46 ]
  %56 = phi i32 [ 4, %40 ], [ 0, %28 ], [ 1, %30 ], [ %52, %49 ], [ 2, %32 ], [ 5, %43 ], [ 3, %37 ], [ 6, %46 ], !dbg !1368
    #dbg_value(i32 %56, !577, !DIExpression(), !1368)
  %57 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %54, i32 %56, !dbg !1367
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1385
  %59 = icmp eq i32 %58, 0, !dbg !1386
  br i1 %59, label %60, label %90, !dbg !1387

60:                                               ; preds = %53
  %61 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %54, i32 %55, !dbg !1388
    #dbg_value(ptr addrspace(271) %61, !1343, !DIExpression(), !1344)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 48, !dbg !1390
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1390
  %64 = icmp eq i32 %63, 0, !dbg !1392
  br i1 %64, label %72, label %65, !dbg !1393

65:                                               ; preds = %60
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 52, !dbg !1394
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1394
  %68 = icmp eq i32 %67, 0, !dbg !1397
  br i1 %68, label %71, label %69, !dbg !1398

69:                                               ; preds = %65
  %70 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i32 noundef 1) #11, !dbg !1399
  br label %71, !dbg !1402

71:                                               ; preds = %69, %65
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !1403
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !1404
  br label %72, !dbg !1405

72:                                               ; preds = %71, %60
  %73 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1406
  tail call void @Snd_SetupBank(ptr noundef %73, i32 noundef %0, ptr noundef %1, i32 noundef 1) #13, !dbg !1407
  tail call void @Snd_SendBank(ptr noundef %73, i32 noundef %2) #13, !dbg !1408
  %74 = load i32, ptr addrspace(271) %61, align 4, !dbg !1409
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !1410
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1410
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1411
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !1412
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !1412
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1413
    #dbg_value(i32 %0, !193, !DIExpression(), !1414)
    #dbg_value(i32 %74, !194, !DIExpression(), !1414)
    #dbg_value(ptr %77, !195, !DIExpression(), !1414)
    #dbg_value(ptr %80, !196, !DIExpression(), !1414)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1416
  store i32 %74, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !1417
  %81 = ptrtoint ptr %77 to i64, !dbg !1418
  %82 = trunc i64 %81 to i32, !dbg !1418
  store i32 %82, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 8), align 4, !dbg !1419
  %83 = ptrtoint ptr %80 to i64, !dbg !1420
  %84 = trunc i64 %83 to i32, !dbg !1420
  store i32 %84, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 12), align 4, !dbg !1421
    #dbg_value(i32 3, !77, !DIExpression(), !1422)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1422)
    #dbg_value(i32 16, !79, !DIExpression(), !1422)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1424
  %85 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1425
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 64, !dbg !1426
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1427
  %88 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !1428
  %89 = tail call i32 @sceSifCallRpc(ptr noundef %87, i32 noundef 3, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 16, ptr noundef %88, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1429
  br label %90, !dbg !1430

90:                                               ; preds = %72, %53
  ret void, !dbg !1431
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Snd_IsBankLoaded(i32 noundef %0) local_unnamed_addr #6 !dbg !1142 {
    #dbg_value(i32 %0, !1141, !DIExpression(), !1432)
  %2 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1433
    #dbg_value(i32 %0, !576, !DIExpression(), !1434)
    #dbg_value(i32 0, !577, !DIExpression(), !1434)
    #dbg_value(i32 0, !578, !DIExpression(), !1434)
    #dbg_value(i32 0, !578, !DIExpression(), !1434)
  %3 = and i32 %0, 1, !dbg !1436
  %4 = icmp eq i32 %3, 0, !dbg !1437
  br i1 %4, label %5, label %27, !dbg !1438

5:                                                ; preds = %1
    #dbg_value(i32 1, !578, !DIExpression(), !1434)
  %6 = and i32 %0, 2, !dbg !1436
  %7 = icmp eq i32 %6, 0, !dbg !1439
  br i1 %7, label %8, label %27, !dbg !1440

8:                                                ; preds = %5
    #dbg_value(i32 2, !578, !DIExpression(), !1434)
  %9 = and i32 %0, 4, !dbg !1436
  %10 = icmp eq i32 %9, 0, !dbg !1441
  br i1 %10, label %11, label %27, !dbg !1442

11:                                               ; preds = %8
    #dbg_value(i32 3, !578, !DIExpression(), !1434)
  %12 = and i32 %0, 8, !dbg !1436
  %13 = icmp eq i32 %12, 0, !dbg !1443
  br i1 %13, label %14, label %27, !dbg !1444

14:                                               ; preds = %11
    #dbg_value(i32 4, !578, !DIExpression(), !1434)
  %15 = and i32 %0, 16, !dbg !1436
  %16 = icmp eq i32 %15, 0, !dbg !1445
  br i1 %16, label %17, label %27, !dbg !1446

17:                                               ; preds = %14
    #dbg_value(i32 5, !578, !DIExpression(), !1434)
  %18 = and i32 %0, 32, !dbg !1436
  %19 = icmp eq i32 %18, 0, !dbg !1447
  br i1 %19, label %20, label %27, !dbg !1448

20:                                               ; preds = %17
    #dbg_value(i32 6, !578, !DIExpression(), !1434)
  %21 = and i32 %0, 64, !dbg !1436
  %22 = icmp eq i32 %21, 0, !dbg !1449
  br i1 %22, label %23, label %27, !dbg !1450

23:                                               ; preds = %20
    #dbg_value(i32 7, !578, !DIExpression(), !1434)
  %24 = and i32 %0, 128, !dbg !1436
  %25 = icmp eq i32 %24, 0, !dbg !1451
  %26 = select i1 %25, i32 0, i32 7, !dbg !1452
  br label %27, !dbg !1452

27:                                               ; preds = %1, %5, %8, %11, %14, %17, %20, %23
  %28 = phi i32 [ 4, %14 ], [ 0, %1 ], [ 1, %5 ], [ %26, %23 ], [ 2, %8 ], [ 5, %17 ], [ 3, %11 ], [ 6, %20 ], !dbg !1434
    #dbg_value(i32 %28, !577, !DIExpression(), !1434)
  %29 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %2, i32 %28, !dbg !1433
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1453
  %31 = icmp ne i32 %30, 0, !dbg !1454
  %32 = zext i1 %31 to i32, !dbg !1455
  ret i32 %32, !dbg !1456
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_ReloadBank(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1457 {
    #dbg_value(i32 %0, !1459, !DIExpression(), !1465)
    #dbg_value(ptr %1, !1460, !DIExpression(), !1465)
    #dbg_value(i32 %2, !1461, !DIExpression(), !1465)
  switch i32 %0, label %85 [
    i32 8, label %4
    i32 16, label %4
    i32 32, label %4
  ], !dbg !1466

4:                                                ; preds = %3, %3, %3
    #dbg_value(i32 poison, !1462, !DIExpression(), !1465)
    #dbg_value(i32 %0, !576, !DIExpression(), !1467)
    #dbg_value(i32 0, !577, !DIExpression(), !1467)
    #dbg_value(i32 0, !578, !DIExpression(), !1467)
  %5 = and i32 %0, 1, !dbg !1469
  %6 = icmp eq i32 %5, 0, !dbg !1470
  br i1 %6, label %7, label %24, !dbg !1471

7:                                                ; preds = %4
    #dbg_value(i32 1, !578, !DIExpression(), !1467)
  %8 = and i32 %0, 2, !dbg !1469
  %9 = icmp eq i32 %8, 0, !dbg !1472
  br i1 %9, label %10, label %26, !dbg !1473

10:                                               ; preds = %7
    #dbg_value(i32 2, !578, !DIExpression(), !1467)
  %11 = and i32 %0, 4, !dbg !1469
  %12 = icmp eq i32 %11, 0, !dbg !1474
  br i1 %12, label %13, label %28, !dbg !1475

13:                                               ; preds = %10
    #dbg_value(i32 3, !578, !DIExpression(), !1467)
  %14 = and i32 %0, 8, !dbg !1469
  %15 = icmp eq i32 %14, 0, !dbg !1476
  br i1 %15, label %16, label %28, !dbg !1477

16:                                               ; preds = %13
    #dbg_value(i32 4, !578, !DIExpression(), !1467)
  %17 = and i32 %0, 16, !dbg !1469
  %18 = icmp eq i32 %17, 0, !dbg !1478
  br i1 %18, label %19, label %28, !dbg !1479

19:                                               ; preds = %16
    #dbg_value(i32 5, !578, !DIExpression(), !1467)
  %20 = and i32 %0, 32, !dbg !1469
  %21 = icmp eq i32 %20, 0, !dbg !1480
  br i1 %21, label %28, label %22, !dbg !1481

22:                                               ; preds = %19
    #dbg_value(i32 5, !577, !DIExpression(), !1467)
    #dbg_value(i32 5, !1463, !DIExpression(), !1465)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1482)
  %23 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1485
    #dbg_value(i32 %0, !576, !DIExpression(), !1486)
    #dbg_value(i32 0, !577, !DIExpression(), !1486)
    #dbg_value(i32 5, !578, !DIExpression(), !1486)
  br label %43, !dbg !1488

24:                                               ; preds = %4
    #dbg_value(i32 0, !577, !DIExpression(), !1467)
    #dbg_value(i32 0, !1463, !DIExpression(), !1465)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1482)
  %25 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1485
    #dbg_value(i32 %0, !576, !DIExpression(), !1486)
    #dbg_value(i32 0, !577, !DIExpression(), !1486)
    #dbg_value(i32 0, !578, !DIExpression(), !1486)
  br label %43, !dbg !1489

26:                                               ; preds = %7
    #dbg_value(i32 1, !577, !DIExpression(), !1467)
    #dbg_value(i32 1, !1463, !DIExpression(), !1465)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1482)
  %27 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1485
    #dbg_value(i32 %0, !576, !DIExpression(), !1486)
    #dbg_value(i32 0, !577, !DIExpression(), !1486)
    #dbg_value(i32 1, !578, !DIExpression(), !1486)
  br label %43, !dbg !1490

28:                                               ; preds = %19, %10, %13, %16
  %29 = phi i32 [ 0, %19 ], [ 2, %10 ], [ 4, %16 ], [ 3, %13 ]
    #dbg_value(i32 %29, !577, !DIExpression(), !1467)
    #dbg_value(i32 %29, !1463, !DIExpression(), !1465)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1482)
  %30 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1485
    #dbg_value(i32 %0, !576, !DIExpression(), !1486)
    #dbg_value(i32 0, !577, !DIExpression(), !1486)
    #dbg_value(i32 2, !578, !DIExpression(), !1486)
  %31 = and i32 %0, 4, !dbg !1491
  %32 = icmp eq i32 %31, 0, !dbg !1492
  br i1 %32, label %33, label %43, !dbg !1493

33:                                               ; preds = %28
    #dbg_value(i32 3, !578, !DIExpression(), !1486)
  %34 = and i32 %0, 8, !dbg !1491
  %35 = icmp eq i32 %34, 0, !dbg !1494
  br i1 %35, label %36, label %43, !dbg !1495

36:                                               ; preds = %33
    #dbg_value(i32 4, !578, !DIExpression(), !1486)
  %37 = and i32 %0, 16, !dbg !1491
  %38 = icmp eq i32 %37, 0, !dbg !1496
  br i1 %38, label %39, label %43, !dbg !1497

39:                                               ; preds = %36
    #dbg_value(i32 5, !578, !DIExpression(), !1486)
  %40 = and i32 %0, 32, !dbg !1491
  %41 = icmp eq i32 %40, 0, !dbg !1498
  %42 = select i1 %41, i32 0, i32 5, !dbg !1499
  br label %43, !dbg !1499

43:                                               ; preds = %26, %39, %22, %24, %28, %33, %36
  %44 = phi ptr addrspace(271) [ %30, %36 ], [ %25, %24 ], [ %27, %26 ], [ %23, %22 ], [ %30, %28 ], [ %30, %39 ], [ %30, %33 ]
  %45 = phi i32 [ %29, %36 ], [ 0, %24 ], [ 1, %26 ], [ 5, %22 ], [ %29, %28 ], [ %29, %39 ], [ %29, %33 ]
  %46 = phi i32 [ 4, %36 ], [ 0, %24 ], [ 1, %26 ], [ 5, %22 ], [ 2, %28 ], [ %42, %39 ], [ 3, %33 ], !dbg !1486
    #dbg_value(i32 %46, !577, !DIExpression(), !1486)
  %47 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %44, i32 %46, !dbg !1485
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1500
  %49 = icmp eq i32 %48, 0, !dbg !1501
  br i1 %49, label %85, label %50, !dbg !1502

50:                                               ; preds = %43
  %51 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %44, i32 %45, !dbg !1503
    #dbg_value(ptr addrspace(271) %51, !1464, !DIExpression(), !1465)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 48, !dbg !1505
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1505
  %54 = icmp eq i32 %53, 0, !dbg !1507
  br i1 %54, label %62, label %55, !dbg !1508

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 52, !dbg !1509
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1509
  %58 = icmp eq i32 %57, 0, !dbg !1512
  br i1 %58, label %61, label %59, !dbg !1513

59:                                               ; preds = %55
  %60 = tail call i32 (i32, i32, ...) @func_002967C0(i32 noundef 1, i32 noundef 33008, i32 noundef 1, i32 noundef 1) #11, !dbg !1514
  br label %61, !dbg !1517

61:                                               ; preds = %59, %55
  store i32 0, ptr addrspace(271) %52, align 4, !dbg !1518
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !1519
  br label %62, !dbg !1520

62:                                               ; preds = %61, %50
    #dbg_value(i32 %0, !1521, !DIExpression(), !1524)
    #dbg_value(i32 %0, !450, !DIExpression(), !1526)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1528
    #dbg_value(i32 10, !77, !DIExpression(), !1529)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1529)
    #dbg_value(i32 4, !79, !DIExpression(), !1529)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1531
  %63 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1532
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 64, !dbg !1533
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1534
  %66 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1535
  %67 = tail call i32 @sceSifCallRpc(ptr noundef %65, i32 noundef 10, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %66, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1536
  %68 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1537
  tail call void @Snd_SetupBank(ptr noundef %68, i32 noundef %0, ptr noundef %1, i32 noundef 0) #13, !dbg !1538
  tail call void @Snd_SendBank(ptr noundef %68, i32 noundef %2) #13, !dbg !1539
  %69 = load i32, ptr addrspace(271) %51, align 4, !dbg !1540
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !1541
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1541
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !1542
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !1543
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1543
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1544
    #dbg_value(i32 %0, !193, !DIExpression(), !1545)
    #dbg_value(i32 %69, !194, !DIExpression(), !1545)
    #dbg_value(ptr %72, !195, !DIExpression(), !1545)
    #dbg_value(ptr %75, !196, !DIExpression(), !1545)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1547
  store i32 %69, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !1548
  %76 = ptrtoint ptr %72 to i64, !dbg !1549
  %77 = trunc i64 %76 to i32, !dbg !1549
  store i32 %77, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 8), align 4, !dbg !1550
  %78 = ptrtoint ptr %75 to i64, !dbg !1551
  %79 = trunc i64 %78 to i32, !dbg !1551
  store i32 %79, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 12), align 4, !dbg !1552
    #dbg_value(i32 3, !77, !DIExpression(), !1553)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1553)
    #dbg_value(i32 16, !79, !DIExpression(), !1553)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1555
  %80 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1556
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 64, !dbg !1557
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1558
  %83 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1559
  %84 = tail call i32 @sceSifCallRpc(ptr noundef %82, i32 noundef 3, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 16, ptr noundef %83, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1560
  br label %85, !dbg !1561

85:                                               ; preds = %3, %62, %43
  ret void, !dbg !1562
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_StopBank(i32 noundef %0) local_unnamed_addr #0 !dbg !1522 {
    #dbg_value(i32 %0, !1521, !DIExpression(), !1563)
    #dbg_value(i32 %0, !450, !DIExpression(), !1564)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1566
    #dbg_value(i32 10, !77, !DIExpression(), !1567)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1567)
    #dbg_value(i32 4, !79, !DIExpression(), !1567)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1569
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1570
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1571
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1572
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1573
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 10, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1574
  ret void, !dbg !1575
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_LoadBankFile(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1576 {
    #dbg_value(i32 %0, !1580, !DIExpression(), !1583)
    #dbg_value(i32 %1, !1581, !DIExpression(), !1583)
  %3 = tail call ptr @File_LoadSync(i32 noundef %1, ptr noundef null, i32 noundef 0) #11, !dbg !1584
    #dbg_value(ptr addrspace(271) poison, !1582, !DIExpression(), !1583)
  tail call void @Snd_LoadBank(i32 noundef %0, ptr noundef %3, i32 noundef 1) #13, !dbg !1585
  tail call void @Heap_Free(ptr noundef %3) #11, !dbg !1586
  ret void, !dbg !1587
}

; Function Attrs: noimplicitfloat
declare !dbg !1588 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1592 dso_local void @SpuHeap_Free(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Snd_IsUploadDone() local_unnamed_addr #6 !dbg !1593 {
  %1 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1598
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(), !1599)
    #dbg_value(i32 1, !1596, !DIExpression(), !1599)
    #dbg_value(i32 0, !1597, !DIExpression(), !1599)
    #dbg_value(i32 0, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(), !1599)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1600
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1600
  %4 = icmp eq i32 %3, 0, !dbg !1604
  br i1 %4, label %5, label %34, !dbg !1605

5:                                                ; preds = %0
    #dbg_value(i32 1, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 76, DW_OP_stack_value), !1599)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 124, !dbg !1600
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1600
  %8 = icmp eq i32 %7, 0, !dbg !1606
  br i1 %8, label %9, label %34, !dbg !1607

9:                                                ; preds = %5
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 76, DW_OP_stack_value), !1599)
    #dbg_value(i32 2, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 152, DW_OP_stack_value), !1599)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 200, !dbg !1600
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1600
  %12 = icmp eq i32 %11, 0, !dbg !1608
  br i1 %12, label %13, label %34, !dbg !1609

13:                                               ; preds = %9
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 152, DW_OP_stack_value), !1599)
    #dbg_value(i32 3, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 228, DW_OP_stack_value), !1599)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 276, !dbg !1600
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1600
  %16 = icmp eq i32 %15, 0, !dbg !1610
  br i1 %16, label %17, label %34, !dbg !1611

17:                                               ; preds = %13
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 228, DW_OP_stack_value), !1599)
    #dbg_value(i32 4, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 304, DW_OP_stack_value), !1599)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 352, !dbg !1600
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1600
  %20 = icmp eq i32 %19, 0, !dbg !1612
  br i1 %20, label %21, label %34, !dbg !1613

21:                                               ; preds = %17
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 304, DW_OP_stack_value), !1599)
    #dbg_value(i32 5, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 380, DW_OP_stack_value), !1599)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 428, !dbg !1600
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1600
  %24 = icmp eq i32 %23, 0, !dbg !1614
  br i1 %24, label %25, label %34, !dbg !1615

25:                                               ; preds = %21
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 380, DW_OP_stack_value), !1599)
    #dbg_value(i32 6, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 456, DW_OP_stack_value), !1599)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504, !dbg !1600
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1600
  %28 = icmp eq i32 %27, 0, !dbg !1616
  br i1 %28, label %29, label %34, !dbg !1617

29:                                               ; preds = %25
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 456, DW_OP_stack_value), !1599)
    #dbg_value(i32 7, !1597, !DIExpression(), !1599)
    #dbg_value(ptr addrspace(271) %1, !1595, !DIExpression(DW_OP_plus_uconst, 532, DW_OP_stack_value), !1599)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 580, !dbg !1600
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1600
  %32 = icmp eq i32 %31, 0, !dbg !1618
  %33 = zext i1 %32 to i32, !dbg !1619
  br label %34, !dbg !1619

34:                                               ; preds = %29, %25, %21, %17, %13, %9, %5, %0
  %35 = phi i32 [ 0, %17 ], [ 0, %0 ], [ 0, %5 ], [ %33, %29 ], [ 0, %9 ], [ 0, %21 ], [ 0, %13 ], [ 0, %25 ], !dbg !1599
    #dbg_value(i32 %35, !1596, !DIExpression(), !1599)
  ret i32 %35, !dbg !1620
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_PushSpuMark() local_unnamed_addr #0 !dbg !1621 {
  %1 = tail call i32 @SpuHeap_GetFreeSize() #11, !dbg !1622
  %2 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1623
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 616, !dbg !1624
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 612, !dbg !1625
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1625
  %6 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %5, !dbg !1623
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !1626
  %7 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1627
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 612, !dbg !1628
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1629
  %10 = add nsw i32 %9, 1, !dbg !1630
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !1631
  ret void, !dbg !1632
}

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local i32 @SpuHeap_GetFreeSize() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Snd_PopSpuMark() local_unnamed_addr #0 !dbg !1634 {
  %1 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1635
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 612, !dbg !1636
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1637
  %4 = add nsw i32 %3, -1, !dbg !1638
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !1639
  %5 = tail call i32 @SpuHeap_GetFreeSize() #11, !dbg !1640
  ret i32 %5, !dbg !1641
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SetStereo(i32 noundef %0) local_unnamed_addr #0 !dbg !1642 {
    #dbg_value(i32 %0, !1644, !DIExpression(), !1645)
  %2 = icmp eq i32 %0, 0, !dbg !1646
    #dbg_value(i32 5, !77, !DIExpression(), !1648)
    #dbg_value(i32 5, !77, !DIExpression(), !1652)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1648)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1652)
    #dbg_value(i32 4, !79, !DIExpression(), !1648)
    #dbg_value(i32 4, !79, !DIExpression(), !1652)
  %3 = zext i1 %2 to i32
  store i32 %3, ptr @gSndRpcBuf, align 4, !dbg !1656
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1658
  %4 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1660
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1661
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1662
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1663
  %8 = tail call i32 @sceSifCallRpc(ptr noundef %6, i32 noundef 5, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %7, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1664
  tail call void @Adx_SetMono(i32 noundef %3) #11, !dbg !1657
  ret void, !dbg !1665
}

; Function Attrs: noimplicitfloat
declare !dbg !1666 dso_local void @Adx_SetMono(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 65536) i32 @Snd_PlaySe(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1668 {
    #dbg_value(i32 %0, !1672, !DIExpression(), !1674)
    #dbg_value(i32 %1, !1673, !DIExpression(), !1674)
  %3 = tail call i32 @Snd_PlaySeEx(i32 noundef %0, i32 noundef %1, i32 noundef 64, i32 noundef 0, i32 noundef 0) #13, !dbg !1675
  ret i32 %3, !dbg !1676
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 65536) i32 @Snd_PlaySeEx(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1677 {
    #dbg_value(i32 %0, !1681, !DIExpression(), !1696)
    #dbg_value(i32 %1, !1682, !DIExpression(), !1696)
    #dbg_value(i32 %2, !1683, !DIExpression(), !1696)
    #dbg_value(i32 %3, !1684, !DIExpression(), !1696)
    #dbg_value(i32 %4, !1685, !DIExpression(), !1696)
    #dbg_value(i32 %0, !576, !DIExpression(), !1697)
    #dbg_value(i32 0, !577, !DIExpression(), !1697)
    #dbg_value(i32 0, !578, !DIExpression(), !1697)
  %6 = and i32 %0, 1, !dbg !1699
  %7 = icmp eq i32 %6, 0, !dbg !1700
  br i1 %7, label %8, label %30, !dbg !1701

8:                                                ; preds = %5
    #dbg_value(i32 1, !578, !DIExpression(), !1697)
  %9 = and i32 %0, 2, !dbg !1699
  %10 = icmp eq i32 %9, 0, !dbg !1702
  br i1 %10, label %11, label %32, !dbg !1703

11:                                               ; preds = %8
    #dbg_value(i32 2, !578, !DIExpression(), !1697)
  %12 = and i32 %0, 4, !dbg !1699
  %13 = icmp eq i32 %12, 0, !dbg !1704
  br i1 %13, label %14, label %34, !dbg !1705

14:                                               ; preds = %11
    #dbg_value(i32 3, !578, !DIExpression(), !1697)
  %15 = and i32 %0, 8, !dbg !1699
  %16 = icmp eq i32 %15, 0, !dbg !1706
  br i1 %16, label %17, label %34, !dbg !1707

17:                                               ; preds = %14
    #dbg_value(i32 4, !578, !DIExpression(), !1697)
  %18 = and i32 %0, 16, !dbg !1699
  %19 = icmp eq i32 %18, 0, !dbg !1708
  br i1 %19, label %20, label %34, !dbg !1709

20:                                               ; preds = %17
    #dbg_value(i32 5, !578, !DIExpression(), !1697)
  %21 = and i32 %0, 32, !dbg !1699
  %22 = icmp eq i32 %21, 0, !dbg !1710
  br i1 %22, label %23, label %34, !dbg !1711

23:                                               ; preds = %20
    #dbg_value(i32 6, !578, !DIExpression(), !1697)
  %24 = and i32 %0, 64, !dbg !1699
  %25 = icmp eq i32 %24, 0, !dbg !1712
  br i1 %25, label %26, label %34, !dbg !1713

26:                                               ; preds = %23
    #dbg_value(i32 7, !578, !DIExpression(), !1697)
  %27 = and i32 %0, 128, !dbg !1699
  %28 = icmp eq i32 %27, 0, !dbg !1714
  %29 = select i1 %28, i32 0, i32 7, !dbg !1715
  br label %34, !dbg !1715

30:                                               ; preds = %5
    #dbg_value(i32 0, !577, !DIExpression(), !1697)
    #dbg_value(i32 0, !1686, !DIExpression(), !1696)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1716)
  %31 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1719
    #dbg_value(i32 %0, !576, !DIExpression(), !1720)
    #dbg_value(i32 0, !577, !DIExpression(), !1720)
    #dbg_value(i32 0, !578, !DIExpression(), !1720)
  br label %55, !dbg !1722

32:                                               ; preds = %8
    #dbg_value(i32 1, !577, !DIExpression(), !1697)
    #dbg_value(i32 1, !1686, !DIExpression(), !1696)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1716)
  %33 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1719
    #dbg_value(i32 %0, !576, !DIExpression(), !1720)
    #dbg_value(i32 0, !577, !DIExpression(), !1720)
    #dbg_value(i32 1, !578, !DIExpression(), !1720)
  br label %55, !dbg !1723

34:                                               ; preds = %11, %14, %17, %20, %23, %26
  %35 = phi i32 [ 4, %17 ], [ %29, %26 ], [ 2, %11 ], [ 5, %20 ], [ 3, %14 ], [ 6, %23 ]
    #dbg_value(i32 %35, !577, !DIExpression(), !1697)
    #dbg_value(i32 %35, !1686, !DIExpression(), !1696)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1716)
  %36 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1719
    #dbg_value(i32 %0, !576, !DIExpression(), !1720)
    #dbg_value(i32 0, !577, !DIExpression(), !1720)
    #dbg_value(i32 2, !578, !DIExpression(), !1720)
  %37 = and i32 %0, 4, !dbg !1724
  %38 = icmp eq i32 %37, 0, !dbg !1725
  br i1 %38, label %39, label %55, !dbg !1726

39:                                               ; preds = %34
    #dbg_value(i32 3, !578, !DIExpression(), !1720)
  %40 = and i32 %0, 8, !dbg !1724
  %41 = icmp eq i32 %40, 0, !dbg !1727
  br i1 %41, label %42, label %55, !dbg !1728

42:                                               ; preds = %39
    #dbg_value(i32 4, !578, !DIExpression(), !1720)
  %43 = and i32 %0, 16, !dbg !1724
  %44 = icmp eq i32 %43, 0, !dbg !1729
  br i1 %44, label %45, label %55, !dbg !1730

45:                                               ; preds = %42
    #dbg_value(i32 5, !578, !DIExpression(), !1720)
  %46 = and i32 %0, 32, !dbg !1724
  %47 = icmp eq i32 %46, 0, !dbg !1731
  br i1 %47, label %48, label %55, !dbg !1732

48:                                               ; preds = %45
    #dbg_value(i32 6, !578, !DIExpression(), !1720)
  %49 = and i32 %0, 64, !dbg !1724
  %50 = icmp eq i32 %49, 0, !dbg !1733
  br i1 %50, label %51, label %55, !dbg !1734

51:                                               ; preds = %48
    #dbg_value(i32 7, !578, !DIExpression(), !1720)
  %52 = and i32 %0, 128, !dbg !1724
  %53 = icmp eq i32 %52, 0, !dbg !1735
  %54 = select i1 %53, i32 0, i32 7, !dbg !1736
  br label %55, !dbg !1736

55:                                               ; preds = %32, %30, %34, %39, %42, %45, %48, %51
  %56 = phi ptr addrspace(271) [ %36, %42 ], [ %31, %30 ], [ %33, %32 ], [ %36, %51 ], [ %36, %34 ], [ %36, %45 ], [ %36, %39 ], [ %36, %48 ]
  %57 = phi i32 [ %35, %42 ], [ 0, %30 ], [ 1, %32 ], [ %35, %51 ], [ %35, %34 ], [ %35, %45 ], [ %35, %39 ], [ %35, %48 ]
  %58 = phi i32 [ 4, %42 ], [ 0, %30 ], [ 1, %32 ], [ %54, %51 ], [ 2, %34 ], [ 5, %45 ], [ 3, %39 ], [ 6, %48 ], !dbg !1720
    #dbg_value(i32 %58, !577, !DIExpression(), !1720)
  %59 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %56, i32 %58, !dbg !1719
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1737
  %61 = icmp eq i32 %60, 0, !dbg !1738
  br i1 %61, label %127, label %62, !dbg !1739

62:                                               ; preds = %55
  %63 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %56, i32 %57, !dbg !1740
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 48, !dbg !1742
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1742
  %66 = icmp eq i32 %65, 0, !dbg !1743
  br i1 %66, label %67, label %127, !dbg !1744

67:                                               ; preds = %62
  switch i32 %0, label %73 [
    i32 16, label %68
    i32 32, label %69
  ], !dbg !1745

68:                                               ; preds = %67
    #dbg_value(i32 0, !1687, !DIExpression(), !1696)
  br label %69

69:                                               ; preds = %67, %68
  %70 = phi i32 [ 1, %67 ], [ 0, %68 ], !dbg !1747
    #dbg_value(i32 %70, !1687, !DIExpression(), !1696)
  %71 = tail call i32 @BtlScript_IsSlotBusy(i32 noundef %70, i32 noundef 0) #11, !dbg !1748
  %72 = icmp eq i32 %71, 0, !dbg !1750
  br i1 %72, label %73, label %127, !dbg !1751

73:                                               ; preds = %67, %69
    #dbg_label(!1688, !1752)
    #dbg_value(i32 %57, !605, !DIExpression(), !1753)
    #dbg_value(i32 poison, !606, !DIExpression(), !1753)
    #dbg_value(i32 %3, !621, !DIExpression(), !1755)
    #dbg_value(i32 poison, !622, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1755)
    #dbg_value(i32 poison, !1684, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1696)
    #dbg_value(i32 %4, !629, !DIExpression(), !1757)
    #dbg_value(i32 poison, !630, !DIExpression(), !1757)
    #dbg_value(i32 poison, !1685, !DIExpression(), !1696)
    #dbg_value(i32 poison, !1683, !DIExpression(), !1696)
    #dbg_value(i32 poison, !1689, !DIExpression(), !1759)
    #dbg_value(i32 poison, !1691, !DIExpression(), !1759)
    #dbg_value(i32 poison, !1692, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1759)
    #dbg_value(i32 poison, !1693, !DIExpression(), !1759)
    #dbg_value(i32 %1, !1694, !DIExpression(), !1759)
    #dbg_value(i32 %0, !1695, !DIExpression(), !1759)
    #dbg_value(i32 %0, !231, !DIExpression(), !1760)
    #dbg_value(i32 %1, !232, !DIExpression(), !1760)
    #dbg_value(i32 poison, !233, !DIExpression(), !1760)
    #dbg_value(i32 poison, !234, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1760)
    #dbg_value(i32 poison, !235, !DIExpression(), !1760)
    #dbg_value(i32 poison, !236, !DIExpression(), !1760)
  %74 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1762
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 104, !dbg !1763
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1764
  %77 = icmp ugt i32 %76, 31, !dbg !1765
  %78 = icmp ugt i32 %1, 255
  %79 = or i1 %78, %77, !dbg !1766
  br i1 %79, label %127, label %80, !dbg !1766

80:                                               ; preds = %73
  %81 = tail call i32 @Snd_IsLoopSe(i32 noundef %0, i32 noundef %1) #13, !dbg !1767
    #dbg_value(i32 %81, !1689, !DIExpression(), !1759)
    #dbg_value(i32 %81, !236, !DIExpression(), !1760)
  %82 = load i32, ptr @gPortSeSilent, align 4, !dbg !1768
  %83 = icmp eq i32 %82, 0, !dbg !1770
  %84 = zext nneg i32 %57 to i64, !dbg !1771
  %85 = getelementptr inbounds nuw i32, ptr @gSndBankVolume, i64 %84, !dbg !1771
  %86 = load i32, ptr %85, align 4, !dbg !1771
    #dbg_value(!DIArgList(i32 %86, i32 %2), !606, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_mul, DW_OP_stack_value), !1753)
  %87 = mul nsw i32 %86, %2, !dbg !1772
    #dbg_value(i32 %87, !606, !DIExpression(), !1753)
  %88 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1773
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 5804, !dbg !1774
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1774
    #dbg_value(!DIArgList(i32 %87, i32 %90), !606, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_mul, DW_OP_stack_value), !1753)
  %91 = mul nsw i32 %87, %90, !dbg !1775
    #dbg_value(i32 %91, !606, !DIExpression(), !1753)
  %92 = sdiv i32 %91, 1152, !dbg !1776
  %93 = tail call i32 @llvm.smax.i32(i32 %92, i32 0), !dbg !1777
  %94 = tail call range(i32 0, 128) i32 @llvm.umin.i32(i32 %93, i32 127), !dbg !1777
    #dbg_value(i32 %94, !606, !DIExpression(), !1753)
    #dbg_value(i32 poison, !1683, !DIExpression(), !1696)
    #dbg_value(i32 poison, !1693, !DIExpression(), !1759)
    #dbg_value(i32 poison, !233, !DIExpression(), !1760)
  %95 = sitofp i32 %4 to float, !dbg !1778
  %96 = fmul float %95, 1.875000e+01, !dbg !1779
  %97 = fptosi float %96 to i32, !dbg !1780
  %98 = tail call i32 @llvm.smax.i32(i32 %97, i32 -1200), !dbg !1781
  %99 = tail call range(i32 -1200, 1201) i32 @llvm.smin.i32(i32 %98, i32 1200), !dbg !1781
    #dbg_value(i32 %99, !630, !DIExpression(), !1757)
    #dbg_value(i32 %99, !1685, !DIExpression(), !1696)
    #dbg_value(i32 %99, !1691, !DIExpression(), !1759)
    #dbg_value(i32 %99, !235, !DIExpression(), !1760)
  %100 = tail call i32 @llvm.smax.i32(i32 %3, i32 -64), !dbg !1782
  %101 = tail call i32 @llvm.smin.i32(i32 %100, i32 63), !dbg !1782
    #dbg_value(i32 %101, !622, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1755)
    #dbg_value(i32 %101, !1684, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1696)
    #dbg_value(i32 %101, !1692, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1759)
    #dbg_value(i32 %101, !234, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1760)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 108, !dbg !1783
  %103 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %102, i32 %76, !dbg !1784
    #dbg_value(ptr addrspace(271) %103, !237, !DIExpression(), !1760)
  %104 = trunc i32 %81 to i8, !dbg !1785
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1, !dbg !1786
  store i8 %104, ptr addrspace(271) %105, align 1, !dbg !1787
  %106 = trunc i32 %0 to i8, !dbg !1788
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 4, !dbg !1789
  store i8 %106, ptr addrspace(271) %107, align 4, !dbg !1790
  %108 = trunc nuw i32 %1 to i8, !dbg !1791
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 5, !dbg !1792
  store i8 %108, ptr addrspace(271) %109, align 1, !dbg !1793
  %110 = trunc nuw nsw i32 %94 to i8, !dbg !1794
  %111 = select i1 %83, i8 %110, i8 0, !dbg !1795
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 6, !dbg !1796
  store i8 %111, ptr addrspace(271) %112, align 2, !dbg !1797
  %113 = trunc nsw i32 %101 to i8, !dbg !1798
  %114 = add nsw i8 %113, 64, !dbg !1798
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 7, !dbg !1799
  store i8 %114, ptr addrspace(271) %115, align 1, !dbg !1800
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 8, !dbg !1801
  store i32 %99, ptr addrspace(271) %116, align 4, !dbg !1802
  store i8 0, ptr addrspace(271) %103, align 4, !dbg !1803
  %117 = load i16, ptr @gSndSerial, align 2, !dbg !1804
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 2, !dbg !1805
  store i16 %117, ptr addrspace(271) %118, align 2, !dbg !1806
  %119 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1807
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 104, !dbg !1808
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1809
  %122 = add i32 %121, 1, !dbg !1810
  store i32 %122, ptr addrspace(271) %120, align 4, !dbg !1811
  %123 = load i16, ptr @gSndSerial, align 2, !dbg !1812
  %124 = add i16 %123, 1, !dbg !1813
  store i16 %124, ptr @gSndSerial, align 2, !dbg !1814
  %125 = load i16, ptr addrspace(271) %118, align 2, !dbg !1815
  %126 = zext i16 %125 to i32, !dbg !1816
  br label %127, !dbg !1817

127:                                              ; preds = %80, %73, %69, %62, %55
  %128 = phi i32 [ -1, %55 ], [ -1, %69 ], [ -1, %62 ], [ %126, %80 ], [ -1, %73 ], !dbg !1696
  ret i32 %128, !dbg !1818
}

; Function Attrs: noimplicitfloat
declare !dbg !1819 dso_local i32 @BtlScript_IsSlotBusy(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Snd_IsLoopSe(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1820 {
    #dbg_value(i32 %0, !1822, !DIExpression(), !1826)
    #dbg_value(i32 %1, !1823, !DIExpression(), !1826)
    #dbg_value(i32 %0, !576, !DIExpression(), !1827)
    #dbg_value(i32 0, !577, !DIExpression(), !1827)
    #dbg_value(i32 0, !578, !DIExpression(), !1827)
  %3 = and i32 %0, 1, !dbg !1829
  %4 = icmp eq i32 %3, 0, !dbg !1830
  br i1 %4, label %5, label %27, !dbg !1831

5:                                                ; preds = %2
    #dbg_value(i32 1, !578, !DIExpression(), !1827)
  %6 = and i32 %0, 2, !dbg !1829
  %7 = icmp eq i32 %6, 0, !dbg !1832
  br i1 %7, label %8, label %29, !dbg !1833

8:                                                ; preds = %5
    #dbg_value(i32 2, !578, !DIExpression(), !1827)
  %9 = and i32 %0, 4, !dbg !1829
  %10 = icmp eq i32 %9, 0, !dbg !1834
  br i1 %10, label %11, label %31, !dbg !1835

11:                                               ; preds = %8
    #dbg_value(i32 3, !578, !DIExpression(), !1827)
  %12 = and i32 %0, 8, !dbg !1829
  %13 = icmp eq i32 %12, 0, !dbg !1836
  br i1 %13, label %14, label %31, !dbg !1837

14:                                               ; preds = %11
    #dbg_value(i32 4, !578, !DIExpression(), !1827)
  %15 = and i32 %0, 16, !dbg !1829
  %16 = icmp eq i32 %15, 0, !dbg !1838
  br i1 %16, label %17, label %31, !dbg !1839

17:                                               ; preds = %14
    #dbg_value(i32 5, !578, !DIExpression(), !1827)
  %18 = and i32 %0, 32, !dbg !1829
  %19 = icmp eq i32 %18, 0, !dbg !1840
  br i1 %19, label %20, label %31, !dbg !1841

20:                                               ; preds = %17
    #dbg_value(i32 6, !578, !DIExpression(), !1827)
  %21 = and i32 %0, 64, !dbg !1829
  %22 = icmp eq i32 %21, 0, !dbg !1842
  br i1 %22, label %23, label %31, !dbg !1843

23:                                               ; preds = %20
    #dbg_value(i32 7, !578, !DIExpression(), !1827)
  %24 = and i32 %0, 128, !dbg !1829
  %25 = icmp eq i32 %24, 0, !dbg !1844
  %26 = select i1 %25, i32 0, i32 7, !dbg !1845
  br label %31, !dbg !1845

27:                                               ; preds = %2
    #dbg_value(i32 0, !577, !DIExpression(), !1827)
    #dbg_value(i32 0, !1824, !DIExpression(), !1826)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1846)
  %28 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1849
    #dbg_value(i32 %0, !576, !DIExpression(), !1850)
    #dbg_value(i32 0, !577, !DIExpression(), !1850)
    #dbg_value(i32 0, !578, !DIExpression(), !1850)
  br label %52, !dbg !1852

29:                                               ; preds = %5
    #dbg_value(i32 1, !577, !DIExpression(), !1827)
    #dbg_value(i32 1, !1824, !DIExpression(), !1826)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1846)
  %30 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1849
    #dbg_value(i32 %0, !576, !DIExpression(), !1850)
    #dbg_value(i32 0, !577, !DIExpression(), !1850)
    #dbg_value(i32 1, !578, !DIExpression(), !1850)
  br label %52, !dbg !1853

31:                                               ; preds = %8, %11, %14, %17, %20, %23
  %32 = phi i32 [ 4, %14 ], [ %26, %23 ], [ 2, %8 ], [ 5, %17 ], [ 3, %11 ], [ 6, %20 ]
    #dbg_value(i32 %32, !577, !DIExpression(), !1827)
    #dbg_value(i32 %32, !1824, !DIExpression(), !1826)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1846)
  %33 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1849
    #dbg_value(i32 %0, !576, !DIExpression(), !1850)
    #dbg_value(i32 0, !577, !DIExpression(), !1850)
    #dbg_value(i32 2, !578, !DIExpression(), !1850)
  %34 = and i32 %0, 4, !dbg !1854
  %35 = icmp eq i32 %34, 0, !dbg !1855
  br i1 %35, label %36, label %52, !dbg !1856

36:                                               ; preds = %31
    #dbg_value(i32 3, !578, !DIExpression(), !1850)
  %37 = and i32 %0, 8, !dbg !1854
  %38 = icmp eq i32 %37, 0, !dbg !1857
  br i1 %38, label %39, label %52, !dbg !1858

39:                                               ; preds = %36
    #dbg_value(i32 4, !578, !DIExpression(), !1850)
  %40 = and i32 %0, 16, !dbg !1854
  %41 = icmp eq i32 %40, 0, !dbg !1859
  br i1 %41, label %42, label %52, !dbg !1860

42:                                               ; preds = %39
    #dbg_value(i32 5, !578, !DIExpression(), !1850)
  %43 = and i32 %0, 32, !dbg !1854
  %44 = icmp eq i32 %43, 0, !dbg !1861
  br i1 %44, label %45, label %52, !dbg !1862

45:                                               ; preds = %42
    #dbg_value(i32 6, !578, !DIExpression(), !1850)
  %46 = and i32 %0, 64, !dbg !1854
  %47 = icmp eq i32 %46, 0, !dbg !1863
  br i1 %47, label %48, label %52, !dbg !1864

48:                                               ; preds = %45
    #dbg_value(i32 7, !578, !DIExpression(), !1850)
  %49 = and i32 %0, 128, !dbg !1854
  %50 = icmp eq i32 %49, 0, !dbg !1865
  %51 = select i1 %50, i32 0, i32 7, !dbg !1866
  br label %52, !dbg !1866

52:                                               ; preds = %29, %27, %31, %36, %39, %42, %45, %48
  %53 = phi ptr addrspace(271) [ %33, %39 ], [ %28, %27 ], [ %30, %29 ], [ %33, %48 ], [ %33, %31 ], [ %33, %42 ], [ %33, %36 ], [ %33, %45 ]
  %54 = phi i32 [ %32, %39 ], [ 0, %27 ], [ 1, %29 ], [ %32, %48 ], [ %32, %31 ], [ %32, %42 ], [ %32, %36 ], [ %32, %45 ]
  %55 = phi i32 [ 4, %39 ], [ 0, %27 ], [ 1, %29 ], [ %51, %48 ], [ 2, %31 ], [ 5, %42 ], [ 3, %36 ], [ 6, %45 ], !dbg !1850
    #dbg_value(i32 %55, !577, !DIExpression(), !1850)
  %56 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %53, i32 %55, !dbg !1849
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1867
  %58 = icmp eq i32 %57, 0, !dbg !1868
  br i1 %58, label %69, label %59, !dbg !1869

59:                                               ; preds = %52
  %60 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %53, i32 %54, !dbg !1870
    #dbg_value(ptr addrspace(271) %60, !1825, !DIExpression(), !1826)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 57, !dbg !1872
  %62 = sdiv i32 %1, 8, !dbg !1873
  %63 = getelementptr inbounds i8, ptr addrspace(271) %61, i32 %62, !dbg !1874
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !1874
  %65 = zext i8 %64 to i32, !dbg !1874
  %66 = and i32 %1, 7, !dbg !1875
  %67 = lshr i32 %65, %66, !dbg !1875
  %68 = and i32 %67, 1, !dbg !1876
  br label %69, !dbg !1877

69:                                               ; preds = %52, %59
  %70 = phi i32 [ %68, %59 ], [ undef, %52 ]
  ret i32 %70, !dbg !1878
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Snd_StopSe(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1879 {
    #dbg_value(i32 %0, !1881, !DIExpression(), !1883)
    #dbg_value(i32 %1, !1882, !DIExpression(), !1883)
    #dbg_value(i32 %0, !1141, !DIExpression(), !1884)
  %3 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !1887
    #dbg_value(i32 %0, !576, !DIExpression(), !1888)
    #dbg_value(i32 0, !577, !DIExpression(), !1888)
    #dbg_value(i32 0, !578, !DIExpression(), !1888)
  %4 = and i32 %0, 1, !dbg !1890
  %5 = icmp eq i32 %4, 0, !dbg !1891
  br i1 %5, label %6, label %28, !dbg !1892

6:                                                ; preds = %2
    #dbg_value(i32 1, !578, !DIExpression(), !1888)
  %7 = and i32 %0, 2, !dbg !1890
  %8 = icmp eq i32 %7, 0, !dbg !1893
  br i1 %8, label %9, label %28, !dbg !1894

9:                                                ; preds = %6
    #dbg_value(i32 2, !578, !DIExpression(), !1888)
  %10 = and i32 %0, 4, !dbg !1890
  %11 = icmp eq i32 %10, 0, !dbg !1895
  br i1 %11, label %12, label %28, !dbg !1896

12:                                               ; preds = %9
    #dbg_value(i32 3, !578, !DIExpression(), !1888)
  %13 = and i32 %0, 8, !dbg !1890
  %14 = icmp eq i32 %13, 0, !dbg !1897
  br i1 %14, label %15, label %28, !dbg !1898

15:                                               ; preds = %12
    #dbg_value(i32 4, !578, !DIExpression(), !1888)
  %16 = and i32 %0, 16, !dbg !1890
  %17 = icmp eq i32 %16, 0, !dbg !1899
  br i1 %17, label %18, label %28, !dbg !1900

18:                                               ; preds = %15
    #dbg_value(i32 5, !578, !DIExpression(), !1888)
  %19 = and i32 %0, 32, !dbg !1890
  %20 = icmp eq i32 %19, 0, !dbg !1901
  br i1 %20, label %21, label %28, !dbg !1902

21:                                               ; preds = %18
    #dbg_value(i32 6, !578, !DIExpression(), !1888)
  %22 = and i32 %0, 64, !dbg !1890
  %23 = icmp eq i32 %22, 0, !dbg !1903
  br i1 %23, label %24, label %28, !dbg !1904

24:                                               ; preds = %21
    #dbg_value(i32 7, !578, !DIExpression(), !1888)
  %25 = and i32 %0, 128, !dbg !1890
  %26 = icmp eq i32 %25, 0, !dbg !1905
  %27 = select i1 %26, i32 0, i32 7, !dbg !1906
  br label %28, !dbg !1906

28:                                               ; preds = %2, %6, %9, %12, %15, %18, %21, %24
  %29 = phi i32 [ 4, %15 ], [ 0, %2 ], [ 1, %6 ], [ %27, %24 ], [ 2, %9 ], [ 5, %18 ], [ 3, %12 ], [ 6, %21 ], !dbg !1888
    #dbg_value(i32 %29, !577, !DIExpression(), !1888)
  %30 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %3, i32 %29, !dbg !1887
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1907
  %32 = icmp eq i32 %31, 0, !dbg !1908
  br i1 %32, label %51, label %33, !dbg !1909

33:                                               ; preds = %28
    #dbg_value(i32 %0, !296, !DIExpression(), !1910)
    #dbg_value(i32 %1, !297, !DIExpression(), !1910)
  %34 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1913
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 104, !dbg !1914
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1915
  %37 = icmp ult i32 %36, 32, !dbg !1916
  %38 = icmp ult i32 %1, 256
  %39 = and i1 %38, %37, !dbg !1917
  br i1 %39, label %40, label %51, !dbg !1917

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 108, !dbg !1918
  %42 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %41, i32 %36, !dbg !1919
    #dbg_value(ptr addrspace(271) %42, !298, !DIExpression(), !1910)
  store i8 1, ptr addrspace(271) %42, align 4, !dbg !1920
  %43 = trunc i32 %0 to i8, !dbg !1921
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !1922
  store i8 %43, ptr addrspace(271) %44, align 4, !dbg !1923
  %45 = trunc nuw i32 %1 to i8, !dbg !1924
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 5, !dbg !1925
  store i8 %45, ptr addrspace(271) %46, align 1, !dbg !1926
  %47 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1927
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 104, !dbg !1928
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1929
  %50 = add i32 %49, 1, !dbg !1930
  store i32 %50, ptr addrspace(271) %48, align 4, !dbg !1931
  br label %51, !dbg !1932

51:                                               ; preds = %40, %33, %28
  ret void, !dbg !1933
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Snd_StopHandle(i32 noundef %0) local_unnamed_addr #3 !dbg !1934 {
    #dbg_value(i32 %0, !1936, !DIExpression(), !1937)
    #dbg_value(i32 %0, !327, !DIExpression(), !1938)
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1940
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !1941
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1942
  %5 = icmp ult i32 %4, 32, !dbg !1943
  %6 = icmp sgt i32 %0, -1
  %7 = and i1 %6, %5, !dbg !1944
  br i1 %7, label %8, label %17, !dbg !1944

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 108, !dbg !1945
  %10 = getelementptr inbounds nuw %struct.SndCmd, ptr addrspace(271) %9, i32 %4, !dbg !1946
    #dbg_value(ptr addrspace(271) %10, !328, !DIExpression(), !1938)
  store i8 2, ptr addrspace(271) %10, align 4, !dbg !1947
  %11 = trunc i32 %0 to i16, !dbg !1948
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2, !dbg !1949
  store i16 %11, ptr addrspace(271) %12, align 2, !dbg !1950
  %13 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1951
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 104, !dbg !1952
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1953
  %16 = add i32 %15, 1, !dbg !1954
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !1955
  br label %17, !dbg !1956

17:                                               ; preds = %1, %8
  ret void, !dbg !1957
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_CmdB(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1958 {
    #dbg_value(i32 %0, !1960, !DIExpression(), !1962)
    #dbg_value(i32 %1, !1961, !DIExpression(), !1962)
    #dbg_value(i32 %0, !356, !DIExpression(), !1963)
    #dbg_value(i32 %1, !357, !DIExpression(), !1963)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1965
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !1966
    #dbg_value(i32 11, !77, !DIExpression(), !1967)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1967)
    #dbg_value(i32 8, !79, !DIExpression(), !1967)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1969
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1970
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1971
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1972
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1973
  %7 = tail call i32 @sceSifCallRpc(ptr noundef %5, i32 noundef 11, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %6, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1974
  ret void, !dbg !1975
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_CmdC(i32 noundef %0) local_unnamed_addr #0 !dbg !1976 {
    #dbg_value(i32 %0, !1978, !DIExpression(), !1979)
    #dbg_value(i32 %0, !372, !DIExpression(), !1980)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1982
    #dbg_value(i32 12, !77, !DIExpression(), !1983)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !1983)
    #dbg_value(i32 4, !79, !DIExpression(), !1983)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !1985
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !1986
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1987
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1988
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1989
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 12, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !1990
  ret void, !dbg !1991
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SetPause(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1992 {
    #dbg_value(i32 %0, !1994, !DIExpression(), !1996)
    #dbg_value(i32 %1, !1995, !DIExpression(), !1996)
    #dbg_value(i32 %0, !434, !DIExpression(), !1997)
    #dbg_value(i32 %1, !435, !DIExpression(), !1997)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !1999
  store i32 %1, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !2000
    #dbg_value(i32 6, !77, !DIExpression(), !2001)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2001)
    #dbg_value(i32 8, !79, !DIExpression(), !2001)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !2003
  %3 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2004
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2005
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2006
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2007
  %7 = tail call i32 @sceSifCallRpc(ptr noundef %5, i32 noundef 6, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %6, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2008
  ret void, !dbg !2009
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_StopBankAndResume(i32 noundef %0) local_unnamed_addr #0 !dbg !2010 {
    #dbg_value(i32 %0, !2012, !DIExpression(), !2013)
    #dbg_value(i32 %0, !1521, !DIExpression(), !2014)
    #dbg_value(i32 %0, !450, !DIExpression(), !2016)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !2018
    #dbg_value(i32 10, !77, !DIExpression(), !2019)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2019)
    #dbg_value(i32 4, !79, !DIExpression(), !2019)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !2021
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2022
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !2023
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2024
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2025
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 10, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2026
    #dbg_value(i32 %0, !1994, !DIExpression(), !2027)
    #dbg_value(i32 0, !1995, !DIExpression(), !2027)
    #dbg_value(i32 %0, !434, !DIExpression(), !2029)
    #dbg_value(i32 0, !435, !DIExpression(), !2029)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !2031
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gSndRpcBuf, i64 4), align 4, !dbg !2032
    #dbg_value(i32 6, !77, !DIExpression(), !2033)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2033)
    #dbg_value(i32 8, !79, !DIExpression(), !2033)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !2035
  %7 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2036
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !2037
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2038
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2039
  %11 = tail call i32 @sceSifCallRpc(ptr noundef %9, i32 noundef 6, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 8, ptr noundef %10, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2040
  ret void, !dbg !2041
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_Cmd8(i32 noundef %0) local_unnamed_addr #0 !dbg !2042 {
    #dbg_value(i32 %0, !2044, !DIExpression(), !2045)
    #dbg_value(i32 %0, !480, !DIExpression(), !2046)
  store i32 %0, ptr @gSndRpcBuf, align 4, !dbg !2048
    #dbg_value(i32 8, !77, !DIExpression(), !2049)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2049)
    #dbg_value(i32 4, !79, !DIExpression(), !2049)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !2051
  %2 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2052
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !2053
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2054
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2055
  %6 = tail call i32 @sceSifCallRpc(ptr noundef %4, i32 noundef 8, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %5, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2056
  ret void, !dbg !2057
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Snd_GetVagMax(i32 noundef %0) local_unnamed_addr #6 !dbg !2058 {
    #dbg_value(i32 %0, !2060, !DIExpression(), !2063)
    #dbg_value(i32 %0, !576, !DIExpression(), !2064)
    #dbg_value(i32 0, !577, !DIExpression(), !2064)
    #dbg_value(i32 0, !578, !DIExpression(), !2064)
  %2 = and i32 %0, 1, !dbg !2066
  %3 = icmp eq i32 %2, 0, !dbg !2067
  br i1 %3, label %4, label %26, !dbg !2068

4:                                                ; preds = %1
    #dbg_value(i32 1, !578, !DIExpression(), !2064)
  %5 = and i32 %0, 2, !dbg !2066
  %6 = icmp eq i32 %5, 0, !dbg !2069
  br i1 %6, label %7, label %28, !dbg !2070

7:                                                ; preds = %4
    #dbg_value(i32 2, !578, !DIExpression(), !2064)
  %8 = and i32 %0, 4, !dbg !2066
  %9 = icmp eq i32 %8, 0, !dbg !2071
  br i1 %9, label %10, label %30, !dbg !2072

10:                                               ; preds = %7
    #dbg_value(i32 3, !578, !DIExpression(), !2064)
  %11 = and i32 %0, 8, !dbg !2066
  %12 = icmp eq i32 %11, 0, !dbg !2073
  br i1 %12, label %13, label %30, !dbg !2074

13:                                               ; preds = %10
    #dbg_value(i32 4, !578, !DIExpression(), !2064)
  %14 = and i32 %0, 16, !dbg !2066
  %15 = icmp eq i32 %14, 0, !dbg !2075
  br i1 %15, label %16, label %30, !dbg !2076

16:                                               ; preds = %13
    #dbg_value(i32 5, !578, !DIExpression(), !2064)
  %17 = and i32 %0, 32, !dbg !2066
  %18 = icmp eq i32 %17, 0, !dbg !2077
  br i1 %18, label %19, label %30, !dbg !2078

19:                                               ; preds = %16
    #dbg_value(i32 6, !578, !DIExpression(), !2064)
  %20 = and i32 %0, 64, !dbg !2066
  %21 = icmp eq i32 %20, 0, !dbg !2079
  br i1 %21, label %22, label %30, !dbg !2080

22:                                               ; preds = %19
    #dbg_value(i32 7, !578, !DIExpression(), !2064)
  %23 = and i32 %0, 128, !dbg !2066
  %24 = icmp eq i32 %23, 0, !dbg !2081
  %25 = select i1 %24, i32 0, i32 7, !dbg !2082
  br label %30, !dbg !2082

26:                                               ; preds = %1
    #dbg_value(i32 0, !577, !DIExpression(), !2064)
    #dbg_value(i32 0, !2061, !DIExpression(), !2063)
    #dbg_value(i32 %0, !1141, !DIExpression(), !2083)
  %27 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !2086
    #dbg_value(i32 %0, !576, !DIExpression(), !2087)
    #dbg_value(i32 0, !577, !DIExpression(), !2087)
    #dbg_value(i32 0, !578, !DIExpression(), !2087)
  br label %51, !dbg !2089

28:                                               ; preds = %4
    #dbg_value(i32 1, !577, !DIExpression(), !2064)
    #dbg_value(i32 1, !2061, !DIExpression(), !2063)
    #dbg_value(i32 %0, !1141, !DIExpression(), !2083)
  %29 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !2086
    #dbg_value(i32 %0, !576, !DIExpression(), !2087)
    #dbg_value(i32 0, !577, !DIExpression(), !2087)
    #dbg_value(i32 1, !578, !DIExpression(), !2087)
  br label %51, !dbg !2090

30:                                               ; preds = %7, %10, %13, %16, %19, %22
  %31 = phi i32 [ 4, %13 ], [ %25, %22 ], [ 2, %7 ], [ 5, %16 ], [ 3, %10 ], [ 6, %19 ]
    #dbg_value(i32 %31, !577, !DIExpression(), !2064)
    #dbg_value(i32 %31, !2061, !DIExpression(), !2063)
    #dbg_value(i32 %0, !1141, !DIExpression(), !2083)
  %32 = load ptr addrspace(271), ptr @gSndMgr, align 4, !dbg !2086
    #dbg_value(i32 %0, !576, !DIExpression(), !2087)
    #dbg_value(i32 0, !577, !DIExpression(), !2087)
    #dbg_value(i32 2, !578, !DIExpression(), !2087)
  %33 = and i32 %0, 4, !dbg !2091
  %34 = icmp eq i32 %33, 0, !dbg !2092
  br i1 %34, label %35, label %51, !dbg !2093

35:                                               ; preds = %30
    #dbg_value(i32 3, !578, !DIExpression(), !2087)
  %36 = and i32 %0, 8, !dbg !2091
  %37 = icmp eq i32 %36, 0, !dbg !2094
  br i1 %37, label %38, label %51, !dbg !2095

38:                                               ; preds = %35
    #dbg_value(i32 4, !578, !DIExpression(), !2087)
  %39 = and i32 %0, 16, !dbg !2091
  %40 = icmp eq i32 %39, 0, !dbg !2096
  br i1 %40, label %41, label %51, !dbg !2097

41:                                               ; preds = %38
    #dbg_value(i32 5, !578, !DIExpression(), !2087)
  %42 = and i32 %0, 32, !dbg !2091
  %43 = icmp eq i32 %42, 0, !dbg !2098
  br i1 %43, label %44, label %51, !dbg !2099

44:                                               ; preds = %41
    #dbg_value(i32 6, !578, !DIExpression(), !2087)
  %45 = and i32 %0, 64, !dbg !2091
  %46 = icmp eq i32 %45, 0, !dbg !2100
  br i1 %46, label %47, label %51, !dbg !2101

47:                                               ; preds = %44
    #dbg_value(i32 7, !578, !DIExpression(), !2087)
  %48 = and i32 %0, 128, !dbg !2091
  %49 = icmp eq i32 %48, 0, !dbg !2102
  %50 = select i1 %49, i32 0, i32 7, !dbg !2103
  br label %51, !dbg !2103

51:                                               ; preds = %28, %26, %30, %35, %38, %41, %44, %47
  %52 = phi ptr addrspace(271) [ %32, %38 ], [ %27, %26 ], [ %29, %28 ], [ %32, %47 ], [ %32, %30 ], [ %32, %41 ], [ %32, %35 ], [ %32, %44 ]
  %53 = phi i32 [ %31, %38 ], [ 0, %26 ], [ 1, %28 ], [ %31, %47 ], [ %31, %30 ], [ %31, %41 ], [ %31, %35 ], [ %31, %44 ]
  %54 = phi i32 [ 4, %38 ], [ 0, %26 ], [ 1, %28 ], [ %50, %47 ], [ 2, %30 ], [ 5, %41 ], [ 3, %35 ], [ 6, %44 ], !dbg !2087
    #dbg_value(i32 %54, !577, !DIExpression(), !2087)
  %55 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %52, i32 %54, !dbg !2086
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2104
  %57 = icmp eq i32 %56, 0, !dbg !2105
  br i1 %57, label %63, label %58, !dbg !2106

58:                                               ; preds = %51
  %59 = getelementptr inbounds nuw %struct.SndBank, ptr addrspace(271) %52, i32 %53, !dbg !2107
    #dbg_value(ptr addrspace(271) %59, !2062, !DIExpression(), !2063)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 56, !dbg !2109
  %61 = load i8, ptr addrspace(271) %60, align 4, !dbg !2110
  %62 = zext i8 %61 to i32, !dbg !2111
  br label %63, !dbg !2112

63:                                               ; preds = %51, %58
  %64 = phi i32 [ %62, %58 ], [ undef, %51 ]
  ret i32 %64, !dbg !2113
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_CmdE() local_unnamed_addr #0 !dbg !2114 {
    #dbg_value(i32 14, !77, !DIExpression(), !2115)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2115)
    #dbg_value(i32 4, !79, !DIExpression(), !2115)
  tail call void @FlushCache(i32 noundef 0) #11, !dbg !2118
  %1 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2119
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !2120
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2121
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2122
  %5 = tail call i32 @sceSifCallRpc(ptr noundef %3, i32 noundef 14, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 4, ptr noundef %4, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2123
  ret void, !dbg !2124
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Snd_SendFighters() local_unnamed_addr #0 !dbg !2125 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !2133
    #dbg_assign(i1 poison, !2127, !DIExpression(), !2133, ptr %1, !DIExpression(), !2134)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !2135
    #dbg_value(i32 0, !2131, !DIExpression(), !2134)
    #dbg_value(i32 0, !2132, !DIExpression(), !2134)
  %2 = tail call i32 @BtlCharApi_GetSoundCount(i32 noundef 0) #11, !dbg !2136
  %3 = icmp sgt i32 %2, 0, !dbg !2138
  br i1 %3, label %10, label %4, !dbg !2139

4:                                                ; preds = %10, %0
  %5 = phi i32 [ 0, %0 ], [ %15, %10 ], !dbg !2134
    #dbg_value(i32 0, !2132, !DIExpression(), !2134)
    #dbg_value(i32 %5, !2131, !DIExpression(), !2134)
  %6 = call i32 @BtlCharApi_GetSoundCount(i32 noundef 1) #11, !dbg !2140
  %7 = icmp sgt i32 %6, 0, !dbg !2142
  br i1 %7, label %8, label %29, !dbg !2143

8:                                                ; preds = %4
  %9 = zext nneg i32 %5 to i64, !dbg !2144
  br label %18, !dbg !2144

10:                                               ; preds = %0, %10
  %11 = phi i64 [ %14, %10 ], [ 0, %0 ]
  %12 = trunc i64 %11 to i32
    #dbg_value(i32 %12, !2132, !DIExpression(), !2134)
    #dbg_value(i64 %11, !2131, !DIExpression(), !2134)
  %13 = getelementptr inbounds nuw i32, ptr %1, i64 %11, !dbg !2145
  call void @BtlCharApi_GetSound(i32 noundef 0, i32 noundef %12, ptr noundef nonnull %13, ptr noundef null, ptr noundef null) #11, !dbg !2147
  %14 = add nuw nsw i64 %11, 1, !dbg !2148
  %15 = trunc i64 %14 to i32, !dbg !2149
    #dbg_value(i64 %14, !2131, !DIExpression(), !2134)
    #dbg_value(i32 %15, !2132, !DIExpression(), !2134)
  %16 = call i32 @BtlCharApi_GetSoundCount(i32 noundef 0) #11, !dbg !2136
  %17 = icmp sgt i32 %16, %15, !dbg !2150
  br i1 %17, label %10, label %4, !dbg !2151, !llvm.loop !2152

18:                                               ; preds = %8, %18
  %19 = phi i64 [ %9, %8 ], [ %22, %18 ]
  %20 = phi i32 [ 0, %8 ], [ %23, %18 ]
    #dbg_value(i32 %20, !2132, !DIExpression(), !2134)
    #dbg_value(i64 %19, !2131, !DIExpression(), !2134)
  %21 = getelementptr inbounds nuw i32, ptr %1, i64 %19, !dbg !2155
  call void @BtlCharApi_GetSound(i32 noundef 1, i32 noundef %20, ptr noundef nonnull %21, ptr noundef null, ptr noundef null) #11, !dbg !2157
  %22 = add nuw nsw i64 %19, 1, !dbg !2158
    #dbg_value(i64 %22, !2131, !DIExpression(), !2134)
  %23 = add nuw nsw i32 %20, 1, !dbg !2159
    #dbg_value(i32 %23, !2132, !DIExpression(), !2134)
  %24 = call i32 @BtlCharApi_GetSoundCount(i32 noundef 1) #11, !dbg !2140
  %25 = icmp slt i32 %23, %24, !dbg !2160
  br i1 %25, label %18, label %26, !dbg !2161, !llvm.loop !2162

26:                                               ; preds = %18
  %27 = trunc nuw i64 %22 to i32, !dbg !2164
    #dbg_value(i32 %27, !526, !DIExpression(), !2166)
    #dbg_value(ptr %1, !527, !DIExpression(), !2166)
  %28 = trunc i64 %22 to i16, !dbg !2167
  store i16 %28, ptr @gSndRpcBuf, align 4, !dbg !2168
    #dbg_value(i32 0, !528, !DIExpression(), !2166)
  br label %32, !dbg !2169

29:                                               ; preds = %4
    #dbg_value(i32 %5, !526, !DIExpression(), !2166)
    #dbg_value(ptr %1, !527, !DIExpression(), !2166)
  %30 = trunc i32 %5 to i16, !dbg !2164
  store i16 %30, ptr @gSndRpcBuf, align 4, !dbg !2170
    #dbg_value(i32 0, !528, !DIExpression(), !2166)
  %31 = icmp eq i32 %5, 0, !dbg !2171
  br i1 %31, label %80, label %32, !dbg !2169

32:                                               ; preds = %26, %29
  %33 = phi i32 [ %27, %26 ], [ %5, %29 ]
  %34 = zext nneg i32 %33 to i64, !dbg !2172
  %35 = and i64 %34, 3, !dbg !2173
  %36 = add i32 %33, -1, !dbg !2173
  %37 = icmp ult i32 %36, 3, !dbg !2173
  br i1 %37, label %67, label %38, !dbg !2173

38:                                               ; preds = %32
  %39 = and i64 %34, 2147483644, !dbg !2173
  br label %40, !dbg !2173

40:                                               ; preds = %40, %38
  %41 = phi i64 [ 0, %38 ], [ %61, %40 ]
  %42 = phi i64 [ 0, %38 ], [ %63, %40 ]
    #dbg_value(i64 %41, !528, !DIExpression(), !2166)
  %43 = getelementptr inbounds nuw i32, ptr %1, i64 %41, !dbg !2174
  %44 = load i32, ptr %43, align 16, !dbg !2175
  %45 = trunc i32 %44 to i16, !dbg !2176
  %46 = or disjoint i64 %41, 1, !dbg !2177
  %47 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %46, !dbg !2178
  store i16 %45, ptr %47, align 2, !dbg !2179
    #dbg_value(i64 %46, !528, !DIExpression(), !2166)
  %48 = getelementptr inbounds nuw i32, ptr %1, i64 %46, !dbg !2174
  %49 = load i32, ptr %48, align 4, !dbg !2180
  %50 = trunc i32 %49 to i16, !dbg !2181
  %51 = or disjoint i64 %41, 2, !dbg !2177
  %52 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %51, !dbg !2178
  store i16 %50, ptr %52, align 4, !dbg !2182
    #dbg_value(i64 %51, !528, !DIExpression(), !2166)
  %53 = getelementptr inbounds nuw i32, ptr %1, i64 %51, !dbg !2174
  %54 = load i32, ptr %53, align 8, !dbg !2183
  %55 = trunc i32 %54 to i16, !dbg !2184
  %56 = or disjoint i64 %41, 3, !dbg !2177
  %57 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %56, !dbg !2178
  store i16 %55, ptr %57, align 2, !dbg !2185
    #dbg_value(i64 %56, !528, !DIExpression(), !2166)
  %58 = getelementptr inbounds nuw i32, ptr %1, i64 %56, !dbg !2174
  %59 = load i32, ptr %58, align 4, !dbg !2186
  %60 = trunc i32 %59 to i16, !dbg !2187
  %61 = add nuw nsw i64 %41, 4, !dbg !2177
  %62 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %61, !dbg !2178
  store i16 %60, ptr %62, align 4, !dbg !2188
    #dbg_value(i64 %61, !528, !DIExpression(), !2166)
  %63 = add i64 %42, 4, !dbg !2189
  %64 = icmp eq i64 %63, %39, !dbg !2189
  br i1 %64, label %65, label %40, !dbg !2189, !llvm.loop !2190

65:                                               ; preds = %40
  %66 = icmp eq i64 %35, 0, !dbg !2173
  br i1 %66, label %80, label %67, !dbg !2173

67:                                               ; preds = %65, %32
  %68 = phi i64 [ 0, %32 ], [ %61, %65 ]
  %69 = icmp ne i64 %35, 0, !dbg !2192
  call void @llvm.assume(i1 %69), !dbg !2192
  br label %70, !dbg !2192

70:                                               ; preds = %70, %67
  %71 = phi i64 [ %68, %67 ], [ %76, %70 ]
  %72 = phi i64 [ 0, %67 ], [ %78, %70 ]
    #dbg_value(i64 %71, !528, !DIExpression(), !2166)
  %73 = getelementptr inbounds nuw i32, ptr %1, i64 %71, !dbg !2174
  %74 = load i32, ptr %73, align 4, !dbg !2193
  %75 = trunc i32 %74 to i16, !dbg !2194
  %76 = add nuw nsw i64 %71, 1, !dbg !2177
  %77 = getelementptr inbounds nuw i16, ptr @gSndRpcBuf, i64 %76, !dbg !2178
  store i16 %75, ptr %77, align 2, !dbg !2195
    #dbg_value(i64 %76, !528, !DIExpression(), !2166)
  %78 = add i64 %72, 1, !dbg !2196
  %79 = icmp eq i64 %78, %35, !dbg !2196
  br i1 %79, label %80, label %70, !dbg !2196, !llvm.loop !2197

80:                                               ; preds = %65, %70, %29
    #dbg_value(i32 15, !77, !DIExpression(), !2198)
    #dbg_value(ptr @gSndRpcBuf, !78, !DIExpression(), !2198)
    #dbg_value(i32 24, !79, !DIExpression(), !2198)
  call void @FlushCache(i32 noundef 0) #11, !dbg !2200
  %81 = load ptr addrspace(271), ptr @gSndRpc, align 4, !dbg !2201
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 64, !dbg !2202
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2203
  %84 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !2204
  %85 = call i32 @sceSifCallRpc(ptr noundef %83, i32 noundef 15, i32 noundef 0, ptr noundef nonnull @gSndRpcBuf, i32 noundef 24, ptr noundef %84, i32 noundef 64, ptr noundef null, ptr noundef null) #11, !dbg !2205
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !2206
  ret void, !dbg !2207
}

; Function Attrs: noimplicitfloat
declare !dbg !2208 dso_local i32 @BtlCharApi_GetSoundCount(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local void @BtlCharApi_GetSound(i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @SndHd_GetVagInfo(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #7 !dbg !771 {
    #dbg_value(ptr %0, !770, !DIExpression(), !2212)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2213
  %3 = load i32, ptr %2, align 4, !dbg !2213
  %4 = lshr i32 %3, 2, !dbg !2214
  %5 = zext nneg i32 %4 to i64, !dbg !2215
  %6 = getelementptr inbounds nuw i32, ptr %0, i64 %5, !dbg !2216
  ret ptr %6, !dbg !2217
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @SndHd_GetLoopFlags(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #8 !dbg !819 {
    #dbg_value(ptr %0, !818, !DIExpression(), !2218)
    #dbg_value(ptr %1, !821, !DIExpression(), !2218)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2219
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2220
  %5 = load i32, ptr %4, align 4, !dbg !2220
  %6 = lshr i32 %5, 2, !dbg !2221
  %7 = getelementptr inbounds nuw i32, ptr addrspace(271) %3, i32 %6, !dbg !2222
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2219
    #dbg_value(ptr %8, !770, !DIExpression(), !2223)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !2225
  %10 = load i32, ptr %9, align 4, !dbg !2225
  %11 = lshr i32 %10, 2, !dbg !2226
  %12 = zext nneg i32 %11 to i64, !dbg !2227
  %13 = getelementptr inbounds nuw i32, ptr %8, i64 %12, !dbg !2228
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !2229
    #dbg_value(ptr addrspace(271) %14, !822, !DIExpression(), !2218)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !2230
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2230
  %17 = getelementptr i8, ptr addrspace(271) %14, i32 20, !dbg !2231
  %18 = getelementptr i32, ptr addrspace(271) %17, i32 %16, !dbg !2231
    #dbg_value(ptr addrspace(271) %18, !823, !DIExpression(), !2218)
    #dbg_value(i32 0, !824, !DIExpression(), !2218)
    #dbg_value(ptr %1, !821, !DIExpression(), !2218)
  br label %19, !dbg !2232

19:                                               ; preds = %2, %19
  %20 = phi i32 [ 0, %2 ], [ %29, %19 ]
  %21 = phi ptr addrspace(271) [ %18, %2 ], [ %27, %19 ]
  %22 = phi ptr [ %1, %2 ], [ %28, %19 ]
    #dbg_value(i32 %20, !824, !DIExpression(), !2218)
    #dbg_value(ptr addrspace(271) %21, !823, !DIExpression(), !2218)
    #dbg_value(ptr %22, !821, !DIExpression(), !2218)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 6, !dbg !2233
  %24 = load i8, ptr addrspace(271) %23, align 2, !dbg !2233
  %25 = icmp ne i8 %24, 0, !dbg !2234
  %26 = zext i1 %25 to i8
  store i8 %26, ptr %22, align 1, !dbg !2235
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !2236
    #dbg_value(ptr addrspace(271) %27, !823, !DIExpression(), !2218)
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 1, !dbg !2237
    #dbg_value(ptr %28, !821, !DIExpression(), !2218)
  %29 = add i32 %20, 1, !dbg !2238
    #dbg_value(i32 %29, !824, !DIExpression(), !2218)
  %30 = load i32, ptr addrspace(271) %15, align 4, !dbg !2239
  %31 = icmp ugt i32 %29, %30, !dbg !2240
  br i1 %31, label %32, label %19, !dbg !2241, !llvm.loop !2242

32:                                               ; preds = %19
  ret void, !dbg !2245
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!65, !66, !67, !68, !69, !70, !71}
!llvm.ident = !{!72}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortSeSilent", scope: !2, file: !64, line: 633, type: !31, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !30, globals: !63, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/sys/snd.c", directory: "/tmp/bt3")
!4 = !{!5, !25}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 26, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/sys/snd.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24}
!9 = !DIEnumerator(name: "SND_RPC_INIT", value: 0)
!10 = !DIEnumerator(name: "SND_RPC_TERM", value: 1)
!11 = !DIEnumerator(name: "SND_RPC_RESET", value: 2)
!12 = !DIEnumerator(name: "SND_RPC_SET_BANK", value: 3)
!13 = !DIEnumerator(name: "SND_RPC_FREE_BANK", value: 4)
!14 = !DIEnumerator(name: "SND_RPC_SET_MONO", value: 5)
!15 = !DIEnumerator(name: "SND_RPC_SET_PAUSE", value: 6)
!16 = !DIEnumerator(name: "SND_RPC_SET_VOLUME", value: 7)
!17 = !DIEnumerator(name: "SND_RPC_CMD_8", value: 8)
!18 = !DIEnumerator(name: "SND_RPC_TICK", value: 9)
!19 = !DIEnumerator(name: "SND_RPC_STOP_BANK", value: 10)
!20 = !DIEnumerator(name: "SND_RPC_CMD_B", value: 11)
!21 = !DIEnumerator(name: "SND_RPC_CMD_C", value: 12)
!22 = !DIEnumerator(name: "SND_RPC_QUEUE", value: 13)
!23 = !DIEnumerator(name: "SND_RPC_CMD_E", value: 14)
!24 = !DIEnumerator(name: "SND_RPC_FIGHTERS", value: 15)
!25 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 46, baseType: !7, size: 32, elements: !26)
!26 = !{!27, !28, !29}
!27 = !DIEnumerator(name: "SND_CMD_PLAY", value: 0)
!28 = !DIEnumerator(name: "SND_CMD_STOP_ID", value: 1)
!29 = !DIEnumerator(name: "SND_CMD_STOP_HANDLE", value: 2)
!30 = !{!31, !34, !35, !37, !39, !51}
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !32, line: 17, baseType: !33)
!32 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !32, line: 21, baseType: !36)
!36 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !32, line: 18, baseType: !7)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndVagInfoChunk", file: !6, line: 149, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndVagInfoChunk", file: !6, line: 143, size: 160, elements: !42)
!42 = !{!43, !44, !45, !46, !47}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "creator", scope: !41, file: !6, line: 144, baseType: !38, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !41, file: !6, line: 145, baseType: !38, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !41, file: !6, line: 146, baseType: !38, size: 32, offset: 64)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "maxNumber", scope: !41, file: !6, line: 147, baseType: !38, size: 32, offset: 96)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !41, file: !6, line: 148, baseType: !48, size: 32, offset: 128)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 32, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 1)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndVagParam", file: !6, line: 141, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndVagParam", file: !6, line: 136, size: 64, elements: !54)
!54 = !{!55, !56, !59, !62}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "vagOffset", scope: !53, file: !6, line: 137, baseType: !38, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "sampleRate", scope: !53, file: !6, line: 138, baseType: !57, size: 16, offset: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !32, line: 16, baseType: !58)
!58 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "loop", scope: !53, file: !6, line: 139, baseType: !60, size: 8, offset: 48)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !32, line: 14, baseType: !61)
!61 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !53, file: !6, line: 140, baseType: !60, size: 8, offset: 56)
!63 = !{!0}
!64 = !DIFile(filename: "src/sys/snd.c", directory: "/tmp/bt3")
!65 = !{i32 7, !"Dwarf Version", i32 4}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 2}
!68 = !{i32 8, !"PIC Level", i32 2}
!69 = !{i32 7, !"uwtable", i32 2}
!70 = !{i32 1, !"MaxTLSAlign", i32 65536}
!71 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!72 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!73 = distinct !DISubprogram(name: "Snd_RpcCall", scope: !64, file: !64, line: 99, type: !74, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !76, keyInstructions: true)
!74 = !DISubroutineType(types: !75)
!75 = !{!31, !31, !34, !31}
!76 = !{!77, !78, !79}
!77 = !DILocalVariable(name: "cmd", arg: 1, scope: !73, file: !64, line: 99, type: !31)
!78 = !DILocalVariable(name: "data", arg: 2, scope: !73, file: !64, line: 99, type: !34)
!79 = !DILocalVariable(name: "size", arg: 3, scope: !73, file: !64, line: 99, type: !31)
!80 = !DILocation(line: 0, scope: !73)
!81 = !DILocation(line: 100, column: 5, scope: !73)
!82 = !DILocation(line: 101, column: 20, scope: !73)
!83 = !DILocation(line: 101, column: 29, scope: !73)
!84 = !DILocation(line: 101, column: 19, scope: !73)
!85 = !DILocation(line: 101, column: 57, scope: !73)
!86 = !DILocation(line: 101, column: 5, scope: !73)
!87 = !DILocation(line: 102, column: 12, scope: !73)
!88 = !DILocation(line: 102, column: 12, scope: !73, atomGroup: 1, atomRank: 2)
!89 = !DILocation(line: 102, column: 5, scope: !73, atomGroup: 1, atomRank: 1)
!90 = !DISubprogram(name: "FlushCache", scope: !64, file: !64, line: 77, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{null, !31}
!93 = !DISubprogram(name: "sceSifCallRpc", scope: !64, file: !64, line: 80, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!94 = !DISubroutineType(types: !95)
!95 = !{!31, !96, !31, !31, !34, !31, !34, !31, !34, !34}
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndSifClient", file: !6, line: 82, baseType: !98)
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndSifClient", file: !6, line: 71, size: 320, elements: !99)
!99 = !{!100, !102, !103, !104, !105, !106, !107, !108, !109, !110}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "pktAddr", scope: !98, file: !6, line: 72, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "rpcId", scope: !98, file: !6, line: 73, baseType: !38, size: 32, offset: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "semaId", scope: !98, file: !6, line: 74, baseType: !31, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !98, file: !6, line: 75, baseType: !38, size: 32, offset: 96)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "command", scope: !98, file: !6, line: 76, baseType: !38, size: 32, offset: 128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "buff", scope: !98, file: !6, line: 77, baseType: !101, size: 32, offset: 160)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "cbuff", scope: !98, file: !6, line: 78, baseType: !101, size: 32, offset: 192)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "endFunc", scope: !98, file: !6, line: 79, baseType: !101, size: 32, offset: 224)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "endParam", scope: !98, file: !6, line: 80, baseType: !101, size: 32, offset: 256)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "serve", scope: !98, file: !6, line: 81, baseType: !101, size: 32, offset: 288)
!111 = distinct !DISubprogram(name: "Snd_RpcIsBusy", scope: !64, file: !64, line: 106, type: !112, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!112 = !DISubroutineType(types: !113)
!113 = !{!31}
!114 = !DILocation(line: 107, column: 27, scope: !111)
!115 = !DILocation(line: 107, column: 36, scope: !111)
!116 = !DILocation(line: 107, column: 26, scope: !111)
!117 = !DILocation(line: 107, column: 12, scope: !111, atomGroup: 1, atomRank: 2)
!118 = !DILocation(line: 107, column: 5, scope: !111, atomGroup: 1, atomRank: 1)
!119 = !DISubprogram(name: "func_002B4AF0", scope: !64, file: !64, line: 82, type: !120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!120 = !DISubroutineType(types: !121)
!121 = !{!31, !96}
!122 = distinct !DISubprogram(name: "Snd_RpcInit", scope: !64, file: !64, line: 111, type: !123, scopeLine: 111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !125, keyInstructions: true)
!123 = !DISubroutineType(types: !124)
!124 = !{null}
!125 = !{!126}
!126 = !DILocalVariable(name: "i", scope: !122, file: !64, line: 112, type: !31)
!127 = !DILocation(line: 114, column: 15, scope: !122, atomGroup: 1, atomRank: 3)
!128 = !DILocation(line: 114, column: 15, scope: !122, atomGroup: 1, atomRank: 2)
!129 = !DILocation(line: 114, column: 13, scope: !122, atomGroup: 1, atomRank: 1)
!130 = !DILocation(line: 115, column: 5, scope: !122)
!131 = !DILocation(line: 116, column: 5, scope: !122)
!132 = !DILocation(line: 118, column: 24, scope: !133)
!133 = distinct !DILexicalBlock(scope: !122, file: !64, line: 117, column: 15)
!134 = !DILocation(line: 118, column: 33, scope: !133)
!135 = !DILocation(line: 118, column: 23, scope: !133)
!136 = !DILocation(line: 118, column: 9, scope: !133)
!137 = !DILocation(line: 119, column: 13, scope: !138)
!138 = distinct !DILexicalBlock(scope: !133, file: !64, line: 119, column: 13)
!139 = !DILocation(line: 119, column: 29, scope: !138)
!140 = !DILocation(line: 119, column: 35, scope: !138, atomGroup: 35, atomRank: 2)
!141 = !DILocation(line: 119, column: 35, scope: !138, atomGroup: 35, atomRank: 1)
!142 = !DILocation(line: 0, scope: !122)
!143 = !DILocation(line: 119, column: 35, scope: !138, atomGroup: 2, atomRank: 2)
!144 = !DILocation(line: 119, column: 35, scope: !138, atomGroup: 2, atomRank: 1)
!145 = !DILocation(line: 0, scope: !73, inlinedAt: !146)
!146 = distinct !DILocation(line: 126, column: 5, scope: !122)
!147 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !146)
!148 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !146)
!149 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !146)
!150 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !146)
!151 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !146)
!152 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !146)
!153 = !DILocation(line: 127, column: 1, scope: !122, atomGroup: 8, atomRank: 1)
!154 = !DISubprogram(name: "Heap_Alloc", scope: !155, file: !155, line: 23, type: !156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!155 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!156 = !DISubroutineType(types: !157)
!157 = !{!34, !31, !38, !31, !31}
!158 = !DISubprogram(name: "memset", scope: !64, file: !64, line: 76, type: !159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!159 = !DISubroutineType(types: !160)
!160 = !{!34, !34, !31, !38}
!161 = !DISubprogram(name: "sceSifInitRpc", scope: !64, file: !64, line: 78, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!162 = !DISubprogram(name: "sceSifBindRpc", scope: !64, file: !64, line: 79, type: !163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!163 = !DISubroutineType(types: !164)
!164 = !{!31, !96, !31, !31}
!165 = distinct !DISubprogram(name: "Snd_RpcTerm", scope: !64, file: !64, line: 130, type: !123, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!166 = !DILocation(line: 0, scope: !73, inlinedAt: !167)
!167 = distinct !DILocation(line: 131, column: 5, scope: !165)
!168 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !167)
!169 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !167)
!170 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !167)
!171 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !167)
!172 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !167)
!173 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !167)
!174 = !DILocation(line: 132, column: 1, scope: !165, atomGroup: 1, atomRank: 1)
!175 = distinct !DISubprogram(name: "Snd_RpcReset", scope: !64, file: !64, line: 135, type: !123, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!176 = !DILocation(line: 136, column: 13, scope: !175)
!177 = !DILocation(line: 136, column: 22, scope: !175)
!178 = !DILocation(line: 136, column: 12, scope: !175)
!179 = !DILocation(line: 136, column: 5, scope: !175)
!180 = !DILocation(line: 0, scope: !73, inlinedAt: !181)
!181 = distinct !DILocation(line: 137, column: 5, scope: !175)
!182 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !181)
!183 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !181)
!184 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !181)
!185 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !181)
!186 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !181)
!187 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !181)
!188 = !DILocation(line: 138, column: 1, scope: !175, atomGroup: 1, atomRank: 1)
!189 = distinct !DISubprogram(name: "Snd_RpcSetBank", scope: !64, file: !64, line: 141, type: !190, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !192, keyInstructions: true)
!190 = !DISubroutineType(types: !191)
!191 = !{null, !31, !31, !34, !34}
!192 = !{!193, !194, !195, !196}
!193 = !DILocalVariable(name: "mask", arg: 1, scope: !189, file: !64, line: 141, type: !31)
!194 = !DILocalVariable(name: "spuAddr", arg: 2, scope: !189, file: !64, line: 141, type: !31)
!195 = !DILocalVariable(name: "hdIop", arg: 3, scope: !189, file: !64, line: 141, type: !34)
!196 = !DILocalVariable(name: "seqIop", arg: 4, scope: !189, file: !64, line: 141, type: !34)
!197 = !DILocation(line: 0, scope: !189)
!198 = !DILocation(line: 142, column: 21, scope: !189, atomGroup: 1, atomRank: 1)
!199 = !DILocation(line: 143, column: 21, scope: !189, atomGroup: 2, atomRank: 1)
!200 = !DILocation(line: 144, column: 23, scope: !189, atomGroup: 3, atomRank: 2)
!201 = !DILocation(line: 144, column: 21, scope: !189, atomGroup: 3, atomRank: 1)
!202 = !DILocation(line: 145, column: 23, scope: !189, atomGroup: 4, atomRank: 2)
!203 = !DILocation(line: 145, column: 21, scope: !189, atomGroup: 4, atomRank: 1)
!204 = !DILocation(line: 0, scope: !73, inlinedAt: !205)
!205 = distinct !DILocation(line: 146, column: 5, scope: !189)
!206 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !205)
!207 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !205)
!208 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !205)
!209 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !205)
!210 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !205)
!211 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !205)
!212 = !DILocation(line: 147, column: 1, scope: !189, atomGroup: 5, atomRank: 1)
!213 = distinct !DISubprogram(name: "Snd_RpcFreeBank", scope: !64, file: !64, line: 150, type: !91, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !214, keyInstructions: true)
!214 = !{!215}
!215 = !DILocalVariable(name: "mask", arg: 1, scope: !213, file: !64, line: 150, type: !31)
!216 = !DILocation(line: 0, scope: !213)
!217 = !DILocation(line: 151, column: 21, scope: !213, atomGroup: 1, atomRank: 1)
!218 = !DILocation(line: 0, scope: !73, inlinedAt: !219)
!219 = distinct !DILocation(line: 152, column: 5, scope: !213)
!220 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !219)
!221 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !219)
!222 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !219)
!223 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !219)
!224 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !219)
!225 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !219)
!226 = !DILocation(line: 153, column: 1, scope: !213, atomGroup: 2, atomRank: 1)
!227 = distinct !DISubprogram(name: "Snd_QueuePlay", scope: !64, file: !64, line: 156, type: !228, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !230, keyInstructions: true)
!228 = !DISubroutineType(types: !229)
!229 = !{!31, !31, !38, !38, !38, !31, !31}
!230 = !{!231, !232, !233, !234, !235, !236, !237}
!231 = !DILocalVariable(name: "mask", arg: 1, scope: !227, file: !64, line: 156, type: !31)
!232 = !DILocalVariable(name: "id", arg: 2, scope: !227, file: !64, line: 156, type: !38)
!233 = !DILocalVariable(name: "volume", arg: 3, scope: !227, file: !64, line: 156, type: !38)
!234 = !DILocalVariable(name: "pan", arg: 4, scope: !227, file: !64, line: 156, type: !38)
!235 = !DILocalVariable(name: "pitch", arg: 5, scope: !227, file: !64, line: 156, type: !31)
!236 = !DILocalVariable(name: "loop", arg: 6, scope: !227, file: !64, line: 156, type: !31)
!237 = !DILocalVariable(name: "cmd", scope: !227, file: !64, line: 157, type: !238)
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 32)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndCmd", file: !6, line: 62, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndCmd", file: !6, line: 53, size: 96, elements: !241)
!241 = !{!242, !243, !244, !245, !246, !247, !248, !249}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !240, file: !6, line: 54, baseType: !60, size: 8)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "loop", scope: !240, file: !6, line: 55, baseType: !60, size: 8, offset: 8)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !240, file: !6, line: 56, baseType: !57, size: 16, offset: 16)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !240, file: !6, line: 57, baseType: !60, size: 8, offset: 32)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !240, file: !6, line: 58, baseType: !60, size: 8, offset: 40)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "volume", scope: !240, file: !6, line: 59, baseType: !60, size: 8, offset: 48)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "pan", scope: !240, file: !6, line: 60, baseType: !60, size: 8, offset: 56)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !240, file: !6, line: 61, baseType: !31, size: 32, offset: 64)
!250 = !DILocation(line: 0, scope: !227)
!251 = !DILocation(line: 159, column: 9, scope: !252)
!252 = distinct !DILexicalBlock(scope: !227, file: !64, line: 159, column: 9)
!253 = !DILocation(line: 159, column: 18, scope: !252)
!254 = !DILocation(line: 159, column: 24, scope: !252)
!255 = !DILocation(line: 159, column: 30, scope: !252, atomGroup: 1, atomRank: 2)
!256 = !DILocation(line: 159, column: 30, scope: !252, atomGroup: 1, atomRank: 1)
!257 = !DILocation(line: 174, column: 27, scope: !227)
!258 = !DILocation(line: 174, column: 12, scope: !227, atomGroup: 12, atomRank: 2)
!259 = !DILocation(line: 175, column: 17, scope: !227, atomGroup: 13, atomRank: 2)
!260 = !DILocation(line: 175, column: 10, scope: !227)
!261 = !DILocation(line: 175, column: 15, scope: !227, atomGroup: 13, atomRank: 1)
!262 = !DILocation(line: 176, column: 17, scope: !227, atomGroup: 14, atomRank: 2)
!263 = !DILocation(line: 176, column: 10, scope: !227)
!264 = !DILocation(line: 176, column: 15, scope: !227, atomGroup: 14, atomRank: 1)
!265 = !DILocation(line: 177, column: 15, scope: !227, atomGroup: 15, atomRank: 2)
!266 = !DILocation(line: 177, column: 10, scope: !227)
!267 = !DILocation(line: 177, column: 13, scope: !227, atomGroup: 15, atomRank: 1)
!268 = !DILocation(line: 178, column: 19, scope: !227, atomGroup: 16, atomRank: 2)
!269 = !DILocation(line: 178, column: 10, scope: !227)
!270 = !DILocation(line: 178, column: 17, scope: !227, atomGroup: 16, atomRank: 1)
!271 = !DILocation(line: 179, column: 16, scope: !227, atomGroup: 17, atomRank: 2)
!272 = !DILocation(line: 179, column: 10, scope: !227)
!273 = !DILocation(line: 179, column: 14, scope: !227, atomGroup: 17, atomRank: 1)
!274 = !DILocation(line: 180, column: 10, scope: !227)
!275 = !DILocation(line: 180, column: 16, scope: !227, atomGroup: 18, atomRank: 1)
!276 = !DILocation(line: 181, column: 15, scope: !227, atomGroup: 19, atomRank: 1)
!277 = !DILocation(line: 182, column: 19, scope: !227, atomGroup: 20, atomRank: 2)
!278 = !DILocation(line: 182, column: 10, scope: !227)
!279 = !DILocation(line: 182, column: 17, scope: !227, atomGroup: 20, atomRank: 1)
!280 = !DILocation(line: 183, column: 5, scope: !227)
!281 = !DILocation(line: 183, column: 14, scope: !227)
!282 = !DILocation(line: 183, column: 25, scope: !227)
!283 = !DILocation(line: 183, column: 25, scope: !227, atomGroup: 21, atomRank: 2)
!284 = !DILocation(line: 183, column: 25, scope: !227, atomGroup: 21, atomRank: 1)
!285 = !DILocation(line: 184, column: 15, scope: !227)
!286 = !DILocation(line: 184, column: 15, scope: !227, atomGroup: 22, atomRank: 2)
!287 = !DILocation(line: 184, column: 15, scope: !227, atomGroup: 22, atomRank: 1)
!288 = !DILocation(line: 185, column: 17, scope: !227, atomGroup: 23, atomRank: 3)
!289 = !DILocation(line: 185, column: 12, scope: !227, atomGroup: 23, atomRank: 2)
!290 = !DILocation(line: 185, column: 5, scope: !227, atomGroup: 23, atomRank: 1)
!291 = !DILocation(line: 186, column: 1, scope: !227, atomGroup: 24, atomRank: 1)
!292 = distinct !DISubprogram(name: "Snd_QueueStopId", scope: !64, file: !64, line: 189, type: !293, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !295, keyInstructions: true)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !31, !38}
!295 = !{!296, !297, !298}
!296 = !DILocalVariable(name: "mask", arg: 1, scope: !292, file: !64, line: 189, type: !31)
!297 = !DILocalVariable(name: "id", arg: 2, scope: !292, file: !64, line: 189, type: !38)
!298 = !DILocalVariable(name: "cmd", scope: !292, file: !64, line: 190, type: !238)
!299 = !DILocation(line: 0, scope: !292)
!300 = !DILocation(line: 192, column: 9, scope: !301)
!301 = distinct !DILexicalBlock(scope: !292, file: !64, line: 192, column: 9)
!302 = !DILocation(line: 192, column: 18, scope: !301)
!303 = !DILocation(line: 192, column: 24, scope: !301)
!304 = !DILocation(line: 192, column: 30, scope: !301, atomGroup: 1, atomRank: 2)
!305 = !DILocation(line: 192, column: 30, scope: !301, atomGroup: 1, atomRank: 1)
!306 = !DILocation(line: 194, column: 35, scope: !307)
!307 = distinct !DILexicalBlock(scope: !308, file: !64, line: 193, column: 25)
!308 = distinct !DILexicalBlock(scope: !309, file: !64, line: 193, column: 13)
!309 = distinct !DILexicalBlock(scope: !301, file: !64, line: 192, column: 36)
!310 = !DILocation(line: 194, column: 20, scope: !307, atomGroup: 3, atomRank: 2)
!311 = !DILocation(line: 195, column: 23, scope: !307, atomGroup: 4, atomRank: 1)
!312 = !DILocation(line: 196, column: 25, scope: !307, atomGroup: 5, atomRank: 2)
!313 = !DILocation(line: 196, column: 18, scope: !307)
!314 = !DILocation(line: 196, column: 23, scope: !307, atomGroup: 5, atomRank: 1)
!315 = !DILocation(line: 197, column: 23, scope: !307, atomGroup: 6, atomRank: 2)
!316 = !DILocation(line: 197, column: 18, scope: !307)
!317 = !DILocation(line: 197, column: 21, scope: !307, atomGroup: 6, atomRank: 1)
!318 = !DILocation(line: 198, column: 13, scope: !307)
!319 = !DILocation(line: 198, column: 22, scope: !307)
!320 = !DILocation(line: 198, column: 33, scope: !307)
!321 = !DILocation(line: 198, column: 33, scope: !307, atomGroup: 7, atomRank: 2)
!322 = !DILocation(line: 198, column: 33, scope: !307, atomGroup: 7, atomRank: 1)
!323 = !DILocation(line: 199, column: 9, scope: !307)
!324 = !DILocation(line: 201, column: 1, scope: !292, atomGroup: 8, atomRank: 1)
!325 = distinct !DISubprogram(name: "Snd_QueueStopHandle", scope: !64, file: !64, line: 204, type: !91, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !326, keyInstructions: true)
!326 = !{!327, !328}
!327 = !DILocalVariable(name: "handle", arg: 1, scope: !325, file: !64, line: 204, type: !31)
!328 = !DILocalVariable(name: "cmd", scope: !325, file: !64, line: 205, type: !238)
!329 = !DILocation(line: 0, scope: !325)
!330 = !DILocation(line: 207, column: 9, scope: !331)
!331 = distinct !DILexicalBlock(scope: !325, file: !64, line: 207, column: 9)
!332 = !DILocation(line: 207, column: 18, scope: !331)
!333 = !DILocation(line: 207, column: 24, scope: !331)
!334 = !DILocation(line: 207, column: 30, scope: !331, atomGroup: 1, atomRank: 2)
!335 = !DILocation(line: 207, column: 30, scope: !331, atomGroup: 1, atomRank: 1)
!336 = !DILocation(line: 209, column: 35, scope: !337)
!337 = distinct !DILexicalBlock(scope: !338, file: !64, line: 208, column: 26)
!338 = distinct !DILexicalBlock(scope: !339, file: !64, line: 208, column: 13)
!339 = distinct !DILexicalBlock(scope: !331, file: !64, line: 207, column: 36)
!340 = !DILocation(line: 209, column: 20, scope: !337, atomGroup: 3, atomRank: 2)
!341 = !DILocation(line: 210, column: 23, scope: !337, atomGroup: 4, atomRank: 1)
!342 = !DILocation(line: 211, column: 27, scope: !337, atomGroup: 5, atomRank: 2)
!343 = !DILocation(line: 211, column: 18, scope: !337)
!344 = !DILocation(line: 211, column: 25, scope: !337, atomGroup: 5, atomRank: 1)
!345 = !DILocation(line: 212, column: 13, scope: !337)
!346 = !DILocation(line: 212, column: 22, scope: !337)
!347 = !DILocation(line: 212, column: 33, scope: !337)
!348 = !DILocation(line: 212, column: 33, scope: !337, atomGroup: 6, atomRank: 2)
!349 = !DILocation(line: 212, column: 33, scope: !337, atomGroup: 6, atomRank: 1)
!350 = !DILocation(line: 213, column: 9, scope: !337)
!351 = !DILocation(line: 215, column: 1, scope: !325, atomGroup: 7, atomRank: 1)
!352 = distinct !DISubprogram(name: "Snd_RpcCmdB", scope: !64, file: !64, line: 218, type: !353, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !355, keyInstructions: true)
!353 = !DISubroutineType(types: !354)
!354 = !{null, !31, !31}
!355 = !{!356, !357}
!356 = !DILocalVariable(name: "a", arg: 1, scope: !352, file: !64, line: 218, type: !31)
!357 = !DILocalVariable(name: "b", arg: 2, scope: !352, file: !64, line: 218, type: !31)
!358 = !DILocation(line: 0, scope: !352)
!359 = !DILocation(line: 219, column: 21, scope: !352, atomGroup: 1, atomRank: 1)
!360 = !DILocation(line: 220, column: 21, scope: !352, atomGroup: 2, atomRank: 1)
!361 = !DILocation(line: 0, scope: !73, inlinedAt: !362)
!362 = distinct !DILocation(line: 221, column: 5, scope: !352)
!363 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !362)
!364 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !362)
!365 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !362)
!366 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !362)
!367 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !362)
!368 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !362)
!369 = !DILocation(line: 222, column: 1, scope: !352, atomGroup: 3, atomRank: 1)
!370 = distinct !DISubprogram(name: "Snd_RpcCmdC", scope: !64, file: !64, line: 225, type: !91, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !371, keyInstructions: true)
!371 = !{!372}
!372 = !DILocalVariable(name: "a", arg: 1, scope: !370, file: !64, line: 225, type: !31)
!373 = !DILocation(line: 0, scope: !370)
!374 = !DILocation(line: 226, column: 21, scope: !370, atomGroup: 1, atomRank: 1)
!375 = !DILocation(line: 0, scope: !73, inlinedAt: !376)
!376 = distinct !DILocation(line: 227, column: 5, scope: !370)
!377 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !376)
!378 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !376)
!379 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !376)
!380 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !376)
!381 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !376)
!382 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !376)
!383 = !DILocation(line: 228, column: 1, scope: !370, atomGroup: 2, atomRank: 1)
!384 = distinct !DISubprogram(name: "Snd_RpcFlush", scope: !64, file: !64, line: 231, type: !123, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!385 = !DILocation(line: 0, scope: !73, inlinedAt: !386)
!386 = distinct !DILocation(line: 232, column: 5, scope: !384)
!387 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !386)
!388 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !386)
!389 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !386)
!390 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !386)
!391 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !386)
!392 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !386)
!393 = !DILocation(line: 102, column: 12, scope: !73, inlinedAt: !386)
!394 = !DILocation(line: 233, column: 18, scope: !395)
!395 = distinct !DILexicalBlock(scope: !384, file: !64, line: 233, column: 9)
!396 = !DILocation(line: 233, column: 24, scope: !395)
!397 = !DILocation(line: 233, column: 30, scope: !395, atomGroup: 1, atomRank: 2)
!398 = !DILocation(line: 233, column: 30, scope: !395, atomGroup: 1, atomRank: 1)
!399 = !DILocation(line: 234, column: 9, scope: !400)
!400 = distinct !DILexicalBlock(scope: !395, file: !64, line: 233, column: 36)
!401 = !DILocation(line: 235, column: 28, scope: !400)
!402 = !DILocation(line: 235, column: 37, scope: !400)
!403 = !DILocation(line: 235, column: 37, scope: !400, atomGroup: 2, atomRank: 1)
!404 = !DILocation(line: 0, scope: !73, inlinedAt: !405)
!405 = distinct !DILocation(line: 236, column: 9, scope: !400)
!406 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !405)
!407 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !405)
!408 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !405)
!409 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !405)
!410 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !405)
!411 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !405)
!412 = !DILocation(line: 238, column: 13, scope: !384)
!413 = !DILocation(line: 237, column: 5, scope: !400)
!414 = !DILocation(line: 238, column: 22, scope: !384)
!415 = !DILocation(line: 238, column: 12, scope: !384)
!416 = !DILocation(line: 238, column: 5, scope: !384)
!417 = !DILocation(line: 239, column: 1, scope: !384, atomGroup: 3, atomRank: 1)
!418 = distinct !DISubprogram(name: "Snd_RpcSetMono", scope: !64, file: !64, line: 242, type: !91, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !419, keyInstructions: true)
!419 = !{!420}
!420 = !DILocalVariable(name: "mono", arg: 1, scope: !418, file: !64, line: 242, type: !31)
!421 = !DILocation(line: 0, scope: !418)
!422 = !DILocation(line: 243, column: 21, scope: !418, atomGroup: 1, atomRank: 1)
!423 = !DILocation(line: 0, scope: !73, inlinedAt: !424)
!424 = distinct !DILocation(line: 244, column: 5, scope: !418)
!425 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !424)
!426 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !424)
!427 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !424)
!428 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !424)
!429 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !424)
!430 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !424)
!431 = !DILocation(line: 245, column: 1, scope: !418, atomGroup: 2, atomRank: 1)
!432 = distinct !DISubprogram(name: "Snd_RpcSetPause", scope: !64, file: !64, line: 248, type: !353, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !433, keyInstructions: true)
!433 = !{!434, !435}
!434 = !DILocalVariable(name: "mask", arg: 1, scope: !432, file: !64, line: 248, type: !31)
!435 = !DILocalVariable(name: "on", arg: 2, scope: !432, file: !64, line: 248, type: !31)
!436 = !DILocation(line: 0, scope: !432)
!437 = !DILocation(line: 249, column: 21, scope: !432, atomGroup: 1, atomRank: 1)
!438 = !DILocation(line: 250, column: 21, scope: !432, atomGroup: 2, atomRank: 1)
!439 = !DILocation(line: 0, scope: !73, inlinedAt: !440)
!440 = distinct !DILocation(line: 251, column: 5, scope: !432)
!441 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !440)
!442 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !440)
!443 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !440)
!444 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !440)
!445 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !440)
!446 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !440)
!447 = !DILocation(line: 252, column: 1, scope: !432, atomGroup: 3, atomRank: 1)
!448 = distinct !DISubprogram(name: "Snd_RpcStopBank", scope: !64, file: !64, line: 255, type: !91, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !449, keyInstructions: true)
!449 = !{!450}
!450 = !DILocalVariable(name: "mask", arg: 1, scope: !448, file: !64, line: 255, type: !31)
!451 = !DILocation(line: 0, scope: !448)
!452 = !DILocation(line: 256, column: 21, scope: !448, atomGroup: 1, atomRank: 1)
!453 = !DILocation(line: 0, scope: !73, inlinedAt: !454)
!454 = distinct !DILocation(line: 257, column: 5, scope: !448)
!455 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !454)
!456 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !454)
!457 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !454)
!458 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !454)
!459 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !454)
!460 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !454)
!461 = !DILocation(line: 258, column: 1, scope: !448, atomGroup: 2, atomRank: 1)
!462 = distinct !DISubprogram(name: "Snd_RpcSetVolume", scope: !64, file: !64, line: 261, type: !353, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !463, keyInstructions: true)
!463 = !{!464, !465}
!464 = !DILocalVariable(name: "mask", arg: 1, scope: !462, file: !64, line: 261, type: !31)
!465 = !DILocalVariable(name: "volume", arg: 2, scope: !462, file: !64, line: 261, type: !31)
!466 = !DILocation(line: 0, scope: !462)
!467 = !DILocation(line: 262, column: 21, scope: !462, atomGroup: 1, atomRank: 1)
!468 = !DILocation(line: 263, column: 21, scope: !462, atomGroup: 2, atomRank: 1)
!469 = !DILocation(line: 0, scope: !73, inlinedAt: !470)
!470 = distinct !DILocation(line: 264, column: 5, scope: !462)
!471 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !470)
!472 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !470)
!473 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !470)
!474 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !470)
!475 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !470)
!476 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !470)
!477 = !DILocation(line: 265, column: 1, scope: !462, atomGroup: 3, atomRank: 1)
!478 = distinct !DISubprogram(name: "Snd_RpcCmd8", scope: !64, file: !64, line: 268, type: !91, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !479, keyInstructions: true)
!479 = !{!480}
!480 = !DILocalVariable(name: "a", arg: 1, scope: !478, file: !64, line: 268, type: !31)
!481 = !DILocation(line: 0, scope: !478)
!482 = !DILocation(line: 269, column: 21, scope: !478, atomGroup: 1, atomRank: 1)
!483 = !DILocation(line: 0, scope: !73, inlinedAt: !484)
!484 = distinct !DILocation(line: 270, column: 5, scope: !478)
!485 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !484)
!486 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !484)
!487 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !484)
!488 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !484)
!489 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !484)
!490 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !484)
!491 = !DILocation(line: 271, column: 1, scope: !478, atomGroup: 2, atomRank: 1)
!492 = distinct !DISubprogram(name: "Snd_SpuTransfer", scope: !64, file: !64, line: 274, type: !493, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !495, keyInstructions: true)
!493 = !DISubroutineType(types: !494)
!494 = !{null, !34, !31, !31}
!495 = !{!496, !497, !498}
!496 = !DILocalVariable(name: "iopAddr", arg: 1, scope: !492, file: !64, line: 274, type: !34)
!497 = !DILocalVariable(name: "spuAddr", arg: 2, scope: !492, file: !64, line: 274, type: !31)
!498 = !DILocalVariable(name: "size", arg: 3, scope: !492, file: !64, line: 274, type: !31)
!499 = !DILocation(line: 0, scope: !492)
!500 = !DILocation(line: 275, column: 5, scope: !492)
!501 = !DILocation(line: 276, column: 1, scope: !492, atomGroup: 1, atomRank: 1)
!502 = !DISubprogram(name: "func_002967C0", scope: !64, file: !64, line: 85, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubroutineType(types: !504)
!504 = !{!31, !31, !31, null}
!505 = distinct !DISubprogram(name: "Snd_SpuTransferWait", scope: !64, file: !64, line: 279, type: !112, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!506 = !DILocation(line: 280, column: 12, scope: !505, atomGroup: 1, atomRank: 2)
!507 = !DILocation(line: 280, column: 5, scope: !505, atomGroup: 1, atomRank: 1)
!508 = distinct !DISubprogram(name: "Snd_SpuTransferCheck", scope: !64, file: !64, line: 284, type: !112, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!509 = !DILocation(line: 285, column: 12, scope: !508, atomGroup: 1, atomRank: 2)
!510 = !DILocation(line: 285, column: 5, scope: !508, atomGroup: 1, atomRank: 1)
!511 = distinct !DISubprogram(name: "Snd_RpcCmdE", scope: !64, file: !64, line: 289, type: !123, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!512 = !DILocation(line: 0, scope: !73, inlinedAt: !513)
!513 = distinct !DILocation(line: 290, column: 5, scope: !511)
!514 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !513)
!515 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !513)
!516 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !513)
!517 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !513)
!518 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !513)
!519 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !513)
!520 = !DILocation(line: 291, column: 1, scope: !511, atomGroup: 1, atomRank: 1)
!521 = distinct !DISubprogram(name: "Snd_RpcSetFighters", scope: !64, file: !64, line: 294, type: !522, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !525, keyInstructions: true)
!522 = !DISubroutineType(types: !523)
!523 = !{null, !31, !524}
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!525 = !{!526, !527, !528}
!526 = !DILocalVariable(name: "count", arg: 1, scope: !521, file: !64, line: 294, type: !31)
!527 = !DILocalVariable(name: "ids", arg: 2, scope: !521, file: !64, line: 294, type: !524)
!528 = !DILocalVariable(name: "i", scope: !521, file: !64, line: 295, type: !31)
!529 = !DILocation(line: 0, scope: !521)
!530 = !DILocation(line: 297, column: 23, scope: !521, atomGroup: 1, atomRank: 2)
!531 = !DILocation(line: 297, column: 21, scope: !521, atomGroup: 1, atomRank: 1)
!532 = !DILocation(line: 298, column: 19, scope: !533, atomGroup: 36, atomRank: 1)
!533 = distinct !DILexicalBlock(scope: !521, file: !64, line: 298, column: 5)
!534 = !DILocation(line: 298, column: 5, scope: !521, atomGroup: 37, atomRank: 1)
!535 = !DILocation(line: 298, column: 19, scope: !533, atomGroup: 3, atomRank: 1)
!536 = !DILocation(line: 298, column: 5, scope: !521)
!537 = !DILocation(line: 299, column: 31, scope: !538)
!538 = distinct !DILexicalBlock(scope: !533, file: !64, line: 298, column: 33)
!539 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 5, atomRank: 3)
!540 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 5, atomRank: 2)
!541 = !DILocation(line: 299, column: 24, scope: !538)
!542 = !DILocation(line: 299, column: 9, scope: !538)
!543 = !DILocation(line: 299, column: 29, scope: !538, atomGroup: 5, atomRank: 1)
!544 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 291, atomRank: 3)
!545 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 291, atomRank: 2)
!546 = !DILocation(line: 299, column: 29, scope: !538, atomGroup: 291, atomRank: 1)
!547 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 294, atomRank: 3)
!548 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 294, atomRank: 2)
!549 = !DILocation(line: 299, column: 29, scope: !538, atomGroup: 294, atomRank: 1)
!550 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 297, atomRank: 3)
!551 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 297, atomRank: 2)
!552 = !DILocation(line: 299, column: 29, scope: !538, atomGroup: 297, atomRank: 1)
!553 = !DILocation(line: 298, column: 5, scope: !521, atomGroup: 299, atomRank: 1)
!554 = distinct !{!554, !536, !555}
!555 = !DILocation(line: 300, column: 5, scope: !521)
!556 = !DILocation(line: 298, column: 5, scope: !521, atomGroup: 4, atomRank: 1)
!557 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 288, atomRank: 3)
!558 = !DILocation(line: 299, column: 31, scope: !538, atomGroup: 288, atomRank: 2)
!559 = !DILocation(line: 299, column: 29, scope: !538, atomGroup: 288, atomRank: 1)
!560 = !DILocation(line: 298, column: 5, scope: !521, atomGroup: 290, atomRank: 1)
!561 = distinct !{!561, !562}
!562 = !{!"llvm.loop.unroll.disable"}
!563 = !DILocation(line: 0, scope: !73, inlinedAt: !564)
!564 = distinct !DILocation(line: 301, column: 5, scope: !521)
!565 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !564)
!566 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !564)
!567 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !564)
!568 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !564)
!569 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !564)
!570 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !564)
!571 = !DILocation(line: 302, column: 1, scope: !521, atomGroup: 8, atomRank: 1)
!572 = distinct !DISubprogram(name: "Snd_BankIndex", scope: !64, file: !64, line: 305, type: !573, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !575, keyInstructions: true)
!573 = !DISubroutineType(types: !574)
!574 = !{!31, !38}
!575 = !{!576, !577, !578}
!576 = !DILocalVariable(name: "mask", arg: 1, scope: !572, file: !64, line: 305, type: !38)
!577 = !DILocalVariable(name: "idx", scope: !572, file: !64, line: 306, type: !31)
!578 = !DILocalVariable(name: "i", scope: !572, file: !64, line: 307, type: !31)
!579 = !DILocation(line: 0, scope: !572)
!580 = !DILocation(line: 310, column: 18, scope: !581)
!581 = distinct !DILexicalBlock(scope: !582, file: !64, line: 310, column: 13)
!582 = distinct !DILexicalBlock(scope: !583, file: !64, line: 309, column: 29)
!583 = distinct !DILexicalBlock(scope: !572, file: !64, line: 309, column: 5)
!584 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 5, atomRank: 2)
!585 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 5, atomRank: 1)
!586 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 40, atomRank: 2)
!587 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 40, atomRank: 1)
!588 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 44, atomRank: 2)
!589 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 44, atomRank: 1)
!590 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 48, atomRank: 2)
!591 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 48, atomRank: 1)
!592 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 52, atomRank: 2)
!593 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 52, atomRank: 1)
!594 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 56, atomRank: 2)
!595 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 56, atomRank: 1)
!596 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 60, atomRank: 2)
!597 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 60, atomRank: 1)
!598 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 64, atomRank: 2)
!599 = !DILocation(line: 310, column: 18, scope: !581, atomGroup: 64, atomRank: 1)
!600 = !DILocation(line: 315, column: 5, scope: !572, atomGroup: 11, atomRank: 1)
!601 = distinct !DISubprogram(name: "Snd_ScaleVolume", scope: !64, file: !64, line: 319, type: !602, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !604, keyInstructions: true)
!602 = !DISubroutineType(types: !603)
!603 = !{!31, !31, !31}
!604 = !{!605, !606}
!605 = !DILocalVariable(name: "bank", arg: 1, scope: !601, file: !64, line: 319, type: !31)
!606 = !DILocalVariable(name: "volume", arg: 2, scope: !601, file: !64, line: 319, type: !31)
!607 = !DILocation(line: 0, scope: !601)
!608 = !DILocation(line: 320, column: 15, scope: !601)
!609 = !DILocation(line: 320, column: 12, scope: !601, atomGroup: 1, atomRank: 2)
!610 = !DILocation(line: 321, column: 15, scope: !601)
!611 = !DILocation(line: 321, column: 26, scope: !601)
!612 = !DILocation(line: 321, column: 12, scope: !601, atomGroup: 2, atomRank: 2)
!613 = !DILocation(line: 322, column: 12, scope: !601, atomGroup: 3, atomRank: 2)
!614 = !DILocation(line: 326, column: 16, scope: !615, atomGroup: 6, atomRank: 1)
!615 = distinct !DILexicalBlock(scope: !601, file: !64, line: 326, column: 9)
!616 = !DILocation(line: 329, column: 5, scope: !601, atomGroup: 8, atomRank: 1)
!617 = distinct !DISubprogram(name: "Snd_ScalePan", scope: !64, file: !64, line: 333, type: !618, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !620, keyInstructions: true)
!618 = !DISubroutineType(types: !619)
!619 = !{!31, !31}
!620 = !{!621, !622}
!621 = !DILocalVariable(name: "pan", arg: 1, scope: !617, file: !64, line: 333, type: !31)
!622 = !DILocalVariable(name: "v", scope: !617, file: !64, line: 334, type: !31)
!623 = !DILocation(line: 0, scope: !617)
!624 = !DILocation(line: 339, column: 11, scope: !625, atomGroup: 4, atomRank: 1)
!625 = distinct !DILexicalBlock(scope: !617, file: !64, line: 339, column: 9)
!626 = !DILocation(line: 342, column: 5, scope: !617, atomGroup: 7, atomRank: 1)
!627 = distinct !DISubprogram(name: "Snd_ScalePitch", scope: !64, file: !64, line: 346, type: !618, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "pitch", arg: 1, scope: !627, file: !64, line: 346, type: !31)
!630 = !DILocalVariable(name: "v", scope: !627, file: !64, line: 347, type: !31)
!631 = !DILocation(line: 0, scope: !627)
!632 = !DILocation(line: 347, column: 13, scope: !627)
!633 = !DILocation(line: 347, column: 24, scope: !627, atomGroup: 1, atomRank: 3)
!634 = !DILocation(line: 347, column: 13, scope: !627, atomGroup: 1, atomRank: 2)
!635 = !DILocation(line: 352, column: 11, scope: !636, atomGroup: 4, atomRank: 1)
!636 = distinct !DILexicalBlock(scope: !627, file: !64, line: 352, column: 9)
!637 = !DILocation(line: 355, column: 5, scope: !627, atomGroup: 7, atomRank: 1)
!638 = distinct !DISubprogram(name: "Snd_SetupBank", scope: !64, file: !64, line: 359, type: !639, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !673, keyInstructions: true)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !641, !38, !664, !31}
!641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !642, size: 64)
!642 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndBank", file: !6, line: 125, baseType: !643)
!643 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndBank", file: !6, line: 108, size: 608, elements: !644)
!644 = !{!645, !646, !647, !648, !649, !650, !651, !652, !653, !654, !655, !656, !657, !658, !659, !660}
!645 = !DIDerivedType(tag: DW_TAG_member, name: "spuAddr", scope: !643, file: !6, line: 109, baseType: !31, size: 32)
!646 = !DIDerivedType(tag: DW_TAG_member, name: "seqIop", scope: !643, file: !6, line: 110, baseType: !101, size: 32, offset: 32)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "hdIop", scope: !643, file: !6, line: 111, baseType: !101, size: 32, offset: 64)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !643, file: !6, line: 112, baseType: !101, size: 32, offset: 96)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "hd", scope: !643, file: !6, line: 113, baseType: !101, size: 32, offset: 128)
!650 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !643, file: !6, line: 114, baseType: !101, size: 32, offset: 160)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "bodySize", scope: !643, file: !6, line: 115, baseType: !31, size: 32, offset: 192)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "hdSize", scope: !643, file: !6, line: 116, baseType: !31, size: 32, offset: 224)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "seqSize", scope: !643, file: !6, line: 117, baseType: !31, size: 32, offset: 256)
!654 = !DIDerivedType(tag: DW_TAG_member, name: "spuSize", scope: !643, file: !6, line: 118, baseType: !31, size: 32, offset: 288)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "hdIopSize", scope: !643, file: !6, line: 119, baseType: !31, size: 32, offset: 320)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "seqIopSize", scope: !643, file: !6, line: 120, baseType: !31, size: 32, offset: 352)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !643, file: !6, line: 121, baseType: !31, size: 32, offset: 384)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "uploading", scope: !643, file: !6, line: 122, baseType: !31, size: 32, offset: 416)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "vagMax", scope: !643, file: !6, line: 123, baseType: !60, size: 8, offset: 448)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "loopBits", scope: !643, file: !6, line: 124, baseType: !661, size: 152, offset: 456)
!661 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 152, elements: !662)
!662 = !{!663}
!663 = !DISubrange(count: 19)
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !665, size: 64)
!665 = !DIDerivedType(tag: DW_TAG_typedef, name: "SndBankFile", file: !6, line: 105, baseType: !666)
!666 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SndBankFile", file: !6, line: 99, size: 160, elements: !667)
!667 = !{!668, !669, !670, !671, !672}
!668 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !666, file: !6, line: 100, baseType: !38, size: 32)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "bodyOfs", scope: !666, file: !6, line: 101, baseType: !38, size: 32, offset: 32)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "hdOfs", scope: !666, file: !6, line: 102, baseType: !38, size: 32, offset: 64)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "seqOfs", scope: !666, file: !6, line: 103, baseType: !38, size: 32, offset: 96)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "endOfs", scope: !666, file: !6, line: 104, baseType: !38, size: 32, offset: 128)
!673 = !{!674, !675, !676, !677, !678}
!674 = !DILocalVariable(name: "bank", arg: 1, scope: !638, file: !64, line: 359, type: !641)
!675 = !DILocalVariable(name: "mask", arg: 2, scope: !638, file: !64, line: 359, type: !38)
!676 = !DILocalVariable(name: "file", arg: 3, scope: !638, file: !64, line: 359, type: !664)
!677 = !DILocalVariable(name: "alloc", arg: 4, scope: !638, file: !64, line: 359, type: !31)
!678 = !DILocalVariable(name: "size", scope: !638, file: !64, line: 360, type: !31)
!679 = distinct !DIAssignID()
!680 = !DILocation(line: 0, scope: !638)
!681 = !DILocation(line: 362, column: 28, scope: !638)
!682 = !DILocation(line: 362, column: 42, scope: !638)
!683 = !DILocation(line: 362, column: 34, scope: !638, atomGroup: 1, atomRank: 2)
!684 = !DILocation(line: 362, column: 11, scope: !638)
!685 = !DILocation(line: 362, column: 20, scope: !638, atomGroup: 1, atomRank: 1)
!686 = !DILocation(line: 363, column: 18, scope: !638)
!687 = !DILocation(line: 363, column: 54, scope: !638)
!688 = !DILocation(line: 363, column: 62, scope: !638)
!689 = !DILocation(line: 363, column: 46, scope: !638, atomGroup: 2, atomRank: 2)
!690 = !DILocation(line: 363, column: 11, scope: !638)
!691 = !DILocation(line: 363, column: 16, scope: !638, atomGroup: 2, atomRank: 1)
!692 = !DILocation(line: 364, column: 26, scope: !638)
!693 = !DILocation(line: 364, column: 41, scope: !638)
!694 = !DILocation(line: 364, column: 33, scope: !638, atomGroup: 3, atomRank: 2)
!695 = !DILocation(line: 364, column: 11, scope: !638)
!696 = !DILocation(line: 364, column: 18, scope: !638, atomGroup: 3, atomRank: 1)
!697 = !DILocation(line: 365, column: 52, scope: !638)
!698 = !DILocation(line: 365, column: 58, scope: !638)
!699 = !DILocation(line: 365, column: 44, scope: !638, atomGroup: 4, atomRank: 2)
!700 = !DILocation(line: 365, column: 11, scope: !638)
!701 = !DILocation(line: 365, column: 14, scope: !638, atomGroup: 4, atomRank: 1)
!702 = !DILocation(line: 366, column: 27, scope: !638)
!703 = !DILocation(line: 366, column: 42, scope: !638)
!704 = !DILocation(line: 366, column: 34, scope: !638, atomGroup: 5, atomRank: 2)
!705 = !DILocation(line: 366, column: 11, scope: !638)
!706 = !DILocation(line: 366, column: 19, scope: !638, atomGroup: 5, atomRank: 1)
!707 = !DILocation(line: 367, column: 53, scope: !638)
!708 = !DILocation(line: 367, column: 60, scope: !638)
!709 = !DILocation(line: 367, column: 45, scope: !638, atomGroup: 6, atomRank: 2)
!710 = !DILocation(line: 367, column: 11, scope: !638)
!711 = !DILocation(line: 367, column: 15, scope: !638, atomGroup: 6, atomRank: 1)
!712 = !DILocation(line: 368, column: 9, scope: !713, atomGroup: 7, atomRank: 2)
!713 = distinct !DILexicalBlock(scope: !638, file: !64, line: 368, column: 9)
!714 = !DILocation(line: 368, column: 9, scope: !713, atomGroup: 7, atomRank: 1)
!715 = !DILocation(line: 369, column: 22, scope: !716)
!716 = distinct !DILexicalBlock(scope: !713, file: !64, line: 368, column: 16)
!717 = !DILocation(line: 369, column: 36, scope: !716)
!718 = !DILocation(line: 369, column: 28, scope: !716, atomGroup: 8, atomRank: 2)
!719 = !DILocation(line: 370, column: 9, scope: !716, atomGroup: 9, atomRank: 1)
!720 = !DILocation(line: 374, column: 17, scope: !721, atomGroup: 11, atomRank: 1)
!721 = distinct !DILexicalBlock(scope: !716, file: !64, line: 370, column: 23)
!722 = !DILocation(line: 379, column: 15, scope: !716)
!723 = !DILocation(line: 379, column: 23, scope: !716, atomGroup: 72, atomRank: 1)
!724 = !DILocation(line: 380, column: 25, scope: !716, atomGroup: 73, atomRank: 2)
!725 = !DILocation(line: 380, column: 23, scope: !716, atomGroup: 73, atomRank: 1)
!726 = !DILocation(line: 392, column: 15, scope: !716)
!727 = !DILocation(line: 392, column: 25, scope: !716, atomGroup: 75, atomRank: 1)
!728 = !DILocation(line: 393, column: 23, scope: !716, atomGroup: 76, atomRank: 3)
!729 = !DILocation(line: 393, column: 23, scope: !716, atomGroup: 76, atomRank: 2)
!730 = !DILocation(line: 393, column: 15, scope: !716)
!731 = !DILocation(line: 393, column: 21, scope: !716, atomGroup: 76, atomRank: 1)
!732 = !DILocation(line: 396, column: 9, scope: !716, atomGroup: 25, atomRank: 1)
!733 = !DILocation(line: 0, scope: !716)
!734 = !DILocation(line: 379, column: 23, scope: !716, atomGroup: 14, atomRank: 1)
!735 = !DILocation(line: 380, column: 25, scope: !716, atomGroup: 15, atomRank: 2)
!736 = !DILocation(line: 380, column: 23, scope: !716, atomGroup: 15, atomRank: 1)
!737 = !DILocation(line: 382, column: 22, scope: !716)
!738 = !DILocation(line: 382, column: 37, scope: !716)
!739 = !DILocation(line: 382, column: 29, scope: !716, atomGroup: 16, atomRank: 2)
!740 = !DILocation(line: 383, column: 9, scope: !716, atomGroup: 17, atomRank: 1)
!741 = !DILocation(line: 387, column: 17, scope: !742, atomGroup: 19, atomRank: 1)
!742 = distinct !DILexicalBlock(scope: !716, file: !64, line: 383, column: 23)
!743 = !DILocation(line: 392, column: 25, scope: !716, atomGroup: 22, atomRank: 1)
!744 = !DILocation(line: 393, column: 23, scope: !716, atomGroup: 23, atomRank: 3)
!745 = !DILocation(line: 393, column: 23, scope: !716, atomGroup: 23, atomRank: 2)
!746 = !DILocation(line: 393, column: 21, scope: !716, atomGroup: 23, atomRank: 1)
!747 = !DILocation(line: 395, column: 22, scope: !716)
!748 = !DILocation(line: 395, column: 37, scope: !716)
!749 = !DILocation(line: 395, column: 29, scope: !716, atomGroup: 24, atomRank: 2)
!750 = !DILocation(line: 400, column: 17, scope: !751, atomGroup: 27, atomRank: 1)
!751 = distinct !DILexicalBlock(scope: !716, file: !64, line: 396, column: 23)
!752 = !DILocation(line: 405, column: 15, scope: !716)
!753 = !DILocation(line: 405, column: 26, scope: !716, atomGroup: 30, atomRank: 1)
!754 = !DILocation(line: 406, column: 24, scope: !716, atomGroup: 31, atomRank: 3)
!755 = !DILocation(line: 406, column: 24, scope: !716, atomGroup: 31, atomRank: 2)
!756 = !DILocation(line: 406, column: 15, scope: !716)
!757 = !DILocation(line: 406, column: 22, scope: !716, atomGroup: 31, atomRank: 1)
!758 = !DILocation(line: 407, column: 5, scope: !716)
!759 = !DILocalVariable(name: "file", arg: 1, scope: !760, file: !64, line: 776, type: !664)
!760 = distinct !DISubprogram(name: "SndHd_GetVagMax", scope: !64, file: !64, line: 776, type: !761, scopeLine: 776, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !763, keyInstructions: true)
!761 = !DISubroutineType(types: !762)
!762 = !{!31, !664}
!763 = !{!759}
!764 = !DILocation(line: 0, scope: !760, inlinedAt: !765)
!765 = distinct !DILocation(line: 408, column: 20, scope: !638)
!766 = !DILocation(line: 777, column: 65, scope: !760, inlinedAt: !765)
!767 = !DILocation(line: 777, column: 71, scope: !760, inlinedAt: !765)
!768 = !DILocation(line: 777, column: 57, scope: !760, inlinedAt: !765)
!769 = !DILocation(line: 777, column: 29, scope: !760, inlinedAt: !765)
!770 = !DILocalVariable(name: "head", arg: 1, scope: !771, file: !64, line: 771, type: !775)
!771 = distinct !DISubprogram(name: "SndHd_GetVagInfo", scope: !64, file: !64, line: 771, type: !772, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !776, keyInstructions: true)
!772 = !DISubroutineType(types: !773)
!773 = !{!774, !775}
!774 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!776 = !{!770}
!777 = !DILocation(line: 0, scope: !771, inlinedAt: !778)
!778 = distinct !DILocation(line: 777, column: 12, scope: !760, inlinedAt: !765)
!779 = !DILocation(line: 772, column: 55, scope: !771, inlinedAt: !778)
!780 = !DILocation(line: 772, column: 65, scope: !771, inlinedAt: !778)
!781 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !778)
!782 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !778, atomGroup: 1, atomRank: 4)
!783 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !765)
!784 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !765, atomGroup: 1, atomRank: 2)
!785 = !DILocation(line: 408, column: 20, scope: !638, atomGroup: 32, atomRank: 2)
!786 = !DILocation(line: 408, column: 11, scope: !638)
!787 = !DILocation(line: 408, column: 18, scope: !638, atomGroup: 32, atomRank: 1)
!788 = !DILocalVariable(name: "flags", scope: !789, file: !64, line: 799, type: !798)
!789 = distinct !DISubprogram(name: "SndHd_GetLoopBits", scope: !64, file: !64, line: 798, type: !790, scopeLine: 798, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !793, keyInstructions: true)
!790 = !DISubroutineType(types: !791)
!791 = !{null, !664, !792}
!792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!793 = !{!794, !795, !788, !796, !797}
!794 = !DILocalVariable(name: "file", arg: 1, scope: !789, file: !64, line: 798, type: !664)
!795 = !DILocalVariable(name: "bits", arg: 2, scope: !789, file: !64, line: 798, type: !792)
!796 = !DILocalVariable(name: "count", scope: !789, file: !64, line: 800, type: !31)
!797 = !DILocalVariable(name: "i", scope: !789, file: !64, line: 801, type: !31)
!798 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 1024, elements: !799)
!799 = !{!800}
!800 = !DISubrange(count: 128)
!801 = !DILocation(line: 0, scope: !789, inlinedAt: !802)
!802 = distinct !DILocation(line: 409, column: 5, scope: !638)
!803 = !DILocation(line: 799, column: 5, scope: !789, inlinedAt: !802)
!804 = !DILocation(line: 0, scope: !760, inlinedAt: !805)
!805 = distinct !DILocation(line: 800, column: 17, scope: !789, inlinedAt: !802)
!806 = !DILocation(line: 777, column: 65, scope: !760, inlinedAt: !805)
!807 = !DILocation(line: 777, column: 71, scope: !760, inlinedAt: !805)
!808 = !DILocation(line: 777, column: 57, scope: !760, inlinedAt: !805)
!809 = !DILocation(line: 777, column: 29, scope: !760, inlinedAt: !805)
!810 = !DILocation(line: 0, scope: !771, inlinedAt: !811)
!811 = distinct !DILocation(line: 777, column: 12, scope: !760, inlinedAt: !805)
!812 = !DILocation(line: 772, column: 55, scope: !771, inlinedAt: !811)
!813 = !DILocation(line: 772, column: 65, scope: !771, inlinedAt: !811)
!814 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !811)
!815 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !811, atomGroup: 1, atomRank: 4)
!816 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !805)
!817 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !805, atomGroup: 1, atomRank: 2)
!818 = !DILocalVariable(name: "file", arg: 1, scope: !819, file: !64, line: 781, type: !664)
!819 = distinct !DISubprogram(name: "SndHd_GetLoopFlags", scope: !64, file: !64, line: 781, type: !790, scopeLine: 781, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !820, keyInstructions: true)
!820 = !{!818, !821, !822, !823, !824}
!821 = !DILocalVariable(name: "flags", arg: 2, scope: !819, file: !64, line: 781, type: !792)
!822 = !DILocalVariable(name: "chunk", scope: !819, file: !64, line: 782, type: !39)
!823 = !DILocalVariable(name: "param", scope: !819, file: !64, line: 783, type: !51)
!824 = !DILocalVariable(name: "i", scope: !819, file: !64, line: 784, type: !38)
!825 = !DILocation(line: 0, scope: !819, inlinedAt: !826)
!826 = distinct !DILocation(line: 803, column: 5, scope: !789, inlinedAt: !802)
!827 = !DILocation(line: 0, scope: !771, inlinedAt: !828)
!828 = distinct !DILocation(line: 782, column: 46, scope: !819, inlinedAt: !826)
!829 = !DILocation(line: 782, column: 46, scope: !819, inlinedAt: !826, atomGroup: 1, atomRank: 2)
!830 = !DILocation(line: 783, column: 95, scope: !819, inlinedAt: !826)
!831 = !DILocation(line: 783, column: 74, scope: !819, inlinedAt: !826, atomGroup: 2, atomRank: 2)
!832 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !826, atomGroup: 69, atomRank: 1)
!833 = !DILocation(line: 787, column: 20, scope: !834, inlinedAt: !826)
!834 = distinct !DILexicalBlock(scope: !835, file: !64, line: 787, column: 13)
!835 = distinct !DILexicalBlock(scope: !836, file: !64, line: 786, column: 45)
!836 = distinct !DILexicalBlock(scope: !819, file: !64, line: 786, column: 5)
!837 = !DILocation(line: 787, column: 13, scope: !834, inlinedAt: !826, atomGroup: 6, atomRank: 2)
!838 = !DILocation(line: 0, scope: !834, inlinedAt: !826)
!839 = !DILocation(line: 792, column: 14, scope: !835, inlinedAt: !826, atomGroup: 9, atomRank: 2)
!840 = !DILocation(line: 793, column: 14, scope: !835, inlinedAt: !826, atomGroup: 10, atomRank: 2)
!841 = !DILocation(line: 786, column: 41, scope: !836, inlinedAt: !826, atomGroup: 11, atomRank: 2)
!842 = !DILocation(line: 786, column: 19, scope: !836, inlinedAt: !826, atomGroup: 4, atomRank: 1)
!843 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !826, atomGroup: 5, atomRank: 1)
!844 = distinct !{!844, !845, !846}
!845 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !826)
!846 = !DILocation(line: 794, column: 5, scope: !819, inlinedAt: !826)
!847 = !DILocation(line: 409, column: 35, scope: !638)
!848 = !DILocation(line: 804, column: 19, scope: !849, inlinedAt: !802, atomGroup: 70, atomRank: 1)
!849 = distinct !DILexicalBlock(scope: !789, file: !64, line: 804, column: 5)
!850 = !DILocation(line: 804, column: 5, scope: !789, inlinedAt: !802, atomGroup: 71, atomRank: 1)
!851 = !DILocation(line: 804, column: 19, scope: !849, inlinedAt: !802, atomGroup: 3, atomRank: 1)
!852 = !DILocation(line: 804, column: 5, scope: !789, inlinedAt: !802)
!853 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802)
!854 = distinct !DILexicalBlock(scope: !855, file: !64, line: 805, column: 13)
!855 = distinct !DILexicalBlock(scope: !849, file: !64, line: 804, column: 33)
!856 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 5, atomRank: 2)
!857 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 5, atomRank: 1)
!858 = !DILocation(line: 806, column: 36, scope: !859, inlinedAt: !802)
!859 = distinct !DILexicalBlock(scope: !854, file: !64, line: 805, column: 23)
!860 = !DILocation(line: 806, column: 30, scope: !859, inlinedAt: !802)
!861 = !DILocation(line: 806, column: 20, scope: !859, inlinedAt: !802)
!862 = !DILocation(line: 806, column: 13, scope: !859, inlinedAt: !802)
!863 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802)
!864 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 6, atomRank: 2)
!865 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 6, atomRank: 1)
!866 = !DILocation(line: 807, column: 9, scope: !859, inlinedAt: !802)
!867 = !DILocation(line: 804, column: 29, scope: !849, inlinedAt: !802, atomGroup: 7, atomRank: 2)
!868 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 305, atomRank: 2)
!869 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 305, atomRank: 1)
!870 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 306, atomRank: 2)
!871 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 306, atomRank: 1)
!872 = !DILocation(line: 804, column: 29, scope: !849, inlinedAt: !802, atomGroup: 307, atomRank: 2)
!873 = !DILocation(line: 804, column: 5, scope: !789, inlinedAt: !802, atomGroup: 309, atomRank: 1)
!874 = distinct !{!874, !852, !875}
!875 = !DILocation(line: 808, column: 5, scope: !789, inlinedAt: !802)
!876 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 300, atomRank: 2)
!877 = !DILocation(line: 805, column: 13, scope: !854, inlinedAt: !802, atomGroup: 300, atomRank: 1)
!878 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 301, atomRank: 2)
!879 = !DILocation(line: 806, column: 25, scope: !859, inlinedAt: !802, atomGroup: 301, atomRank: 1)
!880 = !DILocation(line: 809, column: 1, scope: !789, inlinedAt: !802)
!881 = !DILocation(line: 410, column: 1, scope: !638, atomGroup: 33, atomRank: 1)
!882 = !DISubprogram(name: "SpuHeap_Alloc", scope: !64, file: !64, line: 90, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!883 = !DISubprogram(name: "IopHeap_Alloc", scope: !64, file: !64, line: 87, type: !884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!884 = !DISubroutineType(types: !885)
!885 = !{!34, !31}
!886 = !DILocation(line: 0, scope: !760)
!887 = !DILocation(line: 777, column: 29, scope: !760)
!888 = !DILocation(line: 777, column: 65, scope: !760)
!889 = !DILocation(line: 777, column: 71, scope: !760)
!890 = !DILocation(line: 777, column: 57, scope: !760)
!891 = !DILocation(line: 0, scope: !771, inlinedAt: !892)
!892 = distinct !DILocation(line: 777, column: 12, scope: !760)
!893 = !DILocation(line: 772, column: 55, scope: !771, inlinedAt: !892)
!894 = !DILocation(line: 772, column: 65, scope: !771, inlinedAt: !892)
!895 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !892)
!896 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !892, atomGroup: 1, atomRank: 4)
!897 = !DILocation(line: 777, column: 77, scope: !760)
!898 = !DILocation(line: 777, column: 77, scope: !760, atomGroup: 1, atomRank: 2)
!899 = !DILocation(line: 777, column: 5, scope: !760, atomGroup: 1, atomRank: 1)
!900 = distinct !DIAssignID()
!901 = !DILocation(line: 0, scope: !789)
!902 = !DILocation(line: 799, column: 5, scope: !789)
!903 = !DILocation(line: 0, scope: !760, inlinedAt: !904)
!904 = distinct !DILocation(line: 800, column: 17, scope: !789)
!905 = !DILocation(line: 777, column: 29, scope: !760, inlinedAt: !904)
!906 = !DILocation(line: 777, column: 65, scope: !760, inlinedAt: !904)
!907 = !DILocation(line: 777, column: 71, scope: !760, inlinedAt: !904)
!908 = !DILocation(line: 777, column: 57, scope: !760, inlinedAt: !904)
!909 = !DILocation(line: 0, scope: !771, inlinedAt: !910)
!910 = distinct !DILocation(line: 777, column: 12, scope: !760, inlinedAt: !904)
!911 = !DILocation(line: 772, column: 55, scope: !771, inlinedAt: !910)
!912 = !DILocation(line: 772, column: 65, scope: !771, inlinedAt: !910)
!913 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !910)
!914 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !910, atomGroup: 1, atomRank: 4)
!915 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !904)
!916 = !DILocation(line: 777, column: 77, scope: !760, inlinedAt: !904, atomGroup: 1, atomRank: 2)
!917 = !DILocation(line: 0, scope: !819, inlinedAt: !918)
!918 = distinct !DILocation(line: 803, column: 5, scope: !789)
!919 = !DILocation(line: 0, scope: !771, inlinedAt: !920)
!920 = distinct !DILocation(line: 782, column: 46, scope: !819, inlinedAt: !918)
!921 = !DILocation(line: 782, column: 46, scope: !819, inlinedAt: !918, atomGroup: 1, atomRank: 2)
!922 = !DILocation(line: 783, column: 95, scope: !819, inlinedAt: !918)
!923 = !DILocation(line: 783, column: 74, scope: !819, inlinedAt: !918, atomGroup: 2, atomRank: 2)
!924 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !918, atomGroup: 69, atomRank: 1)
!925 = !DILocation(line: 787, column: 20, scope: !834, inlinedAt: !918)
!926 = !DILocation(line: 787, column: 13, scope: !834, inlinedAt: !918, atomGroup: 6, atomRank: 2)
!927 = !DILocation(line: 0, scope: !834, inlinedAt: !918)
!928 = !DILocation(line: 792, column: 14, scope: !835, inlinedAt: !918, atomGroup: 9, atomRank: 2)
!929 = !DILocation(line: 793, column: 14, scope: !835, inlinedAt: !918, atomGroup: 10, atomRank: 2)
!930 = !DILocation(line: 786, column: 41, scope: !836, inlinedAt: !918, atomGroup: 11, atomRank: 2)
!931 = !DILocation(line: 786, column: 19, scope: !836, inlinedAt: !918, atomGroup: 4, atomRank: 1)
!932 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !918, atomGroup: 5, atomRank: 1)
!933 = distinct !{!933, !934, !935}
!934 = !DILocation(line: 786, column: 5, scope: !819, inlinedAt: !918)
!935 = !DILocation(line: 794, column: 5, scope: !819, inlinedAt: !918)
!936 = !DILocation(line: 804, column: 19, scope: !849, atomGroup: 70, atomRank: 1)
!937 = !DILocation(line: 804, column: 5, scope: !789, atomGroup: 71, atomRank: 1)
!938 = !DILocation(line: 804, column: 19, scope: !849, atomGroup: 3, atomRank: 1)
!939 = !DILocation(line: 804, column: 5, scope: !789)
!940 = !DILocation(line: 805, column: 13, scope: !854)
!941 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 5, atomRank: 2)
!942 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 5, atomRank: 1)
!943 = !DILocation(line: 806, column: 36, scope: !859)
!944 = !DILocation(line: 806, column: 30, scope: !859)
!945 = !DILocation(line: 806, column: 20, scope: !859)
!946 = !DILocation(line: 806, column: 13, scope: !859)
!947 = !DILocation(line: 806, column: 25, scope: !859)
!948 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 6, atomRank: 2)
!949 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 6, atomRank: 1)
!950 = !DILocation(line: 807, column: 9, scope: !859)
!951 = !DILocation(line: 804, column: 29, scope: !849, atomGroup: 7, atomRank: 2)
!952 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 315, atomRank: 2)
!953 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 315, atomRank: 1)
!954 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 316, atomRank: 2)
!955 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 316, atomRank: 1)
!956 = !DILocation(line: 804, column: 29, scope: !849, atomGroup: 317, atomRank: 2)
!957 = !DILocation(line: 804, column: 5, scope: !789, atomGroup: 319, atomRank: 1)
!958 = distinct !{!958, !939, !959}
!959 = !DILocation(line: 808, column: 5, scope: !789)
!960 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 310, atomRank: 2)
!961 = !DILocation(line: 805, column: 13, scope: !854, atomGroup: 310, atomRank: 1)
!962 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 311, atomRank: 2)
!963 = !DILocation(line: 806, column: 25, scope: !859, atomGroup: 311, atomRank: 1)
!964 = !DILocation(line: 809, column: 1, scope: !789)
!965 = !DILocation(line: 809, column: 1, scope: !789, atomGroup: 9, atomRank: 1)
!966 = distinct !DISubprogram(name: "Snd_SendBank", scope: !64, file: !64, line: 413, type: !967, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !969, keyInstructions: true)
!967 = !DISubroutineType(types: !968)
!968 = !{null, !641, !31}
!969 = !{!970, !971}
!970 = !DILocalVariable(name: "bank", arg: 1, scope: !966, file: !64, line: 413, type: !641)
!971 = !DILocalVariable(name: "sync", arg: 2, scope: !966, file: !64, line: 413, type: !31)
!972 = !DILocation(line: 0, scope: !966)
!973 = !DILocation(line: 414, column: 25, scope: !966)
!974 = !DILocation(line: 414, column: 19, scope: !966)
!975 = !DILocation(line: 414, column: 38, scope: !966)
!976 = !DILocation(line: 414, column: 32, scope: !966)
!977 = !DILocation(line: 414, column: 48, scope: !966)
!978 = !DILocation(line: 414, column: 5, scope: !966)
!979 = !DILocation(line: 415, column: 25, scope: !966)
!980 = !DILocation(line: 415, column: 19, scope: !966)
!981 = !DILocation(line: 415, column: 39, scope: !966)
!982 = !DILocation(line: 415, column: 33, scope: !966)
!983 = !DILocation(line: 415, column: 50, scope: !966)
!984 = !DILocation(line: 415, column: 5, scope: !966)
!985 = !DILocation(line: 416, column: 9, scope: !986, atomGroup: 1, atomRank: 2)
!986 = distinct !DILexicalBlock(scope: !966, file: !64, line: 416, column: 9)
!987 = !DILocation(line: 416, column: 9, scope: !986, atomGroup: 1, atomRank: 1)
!988 = !DILocation(line: 420, column: 31, scope: !989)
!989 = distinct !DILexicalBlock(scope: !986, file: !64, line: 416, column: 15)
!990 = !DILocation(line: 420, column: 25, scope: !989)
!991 = !DILocation(line: 420, column: 43, scope: !989)
!992 = !DILocation(line: 420, column: 58, scope: !989)
!993 = !DILocation(line: 0, scope: !492, inlinedAt: !994)
!994 = distinct !DILocation(line: 420, column: 9, scope: !989)
!995 = !DILocation(line: 275, column: 5, scope: !492, inlinedAt: !994)
!996 = !DILocation(line: 280, column: 12, scope: !505, inlinedAt: !997, atomGroup: 1, atomRank: 2)
!997 = distinct !DILocation(line: 425, column: 9, scope: !989)
!998 = !DILocation(line: 426, column: 5, scope: !989)
!999 = !DILocation(line: 427, column: 15, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !986, file: !64, line: 426, column: 12)
!1001 = !DILocation(line: 427, column: 25, scope: !1000, atomGroup: 2, atomRank: 1)
!1002 = !DILocation(line: 428, column: 15, scope: !1000)
!1003 = !DILocation(line: 428, column: 23, scope: !1000, atomGroup: 3, atomRank: 1)
!1004 = !DILocation(line: 430, column: 1, scope: !966, atomGroup: 4, atomRank: 1)
!1005 = !DISubprogram(name: "Dma_SendToIop", scope: !1006, file: !1006, line: 145, type: !1007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1006 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3")
!1007 = !DISubroutineType(types: !1008)
!1008 = !{null, !34, !34, !31}
!1009 = distinct !DISubprogram(name: "Snd_Init", scope: !64, file: !64, line: 433, type: !123, scopeLine: 433, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1010 = !DILocation(line: 434, column: 15, scope: !1009, atomGroup: 1, atomRank: 3)
!1011 = !DILocation(line: 434, column: 15, scope: !1009, atomGroup: 1, atomRank: 2)
!1012 = !DILocation(line: 434, column: 13, scope: !1009, atomGroup: 1, atomRank: 1)
!1013 = !DILocation(line: 435, column: 5, scope: !1009)
!1014 = !DILocation(line: 436, column: 23, scope: !1009, atomGroup: 2, atomRank: 3)
!1015 = !DILocation(line: 436, column: 23, scope: !1009, atomGroup: 2, atomRank: 2)
!1016 = !DILocation(line: 436, column: 5, scope: !1009)
!1017 = !DILocation(line: 436, column: 14, scope: !1009)
!1018 = !DILocation(line: 436, column: 21, scope: !1009, atomGroup: 2, atomRank: 1)
!1019 = !DILocation(line: 437, column: 5, scope: !1009)
!1020 = !DILocation(line: 438, column: 5, scope: !1009)
!1021 = !DILocation(line: 439, column: 5, scope: !1009)
!1022 = !DILocation(line: 440, column: 5, scope: !1009)
!1023 = !DILocalVariable(name: "volume", arg: 1, scope: !1024, file: !64, line: 625, type: !31)
!1024 = distinct !DISubprogram(name: "Snd_SetMasterVolume", scope: !64, file: !64, line: 625, type: !91, scopeLine: 625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1025, keyInstructions: true)
!1025 = !{!1023}
!1026 = !DILocation(line: 0, scope: !1024, inlinedAt: !1027)
!1027 = distinct !DILocation(line: 441, column: 5, scope: !1009)
!1028 = !DILocation(line: 0, scope: !462, inlinedAt: !1029)
!1029 = distinct !DILocation(line: 626, column: 5, scope: !1024, inlinedAt: !1027)
!1030 = !DILocation(line: 262, column: 21, scope: !462, inlinedAt: !1029, atomGroup: 1, atomRank: 1)
!1031 = !DILocation(line: 263, column: 21, scope: !462, inlinedAt: !1029, atomGroup: 2, atomRank: 1)
!1032 = !DILocation(line: 0, scope: !73, inlinedAt: !1033)
!1033 = distinct !DILocation(line: 264, column: 5, scope: !462, inlinedAt: !1029)
!1034 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1033)
!1035 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1033)
!1036 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1033)
!1037 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1033)
!1038 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1033)
!1039 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1033)
!1040 = !DILocation(line: 442, column: 1, scope: !1009, atomGroup: 3, atomRank: 1)
!1041 = !DISubprogram(name: "SpuHeap_Init", scope: !64, file: !64, line: 89, type: !123, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1042 = !DISubprogram(name: "sceSdRemoteInit", scope: !64, file: !64, line: 83, type: !112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = !DISubprogram(name: "func_00296B48", scope: !64, file: !64, line: 84, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DILocation(line: 0, scope: !1024)
!1045 = !DILocation(line: 0, scope: !462, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 626, column: 5, scope: !1024)
!1047 = !DILocation(line: 262, column: 21, scope: !462, inlinedAt: !1046, atomGroup: 1, atomRank: 1)
!1048 = !DILocation(line: 263, column: 21, scope: !462, inlinedAt: !1046, atomGroup: 2, atomRank: 1)
!1049 = !DILocation(line: 0, scope: !73, inlinedAt: !1050)
!1050 = distinct !DILocation(line: 264, column: 5, scope: !462, inlinedAt: !1046)
!1051 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1050)
!1052 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1050)
!1053 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1050)
!1054 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1050)
!1055 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1050)
!1056 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1050)
!1057 = !DILocation(line: 627, column: 1, scope: !1024, atomGroup: 1, atomRank: 1)
!1058 = distinct !DISubprogram(name: "Snd_Term", scope: !64, file: !64, line: 445, type: !123, scopeLine: 445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1059, keyInstructions: true)
!1059 = !{!1060, !1062}
!1060 = !DILocalVariable(name: "bank", scope: !1058, file: !64, line: 446, type: !1061)
!1061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !642, size: 32)
!1062 = !DILocalVariable(name: "i", scope: !1058, file: !64, line: 447, type: !31)
!1063 = !DILocation(line: 0, scope: !73, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 131, column: 5, scope: !165, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 449, column: 5, scope: !1058)
!1066 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1064)
!1067 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1064)
!1068 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1064)
!1069 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1064)
!1070 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1064)
!1071 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1064)
!1072 = !DILocation(line: 0, scope: !1058)
!1073 = !DILocation(line: 450, column: 24, scope: !1058)
!1074 = !DILocation(line: 451, column: 19, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !64, line: 451, column: 13)
!1076 = distinct !DILexicalBlock(scope: !1077, file: !64, line: 450, column: 59)
!1077 = distinct !DILexicalBlock(scope: !1058, file: !64, line: 450, column: 5)
!1078 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 5, atomRank: 2)
!1079 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 5, atomRank: 1)
!1080 = !DILocation(line: 452, column: 13, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1075, file: !64, line: 451, column: 33)
!1082 = !DILocation(line: 453, column: 9, scope: !1081)
!1083 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 7, atomRank: 2)
!1084 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 80, atomRank: 2)
!1085 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 80, atomRank: 1)
!1086 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 82, atomRank: 2)
!1087 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 85, atomRank: 2)
!1088 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 85, atomRank: 1)
!1089 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 87, atomRank: 2)
!1090 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 90, atomRank: 2)
!1091 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 90, atomRank: 1)
!1092 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 92, atomRank: 2)
!1093 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 95, atomRank: 2)
!1094 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 95, atomRank: 1)
!1095 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 97, atomRank: 2)
!1096 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 100, atomRank: 2)
!1097 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 100, atomRank: 1)
!1098 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 102, atomRank: 2)
!1099 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 105, atomRank: 2)
!1100 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 105, atomRank: 1)
!1101 = !DILocation(line: 450, column: 55, scope: !1077, atomGroup: 107, atomRank: 2)
!1102 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 110, atomRank: 2)
!1103 = !DILocation(line: 451, column: 27, scope: !1075, atomGroup: 110, atomRank: 1)
!1104 = !DILocation(line: 455, column: 18, scope: !1058)
!1105 = !DILocation(line: 455, column: 27, scope: !1058)
!1106 = !DILocation(line: 455, column: 5, scope: !1058)
!1107 = !DILocation(line: 456, column: 5, scope: !1058)
!1108 = !DILocation(line: 456, column: 14, scope: !1058)
!1109 = !DILocation(line: 456, column: 21, scope: !1058, atomGroup: 9, atomRank: 1)
!1110 = !DILocation(line: 457, column: 15, scope: !1058)
!1111 = !DILocation(line: 457, column: 5, scope: !1058)
!1112 = !DILocation(line: 458, column: 13, scope: !1058, atomGroup: 10, atomRank: 1)
!1113 = !DILocation(line: 459, column: 1, scope: !1058, atomGroup: 11, atomRank: 1)
!1114 = distinct !DISubprogram(name: "Snd_UnloadBank", scope: !64, file: !64, line: 569, type: !1115, scopeLine: 569, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1117, keyInstructions: true)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{null, !38}
!1117 = !{!1118, !1119, !1120}
!1118 = !DILocalVariable(name: "mask", arg: 1, scope: !1114, file: !64, line: 569, type: !38)
!1119 = !DILocalVariable(name: "idx", scope: !1114, file: !64, line: 570, type: !31)
!1120 = !DILocalVariable(name: "bank", scope: !1114, file: !64, line: 571, type: !1061)
!1121 = !DILocation(line: 0, scope: !1114)
!1122 = !DILocation(line: 0, scope: !572, inlinedAt: !1123)
!1123 = distinct !DILocation(line: 570, column: 15, scope: !1114)
!1124 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123)
!1125 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 5, atomRank: 2)
!1126 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 5, atomRank: 1)
!1127 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 40, atomRank: 2)
!1128 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 40, atomRank: 1)
!1129 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 44, atomRank: 2)
!1130 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 44, atomRank: 1)
!1131 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 48, atomRank: 2)
!1132 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 48, atomRank: 1)
!1133 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 52, atomRank: 2)
!1134 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 52, atomRank: 1)
!1135 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 56, atomRank: 2)
!1136 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 56, atomRank: 1)
!1137 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 60, atomRank: 2)
!1138 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 60, atomRank: 1)
!1139 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 64, atomRank: 2)
!1140 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1123, atomGroup: 64, atomRank: 1)
!1141 = !DILocalVariable(name: "mask", arg: 1, scope: !1142, file: !64, line: 744, type: !38)
!1142 = distinct !DISubprogram(name: "Snd_IsBankLoaded", scope: !64, file: !64, line: 744, type: !573, scopeLine: 744, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1143, keyInstructions: true)
!1143 = !{!1141}
!1144 = !DILocation(line: 0, scope: !1142, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 573, column: 9, scope: !1146)
!1146 = distinct !DILexicalBlock(scope: !1114, file: !64, line: 573, column: 9)
!1147 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1145)
!1148 = !DILocation(line: 0, scope: !572, inlinedAt: !1149)
!1149 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1145)
!1150 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 5, atomRank: 1)
!1151 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 40, atomRank: 1)
!1152 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149)
!1153 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 44, atomRank: 2)
!1154 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 44, atomRank: 1)
!1155 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 48, atomRank: 2)
!1156 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 48, atomRank: 1)
!1157 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 52, atomRank: 2)
!1158 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 52, atomRank: 1)
!1159 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 56, atomRank: 2)
!1160 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 56, atomRank: 1)
!1161 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 60, atomRank: 2)
!1162 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 60, atomRank: 1)
!1163 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 64, atomRank: 2)
!1164 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1149, atomGroup: 64, atomRank: 1)
!1165 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1145)
!1166 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1145, atomGroup: 1, atomRank: 3)
!1167 = !DILocation(line: 573, column: 9, scope: !1146, atomGroup: 2, atomRank: 1)
!1168 = !DILocation(line: 574, column: 17, scope: !1169, atomGroup: 3, atomRank: 2)
!1169 = distinct !DILexicalBlock(scope: !1146, file: !64, line: 573, column: 33)
!1170 = !DILocation(line: 575, column: 28, scope: !1169)
!1171 = !DILocation(line: 575, column: 9, scope: !1169)
!1172 = !DILocation(line: 576, column: 23, scope: !1169, atomGroup: 4, atomRank: 1)
!1173 = !DILocation(line: 577, column: 28, scope: !1169)
!1174 = !DILocation(line: 577, column: 22, scope: !1169)
!1175 = !DILocation(line: 577, column: 9, scope: !1169)
!1176 = !DILocation(line: 578, column: 21, scope: !1169, atomGroup: 5, atomRank: 1)
!1177 = !DILocation(line: 579, column: 28, scope: !1169)
!1178 = !DILocation(line: 579, column: 22, scope: !1169)
!1179 = !DILocation(line: 579, column: 9, scope: !1169)
!1180 = !DILocation(line: 580, column: 22, scope: !1169, atomGroup: 6, atomRank: 1)
!1181 = !DILocation(line: 0, scope: !213, inlinedAt: !1182)
!1182 = distinct !DILocation(line: 581, column: 9, scope: !1169)
!1183 = !DILocation(line: 151, column: 21, scope: !213, inlinedAt: !1182, atomGroup: 1, atomRank: 1)
!1184 = !DILocation(line: 0, scope: !73, inlinedAt: !1185)
!1185 = distinct !DILocation(line: 152, column: 5, scope: !213, inlinedAt: !1182)
!1186 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1185)
!1187 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1185)
!1188 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1185)
!1189 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1185)
!1190 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1185)
!1191 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1185)
!1192 = !DILocation(line: 582, column: 5, scope: !1169)
!1193 = !DILocation(line: 583, column: 1, scope: !1114, atomGroup: 7, atomRank: 1)
!1194 = !DISubprogram(name: "IopHeap_Free", scope: !64, file: !64, line: 88, type: !1195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{null, !34}
!1197 = !DISubprogram(name: "Heap_Free", scope: !155, file: !155, line: 24, type: !1195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1198 = distinct !DISubprogram(name: "Snd_Reset", scope: !64, file: !64, line: 462, type: !123, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1199, keyInstructions: true)
!1199 = !{!1200, !1201}
!1200 = !DILocalVariable(name: "bank", scope: !1198, file: !64, line: 463, type: !1061)
!1201 = !DILocalVariable(name: "i", scope: !1198, file: !64, line: 464, type: !31)
!1202 = !DILocation(line: 136, column: 13, scope: !175, inlinedAt: !1203)
!1203 = distinct !DILocation(line: 466, column: 5, scope: !1198)
!1204 = !DILocation(line: 136, column: 22, scope: !175, inlinedAt: !1203)
!1205 = !DILocation(line: 136, column: 12, scope: !175, inlinedAt: !1203)
!1206 = !DILocation(line: 136, column: 5, scope: !175, inlinedAt: !1203)
!1207 = !DILocation(line: 0, scope: !73, inlinedAt: !1208)
!1208 = distinct !DILocation(line: 137, column: 5, scope: !175, inlinedAt: !1203)
!1209 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1208)
!1210 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1208)
!1211 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1208)
!1212 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1208)
!1213 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1208)
!1214 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1208)
!1215 = !DILocation(line: 280, column: 12, scope: !505, inlinedAt: !1216, atomGroup: 1, atomRank: 2)
!1216 = distinct !DILocation(line: 467, column: 5, scope: !1198)
!1217 = !DILocation(line: 0, scope: !1198)
!1218 = !DILocation(line: 468, column: 24, scope: !1198)
!1219 = !DILocation(line: 469, column: 15, scope: !1220)
!1220 = distinct !DILexicalBlock(scope: !1221, file: !64, line: 468, column: 59)
!1221 = distinct !DILexicalBlock(scope: !1198, file: !64, line: 468, column: 5)
!1222 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 5, atomRank: 1)
!1223 = !DILocation(line: 470, column: 15, scope: !1220)
!1224 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 6, atomRank: 1)
!1225 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 117, atomRank: 1)
!1226 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 118, atomRank: 1)
!1227 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 123, atomRank: 1)
!1228 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 124, atomRank: 1)
!1229 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 129, atomRank: 1)
!1230 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 130, atomRank: 1)
!1231 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 135, atomRank: 1)
!1232 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 136, atomRank: 1)
!1233 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 141, atomRank: 1)
!1234 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 142, atomRank: 1)
!1235 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 147, atomRank: 1)
!1236 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 148, atomRank: 1)
!1237 = !DILocation(line: 469, column: 23, scope: !1220, atomGroup: 153, atomRank: 1)
!1238 = !DILocation(line: 470, column: 25, scope: !1220, atomGroup: 154, atomRank: 1)
!1239 = !DILocation(line: 472, column: 1, scope: !1198, atomGroup: 10, atomRank: 1)
!1240 = distinct !DISubprogram(name: "Snd_Update", scope: !64, file: !64, line: 475, type: !123, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1241, keyInstructions: true)
!1241 = !{!1242, !1243, !1244, !1245}
!1242 = !DILocalVariable(name: "bank", scope: !1240, file: !64, line: 476, type: !1061)
!1243 = !DILocalVariable(name: "busy", scope: !1240, file: !64, line: 477, type: !31)
!1244 = !DILocalVariable(name: "i", scope: !1240, file: !64, line: 478, type: !31)
!1245 = !DILocalVariable(name: "buf", scope: !1246, file: !64, line: 495, type: !101)
!1246 = distinct !DILexicalBlock(scope: !1247, file: !64, line: 494, column: 32)
!1247 = distinct !DILexicalBlock(scope: !1248, file: !64, line: 494, column: 17)
!1248 = distinct !DILexicalBlock(scope: !1249, file: !64, line: 493, column: 63)
!1249 = distinct !DILexicalBlock(scope: !1250, file: !64, line: 493, column: 9)
!1250 = distinct !DILexicalBlock(scope: !1251, file: !64, line: 492, column: 16)
!1251 = distinct !DILexicalBlock(scope: !1240, file: !64, line: 492, column: 9)
!1252 = !DILocation(line: 0, scope: !1240)
!1253 = !DILocation(line: 480, column: 5, scope: !1240)
!1254 = !DILocation(line: 481, column: 24, scope: !1240)
!1255 = !DILocation(line: 482, column: 19, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !64, line: 482, column: 13)
!1257 = distinct !DILexicalBlock(scope: !1258, file: !64, line: 481, column: 59)
!1258 = distinct !DILexicalBlock(scope: !1240, file: !64, line: 481, column: 5)
!1259 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 6, atomRank: 2)
!1260 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 6, atomRank: 1)
!1261 = !DILocation(line: 285, column: 12, scope: !508, inlinedAt: !1262, atomGroup: 1, atomRank: 2)
!1262 = distinct !DILocation(line: 483, column: 17, scope: !1263)
!1263 = distinct !DILexicalBlock(scope: !1264, file: !64, line: 483, column: 17)
!1264 = distinct !DILexicalBlock(scope: !1256, file: !64, line: 482, column: 30)
!1265 = !DILocation(line: 483, column: 40, scope: !1263, atomGroup: 7, atomRank: 2)
!1266 = !DILocation(line: 483, column: 40, scope: !1263, atomGroup: 7, atomRank: 1)
!1267 = !DILocation(line: 484, column: 23, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1263, file: !64, line: 483, column: 46)
!1269 = !DILocation(line: 484, column: 31, scope: !1268, atomGroup: 8, atomRank: 1)
!1270 = !DILocation(line: 485, column: 33, scope: !1268, atomGroup: 9, atomRank: 1)
!1271 = !DILocation(line: 493, column: 28, scope: !1250)
!1272 = !DILocation(line: 486, column: 13, scope: !1268)
!1273 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 13, atomRank: 2)
!1274 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 163, atomRank: 2)
!1275 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 163, atomRank: 1)
!1276 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 165, atomRank: 2)
!1277 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 168, atomRank: 2)
!1278 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 168, atomRank: 1)
!1279 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 170, atomRank: 2)
!1280 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 173, atomRank: 2)
!1281 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 173, atomRank: 1)
!1282 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 175, atomRank: 2)
!1283 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 178, atomRank: 2)
!1284 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 178, atomRank: 1)
!1285 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 180, atomRank: 2)
!1286 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 183, atomRank: 2)
!1287 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 183, atomRank: 1)
!1288 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 185, atomRank: 2)
!1289 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 188, atomRank: 2)
!1290 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 188, atomRank: 1)
!1291 = !DILocation(line: 481, column: 55, scope: !1258, atomGroup: 190, atomRank: 2)
!1292 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 193, atomRank: 2)
!1293 = !DILocation(line: 482, column: 13, scope: !1256, atomGroup: 193, atomRank: 1)
!1294 = !DILocation(line: 494, column: 23, scope: !1247)
!1295 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 20, atomRank: 2)
!1296 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 20, atomRank: 1)
!1297 = !DILocation(line: 497, column: 23, scope: !1246)
!1298 = !DILocation(line: 497, column: 33, scope: !1246, atomGroup: 21, atomRank: 1)
!1299 = !DILocation(line: 498, column: 23, scope: !1246)
!1300 = !DILocation(line: 498, column: 32, scope: !1246)
!1301 = !DILocation(line: 498, column: 32, scope: !1246, atomGroup: 22, atomRank: 2)
!1302 = !DILocation(line: 0, scope: !1246)
!1303 = !DILocation(line: 499, column: 31, scope: !1246)
!1304 = !DILocation(line: 499, column: 42, scope: !1246)
!1305 = !DILocation(line: 499, column: 36, scope: !1246)
!1306 = !DILocation(line: 499, column: 54, scope: !1246)
!1307 = !DILocation(line: 499, column: 17, scope: !1246)
!1308 = !DILocation(line: 500, column: 44, scope: !1246)
!1309 = !DILocation(line: 500, column: 59, scope: !1246)
!1310 = !DILocation(line: 0, scope: !492, inlinedAt: !1311)
!1311 = distinct !DILocation(line: 500, column: 17, scope: !1246)
!1312 = !DILocation(line: 275, column: 5, scope: !492, inlinedAt: !1311)
!1313 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 25, atomRank: 2)
!1314 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 198, atomRank: 2)
!1315 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 198, atomRank: 1)
!1316 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 200, atomRank: 2)
!1317 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 203, atomRank: 2)
!1318 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 203, atomRank: 1)
!1319 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 205, atomRank: 2)
!1320 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 208, atomRank: 2)
!1321 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 208, atomRank: 1)
!1322 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 210, atomRank: 2)
!1323 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 213, atomRank: 2)
!1324 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 213, atomRank: 1)
!1325 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 215, atomRank: 2)
!1326 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 218, atomRank: 2)
!1327 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 218, atomRank: 1)
!1328 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 220, atomRank: 2)
!1329 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 223, atomRank: 2)
!1330 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 223, atomRank: 1)
!1331 = !DILocation(line: 493, column: 59, scope: !1249, atomGroup: 225, atomRank: 2)
!1332 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 228, atomRank: 2)
!1333 = !DILocation(line: 494, column: 17, scope: !1247, atomGroup: 228, atomRank: 1)
!1334 = !DILocation(line: 505, column: 1, scope: !1240, atomGroup: 27, atomRank: 1)
!1335 = distinct !DISubprogram(name: "Snd_LoadBank", scope: !64, file: !64, line: 508, type: !1336, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1338, keyInstructions: true)
!1336 = !DISubroutineType(types: !1337)
!1337 = !{null, !38, !664, !31}
!1338 = !{!1339, !1340, !1341, !1342, !1343}
!1339 = !DILocalVariable(name: "mask", arg: 1, scope: !1335, file: !64, line: 508, type: !38)
!1340 = !DILocalVariable(name: "file", arg: 2, scope: !1335, file: !64, line: 508, type: !664)
!1341 = !DILocalVariable(name: "sync", arg: 3, scope: !1335, file: !64, line: 508, type: !31)
!1342 = !DILocalVariable(name: "idx", scope: !1335, file: !64, line: 509, type: !31)
!1343 = !DILocalVariable(name: "bank", scope: !1335, file: !64, line: 510, type: !1061)
!1344 = !DILocation(line: 0, scope: !1335)
!1345 = !DILocation(line: 0, scope: !572, inlinedAt: !1346)
!1346 = distinct !DILocation(line: 509, column: 15, scope: !1335)
!1347 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346)
!1348 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 5, atomRank: 2)
!1349 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 5, atomRank: 1)
!1350 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 40, atomRank: 2)
!1351 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 40, atomRank: 1)
!1352 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 44, atomRank: 2)
!1353 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 44, atomRank: 1)
!1354 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 48, atomRank: 2)
!1355 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 48, atomRank: 1)
!1356 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 52, atomRank: 2)
!1357 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 52, atomRank: 1)
!1358 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 56, atomRank: 2)
!1359 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 56, atomRank: 1)
!1360 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 60, atomRank: 2)
!1361 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 60, atomRank: 1)
!1362 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 64, atomRank: 2)
!1363 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1346, atomGroup: 64, atomRank: 1)
!1364 = !DILocation(line: 0, scope: !1142, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 512, column: 10, scope: !1366)
!1366 = distinct !DILexicalBlock(scope: !1335, file: !64, line: 512, column: 9)
!1367 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1365)
!1368 = !DILocation(line: 0, scope: !572, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1365)
!1370 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 5, atomRank: 1)
!1371 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 40, atomRank: 1)
!1372 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369)
!1373 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 44, atomRank: 2)
!1374 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 44, atomRank: 1)
!1375 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 48, atomRank: 2)
!1376 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 48, atomRank: 1)
!1377 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 52, atomRank: 2)
!1378 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 52, atomRank: 1)
!1379 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 56, atomRank: 2)
!1380 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 56, atomRank: 1)
!1381 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 60, atomRank: 2)
!1382 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 60, atomRank: 1)
!1383 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 64, atomRank: 2)
!1384 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1369, atomGroup: 64, atomRank: 1)
!1385 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1365)
!1386 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1365, atomGroup: 1, atomRank: 3)
!1387 = !DILocation(line: 512, column: 9, scope: !1366, atomGroup: 2, atomRank: 1)
!1388 = !DILocation(line: 513, column: 17, scope: !1389, atomGroup: 3, atomRank: 2)
!1389 = distinct !DILexicalBlock(scope: !1366, file: !64, line: 512, column: 34)
!1390 = !DILocation(line: 514, column: 19, scope: !1391)
!1391 = distinct !DILexicalBlock(scope: !1389, file: !64, line: 514, column: 13)
!1392 = !DILocation(line: 514, column: 13, scope: !1391, atomGroup: 4, atomRank: 2)
!1393 = !DILocation(line: 514, column: 13, scope: !1391, atomGroup: 4, atomRank: 1)
!1394 = !DILocation(line: 515, column: 23, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1396, file: !64, line: 515, column: 17)
!1396 = distinct !DILexicalBlock(scope: !1391, file: !64, line: 514, column: 28)
!1397 = !DILocation(line: 515, column: 17, scope: !1395, atomGroup: 5, atomRank: 2)
!1398 = !DILocation(line: 515, column: 17, scope: !1395, atomGroup: 5, atomRank: 1)
!1399 = !DILocation(line: 280, column: 12, scope: !505, inlinedAt: !1400, atomGroup: 1, atomRank: 2)
!1400 = distinct !DILocation(line: 516, column: 17, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1395, file: !64, line: 515, column: 34)
!1402 = !DILocation(line: 517, column: 13, scope: !1401)
!1403 = !DILocation(line: 518, column: 27, scope: !1396, atomGroup: 6, atomRank: 1)
!1404 = !DILocation(line: 519, column: 29, scope: !1396, atomGroup: 7, atomRank: 1)
!1405 = !DILocation(line: 520, column: 9, scope: !1396)
!1406 = !DILocation(line: 521, column: 23, scope: !1389)
!1407 = !DILocation(line: 521, column: 9, scope: !1389)
!1408 = !DILocation(line: 522, column: 9, scope: !1389)
!1409 = !DILocation(line: 523, column: 36, scope: !1389)
!1410 = !DILocation(line: 523, column: 51, scope: !1389)
!1411 = !DILocation(line: 523, column: 45, scope: !1389)
!1412 = !DILocation(line: 523, column: 64, scope: !1389)
!1413 = !DILocation(line: 523, column: 58, scope: !1389)
!1414 = !DILocation(line: 0, scope: !189, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 523, column: 9, scope: !1389)
!1416 = !DILocation(line: 142, column: 21, scope: !189, inlinedAt: !1415, atomGroup: 1, atomRank: 1)
!1417 = !DILocation(line: 143, column: 21, scope: !189, inlinedAt: !1415, atomGroup: 2, atomRank: 1)
!1418 = !DILocation(line: 144, column: 23, scope: !189, inlinedAt: !1415, atomGroup: 3, atomRank: 2)
!1419 = !DILocation(line: 144, column: 21, scope: !189, inlinedAt: !1415, atomGroup: 3, atomRank: 1)
!1420 = !DILocation(line: 145, column: 23, scope: !189, inlinedAt: !1415, atomGroup: 4, atomRank: 2)
!1421 = !DILocation(line: 145, column: 21, scope: !189, inlinedAt: !1415, atomGroup: 4, atomRank: 1)
!1422 = !DILocation(line: 0, scope: !73, inlinedAt: !1423)
!1423 = distinct !DILocation(line: 146, column: 5, scope: !189, inlinedAt: !1415)
!1424 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1423)
!1425 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1423)
!1426 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1423)
!1427 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1423)
!1428 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1423)
!1429 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1423)
!1430 = !DILocation(line: 524, column: 5, scope: !1389)
!1431 = !DILocation(line: 525, column: 1, scope: !1335, atomGroup: 8, atomRank: 1)
!1432 = !DILocation(line: 0, scope: !1142)
!1433 = !DILocation(line: 745, column: 12, scope: !1142)
!1434 = !DILocation(line: 0, scope: !572, inlinedAt: !1435)
!1435 = distinct !DILocation(line: 745, column: 26, scope: !1142)
!1436 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435)
!1437 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 5, atomRank: 2)
!1438 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 5, atomRank: 1)
!1439 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 40, atomRank: 2)
!1440 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 40, atomRank: 1)
!1441 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 44, atomRank: 2)
!1442 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 44, atomRank: 1)
!1443 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 48, atomRank: 2)
!1444 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 48, atomRank: 1)
!1445 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 52, atomRank: 2)
!1446 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 52, atomRank: 1)
!1447 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 56, atomRank: 2)
!1448 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 56, atomRank: 1)
!1449 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 60, atomRank: 2)
!1450 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 60, atomRank: 1)
!1451 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 64, atomRank: 2)
!1452 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1435, atomGroup: 64, atomRank: 1)
!1453 = !DILocation(line: 745, column: 47, scope: !1142)
!1454 = !DILocation(line: 745, column: 55, scope: !1142, atomGroup: 1, atomRank: 3)
!1455 = !DILocation(line: 745, column: 55, scope: !1142, atomGroup: 1, atomRank: 2)
!1456 = !DILocation(line: 745, column: 5, scope: !1142, atomGroup: 1, atomRank: 1)
!1457 = distinct !DISubprogram(name: "Snd_ReloadBank", scope: !64, file: !64, line: 528, type: !1336, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1458, keyInstructions: true)
!1458 = !{!1459, !1460, !1461, !1462, !1463, !1464}
!1459 = !DILocalVariable(name: "mask", arg: 1, scope: !1457, file: !64, line: 528, type: !38)
!1460 = !DILocalVariable(name: "file", arg: 2, scope: !1457, file: !64, line: 528, type: !664)
!1461 = !DILocalVariable(name: "sync", arg: 3, scope: !1457, file: !64, line: 528, type: !31)
!1462 = !DILocalVariable(name: "fixed", scope: !1457, file: !64, line: 529, type: !31)
!1463 = !DILocalVariable(name: "idx", scope: !1457, file: !64, line: 530, type: !31)
!1464 = !DILocalVariable(name: "bank", scope: !1457, file: !64, line: 531, type: !1061)
!1465 = !DILocation(line: 0, scope: !1457)
!1466 = !DILocation(line: 533, column: 5, scope: !1457, atomGroup: 1, atomRank: 1)
!1467 = !DILocation(line: 0, scope: !572, inlinedAt: !1468)
!1468 = distinct !DILocation(line: 543, column: 11, scope: !1457)
!1469 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468)
!1470 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 5, atomRank: 2)
!1471 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 5, atomRank: 1)
!1472 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 40, atomRank: 2)
!1473 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 40, atomRank: 1)
!1474 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 44, atomRank: 2)
!1475 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 44, atomRank: 1)
!1476 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 48, atomRank: 2)
!1477 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 48, atomRank: 1)
!1478 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 52, atomRank: 2)
!1479 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 52, atomRank: 1)
!1480 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 56, atomRank: 2)
!1481 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1468, atomGroup: 56, atomRank: 1)
!1482 = !DILocation(line: 0, scope: !1142, inlinedAt: !1483)
!1483 = distinct !DILocation(line: 544, column: 18, scope: !1484)
!1484 = distinct !DILexicalBlock(scope: !1457, file: !64, line: 544, column: 9)
!1485 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1483)
!1486 = !DILocation(line: 0, scope: !572, inlinedAt: !1487)
!1487 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1483)
!1488 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 237, atomRank: 1)
!1489 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 5, atomRank: 1)
!1490 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 40, atomRank: 1)
!1491 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487)
!1492 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 44, atomRank: 2)
!1493 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 44, atomRank: 1)
!1494 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 48, atomRank: 2)
!1495 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 48, atomRank: 1)
!1496 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 52, atomRank: 2)
!1497 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 52, atomRank: 1)
!1498 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 56, atomRank: 2)
!1499 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1487, atomGroup: 56, atomRank: 1)
!1500 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1483)
!1501 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1483, atomGroup: 1, atomRank: 3)
!1502 = !DILocation(line: 544, column: 15, scope: !1484, atomGroup: 8, atomRank: 1)
!1503 = !DILocation(line: 545, column: 17, scope: !1504, atomGroup: 9, atomRank: 2)
!1504 = distinct !DILexicalBlock(scope: !1484, file: !64, line: 544, column: 42)
!1505 = !DILocation(line: 546, column: 19, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1504, file: !64, line: 546, column: 13)
!1507 = !DILocation(line: 546, column: 13, scope: !1506, atomGroup: 10, atomRank: 2)
!1508 = !DILocation(line: 546, column: 13, scope: !1506, atomGroup: 10, atomRank: 1)
!1509 = !DILocation(line: 547, column: 23, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1511, file: !64, line: 547, column: 17)
!1511 = distinct !DILexicalBlock(scope: !1506, file: !64, line: 546, column: 28)
!1512 = !DILocation(line: 547, column: 17, scope: !1510, atomGroup: 11, atomRank: 2)
!1513 = !DILocation(line: 547, column: 17, scope: !1510, atomGroup: 11, atomRank: 1)
!1514 = !DILocation(line: 280, column: 12, scope: !505, inlinedAt: !1515, atomGroup: 1, atomRank: 2)
!1515 = distinct !DILocation(line: 548, column: 17, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1510, file: !64, line: 547, column: 34)
!1517 = !DILocation(line: 549, column: 13, scope: !1516)
!1518 = !DILocation(line: 550, column: 27, scope: !1511, atomGroup: 12, atomRank: 1)
!1519 = !DILocation(line: 551, column: 29, scope: !1511, atomGroup: 13, atomRank: 1)
!1520 = !DILocation(line: 552, column: 9, scope: !1511)
!1521 = !DILocalVariable(name: "mask", arg: 1, scope: !1522, file: !64, line: 704, type: !31)
!1522 = distinct !DISubprogram(name: "Snd_StopBank", scope: !64, file: !64, line: 704, type: !91, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1523, keyInstructions: true)
!1523 = !{!1521}
!1524 = !DILocation(line: 0, scope: !1522, inlinedAt: !1525)
!1525 = distinct !DILocation(line: 553, column: 9, scope: !1504)
!1526 = !DILocation(line: 0, scope: !448, inlinedAt: !1527)
!1527 = distinct !DILocation(line: 705, column: 5, scope: !1522, inlinedAt: !1525)
!1528 = !DILocation(line: 256, column: 21, scope: !448, inlinedAt: !1527, atomGroup: 1, atomRank: 1)
!1529 = !DILocation(line: 0, scope: !73, inlinedAt: !1530)
!1530 = distinct !DILocation(line: 257, column: 5, scope: !448, inlinedAt: !1527)
!1531 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1530)
!1532 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1530)
!1533 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1530)
!1534 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1530)
!1535 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1530)
!1536 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1530)
!1537 = !DILocation(line: 554, column: 23, scope: !1504)
!1538 = !DILocation(line: 554, column: 9, scope: !1504)
!1539 = !DILocation(line: 555, column: 9, scope: !1504)
!1540 = !DILocation(line: 556, column: 36, scope: !1504)
!1541 = !DILocation(line: 556, column: 51, scope: !1504)
!1542 = !DILocation(line: 556, column: 45, scope: !1504)
!1543 = !DILocation(line: 556, column: 64, scope: !1504)
!1544 = !DILocation(line: 556, column: 58, scope: !1504)
!1545 = !DILocation(line: 0, scope: !189, inlinedAt: !1546)
!1546 = distinct !DILocation(line: 556, column: 9, scope: !1504)
!1547 = !DILocation(line: 142, column: 21, scope: !189, inlinedAt: !1546, atomGroup: 1, atomRank: 1)
!1548 = !DILocation(line: 143, column: 21, scope: !189, inlinedAt: !1546, atomGroup: 2, atomRank: 1)
!1549 = !DILocation(line: 144, column: 23, scope: !189, inlinedAt: !1546, atomGroup: 3, atomRank: 2)
!1550 = !DILocation(line: 144, column: 21, scope: !189, inlinedAt: !1546, atomGroup: 3, atomRank: 1)
!1551 = !DILocation(line: 145, column: 23, scope: !189, inlinedAt: !1546, atomGroup: 4, atomRank: 2)
!1552 = !DILocation(line: 145, column: 21, scope: !189, inlinedAt: !1546, atomGroup: 4, atomRank: 1)
!1553 = !DILocation(line: 0, scope: !73, inlinedAt: !1554)
!1554 = distinct !DILocation(line: 146, column: 5, scope: !189, inlinedAt: !1546)
!1555 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1554)
!1556 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1554)
!1557 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1554)
!1558 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1554)
!1559 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1554)
!1560 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1554)
!1561 = !DILocation(line: 557, column: 5, scope: !1504)
!1562 = !DILocation(line: 558, column: 1, scope: !1457, atomGroup: 14, atomRank: 1)
!1563 = !DILocation(line: 0, scope: !1522)
!1564 = !DILocation(line: 0, scope: !448, inlinedAt: !1565)
!1565 = distinct !DILocation(line: 705, column: 5, scope: !1522)
!1566 = !DILocation(line: 256, column: 21, scope: !448, inlinedAt: !1565, atomGroup: 1, atomRank: 1)
!1567 = !DILocation(line: 0, scope: !73, inlinedAt: !1568)
!1568 = distinct !DILocation(line: 257, column: 5, scope: !448, inlinedAt: !1565)
!1569 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1568)
!1570 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1568)
!1571 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1568)
!1572 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1568)
!1573 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1568)
!1574 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1568)
!1575 = !DILocation(line: 706, column: 1, scope: !1522, atomGroup: 1, atomRank: 1)
!1576 = distinct !DISubprogram(name: "Snd_LoadBankFile", scope: !64, file: !64, line: 561, type: !1577, scopeLine: 561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1579, keyInstructions: true)
!1577 = !DISubroutineType(types: !1578)
!1578 = !{null, !38, !31}
!1579 = !{!1580, !1581, !1582}
!1580 = !DILocalVariable(name: "mask", arg: 1, scope: !1576, file: !64, line: 561, type: !38)
!1581 = !DILocalVariable(name: "fileId", arg: 2, scope: !1576, file: !64, line: 561, type: !31)
!1582 = !DILocalVariable(name: "data", scope: !1576, file: !64, line: 562, type: !101)
!1583 = !DILocation(line: 0, scope: !1576)
!1584 = !DILocation(line: 562, column: 34, scope: !1576, atomGroup: 1, atomRank: 3)
!1585 = !DILocation(line: 564, column: 5, scope: !1576)
!1586 = !DILocation(line: 565, column: 5, scope: !1576)
!1587 = !DILocation(line: 566, column: 1, scope: !1576, atomGroup: 2, atomRank: 1)
!1588 = !DISubprogram(name: "File_LoadSync", scope: !1589, file: !1589, line: 113, type: !1590, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1589 = !DIFile(filename: "include/sys/file.h", directory: "/tmp/bt3")
!1590 = !DISubroutineType(types: !1591)
!1591 = !{!34, !31, !34, !31}
!1592 = !DISubprogram(name: "SpuHeap_Free", scope: !64, file: !64, line: 91, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1593 = distinct !DISubprogram(name: "Snd_IsUploadDone", scope: !64, file: !64, line: 586, type: !112, scopeLine: 586, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1594, keyInstructions: true)
!1594 = !{!1595, !1596, !1597}
!1595 = !DILocalVariable(name: "bank", scope: !1593, file: !64, line: 587, type: !1061)
!1596 = !DILocalVariable(name: "done", scope: !1593, file: !64, line: 588, type: !31)
!1597 = !DILocalVariable(name: "i", scope: !1593, file: !64, line: 589, type: !31)
!1598 = !DILocation(line: 587, column: 37, scope: !1593)
!1599 = !DILocation(line: 0, scope: !1593)
!1600 = !DILocation(line: 592, column: 19, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1602, file: !64, line: 592, column: 13)
!1602 = distinct !DILexicalBlock(scope: !1603, file: !64, line: 591, column: 37)
!1603 = distinct !DILexicalBlock(scope: !1593, file: !64, line: 591, column: 5)
!1604 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 6, atomRank: 2)
!1605 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 6, atomRank: 1)
!1606 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 246, atomRank: 2)
!1607 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 246, atomRank: 1)
!1608 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 251, atomRank: 2)
!1609 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 251, atomRank: 1)
!1610 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 256, atomRank: 2)
!1611 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 256, atomRank: 1)
!1612 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 261, atomRank: 2)
!1613 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 261, atomRank: 1)
!1614 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 266, atomRank: 2)
!1615 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 266, atomRank: 1)
!1616 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 271, atomRank: 2)
!1617 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 271, atomRank: 1)
!1618 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 276, atomRank: 2)
!1619 = !DILocation(line: 592, column: 27, scope: !1601, atomGroup: 276, atomRank: 1)
!1620 = !DILocation(line: 598, column: 5, scope: !1593, atomGroup: 13, atomRank: 1)
!1621 = distinct !DISubprogram(name: "Snd_PushSpuMark", scope: !64, file: !64, line: 602, type: !123, scopeLine: 602, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1622 = !DILocation(line: 603, column: 47, scope: !1621, atomGroup: 1, atomRank: 2)
!1623 = !DILocation(line: 603, column: 5, scope: !1621)
!1624 = !DILocation(line: 603, column: 14, scope: !1621)
!1625 = !DILocation(line: 603, column: 31, scope: !1621)
!1626 = !DILocation(line: 603, column: 45, scope: !1621, atomGroup: 1, atomRank: 1)
!1627 = !DILocation(line: 604, column: 5, scope: !1621)
!1628 = !DILocation(line: 604, column: 14, scope: !1621)
!1629 = !DILocation(line: 604, column: 26, scope: !1621)
!1630 = !DILocation(line: 604, column: 26, scope: !1621, atomGroup: 2, atomRank: 2)
!1631 = !DILocation(line: 604, column: 26, scope: !1621, atomGroup: 2, atomRank: 1)
!1632 = !DILocation(line: 605, column: 1, scope: !1621, atomGroup: 3, atomRank: 1)
!1633 = !DISubprogram(name: "SpuHeap_GetFreeSize", scope: !64, file: !64, line: 92, type: !112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = distinct !DISubprogram(name: "Snd_PopSpuMark", scope: !64, file: !64, line: 608, type: !112, scopeLine: 608, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1635 = !DILocation(line: 609, column: 5, scope: !1634)
!1636 = !DILocation(line: 609, column: 14, scope: !1634)
!1637 = !DILocation(line: 609, column: 26, scope: !1634)
!1638 = !DILocation(line: 609, column: 26, scope: !1634, atomGroup: 1, atomRank: 2)
!1639 = !DILocation(line: 609, column: 26, scope: !1634, atomGroup: 1, atomRank: 1)
!1640 = !DILocation(line: 610, column: 12, scope: !1634, atomGroup: 2, atomRank: 2)
!1641 = !DILocation(line: 610, column: 5, scope: !1634, atomGroup: 2, atomRank: 1)
!1642 = distinct !DISubprogram(name: "Snd_SetStereo", scope: !64, file: !64, line: 614, type: !91, scopeLine: 614, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1643, keyInstructions: true)
!1643 = !{!1644}
!1644 = !DILocalVariable(name: "stereo", arg: 1, scope: !1642, file: !64, line: 614, type: !31)
!1645 = !DILocation(line: 0, scope: !1642)
!1646 = !DILocation(line: 615, column: 9, scope: !1647, atomGroup: 1, atomRank: 2)
!1647 = distinct !DILexicalBlock(scope: !1642, file: !64, line: 615, column: 9)
!1648 = !DILocation(line: 0, scope: !73, inlinedAt: !1649)
!1649 = distinct !DILocation(line: 244, column: 5, scope: !418, inlinedAt: !1650)
!1650 = distinct !DILocation(line: 619, column: 9, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1647, file: !64, line: 618, column: 12)
!1652 = !DILocation(line: 0, scope: !73, inlinedAt: !1653)
!1653 = distinct !DILocation(line: 244, column: 5, scope: !418, inlinedAt: !1654)
!1654 = distinct !DILocation(line: 616, column: 9, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1647, file: !64, line: 615, column: 17)
!1656 = !DILocation(line: 243, column: 21, scope: !418, inlinedAt: !1657, atomGroup: 281, atomRank: 1)
!1657 = !DILocation(line: 0, scope: !1647)
!1658 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1659)
!1659 = !DILocation(line: 244, column: 5, scope: !418, inlinedAt: !1657)
!1660 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1659)
!1661 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1659)
!1662 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1659)
!1663 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1659)
!1664 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1659)
!1665 = !DILocation(line: 622, column: 1, scope: !1642, atomGroup: 2, atomRank: 1)
!1666 = !DISubprogram(name: "Adx_SetMono", scope: !1667, file: !1667, line: 63, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1667 = !DIFile(filename: "include/sys/adx.h", directory: "/tmp/bt3")
!1668 = distinct !DISubprogram(name: "Snd_PlaySe", scope: !64, file: !64, line: 636, type: !1669, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1671, keyInstructions: true)
!1669 = !DISubroutineType(types: !1670)
!1670 = !{!31, !38, !31}
!1671 = !{!1672, !1673}
!1672 = !DILocalVariable(name: "mask", arg: 1, scope: !1668, file: !64, line: 636, type: !38)
!1673 = !DILocalVariable(name: "id", arg: 2, scope: !1668, file: !64, line: 636, type: !31)
!1674 = !DILocation(line: 0, scope: !1668)
!1675 = !DILocation(line: 637, column: 12, scope: !1668, atomGroup: 1, atomRank: 2)
!1676 = !DILocation(line: 637, column: 5, scope: !1668, atomGroup: 1, atomRank: 1)
!1677 = distinct !DISubprogram(name: "Snd_PlaySeEx", scope: !64, file: !64, line: 642, type: !1678, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1680, keyInstructions: true)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{!31, !38, !31, !31, !31, !31}
!1680 = !{!1681, !1682, !1683, !1684, !1685, !1686, !1687, !1688, !1689, !1691, !1692, !1693, !1694, !1695}
!1681 = !DILocalVariable(name: "mask", arg: 1, scope: !1677, file: !64, line: 642, type: !38)
!1682 = !DILocalVariable(name: "id", arg: 2, scope: !1677, file: !64, line: 642, type: !31)
!1683 = !DILocalVariable(name: "volume", arg: 3, scope: !1677, file: !64, line: 642, type: !31)
!1684 = !DILocalVariable(name: "pan", arg: 4, scope: !1677, file: !64, line: 642, type: !31)
!1685 = !DILocalVariable(name: "pitch", arg: 5, scope: !1677, file: !64, line: 642, type: !31)
!1686 = !DILocalVariable(name: "idx", scope: !1677, file: !64, line: 643, type: !31)
!1687 = !DILocalVariable(name: "side", scope: !1677, file: !64, line: 644, type: !31)
!1688 = !DILabel(scope: !1677, name: "play", file: !64, line: 664, column: 1)
!1689 = !DILocalVariable(name: "__r2l1", scope: !1690, file: !64, line: 673, type: !31)
!1690 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 673, column: 13)
!1691 = !DILocalVariable(name: "__r2l2", scope: !1690, file: !64, line: 673, type: !31)
!1692 = !DILocalVariable(name: "__r2l3", scope: !1690, file: !64, line: 673, type: !31)
!1693 = !DILocalVariable(name: "__r2l4", scope: !1690, file: !64, line: 673, type: !31)
!1694 = !DILocalVariable(name: "__r2l5", scope: !1690, file: !64, line: 673, type: !31)
!1695 = !DILocalVariable(name: "__r2l6", scope: !1690, file: !64, line: 673, type: !38)
!1696 = !DILocation(line: 0, scope: !1677)
!1697 = !DILocation(line: 0, scope: !572, inlinedAt: !1698)
!1698 = distinct !DILocation(line: 643, column: 15, scope: !1677)
!1699 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698)
!1700 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 5, atomRank: 2)
!1701 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 5, atomRank: 1)
!1702 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 40, atomRank: 2)
!1703 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 40, atomRank: 1)
!1704 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 44, atomRank: 2)
!1705 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 44, atomRank: 1)
!1706 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 48, atomRank: 2)
!1707 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 48, atomRank: 1)
!1708 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 52, atomRank: 2)
!1709 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 52, atomRank: 1)
!1710 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 56, atomRank: 2)
!1711 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 56, atomRank: 1)
!1712 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 60, atomRank: 2)
!1713 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 60, atomRank: 1)
!1714 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 64, atomRank: 2)
!1715 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1698, atomGroup: 64, atomRank: 1)
!1716 = !DILocation(line: 0, scope: !1142, inlinedAt: !1717)
!1717 = distinct !DILocation(line: 646, column: 10, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 646, column: 9)
!1719 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1717)
!1720 = !DILocation(line: 0, scope: !572, inlinedAt: !1721)
!1721 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1717)
!1722 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 5, atomRank: 1)
!1723 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 40, atomRank: 1)
!1724 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721)
!1725 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 44, atomRank: 2)
!1726 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 44, atomRank: 1)
!1727 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 48, atomRank: 2)
!1728 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 48, atomRank: 1)
!1729 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 52, atomRank: 2)
!1730 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 52, atomRank: 1)
!1731 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 56, atomRank: 2)
!1732 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 56, atomRank: 1)
!1733 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 60, atomRank: 2)
!1734 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 60, atomRank: 1)
!1735 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 64, atomRank: 2)
!1736 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1721, atomGroup: 64, atomRank: 1)
!1737 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1717)
!1738 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1717, atomGroup: 1, atomRank: 3)
!1739 = !DILocation(line: 646, column: 9, scope: !1718, atomGroup: 2, atomRank: 1)
!1740 = !DILocation(line: 649, column: 9, scope: !1741)
!1741 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 649, column: 9)
!1742 = !DILocation(line: 649, column: 28, scope: !1741)
!1743 = !DILocation(line: 649, column: 9, scope: !1741, atomGroup: 4, atomRank: 2)
!1744 = !DILocation(line: 649, column: 9, scope: !1741, atomGroup: 4, atomRank: 1)
!1745 = !DILocation(line: 653, column: 14, scope: !1746, atomGroup: 6, atomRank: 1)
!1746 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 653, column: 9)
!1747 = !DILocation(line: 0, scope: !1746)
!1748 = !DILocation(line: 661, column: 9, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 661, column: 9)
!1750 = !DILocation(line: 661, column: 9, scope: !1749, atomGroup: 11, atomRank: 2)
!1751 = !DILocation(line: 661, column: 9, scope: !1749, atomGroup: 11, atomRank: 1)
!1752 = !DILocation(line: 664, column: 1, scope: !1677)
!1753 = !DILocation(line: 0, scope: !601, inlinedAt: !1754)
!1754 = distinct !DILocation(line: 665, column: 14, scope: !1677)
!1755 = !DILocation(line: 0, scope: !617, inlinedAt: !1756)
!1756 = distinct !DILocation(line: 666, column: 11, scope: !1677)
!1757 = !DILocation(line: 0, scope: !627, inlinedAt: !1758)
!1758 = distinct !DILocation(line: 667, column: 13, scope: !1677)
!1759 = !DILocation(line: 0, scope: !1690)
!1760 = !DILocation(line: 0, scope: !227, inlinedAt: !1761)
!1761 = distinct !DILocation(line: 673, column: 207, scope: !1690)
!1762 = !DILocation(line: 159, column: 9, scope: !252, inlinedAt: !1761)
!1763 = !DILocation(line: 159, column: 18, scope: !252, inlinedAt: !1761)
!1764 = !DILocation(line: 159, column: 24, scope: !252, inlinedAt: !1761)
!1765 = !DILocation(line: 159, column: 30, scope: !252, inlinedAt: !1761, atomGroup: 1, atomRank: 2)
!1766 = !DILocation(line: 159, column: 30, scope: !252, inlinedAt: !1761, atomGroup: 1, atomRank: 1)
!1767 = !DILocation(line: 673, column: 37, scope: !1690, atomGroup: 19, atomRank: 2)
!1768 = !DILocation(line: 669, column: 9, scope: !1769)
!1769 = distinct !DILexicalBlock(scope: !1677, file: !64, line: 669, column: 9)
!1770 = !DILocation(line: 669, column: 9, scope: !1769, atomGroup: 16, atomRank: 2)
!1771 = !DILocation(line: 320, column: 15, scope: !601, inlinedAt: !1754)
!1772 = !DILocation(line: 320, column: 12, scope: !601, inlinedAt: !1754, atomGroup: 1, atomRank: 2)
!1773 = !DILocation(line: 321, column: 15, scope: !601, inlinedAt: !1754)
!1774 = !DILocation(line: 321, column: 26, scope: !601, inlinedAt: !1754)
!1775 = !DILocation(line: 321, column: 12, scope: !601, inlinedAt: !1754, atomGroup: 2, atomRank: 2)
!1776 = !DILocation(line: 322, column: 12, scope: !601, inlinedAt: !1754, atomGroup: 3, atomRank: 2)
!1777 = !DILocation(line: 326, column: 16, scope: !615, inlinedAt: !1754, atomGroup: 6, atomRank: 1)
!1778 = !DILocation(line: 347, column: 13, scope: !627, inlinedAt: !1758)
!1779 = !DILocation(line: 347, column: 24, scope: !627, inlinedAt: !1758, atomGroup: 1, atomRank: 3)
!1780 = !DILocation(line: 347, column: 13, scope: !627, inlinedAt: !1758, atomGroup: 1, atomRank: 2)
!1781 = !DILocation(line: 352, column: 11, scope: !636, inlinedAt: !1758, atomGroup: 4, atomRank: 1)
!1782 = !DILocation(line: 339, column: 11, scope: !625, inlinedAt: !1756, atomGroup: 4, atomRank: 1)
!1783 = !DILocation(line: 174, column: 27, scope: !227, inlinedAt: !1761)
!1784 = !DILocation(line: 174, column: 12, scope: !227, inlinedAt: !1761, atomGroup: 12, atomRank: 2)
!1785 = !DILocation(line: 175, column: 17, scope: !227, inlinedAt: !1761, atomGroup: 13, atomRank: 2)
!1786 = !DILocation(line: 175, column: 10, scope: !227, inlinedAt: !1761)
!1787 = !DILocation(line: 175, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 13, atomRank: 1)
!1788 = !DILocation(line: 176, column: 17, scope: !227, inlinedAt: !1761, atomGroup: 14, atomRank: 2)
!1789 = !DILocation(line: 176, column: 10, scope: !227, inlinedAt: !1761)
!1790 = !DILocation(line: 176, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 14, atomRank: 1)
!1791 = !DILocation(line: 177, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 15, atomRank: 2)
!1792 = !DILocation(line: 177, column: 10, scope: !227, inlinedAt: !1761)
!1793 = !DILocation(line: 177, column: 13, scope: !227, inlinedAt: !1761, atomGroup: 15, atomRank: 1)
!1794 = !DILocation(line: 178, column: 19, scope: !227, inlinedAt: !1761, atomGroup: 16, atomRank: 2)
!1795 = !DILocation(line: 669, column: 9, scope: !1769, atomGroup: 16, atomRank: 1)
!1796 = !DILocation(line: 178, column: 10, scope: !227, inlinedAt: !1761)
!1797 = !DILocation(line: 178, column: 17, scope: !227, inlinedAt: !1761, atomGroup: 16, atomRank: 1)
!1798 = !DILocation(line: 179, column: 16, scope: !227, inlinedAt: !1761, atomGroup: 17, atomRank: 2)
!1799 = !DILocation(line: 179, column: 10, scope: !227, inlinedAt: !1761)
!1800 = !DILocation(line: 179, column: 14, scope: !227, inlinedAt: !1761, atomGroup: 17, atomRank: 1)
!1801 = !DILocation(line: 180, column: 10, scope: !227, inlinedAt: !1761)
!1802 = !DILocation(line: 180, column: 16, scope: !227, inlinedAt: !1761, atomGroup: 18, atomRank: 1)
!1803 = !DILocation(line: 181, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 19, atomRank: 1)
!1804 = !DILocation(line: 182, column: 19, scope: !227, inlinedAt: !1761, atomGroup: 20, atomRank: 2)
!1805 = !DILocation(line: 182, column: 10, scope: !227, inlinedAt: !1761)
!1806 = !DILocation(line: 182, column: 17, scope: !227, inlinedAt: !1761, atomGroup: 20, atomRank: 1)
!1807 = !DILocation(line: 183, column: 5, scope: !227, inlinedAt: !1761)
!1808 = !DILocation(line: 183, column: 14, scope: !227, inlinedAt: !1761)
!1809 = !DILocation(line: 183, column: 25, scope: !227, inlinedAt: !1761)
!1810 = !DILocation(line: 183, column: 25, scope: !227, inlinedAt: !1761, atomGroup: 21, atomRank: 2)
!1811 = !DILocation(line: 183, column: 25, scope: !227, inlinedAt: !1761, atomGroup: 21, atomRank: 1)
!1812 = !DILocation(line: 184, column: 15, scope: !227, inlinedAt: !1761)
!1813 = !DILocation(line: 184, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 22, atomRank: 2)
!1814 = !DILocation(line: 184, column: 15, scope: !227, inlinedAt: !1761, atomGroup: 22, atomRank: 1)
!1815 = !DILocation(line: 185, column: 17, scope: !227, inlinedAt: !1761, atomGroup: 23, atomRank: 3)
!1816 = !DILocation(line: 185, column: 12, scope: !227, inlinedAt: !1761, atomGroup: 23, atomRank: 2)
!1817 = !DILocation(line: 185, column: 5, scope: !227, inlinedAt: !1761, atomGroup: 23, atomRank: 1)
!1818 = !DILocation(line: 674, column: 1, scope: !1677, atomGroup: 25, atomRank: 1)
!1819 = !DISubprogram(name: "BtlScript_IsSlotBusy", scope: !64, file: !64, line: 94, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1820 = distinct !DISubprogram(name: "Snd_IsLoopSe", scope: !64, file: !64, line: 720, type: !1669, scopeLine: 720, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1821, keyInstructions: true)
!1821 = !{!1822, !1823, !1824, !1825}
!1822 = !DILocalVariable(name: "mask", arg: 1, scope: !1820, file: !64, line: 720, type: !38)
!1823 = !DILocalVariable(name: "id", arg: 2, scope: !1820, file: !64, line: 720, type: !31)
!1824 = !DILocalVariable(name: "idx", scope: !1820, file: !64, line: 721, type: !31)
!1825 = !DILocalVariable(name: "bank", scope: !1820, file: !64, line: 722, type: !1061)
!1826 = !DILocation(line: 0, scope: !1820)
!1827 = !DILocation(line: 0, scope: !572, inlinedAt: !1828)
!1828 = distinct !DILocation(line: 721, column: 15, scope: !1820)
!1829 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828)
!1830 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 5, atomRank: 2)
!1831 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 5, atomRank: 1)
!1832 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 40, atomRank: 2)
!1833 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 40, atomRank: 1)
!1834 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 44, atomRank: 2)
!1835 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 44, atomRank: 1)
!1836 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 48, atomRank: 2)
!1837 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 48, atomRank: 1)
!1838 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 52, atomRank: 2)
!1839 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 52, atomRank: 1)
!1840 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 56, atomRank: 2)
!1841 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 56, atomRank: 1)
!1842 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 60, atomRank: 2)
!1843 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 60, atomRank: 1)
!1844 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 64, atomRank: 2)
!1845 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1828, atomGroup: 64, atomRank: 1)
!1846 = !DILocation(line: 0, scope: !1142, inlinedAt: !1847)
!1847 = distinct !DILocation(line: 724, column: 9, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1820, file: !64, line: 724, column: 9)
!1849 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1847)
!1850 = !DILocation(line: 0, scope: !572, inlinedAt: !1851)
!1851 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1847)
!1852 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 5, atomRank: 1)
!1853 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 40, atomRank: 1)
!1854 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851)
!1855 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 44, atomRank: 2)
!1856 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 44, atomRank: 1)
!1857 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 48, atomRank: 2)
!1858 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 48, atomRank: 1)
!1859 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 52, atomRank: 2)
!1860 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 52, atomRank: 1)
!1861 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 56, atomRank: 2)
!1862 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 56, atomRank: 1)
!1863 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 60, atomRank: 2)
!1864 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 60, atomRank: 1)
!1865 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 64, atomRank: 2)
!1866 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1851, atomGroup: 64, atomRank: 1)
!1867 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1847)
!1868 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1847, atomGroup: 1, atomRank: 3)
!1869 = !DILocation(line: 724, column: 9, scope: !1848, atomGroup: 2, atomRank: 1)
!1870 = !DILocation(line: 725, column: 17, scope: !1871, atomGroup: 3, atomRank: 2)
!1871 = distinct !DILexicalBlock(scope: !1848, file: !64, line: 724, column: 33)
!1872 = !DILocation(line: 726, column: 23, scope: !1871)
!1873 = !DILocation(line: 726, column: 35, scope: !1871)
!1874 = !DILocation(line: 726, column: 17, scope: !1871)
!1875 = !DILocation(line: 726, column: 40, scope: !1871)
!1876 = !DILocation(line: 726, column: 53, scope: !1871, atomGroup: 4, atomRank: 2)
!1877 = !DILocation(line: 726, column: 9, scope: !1871, atomGroup: 4, atomRank: 1)
!1878 = !DILocation(line: 729, column: 1, scope: !1820, atomGroup: 5, atomRank: 1)
!1879 = distinct !DISubprogram(name: "Snd_StopSe", scope: !64, file: !64, line: 677, type: !1577, scopeLine: 677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1880, keyInstructions: true)
!1880 = !{!1881, !1882}
!1881 = !DILocalVariable(name: "mask", arg: 1, scope: !1879, file: !64, line: 677, type: !38)
!1882 = !DILocalVariable(name: "id", arg: 2, scope: !1879, file: !64, line: 677, type: !31)
!1883 = !DILocation(line: 0, scope: !1879)
!1884 = !DILocation(line: 0, scope: !1142, inlinedAt: !1885)
!1885 = distinct !DILocation(line: 678, column: 9, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1879, file: !64, line: 678, column: 9)
!1887 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !1885)
!1888 = !DILocation(line: 0, scope: !572, inlinedAt: !1889)
!1889 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !1885)
!1890 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889)
!1891 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 5, atomRank: 2)
!1892 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 5, atomRank: 1)
!1893 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 40, atomRank: 2)
!1894 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 40, atomRank: 1)
!1895 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 44, atomRank: 2)
!1896 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 44, atomRank: 1)
!1897 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 48, atomRank: 2)
!1898 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 48, atomRank: 1)
!1899 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 52, atomRank: 2)
!1900 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 52, atomRank: 1)
!1901 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 56, atomRank: 2)
!1902 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 56, atomRank: 1)
!1903 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 60, atomRank: 2)
!1904 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 60, atomRank: 1)
!1905 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 64, atomRank: 2)
!1906 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !1889, atomGroup: 64, atomRank: 1)
!1907 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !1885)
!1908 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !1885, atomGroup: 1, atomRank: 3)
!1909 = !DILocation(line: 678, column: 9, scope: !1886, atomGroup: 1, atomRank: 1)
!1910 = !DILocation(line: 0, scope: !292, inlinedAt: !1911)
!1911 = distinct !DILocation(line: 679, column: 9, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1886, file: !64, line: 678, column: 33)
!1913 = !DILocation(line: 192, column: 9, scope: !301, inlinedAt: !1911)
!1914 = !DILocation(line: 192, column: 18, scope: !301, inlinedAt: !1911)
!1915 = !DILocation(line: 192, column: 24, scope: !301, inlinedAt: !1911)
!1916 = !DILocation(line: 192, column: 30, scope: !301, inlinedAt: !1911, atomGroup: 1, atomRank: 2)
!1917 = !DILocation(line: 192, column: 30, scope: !301, inlinedAt: !1911, atomGroup: 1, atomRank: 1)
!1918 = !DILocation(line: 194, column: 35, scope: !307, inlinedAt: !1911)
!1919 = !DILocation(line: 194, column: 20, scope: !307, inlinedAt: !1911, atomGroup: 3, atomRank: 2)
!1920 = !DILocation(line: 195, column: 23, scope: !307, inlinedAt: !1911, atomGroup: 4, atomRank: 1)
!1921 = !DILocation(line: 196, column: 25, scope: !307, inlinedAt: !1911, atomGroup: 5, atomRank: 2)
!1922 = !DILocation(line: 196, column: 18, scope: !307, inlinedAt: !1911)
!1923 = !DILocation(line: 196, column: 23, scope: !307, inlinedAt: !1911, atomGroup: 5, atomRank: 1)
!1924 = !DILocation(line: 197, column: 23, scope: !307, inlinedAt: !1911, atomGroup: 6, atomRank: 2)
!1925 = !DILocation(line: 197, column: 18, scope: !307, inlinedAt: !1911)
!1926 = !DILocation(line: 197, column: 21, scope: !307, inlinedAt: !1911, atomGroup: 6, atomRank: 1)
!1927 = !DILocation(line: 198, column: 13, scope: !307, inlinedAt: !1911)
!1928 = !DILocation(line: 198, column: 22, scope: !307, inlinedAt: !1911)
!1929 = !DILocation(line: 198, column: 33, scope: !307, inlinedAt: !1911)
!1930 = !DILocation(line: 198, column: 33, scope: !307, inlinedAt: !1911, atomGroup: 7, atomRank: 2)
!1931 = !DILocation(line: 198, column: 33, scope: !307, inlinedAt: !1911, atomGroup: 7, atomRank: 1)
!1932 = !DILocation(line: 199, column: 9, scope: !307, inlinedAt: !1911)
!1933 = !DILocation(line: 681, column: 1, scope: !1879, atomGroup: 2, atomRank: 1)
!1934 = distinct !DISubprogram(name: "Snd_StopHandle", scope: !64, file: !64, line: 684, type: !91, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1935, keyInstructions: true)
!1935 = !{!1936}
!1936 = !DILocalVariable(name: "handle", arg: 1, scope: !1934, file: !64, line: 684, type: !31)
!1937 = !DILocation(line: 0, scope: !1934)
!1938 = !DILocation(line: 0, scope: !325, inlinedAt: !1939)
!1939 = distinct !DILocation(line: 685, column: 5, scope: !1934)
!1940 = !DILocation(line: 207, column: 9, scope: !331, inlinedAt: !1939)
!1941 = !DILocation(line: 207, column: 18, scope: !331, inlinedAt: !1939)
!1942 = !DILocation(line: 207, column: 24, scope: !331, inlinedAt: !1939)
!1943 = !DILocation(line: 207, column: 30, scope: !331, inlinedAt: !1939, atomGroup: 1, atomRank: 2)
!1944 = !DILocation(line: 207, column: 30, scope: !331, inlinedAt: !1939, atomGroup: 1, atomRank: 1)
!1945 = !DILocation(line: 209, column: 35, scope: !337, inlinedAt: !1939)
!1946 = !DILocation(line: 209, column: 20, scope: !337, inlinedAt: !1939, atomGroup: 3, atomRank: 2)
!1947 = !DILocation(line: 210, column: 23, scope: !337, inlinedAt: !1939, atomGroup: 4, atomRank: 1)
!1948 = !DILocation(line: 211, column: 27, scope: !337, inlinedAt: !1939, atomGroup: 5, atomRank: 2)
!1949 = !DILocation(line: 211, column: 18, scope: !337, inlinedAt: !1939)
!1950 = !DILocation(line: 211, column: 25, scope: !337, inlinedAt: !1939, atomGroup: 5, atomRank: 1)
!1951 = !DILocation(line: 212, column: 13, scope: !337, inlinedAt: !1939)
!1952 = !DILocation(line: 212, column: 22, scope: !337, inlinedAt: !1939)
!1953 = !DILocation(line: 212, column: 33, scope: !337, inlinedAt: !1939)
!1954 = !DILocation(line: 212, column: 33, scope: !337, inlinedAt: !1939, atomGroup: 6, atomRank: 2)
!1955 = !DILocation(line: 212, column: 33, scope: !337, inlinedAt: !1939, atomGroup: 6, atomRank: 1)
!1956 = !DILocation(line: 213, column: 9, scope: !337, inlinedAt: !1939)
!1957 = !DILocation(line: 686, column: 1, scope: !1934, atomGroup: 1, atomRank: 1)
!1958 = distinct !DISubprogram(name: "Snd_CmdB", scope: !64, file: !64, line: 689, type: !353, scopeLine: 689, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1959, keyInstructions: true)
!1959 = !{!1960, !1961}
!1960 = !DILocalVariable(name: "a", arg: 1, scope: !1958, file: !64, line: 689, type: !31)
!1961 = !DILocalVariable(name: "b", arg: 2, scope: !1958, file: !64, line: 689, type: !31)
!1962 = !DILocation(line: 0, scope: !1958)
!1963 = !DILocation(line: 0, scope: !352, inlinedAt: !1964)
!1964 = distinct !DILocation(line: 690, column: 5, scope: !1958)
!1965 = !DILocation(line: 219, column: 21, scope: !352, inlinedAt: !1964, atomGroup: 1, atomRank: 1)
!1966 = !DILocation(line: 220, column: 21, scope: !352, inlinedAt: !1964, atomGroup: 2, atomRank: 1)
!1967 = !DILocation(line: 0, scope: !73, inlinedAt: !1968)
!1968 = distinct !DILocation(line: 221, column: 5, scope: !352, inlinedAt: !1964)
!1969 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1968)
!1970 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1968)
!1971 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1968)
!1972 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1968)
!1973 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1968)
!1974 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1968)
!1975 = !DILocation(line: 691, column: 1, scope: !1958, atomGroup: 1, atomRank: 1)
!1976 = distinct !DISubprogram(name: "Snd_CmdC", scope: !64, file: !64, line: 694, type: !91, scopeLine: 694, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1977, keyInstructions: true)
!1977 = !{!1978}
!1978 = !DILocalVariable(name: "a", arg: 1, scope: !1976, file: !64, line: 694, type: !31)
!1979 = !DILocation(line: 0, scope: !1976)
!1980 = !DILocation(line: 0, scope: !370, inlinedAt: !1981)
!1981 = distinct !DILocation(line: 695, column: 5, scope: !1976)
!1982 = !DILocation(line: 226, column: 21, scope: !370, inlinedAt: !1981, atomGroup: 1, atomRank: 1)
!1983 = !DILocation(line: 0, scope: !73, inlinedAt: !1984)
!1984 = distinct !DILocation(line: 227, column: 5, scope: !370, inlinedAt: !1981)
!1985 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !1984)
!1986 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !1984)
!1987 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !1984)
!1988 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !1984)
!1989 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !1984)
!1990 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !1984)
!1991 = !DILocation(line: 696, column: 1, scope: !1976, atomGroup: 1, atomRank: 1)
!1992 = distinct !DISubprogram(name: "Snd_SetPause", scope: !64, file: !64, line: 699, type: !353, scopeLine: 699, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1993, keyInstructions: true)
!1993 = !{!1994, !1995}
!1994 = !DILocalVariable(name: "mask", arg: 1, scope: !1992, file: !64, line: 699, type: !31)
!1995 = !DILocalVariable(name: "on", arg: 2, scope: !1992, file: !64, line: 699, type: !31)
!1996 = !DILocation(line: 0, scope: !1992)
!1997 = !DILocation(line: 0, scope: !432, inlinedAt: !1998)
!1998 = distinct !DILocation(line: 700, column: 5, scope: !1992)
!1999 = !DILocation(line: 249, column: 21, scope: !432, inlinedAt: !1998, atomGroup: 1, atomRank: 1)
!2000 = !DILocation(line: 250, column: 21, scope: !432, inlinedAt: !1998, atomGroup: 2, atomRank: 1)
!2001 = !DILocation(line: 0, scope: !73, inlinedAt: !2002)
!2002 = distinct !DILocation(line: 251, column: 5, scope: !432, inlinedAt: !1998)
!2003 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2002)
!2004 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2002)
!2005 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2002)
!2006 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2002)
!2007 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2002)
!2008 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2002)
!2009 = !DILocation(line: 701, column: 1, scope: !1992, atomGroup: 1, atomRank: 1)
!2010 = distinct !DISubprogram(name: "Snd_StopBankAndResume", scope: !64, file: !64, line: 709, type: !91, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2011, keyInstructions: true)
!2011 = !{!2012}
!2012 = !DILocalVariable(name: "mask", arg: 1, scope: !2010, file: !64, line: 709, type: !31)
!2013 = !DILocation(line: 0, scope: !2010)
!2014 = !DILocation(line: 0, scope: !1522, inlinedAt: !2015)
!2015 = distinct !DILocation(line: 710, column: 5, scope: !2010)
!2016 = !DILocation(line: 0, scope: !448, inlinedAt: !2017)
!2017 = distinct !DILocation(line: 705, column: 5, scope: !1522, inlinedAt: !2015)
!2018 = !DILocation(line: 256, column: 21, scope: !448, inlinedAt: !2017, atomGroup: 1, atomRank: 1)
!2019 = !DILocation(line: 0, scope: !73, inlinedAt: !2020)
!2020 = distinct !DILocation(line: 257, column: 5, scope: !448, inlinedAt: !2017)
!2021 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2020)
!2022 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2020)
!2023 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2020)
!2024 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2020)
!2025 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2020)
!2026 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2020)
!2027 = !DILocation(line: 0, scope: !1992, inlinedAt: !2028)
!2028 = distinct !DILocation(line: 711, column: 5, scope: !2010)
!2029 = !DILocation(line: 0, scope: !432, inlinedAt: !2030)
!2030 = distinct !DILocation(line: 700, column: 5, scope: !1992, inlinedAt: !2028)
!2031 = !DILocation(line: 249, column: 21, scope: !432, inlinedAt: !2030, atomGroup: 1, atomRank: 1)
!2032 = !DILocation(line: 250, column: 21, scope: !432, inlinedAt: !2030, atomGroup: 2, atomRank: 1)
!2033 = !DILocation(line: 0, scope: !73, inlinedAt: !2034)
!2034 = distinct !DILocation(line: 251, column: 5, scope: !432, inlinedAt: !2030)
!2035 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2034)
!2036 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2034)
!2037 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2034)
!2038 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2034)
!2039 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2034)
!2040 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2034)
!2041 = !DILocation(line: 712, column: 1, scope: !2010, atomGroup: 1, atomRank: 1)
!2042 = distinct !DISubprogram(name: "Snd_Cmd8", scope: !64, file: !64, line: 715, type: !91, scopeLine: 715, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2043, keyInstructions: true)
!2043 = !{!2044}
!2044 = !DILocalVariable(name: "a", arg: 1, scope: !2042, file: !64, line: 715, type: !31)
!2045 = !DILocation(line: 0, scope: !2042)
!2046 = !DILocation(line: 0, scope: !478, inlinedAt: !2047)
!2047 = distinct !DILocation(line: 716, column: 5, scope: !2042)
!2048 = !DILocation(line: 269, column: 21, scope: !478, inlinedAt: !2047, atomGroup: 1, atomRank: 1)
!2049 = !DILocation(line: 0, scope: !73, inlinedAt: !2050)
!2050 = distinct !DILocation(line: 270, column: 5, scope: !478, inlinedAt: !2047)
!2051 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2050)
!2052 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2050)
!2053 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2050)
!2054 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2050)
!2055 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2050)
!2056 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2050)
!2057 = !DILocation(line: 717, column: 1, scope: !2042, atomGroup: 1, atomRank: 1)
!2058 = distinct !DISubprogram(name: "Snd_GetVagMax", scope: !64, file: !64, line: 732, type: !573, scopeLine: 732, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2059, keyInstructions: true)
!2059 = !{!2060, !2061, !2062}
!2060 = !DILocalVariable(name: "mask", arg: 1, scope: !2058, file: !64, line: 732, type: !38)
!2061 = !DILocalVariable(name: "idx", scope: !2058, file: !64, line: 733, type: !31)
!2062 = !DILocalVariable(name: "bank", scope: !2058, file: !64, line: 734, type: !1061)
!2063 = !DILocation(line: 0, scope: !2058)
!2064 = !DILocation(line: 0, scope: !572, inlinedAt: !2065)
!2065 = distinct !DILocation(line: 733, column: 15, scope: !2058)
!2066 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065)
!2067 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 5, atomRank: 2)
!2068 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 5, atomRank: 1)
!2069 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 40, atomRank: 2)
!2070 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 40, atomRank: 1)
!2071 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 44, atomRank: 2)
!2072 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 44, atomRank: 1)
!2073 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 48, atomRank: 2)
!2074 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 48, atomRank: 1)
!2075 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 52, atomRank: 2)
!2076 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 52, atomRank: 1)
!2077 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 56, atomRank: 2)
!2078 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 56, atomRank: 1)
!2079 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 60, atomRank: 2)
!2080 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 60, atomRank: 1)
!2081 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 64, atomRank: 2)
!2082 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2065, atomGroup: 64, atomRank: 1)
!2083 = !DILocation(line: 0, scope: !1142, inlinedAt: !2084)
!2084 = distinct !DILocation(line: 736, column: 9, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2058, file: !64, line: 736, column: 9)
!2086 = !DILocation(line: 745, column: 12, scope: !1142, inlinedAt: !2084)
!2087 = !DILocation(line: 0, scope: !572, inlinedAt: !2088)
!2088 = distinct !DILocation(line: 745, column: 26, scope: !1142, inlinedAt: !2084)
!2089 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 5, atomRank: 1)
!2090 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 40, atomRank: 1)
!2091 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088)
!2092 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 44, atomRank: 2)
!2093 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 44, atomRank: 1)
!2094 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 48, atomRank: 2)
!2095 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 48, atomRank: 1)
!2096 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 52, atomRank: 2)
!2097 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 52, atomRank: 1)
!2098 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 56, atomRank: 2)
!2099 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 56, atomRank: 1)
!2100 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 60, atomRank: 2)
!2101 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 60, atomRank: 1)
!2102 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 64, atomRank: 2)
!2103 = !DILocation(line: 310, column: 18, scope: !581, inlinedAt: !2088, atomGroup: 64, atomRank: 1)
!2104 = !DILocation(line: 745, column: 47, scope: !1142, inlinedAt: !2084)
!2105 = !DILocation(line: 745, column: 55, scope: !1142, inlinedAt: !2084, atomGroup: 1, atomRank: 3)
!2106 = !DILocation(line: 736, column: 9, scope: !2085, atomGroup: 2, atomRank: 1)
!2107 = !DILocation(line: 737, column: 17, scope: !2108, atomGroup: 3, atomRank: 2)
!2108 = distinct !DILexicalBlock(scope: !2085, file: !64, line: 736, column: 33)
!2109 = !DILocation(line: 738, column: 22, scope: !2108)
!2110 = !DILocation(line: 738, column: 22, scope: !2108, atomGroup: 4, atomRank: 3)
!2111 = !DILocation(line: 738, column: 16, scope: !2108, atomGroup: 4, atomRank: 2)
!2112 = !DILocation(line: 738, column: 9, scope: !2108, atomGroup: 4, atomRank: 1)
!2113 = !DILocation(line: 741, column: 1, scope: !2058, atomGroup: 5, atomRank: 1)
!2114 = distinct !DISubprogram(name: "Snd_CmdE", scope: !64, file: !64, line: 749, type: !123, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2115 = !DILocation(line: 0, scope: !73, inlinedAt: !2116)
!2116 = distinct !DILocation(line: 290, column: 5, scope: !511, inlinedAt: !2117)
!2117 = distinct !DILocation(line: 750, column: 5, scope: !2114)
!2118 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2116)
!2119 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2116)
!2120 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2116)
!2121 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2116)
!2122 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2116)
!2123 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2116)
!2124 = !DILocation(line: 751, column: 1, scope: !2114, atomGroup: 1, atomRank: 1)
!2125 = distinct !DISubprogram(name: "Snd_SendFighters", scope: !64, file: !64, line: 754, type: !123, scopeLine: 754, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2126, keyInstructions: true)
!2126 = !{!2127, !2131, !2132}
!2127 = !DILocalVariable(name: "ids", scope: !2125, file: !64, line: 755, type: !2128)
!2128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 384, elements: !2129)
!2129 = !{!2130}
!2130 = !DISubrange(count: 12)
!2131 = !DILocalVariable(name: "count", scope: !2125, file: !64, line: 756, type: !31)
!2132 = !DILocalVariable(name: "i", scope: !2125, file: !64, line: 757, type: !31)
!2133 = distinct !DIAssignID()
!2134 = !DILocation(line: 0, scope: !2125)
!2135 = !DILocation(line: 755, column: 5, scope: !2125)
!2136 = !DILocation(line: 759, column: 21, scope: !2137)
!2137 = distinct !DILexicalBlock(scope: !2125, file: !64, line: 759, column: 5)
!2138 = !DILocation(line: 759, column: 19, scope: !2137, atomGroup: 282, atomRank: 1)
!2139 = !DILocation(line: 759, column: 5, scope: !2125, atomGroup: 283, atomRank: 1)
!2140 = !DILocation(line: 763, column: 21, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2125, file: !64, line: 763, column: 5)
!2142 = !DILocation(line: 763, column: 19, scope: !2141, atomGroup: 284, atomRank: 1)
!2143 = !DILocation(line: 763, column: 5, scope: !2125, atomGroup: 285, atomRank: 1)
!2144 = !DILocation(line: 763, column: 5, scope: !2125)
!2145 = !DILocation(line: 760, column: 36, scope: !2146)
!2146 = distinct !DILexicalBlock(scope: !2137, file: !64, line: 759, column: 55)
!2147 = !DILocation(line: 760, column: 9, scope: !2146)
!2148 = !DILocation(line: 761, column: 14, scope: !2146, atomGroup: 5, atomRank: 2)
!2149 = !DILocation(line: 759, column: 51, scope: !2137, atomGroup: 6, atomRank: 2)
!2150 = !DILocation(line: 759, column: 19, scope: !2137, atomGroup: 3, atomRank: 1)
!2151 = !DILocation(line: 759, column: 5, scope: !2125, atomGroup: 4, atomRank: 1)
!2152 = distinct !{!2152, !2153, !2154}
!2153 = !DILocation(line: 759, column: 5, scope: !2125)
!2154 = !DILocation(line: 762, column: 5, scope: !2125)
!2155 = !DILocation(line: 764, column: 36, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2141, file: !64, line: 763, column: 55)
!2157 = !DILocation(line: 764, column: 9, scope: !2156)
!2158 = !DILocation(line: 765, column: 14, scope: !2156, atomGroup: 11, atomRank: 2)
!2159 = !DILocation(line: 763, column: 51, scope: !2141, atomGroup: 12, atomRank: 2)
!2160 = !DILocation(line: 763, column: 19, scope: !2141, atomGroup: 9, atomRank: 1)
!2161 = !DILocation(line: 763, column: 5, scope: !2125, atomGroup: 10, atomRank: 1)
!2162 = distinct !{!2162, !2144, !2163}
!2163 = !DILocation(line: 766, column: 5, scope: !2125)
!2164 = !DILocation(line: 297, column: 23, scope: !521, inlinedAt: !2165, atomGroup: 1, atomRank: 2)
!2165 = distinct !DILocation(line: 767, column: 5, scope: !2125)
!2166 = !DILocation(line: 0, scope: !521, inlinedAt: !2165)
!2167 = !DILocation(line: 297, column: 23, scope: !521, inlinedAt: !2165, atomGroup: 286, atomRank: 2)
!2168 = !DILocation(line: 297, column: 21, scope: !521, inlinedAt: !2165, atomGroup: 286, atomRank: 1)
!2169 = !DILocation(line: 298, column: 5, scope: !521, inlinedAt: !2165, atomGroup: 37, atomRank: 1)
!2170 = !DILocation(line: 297, column: 21, scope: !521, inlinedAt: !2165, atomGroup: 1, atomRank: 1)
!2171 = !DILocation(line: 298, column: 19, scope: !533, inlinedAt: !2165, atomGroup: 36, atomRank: 1)
!2172 = !DILocation(line: 298, column: 19, scope: !533, inlinedAt: !2165, atomGroup: 3, atomRank: 1)
!2173 = !DILocation(line: 298, column: 5, scope: !521, inlinedAt: !2165)
!2174 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165)
!2175 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 5, atomRank: 3)
!2176 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 5, atomRank: 2)
!2177 = !DILocation(line: 299, column: 24, scope: !538, inlinedAt: !2165)
!2178 = !DILocation(line: 299, column: 9, scope: !538, inlinedAt: !2165)
!2179 = !DILocation(line: 299, column: 29, scope: !538, inlinedAt: !2165, atomGroup: 5, atomRank: 1)
!2180 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 323, atomRank: 3)
!2181 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 323, atomRank: 2)
!2182 = !DILocation(line: 299, column: 29, scope: !538, inlinedAt: !2165, atomGroup: 323, atomRank: 1)
!2183 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 326, atomRank: 3)
!2184 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 326, atomRank: 2)
!2185 = !DILocation(line: 299, column: 29, scope: !538, inlinedAt: !2165, atomGroup: 326, atomRank: 1)
!2186 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 329, atomRank: 3)
!2187 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 329, atomRank: 2)
!2188 = !DILocation(line: 299, column: 29, scope: !538, inlinedAt: !2165, atomGroup: 329, atomRank: 1)
!2189 = !DILocation(line: 298, column: 5, scope: !521, inlinedAt: !2165, atomGroup: 331, atomRank: 1)
!2190 = distinct !{!2190, !2173, !2191}
!2191 = !DILocation(line: 300, column: 5, scope: !521, inlinedAt: !2165)
!2192 = !DILocation(line: 298, column: 5, scope: !521, inlinedAt: !2165, atomGroup: 4, atomRank: 1)
!2193 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 320, atomRank: 3)
!2194 = !DILocation(line: 299, column: 31, scope: !538, inlinedAt: !2165, atomGroup: 320, atomRank: 2)
!2195 = !DILocation(line: 299, column: 29, scope: !538, inlinedAt: !2165, atomGroup: 320, atomRank: 1)
!2196 = !DILocation(line: 298, column: 5, scope: !521, inlinedAt: !2165, atomGroup: 322, atomRank: 1)
!2197 = distinct !{!2197, !562}
!2198 = !DILocation(line: 0, scope: !73, inlinedAt: !2199)
!2199 = distinct !DILocation(line: 301, column: 5, scope: !521, inlinedAt: !2165)
!2200 = !DILocation(line: 100, column: 5, scope: !73, inlinedAt: !2199)
!2201 = !DILocation(line: 101, column: 20, scope: !73, inlinedAt: !2199)
!2202 = !DILocation(line: 101, column: 29, scope: !73, inlinedAt: !2199)
!2203 = !DILocation(line: 101, column: 19, scope: !73, inlinedAt: !2199)
!2204 = !DILocation(line: 101, column: 57, scope: !73, inlinedAt: !2199)
!2205 = !DILocation(line: 101, column: 5, scope: !73, inlinedAt: !2199)
!2206 = !DILocation(line: 768, column: 1, scope: !2125)
!2207 = !DILocation(line: 768, column: 1, scope: !2125, atomGroup: 14, atomRank: 1)
!2208 = !DISubprogram(name: "BtlCharApi_GetSoundCount", scope: !64, file: !64, line: 95, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2209 = !DISubprogram(name: "BtlCharApi_GetSound", scope: !64, file: !64, line: 96, type: !2210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubroutineType(types: !2211)
!2211 = !{null, !31, !31, !524, !524, !524}
!2212 = !DILocation(line: 0, scope: !771)
!2213 = !DILocation(line: 772, column: 55, scope: !771)
!2214 = !DILocation(line: 772, column: 65, scope: !771)
!2215 = !DILocation(line: 772, column: 53, scope: !771)
!2216 = !DILocation(line: 772, column: 53, scope: !771, atomGroup: 1, atomRank: 4)
!2217 = !DILocation(line: 772, column: 5, scope: !771, atomGroup: 1, atomRank: 1)
!2218 = !DILocation(line: 0, scope: !819)
!2219 = !DILocation(line: 782, column: 63, scope: !819)
!2220 = !DILocation(line: 782, column: 99, scope: !819)
!2221 = !DILocation(line: 782, column: 105, scope: !819)
!2222 = !DILocation(line: 782, column: 91, scope: !819)
!2223 = !DILocation(line: 0, scope: !771, inlinedAt: !2224)
!2224 = distinct !DILocation(line: 782, column: 46, scope: !819)
!2225 = !DILocation(line: 772, column: 55, scope: !771, inlinedAt: !2224)
!2226 = !DILocation(line: 772, column: 65, scope: !771, inlinedAt: !2224)
!2227 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !2224)
!2228 = !DILocation(line: 772, column: 53, scope: !771, inlinedAt: !2224, atomGroup: 1, atomRank: 4)
!2229 = !DILocation(line: 782, column: 46, scope: !819, atomGroup: 1, atomRank: 2)
!2230 = !DILocation(line: 783, column: 95, scope: !819)
!2231 = !DILocation(line: 783, column: 74, scope: !819, atomGroup: 2, atomRank: 2)
!2232 = !DILocation(line: 786, column: 5, scope: !819, atomGroup: 69, atomRank: 1)
!2233 = !DILocation(line: 787, column: 20, scope: !834)
!2234 = !DILocation(line: 787, column: 13, scope: !834, atomGroup: 6, atomRank: 2)
!2235 = !DILocation(line: 0, scope: !834)
!2236 = !DILocation(line: 792, column: 14, scope: !835, atomGroup: 9, atomRank: 2)
!2237 = !DILocation(line: 793, column: 14, scope: !835, atomGroup: 10, atomRank: 2)
!2238 = !DILocation(line: 786, column: 41, scope: !836, atomGroup: 11, atomRank: 2)
!2239 = !DILocation(line: 786, column: 29, scope: !836)
!2240 = !DILocation(line: 786, column: 19, scope: !836, atomGroup: 4, atomRank: 1)
!2241 = !DILocation(line: 786, column: 5, scope: !819, atomGroup: 5, atomRank: 1)
!2242 = distinct !{!2242, !2243, !2244}
!2243 = !DILocation(line: 786, column: 5, scope: !819)
!2244 = !DILocation(line: 794, column: 5, scope: !819)
!2245 = !DILocation(line: 795, column: 1, scope: !819, atomGroup: 13, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
