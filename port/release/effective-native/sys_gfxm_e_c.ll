; ModuleID = '/src/src/sys/gfxm_e_c.c'
source_filename = "/src/src/sys/gfxm_e_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @MdlTex_RebaseChain(i32 noundef %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !39 {
    #dbg_value(i32 %0, !45, !DIExpression(), !57)
    #dbg_value(ptr %1, !46, !DIExpression(), !57)
    #dbg_value(i32 %2, !47, !DIExpression(), !57)
    #dbg_value(i32 %3, !48, !DIExpression(), !57)
    #dbg_value(i32 %4, !49, !DIExpression(), !57)
    #dbg_value(i32 %5, !50, !DIExpression(), !57)
    #dbg_value(i32 %6, !51, !DIExpression(), !57)
    #dbg_value(i32 %7, !52, !DIExpression(), !57)
  %9 = icmp eq i32 %0, 0, !dbg !58
  %10 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !60
  br i1 %9, label %63, label %11, !dbg !61

11:                                               ; preds = %8, %31
  %12 = phi i32 [ %32, %31 ], [ %6, %8 ]
  %13 = phi i32 [ %33, %31 ], [ %7, %8 ]
  %14 = phi ptr addrspace(271) [ %34, %31 ], [ %10, %8 ], !dbg !62
    #dbg_value(ptr addrspace(271) %14, !53, !DIExpression(), !57)
    #dbg_value(i32 %13, !52, !DIExpression(), !57)
    #dbg_value(i32 %12, !51, !DIExpression(), !57)
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !64
  switch i32 %15, label %31 [
    i32 1879048192, label %16
    i32 1812299776, label %21
  ], !dbg !66

16:                                               ; preds = %11
  %17 = sub i32 %2, %12
  %18 = sub i32 %3, %13
  %19 = shl i32 %5, 5
  %20 = shl i32 %18, 5
  br label %35, !dbg !67

21:                                               ; preds = %11
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !68
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !68
  %24 = and i32 %23, 16383, !dbg !73
  %25 = tail call i32 @llvm.umin.i32(i32 %24, i32 %12), !dbg !74
    #dbg_value(i32 %25, !51, !DIExpression(), !57)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !75
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !75
  %28 = lshr i32 %27, 5, !dbg !77
  %29 = and i32 %28, 16383, !dbg !78
  %30 = tail call i32 @llvm.umin.i32(i32 %29, i32 %13), !dbg !79
  br label %31, !dbg !79

31:                                               ; preds = %21, %11
  %32 = phi i32 [ %12, %11 ], [ %25, %21 ]
  %33 = phi i32 [ %13, %11 ], [ %30, %21 ]
    #dbg_value(i32 %33, !52, !DIExpression(), !57)
    #dbg_value(i32 %32, !51, !DIExpression(), !57)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !80
    #dbg_value(ptr addrspace(271) %34, !53, !DIExpression(), !57)
  br label %11, !dbg !81, !llvm.loop !82

35:                                               ; preds = %16, %61
  %36 = phi ptr addrspace(271) [ %62, %61 ], [ %10, %16 ], !dbg !85
    #dbg_value(ptr addrspace(271) %36, !53, !DIExpression(), !57)
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !86
  switch i32 %37, label %61 [
    i32 1879048192, label %147
    i32 1812299776, label %38
  ], !dbg !88

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 20, !dbg !89
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !89
  %41 = and i32 %40, 16383, !dbg !93
  %42 = add i32 %17, %41, !dbg !94
    #dbg_value(i32 %42, !56, !DIExpression(), !57)
  %43 = and i32 %40, -16384, !dbg !95
  %44 = or i32 %42, %43, !dbg !96
  store i32 %44, ptr addrspace(271) %39, align 4, !dbg !97
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 24, !dbg !98
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !98
    #dbg_value(!DIArgList(i32 %18, i32 %46), !56, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 5, DW_OP_shr, DW_OP_constu, 16383, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !57)
  %47 = and i32 %46, -524257, !dbg !99
  %48 = and i32 %46, 524256, !dbg !100
  %49 = add i32 %48, %20, !dbg !100
  %50 = or i32 %49, %47, !dbg !101
  store i32 %50, ptr addrspace(271) %45, align 4, !dbg !102
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 40, !dbg !103
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !103
    #dbg_value(!DIArgList(i32 %52, i32 %5), !56, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 5, DW_OP_shr, DW_OP_constu, 16383, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !57)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 36, !dbg !104
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !104
  %55 = and i32 %54, -16384, !dbg !105
  %56 = or i32 %55, %4, !dbg !106
  store i32 %56, ptr addrspace(271) %53, align 4, !dbg !107
  %57 = and i32 %52, -524257, !dbg !108
  %58 = and i32 %52, 524256, !dbg !109
  %59 = add i32 %58, %19, !dbg !109
  %60 = or i32 %59, %57, !dbg !110
  store i32 %60, ptr addrspace(271) %51, align 4, !dbg !111
  br label %61, !dbg !112

61:                                               ; preds = %35, %38
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !113
    #dbg_value(ptr addrspace(271) %62, !53, !DIExpression(), !57)
  br label %35, !dbg !114, !llvm.loop !115

63:                                               ; preds = %8, %102
  %64 = phi i32 [ %92, %102 ], [ %6, %8 ]
  %65 = phi i32 [ %93, %102 ], [ %7, %8 ]
  %66 = phi ptr addrspace(271) [ %104, %102 ], [ %10, %8 ], !dbg !117
    #dbg_value(ptr addrspace(271) %66, !55, !DIExpression(), !57)
    #dbg_value(i32 %65, !52, !DIExpression(), !57)
    #dbg_value(i32 %64, !51, !DIExpression(), !57)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !119
  %68 = load i16, ptr addrspace(271) %67, align 4, !dbg !119
  %69 = icmp eq i16 %68, 0, !dbg !123
  br i1 %69, label %91, label %70, !dbg !124

70:                                               ; preds = %63
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 96, !dbg !125
    #dbg_value(ptr addrspace(271) %71, !53, !DIExpression(), !57)
  br label %72, !dbg !127

72:                                               ; preds = %87, %70
  %73 = phi i32 [ %64, %70 ], [ %88, %87 ]
  %74 = phi i32 [ %65, %70 ], [ %89, %87 ]
  %75 = phi ptr addrspace(271) [ %71, %70 ], [ %90, %87 ], !dbg !128
    #dbg_value(ptr addrspace(271) %75, !53, !DIExpression(), !57)
    #dbg_value(i32 %74, !52, !DIExpression(), !57)
    #dbg_value(i32 %73, !51, !DIExpression(), !57)
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !129
  switch i32 %76, label %87 [
    i32 1879048192, label %91
    i32 1812299776, label %77
  ], !dbg !131

77:                                               ; preds = %72
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 20, !dbg !132
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !132
  %80 = and i32 %79, 16383, !dbg !137
  %81 = tail call i32 @llvm.umin.i32(i32 %80, i32 %73), !dbg !138
    #dbg_value(i32 %81, !51, !DIExpression(), !57)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 24, !dbg !139
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !139
  %84 = lshr i32 %83, 5, !dbg !141
  %85 = and i32 %84, 16383, !dbg !142
  %86 = tail call i32 @llvm.umin.i32(i32 %85, i32 %74), !dbg !143
  br label %87, !dbg !143

87:                                               ; preds = %77, %72
  %88 = phi i32 [ %73, %72 ], [ %81, %77 ]
  %89 = phi i32 [ %74, %72 ], [ %86, %77 ]
    #dbg_value(i32 %89, !52, !DIExpression(), !57)
    #dbg_value(i32 %88, !51, !DIExpression(), !57)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !144
    #dbg_value(ptr addrspace(271) %90, !53, !DIExpression(), !57)
  br label %72, !dbg !145, !llvm.loop !146

91:                                               ; preds = %72, %63
  %92 = phi i32 [ %64, %63 ], [ %73, %72 ]
  %93 = phi i32 [ %65, %63 ], [ %74, %72 ]
    #dbg_value(i32 %93, !52, !DIExpression(), !57)
    #dbg_value(i32 %92, !51, !DIExpression(), !57)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 6, !dbg !149
  %95 = load i16, ptr addrspace(271) %94, align 2, !dbg !149
  %96 = icmp eq i16 %95, 0, !dbg !151
  br i1 %96, label %102, label %97, !dbg !152

97:                                               ; preds = %91
  %98 = sub i32 %2, %92
  %99 = sub i32 %3, %93
  %100 = shl i32 %5, 5
  %101 = shl i32 %99, 5
  br label %105, !dbg !153

102:                                              ; preds = %91
  %103 = load i32, ptr addrspace(271) %66, align 4, !dbg !154
  %104 = getelementptr inbounds i8, ptr addrspace(271) %66, i32 %103, !dbg !155
    #dbg_value(ptr addrspace(271) %104, !55, !DIExpression(), !57)
  br label %63, !dbg !156, !llvm.loop !157

105:                                              ; preds = %97, %144
  %106 = phi ptr addrspace(271) [ %146, %144 ], [ %10, %97 ], !dbg !117
    #dbg_value(ptr addrspace(271) %106, !55, !DIExpression(), !57)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 8, !dbg !160
  %108 = load i16, ptr addrspace(271) %107, align 4, !dbg !160
  %109 = icmp eq i16 %108, 0, !dbg !164
  br i1 %109, label %140, label %110, !dbg !165

110:                                              ; preds = %105
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 96, !dbg !166
    #dbg_value(ptr addrspace(271) %111, !53, !DIExpression(), !57)
  br label %112, !dbg !168

112:                                              ; preds = %138, %110
  %113 = phi ptr addrspace(271) [ %111, %110 ], [ %139, %138 ], !dbg !169
    #dbg_value(ptr addrspace(271) %113, !53, !DIExpression(), !57)
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !170
  switch i32 %114, label %138 [
    i32 1879048192, label %140
    i32 1812299776, label %115
  ], !dbg !172

115:                                              ; preds = %112
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 20, !dbg !173
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !173
  %118 = and i32 %117, 16383, !dbg !177
  %119 = add i32 %98, %118, !dbg !178
    #dbg_value(i32 %119, !56, !DIExpression(), !57)
  %120 = and i32 %117, -16384, !dbg !179
  %121 = or i32 %119, %120, !dbg !180
  store i32 %121, ptr addrspace(271) %116, align 4, !dbg !181
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 24, !dbg !182
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !182
    #dbg_value(!DIArgList(i32 %99, i32 %123), !56, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 5, DW_OP_shr, DW_OP_constu, 16383, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !57)
  %124 = and i32 %123, -524257, !dbg !183
  %125 = and i32 %123, 524256, !dbg !184
  %126 = add i32 %125, %101, !dbg !184
  %127 = or i32 %126, %124, !dbg !185
  store i32 %127, ptr addrspace(271) %122, align 4, !dbg !186
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 40, !dbg !187
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !187
    #dbg_value(!DIArgList(i32 %129, i32 %5), !56, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 5, DW_OP_shr, DW_OP_constu, 16383, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !57)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 36, !dbg !188
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !188
  %132 = and i32 %131, -16384, !dbg !189
  %133 = or i32 %132, %4, !dbg !190
  store i32 %133, ptr addrspace(271) %130, align 4, !dbg !191
  %134 = and i32 %129, -524257, !dbg !192
  %135 = and i32 %129, 524256, !dbg !193
  %136 = add i32 %135, %100, !dbg !193
  %137 = or i32 %136, %134, !dbg !194
  store i32 %137, ptr addrspace(271) %128, align 4, !dbg !195
  br label %138, !dbg !196

138:                                              ; preds = %112, %115
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 4, !dbg !197
    #dbg_value(ptr addrspace(271) %139, !53, !DIExpression(), !57)
  br label %112, !dbg !198, !llvm.loop !199

140:                                              ; preds = %112, %105
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 6, !dbg !202
  %142 = load i16, ptr addrspace(271) %141, align 2, !dbg !202
  %143 = icmp eq i16 %142, 0, !dbg !204
  br i1 %143, label %144, label %147, !dbg !205

144:                                              ; preds = %140
  %145 = load i32, ptr addrspace(271) %106, align 4, !dbg !206
  %146 = getelementptr inbounds i8, ptr addrspace(271) %106, i32 %145, !dbg !207
    #dbg_value(ptr addrspace(271) %146, !55, !DIExpression(), !57)
  br label %105, !dbg !208, !llvm.loop !209

147:                                              ; preds = %35, %140
  ret void, !dbg !211
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!31, !32, !33, !34, !35, !36, !37}
!llvm.ident = !{!38}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_e_c.c", directory: "/src")
!2 = !{!3, !30}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlMesh", file: !5, line: 60, baseType: !6)
!5 = !DIFile(filename: "include/sys/gfxm_e.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlMesh", file: !5, line: 52, size: 800, elements: !7)
!7 = !{!8, !12, !15, !16, !17, !18, !24}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !6, file: !5, line: 53, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !6, file: !5, line: 54, baseType: !13, size: 16, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !14)
!14 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !6, file: !5, line: 55, baseType: !13, size: 16, offset: 48)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !6, file: !5, line: 56, baseType: !13, size: 16, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !6, file: !5, line: 57, baseType: !13, size: 16, offset: 80)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !6, file: !5, line: 58, baseType: !19, size: 672, offset: 96)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 672, elements: !22)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 84)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !6, file: !5, line: 59, baseType: !25, size: 32, offset: 768)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 32, elements: !28)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !27)
!27 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!28 = !{!29}
!29 = !DISubrange(count: 1)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!31 = !{i32 7, !"Dwarf Version", i32 4}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = !{i32 1, !"wchar_size", i32 2}
!34 = !{i32 8, !"PIC Level", i32 2}
!35 = !{i32 7, !"uwtable", i32 2}
!36 = !{i32 1, !"MaxTLSAlign", i32 65536}
!37 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!38 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!39 = distinct !DISubprogram(name: "MdlTex_RebaseChain", scope: !40, file: !40, line: 25, type: !41, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !44, keyInstructions: true)
!40 = !DIFile(filename: "src/sys/gfxm_e_c.c", directory: "/src")
!41 = !DISubroutineType(types: !42)
!42 = !{null, !9, !43, !9, !9, !9, !9, !26, !26}
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !55, !56}
!45 = !DILocalVariable(name: "single", arg: 1, scope: !39, file: !40, line: 25, type: !9)
!46 = !DILocalVariable(name: "chain", arg: 2, scope: !39, file: !40, line: 25, type: !43)
!47 = !DILocalVariable(name: "tbp", arg: 3, scope: !39, file: !40, line: 25, type: !9)
!48 = !DILocalVariable(name: "cbp", arg: 4, scope: !39, file: !40, line: 25, type: !9)
!49 = !DILocalVariable(name: "tbp2", arg: 5, scope: !39, file: !40, line: 25, type: !9)
!50 = !DILocalVariable(name: "cbp2", arg: 6, scope: !39, file: !40, line: 25, type: !9)
!51 = !DILocalVariable(name: "minTbp", arg: 7, scope: !39, file: !40, line: 25, type: !26)
!52 = !DILocalVariable(name: "minCbp", arg: 8, scope: !39, file: !40, line: 25, type: !26)
!53 = !DILocalVariable(name: "p", scope: !39, file: !40, line: 26, type: !54)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!55 = !DILocalVariable(name: "mesh", scope: !39, file: !40, line: 27, type: !3)
!56 = !DILocalVariable(name: "v", scope: !39, file: !40, line: 28, type: !26)
!57 = !DILocation(line: 0, scope: !39)
!58 = !DILocation(line: 30, column: 16, scope: !59, atomGroup: 1, atomRank: 2)
!59 = distinct !DILexicalBlock(scope: !39, file: !40, line: 30, column: 9)
!60 = !DILocation(line: 0, scope: !59)
!61 = !DILocation(line: 30, column: 16, scope: !59, atomGroup: 1, atomRank: 1)
!62 = !DILocation(line: 31, scope: !63, atomGroup: 2, atomRank: 1)
!63 = distinct !DILexicalBlock(scope: !59, file: !40, line: 30, column: 22)
!64 = !DILocation(line: 31, column: 25, scope: !65)
!65 = distinct !DILexicalBlock(scope: !63, file: !40, line: 31, column: 9)
!66 = !DILocation(line: 31, column: 9, scope: !63, atomGroup: 4, atomRank: 1)
!67 = !DILocation(line: 41, column: 9, scope: !63)
!68 = !DILocation(line: 33, column: 22, scope: !69)
!69 = distinct !DILexicalBlock(scope: !70, file: !40, line: 33, column: 21)
!70 = distinct !DILexicalBlock(scope: !71, file: !40, line: 32, column: 35)
!71 = distinct !DILexicalBlock(scope: !72, file: !40, line: 32, column: 17)
!72 = distinct !DILexicalBlock(scope: !65, file: !40, line: 31, column: 48)
!73 = !DILocation(line: 33, column: 27, scope: !69)
!74 = !DILocation(line: 33, column: 37, scope: !69, atomGroup: 6, atomRank: 1)
!75 = !DILocation(line: 36, column: 23, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !40, line: 36, column: 21)
!77 = !DILocation(line: 36, column: 28, scope: !76)
!78 = !DILocation(line: 36, column: 34, scope: !76)
!79 = !DILocation(line: 36, column: 44, scope: !76, atomGroup: 8, atomRank: 1)
!80 = !DILocation(line: 31, column: 44, scope: !65, atomGroup: 10, atomRank: 2)
!81 = !DILocation(line: 31, column: 9, scope: !65)
!82 = distinct !{!82, !83, !84}
!83 = !DILocation(line: 31, column: 9, scope: !63)
!84 = !DILocation(line: 40, column: 9, scope: !63)
!85 = !DILocation(line: 41, scope: !63, atomGroup: 12, atomRank: 1)
!86 = !DILocation(line: 41, column: 25, scope: !87)
!87 = distinct !DILexicalBlock(scope: !63, file: !40, line: 41, column: 9)
!88 = !DILocation(line: 41, column: 9, scope: !63, atomGroup: 14, atomRank: 1)
!89 = !DILocation(line: 43, column: 22, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !40, line: 42, column: 35)
!91 = distinct !DILexicalBlock(scope: !92, file: !40, line: 42, column: 17)
!92 = distinct !DILexicalBlock(scope: !87, file: !40, line: 41, column: 48)
!93 = !DILocation(line: 43, column: 27, scope: !90)
!94 = !DILocation(line: 43, column: 46, scope: !90, atomGroup: 16, atomRank: 2)
!95 = !DILocation(line: 44, column: 30, scope: !90)
!96 = !DILocation(line: 44, column: 41, scope: !90, atomGroup: 17, atomRank: 2)
!97 = !DILocation(line: 44, column: 22, scope: !90, atomGroup: 17, atomRank: 1)
!98 = !DILocation(line: 45, column: 23, scope: !90)
!99 = !DILocation(line: 46, column: 30, scope: !90)
!100 = !DILocation(line: 46, column: 49, scope: !90)
!101 = !DILocation(line: 46, column: 44, scope: !90, atomGroup: 19, atomRank: 2)
!102 = !DILocation(line: 46, column: 22, scope: !90, atomGroup: 19, atomRank: 1)
!103 = !DILocation(line: 47, column: 23, scope: !90)
!104 = !DILocation(line: 48, column: 25, scope: !90)
!105 = !DILocation(line: 48, column: 30, scope: !90)
!106 = !DILocation(line: 48, column: 41, scope: !90, atomGroup: 21, atomRank: 2)
!107 = !DILocation(line: 48, column: 22, scope: !90, atomGroup: 21, atomRank: 1)
!108 = !DILocation(line: 49, column: 32, scope: !90)
!109 = !DILocation(line: 49, column: 51, scope: !90)
!110 = !DILocation(line: 49, column: 46, scope: !90, atomGroup: 22, atomRank: 2)
!111 = !DILocation(line: 49, column: 23, scope: !90, atomGroup: 22, atomRank: 1)
!112 = !DILocation(line: 50, column: 13, scope: !90)
!113 = !DILocation(line: 41, column: 44, scope: !87, atomGroup: 23, atomRank: 2)
!114 = !DILocation(line: 41, column: 9, scope: !87)
!115 = distinct !{!115, !67, !116}
!116 = !DILocation(line: 51, column: 9, scope: !63)
!117 = !DILocation(line: 0, scope: !118)
!118 = distinct !DILexicalBlock(scope: !59, file: !40, line: 52, column: 12)
!119 = !DILocation(line: 55, column: 23, scope: !120)
!120 = distinct !DILexicalBlock(scope: !121, file: !40, line: 55, column: 17)
!121 = distinct !DILexicalBlock(scope: !122, file: !40, line: 54, column: 18)
!122 = distinct !DILexicalBlock(scope: !118, file: !40, line: 54, column: 9)
!123 = !DILocation(line: 55, column: 31, scope: !120, atomGroup: 26, atomRank: 2)
!124 = !DILocation(line: 55, column: 31, scope: !120, atomGroup: 26, atomRank: 1)
!125 = !DILocation(line: 56, column: 32, scope: !126)
!126 = distinct !DILexicalBlock(scope: !120, file: !40, line: 55, column: 37)
!127 = !DILocation(line: 56, column: 22, scope: !126)
!128 = !DILocation(line: 56, scope: !126, atomGroup: 27, atomRank: 1)
!129 = !DILocation(line: 56, column: 37, scope: !130)
!130 = distinct !DILexicalBlock(scope: !126, file: !40, line: 56, column: 17)
!131 = !DILocation(line: 56, column: 17, scope: !126, atomGroup: 29, atomRank: 1)
!132 = !DILocation(line: 58, column: 30, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !40, line: 58, column: 29)
!134 = distinct !DILexicalBlock(scope: !135, file: !40, line: 57, column: 43)
!135 = distinct !DILexicalBlock(scope: !136, file: !40, line: 57, column: 25)
!136 = distinct !DILexicalBlock(scope: !130, file: !40, line: 56, column: 60)
!137 = !DILocation(line: 58, column: 35, scope: !133)
!138 = !DILocation(line: 58, column: 45, scope: !133, atomGroup: 31, atomRank: 1)
!139 = !DILocation(line: 61, column: 31, scope: !140)
!140 = distinct !DILexicalBlock(scope: !134, file: !40, line: 61, column: 29)
!141 = !DILocation(line: 61, column: 36, scope: !140)
!142 = !DILocation(line: 61, column: 42, scope: !140)
!143 = !DILocation(line: 61, column: 52, scope: !140, atomGroup: 33, atomRank: 1)
!144 = !DILocation(line: 56, column: 56, scope: !130, atomGroup: 35, atomRank: 2)
!145 = !DILocation(line: 56, column: 17, scope: !130)
!146 = distinct !{!146, !147, !148}
!147 = !DILocation(line: 56, column: 17, scope: !126)
!148 = !DILocation(line: 65, column: 17, scope: !126)
!149 = !DILocation(line: 67, column: 23, scope: !150)
!150 = distinct !DILexicalBlock(scope: !121, file: !40, line: 67, column: 17)
!151 = !DILocation(line: 67, column: 28, scope: !150, atomGroup: 37, atomRank: 2)
!152 = !DILocation(line: 67, column: 28, scope: !150, atomGroup: 37, atomRank: 1)
!153 = !DILocation(line: 73, column: 9, scope: !118)
!154 = !DILocation(line: 70, column: 86, scope: !121)
!155 = !DILocation(line: 70, column: 78, scope: !121, atomGroup: 39, atomRank: 2)
!156 = !DILocation(line: 54, column: 9, scope: !122, atomGroup: 40, atomRank: 1)
!157 = distinct !{!157, !158, !159}
!158 = !DILocation(line: 54, column: 9, scope: !118)
!159 = !DILocation(line: 71, column: 9, scope: !118)
!160 = !DILocation(line: 74, column: 23, scope: !161)
!161 = distinct !DILexicalBlock(scope: !162, file: !40, line: 74, column: 17)
!162 = distinct !DILexicalBlock(scope: !163, file: !40, line: 73, column: 18)
!163 = distinct !DILexicalBlock(scope: !118, file: !40, line: 73, column: 9)
!164 = !DILocation(line: 74, column: 31, scope: !161, atomGroup: 42, atomRank: 2)
!165 = !DILocation(line: 74, column: 31, scope: !161, atomGroup: 42, atomRank: 1)
!166 = !DILocation(line: 75, column: 32, scope: !167)
!167 = distinct !DILexicalBlock(scope: !161, file: !40, line: 74, column: 37)
!168 = !DILocation(line: 75, column: 22, scope: !167)
!169 = !DILocation(line: 75, scope: !167, atomGroup: 43, atomRank: 1)
!170 = !DILocation(line: 75, column: 37, scope: !171)
!171 = distinct !DILexicalBlock(scope: !167, file: !40, line: 75, column: 17)
!172 = !DILocation(line: 75, column: 17, scope: !167, atomGroup: 45, atomRank: 1)
!173 = !DILocation(line: 77, column: 30, scope: !174)
!174 = distinct !DILexicalBlock(scope: !175, file: !40, line: 76, column: 43)
!175 = distinct !DILexicalBlock(scope: !176, file: !40, line: 76, column: 25)
!176 = distinct !DILexicalBlock(scope: !171, file: !40, line: 75, column: 60)
!177 = !DILocation(line: 77, column: 35, scope: !174)
!178 = !DILocation(line: 77, column: 54, scope: !174, atomGroup: 47, atomRank: 2)
!179 = !DILocation(line: 78, column: 38, scope: !174)
!180 = !DILocation(line: 78, column: 49, scope: !174, atomGroup: 48, atomRank: 2)
!181 = !DILocation(line: 78, column: 30, scope: !174, atomGroup: 48, atomRank: 1)
!182 = !DILocation(line: 79, column: 31, scope: !174)
!183 = !DILocation(line: 80, column: 38, scope: !174)
!184 = !DILocation(line: 80, column: 57, scope: !174)
!185 = !DILocation(line: 80, column: 52, scope: !174, atomGroup: 50, atomRank: 2)
!186 = !DILocation(line: 80, column: 30, scope: !174, atomGroup: 50, atomRank: 1)
!187 = !DILocation(line: 81, column: 31, scope: !174)
!188 = !DILocation(line: 82, column: 33, scope: !174)
!189 = !DILocation(line: 82, column: 38, scope: !174)
!190 = !DILocation(line: 82, column: 49, scope: !174, atomGroup: 52, atomRank: 2)
!191 = !DILocation(line: 82, column: 30, scope: !174, atomGroup: 52, atomRank: 1)
!192 = !DILocation(line: 83, column: 40, scope: !174)
!193 = !DILocation(line: 83, column: 59, scope: !174)
!194 = !DILocation(line: 83, column: 54, scope: !174, atomGroup: 53, atomRank: 2)
!195 = !DILocation(line: 83, column: 31, scope: !174, atomGroup: 53, atomRank: 1)
!196 = !DILocation(line: 84, column: 21, scope: !174)
!197 = !DILocation(line: 75, column: 56, scope: !171, atomGroup: 54, atomRank: 2)
!198 = !DILocation(line: 75, column: 17, scope: !171)
!199 = distinct !{!199, !200, !201}
!200 = !DILocation(line: 75, column: 17, scope: !167)
!201 = !DILocation(line: 85, column: 17, scope: !167)
!202 = !DILocation(line: 87, column: 23, scope: !203)
!203 = distinct !DILexicalBlock(scope: !162, file: !40, line: 87, column: 17)
!204 = !DILocation(line: 87, column: 28, scope: !203, atomGroup: 56, atomRank: 2)
!205 = !DILocation(line: 87, column: 28, scope: !203, atomGroup: 56, atomRank: 1)
!206 = !DILocation(line: 90, column: 86, scope: !162)
!207 = !DILocation(line: 90, column: 78, scope: !162, atomGroup: 58, atomRank: 2)
!208 = !DILocation(line: 73, column: 9, scope: !163, atomGroup: 59, atomRank: 1)
!209 = distinct !{!209, !153, !210}
!210 = !DILocation(line: 91, column: 9, scope: !118)
!211 = !DILocation(line: 93, column: 1, scope: !39, atomGroup: 60, atomRank: 1)
