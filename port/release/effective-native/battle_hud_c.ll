; ModuleID = '/src/src/battle/hud_c.c'
source_filename = "/src/src/battle/hud_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.HudCNode = type { i32, float, [2 x i32], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.HudCShake = type { i16, i16 }

@gHudGauge = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_Term() local_unnamed_addr #0 !dbg !10 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !19
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !21
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !21
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !22
  br i1 %4, label %8, label %5, !dbg !23

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !24
  tail call void @Heap_Free(ptr noundef %6) #2, !dbg !26
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !27
  br label %8, !dbg !31

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %1, %0 ], [ %7, %5 ]
  br label %10, !dbg !32

10:                                               ; preds = %8, %34
  %11 = phi ptr addrspace(271) [ %35, %34 ], [ %9, %8 ]
  %12 = phi i32 [ %36, %34 ], [ 0, %8 ]
    #dbg_value(i32 %12, !15, !DIExpression(), !33)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !34
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !34
  %15 = getelementptr inbounds nuw %struct.HudCNode, ptr addrspace(271) %14, i32 %12, !dbg !27
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !35
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !35
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !36
  br i1 %18, label %24, label %19, !dbg !37

19:                                               ; preds = %10
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !38
  tail call void @Heap_Free(ptr noundef %20) #2, !dbg !40
  %21 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !41
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !43
  br label %24, !dbg !44

24:                                               ; preds = %19, %10
  %25 = phi ptr addrspace(271) [ %23, %19 ], [ %14, %10 ], !dbg !43
  %26 = phi ptr addrspace(271) [ %21, %19 ], [ %11, %10 ], !dbg !41
  %27 = getelementptr inbounds nuw %struct.HudCNode, ptr addrspace(271) %25, i32 %12, !dbg !41
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !45
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !45
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !46
  br i1 %30, label %34, label %31, !dbg !47

31:                                               ; preds = %24
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !48
  tail call void @Heap_Free(ptr noundef %32) #2, !dbg !50
  %33 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !27
  br label %34, !dbg !51

34:                                               ; preds = %24, %31
  %35 = phi ptr addrspace(271) [ %26, %24 ], [ %33, %31 ]
  %36 = add nuw nsw i32 %12, 1, !dbg !52
    #dbg_value(i32 %36, !15, !DIExpression(), !33)
  %37 = icmp eq i32 %36, 12, !dbg !53
  br i1 %37, label %38, label %10, !dbg !54, !llvm.loop !55

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !57
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !57
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !59
  br i1 %41, label %45, label %42, !dbg !60

42:                                               ; preds = %38
  %43 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !61
  tail call void @Heap_Free(ptr noundef %43) #2, !dbg !63
  %44 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !64
  br label %45, !dbg !66

45:                                               ; preds = %42, %38
  %46 = phi ptr addrspace(271) [ %44, %42 ], [ %35, %38 ], !dbg !64
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !67
  br i1 %47, label %50, label %48, !dbg !68

48:                                               ; preds = %45
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !69
  tail call void @Heap_Free(ptr noundef %49) #2, !dbg !71
  br label %50, !dbg !72

50:                                               ; preds = %48, %45
  ret void, !dbg !73
}

; Function Attrs: noimplicitfloat
declare !dbg !74 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_Reset() local_unnamed_addr #0 !dbg !79 {
    #dbg_value(i32 0, !81, !DIExpression(), !83)
  br label %1, !dbg !84

1:                                                ; preds = %0, %1
  %2 = phi i1 [ true, %0 ], [ false, %1 ]
  %3 = phi i32 [ 0, %0 ], [ 1, %1 ]
    #dbg_value(i32 %3, !81, !DIExpression(), !83)
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !85
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !88
  %6 = getelementptr inbounds nuw i32, ptr addrspace(271) %5, i32 %3, !dbg !85
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !89
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !90
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !91
  %9 = getelementptr inbounds nuw i32, ptr addrspace(271) %8, i32 %3, !dbg !90
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !92
  %10 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !93
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !94
  %12 = getelementptr inbounds nuw i32, ptr addrspace(271) %11, i32 %3, !dbg !93
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !95
  %13 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !96
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !97
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %14, i32 %3, !dbg !96
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !98
  %16 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !99
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 120, !dbg !100
  %18 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %3, !dbg !99
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !101
  %19 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !102
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 128, !dbg !103
  %21 = getelementptr inbounds nuw i32, ptr addrspace(271) %20, i32 %3, !dbg !102
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !104
  %22 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !105
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 232, !dbg !106
  %24 = getelementptr inbounds nuw i32, ptr addrspace(271) %23, i32 %3, !dbg !105
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !107
  %25 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !108
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 288, !dbg !109
  %27 = getelementptr inbounds nuw i32, ptr addrspace(271) %26, i32 %3, !dbg !108
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !110
  %28 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !111
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 312, !dbg !112
  %30 = getelementptr inbounds nuw i32, ptr addrspace(271) %29, i32 %3, !dbg !111
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !113
  %31 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !114
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 432, !dbg !115
  %33 = getelementptr inbounds nuw i32, ptr addrspace(271) %32, i32 %3, !dbg !114
  store i32 -1, ptr addrspace(271) %33, align 4, !dbg !116
  %34 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !117
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 320, !dbg !118
  %36 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %35, i32 %3, !dbg !117
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !117
  %38 = tail call ptr @memset(ptr noundef %37, i32 noundef 0, i32 noundef 16) #2, !dbg !119
  %39 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !120
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 352, !dbg !121
  %41 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %40, i32 %3, !dbg !120
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !120
  %43 = tail call ptr @memset(ptr noundef %42, i32 noundef 0, i32 noundef 16) #2, !dbg !122
  %44 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !123
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 384, !dbg !124
  %46 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %45, i32 %3, !dbg !123
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !125
  %48 = tail call ptr @memset(ptr noundef %47, i32 noundef 0, i32 noundef 24) #2, !dbg !126
  %49 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !127
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 304, !dbg !128
  %51 = getelementptr inbounds nuw i32, ptr addrspace(271) %50, i32 %3, !dbg !127
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !129
  %52 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !130
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 136, !dbg !131
  %54 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %53, i32 %3, !dbg !130
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !132
  %56 = tail call ptr @memset(ptr noundef %55, i32 noundef 0, i32 noundef 24) #2, !dbg !133
  %57 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !134
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 184, !dbg !135
  %59 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %58, i32 %3, !dbg !134
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !136
  %61 = tail call ptr @memset(ptr noundef %60, i32 noundef 0, i32 noundef 24) #2, !dbg !137
  %62 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !138
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 240, !dbg !139
  %64 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %63, i32 %3, !dbg !138
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !140
  %66 = tail call ptr @memset(ptr noundef %65, i32 noundef 0, i32 noundef 24) #2, !dbg !141
  %67 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !142
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 64, !dbg !143
  %69 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %68, i32 %3, !dbg !142
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !144
  %71 = tail call ptr @memset(ptr noundef %70, i32 noundef 0, i32 noundef 24) #2, !dbg !145
  %72 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !146
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 512, !dbg !147
  %74 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %73, i32 %3, !dbg !146
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !148
  %76 = tail call ptr @memset(ptr noundef %75, i32 noundef 0, i32 noundef 24) #2, !dbg !149
  %77 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !150
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 440, !dbg !151
  %79 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %78, i32 %3, !dbg !150
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !152
  %81 = tail call ptr @memset(ptr noundef %80, i32 noundef 0, i32 noundef 24) #2, !dbg !153
  %82 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !154
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 488, !dbg !155
  %84 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %83, i32 %3, !dbg !154
  store ptr addrspace(271) null, ptr addrspace(271) %84, align 4, !dbg !156
  %85 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !157
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 496, !dbg !158
  %87 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %86, i32 %3, !dbg !157
  store ptr addrspace(271) null, ptr addrspace(271) %87, align 4, !dbg !159
  %88 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !160
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 504, !dbg !161
  %90 = getelementptr inbounds nuw i32, ptr addrspace(271) %89, i32 %3, !dbg !160
  store i32 0, ptr addrspace(271) %90, align 4, !dbg !162
  %91 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !163
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 512, !dbg !164
  %93 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %92, i32 %3, !dbg !163
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !165
  %95 = tail call ptr @memset(ptr noundef %94, i32 noundef 0, i32 noundef 24) #2, !dbg !166
    #dbg_value(i32 0, !82, !DIExpression(), !83)
    #dbg_value(i32 0, !82, !DIExpression(), !83)
  %96 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !167
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 12, !dbg !170
  %98 = getelementptr inbounds nuw [3 x %struct.HudCShake], ptr addrspace(271) %97, i32 %3, !dbg !167
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !171
  %100 = tail call ptr @memset(ptr noundef %99, i32 noundef 0, i32 noundef 4) #2, !dbg !172
    #dbg_value(i32 1, !82, !DIExpression(), !83)
  %101 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !167
  %102 = getelementptr inbounds nuw [3 x %struct.HudCShake], ptr addrspace(271) %101, i32 %3, !dbg !167
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !167
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !171
  %105 = tail call ptr @memset(ptr noundef %104, i32 noundef 0, i32 noundef 4) #2, !dbg !172
    #dbg_value(i32 2, !82, !DIExpression(), !83)
  %106 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !167
  %107 = getelementptr inbounds nuw [3 x %struct.HudCShake], ptr addrspace(271) %106, i32 %3, !dbg !167
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 20, !dbg !167
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !171
  %110 = tail call ptr @memset(ptr noundef %109, i32 noundef 0, i32 noundef 4) #2, !dbg !172
    #dbg_value(i32 3, !82, !DIExpression(), !83)
    #dbg_value(i32 %3, !81, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !83)
  br i1 %2, label %1, label %111, !dbg !173, !llvm.loop !174

111:                                              ; preds = %1
  %112 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !177
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 560, !dbg !178
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !179
  %115 = tail call ptr @memset(ptr noundef %114, i32 noundef 0, i32 noundef 24) #2, !dbg !180
  ret void, !dbg !181
}

; Function Attrs: noimplicitfloat
declare !dbg !182 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_c.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "HudGauge_Term", scope: !11, file: !11, line: 61, type: !12, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !14, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/hud_c.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null}
!14 = !{!15}
!15 = !DILocalVariable(name: "i", scope: !10, file: !11, line: 62, type: !16)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !17, line: 17, baseType: !18)
!17 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DILocation(line: 64, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !10, file: !11, line: 64, column: 9)
!21 = !DILocation(line: 64, column: 20, scope: !20)
!22 = !DILocation(line: 64, column: 28, scope: !20, atomGroup: 1, atomRank: 2)
!23 = !DILocation(line: 64, column: 28, scope: !20, atomGroup: 1, atomRank: 1)
!24 = !DILocation(line: 65, column: 19, scope: !25)
!25 = distinct !DILexicalBlock(scope: !20, file: !11, line: 64, column: 34)
!26 = !DILocation(line: 65, column: 9, scope: !25)
!27 = !DILocation(line: 68, column: 13, scope: !28)
!28 = distinct !DILexicalBlock(scope: !29, file: !11, line: 68, column: 13)
!29 = distinct !DILexicalBlock(scope: !30, file: !11, line: 67, column: 30)
!30 = distinct !DILexicalBlock(scope: !10, file: !11, line: 67, column: 5)
!31 = !DILocation(line: 66, column: 5, scope: !25)
!32 = !DILocation(line: 67, column: 5, scope: !10)
!33 = !DILocation(line: 0, scope: !10)
!34 = !DILocation(line: 68, column: 24, scope: !28)
!35 = !DILocation(line: 68, column: 33, scope: !28)
!36 = !DILocation(line: 68, column: 41, scope: !28, atomGroup: 5, atomRank: 2)
!37 = !DILocation(line: 68, column: 41, scope: !28, atomGroup: 5, atomRank: 1)
!38 = !DILocation(line: 69, column: 23, scope: !39)
!39 = distinct !DILexicalBlock(scope: !28, file: !11, line: 68, column: 47)
!40 = !DILocation(line: 69, column: 13, scope: !39)
!41 = !DILocation(line: 71, column: 13, scope: !42)
!42 = distinct !DILexicalBlock(scope: !29, file: !11, line: 71, column: 13)
!43 = !DILocation(line: 71, column: 24, scope: !42)
!44 = !DILocation(line: 70, column: 9, scope: !39)
!45 = !DILocation(line: 71, column: 33, scope: !42)
!46 = !DILocation(line: 71, column: 42, scope: !42, atomGroup: 6, atomRank: 2)
!47 = !DILocation(line: 71, column: 42, scope: !42, atomGroup: 6, atomRank: 1)
!48 = !DILocation(line: 72, column: 23, scope: !49)
!49 = distinct !DILexicalBlock(scope: !42, file: !11, line: 71, column: 48)
!50 = !DILocation(line: 72, column: 13, scope: !49)
!51 = !DILocation(line: 73, column: 9, scope: !49)
!52 = !DILocation(line: 67, column: 26, scope: !30, atomGroup: 7, atomRank: 2)
!53 = !DILocation(line: 67, column: 19, scope: !30, atomGroup: 3, atomRank: 1)
!54 = !DILocation(line: 67, column: 5, scope: !10, atomGroup: 4, atomRank: 1)
!55 = distinct !{!55, !32, !56}
!56 = !DILocation(line: 74, column: 5, scope: !10)
!57 = !DILocation(line: 75, column: 20, scope: !58)
!58 = distinct !DILexicalBlock(scope: !10, file: !11, line: 75, column: 9)
!59 = !DILocation(line: 75, column: 26, scope: !58, atomGroup: 9, atomRank: 2)
!60 = !DILocation(line: 75, column: 26, scope: !58, atomGroup: 9, atomRank: 1)
!61 = !DILocation(line: 76, column: 19, scope: !62)
!62 = distinct !DILexicalBlock(scope: !58, file: !11, line: 75, column: 32)
!63 = !DILocation(line: 76, column: 9, scope: !62)
!64 = !DILocation(line: 78, column: 9, scope: !65)
!65 = distinct !DILexicalBlock(scope: !10, file: !11, line: 78, column: 9)
!66 = !DILocation(line: 77, column: 5, scope: !62)
!67 = !DILocation(line: 78, column: 19, scope: !65, atomGroup: 10, atomRank: 2)
!68 = !DILocation(line: 78, column: 19, scope: !65, atomGroup: 10, atomRank: 1)
!69 = !DILocation(line: 79, column: 19, scope: !70)
!70 = distinct !DILexicalBlock(scope: !65, file: !11, line: 78, column: 25)
!71 = !DILocation(line: 79, column: 9, scope: !70)
!72 = !DILocation(line: 80, column: 5, scope: !70)
!73 = !DILocation(line: 81, column: 1, scope: !10, atomGroup: 11, atomRank: 1)
!74 = !DISubprogram(name: "Heap_Free", scope: !75, file: !75, line: 24, type: !76, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!75 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!76 = !DISubroutineType(types: !77)
!77 = !{null, !78}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!79 = distinct !DISubprogram(name: "HudGauge_Reset", scope: !11, file: !11, line: 85, type: !12, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !80, keyInstructions: true)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "i", scope: !79, file: !11, line: 86, type: !16)
!82 = !DILocalVariable(name: "j", scope: !79, file: !11, line: 87, type: !16)
!83 = !DILocation(line: 0, scope: !79)
!84 = !DILocation(line: 89, column: 5, scope: !79, atomGroup: 31, atomRank: 1)
!85 = !DILocation(line: 90, column: 9, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !11, line: 89, column: 29)
!87 = distinct !DILexicalBlock(scope: !79, file: !11, line: 89, column: 5)
!88 = !DILocation(line: 90, column: 20, scope: !86)
!89 = !DILocation(line: 90, column: 31, scope: !86, atomGroup: 4, atomRank: 1)
!90 = !DILocation(line: 91, column: 9, scope: !86)
!91 = !DILocation(line: 91, column: 20, scope: !86)
!92 = !DILocation(line: 91, column: 26, scope: !86, atomGroup: 5, atomRank: 1)
!93 = !DILocation(line: 92, column: 9, scope: !86)
!94 = !DILocation(line: 92, column: 20, scope: !86)
!95 = !DILocation(line: 92, column: 33, scope: !86, atomGroup: 6, atomRank: 1)
!96 = !DILocation(line: 93, column: 9, scope: !86)
!97 = !DILocation(line: 93, column: 20, scope: !86)
!98 = !DILocation(line: 93, column: 29, scope: !86, atomGroup: 7, atomRank: 1)
!99 = !DILocation(line: 94, column: 9, scope: !86)
!100 = !DILocation(line: 94, column: 20, scope: !86)
!101 = !DILocation(line: 94, column: 26, scope: !86, atomGroup: 8, atomRank: 1)
!102 = !DILocation(line: 95, column: 9, scope: !86)
!103 = !DILocation(line: 95, column: 20, scope: !86)
!104 = !DILocation(line: 95, column: 31, scope: !86, atomGroup: 9, atomRank: 1)
!105 = !DILocation(line: 96, column: 9, scope: !86)
!106 = !DILocation(line: 96, column: 20, scope: !86)
!107 = !DILocation(line: 96, column: 32, scope: !86, atomGroup: 10, atomRank: 1)
!108 = !DILocation(line: 97, column: 9, scope: !86)
!109 = !DILocation(line: 97, column: 20, scope: !86)
!110 = !DILocation(line: 97, column: 32, scope: !86, atomGroup: 11, atomRank: 1)
!111 = !DILocation(line: 98, column: 9, scope: !86)
!112 = !DILocation(line: 98, column: 20, scope: !86)
!113 = !DILocation(line: 98, column: 32, scope: !86, atomGroup: 12, atomRank: 1)
!114 = !DILocation(line: 99, column: 9, scope: !86)
!115 = !DILocation(line: 99, column: 20, scope: !86)
!116 = !DILocation(line: 99, column: 33, scope: !86, atomGroup: 13, atomRank: 1)
!117 = !DILocation(line: 100, column: 16, scope: !86)
!118 = !DILocation(line: 100, column: 27, scope: !86)
!119 = !DILocation(line: 100, column: 9, scope: !86)
!120 = !DILocation(line: 101, column: 16, scope: !86)
!121 = !DILocation(line: 101, column: 27, scope: !86)
!122 = !DILocation(line: 101, column: 9, scope: !86)
!123 = !DILocation(line: 102, column: 17, scope: !86)
!124 = !DILocation(line: 102, column: 28, scope: !86)
!125 = !DILocation(line: 102, column: 16, scope: !86)
!126 = !DILocation(line: 102, column: 9, scope: !86)
!127 = !DILocation(line: 103, column: 9, scope: !86)
!128 = !DILocation(line: 103, column: 20, scope: !86)
!129 = !DILocation(line: 103, column: 33, scope: !86, atomGroup: 14, atomRank: 1)
!130 = !DILocation(line: 104, column: 17, scope: !86)
!131 = !DILocation(line: 104, column: 28, scope: !86)
!132 = !DILocation(line: 104, column: 16, scope: !86)
!133 = !DILocation(line: 104, column: 9, scope: !86)
!134 = !DILocation(line: 105, column: 17, scope: !86)
!135 = !DILocation(line: 105, column: 28, scope: !86)
!136 = !DILocation(line: 105, column: 16, scope: !86)
!137 = !DILocation(line: 105, column: 9, scope: !86)
!138 = !DILocation(line: 106, column: 17, scope: !86)
!139 = !DILocation(line: 106, column: 28, scope: !86)
!140 = !DILocation(line: 106, column: 16, scope: !86)
!141 = !DILocation(line: 106, column: 9, scope: !86)
!142 = !DILocation(line: 107, column: 17, scope: !86)
!143 = !DILocation(line: 107, column: 28, scope: !86)
!144 = !DILocation(line: 107, column: 16, scope: !86)
!145 = !DILocation(line: 107, column: 9, scope: !86)
!146 = !DILocation(line: 108, column: 17, scope: !86)
!147 = !DILocation(line: 108, column: 28, scope: !86)
!148 = !DILocation(line: 108, column: 16, scope: !86)
!149 = !DILocation(line: 108, column: 9, scope: !86)
!150 = !DILocation(line: 109, column: 17, scope: !86)
!151 = !DILocation(line: 109, column: 28, scope: !86)
!152 = !DILocation(line: 109, column: 16, scope: !86)
!153 = !DILocation(line: 109, column: 9, scope: !86)
!154 = !DILocation(line: 110, column: 9, scope: !86)
!155 = !DILocation(line: 110, column: 20, scope: !86)
!156 = !DILocation(line: 110, column: 31, scope: !86, atomGroup: 15, atomRank: 1)
!157 = !DILocation(line: 111, column: 9, scope: !86)
!158 = !DILocation(line: 111, column: 20, scope: !86)
!159 = !DILocation(line: 111, column: 27, scope: !86, atomGroup: 16, atomRank: 1)
!160 = !DILocation(line: 112, column: 9, scope: !86)
!161 = !DILocation(line: 112, column: 20, scope: !86)
!162 = !DILocation(line: 112, column: 33, scope: !86, atomGroup: 17, atomRank: 1)
!163 = !DILocation(line: 113, column: 17, scope: !86)
!164 = !DILocation(line: 113, column: 28, scope: !86)
!165 = !DILocation(line: 113, column: 16, scope: !86)
!166 = !DILocation(line: 113, column: 9, scope: !86)
!167 = !DILocation(line: 115, column: 21, scope: !168)
!168 = distinct !DILexicalBlock(scope: !169, file: !11, line: 114, column: 33)
!169 = distinct !DILexicalBlock(scope: !86, file: !11, line: 114, column: 9)
!170 = !DILocation(line: 115, column: 32, scope: !168)
!171 = !DILocation(line: 115, column: 20, scope: !168)
!172 = !DILocation(line: 115, column: 13, scope: !168)
!173 = !DILocation(line: 89, column: 5, scope: !79, atomGroup: 3, atomRank: 1)
!174 = distinct !{!174, !175, !176}
!175 = !DILocation(line: 89, column: 5, scope: !79)
!176 = !DILocation(line: 117, column: 5, scope: !79)
!177 = !DILocation(line: 118, column: 13, scope: !79)
!178 = !DILocation(line: 118, column: 24, scope: !79)
!179 = !DILocation(line: 118, column: 12, scope: !79)
!180 = !DILocation(line: 118, column: 5, scope: !79)
!181 = !DILocation(line: 119, column: 1, scope: !79, atomGroup: 25, atomRank: 1)
!182 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 11, type: !183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!183 = !DISubroutineType(types: !184)
!184 = !{!78, !78, !16, !185}
!185 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !17, line: 18, baseType: !186)
!186 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
