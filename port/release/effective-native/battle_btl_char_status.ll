; ModuleID = '/src/src/battle/btl_char_status.c'
source_filename = "/src/src/battle/btl_char_status.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlStatMod = type { [2 x i8], [2 x i8], [2 x i8], [2 x i8], [2 x i8], [2 x i8], i8, [3 x i8], [2 x i32] }

@gBtlStatCurve = external local_unnamed_addr global [13 x [3 x float]], align 16
@switch.table.BtlStat_GetMod = private unnamed_addr constant [4 x i32] [i32 88, i32 113, i32 114, i32 115], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStat_ClearSlotOn(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !14 {
    #dbg_value(ptr %0, !94, !DIExpression(), !98)
    #dbg_value(i32 %1, !95, !DIExpression(), !98)
    #dbg_value(i32 %2, !96, !DIExpression(), !98)
    #dbg_value(i32 %1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !98)
  %4 = tail call i32 @BtlSkill_GetStatKind(ptr noundef %0, i32 noundef %1) #5, !dbg !99
  %5 = icmp eq i32 %4, %2, !dbg !101
  br i1 %5, label %6, label %11, !dbg !102

6:                                                ; preds = %3
  %7 = icmp ne i32 %1, 0, !dbg !103
    #dbg_value(i1 %7, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !98)
    #dbg_value(i1 %7, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !98)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3640, !dbg !104
  %9 = zext i1 %7 to i64, !dbg !106
  %10 = getelementptr inbounds nuw i32, ptr %8, i64 %9, !dbg !106
  store i32 0, ptr %10, align 4, !dbg !107
  br label %11, !dbg !108

11:                                               ; preds = %6, %3
  ret void, !dbg !109
}

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local i32 @BtlSkill_GetStatKind(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStat_EndKind2(ptr noundef initializes((3632, 3636), (3924, 3926), (3948, 3950), (3972, 3974), (3996, 3998)) %0) local_unnamed_addr #0 !dbg !113 {
    #dbg_value(ptr %0, !117, !DIExpression(), !119)
    #dbg_value(i32 0, !118, !DIExpression(), !119)
    #dbg_value(i64 0, !118, !DIExpression(), !119)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3924, !dbg !120
  store i8 0, ptr %2, align 4, !dbg !123
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3925, !dbg !124
  store i8 0, ptr %3, align 1, !dbg !125
    #dbg_value(i64 1, !118, !DIExpression(), !119)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3948, !dbg !120
  store i8 0, ptr %4, align 4, !dbg !126
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3949, !dbg !124
  store i8 0, ptr %5, align 1, !dbg !127
    #dbg_value(i64 2, !118, !DIExpression(), !119)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3972, !dbg !120
  store i8 0, ptr %6, align 4, !dbg !128
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3973, !dbg !124
  store i8 0, ptr %7, align 1, !dbg !129
    #dbg_value(i64 3, !118, !DIExpression(), !119)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3996, !dbg !120
  store i8 0, ptr %8, align 4, !dbg !130
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3997, !dbg !124
  store i8 0, ptr %9, align 1, !dbg !131
    #dbg_value(i64 4, !118, !DIExpression(), !119)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3632, !dbg !132
  store i32 0, ptr %10, align 4, !dbg !133
    #dbg_value(ptr %0, !94, !DIExpression(), !134)
    #dbg_value(i32 0, !95, !DIExpression(), !134)
    #dbg_value(i32 2, !96, !DIExpression(), !134)
    #dbg_value(i32 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !134)
  %11 = tail call i32 @BtlSkill_GetStatKind(ptr noundef %0, i32 noundef 0) #5, !dbg !136
  %12 = icmp eq i32 %11, 2, !dbg !137
  br i1 %12, label %13, label %15, !dbg !138

13:                                               ; preds = %1
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !134)
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !134)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3640, !dbg !139
  store i32 0, ptr %14, align 4, !dbg !140
  br label %15, !dbg !141

15:                                               ; preds = %1, %13
    #dbg_value(ptr %0, !94, !DIExpression(), !142)
    #dbg_value(i32 1, !95, !DIExpression(), !142)
    #dbg_value(i32 2, !96, !DIExpression(), !142)
    #dbg_value(i32 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !142)
  %16 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !144
  %17 = icmp eq i32 %16, 2, !dbg !145
  br i1 %17, label %18, label %20, !dbg !146

18:                                               ; preds = %15
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !142)
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !142)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !147
  store i32 0, ptr %19, align 4, !dbg !148
  br label %20, !dbg !149

20:                                               ; preds = %15, %18
  ret void, !dbg !150
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStat_EndKind3(ptr noundef initializes((3636, 3640), (3926, 3928), (3950, 3952), (3974, 3976), (3998, 4000)) %0) local_unnamed_addr #0 !dbg !151 {
    #dbg_value(ptr %0, !153, !DIExpression(), !155)
    #dbg_value(i32 0, !154, !DIExpression(), !155)
    #dbg_value(i64 0, !154, !DIExpression(), !155)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3926, !dbg !156
  store i8 0, ptr %2, align 2, !dbg !159
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3927, !dbg !160
  store i8 0, ptr %3, align 1, !dbg !161
    #dbg_value(i64 1, !154, !DIExpression(), !155)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3950, !dbg !156
  store i8 0, ptr %4, align 2, !dbg !162
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3951, !dbg !160
  store i8 0, ptr %5, align 1, !dbg !163
    #dbg_value(i64 2, !154, !DIExpression(), !155)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3974, !dbg !156
  store i8 0, ptr %6, align 2, !dbg !164
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3975, !dbg !160
  store i8 0, ptr %7, align 1, !dbg !165
    #dbg_value(i64 3, !154, !DIExpression(), !155)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3998, !dbg !156
  store i8 0, ptr %8, align 2, !dbg !166
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3999, !dbg !160
  store i8 0, ptr %9, align 1, !dbg !167
    #dbg_value(i64 4, !154, !DIExpression(), !155)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3636, !dbg !168
  store i32 0, ptr %10, align 4, !dbg !169
    #dbg_value(ptr %0, !94, !DIExpression(), !170)
    #dbg_value(i32 0, !95, !DIExpression(), !170)
    #dbg_value(i32 3, !96, !DIExpression(), !170)
    #dbg_value(i32 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !170)
  %11 = tail call i32 @BtlSkill_GetStatKind(ptr noundef %0, i32 noundef 0) #5, !dbg !172
  %12 = icmp eq i32 %11, 3, !dbg !173
  br i1 %12, label %13, label %15, !dbg !174

13:                                               ; preds = %1
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !170)
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !170)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3640, !dbg !175
  store i32 0, ptr %14, align 4, !dbg !176
  br label %15, !dbg !177

15:                                               ; preds = %1, %13
    #dbg_value(ptr %0, !94, !DIExpression(), !178)
    #dbg_value(i32 1, !95, !DIExpression(), !178)
    #dbg_value(i32 3, !96, !DIExpression(), !178)
    #dbg_value(i32 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !178)
  %16 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !180
  %17 = icmp eq i32 %16, 3, !dbg !181
  br i1 %17, label %18, label %20, !dbg !182

18:                                               ; preds = %15
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !178)
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !178)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !183
  store i32 0, ptr %19, align 4, !dbg !184
  br label %20, !dbg !185

20:                                               ; preds = %15, %18
  ret void, !dbg !186
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStat_EndKind4(ptr noundef initializes((3928, 3930), (3952, 3954), (3976, 3978), (4000, 4002)) %0) local_unnamed_addr #0 !dbg !187 {
    #dbg_value(ptr %0, !189, !DIExpression(), !191)
    #dbg_value(i32 0, !190, !DIExpression(), !191)
    #dbg_value(i64 0, !190, !DIExpression(), !191)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3928, !dbg !192
  store i8 0, ptr %2, align 4, !dbg !195
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3929, !dbg !196
  store i8 0, ptr %3, align 1, !dbg !197
    #dbg_value(i64 1, !190, !DIExpression(), !191)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3952, !dbg !192
  store i8 0, ptr %4, align 4, !dbg !198
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3953, !dbg !196
  store i8 0, ptr %5, align 1, !dbg !199
    #dbg_value(i64 2, !190, !DIExpression(), !191)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3976, !dbg !192
  store i8 0, ptr %6, align 4, !dbg !200
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3977, !dbg !196
  store i8 0, ptr %7, align 1, !dbg !201
    #dbg_value(i64 3, !190, !DIExpression(), !191)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4000, !dbg !192
  store i8 0, ptr %8, align 4, !dbg !202
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4001, !dbg !196
  store i8 0, ptr %9, align 1, !dbg !203
    #dbg_value(i64 4, !190, !DIExpression(), !191)
    #dbg_value(ptr %0, !94, !DIExpression(), !204)
    #dbg_value(i32 0, !95, !DIExpression(), !204)
    #dbg_value(i32 4, !96, !DIExpression(), !204)
    #dbg_value(i32 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !204)
  %10 = tail call i32 @BtlSkill_GetStatKind(ptr noundef %0, i32 noundef 0) #5, !dbg !206
  %11 = icmp eq i32 %10, 4, !dbg !207
  br i1 %11, label %12, label %14, !dbg !208

12:                                               ; preds = %1
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !204)
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !204)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3640, !dbg !209
  store i32 0, ptr %13, align 4, !dbg !210
  br label %14, !dbg !211

14:                                               ; preds = %1, %12
    #dbg_value(ptr %0, !94, !DIExpression(), !212)
    #dbg_value(i32 1, !95, !DIExpression(), !212)
    #dbg_value(i32 4, !96, !DIExpression(), !212)
    #dbg_value(i32 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !212)
  %15 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !214
  %16 = icmp eq i32 %15, 4, !dbg !215
  br i1 %16, label %17, label %19, !dbg !216

17:                                               ; preds = %14
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !212)
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !212)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !217
  store i32 0, ptr %18, align 4, !dbg !218
  br label %19, !dbg !219

19:                                               ; preds = %14, %17
  ret void, !dbg !220
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlStat_ClearPenalty(ptr noundef writeonly captures(none) initializes((3930, 3932), (3954, 3956), (3978, 3980), (4002, 4004)) %0) local_unnamed_addr #2 !dbg !221 {
    #dbg_value(ptr %0, !223, !DIExpression(), !225)
    #dbg_value(i32 0, !224, !DIExpression(), !225)
    #dbg_value(i64 0, !224, !DIExpression(), !225)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3930, !dbg !226
  store i8 0, ptr %2, align 2, !dbg !229
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3931, !dbg !230
  store i8 0, ptr %3, align 1, !dbg !231
    #dbg_value(i64 1, !224, !DIExpression(), !225)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3954, !dbg !226
  store i8 0, ptr %4, align 2, !dbg !232
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3955, !dbg !230
  store i8 0, ptr %5, align 1, !dbg !233
    #dbg_value(i64 2, !224, !DIExpression(), !225)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3978, !dbg !226
  store i8 0, ptr %6, align 2, !dbg !234
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3979, !dbg !230
  store i8 0, ptr %7, align 1, !dbg !235
    #dbg_value(i64 3, !224, !DIExpression(), !225)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4002, !dbg !226
  store i8 0, ptr %8, align 2, !dbg !236
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4003, !dbg !230
  store i8 0, ptr %9, align 1, !dbg !237
    #dbg_value(i64 4, !224, !DIExpression(), !225)
  ret void, !dbg !238
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlStat_ClearFrameMods(ptr noundef writeonly captures(none) initializes((3932, 3933), (3956, 3957), (3980, 3981), (4004, 4005)) %0) local_unnamed_addr #2 !dbg !239 {
    #dbg_value(ptr %0, !241, !DIExpression(), !243)
    #dbg_value(i32 3, !242, !DIExpression(), !243)
    #dbg_value(i64 3, !242, !DIExpression(), !243)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4004, !dbg !244
  store i8 0, ptr %2, align 4, !dbg !247
    #dbg_value(i64 2, !242, !DIExpression(), !243)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3980, !dbg !244
  store i8 0, ptr %3, align 4, !dbg !248
    #dbg_value(i64 1, !242, !DIExpression(), !243)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3956, !dbg !244
  store i8 0, ptr %4, align 4, !dbg !249
    #dbg_value(i64 0, !242, !DIExpression(), !243)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3932, !dbg !244
  store i8 0, ptr %5, align 4, !dbg !250
    #dbg_value(i64 -1, !242, !DIExpression(), !243)
  ret void, !dbg !251
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlStat_Reset(ptr noundef writeonly captures(none) initializes((3920, 3933), (3936, 3957), (3960, 3981), (3984, 4005), (4008, 4016)) %0) local_unnamed_addr #2 !dbg !252 {
    #dbg_value(ptr %0, !254, !DIExpression(), !257)
    #dbg_value(i32 0, !255, !DIExpression(), !257)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3920
    #dbg_value(i32 0, !255, !DIExpression(), !257)
    #dbg_value(i64 0, !255, !DIExpression(), !257)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3922
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3924
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3926
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3928
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3930
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3936
    #dbg_value(i32 0, !256, !DIExpression(), !257)
    #dbg_value(i64 0, !256, !DIExpression(), !257)
  store i8 0, ptr %2, align 1, !dbg !258
  store i8 0, ptr %3, align 1, !dbg !263
  store i8 0, ptr %4, align 1, !dbg !264
  store i8 0, ptr %5, align 1, !dbg !265
  store i8 0, ptr %6, align 1, !dbg !266
  store i8 0, ptr %7, align 1, !dbg !267
  store i32 0, ptr %8, align 4, !dbg !268
    #dbg_value(i64 1, !256, !DIExpression(), !257)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3921, !dbg !269
  store i8 0, ptr %9, align 1, !dbg !270
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3923, !dbg !271
  store i8 0, ptr %10, align 1, !dbg !272
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3925, !dbg !273
  store i8 0, ptr %11, align 1, !dbg !274
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3927, !dbg !275
  store i8 0, ptr %12, align 1, !dbg !276
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3929, !dbg !277
  store i8 0, ptr %13, align 1, !dbg !278
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3931, !dbg !279
  store i8 0, ptr %14, align 1, !dbg !280
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3940, !dbg !281
  store i32 0, ptr %15, align 4, !dbg !282
    #dbg_value(i64 2, !256, !DIExpression(), !257)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3932, !dbg !283
  store i8 0, ptr %16, align 4, !dbg !284
    #dbg_value(i64 1, !255, !DIExpression(), !257)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3944
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3946
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3948
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3950
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3952
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3954
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3960
    #dbg_value(i32 0, !256, !DIExpression(), !257)
    #dbg_value(i64 0, !256, !DIExpression(), !257)
  store i8 0, ptr %17, align 4, !dbg !285
  store i8 0, ptr %18, align 2, !dbg !286
  store i8 0, ptr %19, align 4, !dbg !287
  store i8 0, ptr %20, align 2, !dbg !288
  store i8 0, ptr %21, align 4, !dbg !289
  store i8 0, ptr %22, align 2, !dbg !290
  store i32 0, ptr %23, align 4, !dbg !291
    #dbg_value(i64 1, !256, !DIExpression(), !257)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3945, !dbg !269
  store i8 0, ptr %24, align 1, !dbg !292
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3947, !dbg !271
  store i8 0, ptr %25, align 1, !dbg !293
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3949, !dbg !273
  store i8 0, ptr %26, align 1, !dbg !294
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 3951, !dbg !275
  store i8 0, ptr %27, align 1, !dbg !295
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3953, !dbg !277
  store i8 0, ptr %28, align 1, !dbg !296
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3955, !dbg !279
  store i8 0, ptr %29, align 1, !dbg !297
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3964, !dbg !281
  store i32 0, ptr %30, align 4, !dbg !298
    #dbg_value(i64 2, !256, !DIExpression(), !257)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3956, !dbg !283
  store i8 0, ptr %31, align 4, !dbg !299
    #dbg_value(i64 2, !255, !DIExpression(), !257)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3968
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3970
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3972
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3974
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 3976
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3978
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3984
    #dbg_value(i32 0, !256, !DIExpression(), !257)
    #dbg_value(i64 0, !256, !DIExpression(), !257)
  store i8 0, ptr %32, align 4, !dbg !300
  store i8 0, ptr %33, align 2, !dbg !301
  store i8 0, ptr %34, align 4, !dbg !302
  store i8 0, ptr %35, align 2, !dbg !303
  store i8 0, ptr %36, align 4, !dbg !304
  store i8 0, ptr %37, align 2, !dbg !305
  store i32 0, ptr %38, align 4, !dbg !306
    #dbg_value(i64 1, !256, !DIExpression(), !257)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3969, !dbg !269
  store i8 0, ptr %39, align 1, !dbg !307
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 3971, !dbg !271
  store i8 0, ptr %40, align 1, !dbg !308
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 3973, !dbg !273
  store i8 0, ptr %41, align 1, !dbg !309
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 3975, !dbg !275
  store i8 0, ptr %42, align 1, !dbg !310
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 3977, !dbg !277
  store i8 0, ptr %43, align 1, !dbg !311
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 3979, !dbg !279
  store i8 0, ptr %44, align 1, !dbg !312
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 3988, !dbg !281
  store i32 0, ptr %45, align 4, !dbg !313
    #dbg_value(i64 2, !256, !DIExpression(), !257)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3980, !dbg !283
  store i8 0, ptr %46, align 4, !dbg !314
    #dbg_value(i64 3, !255, !DIExpression(), !257)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 3992
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 3994
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 3996
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 3998
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 4000
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4002
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 4008
    #dbg_value(i32 0, !256, !DIExpression(), !257)
    #dbg_value(i64 0, !256, !DIExpression(), !257)
  store i8 0, ptr %47, align 4, !dbg !315
  store i8 0, ptr %48, align 2, !dbg !316
  store i8 0, ptr %49, align 4, !dbg !317
  store i8 0, ptr %50, align 2, !dbg !318
  store i8 0, ptr %51, align 4, !dbg !319
  store i8 0, ptr %52, align 2, !dbg !320
  store i32 0, ptr %53, align 4, !dbg !321
    #dbg_value(i64 1, !256, !DIExpression(), !257)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 3993, !dbg !269
  store i8 0, ptr %54, align 1, !dbg !322
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 3995, !dbg !271
  store i8 0, ptr %55, align 1, !dbg !323
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3997, !dbg !273
  store i8 0, ptr %56, align 1, !dbg !324
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3999, !dbg !275
  store i8 0, ptr %57, align 1, !dbg !325
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 4001, !dbg !277
  store i8 0, ptr %58, align 1, !dbg !326
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 4003, !dbg !279
  store i8 0, ptr %59, align 1, !dbg !327
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 4012, !dbg !281
  store i32 0, ptr %60, align 4, !dbg !328
    #dbg_value(i64 2, !256, !DIExpression(), !257)
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 4004, !dbg !283
  store i8 0, ptr %61, align 4, !dbg !329
    #dbg_value(i64 4, !255, !DIExpression(), !257)
  ret void, !dbg !330
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStat_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !331 {
    #dbg_value(ptr %0, !333, !DIExpression(), !336)
    #dbg_value(i32 0, !334, !DIExpression(), !336)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3640
    #dbg_value(i32 0, !334, !DIExpression(), !336)
    #dbg_value(i64 0, !334, !DIExpression(), !336)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3936
    #dbg_value(i32 0, !335, !DIExpression(), !336)
    #dbg_value(i64 0, !335, !DIExpression(), !336)
  %4 = load i32, ptr %3, align 4, !dbg !337
  %5 = add nsw i32 %4, -1, !dbg !342
  store i32 %5, ptr %3, align 4, !dbg !343
  %6 = icmp slt i32 %4, 2, !dbg !344
  br i1 %6, label %7, label %12, !dbg !346

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3922
  store i32 0, ptr %3, align 4, !dbg !347
  store i8 0, ptr %8, align 2, !dbg !349
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 0, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %9 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !352
  %10 = icmp eq i32 %9, 1, !dbg !353
  br i1 %10, label %11, label %12, !dbg !354

11:                                               ; preds = %7
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  store i32 0, ptr %2, align 4, !dbg !355
  br label %12, !dbg !356

12:                                               ; preds = %11, %7, %1
    #dbg_value(i64 1, !335, !DIExpression(), !336)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3940, !dbg !357
  %14 = load i32, ptr %13, align 4, !dbg !337
  %15 = add nsw i32 %14, -1, !dbg !358
  store i32 %15, ptr %13, align 4, !dbg !359
  %16 = icmp slt i32 %14, 2, !dbg !360
  br i1 %16, label %17, label %23, !dbg !361

17:                                               ; preds = %12
  store i32 0, ptr %13, align 4, !dbg !362
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3923, !dbg !363
  store i8 0, ptr %18, align 1, !dbg !364
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 1, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %19 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !352
  %20 = icmp eq i32 %19, 1, !dbg !365
  br i1 %20, label %21, label %23, !dbg !366

21:                                               ; preds = %17
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !367
  store i32 0, ptr %22, align 4, !dbg !368
  br label %23, !dbg !356

23:                                               ; preds = %21, %17, %12
    #dbg_value(i64 2, !335, !DIExpression(), !336)
    #dbg_value(i64 1, !334, !DIExpression(), !336)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3960
    #dbg_value(i32 0, !335, !DIExpression(), !336)
    #dbg_value(i64 0, !335, !DIExpression(), !336)
  %25 = load i32, ptr %24, align 4, !dbg !337
  %26 = add nsw i32 %25, -1, !dbg !369
  store i32 %26, ptr %24, align 4, !dbg !370
  %27 = icmp slt i32 %25, 2, !dbg !371
  br i1 %27, label %28, label %33, !dbg !372

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3946
  store i32 0, ptr %24, align 4, !dbg !373
  store i8 0, ptr %29, align 2, !dbg !374
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 0, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %30 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !352
  %31 = icmp eq i32 %30, 1, !dbg !375
  br i1 %31, label %32, label %33, !dbg !376

32:                                               ; preds = %28
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  store i32 0, ptr %2, align 4, !dbg !377
  br label %33, !dbg !356

33:                                               ; preds = %32, %28, %23
    #dbg_value(i64 1, !335, !DIExpression(), !336)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3964, !dbg !357
  %35 = load i32, ptr %34, align 4, !dbg !337
  %36 = add nsw i32 %35, -1, !dbg !378
  store i32 %36, ptr %34, align 4, !dbg !379
  %37 = icmp slt i32 %35, 2, !dbg !380
  br i1 %37, label %38, label %44, !dbg !381

38:                                               ; preds = %33
  store i32 0, ptr %34, align 4, !dbg !382
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3947, !dbg !363
  store i8 0, ptr %39, align 1, !dbg !383
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 1, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %40 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !352
  %41 = icmp eq i32 %40, 1, !dbg !384
  br i1 %41, label %42, label %44, !dbg !385

42:                                               ; preds = %38
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !367
  store i32 0, ptr %43, align 4, !dbg !386
  br label %44, !dbg !356

44:                                               ; preds = %42, %38, %33
    #dbg_value(i64 2, !335, !DIExpression(), !336)
    #dbg_value(i64 2, !334, !DIExpression(), !336)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 3984
    #dbg_value(i32 0, !335, !DIExpression(), !336)
    #dbg_value(i64 0, !335, !DIExpression(), !336)
  %46 = load i32, ptr %45, align 4, !dbg !337
  %47 = add nsw i32 %46, -1, !dbg !387
  store i32 %47, ptr %45, align 4, !dbg !388
  %48 = icmp slt i32 %46, 2, !dbg !389
  br i1 %48, label %49, label %54, !dbg !390

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 3970
  store i32 0, ptr %45, align 4, !dbg !391
  store i8 0, ptr %50, align 2, !dbg !392
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 0, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %51 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !352
  %52 = icmp eq i32 %51, 1, !dbg !393
  br i1 %52, label %53, label %54, !dbg !394

53:                                               ; preds = %49
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  store i32 0, ptr %2, align 4, !dbg !395
  br label %54, !dbg !356

54:                                               ; preds = %53, %49, %44
    #dbg_value(i64 1, !335, !DIExpression(), !336)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 3988, !dbg !357
  %56 = load i32, ptr %55, align 4, !dbg !337
  %57 = add nsw i32 %56, -1, !dbg !396
  store i32 %57, ptr %55, align 4, !dbg !397
  %58 = icmp slt i32 %56, 2, !dbg !398
  br i1 %58, label %59, label %65, !dbg !399

59:                                               ; preds = %54
  store i32 0, ptr %55, align 4, !dbg !400
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3971, !dbg !363
  store i8 0, ptr %60, align 1, !dbg !401
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 1, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %61 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !352
  %62 = icmp eq i32 %61, 1, !dbg !402
  br i1 %62, label %63, label %65, !dbg !403

63:                                               ; preds = %59
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !367
  store i32 0, ptr %64, align 4, !dbg !404
  br label %65, !dbg !356

65:                                               ; preds = %63, %59, %54
    #dbg_value(i64 2, !335, !DIExpression(), !336)
    #dbg_value(i64 3, !334, !DIExpression(), !336)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 4008
    #dbg_value(i32 0, !335, !DIExpression(), !336)
    #dbg_value(i64 0, !335, !DIExpression(), !336)
  %67 = load i32, ptr %66, align 4, !dbg !337
  %68 = add nsw i32 %67, -1, !dbg !405
  store i32 %68, ptr %66, align 4, !dbg !406
  %69 = icmp slt i32 %67, 2, !dbg !407
  br i1 %69, label %70, label %75, !dbg !408

70:                                               ; preds = %65
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 3994
  store i32 0, ptr %66, align 4, !dbg !409
  store i8 0, ptr %71, align 2, !dbg !410
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 0, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %72 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !352
  %73 = icmp eq i32 %72, 1, !dbg !411
  br i1 %73, label %74, label %75, !dbg !412

74:                                               ; preds = %70
    #dbg_value(i64 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  store i32 0, ptr %2, align 4, !dbg !413
  br label %75, !dbg !356

75:                                               ; preds = %74, %70, %65
    #dbg_value(i64 1, !335, !DIExpression(), !336)
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 4012, !dbg !357
  %77 = load i32, ptr %76, align 4, !dbg !337
  %78 = add nsw i32 %77, -1, !dbg !414
  store i32 %78, ptr %76, align 4, !dbg !415
  %79 = icmp slt i32 %77, 2, !dbg !416
  br i1 %79, label %80, label %86, !dbg !417

80:                                               ; preds = %75
  store i32 0, ptr %76, align 4, !dbg !418
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 3995, !dbg !363
  store i8 0, ptr %81, align 1, !dbg !419
    #dbg_value(ptr %0, !94, !DIExpression(), !350)
    #dbg_value(i64 1, !95, !DIExpression(), !350)
    #dbg_value(i32 1, !96, !DIExpression(), !350)
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %82 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !352
  %83 = icmp eq i32 %82, 1, !dbg !420
  br i1 %83, label %84, label %86, !dbg !421

84:                                               ; preds = %80
    #dbg_value(i64 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !350)
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !367
  store i32 0, ptr %85, align 4, !dbg !422
  br label %86, !dbg !356

86:                                               ; preds = %84, %80, %75
    #dbg_value(i64 2, !335, !DIExpression(), !336)
    #dbg_value(i64 4, !334, !DIExpression(), !336)
  %87 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !423
  %88 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %87) #5, !dbg !425
  %89 = icmp eq i32 %88, 0, !dbg !426
  br i1 %89, label %90, label %115, !dbg !427

90:                                               ; preds = %86
  %91 = tail call i32 @BtlAct_GetPrev(ptr noundef nonnull %0) #5, !dbg !428
  %92 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %91) #5, !dbg !429
  %93 = icmp eq i32 %92, 0, !dbg !430
  br i1 %93, label %115, label %94, !dbg !431

94:                                               ; preds = %90
  %95 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef nonnull %0, i32 noundef 164) #5, !dbg !432
  %96 = icmp eq i32 %95, 0, !dbg !433
  br i1 %96, label %97, label %115, !dbg !434

97:                                               ; preds = %94
    #dbg_value(ptr %0, !117, !DIExpression(), !435)
    #dbg_value(i64 0, !118, !DIExpression(), !435)
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 3924, !dbg !438
  store i8 0, ptr %98, align 4, !dbg !439
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 3925, !dbg !440
  store i8 0, ptr %99, align 1, !dbg !441
    #dbg_value(i64 1, !118, !DIExpression(), !435)
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 3948, !dbg !438
  store i8 0, ptr %100, align 4, !dbg !442
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 3949, !dbg !440
  store i8 0, ptr %101, align 1, !dbg !443
    #dbg_value(i64 2, !118, !DIExpression(), !435)
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 3972, !dbg !438
  store i8 0, ptr %102, align 4, !dbg !444
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 3973, !dbg !440
  store i8 0, ptr %103, align 1, !dbg !445
    #dbg_value(i64 3, !118, !DIExpression(), !435)
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 3996, !dbg !438
  store i8 0, ptr %104, align 4, !dbg !446
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 3997, !dbg !440
  store i8 0, ptr %105, align 1, !dbg !447
    #dbg_value(i64 4, !118, !DIExpression(), !435)
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 3632, !dbg !448
  store i32 0, ptr %106, align 4, !dbg !449
    #dbg_value(ptr %0, !94, !DIExpression(), !450)
    #dbg_value(i32 0, !95, !DIExpression(), !450)
    #dbg_value(i32 2, !96, !DIExpression(), !450)
    #dbg_value(i32 0, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !450)
  %107 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !452
  %108 = icmp eq i32 %107, 2, !dbg !453
  br i1 %108, label %109, label %110, !dbg !454

109:                                              ; preds = %97
    #dbg_value(i1 false, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !450)
  store i32 0, ptr %2, align 4, !dbg !455
  br label %110, !dbg !456

110:                                              ; preds = %109, %97
    #dbg_value(ptr %0, !94, !DIExpression(), !457)
    #dbg_value(i32 1, !95, !DIExpression(), !457)
    #dbg_value(i32 2, !96, !DIExpression(), !457)
    #dbg_value(i32 1, !97, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !457)
  %111 = tail call i32 @BtlSkill_GetStatKind(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !459
  %112 = icmp eq i32 %111, 2, !dbg !460
  br i1 %112, label %113, label %115, !dbg !461

113:                                              ; preds = %110
    #dbg_value(i1 true, !97, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !457)
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 3644, !dbg !462
  store i32 0, ptr %114, align 4, !dbg !463
  br label %115, !dbg !464

115:                                              ; preds = %113, %110, %94, %90, %86
  ret void, !dbg !465
}

; Function Attrs: noimplicitfloat
declare !dbg !466 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !472 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetBase(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 !dbg !474 {
    #dbg_value(ptr %0, !478, !DIExpression(), !483)
    #dbg_value(i32 %1, !479, !DIExpression(), !483)
    #dbg_value(i32 %2, !480, !DIExpression(), !483)
    #dbg_value(i32 %3, !481, !DIExpression(), !483)
    #dbg_value(i32 %4, !482, !DIExpression(), !483)
  %6 = icmp eq i32 %4, 0, !dbg !484
  br i1 %6, label %16, label %7, !dbg !486

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !487
  %9 = sext i32 %1 to i64, !dbg !489
  %10 = getelementptr inbounds %struct.BtlStatMod, ptr %8, i64 %9, !dbg !489
  %11 = sext i32 %2 to i64, !dbg !489
  %12 = getelementptr inbounds i8, ptr %10, i64 %11, !dbg !489
  %13 = load i8, ptr %12, align 1, !dbg !490
  %14 = trunc i32 %3 to i8, !dbg !491
  %15 = add i8 %13, %14, !dbg !491
  store i8 %15, ptr %12, align 1, !dbg !492
  br label %23, !dbg !493

16:                                               ; preds = %5
  %17 = trunc i32 %3 to i8, !dbg !494
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !496
  %19 = sext i32 %1 to i64, !dbg !497
  %20 = getelementptr inbounds %struct.BtlStatMod, ptr %18, i64 %19, !dbg !497
  %21 = sext i32 %2 to i64, !dbg !497
  %22 = getelementptr inbounds i8, ptr %20, i64 %21, !dbg !497
  store i8 %17, ptr %22, align 1, !dbg !498
  br label %23

23:                                               ; preds = %16, %7
  ret void, !dbg !499
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetFrameMod(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 !dbg !500 {
    #dbg_value(ptr %0, !504, !DIExpression(), !508)
    #dbg_value(i32 %1, !505, !DIExpression(), !508)
    #dbg_value(i32 %2, !506, !DIExpression(), !508)
    #dbg_value(i32 %3, !507, !DIExpression(), !508)
  %5 = icmp eq i32 %3, 0, !dbg !509
  br i1 %5, label %13, label %6, !dbg !511

6:                                                ; preds = %4
  %7 = sext i32 %1 to i64, !dbg !512
  %8 = getelementptr %struct.BtlStatMod, ptr %0, i64 %7, !dbg !512
  %9 = getelementptr i8, ptr %8, i64 3932, !dbg !514
  %10 = load i8, ptr %9, align 4, !dbg !515
  %11 = trunc i32 %2 to i8, !dbg !516
  %12 = add i8 %10, %11, !dbg !516
  store i8 %12, ptr %9, align 4, !dbg !517
  br label %18, !dbg !518

13:                                               ; preds = %4
  %14 = trunc i32 %2 to i8, !dbg !519
  %15 = sext i32 %1 to i64, !dbg !521
  %16 = getelementptr %struct.BtlStatMod, ptr %0, i64 %15, !dbg !521
  %17 = getelementptr i8, ptr %16, i64 3932, !dbg !522
  store i8 %14, ptr %17, align 4, !dbg !523
  br label %18

18:                                               ; preds = %13, %6
  ret void, !dbg !524
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetTimed(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #3 !dbg !525 {
    #dbg_value(ptr %0, !529, !DIExpression(), !535)
    #dbg_value(i32 %1, !530, !DIExpression(), !535)
    #dbg_value(i32 %2, !531, !DIExpression(), !535)
    #dbg_value(i32 %3, !532, !DIExpression(), !535)
    #dbg_value(i32 %4, !533, !DIExpression(), !535)
    #dbg_value(i32 %5, !534, !DIExpression(), !535)
  %7 = icmp eq i32 %4, 0, !dbg !536
  br i1 %7, label %17, label %8, !dbg !538

8:                                                ; preds = %6
  %9 = sext i32 %1 to i64, !dbg !539
  %10 = getelementptr %struct.BtlStatMod, ptr %0, i64 %9, !dbg !539
  %11 = getelementptr i8, ptr %10, i64 3922, !dbg !541
  %12 = sext i32 %2 to i64, !dbg !539
  %13 = getelementptr inbounds i8, ptr %11, i64 %12, !dbg !539
  %14 = load i8, ptr %13, align 1, !dbg !542
  %15 = trunc i32 %3 to i8, !dbg !543
  %16 = add i8 %14, %15, !dbg !543
  store i8 %16, ptr %13, align 1, !dbg !544
  br label %24, !dbg !545

17:                                               ; preds = %6
  %18 = trunc i32 %3 to i8, !dbg !546
  %19 = sext i32 %1 to i64, !dbg !548
  %20 = getelementptr %struct.BtlStatMod, ptr %0, i64 %19, !dbg !548
  %21 = getelementptr i8, ptr %20, i64 3922, !dbg !549
  %22 = sext i32 %2 to i64, !dbg !548
  %23 = getelementptr inbounds i8, ptr %21, i64 %22, !dbg !548
  store i8 %18, ptr %23, align 1, !dbg !550
  br label %24

24:                                               ; preds = %17, %8
  %25 = phi i64 [ %22, %17 ], [ %12, %8 ], !dbg !551
  %26 = phi i64 [ %19, %17 ], [ %9, %8 ], !dbg !551
  %27 = getelementptr %struct.BtlStatMod, ptr %0, i64 %26, !dbg !551
  %28 = getelementptr i8, ptr %27, i64 3936, !dbg !552
  %29 = getelementptr inbounds i32, ptr %28, i64 %25, !dbg !551
  store i32 %5, ptr %29, align 4, !dbg !553
  ret void, !dbg !554
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetKind2(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 !dbg !555 {
    #dbg_value(ptr %0, !557, !DIExpression(), !562)
    #dbg_value(i32 %1, !558, !DIExpression(), !562)
    #dbg_value(i32 %2, !559, !DIExpression(), !562)
    #dbg_value(i32 %3, !560, !DIExpression(), !562)
    #dbg_value(i32 %4, !561, !DIExpression(), !562)
  %6 = icmp eq i32 %4, 0, !dbg !563
  br i1 %6, label %16, label %7, !dbg !565

7:                                                ; preds = %5
  %8 = sext i32 %1 to i64, !dbg !566
  %9 = getelementptr %struct.BtlStatMod, ptr %0, i64 %8, !dbg !566
  %10 = getelementptr i8, ptr %9, i64 3924, !dbg !568
  %11 = sext i32 %2 to i64, !dbg !566
  %12 = getelementptr inbounds i8, ptr %10, i64 %11, !dbg !566
  %13 = load i8, ptr %12, align 1, !dbg !569
  %14 = trunc i32 %3 to i8, !dbg !570
  %15 = add i8 %13, %14, !dbg !570
  store i8 %15, ptr %12, align 1, !dbg !571
  br label %23, !dbg !572

16:                                               ; preds = %5
  %17 = trunc i32 %3 to i8, !dbg !573
  %18 = sext i32 %1 to i64, !dbg !575
  %19 = getelementptr %struct.BtlStatMod, ptr %0, i64 %18, !dbg !575
  %20 = getelementptr i8, ptr %19, i64 3924, !dbg !576
  %21 = sext i32 %2 to i64, !dbg !575
  %22 = getelementptr inbounds i8, ptr %20, i64 %21, !dbg !575
  store i8 %17, ptr %22, align 1, !dbg !577
  br label %23

23:                                               ; preds = %16, %7
  ret void, !dbg !578
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetKind3(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 !dbg !579 {
    #dbg_value(ptr %0, !581, !DIExpression(), !586)
    #dbg_value(i32 %1, !582, !DIExpression(), !586)
    #dbg_value(i32 %2, !583, !DIExpression(), !586)
    #dbg_value(i32 %3, !584, !DIExpression(), !586)
    #dbg_value(i32 %4, !585, !DIExpression(), !586)
  %6 = icmp eq i32 %4, 0, !dbg !587
  br i1 %6, label %16, label %7, !dbg !589

7:                                                ; preds = %5
  %8 = sext i32 %1 to i64, !dbg !590
  %9 = getelementptr %struct.BtlStatMod, ptr %0, i64 %8, !dbg !590
  %10 = getelementptr i8, ptr %9, i64 3926, !dbg !592
  %11 = sext i32 %2 to i64, !dbg !590
  %12 = getelementptr inbounds i8, ptr %10, i64 %11, !dbg !590
  %13 = load i8, ptr %12, align 1, !dbg !593
  %14 = trunc i32 %3 to i8, !dbg !594
  %15 = add i8 %13, %14, !dbg !594
  store i8 %15, ptr %12, align 1, !dbg !595
  br label %23, !dbg !596

16:                                               ; preds = %5
  %17 = trunc i32 %3 to i8, !dbg !597
  %18 = sext i32 %1 to i64, !dbg !599
  %19 = getelementptr %struct.BtlStatMod, ptr %0, i64 %18, !dbg !599
  %20 = getelementptr i8, ptr %19, i64 3926, !dbg !600
  %21 = sext i32 %2 to i64, !dbg !599
  %22 = getelementptr inbounds i8, ptr %20, i64 %21, !dbg !599
  store i8 %17, ptr %22, align 1, !dbg !601
  br label %23

23:                                               ; preds = %16, %7
  ret void, !dbg !602
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlStat_SetKind4(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 !dbg !603 {
    #dbg_value(ptr %0, !605, !DIExpression(), !610)
    #dbg_value(i32 %1, !606, !DIExpression(), !610)
    #dbg_value(i32 %2, !607, !DIExpression(), !610)
    #dbg_value(i32 %3, !608, !DIExpression(), !610)
    #dbg_value(i32 %4, !609, !DIExpression(), !610)
  %6 = icmp eq i32 %4, 0, !dbg !611
  br i1 %6, label %16, label %7, !dbg !613

7:                                                ; preds = %5
  %8 = sext i32 %1 to i64, !dbg !614
  %9 = getelementptr %struct.BtlStatMod, ptr %0, i64 %8, !dbg !614
  %10 = getelementptr i8, ptr %9, i64 3928, !dbg !616
  %11 = sext i32 %2 to i64, !dbg !614
  %12 = getelementptr inbounds i8, ptr %10, i64 %11, !dbg !614
  %13 = load i8, ptr %12, align 1, !dbg !617
  %14 = trunc i32 %3 to i8, !dbg !618
  %15 = add i8 %13, %14, !dbg !618
  store i8 %15, ptr %12, align 1, !dbg !619
  br label %23, !dbg !620

16:                                               ; preds = %5
  %17 = trunc i32 %3 to i8, !dbg !621
  %18 = sext i32 %1 to i64, !dbg !623
  %19 = getelementptr %struct.BtlStatMod, ptr %0, i64 %18, !dbg !623
  %20 = getelementptr i8, ptr %19, i64 3928, !dbg !624
  %21 = sext i32 %2 to i64, !dbg !623
  %22 = getelementptr inbounds i8, ptr %20, i64 %21, !dbg !623
  store i8 %17, ptr %22, align 1, !dbg !625
  br label %23

23:                                               ; preds = %16, %7
  ret void, !dbg !626
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlStat_SetPenalty(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !627 {
    #dbg_value(ptr %0, !629, !DIExpression(), !633)
    #dbg_value(i32 %1, !630, !DIExpression(), !633)
    #dbg_value(i32 %2, !631, !DIExpression(), !633)
    #dbg_value(i32 %3, !632, !DIExpression(), !633)
  %5 = trunc i32 %3 to i8, !dbg !634
  %6 = sext i32 %1 to i64, !dbg !635
  %7 = getelementptr %struct.BtlStatMod, ptr %0, i64 %6, !dbg !635
  %8 = getelementptr i8, ptr %7, i64 3930, !dbg !636
  %9 = sext i32 %2 to i64, !dbg !635
  %10 = getelementptr inbounds i8, ptr %8, i64 %9, !dbg !635
  store i8 %5, ptr %10, align 1, !dbg !637
  ret void, !dbg !638
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !639 {
    #dbg_value(ptr %0, !641, !DIExpression(), !648)
    #dbg_value(i32 %1, !642, !DIExpression(), !648)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !649
  %4 = sext i32 %1 to i64, !dbg !650
  %5 = getelementptr inbounds %struct.BtlStatMod, ptr %3, i64 %4, !dbg !651
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !652
    #dbg_value(ptr addrspace(271) %6, !643, !DIExpression(), !648)
    #dbg_value(i32 0, !646, !DIExpression(), !648)
    #dbg_value(i32 0, !645, !DIExpression(), !648)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8
    #dbg_value(i32 0, !645, !DIExpression(), !648)
    #dbg_value(i32 0, !646, !DIExpression(), !648)
    #dbg_value(i32 0, !645, !DIExpression(), !648)
    #dbg_value(i32 0, !646, !DIExpression(), !648)
  %11 = load i8, ptr addrspace(271) %6, align 1, !dbg !653
  %12 = sext i8 %11 to i32, !dbg !653
    #dbg_value(i32 %12, !646, !DIExpression(), !648)
  %13 = load i8, ptr addrspace(271) %7, align 1, !dbg !656
  %14 = sext i8 %13 to i32, !dbg !656
  %15 = add nsw i32 %12, %14, !dbg !657
    #dbg_value(i32 %15, !646, !DIExpression(), !648)
  %16 = load i8, ptr addrspace(271) %8, align 1, !dbg !658
  %17 = sext i8 %16 to i32, !dbg !658
  %18 = add nsw i32 %15, %17, !dbg !659
    #dbg_value(i32 %18, !646, !DIExpression(), !648)
  %19 = load i8, ptr addrspace(271) %9, align 1, !dbg !660
  %20 = sext i8 %19 to i32, !dbg !660
  %21 = add nsw i32 %18, %20, !dbg !661
    #dbg_value(i32 %21, !646, !DIExpression(), !648)
  %22 = load i8, ptr addrspace(271) %10, align 1, !dbg !662
  %23 = sext i8 %22 to i32, !dbg !662
  %24 = add nsw i32 %21, %23, !dbg !663
    #dbg_value(i32 %24, !646, !DIExpression(), !648)
    #dbg_value(i32 1, !645, !DIExpression(), !648)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1, !dbg !653
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !653
  %27 = sext i8 %26 to i32, !dbg !653
  %28 = add nsw i32 %24, %27, !dbg !664
    #dbg_value(i32 %28, !646, !DIExpression(), !648)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3, !dbg !656
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !656
  %31 = sext i8 %30 to i32, !dbg !656
  %32 = add nsw i32 %28, %31, !dbg !665
    #dbg_value(i32 %32, !646, !DIExpression(), !648)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5, !dbg !658
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !658
  %35 = sext i8 %34 to i32, !dbg !658
  %36 = add nsw i32 %32, %35, !dbg !666
    #dbg_value(i32 %36, !646, !DIExpression(), !648)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 7, !dbg !660
  %38 = load i8, ptr addrspace(271) %37, align 1, !dbg !660
  %39 = sext i8 %38 to i32, !dbg !660
  %40 = add nsw i32 %36, %39, !dbg !667
    #dbg_value(i32 %40, !646, !DIExpression(), !648)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 9, !dbg !662
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !662
  %43 = sext i8 %42 to i32, !dbg !662
  %44 = add nsw i32 %40, %43, !dbg !668
    #dbg_value(i32 %44, !646, !DIExpression(), !648)
    #dbg_value(i32 2, !645, !DIExpression(), !648)
  %45 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 6) #5, !dbg !669
  %46 = icmp eq i32 %45, 0, !dbg !671
  br i1 %46, label %47, label %56, !dbg !672

47:                                               ; preds = %2
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 10
    #dbg_value(i32 0, !645, !DIExpression(), !648)
    #dbg_value(i32 %44, !646, !DIExpression(), !648)
    #dbg_value(i32 0, !645, !DIExpression(), !648)
    #dbg_value(i32 %44, !646, !DIExpression(), !648)
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !673
  %50 = sext i8 %49 to i32, !dbg !673
  %51 = add nsw i32 %44, %50, !dbg !677
    #dbg_value(i32 %51, !646, !DIExpression(), !648)
    #dbg_value(i32 1, !645, !DIExpression(), !648)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11, !dbg !673
  %53 = load i8, ptr addrspace(271) %52, align 1, !dbg !673
  %54 = sext i8 %53 to i32, !dbg !673
  %55 = add nsw i32 %51, %54, !dbg !678
    #dbg_value(i32 %55, !646, !DIExpression(), !648)
    #dbg_value(i32 2, !645, !DIExpression(), !648)
  br label %56, !dbg !679

56:                                               ; preds = %47, %2
  %57 = phi i32 [ %44, %2 ], [ %55, %47 ], !dbg !680
    #dbg_value(i32 %57, !646, !DIExpression(), !648)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !679
  %59 = load i8, ptr addrspace(271) %58, align 4, !dbg !679
  %60 = sext i8 %59 to i32, !dbg !681
  %61 = add nsw i32 %57, %60, !dbg !682
    #dbg_value(i32 %61, !646, !DIExpression(), !648)
  %62 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !683
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 4, !dbg !684
  %64 = load i32, ptr %63, align 4, !dbg !684
  %65 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !685
    #dbg_value(!DIArgList(i32 poison, i32 poison), !647, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_constu, 10000, DW_OP_div, DW_OP_constu, 3, DW_OP_mul, DW_OP_stack_value), !648)
  %66 = icmp ult i32 %1, 4, !dbg !686
  br i1 %66, label %67, label %79, !dbg !686

67:                                               ; preds = %56
  %68 = load i32, ptr %65, align 4, !dbg !687
    #dbg_value(!DIArgList(i32 %64, i32 %68), !647, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_constu, 10000, DW_OP_div, DW_OP_constu, 3, DW_OP_mul, DW_OP_stack_value), !648)
  %69 = sub nsw i32 %64, %68, !dbg !688
    #dbg_value(i32 %69, !647, !DIExpression(DW_OP_constu, 10000, DW_OP_div, DW_OP_constu, 3, DW_OP_mul, DW_OP_stack_value), !648)
  %70 = sdiv i32 %69, 10000, !dbg !689
    #dbg_value(i32 %70, !647, !DIExpression(DW_OP_constu, 3, DW_OP_mul, DW_OP_stack_value), !648)
  %71 = mul nsw i32 %70, 3, !dbg !690
    #dbg_value(i32 %71, !647, !DIExpression(), !648)
  %72 = zext nneg i32 %1 to i64, !dbg !686
  %73 = getelementptr inbounds nuw i32, ptr @switch.table.BtlStat_GetMod, i64 %72, !dbg !686
  %74 = load i32, ptr %73, align 4, !dbg !686
  %75 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef %74) #5, !dbg !691
  %76 = icmp eq i32 %75, 0, !dbg !691
  %77 = select i1 %76, i32 0, i32 %71, !dbg !691
  %78 = add nsw i32 %77, %61, !dbg !691
  br label %79, !dbg !693

79:                                               ; preds = %56, %67
  %80 = phi i32 [ %61, %56 ], [ %78, %67 ], !dbg !648
    #dbg_value(i32 %80, !646, !DIExpression(), !648)
  %81 = tail call i32 @Battle_GetStage() #5, !dbg !693
  switch i32 %81, label %83 [
    i32 2, label %84
    i32 3, label %84
    i32 7, label %82
    i32 8, label %82
    i32 13, label %82
    i32 16, label %82
    i32 18, label %82
    i32 34, label %82
  ], !dbg !694

82:                                               ; preds = %79, %79, %79, %79, %79, %79
  br label %84, !dbg !695

83:                                               ; preds = %79
  br label %84, !dbg !698

84:                                               ; preds = %79, %79, %83, %82
  %85 = phi i32 [ 90, %83 ], [ 91, %82 ], [ 89, %79 ], [ 89, %79 ]
  %86 = phi i32 [ 5, %83 ], [ 10, %82 ], [ 15, %79 ], [ 15, %79 ]
  %87 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef %85) #5, !dbg !700
  %88 = icmp eq i32 %87, 0, !dbg !700
  %89 = select i1 %88, i32 0, i32 %86, !dbg !700
  %90 = add nsw i32 %80, %89, !dbg !700
    #dbg_value(i32 %90, !646, !DIExpression(), !648)
  %91 = tail call i32 @BtlUtil_Clamp(i32 noundef %90, i32 noundef -20, i32 noundef 20) #5, !dbg !701
  ret i32 %91, !dbg !702
}

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !704 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !713 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local i32 @Battle_GetStage() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !717 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel0(ptr noundef %0) local_unnamed_addr #0 !dbg !720 {
    #dbg_value(ptr %0, !722, !DIExpression(), !726)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !727
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !728
  %4 = load i32, ptr %3, align 4, !dbg !729
    #dbg_value(i32 %4, !723, !DIExpression(), !726)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !730
  %6 = add nsw i32 %5, %4, !dbg !731
    #dbg_value(i32 %6, !724, !DIExpression(), !732)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !733
  ret i32 %7, !dbg !734
}

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel1(ptr noundef %0) local_unnamed_addr #0 !dbg !747 {
    #dbg_value(ptr %0, !749, !DIExpression(), !753)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !754
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !754
  %4 = load i32, ptr %3, align 4, !dbg !755
    #dbg_value(i32 %4, !750, !DIExpression(), !753)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 0) #6, !dbg !756
  %6 = add nsw i32 %5, %4, !dbg !757
    #dbg_value(i32 %6, !751, !DIExpression(), !758)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !759
  ret i32 %7, !dbg !760
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel2(ptr noundef %0) local_unnamed_addr #0 !dbg !761 {
    #dbg_value(ptr %0, !763, !DIExpression(), !767)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !768
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !768
  %4 = load i32, ptr %3, align 4, !dbg !769
    #dbg_value(i32 %4, !764, !DIExpression(), !767)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 1) #6, !dbg !770
  %6 = add nsw i32 %5, %4, !dbg !771
    #dbg_value(i32 %6, !765, !DIExpression(), !772)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !773
  ret i32 %7, !dbg !774
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel3(ptr noundef %0) local_unnamed_addr #0 !dbg !775 {
    #dbg_value(ptr %0, !777, !DIExpression(), !781)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !782
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !782
  %4 = load i32, ptr %3, align 4, !dbg !783
    #dbg_value(i32 %4, !778, !DIExpression(), !781)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !784
  %6 = add nsw i32 %5, %4, !dbg !785
    #dbg_value(i32 %6, !779, !DIExpression(), !786)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !787
  ret i32 %7, !dbg !788
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel4(ptr noundef %0) local_unnamed_addr #0 !dbg !789 {
    #dbg_value(ptr %0, !791, !DIExpression(), !795)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !796
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !796
  %4 = load i32, ptr %3, align 4, !dbg !797
    #dbg_value(i32 %4, !792, !DIExpression(), !795)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !798
  %6 = add nsw i32 %5, %4, !dbg !799
    #dbg_value(i32 %6, !793, !DIExpression(), !800)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !801
  ret i32 %7, !dbg !802
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel5(ptr noundef %0) local_unnamed_addr #0 !dbg !803 {
    #dbg_value(ptr %0, !805, !DIExpression(), !809)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !810
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !810
  %4 = load i32, ptr %3, align 4, !dbg !811
    #dbg_value(i32 %4, !806, !DIExpression(), !809)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !812
  %6 = add nsw i32 %5, %4, !dbg !813
    #dbg_value(i32 %6, !807, !DIExpression(), !814)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !815
  ret i32 %7, !dbg !816
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetLevel6(ptr noundef %0) local_unnamed_addr #0 !dbg !817 {
    #dbg_value(ptr %0, !819, !DIExpression(), !823)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !824
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !824
  %4 = load i32, ptr %3, align 4, !dbg !825
    #dbg_value(i32 %4, !820, !DIExpression(), !823)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !826
  %6 = add nsw i32 %5, %4, !dbg !827
    #dbg_value(i32 %6, !821, !DIExpression(), !828)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !829
  ret i32 %7, !dbg !830
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @BtlStat_EvalCurve(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !831 {
    #dbg_value(i32 %0, !835, !DIExpression(), !837)
    #dbg_value(i32 %1, !836, !DIExpression(), !837)
  %3 = icmp sgt i32 %0, -1, !dbg !838
  %4 = sext i32 %1 to i64, !dbg !837
  %5 = getelementptr inbounds [3 x float], ptr @gBtlStatCurve, i64 %4, !dbg !837
  br i1 %3, label %6, label %15, !dbg !840

6:                                                ; preds = %2
  %7 = load float, ptr %5, align 4, !dbg !841
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !843
  %9 = load float, ptr %8, align 4, !dbg !843
  %10 = fsub float %7, %9, !dbg !844
  %11 = uitofp nneg i32 %0 to float, !dbg !845
  %12 = fdiv float %11, 8.000000e+01, !dbg !846
  %13 = fmul float %12, %10, !dbg !847
  %14 = fadd float %9, %13, !dbg !848
  br label %25, !dbg !849

15:                                               ; preds = %2
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !850
  %17 = load float, ptr %16, align 4, !dbg !850
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !851
  %19 = load float, ptr %18, align 4, !dbg !851
  %20 = fsub float %17, %19, !dbg !852
  %21 = sitofp i32 %0 to float, !dbg !853
  %22 = fdiv float %21, 2.000000e+01, !dbg !854
  %23 = fmul float %22, %20, !dbg !855
  %24 = fsub float %19, %23, !dbg !856
  br label %25, !dbg !857

25:                                               ; preds = %15, %6
  %26 = phi float [ %14, %6 ], [ %24, %15 ], !dbg !837
  ret float %26, !dbg !858
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetKiChargeBonus(ptr noundef %0) local_unnamed_addr #0 !dbg !859 {
    #dbg_value(ptr %0, !861, !DIExpression(), !864)
    #dbg_value(ptr %0, !722, !DIExpression(), !865)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !867
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !868
  %4 = load i32, ptr %3, align 4, !dbg !869
    #dbg_value(i32 %4, !723, !DIExpression(), !865)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !870
  %6 = add nsw i32 %5, %4, !dbg !871
    #dbg_value(i32 %6, !724, !DIExpression(), !872)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !873
    #dbg_value(i32 %7, !862, !DIExpression(), !874)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 0) #6, !dbg !875
  %9 = fdiv float %8, 3.000000e+01, !dbg !876
  %10 = fptosi float %9 to i32, !dbg !877
  ret i32 %10, !dbg !878
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetKiRegenBonus(ptr noundef %0) local_unnamed_addr #0 !dbg !879 {
    #dbg_value(ptr %0, !881, !DIExpression(), !884)
    #dbg_value(ptr %0, !722, !DIExpression(), !885)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !887
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !888
  %4 = load i32, ptr %3, align 4, !dbg !889
    #dbg_value(i32 %4, !723, !DIExpression(), !885)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !890
  %6 = add nsw i32 %5, %4, !dbg !891
    #dbg_value(i32 %6, !724, !DIExpression(), !892)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !893
    #dbg_value(i32 %7, !882, !DIExpression(), !894)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 1) #6, !dbg !895
  %9 = fdiv float %8, 3.000000e+01, !dbg !896
  %10 = fptosi float %9 to i32, !dbg !897
  ret i32 %10, !dbg !898
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetKiRecoverBonus(ptr noundef %0) local_unnamed_addr #0 !dbg !899 {
    #dbg_value(ptr %0, !901, !DIExpression(), !904)
    #dbg_value(ptr %0, !722, !DIExpression(), !905)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !907
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !908
  %4 = load i32, ptr %3, align 4, !dbg !909
    #dbg_value(i32 %4, !723, !DIExpression(), !905)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !910
  %6 = add nsw i32 %5, %4, !dbg !911
    #dbg_value(i32 %6, !724, !DIExpression(), !912)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !913
    #dbg_value(i32 %7, !902, !DIExpression(), !914)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 2) #6, !dbg !915
  %9 = fdiv float %8, 3.000000e+01, !dbg !916
  %10 = fptosi float %9 to i32, !dbg !917
  ret i32 %10, !dbg !918
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStat_GetBlastGainBonus(ptr noundef %0) local_unnamed_addr #0 !dbg !919 {
    #dbg_value(ptr %0, !921, !DIExpression(), !924)
    #dbg_value(ptr %0, !791, !DIExpression(), !925)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !927
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !927
  %4 = load i32, ptr %3, align 4, !dbg !928
    #dbg_value(i32 %4, !792, !DIExpression(), !925)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !929
  %6 = add nsw i32 %5, %4, !dbg !930
    #dbg_value(i32 %6, !793, !DIExpression(), !931)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !932
    #dbg_value(i32 %7, !922, !DIExpression(), !933)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 3) #6, !dbg !934
  %9 = fdiv float %8, 3.000000e+01, !dbg !935
  %10 = fptosi float %9 to i32, !dbg !936
  ret i32 %10, !dbg !937
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetMeleeDamageScale(ptr noundef %0) local_unnamed_addr #0 !dbg !938 {
    #dbg_value(ptr %0, !942, !DIExpression(), !945)
    #dbg_value(ptr %0, !749, !DIExpression(), !946)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !948
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !948
  %4 = load i32, ptr %3, align 4, !dbg !949
    #dbg_value(i32 %4, !750, !DIExpression(), !946)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 0) #6, !dbg !950
  %6 = add nsw i32 %5, %4, !dbg !951
    #dbg_value(i32 %6, !751, !DIExpression(), !952)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !953
    #dbg_value(i32 %7, !943, !DIExpression(), !954)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 4) #6, !dbg !955
  ret float %8, !dbg !956
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetGuardKiCostScale(ptr noundef %0) local_unnamed_addr #0 !dbg !957 {
    #dbg_value(ptr %0, !959, !DIExpression(), !962)
    #dbg_value(ptr %0, !749, !DIExpression(), !963)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !965
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !965
  %4 = load i32, ptr %3, align 4, !dbg !966
    #dbg_value(i32 %4, !750, !DIExpression(), !963)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 0) #6, !dbg !967
  %6 = add nsw i32 %5, %4, !dbg !968
    #dbg_value(i32 %6, !751, !DIExpression(), !969)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !970
    #dbg_value(i32 %7, !960, !DIExpression(), !971)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 5) #6, !dbg !972
  ret float %8, !dbg !973
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetKiBlastDamageScale(ptr noundef %0) local_unnamed_addr #0 !dbg !974 {
    #dbg_value(ptr %0, !976, !DIExpression(), !979)
    #dbg_value(ptr %0, !749, !DIExpression(), !980)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !982
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !982
  %4 = load i32, ptr %3, align 4, !dbg !983
    #dbg_value(i32 %4, !750, !DIExpression(), !980)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 0) #6, !dbg !984
  %6 = add nsw i32 %5, %4, !dbg !985
    #dbg_value(i32 %6, !751, !DIExpression(), !986)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !987
    #dbg_value(i32 %7, !977, !DIExpression(), !988)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 6) #6, !dbg !989
  ret float %8, !dbg !990
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetScale7(ptr noundef %0) local_unnamed_addr #0 !dbg !991 {
    #dbg_value(ptr %0, !993, !DIExpression(), !996)
    #dbg_value(ptr %0, !763, !DIExpression(), !997)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !999
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !999
  %4 = load i32, ptr %3, align 4, !dbg !1000
    #dbg_value(i32 %4, !764, !DIExpression(), !997)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 1) #6, !dbg !1001
  %6 = add nsw i32 %5, %4, !dbg !1002
    #dbg_value(i32 %6, !765, !DIExpression(), !1003)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1004
    #dbg_value(i32 %7, !994, !DIExpression(), !1005)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 7) #6, !dbg !1006
  ret float %8, !dbg !1007
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetSpeedScale(ptr noundef %0) local_unnamed_addr #0 !dbg !1008 {
    #dbg_value(ptr %0, !1010, !DIExpression(), !1013)
    #dbg_value(ptr %0, !777, !DIExpression(), !1014)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !1016
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1016
  %4 = load i32, ptr %3, align 4, !dbg !1017
    #dbg_value(i32 %4, !778, !DIExpression(), !1014)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !1018
  %6 = add nsw i32 %5, %4, !dbg !1019
    #dbg_value(i32 %6, !779, !DIExpression(), !1020)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1021
    #dbg_value(i32 %7, !1011, !DIExpression(), !1022)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 8) #6, !dbg !1023
  ret float %8, !dbg !1024
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetBlast2DamageScale(ptr noundef %0) local_unnamed_addr #0 !dbg !1025 {
    #dbg_value(ptr %0, !1027, !DIExpression(), !1030)
    #dbg_value(ptr %0, !805, !DIExpression(), !1031)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !1033
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1033
  %4 = load i32, ptr %3, align 4, !dbg !1034
    #dbg_value(i32 %4, !806, !DIExpression(), !1031)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !1035
  %6 = add nsw i32 %5, %4, !dbg !1036
    #dbg_value(i32 %6, !807, !DIExpression(), !1037)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1038
    #dbg_value(i32 %7, !1028, !DIExpression(), !1039)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 9) #6, !dbg !1040
  ret float %8, !dbg !1041
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetUltimateDamageScale(ptr noundef %0) local_unnamed_addr #0 !dbg !1042 {
    #dbg_value(ptr %0, !1044, !DIExpression(), !1047)
    #dbg_value(ptr %0, !819, !DIExpression(), !1048)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !1050
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !1050
  %4 = load i32, ptr %3, align 4, !dbg !1051
    #dbg_value(i32 %4, !820, !DIExpression(), !1048)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 3) #6, !dbg !1052
  %6 = add nsw i32 %5, %4, !dbg !1053
    #dbg_value(i32 %6, !821, !DIExpression(), !1054)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1055
    #dbg_value(i32 %7, !1045, !DIExpression(), !1056)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 10) #6, !dbg !1057
  ret float %8, !dbg !1058
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetMaxPowerChargeScale(ptr noundef %0) local_unnamed_addr #0 !dbg !1059 {
    #dbg_value(ptr %0, !1061, !DIExpression(), !1064)
    #dbg_value(ptr %0, !722, !DIExpression(), !1065)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !1067
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1068
  %4 = load i32, ptr %3, align 4, !dbg !1069
    #dbg_value(i32 %4, !723, !DIExpression(), !1065)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !1070
  %6 = add nsw i32 %5, %4, !dbg !1071
    #dbg_value(i32 %6, !724, !DIExpression(), !1072)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1073
    #dbg_value(i32 %7, !1062, !DIExpression(), !1074)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 11) #6, !dbg !1075
  ret float %8, !dbg !1076
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStat_GetMaxPowerExtraTime(ptr noundef %0) local_unnamed_addr #0 !dbg !1077 {
    #dbg_value(ptr %0, !1079, !DIExpression(), !1082)
    #dbg_value(ptr %0, !722, !DIExpression(), !1083)
  %2 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !1085
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1086
  %4 = load i32, ptr %3, align 4, !dbg !1087
    #dbg_value(i32 %4, !723, !DIExpression(), !1083)
  %5 = tail call i32 @BtlStat_GetMod(ptr noundef %0, i32 noundef 2) #6, !dbg !1088
  %6 = add nsw i32 %5, %4, !dbg !1089
    #dbg_value(i32 %6, !724, !DIExpression(), !1090)
  %7 = tail call i32 @BtlUtil_Clamp(i32 noundef %6, i32 noundef -20, i32 noundef 80) #5, !dbg !1091
    #dbg_value(i32 %7, !1080, !DIExpression(), !1092)
  %8 = tail call float @BtlStat_EvalCurve(i32 noundef %7, i32 noundef 12) #6, !dbg !1093
  ret float %8, !dbg !1094
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_status.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!13 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!14 = distinct !DISubprogram(name: "BtlStat_ClearSlotOn", scope: !15, file: !15, line: 38, type: !16, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !93, keyInstructions: true)
!15 = !DIFile(filename: "src/battle/btl_char_status.c", directory: "/src")
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18, !30, !30}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatChr", file: !20, line: 142, baseType: !21)
!20 = !DIFile(filename: "include/battle/btl_char_status.h", directory: "/src")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatChr", file: !20, line: 124, size: 45056, elements: !22)
!22 = !{!23, !29, !32, !36, !44, !45, !46, !47, !48, !52, !53, !54, !58, !62, !63, !67, !89}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !21, file: !20, line: 125, baseType: !24, size: 96)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 96, elements: !27)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !26)
!26 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!27 = !{!28}
!28 = !DISubrange(count: 12)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !21, file: !20, line: 126, baseType: !30, size: 32, offset: 96)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !31)
!31 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !21, file: !20, line: 127, baseType: !33, size: 19232, offset: 128)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 19232, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 2404)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !21, file: !20, line: 128, baseType: !37, size: 128, offset: 19360)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAnimIds", file: !20, line: 80, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAnimIds", file: !20, line: 75, size: 128, elements: !39)
!39 = !{!40, !41, !42, !43}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !38, file: !20, line: 76, baseType: !30, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !38, file: !20, line: 77, baseType: !30, size: 32, offset: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !38, file: !20, line: 78, baseType: !30, size: 32, offset: 64)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !38, file: !20, line: 79, baseType: !30, size: 32, offset: 96)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "blendTime", scope: !21, file: !20, line: 129, baseType: !3, size: 32, offset: 19488)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "animRate", scope: !21, file: !20, line: 130, baseType: !3, size: 32, offset: 19520)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "stall", scope: !21, file: !20, line: 131, baseType: !30, size: 32, offset: 19552)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "prevStall", scope: !21, file: !20, line: 132, baseType: !30, size: 32, offset: 19584)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk994", scope: !21, file: !20, line: 133, baseType: !49, size: 9440, offset: 19616)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 9440, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 1180)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "kind2On", scope: !21, file: !20, line: 134, baseType: !30, size: 32, offset: 29056)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "kind3On", scope: !21, file: !20, line: 135, baseType: !30, size: 32, offset: 29088)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "slotOn", scope: !21, file: !20, line: 136, baseType: !55, size: 64, offset: 29120)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 64, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 2)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unkE40", scope: !21, file: !20, line: 137, baseType: !59, size: 1312, offset: 29184)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 1312, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 164)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE4", scope: !21, file: !20, line: 138, baseType: !30, size: 32, offset: 30496)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE8", scope: !21, file: !20, line: 139, baseType: !64, size: 832, offset: 30528)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 832, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 104)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !21, file: !20, line: 140, baseType: !68, size: 768, offset: 31360)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !69, size: 768, elements: !87)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatMod", file: !20, line: 43, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatMod", file: !20, line: 33, size: 192, elements: !71)
!71 = !{!72, !76, !77, !78, !79, !80, !81, !82, !86}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !70, file: !20, line: 34, baseType: !73, size: 16)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 16, elements: !56)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !75)
!75 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "timed", scope: !70, file: !20, line: 35, baseType: !73, size: 16, offset: 16)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "untilA", scope: !70, file: !20, line: 36, baseType: !73, size: 16, offset: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "untilB", scope: !70, file: !20, line: 37, baseType: !73, size: 16, offset: 48)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "untilC", scope: !70, file: !20, line: 38, baseType: !73, size: 16, offset: 64)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "penalty", scope: !70, file: !20, line: 39, baseType: !73, size: 16, offset: 80)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !70, file: !20, line: 40, baseType: !74, size: 8, offset: 96)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unkD", scope: !70, file: !20, line: 41, baseType: !83, size: 24, offset: 104)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 24, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 3)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !70, file: !20, line: 42, baseType: !55, size: 64, offset: 128)
!87 = !{!88}
!88 = !DISubrange(count: 4)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !21, file: !20, line: 141, baseType: !90, size: 12928, offset: 32128)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 12928, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 1616)
!93 = !{!94, !95, !96, !97}
!94 = !DILocalVariable(name: "chr", arg: 1, scope: !14, file: !15, line: 38, type: !18)
!95 = !DILocalVariable(name: "slot", arg: 2, scope: !14, file: !15, line: 38, type: !30)
!96 = !DILocalVariable(name: "kind", arg: 3, scope: !14, file: !15, line: 38, type: !30)
!97 = !DILocalVariable(name: "i", scope: !14, file: !15, line: 39, type: !30)
!98 = !DILocation(line: 0, scope: !14)
!99 = !DILocation(line: 41, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !14, file: !15, line: 41, column: 9)
!101 = !DILocation(line: 41, column: 41, scope: !100, atomGroup: 2, atomRank: 2)
!102 = !DILocation(line: 41, column: 41, scope: !100, atomGroup: 2, atomRank: 1)
!103 = !DILocation(line: 39, column: 18, scope: !14, atomGroup: 1, atomRank: 3)
!104 = !DILocation(line: 42, column: 14, scope: !105)
!105 = distinct !DILexicalBlock(scope: !100, file: !15, line: 41, column: 50)
!106 = !DILocation(line: 42, column: 9, scope: !105)
!107 = !DILocation(line: 42, column: 24, scope: !105, atomGroup: 3, atomRank: 1)
!108 = !DILocation(line: 43, column: 5, scope: !105)
!109 = !DILocation(line: 44, column: 1, scope: !14, atomGroup: 4, atomRank: 1)
!110 = !DISubprogram(name: "BtlSkill_GetStatKind", scope: !15, file: !15, line: 23, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = !DISubroutineType(types: !112)
!112 = !{!30, !18, !30}
!113 = distinct !DISubprogram(name: "BtlStat_EndKind2", scope: !15, file: !15, line: 47, type: !114, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !116, keyInstructions: true)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !18}
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "chr", arg: 1, scope: !113, file: !15, line: 47, type: !18)
!118 = !DILocalVariable(name: "i", scope: !113, file: !15, line: 48, type: !30)
!119 = !DILocation(line: 0, scope: !113)
!120 = !DILocation(line: 51, column: 22, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !15, line: 50, column: 29)
!122 = distinct !DILexicalBlock(scope: !113, file: !15, line: 50, column: 5)
!123 = !DILocation(line: 51, column: 32, scope: !121, atomGroup: 4, atomRank: 1)
!124 = !DILocation(line: 52, column: 9, scope: !121)
!125 = !DILocation(line: 52, column: 32, scope: !121, atomGroup: 5, atomRank: 1)
!126 = !DILocation(line: 51, column: 32, scope: !121, atomGroup: 49, atomRank: 1)
!127 = !DILocation(line: 52, column: 32, scope: !121, atomGroup: 50, atomRank: 1)
!128 = !DILocation(line: 51, column: 32, scope: !121, atomGroup: 54, atomRank: 1)
!129 = !DILocation(line: 52, column: 32, scope: !121, atomGroup: 55, atomRank: 1)
!130 = !DILocation(line: 51, column: 32, scope: !121, atomGroup: 59, atomRank: 1)
!131 = !DILocation(line: 52, column: 32, scope: !121, atomGroup: 60, atomRank: 1)
!132 = !DILocation(line: 54, column: 10, scope: !113)
!133 = !DILocation(line: 54, column: 18, scope: !113, atomGroup: 8, atomRank: 1)
!134 = !DILocation(line: 0, scope: !14, inlinedAt: !135)
!135 = distinct !DILocation(line: 55, column: 5, scope: !113)
!136 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !135)
!137 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !135, atomGroup: 2, atomRank: 2)
!138 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !135, atomGroup: 2, atomRank: 1)
!139 = !DILocation(line: 42, column: 14, scope: !105, inlinedAt: !135)
!140 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !135, atomGroup: 3, atomRank: 1)
!141 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !135)
!142 = !DILocation(line: 0, scope: !14, inlinedAt: !143)
!143 = distinct !DILocation(line: 56, column: 5, scope: !113)
!144 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !143)
!145 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !143, atomGroup: 2, atomRank: 2)
!146 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !143, atomGroup: 2, atomRank: 1)
!147 = !DILocation(line: 42, column: 9, scope: !105, inlinedAt: !143)
!148 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !143, atomGroup: 3, atomRank: 1)
!149 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !143)
!150 = !DILocation(line: 57, column: 1, scope: !113, atomGroup: 9, atomRank: 1)
!151 = distinct !DISubprogram(name: "BtlStat_EndKind3", scope: !15, file: !15, line: 60, type: !114, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !152, keyInstructions: true)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "chr", arg: 1, scope: !151, file: !15, line: 60, type: !18)
!154 = !DILocalVariable(name: "i", scope: !151, file: !15, line: 61, type: !30)
!155 = !DILocation(line: 0, scope: !151)
!156 = !DILocation(line: 64, column: 22, scope: !157)
!157 = distinct !DILexicalBlock(scope: !158, file: !15, line: 63, column: 29)
!158 = distinct !DILexicalBlock(scope: !151, file: !15, line: 63, column: 5)
!159 = !DILocation(line: 64, column: 32, scope: !157, atomGroup: 4, atomRank: 1)
!160 = !DILocation(line: 65, column: 9, scope: !157)
!161 = !DILocation(line: 65, column: 32, scope: !157, atomGroup: 5, atomRank: 1)
!162 = !DILocation(line: 64, column: 32, scope: !157, atomGroup: 66, atomRank: 1)
!163 = !DILocation(line: 65, column: 32, scope: !157, atomGroup: 67, atomRank: 1)
!164 = !DILocation(line: 64, column: 32, scope: !157, atomGroup: 71, atomRank: 1)
!165 = !DILocation(line: 65, column: 32, scope: !157, atomGroup: 72, atomRank: 1)
!166 = !DILocation(line: 64, column: 32, scope: !157, atomGroup: 76, atomRank: 1)
!167 = !DILocation(line: 65, column: 32, scope: !157, atomGroup: 77, atomRank: 1)
!168 = !DILocation(line: 67, column: 10, scope: !151)
!169 = !DILocation(line: 67, column: 18, scope: !151, atomGroup: 8, atomRank: 1)
!170 = !DILocation(line: 0, scope: !14, inlinedAt: !171)
!171 = distinct !DILocation(line: 68, column: 5, scope: !151)
!172 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !171)
!173 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !171, atomGroup: 2, atomRank: 2)
!174 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !171, atomGroup: 2, atomRank: 1)
!175 = !DILocation(line: 42, column: 14, scope: !105, inlinedAt: !171)
!176 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !171, atomGroup: 3, atomRank: 1)
!177 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !171)
!178 = !DILocation(line: 0, scope: !14, inlinedAt: !179)
!179 = distinct !DILocation(line: 69, column: 5, scope: !151)
!180 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !179)
!181 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !179, atomGroup: 2, atomRank: 2)
!182 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !179, atomGroup: 2, atomRank: 1)
!183 = !DILocation(line: 42, column: 9, scope: !105, inlinedAt: !179)
!184 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !179, atomGroup: 3, atomRank: 1)
!185 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !179)
!186 = !DILocation(line: 70, column: 1, scope: !151, atomGroup: 9, atomRank: 1)
!187 = distinct !DISubprogram(name: "BtlStat_EndKind4", scope: !15, file: !15, line: 73, type: !114, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !188, keyInstructions: true)
!188 = !{!189, !190}
!189 = !DILocalVariable(name: "chr", arg: 1, scope: !187, file: !15, line: 73, type: !18)
!190 = !DILocalVariable(name: "i", scope: !187, file: !15, line: 74, type: !30)
!191 = !DILocation(line: 0, scope: !187)
!192 = !DILocation(line: 77, column: 22, scope: !193)
!193 = distinct !DILexicalBlock(scope: !194, file: !15, line: 76, column: 29)
!194 = distinct !DILexicalBlock(scope: !187, file: !15, line: 76, column: 5)
!195 = !DILocation(line: 77, column: 32, scope: !193, atomGroup: 4, atomRank: 1)
!196 = !DILocation(line: 78, column: 9, scope: !193)
!197 = !DILocation(line: 78, column: 32, scope: !193, atomGroup: 5, atomRank: 1)
!198 = !DILocation(line: 77, column: 32, scope: !193, atomGroup: 83, atomRank: 1)
!199 = !DILocation(line: 78, column: 32, scope: !193, atomGroup: 84, atomRank: 1)
!200 = !DILocation(line: 77, column: 32, scope: !193, atomGroup: 88, atomRank: 1)
!201 = !DILocation(line: 78, column: 32, scope: !193, atomGroup: 89, atomRank: 1)
!202 = !DILocation(line: 77, column: 32, scope: !193, atomGroup: 93, atomRank: 1)
!203 = !DILocation(line: 78, column: 32, scope: !193, atomGroup: 94, atomRank: 1)
!204 = !DILocation(line: 0, scope: !14, inlinedAt: !205)
!205 = distinct !DILocation(line: 80, column: 5, scope: !187)
!206 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !205)
!207 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !205, atomGroup: 2, atomRank: 2)
!208 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !205, atomGroup: 2, atomRank: 1)
!209 = !DILocation(line: 42, column: 14, scope: !105, inlinedAt: !205)
!210 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !205, atomGroup: 3, atomRank: 1)
!211 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !205)
!212 = !DILocation(line: 0, scope: !14, inlinedAt: !213)
!213 = distinct !DILocation(line: 81, column: 5, scope: !187)
!214 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !213)
!215 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !213, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !213, atomGroup: 2, atomRank: 1)
!217 = !DILocation(line: 42, column: 9, scope: !105, inlinedAt: !213)
!218 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !213, atomGroup: 3, atomRank: 1)
!219 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !213)
!220 = !DILocation(line: 82, column: 1, scope: !187, atomGroup: 8, atomRank: 1)
!221 = distinct !DISubprogram(name: "BtlStat_ClearPenalty", scope: !15, file: !15, line: 85, type: !114, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !222, keyInstructions: true)
!222 = !{!223, !224}
!223 = !DILocalVariable(name: "chr", arg: 1, scope: !221, file: !15, line: 85, type: !18)
!224 = !DILocalVariable(name: "i", scope: !221, file: !15, line: 86, type: !30)
!225 = !DILocation(line: 0, scope: !221)
!226 = !DILocation(line: 89, column: 22, scope: !227)
!227 = distinct !DILexicalBlock(scope: !228, file: !15, line: 88, column: 29)
!228 = distinct !DILexicalBlock(scope: !221, file: !15, line: 88, column: 5)
!229 = !DILocation(line: 89, column: 33, scope: !227, atomGroup: 4, atomRank: 1)
!230 = !DILocation(line: 90, column: 9, scope: !227)
!231 = !DILocation(line: 90, column: 33, scope: !227, atomGroup: 5, atomRank: 1)
!232 = !DILocation(line: 89, column: 33, scope: !227, atomGroup: 100, atomRank: 1)
!233 = !DILocation(line: 90, column: 33, scope: !227, atomGroup: 101, atomRank: 1)
!234 = !DILocation(line: 89, column: 33, scope: !227, atomGroup: 105, atomRank: 1)
!235 = !DILocation(line: 90, column: 33, scope: !227, atomGroup: 106, atomRank: 1)
!236 = !DILocation(line: 89, column: 33, scope: !227, atomGroup: 110, atomRank: 1)
!237 = !DILocation(line: 90, column: 33, scope: !227, atomGroup: 111, atomRank: 1)
!238 = !DILocation(line: 92, column: 1, scope: !221, atomGroup: 8, atomRank: 1)
!239 = distinct !DISubprogram(name: "BtlStat_ClearFrameMods", scope: !15, file: !15, line: 95, type: !114, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !240, keyInstructions: true)
!240 = !{!241, !242}
!241 = !DILocalVariable(name: "chr", arg: 1, scope: !239, file: !15, line: 95, type: !18)
!242 = !DILocalVariable(name: "i", scope: !239, file: !15, line: 96, type: !30)
!243 = !DILocation(line: 0, scope: !239)
!244 = !DILocation(line: 99, column: 22, scope: !245)
!245 = distinct !DILexicalBlock(scope: !246, file: !15, line: 98, column: 34)
!246 = distinct !DILexicalBlock(scope: !239, file: !15, line: 98, column: 5)
!247 = !DILocation(line: 99, column: 28, scope: !245, atomGroup: 4, atomRank: 1)
!248 = !DILocation(line: 99, column: 28, scope: !245, atomGroup: 117, atomRank: 1)
!249 = !DILocation(line: 99, column: 28, scope: !245, atomGroup: 121, atomRank: 1)
!250 = !DILocation(line: 99, column: 28, scope: !245, atomGroup: 125, atomRank: 1)
!251 = !DILocation(line: 101, column: 1, scope: !239, atomGroup: 7, atomRank: 1)
!252 = distinct !DISubprogram(name: "BtlStat_Reset", scope: !15, file: !15, line: 104, type: !114, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !253, keyInstructions: true)
!253 = !{!254, !255, !256}
!254 = !DILocalVariable(name: "chr", arg: 1, scope: !252, file: !15, line: 104, type: !18)
!255 = !DILocalVariable(name: "i", scope: !252, file: !15, line: 105, type: !30)
!256 = !DILocalVariable(name: "j", scope: !252, file: !15, line: 106, type: !30)
!257 = !DILocation(line: 0, scope: !252)
!258 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 7, atomRank: 1)
!259 = distinct !DILexicalBlock(scope: !260, file: !15, line: 109, column: 33)
!260 = distinct !DILexicalBlock(scope: !261, file: !15, line: 109, column: 9)
!261 = distinct !DILexicalBlock(scope: !262, file: !15, line: 108, column: 29)
!262 = distinct !DILexicalBlock(scope: !252, file: !15, line: 108, column: 5)
!263 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 8, atomRank: 1)
!264 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 9, atomRank: 1)
!265 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 10, atomRank: 1)
!266 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 11, atomRank: 1)
!267 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 12, atomRank: 1)
!268 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 13, atomRank: 1)
!269 = !DILocation(line: 110, column: 13, scope: !259)
!270 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 133, atomRank: 1)
!271 = !DILocation(line: 111, column: 13, scope: !259)
!272 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 134, atomRank: 1)
!273 = !DILocation(line: 112, column: 13, scope: !259)
!274 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 135, atomRank: 1)
!275 = !DILocation(line: 113, column: 13, scope: !259)
!276 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 136, atomRank: 1)
!277 = !DILocation(line: 114, column: 13, scope: !259)
!278 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 137, atomRank: 1)
!279 = !DILocation(line: 115, column: 13, scope: !259)
!280 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 138, atomRank: 1)
!281 = !DILocation(line: 116, column: 13, scope: !259)
!282 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 139, atomRank: 1)
!283 = !DILocation(line: 118, column: 22, scope: !261)
!284 = !DILocation(line: 118, column: 28, scope: !261, atomGroup: 16, atomRank: 1)
!285 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 144, atomRank: 1)
!286 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 145, atomRank: 1)
!287 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 146, atomRank: 1)
!288 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 147, atomRank: 1)
!289 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 148, atomRank: 1)
!290 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 149, atomRank: 1)
!291 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 150, atomRank: 1)
!292 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 151, atomRank: 1)
!293 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 152, atomRank: 1)
!294 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 153, atomRank: 1)
!295 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 154, atomRank: 1)
!296 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 155, atomRank: 1)
!297 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 156, atomRank: 1)
!298 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 157, atomRank: 1)
!299 = !DILocation(line: 118, column: 28, scope: !261, atomGroup: 158, atomRank: 1)
!300 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 163, atomRank: 1)
!301 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 164, atomRank: 1)
!302 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 165, atomRank: 1)
!303 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 166, atomRank: 1)
!304 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 167, atomRank: 1)
!305 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 168, atomRank: 1)
!306 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 169, atomRank: 1)
!307 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 170, atomRank: 1)
!308 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 171, atomRank: 1)
!309 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 172, atomRank: 1)
!310 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 173, atomRank: 1)
!311 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 174, atomRank: 1)
!312 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 175, atomRank: 1)
!313 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 176, atomRank: 1)
!314 = !DILocation(line: 118, column: 28, scope: !261, atomGroup: 177, atomRank: 1)
!315 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 182, atomRank: 1)
!316 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 183, atomRank: 1)
!317 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 184, atomRank: 1)
!318 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 185, atomRank: 1)
!319 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 186, atomRank: 1)
!320 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 187, atomRank: 1)
!321 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 188, atomRank: 1)
!322 = !DILocation(line: 110, column: 34, scope: !259, atomGroup: 189, atomRank: 1)
!323 = !DILocation(line: 111, column: 35, scope: !259, atomGroup: 190, atomRank: 1)
!324 = !DILocation(line: 112, column: 36, scope: !259, atomGroup: 191, atomRank: 1)
!325 = !DILocation(line: 113, column: 36, scope: !259, atomGroup: 192, atomRank: 1)
!326 = !DILocation(line: 114, column: 36, scope: !259, atomGroup: 193, atomRank: 1)
!327 = !DILocation(line: 115, column: 37, scope: !259, atomGroup: 194, atomRank: 1)
!328 = !DILocation(line: 116, column: 35, scope: !259, atomGroup: 195, atomRank: 1)
!329 = !DILocation(line: 118, column: 28, scope: !261, atomGroup: 196, atomRank: 1)
!330 = !DILocation(line: 120, column: 1, scope: !252, atomGroup: 19, atomRank: 1)
!331 = distinct !DISubprogram(name: "BtlStat_Update", scope: !15, file: !15, line: 123, type: !114, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !332, keyInstructions: true)
!332 = !{!333, !334, !335}
!333 = !DILocalVariable(name: "chr", arg: 1, scope: !331, file: !15, line: 123, type: !18)
!334 = !DILocalVariable(name: "i", scope: !331, file: !15, line: 124, type: !30)
!335 = !DILocalVariable(name: "j", scope: !331, file: !15, line: 125, type: !30)
!336 = !DILocation(line: 0, scope: !331)
!337 = !DILocation(line: 129, column: 34, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !15, line: 128, column: 33)
!339 = distinct !DILexicalBlock(scope: !340, file: !15, line: 128, column: 9)
!340 = distinct !DILexicalBlock(scope: !341, file: !15, line: 127, column: 29)
!341 = distinct !DILexicalBlock(scope: !331, file: !15, line: 127, column: 5)
!342 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 7, atomRank: 2)
!343 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 7, atomRank: 1)
!344 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 8, atomRank: 2)
!345 = distinct !DILexicalBlock(scope: !338, file: !15, line: 130, column: 17)
!346 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 8, atomRank: 1)
!347 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 9, atomRank: 1)
!348 = distinct !DILexicalBlock(scope: !345, file: !15, line: 130, column: 45)
!349 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 10, atomRank: 1)
!350 = !DILocation(line: 0, scope: !14, inlinedAt: !351)
!351 = distinct !DILocation(line: 133, column: 17, scope: !348)
!352 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !351)
!353 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 2, atomRank: 2)
!354 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 2, atomRank: 1)
!355 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 3, atomRank: 1)
!356 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !351)
!357 = !DILocation(line: 129, column: 13, scope: !338)
!358 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 204, atomRank: 2)
!359 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 204, atomRank: 1)
!360 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 205, atomRank: 2)
!361 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 205, atomRank: 1)
!362 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 206, atomRank: 1)
!363 = !DILocation(line: 132, column: 17, scope: !348)
!364 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 207, atomRank: 1)
!365 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 208, atomRank: 2)
!366 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 208, atomRank: 1)
!367 = !DILocation(line: 42, column: 9, scope: !105, inlinedAt: !351)
!368 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 209, atomRank: 1)
!369 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 214, atomRank: 2)
!370 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 214, atomRank: 1)
!371 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 215, atomRank: 2)
!372 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 215, atomRank: 1)
!373 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 216, atomRank: 1)
!374 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 217, atomRank: 1)
!375 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 218, atomRank: 2)
!376 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 218, atomRank: 1)
!377 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 219, atomRank: 1)
!378 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 220, atomRank: 2)
!379 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 220, atomRank: 1)
!380 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 221, atomRank: 2)
!381 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 221, atomRank: 1)
!382 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 222, atomRank: 1)
!383 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 223, atomRank: 1)
!384 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 224, atomRank: 2)
!385 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 224, atomRank: 1)
!386 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 225, atomRank: 1)
!387 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 230, atomRank: 2)
!388 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 230, atomRank: 1)
!389 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 231, atomRank: 2)
!390 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 231, atomRank: 1)
!391 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 232, atomRank: 1)
!392 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 233, atomRank: 1)
!393 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 234, atomRank: 2)
!394 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 234, atomRank: 1)
!395 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 235, atomRank: 1)
!396 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 236, atomRank: 2)
!397 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 236, atomRank: 1)
!398 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 237, atomRank: 2)
!399 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 237, atomRank: 1)
!400 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 238, atomRank: 1)
!401 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 239, atomRank: 1)
!402 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 240, atomRank: 2)
!403 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 240, atomRank: 1)
!404 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 241, atomRank: 1)
!405 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 246, atomRank: 2)
!406 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 246, atomRank: 1)
!407 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 247, atomRank: 2)
!408 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 247, atomRank: 1)
!409 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 248, atomRank: 1)
!410 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 249, atomRank: 1)
!411 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 250, atomRank: 2)
!412 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 250, atomRank: 1)
!413 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 251, atomRank: 1)
!414 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 252, atomRank: 2)
!415 = !DILocation(line: 129, column: 34, scope: !338, atomGroup: 252, atomRank: 1)
!416 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 253, atomRank: 2)
!417 = !DILocation(line: 130, column: 39, scope: !345, atomGroup: 253, atomRank: 1)
!418 = !DILocation(line: 131, column: 39, scope: !348, atomGroup: 254, atomRank: 1)
!419 = !DILocation(line: 132, column: 39, scope: !348, atomGroup: 255, atomRank: 1)
!420 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 256, atomRank: 2)
!421 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !351, atomGroup: 256, atomRank: 1)
!422 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !351, atomGroup: 257, atomRank: 1)
!423 = !DILocation(line: 137, column: 31, scope: !424)
!424 = distinct !DILexicalBlock(scope: !331, file: !15, line: 137, column: 9)
!425 = !DILocation(line: 137, column: 10, scope: !424)
!426 = !DILocation(line: 137, column: 10, scope: !424, atomGroup: 15, atomRank: 2)
!427 = !DILocation(line: 137, column: 55, scope: !424, atomGroup: 15, atomRank: 1)
!428 = !DILocation(line: 137, column: 79, scope: !424)
!429 = !DILocation(line: 137, column: 58, scope: !424)
!430 = !DILocation(line: 137, column: 58, scope: !424, atomGroup: 16, atomRank: 2)
!431 = !DILocation(line: 137, column: 100, scope: !424, atomGroup: 16, atomRank: 1)
!432 = !DILocation(line: 137, column: 104, scope: !424)
!433 = !DILocation(line: 137, column: 104, scope: !424, atomGroup: 17, atomRank: 2)
!434 = !DILocation(line: 137, column: 100, scope: !424, atomGroup: 17, atomRank: 1)
!435 = !DILocation(line: 0, scope: !113, inlinedAt: !436)
!436 = distinct !DILocation(line: 138, column: 9, scope: !437)
!437 = distinct !DILexicalBlock(scope: !424, file: !15, line: 137, column: 137)
!438 = !DILocation(line: 51, column: 22, scope: !121, inlinedAt: !436)
!439 = !DILocation(line: 51, column: 32, scope: !121, inlinedAt: !436, atomGroup: 4, atomRank: 1)
!440 = !DILocation(line: 52, column: 9, scope: !121, inlinedAt: !436)
!441 = !DILocation(line: 52, column: 32, scope: !121, inlinedAt: !436, atomGroup: 5, atomRank: 1)
!442 = !DILocation(line: 51, column: 32, scope: !121, inlinedAt: !436, atomGroup: 49, atomRank: 1)
!443 = !DILocation(line: 52, column: 32, scope: !121, inlinedAt: !436, atomGroup: 50, atomRank: 1)
!444 = !DILocation(line: 51, column: 32, scope: !121, inlinedAt: !436, atomGroup: 54, atomRank: 1)
!445 = !DILocation(line: 52, column: 32, scope: !121, inlinedAt: !436, atomGroup: 55, atomRank: 1)
!446 = !DILocation(line: 51, column: 32, scope: !121, inlinedAt: !436, atomGroup: 59, atomRank: 1)
!447 = !DILocation(line: 52, column: 32, scope: !121, inlinedAt: !436, atomGroup: 60, atomRank: 1)
!448 = !DILocation(line: 54, column: 10, scope: !113, inlinedAt: !436)
!449 = !DILocation(line: 54, column: 18, scope: !113, inlinedAt: !436, atomGroup: 8, atomRank: 1)
!450 = !DILocation(line: 0, scope: !14, inlinedAt: !451)
!451 = distinct !DILocation(line: 55, column: 5, scope: !113, inlinedAt: !436)
!452 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !451)
!453 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !451, atomGroup: 2, atomRank: 2)
!454 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !451, atomGroup: 2, atomRank: 1)
!455 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !451, atomGroup: 3, atomRank: 1)
!456 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !451)
!457 = !DILocation(line: 0, scope: !14, inlinedAt: !458)
!458 = distinct !DILocation(line: 56, column: 5, scope: !113, inlinedAt: !436)
!459 = !DILocation(line: 41, column: 9, scope: !100, inlinedAt: !458)
!460 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !458, atomGroup: 2, atomRank: 2)
!461 = !DILocation(line: 41, column: 41, scope: !100, inlinedAt: !458, atomGroup: 2, atomRank: 1)
!462 = !DILocation(line: 42, column: 9, scope: !105, inlinedAt: !458)
!463 = !DILocation(line: 42, column: 24, scope: !105, inlinedAt: !458, atomGroup: 3, atomRank: 1)
!464 = !DILocation(line: 43, column: 5, scope: !105, inlinedAt: !458)
!465 = !DILocation(line: 140, column: 1, scope: !331, atomGroup: 18, atomRank: 1)
!466 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !15, file: !15, line: 26, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!467 = !DISubroutineType(types: !468)
!468 = !{!30, !30}
!469 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !15, file: !15, line: 24, type: !470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubroutineType(types: !471)
!471 = !{!30, !18}
!472 = !DISubprogram(name: "BtlAct_GetPrev", scope: !15, file: !15, line: 25, type: !470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!473 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !15, file: !15, line: 27, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = distinct !DISubprogram(name: "BtlStat_SetBase", scope: !15, file: !15, line: 143, type: !475, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !477, keyInstructions: true)
!475 = !DISubroutineType(types: !476)
!476 = !{null, !18, !30, !30, !30, !30}
!477 = !{!478, !479, !480, !481, !482}
!478 = !DILocalVariable(name: "chr", arg: 1, scope: !474, file: !15, line: 143, type: !18)
!479 = !DILocalVariable(name: "stat", arg: 2, scope: !474, file: !15, line: 143, type: !30)
!480 = !DILocalVariable(name: "slot", arg: 3, scope: !474, file: !15, line: 143, type: !30)
!481 = !DILocalVariable(name: "val", arg: 4, scope: !474, file: !15, line: 143, type: !30)
!482 = !DILocalVariable(name: "add", arg: 5, scope: !474, file: !15, line: 143, type: !30)
!483 = !DILocation(line: 0, scope: !474)
!484 = !DILocation(line: 144, column: 9, scope: !485, atomGroup: 1, atomRank: 2)
!485 = distinct !DILexicalBlock(scope: !474, file: !15, line: 144, column: 9)
!486 = !DILocation(line: 144, column: 9, scope: !485, atomGroup: 1, atomRank: 1)
!487 = !DILocation(line: 145, column: 14, scope: !488)
!488 = distinct !DILexicalBlock(scope: !485, file: !15, line: 144, column: 14)
!489 = !DILocation(line: 145, column: 9, scope: !488)
!490 = !DILocation(line: 145, column: 36, scope: !488)
!491 = !DILocation(line: 145, column: 36, scope: !488, atomGroup: 2, atomRank: 2)
!492 = !DILocation(line: 145, column: 36, scope: !488, atomGroup: 2, atomRank: 1)
!493 = !DILocation(line: 146, column: 5, scope: !488)
!494 = !DILocation(line: 147, column: 38, scope: !495, atomGroup: 3, atomRank: 2)
!495 = distinct !DILexicalBlock(scope: !485, file: !15, line: 146, column: 12)
!496 = !DILocation(line: 147, column: 14, scope: !495)
!497 = !DILocation(line: 147, column: 9, scope: !495)
!498 = !DILocation(line: 147, column: 36, scope: !495, atomGroup: 3, atomRank: 1)
!499 = !DILocation(line: 149, column: 1, scope: !474, atomGroup: 4, atomRank: 1)
!500 = distinct !DISubprogram(name: "BtlStat_SetFrameMod", scope: !15, file: !15, line: 152, type: !501, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !503, keyInstructions: true)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !18, !30, !30, !30}
!503 = !{!504, !505, !506, !507}
!504 = !DILocalVariable(name: "chr", arg: 1, scope: !500, file: !15, line: 152, type: !18)
!505 = !DILocalVariable(name: "stat", arg: 2, scope: !500, file: !15, line: 152, type: !30)
!506 = !DILocalVariable(name: "val", arg: 3, scope: !500, file: !15, line: 152, type: !30)
!507 = !DILocalVariable(name: "add", arg: 4, scope: !500, file: !15, line: 152, type: !30)
!508 = !DILocation(line: 0, scope: !500)
!509 = !DILocation(line: 153, column: 9, scope: !510, atomGroup: 1, atomRank: 2)
!510 = distinct !DILexicalBlock(scope: !500, file: !15, line: 153, column: 9)
!511 = !DILocation(line: 153, column: 9, scope: !510, atomGroup: 1, atomRank: 1)
!512 = !DILocation(line: 154, column: 9, scope: !513)
!513 = distinct !DILexicalBlock(scope: !510, file: !15, line: 153, column: 14)
!514 = !DILocation(line: 154, column: 25, scope: !513)
!515 = !DILocation(line: 154, column: 31, scope: !513)
!516 = !DILocation(line: 154, column: 31, scope: !513, atomGroup: 2, atomRank: 2)
!517 = !DILocation(line: 154, column: 31, scope: !513, atomGroup: 2, atomRank: 1)
!518 = !DILocation(line: 155, column: 5, scope: !513)
!519 = !DILocation(line: 156, column: 33, scope: !520, atomGroup: 3, atomRank: 2)
!520 = distinct !DILexicalBlock(scope: !510, file: !15, line: 155, column: 12)
!521 = !DILocation(line: 156, column: 9, scope: !520)
!522 = !DILocation(line: 156, column: 25, scope: !520)
!523 = !DILocation(line: 156, column: 31, scope: !520, atomGroup: 3, atomRank: 1)
!524 = !DILocation(line: 158, column: 1, scope: !500, atomGroup: 4, atomRank: 1)
!525 = distinct !DISubprogram(name: "BtlStat_SetTimed", scope: !15, file: !15, line: 161, type: !526, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !528, keyInstructions: true)
!526 = !DISubroutineType(types: !527)
!527 = !{null, !18, !30, !30, !30, !30, !30}
!528 = !{!529, !530, !531, !532, !533, !534}
!529 = !DILocalVariable(name: "chr", arg: 1, scope: !525, file: !15, line: 161, type: !18)
!530 = !DILocalVariable(name: "stat", arg: 2, scope: !525, file: !15, line: 161, type: !30)
!531 = !DILocalVariable(name: "slot", arg: 3, scope: !525, file: !15, line: 161, type: !30)
!532 = !DILocalVariable(name: "val", arg: 4, scope: !525, file: !15, line: 161, type: !30)
!533 = !DILocalVariable(name: "add", arg: 5, scope: !525, file: !15, line: 161, type: !30)
!534 = !DILocalVariable(name: "time", arg: 6, scope: !525, file: !15, line: 161, type: !30)
!535 = !DILocation(line: 0, scope: !525)
!536 = !DILocation(line: 162, column: 9, scope: !537, atomGroup: 1, atomRank: 2)
!537 = distinct !DILexicalBlock(scope: !525, file: !15, line: 162, column: 9)
!538 = !DILocation(line: 162, column: 9, scope: !537, atomGroup: 1, atomRank: 1)
!539 = !DILocation(line: 163, column: 9, scope: !540)
!540 = distinct !DILexicalBlock(scope: !537, file: !15, line: 162, column: 14)
!541 = !DILocation(line: 163, column: 25, scope: !540)
!542 = !DILocation(line: 163, column: 37, scope: !540)
!543 = !DILocation(line: 163, column: 37, scope: !540, atomGroup: 2, atomRank: 2)
!544 = !DILocation(line: 163, column: 37, scope: !540, atomGroup: 2, atomRank: 1)
!545 = !DILocation(line: 164, column: 5, scope: !540)
!546 = !DILocation(line: 165, column: 39, scope: !547, atomGroup: 3, atomRank: 2)
!547 = distinct !DILexicalBlock(scope: !537, file: !15, line: 164, column: 12)
!548 = !DILocation(line: 165, column: 9, scope: !547)
!549 = !DILocation(line: 165, column: 25, scope: !547)
!550 = !DILocation(line: 165, column: 37, scope: !547, atomGroup: 3, atomRank: 1)
!551 = !DILocation(line: 167, column: 5, scope: !525)
!552 = !DILocation(line: 167, column: 21, scope: !525)
!553 = !DILocation(line: 167, column: 33, scope: !525, atomGroup: 4, atomRank: 1)
!554 = !DILocation(line: 168, column: 1, scope: !525, atomGroup: 5, atomRank: 1)
!555 = distinct !DISubprogram(name: "BtlStat_SetKind2", scope: !15, file: !15, line: 171, type: !475, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !556, keyInstructions: true)
!556 = !{!557, !558, !559, !560, !561}
!557 = !DILocalVariable(name: "chr", arg: 1, scope: !555, file: !15, line: 171, type: !18)
!558 = !DILocalVariable(name: "stat", arg: 2, scope: !555, file: !15, line: 171, type: !30)
!559 = !DILocalVariable(name: "slot", arg: 3, scope: !555, file: !15, line: 171, type: !30)
!560 = !DILocalVariable(name: "val", arg: 4, scope: !555, file: !15, line: 171, type: !30)
!561 = !DILocalVariable(name: "add", arg: 5, scope: !555, file: !15, line: 171, type: !30)
!562 = !DILocation(line: 0, scope: !555)
!563 = !DILocation(line: 172, column: 9, scope: !564, atomGroup: 1, atomRank: 2)
!564 = distinct !DILexicalBlock(scope: !555, file: !15, line: 172, column: 9)
!565 = !DILocation(line: 172, column: 9, scope: !564, atomGroup: 1, atomRank: 1)
!566 = !DILocation(line: 173, column: 9, scope: !567)
!567 = distinct !DILexicalBlock(scope: !564, file: !15, line: 172, column: 14)
!568 = !DILocation(line: 173, column: 25, scope: !567)
!569 = !DILocation(line: 173, column: 38, scope: !567)
!570 = !DILocation(line: 173, column: 38, scope: !567, atomGroup: 2, atomRank: 2)
!571 = !DILocation(line: 173, column: 38, scope: !567, atomGroup: 2, atomRank: 1)
!572 = !DILocation(line: 174, column: 5, scope: !567)
!573 = !DILocation(line: 175, column: 40, scope: !574, atomGroup: 3, atomRank: 2)
!574 = distinct !DILexicalBlock(scope: !564, file: !15, line: 174, column: 12)
!575 = !DILocation(line: 175, column: 9, scope: !574)
!576 = !DILocation(line: 175, column: 25, scope: !574)
!577 = !DILocation(line: 175, column: 38, scope: !574, atomGroup: 3, atomRank: 1)
!578 = !DILocation(line: 177, column: 1, scope: !555, atomGroup: 4, atomRank: 1)
!579 = distinct !DISubprogram(name: "BtlStat_SetKind3", scope: !15, file: !15, line: 180, type: !475, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !580, keyInstructions: true)
!580 = !{!581, !582, !583, !584, !585}
!581 = !DILocalVariable(name: "chr", arg: 1, scope: !579, file: !15, line: 180, type: !18)
!582 = !DILocalVariable(name: "stat", arg: 2, scope: !579, file: !15, line: 180, type: !30)
!583 = !DILocalVariable(name: "slot", arg: 3, scope: !579, file: !15, line: 180, type: !30)
!584 = !DILocalVariable(name: "val", arg: 4, scope: !579, file: !15, line: 180, type: !30)
!585 = !DILocalVariable(name: "add", arg: 5, scope: !579, file: !15, line: 180, type: !30)
!586 = !DILocation(line: 0, scope: !579)
!587 = !DILocation(line: 181, column: 9, scope: !588, atomGroup: 1, atomRank: 2)
!588 = distinct !DILexicalBlock(scope: !579, file: !15, line: 181, column: 9)
!589 = !DILocation(line: 181, column: 9, scope: !588, atomGroup: 1, atomRank: 1)
!590 = !DILocation(line: 182, column: 9, scope: !591)
!591 = distinct !DILexicalBlock(scope: !588, file: !15, line: 181, column: 14)
!592 = !DILocation(line: 182, column: 25, scope: !591)
!593 = !DILocation(line: 182, column: 38, scope: !591)
!594 = !DILocation(line: 182, column: 38, scope: !591, atomGroup: 2, atomRank: 2)
!595 = !DILocation(line: 182, column: 38, scope: !591, atomGroup: 2, atomRank: 1)
!596 = !DILocation(line: 183, column: 5, scope: !591)
!597 = !DILocation(line: 184, column: 40, scope: !598, atomGroup: 3, atomRank: 2)
!598 = distinct !DILexicalBlock(scope: !588, file: !15, line: 183, column: 12)
!599 = !DILocation(line: 184, column: 9, scope: !598)
!600 = !DILocation(line: 184, column: 25, scope: !598)
!601 = !DILocation(line: 184, column: 38, scope: !598, atomGroup: 3, atomRank: 1)
!602 = !DILocation(line: 186, column: 1, scope: !579, atomGroup: 4, atomRank: 1)
!603 = distinct !DISubprogram(name: "BtlStat_SetKind4", scope: !15, file: !15, line: 189, type: !475, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !604, keyInstructions: true)
!604 = !{!605, !606, !607, !608, !609}
!605 = !DILocalVariable(name: "chr", arg: 1, scope: !603, file: !15, line: 189, type: !18)
!606 = !DILocalVariable(name: "stat", arg: 2, scope: !603, file: !15, line: 189, type: !30)
!607 = !DILocalVariable(name: "slot", arg: 3, scope: !603, file: !15, line: 189, type: !30)
!608 = !DILocalVariable(name: "val", arg: 4, scope: !603, file: !15, line: 189, type: !30)
!609 = !DILocalVariable(name: "add", arg: 5, scope: !603, file: !15, line: 189, type: !30)
!610 = !DILocation(line: 0, scope: !603)
!611 = !DILocation(line: 190, column: 9, scope: !612, atomGroup: 1, atomRank: 2)
!612 = distinct !DILexicalBlock(scope: !603, file: !15, line: 190, column: 9)
!613 = !DILocation(line: 190, column: 9, scope: !612, atomGroup: 1, atomRank: 1)
!614 = !DILocation(line: 191, column: 9, scope: !615)
!615 = distinct !DILexicalBlock(scope: !612, file: !15, line: 190, column: 14)
!616 = !DILocation(line: 191, column: 25, scope: !615)
!617 = !DILocation(line: 191, column: 38, scope: !615)
!618 = !DILocation(line: 191, column: 38, scope: !615, atomGroup: 2, atomRank: 2)
!619 = !DILocation(line: 191, column: 38, scope: !615, atomGroup: 2, atomRank: 1)
!620 = !DILocation(line: 192, column: 5, scope: !615)
!621 = !DILocation(line: 193, column: 40, scope: !622, atomGroup: 3, atomRank: 2)
!622 = distinct !DILexicalBlock(scope: !612, file: !15, line: 192, column: 12)
!623 = !DILocation(line: 193, column: 9, scope: !622)
!624 = !DILocation(line: 193, column: 25, scope: !622)
!625 = !DILocation(line: 193, column: 38, scope: !622, atomGroup: 3, atomRank: 1)
!626 = !DILocation(line: 195, column: 1, scope: !603, atomGroup: 4, atomRank: 1)
!627 = distinct !DISubprogram(name: "BtlStat_SetPenalty", scope: !15, file: !15, line: 198, type: !501, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630, !631, !632}
!629 = !DILocalVariable(name: "chr", arg: 1, scope: !627, file: !15, line: 198, type: !18)
!630 = !DILocalVariable(name: "stat", arg: 2, scope: !627, file: !15, line: 198, type: !30)
!631 = !DILocalVariable(name: "slot", arg: 3, scope: !627, file: !15, line: 198, type: !30)
!632 = !DILocalVariable(name: "val", arg: 4, scope: !627, file: !15, line: 198, type: !30)
!633 = !DILocation(line: 0, scope: !627)
!634 = !DILocation(line: 199, column: 37, scope: !627, atomGroup: 1, atomRank: 2)
!635 = !DILocation(line: 199, column: 5, scope: !627)
!636 = !DILocation(line: 199, column: 21, scope: !627)
!637 = !DILocation(line: 199, column: 35, scope: !627, atomGroup: 1, atomRank: 1)
!638 = !DILocation(line: 200, column: 1, scope: !627, atomGroup: 2, atomRank: 1)
!639 = distinct !DISubprogram(name: "BtlStat_GetMod", scope: !15, file: !15, line: 203, type: !111, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !640, keyInstructions: true)
!640 = !{!641, !642, !643, !645, !646, !647}
!641 = !DILocalVariable(name: "chr", arg: 1, scope: !639, file: !15, line: 203, type: !18)
!642 = !DILocalVariable(name: "stat", arg: 2, scope: !639, file: !15, line: 203, type: !30)
!643 = !DILocalVariable(name: "m", scope: !639, file: !15, line: 204, type: !644)
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!645 = !DILocalVariable(name: "i", scope: !639, file: !15, line: 205, type: !30)
!646 = !DILocalVariable(name: "sum", scope: !639, file: !15, line: 206, type: !30)
!647 = !DILocalVariable(name: "lost", scope: !639, file: !15, line: 207, type: !30)
!648 = !DILocation(line: 0, scope: !639)
!649 = !DILocation(line: 209, column: 15, scope: !639)
!650 = !DILocation(line: 209, column: 10, scope: !639)
!651 = !DILocation(line: 209, column: 10, scope: !639, atomGroup: 1, atomRank: 3)
!652 = !DILocation(line: 209, column: 9, scope: !639, atomGroup: 1, atomRank: 2)
!653 = !DILocation(line: 212, column: 16, scope: !654)
!654 = distinct !DILexicalBlock(scope: !655, file: !15, line: 211, column: 29)
!655 = distinct !DILexicalBlock(scope: !639, file: !15, line: 211, column: 5)
!656 = !DILocation(line: 213, column: 16, scope: !654)
!657 = !DILocation(line: 213, column: 13, scope: !654, atomGroup: 7, atomRank: 2)
!658 = !DILocation(line: 214, column: 16, scope: !654)
!659 = !DILocation(line: 214, column: 13, scope: !654, atomGroup: 8, atomRank: 2)
!660 = !DILocation(line: 215, column: 16, scope: !654)
!661 = !DILocation(line: 215, column: 13, scope: !654, atomGroup: 9, atomRank: 2)
!662 = !DILocation(line: 216, column: 16, scope: !654)
!663 = !DILocation(line: 216, column: 13, scope: !654, atomGroup: 10, atomRank: 2)
!664 = !DILocation(line: 212, column: 13, scope: !654, atomGroup: 265, atomRank: 2)
!665 = !DILocation(line: 213, column: 13, scope: !654, atomGroup: 266, atomRank: 2)
!666 = !DILocation(line: 214, column: 13, scope: !654, atomGroup: 267, atomRank: 2)
!667 = !DILocation(line: 215, column: 13, scope: !654, atomGroup: 268, atomRank: 2)
!668 = !DILocation(line: 216, column: 13, scope: !654, atomGroup: 269, atomRank: 2)
!669 = !DILocation(line: 218, column: 10, scope: !670)
!670 = distinct !DILexicalBlock(scope: !639, file: !15, line: 218, column: 9)
!671 = !DILocation(line: 218, column: 10, scope: !670, atomGroup: 13, atomRank: 2)
!672 = !DILocation(line: 218, column: 9, scope: !670, atomGroup: 13, atomRank: 1)
!673 = !DILocation(line: 220, column: 20, scope: !674)
!674 = distinct !DILexicalBlock(scope: !675, file: !15, line: 219, column: 33)
!675 = distinct !DILexicalBlock(scope: !676, file: !15, line: 219, column: 9)
!676 = distinct !DILexicalBlock(scope: !670, file: !15, line: 218, column: 36)
!677 = !DILocation(line: 220, column: 17, scope: !674, atomGroup: 17, atomRank: 2)
!678 = !DILocation(line: 220, column: 17, scope: !674, atomGroup: 273, atomRank: 2)
!679 = !DILocation(line: 223, column: 15, scope: !639)
!680 = !DILocation(line: 210, column: 9, scope: !639, atomGroup: 2, atomRank: 1)
!681 = !DILocation(line: 223, column: 12, scope: !639)
!682 = !DILocation(line: 223, column: 9, scope: !639, atomGroup: 20, atomRank: 2)
!683 = !DILocation(line: 224, column: 13, scope: !639)
!684 = !DILocation(line: 224, column: 44, scope: !639)
!685 = !DILocation(line: 224, column: 56, scope: !639)
!686 = !DILocation(line: 225, column: 5, scope: !639, atomGroup: 22, atomRank: 1)
!687 = !DILocation(line: 224, column: 87, scope: !639)
!688 = !DILocation(line: 224, column: 54, scope: !639)
!689 = !DILocation(line: 224, column: 95, scope: !639)
!690 = !DILocation(line: 224, column: 103, scope: !639, atomGroup: 21, atomRank: 2)
!691 = !DILocation(line: 0, scope: !692)
!692 = distinct !DILexicalBlock(scope: !639, file: !15, line: 225, column: 19)
!693 = !DILocation(line: 247, column: 13, scope: !639, atomGroup: 35, atomRank: 2)
!694 = !DILocation(line: 247, column: 5, scope: !639, atomGroup: 35, atomRank: 1)
!695 = !DILocation(line: 260, column: 17, scope: !696, atomGroup: 39, atomRank: 1)
!696 = distinct !DILexicalBlock(scope: !697, file: !15, line: 260, column: 17)
!697 = distinct !DILexicalBlock(scope: !639, file: !15, line: 247, column: 32)
!698 = !DILocation(line: 265, column: 17, scope: !699, atomGroup: 42, atomRank: 1)
!699 = distinct !DILexicalBlock(scope: !697, file: !15, line: 265, column: 17)
!700 = !DILocation(line: 0, scope: !697)
!701 = !DILocation(line: 270, column: 12, scope: !639, atomGroup: 46, atomRank: 2)
!702 = !DILocation(line: 270, column: 5, scope: !639, atomGroup: 46, atomRank: 1)
!703 = !DISubprogram(name: "BtlChar_TestFlag", scope: !15, file: !15, line: 28, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !15, file: !15, line: 30, type: !705, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!705 = !DISubroutineType(types: !706)
!706 = !{!707, !18}
!707 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !708, size: 64)
!708 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatGauge", file: !20, line: 115, baseType: !709)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatGauge", file: !20, line: 112, size: 64, elements: !710)
!710 = !{!711, !712}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !709, file: !20, line: 113, baseType: !30, size: 32)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !709, file: !20, line: 114, baseType: !30, size: 32, offset: 32)
!713 = !DISubprogram(name: "BtlMember_HasAbility", scope: !15, file: !15, line: 31, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DISubprogram(name: "Battle_GetStage", scope: !15, file: !15, line: 32, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubroutineType(types: !716)
!716 = !{!30}
!717 = !DISubprogram(name: "BtlUtil_Clamp", scope: !15, file: !15, line: 33, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!718 = !DISubroutineType(types: !719)
!719 = !{!30, !30, !30, !30}
!720 = distinct !DISubprogram(name: "BtlStat_GetLevel0", scope: !15, file: !15, line: 274, type: !470, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !721, keyInstructions: true)
!721 = !{!722, !723, !724}
!722 = !DILocalVariable(name: "chr", arg: 1, scope: !720, file: !15, line: 274, type: !18)
!723 = !DILocalVariable(name: "bonus", scope: !720, file: !15, line: 275, type: !30)
!724 = !DILocalVariable(name: "__r2l1", scope: !725, file: !15, line: 277, type: !30)
!725 = distinct !DILexicalBlock(scope: !720, file: !15, line: 277, column: 13)
!726 = !DILocation(line: 0, scope: !720)
!727 = !DILocation(line: 275, column: 17, scope: !720)
!728 = !DILocation(line: 275, column: 43, scope: !720)
!729 = !DILocation(line: 275, column: 17, scope: !720, atomGroup: 1, atomRank: 2)
!730 = !DILocation(line: 277, column: 45, scope: !725)
!731 = !DILocation(line: 277, column: 43, scope: !725, atomGroup: 3, atomRank: 2)
!732 = !DILocation(line: 0, scope: !725)
!733 = !DILocation(line: 277, column: 70, scope: !725, atomGroup: 2, atomRank: 2)
!734 = !DILocation(line: 277, column: 5, scope: !720, atomGroup: 4, atomRank: 1)
!735 = !DISubprogram(name: "BtlMember_GetActive", scope: !15, file: !15, line: 29, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubroutineType(types: !737)
!737 = !{!738, !18}
!738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !739, size: 64)
!739 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatMember", file: !20, line: 121, baseType: !740)
!740 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatMember", file: !20, line: 118, size: 320, elements: !741)
!741 = !{!742, !743}
!742 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !740, file: !20, line: 119, baseType: !24, size: 96)
!743 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !740, file: !20, line: 120, baseType: !744, size: 224, offset: 96)
!744 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 224, elements: !745)
!745 = !{!746}
!746 = !DISubrange(count: 7)
!747 = distinct !DISubprogram(name: "BtlStat_GetLevel1", scope: !15, file: !15, line: 281, type: !470, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !748, keyInstructions: true)
!748 = !{!749, !750, !751}
!749 = !DILocalVariable(name: "chr", arg: 1, scope: !747, file: !15, line: 281, type: !18)
!750 = !DILocalVariable(name: "bonus", scope: !747, file: !15, line: 282, type: !30)
!751 = !DILocalVariable(name: "__r2l2", scope: !752, file: !15, line: 284, type: !30)
!752 = distinct !DILexicalBlock(scope: !747, file: !15, line: 284, column: 13)
!753 = !DILocation(line: 0, scope: !747)
!754 = !DILocation(line: 282, column: 17, scope: !747)
!755 = !DILocation(line: 282, column: 17, scope: !747, atomGroup: 1, atomRank: 2)
!756 = !DILocation(line: 284, column: 45, scope: !752)
!757 = !DILocation(line: 284, column: 43, scope: !752, atomGroup: 3, atomRank: 2)
!758 = !DILocation(line: 0, scope: !752)
!759 = !DILocation(line: 284, column: 70, scope: !752, atomGroup: 2, atomRank: 2)
!760 = !DILocation(line: 284, column: 5, scope: !747, atomGroup: 4, atomRank: 1)
!761 = distinct !DISubprogram(name: "BtlStat_GetLevel2", scope: !15, file: !15, line: 288, type: !470, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !762, keyInstructions: true)
!762 = !{!763, !764, !765}
!763 = !DILocalVariable(name: "chr", arg: 1, scope: !761, file: !15, line: 288, type: !18)
!764 = !DILocalVariable(name: "bonus", scope: !761, file: !15, line: 289, type: !30)
!765 = !DILocalVariable(name: "__r2l3", scope: !766, file: !15, line: 291, type: !30)
!766 = distinct !DILexicalBlock(scope: !761, file: !15, line: 291, column: 13)
!767 = !DILocation(line: 0, scope: !761)
!768 = !DILocation(line: 289, column: 17, scope: !761)
!769 = !DILocation(line: 289, column: 17, scope: !761, atomGroup: 1, atomRank: 2)
!770 = !DILocation(line: 291, column: 45, scope: !766)
!771 = !DILocation(line: 291, column: 43, scope: !766, atomGroup: 3, atomRank: 2)
!772 = !DILocation(line: 0, scope: !766)
!773 = !DILocation(line: 291, column: 70, scope: !766, atomGroup: 2, atomRank: 2)
!774 = !DILocation(line: 291, column: 5, scope: !761, atomGroup: 4, atomRank: 1)
!775 = distinct !DISubprogram(name: "BtlStat_GetLevel3", scope: !15, file: !15, line: 295, type: !470, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !776, keyInstructions: true)
!776 = !{!777, !778, !779}
!777 = !DILocalVariable(name: "chr", arg: 1, scope: !775, file: !15, line: 295, type: !18)
!778 = !DILocalVariable(name: "bonus", scope: !775, file: !15, line: 296, type: !30)
!779 = !DILocalVariable(name: "__r2l4", scope: !780, file: !15, line: 298, type: !30)
!780 = distinct !DILexicalBlock(scope: !775, file: !15, line: 298, column: 13)
!781 = !DILocation(line: 0, scope: !775)
!782 = !DILocation(line: 296, column: 17, scope: !775)
!783 = !DILocation(line: 296, column: 17, scope: !775, atomGroup: 1, atomRank: 2)
!784 = !DILocation(line: 298, column: 45, scope: !780)
!785 = !DILocation(line: 298, column: 43, scope: !780, atomGroup: 3, atomRank: 2)
!786 = !DILocation(line: 0, scope: !780)
!787 = !DILocation(line: 298, column: 70, scope: !780, atomGroup: 2, atomRank: 2)
!788 = !DILocation(line: 298, column: 5, scope: !775, atomGroup: 4, atomRank: 1)
!789 = distinct !DISubprogram(name: "BtlStat_GetLevel4", scope: !15, file: !15, line: 302, type: !470, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !790, keyInstructions: true)
!790 = !{!791, !792, !793}
!791 = !DILocalVariable(name: "chr", arg: 1, scope: !789, file: !15, line: 302, type: !18)
!792 = !DILocalVariable(name: "bonus", scope: !789, file: !15, line: 303, type: !30)
!793 = !DILocalVariable(name: "__r2l5", scope: !794, file: !15, line: 305, type: !30)
!794 = distinct !DILexicalBlock(scope: !789, file: !15, line: 305, column: 13)
!795 = !DILocation(line: 0, scope: !789)
!796 = !DILocation(line: 303, column: 17, scope: !789)
!797 = !DILocation(line: 303, column: 17, scope: !789, atomGroup: 1, atomRank: 2)
!798 = !DILocation(line: 305, column: 45, scope: !794)
!799 = !DILocation(line: 305, column: 43, scope: !794, atomGroup: 3, atomRank: 2)
!800 = !DILocation(line: 0, scope: !794)
!801 = !DILocation(line: 305, column: 70, scope: !794, atomGroup: 2, atomRank: 2)
!802 = !DILocation(line: 305, column: 5, scope: !789, atomGroup: 4, atomRank: 1)
!803 = distinct !DISubprogram(name: "BtlStat_GetLevel5", scope: !15, file: !15, line: 309, type: !470, scopeLine: 309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !804, keyInstructions: true)
!804 = !{!805, !806, !807}
!805 = !DILocalVariable(name: "chr", arg: 1, scope: !803, file: !15, line: 309, type: !18)
!806 = !DILocalVariable(name: "bonus", scope: !803, file: !15, line: 310, type: !30)
!807 = !DILocalVariable(name: "__r2l6", scope: !808, file: !15, line: 312, type: !30)
!808 = distinct !DILexicalBlock(scope: !803, file: !15, line: 312, column: 13)
!809 = !DILocation(line: 0, scope: !803)
!810 = !DILocation(line: 310, column: 17, scope: !803)
!811 = !DILocation(line: 310, column: 17, scope: !803, atomGroup: 1, atomRank: 2)
!812 = !DILocation(line: 312, column: 45, scope: !808)
!813 = !DILocation(line: 312, column: 43, scope: !808, atomGroup: 3, atomRank: 2)
!814 = !DILocation(line: 0, scope: !808)
!815 = !DILocation(line: 312, column: 70, scope: !808, atomGroup: 2, atomRank: 2)
!816 = !DILocation(line: 312, column: 5, scope: !803, atomGroup: 4, atomRank: 1)
!817 = distinct !DISubprogram(name: "BtlStat_GetLevel6", scope: !15, file: !15, line: 316, type: !470, scopeLine: 316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !818, keyInstructions: true)
!818 = !{!819, !820, !821}
!819 = !DILocalVariable(name: "chr", arg: 1, scope: !817, file: !15, line: 316, type: !18)
!820 = !DILocalVariable(name: "bonus", scope: !817, file: !15, line: 317, type: !30)
!821 = !DILocalVariable(name: "__r2l7", scope: !822, file: !15, line: 319, type: !30)
!822 = distinct !DILexicalBlock(scope: !817, file: !15, line: 319, column: 13)
!823 = !DILocation(line: 0, scope: !817)
!824 = !DILocation(line: 317, column: 17, scope: !817)
!825 = !DILocation(line: 317, column: 17, scope: !817, atomGroup: 1, atomRank: 2)
!826 = !DILocation(line: 319, column: 45, scope: !822)
!827 = !DILocation(line: 319, column: 43, scope: !822, atomGroup: 3, atomRank: 2)
!828 = !DILocation(line: 0, scope: !822)
!829 = !DILocation(line: 319, column: 70, scope: !822, atomGroup: 2, atomRank: 2)
!830 = !DILocation(line: 319, column: 5, scope: !817, atomGroup: 4, atomRank: 1)
!831 = distinct !DISubprogram(name: "BtlStat_EvalCurve", scope: !15, file: !15, line: 323, type: !832, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !834, keyInstructions: true)
!832 = !DISubroutineType(types: !833)
!833 = !{!3, !30, !30}
!834 = !{!835, !836}
!835 = !DILocalVariable(name: "level", arg: 1, scope: !831, file: !15, line: 323, type: !30)
!836 = !DILocalVariable(name: "row", arg: 2, scope: !831, file: !15, line: 323, type: !30)
!837 = !DILocation(line: 0, scope: !831)
!838 = !DILocation(line: 324, column: 15, scope: !839, atomGroup: 1, atomRank: 2)
!839 = distinct !DILexicalBlock(scope: !831, file: !15, line: 324, column: 9)
!840 = !DILocation(line: 324, column: 15, scope: !839, atomGroup: 1, atomRank: 1)
!841 = !DILocation(line: 325, column: 17, scope: !842)
!842 = distinct !DILexicalBlock(scope: !839, file: !15, line: 324, column: 21)
!843 = !DILocation(line: 325, column: 41, scope: !842)
!844 = !DILocation(line: 325, column: 39, scope: !842)
!845 = !DILocation(line: 325, column: 67, scope: !842)
!846 = !DILocation(line: 325, column: 78, scope: !842)
!847 = !DILocation(line: 325, column: 64, scope: !842)
!848 = !DILocation(line: 325, column: 95, scope: !842, atomGroup: 2, atomRank: 2)
!849 = !DILocation(line: 325, column: 9, scope: !842, atomGroup: 2, atomRank: 1)
!850 = !DILocation(line: 328, column: 13, scope: !831)
!851 = !DILocation(line: 328, column: 37, scope: !831)
!852 = !DILocation(line: 328, column: 35, scope: !831)
!853 = !DILocation(line: 328, column: 63, scope: !831)
!854 = !DILocation(line: 328, column: 74, scope: !831)
!855 = !DILocation(line: 328, column: 60, scope: !831)
!856 = !DILocation(line: 328, column: 94, scope: !831, atomGroup: 3, atomRank: 2)
!857 = !DILocation(line: 328, column: 5, scope: !831, atomGroup: 3, atomRank: 1)
!858 = !DILocation(line: 330, column: 1, scope: !831, atomGroup: 4, atomRank: 1)
!859 = distinct !DISubprogram(name: "BtlStat_GetKiChargeBonus", scope: !15, file: !15, line: 333, type: !470, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !860, keyInstructions: true)
!860 = !{!861, !862}
!861 = !DILocalVariable(name: "chr", arg: 1, scope: !859, file: !15, line: 333, type: !18)
!862 = !DILocalVariable(name: "__r2l8", scope: !863, file: !15, line: 334, type: !30)
!863 = distinct !DILexicalBlock(scope: !859, file: !15, line: 334, column: 13)
!864 = !DILocation(line: 0, scope: !859)
!865 = !DILocation(line: 0, scope: !720, inlinedAt: !866)
!866 = distinct !DILocation(line: 334, column: 37, scope: !863)
!867 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !866)
!868 = !DILocation(line: 275, column: 43, scope: !720, inlinedAt: !866)
!869 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !866, atomGroup: 1, atomRank: 2)
!870 = !DILocation(line: 277, column: 45, scope: !725, inlinedAt: !866)
!871 = !DILocation(line: 277, column: 43, scope: !725, inlinedAt: !866, atomGroup: 3, atomRank: 2)
!872 = !DILocation(line: 0, scope: !725, inlinedAt: !866)
!873 = !DILocation(line: 277, column: 70, scope: !725, inlinedAt: !866, atomGroup: 2, atomRank: 2)
!874 = !DILocation(line: 0, scope: !863)
!875 = !DILocation(line: 334, column: 62, scope: !863, atomGroup: 1, atomRank: 2)
!876 = !DILocation(line: 334, column: 95, scope: !859, atomGroup: 1, atomRank: 3)
!877 = !DILocation(line: 334, column: 12, scope: !859, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 334, column: 5, scope: !859, atomGroup: 1, atomRank: 1)
!879 = distinct !DISubprogram(name: "BtlStat_GetKiRegenBonus", scope: !15, file: !15, line: 338, type: !470, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !880, keyInstructions: true)
!880 = !{!881, !882}
!881 = !DILocalVariable(name: "chr", arg: 1, scope: !879, file: !15, line: 338, type: !18)
!882 = !DILocalVariable(name: "__r2l9", scope: !883, file: !15, line: 339, type: !30)
!883 = distinct !DILexicalBlock(scope: !879, file: !15, line: 339, column: 13)
!884 = !DILocation(line: 0, scope: !879)
!885 = !DILocation(line: 0, scope: !720, inlinedAt: !886)
!886 = distinct !DILocation(line: 339, column: 37, scope: !883)
!887 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !886)
!888 = !DILocation(line: 275, column: 43, scope: !720, inlinedAt: !886)
!889 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !886, atomGroup: 1, atomRank: 2)
!890 = !DILocation(line: 277, column: 45, scope: !725, inlinedAt: !886)
!891 = !DILocation(line: 277, column: 43, scope: !725, inlinedAt: !886, atomGroup: 3, atomRank: 2)
!892 = !DILocation(line: 0, scope: !725, inlinedAt: !886)
!893 = !DILocation(line: 277, column: 70, scope: !725, inlinedAt: !886, atomGroup: 2, atomRank: 2)
!894 = !DILocation(line: 0, scope: !883)
!895 = !DILocation(line: 339, column: 62, scope: !883, atomGroup: 1, atomRank: 2)
!896 = !DILocation(line: 339, column: 95, scope: !879, atomGroup: 1, atomRank: 3)
!897 = !DILocation(line: 339, column: 12, scope: !879, atomGroup: 1, atomRank: 2)
!898 = !DILocation(line: 339, column: 5, scope: !879, atomGroup: 1, atomRank: 1)
!899 = distinct !DISubprogram(name: "BtlStat_GetKiRecoverBonus", scope: !15, file: !15, line: 343, type: !470, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !900, keyInstructions: true)
!900 = !{!901, !902}
!901 = !DILocalVariable(name: "chr", arg: 1, scope: !899, file: !15, line: 343, type: !18)
!902 = !DILocalVariable(name: "__r2l10", scope: !903, file: !15, line: 344, type: !30)
!903 = distinct !DILexicalBlock(scope: !899, file: !15, line: 344, column: 13)
!904 = !DILocation(line: 0, scope: !899)
!905 = !DILocation(line: 0, scope: !720, inlinedAt: !906)
!906 = distinct !DILocation(line: 344, column: 38, scope: !903)
!907 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !906)
!908 = !DILocation(line: 275, column: 43, scope: !720, inlinedAt: !906)
!909 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !906, atomGroup: 1, atomRank: 2)
!910 = !DILocation(line: 277, column: 45, scope: !725, inlinedAt: !906)
!911 = !DILocation(line: 277, column: 43, scope: !725, inlinedAt: !906, atomGroup: 3, atomRank: 2)
!912 = !DILocation(line: 0, scope: !725, inlinedAt: !906)
!913 = !DILocation(line: 277, column: 70, scope: !725, inlinedAt: !906, atomGroup: 2, atomRank: 2)
!914 = !DILocation(line: 0, scope: !903)
!915 = !DILocation(line: 344, column: 63, scope: !903, atomGroup: 1, atomRank: 2)
!916 = !DILocation(line: 344, column: 97, scope: !899, atomGroup: 1, atomRank: 3)
!917 = !DILocation(line: 344, column: 12, scope: !899, atomGroup: 1, atomRank: 2)
!918 = !DILocation(line: 344, column: 5, scope: !899, atomGroup: 1, atomRank: 1)
!919 = distinct !DISubprogram(name: "BtlStat_GetBlastGainBonus", scope: !15, file: !15, line: 348, type: !470, scopeLine: 348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !920, keyInstructions: true)
!920 = !{!921, !922}
!921 = !DILocalVariable(name: "chr", arg: 1, scope: !919, file: !15, line: 348, type: !18)
!922 = !DILocalVariable(name: "__r2l11", scope: !923, file: !15, line: 349, type: !30)
!923 = distinct !DILexicalBlock(scope: !919, file: !15, line: 349, column: 13)
!924 = !DILocation(line: 0, scope: !919)
!925 = !DILocation(line: 0, scope: !789, inlinedAt: !926)
!926 = distinct !DILocation(line: 349, column: 38, scope: !923)
!927 = !DILocation(line: 303, column: 17, scope: !789, inlinedAt: !926)
!928 = !DILocation(line: 303, column: 17, scope: !789, inlinedAt: !926, atomGroup: 1, atomRank: 2)
!929 = !DILocation(line: 305, column: 45, scope: !794, inlinedAt: !926)
!930 = !DILocation(line: 305, column: 43, scope: !794, inlinedAt: !926, atomGroup: 3, atomRank: 2)
!931 = !DILocation(line: 0, scope: !794, inlinedAt: !926)
!932 = !DILocation(line: 305, column: 70, scope: !794, inlinedAt: !926, atomGroup: 2, atomRank: 2)
!933 = !DILocation(line: 0, scope: !923)
!934 = !DILocation(line: 349, column: 63, scope: !923, atomGroup: 1, atomRank: 2)
!935 = !DILocation(line: 349, column: 97, scope: !919, atomGroup: 1, atomRank: 3)
!936 = !DILocation(line: 349, column: 12, scope: !919, atomGroup: 1, atomRank: 2)
!937 = !DILocation(line: 349, column: 5, scope: !919, atomGroup: 1, atomRank: 1)
!938 = distinct !DISubprogram(name: "BtlStat_GetMeleeDamageScale", scope: !15, file: !15, line: 353, type: !939, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !941, keyInstructions: true)
!939 = !DISubroutineType(types: !940)
!940 = !{!3, !18}
!941 = !{!942, !943}
!942 = !DILocalVariable(name: "chr", arg: 1, scope: !938, file: !15, line: 353, type: !18)
!943 = !DILocalVariable(name: "__r2l12", scope: !944, file: !15, line: 354, type: !30)
!944 = distinct !DILexicalBlock(scope: !938, file: !15, line: 354, column: 13)
!945 = !DILocation(line: 0, scope: !938)
!946 = !DILocation(line: 0, scope: !747, inlinedAt: !947)
!947 = distinct !DILocation(line: 354, column: 38, scope: !944)
!948 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !947)
!949 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !947, atomGroup: 1, atomRank: 2)
!950 = !DILocation(line: 284, column: 45, scope: !752, inlinedAt: !947)
!951 = !DILocation(line: 284, column: 43, scope: !752, inlinedAt: !947, atomGroup: 3, atomRank: 2)
!952 = !DILocation(line: 0, scope: !752, inlinedAt: !947)
!953 = !DILocation(line: 284, column: 70, scope: !752, inlinedAt: !947, atomGroup: 2, atomRank: 2)
!954 = !DILocation(line: 0, scope: !944)
!955 = !DILocation(line: 354, column: 63, scope: !944, atomGroup: 1, atomRank: 2)
!956 = !DILocation(line: 354, column: 5, scope: !938, atomGroup: 1, atomRank: 1)
!957 = distinct !DISubprogram(name: "BtlStat_GetGuardKiCostScale", scope: !15, file: !15, line: 358, type: !939, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !958, keyInstructions: true)
!958 = !{!959, !960}
!959 = !DILocalVariable(name: "chr", arg: 1, scope: !957, file: !15, line: 358, type: !18)
!960 = !DILocalVariable(name: "__r2l13", scope: !961, file: !15, line: 359, type: !30)
!961 = distinct !DILexicalBlock(scope: !957, file: !15, line: 359, column: 13)
!962 = !DILocation(line: 0, scope: !957)
!963 = !DILocation(line: 0, scope: !747, inlinedAt: !964)
!964 = distinct !DILocation(line: 359, column: 38, scope: !961)
!965 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !964)
!966 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !964, atomGroup: 1, atomRank: 2)
!967 = !DILocation(line: 284, column: 45, scope: !752, inlinedAt: !964)
!968 = !DILocation(line: 284, column: 43, scope: !752, inlinedAt: !964, atomGroup: 3, atomRank: 2)
!969 = !DILocation(line: 0, scope: !752, inlinedAt: !964)
!970 = !DILocation(line: 284, column: 70, scope: !752, inlinedAt: !964, atomGroup: 2, atomRank: 2)
!971 = !DILocation(line: 0, scope: !961)
!972 = !DILocation(line: 359, column: 63, scope: !961, atomGroup: 1, atomRank: 2)
!973 = !DILocation(line: 359, column: 5, scope: !957, atomGroup: 1, atomRank: 1)
!974 = distinct !DISubprogram(name: "BtlStat_GetKiBlastDamageScale", scope: !15, file: !15, line: 363, type: !939, scopeLine: 363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !975, keyInstructions: true)
!975 = !{!976, !977}
!976 = !DILocalVariable(name: "chr", arg: 1, scope: !974, file: !15, line: 363, type: !18)
!977 = !DILocalVariable(name: "__r2l14", scope: !978, file: !15, line: 364, type: !30)
!978 = distinct !DILexicalBlock(scope: !974, file: !15, line: 364, column: 13)
!979 = !DILocation(line: 0, scope: !974)
!980 = !DILocation(line: 0, scope: !747, inlinedAt: !981)
!981 = distinct !DILocation(line: 364, column: 38, scope: !978)
!982 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !981)
!983 = !DILocation(line: 282, column: 17, scope: !747, inlinedAt: !981, atomGroup: 1, atomRank: 2)
!984 = !DILocation(line: 284, column: 45, scope: !752, inlinedAt: !981)
!985 = !DILocation(line: 284, column: 43, scope: !752, inlinedAt: !981, atomGroup: 3, atomRank: 2)
!986 = !DILocation(line: 0, scope: !752, inlinedAt: !981)
!987 = !DILocation(line: 284, column: 70, scope: !752, inlinedAt: !981, atomGroup: 2, atomRank: 2)
!988 = !DILocation(line: 0, scope: !978)
!989 = !DILocation(line: 364, column: 63, scope: !978, atomGroup: 1, atomRank: 2)
!990 = !DILocation(line: 364, column: 5, scope: !974, atomGroup: 1, atomRank: 1)
!991 = distinct !DISubprogram(name: "BtlStat_GetScale7", scope: !15, file: !15, line: 368, type: !939, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !992, keyInstructions: true)
!992 = !{!993, !994}
!993 = !DILocalVariable(name: "chr", arg: 1, scope: !991, file: !15, line: 368, type: !18)
!994 = !DILocalVariable(name: "__r2l15", scope: !995, file: !15, line: 369, type: !30)
!995 = distinct !DILexicalBlock(scope: !991, file: !15, line: 369, column: 13)
!996 = !DILocation(line: 0, scope: !991)
!997 = !DILocation(line: 0, scope: !761, inlinedAt: !998)
!998 = distinct !DILocation(line: 369, column: 38, scope: !995)
!999 = !DILocation(line: 289, column: 17, scope: !761, inlinedAt: !998)
!1000 = !DILocation(line: 289, column: 17, scope: !761, inlinedAt: !998, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 291, column: 45, scope: !766, inlinedAt: !998)
!1002 = !DILocation(line: 291, column: 43, scope: !766, inlinedAt: !998, atomGroup: 3, atomRank: 2)
!1003 = !DILocation(line: 0, scope: !766, inlinedAt: !998)
!1004 = !DILocation(line: 291, column: 70, scope: !766, inlinedAt: !998, atomGroup: 2, atomRank: 2)
!1005 = !DILocation(line: 0, scope: !995)
!1006 = !DILocation(line: 369, column: 63, scope: !995, atomGroup: 1, atomRank: 2)
!1007 = !DILocation(line: 369, column: 5, scope: !991, atomGroup: 1, atomRank: 1)
!1008 = distinct !DISubprogram(name: "BtlStat_GetSpeedScale", scope: !15, file: !15, line: 373, type: !939, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1009, keyInstructions: true)
!1009 = !{!1010, !1011}
!1010 = !DILocalVariable(name: "chr", arg: 1, scope: !1008, file: !15, line: 373, type: !18)
!1011 = !DILocalVariable(name: "__r2l16", scope: !1012, file: !15, line: 374, type: !30)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !15, line: 374, column: 13)
!1013 = !DILocation(line: 0, scope: !1008)
!1014 = !DILocation(line: 0, scope: !775, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 374, column: 38, scope: !1012)
!1016 = !DILocation(line: 296, column: 17, scope: !775, inlinedAt: !1015)
!1017 = !DILocation(line: 296, column: 17, scope: !775, inlinedAt: !1015, atomGroup: 1, atomRank: 2)
!1018 = !DILocation(line: 298, column: 45, scope: !780, inlinedAt: !1015)
!1019 = !DILocation(line: 298, column: 43, scope: !780, inlinedAt: !1015, atomGroup: 3, atomRank: 2)
!1020 = !DILocation(line: 0, scope: !780, inlinedAt: !1015)
!1021 = !DILocation(line: 298, column: 70, scope: !780, inlinedAt: !1015, atomGroup: 2, atomRank: 2)
!1022 = !DILocation(line: 0, scope: !1012)
!1023 = !DILocation(line: 374, column: 63, scope: !1012, atomGroup: 1, atomRank: 2)
!1024 = !DILocation(line: 374, column: 5, scope: !1008, atomGroup: 1, atomRank: 1)
!1025 = distinct !DISubprogram(name: "BtlStat_GetBlast2DamageScale", scope: !15, file: !15, line: 378, type: !939, scopeLine: 378, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1026, keyInstructions: true)
!1026 = !{!1027, !1028}
!1027 = !DILocalVariable(name: "chr", arg: 1, scope: !1025, file: !15, line: 378, type: !18)
!1028 = !DILocalVariable(name: "__r2l17", scope: !1029, file: !15, line: 379, type: !30)
!1029 = distinct !DILexicalBlock(scope: !1025, file: !15, line: 379, column: 13)
!1030 = !DILocation(line: 0, scope: !1025)
!1031 = !DILocation(line: 0, scope: !803, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 379, column: 38, scope: !1029)
!1033 = !DILocation(line: 310, column: 17, scope: !803, inlinedAt: !1032)
!1034 = !DILocation(line: 310, column: 17, scope: !803, inlinedAt: !1032, atomGroup: 1, atomRank: 2)
!1035 = !DILocation(line: 312, column: 45, scope: !808, inlinedAt: !1032)
!1036 = !DILocation(line: 312, column: 43, scope: !808, inlinedAt: !1032, atomGroup: 3, atomRank: 2)
!1037 = !DILocation(line: 0, scope: !808, inlinedAt: !1032)
!1038 = !DILocation(line: 312, column: 70, scope: !808, inlinedAt: !1032, atomGroup: 2, atomRank: 2)
!1039 = !DILocation(line: 0, scope: !1029)
!1040 = !DILocation(line: 379, column: 63, scope: !1029, atomGroup: 1, atomRank: 2)
!1041 = !DILocation(line: 379, column: 5, scope: !1025, atomGroup: 1, atomRank: 1)
!1042 = distinct !DISubprogram(name: "BtlStat_GetUltimateDamageScale", scope: !15, file: !15, line: 383, type: !939, scopeLine: 383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1043, keyInstructions: true)
!1043 = !{!1044, !1045}
!1044 = !DILocalVariable(name: "chr", arg: 1, scope: !1042, file: !15, line: 383, type: !18)
!1045 = !DILocalVariable(name: "__r2l18", scope: !1046, file: !15, line: 384, type: !30)
!1046 = distinct !DILexicalBlock(scope: !1042, file: !15, line: 384, column: 13)
!1047 = !DILocation(line: 0, scope: !1042)
!1048 = !DILocation(line: 0, scope: !817, inlinedAt: !1049)
!1049 = distinct !DILocation(line: 384, column: 38, scope: !1046)
!1050 = !DILocation(line: 317, column: 17, scope: !817, inlinedAt: !1049)
!1051 = !DILocation(line: 317, column: 17, scope: !817, inlinedAt: !1049, atomGroup: 1, atomRank: 2)
!1052 = !DILocation(line: 319, column: 45, scope: !822, inlinedAt: !1049)
!1053 = !DILocation(line: 319, column: 43, scope: !822, inlinedAt: !1049, atomGroup: 3, atomRank: 2)
!1054 = !DILocation(line: 0, scope: !822, inlinedAt: !1049)
!1055 = !DILocation(line: 319, column: 70, scope: !822, inlinedAt: !1049, atomGroup: 2, atomRank: 2)
!1056 = !DILocation(line: 0, scope: !1046)
!1057 = !DILocation(line: 384, column: 63, scope: !1046, atomGroup: 1, atomRank: 2)
!1058 = !DILocation(line: 384, column: 5, scope: !1042, atomGroup: 1, atomRank: 1)
!1059 = distinct !DISubprogram(name: "BtlStat_GetMaxPowerChargeScale", scope: !15, file: !15, line: 388, type: !939, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1060, keyInstructions: true)
!1060 = !{!1061, !1062}
!1061 = !DILocalVariable(name: "chr", arg: 1, scope: !1059, file: !15, line: 388, type: !18)
!1062 = !DILocalVariable(name: "__r2l19", scope: !1063, file: !15, line: 389, type: !30)
!1063 = distinct !DILexicalBlock(scope: !1059, file: !15, line: 389, column: 13)
!1064 = !DILocation(line: 0, scope: !1059)
!1065 = !DILocation(line: 0, scope: !720, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 389, column: 38, scope: !1063)
!1067 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !1066)
!1068 = !DILocation(line: 275, column: 43, scope: !720, inlinedAt: !1066)
!1069 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !1066, atomGroup: 1, atomRank: 2)
!1070 = !DILocation(line: 277, column: 45, scope: !725, inlinedAt: !1066)
!1071 = !DILocation(line: 277, column: 43, scope: !725, inlinedAt: !1066, atomGroup: 3, atomRank: 2)
!1072 = !DILocation(line: 0, scope: !725, inlinedAt: !1066)
!1073 = !DILocation(line: 277, column: 70, scope: !725, inlinedAt: !1066, atomGroup: 2, atomRank: 2)
!1074 = !DILocation(line: 0, scope: !1063)
!1075 = !DILocation(line: 389, column: 63, scope: !1063, atomGroup: 1, atomRank: 2)
!1076 = !DILocation(line: 389, column: 5, scope: !1059, atomGroup: 1, atomRank: 1)
!1077 = distinct !DISubprogram(name: "BtlStat_GetMaxPowerExtraTime", scope: !15, file: !15, line: 393, type: !939, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1078, keyInstructions: true)
!1078 = !{!1079, !1080}
!1079 = !DILocalVariable(name: "chr", arg: 1, scope: !1077, file: !15, line: 393, type: !18)
!1080 = !DILocalVariable(name: "__r2l20", scope: !1081, file: !15, line: 394, type: !30)
!1081 = distinct !DILexicalBlock(scope: !1077, file: !15, line: 394, column: 13)
!1082 = !DILocation(line: 0, scope: !1077)
!1083 = !DILocation(line: 0, scope: !720, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 394, column: 38, scope: !1081)
!1085 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !1084)
!1086 = !DILocation(line: 275, column: 43, scope: !720, inlinedAt: !1084)
!1087 = !DILocation(line: 275, column: 17, scope: !720, inlinedAt: !1084, atomGroup: 1, atomRank: 2)
!1088 = !DILocation(line: 277, column: 45, scope: !725, inlinedAt: !1084)
!1089 = !DILocation(line: 277, column: 43, scope: !725, inlinedAt: !1084, atomGroup: 3, atomRank: 2)
!1090 = !DILocation(line: 0, scope: !725, inlinedAt: !1084)
!1091 = !DILocation(line: 277, column: 70, scope: !725, inlinedAt: !1084, atomGroup: 2, atomRank: 2)
!1092 = !DILocation(line: 0, scope: !1081)
!1093 = !DILocation(line: 394, column: 63, scope: !1081, atomGroup: 1, atomRank: 2)
!1094 = !DILocation(line: 394, column: 5, scope: !1077, atomGroup: 1, atomRank: 1)
