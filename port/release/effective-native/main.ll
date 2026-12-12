; ModuleID = '/src/src/main.c'
source_filename = "/src/src/main.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.OverlayEntry = type { i32, i32 }

@gOverlayTbl = external local_unnamed_addr global [0 x %struct.OverlayEntry], align 4
@MainMenu_StartBallLoops = external global [0 x i8], align 1
@.str = private unnamed_addr constant [27 x i8] c"cdrom0:\\IRX\\IOPRP300.IMG;1\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [26 x i8] c"cdrom0:\\IRX\\SIO2MAN.IRX;1\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [24 x i8] c"cdrom0:\\IRX\\MCMAN.IRX;1\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [25 x i8] c"cdrom0:\\IRX\\MCSERV.IRX;1\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [25 x i8] c"cdrom0:\\IRX\\DBCMAN.IRX;1\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [24 x i8] c"cdrom0:\\IRX\\SIO2D.IRX;1\00", align 1, !dbg !24
@.str.6 = private unnamed_addr constant [25 x i8] c"cdrom0:\\IRX\\DS2U_D.IRX;1\00", align 1, !dbg !26
@.str.7 = private unnamed_addr constant [24 x i8] c"cdrom0:\\IRX\\LIBSD.IRX;1\00", align 1, !dbg !28
@.str.8 = private unnamed_addr constant [25 x i8] c"cdrom0:\\IRX\\SDRDRV.IRX;1\00", align 1, !dbg !30
@.str.9 = private unnamed_addr constant [26 x i8] c"cdrom0:\\IRX\\MODHSYN.IRX;1\00", align 1, !dbg !32
@.str.10 = private unnamed_addr constant [27 x i8] c"cdrom0:\\IRX\\MODSESQ2.IRX;1\00", align 1, !dbg !34
@.str.11 = private unnamed_addr constant [26 x i8] c"cdrom0:\\IRX\\CDVDSTM.IRX;1\00", align 1, !dbg !36
@.str.12 = private unnamed_addr constant [25 x i8] c"cdrom0:\\IRX\\SOUNDS.IRX;1\00", align 1, !dbg !38
@.str.13 = private unnamed_addr constant [27 x i8] c"cdrom0:\\IRX\\CRI_ADXI.IRX;1\00", align 1, !dbg !40

; Function Attrs: noimplicitfloat noreturn nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #0 !dbg !53 {
  tail call void @Game_Main() #3, !dbg !59
  unreachable, !dbg !60
}

; Function Attrs: noimplicitfloat noreturn nounwind uwtable
define dso_local void @Game_Main() local_unnamed_addr #0 !dbg !61 {
  tail call void @Sys_RebootIop() #3, !dbg !67
  tail call void @Sys_LoadIopModules() #3, !dbg !68
  %1 = tail call i32 @GetThreadId() #4, !dbg !69
    #dbg_value(i32 %1, !65, !DIExpression(), !70)
  %2 = tail call i32 @ChangeThreadPriority(i32 noundef %1, i32 noundef 2) #4, !dbg !71
  tail call void @Heap_Init() #4, !dbg !72
  tail call void @Gfx_Init() #4, !dbg !73
  tail call void @Snd_Init() #4, !dbg !74
  tail call void @File_Init() #4, !dbg !75
  tail call void @Movie_Init() #4, !dbg !76
  tail call void @Common_Init() #4, !dbg !77
  tail call void @Common_LoadBoot() #4, !dbg !78
  tail call void @Common_Reload() #4, !dbg !79
  tail call void @Progress_Init() #4, !dbg !80
  tail call void @Save_Init() #4, !dbg !81
  tail call void @Job_Init() #4, !dbg !82
  tail call void @Vu0_Init() #4, !dbg !83
  tail call void @Dma_InitBuffers() #4, !dbg !84
  tail call void @Dbg_Init() #4, !dbg !85
  tail call void @Pad_Init() #4, !dbg !86
  tail call void @McCard_Init() #4, !dbg !87
  tail call void @Font_Init(i32 noundef 1) #4, !dbg !88
  tail call void @FontIcon_Init() #4, !dbg !89
  tail call void @Fade_Init() #4, !dbg !90
  tail call void @PadWatch_Init() #4, !dbg !91
  br label %3, !dbg !92

3:                                                ; preds = %3, %0
  %4 = tail call i32 @Overlay_Load(i32 noundef 0) #3, !dbg !93
  tail call void @Progress_Main(i32 noundef 0) #4, !dbg !96
  tail call void @Battle_Main(i32 noundef 0) #4, !dbg !97
  br label %3, !dbg !98, !llvm.loop !99
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Overlay_Load(i32 noundef %0) local_unnamed_addr #1 !dbg !101 {
    #dbg_value(i32 %0, !105, !DIExpression(), !108)
  %2 = sext i32 %0 to i64
  %3 = getelementptr inbounds %struct.OverlayEntry, ptr @gOverlayTbl, i64 %2
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %5, !dbg !109

5:                                                ; preds = %5, %1
  %6 = load ptr addrspace(271), ptr %4, align 4, !dbg !110
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !112
  %8 = tail call i32 @sceOpen(ptr noundef %7, i32 noundef 1) #4, !dbg !113
    #dbg_value(i32 %8, !106, !DIExpression(), !108)
  %9 = icmp slt i32 %8, 0, !dbg !114
  br i1 %9, label %5, label %10, !dbg !115, !llvm.loop !116

10:                                               ; preds = %5
  %11 = tail call i32 @sceLseek(i32 noundef %8, i32 noundef 0, i32 noundef 2) #4, !dbg !118
    #dbg_value(i32 %11, !107, !DIExpression(), !108)
  %12 = tail call i32 @sceLseek(i32 noundef %8, i32 noundef 0, i32 noundef 0) #4, !dbg !119
  tail call void @FlushCache(i32 noundef 0) #4, !dbg !120
  br label %13, !dbg !121

13:                                               ; preds = %13, %10
  %14 = tail call i32 @sceRead(i32 noundef %8, ptr noundef nonnull @MainMenu_StartBallLoops, i32 noundef %11) #4, !dbg !122
  %15 = icmp eq i32 %14, %11, !dbg !123
  br i1 %15, label %16, label %13, !dbg !124

16:                                               ; preds = %13
  tail call void @FlushCache(i32 noundef 2) #4, !dbg !125
  %17 = tail call i32 @sceClose(i32 noundef %8) #4, !dbg !126
  ret i32 0, !dbg !127
}

; Function Attrs: noimplicitfloat
declare !dbg !128 dso_local i32 @sceOpen(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !132 dso_local i32 @sceLseek(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !135 dso_local void @FlushCache(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !138 dso_local i32 @sceRead(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !142 dso_local i32 @sceClose(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sys_RebootIop() local_unnamed_addr #1 !dbg !143 {
  tail call void @sceSifInitRpc(i32 noundef 0) #4, !dbg !144
  %1 = tail call i32 @sceCdInit(i32 noundef 0) #4, !dbg !145
  %2 = tail call i32 @sceCdMmode(i32 noundef 2) #4, !dbg !146
  br label %3, !dbg !147

3:                                                ; preds = %3, %0
  %4 = tail call i32 @sceSifRebootIop(ptr noundef nonnull @.str) #4, !dbg !148
  %5 = icmp eq i32 %4, 0, !dbg !149
  br i1 %5, label %3, label %6, !dbg !150

6:                                                ; preds = %3, %6
  %7 = tail call i32 @sceSifSyncIop() #4, !dbg !151
  %8 = icmp eq i32 %7, 0, !dbg !152
  br i1 %8, label %6, label %9, !dbg !153

9:                                                ; preds = %6
  tail call void @sceSifInitRpc(i32 noundef 0) #4, !dbg !154
  %10 = tail call i32 @sceCdInit(i32 noundef 0) #4, !dbg !155
  %11 = tail call i32 @sceCdMmode(i32 noundef 2) #4, !dbg !156
  %12 = tail call i32 @sceFsReset() #4, !dbg !157
  ret void, !dbg !158
}

; Function Attrs: noimplicitfloat
declare !dbg !159 dso_local void @sceSifInitRpc(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !164 dso_local i32 @sceCdInit(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !165 dso_local i32 @sceCdMmode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !166 dso_local i32 @sceSifRebootIop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !169 dso_local i32 @sceSifSyncIop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !170 dso_local i32 @sceFsReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Sys_LoadIopModules() local_unnamed_addr #1 !dbg !171 {
  br label %1, !dbg !172

1:                                                ; preds = %1, %0
  %2 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.1, i32 noundef 0, ptr noundef null) #4, !dbg !173
  %3 = icmp slt i32 %2, 0, !dbg !174
  br i1 %3, label %1, label %4, !dbg !175

4:                                                ; preds = %1, %4
  %5 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.2, i32 noundef 0, ptr noundef null) #4, !dbg !176
  %6 = icmp slt i32 %5, 0, !dbg !177
  br i1 %6, label %4, label %7, !dbg !178

7:                                                ; preds = %4, %7
  %8 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.3, i32 noundef 0, ptr noundef null) #4, !dbg !179
  %9 = icmp slt i32 %8, 0, !dbg !180
  br i1 %9, label %7, label %10, !dbg !181

10:                                               ; preds = %7, %10
  %11 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.4, i32 noundef 0, ptr noundef null) #4, !dbg !182
  %12 = icmp slt i32 %11, 0, !dbg !183
  br i1 %12, label %10, label %13, !dbg !184

13:                                               ; preds = %10, %13
  %14 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.5, i32 noundef 0, ptr noundef null) #4, !dbg !185
  %15 = icmp slt i32 %14, 0, !dbg !186
  br i1 %15, label %13, label %16, !dbg !187

16:                                               ; preds = %13, %16
  %17 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.6, i32 noundef 0, ptr noundef null) #4, !dbg !188
  %18 = icmp slt i32 %17, 0, !dbg !189
  br i1 %18, label %16, label %19, !dbg !190

19:                                               ; preds = %16, %19
  %20 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.7, i32 noundef 0, ptr noundef null) #4, !dbg !191
  %21 = icmp slt i32 %20, 0, !dbg !192
  br i1 %21, label %19, label %22, !dbg !193

22:                                               ; preds = %19, %22
  %23 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.8, i32 noundef 0, ptr noundef null) #4, !dbg !194
  %24 = icmp slt i32 %23, 0, !dbg !195
  br i1 %24, label %22, label %25, !dbg !196

25:                                               ; preds = %22, %25
  %26 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.9, i32 noundef 0, ptr noundef null) #4, !dbg !197
  %27 = icmp slt i32 %26, 0, !dbg !198
  br i1 %27, label %25, label %28, !dbg !199

28:                                               ; preds = %25, %28
  %29 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.10, i32 noundef 0, ptr noundef null) #4, !dbg !200
  %30 = icmp slt i32 %29, 0, !dbg !201
  br i1 %30, label %28, label %31, !dbg !202

31:                                               ; preds = %28, %31
  %32 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.11, i32 noundef 0, ptr noundef null) #4, !dbg !203
  %33 = icmp slt i32 %32, 0, !dbg !204
  br i1 %33, label %31, label %34, !dbg !205

34:                                               ; preds = %31, %34
  %35 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.12, i32 noundef 0, ptr noundef null) #4, !dbg !206
  %36 = icmp slt i32 %35, 0, !dbg !207
  br i1 %36, label %34, label %37, !dbg !208

37:                                               ; preds = %34, %37
  %38 = tail call i32 @sceSifLoadModule(ptr noundef nonnull @.str.13, i32 noundef 0, ptr noundef null) #4, !dbg !209
  %39 = icmp slt i32 %38, 0, !dbg !210
  br i1 %39, label %37, label %40, !dbg !211

40:                                               ; preds = %37
  tail call void @Sys_InitIopHeap() #4, !dbg !212
  ret void, !dbg !213
}

; Function Attrs: noimplicitfloat
declare !dbg !214 dso_local i32 @sceSifLoadModule(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !217 dso_local void @Sys_InitIopHeap() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local i32 @GetThreadId() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local i32 @ChangeThreadPriority(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !222 dso_local void @Heap_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !224 dso_local void @Gfx_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !225 dso_local void @Snd_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !226 dso_local void @File_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !228 dso_local void @Movie_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !229 dso_local void @Common_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @Common_LoadBoot() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local void @Common_Reload() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !232 dso_local void @Progress_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @Save_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local void @Job_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !235 dso_local void @Vu0_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !236 dso_local void @Dma_InitBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !238 dso_local void @Dbg_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !239 dso_local void @Pad_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !240 dso_local void @McCard_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local void @Font_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local void @FontIcon_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !243 dso_local void @Fade_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local void @PadWatch_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !245 dso_local void @Progress_Main(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !246 dso_local void @Battle_Main(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_ApplyScissor(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !247 {
    #dbg_value(ptr %0, !266, !DIExpression(), !267)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !268
  %3 = load i32, ptr %2, align 4, !dbg !268
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 516, !dbg !269
  %5 = load i32, ptr %4, align 4, !dbg !269
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !270
  %7 = load i32, ptr %6, align 4, !dbg !270
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !271
  %9 = load i32, ptr %8, align 4, !dbg !271
  tail call void @Dma_AddScissor(i32 noundef %3, i32 noundef %5, i32 noundef %7, i32 noundef %9) #4, !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noimplicitfloat
declare !dbg !274 dso_local void @Dma_AddScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat noreturn nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!42}
!llvm.module.flags = !{!45, !46, !47, !48, !49, !50, !51}
!llvm.ident = !{!52}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 89, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/main.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 216, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 27)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 101, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 26)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 103, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 24)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 105, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 25)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 107, type: !19, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 109, type: !14, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !2, line: 111, type: !19, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !2, line: 113, type: !14, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !2, line: 115, type: !19, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 117, type: !9, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !3, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !9, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !2, line: 123, type: !19, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !2, line: 125, type: !3, isLocal: true, isDefinition: true)
!42 = distinct !DICompileUnit(language: DW_LANG_C89, file: !43, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !44, splitDebugInlining: false, nameTableKind: None)
!43 = !DIFile(filename: "/src/src/main.c", directory: "/src")
!44 = !{!0, !7, !12, !17, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40}
!45 = !{i32 7, !"Dwarf Version", i32 4}
!46 = !{i32 2, !"Debug Info Version", i32 3}
!47 = !{i32 1, !"wchar_size", i32 2}
!48 = !{i32 8, !"PIC Level", i32 2}
!49 = !{i32 7, !"uwtable", i32 2}
!50 = !{i32 1, !"MaxTLSAlign", i32 65536}
!51 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!52 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!53 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 61, type: !54, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, keyInstructions: true)
!54 = !DISubroutineType(types: !55)
!55 = !{!56}
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !57, line: 17, baseType: !58)
!57 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!58 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!59 = !DILocation(line: 62, column: 5, scope: !53)
!60 = !DILocation(line: 63, column: 5, scope: !53, atomGroup: 1, atomRank: 1)
!61 = distinct !DISubprogram(name: "Game_Main", scope: !2, file: !2, line: 131, type: !62, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, retainedNodes: !64, keyInstructions: true)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !{!65}
!65 = !DILocalVariable(name: "__r2l1", scope: !66, file: !2, line: 134, type: !56)
!66 = distinct !DILexicalBlock(scope: !61, file: !2, line: 134, column: 6)
!67 = !DILocation(line: 132, column: 5, scope: !61)
!68 = !DILocation(line: 133, column: 5, scope: !61)
!69 = !DILocation(line: 134, column: 30, scope: !66, atomGroup: 1, atomRank: 2)
!70 = !DILocation(line: 0, scope: !66)
!71 = !DILocation(line: 134, column: 46, scope: !66)
!72 = !DILocation(line: 135, column: 5, scope: !61)
!73 = !DILocation(line: 136, column: 5, scope: !61)
!74 = !DILocation(line: 137, column: 5, scope: !61)
!75 = !DILocation(line: 138, column: 5, scope: !61)
!76 = !DILocation(line: 139, column: 5, scope: !61)
!77 = !DILocation(line: 140, column: 5, scope: !61)
!78 = !DILocation(line: 141, column: 5, scope: !61)
!79 = !DILocation(line: 142, column: 5, scope: !61)
!80 = !DILocation(line: 143, column: 5, scope: !61)
!81 = !DILocation(line: 144, column: 5, scope: !61)
!82 = !DILocation(line: 145, column: 5, scope: !61)
!83 = !DILocation(line: 146, column: 5, scope: !61)
!84 = !DILocation(line: 147, column: 5, scope: !61)
!85 = !DILocation(line: 148, column: 5, scope: !61)
!86 = !DILocation(line: 149, column: 5, scope: !61)
!87 = !DILocation(line: 150, column: 5, scope: !61)
!88 = !DILocation(line: 151, column: 5, scope: !61)
!89 = !DILocation(line: 152, column: 5, scope: !61)
!90 = !DILocation(line: 153, column: 5, scope: !61)
!91 = !DILocation(line: 154, column: 5, scope: !61)
!92 = !DILocation(line: 155, column: 5, scope: !61)
!93 = !DILocation(line: 156, column: 9, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !2, line: 155, column: 14)
!95 = distinct !DILexicalBlock(scope: !61, file: !2, line: 155, column: 5)
!96 = !DILocation(line: 157, column: 9, scope: !94)
!97 = !DILocation(line: 158, column: 9, scope: !94)
!98 = !DILocation(line: 155, column: 5, scope: !95, atomGroup: 2, atomRank: 1)
!99 = distinct !{!99, !92, !100}
!100 = !DILocation(line: 159, column: 5, scope: !61)
!101 = distinct !DISubprogram(name: "Overlay_Load", scope: !2, file: !2, line: 67, type: !102, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, retainedNodes: !104, keyInstructions: true)
!102 = !DISubroutineType(types: !103)
!103 = !{!56, !56}
!104 = !{!105, !106, !107}
!105 = !DILocalVariable(name: "idx", arg: 1, scope: !101, file: !2, line: 67, type: !56)
!106 = !DILocalVariable(name: "fd", scope: !101, file: !2, line: 68, type: !56)
!107 = !DILocalVariable(name: "size", scope: !101, file: !2, line: 69, type: !56)
!108 = !DILocation(line: 0, scope: !101)
!109 = !DILocation(line: 71, column: 5, scope: !101)
!110 = !DILocation(line: 72, column: 39, scope: !111)
!111 = distinct !DILexicalBlock(scope: !101, file: !2, line: 71, column: 8)
!112 = !DILocation(line: 72, column: 22, scope: !111)
!113 = !DILocation(line: 72, column: 14, scope: !111, atomGroup: 1, atomRank: 2)
!114 = !DILocation(line: 73, column: 17, scope: !101, atomGroup: 2, atomRank: 1)
!115 = !DILocation(line: 73, column: 5, scope: !111, atomGroup: 3, atomRank: 1)
!116 = distinct !{!116, !109, !117}
!117 = !DILocation(line: 73, column: 20, scope: !101)
!118 = !DILocation(line: 74, column: 12, scope: !101, atomGroup: 4, atomRank: 2)
!119 = !DILocation(line: 75, column: 5, scope: !101)
!120 = !DILocation(line: 76, column: 5, scope: !101)
!121 = !DILocation(line: 77, column: 5, scope: !101)
!122 = !DILocation(line: 77, column: 12, scope: !101)
!123 = !DILocation(line: 77, column: 55, scope: !101, atomGroup: 5, atomRank: 1)
!124 = !DILocation(line: 77, column: 5, scope: !101, atomGroup: 6, atomRank: 1)
!125 = !DILocation(line: 79, column: 5, scope: !101)
!126 = !DILocation(line: 80, column: 5, scope: !101)
!127 = !DILocation(line: 81, column: 5, scope: !101, atomGroup: 8, atomRank: 1)
!128 = !DISubprogram(name: "sceOpen", scope: !2, file: !2, line: 18, type: !129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!129 = !DISubroutineType(types: !130)
!130 = !{!56, !131, !56}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!132 = !DISubprogram(name: "sceLseek", scope: !2, file: !2, line: 20, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!133 = !DISubroutineType(types: !134)
!134 = !{!56, !56, !56, !56}
!135 = !DISubprogram(name: "FlushCache", scope: !2, file: !2, line: 10, type: !136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!136 = !DISubroutineType(types: !137)
!137 = !{null, !56}
!138 = !DISubprogram(name: "sceRead", scope: !2, file: !2, line: 21, type: !139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!139 = !DISubroutineType(types: !140)
!140 = !{!56, !56, !141, !56}
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!142 = !DISubprogram(name: "sceClose", scope: !2, file: !2, line: 19, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!143 = distinct !DISubprogram(name: "Sys_RebootIop", scope: !2, file: !2, line: 85, type: !62, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, keyInstructions: true)
!144 = !DILocation(line: 86, column: 5, scope: !143)
!145 = !DILocation(line: 87, column: 5, scope: !143)
!146 = !DILocation(line: 88, column: 5, scope: !143)
!147 = !DILocation(line: 89, column: 5, scope: !143)
!148 = !DILocation(line: 89, column: 13, scope: !143)
!149 = !DILocation(line: 89, column: 12, scope: !143)
!150 = !DILocation(line: 89, column: 5, scope: !143, atomGroup: 2, atomRank: 1)
!151 = !DILocation(line: 91, column: 13, scope: !143)
!152 = !DILocation(line: 91, column: 12, scope: !143)
!153 = !DILocation(line: 91, column: 5, scope: !143, atomGroup: 4, atomRank: 1)
!154 = !DILocation(line: 93, column: 5, scope: !143)
!155 = !DILocation(line: 94, column: 5, scope: !143)
!156 = !DILocation(line: 95, column: 5, scope: !143)
!157 = !DILocation(line: 96, column: 5, scope: !143)
!158 = !DILocation(line: 97, column: 1, scope: !143, atomGroup: 5, atomRank: 1)
!159 = !DISubprogram(name: "sceSifInitRpc", scope: !2, file: !2, line: 13, type: !160, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!160 = !DISubroutineType(types: !161)
!161 = !{null, !162}
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !57, line: 18, baseType: !163)
!163 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!164 = !DISubprogram(name: "sceCdInit", scope: !2, file: !2, line: 24, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!165 = !DISubprogram(name: "sceCdMmode", scope: !2, file: !2, line: 25, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!166 = !DISubprogram(name: "sceSifRebootIop", scope: !2, file: !2, line: 14, type: !167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!167 = !DISubroutineType(types: !168)
!168 = !{!56, !131}
!169 = !DISubprogram(name: "sceSifSyncIop", scope: !2, file: !2, line: 15, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!170 = !DISubprogram(name: "sceFsReset", scope: !2, file: !2, line: 17, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!171 = distinct !DISubprogram(name: "Sys_LoadIopModules", scope: !2, file: !2, line: 100, type: !62, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, keyInstructions: true)
!172 = !DILocation(line: 101, column: 5, scope: !171)
!173 = !DILocation(line: 101, column: 12, scope: !171)
!174 = !DILocation(line: 101, column: 66, scope: !171, atomGroup: 1, atomRank: 1)
!175 = !DILocation(line: 101, column: 5, scope: !171, atomGroup: 2, atomRank: 1)
!176 = !DILocation(line: 103, column: 12, scope: !171)
!177 = !DILocation(line: 103, column: 64, scope: !171, atomGroup: 3, atomRank: 1)
!178 = !DILocation(line: 103, column: 5, scope: !171, atomGroup: 4, atomRank: 1)
!179 = !DILocation(line: 105, column: 12, scope: !171)
!180 = !DILocation(line: 105, column: 65, scope: !171, atomGroup: 5, atomRank: 1)
!181 = !DILocation(line: 105, column: 5, scope: !171, atomGroup: 6, atomRank: 1)
!182 = !DILocation(line: 107, column: 12, scope: !171)
!183 = !DILocation(line: 107, column: 65, scope: !171, atomGroup: 7, atomRank: 1)
!184 = !DILocation(line: 107, column: 5, scope: !171, atomGroup: 8, atomRank: 1)
!185 = !DILocation(line: 109, column: 12, scope: !171)
!186 = !DILocation(line: 109, column: 64, scope: !171, atomGroup: 9, atomRank: 1)
!187 = !DILocation(line: 109, column: 5, scope: !171, atomGroup: 10, atomRank: 1)
!188 = !DILocation(line: 111, column: 12, scope: !171)
!189 = !DILocation(line: 111, column: 65, scope: !171, atomGroup: 11, atomRank: 1)
!190 = !DILocation(line: 111, column: 5, scope: !171, atomGroup: 12, atomRank: 1)
!191 = !DILocation(line: 113, column: 12, scope: !171)
!192 = !DILocation(line: 113, column: 64, scope: !171, atomGroup: 13, atomRank: 1)
!193 = !DILocation(line: 113, column: 5, scope: !171, atomGroup: 14, atomRank: 1)
!194 = !DILocation(line: 115, column: 12, scope: !171)
!195 = !DILocation(line: 115, column: 65, scope: !171, atomGroup: 15, atomRank: 1)
!196 = !DILocation(line: 115, column: 5, scope: !171, atomGroup: 16, atomRank: 1)
!197 = !DILocation(line: 117, column: 12, scope: !171)
!198 = !DILocation(line: 117, column: 66, scope: !171, atomGroup: 17, atomRank: 1)
!199 = !DILocation(line: 117, column: 5, scope: !171, atomGroup: 18, atomRank: 1)
!200 = !DILocation(line: 119, column: 12, scope: !171)
!201 = !DILocation(line: 119, column: 67, scope: !171, atomGroup: 19, atomRank: 1)
!202 = !DILocation(line: 119, column: 5, scope: !171, atomGroup: 20, atomRank: 1)
!203 = !DILocation(line: 121, column: 12, scope: !171)
!204 = !DILocation(line: 121, column: 66, scope: !171, atomGroup: 21, atomRank: 1)
!205 = !DILocation(line: 121, column: 5, scope: !171, atomGroup: 22, atomRank: 1)
!206 = !DILocation(line: 123, column: 12, scope: !171)
!207 = !DILocation(line: 123, column: 65, scope: !171, atomGroup: 23, atomRank: 1)
!208 = !DILocation(line: 123, column: 5, scope: !171, atomGroup: 24, atomRank: 1)
!209 = !DILocation(line: 125, column: 12, scope: !171)
!210 = !DILocation(line: 125, column: 67, scope: !171, atomGroup: 25, atomRank: 1)
!211 = !DILocation(line: 125, column: 5, scope: !171, atomGroup: 26, atomRank: 1)
!212 = !DILocation(line: 127, column: 5, scope: !171)
!213 = !DILocation(line: 128, column: 1, scope: !171, atomGroup: 27, atomRank: 1)
!214 = !DISubprogram(name: "sceSifLoadModule", scope: !2, file: !2, line: 16, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = !DISubroutineType(types: !216)
!216 = !{!56, !131, !56, !131}
!217 = !DISubprogram(name: "Sys_InitIopHeap", scope: !2, file: !2, line: 51, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!218 = !DISubprogram(name: "GetThreadId", scope: !2, file: !2, line: 8, type: !54, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DISubprogram(name: "ChangeThreadPriority", scope: !2, file: !2, line: 9, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DISubroutineType(types: !221)
!221 = !{!56, !56, !56}
!222 = !DISubprogram(name: "Heap_Init", scope: !223, file: !223, line: 22, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!223 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!224 = !DISubprogram(name: "Gfx_Init", scope: !2, file: !2, line: 34, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!225 = !DISubprogram(name: "Snd_Init", scope: !2, file: !2, line: 35, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!226 = !DISubprogram(name: "File_Init", scope: !227, file: !227, line: 89, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!227 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!228 = !DISubprogram(name: "Movie_Init", scope: !2, file: !2, line: 36, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!229 = !DISubprogram(name: "Common_Init", scope: !2, file: !2, line: 37, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!230 = !DISubprogram(name: "Common_LoadBoot", scope: !2, file: !2, line: 38, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubprogram(name: "Common_Reload", scope: !2, file: !2, line: 39, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubprogram(name: "Progress_Init", scope: !2, file: !2, line: 40, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!233 = !DISubprogram(name: "Save_Init", scope: !2, file: !2, line: 41, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubprogram(name: "Job_Init", scope: !2, file: !2, line: 42, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DISubprogram(name: "Vu0_Init", scope: !2, file: !2, line: 43, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!236 = !DISubprogram(name: "Dma_InitBuffers", scope: !237, file: !237, line: 119, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!237 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!238 = !DISubprogram(name: "Dbg_Init", scope: !2, file: !2, line: 44, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!239 = !DISubprogram(name: "Pad_Init", scope: !2, file: !2, line: 45, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!240 = !DISubprogram(name: "McCard_Init", scope: !2, file: !2, line: 46, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!241 = !DISubprogram(name: "Font_Init", scope: !2, file: !2, line: 47, type: !136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubprogram(name: "FontIcon_Init", scope: !2, file: !2, line: 48, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = !DISubprogram(name: "Fade_Init", scope: !2, file: !2, line: 49, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!244 = !DISubprogram(name: "PadWatch_Init", scope: !2, file: !2, line: 50, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubprogram(name: "Progress_Main", scope: !2, file: !2, line: 53, type: !136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!246 = !DISubprogram(name: "Battle_Main", scope: !2, file: !2, line: 54, type: !136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!247 = distinct !DISubprogram(name: "View_ApplyScissor", scope: !2, file: !2, line: 163, type: !248, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !42, retainedNodes: !265, keyInstructions: true)
!248 = !DISubroutineType(types: !249)
!249 = !{null, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 64)
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "ViewScissor", file: !252, line: 19, baseType: !253)
!252 = !DIFile(filename: "include/main.h", directory: "/src")
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ViewScissor", file: !252, line: 13, size: 4224, elements: !254)
!254 = !{!255, !261, !262, !263, !264}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !253, file: !252, line: 14, baseType: !256, size: 4096)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !257, size: 4096, elements: !259)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !57, line: 14, baseType: !258)
!258 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!259 = !{!260}
!260 = !DISubrange(count: 512)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !253, file: !252, line: 15, baseType: !56, size: 32, offset: 4096)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !253, file: !252, line: 16, baseType: !56, size: 32, offset: 4128)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !253, file: !252, line: 17, baseType: !56, size: 32, offset: 4160)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !253, file: !252, line: 18, baseType: !56, size: 32, offset: 4192)
!265 = !{!266}
!266 = !DILocalVariable(name: "view", arg: 1, scope: !247, file: !2, line: 163, type: !250)
!267 = !DILocation(line: 0, scope: !247)
!268 = !DILocation(line: 164, column: 26, scope: !247)
!269 = !DILocation(line: 164, column: 43, scope: !247)
!270 = !DILocation(line: 164, column: 60, scope: !247)
!271 = !DILocation(line: 164, column: 77, scope: !247)
!272 = !DILocation(line: 164, column: 5, scope: !247)
!273 = !DILocation(line: 165, column: 1, scope: !247, atomGroup: 1, atomRank: 1)
!274 = !DISubprogram(name: "Dma_AddScissor", scope: !237, file: !237, line: 149, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !56, !56, !56, !56}
