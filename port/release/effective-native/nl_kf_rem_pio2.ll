; ModuleID = '/src/port/third_party/newlib_libm/kf_rem_pio2.c'
source_filename = "/src/port/third_party/newlib_libm/kf_rem_pio2.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@init_jk = internal unnamed_addr constant [3 x i32] [i32 4, i32 7, i32 9], align 4, !dbg !0
@PIo2 = internal unnamed_addr constant [11 x float] [float 0x3FF9200000000000, float 0x3F3E000000000000, float 0x3EFB3FFFE0000000, float 0x3E74400000000000, float 0x3DD07FFFE0000000, float 0x3D69FFFFE0000000, float 0x3CF83FFFE0000000, float 0x3C59FFFFE0000000, float 0x3BF8800000000000, float 0x3B78BFFFE0000000, float 0x3AE8800000000000], align 16, !dbg !20

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 8) i32 @__kernel_rem_pio2f(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5) local_unnamed_addr #0 !dbg !37 {
  %7 = alloca [20 x i32], align 16, !DIAssignID !74
    #dbg_assign(i1 poison, !57, !DIExpression(), !74, ptr %7, !DIExpression(), !75)
  %8 = alloca [20 x float], align 16, !DIAssignID !76
    #dbg_assign(i1 poison, !69, !DIExpression(), !76, ptr %8, !DIExpression(), !75)
  %9 = alloca [20 x float], align 16, !DIAssignID !77
    #dbg_assign(i1 poison, !71, !DIExpression(), !77, ptr %9, !DIExpression(), !75)
  %10 = alloca [20 x float], align 16, !DIAssignID !78
    #dbg_assign(i1 poison, !72, !DIExpression(), !78, ptr %10, !DIExpression(), !75)
    #dbg_value(ptr %0, !44, !DIExpression(), !75)
    #dbg_value(ptr %1, !45, !DIExpression(), !75)
    #dbg_value(i32 %2, !46, !DIExpression(), !75)
    #dbg_value(i32 %3, !47, !DIExpression(), !75)
    #dbg_value(i32 %4, !48, !DIExpression(), !75)
    #dbg_value(ptr %5, !49, !DIExpression(), !75)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !79
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !80
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !80
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !80
  %11 = sext i32 %4 to i64, !dbg !81
  %12 = getelementptr inbounds i32, ptr @init_jk, i64 %11, !dbg !81
  %13 = load i32, ptr %12, align 4, !dbg !82
    #dbg_value(i32 %13, !54, !DIExpression(), !75)
    #dbg_value(i32 %13, !53, !DIExpression(), !75)
  %14 = add nsw i32 %3, -1, !dbg !83
    #dbg_value(i32 %14, !51, !DIExpression(), !75)
  %15 = add nsw i32 %2, -3, !dbg !84
  %16 = sdiv i32 %15, 8, !dbg !85
    #dbg_value(i32 %16, !52, !DIExpression(), !75)
  %17 = tail call i32 @llvm.smax.i32(i32 %16, i32 0), !dbg !86
    #dbg_value(i32 %17, !52, !DIExpression(), !75)
  %18 = add i32 %2, -8, !dbg !88
  %19 = shl nuw nsw i32 %17, 3, !dbg !89
  %20 = sub i32 %18, %19, !dbg !89
    #dbg_value(i32 %20, !65, !DIExpression(), !75)
    #dbg_value(!DIArgList(i32 %17, i32 %14), !62, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %21 = add nsw i32 %13, %14, !dbg !90
    #dbg_value(i32 %21, !64, !DIExpression(), !75)
    #dbg_value(i32 0, !61, !DIExpression(), !75)
  %22 = icmp slt i32 %21, 0, !dbg !91
  br i1 %22, label %46, label %23, !dbg !93

23:                                               ; preds = %6
  %24 = sub nsw i32 %17, %14, !dbg !94
    #dbg_value(i32 %24, !62, !DIExpression(), !75)
  %25 = add i32 %13, %3, !dbg !95
  %26 = zext i32 %25 to i64, !dbg !96
  %27 = and i64 %26, 1, !dbg !95
  %28 = icmp eq i32 %25, 1, !dbg !95
  br i1 %28, label %33, label %29, !dbg !95

29:                                               ; preds = %23
  %30 = and i64 %26, 4294967294, !dbg !95
  br label %57, !dbg !95

31:                                               ; preds = %77
  %32 = icmp eq i64 %27, 0, !dbg !97
  br i1 %32, label %46, label %33, !dbg !97

33:                                               ; preds = %31, %23
  %34 = phi i64 [ 0, %23 ], [ %81, %31 ]
  %35 = phi i32 [ %24, %23 ], [ %82, %31 ]
  %36 = icmp ne i64 %27, 0, !dbg !98
  tail call void @llvm.assume(i1 %36), !dbg !98
    #dbg_value(i32 %35, !62, !DIExpression(), !75)
    #dbg_value(i64 %34, !61, !DIExpression(), !75)
  %37 = icmp slt i32 %35, 0, !dbg !99
  br i1 %37, label %43, label %38, !dbg !100

38:                                               ; preds = %33
  %39 = zext nneg i32 %35 to i64, !dbg !101
  %40 = getelementptr inbounds nuw i32, ptr %5, i64 %39, !dbg !101
  %41 = load i32, ptr %40, align 4, !dbg !101
  %42 = sitofp i32 %41 to float, !dbg !102
  br label %43, !dbg !97

43:                                               ; preds = %38, %33
  %44 = phi float [ %42, %38 ], [ 0.000000e+00, %33 ], !dbg !103
  %45 = getelementptr inbounds nuw float, ptr %8, i64 %34, !dbg !104
  store float %44, ptr %45, align 4, !dbg !105
    #dbg_value(i64 %34, !61, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
    #dbg_value(i32 %35, !62, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  br label %46

46:                                               ; preds = %43, %31, %6
    #dbg_value(i32 0, !61, !DIExpression(), !75)
  %47 = icmp sgt i32 %3, 0
  %48 = tail call i32 @llvm.smax.i32(i32 %13, i32 0), !dbg !106
  %49 = add nuw i32 %48, 1, !dbg !106
  %50 = zext i32 %49 to i64, !dbg !107
  %51 = zext i32 %3 to i64
  %52 = and i64 %51, 1
  %53 = icmp eq i32 %3, 1
  %54 = and i64 %51, 2147483646
  %55 = icmp eq i64 %52, 0
  %56 = icmp ne i64 %52, 0
  br label %85, !dbg !106

57:                                               ; preds = %77, %29
  %58 = phi i64 [ 0, %29 ], [ %81, %77 ]
  %59 = phi i32 [ %24, %29 ], [ %82, %77 ]
  %60 = phi i64 [ 0, %29 ], [ %83, %77 ]
    #dbg_value(i32 %59, !62, !DIExpression(), !75)
    #dbg_value(i64 %58, !61, !DIExpression(), !75)
  %61 = icmp slt i32 %59, 0, !dbg !109
  br i1 %61, label %67, label %62, !dbg !98

62:                                               ; preds = %57
  %63 = zext nneg i32 %59 to i64, !dbg !101
  %64 = getelementptr inbounds nuw i32, ptr %5, i64 %63, !dbg !101
  %65 = load i32, ptr %64, align 4, !dbg !101
  %66 = sitofp i32 %65 to float, !dbg !102
  br label %67, !dbg !97

67:                                               ; preds = %57, %62
  %68 = phi float [ %66, %62 ], [ 0.000000e+00, %57 ], !dbg !110
  %69 = getelementptr inbounds nuw float, ptr %8, i64 %58, !dbg !104
  store float %68, ptr %69, align 8, !dbg !111
    #dbg_value(i64 %58, !61, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !75)
    #dbg_value(i32 %59, !62, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  %70 = icmp slt i32 %59, -1, !dbg !112
  br i1 %70, label %77, label %71, !dbg !113

71:                                               ; preds = %67
    #dbg_value(i32 %59, !62, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  %72 = sext i32 %59 to i64, !dbg !101
  %73 = getelementptr i32, ptr %5, i64 %72, !dbg !101
  %74 = getelementptr i8, ptr %73, i64 4, !dbg !101
  %75 = load i32, ptr %74, align 4, !dbg !101
  %76 = sitofp i32 %75 to float, !dbg !102
  br label %77, !dbg !97

77:                                               ; preds = %71, %67
  %78 = phi float [ %76, %71 ], [ 0.000000e+00, %67 ], !dbg !114
  %79 = getelementptr inbounds nuw float, ptr %8, i64 %58, !dbg !104
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 4, !dbg !104
  store float %78, ptr %80, align 4, !dbg !115
  %81 = add nuw nsw i64 %58, 2, !dbg !116
    #dbg_value(i64 %81, !61, !DIExpression(), !75)
  %82 = add nsw i32 %59, 2, !dbg !117
    #dbg_value(i32 %82, !62, !DIExpression(), !75)
  %83 = add i64 %60, 2, !dbg !118
  %84 = icmp eq i64 %83, %30, !dbg !118
  br i1 %84, label %31, label %57, !dbg !118, !llvm.loop !119

85:                                               ; preds = %46, %143
  %86 = phi i64 [ 0, %46 ], [ %146, %143 ]
    #dbg_value(i64 %86, !61, !DIExpression(), !75)
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
    #dbg_value(i32 0, !62, !DIExpression(), !75)
  br i1 %47, label %87, label %143, !dbg !121

87:                                               ; preds = %85
  %88 = trunc i64 %86 to i32
  %89 = add i32 %14, %88
  br i1 %53, label %131, label %104, !dbg !123

90:                                               ; preds = %143
  %91 = icmp sgt i32 %20, 0
  %92 = icmp eq i32 %20, 0
  %93 = sub nsw i32 8, %20
  %94 = sub nsw i32 7, %20
  %95 = icmp sgt i32 %3, 0
  %96 = sext i32 %13 to i64, !dbg !124
  %97 = zext nneg i32 %17 to i64, !dbg !124
  %98 = getelementptr i32, ptr %5, i64 %97
  %99 = and i64 %51, 3
  %100 = icmp ult i32 %3, 4
  %101 = and i64 %51, 2147483644
  %102 = icmp eq i64 %99, 0
  %103 = icmp ne i64 %99, 0
  br label %148, !dbg !124

104:                                              ; preds = %87, %104
  %105 = phi i64 [ %127, %104 ], [ 0, %87 ]
  %106 = phi float [ %126, %104 ], [ 0.000000e+00, %87 ]
  %107 = phi i64 [ %128, %104 ], [ 0, %87 ]
    #dbg_value(float %106, !68, !DIExpression(), !75)
    #dbg_value(i64 %105, !62, !DIExpression(), !75)
  %108 = getelementptr inbounds nuw float, ptr %0, i64 %105, !dbg !125
  %109 = load float, ptr %108, align 4, !dbg !125
  %110 = trunc nuw nsw i64 %105 to i32, !dbg !127
  %111 = sub i32 %89, %110, !dbg !127
  %112 = sext i32 %111 to i64, !dbg !128
  %113 = getelementptr inbounds float, ptr %8, i64 %112, !dbg !128
  %114 = load float, ptr %113, align 4, !dbg !128
  %115 = fmul float %109, %114, !dbg !129
  %116 = fadd float %106, %115, !dbg !130
    #dbg_value(float %116, !68, !DIExpression(), !75)
  %117 = or disjoint i64 %105, 1, !dbg !131
    #dbg_value(i64 %117, !62, !DIExpression(), !75)
  %118 = getelementptr inbounds nuw float, ptr %0, i64 %117, !dbg !125
  %119 = load float, ptr %118, align 4, !dbg !125
  %120 = trunc nuw nsw i64 %117 to i32, !dbg !127
  %121 = sub i32 %89, %120, !dbg !127
  %122 = sext i32 %121 to i64, !dbg !128
  %123 = getelementptr inbounds float, ptr %8, i64 %122, !dbg !128
  %124 = load float, ptr %123, align 4, !dbg !128
  %125 = fmul float %119, %124, !dbg !129
  %126 = fadd float %116, %125, !dbg !132
    #dbg_value(float %126, !68, !DIExpression(), !75)
  %127 = add nuw nsw i64 %105, 2, !dbg !133
    #dbg_value(i64 %127, !62, !DIExpression(), !75)
  %128 = add i64 %107, 2, !dbg !134
  %129 = icmp eq i64 %128, %54, !dbg !134
  br i1 %129, label %130, label %104, !dbg !134, !llvm.loop !135

130:                                              ; preds = %104
  br i1 %55, label %143, label %131, !dbg !123

131:                                              ; preds = %130, %87
  %132 = phi i64 [ 0, %87 ], [ %127, %130 ]
  %133 = phi float [ 0.000000e+00, %87 ], [ %126, %130 ]
  tail call void @llvm.assume(i1 %56), !dbg !137
    #dbg_value(float %133, !68, !DIExpression(), !75)
    #dbg_value(i64 %132, !62, !DIExpression(), !75)
  %134 = getelementptr inbounds nuw float, ptr %0, i64 %132, !dbg !125
  %135 = load float, ptr %134, align 4, !dbg !125
  %136 = trunc nuw nsw i64 %132 to i32, !dbg !127
  %137 = sub i32 %89, %136, !dbg !127
  %138 = sext i32 %137 to i64, !dbg !128
  %139 = getelementptr inbounds float, ptr %8, i64 %138, !dbg !128
  %140 = load float, ptr %139, align 4, !dbg !128
  %141 = fmul float %135, %140, !dbg !129
  %142 = fadd float %133, %141, !dbg !138
    #dbg_value(float %142, !68, !DIExpression(), !75)
    #dbg_value(i64 %132, !62, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  br label %143, !dbg !139

143:                                              ; preds = %131, %130, %85
  %144 = phi float [ 0.000000e+00, %85 ], [ %126, %130 ], [ %142, %131 ], !dbg !140
  %145 = getelementptr inbounds nuw float, ptr %10, i64 %86, !dbg !139
  store float %144, ptr %145, align 4, !dbg !141
  %146 = add nuw nsw i64 %86, 1, !dbg !142
    #dbg_value(i64 %146, !61, !DIExpression(), !75)
  %147 = icmp eq i64 %146, %50, !dbg !107
  br i1 %147, label %90, label %85, !dbg !143, !llvm.loop !144

148:                                              ; preds = %463, %90
  %149 = phi i32 [ %13, %90 ], [ %394, %463 ], !dbg !75
    #dbg_value(i32 %149, !50, !DIExpression(), !75)
    #dbg_label(!73, !147)
    #dbg_value(i32 0, !61, !DIExpression(), !75)
    #dbg_value(i32 %149, !62, !DIExpression(), !75)
  %150 = sext i32 %149 to i64, !dbg !148
  %151 = getelementptr inbounds float, ptr %10, i64 %150, !dbg !148
  %152 = load float, ptr %151, align 4, !dbg !149
    #dbg_value(float %152, !67, !DIExpression(), !75)
  %153 = icmp sgt i32 %149, 0, !dbg !150
  br i1 %153, label %154, label %210, !dbg !152

154:                                              ; preds = %148
  %155 = zext nneg i32 %149 to i64, !dbg !153
  %156 = and i64 %155, 1, !dbg !153
  %157 = icmp eq i32 %149, 1, !dbg !153
  br i1 %157, label %194, label %158, !dbg !153

158:                                              ; preds = %154
  %159 = and i64 %155, 2147483646, !dbg !153
  br label %160, !dbg !153

160:                                              ; preds = %160, %158
  %161 = phi i64 [ 0, %158 ], [ %188, %160 ]
  %162 = phi i64 [ %155, %158 ], [ %189, %160 ]
  %163 = phi float [ %152, %158 ], [ %187, %160 ]
  %164 = phi i64 [ 0, %158 ], [ %190, %160 ]
    #dbg_value(float %163, !67, !DIExpression(), !75)
    #dbg_value(i64 %162, !62, !DIExpression(), !75)
    #dbg_value(i64 %161, !61, !DIExpression(), !75)
  %165 = fmul float %163, 3.906250e-03, !dbg !154
  %166 = fptosi float %165 to i32, !dbg !156
  %167 = sitofp i32 %166 to float, !dbg !157
    #dbg_value(float %167, !68, !DIExpression(), !75)
  %168 = fmul float %167, 2.560000e+02, !dbg !158
  %169 = fsub float %163, %168, !dbg !159
  %170 = fptosi float %169 to i32, !dbg !160
  %171 = getelementptr inbounds nuw i32, ptr %7, i64 %161, !dbg !161
  store i32 %170, ptr %171, align 8, !dbg !162
  %172 = getelementptr float, ptr %10, i64 %162, !dbg !163
  %173 = getelementptr i8, ptr %172, i64 -4, !dbg !163
  %174 = load float, ptr %173, align 4, !dbg !163
  %175 = fadd float %174, %167, !dbg !164
    #dbg_value(float %175, !67, !DIExpression(), !75)
    #dbg_value(i64 %161, !61, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !75)
    #dbg_value(i64 %162, !62, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %176 = fmul float %175, 3.906250e-03, !dbg !165
  %177 = fptosi float %176 to i32, !dbg !166
  %178 = sitofp i32 %177 to float, !dbg !167
    #dbg_value(float %178, !68, !DIExpression(), !75)
  %179 = fmul float %178, 2.560000e+02, !dbg !158
  %180 = fsub float %175, %179, !dbg !168
  %181 = fptosi float %180 to i32, !dbg !169
  %182 = getelementptr inbounds nuw i32, ptr %7, i64 %161, !dbg !161
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 4, !dbg !161
  store i32 %181, ptr %183, align 4, !dbg !170
  %184 = getelementptr float, ptr %10, i64 %162, !dbg !163
  %185 = getelementptr i8, ptr %184, i64 -8, !dbg !163
  %186 = load float, ptr %185, align 4, !dbg !163
  %187 = fadd float %186, %178, !dbg !171
    #dbg_value(float %187, !67, !DIExpression(), !75)
  %188 = add nuw nsw i64 %161, 2, !dbg !172
    #dbg_value(i64 %188, !61, !DIExpression(), !75)
  %189 = add nsw i64 %162, -2, !dbg !173
    #dbg_value(i64 %189, !62, !DIExpression(), !75)
  %190 = add i64 %164, 2, !dbg !174
  %191 = icmp eq i64 %190, %159, !dbg !174
  br i1 %191, label %192, label %160, !dbg !174, !llvm.loop !175

192:                                              ; preds = %160
  %193 = icmp eq i64 %156, 0, !dbg !153
  br i1 %193, label %210, label %194, !dbg !153

194:                                              ; preds = %192, %154
  %195 = phi i64 [ 0, %154 ], [ %188, %192 ]
  %196 = phi i64 [ %155, %154 ], [ %189, %192 ]
  %197 = phi float [ %152, %154 ], [ %187, %192 ]
  %198 = icmp ne i64 %156, 0, !dbg !177
  tail call void @llvm.assume(i1 %198), !dbg !177
    #dbg_value(float %197, !67, !DIExpression(), !75)
    #dbg_value(i64 %196, !62, !DIExpression(), !75)
    #dbg_value(i64 %195, !61, !DIExpression(), !75)
  %199 = fmul float %197, 3.906250e-03, !dbg !178
  %200 = fptosi float %199 to i32, !dbg !179
  %201 = sitofp i32 %200 to float, !dbg !180
    #dbg_value(float %201, !68, !DIExpression(), !75)
  %202 = fmul float %201, 2.560000e+02, !dbg !158
  %203 = fsub float %197, %202, !dbg !181
  %204 = fptosi float %203 to i32, !dbg !182
  %205 = getelementptr inbounds nuw i32, ptr %7, i64 %195, !dbg !161
  store i32 %204, ptr %205, align 4, !dbg !183
  %206 = getelementptr float, ptr %10, i64 %196, !dbg !163
  %207 = getelementptr i8, ptr %206, i64 -4, !dbg !163
  %208 = load float, ptr %207, align 4, !dbg !163
  %209 = fadd float %208, %201, !dbg !184
    #dbg_value(float %209, !67, !DIExpression(), !75)
    #dbg_value(i64 %195, !61, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
    #dbg_value(i64 %196, !62, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  br label %210, !dbg !185

210:                                              ; preds = %194, %192, %148
  %211 = phi float [ %152, %148 ], [ %187, %192 ], [ %209, %194 ], !dbg !75
  %212 = fpext float %211 to double, !dbg !185
  %213 = tail call i32 @Port_scalbnf(double noundef %212, i32 noundef %20) #6, !dbg !186
  %214 = sitofp i32 %213 to float, !dbg !187
    #dbg_value(float %214, !67, !DIExpression(), !75)
  %215 = fmul float %214, 1.250000e-01, !dbg !188
  %216 = tail call float @Port_floorf(float noundef %215) #6, !dbg !189
  %217 = fmul float %216, 8.000000e+00, !dbg !190
  %218 = fsub float %214, %217, !dbg !191
    #dbg_value(float %218, !67, !DIExpression(), !75)
  %219 = fptosi float %218 to i32, !dbg !192
    #dbg_value(i32 %219, !56, !DIExpression(), !75)
  %220 = sitofp i32 %219 to float, !dbg !193
  %221 = fsub float %218, %220, !dbg !194
    #dbg_value(float %221, !67, !DIExpression(), !75)
    #dbg_value(i32 0, !66, !DIExpression(), !75)
  br i1 %91, label %222, label %231, !dbg !195

222:                                              ; preds = %210
  %223 = getelementptr i32, ptr %7, i64 %150, !dbg !197
  %224 = getelementptr i8, ptr %223, i64 -4, !dbg !197
  %225 = load i32, ptr %224, align 4, !dbg !197
  %226 = ashr i32 %225, %93, !dbg !199
    #dbg_value(i32 %226, !61, !DIExpression(), !75)
  %227 = add nsw i32 %226, %219, !dbg !200
    #dbg_value(i32 %227, !56, !DIExpression(), !75)
  %228 = shl i32 %226, %93, !dbg !201
  %229 = sub nsw i32 %225, %228, !dbg !202
  store i32 %229, ptr %224, align 4, !dbg !203
  %230 = ashr i32 %229, %94, !dbg !204
    #dbg_value(i32 %230, !66, !DIExpression(), !75)
  br label %239, !dbg !205

231:                                              ; preds = %210
  br i1 %92, label %232, label %237, !dbg !206

232:                                              ; preds = %231
  %233 = getelementptr i32, ptr %7, i64 %150, !dbg !208
  %234 = getelementptr i8, ptr %233, i64 -4, !dbg !208
  %235 = load i32, ptr %234, align 4, !dbg !208
  %236 = ashr i32 %235, 8, !dbg !209
    #dbg_value(i32 %236, !66, !DIExpression(), !75)
  br label %239, !dbg !210

237:                                              ; preds = %231
  %238 = fcmp ult float %221, 5.000000e-01, !dbg !211
  br i1 %238, label %313, label %243, !dbg !213

239:                                              ; preds = %232, %222
  %240 = phi i32 [ %227, %222 ], [ %219, %232 ], !dbg !75
  %241 = phi i32 [ %230, %222 ], [ %236, %232 ], !dbg !75
    #dbg_value(i32 %241, !66, !DIExpression(), !75)
    #dbg_value(i32 %240, !56, !DIExpression(), !75)
  %242 = icmp sgt i32 %241, 0, !dbg !214
  br i1 %242, label %243, label %313, !dbg !216

243:                                              ; preds = %237, %239
  %244 = phi i32 [ %241, %239 ], [ 2, %237 ]
  %245 = phi i32 [ %240, %239 ], [ %219, %237 ]
  %246 = add nsw i32 %245, 1, !dbg !217
    #dbg_value(i32 %246, !56, !DIExpression(), !75)
    #dbg_value(i32 0, !55, !DIExpression(), !75)
    #dbg_value(i32 0, !61, !DIExpression(), !75)
  br i1 %153, label %247, label %295, !dbg !219

247:                                              ; preds = %243
  %248 = zext nneg i32 %149 to i64, !dbg !220
  %249 = and i64 %248, 1, !dbg !222
  %250 = icmp eq i32 %149, 1, !dbg !222
  br i1 %250, label %283, label %251, !dbg !222

251:                                              ; preds = %247
  %252 = and i64 %248, 2147483646, !dbg !222
  br label %253, !dbg !222

253:                                              ; preds = %275, %251
  %254 = phi i64 [ 0, %251 ], [ %278, %275 ]
  %255 = phi i32 [ 0, %251 ], [ %277, %275 ]
  %256 = phi i64 [ 0, %251 ], [ %279, %275 ]
    #dbg_value(i64 %254, !61, !DIExpression(), !75)
    #dbg_value(i32 %255, !55, !DIExpression(), !75)
  %257 = getelementptr inbounds nuw i32, ptr %7, i64 %254, !dbg !223
  %258 = load i32, ptr %257, align 8, !dbg !225
    #dbg_value(i32 %258, !62, !DIExpression(), !75)
  %259 = icmp eq i32 %255, 0, !dbg !226
  br i1 %259, label %260, label %262, !dbg !228

260:                                              ; preds = %253
  %261 = icmp eq i32 %258, 0, !dbg !229
  br i1 %261, label %265, label %262, !dbg !232

262:                                              ; preds = %253, %260
  %263 = phi i32 [ 256, %260 ], [ 255, %253 ]
  %264 = sub nsw i32 %263, %258, !dbg !233
  store i32 %264, ptr %257, align 8, !dbg !233
  br label %265, !dbg !234

265:                                              ; preds = %262, %260
  %266 = phi i1 [ true, %260 ], [ false, %262 ], !dbg !235
    #dbg_value(i32 poison, !55, !DIExpression(), !75)
    #dbg_value(i64 %254, !61, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !75)
  %267 = getelementptr inbounds nuw i32, ptr %7, i64 %254, !dbg !223
  %268 = getelementptr inbounds nuw i8, ptr %267, i64 4, !dbg !223
  %269 = load i32, ptr %268, align 4, !dbg !236
    #dbg_value(i32 %269, !62, !DIExpression(), !75)
  br i1 %266, label %270, label %272, !dbg !237

270:                                              ; preds = %265
  %271 = icmp eq i32 %269, 0, !dbg !238
  br i1 %271, label %275, label %272, !dbg !239

272:                                              ; preds = %270, %265
  %273 = phi i32 [ 256, %270 ], [ 255, %265 ]
  %274 = sub nsw i32 %273, %269, !dbg !233
  store i32 %274, ptr %268, align 4, !dbg !233
  br label %275, !dbg !240

275:                                              ; preds = %272, %270
  %276 = phi i1 [ true, %270 ], [ false, %272 ], !dbg !235
  %277 = phi i32 [ 0, %270 ], [ 1, %272 ], !dbg !235
    #dbg_value(i32 %277, !55, !DIExpression(), !75)
  %278 = add nuw nsw i64 %254, 2, !dbg !241
    #dbg_value(i64 %278, !61, !DIExpression(), !75)
  %279 = add i64 %256, 2, !dbg !242
  %280 = icmp eq i64 %279, %252, !dbg !242
  br i1 %280, label %281, label %253, !dbg !242, !llvm.loop !243

281:                                              ; preds = %275
  %282 = icmp eq i64 %249, 0, !dbg !245
  br i1 %282, label %295, label %283, !dbg !245

283:                                              ; preds = %281, %247
  %284 = phi i64 [ 0, %247 ], [ %278, %281 ]
  %285 = phi i32 [ 0, %247 ], [ %277, %281 ]
  %286 = icmp ne i64 %249, 0, !dbg !228
  tail call void @llvm.assume(i1 %286), !dbg !228
    #dbg_value(i64 %284, !61, !DIExpression(), !75)
    #dbg_value(i32 %285, !55, !DIExpression(), !75)
  %287 = getelementptr inbounds nuw i32, ptr %7, i64 %284, !dbg !223
  %288 = load i32, ptr %287, align 4, !dbg !246
    #dbg_value(i32 %288, !62, !DIExpression(), !75)
  %289 = icmp eq i32 %285, 0, !dbg !247
  br i1 %289, label %290, label %292, !dbg !248

290:                                              ; preds = %283
  %291 = icmp eq i32 %288, 0, !dbg !249
  br i1 %291, label %295, label %292, !dbg !250

292:                                              ; preds = %290, %283
  %293 = phi i32 [ 256, %290 ], [ 255, %283 ]
  %294 = sub nsw i32 %293, %288, !dbg !233
  store i32 %294, ptr %287, align 4, !dbg !233
  br label %295, !dbg !251

295:                                              ; preds = %281, %292, %290, %243
  %296 = phi i1 [ true, %243 ], [ %276, %281 ], [ true, %290 ], [ false, %292 ], !dbg !235
  br i1 %91, label %297, label %305, !dbg !252

297:                                              ; preds = %295
  switch i32 %20, label %305 [
    i32 1, label %299
    i32 2, label %298
  ], !dbg !254

298:                                              ; preds = %297
  br label %299, !dbg !256

299:                                              ; preds = %297, %298
  %300 = phi i32 [ 63, %298 ], [ 127, %297 ]
  %301 = getelementptr i32, ptr %7, i64 %150, !dbg !258
  %302 = getelementptr i8, ptr %301, i64 -4, !dbg !258
  %303 = load i32, ptr %302, align 4, !dbg !258
  %304 = and i32 %303, %300, !dbg !258
  store i32 %304, ptr %302, align 4, !dbg !258
  br label %305, !dbg !259

305:                                              ; preds = %299, %297, %295
  %306 = icmp eq i32 %244, 2, !dbg !259
  br i1 %306, label %307, label %313, !dbg !261

307:                                              ; preds = %305
  %308 = fsub float 1.000000e+00, %221, !dbg !262
    #dbg_value(float %308, !67, !DIExpression(), !75)
  br i1 %296, label %313, label %309, !dbg !264

309:                                              ; preds = %307
  %310 = tail call i32 @Port_scalbnf(double noundef 1.000000e+00, i32 noundef %20) #6, !dbg !266
  %311 = sitofp i32 %310 to float, !dbg !266
  %312 = fsub float %308, %311, !dbg !267
    #dbg_value(float %312, !67, !DIExpression(), !75)
  br label %313, !dbg !268

313:                                              ; preds = %237, %305, %309, %307, %239
  %314 = phi i32 [ 2, %309 ], [ 2, %307 ], [ %244, %305 ], [ %241, %239 ], [ 0, %237 ]
  %315 = phi i32 [ %246, %309 ], [ %246, %307 ], [ %246, %305 ], [ %240, %239 ], [ %219, %237 ], !dbg !75
  %316 = phi float [ %312, %309 ], [ %308, %307 ], [ %221, %305 ], [ %221, %239 ], [ %221, %237 ], !dbg !75
    #dbg_value(float %316, !67, !DIExpression(), !75)
    #dbg_value(i32 %315, !56, !DIExpression(), !75)
  %317 = fcmp oeq float %316, 0.000000e+00, !dbg !269
  br i1 %317, label %318, label %475, !dbg !271

318:                                              ; preds = %313
    #dbg_value(i32 0, !62, !DIExpression(), !75)
    #dbg_value(i32 %149, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %319 = icmp sgt i32 %149, %13, !dbg !272
  br i1 %319, label %320, label %384, !dbg !275

320:                                              ; preds = %318
  %321 = sub nsw i64 %150, %96, !dbg !276
  %322 = and i64 %321, 7, !dbg !276
  %323 = sub nsw i64 %96, %150, !dbg !276
  %324 = icmp ugt i64 %323, -8, !dbg !276
  br i1 %324, label %367, label %325, !dbg !276

325:                                              ; preds = %320
  %326 = and i64 %321, -8, !dbg !276
  br label %327, !dbg !276

327:                                              ; preds = %327, %325
  %328 = phi i64 [ %150, %325 ], [ %359, %327 ]
  %329 = phi i32 [ 0, %325 ], [ %362, %327 ]
  %330 = phi i64 [ 0, %325 ], [ %363, %327 ]
    #dbg_value(i32 %329, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %331 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %332 = getelementptr i8, ptr %331, i64 -4, !dbg !277
  %333 = load i32, ptr %332, align 4, !dbg !277
  %334 = or i32 %333, %329, !dbg !278
    #dbg_value(i32 %334, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !75)
  %335 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %336 = getelementptr i8, ptr %335, i64 -8, !dbg !277
  %337 = load i32, ptr %336, align 4, !dbg !277
  %338 = or i32 %337, %334, !dbg !279
    #dbg_value(i32 %338, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !75)
  %339 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %340 = getelementptr i8, ptr %339, i64 -12, !dbg !277
  %341 = load i32, ptr %340, align 4, !dbg !277
  %342 = or i32 %341, %338, !dbg !280
    #dbg_value(i32 %342, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !75)
  %343 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %344 = getelementptr i8, ptr %343, i64 -16, !dbg !277
  %345 = load i32, ptr %344, align 4, !dbg !277
  %346 = or i32 %345, %342, !dbg !281
    #dbg_value(i32 %346, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_stack_value), !75)
  %347 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %348 = getelementptr i8, ptr %347, i64 -20, !dbg !277
  %349 = load i32, ptr %348, align 4, !dbg !277
  %350 = or i32 %349, %346, !dbg !282
    #dbg_value(i32 %350, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 6, DW_OP_minus, DW_OP_stack_value), !75)
  %351 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %352 = getelementptr i8, ptr %351, i64 -24, !dbg !277
  %353 = load i32, ptr %352, align 4, !dbg !277
  %354 = or i32 %353, %350, !dbg !283
    #dbg_value(i32 %354, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 6, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_stack_value), !75)
  %355 = getelementptr i32, ptr %7, i64 %328, !dbg !277
  %356 = getelementptr i8, ptr %355, i64 -28, !dbg !277
  %357 = load i32, ptr %356, align 4, !dbg !277
  %358 = or i32 %357, %354, !dbg !284
    #dbg_value(i32 %358, !62, !DIExpression(), !75)
    #dbg_value(i64 %328, !61, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %359 = add nsw i64 %328, -8, !dbg !285
    #dbg_value(i64 %359, !61, !DIExpression(), !75)
  %360 = getelementptr inbounds i32, ptr %7, i64 %359, !dbg !277
  %361 = load i32, ptr %360, align 4, !dbg !277
  %362 = or i32 %361, %358, !dbg !286
    #dbg_value(i32 %362, !62, !DIExpression(), !75)
    #dbg_value(i64 %359, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %363 = add i64 %330, 8, !dbg !287
  %364 = icmp eq i64 %363, %326, !dbg !287
  br i1 %364, label %365, label %327, !dbg !287, !llvm.loop !288

365:                                              ; preds = %327
  %366 = icmp eq i64 %322, 0, !dbg !276
  br i1 %366, label %381, label %367, !dbg !276

367:                                              ; preds = %365, %320
  %368 = phi i64 [ %150, %320 ], [ %359, %365 ]
  %369 = phi i32 [ 0, %320 ], [ %362, %365 ]
  %370 = icmp ne i64 %322, 0, !dbg !290
  tail call void @llvm.assume(i1 %370), !dbg !290
  br label %371, !dbg !290

371:                                              ; preds = %371, %367
  %372 = phi i64 [ %375, %371 ], [ %368, %367 ]
  %373 = phi i32 [ %378, %371 ], [ %369, %367 ]
  %374 = phi i64 [ %379, %371 ], [ 0, %367 ]
    #dbg_value(i32 %373, !62, !DIExpression(), !75)
    #dbg_value(i64 %372, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %375 = add nsw i64 %372, -1, !dbg !291
    #dbg_value(i64 %375, !61, !DIExpression(), !75)
  %376 = getelementptr inbounds i32, ptr %7, i64 %375, !dbg !277
  %377 = load i32, ptr %376, align 4, !dbg !277
  %378 = or i32 %377, %373, !dbg !292
    #dbg_value(i32 %378, !62, !DIExpression(), !75)
    #dbg_value(i64 %375, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %379 = add i64 %374, 1, !dbg !293
  %380 = icmp eq i64 %379, %322, !dbg !293
  br i1 %380, label %381, label %371, !dbg !293, !llvm.loop !294

381:                                              ; preds = %371, %365
  %382 = phi i32 [ %362, %365 ], [ %378, %371 ], !dbg !278
  %383 = icmp eq i32 %382, 0, !dbg !296
  br i1 %383, label %384, label %467, !dbg !298

384:                                              ; preds = %318, %381
  br label %385, !dbg !299

385:                                              ; preds = %384, %385
  %386 = phi i64 [ %391, %385 ], [ 1, %384 ], !dbg !301
    #dbg_value(i64 %386, !63, !DIExpression(), !75)
  %387 = sub nsw i64 %96, %386, !dbg !302
  %388 = getelementptr inbounds i32, ptr %7, i64 %387, !dbg !304
  %389 = load i32, ptr %388, align 4, !dbg !304
  %390 = icmp eq i32 %389, 0, !dbg !305
  %391 = add nuw nsw i64 %386, 1, !dbg !306
    #dbg_value(i64 %391, !63, !DIExpression(), !75)
  br i1 %390, label %385, label %392, !dbg !307, !llvm.loop !308

392:                                              ; preds = %385
  %393 = trunc nuw nsw i64 %386 to i32
  %394 = add nsw i32 %149, %393
  %395 = sext i32 %394 to i64, !dbg !310
  br label %396, !dbg !310

396:                                              ; preds = %392, %463
  %397 = phi i64 [ %150, %392 ], [ %398, %463 ]
  %398 = add nsw i64 %397, 1, !dbg !311
  %399 = getelementptr i32, ptr %98, i64 %398, !dbg !312
  %400 = load i32, ptr %399, align 4, !dbg !315
  %401 = sitofp i32 %400 to float, !dbg !316
  %402 = trunc nsw i64 %397 to i32, !dbg !317
  %403 = add i32 %3, %402, !dbg !317
  %404 = sext i32 %403 to i64, !dbg !318
  %405 = getelementptr inbounds float, ptr %8, i64 %404, !dbg !318
  store float %401, ptr %405, align 4, !dbg !319
    #dbg_value(i32 0, !62, !DIExpression(), !75)
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
  br i1 %95, label %406, label %463, !dbg !320

406:                                              ; preds = %396
  br i1 %100, label %446, label %407, !dbg !321

407:                                              ; preds = %406, %407
  %408 = phi i64 [ %442, %407 ], [ 0, %406 ]
  %409 = phi float [ %441, %407 ], [ 0.000000e+00, %406 ]
  %410 = phi i64 [ %443, %407 ], [ 0, %406 ]
    #dbg_value(float %409, !68, !DIExpression(), !75)
    #dbg_value(i64 %408, !62, !DIExpression(), !75)
  %411 = getelementptr inbounds nuw float, ptr %0, i64 %408, !dbg !322
  %412 = load float, ptr %411, align 4, !dbg !322
  %413 = sub nsw i64 %404, %408, !dbg !324
  %414 = getelementptr inbounds float, ptr %8, i64 %413, !dbg !325
  %415 = load float, ptr %414, align 4, !dbg !325
  %416 = fmul float %412, %415, !dbg !326
  %417 = fadd float %409, %416, !dbg !327
    #dbg_value(float %417, !68, !DIExpression(), !75)
  %418 = or disjoint i64 %408, 1, !dbg !328
    #dbg_value(i64 %418, !62, !DIExpression(), !75)
  %419 = getelementptr inbounds nuw float, ptr %0, i64 %418, !dbg !322
  %420 = load float, ptr %419, align 4, !dbg !322
  %421 = sub nsw i64 %404, %418, !dbg !324
  %422 = getelementptr inbounds float, ptr %8, i64 %421, !dbg !325
  %423 = load float, ptr %422, align 4, !dbg !325
  %424 = fmul float %420, %423, !dbg !326
  %425 = fadd float %417, %424, !dbg !329
    #dbg_value(float %425, !68, !DIExpression(), !75)
  %426 = or disjoint i64 %408, 2, !dbg !330
    #dbg_value(i64 %426, !62, !DIExpression(), !75)
  %427 = getelementptr inbounds nuw float, ptr %0, i64 %426, !dbg !322
  %428 = load float, ptr %427, align 4, !dbg !322
  %429 = sub nsw i64 %404, %426, !dbg !324
  %430 = getelementptr inbounds float, ptr %8, i64 %429, !dbg !325
  %431 = load float, ptr %430, align 4, !dbg !325
  %432 = fmul float %428, %431, !dbg !326
  %433 = fadd float %425, %432, !dbg !331
    #dbg_value(float %433, !68, !DIExpression(), !75)
  %434 = or disjoint i64 %408, 3, !dbg !332
    #dbg_value(i64 %434, !62, !DIExpression(), !75)
  %435 = getelementptr inbounds nuw float, ptr %0, i64 %434, !dbg !322
  %436 = load float, ptr %435, align 4, !dbg !322
  %437 = sub nsw i64 %404, %434, !dbg !324
  %438 = getelementptr inbounds float, ptr %8, i64 %437, !dbg !325
  %439 = load float, ptr %438, align 4, !dbg !325
  %440 = fmul float %436, %439, !dbg !326
  %441 = fadd float %433, %440, !dbg !333
    #dbg_value(float %441, !68, !DIExpression(), !75)
  %442 = add nuw nsw i64 %408, 4, !dbg !334
    #dbg_value(i64 %442, !62, !DIExpression(), !75)
  %443 = add i64 %410, 4, !dbg !335
  %444 = icmp eq i64 %443, %101, !dbg !335
  br i1 %444, label %445, label %407, !dbg !335, !llvm.loop !336

445:                                              ; preds = %407
  br i1 %102, label %463, label %446, !dbg !321

446:                                              ; preds = %445, %406
  %447 = phi i64 [ 0, %406 ], [ %442, %445 ]
  %448 = phi float [ 0.000000e+00, %406 ], [ %441, %445 ]
  tail call void @llvm.assume(i1 %103), !dbg !338
  br label %449, !dbg !338

449:                                              ; preds = %449, %446
  %450 = phi i64 [ %460, %449 ], [ %447, %446 ]
  %451 = phi float [ %459, %449 ], [ %448, %446 ]
  %452 = phi i64 [ %461, %449 ], [ 0, %446 ]
    #dbg_value(float %451, !68, !DIExpression(), !75)
    #dbg_value(i64 %450, !62, !DIExpression(), !75)
  %453 = getelementptr inbounds nuw float, ptr %0, i64 %450, !dbg !322
  %454 = load float, ptr %453, align 4, !dbg !322
  %455 = sub nsw i64 %404, %450, !dbg !324
  %456 = getelementptr inbounds float, ptr %8, i64 %455, !dbg !325
  %457 = load float, ptr %456, align 4, !dbg !325
  %458 = fmul float %454, %457, !dbg !326
  %459 = fadd float %451, %458, !dbg !339
    #dbg_value(float %459, !68, !DIExpression(), !75)
  %460 = add nuw nsw i64 %450, 1, !dbg !340
    #dbg_value(i64 %460, !62, !DIExpression(), !75)
  %461 = add i64 %452, 1, !dbg !341
  %462 = icmp eq i64 %461, %99, !dbg !341
  br i1 %462, label %463, label %449, !dbg !341, !llvm.loop !342

463:                                              ; preds = %445, %449, %396
  %464 = phi float [ 0.000000e+00, %396 ], [ %441, %445 ], [ %459, %449 ], !dbg !343
  %465 = getelementptr inbounds float, ptr %10, i64 %398, !dbg !344
  store float %464, ptr %465, align 4, !dbg !345
    #dbg_value(i64 %398, !61, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  %466 = icmp slt i64 %398, %395, !dbg !346
  br i1 %466, label %396, label %148, !dbg !347, !llvm.loop !348

467:                                              ; preds = %381, %467
  %468 = phi i64 [ %471, %467 ], [ %150, %381 ]
  %469 = phi i32 [ %470, %467 ], [ %20, %381 ]
  %470 = add nsw i32 %469, -8, !dbg !351
  %471 = add nsw i64 %468, -1, !dbg !351
    #dbg_value(i32 %470, !65, !DIExpression(), !75)
    #dbg_value(i64 %471, !50, !DIExpression(), !75)
  %472 = getelementptr inbounds i32, ptr %7, i64 %471, !dbg !354
  %473 = load i32, ptr %472, align 4, !dbg !354
  %474 = icmp eq i32 %473, 0, !dbg !355
  br i1 %474, label %467, label %496, !dbg !356

475:                                              ; preds = %313
  %476 = fpext float %316 to double, !dbg !357
  %477 = sub nsw i32 0, %20, !dbg !359
  %478 = tail call i32 @Port_scalbnf(double noundef %476, i32 noundef %477) #6, !dbg !360
  %479 = sitofp i32 %478 to float, !dbg !361
    #dbg_value(float %479, !67, !DIExpression(), !75)
  %480 = icmp sgt i32 %478, 255, !dbg !362
  br i1 %480, label %481, label %493, !dbg !364

481:                                              ; preds = %475
  %482 = fmul float %479, 3.906250e-03, !dbg !365
  %483 = fptosi float %482 to i32, !dbg !367
  %484 = sitofp i32 %483 to float, !dbg !368
    #dbg_value(float %484, !68, !DIExpression(), !75)
  %485 = fmul float %484, 2.560000e+02, !dbg !369
  %486 = fsub float %479, %485, !dbg !370
  %487 = fptosi float %486 to i32, !dbg !371
  %488 = getelementptr inbounds i32, ptr %7, i64 %150, !dbg !372
  store i32 %487, ptr %488, align 4, !dbg !373
  %489 = add nsw i32 %149, 1, !dbg !374
    #dbg_value(i32 %489, !50, !DIExpression(), !75)
  %490 = add nsw i32 %20, 8, !dbg !375
    #dbg_value(i32 %490, !65, !DIExpression(), !75)
  %491 = sext i32 %489 to i64, !dbg !376
  %492 = getelementptr inbounds i32, ptr %7, i64 %491, !dbg !376
  store i32 %483, ptr %492, align 4, !dbg !377
  br label %498, !dbg !378

493:                                              ; preds = %475
  %494 = fptosi float %479 to i32, !dbg !379
  %495 = getelementptr inbounds i32, ptr %7, i64 %150, !dbg !380
  store i32 %494, ptr %495, align 4, !dbg !381
  br label %498

496:                                              ; preds = %467
  %497 = trunc nsw i64 %471 to i32, !dbg !382
  br label %498, !dbg !382

498:                                              ; preds = %496, %481, %493
  %499 = phi i32 [ %149, %493 ], [ %489, %481 ], [ %497, %496 ], !dbg !75
  %500 = phi i32 [ %20, %493 ], [ %490, %481 ], [ %470, %496 ], !dbg !75
    #dbg_value(i32 %500, !65, !DIExpression(), !75)
    #dbg_value(i32 %499, !50, !DIExpression(), !75)
  %501 = tail call i32 @Port_scalbnf(double noundef 1.000000e+00, i32 noundef %500) #6, !dbg !382
    #dbg_value(float poison, !68, !DIExpression(), !75)
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  %502 = icmp sgt i32 %499, -1, !dbg !383
  br i1 %502, label %503, label %614, !dbg !385

503:                                              ; preds = %498
  %504 = sitofp i32 %501 to float, !dbg !386
    #dbg_value(float %504, !68, !DIExpression(), !75)
  %505 = zext nneg i32 %499 to i64, !dbg !387
  %506 = and i64 %505, 1, !dbg !387
  %507 = icmp eq i64 %506, 0, !dbg !387
  br i1 %507, label %508, label %516, !dbg !387

508:                                              ; preds = %503
    #dbg_value(float %504, !68, !DIExpression(), !75)
    #dbg_value(i64 %505, !61, !DIExpression(), !75)
  %509 = getelementptr inbounds nuw i32, ptr %7, i64 %505, !dbg !388
  %510 = load i32, ptr %509, align 4, !dbg !388
  %511 = sitofp i32 %510 to float, !dbg !390
  %512 = fmul float %504, %511, !dbg !391
  %513 = getelementptr inbounds nuw float, ptr %10, i64 %505, !dbg !392
  store float %512, ptr %513, align 4, !dbg !393
  %514 = fmul float %504, 3.906250e-03, !dbg !394
    #dbg_value(float %514, !68, !DIExpression(), !75)
  %515 = add nsw i64 %505, -1, !dbg !395
    #dbg_value(i64 %515, !61, !DIExpression(), !75)
  br label %516, !dbg !387

516:                                              ; preds = %508, %503
  %517 = phi i64 [ %505, %503 ], [ %515, %508 ]
  %518 = phi float [ %504, %503 ], [ %514, %508 ]
  %519 = icmp eq i32 %499, 0, !dbg !387
  br i1 %519, label %520, label %522, !dbg !387

520:                                              ; preds = %522, %516
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  %521 = zext nneg i32 %499 to i64, !dbg !396
  br label %540, !dbg !396

522:                                              ; preds = %516, %522
  %523 = phi i64 [ %538, %522 ], [ %517, %516 ]
  %524 = phi float [ %537, %522 ], [ %518, %516 ]
    #dbg_value(float %524, !68, !DIExpression(), !75)
    #dbg_value(i64 %523, !61, !DIExpression(), !75)
  %525 = getelementptr inbounds nuw i32, ptr %7, i64 %523, !dbg !388
  %526 = load i32, ptr %525, align 4, !dbg !388
  %527 = sitofp i32 %526 to float, !dbg !390
  %528 = fmul float %524, %527, !dbg !397
  %529 = getelementptr inbounds nuw float, ptr %10, i64 %523, !dbg !392
  store float %528, ptr %529, align 4, !dbg !398
  %530 = fmul float %524, 3.906250e-03, !dbg !399
    #dbg_value(float %530, !68, !DIExpression(), !75)
  %531 = add nsw i64 %523, -1, !dbg !400
    #dbg_value(i64 %531, !61, !DIExpression(), !75)
  %532 = getelementptr inbounds nuw i32, ptr %7, i64 %531, !dbg !388
  %533 = load i32, ptr %532, align 4, !dbg !388
  %534 = sitofp i32 %533 to float, !dbg !390
  %535 = fmul float %530, %534, !dbg !401
  %536 = getelementptr inbounds nuw float, ptr %10, i64 %531, !dbg !392
  store float %535, ptr %536, align 4, !dbg !402
  %537 = fmul float %530, 3.906250e-03, !dbg !403
    #dbg_value(float %537, !68, !DIExpression(), !75)
  %538 = add nsw i64 %523, -2, !dbg !404
    #dbg_value(i64 %538, !61, !DIExpression(), !75)
  %539 = icmp eq i64 %531, 0, !dbg !405
  br i1 %539, label %520, label %522, !dbg !406, !llvm.loop !407

540:                                              ; preds = %520, %608
  %541 = phi i64 [ %521, %520 ], [ %612, %608 ]
    #dbg_value(i64 %541, !61, !DIExpression(), !75)
  %542 = trunc i64 %541 to i32, !dbg !409
  %543 = sub i32 %499, %542, !dbg !409
  %544 = freeze i32 %543, !dbg !409
  %545 = tail call i32 @llvm.smin.i32(i32 %13, i32 %544), !dbg !409
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
    #dbg_value(i32 0, !63, !DIExpression(), !75)
  %546 = icmp slt i32 %545, 0, !dbg !412
  br i1 %546, label %608, label %547, !dbg !412

547:                                              ; preds = %540
  %548 = add nuw i32 %545, 1, !dbg !409
  %549 = zext i32 %548 to i64, !dbg !414
  %550 = getelementptr float, ptr %10, i64 %541, !dbg !409
  %551 = and i64 %549, 3, !dbg !409
  %552 = icmp ult i32 %545, 3, !dbg !409
  br i1 %552, label %591, label %553, !dbg !409

553:                                              ; preds = %547
  %554 = and i64 %549, 4294967292, !dbg !409
  br label %555, !dbg !409

555:                                              ; preds = %555, %553
  %556 = phi i64 [ 0, %553 ], [ %586, %555 ]
  %557 = phi float [ 0.000000e+00, %553 ], [ %585, %555 ]
  %558 = phi i64 [ 0, %553 ], [ %587, %555 ]
    #dbg_value(float %557, !68, !DIExpression(), !75)
    #dbg_value(i64 %556, !63, !DIExpression(), !75)
  %559 = getelementptr inbounds nuw float, ptr @PIo2, i64 %556, !dbg !415
  %560 = load float, ptr %559, align 16, !dbg !415
  %561 = getelementptr float, ptr %550, i64 %556, !dbg !416
  %562 = load float, ptr %561, align 4, !dbg !416
  %563 = fmul float %560, %562, !dbg !417
  %564 = fadd float %557, %563, !dbg !418
    #dbg_value(float %564, !68, !DIExpression(), !75)
  %565 = or disjoint i64 %556, 1, !dbg !419
    #dbg_value(i64 %565, !63, !DIExpression(), !75)
  %566 = getelementptr inbounds nuw float, ptr @PIo2, i64 %565, !dbg !415
  %567 = load float, ptr %566, align 4, !dbg !415
  %568 = getelementptr float, ptr %550, i64 %565, !dbg !416
  %569 = load float, ptr %568, align 4, !dbg !416
  %570 = fmul float %567, %569, !dbg !417
  %571 = fadd float %564, %570, !dbg !420
    #dbg_value(float %571, !68, !DIExpression(), !75)
  %572 = or disjoint i64 %556, 2, !dbg !421
    #dbg_value(i64 %572, !63, !DIExpression(), !75)
  %573 = getelementptr inbounds nuw float, ptr @PIo2, i64 %572, !dbg !415
  %574 = load float, ptr %573, align 8, !dbg !415
  %575 = getelementptr float, ptr %550, i64 %572, !dbg !416
  %576 = load float, ptr %575, align 4, !dbg !416
  %577 = fmul float %574, %576, !dbg !417
  %578 = fadd float %571, %577, !dbg !422
    #dbg_value(float %578, !68, !DIExpression(), !75)
  %579 = or disjoint i64 %556, 3, !dbg !423
    #dbg_value(i64 %579, !63, !DIExpression(), !75)
  %580 = getelementptr inbounds nuw float, ptr @PIo2, i64 %579, !dbg !415
  %581 = load float, ptr %580, align 4, !dbg !415
  %582 = getelementptr float, ptr %550, i64 %579, !dbg !416
  %583 = load float, ptr %582, align 4, !dbg !416
  %584 = fmul float %581, %583, !dbg !417
  %585 = fadd float %578, %584, !dbg !424
    #dbg_value(float %585, !68, !DIExpression(), !75)
  %586 = add nuw nsw i64 %556, 4, !dbg !425
    #dbg_value(i64 %586, !63, !DIExpression(), !75)
  %587 = add i64 %558, 4, !dbg !426
  %588 = icmp eq i64 %587, %554, !dbg !426
  br i1 %588, label %589, label %555, !dbg !426, !llvm.loop !427

589:                                              ; preds = %555
  %590 = icmp eq i64 %551, 0, !dbg !429
  br i1 %590, label %608, label %591, !dbg !429

591:                                              ; preds = %589, %547
  %592 = phi i64 [ 0, %547 ], [ %586, %589 ]
  %593 = phi float [ 0.000000e+00, %547 ], [ %585, %589 ]
  %594 = icmp ne i64 %551, 0, !dbg !414
  tail call void @llvm.assume(i1 %594), !dbg !414
  br label %595, !dbg !414

595:                                              ; preds = %595, %591
  %596 = phi i64 [ %592, %591 ], [ %605, %595 ]
  %597 = phi float [ %593, %591 ], [ %604, %595 ]
  %598 = phi i64 [ 0, %591 ], [ %606, %595 ]
    #dbg_value(float %597, !68, !DIExpression(), !75)
    #dbg_value(i64 %596, !63, !DIExpression(), !75)
  %599 = getelementptr inbounds nuw float, ptr @PIo2, i64 %596, !dbg !415
  %600 = load float, ptr %599, align 4, !dbg !415
  %601 = getelementptr float, ptr %550, i64 %596, !dbg !416
  %602 = load float, ptr %601, align 4, !dbg !416
  %603 = fmul float %600, %602, !dbg !417
  %604 = fadd float %597, %603, !dbg !430
    #dbg_value(float %604, !68, !DIExpression(), !75)
  %605 = add nuw nsw i64 %596, 1, !dbg !431
    #dbg_value(i64 %605, !63, !DIExpression(), !75)
  %606 = add i64 %598, 1, !dbg !432
  %607 = icmp eq i64 %606, %551, !dbg !432
  br i1 %607, label %608, label %595, !dbg !432, !llvm.loop !433

608:                                              ; preds = %589, %595, %540
  %609 = phi float [ 0.000000e+00, %540 ], [ %585, %589 ], [ %604, %595 ], !dbg !434
  %610 = sext i32 %544 to i64, !dbg !435
  %611 = getelementptr inbounds float, ptr %9, i64 %610, !dbg !435
  store float %609, ptr %611, align 4, !dbg !436
  %612 = add nsw i64 %541, -1, !dbg !437
    #dbg_value(i64 %612, !61, !DIExpression(), !75)
  %613 = icmp sgt i64 %541, 0, !dbg !438
  br i1 %613, label %540, label %614, !dbg !439, !llvm.loop !440

614:                                              ; preds = %608, %498
  switch i32 %4, label %893 [
    i32 0, label %636
    i32 1, label %699
    i32 2, label %699
    i32 3, label %615
  ], !dbg !442

615:                                              ; preds = %614
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  %616 = icmp sgt i32 %499, 0, !dbg !443
  br i1 %616, label %617, label %876, !dbg !446

617:                                              ; preds = %615
  %618 = zext nneg i32 %499 to i64, !dbg !447
  %619 = shl nuw nsw i64 %618, 2, !dbg !447
  %620 = getelementptr i8, ptr %9, i64 %619, !dbg !447
  %621 = load float, ptr %620, align 4
  %622 = and i64 %618, 1, !dbg !447
  %623 = icmp eq i64 %622, 0, !dbg !447
  br i1 %623, label %632, label %624, !dbg !447

624:                                              ; preds = %617
    #dbg_value(i64 %618, !61, !DIExpression(), !75)
  %625 = getelementptr float, ptr %9, i64 %618, !dbg !448
  %626 = getelementptr i8, ptr %625, i64 -4, !dbg !448
  %627 = load float, ptr %626, align 4, !dbg !448
  %628 = fadd float %627, %621, !dbg !450
    #dbg_value(float %628, !68, !DIExpression(), !75)
  %629 = fsub float %627, %628, !dbg !451
  %630 = fadd float %621, %629, !dbg !452
  store float %630, ptr %625, align 4, !dbg !453
  store float %628, ptr %626, align 4, !dbg !454
  %631 = add nsw i64 %618, -1, !dbg !455
    #dbg_value(i64 %631, !61, !DIExpression(), !75)
  br label %632, !dbg !447

632:                                              ; preds = %624, %617
  %633 = phi float [ %621, %617 ], [ %628, %624 ]
  %634 = phi i64 [ %618, %617 ], [ %631, %624 ]
  %635 = icmp eq i32 %499, 1, !dbg !447
  br i1 %635, label %876, label %837, !dbg !447

636:                                              ; preds = %614
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  br i1 %502, label %637, label %694, !dbg !456

637:                                              ; preds = %636
  %638 = zext nneg i32 %499 to i64, !dbg !457
  %639 = add nuw nsw i64 %638, 1, !dbg !457
  %640 = and i64 %639, 7, !dbg !457
  %641 = and i64 %638, 7, !dbg !457
  %642 = icmp eq i64 %641, 7, !dbg !457
  br i1 %642, label %653, label %643, !dbg !457

643:                                              ; preds = %637, %643
  %644 = phi i64 [ %650, %643 ], [ %638, %637 ]
  %645 = phi float [ %649, %643 ], [ 0.000000e+00, %637 ]
  %646 = phi i64 [ %651, %643 ], [ 0, %637 ]
    #dbg_value(float %645, !68, !DIExpression(), !75)
    #dbg_value(i64 %644, !61, !DIExpression(), !75)
  %647 = getelementptr inbounds nuw float, ptr %9, i64 %644, !dbg !458
  %648 = load float, ptr %647, align 4, !dbg !458
  %649 = fadd float %645, %648, !dbg !460
    #dbg_value(float %649, !68, !DIExpression(), !75)
  %650 = add nsw i64 %644, -1, !dbg !461
    #dbg_value(i64 %650, !61, !DIExpression(), !75)
  %651 = add i64 %646, 1, !dbg !462
  %652 = icmp eq i64 %651, %640, !dbg !462
  br i1 %652, label %653, label %643, !dbg !462, !llvm.loop !463

653:                                              ; preds = %643, %637
  %654 = phi float [ poison, %637 ], [ %649, %643 ]
  %655 = phi i64 [ %638, %637 ], [ %650, %643 ]
  %656 = phi float [ 0.000000e+00, %637 ], [ %649, %643 ]
  %657 = icmp ult i32 %499, 7, !dbg !457
  br i1 %657, label %694, label %658, !dbg !457

658:                                              ; preds = %653, %658
  %659 = phi i64 [ %692, %658 ], [ %655, %653 ]
  %660 = phi float [ %691, %658 ], [ %656, %653 ]
    #dbg_value(float %660, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(), !75)
  %661 = getelementptr inbounds nuw float, ptr %9, i64 %659, !dbg !458
  %662 = load float, ptr %661, align 4, !dbg !458
  %663 = fadd float %660, %662, !dbg !464
    #dbg_value(float %663, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %664 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %665 = getelementptr i8, ptr %664, i64 -4, !dbg !458
  %666 = load float, ptr %665, align 4, !dbg !458
  %667 = fadd float %663, %666, !dbg !465
    #dbg_value(float %667, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !75)
  %668 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %669 = getelementptr i8, ptr %668, i64 -8, !dbg !458
  %670 = load float, ptr %669, align 4, !dbg !458
  %671 = fadd float %667, %670, !dbg !466
    #dbg_value(float %671, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !75)
  %672 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %673 = getelementptr i8, ptr %672, i64 -12, !dbg !458
  %674 = load float, ptr %673, align 4, !dbg !458
  %675 = fadd float %671, %674, !dbg !467
    #dbg_value(float %675, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !75)
  %676 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %677 = getelementptr i8, ptr %676, i64 -16, !dbg !458
  %678 = load float, ptr %677, align 4, !dbg !458
  %679 = fadd float %675, %678, !dbg !468
    #dbg_value(float %679, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_stack_value), !75)
  %680 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %681 = getelementptr i8, ptr %680, i64 -20, !dbg !458
  %682 = load float, ptr %681, align 4, !dbg !458
  %683 = fadd float %679, %682, !dbg !469
    #dbg_value(float %683, !68, !DIExpression(), !75)
    #dbg_value(i64 %659, !61, !DIExpression(DW_OP_constu, 6, DW_OP_minus, DW_OP_stack_value), !75)
  %684 = getelementptr float, ptr %9, i64 %659, !dbg !458
  %685 = getelementptr i8, ptr %684, i64 -24, !dbg !458
  %686 = load float, ptr %685, align 4, !dbg !458
  %687 = fadd float %683, %686, !dbg !470
    #dbg_value(float %687, !68, !DIExpression(), !75)
  %688 = add nsw i64 %659, -7, !dbg !471
    #dbg_value(i64 %688, !61, !DIExpression(), !75)
  %689 = getelementptr inbounds nuw float, ptr %9, i64 %688, !dbg !458
  %690 = load float, ptr %689, align 4, !dbg !458
  %691 = fadd float %687, %690, !dbg !472
    #dbg_value(float %691, !68, !DIExpression(), !75)
  %692 = add nsw i64 %659, -8, !dbg !473
    #dbg_value(i64 %692, !61, !DIExpression(), !75)
  %693 = icmp eq i64 %688, 0, !dbg !474
  br i1 %693, label %694, label %658, !dbg !475, !llvm.loop !476

694:                                              ; preds = %653, %658, %636
  %695 = phi float [ 0.000000e+00, %636 ], [ %654, %653 ], [ %691, %658 ], !dbg !478
  %696 = icmp eq i32 %314, 0, !dbg !479
  %697 = fneg float %695, !dbg !480
  %698 = select i1 %696, float %695, float %697, !dbg !480
  store float %698, ptr %1, align 4, !dbg !481
  br label %893, !dbg !482

699:                                              ; preds = %614, %614
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  br i1 %502, label %700, label %757, !dbg !483

700:                                              ; preds = %699
  %701 = zext nneg i32 %499 to i64, !dbg !484
  %702 = add nuw nsw i64 %701, 1, !dbg !484
  %703 = and i64 %702, 7, !dbg !484
  %704 = and i64 %701, 7, !dbg !484
  %705 = icmp eq i64 %704, 7, !dbg !484
  br i1 %705, label %716, label %706, !dbg !484

706:                                              ; preds = %700, %706
  %707 = phi i64 [ %713, %706 ], [ %701, %700 ]
  %708 = phi float [ %712, %706 ], [ 0.000000e+00, %700 ]
  %709 = phi i64 [ %714, %706 ], [ 0, %700 ]
    #dbg_value(float %708, !68, !DIExpression(), !75)
    #dbg_value(i64 %707, !61, !DIExpression(), !75)
  %710 = getelementptr inbounds nuw float, ptr %9, i64 %707, !dbg !485
  %711 = load float, ptr %710, align 4, !dbg !485
  %712 = fadd float %708, %711, !dbg !487
    #dbg_value(float %712, !68, !DIExpression(), !75)
  %713 = add nsw i64 %707, -1, !dbg !488
    #dbg_value(i64 %713, !61, !DIExpression(), !75)
  %714 = add i64 %709, 1, !dbg !489
  %715 = icmp eq i64 %714, %703, !dbg !489
  br i1 %715, label %716, label %706, !dbg !489, !llvm.loop !490

716:                                              ; preds = %706, %700
  %717 = phi float [ poison, %700 ], [ %712, %706 ]
  %718 = phi i64 [ %701, %700 ], [ %713, %706 ]
  %719 = phi float [ 0.000000e+00, %700 ], [ %712, %706 ]
  %720 = icmp ult i32 %499, 7, !dbg !484
  br i1 %720, label %757, label %721, !dbg !484

721:                                              ; preds = %716, %721
  %722 = phi i64 [ %755, %721 ], [ %718, %716 ]
  %723 = phi float [ %754, %721 ], [ %719, %716 ]
    #dbg_value(float %723, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(), !75)
  %724 = getelementptr inbounds nuw float, ptr %9, i64 %722, !dbg !485
  %725 = load float, ptr %724, align 4, !dbg !485
  %726 = fadd float %723, %725, !dbg !491
    #dbg_value(float %726, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %727 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %728 = getelementptr i8, ptr %727, i64 -4, !dbg !485
  %729 = load float, ptr %728, align 4, !dbg !485
  %730 = fadd float %726, %729, !dbg !492
    #dbg_value(float %730, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !75)
  %731 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %732 = getelementptr i8, ptr %731, i64 -8, !dbg !485
  %733 = load float, ptr %732, align 4, !dbg !485
  %734 = fadd float %730, %733, !dbg !493
    #dbg_value(float %734, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !75)
  %735 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %736 = getelementptr i8, ptr %735, i64 -12, !dbg !485
  %737 = load float, ptr %736, align 4, !dbg !485
  %738 = fadd float %734, %737, !dbg !494
    #dbg_value(float %738, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !75)
  %739 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %740 = getelementptr i8, ptr %739, i64 -16, !dbg !485
  %741 = load float, ptr %740, align 4, !dbg !485
  %742 = fadd float %738, %741, !dbg !495
    #dbg_value(float %742, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_stack_value), !75)
  %743 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %744 = getelementptr i8, ptr %743, i64 -20, !dbg !485
  %745 = load float, ptr %744, align 4, !dbg !485
  %746 = fadd float %742, %745, !dbg !496
    #dbg_value(float %746, !68, !DIExpression(), !75)
    #dbg_value(i64 %722, !61, !DIExpression(DW_OP_constu, 6, DW_OP_minus, DW_OP_stack_value), !75)
  %747 = getelementptr float, ptr %9, i64 %722, !dbg !485
  %748 = getelementptr i8, ptr %747, i64 -24, !dbg !485
  %749 = load float, ptr %748, align 4, !dbg !485
  %750 = fadd float %746, %749, !dbg !497
    #dbg_value(float %750, !68, !DIExpression(), !75)
  %751 = add nsw i64 %722, -7, !dbg !498
    #dbg_value(i64 %751, !61, !DIExpression(), !75)
  %752 = getelementptr inbounds nuw float, ptr %9, i64 %751, !dbg !485
  %753 = load float, ptr %752, align 4, !dbg !485
  %754 = fadd float %750, %753, !dbg !499
    #dbg_value(float %754, !68, !DIExpression(), !75)
  %755 = add nsw i64 %722, -8, !dbg !500
    #dbg_value(i64 %755, !61, !DIExpression(), !75)
  %756 = icmp eq i64 %751, 0, !dbg !501
  br i1 %756, label %757, label %721, !dbg !502, !llvm.loop !503

757:                                              ; preds = %716, %721, %699
  %758 = phi float [ 0.000000e+00, %699 ], [ %717, %716 ], [ %754, %721 ], !dbg !478
  %759 = icmp eq i32 %314, 0, !dbg !505
  %760 = fneg float %758, !dbg !506
  %761 = select i1 %759, float %758, float %760, !dbg !506
  store float %761, ptr %1, align 4, !dbg !507
  %762 = load float, ptr %9, align 16, !dbg !508
  %763 = fsub float %762, %758, !dbg !509
    #dbg_value(float %763, !68, !DIExpression(), !75)
    #dbg_value(i32 1, !61, !DIExpression(), !75)
  %764 = icmp slt i32 %499, 1, !dbg !510
  br i1 %764, label %825, label %765, !dbg !512

765:                                              ; preds = %757
  %766 = zext nneg i32 %499 to i64, !dbg !513
  %767 = and i64 %766, 7, !dbg !513
  %768 = icmp ult i32 %499, 8, !dbg !513
  br i1 %768, label %811, label %769, !dbg !513

769:                                              ; preds = %765
  %770 = and i64 %766, 2147483640, !dbg !513
  br label %771, !dbg !513

771:                                              ; preds = %771, %769
  %772 = phi i64 [ 1, %769 ], [ %806, %771 ]
  %773 = phi float [ %763, %769 ], [ %805, %771 ]
  %774 = phi i64 [ 0, %769 ], [ %807, %771 ]
    #dbg_value(float %773, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(), !75)
  %775 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %776 = load float, ptr %775, align 4, !dbg !514
  %777 = fadd float %773, %776, !dbg !515
    #dbg_value(float %777, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !75)
  %778 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %779 = getelementptr inbounds nuw i8, ptr %778, i64 4, !dbg !514
  %780 = load float, ptr %779, align 4, !dbg !514
  %781 = fadd float %777, %780, !dbg !516
    #dbg_value(float %781, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !75)
  %782 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %783 = getelementptr inbounds nuw i8, ptr %782, i64 8, !dbg !514
  %784 = load float, ptr %783, align 4, !dbg !514
  %785 = fadd float %781, %784, !dbg !517
    #dbg_value(float %785, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !75)
  %786 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %787 = getelementptr inbounds nuw i8, ptr %786, i64 12, !dbg !514
  %788 = load float, ptr %787, align 4, !dbg !514
  %789 = fadd float %785, %788, !dbg !518
    #dbg_value(float %789, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !75)
  %790 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %791 = getelementptr inbounds nuw i8, ptr %790, i64 16, !dbg !514
  %792 = load float, ptr %791, align 4, !dbg !514
  %793 = fadd float %789, %792, !dbg !519
    #dbg_value(float %793, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !75)
  %794 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %795 = getelementptr inbounds nuw i8, ptr %794, i64 20, !dbg !514
  %796 = load float, ptr %795, align 4, !dbg !514
  %797 = fadd float %793, %796, !dbg !520
    #dbg_value(float %797, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !75)
  %798 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %799 = getelementptr inbounds nuw i8, ptr %798, i64 24, !dbg !514
  %800 = load float, ptr %799, align 4, !dbg !514
  %801 = fadd float %797, %800, !dbg !521
    #dbg_value(float %801, !68, !DIExpression(), !75)
    #dbg_value(i64 %772, !61, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !75)
  %802 = getelementptr inbounds nuw float, ptr %9, i64 %772, !dbg !514
  %803 = getelementptr inbounds nuw i8, ptr %802, i64 28, !dbg !514
  %804 = load float, ptr %803, align 4, !dbg !514
  %805 = fadd float %801, %804, !dbg !522
    #dbg_value(float %805, !68, !DIExpression(), !75)
  %806 = add nuw nsw i64 %772, 8, !dbg !523
    #dbg_value(i64 %806, !61, !DIExpression(), !75)
  %807 = add i64 %774, 8, !dbg !524
  %808 = icmp eq i64 %807, %770, !dbg !524
  br i1 %808, label %809, label %771, !dbg !524, !llvm.loop !525

809:                                              ; preds = %771
  %810 = icmp eq i64 %767, 0, !dbg !513
  br i1 %810, label %825, label %811, !dbg !513

811:                                              ; preds = %809, %765
  %812 = phi i64 [ 1, %765 ], [ %806, %809 ]
  %813 = phi float [ %763, %765 ], [ %805, %809 ]
  %814 = icmp ne i64 %767, 0, !dbg !527
  tail call void @llvm.assume(i1 %814), !dbg !527
  br label %815, !dbg !527

815:                                              ; preds = %815, %811
  %816 = phi i64 [ %812, %811 ], [ %822, %815 ]
  %817 = phi float [ %813, %811 ], [ %821, %815 ]
  %818 = phi i64 [ 0, %811 ], [ %823, %815 ]
    #dbg_value(float %817, !68, !DIExpression(), !75)
    #dbg_value(i64 %816, !61, !DIExpression(), !75)
  %819 = getelementptr inbounds nuw float, ptr %9, i64 %816, !dbg !514
  %820 = load float, ptr %819, align 4, !dbg !514
  %821 = fadd float %817, %820, !dbg !528
    #dbg_value(float %821, !68, !DIExpression(), !75)
  %822 = add nuw nsw i64 %816, 1, !dbg !529
    #dbg_value(i64 %822, !61, !DIExpression(), !75)
  %823 = add i64 %818, 1, !dbg !530
  %824 = icmp eq i64 %823, %767, !dbg !530
  br i1 %824, label %825, label %815, !dbg !530, !llvm.loop !531

825:                                              ; preds = %809, %815, %757
  %826 = phi float [ %763, %757 ], [ %805, %809 ], [ %821, %815 ], !dbg !478
  %827 = fneg float %826, !dbg !532
  %828 = select i1 %759, float %826, float %827, !dbg !532
  %829 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !533
  store float %828, ptr %829, align 4, !dbg !534
  br label %893, !dbg !535

830:                                              ; preds = %837
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  %831 = icmp eq i32 %499, 1, !dbg !536
  br i1 %831, label %876, label %832, !dbg !538

832:                                              ; preds = %830
  %833 = zext nneg i32 %499 to i64, !dbg !539
  %834 = shl nuw nsw i64 %618, 2, !dbg !539
  %835 = getelementptr i8, ptr %9, i64 %834, !dbg !539
  %836 = load float, ptr %835, align 4
  br label %857, !dbg !539

837:                                              ; preds = %632, %837
  %838 = phi float [ %850, %837 ], [ %633, %632 ], !dbg !540
  %839 = phi i64 [ %853, %837 ], [ %634, %632 ]
    #dbg_value(i64 %839, !61, !DIExpression(), !75)
  %840 = getelementptr float, ptr %9, i64 %839, !dbg !448
  %841 = getelementptr i8, ptr %840, i64 -4, !dbg !448
  %842 = load float, ptr %841, align 4, !dbg !448
  %843 = fadd float %842, %838, !dbg !541
    #dbg_value(float %843, !68, !DIExpression(), !75)
  %844 = fsub float %842, %843, !dbg !451
  %845 = fadd float %838, %844, !dbg !542
  store float %845, ptr %840, align 4, !dbg !543
  store float %843, ptr %841, align 4, !dbg !544
    #dbg_value(i64 %839, !61, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !75)
  %846 = getelementptr float, ptr %9, i64 %839, !dbg !448
  %847 = getelementptr i8, ptr %846, i64 -4, !dbg !448
  %848 = getelementptr i8, ptr %846, i64 -8, !dbg !448
  %849 = load float, ptr %848, align 4, !dbg !448
  %850 = fadd float %849, %843, !dbg !545
    #dbg_value(float %850, !68, !DIExpression(), !75)
  %851 = fsub float %849, %850, !dbg !451
  %852 = fadd float %843, %851, !dbg !546
  store float %852, ptr %847, align 4, !dbg !547
  store float %850, ptr %848, align 4, !dbg !548
  %853 = add nsw i64 %839, -2, !dbg !549
    #dbg_value(i64 %853, !61, !DIExpression(), !75)
  %854 = icmp sgt i64 %839, 2, !dbg !550
  br i1 %854, label %837, label %830, !dbg !551, !llvm.loop !552

855:                                              ; preds = %857
    #dbg_value(float 0.000000e+00, !68, !DIExpression(), !75)
    #dbg_value(i32 %499, !61, !DIExpression(), !75)
  %856 = zext nneg i32 %499 to i64, !dbg !554
  br label %868, !dbg !554

857:                                              ; preds = %832, %857
  %858 = phi float [ %836, %832 ], [ %863, %857 ], !dbg !555
  %859 = phi i64 [ %833, %832 ], [ %866, %857 ]
    #dbg_value(i64 %859, !61, !DIExpression(), !75)
  %860 = getelementptr float, ptr %9, i64 %859, !dbg !557
  %861 = getelementptr i8, ptr %860, i64 -4, !dbg !557
  %862 = load float, ptr %861, align 4, !dbg !557
  %863 = fadd float %862, %858, !dbg !558
    #dbg_value(float %863, !68, !DIExpression(), !75)
  %864 = fsub float %862, %863, !dbg !559
  %865 = fadd float %858, %864, !dbg !560
  store float %865, ptr %860, align 4, !dbg !561
  store float %863, ptr %861, align 4, !dbg !562
  %866 = add nsw i64 %859, -1, !dbg !563
    #dbg_value(i64 %866, !61, !DIExpression(), !75)
  %867 = icmp samesign ugt i64 %859, 2, !dbg !564
  br i1 %867, label %857, label %855, !dbg !565, !llvm.loop !566

868:                                              ; preds = %855, %868
  %869 = phi i64 [ %856, %855 ], [ %874, %868 ]
  %870 = phi float [ 0.000000e+00, %855 ], [ %873, %868 ]
    #dbg_value(float %870, !68, !DIExpression(), !75)
    #dbg_value(i64 %869, !61, !DIExpression(), !75)
  %871 = getelementptr inbounds nuw float, ptr %9, i64 %869, !dbg !568
  %872 = load float, ptr %871, align 4, !dbg !568
  %873 = fadd float %870, %872, !dbg !570
    #dbg_value(float %873, !68, !DIExpression(), !75)
  %874 = add nsw i64 %869, -1, !dbg !571
    #dbg_value(i64 %874, !61, !DIExpression(), !75)
  %875 = icmp samesign ugt i64 %869, 2, !dbg !572
  br i1 %875, label %868, label %876, !dbg !573, !llvm.loop !574

876:                                              ; preds = %632, %868, %615, %830
  %877 = phi float [ 0.000000e+00, %615 ], [ 0.000000e+00, %830 ], [ 0.000000e+00, %632 ], [ %873, %868 ], !dbg !576
  %878 = icmp eq i32 %314, 0, !dbg !577
  %879 = load float, ptr %9, align 16, !dbg !579
  br i1 %878, label %880, label %885, !dbg !580

880:                                              ; preds = %876
  store float %879, ptr %1, align 4, !dbg !581
  %881 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !583
  %882 = load float, ptr %881, align 4, !dbg !584
  %883 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !585
  store float %882, ptr %883, align 4, !dbg !586
  %884 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !587
  store float %877, ptr %884, align 4, !dbg !588
  br label %893, !dbg !589

885:                                              ; preds = %876
  %886 = fneg float %879, !dbg !590
  store float %886, ptr %1, align 4, !dbg !592
  %887 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !593
  %888 = load float, ptr %887, align 4, !dbg !593
  %889 = fneg float %888, !dbg !594
  %890 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !595
  store float %889, ptr %890, align 4, !dbg !596
  %891 = fneg float %877, !dbg !597
  %892 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !598
  store float %891, ptr %892, align 4, !dbg !599
  br label %893

893:                                              ; preds = %880, %885, %614, %825, %694
  %894 = and i32 %315, 7, !dbg !600
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !601
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !601
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !601
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !601
  ret i32 %894, !dbg !602
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !603 dso_local i32 @Port_scalbnf(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local float @Port_floorf(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!29, !30, !31, !32, !33, !34, !35}
!llvm.ident = !{!36}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "init_jk", scope: !2, file: !12, line: 22, type: !25, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/third_party/newlib_libm/kf_rem_pio2.c", directory: "/src")
!4 = !{!5, !6, !8}
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !7, line: 39, baseType: !8)
!7 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !{!10, !14, !16, !18, !0, !20}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression(DW_OP_constu, 0, DW_OP_stack_value))
!11 = distinct !DIGlobalVariable(name: "zero", scope: !2, file: !12, line: 50, type: !13, isLocal: true, isDefinition: true)
!12 = !DIFile(filename: "port/third_party/newlib_libm/kf_rem_pio2.c", directory: "/src")
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression(DW_OP_constu, 998244352, DW_OP_stack_value))
!15 = distinct !DIGlobalVariable(name: "twon8", scope: !2, file: !12, line: 53, type: !13, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression(DW_OP_constu, 1132462080, DW_OP_stack_value))
!17 = distinct !DIGlobalVariable(name: "two8", scope: !2, file: !12, line: 52, type: !13, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!19 = distinct !DIGlobalVariable(name: "one", scope: !2, file: !12, line: 51, type: !13, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "PIo2", scope: !2, file: !12, line: 28, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 352, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 11)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 96, elements: !27)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!27 = !{!28}
!28 = !DISubrange(count: 3)
!29 = !{i32 7, !"Dwarf Version", i32 4}
!30 = !{i32 2, !"Debug Info Version", i32 3}
!31 = !{i32 1, !"wchar_size", i32 2}
!32 = !{i32 8, !"PIC Level", i32 2}
!33 = !{i32 7, !"uwtable", i32 2}
!34 = !{i32 1, !"MaxTLSAlign", i32 65536}
!35 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!36 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!37 = distinct !DISubprogram(name: "__kernel_rem_pio2f", scope: !12, file: !12, line: 56, type: !38, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !43, keyInstructions: true)
!38 = !DISubroutineType(types: !39)
!39 = !{!8, !40, !40, !8, !8, !8, !41}
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6)
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !61, !62, !63, !64, !65, !66, !67, !68, !69, !71, !72, !73}
!44 = !DILocalVariable(name: "x", arg: 1, scope: !37, file: !12, line: 56, type: !40)
!45 = !DILocalVariable(name: "y", arg: 2, scope: !37, file: !12, line: 56, type: !40)
!46 = !DILocalVariable(name: "e0", arg: 3, scope: !37, file: !12, line: 56, type: !8)
!47 = !DILocalVariable(name: "nx", arg: 4, scope: !37, file: !12, line: 56, type: !8)
!48 = !DILocalVariable(name: "prec", arg: 5, scope: !37, file: !12, line: 56, type: !8)
!49 = !DILocalVariable(name: "ipio2", arg: 6, scope: !37, file: !12, line: 56, type: !41)
!50 = !DILocalVariable(name: "jz", scope: !37, file: !12, line: 62, type: !6)
!51 = !DILocalVariable(name: "jx", scope: !37, file: !12, line: 62, type: !6)
!52 = !DILocalVariable(name: "jv", scope: !37, file: !12, line: 62, type: !6)
!53 = !DILocalVariable(name: "jp", scope: !37, file: !12, line: 62, type: !6)
!54 = !DILocalVariable(name: "jk", scope: !37, file: !12, line: 62, type: !6)
!55 = !DILocalVariable(name: "carry", scope: !37, file: !12, line: 62, type: !6)
!56 = !DILocalVariable(name: "n", scope: !37, file: !12, line: 62, type: !6)
!57 = !DILocalVariable(name: "iq", scope: !37, file: !12, line: 62, type: !58)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 640, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 20)
!61 = !DILocalVariable(name: "i", scope: !37, file: !12, line: 62, type: !6)
!62 = !DILocalVariable(name: "j", scope: !37, file: !12, line: 62, type: !6)
!63 = !DILocalVariable(name: "k", scope: !37, file: !12, line: 62, type: !6)
!64 = !DILocalVariable(name: "m", scope: !37, file: !12, line: 62, type: !6)
!65 = !DILocalVariable(name: "q0", scope: !37, file: !12, line: 62, type: !6)
!66 = !DILocalVariable(name: "ih", scope: !37, file: !12, line: 62, type: !6)
!67 = !DILocalVariable(name: "z", scope: !37, file: !12, line: 63, type: !5)
!68 = !DILocalVariable(name: "fw", scope: !37, file: !12, line: 63, type: !5)
!69 = !DILocalVariable(name: "f", scope: !37, file: !12, line: 63, type: !70)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 640, elements: !59)
!71 = !DILocalVariable(name: "fq", scope: !37, file: !12, line: 63, type: !70)
!72 = !DILocalVariable(name: "q", scope: !37, file: !12, line: 63, type: !70)
!73 = !DILabel(scope: !37, name: "recompute", file: !12, line: 84, column: 1)
!74 = distinct !DIAssignID()
!75 = !DILocation(line: 0, scope: !37)
!76 = distinct !DIAssignID()
!77 = distinct !DIAssignID()
!78 = distinct !DIAssignID()
!79 = !DILocation(line: 62, column: 2, scope: !37)
!80 = !DILocation(line: 63, column: 2, scope: !37)
!81 = !DILocation(line: 66, column: 7, scope: !37)
!82 = !DILocation(line: 66, column: 7, scope: !37, atomGroup: 1, atomRank: 2)
!83 = !DILocation(line: 70, column: 9, scope: !37, atomGroup: 3, atomRank: 2)
!84 = !DILocation(line: 71, column: 10, scope: !37)
!85 = !DILocation(line: 71, column: 13, scope: !37, atomGroup: 4, atomRank: 2)
!86 = !DILocation(line: 71, column: 22, scope: !87, atomGroup: 5, atomRank: 1)
!87 = distinct !DILexicalBlock(scope: !37, file: !12, line: 71, column: 20)
!88 = !DILocation(line: 72, column: 11, scope: !37)
!89 = !DILocation(line: 72, column: 9, scope: !37, atomGroup: 7, atomRank: 2)
!90 = !DILocation(line: 75, column: 19, scope: !37, atomGroup: 9, atomRank: 2)
!91 = !DILocation(line: 76, column: 11, scope: !92, atomGroup: 211, atomRank: 1)
!92 = distinct !DILexicalBlock(scope: !37, file: !12, line: 76, column: 2)
!93 = !DILocation(line: 76, column: 2, scope: !37, atomGroup: 212, atomRank: 1)
!94 = !DILocation(line: 75, column: 8, scope: !37, atomGroup: 8, atomRank: 2)
!95 = !DILocation(line: 76, column: 2, scope: !37)
!96 = !DILocation(line: 76, column: 11, scope: !92, atomGroup: 11, atomRank: 1)
!97 = !DILocation(line: 76, column: 31, scope: !92)
!98 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 14, atomRank: 1)
!99 = !DILocation(line: 76, column: 33, scope: !92, atomGroup: 246, atomRank: 2)
!100 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 246, atomRank: 1)
!101 = !DILocation(line: 76, column: 53, scope: !92)
!102 = !DILocation(line: 76, column: 45, scope: !92)
!103 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 247, atomRank: 2)
!104 = !DILocation(line: 76, column: 24, scope: !92)
!105 = !DILocation(line: 76, column: 29, scope: !92, atomGroup: 247, atomRank: 1)
!106 = !DILocation(line: 79, column: 2, scope: !37, atomGroup: 216, atomRank: 1)
!107 = !DILocation(line: 79, column: 12, scope: !108, atomGroup: 19, atomRank: 1)
!108 = distinct !DILexicalBlock(scope: !37, file: !12, line: 79, column: 2)
!109 = !DILocation(line: 76, column: 33, scope: !92, atomGroup: 14, atomRank: 2)
!110 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 13, atomRank: 2)
!111 = !DILocation(line: 76, column: 29, scope: !92, atomGroup: 13, atomRank: 1)
!112 = !DILocation(line: 76, column: 33, scope: !92, atomGroup: 252, atomRank: 2)
!113 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 252, atomRank: 1)
!114 = !DILocation(line: 76, column: 31, scope: !92, atomGroup: 253, atomRank: 2)
!115 = !DILocation(line: 76, column: 29, scope: !92, atomGroup: 253, atomRank: 1)
!116 = !DILocation(line: 76, column: 16, scope: !92, atomGroup: 254, atomRank: 2)
!117 = !DILocation(line: 76, column: 20, scope: !92, atomGroup: 255, atomRank: 2)
!118 = !DILocation(line: 76, column: 2, scope: !37, atomGroup: 257, atomRank: 1)
!119 = distinct !{!119, !95, !120}
!120 = !DILocation(line: 76, column: 60, scope: !37)
!121 = !DILocation(line: 80, column: 6, scope: !122, atomGroup: 214, atomRank: 1)
!122 = distinct !DILexicalBlock(scope: !108, file: !12, line: 79, column: 22)
!123 = !DILocation(line: 80, column: 6, scope: !122)
!124 = !DILocation(line: 86, column: 6, scope: !37)
!125 = !DILocation(line: 80, column: 40, scope: !126)
!126 = distinct !DILexicalBlock(scope: !122, file: !12, line: 80, column: 6)
!127 = !DILocation(line: 80, column: 51, scope: !126)
!128 = !DILocation(line: 80, column: 45, scope: !126)
!129 = !DILocation(line: 80, column: 44, scope: !126)
!130 = !DILocation(line: 80, column: 37, scope: !126, atomGroup: 25, atomRank: 2)
!131 = !DILocation(line: 80, column: 30, scope: !126, atomGroup: 26, atomRank: 2)
!132 = !DILocation(line: 80, column: 37, scope: !126, atomGroup: 262, atomRank: 2)
!133 = !DILocation(line: 80, column: 30, scope: !126, atomGroup: 263, atomRank: 2)
!134 = !DILocation(line: 80, column: 6, scope: !122, atomGroup: 265, atomRank: 1)
!135 = distinct !{!135, !123, !136}
!136 = !DILocation(line: 80, column: 53, scope: !122)
!137 = !DILocation(line: 80, column: 6, scope: !122, atomGroup: 24, atomRank: 1)
!138 = !DILocation(line: 80, column: 37, scope: !126, atomGroup: 258, atomRank: 2)
!139 = !DILocation(line: 80, column: 56, scope: !122)
!140 = !DILocation(line: 80, scope: !122, atomGroup: 22, atomRank: 1)
!141 = !DILocation(line: 80, column: 61, scope: !122, atomGroup: 28, atomRank: 1)
!142 = !DILocation(line: 79, column: 18, scope: !108, atomGroup: 29, atomRank: 2)
!143 = !DILocation(line: 79, column: 2, scope: !37, atomGroup: 20, atomRank: 1)
!144 = distinct !{!144, !145, !146}
!145 = !DILocation(line: 79, column: 2, scope: !37)
!146 = !DILocation(line: 81, column: 2, scope: !37)
!147 = !DILocation(line: 84, column: 1, scope: !37)
!148 = !DILocation(line: 86, column: 17, scope: !37)
!149 = !DILocation(line: 86, column: 17, scope: !37, atomGroup: 34, atomRank: 2)
!150 = !DILocation(line: 86, column: 24, scope: !151, atomGroup: 217, atomRank: 1)
!151 = distinct !DILexicalBlock(scope: !37, file: !12, line: 86, column: 2)
!152 = !DILocation(line: 86, column: 2, scope: !37, atomGroup: 218, atomRank: 1)
!153 = !DILocation(line: 86, column: 2, scope: !37)
!154 = !DILocation(line: 87, column: 34, scope: !155, atomGroup: 37, atomRank: 4)
!155 = distinct !DILexicalBlock(scope: !151, file: !12, line: 86, column: 36)
!156 = !DILocation(line: 87, column: 19, scope: !155, atomGroup: 37, atomRank: 3)
!157 = !DILocation(line: 87, column: 11, scope: !155, atomGroup: 37, atomRank: 2)
!158 = !DILocation(line: 88, column: 30, scope: !155)
!159 = !DILocation(line: 88, column: 25, scope: !155, atomGroup: 38, atomRank: 3)
!160 = !DILocation(line: 88, column: 14, scope: !155, atomGroup: 38, atomRank: 2)
!161 = !DILocation(line: 88, column: 6, scope: !155)
!162 = !DILocation(line: 88, column: 12, scope: !155, atomGroup: 38, atomRank: 1)
!163 = !DILocation(line: 89, column: 10, scope: !155)
!164 = !DILocation(line: 89, column: 16, scope: !155, atomGroup: 39, atomRank: 2)
!165 = !DILocation(line: 87, column: 34, scope: !155, atomGroup: 273, atomRank: 4)
!166 = !DILocation(line: 87, column: 19, scope: !155, atomGroup: 273, atomRank: 3)
!167 = !DILocation(line: 87, column: 11, scope: !155, atomGroup: 273, atomRank: 2)
!168 = !DILocation(line: 88, column: 25, scope: !155, atomGroup: 274, atomRank: 3)
!169 = !DILocation(line: 88, column: 14, scope: !155, atomGroup: 274, atomRank: 2)
!170 = !DILocation(line: 88, column: 12, scope: !155, atomGroup: 274, atomRank: 1)
!171 = !DILocation(line: 89, column: 16, scope: !155, atomGroup: 275, atomRank: 2)
!172 = !DILocation(line: 86, column: 28, scope: !151, atomGroup: 276, atomRank: 2)
!173 = !DILocation(line: 86, column: 32, scope: !151, atomGroup: 277, atomRank: 2)
!174 = !DILocation(line: 86, column: 2, scope: !37, atomGroup: 279, atomRank: 1)
!175 = distinct !{!175, !153, !176}
!176 = !DILocation(line: 90, column: 2, scope: !37)
!177 = !DILocation(line: 86, column: 2, scope: !37, atomGroup: 36, atomRank: 1)
!178 = !DILocation(line: 87, column: 34, scope: !155, atomGroup: 266, atomRank: 4)
!179 = !DILocation(line: 87, column: 19, scope: !155, atomGroup: 266, atomRank: 3)
!180 = !DILocation(line: 87, column: 11, scope: !155, atomGroup: 266, atomRank: 2)
!181 = !DILocation(line: 88, column: 25, scope: !155, atomGroup: 267, atomRank: 3)
!182 = !DILocation(line: 88, column: 14, scope: !155, atomGroup: 267, atomRank: 2)
!183 = !DILocation(line: 88, column: 12, scope: !155, atomGroup: 267, atomRank: 1)
!184 = !DILocation(line: 89, column: 16, scope: !155, atomGroup: 268, atomRank: 2)
!185 = !DILocation(line: 93, column: 19, scope: !37)
!186 = !DILocation(line: 93, column: 6, scope: !37, atomGroup: 43, atomRank: 3)
!187 = !DILocation(line: 93, column: 6, scope: !37, atomGroup: 43, atomRank: 2)
!188 = !DILocation(line: 94, column: 34, scope: !37)
!189 = !DILocation(line: 94, column: 21, scope: !37)
!190 = !DILocation(line: 94, column: 20, scope: !37)
!191 = !DILocation(line: 94, column: 4, scope: !37, atomGroup: 44, atomRank: 2)
!192 = !DILocation(line: 95, column: 6, scope: !37, atomGroup: 45, atomRank: 2)
!193 = !DILocation(line: 96, column: 7, scope: !37)
!194 = !DILocation(line: 96, column: 4, scope: !37, atomGroup: 46, atomRank: 2)
!195 = !DILocation(line: 98, column: 7, scope: !196, atomGroup: 48, atomRank: 1)
!196 = distinct !DILexicalBlock(scope: !37, file: !12, line: 98, column: 5)
!197 = !DILocation(line: 99, column: 11, scope: !198)
!198 = distinct !DILexicalBlock(scope: !196, file: !12, line: 98, column: 11)
!199 = !DILocation(line: 99, column: 19, scope: !198, atomGroup: 49, atomRank: 2)
!200 = !DILocation(line: 99, column: 32, scope: !198, atomGroup: 50, atomRank: 2)
!201 = !DILocation(line: 100, column: 19, scope: !198)
!202 = !DILocation(line: 100, column: 15, scope: !198, atomGroup: 51, atomRank: 2)
!203 = !DILocation(line: 100, column: 15, scope: !198, atomGroup: 51, atomRank: 1)
!204 = !DILocation(line: 101, column: 19, scope: !198, atomGroup: 52, atomRank: 2)
!205 = !DILocation(line: 102, column: 2, scope: !198)
!206 = !DILocation(line: 103, column: 12, scope: !207, atomGroup: 53, atomRank: 1)
!207 = distinct !DILexicalBlock(scope: !196, file: !12, line: 103, column: 10)
!208 = !DILocation(line: 103, column: 22, scope: !207)
!209 = !DILocation(line: 103, column: 30, scope: !207, atomGroup: 54, atomRank: 2)
!210 = !DILocation(line: 103, column: 17, scope: !207)
!211 = !DILocation(line: 104, column: 11, scope: !212, atomGroup: 55, atomRank: 2)
!212 = distinct !DILexicalBlock(scope: !207, file: !12, line: 104, column: 10)
!213 = !DILocation(line: 104, column: 11, scope: !212, atomGroup: 55, atomRank: 1)
!214 = !DILocation(line: 106, column: 7, scope: !215, atomGroup: 57, atomRank: 2)
!215 = distinct !DILexicalBlock(scope: !37, file: !12, line: 106, column: 5)
!216 = !DILocation(line: 106, column: 7, scope: !215, atomGroup: 57, atomRank: 1)
!217 = !DILocation(line: 107, column: 8, scope: !218, atomGroup: 58, atomRank: 2)
!218 = distinct !DILexicalBlock(scope: !215, file: !12, line: 106, column: 11)
!219 = !DILocation(line: 108, column: 6, scope: !218, atomGroup: 220, atomRank: 1)
!220 = !DILocation(line: 108, column: 15, scope: !221, atomGroup: 61, atomRank: 1)
!221 = distinct !DILexicalBlock(scope: !218, file: !12, line: 108, column: 6)
!222 = !DILocation(line: 108, column: 6, scope: !218)
!223 = !DILocation(line: 109, column: 7, scope: !224)
!224 = distinct !DILexicalBlock(scope: !221, file: !12, line: 108, column: 25)
!225 = !DILocation(line: 109, column: 7, scope: !224, atomGroup: 63, atomRank: 2)
!226 = !DILocation(line: 110, column: 11, scope: !227, atomGroup: 64, atomRank: 2)
!227 = distinct !DILexicalBlock(scope: !224, file: !12, line: 110, column: 6)
!228 = !DILocation(line: 110, column: 11, scope: !227, atomGroup: 64, atomRank: 1)
!229 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 65, atomRank: 2)
!230 = distinct !DILexicalBlock(scope: !231, file: !12, line: 111, column: 10)
!231 = distinct !DILexicalBlock(scope: !227, file: !12, line: 110, column: 16)
!232 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 65, atomRank: 1)
!233 = !DILocation(line: 0, scope: !227)
!234 = !DILocation(line: 108, column: 21, scope: !221, atomGroup: 69, atomRank: 2)
!235 = !DILocation(line: 0, scope: !218)
!236 = !DILocation(line: 109, column: 7, scope: !224, atomGroup: 286, atomRank: 2)
!237 = !DILocation(line: 110, column: 11, scope: !227, atomGroup: 287, atomRank: 1)
!238 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 288, atomRank: 2)
!239 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 288, atomRank: 1)
!240 = !DILocation(line: 108, column: 21, scope: !221, atomGroup: 289, atomRank: 2)
!241 = !DILocation(line: 108, column: 21, scope: !221, atomGroup: 290, atomRank: 2)
!242 = !DILocation(line: 108, column: 6, scope: !218, atomGroup: 292, atomRank: 1)
!243 = distinct !{!243, !222, !244}
!244 = !DILocation(line: 115, column: 6, scope: !218)
!245 = !DILocation(line: 110, column: 11, scope: !227)
!246 = !DILocation(line: 109, column: 7, scope: !224, atomGroup: 280, atomRank: 2)
!247 = !DILocation(line: 110, column: 11, scope: !227, atomGroup: 281, atomRank: 2)
!248 = !DILocation(line: 110, column: 11, scope: !227, atomGroup: 281, atomRank: 1)
!249 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 282, atomRank: 2)
!250 = !DILocation(line: 111, column: 11, scope: !230, atomGroup: 282, atomRank: 1)
!251 = !DILocation(line: 108, column: 21, scope: !221, atomGroup: 283, atomRank: 2)
!252 = !DILocation(line: 116, column: 11, scope: !253, atomGroup: 71, atomRank: 1)
!253 = distinct !DILexicalBlock(scope: !218, file: !12, line: 116, column: 9)
!254 = !DILocation(line: 117, column: 10, scope: !255, atomGroup: 72, atomRank: 1)
!255 = distinct !DILexicalBlock(scope: !253, file: !12, line: 116, column: 15)
!256 = !DILocation(line: 121, column: 28, scope: !257, atomGroup: 76, atomRank: 1)
!257 = distinct !DILexicalBlock(scope: !255, file: !12, line: 117, column: 21)
!258 = !DILocation(line: 0, scope: !257)
!259 = !DILocation(line: 124, column: 11, scope: !260, atomGroup: 77, atomRank: 2)
!260 = distinct !DILexicalBlock(scope: !218, file: !12, line: 124, column: 9)
!261 = !DILocation(line: 124, column: 11, scope: !260, atomGroup: 77, atomRank: 1)
!262 = !DILocation(line: 125, column: 11, scope: !263, atomGroup: 78, atomRank: 2)
!263 = distinct !DILexicalBlock(scope: !260, file: !12, line: 124, column: 16)
!264 = !DILocation(line: 126, column: 11, scope: !265, atomGroup: 79, atomRank: 1)
!265 = distinct !DILexicalBlock(scope: !263, file: !12, line: 126, column: 6)
!266 = !DILocation(line: 126, column: 21, scope: !265)
!267 = !DILocation(line: 126, column: 18, scope: !265, atomGroup: 80, atomRank: 2)
!268 = !DILocation(line: 126, column: 16, scope: !265)
!269 = !DILocation(line: 131, column: 6, scope: !270, atomGroup: 81, atomRank: 2)
!270 = distinct !DILexicalBlock(scope: !37, file: !12, line: 131, column: 5)
!271 = !DILocation(line: 131, column: 6, scope: !270, atomGroup: 81, atomRank: 1)
!272 = !DILocation(line: 133, column: 19, scope: !273, atomGroup: 221, atomRank: 1)
!273 = distinct !DILexicalBlock(scope: !274, file: !12, line: 133, column: 6)
!274 = distinct !DILexicalBlock(scope: !270, file: !12, line: 131, column: 14)
!275 = !DILocation(line: 133, column: 6, scope: !274, atomGroup: 222, atomRank: 1)
!276 = !DILocation(line: 133, column: 6, scope: !274)
!277 = !DILocation(line: 133, column: 34, scope: !273)
!278 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 86, atomRank: 2)
!279 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 298, atomRank: 2)
!280 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 302, atomRank: 2)
!281 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 306, atomRank: 2)
!282 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 310, atomRank: 2)
!283 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 314, atomRank: 2)
!284 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 318, atomRank: 2)
!285 = !DILocation(line: 133, scope: !274, atomGroup: 321, atomRank: 2)
!286 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 322, atomRank: 2)
!287 = !DILocation(line: 133, column: 6, scope: !274, atomGroup: 324, atomRank: 1)
!288 = distinct !{!288, !276, !289}
!289 = !DILocation(line: 133, column: 38, scope: !274)
!290 = !DILocation(line: 133, column: 6, scope: !274, atomGroup: 85, atomRank: 1)
!291 = !DILocation(line: 133, scope: !274, atomGroup: 293, atomRank: 2)
!292 = !DILocation(line: 133, column: 31, scope: !273, atomGroup: 294, atomRank: 2)
!293 = !DILocation(line: 133, column: 6, scope: !274, atomGroup: 296, atomRank: 1)
!294 = distinct !{!294, !295}
!295 = !{!"llvm.loop.unroll.disable"}
!296 = !DILocation(line: 134, column: 10, scope: !297, atomGroup: 89, atomRank: 2)
!297 = distinct !DILexicalBlock(scope: !274, file: !12, line: 134, column: 9)
!298 = !DILocation(line: 134, column: 10, scope: !297, atomGroup: 89, atomRank: 1)
!299 = !DILocation(line: 135, column: 3, scope: !300)
!300 = distinct !DILexicalBlock(scope: !297, file: !12, line: 134, column: 15)
!301 = !DILocation(line: 135, scope: !300, atomGroup: 90, atomRank: 1)
!302 = !DILocation(line: 135, column: 16, scope: !303)
!303 = distinct !DILexicalBlock(scope: !300, file: !12, line: 135, column: 3)
!304 = !DILocation(line: 135, column: 11, scope: !303)
!305 = !DILocation(line: 135, column: 19, scope: !303, atomGroup: 91, atomRank: 1)
!306 = !DILocation(line: 135, column: 24, scope: !303, atomGroup: 93, atomRank: 2)
!307 = !DILocation(line: 135, column: 3, scope: !300, atomGroup: 92, atomRank: 1)
!308 = distinct !{!308, !299, !309}
!309 = !DILocation(line: 135, column: 27, scope: !300)
!310 = !DILocation(line: 137, column: 3, scope: !300, atomGroup: 227, atomRank: 1)
!311 = !DILocation(line: 137, scope: !300, atomGroup: 95, atomRank: 2)
!312 = !DILocation(line: 138, column: 25, scope: !313)
!313 = distinct !DILexicalBlock(scope: !314, file: !12, line: 137, column: 27)
!314 = distinct !DILexicalBlock(scope: !300, file: !12, line: 137, column: 3)
!315 = !DILocation(line: 138, column: 25, scope: !313, atomGroup: 98, atomRank: 3)
!316 = !DILocation(line: 138, column: 17, scope: !313, atomGroup: 98, atomRank: 2)
!317 = !DILocation(line: 138, column: 11, scope: !313)
!318 = !DILocation(line: 138, column: 7, scope: !313)
!319 = !DILocation(line: 138, column: 15, scope: !313, atomGroup: 98, atomRank: 1)
!320 = !DILocation(line: 139, column: 7, scope: !313, atomGroup: 224, atomRank: 1)
!321 = !DILocation(line: 139, column: 7, scope: !313)
!322 = !DILocation(line: 139, column: 41, scope: !323)
!323 = distinct !DILexicalBlock(scope: !313, file: !12, line: 139, column: 7)
!324 = !DILocation(line: 139, column: 52, scope: !323)
!325 = !DILocation(line: 139, column: 46, scope: !323)
!326 = !DILocation(line: 139, column: 45, scope: !323)
!327 = !DILocation(line: 139, column: 38, scope: !323, atomGroup: 103, atomRank: 2)
!328 = !DILocation(line: 139, column: 31, scope: !323, atomGroup: 104, atomRank: 2)
!329 = !DILocation(line: 139, column: 38, scope: !323, atomGroup: 329, atomRank: 2)
!330 = !DILocation(line: 139, column: 31, scope: !323, atomGroup: 330, atomRank: 2)
!331 = !DILocation(line: 139, column: 38, scope: !323, atomGroup: 333, atomRank: 2)
!332 = !DILocation(line: 139, column: 31, scope: !323, atomGroup: 334, atomRank: 2)
!333 = !DILocation(line: 139, column: 38, scope: !323, atomGroup: 337, atomRank: 2)
!334 = !DILocation(line: 139, column: 31, scope: !323, atomGroup: 338, atomRank: 2)
!335 = !DILocation(line: 139, column: 7, scope: !313, atomGroup: 340, atomRank: 1)
!336 = distinct !{!336, !321, !337}
!337 = !DILocation(line: 139, column: 54, scope: !313)
!338 = !DILocation(line: 139, column: 7, scope: !313, atomGroup: 102, atomRank: 1)
!339 = !DILocation(line: 139, column: 38, scope: !323, atomGroup: 325, atomRank: 2)
!340 = !DILocation(line: 139, column: 31, scope: !323, atomGroup: 326, atomRank: 2)
!341 = !DILocation(line: 139, column: 7, scope: !313, atomGroup: 328, atomRank: 1)
!342 = distinct !{!342, !295}
!343 = !DILocation(line: 139, scope: !313, atomGroup: 100, atomRank: 1)
!344 = !DILocation(line: 140, column: 7, scope: !313)
!345 = !DILocation(line: 140, column: 12, scope: !313, atomGroup: 106, atomRank: 1)
!346 = !DILocation(line: 137, column: 15, scope: !314, atomGroup: 96, atomRank: 1)
!347 = !DILocation(line: 137, column: 3, scope: !300, atomGroup: 97, atomRank: 1)
!348 = distinct !{!348, !349, !350}
!349 = !DILocation(line: 137, column: 3, scope: !300)
!350 = !DILocation(line: 141, column: 3, scope: !300)
!351 = !DILocation(line: 0, scope: !352)
!352 = distinct !DILexicalBlock(scope: !353, file: !12, line: 148, column: 16)
!353 = distinct !DILexicalBlock(scope: !37, file: !12, line: 148, column: 5)
!354 = !DILocation(line: 150, column: 12, scope: !352)
!355 = !DILocation(line: 150, column: 18, scope: !352, atomGroup: 114, atomRank: 1)
!356 = !DILocation(line: 150, column: 6, scope: !352, atomGroup: 115, atomRank: 1)
!357 = !DILocation(line: 152, column: 23, scope: !358)
!358 = distinct !DILexicalBlock(scope: !353, file: !12, line: 151, column: 9)
!359 = !DILocation(line: 152, column: 25, scope: !358)
!360 = !DILocation(line: 152, column: 10, scope: !358, atomGroup: 118, atomRank: 3)
!361 = !DILocation(line: 152, column: 10, scope: !358, atomGroup: 118, atomRank: 2)
!362 = !DILocation(line: 153, column: 10, scope: !363, atomGroup: 119, atomRank: 2)
!363 = distinct !DILexicalBlock(scope: !358, file: !12, line: 153, column: 9)
!364 = !DILocation(line: 153, column: 10, scope: !363, atomGroup: 119, atomRank: 1)
!365 = !DILocation(line: 154, column: 31, scope: !366, atomGroup: 120, atomRank: 4)
!366 = distinct !DILexicalBlock(scope: !363, file: !12, line: 153, column: 18)
!367 = !DILocation(line: 154, column: 16, scope: !366, atomGroup: 120, atomRank: 3)
!368 = !DILocation(line: 154, column: 8, scope: !366, atomGroup: 120, atomRank: 2)
!369 = !DILocation(line: 155, column: 28, scope: !366)
!370 = !DILocation(line: 155, column: 23, scope: !366, atomGroup: 121, atomRank: 3)
!371 = !DILocation(line: 155, column: 12, scope: !366, atomGroup: 121, atomRank: 2)
!372 = !DILocation(line: 155, column: 3, scope: !366)
!373 = !DILocation(line: 155, column: 10, scope: !366, atomGroup: 121, atomRank: 1)
!374 = !DILocation(line: 156, column: 6, scope: !366, atomGroup: 122, atomRank: 2)
!375 = !DILocation(line: 156, column: 15, scope: !366, atomGroup: 123, atomRank: 2)
!376 = !DILocation(line: 157, column: 3, scope: !366)
!377 = !DILocation(line: 157, column: 10, scope: !366, atomGroup: 124, atomRank: 1)
!378 = !DILocation(line: 158, column: 6, scope: !366)
!379 = !DILocation(line: 158, column: 22, scope: !363, atomGroup: 125, atomRank: 2)
!380 = !DILocation(line: 158, column: 13, scope: !363)
!381 = !DILocation(line: 158, column: 20, scope: !363, atomGroup: 125, atomRank: 1)
!382 = !DILocation(line: 162, column: 7, scope: !37, atomGroup: 126, atomRank: 3)
!383 = !DILocation(line: 163, column: 12, scope: !384, atomGroup: 228, atomRank: 1)
!384 = distinct !DILexicalBlock(scope: !37, file: !12, line: 163, column: 2)
!385 = !DILocation(line: 163, column: 2, scope: !37, atomGroup: 229, atomRank: 1)
!386 = !DILocation(line: 162, column: 7, scope: !37, atomGroup: 126, atomRank: 2)
!387 = !DILocation(line: 163, column: 2, scope: !37)
!388 = !DILocation(line: 164, column: 23, scope: !389)
!389 = distinct !DILexicalBlock(scope: !384, file: !12, line: 163, column: 21)
!390 = !DILocation(line: 164, column: 16, scope: !389)
!391 = !DILocation(line: 164, column: 15, scope: !389, atomGroup: 341, atomRank: 2)
!392 = !DILocation(line: 164, column: 6, scope: !389)
!393 = !DILocation(line: 164, column: 11, scope: !389, atomGroup: 341, atomRank: 1)
!394 = !DILocation(line: 164, column: 32, scope: !389, atomGroup: 342, atomRank: 2)
!395 = !DILocation(line: 163, column: 17, scope: !384, atomGroup: 343, atomRank: 2)
!396 = !DILocation(line: 168, column: 2, scope: !37)
!397 = !DILocation(line: 164, column: 15, scope: !389, atomGroup: 130, atomRank: 2)
!398 = !DILocation(line: 164, column: 11, scope: !389, atomGroup: 130, atomRank: 1)
!399 = !DILocation(line: 164, column: 32, scope: !389, atomGroup: 131, atomRank: 2)
!400 = !DILocation(line: 163, column: 17, scope: !384, atomGroup: 132, atomRank: 2)
!401 = !DILocation(line: 164, column: 15, scope: !389, atomGroup: 346, atomRank: 2)
!402 = !DILocation(line: 164, column: 11, scope: !389, atomGroup: 346, atomRank: 1)
!403 = !DILocation(line: 164, column: 32, scope: !389, atomGroup: 347, atomRank: 2)
!404 = !DILocation(line: 163, column: 17, scope: !384, atomGroup: 348, atomRank: 2)
!405 = !DILocation(line: 163, column: 12, scope: !384, atomGroup: 349, atomRank: 1)
!406 = !DILocation(line: 163, column: 2, scope: !37, atomGroup: 350, atomRank: 1)
!407 = distinct !{!407, !387, !408}
!408 = !DILocation(line: 165, column: 2, scope: !37)
!409 = !DILocation(line: 169, column: 6, scope: !410)
!410 = distinct !DILexicalBlock(scope: !411, file: !12, line: 168, column: 21)
!411 = distinct !DILexicalBlock(scope: !37, file: !12, line: 168, column: 2)
!412 = !DILocation(line: 169, column: 28, scope: !413, atomGroup: 230, atomRank: 1)
!413 = distinct !DILexicalBlock(scope: !410, file: !12, line: 169, column: 6)
!414 = !DILocation(line: 169, column: 28, scope: !413, atomGroup: 139, atomRank: 1)
!415 = !DILocation(line: 169, column: 49, scope: !413)
!416 = !DILocation(line: 169, column: 57, scope: !413)
!417 = !DILocation(line: 169, column: 56, scope: !413)
!418 = !DILocation(line: 169, column: 46, scope: !413, atomGroup: 141, atomRank: 2)
!419 = !DILocation(line: 169, column: 39, scope: !413, atomGroup: 142, atomRank: 2)
!420 = !DILocation(line: 169, column: 46, scope: !413, atomGroup: 354, atomRank: 2)
!421 = !DILocation(line: 169, column: 39, scope: !413, atomGroup: 355, atomRank: 2)
!422 = !DILocation(line: 169, column: 46, scope: !413, atomGroup: 357, atomRank: 2)
!423 = !DILocation(line: 169, column: 39, scope: !413, atomGroup: 358, atomRank: 2)
!424 = !DILocation(line: 169, column: 46, scope: !413, atomGroup: 360, atomRank: 2)
!425 = !DILocation(line: 169, column: 39, scope: !413, atomGroup: 361, atomRank: 2)
!426 = !DILocation(line: 169, column: 28, scope: !413, atomGroup: 362, atomRank: 1)
!427 = distinct !{!427, !409, !428}
!428 = !DILocation(line: 169, column: 62, scope: !410)
!429 = !DILocation(line: 169, column: 28, scope: !413)
!430 = !DILocation(line: 169, column: 46, scope: !413, atomGroup: 351, atomRank: 2)
!431 = !DILocation(line: 169, column: 39, scope: !413, atomGroup: 352, atomRank: 2)
!432 = !DILocation(line: 169, column: 28, scope: !413, atomGroup: 353, atomRank: 1)
!433 = distinct !{!433, !295}
!434 = !DILocation(line: 169, scope: !410, atomGroup: 137, atomRank: 1)
!435 = !DILocation(line: 170, column: 6, scope: !410)
!436 = !DILocation(line: 170, column: 15, scope: !410, atomGroup: 144, atomRank: 1)
!437 = !DILocation(line: 168, column: 17, scope: !411, atomGroup: 145, atomRank: 2)
!438 = !DILocation(line: 168, column: 12, scope: !411, atomGroup: 135, atomRank: 1)
!439 = !DILocation(line: 168, column: 2, scope: !37, atomGroup: 136, atomRank: 1)
!440 = distinct !{!440, !396, !441}
!441 = !DILocation(line: 171, column: 2, scope: !37)
!442 = !DILocation(line: 174, column: 2, scope: !37, atomGroup: 147, atomRank: 1)
!443 = !DILocation(line: 190, column: 14, scope: !444, atomGroup: 233, atomRank: 1)
!444 = distinct !DILexicalBlock(scope: !445, file: !12, line: 190, column: 3)
!445 = distinct !DILexicalBlock(scope: !37, file: !12, line: 174, column: 15)
!446 = !DILocation(line: 190, column: 3, scope: !445, atomGroup: 234, atomRank: 1)
!447 = !DILocation(line: 190, column: 3, scope: !445)
!448 = !DILocation(line: 191, column: 12, scope: !449)
!449 = distinct !DILexicalBlock(scope: !444, file: !12, line: 190, column: 22)
!450 = !DILocation(line: 191, column: 19, scope: !449, atomGroup: 363, atomRank: 2)
!451 = !DILocation(line: 192, column: 23, scope: !449)
!452 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 364, atomRank: 2)
!453 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 364, atomRank: 1)
!454 = !DILocation(line: 193, column: 15, scope: !449, atomGroup: 365, atomRank: 1)
!455 = !DILocation(line: 190, column: 18, scope: !444, atomGroup: 366, atomRank: 2)
!456 = !DILocation(line: 177, column: 3, scope: !445, atomGroup: 244, atomRank: 1)
!457 = !DILocation(line: 177, column: 3, scope: !445)
!458 = !DILocation(line: 177, column: 29, scope: !459)
!459 = distinct !DILexicalBlock(scope: !445, file: !12, line: 177, column: 3)
!460 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 439, atomRank: 2)
!461 = !DILocation(line: 177, column: 19, scope: !459, atomGroup: 440, atomRank: 2)
!462 = !DILocation(line: 177, column: 3, scope: !445, atomGroup: 442, atomRank: 1)
!463 = distinct !{!463, !295}
!464 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 152, atomRank: 2)
!465 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 443, atomRank: 2)
!466 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 447, atomRank: 2)
!467 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 451, atomRank: 2)
!468 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 455, atomRank: 2)
!469 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 459, atomRank: 2)
!470 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 463, atomRank: 2)
!471 = !DILocation(line: 177, column: 19, scope: !459, atomGroup: 464, atomRank: 2)
!472 = !DILocation(line: 177, column: 26, scope: !459, atomGroup: 467, atomRank: 2)
!473 = !DILocation(line: 177, column: 19, scope: !459, atomGroup: 468, atomRank: 2)
!474 = !DILocation(line: 177, column: 14, scope: !459, atomGroup: 469, atomRank: 1)
!475 = !DILocation(line: 177, column: 3, scope: !445, atomGroup: 470, atomRank: 1)
!476 = distinct !{!476, !457, !477}
!477 = !DILocation(line: 177, column: 33, scope: !445)
!478 = !DILocation(line: 0, scope: !445)
!479 = !DILocation(line: 178, column: 13, scope: !445, atomGroup: 156, atomRank: 2)
!480 = !DILocation(line: 178, column: 10, scope: !445, atomGroup: 156, atomRank: 1)
!481 = !DILocation(line: 178, column: 8, scope: !445, atomGroup: 155, atomRank: 1)
!482 = !DILocation(line: 179, column: 3, scope: !445, atomGroup: 157, atomRank: 1)
!483 = !DILocation(line: 183, column: 3, scope: !445, atomGroup: 240, atomRank: 1)
!484 = !DILocation(line: 183, column: 3, scope: !445)
!485 = !DILocation(line: 183, column: 29, scope: !486)
!486 = distinct !DILexicalBlock(scope: !445, file: !12, line: 183, column: 3)
!487 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 375, atomRank: 2)
!488 = !DILocation(line: 183, column: 19, scope: !486, atomGroup: 376, atomRank: 2)
!489 = !DILocation(line: 183, column: 3, scope: !445, atomGroup: 378, atomRank: 1)
!490 = distinct !{!490, !295}
!491 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 162, atomRank: 2)
!492 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 379, atomRank: 2)
!493 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 383, atomRank: 2)
!494 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 387, atomRank: 2)
!495 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 391, atomRank: 2)
!496 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 395, atomRank: 2)
!497 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 399, atomRank: 2)
!498 = !DILocation(line: 183, column: 19, scope: !486, atomGroup: 400, atomRank: 2)
!499 = !DILocation(line: 183, column: 26, scope: !486, atomGroup: 403, atomRank: 2)
!500 = !DILocation(line: 183, column: 19, scope: !486, atomGroup: 404, atomRank: 2)
!501 = !DILocation(line: 183, column: 14, scope: !486, atomGroup: 405, atomRank: 1)
!502 = !DILocation(line: 183, column: 3, scope: !445, atomGroup: 406, atomRank: 1)
!503 = distinct !{!503, !484, !504}
!504 = !DILocation(line: 183, column: 33, scope: !445)
!505 = !DILocation(line: 184, column: 13, scope: !445, atomGroup: 166, atomRank: 2)
!506 = !DILocation(line: 184, column: 10, scope: !445, atomGroup: 166, atomRank: 1)
!507 = !DILocation(line: 184, column: 8, scope: !445, atomGroup: 165, atomRank: 1)
!508 = !DILocation(line: 185, column: 8, scope: !445)
!509 = !DILocation(line: 185, column: 13, scope: !445, atomGroup: 167, atomRank: 2)
!510 = !DILocation(line: 186, column: 13, scope: !511, atomGroup: 241, atomRank: 1)
!511 = distinct !DILexicalBlock(scope: !445, file: !12, line: 186, column: 3)
!512 = !DILocation(line: 186, column: 3, scope: !445, atomGroup: 242, atomRank: 1)
!513 = !DILocation(line: 186, column: 3, scope: !445)
!514 = !DILocation(line: 186, column: 29, scope: !511)
!515 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 171, atomRank: 2)
!516 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 411, atomRank: 2)
!517 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 415, atomRank: 2)
!518 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 419, atomRank: 2)
!519 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 423, atomRank: 2)
!520 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 427, atomRank: 2)
!521 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 431, atomRank: 2)
!522 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 435, atomRank: 2)
!523 = !DILocation(line: 186, column: 19, scope: !511, atomGroup: 436, atomRank: 2)
!524 = !DILocation(line: 186, column: 3, scope: !445, atomGroup: 438, atomRank: 1)
!525 = distinct !{!525, !513, !526}
!526 = !DILocation(line: 186, column: 33, scope: !445)
!527 = !DILocation(line: 186, column: 3, scope: !445, atomGroup: 170, atomRank: 1)
!528 = !DILocation(line: 186, column: 26, scope: !511, atomGroup: 407, atomRank: 2)
!529 = !DILocation(line: 186, column: 19, scope: !511, atomGroup: 408, atomRank: 2)
!530 = !DILocation(line: 186, column: 3, scope: !445, atomGroup: 410, atomRank: 1)
!531 = distinct !{!531, !295}
!532 = !DILocation(line: 187, column: 10, scope: !445, atomGroup: 175, atomRank: 1)
!533 = !DILocation(line: 187, column: 3, scope: !445)
!534 = !DILocation(line: 187, column: 8, scope: !445, atomGroup: 174, atomRank: 1)
!535 = !DILocation(line: 188, column: 3, scope: !445, atomGroup: 176, atomRank: 1)
!536 = !DILocation(line: 195, column: 14, scope: !537, atomGroup: 235, atomRank: 1)
!537 = distinct !DILexicalBlock(scope: !445, file: !12, line: 195, column: 3)
!538 = !DILocation(line: 195, column: 3, scope: !445, atomGroup: 236, atomRank: 1)
!539 = !DILocation(line: 195, column: 3, scope: !445)
!540 = !DILocation(line: 191, column: 20, scope: !449)
!541 = !DILocation(line: 191, column: 19, scope: !449, atomGroup: 180, atomRank: 2)
!542 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 181, atomRank: 2)
!543 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 181, atomRank: 1)
!544 = !DILocation(line: 193, column: 15, scope: !449, atomGroup: 182, atomRank: 1)
!545 = !DILocation(line: 191, column: 19, scope: !449, atomGroup: 369, atomRank: 2)
!546 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 370, atomRank: 2)
!547 = !DILocation(line: 192, column: 13, scope: !449, atomGroup: 370, atomRank: 1)
!548 = !DILocation(line: 193, column: 15, scope: !449, atomGroup: 371, atomRank: 1)
!549 = !DILocation(line: 190, column: 18, scope: !444, atomGroup: 372, atomRank: 2)
!550 = !DILocation(line: 190, column: 14, scope: !444, atomGroup: 373, atomRank: 1)
!551 = !DILocation(line: 190, column: 3, scope: !445, atomGroup: 374, atomRank: 1)
!552 = distinct !{!552, !447, !553}
!553 = !DILocation(line: 194, column: 3, scope: !445)
!554 = !DILocation(line: 200, column: 3, scope: !445)
!555 = !DILocation(line: 196, column: 20, scope: !556)
!556 = distinct !DILexicalBlock(scope: !537, file: !12, line: 195, column: 22)
!557 = !DILocation(line: 196, column: 12, scope: !556)
!558 = !DILocation(line: 196, column: 19, scope: !556, atomGroup: 188, atomRank: 2)
!559 = !DILocation(line: 197, column: 23, scope: !556)
!560 = !DILocation(line: 197, column: 13, scope: !556, atomGroup: 189, atomRank: 2)
!561 = !DILocation(line: 197, column: 13, scope: !556, atomGroup: 189, atomRank: 1)
!562 = !DILocation(line: 198, column: 15, scope: !556, atomGroup: 190, atomRank: 1)
!563 = !DILocation(line: 195, column: 18, scope: !537, atomGroup: 191, atomRank: 2)
!564 = !DILocation(line: 195, column: 14, scope: !537, atomGroup: 186, atomRank: 1)
!565 = !DILocation(line: 195, column: 3, scope: !445, atomGroup: 187, atomRank: 1)
!566 = distinct !{!566, !539, !567}
!567 = !DILocation(line: 199, column: 3, scope: !445)
!568 = !DILocation(line: 200, column: 38, scope: !569)
!569 = distinct !DILexicalBlock(scope: !445, file: !12, line: 200, column: 3)
!570 = !DILocation(line: 200, column: 35, scope: !569, atomGroup: 197, atomRank: 2)
!571 = !DILocation(line: 200, column: 28, scope: !569, atomGroup: 198, atomRank: 2)
!572 = !DILocation(line: 200, column: 23, scope: !569, atomGroup: 195, atomRank: 1)
!573 = !DILocation(line: 200, column: 3, scope: !445, atomGroup: 196, atomRank: 1)
!574 = distinct !{!574, !554, !575}
!575 = !DILocation(line: 200, column: 42, scope: !445)
!576 = !DILocation(line: 200, scope: !445, atomGroup: 193, atomRank: 1)
!577 = !DILocation(line: 201, column: 8, scope: !578, atomGroup: 200, atomRank: 2)
!578 = distinct !DILexicalBlock(scope: !445, file: !12, line: 201, column: 6)
!579 = !DILocation(line: 0, scope: !578)
!580 = !DILocation(line: 201, column: 8, scope: !578, atomGroup: 200, atomRank: 1)
!581 = !DILocation(line: 202, column: 12, scope: !582, atomGroup: 201, atomRank: 1)
!582 = distinct !DILexicalBlock(scope: !578, file: !12, line: 201, column: 13)
!583 = !DILocation(line: 202, column: 28, scope: !582)
!584 = !DILocation(line: 202, column: 28, scope: !582, atomGroup: 202, atomRank: 2)
!585 = !DILocation(line: 202, column: 21, scope: !582)
!586 = !DILocation(line: 202, column: 26, scope: !582, atomGroup: 202, atomRank: 1)
!587 = !DILocation(line: 202, column: 35, scope: !582)
!588 = !DILocation(line: 202, column: 40, scope: !582, atomGroup: 203, atomRank: 1)
!589 = !DILocation(line: 203, column: 3, scope: !582)
!590 = !DILocation(line: 204, column: 14, scope: !591, atomGroup: 204, atomRank: 2)
!591 = distinct !DILexicalBlock(scope: !578, file: !12, line: 203, column: 10)
!592 = !DILocation(line: 204, column: 12, scope: !591, atomGroup: 204, atomRank: 1)
!593 = !DILocation(line: 204, column: 30, scope: !591)
!594 = !DILocation(line: 204, column: 29, scope: !591, atomGroup: 205, atomRank: 2)
!595 = !DILocation(line: 204, column: 22, scope: !591)
!596 = !DILocation(line: 204, column: 27, scope: !591, atomGroup: 205, atomRank: 1)
!597 = !DILocation(line: 204, column: 44, scope: !591, atomGroup: 206, atomRank: 2)
!598 = !DILocation(line: 204, column: 37, scope: !591)
!599 = !DILocation(line: 204, column: 42, scope: !591, atomGroup: 206, atomRank: 1)
!600 = !DILocation(line: 207, column: 10, scope: !37, atomGroup: 208, atomRank: 2)
!601 = !DILocation(line: 208, column: 1, scope: !37)
!602 = !DILocation(line: 207, column: 2, scope: !37, atomGroup: 208, atomRank: 1)
!603 = !DISubprogram(name: "Port_scalbnf", scope: !12, file: !12, line: 93, type: !604, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!604 = !DISubroutineType(types: !605)
!605 = !{!8}
!606 = !DISubprogram(name: "Port_floorf", scope: !607, file: !607, line: 12, type: !608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!608 = !DISubroutineType(types: !609)
!609 = !{!5, !5}
