; ModuleID = '/src/src/sys/bpe.c'
source_filename = "/src/src/sys/bpe.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Bpe_Decode(ptr noundef %0, ptr noundef writeonly captures(address_is_null, ret: address, provenance) %1, ptr noundef writeonly captures(address_is_null) %2) local_unnamed_addr #0 !dbg !18 {
  %4 = alloca [256 x i8], align 16, !DIAssignID !47
    #dbg_assign(i1 poison, !28, !DIExpression(), !47, ptr %4, !DIExpression(), !48)
  %5 = alloca [256 x i8], align 16, !DIAssignID !49
    #dbg_assign(i1 poison, !32, !DIExpression(), !49, ptr %5, !DIExpression(), !48)
  %6 = alloca [256 x i8], align 16, !DIAssignID !50
    #dbg_assign(i1 poison, !33, !DIExpression(), !50, ptr %6, !DIExpression(), !48)
    #dbg_value(ptr %0, !25, !DIExpression(), !48)
    #dbg_value(ptr %1, !26, !DIExpression(), !48)
    #dbg_value(ptr %2, !27, !DIExpression(), !48)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !51
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !52
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !53
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !54
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !55
    #dbg_value(i32 %8, !34, !DIExpression(), !48)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !56
    #dbg_value(ptr poison, !25, !DIExpression(), !48)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !57
    #dbg_value(i32 %10, !35, !DIExpression(), !48)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !58
  %12 = icmp eq ptr %2, null, !dbg !59
  br i1 %12, label %14, label %13, !dbg !61

13:                                               ; preds = %3
  store i32 %8, ptr %2, align 4, !dbg !62
  br label %14, !dbg !64

14:                                               ; preds = %13, %3
  %15 = icmp eq ptr %1, null, !dbg !65
  br i1 %15, label %16, label %18, !dbg !67

16:                                               ; preds = %14
  %17 = tail call ptr @Heap_Alloc(i32 noundef %8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !68
    #dbg_value(ptr addrspace(271) poison, !45, !DIExpression(), !48)
  br label %18

18:                                               ; preds = %14, %16
  %19 = phi ptr [ %17, %16 ], [ %1, %14 ]
    #dbg_value(ptr addrspace(271) poison, !45, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) poison, !37, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %11, !36, !DIExpression(), !48)
  %20 = ptrtoint ptr addrspace(271) %11 to i32
  %21 = zext i32 %20 to i64
  %22 = sext i32 %10 to i64
  %23 = icmp eq i32 %10, 0, !dbg !70
  br i1 %23, label %198, label %24, !dbg !71

24:                                               ; preds = %18
  %25 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !72
    #dbg_value(ptr addrspace(271) %25, !45, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %25, !37, !DIExpression(), !48)
  br label %31, !dbg !73

26:                                               ; preds = %172
    #dbg_value(ptr addrspace(271) %159, !37, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %163, !36, !DIExpression(), !48)
  %27 = ptrtoint ptr addrspace(271) %163 to i32, !dbg !75
  %28 = zext i32 %27 to i64, !dbg !75
  %29 = sub nsw i64 %28, %21, !dbg !75
  %30 = icmp eq i64 %29, %22, !dbg !76
  br i1 %30, label %198, label %31, !dbg !77

31:                                               ; preds = %24, %26
  %32 = phi ptr addrspace(271) [ %159, %26 ], [ %25, %24 ]
  %33 = phi ptr addrspace(271) [ %163, %26 ], [ %11, %24 ]
    #dbg_value(ptr addrspace(271) %32, !37, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %33, !36, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !48)
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !78
    #dbg_value(i8 %34, !41, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
    #dbg_value(i16 0, !42, !DIExpression(), !48)
  br label %42, !dbg !73

35:                                               ; preds = %42
  %36 = tail call i8 @llvm.smax.i8(i8 %34, i8 0), !dbg !79
  %37 = icmp slt i8 %34, 0, !dbg !83
  %38 = zext i8 %34 to i16, !dbg !79
  %39 = add nsw i16 %38, -127, !dbg !79
  %40 = select i1 %37, i16 %39, i16 0, !dbg !79
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !84
  br label %69, !dbg !85

42:                                               ; preds = %42, %31
  %43 = phi i64 [ 0, %31 ], [ %67, %42 ]
    #dbg_value(i64 %43, !42, !DIExpression(), !48)
  %44 = trunc i64 %43 to i8, !dbg !86
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 %43, !dbg !89
  store i8 %44, ptr %45, align 8, !dbg !90
  %46 = or disjoint i64 %43, 1, !dbg !91
    #dbg_value(i64 %46, !42, !DIExpression(), !48)
  %47 = trunc i64 %46 to i8, !dbg !92
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 %46, !dbg !89
  store i8 %47, ptr %48, align 1, !dbg !93
  %49 = or disjoint i64 %43, 2, !dbg !94
    #dbg_value(i64 %49, !42, !DIExpression(), !48)
  %50 = trunc i64 %49 to i8, !dbg !95
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 %49, !dbg !89
  store i8 %50, ptr %51, align 2, !dbg !96
  %52 = or disjoint i64 %43, 3, !dbg !97
    #dbg_value(i64 %52, !42, !DIExpression(), !48)
  %53 = trunc i64 %52 to i8, !dbg !98
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 %52, !dbg !89
  store i8 %53, ptr %54, align 1, !dbg !99
  %55 = or disjoint i64 %43, 4, !dbg !100
    #dbg_value(i64 %55, !42, !DIExpression(), !48)
  %56 = trunc i64 %55 to i8, !dbg !101
  %57 = getelementptr inbounds nuw i8, ptr %4, i64 %55, !dbg !89
  store i8 %56, ptr %57, align 4, !dbg !102
  %58 = or disjoint i64 %43, 5, !dbg !103
    #dbg_value(i64 %58, !42, !DIExpression(), !48)
  %59 = trunc i64 %58 to i8, !dbg !104
  %60 = getelementptr inbounds nuw i8, ptr %4, i64 %58, !dbg !89
  store i8 %59, ptr %60, align 1, !dbg !105
  %61 = or disjoint i64 %43, 6, !dbg !106
    #dbg_value(i64 %61, !42, !DIExpression(), !48)
  %62 = trunc i64 %61 to i8, !dbg !107
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 %61, !dbg !89
  store i8 %62, ptr %63, align 2, !dbg !108
  %64 = or disjoint i64 %43, 7, !dbg !109
    #dbg_value(i64 %64, !42, !DIExpression(), !48)
  %65 = trunc i64 %64 to i8, !dbg !110
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 %64, !dbg !89
  store i8 %65, ptr %66, align 1, !dbg !111
  %67 = add nuw nsw i64 %43, 8, !dbg !112
    #dbg_value(i64 %67, !42, !DIExpression(), !48)
  %68 = icmp eq i64 %67, 256, !dbg !113
  br i1 %68, label %35, label %42, !dbg !114, !llvm.loop !115

69:                                               ; preds = %35, %137
  %70 = phi i8 [ %145, %137 ], [ %36, %35 ]
  %71 = phi i16 [ %144, %137 ], [ %40, %35 ]
  %72 = phi ptr addrspace(271) [ %139, %137 ], [ %41, %35 ]
    #dbg_value(i16 0, !42, !DIExpression(), !48)
    #dbg_value(i16 %71, !38, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %72, !36, !DIExpression(), !48)
  %73 = add nuw i8 %70, 1, !dbg !118
  %74 = zext i8 %73 to i16, !dbg !118
  %75 = and i16 %74, 1, !dbg !119
  %76 = icmp eq i8 %70, 0, !dbg !119
  br i1 %76, label %115, label %77, !dbg !119

77:                                               ; preds = %69
  %78 = and i16 %74, 254, !dbg !118
  br label %79, !dbg !118

79:                                               ; preds = %108, %77
  %80 = phi i16 [ %71, %77 ], [ %110, %108 ]
  %81 = phi ptr addrspace(271) [ %72, %77 ], [ %109, %108 ]
  %82 = phi i16 [ 0, %77 ], [ %111, %108 ]
    #dbg_value(i16 poison, !42, !DIExpression(), !48)
    #dbg_value(i16 %80, !38, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %81, !36, !DIExpression(), !48)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1, !dbg !120
    #dbg_value(ptr addrspace(271) %83, !36, !DIExpression(), !48)
  %84 = load i8, ptr addrspace(271) %81, align 1, !dbg !123
  %85 = sext i16 %80 to i64, !dbg !124
  %86 = getelementptr inbounds i8, ptr %4, i64 %85, !dbg !124
  store i8 %84, ptr %86, align 1, !dbg !125
  %87 = sext i16 %80 to i32, !dbg !126
  %88 = zext i8 %84 to i32, !dbg !128
  %89 = icmp eq i32 %87, %88, !dbg !129
  br i1 %89, label %94, label %90, !dbg !130

90:                                               ; preds = %79
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 2, !dbg !131
    #dbg_value(ptr addrspace(271) %91, !36, !DIExpression(), !48)
  %92 = load i8, ptr addrspace(271) %83, align 1, !dbg !133
  %93 = getelementptr inbounds i8, ptr %5, i64 %85, !dbg !134
  store i8 %92, ptr %93, align 1, !dbg !135
  br label %94, !dbg !136

94:                                               ; preds = %79, %90
  %95 = phi ptr addrspace(271) [ %91, %90 ], [ %83, %79 ], !dbg !137
    #dbg_value(ptr addrspace(271) %95, !36, !DIExpression(), !48)
    #dbg_value(i16 poison, !42, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !48)
  %96 = add i16 %80, 1, !dbg !138
    #dbg_value(i16 %96, !38, !DIExpression(), !48)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1, !dbg !139
    #dbg_value(ptr addrspace(271) %97, !36, !DIExpression(), !48)
  %98 = load i8, ptr addrspace(271) %95, align 1, !dbg !140
  %99 = sext i16 %96 to i64, !dbg !124
  %100 = getelementptr inbounds i8, ptr %4, i64 %99, !dbg !124
  store i8 %98, ptr %100, align 1, !dbg !141
  %101 = sext i16 %96 to i32, !dbg !126
  %102 = zext i8 %98 to i32, !dbg !128
  %103 = icmp eq i32 %101, %102, !dbg !142
  br i1 %103, label %108, label %104, !dbg !143

104:                                              ; preds = %94
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 2, !dbg !144
    #dbg_value(ptr addrspace(271) %105, !36, !DIExpression(), !48)
  %106 = load i8, ptr addrspace(271) %97, align 1, !dbg !145
  %107 = getelementptr inbounds i8, ptr %5, i64 %99, !dbg !134
  store i8 %106, ptr %107, align 1, !dbg !146
  br label %108, !dbg !136

108:                                              ; preds = %104, %94
  %109 = phi ptr addrspace(271) [ %105, %104 ], [ %97, %94 ], !dbg !137
    #dbg_value(ptr addrspace(271) %109, !36, !DIExpression(), !48)
    #dbg_value(i16 poison, !42, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !48)
  %110 = add i16 %80, 2, !dbg !147
    #dbg_value(i16 %110, !38, !DIExpression(), !48)
  %111 = add i16 %82, 2, !dbg !148
  %112 = icmp eq i16 %111, %78, !dbg !148
  br i1 %112, label %113, label %79, !dbg !148, !llvm.loop !149

113:                                              ; preds = %108
  %114 = icmp eq i16 %75, 0, !dbg !151
  br i1 %114, label %133, label %115, !dbg !151

115:                                              ; preds = %113, %69
  %116 = phi i16 [ %71, %69 ], [ %110, %113 ]
  %117 = phi ptr addrspace(271) [ %72, %69 ], [ %109, %113 ]
  %118 = icmp ne i16 %75, 0, !dbg !130
  tail call void @llvm.assume(i1 %118), !dbg !130
    #dbg_value(i16 poison, !42, !DIExpression(), !48)
    #dbg_value(i16 %116, !38, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %117, !36, !DIExpression(), !48)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 1, !dbg !152
    #dbg_value(ptr addrspace(271) %119, !36, !DIExpression(), !48)
  %120 = load i8, ptr addrspace(271) %117, align 1, !dbg !153
  %121 = sext i16 %116 to i64, !dbg !124
  %122 = getelementptr inbounds i8, ptr %4, i64 %121, !dbg !124
  store i8 %120, ptr %122, align 1, !dbg !154
  %123 = sext i16 %116 to i32, !dbg !126
  %124 = zext i8 %120 to i32, !dbg !128
  %125 = icmp eq i32 %123, %124, !dbg !155
  br i1 %125, label %130, label %126, !dbg !156

126:                                              ; preds = %115
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 2, !dbg !157
    #dbg_value(ptr addrspace(271) %127, !36, !DIExpression(), !48)
  %128 = load i8, ptr addrspace(271) %119, align 1, !dbg !158
  %129 = getelementptr inbounds i8, ptr %5, i64 %121, !dbg !134
  store i8 %128, ptr %129, align 1, !dbg !159
  br label %130, !dbg !136

130:                                              ; preds = %126, %115
  %131 = phi ptr addrspace(271) [ %127, %126 ], [ %119, %115 ], !dbg !137
    #dbg_value(ptr addrspace(271) %131, !36, !DIExpression(), !48)
    #dbg_value(i16 poison, !42, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !48)
  %132 = add i16 %116, 1, !dbg !160
    #dbg_value(i16 %132, !38, !DIExpression(), !48)
  br label %133, !dbg !161

133:                                              ; preds = %113, %130
  %134 = phi ptr addrspace(271) [ %109, %113 ], [ %131, %130 ], !dbg !137
  %135 = phi i16 [ %110, %113 ], [ %132, %130 ], !dbg !138
  %136 = icmp eq i16 %135, 256, !dbg !161
  br i1 %136, label %147, label %137, !dbg !163

137:                                              ; preds = %133
    #dbg_value(ptr addrspace(271) %134, !36, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !48)
  %138 = load i8, ptr addrspace(271) %134, align 1, !dbg !164
    #dbg_value(i8 %138, !41, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 1, !dbg !84
    #dbg_value(i16 %135, !38, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %139, !36, !DIExpression(), !48)
  %140 = icmp slt i8 %138, 0, !dbg !165
  %141 = zext i8 %138 to i16, !dbg !166
  %142 = add nsw i16 %141, -127, !dbg !166
  %143 = select i1 %140, i16 %142, i16 0, !dbg !166
  %144 = add i16 %143, %135, !dbg !166
  %145 = tail call i8 @llvm.smax.i8(i8 %138, i8 0), !dbg !166
    #dbg_value(i16 poison, !41, !DIExpression(), !48)
    #dbg_value(i16 %144, !38, !DIExpression(), !48)
  %146 = icmp eq i16 %144, 256, !dbg !167
  br i1 %146, label %147, label %69, !dbg !169, !llvm.loop !170

147:                                              ; preds = %137, %133
  %148 = phi ptr addrspace(271) [ %139, %137 ], [ %134, %133 ]
    #dbg_value(ptr addrspace(271) %148, !36, !DIExpression(), !48)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1, !dbg !172
    #dbg_value(ptr addrspace(271) %149, !36, !DIExpression(), !48)
  %150 = load i8, ptr addrspace(271) %148, align 1, !dbg !173
  %151 = zext i8 %150 to i16, !dbg !174
    #dbg_value(i8 %150, !44, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !48)
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 2, !dbg !175
    #dbg_value(ptr addrspace(271) %152, !36, !DIExpression(), !48)
  %153 = load i8, ptr addrspace(271) %149, align 1, !dbg !176
  %154 = zext i8 %153 to i16, !dbg !176
  %155 = shl nuw i16 %151, 8, !dbg !177
  %156 = or disjoint i16 %155, %154, !dbg !178
    #dbg_value(i16 %156, !43, !DIExpression(), !48)
    #dbg_value(i16 0, !42, !DIExpression(), !48)
  br label %157, !dbg !179

157:                                              ; preds = %187, %147
  %158 = phi ptr addrspace(271) [ %179, %187 ], [ %152, %147 ]
  %159 = phi ptr addrspace(271) [ %188, %187 ], [ %32, %147 ]
  %160 = phi i16 [ %181, %187 ], [ 0, %147 ]
  %161 = phi i16 [ %182, %187 ], [ %156, %147 ]
  br label %162, !dbg !180

162:                                              ; preds = %157, %189
  %163 = phi ptr addrspace(271) [ %179, %189 ], [ %158, %157 ], !dbg !184
  %164 = phi i16 [ %195, %189 ], [ %160, %157 ], !dbg !84
  %165 = phi i16 [ %182, %189 ], [ %161, %157 ], !dbg !185
    #dbg_value(i16 %165, !43, !DIExpression(), !48)
    #dbg_value(i16 %164, !42, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %159, !37, !DIExpression(), !48)
    #dbg_value(ptr addrspace(271) %163, !36, !DIExpression(), !48)
  %166 = icmp eq i16 %164, 0, !dbg !186
  br i1 %166, label %172, label %167, !dbg !180

167:                                              ; preds = %162
  %168 = add i16 %164, -1, !dbg !187
    #dbg_value(i16 %168, !42, !DIExpression(), !48)
  %169 = sext i16 %168 to i64, !dbg !189
  %170 = getelementptr inbounds i8, ptr %6, i64 %169, !dbg !189
  %171 = load i8, ptr %170, align 1, !dbg !190
    #dbg_value(i8 %171, !38, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
  br label %178, !dbg !191

172:                                              ; preds = %162
    #dbg_value(i16 %165, !43, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !48)
  %173 = icmp eq i16 %165, 0, !dbg !192
  br i1 %173, label %26, label %174, !dbg !195

174:                                              ; preds = %172
  %175 = add i16 %165, -1, !dbg !196
    #dbg_value(i16 %175, !43, !DIExpression(), !48)
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 1, !dbg !197
    #dbg_value(ptr addrspace(271) %176, !36, !DIExpression(), !48)
  %177 = load i8, ptr addrspace(271) %163, align 1, !dbg !198
    #dbg_value(i8 %177, !38, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
  br label %178

178:                                              ; preds = %174, %167
  %179 = phi ptr addrspace(271) [ %163, %167 ], [ %176, %174 ], !dbg !84
  %180 = phi i8 [ %171, %167 ], [ %177, %174 ]
  %181 = phi i16 [ %168, %167 ], [ 0, %174 ], !dbg !84
  %182 = phi i16 [ %165, %167 ], [ %175, %174 ], !dbg !84
    #dbg_value(i16 %182, !43, !DIExpression(), !48)
    #dbg_value(i16 %181, !42, !DIExpression(), !48)
    #dbg_value(i8 %180, !38, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
    #dbg_value(ptr addrspace(271) %179, !36, !DIExpression(), !48)
  %183 = zext i8 %180 to i64, !dbg !199
  %184 = getelementptr inbounds nuw i8, ptr %4, i64 %183, !dbg !199
  %185 = load i8, ptr %184, align 1, !dbg !199
  %186 = icmp eq i8 %180, %185, !dbg !201
  br i1 %186, label %187, label %189, !dbg !202

187:                                              ; preds = %178
    #dbg_value(i8 %180, !38, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !48)
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 1, !dbg !203
    #dbg_value(ptr addrspace(271) %188, !37, !DIExpression(), !48)
  store i8 %180, ptr addrspace(271) %159, align 1, !dbg !205
  br label %157, !dbg !206

189:                                              ; preds = %178
  %190 = getelementptr inbounds nuw i8, ptr %5, i64 %183, !dbg !207
  %191 = load i8, ptr %190, align 1, !dbg !209
  %192 = add nuw i16 %181, 1, !dbg !210
    #dbg_value(i16 %192, !42, !DIExpression(), !48)
  %193 = sext i16 %181 to i64, !dbg !211
  %194 = getelementptr inbounds i8, ptr %6, i64 %193, !dbg !211
  store i8 %191, ptr %194, align 1, !dbg !212
  %195 = add i16 %181, 2, !dbg !213
    #dbg_value(i16 %195, !42, !DIExpression(), !48)
  %196 = sext i16 %192 to i64, !dbg !214
  %197 = getelementptr inbounds i8, ptr %6, i64 %196, !dbg !214
  store i8 %185, ptr %197, align 1, !dbg !215
  br label %162

198:                                              ; preds = %26, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !216
  ret ptr %19, !dbg !217
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.smax.i8(i8, i8) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/bpe.c", directory: "/src")
!2 = !{!3, !7}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !9)
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "Bpe_Decode", scope: !19, file: !19, line: 6, type: !20, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !24, keyInstructions: true)
!19 = !DIFile(filename: "src/sys/bpe.c", directory: "/src")
!20 = !DISubroutineType(types: !21)
!21 = !{!22, !22, !22, !23}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!24 = !{!25, !26, !27, !28, !32, !33, !34, !35, !36, !37, !38, !41, !42, !43, !44, !45}
!25 = !DILocalVariable(name: "src", arg: 1, scope: !18, file: !19, line: 6, type: !22)
!26 = !DILocalVariable(name: "dst", arg: 2, scope: !18, file: !19, line: 6, type: !22)
!27 = !DILocalVariable(name: "rawSize", arg: 3, scope: !18, file: !19, line: 6, type: !23)
!28 = !DILocalVariable(name: "left", scope: !18, file: !19, line: 7, type: !29)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 2048, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 256)
!32 = !DILocalVariable(name: "right", scope: !18, file: !19, line: 8, type: !29)
!33 = !DILocalVariable(name: "stack", scope: !18, file: !19, line: 9, type: !29)
!34 = !DILocalVariable(name: "size", scope: !18, file: !19, line: 10, type: !4)
!35 = !DILocalVariable(name: "packSize", scope: !18, file: !19, line: 11, type: !4)
!36 = !DILocalVariable(name: "in", scope: !18, file: !19, line: 12, type: !7)
!37 = !DILocalVariable(name: "out", scope: !18, file: !19, line: 13, type: !7)
!38 = !DILocalVariable(name: "c", scope: !18, file: !19, line: 14, type: !39)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !5, line: 15, baseType: !40)
!40 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!41 = !DILocalVariable(name: "count", scope: !18, file: !19, line: 15, type: !39)
!42 = !DILocalVariable(name: "i", scope: !18, file: !19, line: 16, type: !39)
!43 = !DILocalVariable(name: "blockSize", scope: !18, file: !19, line: 17, type: !39)
!44 = !DILocalVariable(name: "hi", scope: !18, file: !19, line: 18, type: !4)
!45 = !DILocalVariable(name: "buf", scope: !18, file: !19, line: 19, type: !46)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!47 = distinct !DIAssignID()
!48 = !DILocation(line: 0, scope: !18)
!49 = distinct !DIAssignID()
!50 = distinct !DIAssignID()
!51 = !DILocation(line: 7, column: 5, scope: !18)
!52 = !DILocation(line: 8, column: 5, scope: !18)
!53 = !DILocation(line: 9, column: 5, scope: !18)
!54 = !DILocation(line: 21, column: 13, scope: !18)
!55 = !DILocation(line: 21, column: 12, scope: !18, atomGroup: 1, atomRank: 2)
!56 = !DILocation(line: 22, column: 38, scope: !18, atomGroup: 2, atomRank: 3)
!57 = !DILocation(line: 23, column: 16, scope: !18, atomGroup: 3, atomRank: 2)
!58 = !DILocation(line: 24, column: 38, scope: !18, atomGroup: 4, atomRank: 3)
!59 = !DILocation(line: 25, column: 17, scope: !60, atomGroup: 5, atomRank: 2)
!60 = distinct !DILexicalBlock(scope: !18, file: !19, line: 25, column: 9)
!61 = !DILocation(line: 25, column: 17, scope: !60, atomGroup: 5, atomRank: 1)
!62 = !DILocation(line: 26, column: 18, scope: !63, atomGroup: 6, atomRank: 1)
!63 = distinct !DILexicalBlock(scope: !60, file: !19, line: 25, column: 23)
!64 = !DILocation(line: 27, column: 5, scope: !63)
!65 = !DILocation(line: 28, column: 13, scope: !66, atomGroup: 7, atomRank: 2)
!66 = distinct !DILexicalBlock(scope: !18, file: !19, line: 28, column: 9)
!67 = !DILocation(line: 28, column: 13, scope: !66, atomGroup: 7, atomRank: 1)
!68 = !DILocation(line: 31, column: 15, scope: !69, atomGroup: 9, atomRank: 3)
!69 = distinct !DILexicalBlock(scope: !66, file: !19, line: 30, column: 12)
!70 = !DILocation(line: 35, column: 43, scope: !18, atomGroup: 73, atomRank: 1)
!71 = !DILocation(line: 35, column: 5, scope: !18, atomGroup: 74, atomRank: 1)
!72 = !DILocation(line: 0, scope: !66)
!73 = !DILocation(line: 37, column: 9, scope: !74, atomGroup: 68, atomRank: 1)
!74 = distinct !DILexicalBlock(scope: !18, file: !19, line: 35, column: 56)
!75 = !DILocation(line: 35, column: 15, scope: !18)
!76 = !DILocation(line: 35, column: 43, scope: !18, atomGroup: 12, atomRank: 1)
!77 = !DILocation(line: 35, column: 5, scope: !18, atomGroup: 13, atomRank: 1)
!78 = !DILocation(line: 36, column: 17, scope: !74, atomGroup: 14, atomRank: 3)
!79 = !DILocation(line: 42, column: 23, scope: !80, atomGroup: 71, atomRank: 1)
!80 = distinct !DILexicalBlock(scope: !81, file: !19, line: 42, column: 17)
!81 = distinct !DILexicalBlock(scope: !82, file: !19, line: 41, column: 18)
!82 = distinct !DILexicalBlock(scope: !74, file: !19, line: 41, column: 9)
!83 = !DILocation(line: 42, column: 23, scope: !80, atomGroup: 71, atomRank: 2)
!84 = !DILocation(line: 0, scope: !74)
!85 = !DILocation(line: 41, column: 9, scope: !74)
!86 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 19, atomRank: 2)
!87 = distinct !DILexicalBlock(scope: !88, file: !19, line: 37, column: 35)
!88 = distinct !DILexicalBlock(scope: !74, file: !19, line: 37, column: 9)
!89 = !DILocation(line: 38, column: 13, scope: !87)
!90 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 19, atomRank: 1)
!91 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 20, atomRank: 2)
!92 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 75, atomRank: 2)
!93 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 75, atomRank: 1)
!94 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 76, atomRank: 2)
!95 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 79, atomRank: 2)
!96 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 79, atomRank: 1)
!97 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 80, atomRank: 2)
!98 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 83, atomRank: 2)
!99 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 83, atomRank: 1)
!100 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 84, atomRank: 2)
!101 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 87, atomRank: 2)
!102 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 87, atomRank: 1)
!103 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 88, atomRank: 2)
!104 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 91, atomRank: 2)
!105 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 91, atomRank: 1)
!106 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 92, atomRank: 2)
!107 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 95, atomRank: 2)
!108 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 95, atomRank: 1)
!109 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 96, atomRank: 2)
!110 = !DILocation(line: 38, column: 23, scope: !87, atomGroup: 99, atomRank: 2)
!111 = !DILocation(line: 38, column: 21, scope: !87, atomGroup: 99, atomRank: 1)
!112 = !DILocation(line: 37, column: 31, scope: !88, atomGroup: 100, atomRank: 2)
!113 = !DILocation(line: 37, column: 23, scope: !88, atomGroup: 101, atomRank: 1)
!114 = !DILocation(line: 37, column: 9, scope: !74, atomGroup: 102, atomRank: 1)
!115 = distinct !{!115, !116, !117}
!116 = !DILocation(line: 37, column: 9, scope: !74)
!117 = !DILocation(line: 39, column: 9, scope: !74)
!118 = !DILocation(line: 49, column: 13, scope: !81, atomGroup: 70, atomRank: 1)
!119 = !DILocation(line: 49, column: 13, scope: !81)
!120 = !DILocation(line: 50, column: 30, scope: !121, atomGroup: 32, atomRank: 2)
!121 = distinct !DILexicalBlock(scope: !122, file: !19, line: 49, column: 47)
!122 = distinct !DILexicalBlock(scope: !81, file: !19, line: 49, column: 13)
!123 = !DILocation(line: 50, column: 27, scope: !121, atomGroup: 31, atomRank: 2)
!124 = !DILocation(line: 50, column: 17, scope: !121)
!125 = !DILocation(line: 50, column: 25, scope: !121, atomGroup: 31, atomRank: 1)
!126 = !DILocation(line: 51, column: 21, scope: !127)
!127 = distinct !DILexicalBlock(scope: !121, file: !19, line: 51, column: 21)
!128 = !DILocation(line: 51, column: 26, scope: !127)
!129 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 33, atomRank: 2)
!130 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 33, atomRank: 1)
!131 = !DILocation(line: 52, column: 35, scope: !132, atomGroup: 35, atomRank: 2)
!132 = distinct !DILexicalBlock(scope: !127, file: !19, line: 51, column: 35)
!133 = !DILocation(line: 52, column: 32, scope: !132, atomGroup: 34, atomRank: 2)
!134 = !DILocation(line: 52, column: 21, scope: !132)
!135 = !DILocation(line: 52, column: 30, scope: !132, atomGroup: 34, atomRank: 1)
!136 = !DILocation(line: 53, column: 17, scope: !132)
!137 = !DILocation(line: 0, scope: !121)
!138 = !DILocation(line: 49, column: 43, scope: !122, atomGroup: 37, atomRank: 2)
!139 = !DILocation(line: 50, column: 30, scope: !121, atomGroup: 112, atomRank: 2)
!140 = !DILocation(line: 50, column: 27, scope: !121, atomGroup: 113, atomRank: 2)
!141 = !DILocation(line: 50, column: 25, scope: !121, atomGroup: 113, atomRank: 1)
!142 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 114, atomRank: 2)
!143 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 114, atomRank: 1)
!144 = !DILocation(line: 52, column: 35, scope: !132, atomGroup: 115, atomRank: 2)
!145 = !DILocation(line: 52, column: 32, scope: !132, atomGroup: 116, atomRank: 2)
!146 = !DILocation(line: 52, column: 30, scope: !132, atomGroup: 116, atomRank: 1)
!147 = !DILocation(line: 49, column: 43, scope: !122, atomGroup: 118, atomRank: 2)
!148 = !DILocation(line: 49, column: 13, scope: !81, atomGroup: 120, atomRank: 1)
!149 = distinct !{!149, !119, !150}
!150 = !DILocation(line: 54, column: 13, scope: !81)
!151 = !DILocation(line: 51, column: 23, scope: !127)
!152 = !DILocation(line: 50, column: 30, scope: !121, atomGroup: 103, atomRank: 2)
!153 = !DILocation(line: 50, column: 27, scope: !121, atomGroup: 104, atomRank: 2)
!154 = !DILocation(line: 50, column: 25, scope: !121, atomGroup: 104, atomRank: 1)
!155 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 105, atomRank: 2)
!156 = !DILocation(line: 51, column: 23, scope: !127, atomGroup: 105, atomRank: 1)
!157 = !DILocation(line: 52, column: 35, scope: !132, atomGroup: 106, atomRank: 2)
!158 = !DILocation(line: 52, column: 32, scope: !132, atomGroup: 107, atomRank: 2)
!159 = !DILocation(line: 52, column: 30, scope: !132, atomGroup: 107, atomRank: 1)
!160 = !DILocation(line: 49, column: 43, scope: !122, atomGroup: 109, atomRank: 2)
!161 = !DILocation(line: 55, column: 19, scope: !162, atomGroup: 39, atomRank: 2)
!162 = distinct !DILexicalBlock(scope: !81, file: !19, line: 55, column: 17)
!163 = !DILocation(line: 55, column: 19, scope: !162, atomGroup: 39, atomRank: 1)
!164 = !DILocation(line: 58, column: 21, scope: !81, atomGroup: 41, atomRank: 3)
!165 = !DILocation(line: 42, column: 23, scope: !80, atomGroup: 23, atomRank: 2)
!166 = !DILocation(line: 42, column: 23, scope: !80, atomGroup: 23, atomRank: 1)
!167 = !DILocation(line: 46, column: 19, scope: !168, atomGroup: 26, atomRank: 2)
!168 = distinct !DILexicalBlock(scope: !81, file: !19, line: 46, column: 17)
!169 = !DILocation(line: 46, column: 19, scope: !168, atomGroup: 26, atomRank: 1)
!170 = distinct !{!170, !85, !171}
!171 = !DILocation(line: 59, column: 9, scope: !74)
!172 = !DILocation(line: 60, column: 17, scope: !74, atomGroup: 45, atomRank: 2)
!173 = !DILocation(line: 60, column: 14, scope: !74, atomGroup: 44, atomRank: 3)
!174 = !DILocation(line: 60, column: 14, scope: !74, atomGroup: 44, atomRank: 2)
!175 = !DILocation(line: 61, column: 24, scope: !74, atomGroup: 47, atomRank: 2)
!176 = !DILocation(line: 61, column: 21, scope: !74)
!177 = !DILocation(line: 61, column: 33, scope: !74)
!178 = !DILocation(line: 61, column: 27, scope: !74, atomGroup: 46, atomRank: 3)
!179 = !DILocation(line: 63, column: 9, scope: !74)
!180 = !DILocation(line: 64, column: 19, scope: !181, atomGroup: 49, atomRank: 1)
!181 = distinct !DILexicalBlock(scope: !182, file: !19, line: 64, column: 17)
!182 = distinct !DILexicalBlock(scope: !183, file: !19, line: 63, column: 18)
!183 = distinct !DILexicalBlock(scope: !74, file: !19, line: 63, column: 9)
!184 = !DILocation(line: 61, column: 24, scope: !74, atomGroup: 47, atomRank: 1)
!185 = !DILocation(line: 61, column: 19, scope: !74, atomGroup: 46, atomRank: 1)
!186 = !DILocation(line: 64, column: 19, scope: !181, atomGroup: 49, atomRank: 2)
!187 = !DILocation(line: 65, column: 27, scope: !188, atomGroup: 51, atomRank: 2)
!188 = distinct !DILexicalBlock(scope: !181, file: !19, line: 64, column: 25)
!189 = !DILocation(line: 65, column: 21, scope: !188)
!190 = !DILocation(line: 65, column: 21, scope: !188, atomGroup: 50, atomRank: 3)
!191 = !DILocation(line: 66, column: 13, scope: !188)
!192 = !DILocation(line: 67, column: 33, scope: !193, atomGroup: 53, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !194, file: !19, line: 67, column: 21)
!194 = distinct !DILexicalBlock(scope: !181, file: !19, line: 66, column: 20)
!195 = !DILocation(line: 67, column: 33, scope: !193, atomGroup: 53, atomRank: 1)
!196 = !DILocation(line: 67, column: 30, scope: !193, atomGroup: 52, atomRank: 2)
!197 = !DILocation(line: 70, column: 24, scope: !194, atomGroup: 56, atomRank: 2)
!198 = !DILocation(line: 70, column: 21, scope: !194, atomGroup: 55, atomRank: 3)
!199 = !DILocation(line: 72, column: 22, scope: !200)
!200 = distinct !DILexicalBlock(scope: !182, file: !19, line: 72, column: 17)
!201 = !DILocation(line: 72, column: 19, scope: !200, atomGroup: 57, atomRank: 2)
!202 = !DILocation(line: 72, column: 19, scope: !200, atomGroup: 57, atomRank: 1)
!203 = !DILocation(line: 73, column: 21, scope: !204, atomGroup: 59, atomRank: 2)
!204 = distinct !DILexicalBlock(scope: !200, file: !19, line: 72, column: 31)
!205 = !DILocation(line: 73, column: 24, scope: !204, atomGroup: 58, atomRank: 1)
!206 = !DILocation(line: 74, column: 13, scope: !204)
!207 = !DILocation(line: 75, column: 30, scope: !208)
!208 = distinct !DILexicalBlock(scope: !200, file: !19, line: 74, column: 20)
!209 = !DILocation(line: 75, column: 30, scope: !208, atomGroup: 60, atomRank: 2)
!210 = !DILocation(line: 75, column: 24, scope: !208, atomGroup: 61, atomRank: 2)
!211 = !DILocation(line: 75, column: 17, scope: !208)
!212 = !DILocation(line: 75, column: 28, scope: !208, atomGroup: 60, atomRank: 1)
!213 = !DILocation(line: 76, column: 24, scope: !208, atomGroup: 63, atomRank: 2)
!214 = !DILocation(line: 76, column: 17, scope: !208)
!215 = !DILocation(line: 76, column: 28, scope: !208, atomGroup: 62, atomRank: 1)
!216 = !DILocation(line: 81, column: 1, scope: !18)
!217 = !DILocation(line: 80, column: 5, scope: !18, atomGroup: 66, atomRank: 1)
!218 = !DISubprogram(name: "Heap_Alloc", scope: !219, file: !219, line: 23, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!220 = !DISubroutineType(types: !221)
!221 = !{!22, !4, !222, !4, !4}
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !223)
!223 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
