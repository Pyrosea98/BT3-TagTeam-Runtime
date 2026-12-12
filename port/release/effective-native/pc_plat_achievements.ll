; ModuleID = '/src/port/src/plat_achievements.c'
source_filename = "/src/port/src/plat_achievements.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@Port_AchievementRank.ranks = internal unnamed_addr constant [26 x i32] [i32 2, i32 3, i32 0, i32 1, i32 2, i32 3, i32 1, i32 2, i32 3, i32 1, i32 2, i32 3, i32 1, i32 2, i32 3, i32 1, i32 2, i32 3, i32 2, i32 3, i32 1, i32 2, i32 3, i32 1, i32 2, i32 3], align 16, !dbg !0
@sPending = internal global i32 0, section ".porthst", align 4, !dbg !10
@sLoaded = internal unnamed_addr global i1 false, section ".porthst", align 4, !dbg !68
@sMask = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !13
@sDirty = internal unnamed_addr global i1 false, section ".porthst", align 4, !dbg !69
@sRetryAfter = internal unnamed_addr global i64 0, section ".porthst", align 8, !dbg !19
@sSaveOk = internal unnamed_addr global i32 1, section ".porthst", align 4, !dbg !60
@.str = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !25
@.str.1 = private unnamed_addr constant [17 x i8] c"BT3ACH1 %u %u %x\00", align 1, !dbg !31
@sSequence = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !51
@.str.2 = private unnamed_addr constant [10 x i8] c"BT3_SAVES\00", align 1, !dbg !36
@.str.3 = private unnamed_addr constant [6 x i8] c"saves\00", align 1, !dbg !41
@.str.4 = private unnamed_addr constant [23 x i8] c"%s/achievements-%u.dat\00", align 1, !dbg !46
@.str.5 = private unnamed_addr constant [3 x i8] c"wb\00", align 1, !dbg !53
@.str.6 = private unnamed_addr constant [20 x i8] c"BT3ACH1 %u %u %08x\0A\00", align 1, !dbg !55

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @Port_AchievementRank(i32 noundef %0) local_unnamed_addr #0 !dbg !2 {
    #dbg_value(i32 %0, !63, !DIExpression(), !78)
  %2 = icmp ult i32 %0, 26, !dbg !79
  br i1 %2, label %3, label %7, !dbg !79

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !80
  %5 = getelementptr inbounds nuw i32, ptr @Port_AchievementRank.ranks, i64 %4, !dbg !80
  %6 = load i32, ptr %5, align 4, !dbg !80
  br label %7, !dbg !81

7:                                                ; preds = %1, %3
  %8 = phi i32 [ %6, %3 ], [ -1, %1 ], !dbg !82
  ret i32 %8, !dbg !83
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 4) i32 @Port_AchievementEvaluate(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(address_is_null) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #1 !dbg !84 {
    #dbg_value(ptr %0, !89, !DIExpression(), !109)
    #dbg_value(ptr %1, !90, !DIExpression(), !109)
    #dbg_value(ptr %2, !91, !DIExpression(), !109)
    #dbg_value(i32 %3, !92, !DIExpression(), !109)
    #dbg_value(i32 %4, !93, !DIExpression(), !109)
    #dbg_value(i32 %5, !94, !DIExpression(), !109)
    #dbg_value(i32 %6, !95, !DIExpression(), !109)
    #dbg_value(i32 %7, !96, !DIExpression(), !109)
    #dbg_value(i32 %8, !97, !DIExpression(), !109)
    #dbg_value(i32 -1, !99, !DIExpression(), !109)
    #dbg_value(i32 0, !100, !DIExpression(), !109)
    #dbg_value(i32 0, !101, !DIExpression(), !109)
    #dbg_value(i32 0, !102, !DIExpression(), !109)
  %10 = icmp eq i32 %8, 0, !dbg !110
  %11 = icmp eq ptr %0, null
  %12 = or i1 %11, %10
  %13 = icmp eq ptr %1, null
  %14 = or i1 %13, %12
  %15 = icmp eq ptr %2, null
  %16 = or i1 %15, %14
  %17 = icmp ne i32 %3, 8
  %18 = or i1 %17, %16, !dbg !112
  %19 = icmp ugt i32 %4, 1, !dbg !112
  %20 = or i1 %19, %18
  %21 = shl nuw nsw i32 1, %4
  %22 = icmp ne i32 %6, %21
  %23 = select i1 %20, i1 true, i1 %22, !dbg !112
  %24 = and i32 %7, 98305, !dbg !112
  %25 = icmp ne i32 %24, 1, !dbg !112
  %26 = or i1 %25, %23, !dbg !112
  br i1 %26, label %262, label %27, !dbg !112

27:                                               ; preds = %9
    #dbg_value(i32 0, !102, !DIExpression(), !109)
    #dbg_value(i32 0, !101, !DIExpression(), !109)
    #dbg_value(i32 0, !100, !DIExpression(), !109)
    #dbg_value(i32 -1, !99, !DIExpression(), !109)
    #dbg_value(i64 0, !98, !DIExpression(), !109)
  %28 = load i32, ptr %1, align 4, !dbg !113
  %29 = icmp ugt i32 %28, 1, !dbg !115
  br i1 %29, label %262, label %30, !dbg !115

30:                                               ; preds = %27
  %31 = icmp eq i32 %28, %4, !dbg !116
  br i1 %31, label %43, label %32, !dbg !117

32:                                               ; preds = %30
  %33 = load i32, ptr %0, align 4, !dbg !118
    #dbg_value(i32 %33, !119, !DIExpression(), !122)
  switch i32 %33, label %262 [
    i32 146, label %40
    i32 147, label %40
    i32 261, label %34
    i32 76, label %35
    i32 145, label %36
    i32 275, label %37
    i32 213, label %38
    i32 245, label %38
    i32 276, label %39
  ], !dbg !124

34:                                               ; preds = %32
  br label %40, !dbg !125

35:                                               ; preds = %32
  br label %40, !dbg !127

36:                                               ; preds = %32
  br label %40, !dbg !128

37:                                               ; preds = %32
  br label %40, !dbg !129

38:                                               ; preds = %32, %32
  br label %40, !dbg !130

39:                                               ; preds = %32
  br label %40, !dbg !131

40:                                               ; preds = %32, %32, %38, %37, %36, %35, %34, %39
  %41 = phi i32 [ 1, %32 ], [ 1, %32 ], [ 6, %38 ], [ 5, %37 ], [ 4, %36 ], [ 3, %35 ], [ 2, %34 ], [ 7, %39 ]
    #dbg_value(i32 %41, !103, !DIExpression(), !132)
  %42 = shl nuw nsw i32 1, %41, !dbg !133
    #dbg_value(i32 %42, !102, !DIExpression(), !109)
    #dbg_value(i32 1, !101, !DIExpression(), !109)
  br label %43

43:                                               ; preds = %30, %40
  %44 = phi i64 [ -1, %40 ], [ 0, %30 ], !dbg !109
  %45 = phi i32 [ 0, %40 ], [ 1, %30 ], !dbg !109
  %46 = phi i32 [ 1, %40 ], [ 0, %30 ], !dbg !135
  %47 = phi i32 [ %42, %40 ], [ 0, %30 ], !dbg !136
    #dbg_value(i32 %47, !102, !DIExpression(), !109)
    #dbg_value(i32 %46, !101, !DIExpression(), !109)
    #dbg_value(i32 %45, !100, !DIExpression(), !109)
    #dbg_value(i64 %44, !99, !DIExpression(), !109)
    #dbg_value(i64 1, !98, !DIExpression(), !109)
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !113
  %49 = load i32, ptr %48, align 4, !dbg !113
  %50 = icmp ugt i32 %49, 1, !dbg !137
  br i1 %50, label %262, label %51, !dbg !137

51:                                               ; preds = %43
  %52 = icmp eq i32 %49, %4, !dbg !138
  br i1 %52, label %70, label %53, !dbg !139

53:                                               ; preds = %51
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !118
  %55 = load i32, ptr %54, align 4, !dbg !118
    #dbg_value(i32 %55, !119, !DIExpression(), !122)
  switch i32 %55, label %262 [
    i32 146, label %62
    i32 147, label %62
    i32 261, label %61
    i32 76, label %60
    i32 145, label %59
    i32 275, label %58
    i32 213, label %57
    i32 245, label %57
    i32 276, label %56
  ], !dbg !140

56:                                               ; preds = %53
  br label %62, !dbg !141

57:                                               ; preds = %53, %53
  br label %62, !dbg !142

58:                                               ; preds = %53
  br label %62, !dbg !143

59:                                               ; preds = %53
  br label %62, !dbg !144

60:                                               ; preds = %53
  br label %62, !dbg !145

61:                                               ; preds = %53
  br label %62, !dbg !146

62:                                               ; preds = %61, %60, %59, %58, %57, %56, %53, %53
  %63 = phi i32 [ 1, %53 ], [ 1, %53 ], [ 6, %57 ], [ 5, %58 ], [ 4, %59 ], [ 3, %60 ], [ 2, %61 ], [ 7, %56 ]
    #dbg_value(i32 %63, !103, !DIExpression(), !132)
  %64 = shl nuw nsw i32 1, %63, !dbg !133
  %65 = and i32 %64, %47, !dbg !147
  %66 = icmp eq i32 %65, 0, !dbg !148
  br i1 %66, label %67, label %262, !dbg !149

67:                                               ; preds = %62
  %68 = or i32 %64, %47, !dbg !150
    #dbg_value(i32 %68, !102, !DIExpression(), !109)
  %69 = add nuw nsw i32 %46, 1, !dbg !151
    #dbg_value(i32 %69, !101, !DIExpression(), !109)
  br label %72

70:                                               ; preds = %51
  %71 = add nuw nsw i32 %45, 1, !dbg !152
    #dbg_value(i32 %71, !100, !DIExpression(), !109)
    #dbg_value(i64 1, !99, !DIExpression(), !109)
  br label %72, !dbg !154

72:                                               ; preds = %70, %67
  %73 = phi i64 [ 1, %70 ], [ %44, %67 ], !dbg !109
  %74 = phi i32 [ %71, %70 ], [ %45, %67 ], !dbg !109
  %75 = phi i32 [ %46, %70 ], [ %69, %67 ], !dbg !155
  %76 = phi i32 [ %47, %70 ], [ %68, %67 ], !dbg !156
    #dbg_value(i32 %76, !102, !DIExpression(), !109)
    #dbg_value(i32 %75, !101, !DIExpression(), !109)
    #dbg_value(i32 %74, !100, !DIExpression(), !109)
    #dbg_value(i64 %73, !99, !DIExpression(), !109)
    #dbg_value(i64 2, !98, !DIExpression(), !109)
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !113
  %78 = load i32, ptr %77, align 4, !dbg !113
  %79 = icmp ugt i32 %78, 1, !dbg !157
  br i1 %79, label %262, label %80, !dbg !157

80:                                               ; preds = %72
  %81 = icmp eq i32 %78, %4, !dbg !158
  br i1 %81, label %99, label %82, !dbg !159

82:                                               ; preds = %80
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !118
  %84 = load i32, ptr %83, align 4, !dbg !118
    #dbg_value(i32 %84, !119, !DIExpression(), !122)
  switch i32 %84, label %262 [
    i32 146, label %91
    i32 147, label %91
    i32 261, label %90
    i32 76, label %89
    i32 145, label %88
    i32 275, label %87
    i32 213, label %86
    i32 245, label %86
    i32 276, label %85
  ], !dbg !160

85:                                               ; preds = %82
  br label %91, !dbg !161

86:                                               ; preds = %82, %82
  br label %91, !dbg !162

87:                                               ; preds = %82
  br label %91, !dbg !163

88:                                               ; preds = %82
  br label %91, !dbg !164

89:                                               ; preds = %82
  br label %91, !dbg !165

90:                                               ; preds = %82
  br label %91, !dbg !166

91:                                               ; preds = %90, %89, %88, %87, %86, %85, %82, %82
  %92 = phi i32 [ 1, %82 ], [ 1, %82 ], [ 6, %86 ], [ 5, %87 ], [ 4, %88 ], [ 3, %89 ], [ 2, %90 ], [ 7, %85 ]
    #dbg_value(i32 %92, !103, !DIExpression(), !132)
  %93 = shl nuw nsw i32 1, %92, !dbg !133
  %94 = and i32 %93, %76, !dbg !147
  %95 = icmp eq i32 %94, 0, !dbg !167
  br i1 %95, label %96, label %262, !dbg !168

96:                                               ; preds = %91
  %97 = or i32 %93, %76, !dbg !169
    #dbg_value(i32 %97, !102, !DIExpression(), !109)
  %98 = add nuw nsw i32 %75, 1, !dbg !170
    #dbg_value(i32 %98, !101, !DIExpression(), !109)
  br label %101

99:                                               ; preds = %80
  %100 = add nuw nsw i32 %74, 1, !dbg !171
    #dbg_value(i32 %100, !100, !DIExpression(), !109)
    #dbg_value(i64 2, !99, !DIExpression(), !109)
  br label %101, !dbg !154

101:                                              ; preds = %99, %96
  %102 = phi i64 [ 2, %99 ], [ %73, %96 ], !dbg !109
  %103 = phi i32 [ %100, %99 ], [ %74, %96 ], !dbg !109
  %104 = phi i32 [ %75, %99 ], [ %98, %96 ], !dbg !172
  %105 = phi i32 [ %76, %99 ], [ %97, %96 ], !dbg !173
    #dbg_value(i32 %105, !102, !DIExpression(), !109)
    #dbg_value(i32 %104, !101, !DIExpression(), !109)
    #dbg_value(i32 %103, !100, !DIExpression(), !109)
    #dbg_value(i64 %102, !99, !DIExpression(), !109)
    #dbg_value(i64 3, !98, !DIExpression(), !109)
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !113
  %107 = load i32, ptr %106, align 4, !dbg !113
  %108 = icmp ugt i32 %107, 1, !dbg !174
  br i1 %108, label %262, label %109, !dbg !174

109:                                              ; preds = %101
  %110 = icmp eq i32 %107, %4, !dbg !175
  br i1 %110, label %128, label %111, !dbg !176

111:                                              ; preds = %109
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !118
  %113 = load i32, ptr %112, align 4, !dbg !118
    #dbg_value(i32 %113, !119, !DIExpression(), !122)
  switch i32 %113, label %262 [
    i32 146, label %120
    i32 147, label %120
    i32 261, label %119
    i32 76, label %118
    i32 145, label %117
    i32 275, label %116
    i32 213, label %115
    i32 245, label %115
    i32 276, label %114
  ], !dbg !177

114:                                              ; preds = %111
  br label %120, !dbg !178

115:                                              ; preds = %111, %111
  br label %120, !dbg !179

116:                                              ; preds = %111
  br label %120, !dbg !180

117:                                              ; preds = %111
  br label %120, !dbg !181

118:                                              ; preds = %111
  br label %120, !dbg !182

119:                                              ; preds = %111
  br label %120, !dbg !183

120:                                              ; preds = %119, %118, %117, %116, %115, %114, %111, %111
  %121 = phi i32 [ 1, %111 ], [ 1, %111 ], [ 6, %115 ], [ 5, %116 ], [ 4, %117 ], [ 3, %118 ], [ 2, %119 ], [ 7, %114 ]
    #dbg_value(i32 %121, !103, !DIExpression(), !132)
  %122 = shl nuw nsw i32 1, %121, !dbg !133
  %123 = and i32 %122, %105, !dbg !147
  %124 = icmp eq i32 %123, 0, !dbg !184
  br i1 %124, label %125, label %262, !dbg !185

125:                                              ; preds = %120
  %126 = or i32 %122, %105, !dbg !186
    #dbg_value(i32 %126, !102, !DIExpression(), !109)
  %127 = add nuw nsw i32 %104, 1, !dbg !187
    #dbg_value(i32 %127, !101, !DIExpression(), !109)
  br label %130

128:                                              ; preds = %109
  %129 = add nuw nsw i32 %103, 1, !dbg !188
    #dbg_value(i32 %129, !100, !DIExpression(), !109)
    #dbg_value(i64 3, !99, !DIExpression(), !109)
  br label %130, !dbg !154

130:                                              ; preds = %128, %125
  %131 = phi i64 [ 3, %128 ], [ %102, %125 ], !dbg !109
  %132 = phi i32 [ %129, %128 ], [ %103, %125 ], !dbg !109
  %133 = phi i32 [ %104, %128 ], [ %127, %125 ], !dbg !189
  %134 = phi i32 [ %105, %128 ], [ %126, %125 ], !dbg !190
    #dbg_value(i32 %134, !102, !DIExpression(), !109)
    #dbg_value(i32 %133, !101, !DIExpression(), !109)
    #dbg_value(i32 %132, !100, !DIExpression(), !109)
    #dbg_value(i64 %131, !99, !DIExpression(), !109)
    #dbg_value(i64 4, !98, !DIExpression(), !109)
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !113
  %136 = load i32, ptr %135, align 4, !dbg !113
  %137 = icmp ugt i32 %136, 1, !dbg !191
  br i1 %137, label %262, label %138, !dbg !191

138:                                              ; preds = %130
  %139 = icmp eq i32 %136, %4, !dbg !192
  br i1 %139, label %157, label %140, !dbg !193

140:                                              ; preds = %138
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !118
  %142 = load i32, ptr %141, align 4, !dbg !118
    #dbg_value(i32 %142, !119, !DIExpression(), !122)
  switch i32 %142, label %262 [
    i32 146, label %149
    i32 147, label %149
    i32 261, label %148
    i32 76, label %147
    i32 145, label %146
    i32 275, label %145
    i32 213, label %144
    i32 245, label %144
    i32 276, label %143
  ], !dbg !194

143:                                              ; preds = %140
  br label %149, !dbg !195

144:                                              ; preds = %140, %140
  br label %149, !dbg !196

145:                                              ; preds = %140
  br label %149, !dbg !197

146:                                              ; preds = %140
  br label %149, !dbg !198

147:                                              ; preds = %140
  br label %149, !dbg !199

148:                                              ; preds = %140
  br label %149, !dbg !200

149:                                              ; preds = %148, %147, %146, %145, %144, %143, %140, %140
  %150 = phi i32 [ 1, %140 ], [ 1, %140 ], [ 6, %144 ], [ 5, %145 ], [ 4, %146 ], [ 3, %147 ], [ 2, %148 ], [ 7, %143 ]
    #dbg_value(i32 %150, !103, !DIExpression(), !132)
  %151 = shl nuw nsw i32 1, %150, !dbg !133
  %152 = and i32 %151, %134, !dbg !147
  %153 = icmp eq i32 %152, 0, !dbg !201
  br i1 %153, label %154, label %262, !dbg !202

154:                                              ; preds = %149
  %155 = or i32 %151, %134, !dbg !203
    #dbg_value(i32 %155, !102, !DIExpression(), !109)
  %156 = add nuw nsw i32 %133, 1, !dbg !204
    #dbg_value(i32 %156, !101, !DIExpression(), !109)
  br label %159

157:                                              ; preds = %138
  %158 = add nuw nsw i32 %132, 1, !dbg !205
    #dbg_value(i32 %158, !100, !DIExpression(), !109)
    #dbg_value(i64 4, !99, !DIExpression(), !109)
  br label %159, !dbg !154

159:                                              ; preds = %157, %154
  %160 = phi i64 [ 4, %157 ], [ %131, %154 ], !dbg !109
  %161 = phi i32 [ %158, %157 ], [ %132, %154 ], !dbg !109
  %162 = phi i32 [ %133, %157 ], [ %156, %154 ], !dbg !206
  %163 = phi i32 [ %134, %157 ], [ %155, %154 ], !dbg !207
    #dbg_value(i32 %163, !102, !DIExpression(), !109)
    #dbg_value(i32 %162, !101, !DIExpression(), !109)
    #dbg_value(i32 %161, !100, !DIExpression(), !109)
    #dbg_value(i64 %160, !99, !DIExpression(), !109)
    #dbg_value(i64 5, !98, !DIExpression(), !109)
  %164 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !113
  %165 = load i32, ptr %164, align 4, !dbg !113
  %166 = icmp ugt i32 %165, 1, !dbg !208
  br i1 %166, label %262, label %167, !dbg !208

167:                                              ; preds = %159
  %168 = icmp eq i32 %165, %4, !dbg !209
  br i1 %168, label %186, label %169, !dbg !210

169:                                              ; preds = %167
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !118
  %171 = load i32, ptr %170, align 4, !dbg !118
    #dbg_value(i32 %171, !119, !DIExpression(), !122)
  switch i32 %171, label %262 [
    i32 146, label %178
    i32 147, label %178
    i32 261, label %177
    i32 76, label %176
    i32 145, label %175
    i32 275, label %174
    i32 213, label %173
    i32 245, label %173
    i32 276, label %172
  ], !dbg !211

172:                                              ; preds = %169
  br label %178, !dbg !212

173:                                              ; preds = %169, %169
  br label %178, !dbg !213

174:                                              ; preds = %169
  br label %178, !dbg !214

175:                                              ; preds = %169
  br label %178, !dbg !215

176:                                              ; preds = %169
  br label %178, !dbg !216

177:                                              ; preds = %169
  br label %178, !dbg !217

178:                                              ; preds = %177, %176, %175, %174, %173, %172, %169, %169
  %179 = phi i32 [ 1, %169 ], [ 1, %169 ], [ 6, %173 ], [ 5, %174 ], [ 4, %175 ], [ 3, %176 ], [ 2, %177 ], [ 7, %172 ]
    #dbg_value(i32 %179, !103, !DIExpression(), !132)
  %180 = shl nuw nsw i32 1, %179, !dbg !133
  %181 = and i32 %180, %163, !dbg !147
  %182 = icmp eq i32 %181, 0, !dbg !218
  br i1 %182, label %183, label %262, !dbg !219

183:                                              ; preds = %178
  %184 = or i32 %180, %163, !dbg !220
    #dbg_value(i32 %184, !102, !DIExpression(), !109)
  %185 = add nuw nsw i32 %162, 1, !dbg !221
    #dbg_value(i32 %185, !101, !DIExpression(), !109)
  br label %188

186:                                              ; preds = %167
  %187 = add nuw nsw i32 %161, 1, !dbg !222
    #dbg_value(i32 %187, !100, !DIExpression(), !109)
    #dbg_value(i64 5, !99, !DIExpression(), !109)
  br label %188, !dbg !154

188:                                              ; preds = %186, %183
  %189 = phi i64 [ 5, %186 ], [ %160, %183 ], !dbg !109
  %190 = phi i32 [ %187, %186 ], [ %161, %183 ], !dbg !109
  %191 = phi i32 [ %162, %186 ], [ %185, %183 ], !dbg !223
  %192 = phi i32 [ %163, %186 ], [ %184, %183 ], !dbg !224
    #dbg_value(i32 %192, !102, !DIExpression(), !109)
    #dbg_value(i32 %191, !101, !DIExpression(), !109)
    #dbg_value(i32 %190, !100, !DIExpression(), !109)
    #dbg_value(i64 %189, !99, !DIExpression(), !109)
    #dbg_value(i64 6, !98, !DIExpression(), !109)
  %193 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !113
  %194 = load i32, ptr %193, align 4, !dbg !113
  %195 = icmp ugt i32 %194, 1, !dbg !225
  br i1 %195, label %262, label %196, !dbg !225

196:                                              ; preds = %188
  %197 = icmp eq i32 %194, %4, !dbg !226
  br i1 %197, label %215, label %198, !dbg !227

198:                                              ; preds = %196
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !118
  %200 = load i32, ptr %199, align 4, !dbg !118
    #dbg_value(i32 %200, !119, !DIExpression(), !122)
  switch i32 %200, label %262 [
    i32 146, label %207
    i32 147, label %207
    i32 261, label %206
    i32 76, label %205
    i32 145, label %204
    i32 275, label %203
    i32 213, label %202
    i32 245, label %202
    i32 276, label %201
  ], !dbg !228

201:                                              ; preds = %198
  br label %207, !dbg !229

202:                                              ; preds = %198, %198
  br label %207, !dbg !230

203:                                              ; preds = %198
  br label %207, !dbg !231

204:                                              ; preds = %198
  br label %207, !dbg !232

205:                                              ; preds = %198
  br label %207, !dbg !233

206:                                              ; preds = %198
  br label %207, !dbg !234

207:                                              ; preds = %206, %205, %204, %203, %202, %201, %198, %198
  %208 = phi i32 [ 1, %198 ], [ 1, %198 ], [ 6, %202 ], [ 5, %203 ], [ 4, %204 ], [ 3, %205 ], [ 2, %206 ], [ 7, %201 ]
    #dbg_value(i32 %208, !103, !DIExpression(), !132)
  %209 = shl nuw nsw i32 1, %208, !dbg !133
  %210 = and i32 %209, %192, !dbg !147
  %211 = icmp eq i32 %210, 0, !dbg !235
  br i1 %211, label %212, label %262, !dbg !236

212:                                              ; preds = %207
  %213 = or i32 %209, %192, !dbg !237
    #dbg_value(i32 %213, !102, !DIExpression(), !109)
  %214 = add nuw nsw i32 %191, 1, !dbg !238
    #dbg_value(i32 %214, !101, !DIExpression(), !109)
  br label %217

215:                                              ; preds = %196
  %216 = add nuw nsw i32 %190, 1, !dbg !239
    #dbg_value(i32 %216, !100, !DIExpression(), !109)
    #dbg_value(i64 6, !99, !DIExpression(), !109)
  br label %217, !dbg !154

217:                                              ; preds = %215, %212
  %218 = phi i64 [ 6, %215 ], [ %189, %212 ], !dbg !109
  %219 = phi i32 [ %216, %215 ], [ %190, %212 ], !dbg !109
  %220 = phi i32 [ %191, %215 ], [ %214, %212 ], !dbg !240
  %221 = phi i32 [ %192, %215 ], [ %213, %212 ], !dbg !241
    #dbg_value(i32 %221, !102, !DIExpression(), !109)
    #dbg_value(i32 %220, !101, !DIExpression(), !109)
    #dbg_value(i32 %219, !100, !DIExpression(), !109)
    #dbg_value(i64 %218, !99, !DIExpression(), !109)
    #dbg_value(i64 7, !98, !DIExpression(), !109)
  %222 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !113
  %223 = load i32, ptr %222, align 4, !dbg !113
  %224 = icmp ugt i32 %223, 1, !dbg !242
  br i1 %224, label %262, label %225, !dbg !242

225:                                              ; preds = %217
  %226 = icmp eq i32 %223, %4, !dbg !243
  br i1 %226, label %244, label %227, !dbg !244

227:                                              ; preds = %225
  %228 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !118
  %229 = load i32, ptr %228, align 4, !dbg !118
    #dbg_value(i32 %229, !119, !DIExpression(), !122)
  switch i32 %229, label %262 [
    i32 146, label %236
    i32 147, label %236
    i32 261, label %235
    i32 76, label %234
    i32 145, label %233
    i32 275, label %232
    i32 213, label %231
    i32 245, label %231
    i32 276, label %230
  ], !dbg !245

230:                                              ; preds = %227
  br label %236, !dbg !246

231:                                              ; preds = %227, %227
  br label %236, !dbg !247

232:                                              ; preds = %227
  br label %236, !dbg !248

233:                                              ; preds = %227
  br label %236, !dbg !249

234:                                              ; preds = %227
  br label %236, !dbg !250

235:                                              ; preds = %227
  br label %236, !dbg !251

236:                                              ; preds = %235, %234, %233, %232, %231, %230, %227, %227
  %237 = phi i32 [ 1, %227 ], [ 1, %227 ], [ 6, %231 ], [ 5, %232 ], [ 4, %233 ], [ 3, %234 ], [ 2, %235 ], [ 7, %230 ]
    #dbg_value(i32 %237, !103, !DIExpression(), !132)
  %238 = shl nuw nsw i32 1, %237, !dbg !133
  %239 = and i32 %238, %221, !dbg !147
  %240 = icmp eq i32 %239, 0, !dbg !252
  br i1 %240, label %241, label %262, !dbg !253

241:                                              ; preds = %236
  %242 = or i32 %238, %221, !dbg !254
    #dbg_value(i32 %242, !102, !DIExpression(), !109)
  %243 = add nuw nsw i32 %220, 1, !dbg !255
    #dbg_value(i32 %243, !101, !DIExpression(), !109)
  br label %246

244:                                              ; preds = %225
  %245 = add nuw nsw i32 %219, 1, !dbg !256
    #dbg_value(i32 %245, !100, !DIExpression(), !109)
    #dbg_value(i64 7, !99, !DIExpression(), !109)
  br label %246, !dbg !154

246:                                              ; preds = %244, %241
  %247 = phi i64 [ 7, %244 ], [ %218, %241 ], !dbg !109
  %248 = phi i32 [ %245, %244 ], [ %219, %241 ], !dbg !109
  %249 = phi i32 [ %220, %244 ], [ %243, %241 ], !dbg !257
  %250 = phi i32 [ %221, %244 ], [ %242, %241 ], !dbg !258
    #dbg_value(i32 %250, !102, !DIExpression(), !109)
    #dbg_value(i32 %249, !101, !DIExpression(), !109)
    #dbg_value(i32 %248, !100, !DIExpression(), !109)
    #dbg_value(i64 %247, !99, !DIExpression(), !109)
    #dbg_value(i64 8, !98, !DIExpression(), !109)
  %251 = icmp ne i32 %248, 1, !dbg !259
  %252 = icmp ne i32 %249, 7
  %253 = select i1 %251, i1 true, i1 %252, !dbg !261
  %254 = icmp ne i32 %250, 254
  %255 = select i1 %253, i1 true, i1 %254, !dbg !261
  br i1 %255, label %262, label %256, !dbg !261

256:                                              ; preds = %246
  %257 = getelementptr inbounds i32, ptr %2, i64 %247, !dbg !262
  %258 = load i32, ptr %257, align 4, !dbg !262
  %259 = icmp ugt i32 %258, 3, !dbg !263
  br i1 %259, label %262, label %260, !dbg !263

260:                                              ; preds = %256
  switch i32 %5, label %261 [
    i32 200, label %262
    i32 10, label %262
    i32 233, label %262
  ], !dbg !264

261:                                              ; preds = %260
  br label %262, !dbg !265

262:                                              ; preds = %32, %27, %43, %53, %62, %72, %82, %91, %101, %111, %120, %130, %140, %149, %159, %169, %178, %188, %198, %207, %217, %227, %236, %260, %261, %260, %260, %246, %256, %9
  %263 = phi i32 [ 0, %246 ], [ 0, %9 ], [ 3, %260 ], [ 3, %260 ], [ 0, %256 ], [ 1, %261 ], [ 3, %260 ], [ 0, %236 ], [ 0, %227 ], [ 0, %217 ], [ 0, %207 ], [ 0, %198 ], [ 0, %188 ], [ 0, %178 ], [ 0, %169 ], [ 0, %159 ], [ 0, %149 ], [ 0, %140 ], [ 0, %130 ], [ 0, %120 ], [ 0, %111 ], [ 0, %101 ], [ 0, %91 ], [ 0, %82 ], [ 0, %72 ], [ 0, %62 ], [ 0, %53 ], [ 0, %43 ], [ 0, %27 ], [ 0, %32 ], !dbg !109
  ret i32 %263, !dbg !266
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_AchievementSubmit(i32 noundef %0) local_unnamed_addr #3 !dbg !267 {
    #dbg_value(i32 %0, !271, !DIExpression(), !272)
  %2 = and i32 %0, 67108863, !dbg !273
  %3 = atomicrmw or ptr @sPending, i32 %2 release, align 4, !dbg !274
  ret void, !dbg !275
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_AchievementUpdate() local_unnamed_addr #4 !dbg !276 {
  %1 = alloca [1024 x i8], align 16, !DIAssignID !281
  %2 = alloca [1024 x i8], align 16, !DIAssignID !282
    #dbg_assign(i1 poison, !283, !DIExpression(), !282, ptr %2, !DIExpression(), !313)
  %3 = alloca i32, align 4, !DIAssignID !316
    #dbg_assign(i1 poison, !292, !DIExpression(), !316, ptr %3, !DIExpression(), !313)
  %4 = alloca i32, align 4, !DIAssignID !317
    #dbg_assign(i1 poison, !293, !DIExpression(), !317, ptr %4, !DIExpression(), !313)
  %5 = alloca i32, align 4, !DIAssignID !318
  %6 = load i1, ptr @sLoaded, align 4, !dbg !319
  br i1 %6, label %44, label %7, !dbg !320

7:                                                ; preds = %0, %42
  %8 = phi i1 [ false, %42 ], [ true, %0 ]
  %9 = phi i32 [ 1, %42 ], [ 0, %0 ]
    #dbg_value(i32 %9, !291, !DIExpression(), !321)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !322
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !323
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !323
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !323
    #dbg_value(ptr %2, !324, !DIExpression(), !334)
    #dbg_value(i32 %9, !329, !DIExpression(), !334)
  %10 = call ptr @getenv(ptr noundef nonnull @.str.2) #11, !dbg !337
    #dbg_value(ptr %10, !330, !DIExpression(), !334)
  %11 = icmp eq ptr %10, null, !dbg !338
  br i1 %11, label %15, label %12, !dbg !340

12:                                               ; preds = %7
  %13 = load i8, ptr %10, align 1, !dbg !341
  %14 = icmp eq i8 %13, 0, !dbg !342
  br i1 %14, label %15, label %16, !dbg !343

15:                                               ; preds = %12, %7
    #dbg_value(ptr @.str.3, !330, !DIExpression(), !334)
  br label %16, !dbg !344

16:                                               ; preds = %15, %12
  %17 = phi ptr [ %10, %12 ], [ @.str.3, %15 ], !dbg !345
    #dbg_value(ptr %17, !330, !DIExpression(), !334)
  %18 = call i32 @_mkdir(ptr noundef nonnull %17) #11, !dbg !346
  %19 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %2, i64 poison, ptr poison, ptr noundef nonnull %17, i32 noundef range(i32 0, 2) %9) #12, !dbg !347
    #dbg_value(i32 %19, !333, !DIExpression(), !334)
  %20 = add i32 %19, -1024, !dbg !348
  %21 = icmp ult i32 %20, -1023, !dbg !348
  br i1 %21, label %42, label %22, !dbg !349

22:                                               ; preds = %16
  %23 = call ptr @fopen(ptr noundef nonnull %2, ptr noundef nonnull @.str) #11, !dbg !350
    #dbg_value(ptr %23, !295, !DIExpression(), !313)
  %24 = icmp eq ptr %23, null, !dbg !351
  br i1 %24, label %42, label %25, !dbg !353

25:                                               ; preds = %22
  %26 = call i32 (ptr, ptr, ...) @fscanf(ptr noundef %23, ptr poison, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #12, !dbg !354
  %27 = icmp eq i32 %26, 3, !dbg !356
  br i1 %27, label %28, label %40, !dbg !357

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !358
  %30 = load i32, ptr %3, align 4, !dbg !359
  %31 = load i32, ptr %4, align 4, !dbg !360
    #dbg_value(i32 %30, !361, !DIExpression(), !367)
    #dbg_value(i32 %31, !366, !DIExpression(), !367)
  %32 = mul i32 %31, -1640531535, !dbg !369
  %33 = xor i32 %29, %32, !dbg !370
  %34 = xor i32 %33, %30, !dbg !370
  %35 = icmp ne i32 %34, 1112814401, !dbg !370
  %36 = load i32, ptr @sSequence, align 4
  %37 = icmp ult i32 %30, %36
  %38 = select i1 %35, i1 true, i1 %37, !dbg !371
  br i1 %38, label %40, label %39, !dbg !371

39:                                               ; preds = %28
  store i32 %30, ptr @sSequence, align 4, !dbg !372
  store i32 %31, ptr @sMask, align 4, !dbg !374
  br label %40, !dbg !375

40:                                               ; preds = %39, %28, %25
  %41 = call i32 @fclose(ptr noundef nonnull %23) #11, !dbg !376
  br label %42, !dbg !377

42:                                               ; preds = %40, %22, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !377
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !377
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !377
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !377
    #dbg_value(i32 %9, !291, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !321)
  br i1 %8, label %7, label %43, !dbg !378, !llvm.loop !379

43:                                               ; preds = %42
  store i1 true, ptr @sLoaded, align 4, !dbg !382
  br label %44, !dbg !383

44:                                               ; preds = %43, %0
  %45 = atomicrmw xchg ptr @sPending, i32 0 acq_rel, align 4, !dbg !384
  %46 = load i32, ptr @sMask, align 4, !dbg !385
  %47 = xor i32 %46, -1, !dbg !386
  %48 = and i32 %45, %47, !dbg !387
    #dbg_value(i32 %48, !280, !DIExpression(), !388)
  %49 = icmp eq i32 %48, 0, !dbg !389
  br i1 %49, label %50, label %52, !dbg !391

50:                                               ; preds = %44
  %51 = load i1, ptr @sDirty, align 4, !dbg !392
  br i1 %51, label %54, label %97, !dbg !394

52:                                               ; preds = %44
  %53 = or i32 %46, %45, !dbg !395
  store i32 %53, ptr @sMask, align 4, !dbg !397
  store i1 true, ptr @sDirty, align 4, !dbg !398
  br label %58, !dbg !399

54:                                               ; preds = %50
    #dbg_value(ptr null, !400, !DIExpression(), !407)
  %55 = call i64 @_time64(ptr noundef null) #11, !dbg !409
  %56 = load i64, ptr @sRetryAfter, align 8, !dbg !410
  %57 = icmp slt i64 %55, %56, !dbg !411
  br i1 %57, label %97, label %58, !dbg !412

58:                                               ; preds = %52, %54
    #dbg_assign(i1 poison, !413, !DIExpression(), !281, ptr %1, !DIExpression(), !419)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !422
  %59 = load i32, ptr @sSequence, align 4, !dbg !423
  %60 = add i32 %59, 1, !dbg !424
    #dbg_value(i32 %60, !416, !DIExpression(), !419)
  %61 = and i32 %60, 1, !dbg !425
    #dbg_value(ptr %1, !324, !DIExpression(), !427)
    #dbg_value(i32 %61, !329, !DIExpression(), !427)
  %62 = call ptr @getenv(ptr noundef nonnull @.str.2) #11, !dbg !429
    #dbg_value(ptr %62, !330, !DIExpression(), !427)
  %63 = icmp eq ptr %62, null, !dbg !430
  br i1 %63, label %67, label %64, !dbg !431

64:                                               ; preds = %58
  %65 = load i8, ptr %62, align 1, !dbg !432
  %66 = icmp eq i8 %65, 0, !dbg !433
  br i1 %66, label %67, label %68, !dbg !434

67:                                               ; preds = %64, %58
    #dbg_value(ptr @.str.3, !330, !DIExpression(), !427)
  br label %68, !dbg !435

68:                                               ; preds = %67, %64
  %69 = phi ptr [ %62, %64 ], [ @.str.3, %67 ], !dbg !436
    #dbg_value(ptr %69, !330, !DIExpression(), !427)
  %70 = call i32 @_mkdir(ptr noundef nonnull %69) #11, !dbg !437
  %71 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 poison, ptr poison, ptr noundef nonnull %69, i32 noundef range(i32 0, 2) %61) #12, !dbg !438
    #dbg_value(i32 %71, !333, !DIExpression(), !427)
  %72 = add i32 %71, -1024, !dbg !439
  %73 = icmp ult i32 %72, -1023, !dbg !439
  br i1 %73, label %74, label %75, !dbg !440

74:                                               ; preds = %68
  store i32 0, ptr @sSaveOk, align 4, !dbg !441
  br label %94, !dbg !443

75:                                               ; preds = %68
  %76 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.5) #11, !dbg !444
    #dbg_value(ptr %76, !417, !DIExpression(), !419)
  %77 = icmp eq ptr %76, null, !dbg !445
  br i1 %77, label %78, label %79, !dbg !447

78:                                               ; preds = %75
  store i32 0, ptr @sSaveOk, align 4, !dbg !448
  br label %94, !dbg !450

79:                                               ; preds = %75
  %80 = load i32, ptr @sMask, align 4, !dbg !451
    #dbg_value(i32 %60, !361, !DIExpression(), !452)
    #dbg_value(i32 %80, !366, !DIExpression(), !452)
  %81 = mul i32 %80, -1640531535, !dbg !454
  %82 = xor i32 %60, %81, !dbg !455
  %83 = xor i32 %82, 1112814401, !dbg !455
  %84 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %76, ptr poison, i32 noundef %60, i32 noundef %80, i32 noundef %83) #12, !dbg !456
  %85 = icmp sgt i32 %84, 0, !dbg !457
    #dbg_value(i1 %85, !418, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !419)
  %86 = call i32 @fflush(ptr noundef nonnull %76) #11, !dbg !458
  %87 = icmp eq i32 %86, 0, !dbg !460
    #dbg_value(i1 poison, !418, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !419)
  %88 = call i32 @fclose(ptr noundef nonnull %76) #11, !dbg !461
  %89 = icmp eq i32 %88, 0, !dbg !463
  %90 = select i1 %89, i1 %87, i1 false, !dbg !464
  %91 = select i1 %90, i1 %85, i1 false, !dbg !464
  %92 = zext i1 %91 to i32, !dbg !464
    #dbg_value(i32 %92, !418, !DIExpression(), !419)
  store i32 %92, ptr @sSaveOk, align 4, !dbg !465
  br i1 %91, label %93, label %94, !dbg !466

93:                                               ; preds = %79
  store i32 %60, ptr @sSequence, align 4, !dbg !468
  store i1 false, ptr @sDirty, align 4, !dbg !470
  br label %94, !dbg !471

94:                                               ; preds = %74, %78, %79, %93
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !472
    #dbg_value(ptr null, !400, !DIExpression(), !473)
  %95 = call i64 @_time64(ptr noundef null) #11, !dbg !475
  %96 = add nsw i64 %95, 5, !dbg !476
  store i64 %96, ptr @sRetryAfter, align 8, !dbg !477
  br label %97, !dbg !478

97:                                               ; preds = %94, %54, %50
  ret i32 %48, !dbg !479
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_AchievementMask() local_unnamed_addr #5 !dbg !480 {
  %1 = load i32, ptr @sMask, align 4, !dbg !481
  ret i32 %1, !dbg !482
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_AchievementSaveOk() local_unnamed_addr #5 !dbg !483 {
  %1 = load i32, ptr @sSaveOk, align 4, !dbg !486
  ret i32 %1, !dbg !487
}

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @fscanf(ptr noundef nonnull %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #7 !dbg !492 {
  %3 = alloca ptr, align 8, !DIAssignID !501
    #dbg_assign(i1 poison, !499, !DIExpression(), !501, ptr %3, !DIExpression(), !502)
    #dbg_value(ptr %0, !496, !DIExpression(), !502)
    #dbg_value(ptr @.str.1, !497, !DIExpression(), !502)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !503
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !504
  %4 = load ptr, ptr %3, align 8, !dbg !505
  %5 = call i32 @__mingw_vfscanf(ptr noundef nonnull %0, ptr noundef nonnull @.str.1, ptr noundef %4) #11, !dbg !506
    #dbg_value(i32 %5, !498, !DIExpression(), !502)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !507
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !508
  ret i32 %5, !dbg !509
}

; Function Attrs: noimplicitfloat
declare !dbg !510 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #6

; Function Attrs: noimplicitfloat
declare !dbg !513 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #6

; Function Attrs: noimplicitfloat
declare !dbg !517 dllimport i32 @_mkdir(ptr noundef) local_unnamed_addr #6

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @snprintf(ptr noundef nonnull %0, i64 %1, ptr nonnull readnone captures(none) %2, ...) unnamed_addr #7 !dbg !521 {
  %4 = alloca ptr, align 8, !DIAssignID !532
    #dbg_assign(i1 poison, !531, !DIExpression(), !532, ptr %4, !DIExpression(), !533)
    #dbg_value(ptr %0, !527, !DIExpression(), !533)
    #dbg_value(i64 1024, !528, !DIExpression(), !533)
    #dbg_value(ptr @.str.4, !529, !DIExpression(), !533)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !534
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !535
  %5 = load ptr, ptr %4, align 8, !dbg !536
  %6 = call i32 @__mingw_vsnprintf(ptr noundef nonnull %0, i64 noundef 1024, ptr noundef nonnull @.str.4, ptr noundef %5) #11, !dbg !537
    #dbg_value(i32 %6, !530, !DIExpression(), !533)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !538
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !539
  ret i32 %6, !dbg !540
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !548 dso_local i32 @__mingw_vfscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: noimplicitfloat
declare !dbg !552 dllimport i64 @_time64(ptr noundef) local_unnamed_addr #6

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @fprintf(ptr noundef nonnull %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #7 !dbg !556 {
  %3 = alloca ptr, align 8, !DIAssignID !562
    #dbg_assign(i1 poison, !561, !DIExpression(), !562, ptr %3, !DIExpression(), !563)
    #dbg_value(ptr %0, !558, !DIExpression(), !563)
    #dbg_value(ptr @.str.6, !559, !DIExpression(), !563)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !564
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !565
  %4 = load ptr, ptr %3, align 8, !dbg !566
  %5 = call i32 @__mingw_vfprintf(ptr noundef nonnull %0, ptr noundef nonnull @.str.6, ptr noundef %4) #11, !dbg !567
    #dbg_value(i32 %5, !560, !DIExpression(), !563)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !568
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !569
  ret i32 %5, !dbg !570
}

; Function Attrs: noimplicitfloat
declare !dbg !571 dso_local i32 @fflush(ptr noundef) local_unnamed_addr #6

; Function Attrs: noimplicitfloat nounwind
declare !dbg !572 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!70, !71, !72, !73, !74, !75, !76}
!llvm.ident = !{!77}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "ranks", scope: !2, file: !3, line: 19, type: !64, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_AchievementRank", scope: !3, file: !3, line: 19, type: !4, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !62, keyInstructions: true)
!3 = !DIFile(filename: "port/src/plat_achievements.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !6}
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = distinct !DICompileUnit(language: DW_LANG_C99, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !9, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/port/src/plat_achievements.c", directory: "/src")
!9 = !{!0, !10, !13, !15, !17, !19, !25, !31, !36, !41, !46, !51, !53, !55, !60}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression())
!11 = distinct !DIGlobalVariable(name: "sPending", scope: !7, file: !3, line: 15, type: !12, isLocal: true, isDefinition: true)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "sMask", scope: !7, file: !3, line: 15, type: !12, isLocal: true, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "sLoaded", scope: !7, file: !3, line: 16, type: !6, isLocal: true, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "sDirty", scope: !7, file: !3, line: 16, type: !6, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "sRetryAfter", scope: !7, file: !3, line: 17, type: !21, isLocal: true, isDefinition: true)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !22, line: 143, baseType: !23)
!22 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time64_t", file: !22, line: 128, baseType: !24)
!24 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !3, line: 36, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 24, elements: !29)
!28 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!29 = !{!30}
!30 = !DISubrange(count: 3)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 136, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 17)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 35, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 80, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 10)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 35, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 48, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 6)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !3, line: 35, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 184, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 23)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "sSequence", scope: !7, file: !3, line: 15, type: !12, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !27, isLocal: true, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !3, line: 39, type: !57, isLocal: true, isDefinition: true)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 160, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 20)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "sSaveOk", scope: !7, file: !3, line: 16, type: !6, isLocal: true, isDefinition: true)
!62 = !{!63}
!63 = !DILocalVariable(name: "index", arg: 1, scope: !2, file: !3, line: 19, type: !6)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 832, elements: !66)
!65 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6)
!66 = !{!67}
!67 = !DISubrange(count: 26)
!68 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!69 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!70 = !{i32 7, !"Dwarf Version", i32 4}
!71 = !{i32 2, !"Debug Info Version", i32 3}
!72 = !{i32 1, !"wchar_size", i32 2}
!73 = !{i32 8, !"PIC Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 1, !"MaxTLSAlign", i32 65536}
!76 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!77 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!78 = !DILocation(line: 0, scope: !2)
!79 = !DILocation(line: 19, column: 341, scope: !2, atomGroup: 2, atomRank: 1)
!80 = !DILocation(line: 19, column: 352, scope: !2)
!81 = !DILocation(line: 19, column: 333, scope: !2)
!82 = !DILocation(line: 19, column: 333, scope: !2, atomGroup: 1, atomRank: 2)
!83 = !DILocation(line: 19, column: 326, scope: !2, atomGroup: 1, atomRank: 1)
!84 = distinct !DISubprogram(name: "Port_AchievementEvaluate", scope: !3, file: !3, line: 21, type: !85, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !88, keyInstructions: true)
!85 = !DISubroutineType(types: !86)
!86 = !{!12, !87, !87, !87, !6, !6, !6, !6, !6, !6}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!88 = !{!89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!89 = !DILocalVariable(name: "ids", arg: 1, scope: !84, file: !3, line: 21, type: !87)
!90 = !DILocalVariable(name: "teams", arg: 2, scope: !84, file: !3, line: 21, type: !87)
!91 = !DILocalVariable(name: "pads", arg: 3, scope: !84, file: !3, line: 21, type: !87)
!92 = !DILocalVariable(name: "n", arg: 4, scope: !84, file: !3, line: 21, type: !6)
!93 = !DILocalVariable(name: "winner", arg: 5, scope: !84, file: !3, line: 21, type: !6)
!94 = !DILocalVariable(name: "form", arg: 6, scope: !84, file: !3, line: 21, type: !6)
!95 = !DILocalVariable(name: "flags", arg: 7, scope: !84, file: !3, line: 21, type: !6)
!96 = !DILocalVariable(name: "reason", arg: 8, scope: !84, file: !3, line: 21, type: !6)
!97 = !DILocalVariable(name: "eligible", arg: 9, scope: !84, file: !3, line: 21, type: !6)
!98 = !DILocalVariable(name: "i", scope: !84, file: !3, line: 22, type: !6)
!99 = !DILocalVariable(name: "solo", scope: !84, file: !3, line: 22, type: !6)
!100 = !DILocalVariable(name: "ours", scope: !84, file: !3, line: 22, type: !6)
!101 = !DILocalVariable(name: "theirs", scope: !84, file: !3, line: 22, type: !6)
!102 = !DILocalVariable(name: "stars", scope: !84, file: !3, line: 22, type: !12)
!103 = !DILocalVariable(name: "star", scope: !104, file: !3, line: 27, type: !6)
!104 = distinct !DILexicalBlock(scope: !105, file: !3, line: 27, column: 8)
!105 = distinct !DILexicalBlock(scope: !106, file: !3, line: 26, column: 6)
!106 = distinct !DILexicalBlock(scope: !107, file: !3, line: 24, column: 18)
!107 = distinct !DILexicalBlock(scope: !108, file: !3, line: 24, column: 2)
!108 = distinct !DILexicalBlock(scope: !84, file: !3, line: 24, column: 2)
!109 = !DILocation(line: 0, scope: !84)
!110 = !DILocation(line: 23, column: 6, scope: !111, atomGroup: 5, atomRank: 2)
!111 = distinct !DILexicalBlock(scope: !84, file: !3, line: 23, column: 5)
!112 = !DILocation(line: 23, column: 14, scope: !111, atomGroup: 5, atomRank: 1)
!113 = !DILocation(line: 25, column: 6, scope: !114)
!114 = distinct !DILexicalBlock(scope: !106, file: !3, line: 25, column: 6)
!115 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 19, atomRank: 1)
!116 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 22, atomRank: 2)
!117 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 22, atomRank: 1)
!118 = !DILocation(line: 27, column: 25, scope: !104)
!119 = !DILocalVariable(name: "id", arg: 1, scope: !120, file: !3, line: 20, type: !6)
!120 = distinct !DISubprogram(name: "dragon", scope: !3, file: !3, line: 20, type: !4, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !121, keyInstructions: true)
!121 = !{!119}
!122 = !DILocation(line: 0, scope: !120, inlinedAt: !123)
!123 = distinct !DILocation(line: 27, column: 18, scope: !104)
!124 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 1, atomRank: 1)
!125 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 3, atomRank: 1)
!126 = distinct !DILexicalBlock(scope: !120, file: !3, line: 20, column: 37)
!127 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 4, atomRank: 1)
!128 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 5, atomRank: 1)
!129 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 6, atomRank: 1)
!130 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 7, atomRank: 1)
!131 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 8, atomRank: 1)
!132 = !DILocation(line: 0, scope: !104)
!133 = !DILocation(line: 27, column: 53, scope: !134)
!134 = distinct !DILexicalBlock(scope: !104, file: !3, line: 27, column: 36)
!135 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 3, atomRank: 1)
!136 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 4, atomRank: 1)
!137 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 47, atomRank: 1)
!138 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 48, atomRank: 2)
!139 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 48, atomRank: 1)
!140 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 49, atomRank: 1)
!141 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 50, atomRank: 1)
!142 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 51, atomRank: 1)
!143 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 52, atomRank: 1)
!144 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 53, atomRank: 1)
!145 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 54, atomRank: 1)
!146 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 55, atomRank: 1)
!147 = !DILocation(line: 27, column: 49, scope: !134)
!148 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 56, atomRank: 2)
!149 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 56, atomRank: 1)
!150 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 57, atomRank: 2)
!151 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 58, atomRank: 2)
!152 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 59, atomRank: 2)
!153 = distinct !DILexicalBlock(scope: !105, file: !3, line: 26, column: 23)
!154 = !DILocation(line: 26, column: 38, scope: !153)
!155 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 60, atomRank: 1)
!156 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 61, atomRank: 1)
!157 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 65, atomRank: 1)
!158 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 66, atomRank: 2)
!159 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 66, atomRank: 1)
!160 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 67, atomRank: 1)
!161 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 68, atomRank: 1)
!162 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 69, atomRank: 1)
!163 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 70, atomRank: 1)
!164 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 71, atomRank: 1)
!165 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 72, atomRank: 1)
!166 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 73, atomRank: 1)
!167 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 74, atomRank: 2)
!168 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 74, atomRank: 1)
!169 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 75, atomRank: 2)
!170 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 76, atomRank: 2)
!171 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 77, atomRank: 2)
!172 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 78, atomRank: 1)
!173 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 79, atomRank: 1)
!174 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 83, atomRank: 1)
!175 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 84, atomRank: 2)
!176 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 84, atomRank: 1)
!177 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 85, atomRank: 1)
!178 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 86, atomRank: 1)
!179 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 87, atomRank: 1)
!180 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 88, atomRank: 1)
!181 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 89, atomRank: 1)
!182 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 90, atomRank: 1)
!183 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 91, atomRank: 1)
!184 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 92, atomRank: 2)
!185 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 92, atomRank: 1)
!186 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 93, atomRank: 2)
!187 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 94, atomRank: 2)
!188 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 95, atomRank: 2)
!189 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 96, atomRank: 1)
!190 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 97, atomRank: 1)
!191 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 101, atomRank: 1)
!192 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 102, atomRank: 2)
!193 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 102, atomRank: 1)
!194 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 103, atomRank: 1)
!195 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 104, atomRank: 1)
!196 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 105, atomRank: 1)
!197 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 106, atomRank: 1)
!198 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 107, atomRank: 1)
!199 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 108, atomRank: 1)
!200 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 109, atomRank: 1)
!201 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 110, atomRank: 2)
!202 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 110, atomRank: 1)
!203 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 111, atomRank: 2)
!204 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 112, atomRank: 2)
!205 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 113, atomRank: 2)
!206 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 114, atomRank: 1)
!207 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 115, atomRank: 1)
!208 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 119, atomRank: 1)
!209 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 120, atomRank: 2)
!210 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 120, atomRank: 1)
!211 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 121, atomRank: 1)
!212 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 122, atomRank: 1)
!213 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 123, atomRank: 1)
!214 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 124, atomRank: 1)
!215 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 125, atomRank: 1)
!216 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 126, atomRank: 1)
!217 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 127, atomRank: 1)
!218 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 128, atomRank: 2)
!219 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 128, atomRank: 1)
!220 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 129, atomRank: 2)
!221 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 130, atomRank: 2)
!222 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 131, atomRank: 2)
!223 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 132, atomRank: 1)
!224 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 133, atomRank: 1)
!225 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 137, atomRank: 1)
!226 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 138, atomRank: 2)
!227 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 138, atomRank: 1)
!228 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 139, atomRank: 1)
!229 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 140, atomRank: 1)
!230 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 141, atomRank: 1)
!231 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 142, atomRank: 1)
!232 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 143, atomRank: 1)
!233 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 144, atomRank: 1)
!234 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 145, atomRank: 1)
!235 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 146, atomRank: 2)
!236 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 146, atomRank: 1)
!237 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 147, atomRank: 2)
!238 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 148, atomRank: 2)
!239 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 149, atomRank: 2)
!240 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 150, atomRank: 1)
!241 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 151, atomRank: 1)
!242 = !DILocation(line: 25, column: 16, scope: !114, atomGroup: 155, atomRank: 1)
!243 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 156, atomRank: 2)
!244 = !DILocation(line: 26, column: 14, scope: !105, atomGroup: 156, atomRank: 1)
!245 = !DILocation(line: 20, column: 27, scope: !120, inlinedAt: !123, atomGroup: 157, atomRank: 1)
!246 = !DILocation(line: 20, column: 172, scope: !126, inlinedAt: !123, atomGroup: 158, atomRank: 1)
!247 = !DILocation(line: 20, column: 154, scope: !126, inlinedAt: !123, atomGroup: 159, atomRank: 1)
!248 = !DILocation(line: 20, column: 127, scope: !126, inlinedAt: !123, atomGroup: 160, atomRank: 1)
!249 = !DILocation(line: 20, column: 109, scope: !126, inlinedAt: !123, atomGroup: 161, atomRank: 1)
!250 = !DILocation(line: 20, column: 91, scope: !126, inlinedAt: !123, atomGroup: 162, atomRank: 1)
!251 = !DILocation(line: 20, column: 74, scope: !126, inlinedAt: !123, atomGroup: 163, atomRank: 1)
!252 = !DILocation(line: 27, column: 49, scope: !134, atomGroup: 164, atomRank: 2)
!253 = !DILocation(line: 27, column: 41, scope: !134, atomGroup: 164, atomRank: 1)
!254 = !DILocation(line: 27, column: 76, scope: !104, atomGroup: 165, atomRank: 2)
!255 = !DILocation(line: 27, column: 93, scope: !104, atomGroup: 166, atomRank: 2)
!256 = !DILocation(line: 26, column: 28, scope: !153, atomGroup: 167, atomRank: 2)
!257 = !DILocation(line: 22, column: 23, scope: !84, atomGroup: 168, atomRank: 1)
!258 = !DILocation(line: 22, column: 41, scope: !84, atomGroup: 169, atomRank: 1)
!259 = !DILocation(line: 29, column: 9, scope: !260, atomGroup: 33, atomRank: 2)
!260 = distinct !DILexicalBlock(scope: !84, file: !3, line: 29, column: 5)
!261 = !DILocation(line: 29, column: 12, scope: !260, atomGroup: 33, atomRank: 1)
!262 = !DILocation(line: 29, column: 38, scope: !260)
!263 = !DILocation(line: 29, column: 50, scope: !260, atomGroup: 36, atomRank: 1)
!264 = !DILocation(line: 31, column: 22, scope: !84, atomGroup: 40, atomRank: 1)
!265 = !DILocation(line: 31, column: 33, scope: !84)
!266 = !DILocation(line: 32, column: 1, scope: !84, atomGroup: 42, atomRank: 1)
!267 = distinct !DISubprogram(name: "Port_AchievementSubmit", scope: !3, file: !3, line: 33, type: !268, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !270, keyInstructions: true)
!268 = !DISubroutineType(types: !269)
!269 = !{null, !12}
!270 = !{!271}
!271 = !DILocalVariable(name: "bits", arg: 1, scope: !267, file: !3, line: 33, type: !12)
!272 = !DILocation(line: 0, scope: !267)
!273 = !DILocation(line: 33, column: 76, scope: !267, atomGroup: 1, atomRank: 2)
!274 = !DILocation(line: 33, column: 44, scope: !267, atomGroup: 1, atomRank: 2)
!275 = !DILocation(line: 33, column: 94, scope: !267, atomGroup: 2, atomRank: 1)
!276 = distinct !DISubprogram(name: "Port_AchievementUpdate", scope: !3, file: !3, line: 40, type: !277, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !279, keyInstructions: true)
!277 = !DISubroutineType(types: !278)
!278 = !{!12}
!279 = !{!280}
!280 = !DILocalVariable(name: "fresh", scope: !276, file: !3, line: 40, type: !12)
!281 = distinct !DIAssignID()
!282 = distinct !DIAssignID()
!283 = !DILocalVariable(name: "path", scope: !284, file: !3, line: 36, type: !310)
!284 = distinct !DILexicalBlock(scope: !285, file: !3, line: 36, column: 63)
!285 = distinct !DILexicalBlock(scope: !286, file: !3, line: 36, column: 38)
!286 = distinct !DILexicalBlock(scope: !287, file: !3, line: 36, column: 38)
!287 = distinct !DISubprogram(name: "load", scope: !3, file: !3, line: 36, type: !288, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !290, keyInstructions: true)
!288 = !DISubroutineType(types: !289)
!289 = !{null}
!290 = !{!291, !283, !292, !293, !294, !295}
!291 = !DILocalVariable(name: "slot", scope: !287, file: !3, line: 36, type: !12)
!292 = !DILocalVariable(name: "seq", scope: !284, file: !3, line: 36, type: !12)
!293 = !DILocalVariable(name: "mask", scope: !284, file: !3, line: 36, type: !12)
!294 = !DILocalVariable(name: "check", scope: !284, file: !3, line: 36, type: !12)
!295 = !DILocalVariable(name: "f", scope: !284, file: !3, line: 36, type: !296)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !297, size: 64)
!297 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !298, line: 34, baseType: !299)
!298 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !298, line: 24, size: 384, align: 64, elements: !300)
!300 = !{!301, !303, !304, !305, !306, !307, !308, !309}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !299, file: !298, line: 25, baseType: !302, size: 64)
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !299, file: !298, line: 26, baseType: !6, size: 32, offset: 64)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !299, file: !298, line: 27, baseType: !302, size: 64, offset: 128)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !299, file: !298, line: 28, baseType: !6, size: 32, offset: 192)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !299, file: !298, line: 29, baseType: !6, size: 32, offset: 224)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !299, file: !298, line: 30, baseType: !6, size: 32, offset: 256)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !299, file: !298, line: 31, baseType: !6, size: 32, offset: 288)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !299, file: !298, line: 32, baseType: !302, size: 64, offset: 320)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 8192, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 1024)
!313 = !DILocation(line: 0, scope: !284, inlinedAt: !314)
!314 = distinct !DILocation(line: 40, column: 66, scope: !315)
!315 = distinct !DILexicalBlock(scope: !276, file: !3, line: 40, column: 57)
!316 = distinct !DIAssignID()
!317 = distinct !DIAssignID()
!318 = distinct !DIAssignID()
!319 = !DILocation(line: 40, column: 58, scope: !315)
!320 = !DILocation(line: 40, column: 57, scope: !315, atomGroup: 1, atomRank: 1)
!321 = !DILocation(line: 0, scope: !287, inlinedAt: !314)
!322 = !DILocation(line: 36, column: 64, scope: !284, inlinedAt: !314)
!323 = !DILocation(line: 36, column: 80, scope: !284, inlinedAt: !314)
!324 = !DILocalVariable(name: "out", arg: 1, scope: !325, file: !3, line: 35, type: !302)
!325 = distinct !DISubprogram(name: "path_for", scope: !3, file: !3, line: 35, type: !326, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !328, keyInstructions: true)
!326 = !DISubroutineType(types: !327)
!327 = !{!6, !302, !12}
!328 = !{!324, !329, !330, !333}
!329 = !DILocalVariable(name: "slot", arg: 2, scope: !325, file: !3, line: 35, type: !12)
!330 = !DILocalVariable(name: "root", scope: !325, file: !3, line: 35, type: !331)
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 64)
!332 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !28)
!333 = !DILocalVariable(name: "n", scope: !325, file: !3, line: 35, type: !6)
!334 = !DILocation(line: 0, scope: !325, inlinedAt: !335)
!335 = distinct !DILocation(line: 36, column: 116, scope: !336, inlinedAt: !314)
!336 = distinct !DILexicalBlock(scope: !284, file: !3, line: 36, column: 115)
!337 = !DILocation(line: 35, column: 63, scope: !325, inlinedAt: !335, atomGroup: 1, atomRank: 2)
!338 = !DILocation(line: 35, column: 93, scope: !339, inlinedAt: !335, atomGroup: 2, atomRank: 2)
!339 = distinct !DILexicalBlock(scope: !325, file: !3, line: 35, column: 92)
!340 = !DILocation(line: 35, column: 97, scope: !339, inlinedAt: !335, atomGroup: 2, atomRank: 1)
!341 = !DILocation(line: 35, column: 100, scope: !339, inlinedAt: !335)
!342 = !DILocation(line: 35, column: 100, scope: !339, inlinedAt: !335, atomGroup: 3, atomRank: 2)
!343 = !DILocation(line: 35, column: 97, scope: !339, inlinedAt: !335, atomGroup: 3, atomRank: 1)
!344 = !DILocation(line: 35, column: 106, scope: !339, inlinedAt: !335)
!345 = !DILocation(line: 35, scope: !325, inlinedAt: !335, atomGroup: 1, atomRank: 1)
!346 = !DILocation(line: 35, column: 119, scope: !325, inlinedAt: !335)
!347 = !DILocation(line: 35, column: 134, scope: !325, inlinedAt: !335, atomGroup: 5, atomRank: 2)
!348 = !DILocation(line: 35, column: 198, scope: !325, inlinedAt: !335, atomGroup: 7, atomRank: 1)
!349 = !DILocation(line: 36, column: 115, scope: !336, inlinedAt: !314, atomGroup: 4, atomRank: 1)
!350 = !DILocation(line: 36, column: 147, scope: !284, inlinedAt: !314, atomGroup: 6, atomRank: 2)
!351 = !DILocation(line: 36, column: 168, scope: !352, inlinedAt: !314, atomGroup: 7, atomRank: 2)
!352 = distinct !DILexicalBlock(scope: !284, file: !3, line: 36, column: 167)
!353 = !DILocation(line: 36, column: 167, scope: !352, inlinedAt: !314, atomGroup: 7, atomRank: 1)
!354 = !DILocation(line: 37, column: 5, scope: !355, inlinedAt: !314)
!355 = distinct !DILexicalBlock(scope: !284, file: !3, line: 37, column: 5)
!356 = !DILocation(line: 37, column: 51, scope: !355, inlinedAt: !314, atomGroup: 9, atomRank: 2)
!357 = !DILocation(line: 37, column: 54, scope: !355, inlinedAt: !314, atomGroup: 9, atomRank: 1)
!358 = !DILocation(line: 37, column: 56, scope: !355, inlinedAt: !314)
!359 = !DILocation(line: 37, column: 72, scope: !355, inlinedAt: !314)
!360 = !DILocation(line: 37, column: 76, scope: !355, inlinedAt: !314)
!361 = !DILocalVariable(name: "seq", arg: 1, scope: !362, file: !3, line: 34, type: !12)
!362 = distinct !DISubprogram(name: "checksum", scope: !3, file: !3, line: 34, type: !363, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !365, keyInstructions: true)
!363 = !DISubroutineType(types: !364)
!364 = !{!12, !12, !12}
!365 = !{!361, !366}
!366 = !DILocalVariable(name: "mask", arg: 2, scope: !362, file: !3, line: 34, type: !12)
!367 = !DILocation(line: 0, scope: !362, inlinedAt: !368)
!368 = distinct !DILocation(line: 37, column: 63, scope: !355, inlinedAt: !314)
!369 = !DILocation(line: 34, column: 82, scope: !362, inlinedAt: !368)
!370 = !DILocation(line: 37, column: 61, scope: !355, inlinedAt: !314, atomGroup: 10, atomRank: 2)
!371 = !DILocation(line: 37, column: 81, scope: !355, inlinedAt: !314, atomGroup: 10, atomRank: 1)
!372 = !DILocation(line: 37, column: 108, scope: !373, inlinedAt: !314, atomGroup: 12, atomRank: 1)
!373 = distinct !DILexicalBlock(scope: !355, file: !3, line: 37, column: 98)
!374 = !DILocation(line: 37, column: 118, scope: !373, inlinedAt: !314, atomGroup: 13, atomRank: 1)
!375 = !DILocation(line: 37, column: 124, scope: !373, inlinedAt: !314)
!376 = !DILocation(line: 37, column: 125, scope: !284, inlinedAt: !314)
!377 = !DILocation(line: 37, column: 135, scope: !285, inlinedAt: !314)
!378 = !DILocation(line: 36, column: 38, scope: !286, inlinedAt: !314, atomGroup: 3, atomRank: 1)
!379 = distinct !{!379, !380, !381}
!380 = !DILocation(line: 36, column: 38, scope: !286, inlinedAt: !314)
!381 = !DILocation(line: 37, column: 135, scope: !286, inlinedAt: !314)
!382 = !DILocation(line: 37, column: 143, scope: !287, inlinedAt: !314, atomGroup: 16, atomRank: 1)
!383 = !DILocation(line: 40, column: 66, scope: !315)
!384 = !DILocation(line: 40, column: 79, scope: !276, atomGroup: 3, atomRank: 2)
!385 = !DILocation(line: 40, column: 115, scope: !276)
!386 = !DILocation(line: 40, column: 114, scope: !276)
!387 = !DILocation(line: 40, column: 113, scope: !276, atomGroup: 2, atomRank: 2)
!388 = !DILocation(line: 0, scope: !276)
!389 = !DILocation(line: 40, column: 124, scope: !390, atomGroup: 4, atomRank: 2)
!390 = distinct !DILexicalBlock(scope: !276, file: !3, line: 40, column: 124)
!391 = !DILocation(line: 40, column: 124, scope: !390, atomGroup: 4, atomRank: 1)
!392 = !DILocation(line: 40, column: 157, scope: !393)
!393 = distinct !DILexicalBlock(scope: !276, file: !3, line: 40, column: 157)
!394 = !DILocation(line: 40, column: 163, scope: !393, atomGroup: 7, atomRank: 1)
!395 = !DILocation(line: 40, column: 136, scope: !396, atomGroup: 5, atomRank: 2)
!396 = distinct !DILexicalBlock(scope: !390, file: !3, line: 40, column: 130)
!397 = !DILocation(line: 40, column: 136, scope: !396, atomGroup: 5, atomRank: 1)
!398 = !DILocation(line: 40, column: 150, scope: !396, atomGroup: 6, atomRank: 1)
!399 = !DILocation(line: 40, column: 171, scope: !393, atomGroup: 8, atomRank: 1)
!400 = !DILocalVariable(name: "_Time", arg: 1, scope: !401, file: !402, line: 230, type: !405)
!401 = distinct !DISubprogram(name: "time", scope: !402, file: !402, line: 230, type: !403, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !406, keyInstructions: true)
!402 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/time.h", directory: "")
!403 = !DISubroutineType(types: !404)
!404 = !{!21, !405}
!405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!406 = !{!400}
!407 = !DILocation(line: 0, scope: !401, inlinedAt: !408)
!408 = distinct !DILocation(line: 40, column: 173, scope: !393)
!409 = !DILocation(line: 230, column: 61, scope: !401, inlinedAt: !408, atomGroup: 1, atomRank: 2)
!410 = !DILocation(line: 40, column: 192, scope: !393)
!411 = !DILocation(line: 40, column: 190, scope: !393, atomGroup: 9, atomRank: 2)
!412 = !DILocation(line: 40, column: 163, scope: !393, atomGroup: 9, atomRank: 1)
!413 = !DILocalVariable(name: "path", scope: !414, file: !3, line: 38, type: !310)
!414 = distinct !DISubprogram(name: "save", scope: !3, file: !3, line: 38, type: !288, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !415, keyInstructions: true)
!415 = !{!413, !416, !417, !418}
!416 = !DILocalVariable(name: "seq", scope: !414, file: !3, line: 38, type: !12)
!417 = !DILocalVariable(name: "f", scope: !414, file: !3, line: 38, type: !296)
!418 = !DILocalVariable(name: "ok", scope: !414, file: !3, line: 38, type: !6)
!419 = !DILocation(line: 0, scope: !414, inlinedAt: !420)
!420 = distinct !DILocation(line: 40, column: 206, scope: !421)
!421 = distinct !DILexicalBlock(scope: !393, file: !3, line: 40, column: 205)
!422 = !DILocation(line: 38, column: 24, scope: !414, inlinedAt: !420)
!423 = !DILocation(line: 38, column: 53, scope: !414, inlinedAt: !420)
!424 = !DILocation(line: 38, column: 62, scope: !414, inlinedAt: !420, atomGroup: 1, atomRank: 2)
!425 = !DILocation(line: 38, column: 101, scope: !426, inlinedAt: !420)
!426 = distinct !DILexicalBlock(scope: !414, file: !3, line: 38, column: 83)
!427 = !DILocation(line: 0, scope: !325, inlinedAt: !428)
!428 = distinct !DILocation(line: 38, column: 84, scope: !426, inlinedAt: !420)
!429 = !DILocation(line: 35, column: 63, scope: !325, inlinedAt: !428, atomGroup: 1, atomRank: 2)
!430 = !DILocation(line: 35, column: 93, scope: !339, inlinedAt: !428, atomGroup: 2, atomRank: 2)
!431 = !DILocation(line: 35, column: 97, scope: !339, inlinedAt: !428, atomGroup: 2, atomRank: 1)
!432 = !DILocation(line: 35, column: 100, scope: !339, inlinedAt: !428)
!433 = !DILocation(line: 35, column: 100, scope: !339, inlinedAt: !428, atomGroup: 3, atomRank: 2)
!434 = !DILocation(line: 35, column: 97, scope: !339, inlinedAt: !428, atomGroup: 3, atomRank: 1)
!435 = !DILocation(line: 35, column: 106, scope: !339, inlinedAt: !428)
!436 = !DILocation(line: 35, scope: !325, inlinedAt: !428, atomGroup: 1, atomRank: 1)
!437 = !DILocation(line: 35, column: 119, scope: !325, inlinedAt: !428)
!438 = !DILocation(line: 35, column: 134, scope: !325, inlinedAt: !428, atomGroup: 5, atomRank: 2)
!439 = !DILocation(line: 35, column: 198, scope: !325, inlinedAt: !428, atomGroup: 7, atomRank: 1)
!440 = !DILocation(line: 38, column: 83, scope: !426, inlinedAt: !420, atomGroup: 2, atomRank: 1)
!441 = !DILocation(line: 38, column: 114, scope: !442, inlinedAt: !420, atomGroup: 3, atomRank: 1)
!442 = distinct !DILexicalBlock(scope: !426, file: !3, line: 38, column: 106)
!443 = !DILocation(line: 38, column: 117, scope: !442, inlinedAt: !420, atomGroup: 4, atomRank: 1)
!444 = !DILocation(line: 38, column: 127, scope: !414, inlinedAt: !420, atomGroup: 5, atomRank: 2)
!445 = !DILocation(line: 38, column: 148, scope: !446, inlinedAt: !420, atomGroup: 6, atomRank: 2)
!446 = distinct !DILexicalBlock(scope: !414, file: !3, line: 38, column: 147)
!447 = !DILocation(line: 38, column: 147, scope: !446, inlinedAt: !420, atomGroup: 6, atomRank: 1)
!448 = !DILocation(line: 38, column: 158, scope: !449, inlinedAt: !420, atomGroup: 7, atomRank: 1)
!449 = distinct !DILexicalBlock(scope: !446, file: !3, line: 38, column: 150)
!450 = !DILocation(line: 38, column: 161, scope: !449, inlinedAt: !420, atomGroup: 8, atomRank: 1)
!451 = !DILocation(line: 39, column: 42, scope: !414, inlinedAt: !420)
!452 = !DILocation(line: 0, scope: !362, inlinedAt: !453)
!453 = distinct !DILocation(line: 39, column: 48, scope: !414, inlinedAt: !420)
!454 = !DILocation(line: 34, column: 82, scope: !362, inlinedAt: !453)
!455 = !DILocation(line: 34, column: 76, scope: !362, inlinedAt: !453, atomGroup: 1, atomRank: 2)
!456 = !DILocation(line: 39, column: 5, scope: !414, inlinedAt: !420)
!457 = !DILocation(line: 39, column: 68, scope: !414, inlinedAt: !420, atomGroup: 9, atomRank: 3)
!458 = !DILocation(line: 39, column: 74, scope: !459, inlinedAt: !420)
!459 = distinct !DILexicalBlock(scope: !414, file: !3, line: 39, column: 74)
!460 = !DILocation(line: 39, column: 83, scope: !459, inlinedAt: !420, atomGroup: 10, atomRank: 2)
!461 = !DILocation(line: 39, column: 95, scope: !462, inlinedAt: !420)
!462 = distinct !DILexicalBlock(scope: !414, file: !3, line: 39, column: 95)
!463 = !DILocation(line: 39, column: 104, scope: !462, inlinedAt: !420, atomGroup: 12, atomRank: 2)
!464 = !DILocation(line: 39, column: 104, scope: !462, inlinedAt: !420, atomGroup: 12, atomRank: 1)
!465 = !DILocation(line: 39, column: 120, scope: !414, inlinedAt: !420, atomGroup: 14, atomRank: 1)
!466 = !DILocation(line: 39, column: 127, scope: !467, inlinedAt: !420, atomGroup: 15, atomRank: 1)
!467 = distinct !DILexicalBlock(scope: !414, file: !3, line: 39, column: 127)
!468 = !DILocation(line: 39, column: 140, scope: !469, inlinedAt: !420, atomGroup: 16, atomRank: 1)
!469 = distinct !DILexicalBlock(scope: !467, file: !3, line: 39, column: 130)
!470 = !DILocation(line: 39, column: 151, scope: !469, inlinedAt: !420, atomGroup: 17, atomRank: 1)
!471 = !DILocation(line: 39, column: 154, scope: !469, inlinedAt: !420)
!472 = !DILocation(line: 39, column: 155, scope: !414, inlinedAt: !420)
!473 = !DILocation(line: 0, scope: !401, inlinedAt: !474)
!474 = distinct !DILocation(line: 40, column: 225, scope: !421)
!475 = !DILocation(line: 230, column: 61, scope: !401, inlinedAt: !474, atomGroup: 1, atomRank: 2)
!476 = !DILocation(line: 40, column: 242, scope: !421, atomGroup: 10, atomRank: 2)
!477 = !DILocation(line: 40, column: 224, scope: !421, atomGroup: 10, atomRank: 1)
!478 = !DILocation(line: 40, column: 245, scope: !421)
!479 = !DILocation(line: 40, column: 246, scope: !276, atomGroup: 12, atomRank: 1)
!480 = distinct !DISubprogram(name: "Port_AchievementMask", scope: !3, file: !3, line: 41, type: !277, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!481 = !DILocation(line: 41, column: 44, scope: !480, atomGroup: 1, atomRank: 2)
!482 = !DILocation(line: 41, column: 37, scope: !480, atomGroup: 1, atomRank: 1)
!483 = distinct !DISubprogram(name: "Port_AchievementSaveOk", scope: !3, file: !3, line: 42, type: !484, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!484 = !DISubroutineType(types: !485)
!485 = !{!6}
!486 = !DILocation(line: 42, column: 41, scope: !483, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 42, column: 34, scope: !483, atomGroup: 1, atomRank: 1)
!488 = !DISubprogram(name: "fopen", scope: !298, file: !298, line: 654, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubroutineType(types: !490)
!490 = !{!296, !491, !491}
!491 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !331)
!492 = distinct !DISubprogram(name: "fscanf", scope: !298, file: !298, line: 298, type: !493, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !495, keyInstructions: true)
!493 = !DISubroutineType(types: !494)
!494 = !{!6, !296, !331, null}
!495 = !{!496, !497, !498, !499}
!496 = !DILocalVariable(name: "__stream", arg: 1, scope: !492, file: !298, line: 298, type: !296)
!497 = !DILocalVariable(name: "__format", arg: 2, scope: !492, file: !298, line: 298, type: !331)
!498 = !DILocalVariable(name: "__retval", scope: !492, file: !298, line: 300, type: !6)
!499 = !DILocalVariable(name: "__local_argv", scope: !492, file: !298, line: 301, type: !500)
!500 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !3, baseType: !302)
!501 = distinct !DIAssignID()
!502 = !DILocation(line: 0, scope: !492)
!503 = !DILocation(line: 301, column: 3, scope: !492)
!504 = !DILocation(line: 301, column: 35, scope: !492)
!505 = !DILocation(line: 302, column: 51, scope: !492)
!506 = !DILocation(line: 302, column: 14, scope: !492, atomGroup: 1, atomRank: 2)
!507 = !DILocation(line: 303, column: 3, scope: !492)
!508 = !DILocation(line: 305, column: 1, scope: !492)
!509 = !DILocation(line: 304, column: 3, scope: !492, atomGroup: 3, atomRank: 1)
!510 = !DISubprogram(name: "fclose", scope: !298, file: !298, line: 633, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!511 = !DISubroutineType(types: !512)
!512 = !{!6, !296}
!513 = !DISubprogram(name: "getenv", scope: !514, file: !514, line: 441, type: !515, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!514 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!515 = !DISubroutineType(types: !516)
!516 = !{!302, !331}
!517 = !DISubprogram(name: "_mkdir", scope: !518, file: !518, line: 32, type: !519, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!518 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/direct.h", directory: "")
!519 = !DISubroutineType(types: !520)
!520 = !{!6, !331}
!521 = distinct !DISubprogram(name: "snprintf", scope: !298, file: !298, line: 437, type: !522, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !526, keyInstructions: true)
!522 = !DISubroutineType(types: !523)
!523 = !{!6, !302, !524, !331, null}
!524 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !22, line: 40, baseType: !525)
!525 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!526 = !{!527, !528, !529, !530, !531}
!527 = !DILocalVariable(name: "__stream", arg: 1, scope: !521, file: !298, line: 437, type: !302)
!528 = !DILocalVariable(name: "__n", arg: 2, scope: !521, file: !298, line: 437, type: !524)
!529 = !DILocalVariable(name: "__format", arg: 3, scope: !521, file: !298, line: 437, type: !331)
!530 = !DILocalVariable(name: "__retval", scope: !521, file: !298, line: 439, type: !6)
!531 = !DILocalVariable(name: "__local_argv", scope: !521, file: !298, line: 440, type: !500)
!532 = distinct !DIAssignID()
!533 = !DILocation(line: 0, scope: !521)
!534 = !DILocation(line: 440, column: 3, scope: !521)
!535 = !DILocation(line: 440, column: 35, scope: !521)
!536 = !DILocation(line: 441, column: 58, scope: !521)
!537 = !DILocation(line: 441, column: 14, scope: !521, atomGroup: 1, atomRank: 2)
!538 = !DILocation(line: 442, column: 3, scope: !521)
!539 = !DILocation(line: 444, column: 1, scope: !521)
!540 = !DILocation(line: 443, column: 3, scope: !521, atomGroup: 3, atomRank: 1)
!541 = !DISubprogram(name: "__mingw_vsnprintf", scope: !298, file: !298, line: 163, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{!6, !544, !524, !491, !545}
!544 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !302)
!545 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !546, line: 31, baseType: !547)
!546 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!547 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !546, line: 24, baseType: !500)
!548 = !DISubprogram(name: "__mingw_vfscanf", scope: !298, file: !298, line: 159, type: !549, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!549 = !DISubroutineType(types: !550)
!550 = !{!6, !551, !491, !545}
!551 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !296)
!552 = !DISubprogram(name: "_time64", scope: !402, file: !402, line: 171, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DISubroutineType(types: !554)
!554 = !{!23, !555}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!556 = distinct !DISubprogram(name: "fprintf", scope: !298, file: !298, line: 343, type: !493, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !557, keyInstructions: true)
!557 = !{!558, !559, !560, !561}
!558 = !DILocalVariable(name: "__stream", arg: 1, scope: !556, file: !298, line: 343, type: !296)
!559 = !DILocalVariable(name: "__format", arg: 2, scope: !556, file: !298, line: 343, type: !331)
!560 = !DILocalVariable(name: "__retval", scope: !556, file: !298, line: 345, type: !6)
!561 = !DILocalVariable(name: "__local_argv", scope: !556, file: !298, line: 346, type: !500)
!562 = distinct !DIAssignID()
!563 = !DILocation(line: 0, scope: !556)
!564 = !DILocation(line: 346, column: 3, scope: !556)
!565 = !DILocation(line: 346, column: 35, scope: !556)
!566 = !DILocation(line: 347, column: 52, scope: !556)
!567 = !DILocation(line: 347, column: 14, scope: !556, atomGroup: 1, atomRank: 2)
!568 = !DILocation(line: 348, column: 3, scope: !556)
!569 = !DILocation(line: 350, column: 1, scope: !556)
!570 = !DILocation(line: 349, column: 3, scope: !556, atomGroup: 3, atomRank: 1)
!571 = !DISubprogram(name: "fflush", scope: !298, file: !298, line: 642, type: !511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!572 = !DISubprogram(name: "__mingw_vfprintf", scope: !298, file: !298, line: 179, type: !549, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
