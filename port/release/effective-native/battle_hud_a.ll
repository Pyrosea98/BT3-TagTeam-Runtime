; ModuleID = '/tmp/bt3/src/battle/hud_a.c'
source_filename = "/tmp/bt3/src/battle/hud_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.HudTex = type { [40 x i8], i32, [20 x i8] }

@gHud = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gCommonRes = external local_unnamed_addr global i32, align 4
@__const.Hud_PreUpdate.tbl = private unnamed_addr constant [16 x i32] [i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3], align 16
@__const.Hud_PreUpdate.kindOfs = private unnamed_addr constant [4 x i32] [i32 0, i32 0, i32 1, i32 2], align 16
@__const.Hud_PreUpdate.map = private unnamed_addr constant [4 x i32] [i32 3, i32 2, i32 1, i32 0], align 16
@.str = private unnamed_addr constant [14 x i8] c"mod_hud_style\00", align 1, !dbg !91
@.str.1 = private unnamed_addr constant [18 x i8] c"mod_clash_buttons\00", align 1, !dbg !98

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ClearTexMarks() local_unnamed_addr #0 !dbg !139 {
    #dbg_value(i32 0, !143, !DIExpression(), !151)
  %1 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !152
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !153
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !152
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !154
    #dbg_value(i32 %4, !145, !DIExpression(), !155)
    #dbg_value(i32 0, !144, !DIExpression(), !151)
  %5 = icmp sgt i32 %4, 0, !dbg !156
  br i1 %5, label %6, label %65, !dbg !157

6:                                                ; preds = %0
  %7 = and i32 %4, 3, !dbg !158
  %8 = icmp ult i32 %4, 4, !dbg !158
  br i1 %8, label %47, label %9, !dbg !158

9:                                                ; preds = %6
  %10 = and i32 %4, 2147483644, !dbg !158
  br label %11, !dbg !158

11:                                               ; preds = %11, %9
  %12 = phi i32 [ 0, %9 ], [ %42, %11 ]
  %13 = phi i32 [ 0, %9 ], [ %43, %11 ]
    #dbg_value(i32 %12, !144, !DIExpression(), !151)
  %14 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !160
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !159
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !161
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !161
  %19 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %18, i32 %12, !dbg !162
    #dbg_value(ptr addrspace(271) %19, !148, !DIExpression(), !163)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !165
    #dbg_value(i32 %12, !144, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !151)
  %21 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 28, !dbg !160
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !159
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !161
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !161
  %26 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %25, i32 %12, !dbg !166
    #dbg_value(ptr addrspace(271) %26, !148, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !163)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 104, !dbg !164
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !167
    #dbg_value(i32 %12, !144, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !151)
  %28 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !160
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !159
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !161
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !161
  %33 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %32, i32 %12, !dbg !168
    #dbg_value(ptr addrspace(271) %33, !148, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !163)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 168, !dbg !164
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !169
    #dbg_value(i32 %12, !144, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !151)
  %35 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 28, !dbg !160
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !159
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !161
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !161
  %40 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %39, i32 %12, !dbg !170
    #dbg_value(ptr addrspace(271) %40, !148, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !163)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 232, !dbg !164
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !171
  %42 = add nuw nsw i32 %12, 4, !dbg !172
    #dbg_value(i32 %42, !144, !DIExpression(), !151)
  %43 = add i32 %13, 4, !dbg !173
  %44 = icmp eq i32 %43, %10, !dbg !173
  br i1 %44, label %45, label %11, !dbg !173, !llvm.loop !174

45:                                               ; preds = %11
  %46 = icmp eq i32 %7, 0, !dbg !158
  br i1 %46, label %63, label %47, !dbg !158

47:                                               ; preds = %45, %6
  %48 = phi i32 [ 0, %6 ], [ %42, %45 ]
  %49 = icmp ne i32 %7, 0, !dbg !176
  tail call void @llvm.assume(i1 %49), !dbg !176
  br label %50, !dbg !176

50:                                               ; preds = %50, %47
  %51 = phi i32 [ %60, %50 ], [ %48, %47 ]
  %52 = phi i32 [ %61, %50 ], [ 0, %47 ]
    #dbg_value(i32 %51, !144, !DIExpression(), !151)
  %53 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 28, !dbg !160
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !159
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !161
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !161
  %58 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %57, i32 %51, !dbg !177
    #dbg_value(ptr addrspace(271) %58, !148, !DIExpression(), !163)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !178
  %60 = add nuw nsw i32 %51, 1, !dbg !179
    #dbg_value(i32 %60, !144, !DIExpression(), !151)
  %61 = add i32 %52, 1, !dbg !180
  %62 = icmp eq i32 %61, %7, !dbg !180
  br i1 %62, label %63, label %50, !dbg !180, !llvm.loop !181

63:                                               ; preds = %50, %45
  %64 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !152
  br label %65, !dbg !183

65:                                               ; preds = %63, %0
  %66 = phi ptr addrspace(271) [ %64, %63 ], [ %1, %0 ], !dbg !152
    #dbg_value(i32 1, !143, !DIExpression(), !151)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 32, !dbg !152
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !152
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !184
    #dbg_value(i32 %69, !145, !DIExpression(), !155)
    #dbg_value(i32 0, !144, !DIExpression(), !151)
  %70 = icmp sgt i32 %69, 0, !dbg !185
  br i1 %70, label %71, label %130, !dbg !186

71:                                               ; preds = %65
  %72 = and i32 %69, 3, !dbg !158
  %73 = icmp ult i32 %69, 4, !dbg !158
  br i1 %73, label %112, label %74, !dbg !158

74:                                               ; preds = %71
  %75 = and i32 %69, 2147483644, !dbg !158
  br label %76, !dbg !158

76:                                               ; preds = %76, %74
  %77 = phi i32 [ 0, %74 ], [ %107, %76 ]
  %78 = phi i32 [ 0, %74 ], [ %108, %76 ]
    #dbg_value(i32 %77, !144, !DIExpression(), !151)
  %79 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 32, !dbg !159
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !159
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !161
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !161
  %84 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %83, i32 %77, !dbg !187
    #dbg_value(ptr addrspace(271) %84, !148, !DIExpression(), !163)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %85, align 4, !dbg !188
    #dbg_value(i32 %77, !144, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !151)
  %86 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 32, !dbg !159
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !159
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !161
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !161
  %91 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %90, i32 %77, !dbg !189
    #dbg_value(ptr addrspace(271) %91, !148, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !163)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 104, !dbg !164
  store i32 0, ptr addrspace(271) %92, align 4, !dbg !190
    #dbg_value(i32 %77, !144, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !151)
  %93 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 32, !dbg !159
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !159
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !161
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !161
  %98 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %97, i32 %77, !dbg !191
    #dbg_value(ptr addrspace(271) %98, !148, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !163)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 168, !dbg !164
  store i32 0, ptr addrspace(271) %99, align 4, !dbg !192
    #dbg_value(i32 %77, !144, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !151)
  %100 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 32, !dbg !159
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !159
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !161
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !161
  %105 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %104, i32 %77, !dbg !193
    #dbg_value(ptr addrspace(271) %105, !148, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !163)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 232, !dbg !164
  store i32 0, ptr addrspace(271) %106, align 4, !dbg !194
  %107 = add nuw nsw i32 %77, 4, !dbg !195
    #dbg_value(i32 %107, !144, !DIExpression(), !151)
  %108 = add i32 %78, 4, !dbg !196
  %109 = icmp eq i32 %108, %75, !dbg !196
  br i1 %109, label %110, label %76, !dbg !196, !llvm.loop !174

110:                                              ; preds = %76
  %111 = icmp eq i32 %72, 0, !dbg !158
  br i1 %111, label %128, label %112, !dbg !158

112:                                              ; preds = %110, %71
  %113 = phi i32 [ 0, %71 ], [ %107, %110 ]
  %114 = icmp ne i32 %72, 0, !dbg !197
  tail call void @llvm.assume(i1 %114), !dbg !197
  br label %115, !dbg !197

115:                                              ; preds = %115, %112
  %116 = phi i32 [ %125, %115 ], [ %113, %112 ]
  %117 = phi i32 [ %126, %115 ], [ 0, %112 ]
    #dbg_value(i32 %116, !144, !DIExpression(), !151)
  %118 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 32, !dbg !159
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !159
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !161
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !161
  %123 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %122, i32 %116, !dbg !198
    #dbg_value(ptr addrspace(271) %123, !148, !DIExpression(), !163)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %124, align 4, !dbg !199
  %125 = add nuw nsw i32 %116, 1, !dbg !200
    #dbg_value(i32 %125, !144, !DIExpression(), !151)
  %126 = add i32 %117, 1, !dbg !201
  %127 = icmp eq i32 %126, %72, !dbg !201
  br i1 %127, label %128, label %115, !dbg !201, !llvm.loop !202

128:                                              ; preds = %115, %110
  %129 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !152
  br label %130, !dbg !203

130:                                              ; preds = %128, %65
  %131 = phi ptr addrspace(271) [ %129, %128 ], [ %66, %65 ], !dbg !152
    #dbg_value(i32 2, !143, !DIExpression(), !151)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 36, !dbg !152
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !152
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !204
    #dbg_value(i32 %134, !145, !DIExpression(), !155)
    #dbg_value(i32 0, !144, !DIExpression(), !151)
  %135 = icmp sgt i32 %134, 0, !dbg !205
  br i1 %135, label %136, label %195, !dbg !206

136:                                              ; preds = %130
  %137 = and i32 %134, 3, !dbg !158
  %138 = icmp ult i32 %134, 4, !dbg !158
  br i1 %138, label %177, label %139, !dbg !158

139:                                              ; preds = %136
  %140 = and i32 %134, 2147483644, !dbg !158
  br label %141, !dbg !158

141:                                              ; preds = %141, %139
  %142 = phi i32 [ 0, %139 ], [ %172, %141 ]
  %143 = phi i32 [ 0, %139 ], [ %173, %141 ]
    #dbg_value(i32 %142, !144, !DIExpression(), !151)
  %144 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 36, !dbg !159
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !159
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !161
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !161
  %149 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %148, i32 %142, !dbg !207
    #dbg_value(ptr addrspace(271) %149, !148, !DIExpression(), !163)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %150, align 4, !dbg !208
    #dbg_value(i32 %142, !144, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !151)
  %151 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 36, !dbg !159
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !159
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 16, !dbg !161
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !161
  %156 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %155, i32 %142, !dbg !209
    #dbg_value(ptr addrspace(271) %156, !148, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !163)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 104, !dbg !164
  store i32 0, ptr addrspace(271) %157, align 4, !dbg !210
    #dbg_value(i32 %142, !144, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !151)
  %158 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 36, !dbg !159
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !159
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 16, !dbg !161
  %162 = load ptr addrspace(271), ptr addrspace(271) %161, align 4, !dbg !161
  %163 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %162, i32 %142, !dbg !211
    #dbg_value(ptr addrspace(271) %163, !148, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !163)
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 168, !dbg !164
  store i32 0, ptr addrspace(271) %164, align 4, !dbg !212
    #dbg_value(i32 %142, !144, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !151)
  %165 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 36, !dbg !159
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !159
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 16, !dbg !161
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !161
  %170 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %169, i32 %142, !dbg !213
    #dbg_value(ptr addrspace(271) %170, !148, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !163)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 232, !dbg !164
  store i32 0, ptr addrspace(271) %171, align 4, !dbg !214
  %172 = add nuw nsw i32 %142, 4, !dbg !215
    #dbg_value(i32 %172, !144, !DIExpression(), !151)
  %173 = add i32 %143, 4, !dbg !216
  %174 = icmp eq i32 %173, %140, !dbg !216
  br i1 %174, label %175, label %141, !dbg !216, !llvm.loop !174

175:                                              ; preds = %141
  %176 = icmp eq i32 %137, 0, !dbg !158
  br i1 %176, label %193, label %177, !dbg !158

177:                                              ; preds = %175, %136
  %178 = phi i32 [ 0, %136 ], [ %172, %175 ]
  %179 = icmp ne i32 %137, 0, !dbg !217
  tail call void @llvm.assume(i1 %179), !dbg !217
  br label %180, !dbg !217

180:                                              ; preds = %180, %177
  %181 = phi i32 [ %190, %180 ], [ %178, %177 ]
  %182 = phi i32 [ %191, %180 ], [ 0, %177 ]
    #dbg_value(i32 %181, !144, !DIExpression(), !151)
  %183 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 36, !dbg !159
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !159
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 16, !dbg !161
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 4, !dbg !161
  %188 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %187, i32 %181, !dbg !218
    #dbg_value(ptr addrspace(271) %188, !148, !DIExpression(), !163)
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %189, align 4, !dbg !219
  %190 = add nuw nsw i32 %181, 1, !dbg !220
    #dbg_value(i32 %190, !144, !DIExpression(), !151)
  %191 = add i32 %182, 1, !dbg !221
  %192 = icmp eq i32 %191, %137, !dbg !221
  br i1 %192, label %193, label %180, !dbg !221, !llvm.loop !222

193:                                              ; preds = %180, %175
  %194 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !152
  br label %195, !dbg !223

195:                                              ; preds = %193, %130
  %196 = phi ptr addrspace(271) [ %194, %193 ], [ %131, %130 ], !dbg !152
    #dbg_value(i32 3, !143, !DIExpression(), !151)
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 40, !dbg !152
  %198 = load ptr addrspace(271), ptr addrspace(271) %197, align 4, !dbg !152
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !224
    #dbg_value(i32 %199, !145, !DIExpression(), !155)
    #dbg_value(i32 0, !144, !DIExpression(), !151)
  %200 = icmp sgt i32 %199, 0, !dbg !225
  br i1 %200, label %201, label %260, !dbg !226

201:                                              ; preds = %195
  %202 = and i32 %199, 3, !dbg !158
  %203 = icmp ult i32 %199, 4, !dbg !158
  br i1 %203, label %242, label %204, !dbg !158

204:                                              ; preds = %201
  %205 = and i32 %199, 2147483644, !dbg !158
  br label %206, !dbg !158

206:                                              ; preds = %206, %204
  %207 = phi i32 [ 0, %204 ], [ %237, %206 ]
  %208 = phi i32 [ 0, %204 ], [ %238, %206 ]
    #dbg_value(i32 %207, !144, !DIExpression(), !151)
  %209 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 40, !dbg !159
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !159
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 16, !dbg !161
  %213 = load ptr addrspace(271), ptr addrspace(271) %212, align 4, !dbg !161
  %214 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %213, i32 %207, !dbg !227
    #dbg_value(ptr addrspace(271) %214, !148, !DIExpression(), !163)
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %215, align 4, !dbg !228
    #dbg_value(i32 %207, !144, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !151)
  %216 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 40, !dbg !159
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !159
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !161
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !161
  %221 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %220, i32 %207, !dbg !229
    #dbg_value(ptr addrspace(271) %221, !148, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !163)
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 104, !dbg !164
  store i32 0, ptr addrspace(271) %222, align 4, !dbg !230
    #dbg_value(i32 %207, !144, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !151)
  %223 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 40, !dbg !159
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !159
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 16, !dbg !161
  %227 = load ptr addrspace(271), ptr addrspace(271) %226, align 4, !dbg !161
  %228 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %227, i32 %207, !dbg !231
    #dbg_value(ptr addrspace(271) %228, !148, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !163)
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 168, !dbg !164
  store i32 0, ptr addrspace(271) %229, align 4, !dbg !232
    #dbg_value(i32 %207, !144, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !151)
  %230 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 40, !dbg !159
  %232 = load ptr addrspace(271), ptr addrspace(271) %231, align 4, !dbg !159
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 16, !dbg !161
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !161
  %235 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %234, i32 %207, !dbg !233
    #dbg_value(ptr addrspace(271) %235, !148, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !163)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 232, !dbg !164
  store i32 0, ptr addrspace(271) %236, align 4, !dbg !234
  %237 = add nuw nsw i32 %207, 4, !dbg !235
    #dbg_value(i32 %237, !144, !DIExpression(), !151)
  %238 = add i32 %208, 4, !dbg !236
  %239 = icmp eq i32 %238, %205, !dbg !236
  br i1 %239, label %240, label %206, !dbg !236, !llvm.loop !174

240:                                              ; preds = %206
  %241 = icmp eq i32 %202, 0, !dbg !158
  br i1 %241, label %258, label %242, !dbg !158

242:                                              ; preds = %240, %201
  %243 = phi i32 [ 0, %201 ], [ %237, %240 ]
  %244 = icmp ne i32 %202, 0, !dbg !237
  tail call void @llvm.assume(i1 %244), !dbg !237
  br label %245, !dbg !237

245:                                              ; preds = %245, %242
  %246 = phi i32 [ %255, %245 ], [ %243, %242 ]
  %247 = phi i32 [ %256, %245 ], [ 0, %242 ]
    #dbg_value(i32 %246, !144, !DIExpression(), !151)
  %248 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 40, !dbg !159
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !159
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 16, !dbg !161
  %252 = load ptr addrspace(271), ptr addrspace(271) %251, align 4, !dbg !161
  %253 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %252, i32 %246, !dbg !238
    #dbg_value(ptr addrspace(271) %253, !148, !DIExpression(), !163)
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %254, align 4, !dbg !239
  %255 = add nuw nsw i32 %246, 1, !dbg !240
    #dbg_value(i32 %255, !144, !DIExpression(), !151)
  %256 = add i32 %247, 1, !dbg !241
  %257 = icmp eq i32 %256, %202, !dbg !241
  br i1 %257, label %258, label %245, !dbg !241, !llvm.loop !242

258:                                              ; preds = %245, %240
  %259 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !152
  br label %260, !dbg !243

260:                                              ; preds = %258, %195
  %261 = phi ptr addrspace(271) [ %259, %258 ], [ %196, %195 ], !dbg !152
    #dbg_value(i32 4, !143, !DIExpression(), !151)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 44, !dbg !152
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !152
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !244
    #dbg_value(i32 %264, !145, !DIExpression(), !155)
    #dbg_value(i32 0, !144, !DIExpression(), !151)
  %265 = icmp sgt i32 %264, 0, !dbg !245
  br i1 %265, label %266, label %323, !dbg !246

266:                                              ; preds = %260
  %267 = and i32 %264, 3, !dbg !158
  %268 = icmp ult i32 %264, 4, !dbg !158
  br i1 %268, label %307, label %269, !dbg !158

269:                                              ; preds = %266
  %270 = and i32 %264, 2147483644, !dbg !158
  br label %271, !dbg !158

271:                                              ; preds = %271, %269
  %272 = phi i32 [ 0, %269 ], [ %302, %271 ]
  %273 = phi i32 [ 0, %269 ], [ %303, %271 ]
    #dbg_value(i32 %272, !144, !DIExpression(), !151)
  %274 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 44, !dbg !159
  %276 = load ptr addrspace(271), ptr addrspace(271) %275, align 4, !dbg !159
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 16, !dbg !161
  %278 = load ptr addrspace(271), ptr addrspace(271) %277, align 4, !dbg !161
  %279 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %278, i32 %272, !dbg !247
    #dbg_value(ptr addrspace(271) %279, !148, !DIExpression(), !163)
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %280, align 4, !dbg !248
    #dbg_value(i32 %272, !144, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !151)
  %281 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 44, !dbg !159
  %283 = load ptr addrspace(271), ptr addrspace(271) %282, align 4, !dbg !159
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 16, !dbg !161
  %285 = load ptr addrspace(271), ptr addrspace(271) %284, align 4, !dbg !161
  %286 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %285, i32 %272, !dbg !249
    #dbg_value(ptr addrspace(271) %286, !148, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !163)
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 104, !dbg !164
  store i32 0, ptr addrspace(271) %287, align 4, !dbg !250
    #dbg_value(i32 %272, !144, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !151)
  %288 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 44, !dbg !159
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !159
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 16, !dbg !161
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !161
  %293 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %292, i32 %272, !dbg !251
    #dbg_value(ptr addrspace(271) %293, !148, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !163)
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 168, !dbg !164
  store i32 0, ptr addrspace(271) %294, align 4, !dbg !252
    #dbg_value(i32 %272, !144, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !151)
  %295 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 44, !dbg !159
  %297 = load ptr addrspace(271), ptr addrspace(271) %296, align 4, !dbg !159
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 16, !dbg !161
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !161
  %300 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %299, i32 %272, !dbg !253
    #dbg_value(ptr addrspace(271) %300, !148, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !163)
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 232, !dbg !164
  store i32 0, ptr addrspace(271) %301, align 4, !dbg !254
  %302 = add nuw nsw i32 %272, 4, !dbg !255
    #dbg_value(i32 %302, !144, !DIExpression(), !151)
  %303 = add i32 %273, 4, !dbg !256
  %304 = icmp eq i32 %303, %270, !dbg !256
  br i1 %304, label %305, label %271, !dbg !256, !llvm.loop !174

305:                                              ; preds = %271
  %306 = icmp eq i32 %267, 0, !dbg !158
  br i1 %306, label %323, label %307, !dbg !158

307:                                              ; preds = %305, %266
  %308 = phi i32 [ 0, %266 ], [ %302, %305 ]
  %309 = icmp ne i32 %267, 0, !dbg !257
  tail call void @llvm.assume(i1 %309), !dbg !257
  br label %310, !dbg !257

310:                                              ; preds = %310, %307
  %311 = phi i32 [ %320, %310 ], [ %308, %307 ]
  %312 = phi i32 [ %321, %310 ], [ 0, %307 ]
    #dbg_value(i32 %311, !144, !DIExpression(), !151)
  %313 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !159
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 44, !dbg !159
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !159
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 16, !dbg !161
  %317 = load ptr addrspace(271), ptr addrspace(271) %316, align 4, !dbg !161
  %318 = getelementptr inbounds nuw %struct.HudTex, ptr addrspace(271) %317, i32 %311, !dbg !258
    #dbg_value(ptr addrspace(271) %318, !148, !DIExpression(), !163)
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 40, !dbg !164
  store i32 0, ptr addrspace(271) %319, align 4, !dbg !259
  %320 = add nuw nsw i32 %311, 1, !dbg !260
    #dbg_value(i32 %320, !144, !DIExpression(), !151)
  %321 = add i32 %312, 1, !dbg !261
  %322 = icmp eq i32 %321, %267, !dbg !261
  br i1 %322, label %323, label %310, !dbg !261, !llvm.loop !262

323:                                              ; preds = %305, %310, %260
    #dbg_value(i32 5, !143, !DIExpression(), !151)
  ret void, !dbg !263
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNode_Update(ptr noundef %0) local_unnamed_addr #2 !dbg !264 {
    #dbg_value(ptr %0, !266, !DIExpression(), !268)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !269
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !269
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !271
  br i1 %4, label %6, label %5, !dbg !272

5:                                                ; preds = %1
  %p32fix.1 = addrspacecast ptr addrspace(271) %3 to ptr
  tail call void %p32fix.1(ptr noundef nonnull %0) #8, !dbg !273
  br label %6, !dbg !275

6:                                                ; preds = %5, %1
    #dbg_value(i32 0, !267, !DIExpression(), !268)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %8 = load i32, ptr %7, align 4, !dbg !276
  %9 = icmp eq i32 %8, 0, !dbg !278
  br i1 %9, label %21, label %10, !dbg !279

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 44
  br label %12, !dbg !279

12:                                               ; preds = %10, %12
  %13 = phi i32 [ 0, %10 ], [ %18, %12 ]
    #dbg_value(i32 %13, !267, !DIExpression(), !268)
  %14 = load ptr addrspace(271), ptr %11, align 4, !dbg !280
  %15 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %14, i32 %13, !dbg !282
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !282
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !282
  tail call void @HudNode_Update(ptr noundef %17) #9, !dbg !283
  %18 = add nuw i32 %13, 1, !dbg !284
    #dbg_value(i32 %18, !267, !DIExpression(), !268)
  %19 = load i32, ptr %7, align 4, !dbg !276
  %20 = icmp ult i32 %18, %19, !dbg !285
  br i1 %20, label %12, label %21, !dbg !286, !llvm.loop !287

21:                                               ; preds = %12, %6
  ret void, !dbg !290
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNode_Draw(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !291 {
  %3 = alloca [4 x float], align 16, !DIAssignID !307
    #dbg_assign(i1 poison, !297, !DIExpression(), !307, ptr %3, !DIExpression(), !308)
  %4 = alloca [4 x [4 x float]], align 16, !DIAssignID !309
    #dbg_assign(i1 poison, !301, !DIExpression(), !309, ptr %4, !DIExpression(), !308)
  %5 = alloca [4 x [4 x float]], align 16, !DIAssignID !310
    #dbg_assign(i1 poison, !305, !DIExpression(), !310, ptr %5, !DIExpression(), !308)
    #dbg_value(ptr %0, !295, !DIExpression(), !308)
    #dbg_value(i32 %1, !296, !DIExpression(), !308)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !311
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !312
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !313
  %6 = load i32, ptr %0, align 4, !dbg !314
  %7 = and i32 %6, 1, !dbg !316
  %8 = icmp eq i32 %7, 0, !dbg !317
  br i1 %8, label %9, label %92, !dbg !318

9:                                                ; preds = %2
  %10 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !319
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !321
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !321
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !319
  %14 = icmp eq ptr %0, %13, !dbg !322
  br i1 %14, label %15, label %17, !dbg !323

15:                                               ; preds = %9
  tail call void @Port_GsMarker(i32 noundef 18) #8, !dbg !324
  %16 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !326
  br label %17, !dbg !328

17:                                               ; preds = %15, %9
  %18 = phi ptr addrspace(271) [ %16, %15 ], [ %10, %9 ], !dbg !326
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !329
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !329
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !326
  %22 = icmp eq ptr %0, %21, !dbg !330
  br i1 %22, label %23, label %25, !dbg !331

23:                                               ; preds = %17
  tail call void @Port_GsMarker(i32 noundef 24) #8, !dbg !332
  %24 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !334
  br label %25, !dbg !336

25:                                               ; preds = %23, %17
  %26 = phi ptr addrspace(271) [ %24, %23 ], [ %18, %17 ], !dbg !334
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !337
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !337
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !334
  %30 = icmp eq ptr %0, %29, !dbg !338
  br i1 %30, label %31, label %32, !dbg !339

31:                                               ; preds = %25
  tail call void @Port_GsMarker(i32 noundef 20) #8, !dbg !340
  br label %32, !dbg !342

32:                                               ; preds = %31, %25
  tail call void @Vu0Cur_Push() #8, !dbg !343
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !344
  %34 = load i32, ptr %33, align 4, !dbg !344
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !345
  %36 = load i32, ptr %35, align 4, !dbg !345
  %37 = add nsw i32 %36, %34, !dbg !346
  %38 = sitofp i32 %37 to float, !dbg !347
  store float %38, ptr %3, align 16, !dbg !348, !DIAssignID !349
    #dbg_assign(float %38, !297, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !349, ptr %3, !DIExpression(), !308)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !350
  %40 = load i32, ptr %39, align 4, !dbg !350
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !351
  %42 = load i32, ptr %41, align 4, !dbg !351
  %43 = add nsw i32 %42, %40, !dbg !352
  %44 = sitofp i32 %43 to float, !dbg !353
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !354
  store float %44, ptr %45, align 4, !dbg !355, !DIAssignID !356
    #dbg_assign(float %44, !297, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !356, ptr %45, !DIExpression(), !308)
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !357
  store float 0.000000e+00, ptr %46, align 8, !dbg !358, !DIAssignID !359
    #dbg_assign(float 0.000000e+00, !297, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !359, ptr %46, !DIExpression(), !308)
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !360
  store float 1.000000e+00, ptr %47, align 4, !dbg !361, !DIAssignID !362
    #dbg_assign(float 1.000000e+00, !297, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !362, ptr %47, !DIExpression(), !308)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #8, !dbg !363
  call void @Mtx_Translate(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %3) #8, !dbg !364
  call void @Vu0Cur_MulMtx(ptr noundef nonnull %4) #8, !dbg !365
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #8, !dbg !366
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !367
  %49 = load float, ptr %48, align 4, !dbg !367
  call void @Mtx_RotateZ(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %49) #8, !dbg !368
  call void @Vu0Cur_MulMtx(ptr noundef nonnull %4) #8, !dbg !369
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !370
  %51 = load ptr addrspace(271), ptr %50, align 4, !dbg !370
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !372
  br i1 %52, label %63, label %53, !dbg !373

53:                                               ; preds = %32
  call void @Vu0Cur_Push() #8, !dbg !374
  %54 = icmp eq i32 %1, 0, !dbg !376
  br i1 %54, label %55, label %59, !dbg !378

55:                                               ; preds = %53
  %56 = load i32, ptr %0, align 4, !dbg !379
  %57 = and i32 %56, 2, !dbg !380
  %58 = icmp eq i32 %57, 0, !dbg !381
  br i1 %58, label %61, label %59, !dbg !382

59:                                               ; preds = %55, %53
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #8, !dbg !383
  store float -1.000000e+00, ptr %5, align 16, !dbg !385, !DIAssignID !386
    #dbg_assign(float -1.000000e+00, !305, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !386, ptr %5, !DIExpression(), !308)
  %60 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !387
  store float 5.110000e+02, ptr %60, align 16, !dbg !388, !DIAssignID !389
    #dbg_assign(float 5.110000e+02, !305, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !389, ptr %60, !DIExpression(), !308)
  call void @Vu0Cur_MulMtxRev(ptr noundef nonnull %5) #8, !dbg !390
  br label %61, !dbg !391

61:                                               ; preds = %59, %55
  %62 = load ptr addrspace(271), ptr %50, align 4, !dbg !392
  %p32fix.2 = addrspacecast ptr addrspace(271) %62 to ptr
  call void %p32fix.2(ptr noundef nonnull %0) #8, !dbg !393
  call void @Vu0Cur_Pop() #8, !dbg !394
  br label %63, !dbg !395

63:                                               ; preds = %61, %32
    #dbg_value(i32 0, !306, !DIExpression(), !308)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %65 = load i32, ptr %64, align 4, !dbg !396
  %66 = icmp eq i32 %65, 0, !dbg !398
  br i1 %66, label %85, label %67, !dbg !399

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %69 = icmp eq i32 %1, 0
  br label %70, !dbg !399

70:                                               ; preds = %67, %80
  %71 = phi i32 [ 0, %67 ], [ %82, %80 ]
    #dbg_value(i32 %71, !306, !DIExpression(), !308)
  %72 = load ptr addrspace(271), ptr %68, align 4, !dbg !400
  %73 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %72, i32 %71, !dbg !402
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !402
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !402
  br i1 %69, label %76, label %80, !dbg !403

76:                                               ; preds = %70
  %77 = load i32, ptr %0, align 4, !dbg !404
  %78 = lshr i32 %77, 1, !dbg !405
  %79 = and i32 %78, 1, !dbg !405
  br label %80, !dbg !406

80:                                               ; preds = %76, %70
  %81 = phi i32 [ 1, %70 ], [ %79, %76 ]
  call void @HudNode_Draw(ptr noundef %75, i32 noundef %81) #9, !dbg !407
  %82 = add nuw i32 %71, 1, !dbg !408
    #dbg_value(i32 %82, !306, !DIExpression(), !308)
  %83 = load i32, ptr %64, align 4, !dbg !396
  %84 = icmp ult i32 %82, %83, !dbg !409
  br i1 %84, label %70, label %85, !dbg !410, !llvm.loop !411

85:                                               ; preds = %80, %63
  call void @Vu0Cur_Pop() #8, !dbg !414
  %86 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !415
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 12, !dbg !417
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !417
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !415
  %90 = icmp eq ptr %0, %89, !dbg !418
  br i1 %90, label %91, label %92, !dbg !419

91:                                               ; preds = %85
  call void @Port_GsMarker(i32 noundef 18) #8, !dbg !420
  br label %92, !dbg !422

92:                                               ; preds = %85, %91, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !423
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !423
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !423
  ret void, !dbg !424
}

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !433 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !437 dso_local void @Vu0Cur_MulMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local void @Vu0Cur_MulMtxRev(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_SetReplayMode(i32 noundef %0) local_unnamed_addr #4 !dbg !443 {
    #dbg_value(i32 %0, !445, !DIExpression(), !446)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !447
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 52, !dbg !448
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !449
  ret void, !dbg !450
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowAll(i32 noundef %0) local_unnamed_addr #5 !dbg !451 {
    #dbg_value(i32 %0, !453, !DIExpression(), !454)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !455
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !456
  %4 = trunc i32 %0 to i8, !dbg !457
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !457
  %6 = and i8 %4, 1, !dbg !457
  %7 = and i8 %5, -2, !dbg !457
  %8 = or disjoint i8 %7, %6, !dbg !458
  store i8 %8, ptr addrspace(271) %3, align 4, !dbg !459
  %9 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !460
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !461
  %11 = load i8, ptr addrspace(271) %10, align 4, !dbg !462
  %12 = shl nuw nsw i8 %6, 1, !dbg !462
  %13 = and i8 %11, -3, !dbg !462
  %14 = or disjoint i8 %13, %12, !dbg !463
  store i8 %14, ptr addrspace(271) %10, align 4, !dbg !464
  %15 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !465
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 48, !dbg !466
  %17 = load i8, ptr addrspace(271) %16, align 4, !dbg !467
  %18 = shl nuw nsw i8 %6, 2, !dbg !467
  %19 = and i8 %17, -5, !dbg !467
  %20 = or disjoint i8 %19, %18, !dbg !468
  store i8 %20, ptr addrspace(271) %16, align 4, !dbg !469
  %21 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !470
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !471
  %23 = load i8, ptr addrspace(271) %22, align 4, !dbg !472
  %24 = shl nuw nsw i8 %6, 3, !dbg !472
  %25 = and i8 %23, -9, !dbg !472
  %26 = or disjoint i8 %25, %24, !dbg !473
  store i8 %26, ptr addrspace(271) %22, align 4, !dbg !474
  %27 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !475
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 48, !dbg !476
  %29 = load i8, ptr addrspace(271) %28, align 4, !dbg !477
  %30 = shl nuw nsw i8 %6, 4, !dbg !477
  %31 = and i8 %29, -17, !dbg !477
  %32 = or disjoint i8 %31, %30, !dbg !478
  store i8 %32, ptr addrspace(271) %28, align 4, !dbg !479
  ret void, !dbg !480
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowGauges(i32 noundef %0) local_unnamed_addr #5 !dbg !481 {
    #dbg_value(i32 %0, !483, !DIExpression(), !484)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !485
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !486
  %4 = trunc i32 %0 to i8, !dbg !487
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !487
  %6 = and i8 %4, 1, !dbg !487
  %7 = and i8 %5, -2, !dbg !487
  %8 = or disjoint i8 %7, %6, !dbg !488
  store i8 %8, ptr addrspace(271) %3, align 4, !dbg !489
  ret void, !dbg !490
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowTimer(i32 noundef %0) local_unnamed_addr #5 !dbg !491 {
    #dbg_value(i32 %0, !493, !DIExpression(), !494)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !495
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !496
  %4 = trunc i32 %0 to i8, !dbg !497
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !497
  %6 = shl i8 %4, 1, !dbg !497
  %7 = and i8 %6, 2, !dbg !497
  %8 = and i8 %5, -3, !dbg !497
  %9 = or disjoint i8 %8, %7, !dbg !498
  store i8 %9, ptr addrspace(271) %3, align 4, !dbg !499
  ret void, !dbg !500
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowNotice(i32 noundef %0) local_unnamed_addr #5 !dbg !501 {
    #dbg_value(i32 %0, !503, !DIExpression(), !504)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !505
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !506
  %4 = trunc i32 %0 to i8, !dbg !507
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !507
  %6 = shl i8 %4, 2, !dbg !507
  %7 = and i8 %6, 4, !dbg !507
  %8 = and i8 %5, -5, !dbg !507
  %9 = or disjoint i8 %8, %7, !dbg !508
  store i8 %9, ptr addrspace(271) %3, align 4, !dbg !509
  ret void, !dbg !510
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowCombo(i32 noundef %0) local_unnamed_addr #5 !dbg !511 {
    #dbg_value(i32 %0, !513, !DIExpression(), !514)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !515
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !516
  %4 = trunc i32 %0 to i8, !dbg !517
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !517
  %6 = shl i8 %4, 3, !dbg !517
  %7 = and i8 %6, 8, !dbg !517
  %8 = and i8 %5, -9, !dbg !517
  %9 = or disjoint i8 %8, %7, !dbg !518
  store i8 %9, ptr addrspace(271) %3, align 4, !dbg !519
  ret void, !dbg !520
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Hud_ShowPrompt(i32 noundef %0) local_unnamed_addr #5 !dbg !521 {
    #dbg_value(i32 %0, !523, !DIExpression(), !524)
  %2 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !525
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !526
  %4 = trunc i32 %0 to i8, !dbg !527
  %5 = load i8, ptr addrspace(271) %3, align 4, !dbg !527
  %6 = shl i8 %4, 4, !dbg !527
  %7 = and i8 %6, 16, !dbg !527
  %8 = and i8 %5, -17, !dbg !527
  %9 = or disjoint i8 %8, %7, !dbg !528
  store i8 %9, ptr addrspace(271) %3, align 4, !dbg !529
  ret void, !dbg !530
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_Init() local_unnamed_addr #2 !dbg !531 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 56, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !535
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !536
  store ptr addrspace(271) %2, ptr @gHud, align 4, !dbg !537
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 56) #8, !dbg !538
  %4 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !539
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !540
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !541
    #dbg_value(ptr addrspace(271) %6, !533, !DIExpression(), !542)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !543
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !543
  %9 = and i32 %8, -4, !dbg !544
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !545
  %11 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !546
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !547
  store ptr addrspace(271) %10, ptr addrspace(271) %12, align 4, !dbg !548
  %13 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !549
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !550
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !551
  %16 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !552
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !552
  tail call void @Res_RelocateOffsets(ptr noundef %15, ptr noundef %17, ptr noundef %17) #8, !dbg !553
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !554
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !554
  %20 = and i32 %19, -4, !dbg !555
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %20, !dbg !556
  %22 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !557
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 40, !dbg !557
  store ptr addrspace(271) %21, ptr addrspace(271) %23, align 4, !dbg !558
  %24 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !559
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40, !dbg !559
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !560
  %27 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !561
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !561
  tail call void @Res_RelocateOffsets(ptr noundef %26, ptr noundef %28, ptr noundef %28) #8, !dbg !562
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !563
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !563
  %31 = and i32 %30, -4, !dbg !564
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %31, !dbg !565
  %33 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !566
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !566
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !567
  %35 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !568
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 32, !dbg !568
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !569
  %38 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !570
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !570
  tail call void @Res_RelocateOffsets(ptr noundef %37, ptr noundef %39, ptr noundef %39) #8, !dbg !571
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !572
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !572
  %42 = and i32 %41, -4, !dbg !573
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %42, !dbg !574
  %44 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !575
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 36, !dbg !575
  store ptr addrspace(271) %43, ptr addrspace(271) %45, align 4, !dbg !576
  %46 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !577
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 36, !dbg !577
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !578
  %49 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !579
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !579
  tail call void @Res_RelocateOffsets(ptr noundef %48, ptr noundef %50, ptr noundef %50) #8, !dbg !580
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !581
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !581
  %53 = and i32 %52, -4, !dbg !582
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %53, !dbg !583
  %55 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !584
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 44, !dbg !584
  store ptr addrspace(271) %54, ptr addrspace(271) %56, align 4, !dbg !585
  %57 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !586
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 44, !dbg !586
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !587
  %60 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !588
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !588
  tail call void @Res_RelocateOffsets(ptr noundef %59, ptr noundef %61, ptr noundef %61) #8, !dbg !589
  %62 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !590
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !591
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 28, !dbg !592
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !593
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !593
  tail call void @HudGauge_Init(ptr noundef %63, ptr noundef %66) #8, !dbg !594
  %67 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !595
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !596
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !597
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 28, !dbg !598
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !599
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !599
  tail call void @HudTimer_Init(ptr noundef %69, ptr noundef %72) #8, !dbg !600
  %73 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !601
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 8, !dbg !602
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !603
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 28, !dbg !604
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !605
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !605
  tail call void @HudTeam_Init(ptr noundef %75, ptr noundef %78) #8, !dbg !606
  %79 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !607
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 12, !dbg !608
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !609
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 32, !dbg !610
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !610
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !610
  tail call void @HudNotice_Init(ptr noundef %81, ptr noundef %84) #8, !dbg !611
  %85 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !612
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !613
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !614
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 36, !dbg !615
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !615
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !615
  tail call void @HudCombo_Init(ptr noundef %87, ptr noundef %90) #8, !dbg !616
  %91 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !617
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 20, !dbg !618
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !619
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 40, !dbg !620
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !620
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !620
  tail call void @HudPrompt_Init(ptr noundef %93, ptr noundef %96) #8, !dbg !621
  %97 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !622
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 24, !dbg !623
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !624
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 44, !dbg !625
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !625
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !625
  tail call void @HudCaption_Init(ptr noundef %99, ptr noundef %102) #8, !dbg !626
  ret void, !dbg !627
}

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !633 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !636 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local void @HudGauge_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local void @HudTimer_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @HudTeam_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @HudNotice_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !647 dso_local void @HudCombo_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !648 dso_local void @HudPrompt_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !649 dso_local void @HudCaption_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_Term() local_unnamed_addr #2 !dbg !650 {
  tail call void @HudGauge_Term() #8, !dbg !651
  tail call void @HudTimer_Term() #8, !dbg !652
  tail call void @HudTeam_Term() #8, !dbg !653
  tail call void @HudNotice_Term() #8, !dbg !654
  tail call void @HudCombo_Term() #8, !dbg !655
  tail call void @HudPrompt_Term() #8, !dbg !656
  tail call void @HudCaption_Term() #8, !dbg !657
  %1 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !658
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !658
  tail call void @Heap_Free(ptr noundef %2) #8, !dbg !659
  ret void, !dbg !660
}

; Function Attrs: noimplicitfloat
declare !dbg !661 dso_local void @HudGauge_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !662 dso_local void @HudTimer_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @HudTeam_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !664 dso_local void @HudNotice_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !665 dso_local void @HudCombo_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @HudPrompt_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @HudCaption_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_PreUpdate() local_unnamed_addr #2 !dbg !671 {
  %1 = alloca i32, align 4, !DIAssignID !790
    #dbg_assign(i1 poison, !714, !DIExpression(), !790, ptr %1, !DIExpression(), !791)
  %2 = alloca i32, align 4, !DIAssignID !792
    #dbg_assign(i1 poison, !715, !DIExpression(), !792, ptr %2, !DIExpression(), !791)
  %3 = alloca i32, align 4, !DIAssignID !793
    #dbg_assign(i1 poison, !716, !DIExpression(), !793, ptr %3, !DIExpression(), !791)
  %4 = alloca [4 x i32], align 16, !DIAssignID !794
    #dbg_assign(i1 poison, !739, !DIExpression(), !794, ptr %4, !DIExpression(), !795)
  %5 = alloca [4 x i32], align 16, !DIAssignID !796
    #dbg_assign(i1 poison, !742, !DIExpression(), !796, ptr %5, !DIExpression(), !795)
  %6 = alloca i32, align 4, !DIAssignID !797
    #dbg_assign(i1 poison, !743, !DIExpression(), !797, ptr %6, !DIExpression(), !795)
  %7 = alloca i32, align 4, !DIAssignID !798
    #dbg_assign(i1 poison, !744, !DIExpression(), !798, ptr %7, !DIExpression(), !795)
  %8 = alloca i32, align 4, !DIAssignID !799
    #dbg_assign(i1 poison, !745, !DIExpression(), !799, ptr %8, !DIExpression(), !795)
  %9 = alloca i32, align 4, !DIAssignID !800
    #dbg_assign(i1 poison, !746, !DIExpression(), !800, ptr %9, !DIExpression(), !795)
  %10 = tail call i32 @Battle_GetMode() #8, !dbg !801
  %11 = icmp eq i32 %10, 3, !dbg !803
  br i1 %11, label %12, label %14, !dbg !804

12:                                               ; preds = %0
  %13 = tail call i32 @BtlCtrl_GetWork5A8Count() #8, !dbg !805
  tail call void @HudTimer_SetCount(i32 noundef %13) #8, !dbg !807
  br label %16, !dbg !808

14:                                               ; preds = %0
  %15 = tail call i32 @BtlSeq_GetTimeLeft() #8, !dbg !809
  tail call void @HudTimer_SetTime(i32 noundef %15) #8, !dbg !811
  br label %16

16:                                               ; preds = %14, %12
  %17 = tail call i32 @BtlGame_IsReplay() #8, !dbg !812
  %18 = icmp eq i32 %17, 0, !dbg !814
  br i1 %18, label %25, label %19, !dbg !815

19:                                               ; preds = %16
  %20 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !816
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 52, !dbg !819
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !819
  %23 = icmp eq i32 %22, 1, !dbg !820
  %24 = zext i1 %23 to i32
  br label %25

25:                                               ; preds = %16, %19
  %26 = phi i32 [ %24, %19 ], [ 0, %16 ]
  tail call void @HudNotice_ShowReplayMark(i32 noundef %26) #8, !dbg !821
    #dbg_value(i32 0, !673, !DIExpression(), !822)
  br label %27, !dbg !823

27:                                               ; preds = %25, %353
  %28 = phi i1 [ true, %25 ], [ false, %353 ]
  %29 = phi i32 [ 0, %25 ], [ 1, %353 ]
    #dbg_value(i32 %29, !673, !DIExpression(), !822)
  %30 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !824
  %31 = call i32 @BtlSide_GetHp(i32 noundef %30) #8, !dbg !825
    #dbg_value(i32 %31, !681, !DIExpression(), !826)
    #dbg_value(i32 %29, !683, !DIExpression(), !826)
  call void @HudGauge_SetHp(i32 noundef %29, i32 noundef %31) #8, !dbg !827
  %32 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !828
  %33 = call i32 @BtlSide_GetKi(i32 noundef %32) #8, !dbg !829
    #dbg_value(i32 %33, !684, !DIExpression(), !830)
    #dbg_value(i32 %29, !686, !DIExpression(), !830)
  call void @HudGauge_SetKi(i32 noundef %29, i32 noundef %33) #8, !dbg !831
  %34 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !832
  %35 = call i32 @BtlSide_GetParamUnk2C(i32 noundef %34) #8, !dbg !833
    #dbg_value(i32 %35, !674, !DIExpression(), !834)
  %36 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !835
  %37 = call i32 @BtlSide_TestFlagBE(i32 noundef %36) #8, !dbg !837
  %38 = icmp eq i32 %37, 0, !dbg !838
  %39 = select i1 %38, i32 0, i32 %35
  call void @HudGauge_SetKiReserve(i32 noundef %29, i32 noundef %39) #8, !dbg !839
    #dbg_value(i32 0, !677, !DIExpression(), !834)
    #dbg_value(i32 0, !678, !DIExpression(), !834)
    #dbg_value(i32 0, !679, !DIExpression(), !834)
  %40 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !840
  %41 = call i32 @BtlCtrl_GetStatMod0(i32 noundef %40) #8, !dbg !844
    #dbg_value(i32 %41, !674, !DIExpression(), !834)
  %42 = icmp ne i32 %41, 0, !dbg !845
  %43 = icmp sgt i32 %41, 0, !dbg !847
  %44 = zext i1 %43 to i32, !dbg !847
  %45 = zext i1 %42 to i32, !dbg !847
    #dbg_value(i32 %45, !678, !DIExpression(), !834)
    #dbg_value(i32 %44, !679, !DIExpression(), !834)
    #dbg_value(i32 1, !677, !DIExpression(), !834)
  %46 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !848
  %47 = call i32 @BtlCtrl_GetStatMod3(i32 noundef %46) #8, !dbg !849
    #dbg_value(i32 %47, !674, !DIExpression(), !834)
  %48 = icmp eq i32 %47, 0, !dbg !850
  %49 = or disjoint i32 %45, 2, !dbg !851
  %50 = icmp sgt i32 %47, 0, !dbg !851
  %51 = select i1 %50, i32 2, i32 0, !dbg !851
  %52 = or disjoint i32 %51, %44, !dbg !851
  %53 = select i1 %48, i32 %45, i32 %49, !dbg !851
    #dbg_value(i32 %53, !678, !DIExpression(), !834)
    #dbg_value(i32 %52, !679, !DIExpression(), !834)
    #dbg_value(i32 2, !677, !DIExpression(), !834)
  %54 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !852
  %55 = call i32 @BtlCtrl_GetStatMod1(i32 noundef %54) #8, !dbg !853
    #dbg_value(i32 %55, !674, !DIExpression(), !834)
  %56 = icmp eq i32 %55, 0, !dbg !854
  %57 = or disjoint i32 %53, 4, !dbg !855
  %58 = icmp sgt i32 %55, 0, !dbg !855
  %59 = select i1 %58, i32 4, i32 0, !dbg !855
  %60 = or disjoint i32 %59, %52, !dbg !855
  %61 = select i1 %56, i32 %53, i32 %57, !dbg !855
    #dbg_value(i32 %61, !678, !DIExpression(), !834)
    #dbg_value(i32 %60, !679, !DIExpression(), !834)
    #dbg_value(i32 3, !677, !DIExpression(), !834)
  %62 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !856
  %63 = call i32 @BtlCtrl_GetStatMod2(i32 noundef %62) #8, !dbg !857
    #dbg_value(i32 %63, !674, !DIExpression(), !834)
  %64 = icmp eq i32 %63, 0, !dbg !858
  %65 = or disjoint i32 %61, 8, !dbg !859
  %66 = icmp sgt i32 %63, 0, !dbg !859
  %67 = select i1 %66, i32 8, i32 0, !dbg !859
  %68 = or disjoint i32 %67, %60, !dbg !859
  %69 = select i1 %64, i32 %61, i32 %65, !dbg !859
    #dbg_value(i32 %69, !678, !DIExpression(), !834)
    #dbg_value(i32 %68, !679, !DIExpression(), !834)
    #dbg_value(i32 4, !677, !DIExpression(), !834)
  call void @HudGauge_SetStatIcons(i32 noundef %29, i32 noundef %69, i32 noundef %68) #8, !dbg !860
  %70 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !861
  %71 = call i32 @BtlSide_GetBlast(i32 noundef %70) #8, !dbg !862
    #dbg_value(i32 %71, !687, !DIExpression(), !863)
    #dbg_value(i32 %29, !689, !DIExpression(), !863)
  call void @HudGauge_SetBlast(i32 noundef %29, i32 noundef %71) #8, !dbg !864
  %72 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !865
  %73 = call i32 @BtlSide_GetMaxPower(i32 noundef %72) #8, !dbg !866
    #dbg_value(i32 %73, !690, !DIExpression(), !867)
    #dbg_value(i32 %29, !692, !DIExpression(), !867)
  call void @HudGauge_SetMaxPower(i32 noundef %29, i32 noundef %73) #8, !dbg !868
  %74 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !869
  %75 = call ptr @BtlCtrl_GetObj(i32 noundef %74) #8, !dbg !870
    #dbg_value(ptr %75, !693, !DIExpression(), !871)
    #dbg_value(i32 %29, !695, !DIExpression(), !871)
  call void @HudGauge_SetFighter(i32 noundef %29, ptr noundef %75) #8, !dbg !872
  %76 = call ptr @Battle_GetWork() #8, !dbg !873
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 6640, !dbg !874
  %78 = load i64, ptr %77, align 8, !dbg !874
  %79 = and i64 %78, 256, !dbg !875
  %80 = icmp eq i64 %79, 0, !dbg !876
  br i1 %80, label %81, label %117, !dbg !877

81:                                               ; preds = %27
  %82 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !878
  %83 = call i32 @BtlSide_IsComboHitNew(i32 noundef %82) #8, !dbg !879
    #dbg_value(i32 %83, !680, !DIExpression(), !834)
  %84 = icmp eq i32 %83, 1, !dbg !880
  br i1 %84, label %85, label %94, !dbg !881

85:                                               ; preds = %81
  %86 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !882
  %87 = call i32 @BtlCtrl_GetClashCount(i32 noundef %86) #8, !dbg !883
    #dbg_value(i32 %87, !674, !DIExpression(), !834)
  %88 = icmp eq i32 %87, 0, !dbg !884
  br i1 %88, label %89, label %92, !dbg !885

89:                                               ; preds = %85
  %90 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !886
  %91 = call i32 @BtlSide_GetComboHits(i32 noundef %90) #8, !dbg !887
    #dbg_value(i32 %91, !696, !DIExpression(), !888)
    #dbg_value(i32 %29, !704, !DIExpression(), !888)
  br label %92

92:                                               ; preds = %85, %89
  %93 = phi i32 [ %91, %89 ], [ %87, %85 ]
  call void @HudCombo_SetHits(i32 noundef %29, i32 noundef %93) #8, !dbg !889
  br label %94, !dbg !890

94:                                               ; preds = %92, %81
  %95 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !890
  %96 = call i32 @BtlCtrl_GetOppUnkD50(i32 noundef %95) #8, !dbg !892
  %97 = icmp eq i32 %96, 0, !dbg !893
  br i1 %97, label %112, label %98, !dbg !894

98:                                               ; preds = %94
  %99 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !895
  %100 = call i32 @BtlSide_GetComboDamage(i32 noundef %99) #8, !dbg !897
    #dbg_value(i32 %100, !674, !DIExpression(), !834)
  %101 = icmp sgt i32 %100, -1, !dbg !898
  br i1 %101, label %102, label %110, !dbg !900

102:                                              ; preds = %98
  call void @HudCombo_SetDamage(i32 noundef %29, i32 noundef %100, i32 noundef %83) #8, !dbg !901
  %103 = icmp samesign ugt i32 %100, 9998, !dbg !903
  br i1 %103, label %104, label %106, !dbg !905

104:                                              ; preds = %102
  %105 = xor i32 %29, 1, !dbg !906
  call void @HudGauge_ShakeHp(i32 noundef %105, i16 noundef 15, i16 noundef 3) #8, !dbg !908
  br label %112, !dbg !909

106:                                              ; preds = %102
  %107 = icmp samesign ugt i32 %100, 999, !dbg !910
  br i1 %107, label %108, label %110, !dbg !912

108:                                              ; preds = %106
  %109 = xor i32 %29, 1, !dbg !913
  call void @HudGauge_ShakeHp(i32 noundef %109, i16 noundef 10, i16 noundef 2) #8, !dbg !915
  br label %112, !dbg !916

110:                                              ; preds = %98, %106
  %111 = xor i32 %29, 1, !dbg !917
  call void @HudGauge_ShakeHp(i32 noundef %111, i16 noundef 5, i16 noundef 2) #8, !dbg !919
  br label %112

112:                                              ; preds = %104, %110, %108, %94
  %113 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !920
  %114 = call i32 @BtlSide_IsComboShown(i32 noundef %113) #8, !dbg !922
  %115 = icmp eq i32 %114, 0, !dbg !923
  br i1 %115, label %116, label %117, !dbg !924

116:                                              ; preds = %112
  call void @HudCombo_SetHits(i32 noundef %29, i32 noundef 0) #8, !dbg !925
  call void @HudCombo_SetDamage(i32 noundef %29, i32 noundef -1, i32 noundef %83) #8, !dbg !927
  br label %117, !dbg !928

117:                                              ; preds = %112, %116, %27
  %118 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !929
    #dbg_value(i32 %118, !705, !DIExpression(), !930)
  %119 = call i32 @BtlCtrl_GetFlagDEtoE2(i32 noundef %118) #8, !dbg !931
    #dbg_value(i32 %119, !674, !DIExpression(), !834)
  %120 = icmp sgt i32 %119, -1, !dbg !932
  br i1 %120, label %121, label %122, !dbg !934

121:                                              ; preds = %117
  call void @Port_HudComboSetTechnique(i32 noundef %29, i32 noundef %118, i32 noundef %119) #8, !dbg !935
  br label %122, !dbg !937

122:                                              ; preds = %121, %117
  %123 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !938
  %124 = call i32 @BtlCtrl_IsFlag6Raised(i32 noundef %123) #8, !dbg !940
  %125 = icmp eq i32 %124, 0, !dbg !941
  br i1 %125, label %127, label %126, !dbg !942

126:                                              ; preds = %122
  call void @HudCombo_SetMessage(i32 noundef %29, i32 noundef 1) #8, !dbg !943
  call void @HudGauge_ShakeKi(i32 noundef %29, i16 noundef 8, i16 noundef 2) #8, !dbg !945
  br label %127, !dbg !946

127:                                              ; preds = %126, %122
  %128 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !947
  %129 = call i32 @BtlCtrl_TestFlag71(i32 noundef %128) #8, !dbg !949
  %130 = icmp eq i32 %129, 0, !dbg !950
  br i1 %130, label %132, label %131, !dbg !951

131:                                              ; preds = %127
  call void @HudCombo_SetMessage(i32 noundef %29, i32 noundef 0) #8, !dbg !952
  br label %132, !dbg !954

132:                                              ; preds = %131, %127
  %133 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !955
  %134 = call i32 @BtlCtrl_IsFlag5RaisedInFight(i32 noundef %133) #8, !dbg !957
  %135 = icmp eq i32 %134, 0, !dbg !958
  br i1 %135, label %137, label %136, !dbg !959

136:                                              ; preds = %132
  call void @HudCombo_SetMessage(i32 noundef %29, i32 noundef 2) #8, !dbg !960
  br label %137, !dbg !962

137:                                              ; preds = %136, %132
  %138 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !963
  %139 = call i32 @BtlCtrl_TestFlagE3(i32 noundef %138) #8, !dbg !965
  %140 = icmp eq i32 %139, 0, !dbg !966
  br i1 %140, label %142, label %141, !dbg !967

141:                                              ; preds = %137
  call void @HudCombo_SetMessage(i32 noundef %29, i32 noundef 3) #8, !dbg !968
  br label %142, !dbg !970

142:                                              ; preds = %141, %137
  %143 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !971
  %144 = call i32 @BtlCtrl_IsFlag9CRaised(i32 noundef %143) #8, !dbg !973
  %145 = icmp eq i32 %144, 0, !dbg !974
  br i1 %145, label %147, label %146, !dbg !975

146:                                              ; preds = %142
  call void @HudCombo_SetMessage(i32 noundef %29, i32 noundef 4) #8, !dbg !976
  br label %147, !dbg !978

147:                                              ; preds = %146, %142
    #dbg_assign(i1 poison, !707, !DIExpression(), !979, ptr @__const.Hud_PreUpdate.tbl, !DIExpression(), !791)
    #dbg_assign(i1 poison, !712, !DIExpression(), !980, ptr @__const.Hud_PreUpdate.kindOfs, !DIExpression(), !791)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !981
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !982
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !983
  call void @HudPrompt_SetActionHint(i32 noundef %29, i32 noundef 0) #8, !dbg !984
    #dbg_value(ptr %3, !717, !DIExpression(), !985)
    #dbg_value(ptr %2, !721, !DIExpression(), !985)
    #dbg_value(ptr %1, !722, !DIExpression(), !985)
  %148 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !986
    #dbg_value(i32 %148, !723, !DIExpression(), !985)
  %149 = call i32 @BtlCtrl_GetChangePrompt(i32 noundef %148, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !987
  %150 = icmp eq i32 %149, 0, !dbg !988
  br i1 %150, label %177, label %151, !dbg !989

151:                                              ; preds = %147
  %152 = load i32, ptr %1, align 4, !dbg !990
    #dbg_value(i32 %152, !724, !DIExpression(), !991)
  %153 = sext i32 %152 to i64, !dbg !992
  %154 = getelementptr inbounds i32, ptr @__const.Hud_PreUpdate.tbl, i64 %153, !dbg !992
  %155 = load i32, ptr %154, align 4, !dbg !993
    #dbg_assign(i32 %155, !714, !DIExpression(), !994, ptr %1, !DIExpression(), !791)
  %156 = load i32, ptr %2, align 4, !dbg !995
  %157 = sext i32 %156 to i64, !dbg !996
  %158 = getelementptr inbounds i32, ptr @__const.Hud_PreUpdate.kindOfs, i64 %157, !dbg !996
  %159 = load i32, ptr %158, align 4, !dbg !996
  %160 = shl nsw i32 %159, 2, !dbg !997
  %161 = add nsw i32 %160, %155, !dbg !998
  store i32 %161, ptr %1, align 4, !dbg !999, !DIAssignID !1000
    #dbg_assign(i32 %161, !714, !DIExpression(), !1000, ptr %1, !DIExpression(), !791)
  %162 = sdiv i32 %152, 4, !dbg !1001
  call void @HudPrompt_SetButton(i32 noundef %29, i32 noundef %161, i32 noundef %162) #8, !dbg !1002
  %163 = load i32, ptr %2, align 4, !dbg !1003
  switch i32 %163, label %214 [
    i32 1, label %164
    i32 2, label %176
  ], !dbg !1004

164:                                              ; preds = %151
  %165 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1005
  %166 = call ptr @BtlChar_FindBySide(i32 noundef %165) #8, !dbg !1006
  %167 = addrspacecast ptr %166 to ptr addrspace(271), !dbg !1007
    #dbg_value(ptr addrspace(271) %167, !726, !DIExpression(), !1008)
  %168 = icmp eq ptr addrspace(271) %167, null, !dbg !1009
  br i1 %168, label %214, label %169, !dbg !1011

169:                                              ; preds = %164
  %170 = call i32 @BtlChar_TestFlag(ptr noundef %166, i32 noundef 231) #8, !dbg !1012
  %171 = icmp eq i32 %170, 0, !dbg !1013
  br i1 %171, label %214, label %172, !dbg !1014

172:                                              ; preds = %169
  %173 = call i32 @BtlChar_TestFlag(ptr noundef %166, i32 noundef 232) #8, !dbg !1015
  %174 = icmp eq i32 %173, 0, !dbg !1016
  br i1 %174, label %175, label %214, !dbg !1017

175:                                              ; preds = %172
  call void @HudPrompt_SetActionHint(i32 noundef %29, i32 noundef 1) #8, !dbg !1018
  br label %214, !dbg !1018

176:                                              ; preds = %151
  call void @HudPrompt_SetActionHint(i32 noundef %29, i32 noundef 2) #8, !dbg !1019
  br label %214, !dbg !1022

177:                                              ; preds = %147
  %178 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1023
    #dbg_value(i32 %178, !1024, !DIExpression(), !1031)
  %179 = call i32 @Port_NetActive() #8, !dbg !1033
  %180 = icmp eq i32 %179, 0, !dbg !1035
  br i1 %180, label %181, label %202, !dbg !1036

181:                                              ; preds = %177
  %182 = call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #8, !dbg !1037
  %183 = icmp eq i32 %182, 0, !dbg !1038
  br i1 %183, label %202, label %184, !dbg !1039

184:                                              ; preds = %181
  %185 = call i32 @Port_TargetHuman(i32 noundef %178) #8, !dbg !1040
  %186 = icmp eq i32 %185, 0, !dbg !1041
  br i1 %186, label %202, label %187, !dbg !1042

187:                                              ; preds = %184
  %188 = call ptr @BtlChar_FindBySide(i32 noundef %178) #8, !dbg !1043
  %189 = addrspacecast ptr %188 to ptr addrspace(271), !dbg !1044
    #dbg_value(ptr addrspace(271) %189, !1029, !DIExpression(), !1031)
  %190 = icmp eq ptr addrspace(271) %189, null, !dbg !1045
  br i1 %190, label %202, label %191, !dbg !1047

191:                                              ; preds = %187
  %192 = call i32 @BtlAct_GetCurrent(ptr noundef %188) #8, !dbg !1048
    #dbg_value(i32 %192, !1030, !DIExpression(), !1031)
  switch i32 %192, label %202 [
    i32 306, label %193
    i32 305, label %193
    i32 304, label %193
    i32 250, label %193
  ], !dbg !1049

193:                                              ; preds = %191, %191, %191, %191
  %194 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1050
  %195 = call i32 @BtlCtrl_TestFlagE6Pad1(i32 noundef %194) #8, !dbg !1051
  %196 = icmp eq i32 %195, 0, !dbg !1052
  br i1 %196, label %197, label %201, !dbg !1053

197:                                              ; preds = %193
    #dbg_value(ptr %3, !730, !DIExpression(), !1054)
  %198 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1055
    #dbg_value(i32 %198, !733, !DIExpression(), !1054)
  %199 = call i32 @BtlCtrl_TestFlagE6Pad(i32 noundef %198, ptr noundef nonnull %3) #8, !dbg !1056
  %200 = icmp eq i32 %199, 0, !dbg !1057
  br i1 %200, label %202, label %201, !dbg !1058

201:                                              ; preds = %197, %193
  call void @HudPrompt_SetButton(i32 noundef %29, i32 noundef 1, i32 noundef 0) #8, !dbg !1059
  call void @HudPrompt_SetActionHint(i32 noundef %29, i32 noundef 1) #8, !dbg !1061
  br label %214, !dbg !1062

202:                                              ; preds = %191, %187, %181, %184, %177, %197
  %203 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1063
  %204 = call i32 @BtlCtrl_TestFlagE6Pad1(i32 noundef %203) #8, !dbg !1064
  %205 = icmp eq i32 %204, 0, !dbg !1065
  br i1 %205, label %207, label %206, !dbg !1066

206:                                              ; preds = %202
  call void @HudPrompt_SetButton(i32 noundef %29, i32 noundef 12, i32 noundef 1) #8, !dbg !1067
  br label %214, !dbg !1069

207:                                              ; preds = %202
    #dbg_value(ptr %3, !734, !DIExpression(), !1070)
  %208 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1071
    #dbg_value(i32 %208, !738, !DIExpression(), !1070)
  %209 = call i32 @BtlCtrl_TestFlagE6Pad(i32 noundef %208, ptr noundef nonnull %3) #8, !dbg !1072
  %210 = icmp eq i32 %209, 0, !dbg !1073
  br i1 %210, label %213, label %211, !dbg !1074

211:                                              ; preds = %207
  %212 = load i32, ptr %3, align 4, !dbg !1075
  call void @HudPrompt_SetButton(i32 noundef %29, i32 noundef 12, i32 noundef %212) #8, !dbg !1077
  br label %214, !dbg !1078

213:                                              ; preds = %207
  call void @HudPrompt_ClearButton(i32 noundef %29) #8, !dbg !1079
  br label %214

214:                                              ; preds = %176, %175, %172, %169, %164, %151, %201, %211, %213, %206
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1081
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1081
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !1081
  %215 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1082
  %216 = call i32 @BtlCtrl_IsFlag9ERaised(i32 noundef %215) #8, !dbg !1083
  %217 = icmp eq i32 %216, 0, !dbg !1084
  br i1 %217, label %219, label %218, !dbg !1085

218:                                              ; preds = %214
  call void @HudPrompt_AcceptCommand(i32 noundef %29) #8, !dbg !1086
  br label %329, !dbg !1088

219:                                              ; preds = %214
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1089
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1090
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1091
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1092
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1093
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1094
    #dbg_value(ptr %7, !747, !DIExpression(), !1095)
    #dbg_value(ptr %6, !750, !DIExpression(), !1095)
    #dbg_value(ptr %4, !751, !DIExpression(), !1095)
  %220 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1096
    #dbg_value(i32 %220, !752, !DIExpression(), !1095)
  %221 = call i32 @BtlCtrl_GetTechPromptPad1(i32 noundef %220, ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %7) #8, !dbg !1097
  %222 = icmp eq i32 %221, 0, !dbg !1098
  br i1 %222, label %237, label %223, !dbg !1099

223:                                              ; preds = %219
  %224 = load i32, ptr %6, align 4, !dbg !1100
  %225 = icmp eq i32 %224, 3, !dbg !1102
  br i1 %225, label %233, label %226, !dbg !1103

226:                                              ; preds = %223
  store i32 %224, ptr %5, align 16, !dbg !1104, !DIAssignID !1106
    #dbg_assign(i32 %224, !742, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1106, ptr %5, !DIExpression(), !795)
  %227 = load i32, ptr %4, align 16, !dbg !1107
  %228 = add nsw i32 %227, 71, !dbg !1108
    #dbg_assign(i32 %228, !739, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1109, ptr %4, !DIExpression(), !795)
  store i32 %228, ptr %4, align 16, !dbg !1110, !DIAssignID !1109
  %229 = icmp eq i32 %224, 1, !dbg !1111
  br i1 %229, label %232, label %230, !dbg !1113

230:                                              ; preds = %226
  %231 = load i32, ptr %7, align 4, !dbg !1114
  br label %234, !dbg !1113

232:                                              ; preds = %226
  store i32 -1, ptr %7, align 4, !dbg !1115, !DIAssignID !1117
    #dbg_assign(i32 -1, !744, !DIExpression(), !1117, ptr %7, !DIExpression(), !795)
  br label %234, !dbg !1118

233:                                              ; preds = %223
  store i32 3, ptr %5, align 16, !dbg !1119, !DIAssignID !1121
    #dbg_assign(i32 %224, !742, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1121, ptr %5, !DIExpression(), !795)
    #dbg_assign(i32 5, !739, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1109, ptr %4, !DIExpression(), !795)
  store i32 5, ptr %4, align 16, !dbg !1110, !DIAssignID !1109
  store i32 -1, ptr %7, align 4, !dbg !1122, !DIAssignID !1125
    #dbg_assign(i32 -1, !744, !DIExpression(), !1125, ptr %7, !DIExpression(), !795)
  br label %234, !dbg !1126

234:                                              ; preds = %230, %232, %233
  %235 = phi i32 [ %231, %230 ], [ -1, %232 ], [ -1, %233 ], !dbg !1114
    #dbg_value(i32 %235, !753, !DIExpression(), !1127)
    #dbg_value(ptr %5, !756, !DIExpression(), !1127)
    #dbg_value(ptr %4, !757, !DIExpression(), !1127)
  %236 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1128
    #dbg_value(i32 %236, !758, !DIExpression(), !1127)
    #dbg_value(i32 %29, !759, !DIExpression(), !1127)
  call void @Port_HudPromptSetCommand(i32 noundef %29, i32 noundef %236, i32 noundef 1, ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef %235) #8, !dbg !1129
  br label %328, !dbg !1130

237:                                              ; preds = %219
    #dbg_value(ptr %7, !760, !DIExpression(), !1131)
    #dbg_value(ptr %9, !763, !DIExpression(), !1131)
    #dbg_value(ptr %6, !764, !DIExpression(), !1131)
    #dbg_value(ptr %8, !765, !DIExpression(), !1131)
    #dbg_value(ptr %4, !766, !DIExpression(), !1131)
  %238 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1132
    #dbg_value(i32 %238, !767, !DIExpression(), !1131)
  %239 = call i32 @BtlCtrl_GetSwitchPrompt(i32 noundef %238, ptr noundef nonnull %4, ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %9, ptr noundef nonnull %7) #8, !dbg !1133
  %240 = icmp eq i32 %239, 0, !dbg !1134
  br i1 %240, label %321, label %241, !dbg !1135

241:                                              ; preds = %237
    #dbg_assign(i1 poison, !768, !DIExpression(), !1136, ptr @__const.Hud_PreUpdate.map, !DIExpression(), !1137)
  %242 = load i32, ptr %8, align 4, !dbg !1138
    #dbg_value(i32 %242, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %243 = icmp sgt i32 %242, 0, !dbg !1139
  br i1 %243, label %244, label %261, !dbg !1141

244:                                              ; preds = %241
  %245 = zext nneg i32 %242 to i64, !dbg !1142
  %246 = and i64 %245, 3, !dbg !1142
  %247 = icmp eq i64 %246, 0, !dbg !1142
  br i1 %247, label %258, label %248, !dbg !1142

248:                                              ; preds = %244, %248
  %249 = phi i64 [ %251, %248 ], [ %245, %244 ]
  %250 = phi i64 [ %256, %248 ], [ 0, %244 ]
    #dbg_value(i64 %249, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %251 = add nsw i64 %249, -1, !dbg !1143
    #dbg_value(i64 %251, !677, !DIExpression(), !834)
  %252 = getelementptr inbounds nuw i32, ptr %4, i64 %251, !dbg !1144
  %253 = load i32, ptr %252, align 4, !dbg !1146
  %254 = shl nuw nsw i64 %251, 3, !dbg !1147
  %255 = getelementptr inbounds nuw i8, ptr %4, i64 %254, !dbg !1147
  store i32 %253, ptr %255, align 8, !dbg !1148
    #dbg_value(i64 %251, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %256 = add i64 %250, 1, !dbg !1149
  %257 = icmp eq i64 %256, %246, !dbg !1149
  br i1 %257, label %258, label %248, !dbg !1149, !llvm.loop !1150

258:                                              ; preds = %248, %244
  %259 = phi i64 [ %245, %244 ], [ %251, %248 ]
  %260 = icmp ult i32 %242, 4, !dbg !1142
  br i1 %260, label %264, label %274, !dbg !1142

261:                                              ; preds = %241
  %262 = shl i32 %242, 1
  %263 = add i32 %262, -1
    #dbg_value(i32 0, !677, !DIExpression(), !834)
  br label %318, !dbg !1151

264:                                              ; preds = %274, %258
  %265 = shl nuw i32 %242, 1
  %266 = add i32 %265, -1
    #dbg_value(i32 0, !677, !DIExpression(), !834)
  %267 = load i32, ptr %6, align 4
  %268 = sext i32 %267 to i64
  %269 = getelementptr inbounds i32, ptr @__const.Hud_PreUpdate.map, i64 %268
  %270 = load i32, ptr %9, align 4
  %271 = shl nsw i32 %270, 2
  %272 = call i32 @llvm.smax.i32(i32 %266, i32 1), !dbg !1151
  %273 = zext nneg i32 %272 to i64, !dbg !1152
  br label %297, !dbg !1151

274:                                              ; preds = %258, %274
  %275 = phi i64 [ %291, %274 ], [ %259, %258 ]
    #dbg_value(i64 %275, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %276 = add nsw i64 %275, -1, !dbg !1154
    #dbg_value(i64 %276, !677, !DIExpression(), !834)
  %277 = getelementptr inbounds nuw i32, ptr %4, i64 %276, !dbg !1144
  %278 = load i32, ptr %277, align 4, !dbg !1155
  %279 = shl nuw nsw i64 %276, 3, !dbg !1147
  %280 = getelementptr inbounds nuw i8, ptr %4, i64 %279, !dbg !1147
  store i32 %278, ptr %280, align 8, !dbg !1156
    #dbg_value(i64 %276, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %281 = add nsw i64 %275, -2, !dbg !1157
    #dbg_value(i64 %281, !677, !DIExpression(), !834)
  %282 = getelementptr inbounds nuw i32, ptr %4, i64 %281, !dbg !1144
  %283 = load i32, ptr %282, align 4, !dbg !1158
  %284 = shl nuw nsw i64 %281, 3, !dbg !1147
  %285 = getelementptr inbounds nuw i8, ptr %4, i64 %284, !dbg !1147
  store i32 %283, ptr %285, align 8, !dbg !1159
    #dbg_value(i64 %281, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %286 = add nsw i64 %275, -3, !dbg !1160
    #dbg_value(i64 %286, !677, !DIExpression(), !834)
  %287 = getelementptr inbounds nuw i32, ptr %4, i64 %286, !dbg !1144
  %288 = load i32, ptr %287, align 4, !dbg !1161
  %289 = shl nuw nsw i64 %286, 3, !dbg !1147
  %290 = getelementptr inbounds nuw i8, ptr %4, i64 %289, !dbg !1147
  store i32 %288, ptr %290, align 8, !dbg !1162
    #dbg_value(i64 %286, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %291 = add nsw i64 %275, -4, !dbg !1163
    #dbg_value(i64 %291, !677, !DIExpression(), !834)
  %292 = getelementptr inbounds nuw i32, ptr %4, i64 %291, !dbg !1144
  %293 = load i32, ptr %292, align 4, !dbg !1164
  %294 = shl nuw nsw i64 %291, 3, !dbg !1147
  %295 = getelementptr inbounds nuw i8, ptr %4, i64 %294, !dbg !1147
  store i32 %293, ptr %295, align 8, !dbg !1165
    #dbg_value(i64 %291, !677, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !834)
  %296 = icmp sgt i64 %275, 4, !dbg !1166
  br i1 %296, label %274, label %264, !dbg !1167, !llvm.loop !1168

297:                                              ; preds = %264, %313
  %298 = phi i64 [ 0, %264 ], [ %316, %313 ]
    #dbg_value(i64 %298, !677, !DIExpression(), !834)
  %299 = and i64 %298, 1, !dbg !1170
  %300 = icmp eq i64 %299, 0, !dbg !1170
  %301 = getelementptr inbounds nuw i32, ptr %4, i64 %298, !dbg !1173
  br i1 %300, label %303, label %302, !dbg !1174

302:                                              ; preds = %297
  store i32 32, ptr %301, align 4, !dbg !1175
  br label %313, !dbg !1177

303:                                              ; preds = %297
  %304 = load i32, ptr %301, align 4, !dbg !1178
  %305 = and i32 %304, -4, !dbg !1180
  %306 = icmp eq i32 %305, 16, !dbg !1180
  br i1 %306, label %307, label %309, !dbg !1181

307:                                              ; preds = %303
  %308 = add nsw i32 %271, %304, !dbg !1182
  store i32 %308, ptr %301, align 4, !dbg !1184
  br label %313, !dbg !1185

309:                                              ; preds = %303
  %310 = icmp ult i32 %304, 16, !dbg !1186
  br i1 %310, label %311, label %313, !dbg !1188

311:                                              ; preds = %309
  %312 = load i32, ptr %269, align 4, !dbg !1189
  br label %313, !dbg !1191

313:                                              ; preds = %309, %302, %311, %307
  %314 = phi i32 [ 2, %302 ], [ %312, %311 ], [ 2, %307 ], [ 2, %309 ]
  %315 = getelementptr inbounds nuw i32, ptr %5, i64 %298, !dbg !1173
  store i32 %314, ptr %315, align 4, !dbg !1173
  %316 = add nuw nsw i64 %298, 1, !dbg !1192
    #dbg_value(i64 %316, !677, !DIExpression(), !834)
  %317 = icmp eq i64 %316, %273, !dbg !1152
  br i1 %317, label %318, label %297, !dbg !1193, !llvm.loop !1194

318:                                              ; preds = %313, %261
  %319 = phi i32 [ %263, %261 ], [ %266, %313 ]
    #dbg_value(ptr %5, !770, !DIExpression(), !1197)
    #dbg_value(ptr %4, !772, !DIExpression(), !1197)
    #dbg_value(i32 poison, !773, !DIExpression(), !1197)
  %320 = call i32 @Port_HudFighter(i32 noundef %29) #8, !dbg !1198
    #dbg_value(i32 %320, !774, !DIExpression(), !1197)
    #dbg_value(i32 %29, !775, !DIExpression(), !1197)
  call void @Port_HudPromptSetCommand(i32 noundef %29, i32 noundef %320, i32 noundef %319, ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef -1) #8, !dbg !1199
  br label %328, !dbg !1200

321:                                              ; preds = %237
  %322 = call ptr @Battle_GetWork() #8, !dbg !1201
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 6640, !dbg !1203
  %324 = load i64, ptr %323, align 8, !dbg !1203
  %325 = and i64 %324, 256, !dbg !1204
  %326 = icmp eq i64 %325, 0, !dbg !1205
  br i1 %326, label %327, label %328, !dbg !1206

327:                                              ; preds = %321
  call void @HudPrompt_ClearCommand(i32 noundef %29) #8, !dbg !1207
  br label %328, !dbg !1209

328:                                              ; preds = %318, %327, %321, %234
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1210
  br label %329

329:                                              ; preds = %328, %218
  %330 = call ptr @Battle_GetWork() #8, !dbg !1211
  %331 = getelementptr inbounds nuw i8, ptr %330, i64 6640, !dbg !1212
  %332 = load i64, ptr %331, align 8, !dbg !1212
  %333 = and i64 %332, 256, !dbg !1213
  %334 = icmp eq i64 %333, 0, !dbg !1214
  br i1 %334, label %335, label %353, !dbg !1215

335:                                              ; preds = %329
  %336 = call i32 @BtlCtrl_TestFlagE4(i32 noundef %29) #8, !dbg !1216
  %337 = icmp eq i32 %336, 0, !dbg !1218
  br i1 %337, label %339, label %338, !dbg !1219

338:                                              ; preds = %335
  call void @HudTeam_StartFlipNext(i32 noundef %29) #8, !dbg !1220
  br label %339, !dbg !1222

339:                                              ; preds = %338, %335
  %340 = call i32 @BtlCtrl_TestFlagE5(i32 noundef %29) #8, !dbg !1223
  %341 = icmp eq i32 %340, 0, !dbg !1225
  br i1 %341, label %343, label %342, !dbg !1226

342:                                              ; preds = %339
  call void @HudTeam_StartFlipPrev(i32 noundef %29) #8, !dbg !1227
  br label %343, !dbg !1229

343:                                              ; preds = %342, %339
  %344 = call i32 @BtlSide_CountAlive(i32 noundef %29) #8, !dbg !1230
    #dbg_value(i32 %344, !674, !DIExpression(), !834)
  %345 = icmp sgt i32 %344, 0, !dbg !1231
  %346 = sext i1 %345 to i32, !dbg !1231
  %347 = add i32 %344, %346, !dbg !1232
  call void @HudTeam_SetReserveCount(i32 noundef %29, i32 noundef %347) #8, !dbg !1233
  %348 = call i32 @BtlSide_GetSwitchGauge(i32 noundef %29) #8, !dbg !1234
    #dbg_value(i32 %348, !776, !DIExpression(), !1235)
    #dbg_value(i32 %29, !780, !DIExpression(), !1235)
  call void @HudTeam_SetSwitchGauge(i32 noundef %29, i32 noundef %348) #8, !dbg !1236
  %349 = call i32 @BtlSide_GetSwitchTargetHp(i32 noundef %29) #8, !dbg !1237
    #dbg_value(i32 %349, !781, !DIExpression(), !1238)
    #dbg_value(i32 %29, !783, !DIExpression(), !1238)
  call void @HudTeam_SetTargetHp(i32 noundef %29, i32 noundef %349) #8, !dbg !1239
  %350 = call i32 @BtlSide_GetSwitchTargetHpMax(i32 noundef %29) #8, !dbg !1240
    #dbg_value(i32 %350, !784, !DIExpression(), !1241)
    #dbg_value(i32 %29, !786, !DIExpression(), !1241)
  call void @HudTeam_SetTargetHpMax(i32 noundef %29, i32 noundef %350) #8, !dbg !1242
  %351 = call i32 @BtlSide_GetSwitchTarget(i32 noundef %29) #8, !dbg !1243
    #dbg_value(i32 %351, !787, !DIExpression(), !1244)
    #dbg_value(i32 %29, !789, !DIExpression(), !1244)
  call void @HudTeam_SetTarget(i32 noundef %29, i32 noundef %351) #8, !dbg !1245
  %352 = call i32 @BtlCtrl_IsSwitching(i32 noundef %29) #8, !dbg !1246
    #dbg_value(i32 %352, !674, !DIExpression(), !834)
  call void @HudGauge_SetSwitching(i32 noundef %29, i32 noundef %352) #8, !dbg !1247
  call void @HudTeam_SetSwitching(i32 noundef %29, i32 noundef %352) #8, !dbg !1248
  br label %353, !dbg !1249

353:                                              ; preds = %343, %329
    #dbg_value(i32 %29, !673, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !822)
  br i1 %28, label %27, label %354, !dbg !1250, !llvm.loop !1251

354:                                              ; preds = %353
  %355 = call i32 @BtlCtrl_TestProgressFrameBit() #8, !dbg !1254
  %356 = icmp eq i32 %355, 0, !dbg !1256
  br i1 %356, label %358, label %357, !dbg !1257

357:                                              ; preds = %354
  call void @HudNotice_Show(i32 noundef 8) #8, !dbg !1258
  br label %358, !dbg !1260

358:                                              ; preds = %357, %354
  ret void, !dbg !1261
}

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local i32 @Battle_GetMode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1266 dso_local void @HudTimer_SetCount(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local i32 @BtlCtrl_GetWork5A8Count() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local void @HudTimer_SetTime(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1269 dso_local i32 @BtlSeq_GetTimeLeft() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1270 dso_local i32 @BtlGame_IsReplay() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local void @HudNotice_ShowReplayMark(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1272 dso_local i32 @BtlSide_GetHp(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1275 dso_local i32 @Port_HudFighter(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local void @HudGauge_SetHp(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1279 dso_local i32 @BtlSide_GetKi(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1280 dso_local void @HudGauge_SetKi(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local i32 @BtlSide_GetParamUnk2C(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1282 dso_local i32 @BtlSide_TestFlagBE(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local void @HudGauge_SetKiReserve(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local i32 @BtlCtrl_GetStatMod0(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1285 dso_local i32 @BtlCtrl_GetStatMod3(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1286 dso_local i32 @BtlCtrl_GetStatMod1(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1287 dso_local i32 @BtlCtrl_GetStatMod2(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1288 dso_local void @HudGauge_SetStatIcons(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1291 dso_local i32 @BtlSide_GetBlast(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1292 dso_local void @HudGauge_SetBlast(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1293 dso_local i32 @BtlSide_GetMaxPower(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1294 dso_local void @HudGauge_SetMaxPower(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1295 dso_local ptr @BtlCtrl_GetObj(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1298 dso_local void @HudGauge_SetFighter(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1301 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local i32 @BtlSide_IsComboHitNew(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1457 dso_local i32 @BtlCtrl_GetClashCount(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1458 dso_local void @HudCombo_SetHits(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local i32 @BtlSide_GetComboHits(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1460 dso_local i32 @BtlCtrl_GetOppUnkD50(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1461 dso_local i32 @BtlSide_GetComboDamage(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local void @HudCombo_SetDamage(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1463 dso_local void @HudGauge_ShakeHp(i32 noundef, i16 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local i32 @BtlSide_IsComboShown(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local i32 @BtlCtrl_GetFlagDEtoE2(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1468 dso_local void @Port_HudComboSetTechnique(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1469 dso_local i32 @BtlCtrl_IsFlag6Raised(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1470 dso_local void @HudCombo_SetMessage(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @HudGauge_ShakeKi(i32 noundef, i16 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1472 dso_local i32 @BtlCtrl_TestFlag71(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1473 dso_local i32 @BtlCtrl_IsFlag5RaisedInFight(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local i32 @BtlCtrl_TestFlagE3(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1475 dso_local i32 @BtlCtrl_IsFlag9CRaised(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1476 dso_local void @HudPrompt_SetActionHint(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1477 dso_local i32 @BtlCtrl_GetChangePrompt(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1480 dso_local void @HudPrompt_SetButton(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1481 dso_local ptr @BtlChar_FindBySide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1482 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local i32 @BtlCtrl_TestFlagE6Pad1(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1486 dso_local i32 @BtlCtrl_TestFlagE6Pad(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1489 dso_local void @HudPrompt_ClearButton(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1490 dso_local i32 @BtlCtrl_IsFlag9ERaised(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1491 dso_local void @HudPrompt_AcceptCommand(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1492 dso_local i32 @BtlCtrl_GetTechPromptPad1(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local void @Port_HudPromptSetCommand(i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1496 dso_local i32 @BtlCtrl_GetSwitchPrompt(i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1499 dso_local void @HudPrompt_ClearCommand(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1500 dso_local i32 @BtlCtrl_TestFlagE4(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1501 dso_local void @HudTeam_StartFlipNext(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1502 dso_local i32 @BtlCtrl_TestFlagE5(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1503 dso_local void @HudTeam_StartFlipPrev(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1504 dso_local i32 @BtlSide_CountAlive(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local void @HudTeam_SetReserveCount(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local i32 @BtlSide_GetSwitchGauge(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1507 dso_local void @HudTeam_SetSwitchGauge(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1508 dso_local i32 @BtlSide_GetSwitchTargetHp(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1509 dso_local void @HudTeam_SetTargetHp(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1510 dso_local i32 @BtlSide_GetSwitchTargetHpMax(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1511 dso_local void @HudTeam_SetTargetHpMax(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1512 dso_local i32 @BtlSide_GetSwitchTarget(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1513 dso_local void @HudTeam_SetTarget(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1514 dso_local i32 @BtlCtrl_IsSwitching(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1515 dso_local void @HudGauge_SetSwitching(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1516 dso_local void @HudTeam_SetSwitching(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1517 dso_local i32 @BtlCtrl_TestProgressFrameBit() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1518 dso_local void @HudNotice_Show(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_HudComboFeed(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1519 {
    #dbg_value(i32 %0, !1521, !DIExpression(), !1532)
    #dbg_value(i32 %1, !1522, !DIExpression(), !1532)
  %3 = tail call ptr @Battle_GetWork() #8, !dbg !1533
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 6640, !dbg !1534
  %5 = load i64, ptr %4, align 8, !dbg !1534
  %6 = and i64 %5, 256, !dbg !1535
  %7 = icmp eq i64 %6, 0, !dbg !1536
  br i1 %7, label %8, label %29, !dbg !1537

8:                                                ; preds = %2
  %9 = tail call i32 @BtlSide_IsComboHitNew(i32 noundef %1) #8, !dbg !1538
    #dbg_value(i32 %9, !1523, !DIExpression(), !1532)
  %10 = icmp eq i32 %9, 1, !dbg !1539
  br i1 %10, label %11, label %18, !dbg !1540

11:                                               ; preds = %8
  %12 = tail call i32 @BtlCtrl_GetClashCount(i32 noundef %1) #8, !dbg !1541
    #dbg_value(i32 %12, !1524, !DIExpression(), !1532)
  %13 = icmp eq i32 %12, 0, !dbg !1542
  br i1 %13, label %14, label %16, !dbg !1543

14:                                               ; preds = %11
  %15 = tail call i32 @BtlSide_GetComboHits(i32 noundef %1) #8, !dbg !1544
  br label %16, !dbg !1545

16:                                               ; preds = %11, %14
  %17 = phi i32 [ %15, %14 ], [ %12, %11 ], !dbg !1546
    #dbg_value(i32 %17, !1525, !DIExpression(), !1547)
    #dbg_value(i32 %0, !1531, !DIExpression(), !1547)
  tail call void @HudCombo_SetHits(i32 noundef %0, i32 noundef %17) #8, !dbg !1548
  br label %18, !dbg !1549

18:                                               ; preds = %16, %8
  %19 = tail call i32 @BtlCtrl_GetOppUnkD50(i32 noundef %1) #8, !dbg !1550
  %20 = icmp eq i32 %19, 0, !dbg !1552
  br i1 %20, label %25, label %21, !dbg !1553

21:                                               ; preds = %18
  %22 = tail call i32 @BtlSide_GetComboDamage(i32 noundef %1) #8, !dbg !1554
    #dbg_value(i32 %22, !1524, !DIExpression(), !1532)
  %23 = icmp sgt i32 %22, -1, !dbg !1556
  br i1 %23, label %24, label %25, !dbg !1558

24:                                               ; preds = %21
  tail call void @HudCombo_SetDamage(i32 noundef %0, i32 noundef %22, i32 noundef %9) #8, !dbg !1559
  br label %25, !dbg !1561

25:                                               ; preds = %21, %24, %18
  %26 = tail call i32 @BtlSide_IsComboShown(i32 noundef %1) #8, !dbg !1562
  %27 = icmp eq i32 %26, 0, !dbg !1564
  br i1 %27, label %28, label %29, !dbg !1565

28:                                               ; preds = %25
  tail call void @HudCombo_SetHits(i32 noundef %0, i32 noundef 0) #8, !dbg !1566
  tail call void @HudCombo_SetDamage(i32 noundef %0, i32 noundef -1, i32 noundef %9) #8, !dbg !1568
  br label %29, !dbg !1569

29:                                               ; preds = %25, %28, %2
  %30 = tail call i32 @BtlCtrl_GetFlagDEtoE2(i32 noundef %1) #8, !dbg !1570
    #dbg_value(i32 %30, !1524, !DIExpression(), !1532)
  %31 = icmp sgt i32 %30, -1, !dbg !1571
  br i1 %31, label %32, label %33, !dbg !1573

32:                                               ; preds = %29
  tail call void @Port_HudComboSetTechnique(i32 noundef %0, i32 noundef %1, i32 noundef %30) #8, !dbg !1574
  br label %33, !dbg !1576

33:                                               ; preds = %32, %29
  %34 = tail call i32 @BtlCtrl_IsFlag6Raised(i32 noundef %1) #8, !dbg !1577
  %35 = icmp eq i32 %34, 0, !dbg !1579
  br i1 %35, label %37, label %36, !dbg !1580

36:                                               ; preds = %33
  tail call void @HudCombo_SetMessage(i32 noundef %0, i32 noundef 1) #8, !dbg !1581
  br label %37, !dbg !1583

37:                                               ; preds = %36, %33
  %38 = tail call i32 @BtlCtrl_TestFlag71(i32 noundef %1) #8, !dbg !1584
  %39 = icmp eq i32 %38, 0, !dbg !1586
  br i1 %39, label %41, label %40, !dbg !1587

40:                                               ; preds = %37
  tail call void @HudCombo_SetMessage(i32 noundef %0, i32 noundef 0) #8, !dbg !1588
  br label %41, !dbg !1590

41:                                               ; preds = %40, %37
  %42 = tail call i32 @BtlCtrl_IsFlag5RaisedInFight(i32 noundef %1) #8, !dbg !1591
  %43 = icmp eq i32 %42, 0, !dbg !1593
  br i1 %43, label %45, label %44, !dbg !1594

44:                                               ; preds = %41
  tail call void @HudCombo_SetMessage(i32 noundef %0, i32 noundef 2) #8, !dbg !1595
  br label %45, !dbg !1597

45:                                               ; preds = %44, %41
  %46 = tail call i32 @BtlCtrl_TestFlagE3(i32 noundef %1) #8, !dbg !1598
  %47 = icmp eq i32 %46, 0, !dbg !1600
  br i1 %47, label %49, label %48, !dbg !1601

48:                                               ; preds = %45
  tail call void @HudCombo_SetMessage(i32 noundef %0, i32 noundef 3) #8, !dbg !1602
  br label %49, !dbg !1604

49:                                               ; preds = %48, %45
  %50 = tail call i32 @BtlCtrl_IsFlag9CRaised(i32 noundef %1) #8, !dbg !1605
  %51 = icmp eq i32 %50, 0, !dbg !1607
  br i1 %51, label %53, label %52, !dbg !1608

52:                                               ; preds = %49
  tail call void @HudCombo_SetMessage(i32 noundef %0, i32 noundef 4) #8, !dbg !1609
  br label %53, !dbg !1611

53:                                               ; preds = %52, %49
  ret void, !dbg !1612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_Reset() local_unnamed_addr #2 !dbg !1613 {
  tail call void @HudGauge_Reset() #8, !dbg !1614
  tail call void @HudGauge_ResetExtras() #8, !dbg !1615
  tail call void @HudCombo_ResetParts() #8, !dbg !1616
  tail call void @HudTeam_Reset() #8, !dbg !1617
  tail call void @HudCombo_Reset() #8, !dbg !1618
  tail call void @HudNotice_Reset() #8, !dbg !1619
  tail call void @HudTimer_Reset() #8, !dbg !1620
  tail call void @HudPrompt_Reset() #8, !dbg !1621
    #dbg_value(i32 0, !453, !DIExpression(), !1622)
  %1 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1624
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1625
  %3 = load i8, ptr addrspace(271) %2, align 4, !dbg !1626
  %4 = and i8 %3, -2, !dbg !1626
  store i8 %4, ptr addrspace(271) %2, align 4, !dbg !1627
  %5 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1628
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !1629
  %7 = load i8, ptr addrspace(271) %6, align 4, !dbg !1630
  %8 = and i8 %7, -3, !dbg !1630
  store i8 %8, ptr addrspace(271) %6, align 4, !dbg !1631
  %9 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1632
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !1633
  %11 = load i8, ptr addrspace(271) %10, align 4, !dbg !1634
  %12 = and i8 %11, -5, !dbg !1634
  store i8 %12, ptr addrspace(271) %10, align 4, !dbg !1635
  %13 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1636
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !1637
  %15 = load i8, ptr addrspace(271) %14, align 4, !dbg !1638
  %16 = and i8 %15, -9, !dbg !1638
  store i8 %16, ptr addrspace(271) %14, align 4, !dbg !1639
  %17 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1640
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !1641
  %19 = load i8, ptr addrspace(271) %18, align 4, !dbg !1642
  %20 = and i8 %19, -17, !dbg !1642
  store i8 %20, ptr addrspace(271) %18, align 4, !dbg !1643
  ret void, !dbg !1644
}

; Function Attrs: noimplicitfloat
declare !dbg !1645 dso_local void @HudGauge_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1646 dso_local void @HudGauge_ResetExtras() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @HudCombo_ResetParts() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1648 dso_local void @HudTeam_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1649 dso_local void @HudCombo_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local void @HudNotice_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1651 dso_local void @HudTimer_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1652 dso_local void @HudPrompt_Reset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_SlideOut(float noundef %0) local_unnamed_addr #2 !dbg !1653 {
    #dbg_value(float %0, !1657, !DIExpression(), !1658)
  tail call void @HudGauge_SlideOut(float noundef %0) #8, !dbg !1659
  tail call void @HudTeam_SlideOut(float noundef %0) #8, !dbg !1660
  tail call void @HudTimer_SlideOut(float noundef %0) #8, !dbg !1661
  tail call void @HudPrompt_SlideOut(float noundef %0) #8, !dbg !1662
  tail call void @HudCombo_SlideOut(float noundef %0) #8, !dbg !1663
  ret void, !dbg !1664
}

; Function Attrs: noimplicitfloat
declare !dbg !1665 dso_local void @HudGauge_SlideOut(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1666 dso_local void @HudTeam_SlideOut(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1667 dso_local void @HudTimer_SlideOut(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1668 dso_local void @HudPrompt_SlideOut(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1669 dso_local void @HudCombo_SlideOut(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_SlideIn(float noundef %0) local_unnamed_addr #2 !dbg !1670 {
    #dbg_value(float %0, !1672, !DIExpression(), !1673)
  tail call void @HudGauge_SlideIn(float noundef %0) #8, !dbg !1674
  tail call void @HudTeam_SlideIn(float noundef %0) #8, !dbg !1675
  tail call void @HudTimer_SlideIn(float noundef %0) #8, !dbg !1676
  tail call void @HudPrompt_SlideIn(float noundef %0) #8, !dbg !1677
  tail call void @HudCombo_SlideIn(float noundef %0) #8, !dbg !1678
  ret void, !dbg !1679
}

; Function Attrs: noimplicitfloat
declare !dbg !1680 dso_local void @HudGauge_SlideIn(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1681 dso_local void @HudTeam_SlideIn(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1682 dso_local void @HudTimer_SlideIn(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1683 dso_local void @HudPrompt_SlideIn(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1684 dso_local void @HudCombo_SlideIn(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Hud_Draw() local_unnamed_addr #2 !dbg !1685 {
  tail call void @Port_EsenciaHudBegin() #8, !dbg !1686
  tail call void @Vu0Cur_ResetStack() #8, !dbg !1688
  tail call void @Vu0Cur_LoadIdentity() #8, !dbg !1689
  tail call void @HudGfx_SetEnv() #8, !dbg !1690
  tail call void @Port_GsMarker(i32 noundef 18) #8, !dbg !1691
  %1 = tail call i32 @Battle_GetMode() #8, !dbg !1692
  %2 = icmp eq i32 %1, 7, !dbg !1694
  br i1 %2, label %3, label %15, !dbg !1695

3:                                                ; preds = %0
  %4 = tail call i32 @Port_DemoHud() #8, !dbg !1696
  %5 = icmp eq i32 %4, 0, !dbg !1697
  br i1 %5, label %6, label %15, !dbg !1698

6:                                                ; preds = %3
  %7 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1699
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !1701
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1701
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1699
  tail call void @HudNode_Update(ptr noundef %10) #9, !dbg !1702
  %11 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1703
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !1704
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1704
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1703
  tail call void @HudNode_Draw(ptr noundef %14, i32 noundef 0) #9, !dbg !1705
  br label %515, !dbg !1706

15:                                               ; preds = %3, %0
  %16 = tail call i32 @BtlGame_IsReplay() #8, !dbg !1707
  %17 = icmp eq i32 %16, 0, !dbg !1709
  br i1 %17, label %367, label %18, !dbg !1710

18:                                               ; preds = %15
  %19 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1711
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !1713
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1714
  switch i32 %21, label %515 [
    i32 0, label %22
    i32 1, label %122
    i32 2, label %271
  ], !dbg !1715

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !1716
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1716
  %25 = and i32 %24, 1, !dbg !1719
  %26 = icmp eq i32 %25, 0, !dbg !1720
  br i1 %26, label %42, label %27, !dbg !1721

27:                                               ; preds = %22
  %28 = tail call i32 @Port_FightExtras() #8, !dbg !1722
  %29 = icmp eq i32 %28, 0, !dbg !1725
  br i1 %29, label %30, label %42, !dbg !1726

30:                                               ; preds = %27
  %31 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !1727
  %32 = icmp eq i32 %31, 0, !dbg !1728
  br i1 %32, label %33, label %42, !dbg !1729

33:                                               ; preds = %30
  tail call void @HudTeam_SelectSide(i32 noundef 0) #8, !dbg !1730
  %34 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1732
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1733
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !1733
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1732
  tail call void @HudNode_Update(ptr noundef %37) #9, !dbg !1734
  tail call void @HudTeam_SelectSide(i32 noundef 1) #8, !dbg !1735
  %38 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1736
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !1737
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !1737
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1736
  tail call void @HudNode_Update(ptr noundef %41) #9, !dbg !1738
  br label %42, !dbg !1739

42:                                               ; preds = %27, %30, %33, %22
  %43 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1740
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !1742
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1742
  %46 = and i32 %45, 1, !dbg !1743
  %47 = icmp eq i32 %46, 0, !dbg !1744
  br i1 %47, label %55, label %48, !dbg !1745

48:                                               ; preds = %42
  tail call void @HudGfx_ClearAlpha() #8, !dbg !1746
  tail call void @HudGauge_SelectSide(i32 noundef 0) #8, !dbg !1748
  %49 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1749
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !1750
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1749
  tail call void @HudNode_Update(ptr noundef %51) #9, !dbg !1751
  tail call void @HudGfx_ClearAlpha() #8, !dbg !1752
  tail call void @HudGauge_SelectSide(i32 noundef 1) #8, !dbg !1753
  %52 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1754
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1755
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1754
  tail call void @HudNode_Update(ptr noundef %54) #9, !dbg !1756
  br label %56, !dbg !1757

55:                                               ; preds = %42
  tail call void @HudNotice_ShowReplayMark(i32 noundef 0) #8, !dbg !1758
  br label %56

56:                                               ; preds = %55, %48
  %57 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1760
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !1762
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1762
  %60 = and i32 %59, 2, !dbg !1763
  %61 = icmp eq i32 %60, 0, !dbg !1764
  br i1 %61, label %69, label %62, !dbg !1765

62:                                               ; preds = %56
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !1766
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !1766
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1768
  tail call void @HudNode_Update(ptr noundef %65) #9, !dbg !1769
  %66 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1770
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 48
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1772
  br label %69, !dbg !1773

69:                                               ; preds = %62, %56
  %70 = phi i32 [ %68, %62 ], [ %59, %56 ], !dbg !1772
  %71 = and i32 %70, 16, !dbg !1774
  %72 = icmp eq i32 %71, 0, !dbg !1775
  br i1 %72, label %85, label %73, !dbg !1776

73:                                               ; preds = %69
  tail call void @HudPrompt_SelectSide(i32 noundef 0) #8, !dbg !1777
  %74 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1779
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 20, !dbg !1780
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1780
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1779
  tail call void @HudNode_Update(ptr noundef %77) #9, !dbg !1781
  %78 = tail call i32 @Battle_IsSplitScreen() #8, !dbg !1782
  %79 = icmp eq i32 %78, 0, !dbg !1784
  br i1 %79, label %85, label %80, !dbg !1785

80:                                               ; preds = %73
  tail call void @HudPrompt_SelectSide(i32 noundef 1) #8, !dbg !1786
  %81 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1788
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 20, !dbg !1789
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !1789
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1788
  tail call void @HudNode_Update(ptr noundef %84) #9, !dbg !1790
  br label %85, !dbg !1791

85:                                               ; preds = %73, %80, %69
  %86 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1792
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 48, !dbg !1794
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !1794
  %89 = and i32 %88, 8, !dbg !1795
  %90 = icmp eq i32 %89, 0, !dbg !1796
  br i1 %90, label %103, label %91, !dbg !1797

91:                                               ; preds = %85
  tail call void @HudCombo_SelectSide(i32 noundef 0) #8, !dbg !1798
  %92 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1800
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !1801
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !1801
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1800
  tail call void @HudNode_Update(ptr noundef %95) #9, !dbg !1802
  tail call void @HudCombo_SelectSide(i32 noundef 1) #8, !dbg !1803
  %96 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1804
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !1805
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !1805
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !1804
  tail call void @HudNode_Update(ptr noundef %99) #9, !dbg !1806
  %100 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1807
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 48
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1809
  br label %103, !dbg !1810

103:                                              ; preds = %91, %85
  %104 = phi i32 [ %102, %91 ], [ %88, %85 ], !dbg !1809
  %105 = phi ptr addrspace(271) [ %100, %91 ], [ %86, %85 ], !dbg !1807
  %106 = and i32 %104, 4, !dbg !1811
  %107 = icmp eq i32 %106, 0, !dbg !1812
  br i1 %107, label %113, label %108, !dbg !1813

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 12, !dbg !1814
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !1814
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1816
  tail call void @HudNode_Update(ptr noundef %111) #9, !dbg !1817
  %112 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1818
  br label %113, !dbg !1819

113:                                              ; preds = %108, %103
  %114 = phi ptr addrspace(271) [ %112, %108 ], [ %105, %103 ], !dbg !1818
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 24, !dbg !1820
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !1820
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !1818
  tail call void @HudNode_Update(ptr noundef %117) #9, !dbg !1821
  %118 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1822
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 24, !dbg !1823
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !1823
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1822
  tail call void @HudNode_Draw(ptr noundef %121, i32 noundef 0) #9, !dbg !1824
  br label %515, !dbg !1825

122:                                              ; preds = %18
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !1826
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1826
  %125 = and i32 %124, 1, !dbg !1828
  %126 = icmp eq i32 %125, 0, !dbg !1829
  br i1 %126, label %150, label %127, !dbg !1830

127:                                              ; preds = %122
  %128 = tail call i32 @Port_FightExtras() #8, !dbg !1831
  %129 = icmp eq i32 %128, 0, !dbg !1834
  br i1 %129, label %130, label %150, !dbg !1835

130:                                              ; preds = %127
  %131 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !1836
  %132 = icmp eq i32 %131, 0, !dbg !1837
  br i1 %132, label %133, label %150, !dbg !1838

133:                                              ; preds = %130
  tail call void @HudTeam_SelectSide(i32 noundef 0) #8, !dbg !1839
  %134 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1841
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 8, !dbg !1842
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1842
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !1841
  tail call void @HudNode_Update(ptr noundef %137) #9, !dbg !1843
  %138 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1844
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !1845
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !1845
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !1844
  tail call void @HudNode_Draw(ptr noundef %141, i32 noundef 0) #9, !dbg !1846
  tail call void @HudTeam_SelectSide(i32 noundef 1) #8, !dbg !1847
  %142 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1848
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 8, !dbg !1849
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1849
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !1848
  tail call void @HudNode_Update(ptr noundef %145) #9, !dbg !1850
  %146 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1851
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 8, !dbg !1852
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !1852
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1851
  tail call void @HudNode_Draw(ptr noundef %149, i32 noundef 0) #9, !dbg !1853
  br label %150, !dbg !1854

150:                                              ; preds = %127, %130, %133, %122
  %151 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1855
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 48, !dbg !1857
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1857
  %154 = and i32 %153, 1, !dbg !1858
  %155 = icmp eq i32 %154, 0, !dbg !1859
  br i1 %155, label %176, label %156, !dbg !1860

156:                                              ; preds = %150
  %157 = tail call i32 @Port_MultiHud() #8, !dbg !1861
  %158 = icmp eq i32 %157, 0, !dbg !1864
  br i1 %158, label %159, label %175, !dbg !1865

159:                                              ; preds = %156
  %160 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !1866
  %161 = icmp eq i32 %160, 0, !dbg !1867
  br i1 %161, label %162, label %175, !dbg !1868

162:                                              ; preds = %159
  tail call void @HudGfx_ClearAlpha() #8, !dbg !1869
  tail call void @HudGauge_SelectSide(i32 noundef 0) #8, !dbg !1871
  %163 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1872
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !1873
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !1872
  tail call void @HudNode_Update(ptr noundef %165) #9, !dbg !1874
  %166 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1875
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !1876
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !1875
  tail call void @HudNode_Draw(ptr noundef %168, i32 noundef 0) #9, !dbg !1877
  tail call void @HudGfx_ClearAlpha() #8, !dbg !1878
  tail call void @HudGauge_SelectSide(i32 noundef 1) #8, !dbg !1879
  %169 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1880
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !1881
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !1880
  tail call void @HudNode_Update(ptr noundef %171) #9, !dbg !1882
  %172 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1883
  %173 = load ptr addrspace(271), ptr addrspace(271) %172, align 4, !dbg !1884
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !1883
  tail call void @HudNode_Draw(ptr noundef %174, i32 noundef 0) #9, !dbg !1885
  br label %175, !dbg !1886

175:                                              ; preds = %162, %159, %156
  tail call void @HudGauge_DrawExtras() #8, !dbg !1887
  br label %177, !dbg !1888

176:                                              ; preds = %150
  tail call void @HudNotice_ShowReplayMark(i32 noundef 0) #8, !dbg !1889
  br label %177

177:                                              ; preds = %176, %175
  %178 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1891
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 48, !dbg !1893
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !1893
  %181 = and i32 %180, 2, !dbg !1894
  %182 = icmp eq i32 %181, 0, !dbg !1895
  br i1 %182, label %194, label %183, !dbg !1896

183:                                              ; preds = %177
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 4, !dbg !1897
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !1897
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !1899
  tail call void @HudNode_Update(ptr noundef %186) #9, !dbg !1900
  %187 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1901
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !1902
  %189 = load ptr addrspace(271), ptr addrspace(271) %188, align 4, !dbg !1902
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !1901
  tail call void @HudNode_Draw(ptr noundef %190, i32 noundef 0) #9, !dbg !1903
  %191 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1904
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 48
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1906
  br label %194, !dbg !1907

194:                                              ; preds = %183, %177
  %195 = phi i32 [ %193, %183 ], [ %180, %177 ], !dbg !1906
  %196 = and i32 %195, 16, !dbg !1908
  %197 = icmp eq i32 %196, 0, !dbg !1909
  br i1 %197, label %222, label %198, !dbg !1910

198:                                              ; preds = %194
  tail call void @HudPrompt_SelectSide(i32 noundef 0) #8, !dbg !1911
  %199 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1913
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 20, !dbg !1914
  %201 = load ptr addrspace(271), ptr addrspace(271) %200, align 4, !dbg !1914
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !1913
  tail call void @HudNode_Update(ptr noundef %202) #9, !dbg !1915
  %203 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1916
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 20, !dbg !1917
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !1917
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !1916
  tail call void @HudNode_Draw(ptr noundef %206, i32 noundef 0) #9, !dbg !1918
  %207 = tail call i32 @Battle_IsSplitScreen() #8, !dbg !1919
  %208 = icmp eq i32 %207, 0, !dbg !1921
  br i1 %208, label %218, label %209, !dbg !1922

209:                                              ; preds = %198
  tail call void @HudPrompt_SelectSide(i32 noundef 1) #8, !dbg !1923
  %210 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1925
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 20, !dbg !1926
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !1926
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !1925
  tail call void @HudNode_Update(ptr noundef %213) #9, !dbg !1927
  %214 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1928
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 20, !dbg !1929
  %216 = load ptr addrspace(271), ptr addrspace(271) %215, align 4, !dbg !1929
  %217 = addrspacecast ptr addrspace(271) %216 to ptr, !dbg !1928
  tail call void @HudNode_Draw(ptr noundef %217, i32 noundef 0) #9, !dbg !1930
  br label %218, !dbg !1931

218:                                              ; preds = %209, %198
  tail call void @HudPrompt_DrawNames() #8, !dbg !1932
  %219 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1933
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 48
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !1935
  br label %222, !dbg !1936

222:                                              ; preds = %218, %194
  %223 = phi i32 [ %221, %218 ], [ %195, %194 ], !dbg !1935
  %224 = and i32 %223, 8, !dbg !1937
  %225 = icmp eq i32 %224, 0, !dbg !1938
  br i1 %225, label %251, label %226, !dbg !1939

226:                                              ; preds = %222
  %227 = tail call i32 @Port_MultiHud() #8, !dbg !1940
  %228 = icmp eq i32 %227, 0, !dbg !1943
  br i1 %228, label %234, label %229, !dbg !1944

229:                                              ; preds = %226
  %230 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1945
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 16, !dbg !1947
  %232 = load ptr addrspace(271), ptr addrspace(271) %231, align 4, !dbg !1947
  %233 = addrspacecast ptr addrspace(271) %232 to ptr, !dbg !1945
  tail call void @HudCombo_DrawParts(ptr noundef %233) #8, !dbg !1948
  br label %251, !dbg !1949

234:                                              ; preds = %226
  tail call void @HudCombo_SelectSide(i32 noundef 0) #8, !dbg !1950
  %235 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1952
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 16, !dbg !1953
  %237 = load ptr addrspace(271), ptr addrspace(271) %236, align 4, !dbg !1953
  %238 = addrspacecast ptr addrspace(271) %237 to ptr, !dbg !1952
  tail call void @HudNode_Update(ptr noundef %238) #9, !dbg !1954
  %239 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1955
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 16, !dbg !1956
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !1956
  %242 = addrspacecast ptr addrspace(271) %241 to ptr, !dbg !1955
  tail call void @HudNode_Draw(ptr noundef %242, i32 noundef 0) #9, !dbg !1957
  tail call void @HudCombo_SelectSide(i32 noundef 1) #8, !dbg !1958
  %243 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1959
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 16, !dbg !1960
  %245 = load ptr addrspace(271), ptr addrspace(271) %244, align 4, !dbg !1960
  %246 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !1959
  tail call void @HudNode_Update(ptr noundef %246) #9, !dbg !1961
  %247 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1962
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 16, !dbg !1963
  %249 = load ptr addrspace(271), ptr addrspace(271) %248, align 4, !dbg !1963
  %250 = addrspacecast ptr addrspace(271) %249 to ptr, !dbg !1962
  tail call void @HudNode_Draw(ptr noundef %250, i32 noundef 0) #9, !dbg !1964
  tail call void @HudCombo_DrawText() #8, !dbg !1965
  br label %251

251:                                              ; preds = %229, %234, %222
  %252 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1966
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 48, !dbg !1968
  %254 = load i32, ptr addrspace(271) %253, align 4, !dbg !1968
  %255 = and i32 %254, 4, !dbg !1969
  %256 = icmp eq i32 %255, 0, !dbg !1970
  br i1 %256, label %266, label %257, !dbg !1971

257:                                              ; preds = %251
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 12, !dbg !1972
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !1972
  %260 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !1974
  tail call void @HudNode_Update(ptr noundef %260) #9, !dbg !1975
  %261 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1976
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 12, !dbg !1977
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !1977
  %264 = addrspacecast ptr addrspace(271) %263 to ptr, !dbg !1976
  tail call void @HudNode_Draw(ptr noundef %264, i32 noundef 0) #9, !dbg !1978
  %265 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1979
  br label %266, !dbg !1980

266:                                              ; preds = %257, %251
  %267 = phi ptr addrspace(271) [ %265, %257 ], [ %252, %251 ], !dbg !1979
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 24, !dbg !1981
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !1981
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !1979
  tail call void @HudNode_Update(ptr noundef %270) #9, !dbg !1982
  br label %515, !dbg !1983

271:                                              ; preds = %18
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !1984
  %273 = load i32, ptr addrspace(271) %272, align 4, !dbg !1984
  %274 = and i32 %273, 1, !dbg !1986
  %275 = icmp eq i32 %274, 0, !dbg !1987
  br i1 %275, label %291, label %276, !dbg !1988

276:                                              ; preds = %271
  %277 = tail call i32 @Port_FightExtras() #8, !dbg !1989
  %278 = icmp eq i32 %277, 0, !dbg !1992
  br i1 %278, label %279, label %291, !dbg !1993

279:                                              ; preds = %276
  %280 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !1994
  %281 = icmp eq i32 %280, 0, !dbg !1995
  br i1 %281, label %282, label %291, !dbg !1996

282:                                              ; preds = %279
  tail call void @HudTeam_SelectSide(i32 noundef 0) #8, !dbg !1997
  %283 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !1999
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 8, !dbg !2000
  %285 = load ptr addrspace(271), ptr addrspace(271) %284, align 4, !dbg !2000
  %286 = addrspacecast ptr addrspace(271) %285 to ptr, !dbg !1999
  tail call void @HudNode_Update(ptr noundef %286) #9, !dbg !2001
  tail call void @HudTeam_SelectSide(i32 noundef 1) #8, !dbg !2002
  %287 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2003
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 8, !dbg !2004
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !2004
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !2003
  tail call void @HudNode_Update(ptr noundef %290) #9, !dbg !2005
  br label %291, !dbg !2006

291:                                              ; preds = %276, %279, %282, %271
  %292 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2007
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 48, !dbg !2009
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !2009
  %295 = and i32 %294, 1, !dbg !2010
  %296 = icmp eq i32 %295, 0, !dbg !2011
  br i1 %296, label %304, label %297, !dbg !2012

297:                                              ; preds = %291
  tail call void @HudGfx_ClearAlpha() #8, !dbg !2013
  tail call void @HudGauge_SelectSide(i32 noundef 0) #8, !dbg !2015
  %298 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2016
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !2017
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !2016
  tail call void @HudNode_Update(ptr noundef %300) #9, !dbg !2018
  tail call void @HudGfx_ClearAlpha() #8, !dbg !2019
  tail call void @HudGauge_SelectSide(i32 noundef 1) #8, !dbg !2020
  %301 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2021
  %302 = load ptr addrspace(271), ptr addrspace(271) %301, align 4, !dbg !2022
  %303 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !2021
  tail call void @HudNode_Update(ptr noundef %303) #9, !dbg !2023
  br label %305, !dbg !2024

304:                                              ; preds = %291
  tail call void @HudNotice_ShowReplayMark(i32 noundef 0) #8, !dbg !2025
  br label %305

305:                                              ; preds = %304, %297
  %306 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2027
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 48, !dbg !2029
  %308 = load i32, ptr addrspace(271) %307, align 4, !dbg !2029
  %309 = and i32 %308, 2, !dbg !2030
  %310 = icmp eq i32 %309, 0, !dbg !2031
  br i1 %310, label %318, label %311, !dbg !2032

311:                                              ; preds = %305
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !2033
  %313 = load ptr addrspace(271), ptr addrspace(271) %312, align 4, !dbg !2033
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !2035
  tail call void @HudNode_Update(ptr noundef %314) #9, !dbg !2036
  %315 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2037
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 48
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !2039
  br label %318, !dbg !2040

318:                                              ; preds = %311, %305
  %319 = phi i32 [ %317, %311 ], [ %308, %305 ], !dbg !2039
  %320 = and i32 %319, 16, !dbg !2041
  %321 = icmp eq i32 %320, 0, !dbg !2042
  br i1 %321, label %334, label %322, !dbg !2043

322:                                              ; preds = %318
  tail call void @HudPrompt_SelectSide(i32 noundef 0) #8, !dbg !2044
  %323 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2046
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 20, !dbg !2047
  %325 = load ptr addrspace(271), ptr addrspace(271) %324, align 4, !dbg !2047
  %326 = addrspacecast ptr addrspace(271) %325 to ptr, !dbg !2046
  tail call void @HudNode_Update(ptr noundef %326) #9, !dbg !2048
  %327 = tail call i32 @Battle_IsSplitScreen() #8, !dbg !2049
  %328 = icmp eq i32 %327, 0, !dbg !2051
  br i1 %328, label %334, label %329, !dbg !2052

329:                                              ; preds = %322
  tail call void @HudPrompt_SelectSide(i32 noundef 1) #8, !dbg !2053
  %330 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2055
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 20, !dbg !2056
  %332 = load ptr addrspace(271), ptr addrspace(271) %331, align 4, !dbg !2056
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !2055
  tail call void @HudNode_Update(ptr noundef %333) #9, !dbg !2057
  br label %334, !dbg !2058

334:                                              ; preds = %322, %329, %318
  %335 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2059
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 48, !dbg !2061
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !2061
  %338 = and i32 %337, 8, !dbg !2062
  %339 = icmp eq i32 %338, 0, !dbg !2063
  br i1 %339, label %352, label %340, !dbg !2064

340:                                              ; preds = %334
  tail call void @HudCombo_SelectSide(i32 noundef 0) #8, !dbg !2065
  %341 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2067
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 16, !dbg !2068
  %343 = load ptr addrspace(271), ptr addrspace(271) %342, align 4, !dbg !2068
  %344 = addrspacecast ptr addrspace(271) %343 to ptr, !dbg !2067
  tail call void @HudNode_Update(ptr noundef %344) #9, !dbg !2069
  tail call void @HudCombo_SelectSide(i32 noundef 1) #8, !dbg !2070
  %345 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2071
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 16, !dbg !2072
  %347 = load ptr addrspace(271), ptr addrspace(271) %346, align 4, !dbg !2072
  %348 = addrspacecast ptr addrspace(271) %347 to ptr, !dbg !2071
  tail call void @HudNode_Update(ptr noundef %348) #9, !dbg !2073
  %349 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2074
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 48
  %351 = load i32, ptr addrspace(271) %350, align 4, !dbg !2076
  br label %352, !dbg !2077

352:                                              ; preds = %340, %334
  %353 = phi i32 [ %351, %340 ], [ %337, %334 ], !dbg !2076
  %354 = phi ptr addrspace(271) [ %349, %340 ], [ %335, %334 ], !dbg !2074
  %355 = and i32 %353, 4, !dbg !2078
  %356 = icmp eq i32 %355, 0, !dbg !2079
  br i1 %356, label %362, label %357, !dbg !2080

357:                                              ; preds = %352
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 12, !dbg !2081
  %359 = load ptr addrspace(271), ptr addrspace(271) %358, align 4, !dbg !2081
  %360 = addrspacecast ptr addrspace(271) %359 to ptr, !dbg !2083
  tail call void @HudNode_Update(ptr noundef %360) #9, !dbg !2084
  %361 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2085
  br label %362, !dbg !2086

362:                                              ; preds = %357, %352
  %363 = phi ptr addrspace(271) [ %361, %357 ], [ %354, %352 ], !dbg !2085
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 24, !dbg !2087
  %365 = load ptr addrspace(271), ptr addrspace(271) %364, align 4, !dbg !2087
  %366 = addrspacecast ptr addrspace(271) %365 to ptr, !dbg !2085
  tail call void @HudNode_Update(ptr noundef %366) #9, !dbg !2088
  br label %515, !dbg !2089

367:                                              ; preds = %15
  %368 = tail call i32 @Battle_GetMode() #8, !dbg !2090
  %369 = icmp eq i32 %368, 1, !dbg !2093
  br i1 %369, label %399, label %370, !dbg !2094

370:                                              ; preds = %367
  %371 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2095
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 48, !dbg !2098
  %373 = load i32, ptr addrspace(271) %372, align 4, !dbg !2098
  %374 = and i32 %373, 1, !dbg !2099
  %375 = icmp eq i32 %374, 0, !dbg !2100
  br i1 %375, label %399, label %376, !dbg !2101

376:                                              ; preds = %370
  %377 = tail call i32 @Port_FightExtras() #8, !dbg !2102
  %378 = icmp eq i32 %377, 0, !dbg !2105
  br i1 %378, label %379, label %399, !dbg !2106

379:                                              ; preds = %376
  %380 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !2107
  %381 = icmp eq i32 %380, 0, !dbg !2108
  br i1 %381, label %382, label %399, !dbg !2109

382:                                              ; preds = %379
  tail call void @HudTeam_SelectSide(i32 noundef 0) #8, !dbg !2110
  %383 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2112
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 8, !dbg !2113
  %385 = load ptr addrspace(271), ptr addrspace(271) %384, align 4, !dbg !2113
  %386 = addrspacecast ptr addrspace(271) %385 to ptr, !dbg !2112
  tail call void @HudNode_Update(ptr noundef %386) #9, !dbg !2114
  %387 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2115
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 8, !dbg !2116
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !2116
  %390 = addrspacecast ptr addrspace(271) %389 to ptr, !dbg !2115
  tail call void @HudNode_Draw(ptr noundef %390, i32 noundef 0) #9, !dbg !2117
  tail call void @HudTeam_SelectSide(i32 noundef 1) #8, !dbg !2118
  %391 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2119
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 8, !dbg !2120
  %393 = load ptr addrspace(271), ptr addrspace(271) %392, align 4, !dbg !2120
  %394 = addrspacecast ptr addrspace(271) %393 to ptr, !dbg !2119
  tail call void @HudNode_Update(ptr noundef %394) #9, !dbg !2121
  %395 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2122
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %395, i32 8, !dbg !2123
  %397 = load ptr addrspace(271), ptr addrspace(271) %396, align 4, !dbg !2123
  %398 = addrspacecast ptr addrspace(271) %397 to ptr, !dbg !2122
  tail call void @HudNode_Draw(ptr noundef %398, i32 noundef 0) #9, !dbg !2124
  br label %399, !dbg !2125

399:                                              ; preds = %370, %382, %379, %376, %367
  %400 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2126
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 48, !dbg !2128
  %402 = load i32, ptr addrspace(271) %401, align 4, !dbg !2128
  %403 = and i32 %402, 1, !dbg !2129
  %404 = icmp eq i32 %403, 0, !dbg !2130
  br i1 %404, label %428, label %405, !dbg !2131

405:                                              ; preds = %399
  %406 = tail call i32 @Port_MultiHud() #8, !dbg !2132
  %407 = icmp eq i32 %406, 0, !dbg !2135
  br i1 %407, label %408, label %424, !dbg !2136

408:                                              ; preds = %405
  %409 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #8, !dbg !2137
  %410 = icmp eq i32 %409, 0, !dbg !2138
  br i1 %410, label %411, label %424, !dbg !2139

411:                                              ; preds = %408
  tail call void @HudGfx_ClearAlpha() #8, !dbg !2140
  tail call void @HudGauge_SelectSide(i32 noundef 0) #8, !dbg !2142
  %412 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2143
  %413 = load ptr addrspace(271), ptr addrspace(271) %412, align 4, !dbg !2144
  %414 = addrspacecast ptr addrspace(271) %413 to ptr, !dbg !2143
  tail call void @HudNode_Update(ptr noundef %414) #9, !dbg !2145
  %415 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2146
  %416 = load ptr addrspace(271), ptr addrspace(271) %415, align 4, !dbg !2147
  %417 = addrspacecast ptr addrspace(271) %416 to ptr, !dbg !2146
  tail call void @HudNode_Draw(ptr noundef %417, i32 noundef 0) #9, !dbg !2148
  tail call void @HudGfx_ClearAlpha() #8, !dbg !2149
  tail call void @HudGauge_SelectSide(i32 noundef 1) #8, !dbg !2150
  %418 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2151
  %419 = load ptr addrspace(271), ptr addrspace(271) %418, align 4, !dbg !2152
  %420 = addrspacecast ptr addrspace(271) %419 to ptr, !dbg !2151
  tail call void @HudNode_Update(ptr noundef %420) #9, !dbg !2153
  %421 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2154
  %422 = load ptr addrspace(271), ptr addrspace(271) %421, align 4, !dbg !2155
  %423 = addrspacecast ptr addrspace(271) %422 to ptr, !dbg !2154
  tail call void @HudNode_Draw(ptr noundef %423, i32 noundef 0) #9, !dbg !2156
  br label %424, !dbg !2157

424:                                              ; preds = %411, %408, %405
  tail call void @HudGauge_DrawExtras() #8, !dbg !2158
  %425 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2159
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 48
  %427 = load i32, ptr addrspace(271) %426, align 4, !dbg !2161
  br label %428, !dbg !2162

428:                                              ; preds = %424, %399
  %429 = phi i32 [ %427, %424 ], [ %402, %399 ], !dbg !2161
  %430 = phi ptr addrspace(271) [ %425, %424 ], [ %400, %399 ], !dbg !2159
  %431 = and i32 %429, 2, !dbg !2163
  %432 = icmp eq i32 %431, 0, !dbg !2164
  br i1 %432, label %444, label %433, !dbg !2165

433:                                              ; preds = %428
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 4, !dbg !2166
  %435 = load ptr addrspace(271), ptr addrspace(271) %434, align 4, !dbg !2166
  %436 = addrspacecast ptr addrspace(271) %435 to ptr, !dbg !2168
  tail call void @HudNode_Update(ptr noundef %436) #9, !dbg !2169
  %437 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2170
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 4, !dbg !2171
  %439 = load ptr addrspace(271), ptr addrspace(271) %438, align 4, !dbg !2171
  %440 = addrspacecast ptr addrspace(271) %439 to ptr, !dbg !2170
  tail call void @HudNode_Draw(ptr noundef %440, i32 noundef 0) #9, !dbg !2172
  %441 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2173
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 48
  %443 = load i32, ptr addrspace(271) %442, align 4, !dbg !2175
  br label %444, !dbg !2176

444:                                              ; preds = %433, %428
  %445 = phi i32 [ %443, %433 ], [ %429, %428 ], !dbg !2175
  %446 = and i32 %445, 16, !dbg !2177
  %447 = icmp eq i32 %446, 0, !dbg !2178
  br i1 %447, label %472, label %448, !dbg !2179

448:                                              ; preds = %444
  tail call void @HudPrompt_SelectSide(i32 noundef 0) #8, !dbg !2180
  %449 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2182
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 20, !dbg !2183
  %451 = load ptr addrspace(271), ptr addrspace(271) %450, align 4, !dbg !2183
  %452 = addrspacecast ptr addrspace(271) %451 to ptr, !dbg !2182
  tail call void @HudNode_Update(ptr noundef %452) #9, !dbg !2184
  %453 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2185
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 20, !dbg !2186
  %455 = load ptr addrspace(271), ptr addrspace(271) %454, align 4, !dbg !2186
  %456 = addrspacecast ptr addrspace(271) %455 to ptr, !dbg !2185
  tail call void @HudNode_Draw(ptr noundef %456, i32 noundef 0) #9, !dbg !2187
  %457 = tail call i32 @Battle_IsSplitScreen() #8, !dbg !2188
  %458 = icmp eq i32 %457, 0, !dbg !2190
  br i1 %458, label %468, label %459, !dbg !2191

459:                                              ; preds = %448
  tail call void @HudPrompt_SelectSide(i32 noundef 1) #8, !dbg !2192
  %460 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2194
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 20, !dbg !2195
  %462 = load ptr addrspace(271), ptr addrspace(271) %461, align 4, !dbg !2195
  %463 = addrspacecast ptr addrspace(271) %462 to ptr, !dbg !2194
  tail call void @HudNode_Update(ptr noundef %463) #9, !dbg !2196
  %464 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2197
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 20, !dbg !2198
  %466 = load ptr addrspace(271), ptr addrspace(271) %465, align 4, !dbg !2198
  %467 = addrspacecast ptr addrspace(271) %466 to ptr, !dbg !2197
  tail call void @HudNode_Draw(ptr noundef %467, i32 noundef 0) #9, !dbg !2199
  br label %468, !dbg !2200

468:                                              ; preds = %459, %448
  tail call void @HudPrompt_DrawNames() #8, !dbg !2201
  %469 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2202
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 48
  %471 = load i32, ptr addrspace(271) %470, align 4, !dbg !2204
  br label %472, !dbg !2205

472:                                              ; preds = %468, %444
  %473 = phi i32 [ %471, %468 ], [ %445, %444 ], !dbg !2204
  %474 = and i32 %473, 8, !dbg !2206
  %475 = icmp eq i32 %474, 0, !dbg !2207
  br i1 %475, label %501, label %476, !dbg !2208

476:                                              ; preds = %472
  %477 = tail call i32 @Port_MultiHud() #8, !dbg !2209
  %478 = icmp eq i32 %477, 0, !dbg !2212
  br i1 %478, label %484, label %479, !dbg !2213

479:                                              ; preds = %476
  %480 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2214
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 16, !dbg !2216
  %482 = load ptr addrspace(271), ptr addrspace(271) %481, align 4, !dbg !2216
  %483 = addrspacecast ptr addrspace(271) %482 to ptr, !dbg !2214
  tail call void @HudCombo_DrawParts(ptr noundef %483) #8, !dbg !2217
  br label %501, !dbg !2218

484:                                              ; preds = %476
  tail call void @HudCombo_SelectSide(i32 noundef 0) #8, !dbg !2219
  %485 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2221
  %486 = getelementptr inbounds nuw i8, ptr addrspace(271) %485, i32 16, !dbg !2222
  %487 = load ptr addrspace(271), ptr addrspace(271) %486, align 4, !dbg !2222
  %488 = addrspacecast ptr addrspace(271) %487 to ptr, !dbg !2221
  tail call void @HudNode_Update(ptr noundef %488) #9, !dbg !2223
  %489 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2224
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 16, !dbg !2225
  %491 = load ptr addrspace(271), ptr addrspace(271) %490, align 4, !dbg !2225
  %492 = addrspacecast ptr addrspace(271) %491 to ptr, !dbg !2224
  tail call void @HudNode_Draw(ptr noundef %492, i32 noundef 0) #9, !dbg !2226
  tail call void @HudCombo_SelectSide(i32 noundef 1) #8, !dbg !2227
  %493 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2228
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 16, !dbg !2229
  %495 = load ptr addrspace(271), ptr addrspace(271) %494, align 4, !dbg !2229
  %496 = addrspacecast ptr addrspace(271) %495 to ptr, !dbg !2228
  tail call void @HudNode_Update(ptr noundef %496) #9, !dbg !2230
  %497 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2231
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %497, i32 16, !dbg !2232
  %499 = load ptr addrspace(271), ptr addrspace(271) %498, align 4, !dbg !2232
  %500 = addrspacecast ptr addrspace(271) %499 to ptr, !dbg !2231
  tail call void @HudNode_Draw(ptr noundef %500, i32 noundef 0) #9, !dbg !2233
  tail call void @HudCombo_DrawText() #8, !dbg !2234
  br label %501

501:                                              ; preds = %479, %484, %472
  %502 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2235
  %503 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 48, !dbg !2237
  %504 = load i32, ptr addrspace(271) %503, align 4, !dbg !2237
  %505 = and i32 %504, 4, !dbg !2238
  %506 = icmp eq i32 %505, 0, !dbg !2239
  br i1 %506, label %515, label %507, !dbg !2240

507:                                              ; preds = %501
  %508 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 12, !dbg !2241
  %509 = load ptr addrspace(271), ptr addrspace(271) %508, align 4, !dbg !2241
  %510 = addrspacecast ptr addrspace(271) %509 to ptr, !dbg !2243
  tail call void @HudNode_Update(ptr noundef %510) #9, !dbg !2244
  %511 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !2245
  %512 = getelementptr inbounds nuw i8, ptr addrspace(271) %511, i32 12, !dbg !2246
  %513 = load ptr addrspace(271), ptr addrspace(271) %512, align 4, !dbg !2246
  %514 = addrspacecast ptr addrspace(271) %513 to ptr, !dbg !2245
  tail call void @HudNode_Draw(ptr noundef %514, i32 noundef 0) #9, !dbg !2247
  br label %515, !dbg !2248

515:                                              ; preds = %18, %362, %266, %113, %507, %501, %6
  tail call void @PortTbo_SparSign() #8, !dbg !2249
  tail call void @Hud_ClearTexMarks() #9, !dbg !2251
  ret void, !dbg !2252
}

; Function Attrs: noimplicitfloat
declare !dbg !2253 dso_local void @Port_EsenciaHudBegin() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2254 dso_local void @Vu0Cur_ResetStack() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2255 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2256 dso_local void @HudGfx_SetEnv() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2257 dso_local i32 @Port_DemoHud() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2260 dso_local i32 @Port_FightExtras() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2261 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2266 dso_local void @HudTeam_SelectSide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2267 dso_local void @HudGfx_ClearAlpha() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2268 dso_local void @HudGauge_SelectSide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2269 dso_local void @HudPrompt_SelectSide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2270 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2271 dso_local void @HudCombo_SelectSide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2272 dso_local i32 @Port_MultiHud() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2273 dso_local void @HudGauge_DrawExtras() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2274 dso_local void @HudPrompt_DrawNames() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2275 dso_local void @HudCombo_DrawParts(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2276 dso_local void @HudCombo_DrawText() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2277 dso_local void @PortTbo_SparSign() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2278 dso_local i32 @Port_NetActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2279 dso_local i32 @Port_TargetHuman(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2280 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!131, !132, !133, !134, !135, !136, !137}
!llvm.ident = !{!138}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHud", scope: !2, file: !93, line: 24, type: !103, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !90, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/battle/hud_a.c", directory: "/tmp/bt3")
!4 = !{!5, !8, !66, !89, !17}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DISubroutineType(types: !7)
!7 = !{null, null}
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DISubroutineType(types: !10)
!10 = !{null, !11}
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudNode", file: !13, line: 53, baseType: !14)
!13 = !DIFile(filename: "include/battle/hud_a.h", directory: "/tmp/bt3")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudNode", file: !13, line: 54, size: 448, elements: !15)
!15 = !{!16, !20, !23, !29, !30, !31, !32, !33, !34, !60, !61, !64, !65}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !14, file: !13, line: 55, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !18, line: 18, baseType: !19)
!18 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!19 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !14, file: !13, line: 56, baseType: !21, size: 32, offset: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !18, line: 21, baseType: !22)
!22 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !14, file: !13, line: 57, baseType: !24, size: 64, offset: 64)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !27)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !18, line: 17, baseType: !26)
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !{!28}
!28 = !DISubrange(count: 2)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !14, file: !13, line: 58, baseType: !25, size: 32, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !14, file: !13, line: 59, baseType: !25, size: 32, offset: 160)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !14, file: !13, line: 60, baseType: !25, size: 32, offset: 192)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !14, file: !13, line: 61, baseType: !25, size: 32, offset: 224)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "spriteCount", scope: !14, file: !13, line: 62, baseType: !17, size: 32, offset: 256)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !14, file: !13, line: 63, baseType: !35, size: 32, offset: 288)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudSprite", file: !13, line: 37, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudSprite", file: !13, line: 29, size: 224, elements: !39)
!39 = !{!40, !41, !44, !45, !53, !54, !57, !58, !59}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !38, file: !13, line: 30, baseType: !17, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !38, file: !13, line: 31, baseType: !42, size: 16, offset: 32)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !18, line: 15, baseType: !43)
!43 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !38, file: !13, line: 32, baseType: !42, size: 16, offset: 48)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !38, file: !13, line: 33, baseType: !46, size: 64, offset: 64)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRect", file: !13, line: 26, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRect", file: !13, line: 21, size: 64, elements: !48)
!48 = !{!49, !50, !51, !52}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !47, file: !13, line: 22, baseType: !42, size: 16)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !47, file: !13, line: 23, baseType: !42, size: 16, offset: 16)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !47, file: !13, line: 24, baseType: !42, size: 16, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !47, file: !13, line: 25, baseType: !42, size: 16, offset: 48)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !38, file: !13, line: 35, baseType: !46, size: 64, offset: 128)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !38, file: !13, line: 36, baseType: !55, size: 8, offset: 192)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !18, line: 14, baseType: !56)
!56 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !38, file: !13, line: 36, baseType: !55, size: 8, offset: 200)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !38, file: !13, line: 36, baseType: !55, size: 8, offset: 208)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !38, file: !13, line: 36, baseType: !55, size: 8, offset: 216)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !14, file: !13, line: 64, baseType: !17, size: 32, offset: 320)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !14, file: !13, line: 65, baseType: !62, size: 32, offset: 352)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !14, file: !13, line: 66, baseType: !5, size: 32, offset: 384)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !14, file: !13, line: 68, baseType: !8, size: 32, offset: 416)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRes", file: !13, line: 51, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRes", file: !13, line: 47, size: 160, elements: !69)
!69 = !{!70, !71, !75}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !68, file: !13, line: 48, baseType: !25, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !68, file: !13, line: 49, baseType: !72, size: 96, offset: 32)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 96, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 3)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !68, file: !13, line: 50, baseType: !76, size: 32, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTex", file: !13, line: 44, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTex", file: !13, line: 40, size: 512, elements: !79)
!79 = !{!80, !84, !85}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !78, file: !13, line: 41, baseType: !81, size: 320)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 320, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 40)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !78, file: !13, line: 42, baseType: !25, size: 32, offset: 320)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !78, file: !13, line: 43, baseType: !86, size: 160, offset: 352)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 160, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 20)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!90 = !{!0, !91, !98}
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !93, line: 707, type: !94, isLocal: true, isDefinition: true)
!93 = !DIFile(filename: "src/battle/hud_a.c", directory: "/tmp/bt3")
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !95, size: 112, elements: !96)
!95 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!96 = !{!97}
!97 = !DISubrange(count: 14)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !93, line: 147, type: !100, isLocal: true, isDefinition: true)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !95, size: 144, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 18)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "Hud", file: !13, line: 103, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Hud", file: !13, line: 83, size: 448, elements: !106)
!106 = !{!107, !108, !109, !110, !111, !112, !113, !114, !118, !130}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !105, file: !13, line: 84, baseType: !63, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !105, file: !13, line: 85, baseType: !63, size: 32, offset: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !105, file: !13, line: 86, baseType: !63, size: 32, offset: 64)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "notice", scope: !105, file: !13, line: 87, baseType: !63, size: 32, offset: 96)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "combo", scope: !105, file: !13, line: 88, baseType: !63, size: 32, offset: 128)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "prompt", scope: !105, file: !13, line: 89, baseType: !63, size: 32, offset: 160)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "caption", scope: !105, file: !13, line: 90, baseType: !63, size: 32, offset: 192)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !105, file: !13, line: 91, baseType: !115, size: 160, offset: 224)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 160, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 5)
!118 = !DIDerivedType(tag: DW_TAG_member, scope: !105, file: !13, line: 92, baseType: !119, size: 32, offset: 384)
!119 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !105, file: !13, line: 92, size: 32, elements: !120)
!120 = !{!121, !122}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !119, file: !13, line: 93, baseType: !17, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, scope: !119, file: !13, line: 94, baseType: !123, size: 32)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !119, file: !13, line: 94, size: 32, elements: !124)
!124 = !{!125, !126, !127, !128, !129}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "showGauges", scope: !123, file: !13, line: 95, baseType: !17, size: 1, flags: DIFlagBitField, extraData: i64 0)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "showTimer", scope: !123, file: !13, line: 96, baseType: !17, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "showNotice", scope: !123, file: !13, line: 97, baseType: !17, size: 1, offset: 2, flags: DIFlagBitField, extraData: i64 0)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "showCombo", scope: !123, file: !13, line: 98, baseType: !17, size: 1, offset: 3, flags: DIFlagBitField, extraData: i64 0)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "showPrompt", scope: !123, file: !13, line: 99, baseType: !17, size: 1, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "replayMode", scope: !105, file: !13, line: 102, baseType: !25, size: 32, offset: 416)
!131 = !{i32 7, !"Dwarf Version", i32 4}
!132 = !{i32 2, !"Debug Info Version", i32 3}
!133 = !{i32 1, !"wchar_size", i32 2}
!134 = !{i32 8, !"PIC Level", i32 2}
!135 = !{i32 7, !"uwtable", i32 2}
!136 = !{i32 1, !"MaxTLSAlign", i32 65536}
!137 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!138 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!139 = distinct !DISubprogram(name: "Hud_ClearTexMarks", scope: !93, file: !93, line: 177, type: !140, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !142, keyInstructions: true)
!140 = !DISubroutineType(types: !141)
!141 = !{null}
!142 = !{!143, !144, !145, !148}
!143 = !DILocalVariable(name: "i", scope: !139, file: !93, line: 178, type: !25)
!144 = !DILocalVariable(name: "j", scope: !139, file: !93, line: 179, type: !25)
!145 = !DILocalVariable(name: "n", scope: !146, file: !93, line: 182, type: !25)
!146 = distinct !DILexicalBlock(scope: !147, file: !93, line: 181, column: 29)
!147 = distinct !DILexicalBlock(scope: !139, file: !93, line: 181, column: 5)
!148 = !DILocalVariable(name: "t", scope: !149, file: !93, line: 185, type: !76)
!149 = distinct !DILexicalBlock(scope: !150, file: !93, line: 184, column: 33)
!150 = distinct !DILexicalBlock(scope: !146, file: !93, line: 184, column: 9)
!151 = !DILocation(line: 0, scope: !139)
!152 = !DILocation(line: 182, column: 17, scope: !146)
!153 = !DILocation(line: 182, column: 23, scope: !146)
!154 = !DILocation(line: 182, column: 31, scope: !146, atomGroup: 4, atomRank: 2)
!155 = !DILocation(line: 0, scope: !146)
!156 = !DILocation(line: 184, column: 23, scope: !150, atomGroup: 157, atomRank: 1)
!157 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 158, atomRank: 1)
!158 = !DILocation(line: 184, column: 9, scope: !146)
!159 = !DILocation(line: 185, column: 42, scope: !149)
!160 = !DILocation(line: 185, column: 48, scope: !149)
!161 = !DILocation(line: 185, column: 56, scope: !149)
!162 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 8, atomRank: 2)
!163 = !DILocation(line: 0, scope: !149)
!164 = !DILocation(line: 187, column: 16, scope: !149)
!165 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 9, atomRank: 1)
!166 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 275, atomRank: 2)
!167 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 276, atomRank: 1)
!168 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 280, atomRank: 2)
!169 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 281, atomRank: 1)
!170 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 285, atomRank: 2)
!171 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 286, atomRank: 1)
!172 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 287, atomRank: 2)
!173 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 289, atomRank: 1)
!174 = distinct !{!174, !158, !175}
!175 = !DILocation(line: 188, column: 9, scope: !146)
!176 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 7, atomRank: 1)
!177 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 270, atomRank: 2)
!178 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 271, atomRank: 1)
!179 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 272, atomRank: 2)
!180 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 274, atomRank: 1)
!181 = distinct !{!181, !182}
!182 = !{!"llvm.loop.unroll.disable"}
!183 = !DILocation(line: 181, column: 25, scope: !147, atomGroup: 12, atomRank: 2)
!184 = !DILocation(line: 182, column: 31, scope: !146, atomGroup: 161, atomRank: 2)
!185 = !DILocation(line: 184, column: 23, scope: !150, atomGroup: 162, atomRank: 1)
!186 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 163, atomRank: 1)
!187 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 164, atomRank: 2)
!188 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 165, atomRank: 1)
!189 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 295, atomRank: 2)
!190 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 296, atomRank: 1)
!191 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 300, atomRank: 2)
!192 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 301, atomRank: 1)
!193 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 305, atomRank: 2)
!194 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 306, atomRank: 1)
!195 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 307, atomRank: 2)
!196 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 309, atomRank: 1)
!197 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 168, atomRank: 1)
!198 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 290, atomRank: 2)
!199 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 291, atomRank: 1)
!200 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 292, atomRank: 2)
!201 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 294, atomRank: 1)
!202 = distinct !{!202, !182}
!203 = !DILocation(line: 181, column: 25, scope: !147, atomGroup: 169, atomRank: 2)
!204 = !DILocation(line: 182, column: 31, scope: !146, atomGroup: 173, atomRank: 2)
!205 = !DILocation(line: 184, column: 23, scope: !150, atomGroup: 174, atomRank: 1)
!206 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 175, atomRank: 1)
!207 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 176, atomRank: 2)
!208 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 177, atomRank: 1)
!209 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 315, atomRank: 2)
!210 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 316, atomRank: 1)
!211 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 320, atomRank: 2)
!212 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 321, atomRank: 1)
!213 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 325, atomRank: 2)
!214 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 326, atomRank: 1)
!215 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 327, atomRank: 2)
!216 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 329, atomRank: 1)
!217 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 180, atomRank: 1)
!218 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 310, atomRank: 2)
!219 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 311, atomRank: 1)
!220 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 312, atomRank: 2)
!221 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 314, atomRank: 1)
!222 = distinct !{!222, !182}
!223 = !DILocation(line: 181, column: 25, scope: !147, atomGroup: 181, atomRank: 2)
!224 = !DILocation(line: 182, column: 31, scope: !146, atomGroup: 185, atomRank: 2)
!225 = !DILocation(line: 184, column: 23, scope: !150, atomGroup: 186, atomRank: 1)
!226 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 187, atomRank: 1)
!227 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 188, atomRank: 2)
!228 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 189, atomRank: 1)
!229 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 335, atomRank: 2)
!230 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 336, atomRank: 1)
!231 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 340, atomRank: 2)
!232 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 341, atomRank: 1)
!233 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 345, atomRank: 2)
!234 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 346, atomRank: 1)
!235 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 347, atomRank: 2)
!236 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 349, atomRank: 1)
!237 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 192, atomRank: 1)
!238 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 330, atomRank: 2)
!239 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 331, atomRank: 1)
!240 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 332, atomRank: 2)
!241 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 334, atomRank: 1)
!242 = distinct !{!242, !182}
!243 = !DILocation(line: 181, column: 25, scope: !147, atomGroup: 193, atomRank: 2)
!244 = !DILocation(line: 182, column: 31, scope: !146, atomGroup: 197, atomRank: 2)
!245 = !DILocation(line: 184, column: 23, scope: !150, atomGroup: 198, atomRank: 1)
!246 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 199, atomRank: 1)
!247 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 200, atomRank: 2)
!248 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 201, atomRank: 1)
!249 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 355, atomRank: 2)
!250 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 356, atomRank: 1)
!251 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 360, atomRank: 2)
!252 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 361, atomRank: 1)
!253 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 365, atomRank: 2)
!254 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 366, atomRank: 1)
!255 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 367, atomRank: 2)
!256 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 369, atomRank: 1)
!257 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 204, atomRank: 1)
!258 = !DILocation(line: 185, column: 42, scope: !149, atomGroup: 350, atomRank: 2)
!259 = !DILocation(line: 187, column: 21, scope: !149, atomGroup: 351, atomRank: 1)
!260 = !DILocation(line: 184, column: 29, scope: !150, atomGroup: 352, atomRank: 2)
!261 = !DILocation(line: 184, column: 9, scope: !146, atomGroup: 354, atomRank: 1)
!262 = distinct !{!262, !182}
!263 = !DILocation(line: 190, column: 1, scope: !139, atomGroup: 14, atomRank: 1)
!264 = distinct !DISubprogram(name: "HudNode_Update", scope: !93, file: !93, line: 193, type: !9, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !265, keyInstructions: true)
!265 = !{!266, !267}
!266 = !DILocalVariable(name: "node", arg: 1, scope: !264, file: !93, line: 193, type: !11)
!267 = !DILocalVariable(name: "i", scope: !264, file: !93, line: 194, type: !17)
!268 = !DILocation(line: 0, scope: !264)
!269 = !DILocation(line: 196, column: 15, scope: !270)
!270 = distinct !DILexicalBlock(scope: !264, file: !93, line: 196, column: 9)
!271 = !DILocation(line: 196, column: 22, scope: !270, atomGroup: 1, atomRank: 2)
!272 = !DILocation(line: 196, column: 22, scope: !270, atomGroup: 1, atomRank: 1)
!273 = !DILocation(line: 197, column: 9, scope: !274)
!274 = distinct !DILexicalBlock(scope: !270, file: !93, line: 196, column: 28)
!275 = !DILocation(line: 198, column: 5, scope: !274)
!276 = !DILocation(line: 199, column: 27, scope: !277)
!277 = distinct !DILexicalBlock(scope: !264, file: !93, line: 199, column: 5)
!278 = !DILocation(line: 199, column: 19, scope: !277, atomGroup: 209, atomRank: 1)
!279 = !DILocation(line: 199, column: 5, scope: !264, atomGroup: 210, atomRank: 1)
!280 = !DILocation(line: 200, column: 30, scope: !281)
!281 = distinct !DILexicalBlock(scope: !277, file: !93, line: 199, column: 44)
!282 = !DILocation(line: 200, column: 24, scope: !281)
!283 = !DILocation(line: 200, column: 9, scope: !281)
!284 = !DILocation(line: 199, column: 40, scope: !277, atomGroup: 5, atomRank: 2)
!285 = !DILocation(line: 199, column: 19, scope: !277, atomGroup: 3, atomRank: 1)
!286 = !DILocation(line: 199, column: 5, scope: !264, atomGroup: 4, atomRank: 1)
!287 = distinct !{!287, !288, !289}
!288 = !DILocation(line: 199, column: 5, scope: !264)
!289 = !DILocation(line: 201, column: 5, scope: !264)
!290 = !DILocation(line: 202, column: 1, scope: !264, atomGroup: 7, atomRank: 1)
!291 = distinct !DISubprogram(name: "HudNode_Draw", scope: !93, file: !93, line: 217, type: !292, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !294, keyInstructions: true)
!292 = !DISubroutineType(types: !293)
!293 = !{null, !11, !25}
!294 = !{!295, !296, !297, !301, !305, !306}
!295 = !DILocalVariable(name: "node", arg: 1, scope: !291, file: !93, line: 217, type: !11)
!296 = !DILocalVariable(name: "mirror", arg: 2, scope: !291, file: !93, line: 217, type: !25)
!297 = !DILocalVariable(name: "pos", scope: !291, file: !93, line: 218, type: !298)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !299)
!299 = !{!300}
!300 = !DISubrange(count: 4)
!301 = !DILocalVariable(name: "m", scope: !291, file: !93, line: 219, type: !302)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudMtx", file: !93, line: 13, baseType: !303)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 512, elements: !304)
!304 = !{!300, !300}
!305 = !DILocalVariable(name: "flip", scope: !291, file: !93, line: 220, type: !302)
!306 = !DILocalVariable(name: "i", scope: !291, file: !93, line: 221, type: !17)
!307 = distinct !DIAssignID()
!308 = !DILocation(line: 0, scope: !291)
!309 = distinct !DIAssignID()
!310 = distinct !DIAssignID()
!311 = !DILocation(line: 218, column: 5, scope: !291)
!312 = !DILocation(line: 219, column: 5, scope: !291)
!313 = !DILocation(line: 220, column: 5, scope: !291)
!314 = !DILocation(line: 223, column: 15, scope: !315)
!315 = distinct !DILexicalBlock(scope: !291, file: !93, line: 223, column: 9)
!316 = !DILocation(line: 223, column: 21, scope: !315)
!317 = !DILocation(line: 223, column: 21, scope: !315, atomGroup: 1, atomRank: 2)
!318 = !DILocation(line: 223, column: 21, scope: !315, atomGroup: 1, atomRank: 1)
!319 = !DILocation(line: 227, column: 17, scope: !320)
!320 = distinct !DILexicalBlock(scope: !291, file: !93, line: 227, column: 9)
!321 = !DILocation(line: 227, column: 23, scope: !320)
!322 = !DILocation(line: 227, column: 14, scope: !320, atomGroup: 3, atomRank: 2)
!323 = !DILocation(line: 227, column: 14, scope: !320, atomGroup: 3, atomRank: 1)
!324 = !DILocation(line: 228, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !320, file: !93, line: 227, column: 30)
!326 = !DILocation(line: 230, column: 17, scope: !327)
!327 = distinct !DILexicalBlock(scope: !291, file: !93, line: 230, column: 9)
!328 = !DILocation(line: 229, column: 5, scope: !325)
!329 = !DILocation(line: 230, column: 23, scope: !327)
!330 = !DILocation(line: 230, column: 14, scope: !327, atomGroup: 4, atomRank: 2)
!331 = !DILocation(line: 230, column: 14, scope: !327, atomGroup: 4, atomRank: 1)
!332 = !DILocation(line: 231, column: 9, scope: !333)
!333 = distinct !DILexicalBlock(scope: !327, file: !93, line: 230, column: 31)
!334 = !DILocation(line: 233, column: 17, scope: !335)
!335 = distinct !DILexicalBlock(scope: !291, file: !93, line: 233, column: 9)
!336 = !DILocation(line: 232, column: 5, scope: !333)
!337 = !DILocation(line: 233, column: 23, scope: !335)
!338 = !DILocation(line: 233, column: 14, scope: !335, atomGroup: 5, atomRank: 2)
!339 = !DILocation(line: 233, column: 14, scope: !335, atomGroup: 5, atomRank: 1)
!340 = !DILocation(line: 234, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !335, file: !93, line: 233, column: 32)
!342 = !DILocation(line: 235, column: 5, scope: !341)
!343 = !DILocation(line: 237, column: 5, scope: !291)
!344 = !DILocation(line: 238, column: 20, scope: !291)
!345 = !DILocation(line: 238, column: 30, scope: !291)
!346 = !DILocation(line: 238, column: 22, scope: !291, atomGroup: 6, atomRank: 3)
!347 = !DILocation(line: 238, column: 14, scope: !291, atomGroup: 6, atomRank: 2)
!348 = !DILocation(line: 238, column: 12, scope: !291, atomGroup: 6, atomRank: 1)
!349 = distinct !DIAssignID()
!350 = !DILocation(line: 239, column: 20, scope: !291)
!351 = !DILocation(line: 239, column: 30, scope: !291)
!352 = !DILocation(line: 239, column: 22, scope: !291, atomGroup: 7, atomRank: 3)
!353 = !DILocation(line: 239, column: 14, scope: !291, atomGroup: 7, atomRank: 2)
!354 = !DILocation(line: 239, column: 5, scope: !291)
!355 = !DILocation(line: 239, column: 12, scope: !291, atomGroup: 7, atomRank: 1)
!356 = distinct !DIAssignID()
!357 = !DILocation(line: 240, column: 5, scope: !291)
!358 = !DILocation(line: 240, column: 12, scope: !291, atomGroup: 8, atomRank: 1)
!359 = distinct !DIAssignID()
!360 = !DILocation(line: 241, column: 5, scope: !291)
!361 = !DILocation(line: 241, column: 12, scope: !291, atomGroup: 9, atomRank: 1)
!362 = distinct !DIAssignID()
!363 = !DILocation(line: 242, column: 5, scope: !291)
!364 = !DILocation(line: 243, column: 5, scope: !291)
!365 = !DILocation(line: 244, column: 5, scope: !291)
!366 = !DILocation(line: 245, column: 5, scope: !291)
!367 = !DILocation(line: 246, column: 29, scope: !291)
!368 = !DILocation(line: 246, column: 5, scope: !291)
!369 = !DILocation(line: 247, column: 5, scope: !291)
!370 = !DILocation(line: 248, column: 15, scope: !371)
!371 = distinct !DILexicalBlock(scope: !291, file: !93, line: 248, column: 9)
!372 = !DILocation(line: 248, column: 20, scope: !371, atomGroup: 10, atomRank: 2)
!373 = !DILocation(line: 248, column: 20, scope: !371, atomGroup: 10, atomRank: 1)
!374 = !DILocation(line: 249, column: 9, scope: !375)
!375 = distinct !DILexicalBlock(scope: !371, file: !93, line: 248, column: 26)
!376 = !DILocation(line: 250, column: 13, scope: !377, atomGroup: 11, atomRank: 2)
!377 = distinct !DILexicalBlock(scope: !375, file: !93, line: 250, column: 13)
!378 = !DILocation(line: 250, column: 20, scope: !377, atomGroup: 11, atomRank: 1)
!379 = !DILocation(line: 250, column: 30, scope: !377)
!380 = !DILocation(line: 250, column: 36, scope: !377)
!381 = !DILocation(line: 250, column: 36, scope: !377, atomGroup: 12, atomRank: 2)
!382 = !DILocation(line: 250, column: 20, scope: !377, atomGroup: 12, atomRank: 1)
!383 = !DILocation(line: 251, column: 13, scope: !384)
!384 = distinct !DILexicalBlock(scope: !377, file: !93, line: 250, column: 42)
!385 = !DILocation(line: 252, column: 24, scope: !384, atomGroup: 13, atomRank: 1)
!386 = distinct !DIAssignID()
!387 = !DILocation(line: 253, column: 13, scope: !384)
!388 = !DILocation(line: 253, column: 24, scope: !384, atomGroup: 14, atomRank: 1)
!389 = distinct !DIAssignID()
!390 = !DILocation(line: 254, column: 13, scope: !384)
!391 = !DILocation(line: 255, column: 9, scope: !384)
!392 = !DILocation(line: 256, column: 46, scope: !375)
!393 = !DILocation(line: 256, column: 9, scope: !375)
!394 = !DILocation(line: 257, column: 9, scope: !375)
!395 = !DILocation(line: 258, column: 5, scope: !375)
!396 = !DILocation(line: 259, column: 27, scope: !397)
!397 = distinct !DILexicalBlock(scope: !291, file: !93, line: 259, column: 5)
!398 = !DILocation(line: 259, column: 19, scope: !397, atomGroup: 211, atomRank: 1)
!399 = !DILocation(line: 259, column: 5, scope: !291, atomGroup: 212, atomRank: 1)
!400 = !DILocation(line: 260, column: 28, scope: !401)
!401 = distinct !DILexicalBlock(scope: !397, file: !93, line: 259, column: 44)
!402 = !DILocation(line: 260, column: 22, scope: !401)
!403 = !DILocation(line: 260, column: 49, scope: !401, atomGroup: 18, atomRank: 1)
!404 = !DILocation(line: 260, column: 59, scope: !401)
!405 = !DILocation(line: 260, column: 41, scope: !401)
!406 = !DILocation(line: 260, column: 49, scope: !401)
!407 = !DILocation(line: 260, column: 9, scope: !401)
!408 = !DILocation(line: 259, column: 40, scope: !397, atomGroup: 19, atomRank: 2)
!409 = !DILocation(line: 259, column: 19, scope: !397, atomGroup: 16, atomRank: 1)
!410 = !DILocation(line: 259, column: 5, scope: !291, atomGroup: 17, atomRank: 1)
!411 = distinct !{!411, !412, !413}
!412 = !DILocation(line: 259, column: 5, scope: !291)
!413 = !DILocation(line: 261, column: 5, scope: !291)
!414 = !DILocation(line: 262, column: 5, scope: !291)
!415 = !DILocation(line: 264, column: 17, scope: !416)
!416 = distinct !DILexicalBlock(scope: !291, file: !93, line: 264, column: 9)
!417 = !DILocation(line: 264, column: 23, scope: !416)
!418 = !DILocation(line: 264, column: 14, scope: !416, atomGroup: 21, atomRank: 2)
!419 = !DILocation(line: 264, column: 14, scope: !416, atomGroup: 21, atomRank: 1)
!420 = !DILocation(line: 265, column: 9, scope: !421)
!421 = distinct !DILexicalBlock(scope: !416, file: !93, line: 264, column: 31)
!422 = !DILocation(line: 266, column: 5, scope: !421)
!423 = !DILocation(line: 268, column: 1, scope: !291)
!424 = !DILocation(line: 268, column: 1, scope: !291, atomGroup: 22, atomRank: 1)
!425 = !DISubprogram(name: "Port_GsMarker", scope: !93, file: !93, line: 214, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubroutineType(types: !427)
!427 = !{null, !25}
!428 = !DISubprogram(name: "Vu0Cur_Push", scope: !93, file: !93, line: 32, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !93, file: !93, line: 28, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubroutineType(types: !431)
!431 = !{null, !432}
!432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 64)
!433 = !DISubprogram(name: "Mtx_Translate", scope: !93, file: !93, line: 29, type: !434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!434 = !DISubroutineType(types: !435)
!435 = !{null, !432, !432, !436}
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!437 = !DISubprogram(name: "Vu0Cur_MulMtx", scope: !93, file: !93, line: 35, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = !DISubprogram(name: "Mtx_RotateZ", scope: !93, file: !93, line: 30, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubroutineType(types: !440)
!440 = !{null, !432, !432, !21}
!441 = !DISubprogram(name: "Vu0Cur_MulMtxRev", scope: !93, file: !93, line: 36, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DISubprogram(name: "Vu0Cur_Pop", scope: !93, file: !93, line: 33, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = distinct !DISubprogram(name: "Hud_SetReplayMode", scope: !93, file: !93, line: 271, type: !426, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !444, keyInstructions: true)
!444 = !{!445}
!445 = !DILocalVariable(name: "mode", arg: 1, scope: !443, file: !93, line: 271, type: !25)
!446 = !DILocation(line: 0, scope: !443)
!447 = !DILocation(line: 272, column: 5, scope: !443)
!448 = !DILocation(line: 272, column: 11, scope: !443)
!449 = !DILocation(line: 272, column: 22, scope: !443, atomGroup: 1, atomRank: 1)
!450 = !DILocation(line: 273, column: 1, scope: !443, atomGroup: 2, atomRank: 1)
!451 = distinct !DISubprogram(name: "Hud_ShowAll", scope: !93, file: !93, line: 276, type: !426, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !452, keyInstructions: true)
!452 = !{!453}
!453 = !DILocalVariable(name: "on", arg: 1, scope: !451, file: !93, line: 276, type: !25)
!454 = !DILocation(line: 0, scope: !451)
!455 = !DILocation(line: 277, column: 5, scope: !451)
!456 = !DILocation(line: 277, column: 11, scope: !451)
!457 = !DILocation(line: 277, column: 22, scope: !451)
!458 = !DILocation(line: 277, column: 22, scope: !451, atomGroup: 1, atomRank: 2)
!459 = !DILocation(line: 277, column: 22, scope: !451, atomGroup: 1, atomRank: 1)
!460 = !DILocation(line: 278, column: 5, scope: !451)
!461 = !DILocation(line: 278, column: 11, scope: !451)
!462 = !DILocation(line: 278, column: 21, scope: !451)
!463 = !DILocation(line: 278, column: 21, scope: !451, atomGroup: 2, atomRank: 2)
!464 = !DILocation(line: 278, column: 21, scope: !451, atomGroup: 2, atomRank: 1)
!465 = !DILocation(line: 279, column: 5, scope: !451)
!466 = !DILocation(line: 279, column: 11, scope: !451)
!467 = !DILocation(line: 279, column: 22, scope: !451)
!468 = !DILocation(line: 279, column: 22, scope: !451, atomGroup: 3, atomRank: 2)
!469 = !DILocation(line: 279, column: 22, scope: !451, atomGroup: 3, atomRank: 1)
!470 = !DILocation(line: 280, column: 5, scope: !451)
!471 = !DILocation(line: 280, column: 11, scope: !451)
!472 = !DILocation(line: 280, column: 21, scope: !451)
!473 = !DILocation(line: 280, column: 21, scope: !451, atomGroup: 4, atomRank: 2)
!474 = !DILocation(line: 280, column: 21, scope: !451, atomGroup: 4, atomRank: 1)
!475 = !DILocation(line: 281, column: 5, scope: !451)
!476 = !DILocation(line: 281, column: 11, scope: !451)
!477 = !DILocation(line: 281, column: 22, scope: !451)
!478 = !DILocation(line: 281, column: 22, scope: !451, atomGroup: 5, atomRank: 2)
!479 = !DILocation(line: 281, column: 22, scope: !451, atomGroup: 5, atomRank: 1)
!480 = !DILocation(line: 282, column: 1, scope: !451, atomGroup: 6, atomRank: 1)
!481 = distinct !DISubprogram(name: "Hud_ShowGauges", scope: !93, file: !93, line: 285, type: !426, scopeLine: 285, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !482, keyInstructions: true)
!482 = !{!483}
!483 = !DILocalVariable(name: "on", arg: 1, scope: !481, file: !93, line: 285, type: !25)
!484 = !DILocation(line: 0, scope: !481)
!485 = !DILocation(line: 286, column: 5, scope: !481)
!486 = !DILocation(line: 286, column: 11, scope: !481)
!487 = !DILocation(line: 286, column: 22, scope: !481)
!488 = !DILocation(line: 286, column: 22, scope: !481, atomGroup: 1, atomRank: 2)
!489 = !DILocation(line: 286, column: 22, scope: !481, atomGroup: 1, atomRank: 1)
!490 = !DILocation(line: 287, column: 1, scope: !481, atomGroup: 2, atomRank: 1)
!491 = distinct !DISubprogram(name: "Hud_ShowTimer", scope: !93, file: !93, line: 290, type: !426, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !492, keyInstructions: true)
!492 = !{!493}
!493 = !DILocalVariable(name: "on", arg: 1, scope: !491, file: !93, line: 290, type: !25)
!494 = !DILocation(line: 0, scope: !491)
!495 = !DILocation(line: 291, column: 5, scope: !491)
!496 = !DILocation(line: 291, column: 11, scope: !491)
!497 = !DILocation(line: 291, column: 21, scope: !491)
!498 = !DILocation(line: 291, column: 21, scope: !491, atomGroup: 1, atomRank: 2)
!499 = !DILocation(line: 291, column: 21, scope: !491, atomGroup: 1, atomRank: 1)
!500 = !DILocation(line: 292, column: 1, scope: !491, atomGroup: 2, atomRank: 1)
!501 = distinct !DISubprogram(name: "Hud_ShowNotice", scope: !93, file: !93, line: 295, type: !426, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !502, keyInstructions: true)
!502 = !{!503}
!503 = !DILocalVariable(name: "on", arg: 1, scope: !501, file: !93, line: 295, type: !25)
!504 = !DILocation(line: 0, scope: !501)
!505 = !DILocation(line: 296, column: 5, scope: !501)
!506 = !DILocation(line: 296, column: 11, scope: !501)
!507 = !DILocation(line: 296, column: 22, scope: !501)
!508 = !DILocation(line: 296, column: 22, scope: !501, atomGroup: 1, atomRank: 2)
!509 = !DILocation(line: 296, column: 22, scope: !501, atomGroup: 1, atomRank: 1)
!510 = !DILocation(line: 297, column: 1, scope: !501, atomGroup: 2, atomRank: 1)
!511 = distinct !DISubprogram(name: "Hud_ShowCombo", scope: !93, file: !93, line: 300, type: !426, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !512, keyInstructions: true)
!512 = !{!513}
!513 = !DILocalVariable(name: "on", arg: 1, scope: !511, file: !93, line: 300, type: !25)
!514 = !DILocation(line: 0, scope: !511)
!515 = !DILocation(line: 301, column: 5, scope: !511)
!516 = !DILocation(line: 301, column: 11, scope: !511)
!517 = !DILocation(line: 301, column: 21, scope: !511)
!518 = !DILocation(line: 301, column: 21, scope: !511, atomGroup: 1, atomRank: 2)
!519 = !DILocation(line: 301, column: 21, scope: !511, atomGroup: 1, atomRank: 1)
!520 = !DILocation(line: 302, column: 1, scope: !511, atomGroup: 2, atomRank: 1)
!521 = distinct !DISubprogram(name: "Hud_ShowPrompt", scope: !93, file: !93, line: 305, type: !426, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !522, keyInstructions: true)
!522 = !{!523}
!523 = !DILocalVariable(name: "on", arg: 1, scope: !521, file: !93, line: 305, type: !25)
!524 = !DILocation(line: 0, scope: !521)
!525 = !DILocation(line: 306, column: 5, scope: !521)
!526 = !DILocation(line: 306, column: 11, scope: !521)
!527 = !DILocation(line: 306, column: 22, scope: !521)
!528 = !DILocation(line: 306, column: 22, scope: !521, atomGroup: 1, atomRank: 2)
!529 = !DILocation(line: 306, column: 22, scope: !521, atomGroup: 1, atomRank: 1)
!530 = !DILocation(line: 307, column: 1, scope: !521, atomGroup: 2, atomRank: 1)
!531 = distinct !DISubprogram(name: "Hud_Init", scope: !93, file: !93, line: 311, type: !140, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !532, keyInstructions: true)
!532 = !{!533}
!533 = !DILocalVariable(name: "file", scope: !531, file: !93, line: 312, type: !534)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!535 = !DILocation(line: 314, column: 12, scope: !531, atomGroup: 1, atomRank: 3)
!536 = !DILocation(line: 314, column: 12, scope: !531, atomGroup: 1, atomRank: 2)
!537 = !DILocation(line: 314, column: 10, scope: !531, atomGroup: 1, atomRank: 1)
!538 = !DILocation(line: 315, column: 5, scope: !531)
!539 = !DILocation(line: 316, column: 12, scope: !531)
!540 = !DILocation(line: 316, column: 24, scope: !531)
!541 = !DILocation(line: 316, column: 24, scope: !531, atomGroup: 2, atomRank: 2)
!542 = !DILocation(line: 0, scope: !531)
!543 = !DILocation(line: 317, column: 78, scope: !531)
!544 = !DILocation(line: 317, column: 92, scope: !531)
!545 = !DILocation(line: 317, column: 74, scope: !531, atomGroup: 3, atomRank: 2)
!546 = !DILocation(line: 317, column: 5, scope: !531)
!547 = !DILocation(line: 317, column: 11, scope: !531)
!548 = !DILocation(line: 317, column: 18, scope: !531, atomGroup: 3, atomRank: 1)
!549 = !DILocation(line: 318, column: 26, scope: !531)
!550 = !DILocation(line: 318, column: 32, scope: !531)
!551 = !DILocation(line: 318, column: 25, scope: !531)
!552 = !DILocation(line: 318, column: 40, scope: !531)
!553 = !DILocation(line: 318, column: 5, scope: !531)
!554 = !DILocation(line: 319, column: 78, scope: !531)
!555 = !DILocation(line: 319, column: 92, scope: !531)
!556 = !DILocation(line: 319, column: 74, scope: !531, atomGroup: 4, atomRank: 2)
!557 = !DILocation(line: 319, column: 5, scope: !531)
!558 = !DILocation(line: 319, column: 18, scope: !531, atomGroup: 4, atomRank: 1)
!559 = !DILocation(line: 320, column: 26, scope: !531)
!560 = !DILocation(line: 320, column: 25, scope: !531)
!561 = !DILocation(line: 320, column: 40, scope: !531)
!562 = !DILocation(line: 320, column: 5, scope: !531)
!563 = !DILocation(line: 321, column: 78, scope: !531)
!564 = !DILocation(line: 321, column: 92, scope: !531)
!565 = !DILocation(line: 321, column: 74, scope: !531, atomGroup: 5, atomRank: 2)
!566 = !DILocation(line: 321, column: 5, scope: !531)
!567 = !DILocation(line: 321, column: 18, scope: !531, atomGroup: 5, atomRank: 1)
!568 = !DILocation(line: 322, column: 26, scope: !531)
!569 = !DILocation(line: 322, column: 25, scope: !531)
!570 = !DILocation(line: 322, column: 40, scope: !531)
!571 = !DILocation(line: 322, column: 5, scope: !531)
!572 = !DILocation(line: 323, column: 78, scope: !531)
!573 = !DILocation(line: 323, column: 92, scope: !531)
!574 = !DILocation(line: 323, column: 74, scope: !531, atomGroup: 6, atomRank: 2)
!575 = !DILocation(line: 323, column: 5, scope: !531)
!576 = !DILocation(line: 323, column: 18, scope: !531, atomGroup: 6, atomRank: 1)
!577 = !DILocation(line: 324, column: 26, scope: !531)
!578 = !DILocation(line: 324, column: 25, scope: !531)
!579 = !DILocation(line: 324, column: 40, scope: !531)
!580 = !DILocation(line: 324, column: 5, scope: !531)
!581 = !DILocation(line: 325, column: 78, scope: !531)
!582 = !DILocation(line: 325, column: 92, scope: !531)
!583 = !DILocation(line: 325, column: 74, scope: !531, atomGroup: 7, atomRank: 2)
!584 = !DILocation(line: 325, column: 5, scope: !531)
!585 = !DILocation(line: 325, column: 18, scope: !531, atomGroup: 7, atomRank: 1)
!586 = !DILocation(line: 326, column: 26, scope: !531)
!587 = !DILocation(line: 326, column: 25, scope: !531)
!588 = !DILocation(line: 326, column: 40, scope: !531)
!589 = !DILocation(line: 326, column: 5, scope: !531)
!590 = !DILocation(line: 327, column: 20, scope: !531)
!591 = !DILocation(line: 327, column: 19, scope: !531)
!592 = !DILocation(line: 327, column: 39, scope: !531)
!593 = !DILocation(line: 327, column: 33, scope: !531)
!594 = !DILocation(line: 327, column: 5, scope: !531)
!595 = !DILocation(line: 328, column: 20, scope: !531)
!596 = !DILocation(line: 328, column: 26, scope: !531)
!597 = !DILocation(line: 328, column: 19, scope: !531)
!598 = !DILocation(line: 328, column: 39, scope: !531)
!599 = !DILocation(line: 328, column: 33, scope: !531)
!600 = !DILocation(line: 328, column: 5, scope: !531)
!601 = !DILocation(line: 329, column: 19, scope: !531)
!602 = !DILocation(line: 329, column: 25, scope: !531)
!603 = !DILocation(line: 329, column: 18, scope: !531)
!604 = !DILocation(line: 329, column: 37, scope: !531)
!605 = !DILocation(line: 329, column: 31, scope: !531)
!606 = !DILocation(line: 329, column: 5, scope: !531)
!607 = !DILocation(line: 330, column: 21, scope: !531)
!608 = !DILocation(line: 330, column: 27, scope: !531)
!609 = !DILocation(line: 330, column: 20, scope: !531)
!610 = !DILocation(line: 330, column: 35, scope: !531)
!611 = !DILocation(line: 330, column: 5, scope: !531)
!612 = !DILocation(line: 331, column: 20, scope: !531)
!613 = !DILocation(line: 331, column: 26, scope: !531)
!614 = !DILocation(line: 331, column: 19, scope: !531)
!615 = !DILocation(line: 331, column: 33, scope: !531)
!616 = !DILocation(line: 331, column: 5, scope: !531)
!617 = !DILocation(line: 332, column: 21, scope: !531)
!618 = !DILocation(line: 332, column: 27, scope: !531)
!619 = !DILocation(line: 332, column: 20, scope: !531)
!620 = !DILocation(line: 332, column: 35, scope: !531)
!621 = !DILocation(line: 332, column: 5, scope: !531)
!622 = !DILocation(line: 333, column: 22, scope: !531)
!623 = !DILocation(line: 333, column: 28, scope: !531)
!624 = !DILocation(line: 333, column: 21, scope: !531)
!625 = !DILocation(line: 333, column: 37, scope: !531)
!626 = !DILocation(line: 333, column: 5, scope: !531)
!627 = !DILocation(line: 334, column: 1, scope: !531, atomGroup: 8, atomRank: 1)
!628 = !DISubprogram(name: "Heap_Alloc", scope: !629, file: !629, line: 23, type: !630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!630 = !DISubroutineType(types: !631)
!631 = !{!632, !25, !17, !25, !25}
!632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!633 = !DISubprogram(name: "memset", scope: !93, file: !93, line: 26, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!634 = !DISubroutineType(types: !635)
!635 = !{!632, !632, !25, !17}
!636 = !DISubprogram(name: "Res_RelocateOffsets", scope: !93, file: !93, line: 27, type: !637, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!637 = !DISubroutineType(types: !638)
!638 = !{null, !632, !632, !632}
!639 = !DISubprogram(name: "HudGauge_Init", scope: !93, file: !93, line: 82, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{null, !642, !643}
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!644 = !DISubprogram(name: "HudTimer_Init", scope: !93, file: !93, line: 100, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubprogram(name: "HudTeam_Init", scope: !13, file: !13, line: 203, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubprogram(name: "HudNotice_Init", scope: !93, file: !93, line: 108, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!647 = !DISubprogram(name: "HudCombo_Init", scope: !93, file: !93, line: 114, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = !DISubprogram(name: "HudPrompt_Init", scope: !93, file: !93, line: 130, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!649 = !DISubprogram(name: "HudCaption_Init", scope: !13, file: !13, line: 208, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!650 = distinct !DISubprogram(name: "Hud_Term", scope: !93, file: !93, line: 337, type: !140, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!651 = !DILocation(line: 338, column: 5, scope: !650)
!652 = !DILocation(line: 339, column: 5, scope: !650)
!653 = !DILocation(line: 340, column: 5, scope: !650)
!654 = !DILocation(line: 341, column: 5, scope: !650)
!655 = !DILocation(line: 342, column: 5, scope: !650)
!656 = !DILocation(line: 343, column: 5, scope: !650)
!657 = !DILocation(line: 344, column: 5, scope: !650)
!658 = !DILocation(line: 345, column: 15, scope: !650)
!659 = !DILocation(line: 345, column: 5, scope: !650)
!660 = !DILocation(line: 346, column: 1, scope: !650, atomGroup: 1, atomRank: 1)
!661 = !DISubprogram(name: "HudGauge_Term", scope: !93, file: !93, line: 83, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!662 = !DISubprogram(name: "HudTimer_Term", scope: !93, file: !93, line: 101, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!663 = !DISubprogram(name: "HudTeam_Term", scope: !13, file: !13, line: 204, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubprogram(name: "HudNotice_Term", scope: !93, file: !93, line: 109, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!665 = !DISubprogram(name: "HudCombo_Term", scope: !93, file: !93, line: 115, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!666 = !DISubprogram(name: "HudPrompt_Term", scope: !93, file: !93, line: 131, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubprogram(name: "HudCaption_Term", scope: !13, file: !13, line: 209, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubprogram(name: "Heap_Free", scope: !629, file: !629, line: 24, type: !669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = !DISubroutineType(types: !670)
!670 = !{null, !632}
!671 = distinct !DISubprogram(name: "Hud_PreUpdate", scope: !93, file: !93, line: 364, type: !140, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !672, keyInstructions: true)
!672 = !{!673, !674, !677, !678, !679, !680, !681, !683, !684, !686, !687, !689, !690, !692, !693, !695, !696, !704, !705, !707, !712, !714, !715, !716, !717, !721, !722, !723, !724, !726, !730, !733, !734, !738, !739, !742, !743, !744, !745, !746, !747, !750, !751, !752, !753, !756, !757, !758, !759, !760, !763, !764, !765, !766, !767, !768, !770, !772, !773, !774, !775, !776, !780, !781, !783, !784, !786, !787, !789}
!673 = !DILocalVariable(name: "side", scope: !671, file: !93, line: 365, type: !25)
!674 = !DILocalVariable(name: "v", scope: !675, file: !93, line: 382, type: !25)
!675 = distinct !DILexicalBlock(scope: !676, file: !93, line: 381, column: 38)
!676 = distinct !DILexicalBlock(scope: !671, file: !93, line: 381, column: 5)
!677 = !DILocalVariable(name: "i", scope: !675, file: !93, line: 383, type: !25)
!678 = !DILocalVariable(name: "mask", scope: !675, file: !93, line: 384, type: !25)
!679 = !DILocalVariable(name: "up", scope: !675, file: !93, line: 385, type: !25)
!680 = !DILocalVariable(name: "isNew", scope: !675, file: !93, line: 386, type: !25)
!681 = !DILocalVariable(name: "__r2l1", scope: !682, file: !93, line: 388, type: !25)
!682 = distinct !DILexicalBlock(scope: !675, file: !93, line: 388, column: 10)
!683 = !DILocalVariable(name: "__r2l2", scope: !682, file: !93, line: 388, type: !25)
!684 = !DILocalVariable(name: "__r2l3", scope: !685, file: !93, line: 389, type: !25)
!685 = distinct !DILexicalBlock(scope: !675, file: !93, line: 389, column: 10)
!686 = !DILocalVariable(name: "__r2l4", scope: !685, file: !93, line: 389, type: !25)
!687 = !DILocalVariable(name: "__r2l5", scope: !688, file: !93, line: 423, type: !25)
!688 = distinct !DILexicalBlock(scope: !675, file: !93, line: 423, column: 10)
!689 = !DILocalVariable(name: "__r2l6", scope: !688, file: !93, line: 423, type: !25)
!690 = !DILocalVariable(name: "__r2l7", scope: !691, file: !93, line: 424, type: !25)
!691 = distinct !DILexicalBlock(scope: !675, file: !93, line: 424, column: 10)
!692 = !DILocalVariable(name: "__r2l8", scope: !691, file: !93, line: 424, type: !25)
!693 = !DILocalVariable(name: "__r2l9", scope: !694, file: !93, line: 425, type: !632)
!694 = distinct !DILexicalBlock(scope: !675, file: !93, line: 425, column: 10)
!695 = !DILocalVariable(name: "__r2l10", scope: !694, file: !93, line: 425, type: !25)
!696 = !DILocalVariable(name: "__r2l11", scope: !697, file: !93, line: 433, type: !25)
!697 = distinct !DILexicalBlock(scope: !698, file: !93, line: 433, column: 22)
!698 = distinct !DILexicalBlock(scope: !699, file: !93, line: 432, column: 24)
!699 = distinct !DILexicalBlock(scope: !700, file: !93, line: 430, column: 21)
!700 = distinct !DILexicalBlock(scope: !701, file: !93, line: 428, column: 29)
!701 = distinct !DILexicalBlock(scope: !702, file: !93, line: 428, column: 17)
!702 = distinct !DILexicalBlock(scope: !703, file: !93, line: 426, column: 49)
!703 = distinct !DILexicalBlock(scope: !675, file: !93, line: 426, column: 13)
!704 = !DILocalVariable(name: "__r2l12", scope: !697, file: !93, line: 433, type: !25)
!705 = !DILocalVariable(name: "actor", scope: !706, file: !93, line: 455, type: !25)
!706 = distinct !DILexicalBlock(scope: !675, file: !93, line: 454, column: 9)
!707 = !DILocalVariable(name: "tbl", scope: !708, file: !93, line: 485, type: !709)
!708 = distinct !DILexicalBlock(scope: !675, file: !93, line: 484, column: 9)
!709 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 512, elements: !710)
!710 = !{!711}
!711 = !DISubrange(count: 16)
!712 = !DILocalVariable(name: "kindOfs", scope: !708, file: !93, line: 486, type: !713)
!713 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 128, elements: !299)
!714 = !DILocalVariable(name: "button", scope: !708, file: !93, line: 487, type: !25)
!715 = !DILocalVariable(name: "kind", scope: !708, file: !93, line: 488, type: !25)
!716 = !DILocalVariable(name: "pad", scope: !708, file: !93, line: 489, type: !25)
!717 = !DILocalVariable(name: "__r2l13", scope: !718, file: !93, line: 494, type: !720)
!718 = distinct !DILexicalBlock(scope: !719, file: !93, line: 494, column: 18)
!719 = distinct !DILexicalBlock(scope: !708, file: !93, line: 494, column: 17)
!720 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!721 = !DILocalVariable(name: "__r2l14", scope: !718, file: !93, line: 494, type: !720)
!722 = !DILocalVariable(name: "__r2l15", scope: !718, file: !93, line: 494, type: !720)
!723 = !DILocalVariable(name: "__r2l16", scope: !718, file: !93, line: 494, type: !25)
!724 = !DILocalVariable(name: "n", scope: !725, file: !93, line: 495, type: !25)
!725 = distinct !DILexicalBlock(scope: !719, file: !93, line: 494, column: 226)
!726 = !DILocalVariable(name: "actor", scope: !727, file: !93, line: 504, type: !729)
!727 = distinct !DILexicalBlock(scope: !728, file: !93, line: 502, column: 30)
!728 = distinct !DILexicalBlock(scope: !725, file: !93, line: 502, column: 21)
!729 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!730 = !DILocalVariable(name: "__r2l17", scope: !731, file: !93, line: 514, type: !720)
!731 = distinct !DILexicalBlock(scope: !732, file: !93, line: 514, column: 75)
!732 = distinct !DILexicalBlock(scope: !719, file: !93, line: 513, column: 24)
!733 = !DILocalVariable(name: "__r2l18", scope: !731, file: !93, line: 514, type: !25)
!734 = !DILocalVariable(name: "__r2l19", scope: !735, file: !93, line: 520, type: !720)
!735 = distinct !DILexicalBlock(scope: !736, file: !93, line: 520, column: 25)
!736 = distinct !DILexicalBlock(scope: !737, file: !93, line: 520, column: 24)
!737 = distinct !DILexicalBlock(scope: !732, file: !93, line: 518, column: 24)
!738 = !DILocalVariable(name: "__r2l20", scope: !735, file: !93, line: 520, type: !25)
!739 = !DILocalVariable(name: "buttons", scope: !740, file: !93, line: 533, type: !713)
!740 = distinct !DILexicalBlock(scope: !741, file: !93, line: 532, column: 16)
!741 = distinct !DILexicalBlock(scope: !675, file: !93, line: 530, column: 13)
!742 = !DILocalVariable(name: "kinds", scope: !740, file: !93, line: 534, type: !713)
!743 = !DILocalVariable(name: "kind", scope: !740, file: !93, line: 535, type: !25)
!744 = !DILocalVariable(name: "idx", scope: !740, file: !93, line: 536, type: !25)
!745 = !DILocalVariable(name: "count", scope: !740, file: !93, line: 537, type: !25)
!746 = !DILocalVariable(name: "pad", scope: !740, file: !93, line: 538, type: !25)
!747 = !DILocalVariable(name: "__r2l21", scope: !748, file: !93, line: 540, type: !720)
!748 = distinct !DILexicalBlock(scope: !749, file: !93, line: 540, column: 18)
!749 = distinct !DILexicalBlock(scope: !740, file: !93, line: 540, column: 17)
!750 = !DILocalVariable(name: "__r2l22", scope: !748, file: !93, line: 540, type: !720)
!751 = !DILocalVariable(name: "__r2l23", scope: !748, file: !93, line: 540, type: !720)
!752 = !DILocalVariable(name: "__r2l24", scope: !748, file: !93, line: 540, type: !25)
!753 = !DILocalVariable(name: "__r2l25", scope: !754, file: !93, line: 554, type: !25)
!754 = distinct !DILexicalBlock(scope: !755, file: !93, line: 554, column: 18)
!755 = distinct !DILexicalBlock(scope: !749, file: !93, line: 540, column: 228)
!756 = !DILocalVariable(name: "__r2l26", scope: !754, file: !93, line: 554, type: !720)
!757 = !DILocalVariable(name: "__r2l27", scope: !754, file: !93, line: 554, type: !720)
!758 = !DILocalVariable(name: "__r2l28", scope: !754, file: !93, line: 554, type: !25)
!759 = !DILocalVariable(name: "__r2l29", scope: !754, file: !93, line: 554, type: !25)
!760 = !DILocalVariable(name: "__r2l30", scope: !761, file: !93, line: 555, type: !720)
!761 = distinct !DILexicalBlock(scope: !762, file: !93, line: 555, column: 25)
!762 = distinct !DILexicalBlock(scope: !749, file: !93, line: 555, column: 24)
!763 = !DILocalVariable(name: "__r2l31", scope: !761, file: !93, line: 555, type: !720)
!764 = !DILocalVariable(name: "__r2l32", scope: !761, file: !93, line: 555, type: !720)
!765 = !DILocalVariable(name: "__r2l33", scope: !761, file: !93, line: 555, type: !720)
!766 = !DILocalVariable(name: "__r2l34", scope: !761, file: !93, line: 555, type: !720)
!767 = !DILocalVariable(name: "__r2l35", scope: !761, file: !93, line: 555, type: !25)
!768 = !DILocalVariable(name: "map", scope: !769, file: !93, line: 556, type: !713)
!769 = distinct !DILexicalBlock(scope: !762, file: !93, line: 555, column: 313)
!770 = !DILocalVariable(name: "__r2l36", scope: !771, file: !93, line: 574, type: !720)
!771 = distinct !DILexicalBlock(scope: !769, file: !93, line: 574, column: 18)
!772 = !DILocalVariable(name: "__r2l37", scope: !771, file: !93, line: 574, type: !720)
!773 = !DILocalVariable(name: "__r2l38", scope: !771, file: !93, line: 574, type: !26)
!774 = !DILocalVariable(name: "__r2l39", scope: !771, file: !93, line: 574, type: !25)
!775 = !DILocalVariable(name: "__r2l40", scope: !771, file: !93, line: 574, type: !25)
!776 = !DILocalVariable(name: "__r2l41", scope: !777, file: !93, line: 588, type: !25)
!777 = distinct !DILexicalBlock(scope: !778, file: !93, line: 588, column: 14)
!778 = distinct !DILexicalBlock(scope: !779, file: !93, line: 579, column: 49)
!779 = distinct !DILexicalBlock(scope: !675, file: !93, line: 579, column: 13)
!780 = !DILocalVariable(name: "__r2l42", scope: !777, file: !93, line: 588, type: !25)
!781 = !DILocalVariable(name: "__r2l43", scope: !782, file: !93, line: 589, type: !25)
!782 = distinct !DILexicalBlock(scope: !778, file: !93, line: 589, column: 14)
!783 = !DILocalVariable(name: "__r2l44", scope: !782, file: !93, line: 589, type: !25)
!784 = !DILocalVariable(name: "__r2l45", scope: !785, file: !93, line: 590, type: !25)
!785 = distinct !DILexicalBlock(scope: !778, file: !93, line: 590, column: 14)
!786 = !DILocalVariable(name: "__r2l46", scope: !785, file: !93, line: 590, type: !25)
!787 = !DILocalVariable(name: "__r2l47", scope: !788, file: !93, line: 591, type: !25)
!788 = distinct !DILexicalBlock(scope: !778, file: !93, line: 591, column: 14)
!789 = !DILocalVariable(name: "__r2l48", scope: !788, file: !93, line: 591, type: !25)
!790 = distinct !DIAssignID()
!791 = !DILocation(line: 0, scope: !708)
!792 = distinct !DIAssignID()
!793 = distinct !DIAssignID()
!794 = distinct !DIAssignID()
!795 = !DILocation(line: 0, scope: !740)
!796 = distinct !DIAssignID()
!797 = distinct !DIAssignID()
!798 = distinct !DIAssignID()
!799 = distinct !DIAssignID()
!800 = distinct !DIAssignID()
!801 = !DILocation(line: 367, column: 9, scope: !802)
!802 = distinct !DILexicalBlock(scope: !671, file: !93, line: 367, column: 9)
!803 = !DILocation(line: 367, column: 26, scope: !802, atomGroup: 1, atomRank: 2)
!804 = !DILocation(line: 367, column: 26, scope: !802, atomGroup: 1, atomRank: 1)
!805 = !DILocation(line: 368, column: 27, scope: !806)
!806 = distinct !DILexicalBlock(scope: !802, file: !93, line: 367, column: 32)
!807 = !DILocation(line: 368, column: 9, scope: !806)
!808 = !DILocation(line: 369, column: 5, scope: !806)
!809 = !DILocation(line: 370, column: 26, scope: !810)
!810 = distinct !DILexicalBlock(scope: !802, file: !93, line: 369, column: 12)
!811 = !DILocation(line: 370, column: 9, scope: !810)
!812 = !DILocation(line: 372, column: 9, scope: !813)
!813 = distinct !DILexicalBlock(scope: !671, file: !93, line: 372, column: 9)
!814 = !DILocation(line: 372, column: 9, scope: !813, atomGroup: 2, atomRank: 2)
!815 = !DILocation(line: 372, column: 9, scope: !813, atomGroup: 2, atomRank: 1)
!816 = !DILocation(line: 373, column: 13, scope: !817)
!817 = distinct !DILexicalBlock(scope: !818, file: !93, line: 373, column: 13)
!818 = distinct !DILexicalBlock(scope: !813, file: !93, line: 372, column: 29)
!819 = !DILocation(line: 373, column: 19, scope: !817)
!820 = !DILocation(line: 373, column: 30, scope: !817, atomGroup: 3, atomRank: 2)
!821 = !DILocation(line: 0, scope: !813)
!822 = !DILocation(line: 0, scope: !671)
!823 = !DILocation(line: 381, column: 5, scope: !671, atomGroup: 224, atomRank: 1)
!824 = !DILocation(line: 388, column: 48, scope: !682)
!825 = !DILocation(line: 388, column: 34, scope: !682, atomGroup: 7, atomRank: 2)
!826 = !DILocation(line: 0, scope: !682)
!827 = !DILocation(line: 388, column: 102, scope: !682)
!828 = !DILocation(line: 389, column: 48, scope: !685)
!829 = !DILocation(line: 389, column: 34, scope: !685, atomGroup: 9, atomRank: 2)
!830 = !DILocation(line: 0, scope: !685)
!831 = !DILocation(line: 389, column: 102, scope: !685)
!832 = !DILocation(line: 390, column: 35, scope: !675)
!833 = !DILocation(line: 390, column: 13, scope: !675, atomGroup: 11, atomRank: 2)
!834 = !DILocation(line: 0, scope: !675)
!835 = !DILocation(line: 391, column: 32, scope: !836)
!836 = distinct !DILexicalBlock(scope: !675, file: !93, line: 391, column: 13)
!837 = !DILocation(line: 391, column: 13, scope: !836)
!838 = !DILocation(line: 391, column: 13, scope: !836, atomGroup: 12, atomRank: 2)
!839 = !DILocation(line: 0, scope: !836)
!840 = !DILocation(line: 401, column: 45, scope: !841)
!841 = distinct !DILexicalBlock(scope: !842, file: !93, line: 399, column: 24)
!842 = distinct !DILexicalBlock(scope: !843, file: !93, line: 398, column: 33)
!843 = distinct !DILexicalBlock(scope: !675, file: !93, line: 398, column: 9)
!844 = !DILocation(line: 401, column: 25, scope: !841, atomGroup: 19, atomRank: 2)
!845 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 28, atomRank: 2)
!846 = distinct !DILexicalBlock(scope: !842, file: !93, line: 415, column: 17)
!847 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 28, atomRank: 1)
!848 = !DILocation(line: 404, column: 45, scope: !841)
!849 = !DILocation(line: 404, column: 25, scope: !841, atomGroup: 230, atomRank: 2)
!850 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 234, atomRank: 2)
!851 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 234, atomRank: 1)
!852 = !DILocation(line: 407, column: 45, scope: !841)
!853 = !DILocation(line: 407, column: 25, scope: !841, atomGroup: 243, atomRank: 2)
!854 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 249, atomRank: 2)
!855 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 249, atomRank: 1)
!856 = !DILocation(line: 410, column: 45, scope: !841)
!857 = !DILocation(line: 410, column: 25, scope: !841, atomGroup: 256, atomRank: 2)
!858 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 264, atomRank: 2)
!859 = !DILocation(line: 415, column: 19, scope: !846, atomGroup: 264, atomRank: 1)
!860 = !DILocation(line: 422, column: 9, scope: !675)
!861 = !DILocation(line: 423, column: 51, scope: !688)
!862 = !DILocation(line: 423, column: 34, scope: !688, atomGroup: 34, atomRank: 2)
!863 = !DILocation(line: 0, scope: !688)
!864 = !DILocation(line: 423, column: 105, scope: !688)
!865 = !DILocation(line: 424, column: 54, scope: !691)
!866 = !DILocation(line: 424, column: 34, scope: !691, atomGroup: 36, atomRank: 2)
!867 = !DILocation(line: 0, scope: !691)
!868 = !DILocation(line: 424, column: 108, scope: !691)
!869 = !DILocation(line: 425, column: 49, scope: !694)
!870 = !DILocation(line: 425, column: 34, scope: !694, atomGroup: 38, atomRank: 2)
!871 = !DILocation(line: 0, scope: !694)
!872 = !DILocation(line: 425, column: 104, scope: !694)
!873 = !DILocation(line: 426, column: 15, scope: !703)
!874 = !DILocation(line: 426, column: 33, scope: !703)
!875 = !DILocation(line: 426, column: 39, scope: !703)
!876 = !DILocation(line: 426, column: 39, scope: !703, atomGroup: 40, atomRank: 2)
!877 = !DILocation(line: 426, column: 13, scope: !703, atomGroup: 40, atomRank: 1)
!878 = !DILocation(line: 427, column: 43, scope: !702)
!879 = !DILocation(line: 427, column: 21, scope: !702, atomGroup: 41, atomRank: 2)
!880 = !DILocation(line: 428, column: 23, scope: !701, atomGroup: 42, atomRank: 2)
!881 = !DILocation(line: 428, column: 23, scope: !701, atomGroup: 42, atomRank: 1)
!882 = !DILocation(line: 429, column: 43, scope: !700)
!883 = !DILocation(line: 429, column: 21, scope: !700, atomGroup: 43, atomRank: 2)
!884 = !DILocation(line: 430, column: 23, scope: !699, atomGroup: 44, atomRank: 2)
!885 = !DILocation(line: 430, column: 23, scope: !699, atomGroup: 44, atomRank: 1)
!886 = !DILocation(line: 433, column: 68, scope: !697)
!887 = !DILocation(line: 433, column: 47, scope: !697, atomGroup: 45, atomRank: 2)
!888 = !DILocation(line: 0, scope: !697)
!889 = !DILocation(line: 0, scope: !699)
!890 = !DILocation(line: 436, column: 38, scope: !891)
!891 = distinct !DILexicalBlock(scope: !702, file: !93, line: 436, column: 17)
!892 = !DILocation(line: 436, column: 17, scope: !891)
!893 = !DILocation(line: 436, column: 17, scope: !891, atomGroup: 47, atomRank: 2)
!894 = !DILocation(line: 436, column: 17, scope: !891, atomGroup: 47, atomRank: 1)
!895 = !DILocation(line: 437, column: 44, scope: !896)
!896 = distinct !DILexicalBlock(scope: !891, file: !93, line: 436, column: 62)
!897 = !DILocation(line: 437, column: 21, scope: !896, atomGroup: 48, atomRank: 2)
!898 = !DILocation(line: 438, column: 23, scope: !899, atomGroup: 49, atomRank: 2)
!899 = distinct !DILexicalBlock(scope: !896, file: !93, line: 438, column: 21)
!900 = !DILocation(line: 438, column: 23, scope: !899, atomGroup: 49, atomRank: 1)
!901 = !DILocation(line: 439, column: 21, scope: !902)
!902 = distinct !DILexicalBlock(scope: !899, file: !93, line: 438, column: 29)
!903 = !DILocation(line: 441, column: 23, scope: !904, atomGroup: 50, atomRank: 2)
!904 = distinct !DILexicalBlock(scope: !896, file: !93, line: 441, column: 21)
!905 = !DILocation(line: 441, column: 23, scope: !904, atomGroup: 50, atomRank: 1)
!906 = !DILocation(line: 442, column: 43, scope: !907)
!907 = distinct !DILexicalBlock(scope: !904, file: !93, line: 441, column: 32)
!908 = !DILocation(line: 442, column: 21, scope: !907)
!909 = !DILocation(line: 443, column: 17, scope: !907)
!910 = !DILocation(line: 443, column: 30, scope: !911, atomGroup: 51, atomRank: 2)
!911 = distinct !DILexicalBlock(scope: !904, file: !93, line: 443, column: 28)
!912 = !DILocation(line: 443, column: 30, scope: !911, atomGroup: 51, atomRank: 1)
!913 = !DILocation(line: 444, column: 43, scope: !914)
!914 = distinct !DILexicalBlock(scope: !911, file: !93, line: 443, column: 39)
!915 = !DILocation(line: 444, column: 21, scope: !914)
!916 = !DILocation(line: 445, column: 17, scope: !914)
!917 = !DILocation(line: 446, column: 43, scope: !918)
!918 = distinct !DILexicalBlock(scope: !911, file: !93, line: 445, column: 24)
!919 = !DILocation(line: 446, column: 21, scope: !918)
!920 = !DILocation(line: 449, column: 39, scope: !921)
!921 = distinct !DILexicalBlock(scope: !702, file: !93, line: 449, column: 17)
!922 = !DILocation(line: 449, column: 18, scope: !921)
!923 = !DILocation(line: 449, column: 18, scope: !921, atomGroup: 52, atomRank: 2)
!924 = !DILocation(line: 449, column: 17, scope: !921, atomGroup: 52, atomRank: 1)
!925 = !DILocation(line: 450, column: 17, scope: !926)
!926 = distinct !DILexicalBlock(scope: !921, file: !93, line: 449, column: 63)
!927 = !DILocation(line: 451, column: 17, scope: !926)
!928 = !DILocation(line: 452, column: 13, scope: !926)
!929 = !DILocation(line: 455, column: 25, scope: !706, atomGroup: 53, atomRank: 2)
!930 = !DILocation(line: 0, scope: !706)
!931 = !DILocation(line: 456, column: 17, scope: !706, atomGroup: 54, atomRank: 2)
!932 = !DILocation(line: 457, column: 19, scope: !933, atomGroup: 55, atomRank: 2)
!933 = distinct !DILexicalBlock(scope: !706, file: !93, line: 457, column: 17)
!934 = !DILocation(line: 457, column: 19, scope: !933, atomGroup: 55, atomRank: 1)
!935 = !DILocation(line: 459, column: 17, scope: !936)
!936 = distinct !DILexicalBlock(scope: !933, file: !93, line: 457, column: 25)
!937 = !DILocation(line: 463, column: 13, scope: !936)
!938 = !DILocation(line: 465, column: 35, scope: !939)
!939 = distinct !DILexicalBlock(scope: !675, file: !93, line: 465, column: 13)
!940 = !DILocation(line: 465, column: 13, scope: !939)
!941 = !DILocation(line: 465, column: 13, scope: !939, atomGroup: 56, atomRank: 2)
!942 = !DILocation(line: 465, column: 13, scope: !939, atomGroup: 56, atomRank: 1)
!943 = !DILocation(line: 466, column: 13, scope: !944)
!944 = distinct !DILexicalBlock(scope: !939, file: !93, line: 465, column: 59)
!945 = !DILocation(line: 467, column: 13, scope: !944)
!946 = !DILocation(line: 468, column: 9, scope: !944)
!947 = !DILocation(line: 469, column: 32, scope: !948)
!948 = distinct !DILexicalBlock(scope: !675, file: !93, line: 469, column: 13)
!949 = !DILocation(line: 469, column: 13, scope: !948)
!950 = !DILocation(line: 469, column: 13, scope: !948, atomGroup: 57, atomRank: 2)
!951 = !DILocation(line: 469, column: 13, scope: !948, atomGroup: 57, atomRank: 1)
!952 = !DILocation(line: 470, column: 13, scope: !953)
!953 = distinct !DILexicalBlock(scope: !948, file: !93, line: 469, column: 56)
!954 = !DILocation(line: 471, column: 9, scope: !953)
!955 = !DILocation(line: 472, column: 42, scope: !956)
!956 = distinct !DILexicalBlock(scope: !675, file: !93, line: 472, column: 13)
!957 = !DILocation(line: 472, column: 13, scope: !956)
!958 = !DILocation(line: 472, column: 13, scope: !956, atomGroup: 58, atomRank: 2)
!959 = !DILocation(line: 472, column: 13, scope: !956, atomGroup: 58, atomRank: 1)
!960 = !DILocation(line: 473, column: 13, scope: !961)
!961 = distinct !DILexicalBlock(scope: !956, file: !93, line: 472, column: 66)
!962 = !DILocation(line: 474, column: 9, scope: !961)
!963 = !DILocation(line: 475, column: 32, scope: !964)
!964 = distinct !DILexicalBlock(scope: !675, file: !93, line: 475, column: 13)
!965 = !DILocation(line: 475, column: 13, scope: !964)
!966 = !DILocation(line: 475, column: 13, scope: !964, atomGroup: 59, atomRank: 2)
!967 = !DILocation(line: 475, column: 13, scope: !964, atomGroup: 59, atomRank: 1)
!968 = !DILocation(line: 476, column: 13, scope: !969)
!969 = distinct !DILexicalBlock(scope: !964, file: !93, line: 475, column: 56)
!970 = !DILocation(line: 477, column: 9, scope: !969)
!971 = !DILocation(line: 478, column: 36, scope: !972)
!972 = distinct !DILexicalBlock(scope: !675, file: !93, line: 478, column: 13)
!973 = !DILocation(line: 478, column: 13, scope: !972)
!974 = !DILocation(line: 478, column: 13, scope: !972, atomGroup: 60, atomRank: 2)
!975 = !DILocation(line: 478, column: 13, scope: !972, atomGroup: 60, atomRank: 1)
!976 = !DILocation(line: 479, column: 13, scope: !977)
!977 = distinct !DILexicalBlock(scope: !972, file: !93, line: 478, column: 60)
!978 = !DILocation(line: 480, column: 9, scope: !977)
!979 = distinct !DIAssignID()
!980 = distinct !DIAssignID()
!981 = !DILocation(line: 487, column: 13, scope: !708)
!982 = !DILocation(line: 488, column: 13, scope: !708)
!983 = !DILocation(line: 489, column: 13, scope: !708)
!984 = !DILocation(line: 492, column: 13, scope: !708)
!985 = !DILocation(line: 0, scope: !718)
!986 = !DILocation(line: 494, column: 137, scope: !718, atomGroup: 66, atomRank: 2)
!987 = !DILocation(line: 494, column: 161, scope: !718)
!988 = !DILocation(line: 494, column: 17, scope: !719, atomGroup: 67, atomRank: 2)
!989 = !DILocation(line: 494, column: 17, scope: !719, atomGroup: 67, atomRank: 1)
!990 = !DILocation(line: 495, column: 25, scope: !725, atomGroup: 68, atomRank: 2)
!991 = !DILocation(line: 0, scope: !725)
!992 = !DILocation(line: 497, column: 26, scope: !725)
!993 = !DILocation(line: 497, column: 26, scope: !725, atomGroup: 69, atomRank: 2)
!994 = distinct !DIAssignID()
!995 = !DILocation(line: 498, column: 35, scope: !725)
!996 = !DILocation(line: 498, column: 27, scope: !725)
!997 = !DILocation(line: 498, column: 41, scope: !725)
!998 = !DILocation(line: 498, column: 24, scope: !725, atomGroup: 70, atomRank: 2)
!999 = !DILocation(line: 498, column: 24, scope: !725, atomGroup: 70, atomRank: 1)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 499, column: 53, scope: !725)
!1002 = !DILocation(line: 499, column: 17, scope: !725)
!1003 = !DILocation(line: 502, column: 21, scope: !728)
!1004 = !DILocation(line: 502, column: 25, scope: !728, atomGroup: 71, atomRank: 1)
!1005 = !DILocation(line: 504, column: 68, scope: !727)
!1006 = !DILocation(line: 504, column: 49, scope: !727, atomGroup: 72, atomRank: 3)
!1007 = !DILocation(line: 504, column: 49, scope: !727, atomGroup: 72, atomRank: 2)
!1008 = !DILocation(line: 0, scope: !727)
!1009 = !DILocation(line: 505, column: 25, scope: !1010, atomGroup: 73, atomRank: 2)
!1010 = distinct !DILexicalBlock(scope: !727, file: !93, line: 505, column: 25)
!1011 = !DILocation(line: 505, column: 31, scope: !1010, atomGroup: 73, atomRank: 1)
!1012 = !DILocation(line: 505, column: 34, scope: !1010)
!1013 = !DILocation(line: 505, column: 34, scope: !1010, atomGroup: 74, atomRank: 2)
!1014 = !DILocation(line: 505, column: 64, scope: !1010, atomGroup: 74, atomRank: 1)
!1015 = !DILocation(line: 505, column: 68, scope: !1010)
!1016 = !DILocation(line: 505, column: 68, scope: !1010, atomGroup: 75, atomRank: 2)
!1017 = !DILocation(line: 505, column: 64, scope: !1010, atomGroup: 75, atomRank: 1)
!1018 = !DILocation(line: 506, column: 25, scope: !1010)
!1019 = !DILocation(line: 509, column: 21, scope: !1020)
!1020 = distinct !DILexicalBlock(scope: !1021, file: !93, line: 507, column: 37)
!1021 = distinct !DILexicalBlock(scope: !728, file: !93, line: 507, column: 28)
!1022 = !DILocation(line: 510, column: 17, scope: !1020)
!1023 = !DILocation(line: 513, column: 51, scope: !732)
!1024 = !DILocalVariable(name: "actor", arg: 1, scope: !1025, file: !93, line: 140, type: !25)
!1025 = distinct !DISubprogram(name: "Port_EsenciaButtonStruggle", scope: !93, file: !93, line: 140, type: !1026, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1028, keyInstructions: true)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{!26, !25}
!1028 = !{!1024, !1029, !1030}
!1029 = !DILocalVariable(name: "fighter", scope: !1025, file: !93, line: 144, type: !729)
!1030 = !DILocalVariable(name: "action", scope: !1025, file: !93, line: 145, type: !25)
!1031 = !DILocation(line: 0, scope: !1025, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 513, column: 24, scope: !732)
!1033 = !DILocation(line: 147, column: 9, scope: !1034, inlinedAt: !1032)
!1034 = distinct !DILexicalBlock(scope: !1025, file: !93, line: 147, column: 9)
!1035 = !DILocation(line: 147, column: 9, scope: !1034, inlinedAt: !1032, atomGroup: 1, atomRank: 2)
!1036 = !DILocation(line: 147, column: 26, scope: !1034, inlinedAt: !1032, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 147, column: 30, scope: !1034, inlinedAt: !1032)
!1038 = !DILocation(line: 147, column: 30, scope: !1034, inlinedAt: !1032, atomGroup: 2, atomRank: 2)
!1039 = !DILocation(line: 147, column: 66, scope: !1034, inlinedAt: !1032, atomGroup: 2, atomRank: 1)
!1040 = !DILocation(line: 147, column: 70, scope: !1034, inlinedAt: !1032)
!1041 = !DILocation(line: 147, column: 70, scope: !1034, inlinedAt: !1032, atomGroup: 3, atomRank: 2)
!1042 = !DILocation(line: 147, column: 66, scope: !1034, inlinedAt: !1032, atomGroup: 3, atomRank: 1)
!1043 = !DILocation(line: 148, column: 13, scope: !1025, inlinedAt: !1032, atomGroup: 5, atomRank: 3)
!1044 = !DILocation(line: 148, column: 13, scope: !1025, inlinedAt: !1032, atomGroup: 5, atomRank: 2)
!1045 = !DILocation(line: 149, column: 10, scope: !1046, inlinedAt: !1032, atomGroup: 6, atomRank: 2)
!1046 = distinct !DILexicalBlock(scope: !1025, file: !93, line: 149, column: 9)
!1047 = !DILocation(line: 149, column: 9, scope: !1046, inlinedAt: !1032, atomGroup: 6, atomRank: 1)
!1048 = !DILocation(line: 150, column: 12, scope: !1025, inlinedAt: !1032, atomGroup: 8, atomRank: 2)
!1049 = !DILocation(line: 513, column: 74, scope: !732, atomGroup: 77, atomRank: 1)
!1050 = !DILocation(line: 514, column: 48, scope: !732)
!1051 = !DILocation(line: 514, column: 25, scope: !732)
!1052 = !DILocation(line: 514, column: 25, scope: !732, atomGroup: 78, atomRank: 2)
!1053 = !DILocation(line: 514, column: 71, scope: !732, atomGroup: 78, atomRank: 1)
!1054 = !DILocation(line: 0, scope: !731)
!1055 = !DILocation(line: 514, column: 130, scope: !731, atomGroup: 80, atomRank: 2)
!1056 = !DILocation(line: 514, column: 154, scope: !731)
!1057 = !DILocation(line: 514, column: 74, scope: !732, atomGroup: 81, atomRank: 2)
!1058 = !DILocation(line: 513, column: 74, scope: !732, atomGroup: 81, atomRank: 1)
!1059 = !DILocation(line: 515, column: 17, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !732, file: !93, line: 514, column: 200)
!1061 = !DILocation(line: 516, column: 17, scope: !1060)
!1062 = !DILocation(line: 518, column: 13, scope: !1060)
!1063 = !DILocation(line: 518, column: 47, scope: !737)
!1064 = !DILocation(line: 518, column: 24, scope: !737)
!1065 = !DILocation(line: 518, column: 24, scope: !737, atomGroup: 82, atomRank: 2)
!1066 = !DILocation(line: 518, column: 24, scope: !737, atomGroup: 82, atomRank: 1)
!1067 = !DILocation(line: 519, column: 17, scope: !1068)
!1068 = distinct !DILexicalBlock(scope: !737, file: !93, line: 518, column: 71)
!1069 = !DILocation(line: 520, column: 13, scope: !1068)
!1070 = !DILocation(line: 0, scope: !735)
!1071 = !DILocation(line: 520, column: 80, scope: !735, atomGroup: 84, atomRank: 2)
!1072 = !DILocation(line: 520, column: 104, scope: !735)
!1073 = !DILocation(line: 520, column: 24, scope: !736, atomGroup: 85, atomRank: 2)
!1074 = !DILocation(line: 520, column: 24, scope: !736, atomGroup: 85, atomRank: 1)
!1075 = !DILocation(line: 521, column: 47, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !736, file: !93, line: 520, column: 149)
!1077 = !DILocation(line: 521, column: 17, scope: !1076)
!1078 = !DILocation(line: 522, column: 13, scope: !1076)
!1079 = !DILocation(line: 523, column: 17, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !736, file: !93, line: 522, column: 20)
!1081 = !DILocation(line: 525, column: 9, scope: !675)
!1082 = !DILocation(line: 530, column: 36, scope: !741)
!1083 = !DILocation(line: 530, column: 13, scope: !741)
!1084 = !DILocation(line: 530, column: 13, scope: !741, atomGroup: 86, atomRank: 2)
!1085 = !DILocation(line: 530, column: 13, scope: !741, atomGroup: 86, atomRank: 1)
!1086 = !DILocation(line: 531, column: 13, scope: !1087)
!1087 = distinct !DILexicalBlock(scope: !741, file: !93, line: 530, column: 60)
!1088 = !DILocation(line: 532, column: 9, scope: !1087)
!1089 = !DILocation(line: 533, column: 13, scope: !740)
!1090 = !DILocation(line: 534, column: 13, scope: !740)
!1091 = !DILocation(line: 535, column: 13, scope: !740)
!1092 = !DILocation(line: 536, column: 13, scope: !740)
!1093 = !DILocation(line: 537, column: 13, scope: !740)
!1094 = !DILocation(line: 538, column: 13, scope: !740)
!1095 = !DILocation(line: 0, scope: !748)
!1096 = !DILocation(line: 540, column: 137, scope: !748, atomGroup: 90, atomRank: 2)
!1097 = !DILocation(line: 540, column: 161, scope: !748)
!1098 = !DILocation(line: 540, column: 17, scope: !749, atomGroup: 91, atomRank: 2)
!1099 = !DILocation(line: 540, column: 17, scope: !749, atomGroup: 91, atomRank: 1)
!1100 = !DILocation(line: 541, column: 21, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !755, file: !93, line: 541, column: 21)
!1102 = !DILocation(line: 541, column: 26, scope: !1101, atomGroup: 92, atomRank: 2)
!1103 = !DILocation(line: 541, column: 26, scope: !1101, atomGroup: 92, atomRank: 1)
!1104 = !DILocation(line: 545, column: 30, scope: !1105, atomGroup: 95, atomRank: 1)
!1105 = distinct !DILexicalBlock(scope: !1101, file: !93, line: 544, column: 24)
!1106 = distinct !DIAssignID()
!1107 = !DILocation(line: 546, column: 34, scope: !1105)
!1108 = !DILocation(line: 546, column: 45, scope: !1105, atomGroup: 96, atomRank: 2)
!1109 = distinct !DIAssignID()
!1110 = !DILocation(line: 0, scope: !1101)
!1111 = !DILocation(line: 548, column: 26, scope: !1112, atomGroup: 97, atomRank: 2)
!1112 = distinct !DILexicalBlock(scope: !755, file: !93, line: 548, column: 21)
!1113 = !DILocation(line: 548, column: 26, scope: !1112, atomGroup: 97, atomRank: 1)
!1114 = !DILocation(line: 554, column: 43, scope: !754, atomGroup: 101, atomRank: 2)
!1115 = !DILocation(line: 549, column: 25, scope: !1116, atomGroup: 98, atomRank: 1)
!1116 = distinct !DILexicalBlock(scope: !1112, file: !93, line: 548, column: 32)
!1117 = distinct !DIAssignID()
!1118 = !DILocation(line: 550, column: 17, scope: !1116)
!1119 = !DILocation(line: 542, column: 30, scope: !1120, atomGroup: 93, atomRank: 1)
!1120 = distinct !DILexicalBlock(scope: !1101, file: !93, line: 541, column: 32)
!1121 = distinct !DIAssignID()
!1122 = !DILocation(line: 552, column: 25, scope: !1123, atomGroup: 100, atomRank: 1)
!1123 = distinct !DILexicalBlock(scope: !1124, file: !93, line: 551, column: 32)
!1124 = distinct !DILexicalBlock(scope: !755, file: !93, line: 551, column: 21)
!1125 = distinct !DIAssignID()
!1126 = !DILocation(line: 553, column: 17, scope: !1123)
!1127 = !DILocation(line: 0, scope: !754)
!1128 = !DILocation(line: 554, column: 136, scope: !754, atomGroup: 104, atomRank: 2)
!1129 = !DILocation(line: 554, column: 190, scope: !754)
!1130 = !DILocation(line: 555, column: 13, scope: !755)
!1131 = !DILocation(line: 0, scope: !761)
!1132 = !DILocation(line: 555, column: 206, scope: !761, atomGroup: 111, atomRank: 2)
!1133 = !DILocation(line: 555, column: 230, scope: !761)
!1134 = !DILocation(line: 555, column: 24, scope: !762, atomGroup: 112, atomRank: 2)
!1135 = !DILocation(line: 555, column: 24, scope: !762, atomGroup: 112, atomRank: 1)
!1136 = distinct !DIAssignID()
!1137 = !DILocation(line: 0, scope: !769)
!1138 = !DILocation(line: 558, column: 26, scope: !769)
!1139 = !DILocation(line: 558, column: 39, scope: !1140, atomGroup: 219, atomRank: 1)
!1140 = distinct !DILexicalBlock(scope: !769, file: !93, line: 558, column: 17)
!1141 = !DILocation(line: 558, column: 17, scope: !769, atomGroup: 220, atomRank: 1)
!1142 = !DILocation(line: 558, column: 17, scope: !769)
!1143 = !DILocation(line: 558, scope: !769, atomGroup: 370, atomRank: 2)
!1144 = !DILocation(line: 559, column: 38, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1140, file: !93, line: 558, column: 50)
!1146 = !DILocation(line: 559, column: 38, scope: !1145, atomGroup: 371, atomRank: 2)
!1147 = !DILocation(line: 559, column: 21, scope: !1145)
!1148 = !DILocation(line: 559, column: 36, scope: !1145, atomGroup: 371, atomRank: 1)
!1149 = !DILocation(line: 558, column: 17, scope: !769, atomGroup: 373, atomRank: 1)
!1150 = distinct !{!1150, !182}
!1151 = !DILocation(line: 561, column: 17, scope: !769, atomGroup: 222, atomRank: 1)
!1152 = !DILocation(line: 561, column: 31, scope: !1153, atomGroup: 121, atomRank: 1)
!1153 = distinct !DILexicalBlock(scope: !769, file: !93, line: 561, column: 17)
!1154 = !DILocation(line: 558, scope: !769, atomGroup: 114, atomRank: 2)
!1155 = !DILocation(line: 559, column: 38, scope: !1145, atomGroup: 117, atomRank: 2)
!1156 = !DILocation(line: 559, column: 36, scope: !1145, atomGroup: 117, atomRank: 1)
!1157 = !DILocation(line: 558, scope: !769, atomGroup: 374, atomRank: 2)
!1158 = !DILocation(line: 559, column: 38, scope: !1145, atomGroup: 375, atomRank: 2)
!1159 = !DILocation(line: 559, column: 36, scope: !1145, atomGroup: 375, atomRank: 1)
!1160 = !DILocation(line: 558, scope: !769, atomGroup: 378, atomRank: 2)
!1161 = !DILocation(line: 559, column: 38, scope: !1145, atomGroup: 379, atomRank: 2)
!1162 = !DILocation(line: 559, column: 36, scope: !1145, atomGroup: 379, atomRank: 1)
!1163 = !DILocation(line: 558, scope: !769, atomGroup: 382, atomRank: 2)
!1164 = !DILocation(line: 559, column: 38, scope: !1145, atomGroup: 383, atomRank: 2)
!1165 = !DILocation(line: 559, column: 36, scope: !1145, atomGroup: 383, atomRank: 1)
!1166 = !DILocation(line: 558, column: 39, scope: !1140, atomGroup: 384, atomRank: 1)
!1167 = !DILocation(line: 558, column: 17, scope: !769, atomGroup: 385, atomRank: 1)
!1168 = distinct !{!1168, !1142, !1169}
!1169 = !DILocation(line: 560, column: 17, scope: !769)
!1170 = !DILocation(line: 562, column: 27, scope: !1171, atomGroup: 123, atomRank: 2)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !93, line: 562, column: 25)
!1172 = distinct !DILexicalBlock(scope: !1153, file: !93, line: 561, column: 53)
!1173 = !DILocation(line: 0, scope: !1171)
!1174 = !DILocation(line: 562, column: 27, scope: !1171, atomGroup: 123, atomRank: 1)
!1175 = !DILocation(line: 563, column: 36, scope: !1176, atomGroup: 124, atomRank: 1)
!1176 = distinct !DILexicalBlock(scope: !1171, file: !93, line: 562, column: 32)
!1177 = !DILocation(line: 565, column: 21, scope: !1176)
!1178 = !DILocation(line: 565, column: 38, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1171, file: !93, line: 565, column: 32)
!1180 = !DILocation(line: 565, column: 57, scope: !1179, atomGroup: 126, atomRank: 2)
!1181 = !DILocation(line: 565, column: 57, scope: !1179, atomGroup: 126, atomRank: 1)
!1182 = !DILocation(line: 566, column: 49, scope: !1183, atomGroup: 127, atomRank: 2)
!1183 = distinct !DILexicalBlock(scope: !1179, file: !93, line: 565, column: 62)
!1184 = !DILocation(line: 566, column: 36, scope: !1183, atomGroup: 127, atomRank: 1)
!1185 = !DILocation(line: 568, column: 21, scope: !1183)
!1186 = !DILocation(line: 568, column: 48, scope: !1187, atomGroup: 129, atomRank: 2)
!1187 = distinct !DILexicalBlock(scope: !1179, file: !93, line: 568, column: 32)
!1188 = !DILocation(line: 568, column: 48, scope: !1187, atomGroup: 129, atomRank: 1)
!1189 = !DILocation(line: 569, column: 36, scope: !1190, atomGroup: 130, atomRank: 2)
!1190 = distinct !DILexicalBlock(scope: !1187, file: !93, line: 568, column: 56)
!1191 = !DILocation(line: 570, column: 21, scope: !1190)
!1192 = !DILocation(line: 561, column: 49, scope: !1153, atomGroup: 132, atomRank: 2)
!1193 = !DILocation(line: 561, column: 17, scope: !769, atomGroup: 122, atomRank: 1)
!1194 = distinct !{!1194, !1195, !1196}
!1195 = !DILocation(line: 561, column: 17, scope: !769)
!1196 = !DILocation(line: 573, column: 17, scope: !769)
!1197 = !DILocation(line: 0, scope: !771)
!1198 = !DILocation(line: 574, column: 146, scope: !771, atomGroup: 137, atomRank: 2)
!1199 = !DILocation(line: 574, column: 200, scope: !771)
!1200 = !DILocation(line: 575, column: 13, scope: !769)
!1201 = !DILocation(line: 575, column: 26, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !762, file: !93, line: 575, column: 24)
!1203 = !DILocation(line: 575, column: 44, scope: !1202)
!1204 = !DILocation(line: 575, column: 50, scope: !1202)
!1205 = !DILocation(line: 575, column: 50, scope: !1202, atomGroup: 139, atomRank: 2)
!1206 = !DILocation(line: 575, column: 24, scope: !1202, atomGroup: 139, atomRank: 1)
!1207 = !DILocation(line: 576, column: 17, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1202, file: !93, line: 575, column: 60)
!1209 = !DILocation(line: 577, column: 13, scope: !1208)
!1210 = !DILocation(line: 578, column: 9, scope: !741)
!1211 = !DILocation(line: 579, column: 15, scope: !779)
!1212 = !DILocation(line: 579, column: 33, scope: !779)
!1213 = !DILocation(line: 579, column: 39, scope: !779)
!1214 = !DILocation(line: 579, column: 39, scope: !779, atomGroup: 140, atomRank: 2)
!1215 = !DILocation(line: 579, column: 13, scope: !779, atomGroup: 140, atomRank: 1)
!1216 = !DILocation(line: 580, column: 17, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !778, file: !93, line: 580, column: 17)
!1218 = !DILocation(line: 580, column: 17, scope: !1217, atomGroup: 141, atomRank: 2)
!1219 = !DILocation(line: 580, column: 17, scope: !1217, atomGroup: 141, atomRank: 1)
!1220 = !DILocation(line: 581, column: 17, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1217, file: !93, line: 580, column: 43)
!1222 = !DILocation(line: 582, column: 13, scope: !1221)
!1223 = !DILocation(line: 583, column: 17, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !778, file: !93, line: 583, column: 17)
!1225 = !DILocation(line: 583, column: 17, scope: !1224, atomGroup: 142, atomRank: 2)
!1226 = !DILocation(line: 583, column: 17, scope: !1224, atomGroup: 142, atomRank: 1)
!1227 = !DILocation(line: 584, column: 17, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1224, file: !93, line: 583, column: 43)
!1229 = !DILocation(line: 585, column: 13, scope: !1228)
!1230 = !DILocation(line: 586, column: 17, scope: !778, atomGroup: 143, atomRank: 2)
!1231 = !DILocation(line: 587, column: 50, scope: !778)
!1232 = !DILocation(line: 587, column: 45, scope: !778)
!1233 = !DILocation(line: 587, column: 13, scope: !778)
!1234 = !DILocation(line: 588, column: 39, scope: !777, atomGroup: 144, atomRank: 2)
!1235 = !DILocation(line: 0, scope: !777)
!1236 = !DILocation(line: 588, column: 100, scope: !777)
!1237 = !DILocation(line: 589, column: 39, scope: !782, atomGroup: 146, atomRank: 2)
!1238 = !DILocation(line: 0, scope: !782)
!1239 = !DILocation(line: 589, column: 103, scope: !782)
!1240 = !DILocation(line: 590, column: 39, scope: !785, atomGroup: 148, atomRank: 2)
!1241 = !DILocation(line: 0, scope: !785)
!1242 = !DILocation(line: 590, column: 106, scope: !785)
!1243 = !DILocation(line: 591, column: 39, scope: !788, atomGroup: 150, atomRank: 2)
!1244 = !DILocation(line: 0, scope: !788)
!1245 = !DILocation(line: 591, column: 101, scope: !788)
!1246 = !DILocation(line: 592, column: 17, scope: !778, atomGroup: 152, atomRank: 2)
!1247 = !DILocation(line: 593, column: 13, scope: !778)
!1248 = !DILocation(line: 594, column: 13, scope: !778)
!1249 = !DILocation(line: 595, column: 9, scope: !778)
!1250 = !DILocation(line: 381, column: 5, scope: !671, atomGroup: 6, atomRank: 1)
!1251 = distinct !{!1251, !1252, !1253}
!1252 = !DILocation(line: 381, column: 5, scope: !671)
!1253 = !DILocation(line: 596, column: 5, scope: !671)
!1254 = !DILocation(line: 597, column: 9, scope: !1255)
!1255 = distinct !DILexicalBlock(scope: !671, file: !93, line: 597, column: 9)
!1256 = !DILocation(line: 597, column: 9, scope: !1255, atomGroup: 155, atomRank: 2)
!1257 = !DILocation(line: 597, column: 9, scope: !1255, atomGroup: 155, atomRank: 1)
!1258 = !DILocation(line: 598, column: 9, scope: !1259)
!1259 = distinct !DILexicalBlock(scope: !1255, file: !93, line: 597, column: 41)
!1260 = !DILocation(line: 599, column: 5, scope: !1259)
!1261 = !DILocation(line: 600, column: 1, scope: !671, atomGroup: 156, atomRank: 1)
!1262 = !DISubprogram(name: "Battle_GetMode", scope: !1263, file: !1263, line: 270, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!25}
!1266 = !DISubprogram(name: "HudTimer_SetCount", scope: !93, file: !93, line: 104, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1267 = !DISubprogram(name: "BtlCtrl_GetWork5A8Count", scope: !93, file: !93, line: 41, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubprogram(name: "HudTimer_SetTime", scope: !93, file: !93, line: 103, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubprogram(name: "BtlSeq_GetTimeLeft", scope: !93, file: !93, line: 37, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1270 = !DISubprogram(name: "BtlGame_IsReplay", scope: !93, file: !93, line: 38, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1271 = !DISubprogram(name: "HudNotice_ShowReplayMark", scope: !93, file: !93, line: 111, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = !DISubprogram(name: "BtlSide_GetHp", scope: !93, file: !93, line: 42, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1273 = !DISubroutineType(types: !1274)
!1274 = !{!25, !25}
!1275 = !DISubprogram(name: "Port_HudFighter", scope: !93, file: !93, line: 358, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1276 = !DISubprogram(name: "HudGauge_SetHp", scope: !93, file: !93, line: 87, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubroutineType(types: !1278)
!1278 = !{null, !25, !25}
!1279 = !DISubprogram(name: "BtlSide_GetKi", scope: !93, file: !93, line: 43, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1280 = !DISubprogram(name: "HudGauge_SetKi", scope: !93, file: !93, line: 88, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1281 = !DISubprogram(name: "BtlSide_GetParamUnk2C", scope: !93, file: !93, line: 44, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubprogram(name: "BtlSide_TestFlagBE", scope: !93, file: !93, line: 45, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1283 = !DISubprogram(name: "HudGauge_SetKiReserve", scope: !93, file: !93, line: 89, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = !DISubprogram(name: "BtlCtrl_GetStatMod0", scope: !93, file: !93, line: 46, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = !DISubprogram(name: "BtlCtrl_GetStatMod3", scope: !93, file: !93, line: 49, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1286 = !DISubprogram(name: "BtlCtrl_GetStatMod1", scope: !93, file: !93, line: 47, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1287 = !DISubprogram(name: "BtlCtrl_GetStatMod2", scope: !93, file: !93, line: 48, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1288 = !DISubprogram(name: "HudGauge_SetStatIcons", scope: !93, file: !93, line: 90, type: !1289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1289 = !DISubroutineType(types: !1290)
!1290 = !{null, !25, !25, !25}
!1291 = !DISubprogram(name: "BtlSide_GetBlast", scope: !93, file: !93, line: 50, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1292 = !DISubprogram(name: "HudGauge_SetBlast", scope: !93, file: !93, line: 91, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1293 = !DISubprogram(name: "BtlSide_GetMaxPower", scope: !93, file: !93, line: 51, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1294 = !DISubprogram(name: "HudGauge_SetMaxPower", scope: !93, file: !93, line: 92, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1295 = !DISubprogram(name: "BtlCtrl_GetObj", scope: !93, file: !93, line: 52, type: !1296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1296 = !DISubroutineType(types: !1297)
!1297 = !{!632, !25}
!1298 = !DISubprogram(name: "HudGauge_SetFighter", scope: !93, file: !93, line: 93, type: !1299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{null, !25, !632}
!1301 = !DISubprogram(name: "Battle_GetWork", scope: !1263, file: !1263, line: 263, type: !1302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1302 = !DISubroutineType(types: !1303)
!1303 = !{!1304}
!1304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1305, size: 64)
!1305 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1263, line: 260, baseType: !1306)
!1306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1263, line: 252, size: 53248, elements: !1307)
!1307 = !{!1308, !1400, !1410, !1436, !1453, !1454, !1455}
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1306, file: !1263, line: 253, baseType: !1309, size: 11584)
!1309 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1263, line: 210, baseType: !1310)
!1310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1263, line: 201, size: 11584, elements: !1311)
!1311 = !{!1312, !1314, !1315, !1328, !1340, !1341, !1398, !1399}
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1310, file: !1263, line: 202, baseType: !1313, size: 32)
!1313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 32, elements: !299)
!1314 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1310, file: !1263, line: 203, baseType: !25, size: 32, offset: 32)
!1315 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1310, file: !1263, line: 204, baseType: !1316, size: 288, offset: 64)
!1316 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1263, line: 189, baseType: !1317)
!1317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1263, line: 179, size: 288, elements: !1318)
!1318 = !{!1319, !1320, !1321, !1322, !1323, !1324, !1325, !1326, !1327}
!1319 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1317, file: !1263, line: 180, baseType: !25, size: 32)
!1320 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1317, file: !1263, line: 181, baseType: !25, size: 32, offset: 32)
!1321 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1317, file: !1263, line: 182, baseType: !25, size: 32, offset: 64)
!1322 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1317, file: !1263, line: 183, baseType: !25, size: 32, offset: 96)
!1323 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1317, file: !1263, line: 184, baseType: !25, size: 32, offset: 128)
!1324 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1317, file: !1263, line: 185, baseType: !25, size: 32, offset: 160)
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1317, file: !1263, line: 186, baseType: !25, size: 32, offset: 192)
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1317, file: !1263, line: 187, baseType: !25, size: 32, offset: 224)
!1327 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1317, file: !1263, line: 188, baseType: !25, size: 32, offset: 256)
!1328 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1310, file: !1263, line: 205, baseType: !1329, size: 1152, offset: 352)
!1329 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1263, line: 198, baseType: !1330)
!1330 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1263, line: 192, size: 1152, elements: !1331)
!1331 = !{!1332, !1333, !1334, !1335, !1336}
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1330, file: !1263, line: 193, baseType: !25, size: 32)
!1333 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1330, file: !1263, line: 194, baseType: !24, size: 64, offset: 32)
!1334 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1330, file: !1263, line: 195, baseType: !24, size: 64, offset: 96)
!1335 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1330, file: !1263, line: 196, baseType: !25, size: 32, offset: 160)
!1336 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1330, file: !1263, line: 197, baseType: !1337, size: 960, offset: 192)
!1337 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 960, elements: !1338)
!1338 = !{!1339}
!1339 = !DISubrange(count: 120)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1310, file: !1263, line: 206, baseType: !25, size: 32, offset: 1504)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1310, file: !1263, line: 207, baseType: !1342, size: 9984, offset: 1536)
!1342 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1343, size: 9984, elements: !27)
!1343 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1263, line: 176, baseType: !1344)
!1344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1263, line: 162, size: 4992, elements: !1345)
!1345 = !{!1346, !1347, !1374, !1375, !1376, !1377, !1378, !1379, !1380, !1388, !1395, !1396, !1397}
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1344, file: !1263, line: 163, baseType: !25, size: 32)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1344, file: !1263, line: 164, baseType: !1348, size: 4000, offset: 32)
!1348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1349, size: 4000, elements: !116)
!1349 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1263, line: 147, baseType: !1350)
!1350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1263, line: 132, size: 800, elements: !1351)
!1351 = !{!1352, !1353, !1354, !1355, !1356, !1357, !1367, !1369, !1370, !1371, !1372}
!1352 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1350, file: !1263, line: 133, baseType: !25, size: 32)
!1353 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1350, file: !1263, line: 134, baseType: !25, size: 32, offset: 32)
!1354 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1350, file: !1263, line: 135, baseType: !25, size: 32, offset: 64)
!1355 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1350, file: !1263, line: 136, baseType: !25, size: 32, offset: 96)
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1350, file: !1263, line: 137, baseType: !21, size: 32, offset: 128)
!1357 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1350, file: !1263, line: 138, baseType: !1358, size: 128, offset: 160)
!1358 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1263, line: 129, baseType: !1359)
!1359 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1263, line: 127, size: 128, elements: !1360)
!1360 = !{!1361}
!1361 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1359, file: !1263, line: 128, baseType: !1362, size: 128)
!1362 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1363, size: 128, elements: !1365)
!1363 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !18, line: 16, baseType: !1364)
!1364 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1365 = !{!1366}
!1366 = !DISubrange(count: 8)
!1367 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1350, file: !1263, line: 139, baseType: !1368, size: 256, offset: 288)
!1368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 256, elements: !1365)
!1369 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1350, file: !1263, line: 141, baseType: !25, size: 32, offset: 544)
!1370 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1350, file: !1263, line: 143, baseType: !713, size: 128, offset: 576)
!1371 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1350, file: !1263, line: 144, baseType: !729, size: 32, offset: 704)
!1372 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1350, file: !1263, line: 146, baseType: !1373, size: 64, offset: 736)
!1373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !729, size: 64, elements: !27)
!1374 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1344, file: !1263, line: 165, baseType: !25, size: 32, offset: 4032)
!1375 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1344, file: !1263, line: 166, baseType: !25, size: 32, offset: 4064)
!1376 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1344, file: !1263, line: 167, baseType: !25, size: 32, offset: 4096)
!1377 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1344, file: !1263, line: 168, baseType: !25, size: 32, offset: 4128)
!1378 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1344, file: !1263, line: 169, baseType: !25, size: 32, offset: 4160)
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1344, file: !1263, line: 170, baseType: !25, size: 32, offset: 4192)
!1380 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1344, file: !1263, line: 171, baseType: !1381, size: 512, offset: 4224)
!1381 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1263, line: 159, baseType: !1382)
!1382 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1263, line: 157, size: 512, elements: !1383)
!1383 = !{!1384}
!1384 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1382, file: !1263, line: 158, baseType: !1385, size: 512)
!1385 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1386, size: 512, elements: !1365)
!1386 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !18, line: 20, baseType: !1387)
!1387 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1388 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1344, file: !1263, line: 172, baseType: !1389, size: 96, offset: 4736)
!1389 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1263, line: 154, baseType: !1390)
!1390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1263, line: 150, size: 96, elements: !1391)
!1391 = !{!1392, !1393, !1394}
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1390, file: !1263, line: 151, baseType: !25, size: 32)
!1393 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1390, file: !1263, line: 152, baseType: !25, size: 32, offset: 32)
!1394 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1390, file: !1263, line: 153, baseType: !25, size: 32, offset: 64)
!1395 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1344, file: !1263, line: 173, baseType: !1389, size: 96, offset: 4832)
!1396 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1344, file: !1263, line: 174, baseType: !25, size: 32, offset: 4928)
!1397 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1344, file: !1263, line: 175, baseType: !25, size: 32, offset: 4960)
!1398 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1310, file: !1263, line: 208, baseType: !25, size: 32, offset: 11520)
!1399 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1310, file: !1263, line: 209, baseType: !25, size: 32, offset: 11552)
!1400 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1306, file: !1263, line: 254, baseType: !1401, size: 40064, offset: 11584)
!1401 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1263, line: 217, baseType: !1402)
!1402 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1263, line: 213, size: 40064, elements: !1403)
!1403 = !{!1404, !1405, !1406}
!1404 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1402, file: !1263, line: 214, baseType: !25, size: 32)
!1405 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1402, file: !1263, line: 215, baseType: !25, size: 32, offset: 32)
!1406 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1402, file: !1263, line: 216, baseType: !1407, size: 40000, offset: 64)
!1407 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1349, size: 40000, elements: !1408)
!1408 = !{!1409}
!1409 = !DISubrange(count: 50)
!1410 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1306, file: !1263, line: 255, baseType: !1411, size: 576, offset: 51648)
!1411 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1263, line: 233, baseType: !1412)
!1412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1263, line: 221, size: 576, elements: !1413)
!1413 = !{!1414, !1415, !1416, !1417, !1418, !1419, !1420, !1421, !1422, !1424, !1435}
!1414 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1412, file: !1263, line: 222, baseType: !25, size: 32)
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1412, file: !1263, line: 223, baseType: !25, size: 32, offset: 32)
!1416 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1412, file: !1263, line: 224, baseType: !25, size: 32, offset: 64)
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1412, file: !1263, line: 225, baseType: !25, size: 32, offset: 96)
!1418 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1412, file: !1263, line: 226, baseType: !1386, size: 64, offset: 128)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1412, file: !1263, line: 227, baseType: !25, size: 32, offset: 192)
!1420 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1412, file: !1263, line: 228, baseType: !24, size: 64, offset: 224)
!1421 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1412, file: !1263, line: 229, baseType: !24, size: 64, offset: 288)
!1422 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1412, file: !1263, line: 230, baseType: !1423, size: 64, offset: 352)
!1423 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !27)
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1412, file: !1263, line: 231, baseType: !1425, size: 128, offset: 416)
!1425 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1263, line: 124, baseType: !1426)
!1426 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1263, line: 116, size: 128, elements: !1427)
!1427 = !{!1428, !1429, !1430, !1431, !1432, !1433, !1434}
!1428 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1426, file: !1263, line: 117, baseType: !17, size: 32)
!1429 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1426, file: !1263, line: 118, baseType: !42, size: 16, offset: 32)
!1430 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1426, file: !1263, line: 119, baseType: !42, size: 16, offset: 48)
!1431 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1426, file: !1263, line: 120, baseType: !42, size: 16, offset: 64)
!1432 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1426, file: !1263, line: 121, baseType: !42, size: 16, offset: 80)
!1433 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1426, file: !1263, line: 122, baseType: !42, size: 16, offset: 96)
!1434 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1426, file: !1263, line: 123, baseType: !42, size: 16, offset: 112)
!1435 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1412, file: !1263, line: 232, baseType: !25, size: 32, offset: 544)
!1436 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1306, file: !1263, line: 256, baseType: !1437, size: 896, offset: 52224)
!1437 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1263, line: 249, baseType: !1438)
!1438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1263, line: 243, size: 896, elements: !1439)
!1439 = !{!1440, !1441, !1442, !1451, !1452}
!1440 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1438, file: !1263, line: 244, baseType: !25, size: 32)
!1441 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1438, file: !1263, line: 245, baseType: !25, size: 32, offset: 32)
!1442 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1438, file: !1263, line: 246, baseType: !1443, size: 768, offset: 64)
!1443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1444, size: 768, elements: !27)
!1444 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1263, line: 240, baseType: !1445)
!1445 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1263, line: 236, size: 384, elements: !1446)
!1446 = !{!1447, !1449, !1450}
!1447 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1445, file: !1263, line: 237, baseType: !1448, size: 128)
!1448 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1386, size: 128, elements: !27)
!1449 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1445, file: !1263, line: 238, baseType: !1448, size: 128, offset: 128)
!1450 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1445, file: !1263, line: 239, baseType: !1448, size: 128, offset: 256)
!1451 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1438, file: !1263, line: 247, baseType: !25, size: 32, offset: 832)
!1452 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1438, file: !1263, line: 248, baseType: !25, size: 32, offset: 864)
!1453 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1306, file: !1263, line: 257, baseType: !1386, size: 64, offset: 53120)
!1454 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1306, file: !1263, line: 258, baseType: !25, size: 32, offset: 53184)
!1455 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1306, file: !1263, line: 259, baseType: !25, size: 32, offset: 53216)
!1456 = !DISubprogram(name: "BtlSide_IsComboHitNew", scope: !93, file: !93, line: 53, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubprogram(name: "BtlCtrl_GetClashCount", scope: !93, file: !93, line: 54, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1458 = !DISubprogram(name: "HudCombo_SetHits", scope: !93, file: !93, line: 118, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1459 = !DISubprogram(name: "BtlSide_GetComboHits", scope: !93, file: !93, line: 55, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubprogram(name: "BtlCtrl_GetOppUnkD50", scope: !93, file: !93, line: 56, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1461 = !DISubprogram(name: "BtlSide_GetComboDamage", scope: !93, file: !93, line: 57, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1462 = !DISubprogram(name: "HudCombo_SetDamage", scope: !93, file: !93, line: 119, type: !1289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubprogram(name: "HudGauge_ShakeHp", scope: !93, file: !93, line: 94, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1464 = !DISubroutineType(types: !1465)
!1465 = !{null, !25, !1363, !1363}
!1466 = !DISubprogram(name: "BtlSide_IsComboShown", scope: !93, file: !93, line: 58, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubprogram(name: "BtlCtrl_GetFlagDEtoE2", scope: !93, file: !93, line: 59, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = !DISubprogram(name: "Port_HudComboSetTechnique", scope: !93, file: !93, line: 121, type: !1289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1469 = !DISubprogram(name: "BtlCtrl_IsFlag6Raised", scope: !93, file: !93, line: 60, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1470 = !DISubprogram(name: "HudCombo_SetMessage", scope: !93, file: !93, line: 125, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1471 = !DISubprogram(name: "HudGauge_ShakeKi", scope: !93, file: !93, line: 95, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = !DISubprogram(name: "BtlCtrl_TestFlag71", scope: !93, file: !93, line: 61, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1473 = !DISubprogram(name: "BtlCtrl_IsFlag5RaisedInFight", scope: !93, file: !93, line: 62, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1474 = !DISubprogram(name: "BtlCtrl_TestFlagE3", scope: !93, file: !93, line: 63, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = !DISubprogram(name: "BtlCtrl_IsFlag9CRaised", scope: !93, file: !93, line: 64, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1476 = !DISubprogram(name: "HudPrompt_SetActionHint", scope: !93, file: !93, line: 136, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1477 = !DISubprogram(name: "BtlCtrl_GetChangePrompt", scope: !93, file: !93, line: 65, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1478 = !DISubroutineType(types: !1479)
!1479 = !{!25, !25, !720, !720, !720}
!1480 = !DISubprogram(name: "HudPrompt_SetButton", scope: !93, file: !93, line: 134, type: !1289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1481 = !DISubprogram(name: "BtlChar_FindBySide", scope: !93, file: !93, line: 139, type: !1296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1482 = !DISubprogram(name: "BtlChar_TestFlag", scope: !93, file: !93, line: 503, type: !1483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{!25, !632, !25}
!1485 = !DISubprogram(name: "BtlCtrl_TestFlagE6Pad1", scope: !93, file: !93, line: 66, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubprogram(name: "BtlCtrl_TestFlagE6Pad", scope: !93, file: !93, line: 67, type: !1487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!25, !25, !720}
!1489 = !DISubprogram(name: "HudPrompt_ClearButton", scope: !93, file: !93, line: 170, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1490 = !DISubprogram(name: "BtlCtrl_IsFlag9ERaised", scope: !93, file: !93, line: 68, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1491 = !DISubprogram(name: "HudPrompt_AcceptCommand", scope: !93, file: !93, line: 169, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1492 = !DISubprogram(name: "BtlCtrl_GetTechPromptPad1", scope: !93, file: !93, line: 69, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1493 = !DISubprogram(name: "Port_HudPromptSetCommand", scope: !93, file: !93, line: 161, type: !1494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{null, !25, !25, !25, !720, !720, !25}
!1496 = !DISubprogram(name: "BtlCtrl_GetSwitchPrompt", scope: !93, file: !93, line: 70, type: !1497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{!25, !25, !720, !720, !720, !720, !720}
!1499 = !DISubprogram(name: "HudPrompt_ClearCommand", scope: !93, file: !93, line: 168, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1500 = !DISubprogram(name: "BtlCtrl_TestFlagE4", scope: !93, file: !93, line: 71, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1501 = !DISubprogram(name: "HudTeam_StartFlipNext", scope: !13, file: !13, line: 201, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1502 = !DISubprogram(name: "BtlCtrl_TestFlagE5", scope: !93, file: !93, line: 72, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1503 = !DISubprogram(name: "HudTeam_StartFlipPrev", scope: !13, file: !13, line: 202, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1504 = !DISubprogram(name: "BtlSide_CountAlive", scope: !93, file: !93, line: 73, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1505 = !DISubprogram(name: "HudTeam_SetReserveCount", scope: !13, file: !13, line: 197, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubprogram(name: "BtlSide_GetSwitchGauge", scope: !93, file: !93, line: 74, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubprogram(name: "HudTeam_SetSwitchGauge", scope: !13, file: !13, line: 195, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1508 = !DISubprogram(name: "BtlSide_GetSwitchTargetHp", scope: !93, file: !93, line: 75, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1509 = !DISubprogram(name: "HudTeam_SetTargetHp", scope: !13, file: !13, line: 193, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1510 = !DISubprogram(name: "BtlSide_GetSwitchTargetHpMax", scope: !93, file: !93, line: 76, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1511 = !DISubprogram(name: "HudTeam_SetTargetHpMax", scope: !13, file: !13, line: 194, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1512 = !DISubprogram(name: "BtlSide_GetSwitchTarget", scope: !93, file: !93, line: 77, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1513 = !DISubprogram(name: "HudTeam_SetTarget", scope: !13, file: !13, line: 196, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1514 = !DISubprogram(name: "BtlCtrl_IsSwitching", scope: !93, file: !93, line: 78, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1515 = !DISubprogram(name: "HudGauge_SetSwitching", scope: !93, file: !93, line: 98, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1516 = !DISubprogram(name: "HudTeam_SetSwitching", scope: !13, file: !13, line: 200, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1517 = !DISubprogram(name: "BtlCtrl_TestProgressFrameBit", scope: !93, file: !93, line: 79, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1518 = !DISubprogram(name: "HudNotice_Show", scope: !93, file: !93, line: 112, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1519 = distinct !DISubprogram(name: "Port_HudComboFeed", scope: !93, file: !93, line: 606, type: !1277, scopeLine: 606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1520, keyInstructions: true)
!1520 = !{!1521, !1522, !1523, !1524, !1525, !1531}
!1521 = !DILocalVariable(name: "side", arg: 1, scope: !1519, file: !93, line: 606, type: !25)
!1522 = !DILocalVariable(name: "who", arg: 2, scope: !1519, file: !93, line: 606, type: !25)
!1523 = !DILocalVariable(name: "isNew", scope: !1519, file: !93, line: 607, type: !25)
!1524 = !DILocalVariable(name: "v", scope: !1519, file: !93, line: 607, type: !25)
!1525 = !DILocalVariable(name: "__r2l49", scope: !1526, file: !93, line: 613, type: !25)
!1526 = distinct !DILexicalBlock(scope: !1527, file: !93, line: 613, column: 14)
!1527 = distinct !DILexicalBlock(scope: !1528, file: !93, line: 611, column: 25)
!1528 = distinct !DILexicalBlock(scope: !1529, file: !93, line: 611, column: 13)
!1529 = distinct !DILexicalBlock(scope: !1530, file: !93, line: 609, column: 45)
!1530 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 609, column: 9)
!1531 = !DILocalVariable(name: "__r2l50", scope: !1526, file: !93, line: 613, type: !25)
!1532 = !DILocation(line: 0, scope: !1519)
!1533 = !DILocation(line: 609, column: 11, scope: !1530)
!1534 = !DILocation(line: 609, column: 29, scope: !1530)
!1535 = !DILocation(line: 609, column: 35, scope: !1530)
!1536 = !DILocation(line: 609, column: 35, scope: !1530, atomGroup: 1, atomRank: 2)
!1537 = !DILocation(line: 609, column: 9, scope: !1530, atomGroup: 1, atomRank: 1)
!1538 = !DILocation(line: 610, column: 17, scope: !1529, atomGroup: 2, atomRank: 2)
!1539 = !DILocation(line: 611, column: 19, scope: !1528, atomGroup: 3, atomRank: 2)
!1540 = !DILocation(line: 611, column: 19, scope: !1528, atomGroup: 3, atomRank: 1)
!1541 = !DILocation(line: 612, column: 17, scope: !1527, atomGroup: 4, atomRank: 2)
!1542 = !DILocation(line: 613, column: 41, scope: !1526, atomGroup: 6, atomRank: 2)
!1543 = !DILocation(line: 613, column: 39, scope: !1526, atomGroup: 6, atomRank: 1)
!1544 = !DILocation(line: 613, column: 52, scope: !1526)
!1545 = !DILocation(line: 613, column: 39, scope: !1526)
!1546 = !DILocation(line: 613, column: 39, scope: !1526, atomGroup: 5, atomRank: 2)
!1547 = !DILocation(line: 0, scope: !1526)
!1548 = !DILocation(line: 613, column: 110, scope: !1526)
!1549 = !DILocation(line: 614, column: 9, scope: !1527)
!1550 = !DILocation(line: 615, column: 13, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1529, file: !93, line: 615, column: 13)
!1552 = !DILocation(line: 615, column: 13, scope: !1551, atomGroup: 8, atomRank: 2)
!1553 = !DILocation(line: 615, column: 13, scope: !1551, atomGroup: 8, atomRank: 1)
!1554 = !DILocation(line: 616, column: 17, scope: !1555, atomGroup: 9, atomRank: 2)
!1555 = distinct !DILexicalBlock(scope: !1551, file: !93, line: 615, column: 40)
!1556 = !DILocation(line: 617, column: 19, scope: !1557, atomGroup: 10, atomRank: 2)
!1557 = distinct !DILexicalBlock(scope: !1555, file: !93, line: 617, column: 17)
!1558 = !DILocation(line: 617, column: 19, scope: !1557, atomGroup: 10, atomRank: 1)
!1559 = !DILocation(line: 618, column: 17, scope: !1560)
!1560 = distinct !DILexicalBlock(scope: !1557, file: !93, line: 617, column: 25)
!1561 = !DILocation(line: 619, column: 13, scope: !1560)
!1562 = !DILocation(line: 621, column: 14, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1529, file: !93, line: 621, column: 13)
!1564 = !DILocation(line: 621, column: 14, scope: !1563, atomGroup: 11, atomRank: 2)
!1565 = !DILocation(line: 621, column: 13, scope: !1563, atomGroup: 11, atomRank: 1)
!1566 = !DILocation(line: 622, column: 13, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1563, file: !93, line: 621, column: 41)
!1568 = !DILocation(line: 623, column: 13, scope: !1567)
!1569 = !DILocation(line: 624, column: 9, scope: !1567)
!1570 = !DILocation(line: 626, column: 9, scope: !1519, atomGroup: 12, atomRank: 2)
!1571 = !DILocation(line: 627, column: 11, scope: !1572, atomGroup: 13, atomRank: 2)
!1572 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 627, column: 9)
!1573 = !DILocation(line: 627, column: 11, scope: !1572, atomGroup: 13, atomRank: 1)
!1574 = !DILocation(line: 628, column: 9, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1572, file: !93, line: 627, column: 17)
!1576 = !DILocation(line: 629, column: 5, scope: !1575)
!1577 = !DILocation(line: 630, column: 9, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 630, column: 9)
!1579 = !DILocation(line: 630, column: 9, scope: !1578, atomGroup: 14, atomRank: 2)
!1580 = !DILocation(line: 630, column: 9, scope: !1578, atomGroup: 14, atomRank: 1)
!1581 = !DILocation(line: 631, column: 9, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1578, file: !93, line: 630, column: 37)
!1583 = !DILocation(line: 632, column: 5, scope: !1582)
!1584 = !DILocation(line: 633, column: 9, scope: !1585)
!1585 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 633, column: 9)
!1586 = !DILocation(line: 633, column: 9, scope: !1585, atomGroup: 15, atomRank: 2)
!1587 = !DILocation(line: 633, column: 9, scope: !1585, atomGroup: 15, atomRank: 1)
!1588 = !DILocation(line: 634, column: 9, scope: !1589)
!1589 = distinct !DILexicalBlock(scope: !1585, file: !93, line: 633, column: 34)
!1590 = !DILocation(line: 635, column: 5, scope: !1589)
!1591 = !DILocation(line: 636, column: 9, scope: !1592)
!1592 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 636, column: 9)
!1593 = !DILocation(line: 636, column: 9, scope: !1592, atomGroup: 16, atomRank: 2)
!1594 = !DILocation(line: 636, column: 9, scope: !1592, atomGroup: 16, atomRank: 1)
!1595 = !DILocation(line: 637, column: 9, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1592, file: !93, line: 636, column: 44)
!1597 = !DILocation(line: 638, column: 5, scope: !1596)
!1598 = !DILocation(line: 639, column: 9, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 639, column: 9)
!1600 = !DILocation(line: 639, column: 9, scope: !1599, atomGroup: 17, atomRank: 2)
!1601 = !DILocation(line: 639, column: 9, scope: !1599, atomGroup: 17, atomRank: 1)
!1602 = !DILocation(line: 640, column: 9, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1599, file: !93, line: 639, column: 34)
!1604 = !DILocation(line: 641, column: 5, scope: !1603)
!1605 = !DILocation(line: 642, column: 9, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1519, file: !93, line: 642, column: 9)
!1607 = !DILocation(line: 642, column: 9, scope: !1606, atomGroup: 18, atomRank: 2)
!1608 = !DILocation(line: 642, column: 9, scope: !1606, atomGroup: 18, atomRank: 1)
!1609 = !DILocation(line: 643, column: 9, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1606, file: !93, line: 642, column: 38)
!1611 = !DILocation(line: 644, column: 5, scope: !1610)
!1612 = !DILocation(line: 645, column: 1, scope: !1519, atomGroup: 19, atomRank: 1)
!1613 = distinct !DISubprogram(name: "Hud_Reset", scope: !93, file: !93, line: 648, type: !140, scopeLine: 648, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1614 = !DILocation(line: 649, column: 5, scope: !1613)
!1615 = !DILocation(line: 651, column: 5, scope: !1613)
!1616 = !DILocation(line: 652, column: 5, scope: !1613)
!1617 = !DILocation(line: 654, column: 5, scope: !1613)
!1618 = !DILocation(line: 655, column: 5, scope: !1613)
!1619 = !DILocation(line: 656, column: 5, scope: !1613)
!1620 = !DILocation(line: 657, column: 5, scope: !1613)
!1621 = !DILocation(line: 658, column: 5, scope: !1613)
!1622 = !DILocation(line: 0, scope: !451, inlinedAt: !1623)
!1623 = distinct !DILocation(line: 659, column: 5, scope: !1613)
!1624 = !DILocation(line: 277, column: 5, scope: !451, inlinedAt: !1623)
!1625 = !DILocation(line: 277, column: 11, scope: !451, inlinedAt: !1623)
!1626 = !DILocation(line: 277, column: 22, scope: !451, inlinedAt: !1623)
!1627 = !DILocation(line: 277, column: 22, scope: !451, inlinedAt: !1623, atomGroup: 1, atomRank: 1)
!1628 = !DILocation(line: 278, column: 5, scope: !451, inlinedAt: !1623)
!1629 = !DILocation(line: 278, column: 11, scope: !451, inlinedAt: !1623)
!1630 = !DILocation(line: 278, column: 21, scope: !451, inlinedAt: !1623)
!1631 = !DILocation(line: 278, column: 21, scope: !451, inlinedAt: !1623, atomGroup: 2, atomRank: 1)
!1632 = !DILocation(line: 279, column: 5, scope: !451, inlinedAt: !1623)
!1633 = !DILocation(line: 279, column: 11, scope: !451, inlinedAt: !1623)
!1634 = !DILocation(line: 279, column: 22, scope: !451, inlinedAt: !1623)
!1635 = !DILocation(line: 279, column: 22, scope: !451, inlinedAt: !1623, atomGroup: 3, atomRank: 1)
!1636 = !DILocation(line: 280, column: 5, scope: !451, inlinedAt: !1623)
!1637 = !DILocation(line: 280, column: 11, scope: !451, inlinedAt: !1623)
!1638 = !DILocation(line: 280, column: 21, scope: !451, inlinedAt: !1623)
!1639 = !DILocation(line: 280, column: 21, scope: !451, inlinedAt: !1623, atomGroup: 4, atomRank: 1)
!1640 = !DILocation(line: 281, column: 5, scope: !451, inlinedAt: !1623)
!1641 = !DILocation(line: 281, column: 11, scope: !451, inlinedAt: !1623)
!1642 = !DILocation(line: 281, column: 22, scope: !451, inlinedAt: !1623)
!1643 = !DILocation(line: 281, column: 22, scope: !451, inlinedAt: !1623, atomGroup: 5, atomRank: 1)
!1644 = !DILocation(line: 660, column: 1, scope: !1613, atomGroup: 1, atomRank: 1)
!1645 = !DISubprogram(name: "HudGauge_Reset", scope: !93, file: !93, line: 84, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1646 = !DISubprogram(name: "HudGauge_ResetExtras", scope: !93, file: !93, line: 154, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1647 = !DISubprogram(name: "HudCombo_ResetParts", scope: !93, file: !93, line: 158, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubprogram(name: "HudTeam_Reset", scope: !13, file: !13, line: 205, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = !DISubprogram(name: "HudCombo_Reset", scope: !93, file: !93, line: 116, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1650 = !DISubprogram(name: "HudNotice_Reset", scope: !93, file: !93, line: 110, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubprogram(name: "HudTimer_Reset", scope: !93, file: !93, line: 102, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1652 = !DISubprogram(name: "HudPrompt_Reset", scope: !93, file: !93, line: 132, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1653 = distinct !DISubprogram(name: "Hud_SlideOut", scope: !93, file: !93, line: 663, type: !1654, scopeLine: 663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1656, keyInstructions: true)
!1654 = !DISubroutineType(types: !1655)
!1655 = !{null, !21}
!1656 = !{!1657}
!1657 = !DILocalVariable(name: "seconds", arg: 1, scope: !1653, file: !93, line: 663, type: !21)
!1658 = !DILocation(line: 0, scope: !1653)
!1659 = !DILocation(line: 664, column: 5, scope: !1653)
!1660 = !DILocation(line: 665, column: 5, scope: !1653)
!1661 = !DILocation(line: 666, column: 5, scope: !1653)
!1662 = !DILocation(line: 667, column: 5, scope: !1653)
!1663 = !DILocation(line: 668, column: 5, scope: !1653)
!1664 = !DILocation(line: 669, column: 1, scope: !1653, atomGroup: 1, atomRank: 1)
!1665 = !DISubprogram(name: "HudGauge_SlideOut", scope: !93, file: !93, line: 96, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1666 = !DISubprogram(name: "HudTeam_SlideOut", scope: !13, file: !13, line: 198, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1667 = !DISubprogram(name: "HudTimer_SlideOut", scope: !93, file: !93, line: 105, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1668 = !DISubprogram(name: "HudPrompt_SlideOut", scope: !93, file: !93, line: 171, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1669 = !DISubprogram(name: "HudCombo_SlideOut", scope: !93, file: !93, line: 126, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1670 = distinct !DISubprogram(name: "Hud_SlideIn", scope: !93, file: !93, line: 672, type: !1654, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1671, keyInstructions: true)
!1671 = !{!1672}
!1672 = !DILocalVariable(name: "seconds", arg: 1, scope: !1670, file: !93, line: 672, type: !21)
!1673 = !DILocation(line: 0, scope: !1670)
!1674 = !DILocation(line: 673, column: 5, scope: !1670)
!1675 = !DILocation(line: 674, column: 5, scope: !1670)
!1676 = !DILocation(line: 675, column: 5, scope: !1670)
!1677 = !DILocation(line: 676, column: 5, scope: !1670)
!1678 = !DILocation(line: 677, column: 5, scope: !1670)
!1679 = !DILocation(line: 678, column: 1, scope: !1670, atomGroup: 1, atomRank: 1)
!1680 = !DISubprogram(name: "HudGauge_SlideIn", scope: !93, file: !93, line: 97, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1681 = !DISubprogram(name: "HudTeam_SlideIn", scope: !13, file: !13, line: 199, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1682 = !DISubprogram(name: "HudTimer_SlideIn", scope: !93, file: !93, line: 106, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1683 = !DISubprogram(name: "HudPrompt_SlideIn", scope: !93, file: !93, line: 172, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1684 = !DISubprogram(name: "HudCombo_SlideIn", scope: !93, file: !93, line: 127, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1685 = distinct !DISubprogram(name: "Hud_Draw", scope: !93, file: !93, line: 683, type: !140, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1686 = !DILocation(line: 685, column: 46, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1685, file: !93, line: 685, column: 5)
!1688 = !DILocation(line: 687, column: 5, scope: !1685)
!1689 = !DILocation(line: 688, column: 5, scope: !1685)
!1690 = !DILocation(line: 689, column: 5, scope: !1685)
!1691 = !DILocation(line: 691, column: 5, scope: !1685)
!1692 = !DILocation(line: 696, column: 9, scope: !1693)
!1693 = distinct !DILexicalBlock(scope: !1685, file: !93, line: 696, column: 9)
!1694 = !DILocation(line: 696, column: 26, scope: !1693, atomGroup: 1, atomRank: 2)
!1695 = !DILocation(line: 696, column: 31, scope: !1693, atomGroup: 1, atomRank: 1)
!1696 = !DILocation(line: 696, column: 35, scope: !1693)
!1697 = !DILocation(line: 696, column: 35, scope: !1693, atomGroup: 2, atomRank: 2)
!1698 = !DILocation(line: 696, column: 31, scope: !1693, atomGroup: 2, atomRank: 1)
!1699 = !DILocation(line: 700, column: 24, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1693, file: !93, line: 696, column: 51)
!1701 = !DILocation(line: 700, column: 30, scope: !1700)
!1702 = !DILocation(line: 700, column: 9, scope: !1700)
!1703 = !DILocation(line: 701, column: 22, scope: !1700)
!1704 = !DILocation(line: 701, column: 28, scope: !1700)
!1705 = !DILocation(line: 701, column: 9, scope: !1700)
!1706 = !DILocation(line: 702, column: 5, scope: !1700)
!1707 = !DILocation(line: 702, column: 16, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1693, file: !93, line: 702, column: 16)
!1709 = !DILocation(line: 702, column: 16, scope: !1708, atomGroup: 3, atomRank: 2)
!1710 = !DILocation(line: 702, column: 16, scope: !1708, atomGroup: 3, atomRank: 1)
!1711 = !DILocation(line: 703, column: 17, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !1708, file: !93, line: 702, column: 36)
!1713 = !DILocation(line: 703, column: 23, scope: !1712)
!1714 = !DILocation(line: 703, column: 23, scope: !1712, atomGroup: 4, atomRank: 2)
!1715 = !DILocation(line: 703, column: 9, scope: !1712, atomGroup: 4, atomRank: 1)
!1716 = !DILocation(line: 705, column: 27, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 705, column: 21)
!1718 = distinct !DILexicalBlock(scope: !1712, file: !93, line: 703, column: 35)
!1719 = !DILocation(line: 705, column: 33, scope: !1717)
!1720 = !DILocation(line: 705, column: 33, scope: !1717, atomGroup: 5, atomRank: 2)
!1721 = !DILocation(line: 705, column: 33, scope: !1717, atomGroup: 5, atomRank: 1)
!1722 = !DILocation(line: 707, column: 24, scope: !1723)
!1723 = distinct !DILexicalBlock(scope: !1724, file: !93, line: 707, column: 24)
!1724 = distinct !DILexicalBlock(scope: !1717, file: !93, line: 705, column: 41)
!1725 = !DILocation(line: 707, column: 42, scope: !1723, atomGroup: 6, atomRank: 2)
!1726 = !DILocation(line: 707, column: 46, scope: !1723, atomGroup: 6, atomRank: 1)
!1727 = !DILocation(line: 707, column: 49, scope: !1723)
!1728 = !DILocation(line: 707, column: 80, scope: !1723, atomGroup: 7, atomRank: 2)
!1729 = !DILocation(line: 707, column: 46, scope: !1723, atomGroup: 7, atomRank: 1)
!1730 = !DILocation(line: 709, column: 21, scope: !1731)
!1731 = distinct !DILexicalBlock(scope: !1723, file: !93, line: 707, column: 85)
!1732 = !DILocation(line: 710, column: 36, scope: !1731)
!1733 = !DILocation(line: 710, column: 42, scope: !1731)
!1734 = !DILocation(line: 710, column: 21, scope: !1731)
!1735 = !DILocation(line: 711, column: 21, scope: !1731)
!1736 = !DILocation(line: 712, column: 36, scope: !1731)
!1737 = !DILocation(line: 712, column: 42, scope: !1731)
!1738 = !DILocation(line: 712, column: 21, scope: !1731)
!1739 = !DILocation(line: 714, column: 21, scope: !1731)
!1740 = !DILocation(line: 717, column: 21, scope: !1741)
!1741 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 717, column: 21)
!1742 = !DILocation(line: 717, column: 27, scope: !1741)
!1743 = !DILocation(line: 717, column: 33, scope: !1741)
!1744 = !DILocation(line: 717, column: 33, scope: !1741, atomGroup: 8, atomRank: 2)
!1745 = !DILocation(line: 717, column: 33, scope: !1741, atomGroup: 8, atomRank: 1)
!1746 = !DILocation(line: 718, column: 21, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1741, file: !93, line: 717, column: 41)
!1748 = !DILocation(line: 719, column: 21, scope: !1747)
!1749 = !DILocation(line: 720, column: 36, scope: !1747)
!1750 = !DILocation(line: 720, column: 42, scope: !1747)
!1751 = !DILocation(line: 720, column: 21, scope: !1747)
!1752 = !DILocation(line: 721, column: 21, scope: !1747)
!1753 = !DILocation(line: 722, column: 21, scope: !1747)
!1754 = !DILocation(line: 723, column: 36, scope: !1747)
!1755 = !DILocation(line: 723, column: 42, scope: !1747)
!1756 = !DILocation(line: 723, column: 21, scope: !1747)
!1757 = !DILocation(line: 724, column: 17, scope: !1747)
!1758 = !DILocation(line: 725, column: 21, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1741, file: !93, line: 724, column: 24)
!1760 = !DILocation(line: 727, column: 21, scope: !1761)
!1761 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 727, column: 21)
!1762 = !DILocation(line: 727, column: 27, scope: !1761)
!1763 = !DILocation(line: 727, column: 33, scope: !1761)
!1764 = !DILocation(line: 727, column: 33, scope: !1761, atomGroup: 9, atomRank: 2)
!1765 = !DILocation(line: 727, column: 33, scope: !1761, atomGroup: 9, atomRank: 1)
!1766 = !DILocation(line: 728, column: 42, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1761, file: !93, line: 727, column: 41)
!1768 = !DILocation(line: 728, column: 36, scope: !1767)
!1769 = !DILocation(line: 728, column: 21, scope: !1767)
!1770 = !DILocation(line: 730, column: 21, scope: !1771)
!1771 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 730, column: 21)
!1772 = !DILocation(line: 730, column: 27, scope: !1771)
!1773 = !DILocation(line: 729, column: 17, scope: !1767)
!1774 = !DILocation(line: 730, column: 33, scope: !1771)
!1775 = !DILocation(line: 730, column: 33, scope: !1771, atomGroup: 10, atomRank: 2)
!1776 = !DILocation(line: 730, column: 33, scope: !1771, atomGroup: 10, atomRank: 1)
!1777 = !DILocation(line: 731, column: 21, scope: !1778)
!1778 = distinct !DILexicalBlock(scope: !1771, file: !93, line: 730, column: 41)
!1779 = !DILocation(line: 732, column: 36, scope: !1778)
!1780 = !DILocation(line: 732, column: 42, scope: !1778)
!1781 = !DILocation(line: 732, column: 21, scope: !1778)
!1782 = !DILocation(line: 733, column: 25, scope: !1783)
!1783 = distinct !DILexicalBlock(scope: !1778, file: !93, line: 733, column: 25)
!1784 = !DILocation(line: 733, column: 25, scope: !1783, atomGroup: 11, atomRank: 2)
!1785 = !DILocation(line: 733, column: 25, scope: !1783, atomGroup: 11, atomRank: 1)
!1786 = !DILocation(line: 734, column: 25, scope: !1787)
!1787 = distinct !DILexicalBlock(scope: !1783, file: !93, line: 733, column: 49)
!1788 = !DILocation(line: 735, column: 40, scope: !1787)
!1789 = !DILocation(line: 735, column: 46, scope: !1787)
!1790 = !DILocation(line: 735, column: 25, scope: !1787)
!1791 = !DILocation(line: 736, column: 21, scope: !1787)
!1792 = !DILocation(line: 738, column: 21, scope: !1793)
!1793 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 738, column: 21)
!1794 = !DILocation(line: 738, column: 27, scope: !1793)
!1795 = !DILocation(line: 738, column: 33, scope: !1793)
!1796 = !DILocation(line: 738, column: 33, scope: !1793, atomGroup: 12, atomRank: 2)
!1797 = !DILocation(line: 738, column: 33, scope: !1793, atomGroup: 12, atomRank: 1)
!1798 = !DILocation(line: 739, column: 21, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1793, file: !93, line: 738, column: 41)
!1800 = !DILocation(line: 740, column: 36, scope: !1799)
!1801 = !DILocation(line: 740, column: 42, scope: !1799)
!1802 = !DILocation(line: 740, column: 21, scope: !1799)
!1803 = !DILocation(line: 741, column: 21, scope: !1799)
!1804 = !DILocation(line: 742, column: 36, scope: !1799)
!1805 = !DILocation(line: 742, column: 42, scope: !1799)
!1806 = !DILocation(line: 742, column: 21, scope: !1799)
!1807 = !DILocation(line: 744, column: 21, scope: !1808)
!1808 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 744, column: 21)
!1809 = !DILocation(line: 744, column: 27, scope: !1808)
!1810 = !DILocation(line: 743, column: 17, scope: !1799)
!1811 = !DILocation(line: 744, column: 33, scope: !1808)
!1812 = !DILocation(line: 744, column: 33, scope: !1808, atomGroup: 13, atomRank: 2)
!1813 = !DILocation(line: 744, column: 33, scope: !1808, atomGroup: 13, atomRank: 1)
!1814 = !DILocation(line: 745, column: 42, scope: !1815)
!1815 = distinct !DILexicalBlock(scope: !1808, file: !93, line: 744, column: 41)
!1816 = !DILocation(line: 745, column: 36, scope: !1815)
!1817 = !DILocation(line: 745, column: 21, scope: !1815)
!1818 = !DILocation(line: 747, column: 32, scope: !1718)
!1819 = !DILocation(line: 746, column: 17, scope: !1815)
!1820 = !DILocation(line: 747, column: 38, scope: !1718)
!1821 = !DILocation(line: 747, column: 17, scope: !1718)
!1822 = !DILocation(line: 748, column: 30, scope: !1718)
!1823 = !DILocation(line: 748, column: 36, scope: !1718)
!1824 = !DILocation(line: 748, column: 17, scope: !1718)
!1825 = !DILocation(line: 749, column: 17, scope: !1718, atomGroup: 14, atomRank: 1)
!1826 = !DILocation(line: 751, column: 27, scope: !1827)
!1827 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 751, column: 21)
!1828 = !DILocation(line: 751, column: 33, scope: !1827)
!1829 = !DILocation(line: 751, column: 33, scope: !1827, atomGroup: 15, atomRank: 2)
!1830 = !DILocation(line: 751, column: 33, scope: !1827, atomGroup: 15, atomRank: 1)
!1831 = !DILocation(line: 753, column: 24, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1833, file: !93, line: 753, column: 24)
!1833 = distinct !DILexicalBlock(scope: !1827, file: !93, line: 751, column: 41)
!1834 = !DILocation(line: 753, column: 42, scope: !1832, atomGroup: 16, atomRank: 2)
!1835 = !DILocation(line: 753, column: 46, scope: !1832, atomGroup: 16, atomRank: 1)
!1836 = !DILocation(line: 753, column: 49, scope: !1832)
!1837 = !DILocation(line: 753, column: 80, scope: !1832, atomGroup: 17, atomRank: 2)
!1838 = !DILocation(line: 753, column: 46, scope: !1832, atomGroup: 17, atomRank: 1)
!1839 = !DILocation(line: 755, column: 21, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1832, file: !93, line: 753, column: 85)
!1841 = !DILocation(line: 756, column: 36, scope: !1840)
!1842 = !DILocation(line: 756, column: 42, scope: !1840)
!1843 = !DILocation(line: 756, column: 21, scope: !1840)
!1844 = !DILocation(line: 757, column: 34, scope: !1840)
!1845 = !DILocation(line: 757, column: 40, scope: !1840)
!1846 = !DILocation(line: 757, column: 21, scope: !1840)
!1847 = !DILocation(line: 758, column: 21, scope: !1840)
!1848 = !DILocation(line: 759, column: 36, scope: !1840)
!1849 = !DILocation(line: 759, column: 42, scope: !1840)
!1850 = !DILocation(line: 759, column: 21, scope: !1840)
!1851 = !DILocation(line: 760, column: 34, scope: !1840)
!1852 = !DILocation(line: 760, column: 40, scope: !1840)
!1853 = !DILocation(line: 760, column: 21, scope: !1840)
!1854 = !DILocation(line: 762, column: 21, scope: !1840)
!1855 = !DILocation(line: 765, column: 21, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 765, column: 21)
!1857 = !DILocation(line: 765, column: 27, scope: !1856)
!1858 = !DILocation(line: 765, column: 33, scope: !1856)
!1859 = !DILocation(line: 765, column: 33, scope: !1856, atomGroup: 18, atomRank: 2)
!1860 = !DILocation(line: 765, column: 33, scope: !1856, atomGroup: 18, atomRank: 1)
!1861 = !DILocation(line: 767, column: 24, scope: !1862)
!1862 = distinct !DILexicalBlock(scope: !1863, file: !93, line: 767, column: 23)
!1863 = distinct !DILexicalBlock(scope: !1856, file: !93, line: 765, column: 41)
!1864 = !DILocation(line: 767, column: 24, scope: !1862, atomGroup: 19, atomRank: 2)
!1865 = !DILocation(line: 767, column: 40, scope: !1862, atomGroup: 19, atomRank: 1)
!1866 = !DILocation(line: 767, column: 43, scope: !1862)
!1867 = !DILocation(line: 767, column: 74, scope: !1862, atomGroup: 20, atomRank: 2)
!1868 = !DILocation(line: 767, column: 40, scope: !1862, atomGroup: 20, atomRank: 1)
!1869 = !DILocation(line: 769, column: 21, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1862, file: !93, line: 767, column: 79)
!1871 = !DILocation(line: 770, column: 21, scope: !1870)
!1872 = !DILocation(line: 771, column: 36, scope: !1870)
!1873 = !DILocation(line: 771, column: 42, scope: !1870)
!1874 = !DILocation(line: 771, column: 21, scope: !1870)
!1875 = !DILocation(line: 772, column: 34, scope: !1870)
!1876 = !DILocation(line: 772, column: 40, scope: !1870)
!1877 = !DILocation(line: 772, column: 21, scope: !1870)
!1878 = !DILocation(line: 773, column: 21, scope: !1870)
!1879 = !DILocation(line: 774, column: 21, scope: !1870)
!1880 = !DILocation(line: 775, column: 36, scope: !1870)
!1881 = !DILocation(line: 775, column: 42, scope: !1870)
!1882 = !DILocation(line: 775, column: 21, scope: !1870)
!1883 = !DILocation(line: 776, column: 34, scope: !1870)
!1884 = !DILocation(line: 776, column: 40, scope: !1870)
!1885 = !DILocation(line: 776, column: 21, scope: !1870)
!1886 = !DILocation(line: 778, column: 19, scope: !1870)
!1887 = !DILocation(line: 779, column: 21, scope: !1863)
!1888 = !DILocation(line: 781, column: 17, scope: !1863)
!1889 = !DILocation(line: 782, column: 21, scope: !1890)
!1890 = distinct !DILexicalBlock(scope: !1856, file: !93, line: 781, column: 24)
!1891 = !DILocation(line: 784, column: 21, scope: !1892)
!1892 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 784, column: 21)
!1893 = !DILocation(line: 784, column: 27, scope: !1892)
!1894 = !DILocation(line: 784, column: 33, scope: !1892)
!1895 = !DILocation(line: 784, column: 33, scope: !1892, atomGroup: 21, atomRank: 2)
!1896 = !DILocation(line: 784, column: 33, scope: !1892, atomGroup: 21, atomRank: 1)
!1897 = !DILocation(line: 785, column: 42, scope: !1898)
!1898 = distinct !DILexicalBlock(scope: !1892, file: !93, line: 784, column: 41)
!1899 = !DILocation(line: 785, column: 36, scope: !1898)
!1900 = !DILocation(line: 785, column: 21, scope: !1898)
!1901 = !DILocation(line: 786, column: 34, scope: !1898)
!1902 = !DILocation(line: 786, column: 40, scope: !1898)
!1903 = !DILocation(line: 786, column: 21, scope: !1898)
!1904 = !DILocation(line: 788, column: 21, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 788, column: 21)
!1906 = !DILocation(line: 788, column: 27, scope: !1905)
!1907 = !DILocation(line: 787, column: 17, scope: !1898)
!1908 = !DILocation(line: 788, column: 33, scope: !1905)
!1909 = !DILocation(line: 788, column: 33, scope: !1905, atomGroup: 22, atomRank: 2)
!1910 = !DILocation(line: 788, column: 33, scope: !1905, atomGroup: 22, atomRank: 1)
!1911 = !DILocation(line: 789, column: 21, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1905, file: !93, line: 788, column: 41)
!1913 = !DILocation(line: 790, column: 36, scope: !1912)
!1914 = !DILocation(line: 790, column: 42, scope: !1912)
!1915 = !DILocation(line: 790, column: 21, scope: !1912)
!1916 = !DILocation(line: 791, column: 34, scope: !1912)
!1917 = !DILocation(line: 791, column: 40, scope: !1912)
!1918 = !DILocation(line: 791, column: 21, scope: !1912)
!1919 = !DILocation(line: 792, column: 25, scope: !1920)
!1920 = distinct !DILexicalBlock(scope: !1912, file: !93, line: 792, column: 25)
!1921 = !DILocation(line: 792, column: 25, scope: !1920, atomGroup: 23, atomRank: 2)
!1922 = !DILocation(line: 792, column: 25, scope: !1920, atomGroup: 23, atomRank: 1)
!1923 = !DILocation(line: 793, column: 25, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1920, file: !93, line: 792, column: 49)
!1925 = !DILocation(line: 794, column: 40, scope: !1924)
!1926 = !DILocation(line: 794, column: 46, scope: !1924)
!1927 = !DILocation(line: 794, column: 25, scope: !1924)
!1928 = !DILocation(line: 795, column: 38, scope: !1924)
!1929 = !DILocation(line: 795, column: 44, scope: !1924)
!1930 = !DILocation(line: 795, column: 25, scope: !1924)
!1931 = !DILocation(line: 796, column: 21, scope: !1924)
!1932 = !DILocation(line: 797, column: 21, scope: !1912)
!1933 = !DILocation(line: 799, column: 21, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 799, column: 21)
!1935 = !DILocation(line: 799, column: 27, scope: !1934)
!1936 = !DILocation(line: 798, column: 17, scope: !1912)
!1937 = !DILocation(line: 799, column: 33, scope: !1934)
!1938 = !DILocation(line: 799, column: 33, scope: !1934, atomGroup: 24, atomRank: 2)
!1939 = !DILocation(line: 799, column: 33, scope: !1934, atomGroup: 24, atomRank: 1)
!1940 = !DILocation(line: 801, column: 25, scope: !1941)
!1941 = distinct !DILexicalBlock(scope: !1942, file: !93, line: 801, column: 25)
!1942 = distinct !DILexicalBlock(scope: !1934, file: !93, line: 799, column: 41)
!1943 = !DILocation(line: 801, column: 25, scope: !1941, atomGroup: 25, atomRank: 2)
!1944 = !DILocation(line: 801, column: 25, scope: !1941, atomGroup: 25, atomRank: 1)
!1945 = !DILocation(line: 802, column: 44, scope: !1946)
!1946 = distinct !DILexicalBlock(scope: !1941, file: !93, line: 801, column: 42)
!1947 = !DILocation(line: 802, column: 50, scope: !1946)
!1948 = !DILocation(line: 802, column: 25, scope: !1946)
!1949 = !DILocation(line: 803, column: 21, scope: !1946)
!1950 = !DILocation(line: 805, column: 21, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1941, file: !93, line: 803, column: 28)
!1952 = !DILocation(line: 806, column: 36, scope: !1951)
!1953 = !DILocation(line: 806, column: 42, scope: !1951)
!1954 = !DILocation(line: 806, column: 21, scope: !1951)
!1955 = !DILocation(line: 807, column: 34, scope: !1951)
!1956 = !DILocation(line: 807, column: 40, scope: !1951)
!1957 = !DILocation(line: 807, column: 21, scope: !1951)
!1958 = !DILocation(line: 808, column: 21, scope: !1951)
!1959 = !DILocation(line: 809, column: 36, scope: !1951)
!1960 = !DILocation(line: 809, column: 42, scope: !1951)
!1961 = !DILocation(line: 809, column: 21, scope: !1951)
!1962 = !DILocation(line: 810, column: 34, scope: !1951)
!1963 = !DILocation(line: 810, column: 40, scope: !1951)
!1964 = !DILocation(line: 810, column: 21, scope: !1951)
!1965 = !DILocation(line: 811, column: 21, scope: !1951)
!1966 = !DILocation(line: 816, column: 21, scope: !1967)
!1967 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 816, column: 21)
!1968 = !DILocation(line: 816, column: 27, scope: !1967)
!1969 = !DILocation(line: 816, column: 33, scope: !1967)
!1970 = !DILocation(line: 816, column: 33, scope: !1967, atomGroup: 26, atomRank: 2)
!1971 = !DILocation(line: 816, column: 33, scope: !1967, atomGroup: 26, atomRank: 1)
!1972 = !DILocation(line: 817, column: 42, scope: !1973)
!1973 = distinct !DILexicalBlock(scope: !1967, file: !93, line: 816, column: 41)
!1974 = !DILocation(line: 817, column: 36, scope: !1973)
!1975 = !DILocation(line: 817, column: 21, scope: !1973)
!1976 = !DILocation(line: 818, column: 34, scope: !1973)
!1977 = !DILocation(line: 818, column: 40, scope: !1973)
!1978 = !DILocation(line: 818, column: 21, scope: !1973)
!1979 = !DILocation(line: 820, column: 32, scope: !1718)
!1980 = !DILocation(line: 819, column: 17, scope: !1973)
!1981 = !DILocation(line: 820, column: 38, scope: !1718)
!1982 = !DILocation(line: 820, column: 17, scope: !1718)
!1983 = !DILocation(line: 821, column: 17, scope: !1718, atomGroup: 27, atomRank: 1)
!1984 = !DILocation(line: 823, column: 27, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 823, column: 21)
!1986 = !DILocation(line: 823, column: 33, scope: !1985)
!1987 = !DILocation(line: 823, column: 33, scope: !1985, atomGroup: 28, atomRank: 2)
!1988 = !DILocation(line: 823, column: 33, scope: !1985, atomGroup: 28, atomRank: 1)
!1989 = !DILocation(line: 825, column: 24, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1991, file: !93, line: 825, column: 24)
!1991 = distinct !DILexicalBlock(scope: !1985, file: !93, line: 823, column: 41)
!1992 = !DILocation(line: 825, column: 42, scope: !1990, atomGroup: 29, atomRank: 2)
!1993 = !DILocation(line: 825, column: 46, scope: !1990, atomGroup: 29, atomRank: 1)
!1994 = !DILocation(line: 825, column: 49, scope: !1990)
!1995 = !DILocation(line: 825, column: 80, scope: !1990, atomGroup: 30, atomRank: 2)
!1996 = !DILocation(line: 825, column: 46, scope: !1990, atomGroup: 30, atomRank: 1)
!1997 = !DILocation(line: 827, column: 21, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1990, file: !93, line: 825, column: 85)
!1999 = !DILocation(line: 828, column: 36, scope: !1998)
!2000 = !DILocation(line: 828, column: 42, scope: !1998)
!2001 = !DILocation(line: 828, column: 21, scope: !1998)
!2002 = !DILocation(line: 829, column: 21, scope: !1998)
!2003 = !DILocation(line: 830, column: 36, scope: !1998)
!2004 = !DILocation(line: 830, column: 42, scope: !1998)
!2005 = !DILocation(line: 830, column: 21, scope: !1998)
!2006 = !DILocation(line: 832, column: 21, scope: !1998)
!2007 = !DILocation(line: 835, column: 21, scope: !2008)
!2008 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 835, column: 21)
!2009 = !DILocation(line: 835, column: 27, scope: !2008)
!2010 = !DILocation(line: 835, column: 33, scope: !2008)
!2011 = !DILocation(line: 835, column: 33, scope: !2008, atomGroup: 31, atomRank: 2)
!2012 = !DILocation(line: 835, column: 33, scope: !2008, atomGroup: 31, atomRank: 1)
!2013 = !DILocation(line: 836, column: 21, scope: !2014)
!2014 = distinct !DILexicalBlock(scope: !2008, file: !93, line: 835, column: 41)
!2015 = !DILocation(line: 837, column: 21, scope: !2014)
!2016 = !DILocation(line: 838, column: 36, scope: !2014)
!2017 = !DILocation(line: 838, column: 42, scope: !2014)
!2018 = !DILocation(line: 838, column: 21, scope: !2014)
!2019 = !DILocation(line: 839, column: 21, scope: !2014)
!2020 = !DILocation(line: 840, column: 21, scope: !2014)
!2021 = !DILocation(line: 841, column: 36, scope: !2014)
!2022 = !DILocation(line: 841, column: 42, scope: !2014)
!2023 = !DILocation(line: 841, column: 21, scope: !2014)
!2024 = !DILocation(line: 842, column: 17, scope: !2014)
!2025 = !DILocation(line: 843, column: 21, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2008, file: !93, line: 842, column: 24)
!2027 = !DILocation(line: 845, column: 21, scope: !2028)
!2028 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 845, column: 21)
!2029 = !DILocation(line: 845, column: 27, scope: !2028)
!2030 = !DILocation(line: 845, column: 33, scope: !2028)
!2031 = !DILocation(line: 845, column: 33, scope: !2028, atomGroup: 32, atomRank: 2)
!2032 = !DILocation(line: 845, column: 33, scope: !2028, atomGroup: 32, atomRank: 1)
!2033 = !DILocation(line: 846, column: 42, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2028, file: !93, line: 845, column: 41)
!2035 = !DILocation(line: 846, column: 36, scope: !2034)
!2036 = !DILocation(line: 846, column: 21, scope: !2034)
!2037 = !DILocation(line: 848, column: 21, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 848, column: 21)
!2039 = !DILocation(line: 848, column: 27, scope: !2038)
!2040 = !DILocation(line: 847, column: 17, scope: !2034)
!2041 = !DILocation(line: 848, column: 33, scope: !2038)
!2042 = !DILocation(line: 848, column: 33, scope: !2038, atomGroup: 33, atomRank: 2)
!2043 = !DILocation(line: 848, column: 33, scope: !2038, atomGroup: 33, atomRank: 1)
!2044 = !DILocation(line: 849, column: 21, scope: !2045)
!2045 = distinct !DILexicalBlock(scope: !2038, file: !93, line: 848, column: 41)
!2046 = !DILocation(line: 850, column: 36, scope: !2045)
!2047 = !DILocation(line: 850, column: 42, scope: !2045)
!2048 = !DILocation(line: 850, column: 21, scope: !2045)
!2049 = !DILocation(line: 851, column: 25, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2045, file: !93, line: 851, column: 25)
!2051 = !DILocation(line: 851, column: 25, scope: !2050, atomGroup: 34, atomRank: 2)
!2052 = !DILocation(line: 851, column: 25, scope: !2050, atomGroup: 34, atomRank: 1)
!2053 = !DILocation(line: 852, column: 25, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2050, file: !93, line: 851, column: 49)
!2055 = !DILocation(line: 853, column: 40, scope: !2054)
!2056 = !DILocation(line: 853, column: 46, scope: !2054)
!2057 = !DILocation(line: 853, column: 25, scope: !2054)
!2058 = !DILocation(line: 854, column: 21, scope: !2054)
!2059 = !DILocation(line: 856, column: 21, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 856, column: 21)
!2061 = !DILocation(line: 856, column: 27, scope: !2060)
!2062 = !DILocation(line: 856, column: 33, scope: !2060)
!2063 = !DILocation(line: 856, column: 33, scope: !2060, atomGroup: 35, atomRank: 2)
!2064 = !DILocation(line: 856, column: 33, scope: !2060, atomGroup: 35, atomRank: 1)
!2065 = !DILocation(line: 857, column: 21, scope: !2066)
!2066 = distinct !DILexicalBlock(scope: !2060, file: !93, line: 856, column: 41)
!2067 = !DILocation(line: 858, column: 36, scope: !2066)
!2068 = !DILocation(line: 858, column: 42, scope: !2066)
!2069 = !DILocation(line: 858, column: 21, scope: !2066)
!2070 = !DILocation(line: 859, column: 21, scope: !2066)
!2071 = !DILocation(line: 860, column: 36, scope: !2066)
!2072 = !DILocation(line: 860, column: 42, scope: !2066)
!2073 = !DILocation(line: 860, column: 21, scope: !2066)
!2074 = !DILocation(line: 862, column: 21, scope: !2075)
!2075 = distinct !DILexicalBlock(scope: !1718, file: !93, line: 862, column: 21)
!2076 = !DILocation(line: 862, column: 27, scope: !2075)
!2077 = !DILocation(line: 861, column: 17, scope: !2066)
!2078 = !DILocation(line: 862, column: 33, scope: !2075)
!2079 = !DILocation(line: 862, column: 33, scope: !2075, atomGroup: 36, atomRank: 2)
!2080 = !DILocation(line: 862, column: 33, scope: !2075, atomGroup: 36, atomRank: 1)
!2081 = !DILocation(line: 863, column: 42, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !2075, file: !93, line: 862, column: 41)
!2083 = !DILocation(line: 863, column: 36, scope: !2082)
!2084 = !DILocation(line: 863, column: 21, scope: !2082)
!2085 = !DILocation(line: 865, column: 32, scope: !1718)
!2086 = !DILocation(line: 864, column: 17, scope: !2082)
!2087 = !DILocation(line: 865, column: 38, scope: !1718)
!2088 = !DILocation(line: 865, column: 17, scope: !1718)
!2089 = !DILocation(line: 866, column: 17, scope: !1718, atomGroup: 37, atomRank: 1)
!2090 = !DILocation(line: 869, column: 13, scope: !2091)
!2091 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 869, column: 13)
!2092 = distinct !DILexicalBlock(scope: !1708, file: !93, line: 868, column: 12)
!2093 = !DILocation(line: 869, column: 30, scope: !2091, atomGroup: 38, atomRank: 2)
!2094 = !DILocation(line: 869, column: 30, scope: !2091, atomGroup: 38, atomRank: 1)
!2095 = !DILocation(line: 870, column: 17, scope: !2096)
!2096 = distinct !DILexicalBlock(scope: !2097, file: !93, line: 870, column: 17)
!2097 = distinct !DILexicalBlock(scope: !2091, file: !93, line: 869, column: 36)
!2098 = !DILocation(line: 870, column: 23, scope: !2096)
!2099 = !DILocation(line: 870, column: 29, scope: !2096)
!2100 = !DILocation(line: 870, column: 29, scope: !2096, atomGroup: 39, atomRank: 2)
!2101 = !DILocation(line: 870, column: 29, scope: !2096, atomGroup: 39, atomRank: 1)
!2102 = !DILocation(line: 872, column: 24, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2104, file: !93, line: 872, column: 24)
!2104 = distinct !DILexicalBlock(scope: !2096, file: !93, line: 870, column: 37)
!2105 = !DILocation(line: 872, column: 42, scope: !2103, atomGroup: 40, atomRank: 2)
!2106 = !DILocation(line: 872, column: 46, scope: !2103, atomGroup: 40, atomRank: 1)
!2107 = !DILocation(line: 872, column: 49, scope: !2103)
!2108 = !DILocation(line: 872, column: 80, scope: !2103, atomGroup: 41, atomRank: 2)
!2109 = !DILocation(line: 872, column: 46, scope: !2103, atomGroup: 41, atomRank: 1)
!2110 = !DILocation(line: 874, column: 17, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !2103, file: !93, line: 872, column: 85)
!2112 = !DILocation(line: 875, column: 32, scope: !2111)
!2113 = !DILocation(line: 875, column: 38, scope: !2111)
!2114 = !DILocation(line: 875, column: 17, scope: !2111)
!2115 = !DILocation(line: 876, column: 30, scope: !2111)
!2116 = !DILocation(line: 876, column: 36, scope: !2111)
!2117 = !DILocation(line: 876, column: 17, scope: !2111)
!2118 = !DILocation(line: 877, column: 17, scope: !2111)
!2119 = !DILocation(line: 878, column: 32, scope: !2111)
!2120 = !DILocation(line: 878, column: 38, scope: !2111)
!2121 = !DILocation(line: 878, column: 17, scope: !2111)
!2122 = !DILocation(line: 879, column: 30, scope: !2111)
!2123 = !DILocation(line: 879, column: 36, scope: !2111)
!2124 = !DILocation(line: 879, column: 17, scope: !2111)
!2125 = !DILocation(line: 881, column: 21, scope: !2111)
!2126 = !DILocation(line: 885, column: 13, scope: !2127)
!2127 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 885, column: 13)
!2128 = !DILocation(line: 885, column: 19, scope: !2127)
!2129 = !DILocation(line: 885, column: 25, scope: !2127)
!2130 = !DILocation(line: 885, column: 25, scope: !2127, atomGroup: 42, atomRank: 2)
!2131 = !DILocation(line: 885, column: 25, scope: !2127, atomGroup: 42, atomRank: 1)
!2132 = !DILocation(line: 887, column: 16, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2134, file: !93, line: 887, column: 15)
!2134 = distinct !DILexicalBlock(scope: !2127, file: !93, line: 885, column: 33)
!2135 = !DILocation(line: 887, column: 16, scope: !2133, atomGroup: 43, atomRank: 2)
!2136 = !DILocation(line: 887, column: 32, scope: !2133, atomGroup: 43, atomRank: 1)
!2137 = !DILocation(line: 887, column: 35, scope: !2133)
!2138 = !DILocation(line: 887, column: 66, scope: !2133, atomGroup: 44, atomRank: 2)
!2139 = !DILocation(line: 887, column: 32, scope: !2133, atomGroup: 44, atomRank: 1)
!2140 = !DILocation(line: 889, column: 13, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2133, file: !93, line: 887, column: 71)
!2142 = !DILocation(line: 890, column: 13, scope: !2141)
!2143 = !DILocation(line: 891, column: 28, scope: !2141)
!2144 = !DILocation(line: 891, column: 34, scope: !2141)
!2145 = !DILocation(line: 891, column: 13, scope: !2141)
!2146 = !DILocation(line: 892, column: 26, scope: !2141)
!2147 = !DILocation(line: 892, column: 32, scope: !2141)
!2148 = !DILocation(line: 892, column: 13, scope: !2141)
!2149 = !DILocation(line: 893, column: 13, scope: !2141)
!2150 = !DILocation(line: 894, column: 13, scope: !2141)
!2151 = !DILocation(line: 895, column: 28, scope: !2141)
!2152 = !DILocation(line: 895, column: 34, scope: !2141)
!2153 = !DILocation(line: 895, column: 13, scope: !2141)
!2154 = !DILocation(line: 896, column: 26, scope: !2141)
!2155 = !DILocation(line: 896, column: 32, scope: !2141)
!2156 = !DILocation(line: 896, column: 13, scope: !2141)
!2157 = !DILocation(line: 898, column: 11, scope: !2141)
!2158 = !DILocation(line: 899, column: 13, scope: !2134)
!2159 = !DILocation(line: 902, column: 13, scope: !2160)
!2160 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 902, column: 13)
!2161 = !DILocation(line: 902, column: 19, scope: !2160)
!2162 = !DILocation(line: 901, column: 9, scope: !2134)
!2163 = !DILocation(line: 902, column: 25, scope: !2160)
!2164 = !DILocation(line: 902, column: 25, scope: !2160, atomGroup: 45, atomRank: 2)
!2165 = !DILocation(line: 902, column: 25, scope: !2160, atomGroup: 45, atomRank: 1)
!2166 = !DILocation(line: 903, column: 34, scope: !2167)
!2167 = distinct !DILexicalBlock(scope: !2160, file: !93, line: 902, column: 33)
!2168 = !DILocation(line: 903, column: 28, scope: !2167)
!2169 = !DILocation(line: 903, column: 13, scope: !2167)
!2170 = !DILocation(line: 904, column: 26, scope: !2167)
!2171 = !DILocation(line: 904, column: 32, scope: !2167)
!2172 = !DILocation(line: 904, column: 13, scope: !2167)
!2173 = !DILocation(line: 906, column: 13, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 906, column: 13)
!2175 = !DILocation(line: 906, column: 19, scope: !2174)
!2176 = !DILocation(line: 905, column: 9, scope: !2167)
!2177 = !DILocation(line: 906, column: 25, scope: !2174)
!2178 = !DILocation(line: 906, column: 25, scope: !2174, atomGroup: 46, atomRank: 2)
!2179 = !DILocation(line: 906, column: 25, scope: !2174, atomGroup: 46, atomRank: 1)
!2180 = !DILocation(line: 907, column: 13, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !2174, file: !93, line: 906, column: 33)
!2182 = !DILocation(line: 908, column: 28, scope: !2181)
!2183 = !DILocation(line: 908, column: 34, scope: !2181)
!2184 = !DILocation(line: 908, column: 13, scope: !2181)
!2185 = !DILocation(line: 909, column: 26, scope: !2181)
!2186 = !DILocation(line: 909, column: 32, scope: !2181)
!2187 = !DILocation(line: 909, column: 13, scope: !2181)
!2188 = !DILocation(line: 910, column: 17, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2181, file: !93, line: 910, column: 17)
!2190 = !DILocation(line: 910, column: 17, scope: !2189, atomGroup: 47, atomRank: 2)
!2191 = !DILocation(line: 910, column: 17, scope: !2189, atomGroup: 47, atomRank: 1)
!2192 = !DILocation(line: 911, column: 17, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2189, file: !93, line: 910, column: 41)
!2194 = !DILocation(line: 912, column: 32, scope: !2193)
!2195 = !DILocation(line: 912, column: 38, scope: !2193)
!2196 = !DILocation(line: 912, column: 17, scope: !2193)
!2197 = !DILocation(line: 913, column: 30, scope: !2193)
!2198 = !DILocation(line: 913, column: 36, scope: !2193)
!2199 = !DILocation(line: 913, column: 17, scope: !2193)
!2200 = !DILocation(line: 914, column: 13, scope: !2193)
!2201 = !DILocation(line: 915, column: 13, scope: !2181)
!2202 = !DILocation(line: 917, column: 13, scope: !2203)
!2203 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 917, column: 13)
!2204 = !DILocation(line: 917, column: 19, scope: !2203)
!2205 = !DILocation(line: 916, column: 9, scope: !2181)
!2206 = !DILocation(line: 917, column: 25, scope: !2203)
!2207 = !DILocation(line: 917, column: 25, scope: !2203, atomGroup: 48, atomRank: 2)
!2208 = !DILocation(line: 917, column: 25, scope: !2203, atomGroup: 48, atomRank: 1)
!2209 = !DILocation(line: 919, column: 17, scope: !2210)
!2210 = distinct !DILexicalBlock(scope: !2211, file: !93, line: 919, column: 17)
!2211 = distinct !DILexicalBlock(scope: !2203, file: !93, line: 917, column: 33)
!2212 = !DILocation(line: 919, column: 17, scope: !2210, atomGroup: 49, atomRank: 2)
!2213 = !DILocation(line: 919, column: 17, scope: !2210, atomGroup: 49, atomRank: 1)
!2214 = !DILocation(line: 920, column: 36, scope: !2215)
!2215 = distinct !DILexicalBlock(scope: !2210, file: !93, line: 919, column: 34)
!2216 = !DILocation(line: 920, column: 42, scope: !2215)
!2217 = !DILocation(line: 920, column: 17, scope: !2215)
!2218 = !DILocation(line: 921, column: 13, scope: !2215)
!2219 = !DILocation(line: 923, column: 13, scope: !2220)
!2220 = distinct !DILexicalBlock(scope: !2210, file: !93, line: 921, column: 20)
!2221 = !DILocation(line: 924, column: 28, scope: !2220)
!2222 = !DILocation(line: 924, column: 34, scope: !2220)
!2223 = !DILocation(line: 924, column: 13, scope: !2220)
!2224 = !DILocation(line: 925, column: 26, scope: !2220)
!2225 = !DILocation(line: 925, column: 32, scope: !2220)
!2226 = !DILocation(line: 925, column: 13, scope: !2220)
!2227 = !DILocation(line: 926, column: 13, scope: !2220)
!2228 = !DILocation(line: 927, column: 28, scope: !2220)
!2229 = !DILocation(line: 927, column: 34, scope: !2220)
!2230 = !DILocation(line: 927, column: 13, scope: !2220)
!2231 = !DILocation(line: 928, column: 26, scope: !2220)
!2232 = !DILocation(line: 928, column: 32, scope: !2220)
!2233 = !DILocation(line: 928, column: 13, scope: !2220)
!2234 = !DILocation(line: 929, column: 13, scope: !2220)
!2235 = !DILocation(line: 934, column: 13, scope: !2236)
!2236 = distinct !DILexicalBlock(scope: !2092, file: !93, line: 934, column: 13)
!2237 = !DILocation(line: 934, column: 19, scope: !2236)
!2238 = !DILocation(line: 934, column: 25, scope: !2236)
!2239 = !DILocation(line: 934, column: 25, scope: !2236, atomGroup: 50, atomRank: 2)
!2240 = !DILocation(line: 934, column: 25, scope: !2236, atomGroup: 50, atomRank: 1)
!2241 = !DILocation(line: 935, column: 34, scope: !2242)
!2242 = distinct !DILexicalBlock(scope: !2236, file: !93, line: 934, column: 33)
!2243 = !DILocation(line: 935, column: 28, scope: !2242)
!2244 = !DILocation(line: 935, column: 13, scope: !2242)
!2245 = !DILocation(line: 936, column: 26, scope: !2242)
!2246 = !DILocation(line: 936, column: 32, scope: !2242)
!2247 = !DILocation(line: 936, column: 13, scope: !2242)
!2248 = !DILocation(line: 937, column: 9, scope: !2242)
!2249 = !DILocation(line: 943, column: 9, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !1685, file: !93, line: 940, column: 5)
!2251 = !DILocation(line: 946, column: 5, scope: !1685)
!2252 = !DILocation(line: 947, column: 1, scope: !1685, atomGroup: 51, atomRank: 1)
!2253 = !DISubprogram(name: "Port_EsenciaHudBegin", scope: !93, file: !93, line: 685, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2254 = !DISubprogram(name: "Vu0Cur_ResetStack", scope: !93, file: !93, line: 34, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2255 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !93, file: !93, line: 31, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2256 = !DISubprogram(name: "HudGfx_SetEnv", scope: !93, file: !93, line: 174, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2257 = !DISubprogram(name: "Port_DemoHud", scope: !93, file: !93, line: 153, type: !2258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2258 = !DISubroutineType(types: !2259)
!2259 = !{!26}
!2260 = !DISubprogram(name: "Port_FightExtras", scope: !93, file: !93, line: 155, type: !2258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2261 = !DISubprogram(name: "Port_Setting", scope: !93, file: !93, line: 156, type: !2262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2262 = !DISubroutineType(types: !2263)
!2263 = !{!26, !2264, !26}
!2264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2265, size: 64)
!2265 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !95)
!2266 = !DISubprogram(name: "HudTeam_SelectSide", scope: !13, file: !13, line: 192, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2267 = !DISubprogram(name: "HudGfx_ClearAlpha", scope: !93, file: !93, line: 86, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2268 = !DISubprogram(name: "HudGauge_SelectSide", scope: !93, file: !93, line: 85, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2269 = !DISubprogram(name: "HudPrompt_SelectSide", scope: !93, file: !93, line: 133, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2270 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !1263, file: !1263, line: 269, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2271 = !DISubprogram(name: "HudCombo_SelectSide", scope: !93, file: !93, line: 117, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2272 = !DISubprogram(name: "Port_MultiHud", scope: !93, file: !93, line: 157, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2273 = !DISubprogram(name: "HudGauge_DrawExtras", scope: !93, file: !93, line: 154, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2274 = !DISubprogram(name: "HudPrompt_DrawNames", scope: !93, file: !93, line: 173, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2275 = !DISubprogram(name: "HudCombo_DrawParts", scope: !93, file: !93, line: 158, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2276 = !DISubprogram(name: "HudCombo_DrawText", scope: !93, file: !93, line: 128, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2277 = !DISubprogram(name: "PortTbo_SparSign", scope: !93, file: !93, line: 941, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2278 = !DISubprogram(name: "Port_NetActive", scope: !93, file: !93, line: 137, type: !2258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2279 = !DISubprogram(name: "Port_TargetHuman", scope: !93, file: !93, line: 142, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2280 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !93, file: !93, line: 143, type: !2281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2281 = !DISubroutineType(types: !2282)
!2282 = !{!25, !632}
