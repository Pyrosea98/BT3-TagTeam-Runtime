; ModuleID = '/src/src/sys/timer.c'
source_filename = "/src/src/sys/timer.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gTimerLines = external local_unnamed_addr global [2 x i32], align 4

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_SetMode(i32 noundef %0, i32 noundef %1, i8 noundef %2) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(i32 %0, !25, !DIExpression(), !28)
    #dbg_value(i32 %1, !26, !DIExpression(), !28)
    #dbg_value(i8 %2, !27, !DIExpression(), !28)
  switch i32 %0, label %20 [
    i32 0, label %4
    i32 1, label %12
  ], !dbg !29

4:                                                ; preds = %3
  switch i8 %2, label %20 [
    i8 61, label %5
    i8 38, label %6
    i8 124, label %9
  ], !dbg !30

5:                                                ; preds = %4
  store volatile i32 %1, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), align 16, !dbg !32
  br label %20, !dbg !34

6:                                                ; preds = %4
  %7 = load volatile i32, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), align 16, !dbg !35
  %8 = and i32 %7, %1, !dbg !36
  store volatile i32 %8, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), align 16, !dbg !37
  br label %20, !dbg !38

9:                                                ; preds = %4
  %10 = load volatile i32, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), align 16, !dbg !39
  %11 = or i32 %10, %1, !dbg !40
  store volatile i32 %11, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), align 16, !dbg !41
  br label %20, !dbg !42

12:                                               ; preds = %3
  switch i8 %2, label %20 [
    i8 61, label %13
    i8 38, label %14
    i8 124, label %17
  ], !dbg !43

13:                                               ; preds = %12
  store volatile i32 %1, ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), align 16, !dbg !44
  br label %20, !dbg !46

14:                                               ; preds = %12
  %15 = load volatile i32, ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), align 16, !dbg !47
  %16 = and i32 %15, %1, !dbg !48
  store volatile i32 %16, ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), align 16, !dbg !49
  br label %20, !dbg !50

17:                                               ; preds = %12
  %18 = load volatile i32, ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), align 16, !dbg !51
  %19 = or i32 %18, %1, !dbg !52
  store volatile i32 %19, ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), align 16, !dbg !53
  br label %20, !dbg !54

20:                                               ; preds = %13, %14, %17, %12, %5, %6, %9, %4, %3
  ret void, !dbg !55
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Timer_GetMode(i32 noundef %0) local_unnamed_addr #1 !dbg !56 {
    #dbg_value(i32 %0, !60, !DIExpression(), !62)
    #dbg_value(i32 0, !61, !DIExpression(), !62)
  switch i32 %0, label %6 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !63

2:                                                ; preds = %1
    #dbg_value(i32 %5, !61, !DIExpression(), !62)
  br label %3, !dbg !64

3:                                                ; preds = %1, %2
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %5 = load volatile i32, ptr addrspace(271) %4, align 16, !dbg !66
  br label %6, !dbg !67

6:                                                ; preds = %3, %1
  %7 = phi i32 [ 0, %1 ], [ %5, %3 ], !dbg !62
    #dbg_value(i32 %7, !61, !DIExpression(), !62)
  ret i32 %7, !dbg !67
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_SetCompare(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !68 {
    #dbg_value(i32 %0, !72, !DIExpression(), !74)
    #dbg_value(i32 %1, !73, !DIExpression(), !74)
  switch i32 %0, label %6 [
    i32 0, label %4
    i32 1, label %3
  ], !dbg !75

3:                                                ; preds = %2
  br label %4, !dbg !76

4:                                                ; preds = %2, %3
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437536 to ptr addrspace(271)), %3 ], [ inttoptr (i32 268435488 to ptr addrspace(271)), %2 ]
  store volatile i32 %1, ptr addrspace(271) %5, align 32, !dbg !78
  br label %6, !dbg !79

6:                                                ; preds = %4, %2
  ret void, !dbg !79
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_SetCount(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !80 {
    #dbg_value(i32 %0, !82, !DIExpression(), !84)
    #dbg_value(i32 %1, !83, !DIExpression(), !84)
  switch i32 %0, label %6 [
    i32 0, label %4
    i32 1, label %3
  ], !dbg !85

3:                                                ; preds = %2
  br label %4, !dbg !86

4:                                                ; preds = %2, %3
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %3 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %2 ]
  store volatile i32 %1, ptr addrspace(271) %5, align 2048, !dbg !88
  br label %6, !dbg !89

6:                                                ; preds = %4, %2
  %7 = sext i32 %0 to i64, !dbg !89
  %8 = getelementptr inbounds i32, ptr @gTimerLines, i64 %7, !dbg !89
  store i32 0, ptr %8, align 4, !dbg !90
  ret void, !dbg !91
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Timer_ReadMicros(i32 noundef %0) local_unnamed_addr #0 !dbg !92 {
    #dbg_value(i32 %0, !96, !DIExpression(), !100)
    #dbg_value(i64 0, !97, !DIExpression(), !100)
  switch i32 %0, label %19 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !101

2:                                                ; preds = %1
    #dbg_value(i32 poison, !97, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !100)
    #dbg_value(i32 %0, !60, !DIExpression(), !102)
    #dbg_value(i32 0, !61, !DIExpression(), !102)
  br label %3, !dbg !105

3:                                                ; preds = %1, %2
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %1 ]
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %6 = load volatile i32, ptr addrspace(271) %4, align 2048, !dbg !106
  %7 = load volatile i32, ptr addrspace(271) %5, align 16, !dbg !108
    #dbg_value(i32 %7, !61, !DIExpression(), !102)
  %8 = and i32 %7, 1024, !dbg !109
  %9 = icmp eq i32 %8, 0, !dbg !110
  br i1 %9, label %19, label %10, !dbg !111

10:                                               ; preds = %3
  %11 = zext nneg i32 %0 to i64, !dbg !112
  %12 = getelementptr inbounds nuw i32, ptr @gTimerLines, i64 %11, !dbg !112
  %13 = load i32, ptr %12, align 4, !dbg !114
  %14 = add i32 %13, 65535, !dbg !115
  store i32 %14, ptr %12, align 4, !dbg !116
    #dbg_value(i32 %0, !25, !DIExpression(), !117)
    #dbg_value(i32 1024, !26, !DIExpression(), !117)
    #dbg_value(i8 124, !27, !DIExpression(), !117)
  %15 = icmp eq i32 %0, 0, !dbg !119
  %16 = select i1 %15, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), !dbg !120
  %17 = load volatile i32, ptr addrspace(271) %16, align 16, !dbg !120
  %18 = or i32 %17, 1024, !dbg !120
  store volatile i32 %18, ptr addrspace(271) %16, align 16, !dbg !120
  br label %19, !dbg !100

19:                                               ; preds = %10, %1, %3
  %20 = phi i32 [ 0, %1 ], [ %6, %3 ], [ %6, %10 ]
  %21 = zext i32 %20 to i64, !dbg !100
    #dbg_value(i64 %21, !97, !DIExpression(), !100)
  %22 = sext i32 %0 to i64, !dbg !121
  %23 = getelementptr inbounds i32, ptr @gTimerLines, i64 %22, !dbg !121
  %24 = load i32, ptr %23, align 4, !dbg !121
  %25 = zext i32 %24 to i64, !dbg !121
  %26 = add nuw nsw i64 %25, %21, !dbg !122
    #dbg_value(i64 %26, !97, !DIExpression(), !100)
  %27 = mul nuw nsw i64 %26, 1000000, !dbg !123
  %28 = udiv i64 %27, 15734, !dbg !124
  %29 = trunc i64 %28 to i32, !dbg !125
  ret i32 %29, !dbg !126
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Timer_Stub() local_unnamed_addr #2 !dbg !127 {
  ret i32 0, !dbg !130
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !131 {
    #dbg_value(i32 %0, !135, !DIExpression(), !140)
    #dbg_value(i32 61, !136, !DIExpression(), !141)
    #dbg_value(i32 835, !138, !DIExpression(), !141)
    #dbg_value(i32 %0, !139, !DIExpression(), !141)
    #dbg_value(i32 %0, !25, !DIExpression(), !142)
    #dbg_value(i32 835, !26, !DIExpression(), !142)
    #dbg_value(i8 61, !27, !DIExpression(), !142)
  switch i32 %0, label %6 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !144

2:                                                ; preds = %1
    #dbg_value(i32 %0, !72, !DIExpression(), !145)
    #dbg_value(i32 65535, !73, !DIExpression(), !145)
  br label %3, !dbg !147

3:                                                ; preds = %1, %2
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437536 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435488 to ptr addrspace(271)), %1 ]
  store volatile i32 835, ptr addrspace(271) %4, align 16, !dbg !148
  store volatile i32 65535, ptr addrspace(271) %5, align 32, !dbg !149
  br label %6, !dbg !150

6:                                                ; preds = %1, %3
  ret void, !dbg !151
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_Start(i32 noundef %0) local_unnamed_addr #0 !dbg !152 {
    #dbg_value(i32 %0, !154, !DIExpression(), !155)
    #dbg_value(i32 %0, !25, !DIExpression(), !156)
    #dbg_value(i32 128, !26, !DIExpression(), !156)
    #dbg_value(i8 124, !27, !DIExpression(), !156)
  switch i32 %0, label %8 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !158

2:                                                ; preds = %1
    #dbg_value(i32 %0, !159, !DIExpression(), !162)
    #dbg_value(i32 %0, !82, !DIExpression(), !164)
    #dbg_value(i32 0, !83, !DIExpression(), !164)
  br label %3, !dbg !166

3:                                                ; preds = %1, %2
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %1 ]
  %6 = load volatile i32, ptr addrspace(271) %4, align 16, !dbg !167
  %7 = or i32 %6, 128, !dbg !167
  store volatile i32 %7, ptr addrspace(271) %4, align 16, !dbg !167
  store volatile i32 0, ptr addrspace(271) %5, align 2048, !dbg !168
  br label %8, !dbg !169

8:                                                ; preds = %1, %3
  %9 = sext i32 %0 to i64, !dbg !169
  %10 = getelementptr inbounds i32, ptr @gTimerLines, i64 %9, !dbg !169
  store i32 0, ptr %10, align 4, !dbg !170
  ret void, !dbg !171
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_Reset(i32 noundef %0) local_unnamed_addr #0 !dbg !160 {
    #dbg_value(i32 %0, !159, !DIExpression(), !172)
    #dbg_value(i32 %0, !82, !DIExpression(), !173)
    #dbg_value(i32 0, !83, !DIExpression(), !173)
  switch i32 %0, label %5 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !175

2:                                                ; preds = %1
  br label %3, !dbg !176

3:                                                ; preds = %2, %1
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %1 ]
  store volatile i32 0, ptr addrspace(271) %4, align 2048, !dbg !177
  br label %5, !dbg !178

5:                                                ; preds = %1, %3
  %6 = sext i32 %0 to i64, !dbg !178
  %7 = getelementptr inbounds i32, ptr @gTimerLines, i64 %6, !dbg !178
  store i32 0, ptr %7, align 4, !dbg !179
  ret void, !dbg !180
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Timer_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !181 {
    #dbg_value(i32 %0, !183, !DIExpression(), !184)
    #dbg_value(i32 %0, !25, !DIExpression(), !185)
    #dbg_value(i32 -129, !26, !DIExpression(), !185)
    #dbg_value(i8 38, !27, !DIExpression(), !185)
  switch i32 %0, label %7 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !187

2:                                                ; preds = %1
  br label %3, !dbg !188

3:                                                ; preds = %1, %2
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %5 = load volatile i32, ptr addrspace(271) %4, align 16, !dbg !189
  %6 = and i32 %5, -129, !dbg !189
  store volatile i32 %6, ptr addrspace(271) %4, align 16, !dbg !189
  br label %7, !dbg !190

7:                                                ; preds = %3, %1
  ret void, !dbg !190
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Timer_GetMicros(i32 noundef %0) local_unnamed_addr #0 !dbg !191 {
    #dbg_value(i32 %0, !193, !DIExpression(), !194)
    #dbg_value(i32 %0, !96, !DIExpression(), !195)
    #dbg_value(i64 0, !97, !DIExpression(), !195)
  switch i32 %0, label %19 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !197

2:                                                ; preds = %1
    #dbg_value(i32 poison, !97, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !195)
    #dbg_value(i32 %0, !60, !DIExpression(), !198)
    #dbg_value(i32 0, !61, !DIExpression(), !198)
  br label %3, !dbg !200

3:                                                ; preds = %2, %1
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %1 ]
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %6 = load volatile i32, ptr addrspace(271) %4, align 2048, !dbg !201
  %7 = load volatile i32, ptr addrspace(271) %5, align 16, !dbg !202
    #dbg_value(i32 %7, !61, !DIExpression(), !198)
  %8 = and i32 %7, 1024, !dbg !203
  %9 = icmp eq i32 %8, 0, !dbg !204
  br i1 %9, label %19, label %10, !dbg !205

10:                                               ; preds = %3
  %11 = zext nneg i32 %0 to i64, !dbg !206
  %12 = getelementptr inbounds nuw i32, ptr @gTimerLines, i64 %11, !dbg !206
  %13 = load i32, ptr %12, align 4, !dbg !207
  %14 = add i32 %13, 65535, !dbg !208
  store i32 %14, ptr %12, align 4, !dbg !209
    #dbg_value(i32 %0, !25, !DIExpression(), !210)
    #dbg_value(i32 1024, !26, !DIExpression(), !210)
    #dbg_value(i8 124, !27, !DIExpression(), !210)
  %15 = icmp eq i32 %0, 0, !dbg !212
  %16 = select i1 %15, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), !dbg !213
  %17 = load volatile i32, ptr addrspace(271) %16, align 16, !dbg !213
  %18 = or i32 %17, 1024, !dbg !213
  store volatile i32 %18, ptr addrspace(271) %16, align 16, !dbg !213
  br label %19, !dbg !195

19:                                               ; preds = %1, %3, %10
  %20 = phi i32 [ 0, %1 ], [ %6, %3 ], [ %6, %10 ]
  %21 = zext i32 %20 to i64, !dbg !195
    #dbg_value(i64 %21, !97, !DIExpression(), !195)
  %22 = sext i32 %0 to i64, !dbg !214
  %23 = getelementptr inbounds i32, ptr @gTimerLines, i64 %22, !dbg !214
  %24 = load i32, ptr %23, align 4, !dbg !214
  %25 = zext i32 %24 to i64, !dbg !214
  %26 = add nuw nsw i64 %25, %21, !dbg !215
    #dbg_value(i64 %26, !97, !DIExpression(), !195)
  %27 = mul nuw nsw i64 %26, 1000000, !dbg !216
  %28 = udiv i64 %27, 15734, !dbg !217
  %29 = trunc i64 %28 to i32, !dbg !218
  ret i32 %29, !dbg !219
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Timer_GetFrames(i32 noundef %0) local_unnamed_addr #0 !dbg !220 {
    #dbg_value(i32 %0, !226, !DIExpression(), !227)
    #dbg_value(i32 %0, !193, !DIExpression(), !228)
    #dbg_value(i32 %0, !96, !DIExpression(), !230)
    #dbg_value(i64 0, !97, !DIExpression(), !230)
  switch i32 %0, label %19 [
    i32 0, label %3
    i32 1, label %2
  ], !dbg !232

2:                                                ; preds = %1
    #dbg_value(i32 poison, !97, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !230)
    #dbg_value(i32 %0, !60, !DIExpression(), !233)
    #dbg_value(i32 0, !61, !DIExpression(), !233)
  br label %3, !dbg !235

3:                                                ; preds = %2, %1
  %4 = phi ptr addrspace(271) [ inttoptr (i32 268437504 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435456 to ptr addrspace(271)), %1 ]
  %5 = phi ptr addrspace(271) [ inttoptr (i32 268437520 to ptr addrspace(271)), %2 ], [ inttoptr (i32 268435472 to ptr addrspace(271)), %1 ]
  %6 = load volatile i32, ptr addrspace(271) %4, align 2048, !dbg !236
  %7 = load volatile i32, ptr addrspace(271) %5, align 16, !dbg !237
    #dbg_value(i32 %7, !61, !DIExpression(), !233)
  %8 = and i32 %7, 1024, !dbg !238
  %9 = icmp eq i32 %8, 0, !dbg !239
  br i1 %9, label %19, label %10, !dbg !240

10:                                               ; preds = %3
  %11 = zext nneg i32 %0 to i64, !dbg !241
  %12 = getelementptr inbounds nuw i32, ptr @gTimerLines, i64 %11, !dbg !241
  %13 = load i32, ptr %12, align 4, !dbg !242
  %14 = add i32 %13, 65535, !dbg !243
  store i32 %14, ptr %12, align 4, !dbg !244
    #dbg_value(i32 %0, !25, !DIExpression(), !245)
    #dbg_value(i32 1024, !26, !DIExpression(), !245)
    #dbg_value(i8 124, !27, !DIExpression(), !245)
  %15 = icmp eq i32 %0, 0, !dbg !247
  %16 = select i1 %15, ptr addrspace(271) inttoptr (i32 268435472 to ptr addrspace(271)), ptr addrspace(271) inttoptr (i32 268437520 to ptr addrspace(271)), !dbg !248
  %17 = load volatile i32, ptr addrspace(271) %16, align 16, !dbg !248
  %18 = or i32 %17, 1024, !dbg !248
  store volatile i32 %18, ptr addrspace(271) %16, align 16, !dbg !248
  br label %19, !dbg !230

19:                                               ; preds = %1, %3, %10
  %20 = phi i32 [ 0, %1 ], [ %6, %3 ], [ %6, %10 ]
  %21 = zext i32 %20 to i64, !dbg !230
    #dbg_value(i64 %21, !97, !DIExpression(), !230)
  %22 = sext i32 %0 to i64, !dbg !249
  %23 = getelementptr inbounds i32, ptr @gTimerLines, i64 %22, !dbg !249
  %24 = load i32, ptr %23, align 4, !dbg !249
  %25 = zext i32 %24 to i64, !dbg !249
  %26 = add nuw nsw i64 %25, %21, !dbg !250
    #dbg_value(i64 %26, !97, !DIExpression(), !230)
  %27 = mul nuw nsw i64 %26, 1000000, !dbg !251
  %28 = udiv i64 %27, 15734, !dbg !252
  %29 = trunc i64 %28 to i32, !dbg !253
  %30 = mul nsw i32 %29, 60, !dbg !254
  %31 = uitofp i32 %30 to float, !dbg !255
  %32 = fdiv float %31, 1.000000e+06, !dbg !256
  ret float %32, !dbg !257
}

attributes #0 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/timer.c", directory: "/src")
!2 = !{!3, !5}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !5)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "Timer_SetMode", scope: !17, file: !17, line: 16, type: !18, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !24, keyInstructions: true)
!17 = !DIFile(filename: "src/sys/timer.c", directory: "/src")
!18 = !DISubroutineType(types: !19)
!19 = !{null, !20, !5, !22}
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !21)
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25, !26, !27}
!25 = !DILocalVariable(name: "ch", arg: 1, scope: !16, file: !17, line: 16, type: !20)
!26 = !DILocalVariable(name: "value", arg: 2, scope: !16, file: !17, line: 16, type: !5)
!27 = !DILocalVariable(name: "op", arg: 3, scope: !16, file: !17, line: 16, type: !22)
!28 = !DILocation(line: 0, scope: !16)
!29 = !DILocation(line: 17, column: 5, scope: !16, atomGroup: 1, atomRank: 1)
!30 = !DILocation(line: 19, column: 9, scope: !31, atomGroup: 2, atomRank: 1)
!31 = distinct !DILexicalBlock(scope: !16, file: !17, line: 17, column: 17)
!32 = !DILocation(line: 21, column: 75, scope: !33, atomGroup: 3, atomRank: 1)
!33 = distinct !DILexicalBlock(scope: !31, file: !17, line: 19, column: 21)
!34 = !DILocation(line: 22, column: 13, scope: !33, atomGroup: 4, atomRank: 1)
!35 = !DILocation(line: 24, column: 75, scope: !33)
!36 = !DILocation(line: 24, column: 75, scope: !33, atomGroup: 5, atomRank: 2)
!37 = !DILocation(line: 24, column: 75, scope: !33, atomGroup: 5, atomRank: 1)
!38 = !DILocation(line: 25, column: 13, scope: !33, atomGroup: 6, atomRank: 1)
!39 = !DILocation(line: 27, column: 75, scope: !33)
!40 = !DILocation(line: 27, column: 75, scope: !33, atomGroup: 7, atomRank: 2)
!41 = !DILocation(line: 27, column: 75, scope: !33, atomGroup: 7, atomRank: 1)
!42 = !DILocation(line: 28, column: 13, scope: !33, atomGroup: 8, atomRank: 1)
!43 = !DILocation(line: 32, column: 9, scope: !31, atomGroup: 10, atomRank: 1)
!44 = !DILocation(line: 34, column: 75, scope: !45, atomGroup: 11, atomRank: 1)
!45 = distinct !DILexicalBlock(scope: !31, file: !17, line: 32, column: 21)
!46 = !DILocation(line: 35, column: 13, scope: !45, atomGroup: 12, atomRank: 1)
!47 = !DILocation(line: 37, column: 75, scope: !45)
!48 = !DILocation(line: 37, column: 75, scope: !45, atomGroup: 13, atomRank: 2)
!49 = !DILocation(line: 37, column: 75, scope: !45, atomGroup: 13, atomRank: 1)
!50 = !DILocation(line: 38, column: 13, scope: !45, atomGroup: 14, atomRank: 1)
!51 = !DILocation(line: 40, column: 75, scope: !45)
!52 = !DILocation(line: 40, column: 75, scope: !45, atomGroup: 15, atomRank: 2)
!53 = !DILocation(line: 40, column: 75, scope: !45, atomGroup: 15, atomRank: 1)
!54 = !DILocation(line: 41, column: 13, scope: !45, atomGroup: 16, atomRank: 1)
!55 = !DILocation(line: 45, column: 1, scope: !16, atomGroup: 18, atomRank: 1)
!56 = distinct !DISubprogram(name: "Timer_GetMode", scope: !17, file: !17, line: 48, type: !57, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !59, keyInstructions: true)
!57 = !DISubroutineType(types: !58)
!58 = !{!5, !20}
!59 = !{!60, !61}
!60 = !DILocalVariable(name: "ch", arg: 1, scope: !56, file: !17, line: 48, type: !20)
!61 = !DILocalVariable(name: "mode", scope: !56, file: !17, line: 49, type: !5)
!62 = !DILocation(line: 0, scope: !56)
!63 = !DILocation(line: 51, column: 5, scope: !56, atomGroup: 2, atomRank: 1)
!64 = !DILocation(line: 57, column: 9, scope: !65, atomGroup: 6, atomRank: 1)
!65 = distinct !DILexicalBlock(scope: !56, file: !17, line: 51, column: 17)
!66 = !DILocation(line: 0, scope: !65)
!67 = !DILocation(line: 59, column: 5, scope: !56, atomGroup: 8, atomRank: 1)
!68 = distinct !DISubprogram(name: "Timer_SetCompare", scope: !17, file: !17, line: 63, type: !69, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !71, keyInstructions: true)
!69 = !DISubroutineType(types: !70)
!70 = !{null, !20, !5}
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "ch", arg: 1, scope: !68, file: !17, line: 63, type: !20)
!73 = !DILocalVariable(name: "value", arg: 2, scope: !68, file: !17, line: 63, type: !5)
!74 = !DILocation(line: 0, scope: !68)
!75 = !DILocation(line: 64, column: 5, scope: !68, atomGroup: 1, atomRank: 1)
!76 = !DILocation(line: 70, column: 9, scope: !77, atomGroup: 5, atomRank: 1)
!77 = distinct !DILexicalBlock(scope: !68, file: !17, line: 64, column: 17)
!78 = !DILocation(line: 0, scope: !77)
!79 = !DILocation(line: 72, column: 1, scope: !68, atomGroup: 6, atomRank: 1)
!80 = distinct !DISubprogram(name: "Timer_SetCount", scope: !17, file: !17, line: 75, type: !69, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !81, keyInstructions: true)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "ch", arg: 1, scope: !80, file: !17, line: 75, type: !20)
!83 = !DILocalVariable(name: "value", arg: 2, scope: !80, file: !17, line: 75, type: !5)
!84 = !DILocation(line: 0, scope: !80)
!85 = !DILocation(line: 76, column: 5, scope: !80, atomGroup: 1, atomRank: 1)
!86 = !DILocation(line: 82, column: 9, scope: !87, atomGroup: 5, atomRank: 1)
!87 = distinct !DILexicalBlock(scope: !80, file: !17, line: 76, column: 17)
!88 = !DILocation(line: 0, scope: !87)
!89 = !DILocation(line: 84, column: 5, scope: !80)
!90 = !DILocation(line: 84, column: 21, scope: !80, atomGroup: 6, atomRank: 1)
!91 = !DILocation(line: 85, column: 1, scope: !80, atomGroup: 7, atomRank: 1)
!92 = distinct !DISubprogram(name: "Timer_ReadMicros", scope: !17, file: !17, line: 88, type: !93, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !95, keyInstructions: true)
!93 = !DISubroutineType(types: !94)
!94 = !{!20, !20}
!95 = !{!96, !97}
!96 = !DILocalVariable(name: "ch", arg: 1, scope: !92, file: !17, line: 88, type: !20)
!97 = !DILocalVariable(name: "lines", scope: !92, file: !17, line: 89, type: !98)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !99)
!99 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!100 = !DILocation(line: 0, scope: !92)
!101 = !DILocation(line: 91, column: 5, scope: !92, atomGroup: 2, atomRank: 1)
!102 = !DILocation(line: 0, scope: !56, inlinedAt: !103)
!103 = distinct !DILocation(line: 99, column: 9, scope: !104)
!104 = distinct !DILexicalBlock(scope: !92, file: !17, line: 99, column: 9)
!105 = !DILocation(line: 51, column: 5, scope: !56, inlinedAt: !103, atomGroup: 2, atomRank: 1)
!106 = !DILocation(line: 0, scope: !107)
!107 = distinct !DILexicalBlock(scope: !92, file: !17, line: 91, column: 17)
!108 = !DILocation(line: 0, scope: !65, inlinedAt: !103)
!109 = !DILocation(line: 99, column: 27, scope: !104)
!110 = !DILocation(line: 99, column: 27, scope: !104, atomGroup: 7, atomRank: 2)
!111 = !DILocation(line: 99, column: 27, scope: !104, atomGroup: 7, atomRank: 1)
!112 = !DILocation(line: 100, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !104, file: !17, line: 99, column: 36)
!114 = !DILocation(line: 100, column: 25, scope: !113)
!115 = !DILocation(line: 100, column: 25, scope: !113, atomGroup: 8, atomRank: 2)
!116 = !DILocation(line: 100, column: 25, scope: !113, atomGroup: 8, atomRank: 1)
!117 = !DILocation(line: 0, scope: !16, inlinedAt: !118)
!118 = distinct !DILocation(line: 101, column: 9, scope: !113)
!119 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !118, atomGroup: 1, atomRank: 1)
!120 = !DILocation(line: 0, scope: !31, inlinedAt: !118)
!121 = !DILocation(line: 103, column: 14, scope: !92)
!122 = !DILocation(line: 103, column: 11, scope: !92, atomGroup: 9, atomRank: 2)
!123 = !DILocation(line: 104, column: 18, scope: !92)
!124 = !DILocation(line: 104, column: 28, scope: !92, atomGroup: 11, atomRank: 3)
!125 = !DILocation(line: 104, column: 12, scope: !92, atomGroup: 11, atomRank: 2)
!126 = !DILocation(line: 104, column: 5, scope: !92, atomGroup: 11, atomRank: 1)
!127 = distinct !DISubprogram(name: "Timer_Stub", scope: !17, file: !17, line: 108, type: !128, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!128 = !DISubroutineType(types: !129)
!129 = !{!20}
!130 = !DILocation(line: 109, column: 5, scope: !127, atomGroup: 1, atomRank: 1)
!131 = distinct !DISubprogram(name: "Timer_Init", scope: !17, file: !17, line: 113, type: !132, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !134, keyInstructions: true)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !20}
!134 = !{!135, !136, !138, !139}
!135 = !DILocalVariable(name: "ch", arg: 1, scope: !131, file: !17, line: 113, type: !20)
!136 = !DILocalVariable(name: "__r2l1", scope: !137, file: !17, line: 114, type: !21)
!137 = distinct !DILexicalBlock(scope: !131, file: !17, line: 114, column: 6)
!138 = !DILocalVariable(name: "__r2l2", scope: !137, file: !17, line: 114, type: !21)
!139 = !DILocalVariable(name: "__r2l3", scope: !137, file: !17, line: 114, type: !20)
!140 = !DILocation(line: 0, scope: !131)
!141 = !DILocation(line: 0, scope: !137)
!142 = !DILocation(line: 0, scope: !16, inlinedAt: !143)
!143 = distinct !DILocation(line: 114, column: 117, scope: !137)
!144 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !143, atomGroup: 1, atomRank: 1)
!145 = !DILocation(line: 0, scope: !68, inlinedAt: !146)
!146 = distinct !DILocation(line: 115, column: 5, scope: !131)
!147 = !DILocation(line: 70, column: 9, scope: !77, inlinedAt: !146, atomGroup: 5, atomRank: 1)
!148 = !DILocation(line: 0, scope: !31, inlinedAt: !143)
!149 = !DILocation(line: 0, scope: !77, inlinedAt: !146)
!150 = !DILocation(line: 72, column: 1, scope: !68, inlinedAt: !146, atomGroup: 6, atomRank: 1)
!151 = !DILocation(line: 116, column: 1, scope: !131, atomGroup: 4, atomRank: 1)
!152 = distinct !DISubprogram(name: "Timer_Start", scope: !17, file: !17, line: 119, type: !132, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !153, keyInstructions: true)
!153 = !{!154}
!154 = !DILocalVariable(name: "ch", arg: 1, scope: !152, file: !17, line: 119, type: !20)
!155 = !DILocation(line: 0, scope: !152)
!156 = !DILocation(line: 0, scope: !16, inlinedAt: !157)
!157 = distinct !DILocation(line: 120, column: 5, scope: !152)
!158 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !157, atomGroup: 1, atomRank: 1)
!159 = !DILocalVariable(name: "ch", arg: 1, scope: !160, file: !17, line: 130, type: !20)
!160 = distinct !DISubprogram(name: "Timer_Reset", scope: !17, file: !17, line: 130, type: !132, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !161, keyInstructions: true)
!161 = !{!159}
!162 = !DILocation(line: 0, scope: !160, inlinedAt: !163)
!163 = distinct !DILocation(line: 121, column: 5, scope: !152)
!164 = !DILocation(line: 0, scope: !80, inlinedAt: !165)
!165 = distinct !DILocation(line: 131, column: 5, scope: !160, inlinedAt: !163)
!166 = !DILocation(line: 82, column: 9, scope: !87, inlinedAt: !165, atomGroup: 5, atomRank: 1)
!167 = !DILocation(line: 0, scope: !31, inlinedAt: !157)
!168 = !DILocation(line: 0, scope: !87, inlinedAt: !165)
!169 = !DILocation(line: 84, column: 5, scope: !80, inlinedAt: !165)
!170 = !DILocation(line: 84, column: 21, scope: !80, inlinedAt: !165, atomGroup: 6, atomRank: 1)
!171 = !DILocation(line: 122, column: 1, scope: !152, atomGroup: 1, atomRank: 1)
!172 = !DILocation(line: 0, scope: !160)
!173 = !DILocation(line: 0, scope: !80, inlinedAt: !174)
!174 = distinct !DILocation(line: 131, column: 5, scope: !160)
!175 = !DILocation(line: 76, column: 5, scope: !80, inlinedAt: !174, atomGroup: 1, atomRank: 1)
!176 = !DILocation(line: 82, column: 9, scope: !87, inlinedAt: !174, atomGroup: 5, atomRank: 1)
!177 = !DILocation(line: 0, scope: !87, inlinedAt: !174)
!178 = !DILocation(line: 84, column: 5, scope: !80, inlinedAt: !174)
!179 = !DILocation(line: 84, column: 21, scope: !80, inlinedAt: !174, atomGroup: 6, atomRank: 1)
!180 = !DILocation(line: 132, column: 1, scope: !160, atomGroup: 1, atomRank: 1)
!181 = distinct !DISubprogram(name: "Timer_Stop", scope: !17, file: !17, line: 125, type: !132, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !182, keyInstructions: true)
!182 = !{!183}
!183 = !DILocalVariable(name: "ch", arg: 1, scope: !181, file: !17, line: 125, type: !20)
!184 = !DILocation(line: 0, scope: !181)
!185 = !DILocation(line: 0, scope: !16, inlinedAt: !186)
!186 = distinct !DILocation(line: 126, column: 5, scope: !181)
!187 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !186, atomGroup: 1, atomRank: 1)
!188 = !DILocation(line: 38, column: 13, scope: !45, inlinedAt: !186, atomGroup: 14, atomRank: 1)
!189 = !DILocation(line: 0, scope: !31, inlinedAt: !186)
!190 = !DILocation(line: 127, column: 1, scope: !181, atomGroup: 1, atomRank: 1)
!191 = distinct !DISubprogram(name: "Timer_GetMicros", scope: !17, file: !17, line: 135, type: !93, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !192, keyInstructions: true)
!192 = !{!193}
!193 = !DILocalVariable(name: "ch", arg: 1, scope: !191, file: !17, line: 135, type: !20)
!194 = !DILocation(line: 0, scope: !191)
!195 = !DILocation(line: 0, scope: !92, inlinedAt: !196)
!196 = distinct !DILocation(line: 136, column: 12, scope: !191)
!197 = !DILocation(line: 91, column: 5, scope: !92, inlinedAt: !196, atomGroup: 2, atomRank: 1)
!198 = !DILocation(line: 0, scope: !56, inlinedAt: !199)
!199 = distinct !DILocation(line: 99, column: 9, scope: !104, inlinedAt: !196)
!200 = !DILocation(line: 51, column: 5, scope: !56, inlinedAt: !199, atomGroup: 2, atomRank: 1)
!201 = !DILocation(line: 0, scope: !107, inlinedAt: !196)
!202 = !DILocation(line: 0, scope: !65, inlinedAt: !199)
!203 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !196)
!204 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !196, atomGroup: 7, atomRank: 2)
!205 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !196, atomGroup: 7, atomRank: 1)
!206 = !DILocation(line: 100, column: 9, scope: !113, inlinedAt: !196)
!207 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !196)
!208 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !196, atomGroup: 8, atomRank: 2)
!209 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !196, atomGroup: 8, atomRank: 1)
!210 = !DILocation(line: 0, scope: !16, inlinedAt: !211)
!211 = distinct !DILocation(line: 101, column: 9, scope: !113, inlinedAt: !196)
!212 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !211, atomGroup: 1, atomRank: 1)
!213 = !DILocation(line: 0, scope: !31, inlinedAt: !211)
!214 = !DILocation(line: 103, column: 14, scope: !92, inlinedAt: !196)
!215 = !DILocation(line: 103, column: 11, scope: !92, inlinedAt: !196, atomGroup: 9, atomRank: 2)
!216 = !DILocation(line: 104, column: 18, scope: !92, inlinedAt: !196)
!217 = !DILocation(line: 104, column: 28, scope: !92, inlinedAt: !196, atomGroup: 11, atomRank: 3)
!218 = !DILocation(line: 104, column: 12, scope: !92, inlinedAt: !196, atomGroup: 11, atomRank: 2)
!219 = !DILocation(line: 136, column: 5, scope: !191, atomGroup: 1, atomRank: 1)
!220 = distinct !DISubprogram(name: "Timer_GetFrames", scope: !17, file: !17, line: 140, type: !221, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !225, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{!223, !20}
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !224)
!224 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!225 = !{!226}
!226 = !DILocalVariable(name: "ch", arg: 1, scope: !220, file: !17, line: 140, type: !20)
!227 = !DILocation(line: 0, scope: !220)
!228 = !DILocation(line: 0, scope: !191, inlinedAt: !229)
!229 = distinct !DILocation(line: 141, column: 18, scope: !220)
!230 = !DILocation(line: 0, scope: !92, inlinedAt: !231)
!231 = distinct !DILocation(line: 136, column: 12, scope: !191, inlinedAt: !229)
!232 = !DILocation(line: 91, column: 5, scope: !92, inlinedAt: !231, atomGroup: 2, atomRank: 1)
!233 = !DILocation(line: 0, scope: !56, inlinedAt: !234)
!234 = distinct !DILocation(line: 99, column: 9, scope: !104, inlinedAt: !231)
!235 = !DILocation(line: 51, column: 5, scope: !56, inlinedAt: !234, atomGroup: 2, atomRank: 1)
!236 = !DILocation(line: 0, scope: !107, inlinedAt: !231)
!237 = !DILocation(line: 0, scope: !65, inlinedAt: !234)
!238 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !231)
!239 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !231, atomGroup: 7, atomRank: 2)
!240 = !DILocation(line: 99, column: 27, scope: !104, inlinedAt: !231, atomGroup: 7, atomRank: 1)
!241 = !DILocation(line: 100, column: 9, scope: !113, inlinedAt: !231)
!242 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !231)
!243 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !231, atomGroup: 8, atomRank: 2)
!244 = !DILocation(line: 100, column: 25, scope: !113, inlinedAt: !231, atomGroup: 8, atomRank: 1)
!245 = !DILocation(line: 0, scope: !16, inlinedAt: !246)
!246 = distinct !DILocation(line: 101, column: 9, scope: !113, inlinedAt: !231)
!247 = !DILocation(line: 17, column: 5, scope: !16, inlinedAt: !246, atomGroup: 1, atomRank: 1)
!248 = !DILocation(line: 0, scope: !31, inlinedAt: !246)
!249 = !DILocation(line: 103, column: 14, scope: !92, inlinedAt: !231)
!250 = !DILocation(line: 103, column: 11, scope: !92, inlinedAt: !231, atomGroup: 9, atomRank: 2)
!251 = !DILocation(line: 104, column: 18, scope: !92, inlinedAt: !231)
!252 = !DILocation(line: 104, column: 28, scope: !92, inlinedAt: !231, atomGroup: 11, atomRank: 3)
!253 = !DILocation(line: 104, column: 12, scope: !92, inlinedAt: !231, atomGroup: 11, atomRank: 2)
!254 = !DILocation(line: 141, column: 38, scope: !220)
!255 = !DILocation(line: 141, column: 12, scope: !220)
!256 = !DILocation(line: 141, column: 44, scope: !220, atomGroup: 1, atomRank: 2)
!257 = !DILocation(line: 141, column: 5, scope: !220, atomGroup: 1, atomRank: 1)
