; ModuleID = '/tmp/bt3/src/battle/tournament_pause_actor.c'
source_filename = "/tmp/bt3/src/battle/tournament_pause_actor.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_PauseFighterObjId(i32 noundef %0) local_unnamed_addr #0 !dbg !10 {
  %2 = alloca i32, align 4, !DIAssignID !250
    #dbg_assign(i1 poison, !248, !DIExpression(), !250, ptr %2, !DIExpression(), !251)
  %3 = alloca i32, align 4, !DIAssignID !252
    #dbg_assign(i1 poison, !249, !DIExpression(), !252, ptr %3, !DIExpression(), !251)
    #dbg_value(i32 %0, !18, !DIExpression(), !253)
    #dbg_value(i32 0, !19, !DIExpression(), !253)
  %4 = tail call i32 @BtlChar_GetCount() #3, !dbg !254
  %5 = icmp sgt i32 %4, 0, !dbg !255
  br i1 %5, label %6, label %35, !dbg !256

6:                                                ; preds = %1, %31
  %7 = phi i32 [ %32, %31 ], [ 0, %1 ]
    #dbg_value(i32 %7, !19, !DIExpression(), !253)
  %8 = call ptr @BtlChar_Get(i32 noundef %7) #3, !dbg !257
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !258
    #dbg_value(ptr addrspace(271) %9, !20, !DIExpression(), !251)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !259
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !259
  %10 = call i32 @Port_FusionConsumedActor(i32 noundef %7) #3, !dbg !260
  %11 = icmp eq i32 %10, 0, !dbg !262
  br i1 %11, label %12, label %31, !dbg !263

12:                                               ; preds = %6
  %13 = call i32 @Port_FusionControlPads(i32 noundef %7, ptr noundef nonnull %2, ptr noundef nonnull %3) #3, !dbg !264
  %14 = icmp eq i32 %13, 0, !dbg !266
  br i1 %14, label %21, label %15, !dbg !267

15:                                               ; preds = %12
  %16 = load i32, ptr %2, align 4, !dbg !268
  %17 = icmp eq i32 %0, %16, !dbg !271
  %18 = load i32, ptr %3, align 4
  %19 = icmp eq i32 %0, %18
  %20 = select i1 %17, i1 true, i1 %19, !dbg !272
  br i1 %20, label %28, label %31, !dbg !272

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !273
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !273
  %24 = icmp eq i32 %23, %0, !dbg !275
  br i1 %24, label %25, label %31, !dbg !276

25:                                               ; preds = %21
  %26 = call i32 @Port_TargetHuman(i32 noundef %7) #3, !dbg !277
  %27 = icmp eq i32 %26, 0, !dbg !278
  br i1 %27, label %31, label %28, !dbg !279

28:                                               ; preds = %25, %15
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !280
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !280
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !281
  br label %35

31:                                               ; preds = %6, %15, %21, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !281
  %32 = add nuw nsw i32 %7, 1, !dbg !282
    #dbg_value(i32 %32, !19, !DIExpression(), !253)
  %33 = call i32 @BtlChar_GetCount() #3, !dbg !254
  %34 = icmp slt i32 %32, %33, !dbg !283
  br i1 %34, label %6, label %35, !dbg !284, !llvm.loop !285

35:                                               ; preds = %31, %1, %28
  %36 = phi i32 [ %30, %28 ], [ -1, %1 ], [ -1, %31 ]
  ret i32 %36, !dbg !288
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !289 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !292 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !296 dso_local i32 @Port_FusionConsumedActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !299 dso_local i32 @Port_FusionControlPads(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !303 dso_local i32 @Port_TargetHuman(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3/src/battle/tournament_pause_actor.c", directory: "/tmp/bt3")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Port_PauseFighterObjId", scope: !11, file: !11, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/tournament_pause_actor.c", directory: "/tmp/bt3")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!18, !19, !20, !248, !249}
!18 = !DILocalVariable(name: "pad", arg: 1, scope: !10, file: !11, line: 5, type: !14)
!19 = !DILocalVariable(name: "i", scope: !10, file: !11, line: 9, type: !14)
!20 = !DILocalVariable(name: "chr", scope: !21, file: !11, line: 12, type: !23)
!21 = distinct !DILexicalBlock(scope: !22, file: !11, line: 11, column: 46)
!22 = distinct !DILexicalBlock(scope: !10, file: !11, line: 11, column: 5)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrChr", file: !25, line: 178, baseType: !26)
!25 = !DIFile(filename: "include/battle/btl_char_mgr.h", directory: "/tmp/bt3")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrChr", file: !25, line: 92, size: 45056, elements: !27)
!27 = !{!28, !29, !30, !31, !32, !57, !58, !64, !68, !69, !73, !74, !78, !79, !80, !81, !85, !86, !87, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !142, !143, !144, !145, !149, !150, !151, !152, !153, !154, !155, !158, !159, !160, !161, !162, !163, !164, !168, !170, !171, !172, !176, !177, !181, !182, !186, !194, !195, !197, !198, !202, !203, !204, !205, !206, !210, !211, !212, !213, !217, !218, !219, !220, !221, !222, !223, !227, !228, !232, !233, !234, !238, !239, !240, !247}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !26, file: !25, line: 93, baseType: !14, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !26, file: !25, line: 94, baseType: !14, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !26, file: !25, line: 95, baseType: !14, size: 32, offset: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !26, file: !25, line: 96, baseType: !14, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !26, file: !25, line: 97, baseType: !33, size: 1920, offset: 128)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrPose", file: !25, line: 73, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrPose", file: !25, line: 65, size: 1920, elements: !35)
!35 = !{!36, !42, !46, !47, !51, !52, !53}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !34, file: !25, line: 66, baseType: !37, size: 384)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 384, elements: !40)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !15, line: 20, baseType: !39)
!39 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!40 = !{!41}
!41 = !DISubrange(count: 6)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !34, file: !25, line: 67, baseType: !43, size: 128, offset: 384)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 128, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 2)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !34, file: !25, line: 68, baseType: !43, size: 128, offset: 512)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !34, file: !25, line: 69, baseType: !48, size: 640, offset: 640)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 640, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 10)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !34, file: !25, line: 70, baseType: !14, size: 32, offset: 1280)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !34, file: !25, line: 71, baseType: !14, size: 32, offset: 1312)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !34, file: !25, line: 72, baseType: !54, size: 576, offset: 1344)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 576, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 9)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "prevPose", scope: !26, file: !25, line: 98, baseType: !33, size: 1920, offset: 2048)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk1F0", scope: !26, file: !25, line: 99, baseType: !59, size: 1920, offset: 3968)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 1920, elements: !62)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !61)
!61 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!62 = !{!63}
!63 = !DISubrange(count: 240)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk2E0", scope: !26, file: !25, line: 100, baseType: !65, size: 3552, offset: 5888)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 3552, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 444)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !26, file: !25, line: 101, baseType: !14, size: 32, offset: 9440)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A0", scope: !26, file: !25, line: 102, baseType: !70, size: 192, offset: 9472)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 192, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 24)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "optBOff", scope: !26, file: !25, line: 103, baseType: !14, size: 32, offset: 9664)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk4BC", scope: !26, file: !25, line: 104, baseType: !75, size: 9312, offset: 9696)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 9312, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 1164)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !26, file: !25, line: 105, baseType: !14, size: 32, offset: 19008)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk94C", scope: !26, file: !25, line: 106, baseType: !14, size: 32, offset: 19040)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !26, file: !25, line: 107, baseType: !14, size: 32, offset: 19072)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !26, file: !25, line: 108, baseType: !82, size: 128, offset: 19104)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 128, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 16)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !26, file: !25, line: 109, baseType: !14, size: 32, offset: 19232)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "prev964", scope: !26, file: !25, line: 110, baseType: !14, size: 32, offset: 19264)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !26, file: !25, line: 111, baseType: !88, size: 64, offset: 19296)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 64, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 8)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !26, file: !25, line: 112, baseType: !14, size: 32, offset: 19360)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !26, file: !25, line: 113, baseType: !14, size: 32, offset: 19392)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "prev974", scope: !26, file: !25, line: 114, baseType: !14, size: 32, offset: 19424)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !26, file: !25, line: 115, baseType: !14, size: 32, offset: 19456)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk984", scope: !26, file: !25, line: 116, baseType: !82, size: 128, offset: 19488)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "curMember", scope: !26, file: !25, line: 117, baseType: !14, size: 32, offset: 19616)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !26, file: !25, line: 118, baseType: !14, size: 32, offset: 19648)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !26, file: !25, line: 119, baseType: !14, size: 32, offset: 19680)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk9A0", scope: !26, file: !25, line: 120, baseType: !14, size: 32, offset: 19712)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !26, file: !25, line: 121, baseType: !101, size: 6560, offset: 19744)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 6560, elements: !140)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrMember", file: !25, line: 62, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrMember", file: !25, line: 52, size: 1312, elements: !104)
!104 = !{!105, !106, !107, !108, !112, !116, !117, !118, !136}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !103, file: !25, line: 53, baseType: !14, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !103, file: !25, line: 54, baseType: !14, size: 32, offset: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !103, file: !25, line: 55, baseType: !14, size: 32, offset: 64)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !103, file: !25, line: 56, baseType: !109, size: 224, offset: 96)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 224, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 7)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !103, file: !25, line: 57, baseType: !113, size: 128, offset: 320)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 4)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !103, file: !25, line: 58, baseType: !14, size: 32, offset: 448)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !103, file: !25, line: 59, baseType: !14, size: 32, offset: 480)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !103, file: !25, line: 60, baseType: !119, size: 448, offset: 512)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrGauge", file: !25, line: 49, baseType: !120)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrGauge", file: !25, line: 34, size: 448, elements: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !120, file: !25, line: 35, baseType: !14, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !120, file: !25, line: 36, baseType: !14, size: 32, offset: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !120, file: !25, line: 37, baseType: !14, size: 32, offset: 64)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !120, file: !25, line: 38, baseType: !14, size: 32, offset: 96)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !120, file: !25, line: 39, baseType: !14, size: 32, offset: 128)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !120, file: !25, line: 40, baseType: !14, size: 32, offset: 160)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !120, file: !25, line: 41, baseType: !14, size: 32, offset: 192)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !120, file: !25, line: 42, baseType: !14, size: 32, offset: 224)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !120, file: !25, line: 43, baseType: !14, size: 32, offset: 256)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "lowHealth", scope: !120, file: !25, line: 44, baseType: !14, size: 32, offset: 288)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "lowHealthIdle", scope: !120, file: !25, line: 45, baseType: !14, size: 32, offset: 320)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !120, file: !25, line: 46, baseType: !14, size: 32, offset: 352)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !120, file: !25, line: 47, baseType: !14, size: 32, offset: 384)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !120, file: !25, line: 48, baseType: !14, size: 32, offset: 416)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !103, file: !25, line: 61, baseType: !137, size: 352, offset: 960)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 352, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 44)
!140 = !{!141}
!141 = !DISubrange(count: 5)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "nextMember", scope: !26, file: !25, line: 122, baseType: !14, size: 32, offset: 26304)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unkCDC", scope: !26, file: !25, line: 123, baseType: !70, size: 192, offset: 26336)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !26, file: !25, line: 124, baseType: !14, size: 32, offset: 26528)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF8", scope: !26, file: !25, line: 125, baseType: !146, size: 576, offset: 26560)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 576, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 72)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unkD40", scope: !26, file: !25, line: 126, baseType: !14, size: 32, offset: 27136)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unkD44", scope: !26, file: !25, line: 127, baseType: !14, size: 32, offset: 27168)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unkD48", scope: !26, file: !25, line: 128, baseType: !14, size: 32, offset: 27200)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4C", scope: !26, file: !25, line: 129, baseType: !14, size: 32, offset: 27232)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unkD50", scope: !26, file: !25, line: 130, baseType: !14, size: 32, offset: 27264)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unkD54", scope: !26, file: !25, line: 131, baseType: !14, size: 32, offset: 27296)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !26, file: !25, line: 132, baseType: !156, size: 32, offset: 27328)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !157)
!157 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unkD5C", scope: !26, file: !25, line: 133, baseType: !156, size: 32, offset: 27360)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !26, file: !25, line: 134, baseType: !88, size: 64, offset: 27392)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !26, file: !25, line: 135, baseType: !14, size: 32, offset: 27456)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !26, file: !25, line: 136, baseType: !14, size: 32, offset: 27488)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !26, file: !25, line: 137, baseType: !14, size: 32, offset: 27520)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !26, file: !25, line: 138, baseType: !14, size: 32, offset: 27552)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !26, file: !25, line: 139, baseType: !165, size: 1088, offset: 27584)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 1088, elements: !166)
!166 = !{!167}
!167 = !DISubrange(count: 136)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unkE00", scope: !26, file: !25, line: 140, baseType: !169, size: 160, offset: 28672)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 160, elements: !140)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !26, file: !25, line: 141, baseType: !14, size: 32, offset: 28832)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkE18", scope: !26, file: !25, line: 142, baseType: !14, size: 32, offset: 28864)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unkE1C", scope: !26, file: !25, line: 143, baseType: !173, size: 2208, offset: 28896)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 2208, elements: !174)
!174 = !{!175}
!175 = !DISubrange(count: 276)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unkF30", scope: !26, file: !25, line: 144, baseType: !43, size: 128, offset: 31104)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unkF40", scope: !26, file: !25, line: 145, baseType: !178, size: 896, offset: 31232)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 896, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 112)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !26, file: !25, line: 146, baseType: !14, size: 32, offset: 32128)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !26, file: !25, line: 147, baseType: !183, size: 5488, offset: 32160)
!183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 5488, elements: !184)
!184 = !{!185}
!185 = !DISubrange(count: 686)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !26, file: !25, line: 148, baseType: !187, size: 72, offset: 37648)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrBytes9", file: !25, line: 78, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrBytes9", file: !25, line: 76, size: 72, elements: !189)
!189 = !{!190}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !188, file: !25, line: 77, baseType: !191, size: 72)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !192, size: 72, elements: !55)
!192 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !15, line: 13, baseType: !193)
!193 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "prev1262", scope: !26, file: !25, line: 149, baseType: !187, size: 72, offset: 37720)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk1274", scope: !26, file: !25, line: 150, baseType: !196, size: 32, offset: 37792)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 32, elements: !114)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "injectOn", scope: !26, file: !25, line: 151, baseType: !14, size: 32, offset: 37824)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unk127C", scope: !26, file: !25, line: 152, baseType: !199, size: 672, offset: 37856)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 672, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 84)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "newChara", scope: !26, file: !25, line: 153, baseType: !14, size: 32, offset: 38528)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "newCostume", scope: !26, file: !25, line: 154, baseType: !14, size: 32, offset: 38560)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk12D8", scope: !26, file: !25, line: 155, baseType: !88, size: 64, offset: 38592)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "new20", scope: !26, file: !25, line: 156, baseType: !14, size: 32, offset: 38656)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk12E4", scope: !26, file: !25, line: 157, baseType: !207, size: 160, offset: 38688)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 160, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 20)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "fusionMember", scope: !26, file: !25, line: 158, baseType: !14, size: 32, offset: 38848)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk12FC", scope: !26, file: !25, line: 159, baseType: !14, size: 32, offset: 38880)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unk1300", scope: !26, file: !25, line: 160, baseType: !14, size: 32, offset: 38912)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk1304", scope: !26, file: !25, line: 161, baseType: !214, size: 96, offset: 38944)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 96, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 12)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "unk1310", scope: !26, file: !25, line: 162, baseType: !43, size: 128, offset: 39040)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !26, file: !25, line: 163, baseType: !14, size: 32, offset: 39168)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "freezeNext", scope: !26, file: !25, line: 164, baseType: !14, size: 32, offset: 39200)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "freezeDelay", scope: !26, file: !25, line: 165, baseType: !14, size: 32, offset: 39232)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "unk132C", scope: !26, file: !25, line: 166, baseType: !14, size: 32, offset: 39264)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk1330", scope: !26, file: !25, line: 167, baseType: !14, size: 32, offset: 39296)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk1334", scope: !26, file: !25, line: 168, baseType: !224, size: 4128, offset: 39328)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 4128, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 516)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "frameBits", scope: !26, file: !25, line: 169, baseType: !38, size: 64, offset: 43456)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "unk1540", scope: !26, file: !25, line: 170, baseType: !229, size: 640, offset: 43520)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 640, elements: !230)
!230 = !{!231}
!231 = !DISubrange(count: 80)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk1590", scope: !26, file: !25, line: 171, baseType: !14, size: 32, offset: 44160)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "unk1594", scope: !26, file: !25, line: 172, baseType: !14, size: 32, offset: 44192)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "unk1598", scope: !26, file: !25, line: 173, baseType: !235, size: 448, offset: 44224)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 448, elements: !236)
!236 = !{!237}
!237 = !DISubrange(count: 56)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "padFlagA", scope: !26, file: !25, line: 174, baseType: !14, size: 32, offset: 44672)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "unk15D4", scope: !26, file: !25, line: 175, baseType: !169, size: 160, offset: 44704)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "objTbl", scope: !26, file: !25, line: 176, baseType: !241, size: 96, offset: 44864)
!241 = !DICompositeType(tag: DW_TAG_array_type, baseType: !242, size: 96, elements: !245)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !243, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !244)
!244 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!245 = !{!246}
!246 = !DISubrange(count: 3)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "unk15F4", scope: !26, file: !25, line: 177, baseType: !214, size: 96, offset: 44960)
!248 = !DILocalVariable(name: "move", scope: !21, file: !11, line: 13, type: !16)
!249 = !DILocalVariable(name: "attack", scope: !21, file: !11, line: 13, type: !16)
!250 = distinct !DIAssignID()
!251 = !DILocation(line: 0, scope: !21)
!252 = distinct !DIAssignID()
!253 = !DILocation(line: 0, scope: !10)
!254 = !DILocation(line: 11, column: 21, scope: !22)
!255 = !DILocation(line: 11, column: 19, scope: !22, atomGroup: 18, atomRank: 1)
!256 = !DILocation(line: 11, column: 5, scope: !10, atomGroup: 19, atomRank: 1)
!257 = !DILocation(line: 12, column: 42, scope: !21, atomGroup: 4, atomRank: 3)
!258 = !DILocation(line: 12, column: 42, scope: !21, atomGroup: 4, atomRank: 2)
!259 = !DILocation(line: 13, column: 9, scope: !21)
!260 = !DILocation(line: 15, column: 13, scope: !261)
!261 = distinct !DILexicalBlock(scope: !21, file: !11, line: 15, column: 13)
!262 = !DILocation(line: 15, column: 13, scope: !261, atomGroup: 5, atomRank: 2)
!263 = !DILocation(line: 15, column: 13, scope: !261, atomGroup: 5, atomRank: 1)
!264 = !DILocation(line: 18, column: 13, scope: !265)
!265 = distinct !DILexicalBlock(scope: !21, file: !11, line: 18, column: 13)
!266 = !DILocation(line: 18, column: 13, scope: !265, atomGroup: 7, atomRank: 2)
!267 = !DILocation(line: 18, column: 13, scope: !265, atomGroup: 7, atomRank: 1)
!268 = !DILocation(line: 19, column: 24, scope: !269)
!269 = distinct !DILexicalBlock(scope: !270, file: !11, line: 19, column: 17)
!270 = distinct !DILexicalBlock(scope: !265, file: !11, line: 18, column: 56)
!271 = !DILocation(line: 19, column: 21, scope: !269, atomGroup: 8, atomRank: 2)
!272 = !DILocation(line: 19, column: 29, scope: !269, atomGroup: 8, atomRank: 1)
!273 = !DILocation(line: 22, column: 25, scope: !274)
!274 = distinct !DILexicalBlock(scope: !265, file: !11, line: 22, column: 20)
!275 = !DILocation(line: 22, column: 29, scope: !274, atomGroup: 11, atomRank: 2)
!276 = !DILocation(line: 22, column: 36, scope: !274, atomGroup: 11, atomRank: 1)
!277 = !DILocation(line: 22, column: 39, scope: !274)
!278 = !DILocation(line: 22, column: 39, scope: !274, atomGroup: 12, atomRank: 2)
!279 = !DILocation(line: 22, column: 36, scope: !274, atomGroup: 12, atomRank: 1)
!280 = !DILocation(line: 0, scope: !265)
!281 = !DILocation(line: 25, column: 5, scope: !22)
!282 = !DILocation(line: 11, column: 42, scope: !22, atomGroup: 14, atomRank: 2)
!283 = !DILocation(line: 11, column: 19, scope: !22, atomGroup: 2, atomRank: 1)
!284 = !DILocation(line: 11, column: 5, scope: !10, atomGroup: 3, atomRank: 1)
!285 = distinct !{!285, !286, !287}
!286 = !DILocation(line: 11, column: 5, scope: !10)
!287 = !DILocation(line: 25, column: 5, scope: !10)
!288 = !DILocation(line: 27, column: 1, scope: !10, atomGroup: 17, atomRank: 1)
!289 = !DISubprogram(name: "BtlChar_GetCount", scope: !11, file: !11, line: 3, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!290 = !DISubroutineType(types: !291)
!291 = !{!14}
!292 = !DISubprogram(name: "BtlChar_Get", scope: !11, file: !11, line: 4, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!293 = !DISubroutineType(types: !294)
!294 = !{!295, !14}
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!296 = !DISubprogram(name: "Port_FusionConsumedActor", scope: !11, file: !11, line: 6, type: !297, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!297 = !DISubroutineType(types: !298)
!298 = !{!16, !16}
!299 = !DISubprogram(name: "Port_FusionControlPads", scope: !11, file: !11, line: 7, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!300 = !DISubroutineType(types: !301)
!301 = !{!16, !16, !302, !302}
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!303 = !DISubprogram(name: "Port_TargetHuman", scope: !11, file: !11, line: 8, type: !297, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
