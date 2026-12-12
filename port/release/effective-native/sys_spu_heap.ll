; ModuleID = '/src/src/sys/spu_heap.c'
source_filename = "/src/src/sys/spu_heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.SpuBlock = type { i32, i32, i32 }

@gSpuHeapBlocks = external global [17 x %struct.SpuBlock], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @SpuBlock_Clear(ptr noundef writeonly captures(none) initializes((0, 12)) %0) local_unnamed_addr #0 !dbg !18 {
    #dbg_value(ptr %0, !33, !DIExpression(), !34)
  store i32 0, ptr %0, align 4, !dbg !35
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !36
  store i32 0, ptr %2, align 4, !dbg !37
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !38
  store i32 0, ptr %3, align 4, !dbg !39
  ret void, !dbg !40
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @SpuBlock_SetFree(ptr noundef writeonly captures(none) initializes((0, 12)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !41 {
    #dbg_value(ptr %0, !45, !DIExpression(), !48)
    #dbg_value(i32 %1, !46, !DIExpression(), !48)
    #dbg_value(i32 %2, !47, !DIExpression(), !48)
  %4 = icmp sgt i32 %2, 0, !dbg !49
  %5 = zext i1 %4 to i32, !dbg !51
  %6 = select i1 %4, i32 %1, i32 0, !dbg !51
  %7 = tail call i32 @llvm.smax.i32(i32 %2, i32 0), !dbg !51
  store i32 %5, ptr %0, align 4, !dbg !48
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !48
  store i32 %6, ptr %8, align 4, !dbg !48
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !48
  store i32 %7, ptr %9, align 4, !dbg !48
  ret void, !dbg !52
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @SpuBlock_SetUsed(ptr noundef writeonly captures(none) initializes((0, 12)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !53 {
    #dbg_value(ptr %0, !55, !DIExpression(), !58)
    #dbg_value(i32 %1, !56, !DIExpression(), !58)
    #dbg_value(i32 %2, !57, !DIExpression(), !58)
  store i32 2, ptr %0, align 4, !dbg !59
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !60
  store i32 %1, ptr %4, align 4, !dbg !61
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !62
  store i32 %2, ptr %5, align 4, !dbg !63
  ret void, !dbg !64
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @SpuHeap_FindBlock(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !65 {
    #dbg_value(i32 %0, !69, !DIExpression(), !76)
    #dbg_value(i32 %1, !70, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !76)
    #dbg_value(i32 0, !74, !DIExpression(), !76)
    #dbg_value(i32 0, !75, !DIExpression(), !76)
  br label %3, !dbg !77

3:                                                ; preds = %34, %2
  %4 = phi i32 [ 0, %2 ], [ %35, %34 ]
  %5 = phi i32 [ 0, %2 ], [ %32, %34 ]
  %6 = phi ptr addrspace(271) [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %2 ], [ %36, %34 ]
    #dbg_value(i32 %4, !75, !DIExpression(), !76)
    #dbg_value(i32 %5, !74, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) %6, !73, !DIExpression(), !76)
  switch i32 %1, label %16 [
    i32 0, label %7
    i32 1, label %10
  ], !dbg !78

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !81
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !83
    #dbg_value(i32 %9, !74, !DIExpression(), !76)
  br label %16, !dbg !84

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !85
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !85
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !86
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !86
  %15 = add nsw i32 %14, %12, !dbg !87
    #dbg_value(i32 %15, !74, !DIExpression(), !76)
  br label %16, !dbg !88

16:                                               ; preds = %3, %10, %7
  %17 = phi i32 [ %5, %3 ], [ %9, %7 ], [ %15, %10 ], !dbg !76
    #dbg_value(i32 %17, !74, !DIExpression(), !76)
  %18 = icmp eq i32 %17, %0, !dbg !89
  br i1 %18, label %39, label %19, !dbg !91

19:                                               ; preds = %16
    #dbg_value(i32 %4, !75, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !76)
    #dbg_value(i32 %17, !74, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) %6, !73, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !76)
  %20 = icmp eq i32 %4, 16, !dbg !92
  br i1 %20, label %39, label %21, !dbg !93, !llvm.loop !94

21:                                               ; preds = %19
    #dbg_value(i32 %4, !75, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !76)
    #dbg_value(i32 %17, !74, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) %6, !73, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !76)
  switch i32 %1, label %31 [
    i32 0, label %28
    i32 1, label %22
  ], !dbg !97

22:                                               ; preds = %21
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !85
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !85
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !86
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !86
  %27 = add nsw i32 %26, %24, !dbg !98
    #dbg_value(i32 %27, !74, !DIExpression(), !76)
  br label %31, !dbg !99

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !81
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !100
    #dbg_value(i32 %30, !74, !DIExpression(), !76)
  br label %31, !dbg !101

31:                                               ; preds = %28, %22, %21
  %32 = phi i32 [ %17, %21 ], [ %30, %28 ], [ %27, %22 ], !dbg !76
    #dbg_value(i32 %32, !74, !DIExpression(), !76)
  %33 = icmp eq i32 %32, %0, !dbg !102
  br i1 %33, label %37, label %34, !dbg !103

34:                                               ; preds = %31
  %35 = add nuw nsw i32 %4, 2, !dbg !104
    #dbg_value(i32 %35, !75, !DIExpression(), !76)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !105
    #dbg_value(i32 %32, !74, !DIExpression(), !76)
    #dbg_value(ptr addrspace(271) %36, !73, !DIExpression(), !76)
  br label %3, !dbg !106

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12
  br label %39, !dbg !107

39:                                               ; preds = %19, %16, %37
  %40 = phi ptr addrspace(271) [ %6, %16 ], [ %38, %37 ], [ null, %19 ], !dbg !76
    #dbg_value(ptr addrspace(271) %40, !71, !DIExpression(), !76)
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !107
  ret ptr %41, !dbg !108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SpuHeap_Init() local_unnamed_addr #2 !dbg !109 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gSpuHeapBlocks, i32 noundef 0, i32 noundef 204) #7, !dbg !112
    #dbg_value(ptr @gSpuHeapBlocks, !45, !DIExpression(), !113)
    #dbg_value(i32 20496, !46, !DIExpression(), !113)
    #dbg_value(i32 2035664, !47, !DIExpression(), !113)
  store i32 1, ptr @gSpuHeapBlocks, align 16, !dbg !113
  store i32 20496, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 4), align 4, !dbg !113
  store i32 2035664, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 8), align 8, !dbg !113
  ret void, !dbg !115
}

; Function Attrs: noimplicitfloat
declare !dbg !116 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @SpuHeap_Alloc(i32 noundef %0) local_unnamed_addr #2 !dbg !121 {
    #dbg_value(i32 %0, !125, !DIExpression(), !131)
    #dbg_value(i32 20496, !126, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) null, !127, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) null, !128, !DIExpression(), !131)
  %2 = tail call i32 @Mem_Align16Pad(i32 noundef %0) #7, !dbg !132
  %3 = add nsw i32 %2, %0, !dbg !133
    #dbg_value(i32 %3, !125, !DIExpression(), !131)
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 4), align 4, !dbg !134
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 16), align 4
  %6 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 28), align 4
  %7 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 40), align 4
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 52), align 4
  %9 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 64), align 4
  %10 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 76), align 4
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 88), align 4
  %12 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 100), align 4
  %13 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 112), align 4
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 124), align 4
  %15 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 136), align 4
  %16 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 148), align 4
  %17 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 160), align 4
  %18 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 172), align 4
  %19 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 184), align 4
  %20 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 196), align 4
  br label %21, !dbg !136

21:                                               ; preds = %59, %1
  %22 = phi i32 [ 20496, %1 ], [ %66, %59 ], !dbg !131
    #dbg_value(i32 %22, !126, !DIExpression(), !131)
    #dbg_value(i32 %22, !69, !DIExpression(), !137)
    #dbg_value(i32 0, !70, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !137)
    #dbg_value(i32 0, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !137)
    #dbg_value(i32 %4, !74, !DIExpression(), !137)
  %23 = icmp eq i32 %4, %22, !dbg !138
  br i1 %23, label %56, label %24, !dbg !139

24:                                               ; preds = %21
    #dbg_value(i32 1, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %5, !74, !DIExpression(), !137)
  %25 = icmp eq i32 %5, %22, !dbg !140
  br i1 %25, label %56, label %26, !dbg !141

26:                                               ; preds = %24
    #dbg_value(i32 2, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %6, !74, !DIExpression(), !137)
  %27 = icmp eq i32 %6, %22, !dbg !142
  br i1 %27, label %56, label %28, !dbg !143

28:                                               ; preds = %26
    #dbg_value(i32 3, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %7, !74, !DIExpression(), !137)
  %29 = icmp eq i32 %7, %22, !dbg !144
  br i1 %29, label %56, label %30, !dbg !145

30:                                               ; preds = %28
    #dbg_value(i32 4, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %8, !74, !DIExpression(), !137)
  %31 = icmp eq i32 %8, %22, !dbg !146
  br i1 %31, label %56, label %32, !dbg !147

32:                                               ; preds = %30
    #dbg_value(i32 5, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %9, !74, !DIExpression(), !137)
  %33 = icmp eq i32 %9, %22, !dbg !148
  br i1 %33, label %56, label %34, !dbg !149

34:                                               ; preds = %32
    #dbg_value(i32 6, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %10, !74, !DIExpression(), !137)
  %35 = icmp eq i32 %10, %22, !dbg !150
  br i1 %35, label %56, label %36, !dbg !151

36:                                               ; preds = %34
    #dbg_value(i32 7, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %11, !74, !DIExpression(), !137)
  %37 = icmp eq i32 %11, %22, !dbg !152
  br i1 %37, label %56, label %38, !dbg !153

38:                                               ; preds = %36
    #dbg_value(i32 8, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %12, !74, !DIExpression(), !137)
  %39 = icmp eq i32 %12, %22, !dbg !154
  br i1 %39, label %56, label %40, !dbg !155

40:                                               ; preds = %38
    #dbg_value(i32 9, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %13, !74, !DIExpression(), !137)
  %41 = icmp eq i32 %13, %22, !dbg !156
  br i1 %41, label %56, label %42, !dbg !157

42:                                               ; preds = %40
    #dbg_value(i32 10, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %14, !74, !DIExpression(), !137)
  %43 = icmp eq i32 %14, %22, !dbg !158
  br i1 %43, label %56, label %44, !dbg !159

44:                                               ; preds = %42
    #dbg_value(i32 11, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %15, !74, !DIExpression(), !137)
  %45 = icmp eq i32 %15, %22, !dbg !160
  br i1 %45, label %56, label %46, !dbg !161

46:                                               ; preds = %44
    #dbg_value(i32 12, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %16, !74, !DIExpression(), !137)
  %47 = icmp eq i32 %16, %22, !dbg !162
  br i1 %47, label %56, label %48, !dbg !163

48:                                               ; preds = %46
    #dbg_value(i32 13, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %17, !74, !DIExpression(), !137)
  %49 = icmp eq i32 %17, %22, !dbg !164
  br i1 %49, label %56, label %50, !dbg !165

50:                                               ; preds = %48
    #dbg_value(i32 14, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %18, !74, !DIExpression(), !137)
  %51 = icmp eq i32 %18, %22, !dbg !166
  br i1 %51, label %56, label %52, !dbg !167

52:                                               ; preds = %50
    #dbg_value(i32 15, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %19, !74, !DIExpression(), !137)
  %53 = icmp eq i32 %19, %22, !dbg !168
  br i1 %53, label %56, label %54, !dbg !169

54:                                               ; preds = %52
    #dbg_value(i32 16, !75, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !73, !DIExpression(), !137)
    #dbg_value(i32 poison, !74, !DIExpression(), !137)
    #dbg_value(i32 %20, !74, !DIExpression(), !137)
  %55 = icmp eq i32 %20, %22, !dbg !170
  br i1 %55, label %56, label %67, !dbg !171

56:                                               ; preds = %54, %52, %50, %48, %46, %44, %42, %40, %38, %36, %34, %32, %30, %28, %26, %24, %21
  %57 = phi ptr addrspace(271) [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %21 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %24 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %26 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %28 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %30 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %32 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %34 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %36 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %38 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %40 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %42 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %44 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %46 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %48 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %50 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %52 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), %54 ]
    #dbg_value(ptr addrspace(271) %57, !71, !DIExpression(), !137)
    #dbg_value(ptr addrspace(271) %57, !129, !DIExpression(), !131)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !172
  br i1 %58, label %67, label %59, !dbg !173

59:                                               ; preds = %56
  %60 = load i32, ptr addrspace(271) %57, align 4, !dbg !174
  %61 = icmp ne i32 %60, 1, !dbg !177
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !178
  %64 = icmp slt i32 %63, %3
  %65 = select i1 %61, i1 true, i1 %64, !dbg !179
  %66 = add nsw i32 %63, %22, !dbg !180
    #dbg_value(i32 %66, !126, !DIExpression(), !131)
  br i1 %65, label %21, label %67, !dbg !179, !llvm.loop !181

67:                                               ; preds = %59, %56, %54
  %68 = phi ptr addrspace(271) [ null, %54 ], [ %57, %59 ], [ null, %56 ], !dbg !131
    #dbg_value(ptr addrspace(271) %68, !127, !DIExpression(), !131)
    #dbg_value(i32 0, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !129, !DIExpression(), !131)
  %69 = load i32, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), align 4, !dbg !183
  %70 = icmp eq i32 %69, 0, !dbg !187
  br i1 %70, label %120, label %71, !dbg !188

71:                                               ; preds = %67
    #dbg_value(i32 1, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !129, !DIExpression(), !131)
  %72 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), align 4, !dbg !183
  %73 = icmp eq i32 %72, 0, !dbg !189
  br i1 %73, label %120, label %74, !dbg !190

74:                                               ; preds = %71
    #dbg_value(i32 2, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !129, !DIExpression(), !131)
  %75 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), align 4, !dbg !183
  %76 = icmp eq i32 %75, 0, !dbg !191
  br i1 %76, label %120, label %77, !dbg !192

77:                                               ; preds = %74
    #dbg_value(i32 3, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !129, !DIExpression(), !131)
  %78 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), align 4, !dbg !183
  %79 = icmp eq i32 %78, 0, !dbg !193
  br i1 %79, label %120, label %80, !dbg !194

80:                                               ; preds = %77
    #dbg_value(i32 4, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !129, !DIExpression(), !131)
  %81 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), align 4, !dbg !183
  %82 = icmp eq i32 %81, 0, !dbg !195
  br i1 %82, label %120, label %83, !dbg !196

83:                                               ; preds = %80
    #dbg_value(i32 5, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !129, !DIExpression(), !131)
  %84 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), align 4, !dbg !183
  %85 = icmp eq i32 %84, 0, !dbg !197
  br i1 %85, label %120, label %86, !dbg !198

86:                                               ; preds = %83
    #dbg_value(i32 6, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !129, !DIExpression(), !131)
  %87 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), align 4, !dbg !183
  %88 = icmp eq i32 %87, 0, !dbg !199
  br i1 %88, label %120, label %89, !dbg !200

89:                                               ; preds = %86
    #dbg_value(i32 7, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !129, !DIExpression(), !131)
  %90 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), align 4, !dbg !183
  %91 = icmp eq i32 %90, 0, !dbg !201
  br i1 %91, label %120, label %92, !dbg !202

92:                                               ; preds = %89
    #dbg_value(i32 8, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !129, !DIExpression(), !131)
  %93 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), align 4, !dbg !183
  %94 = icmp eq i32 %93, 0, !dbg !203
  br i1 %94, label %120, label %95, !dbg !204

95:                                               ; preds = %92
    #dbg_value(i32 9, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !129, !DIExpression(), !131)
  %96 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), align 4, !dbg !183
  %97 = icmp eq i32 %96, 0, !dbg !205
  br i1 %97, label %120, label %98, !dbg !206

98:                                               ; preds = %95
    #dbg_value(i32 10, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !129, !DIExpression(), !131)
  %99 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), align 4, !dbg !183
  %100 = icmp eq i32 %99, 0, !dbg !207
  br i1 %100, label %120, label %101, !dbg !208

101:                                              ; preds = %98
    #dbg_value(i32 11, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !129, !DIExpression(), !131)
  %102 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), align 4, !dbg !183
  %103 = icmp eq i32 %102, 0, !dbg !209
  br i1 %103, label %120, label %104, !dbg !210

104:                                              ; preds = %101
    #dbg_value(i32 12, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !129, !DIExpression(), !131)
  %105 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), align 4, !dbg !183
  %106 = icmp eq i32 %105, 0, !dbg !211
  br i1 %106, label %120, label %107, !dbg !212

107:                                              ; preds = %104
    #dbg_value(i32 13, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !129, !DIExpression(), !131)
  %108 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), align 4, !dbg !183
  %109 = icmp eq i32 %108, 0, !dbg !213
  br i1 %109, label %120, label %110, !dbg !214

110:                                              ; preds = %107
    #dbg_value(i32 14, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !129, !DIExpression(), !131)
  %111 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), align 4, !dbg !183
  %112 = icmp eq i32 %111, 0, !dbg !215
  br i1 %112, label %120, label %113, !dbg !216

113:                                              ; preds = %110
    #dbg_value(i32 15, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !129, !DIExpression(), !131)
  %114 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), align 4, !dbg !183
  %115 = icmp eq i32 %114, 0, !dbg !217
  br i1 %115, label %120, label %116, !dbg !218

116:                                              ; preds = %113
    #dbg_value(i32 16, !130, !DIExpression(), !131)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !129, !DIExpression(), !131)
  %117 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), align 4, !dbg !183
  %118 = icmp eq i32 %117, 0, !dbg !219
  %119 = select i1 %118, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), ptr addrspace(271) null, !dbg !220
  br label %120, !dbg !220

120:                                              ; preds = %116, %113, %110, %107, %104, %101, %98, %95, %92, %89, %86, %83, %80, %77, %74, %71, %67
  %121 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %101 ], [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %67 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %71 ], [ %119, %116 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %74 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %95 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %77 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %113 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %80 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %104 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %83 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %110 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %86 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %98 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %89 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %107 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %92 ], !dbg !131
    #dbg_value(ptr addrspace(271) %121, !128, !DIExpression(), !131)
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !221
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !222
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !222
    #dbg_value(ptr %122, !55, !DIExpression(), !223)
    #dbg_value(i32 %124, !56, !DIExpression(), !223)
    #dbg_value(i32 %3, !57, !DIExpression(), !223)
  store i32 2, ptr %122, align 4, !dbg !225
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 4, !dbg !226
  store i32 %124, ptr %125, align 4, !dbg !227
  %126 = getelementptr inbounds nuw i8, ptr %122, i64 8, !dbg !228
  store i32 %3, ptr %126, align 4, !dbg !229
  %127 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !230
  %128 = load i32, ptr addrspace(271) %123, align 4, !dbg !231
  %129 = add nsw i32 %3, %128, !dbg !232
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !233
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !233
  %132 = sub nsw i32 %131, %3, !dbg !234
    #dbg_value(ptr %127, !45, !DIExpression(), !235)
    #dbg_value(i32 %129, !46, !DIExpression(), !235)
    #dbg_value(i32 %132, !47, !DIExpression(), !235)
  %133 = icmp sgt i32 %132, 0, !dbg !237
  %134 = zext i1 %133 to i32, !dbg !238
  %135 = select i1 %133, i32 %129, i32 0, !dbg !238
  %136 = tail call i32 @llvm.smax.i32(i32 %132, i32 0), !dbg !238
  store i32 %134, ptr %127, align 4, !dbg !235
  %137 = getelementptr inbounds nuw i8, ptr %127, i64 4, !dbg !235
  store i32 %135, ptr %137, align 4, !dbg !235
  %138 = getelementptr inbounds nuw i8, ptr %127, i64 8, !dbg !235
  store i32 %136, ptr %138, align 4, !dbg !235
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !239
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !240
  ret i32 %140, !dbg !241
}

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local i32 @Mem_Align16Pad(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SpuHeap_Free(i32 noundef %0) local_unnamed_addr #4 !dbg !246 {
    #dbg_value(i32 %0, !250, !DIExpression(), !256)
    #dbg_value(i32 %0, !69, !DIExpression(), !257)
    #dbg_value(i32 0, !70, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !257)
    #dbg_value(i32 0, !75, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !257)
  %2 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 4), align 4, !dbg !259
    #dbg_value(i32 %2, !74, !DIExpression(), !257)
  %3 = icmp eq i32 %2, %0, !dbg !260
  br i1 %3, label %54, label %4, !dbg !261

4:                                                ; preds = %1
    #dbg_value(i32 1, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 16), align 4, !dbg !262
    #dbg_value(i32 %5, !74, !DIExpression(), !257)
  %6 = icmp eq i32 %5, %0, !dbg !263
  br i1 %6, label %54, label %7, !dbg !264

7:                                                ; preds = %4
    #dbg_value(i32 2, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 28), align 4, !dbg !265
    #dbg_value(i32 %8, !74, !DIExpression(), !257)
  %9 = icmp eq i32 %8, %0, !dbg !266
  br i1 %9, label %54, label %10, !dbg !267

10:                                               ; preds = %7
    #dbg_value(i32 3, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 40), align 4, !dbg !268
    #dbg_value(i32 %11, !74, !DIExpression(), !257)
  %12 = icmp eq i32 %11, %0, !dbg !269
  br i1 %12, label %54, label %13, !dbg !270

13:                                               ; preds = %10
    #dbg_value(i32 4, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 52), align 4, !dbg !271
    #dbg_value(i32 %14, !74, !DIExpression(), !257)
  %15 = icmp eq i32 %14, %0, !dbg !272
  br i1 %15, label %54, label %16, !dbg !273

16:                                               ; preds = %13
    #dbg_value(i32 5, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %17 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 64), align 4, !dbg !274
    #dbg_value(i32 %17, !74, !DIExpression(), !257)
  %18 = icmp eq i32 %17, %0, !dbg !275
  br i1 %18, label %54, label %19, !dbg !276

19:                                               ; preds = %16
    #dbg_value(i32 6, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %20 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 76), align 4, !dbg !277
    #dbg_value(i32 %20, !74, !DIExpression(), !257)
  %21 = icmp eq i32 %20, %0, !dbg !278
  br i1 %21, label %54, label %22, !dbg !279

22:                                               ; preds = %19
    #dbg_value(i32 7, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %23 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 88), align 4, !dbg !280
    #dbg_value(i32 %23, !74, !DIExpression(), !257)
  %24 = icmp eq i32 %23, %0, !dbg !281
  br i1 %24, label %54, label %25, !dbg !282

25:                                               ; preds = %22
    #dbg_value(i32 8, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %26 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 100), align 4, !dbg !283
    #dbg_value(i32 %26, !74, !DIExpression(), !257)
  %27 = icmp eq i32 %26, %0, !dbg !284
  br i1 %27, label %54, label %28, !dbg !285

28:                                               ; preds = %25
    #dbg_value(i32 9, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %29 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 112), align 4, !dbg !286
    #dbg_value(i32 %29, !74, !DIExpression(), !257)
  %30 = icmp eq i32 %29, %0, !dbg !287
  br i1 %30, label %54, label %31, !dbg !288

31:                                               ; preds = %28
    #dbg_value(i32 10, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %32 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 124), align 4, !dbg !289
    #dbg_value(i32 %32, !74, !DIExpression(), !257)
  %33 = icmp eq i32 %32, %0, !dbg !290
  br i1 %33, label %54, label %34, !dbg !291

34:                                               ; preds = %31
    #dbg_value(i32 11, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %35 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 136), align 4, !dbg !292
    #dbg_value(i32 %35, !74, !DIExpression(), !257)
  %36 = icmp eq i32 %35, %0, !dbg !293
  br i1 %36, label %54, label %37, !dbg !294

37:                                               ; preds = %34
    #dbg_value(i32 12, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %38 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 148), align 4, !dbg !295
    #dbg_value(i32 %38, !74, !DIExpression(), !257)
  %39 = icmp eq i32 %38, %0, !dbg !296
  br i1 %39, label %54, label %40, !dbg !297

40:                                               ; preds = %37
    #dbg_value(i32 13, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %41 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 160), align 4, !dbg !298
    #dbg_value(i32 %41, !74, !DIExpression(), !257)
  %42 = icmp eq i32 %41, %0, !dbg !299
  br i1 %42, label %54, label %43, !dbg !300

43:                                               ; preds = %40
    #dbg_value(i32 14, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %44 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 172), align 4, !dbg !301
    #dbg_value(i32 %44, !74, !DIExpression(), !257)
  %45 = icmp eq i32 %44, %0, !dbg !302
  br i1 %45, label %54, label %46, !dbg !303

46:                                               ; preds = %43
    #dbg_value(i32 15, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %47 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 184), align 4, !dbg !304
    #dbg_value(i32 %47, !74, !DIExpression(), !257)
  %48 = icmp eq i32 %47, %0, !dbg !305
  br i1 %48, label %54, label %49, !dbg !306

49:                                               ; preds = %46
    #dbg_value(i32 16, !75, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !73, !DIExpression(), !257)
    #dbg_value(i32 poison, !74, !DIExpression(), !257)
  %50 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 196), align 4, !dbg !307
    #dbg_value(i32 %50, !74, !DIExpression(), !257)
  %51 = icmp eq i32 %50, %0, !dbg !308
  br i1 %51, label %54, label %52, !dbg !309

52:                                               ; preds = %49
    #dbg_value(i32 17, !75, !DIExpression(), !257)
    #dbg_value(i32 %50, !74, !DIExpression(), !257)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 204), !73, !DIExpression(), !257)
  %53 = load i32, ptr addrspace(271) inttoptr (i32 4 to ptr addrspace(271)), align 4, !dbg !310
  br label %54, !dbg !311

54:                                               ; preds = %52, %49, %46, %43, %40, %37, %34, %31, %28, %25, %22, %19, %16, %13, %10, %7, %4, %1
  %55 = phi i32 [ %53, %52 ], [ %0, %1 ], [ %0, %4 ], [ %0, %49 ], [ %0, %7 ], [ %0, %28 ], [ %0, %10 ], [ %0, %46 ], [ %0, %13 ], [ %0, %37 ], [ %0, %16 ], [ %0, %43 ], [ %0, %19 ], [ %0, %31 ], [ %0, %22 ], [ %0, %40 ], [ %0, %25 ], [ %0, %34 ], !dbg !310
  %56 = phi ptr addrspace(271) [ null, %52 ], [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %1 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %4 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), %49 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %7 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %28 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %10 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %46 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %13 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %37 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %16 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %43 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %19 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %31 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %22 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %40 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %25 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %34 ], !dbg !257
    #dbg_value(ptr addrspace(271) %56, !71, !DIExpression(), !257)
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !312
    #dbg_value(ptr addrspace(271) %56, !251, !DIExpression(), !256)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !313
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !313
  %60 = add nsw i32 %59, %55, !dbg !314
    #dbg_value(i32 %60, !254, !DIExpression(), !256)
    #dbg_value(i32 0, !255, !DIExpression(), !256)
    #dbg_value(i32 %0, !69, !DIExpression(), !315)
    #dbg_value(i32 1, !70, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !315)
    #dbg_value(i32 0, !75, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !315)
  %61 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 8), align 4, !dbg !317
  %62 = add nsw i32 %61, %2, !dbg !318
    #dbg_value(i32 %62, !74, !DIExpression(), !315)
  %63 = icmp eq i32 %62, %0, !dbg !319
  br i1 %63, label %145, label %64, !dbg !320

64:                                               ; preds = %54
    #dbg_value(i32 1, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %65 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 16), align 4, !dbg !321
  %66 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 20), align 4, !dbg !317
  %67 = add nsw i32 %66, %65, !dbg !322
    #dbg_value(i32 %67, !74, !DIExpression(), !315)
  %68 = icmp eq i32 %67, %0, !dbg !323
  br i1 %68, label %145, label %69, !dbg !324

69:                                               ; preds = %64
    #dbg_value(i32 2, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %70 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 28), align 4, !dbg !321
  %71 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 32), align 4, !dbg !317
  %72 = add nsw i32 %71, %70, !dbg !325
    #dbg_value(i32 %72, !74, !DIExpression(), !315)
  %73 = icmp eq i32 %72, %0, !dbg !326
  br i1 %73, label %145, label %74, !dbg !327

74:                                               ; preds = %69
    #dbg_value(i32 3, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %75 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 40), align 4, !dbg !321
  %76 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 44), align 4, !dbg !317
  %77 = add nsw i32 %76, %75, !dbg !328
    #dbg_value(i32 %77, !74, !DIExpression(), !315)
  %78 = icmp eq i32 %77, %0, !dbg !329
  br i1 %78, label %145, label %79, !dbg !330

79:                                               ; preds = %74
    #dbg_value(i32 4, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %80 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 52), align 4, !dbg !321
  %81 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 56), align 4, !dbg !317
  %82 = add nsw i32 %81, %80, !dbg !331
    #dbg_value(i32 %82, !74, !DIExpression(), !315)
  %83 = icmp eq i32 %82, %0, !dbg !332
  br i1 %83, label %145, label %84, !dbg !333

84:                                               ; preds = %79
    #dbg_value(i32 5, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %85 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 64), align 4, !dbg !321
  %86 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 68), align 4, !dbg !317
  %87 = add nsw i32 %86, %85, !dbg !334
    #dbg_value(i32 %87, !74, !DIExpression(), !315)
  %88 = icmp eq i32 %87, %0, !dbg !335
  br i1 %88, label %145, label %89, !dbg !336

89:                                               ; preds = %84
    #dbg_value(i32 6, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %90 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 76), align 4, !dbg !321
  %91 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 80), align 4, !dbg !317
  %92 = add nsw i32 %91, %90, !dbg !337
    #dbg_value(i32 %92, !74, !DIExpression(), !315)
  %93 = icmp eq i32 %92, %0, !dbg !338
  br i1 %93, label %145, label %94, !dbg !339

94:                                               ; preds = %89
    #dbg_value(i32 7, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %95 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 88), align 4, !dbg !321
  %96 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 92), align 4, !dbg !317
  %97 = add nsw i32 %96, %95, !dbg !340
    #dbg_value(i32 %97, !74, !DIExpression(), !315)
  %98 = icmp eq i32 %97, %0, !dbg !341
  br i1 %98, label %145, label %99, !dbg !342

99:                                               ; preds = %94
    #dbg_value(i32 8, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %100 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 100), align 4, !dbg !321
  %101 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 104), align 4, !dbg !317
  %102 = add nsw i32 %101, %100, !dbg !343
    #dbg_value(i32 %102, !74, !DIExpression(), !315)
  %103 = icmp eq i32 %102, %0, !dbg !344
  br i1 %103, label %145, label %104, !dbg !345

104:                                              ; preds = %99
    #dbg_value(i32 9, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %105 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 112), align 4, !dbg !321
  %106 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 116), align 4, !dbg !317
  %107 = add nsw i32 %106, %105, !dbg !346
    #dbg_value(i32 %107, !74, !DIExpression(), !315)
  %108 = icmp eq i32 %107, %0, !dbg !347
  br i1 %108, label %145, label %109, !dbg !348

109:                                              ; preds = %104
    #dbg_value(i32 10, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %110 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 124), align 4, !dbg !321
  %111 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 128), align 4, !dbg !317
  %112 = add nsw i32 %111, %110, !dbg !349
    #dbg_value(i32 %112, !74, !DIExpression(), !315)
  %113 = icmp eq i32 %112, %0, !dbg !350
  br i1 %113, label %145, label %114, !dbg !351

114:                                              ; preds = %109
    #dbg_value(i32 11, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %115 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 136), align 4, !dbg !321
  %116 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 140), align 4, !dbg !317
  %117 = add nsw i32 %116, %115, !dbg !352
    #dbg_value(i32 %117, !74, !DIExpression(), !315)
  %118 = icmp eq i32 %117, %0, !dbg !353
  br i1 %118, label %145, label %119, !dbg !354

119:                                              ; preds = %114
    #dbg_value(i32 12, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %120 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 148), align 4, !dbg !321
  %121 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 152), align 4, !dbg !317
  %122 = add nsw i32 %121, %120, !dbg !355
    #dbg_value(i32 %122, !74, !DIExpression(), !315)
  %123 = icmp eq i32 %122, %0, !dbg !356
  br i1 %123, label %145, label %124, !dbg !357

124:                                              ; preds = %119
    #dbg_value(i32 13, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %125 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 160), align 4, !dbg !321
  %126 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 164), align 4, !dbg !317
  %127 = add nsw i32 %126, %125, !dbg !358
    #dbg_value(i32 %127, !74, !DIExpression(), !315)
  %128 = icmp eq i32 %127, %0, !dbg !359
  br i1 %128, label %145, label %129, !dbg !360

129:                                              ; preds = %124
    #dbg_value(i32 14, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %130 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 172), align 4, !dbg !321
  %131 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 176), align 4, !dbg !317
  %132 = add nsw i32 %131, %130, !dbg !361
    #dbg_value(i32 %132, !74, !DIExpression(), !315)
  %133 = icmp eq i32 %132, %0, !dbg !362
  br i1 %133, label %145, label %134, !dbg !363

134:                                              ; preds = %129
    #dbg_value(i32 15, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %135 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 184), align 4, !dbg !321
  %136 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 188), align 4, !dbg !317
  %137 = add nsw i32 %136, %135, !dbg !364
    #dbg_value(i32 %137, !74, !DIExpression(), !315)
  %138 = icmp eq i32 %137, %0, !dbg !365
  br i1 %138, label %145, label %139, !dbg !366

139:                                              ; preds = %134
    #dbg_value(i32 16, !75, !DIExpression(), !315)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !73, !DIExpression(), !315)
    #dbg_value(i32 poison, !74, !DIExpression(), !315)
  %140 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 196), align 4, !dbg !321
  %141 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 200), align 4, !dbg !317
  %142 = add nsw i32 %141, %140, !dbg !367
    #dbg_value(i32 %142, !74, !DIExpression(), !315)
  %143 = icmp eq i32 %142, %0, !dbg !368
  %144 = select i1 %143, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), ptr addrspace(271) null, !dbg !369
  br label %145, !dbg !369

145:                                              ; preds = %139, %134, %129, %124, %119, %114, %109, %104, %99, %94, %89, %84, %79, %74, %69, %64, %54
  %146 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %114 ], [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %54 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %64 ], [ %144, %139 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %69 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %104 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %74 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %134 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %79 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %119 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %84 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %129 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %89 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %109 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %94 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %124 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %99 ], !dbg !315
    #dbg_value(ptr addrspace(271) %146, !71, !DIExpression(), !315)
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !370
    #dbg_value(ptr addrspace(271) %146, !252, !DIExpression(), !256)
    #dbg_value(i32 %60, !69, !DIExpression(), !371)
    #dbg_value(i32 0, !70, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !371)
    #dbg_value(i32 0, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !371)
    #dbg_value(i32 %2, !74, !DIExpression(), !371)
  %148 = icmp eq i32 %2, %60, !dbg !373
  br i1 %148, label %198, label %149, !dbg !374

149:                                              ; preds = %145
    #dbg_value(i32 1, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %150 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 16), align 4, !dbg !375
    #dbg_value(i32 %150, !74, !DIExpression(), !371)
  %151 = icmp eq i32 %150, %60, !dbg !376
  br i1 %151, label %198, label %152, !dbg !377

152:                                              ; preds = %149
    #dbg_value(i32 2, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %153 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 28), align 4, !dbg !378
    #dbg_value(i32 %153, !74, !DIExpression(), !371)
  %154 = icmp eq i32 %153, %60, !dbg !379
  br i1 %154, label %198, label %155, !dbg !380

155:                                              ; preds = %152
    #dbg_value(i32 3, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %156 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 40), align 4, !dbg !381
    #dbg_value(i32 %156, !74, !DIExpression(), !371)
  %157 = icmp eq i32 %156, %60, !dbg !382
  br i1 %157, label %198, label %158, !dbg !383

158:                                              ; preds = %155
    #dbg_value(i32 4, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %159 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 52), align 4, !dbg !384
    #dbg_value(i32 %159, !74, !DIExpression(), !371)
  %160 = icmp eq i32 %159, %60, !dbg !385
  br i1 %160, label %198, label %161, !dbg !386

161:                                              ; preds = %158
    #dbg_value(i32 5, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %162 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 64), align 4, !dbg !387
    #dbg_value(i32 %162, !74, !DIExpression(), !371)
  %163 = icmp eq i32 %162, %60, !dbg !388
  br i1 %163, label %198, label %164, !dbg !389

164:                                              ; preds = %161
    #dbg_value(i32 6, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %165 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 76), align 4, !dbg !390
    #dbg_value(i32 %165, !74, !DIExpression(), !371)
  %166 = icmp eq i32 %165, %60, !dbg !391
  br i1 %166, label %198, label %167, !dbg !392

167:                                              ; preds = %164
    #dbg_value(i32 7, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %168 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 88), align 4, !dbg !393
    #dbg_value(i32 %168, !74, !DIExpression(), !371)
  %169 = icmp eq i32 %168, %60, !dbg !394
  br i1 %169, label %198, label %170, !dbg !395

170:                                              ; preds = %167
    #dbg_value(i32 8, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %171 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 100), align 4, !dbg !396
    #dbg_value(i32 %171, !74, !DIExpression(), !371)
  %172 = icmp eq i32 %171, %60, !dbg !397
  br i1 %172, label %198, label %173, !dbg !398

173:                                              ; preds = %170
    #dbg_value(i32 9, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %174 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 112), align 4, !dbg !399
    #dbg_value(i32 %174, !74, !DIExpression(), !371)
  %175 = icmp eq i32 %174, %60, !dbg !400
  br i1 %175, label %198, label %176, !dbg !401

176:                                              ; preds = %173
    #dbg_value(i32 10, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %177 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 124), align 4, !dbg !402
    #dbg_value(i32 %177, !74, !DIExpression(), !371)
  %178 = icmp eq i32 %177, %60, !dbg !403
  br i1 %178, label %198, label %179, !dbg !404

179:                                              ; preds = %176
    #dbg_value(i32 11, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %180 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 136), align 4, !dbg !405
    #dbg_value(i32 %180, !74, !DIExpression(), !371)
  %181 = icmp eq i32 %180, %60, !dbg !406
  br i1 %181, label %198, label %182, !dbg !407

182:                                              ; preds = %179
    #dbg_value(i32 12, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %183 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 148), align 4, !dbg !408
    #dbg_value(i32 %183, !74, !DIExpression(), !371)
  %184 = icmp eq i32 %183, %60, !dbg !409
  br i1 %184, label %198, label %185, !dbg !410

185:                                              ; preds = %182
    #dbg_value(i32 13, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %186 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 160), align 4, !dbg !411
    #dbg_value(i32 %186, !74, !DIExpression(), !371)
  %187 = icmp eq i32 %186, %60, !dbg !412
  br i1 %187, label %198, label %188, !dbg !413

188:                                              ; preds = %185
    #dbg_value(i32 14, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %189 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 172), align 4, !dbg !414
    #dbg_value(i32 %189, !74, !DIExpression(), !371)
  %190 = icmp eq i32 %189, %60, !dbg !415
  br i1 %190, label %198, label %191, !dbg !416

191:                                              ; preds = %188
    #dbg_value(i32 15, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %192 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 184), align 4, !dbg !417
    #dbg_value(i32 %192, !74, !DIExpression(), !371)
  %193 = icmp eq i32 %192, %60, !dbg !418
  br i1 %193, label %198, label %194, !dbg !419

194:                                              ; preds = %191
    #dbg_value(i32 16, !75, !DIExpression(), !371)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !73, !DIExpression(), !371)
    #dbg_value(i32 poison, !74, !DIExpression(), !371)
  %195 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 196), align 4, !dbg !420
    #dbg_value(i32 %195, !74, !DIExpression(), !371)
  %196 = icmp eq i32 %195, %60, !dbg !421
  %197 = select i1 %196, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), ptr addrspace(271) null, !dbg !422
  br label %198, !dbg !422

198:                                              ; preds = %194, %191, %188, %185, %182, %179, %176, %173, %170, %167, %164, %161, %158, %155, %152, %149, %145
  %199 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %179 ], [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %145 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %149 ], [ %197, %194 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %152 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %173 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %155 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %191 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %158 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %182 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %161 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %188 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %164 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %176 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %167 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %185 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %170 ], !dbg !371
    #dbg_value(ptr addrspace(271) %199, !71, !DIExpression(), !371)
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !423
    #dbg_value(ptr addrspace(271) %199, !253, !DIExpression(), !256)
  %201 = icmp eq ptr addrspace(271) %146, null, !dbg !424
  br i1 %201, label %206, label %202, !dbg !426

202:                                              ; preds = %198
  %203 = load i32, ptr addrspace(271) %146, align 4, !dbg !427
  %204 = icmp eq i32 %203, 1, !dbg !429
  %205 = zext i1 %204 to i32, !dbg !430
    #dbg_value(i32 %205, !255, !DIExpression(), !256)
  br label %206, !dbg !431

206:                                              ; preds = %202, %198
  %207 = phi i32 [ %205, %202 ], [ 0, %198 ], !dbg !256
    #dbg_value(i32 %207, !255, !DIExpression(), !256)
  %208 = icmp eq ptr addrspace(271) %199, null, !dbg !432
  br i1 %208, label %214, label %209, !dbg !434

209:                                              ; preds = %206
  %210 = load i32, ptr addrspace(271) %199, align 4, !dbg !435
  %211 = icmp eq i32 %210, 1, !dbg !436
  %212 = or disjoint i32 %207, 2
  %213 = select i1 %211, i32 %212, i32 %207, !dbg !437
  br label %214, !dbg !437

214:                                              ; preds = %209, %206
  %215 = phi i32 [ %207, %206 ], [ %213, %209 ], !dbg !256
    #dbg_value(i32 %215, !255, !DIExpression(), !256)
  switch i32 %215, label %260 [
    i32 0, label %216
    i32 1, label %221
    i32 2, label %233
    i32 3, label %243
  ], !dbg !438

216:                                              ; preds = %214
    #dbg_value(ptr %57, !45, !DIExpression(), !439)
    #dbg_value(i32 %55, !46, !DIExpression(), !439)
    #dbg_value(i32 %59, !47, !DIExpression(), !439)
  %217 = icmp sgt i32 %59, 0, !dbg !442
  %218 = zext i1 %217 to i32, !dbg !443
  %219 = select i1 %217, i32 %55, i32 0, !dbg !443
  %220 = tail call i32 @llvm.smax.i32(i32 %59, i32 0), !dbg !443
  store i32 %218, ptr %57, align 4, !dbg !439
  br label %261, !dbg !444

221:                                              ; preds = %214
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !445
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !445
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 8, !dbg !446
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !446
  %226 = add nsw i32 %225, %59, !dbg !447
    #dbg_value(ptr %147, !45, !DIExpression(), !448)
    #dbg_value(i32 %223, !46, !DIExpression(), !448)
    #dbg_value(i32 %226, !47, !DIExpression(), !448)
  %227 = icmp sgt i32 %226, 0, !dbg !450
  %228 = zext i1 %227 to i32, !dbg !451
  %229 = select i1 %227, i32 %223, i32 0, !dbg !451
  %230 = tail call i32 @llvm.smax.i32(i32 %226, i32 0), !dbg !451
  store i32 %228, ptr %147, align 4, !dbg !448
  %231 = getelementptr inbounds nuw i8, ptr %147, i64 4, !dbg !448
  store i32 %229, ptr %231, align 4, !dbg !448
  %232 = getelementptr inbounds nuw i8, ptr %147, i64 8, !dbg !448
  store i32 %230, ptr %232, align 4, !dbg !448
    #dbg_value(ptr %57, !33, !DIExpression(), !452)
  store i32 0, ptr %57, align 4, !dbg !454
  br label %261, !dbg !455

233:                                              ; preds = %214
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 8, !dbg !456
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !456
  %236 = add nsw i32 %235, %59, !dbg !457
    #dbg_value(ptr %57, !45, !DIExpression(), !458)
    #dbg_value(i32 %55, !46, !DIExpression(), !458)
    #dbg_value(i32 %236, !47, !DIExpression(), !458)
  %237 = icmp sgt i32 %236, 0, !dbg !460
  %238 = zext i1 %237 to i32, !dbg !461
  %239 = select i1 %237, i32 %55, i32 0, !dbg !461
  %240 = tail call i32 @llvm.smax.i32(i32 %236, i32 0), !dbg !461
  store i32 %238, ptr %57, align 4, !dbg !458
  %241 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !458
  store i32 %239, ptr %241, align 4, !dbg !458
  %242 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !458
  store i32 %240, ptr %242, align 4, !dbg !458
    #dbg_value(ptr %200, !33, !DIExpression(), !462)
  store i32 0, ptr %200, align 4, !dbg !464
  br label %261, !dbg !465

243:                                              ; preds = %214
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !466
  %245 = load i32, ptr addrspace(271) %244, align 4, !dbg !466
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 8, !dbg !467
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !467
  %248 = add nsw i32 %247, %59, !dbg !468
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 8, !dbg !469
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !469
  %251 = add nsw i32 %248, %250, !dbg !470
    #dbg_value(ptr %147, !45, !DIExpression(), !471)
    #dbg_value(i32 %245, !46, !DIExpression(), !471)
    #dbg_value(i32 %251, !47, !DIExpression(), !471)
  %252 = icmp sgt i32 %251, 0, !dbg !473
  %253 = zext i1 %252 to i32, !dbg !474
  %254 = select i1 %252, i32 %245, i32 0, !dbg !474
  %255 = tail call i32 @llvm.smax.i32(i32 %251, i32 0), !dbg !474
  store i32 %253, ptr %147, align 4, !dbg !471
  %256 = getelementptr inbounds nuw i8, ptr %147, i64 4, !dbg !471
  store i32 %254, ptr %256, align 4, !dbg !471
  %257 = getelementptr inbounds nuw i8, ptr %147, i64 8, !dbg !471
  store i32 %255, ptr %257, align 4, !dbg !471
    #dbg_value(ptr %57, !33, !DIExpression(), !475)
  store i32 0, ptr %57, align 4, !dbg !477
  %258 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !478
  store i32 0, ptr %258, align 4, !dbg !479
  %259 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !480
  store i32 0, ptr %259, align 4, !dbg !481
    #dbg_value(ptr %200, !33, !DIExpression(), !482)
  store i32 0, ptr %200, align 4, !dbg !484
  br label %261, !dbg !485

260:                                              ; preds = %214
  unreachable

261:                                              ; preds = %243, %233, %221, %216
  %262 = phi ptr [ %200, %243 ], [ %200, %233 ], [ %57, %221 ], [ %57, %216 ]
  %263 = phi i32 [ 0, %243 ], [ 0, %233 ], [ 0, %221 ], [ %219, %216 ]
  %264 = phi i32 [ 0, %243 ], [ 0, %233 ], [ 0, %221 ], [ %220, %216 ]
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 4, !dbg !486
  store i32 %263, ptr %265, align 4, !dbg !486
  %266 = getelementptr inbounds nuw i8, ptr %262, i64 8, !dbg !486
  store i32 %264, ptr %266, align 4, !dbg !486
  ret void, !dbg !487
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @SpuHeap_GetUsedSize() local_unnamed_addr #5 !dbg !488 {
    #dbg_value(i32 0, !492, !DIExpression(), !494)
    #dbg_value(i32 0, !493, !DIExpression(), !494)
    #dbg_value(i64 0, !493, !DIExpression(), !494)
    #dbg_value(i32 0, !492, !DIExpression(), !494)
  %1 = load i32, ptr @gSpuHeapBlocks, align 16, !dbg !495
  %2 = icmp eq i32 %1, 2, !dbg !499
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 8), align 8
  %4 = select i1 %2, i32 %3, i32 0, !dbg !500
    #dbg_value(i32 %4, !492, !DIExpression(), !494)
    #dbg_value(i64 1, !493, !DIExpression(), !494)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 12), align 4, !dbg !495
  %6 = icmp eq i32 %5, 2, !dbg !501
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 20), align 4, !dbg !502
  %8 = select i1 %6, i32 %7, i32 0, !dbg !502
  %9 = add nsw i32 %4, %8, !dbg !502
    #dbg_value(i32 %9, !492, !DIExpression(), !494)
    #dbg_value(i64 2, !493, !DIExpression(), !494)
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 24), align 8, !dbg !495
  %11 = icmp eq i32 %10, 2, !dbg !503
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 32), align 16, !dbg !504
  %13 = select i1 %11, i32 %12, i32 0, !dbg !504
  %14 = add nsw i32 %9, %13, !dbg !504
    #dbg_value(i32 %14, !492, !DIExpression(), !494)
    #dbg_value(i64 3, !493, !DIExpression(), !494)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 36), align 4, !dbg !495
  %16 = icmp eq i32 %15, 2, !dbg !505
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 44), align 4, !dbg !506
  %18 = select i1 %16, i32 %17, i32 0, !dbg !506
  %19 = add nsw i32 %14, %18, !dbg !506
    #dbg_value(i32 %19, !492, !DIExpression(), !494)
    #dbg_value(i64 4, !493, !DIExpression(), !494)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 48), align 16, !dbg !495
  %21 = icmp eq i32 %20, 2, !dbg !507
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 56), align 8, !dbg !508
  %23 = select i1 %21, i32 %22, i32 0, !dbg !508
  %24 = add nsw i32 %19, %23, !dbg !508
    #dbg_value(i32 %24, !492, !DIExpression(), !494)
    #dbg_value(i64 5, !493, !DIExpression(), !494)
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 60), align 4, !dbg !495
  %26 = icmp eq i32 %25, 2, !dbg !509
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 68), align 4, !dbg !510
  %28 = select i1 %26, i32 %27, i32 0, !dbg !510
  %29 = add nsw i32 %24, %28, !dbg !510
    #dbg_value(i32 %29, !492, !DIExpression(), !494)
    #dbg_value(i64 6, !493, !DIExpression(), !494)
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 72), align 8, !dbg !495
  %31 = icmp eq i32 %30, 2, !dbg !511
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 80), align 16, !dbg !512
  %33 = select i1 %31, i32 %32, i32 0, !dbg !512
  %34 = add nsw i32 %29, %33, !dbg !512
    #dbg_value(i32 %34, !492, !DIExpression(), !494)
    #dbg_value(i64 7, !493, !DIExpression(), !494)
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 84), align 4, !dbg !495
  %36 = icmp eq i32 %35, 2, !dbg !513
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 92), align 4, !dbg !514
  %38 = select i1 %36, i32 %37, i32 0, !dbg !514
  %39 = add nsw i32 %34, %38, !dbg !514
    #dbg_value(i32 %39, !492, !DIExpression(), !494)
    #dbg_value(i64 8, !493, !DIExpression(), !494)
  %40 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 96), align 16, !dbg !495
  %41 = icmp eq i32 %40, 2, !dbg !515
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 104), align 8, !dbg !516
  %43 = select i1 %41, i32 %42, i32 0, !dbg !516
  %44 = add nsw i32 %39, %43, !dbg !516
    #dbg_value(i32 %44, !492, !DIExpression(), !494)
    #dbg_value(i64 9, !493, !DIExpression(), !494)
  %45 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 108), align 4, !dbg !495
  %46 = icmp eq i32 %45, 2, !dbg !517
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 116), align 4, !dbg !518
  %48 = select i1 %46, i32 %47, i32 0, !dbg !518
  %49 = add nsw i32 %44, %48, !dbg !518
    #dbg_value(i32 %49, !492, !DIExpression(), !494)
    #dbg_value(i64 10, !493, !DIExpression(), !494)
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 120), align 8, !dbg !495
  %51 = icmp eq i32 %50, 2, !dbg !519
  %52 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 128), align 16, !dbg !520
  %53 = select i1 %51, i32 %52, i32 0, !dbg !520
  %54 = add nsw i32 %49, %53, !dbg !520
    #dbg_value(i32 %54, !492, !DIExpression(), !494)
    #dbg_value(i64 11, !493, !DIExpression(), !494)
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 132), align 4, !dbg !495
  %56 = icmp eq i32 %55, 2, !dbg !521
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 140), align 4, !dbg !522
  %58 = select i1 %56, i32 %57, i32 0, !dbg !522
  %59 = add nsw i32 %54, %58, !dbg !522
    #dbg_value(i32 %59, !492, !DIExpression(), !494)
    #dbg_value(i64 12, !493, !DIExpression(), !494)
  %60 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 144), align 16, !dbg !495
  %61 = icmp eq i32 %60, 2, !dbg !523
  %62 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 152), align 8, !dbg !524
  %63 = select i1 %61, i32 %62, i32 0, !dbg !524
  %64 = add nsw i32 %59, %63, !dbg !524
    #dbg_value(i32 %64, !492, !DIExpression(), !494)
    #dbg_value(i64 13, !493, !DIExpression(), !494)
  %65 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 156), align 4, !dbg !495
  %66 = icmp eq i32 %65, 2, !dbg !525
  %67 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 164), align 4, !dbg !526
  %68 = select i1 %66, i32 %67, i32 0, !dbg !526
  %69 = add nsw i32 %64, %68, !dbg !526
    #dbg_value(i32 %69, !492, !DIExpression(), !494)
    #dbg_value(i64 14, !493, !DIExpression(), !494)
  %70 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 168), align 8, !dbg !495
  %71 = icmp eq i32 %70, 2, !dbg !527
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 176), align 16, !dbg !528
  %73 = select i1 %71, i32 %72, i32 0, !dbg !528
  %74 = add nsw i32 %69, %73, !dbg !528
    #dbg_value(i32 %74, !492, !DIExpression(), !494)
    #dbg_value(i64 15, !493, !DIExpression(), !494)
  %75 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 180), align 4, !dbg !495
  %76 = icmp eq i32 %75, 2, !dbg !529
  %77 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 188), align 4, !dbg !530
  %78 = select i1 %76, i32 %77, i32 0, !dbg !530
  %79 = add nsw i32 %74, %78, !dbg !530
    #dbg_value(i32 %79, !492, !DIExpression(), !494)
    #dbg_value(i64 16, !493, !DIExpression(), !494)
  %80 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 192), align 16, !dbg !495
  %81 = icmp eq i32 %80, 2, !dbg !531
  %82 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 200), align 8, !dbg !532
  %83 = select i1 %81, i32 %82, i32 0, !dbg !532
  %84 = add nsw i32 %79, %83, !dbg !532
    #dbg_value(i32 %84, !492, !DIExpression(), !494)
    #dbg_value(i64 17, !493, !DIExpression(), !494)
  ret i32 %84, !dbg !533
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @SpuHeap_GetFreeSize() local_unnamed_addr #5 !dbg !534 {
    #dbg_value(i32 0, !536, !DIExpression(), !538)
    #dbg_value(i32 0, !537, !DIExpression(), !538)
    #dbg_value(i64 0, !537, !DIExpression(), !538)
    #dbg_value(i32 0, !536, !DIExpression(), !538)
  %1 = load i32, ptr @gSpuHeapBlocks, align 16, !dbg !539
  %2 = icmp eq i32 %1, 1, !dbg !543
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 8), align 8
  %4 = select i1 %2, i32 %3, i32 0, !dbg !544
    #dbg_value(i32 %4, !536, !DIExpression(), !538)
    #dbg_value(i64 1, !537, !DIExpression(), !538)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 12), align 4, !dbg !539
  %6 = icmp eq i32 %5, 1, !dbg !545
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 20), align 4, !dbg !546
  %8 = select i1 %6, i32 %7, i32 0, !dbg !546
  %9 = add nsw i32 %4, %8, !dbg !546
    #dbg_value(i32 %9, !536, !DIExpression(), !538)
    #dbg_value(i64 2, !537, !DIExpression(), !538)
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 24), align 8, !dbg !539
  %11 = icmp eq i32 %10, 1, !dbg !547
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 32), align 16, !dbg !548
  %13 = select i1 %11, i32 %12, i32 0, !dbg !548
  %14 = add nsw i32 %9, %13, !dbg !548
    #dbg_value(i32 %14, !536, !DIExpression(), !538)
    #dbg_value(i64 3, !537, !DIExpression(), !538)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 36), align 4, !dbg !539
  %16 = icmp eq i32 %15, 1, !dbg !549
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 44), align 4, !dbg !550
  %18 = select i1 %16, i32 %17, i32 0, !dbg !550
  %19 = add nsw i32 %14, %18, !dbg !550
    #dbg_value(i32 %19, !536, !DIExpression(), !538)
    #dbg_value(i64 4, !537, !DIExpression(), !538)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 48), align 16, !dbg !539
  %21 = icmp eq i32 %20, 1, !dbg !551
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 56), align 8, !dbg !552
  %23 = select i1 %21, i32 %22, i32 0, !dbg !552
  %24 = add nsw i32 %19, %23, !dbg !552
    #dbg_value(i32 %24, !536, !DIExpression(), !538)
    #dbg_value(i64 5, !537, !DIExpression(), !538)
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 60), align 4, !dbg !539
  %26 = icmp eq i32 %25, 1, !dbg !553
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 68), align 4, !dbg !554
  %28 = select i1 %26, i32 %27, i32 0, !dbg !554
  %29 = add nsw i32 %24, %28, !dbg !554
    #dbg_value(i32 %29, !536, !DIExpression(), !538)
    #dbg_value(i64 6, !537, !DIExpression(), !538)
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 72), align 8, !dbg !539
  %31 = icmp eq i32 %30, 1, !dbg !555
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 80), align 16, !dbg !556
  %33 = select i1 %31, i32 %32, i32 0, !dbg !556
  %34 = add nsw i32 %29, %33, !dbg !556
    #dbg_value(i32 %34, !536, !DIExpression(), !538)
    #dbg_value(i64 7, !537, !DIExpression(), !538)
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 84), align 4, !dbg !539
  %36 = icmp eq i32 %35, 1, !dbg !557
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 92), align 4, !dbg !558
  %38 = select i1 %36, i32 %37, i32 0, !dbg !558
  %39 = add nsw i32 %34, %38, !dbg !558
    #dbg_value(i32 %39, !536, !DIExpression(), !538)
    #dbg_value(i64 8, !537, !DIExpression(), !538)
  %40 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 96), align 16, !dbg !539
  %41 = icmp eq i32 %40, 1, !dbg !559
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 104), align 8, !dbg !560
  %43 = select i1 %41, i32 %42, i32 0, !dbg !560
  %44 = add nsw i32 %39, %43, !dbg !560
    #dbg_value(i32 %44, !536, !DIExpression(), !538)
    #dbg_value(i64 9, !537, !DIExpression(), !538)
  %45 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 108), align 4, !dbg !539
  %46 = icmp eq i32 %45, 1, !dbg !561
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 116), align 4, !dbg !562
  %48 = select i1 %46, i32 %47, i32 0, !dbg !562
  %49 = add nsw i32 %44, %48, !dbg !562
    #dbg_value(i32 %49, !536, !DIExpression(), !538)
    #dbg_value(i64 10, !537, !DIExpression(), !538)
  %50 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 120), align 8, !dbg !539
  %51 = icmp eq i32 %50, 1, !dbg !563
  %52 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 128), align 16, !dbg !564
  %53 = select i1 %51, i32 %52, i32 0, !dbg !564
  %54 = add nsw i32 %49, %53, !dbg !564
    #dbg_value(i32 %54, !536, !DIExpression(), !538)
    #dbg_value(i64 11, !537, !DIExpression(), !538)
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 132), align 4, !dbg !539
  %56 = icmp eq i32 %55, 1, !dbg !565
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 140), align 4, !dbg !566
  %58 = select i1 %56, i32 %57, i32 0, !dbg !566
  %59 = add nsw i32 %54, %58, !dbg !566
    #dbg_value(i32 %59, !536, !DIExpression(), !538)
    #dbg_value(i64 12, !537, !DIExpression(), !538)
  %60 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 144), align 16, !dbg !539
  %61 = icmp eq i32 %60, 1, !dbg !567
  %62 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 152), align 8, !dbg !568
  %63 = select i1 %61, i32 %62, i32 0, !dbg !568
  %64 = add nsw i32 %59, %63, !dbg !568
    #dbg_value(i32 %64, !536, !DIExpression(), !538)
    #dbg_value(i64 13, !537, !DIExpression(), !538)
  %65 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 156), align 4, !dbg !539
  %66 = icmp eq i32 %65, 1, !dbg !569
  %67 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 164), align 4, !dbg !570
  %68 = select i1 %66, i32 %67, i32 0, !dbg !570
  %69 = add nsw i32 %64, %68, !dbg !570
    #dbg_value(i32 %69, !536, !DIExpression(), !538)
    #dbg_value(i64 14, !537, !DIExpression(), !538)
  %70 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 168), align 8, !dbg !539
  %71 = icmp eq i32 %70, 1, !dbg !571
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 176), align 16, !dbg !572
  %73 = select i1 %71, i32 %72, i32 0, !dbg !572
  %74 = add nsw i32 %69, %73, !dbg !572
    #dbg_value(i32 %74, !536, !DIExpression(), !538)
    #dbg_value(i64 15, !537, !DIExpression(), !538)
  %75 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 180), align 4, !dbg !539
  %76 = icmp eq i32 %75, 1, !dbg !573
  %77 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 188), align 4, !dbg !574
  %78 = select i1 %76, i32 %77, i32 0, !dbg !574
  %79 = add nsw i32 %74, %78, !dbg !574
    #dbg_value(i32 %79, !536, !DIExpression(), !538)
    #dbg_value(i64 16, !537, !DIExpression(), !538)
  %80 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 192), align 16, !dbg !539
  %81 = icmp eq i32 %80, 1, !dbg !575
  %82 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gSpuHeapBlocks, i64 200), align 8, !dbg !576
  %83 = select i1 %81, i32 %82, i32 0, !dbg !576
  %84 = add nsw i32 %79, %83, !dbg !576
    #dbg_value(i32 %84, !536, !DIExpression(), !538)
    #dbg_value(i64 17, !537, !DIExpression(), !538)
  ret i32 %84, !dbg !577
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, -2147483648) i32 @SpuHeap_GetMaxFree() local_unnamed_addr #1 !dbg !578 {
    #dbg_value(i32 0, !580, !DIExpression(), !582)
    #dbg_value(i32 0, !581, !DIExpression(), !582)
  br label %1, !dbg !583

1:                                                ; preds = %23, %0
  %2 = phi i64 [ 0, %0 ], [ %25, %23 ]
  %3 = phi i32 [ 0, %0 ], [ %24, %23 ]
    #dbg_value(i64 %2, !581, !DIExpression(), !582)
    #dbg_value(i32 %3, !580, !DIExpression(), !582)
  %4 = getelementptr inbounds nuw %struct.SpuBlock, ptr @gSpuHeapBlocks, i64 %2, !dbg !584
  %5 = load i32, ptr %4, align 8, !dbg !588
  %6 = icmp eq i32 %5, 1, !dbg !589
  br i1 %6, label %7, label %11, !dbg !590

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !591
  %9 = load i32, ptr %8, align 8, !dbg !591
  %10 = tail call i32 @llvm.smax.i32(i32 %3, i32 %9), !dbg !594
  br label %11, !dbg !594

11:                                               ; preds = %7, %1
  %12 = phi i32 [ %3, %1 ], [ %10, %7 ], !dbg !582
    #dbg_value(i32 %12, !580, !DIExpression(), !582)
    #dbg_value(i64 %2, !581, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !582)
  %13 = icmp eq i64 %2, 16, !dbg !595
  br i1 %13, label %26, label %14, !dbg !596, !llvm.loop !597

14:                                               ; preds = %11
    #dbg_value(i64 %2, !581, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !582)
    #dbg_value(i64 %2, !581, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !582)
    #dbg_value(i32 %12, !580, !DIExpression(), !582)
  %15 = getelementptr inbounds nuw %struct.SpuBlock, ptr @gSpuHeapBlocks, i64 %2, !dbg !584
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !584
  %17 = load i32, ptr %16, align 4, !dbg !588
  %18 = icmp eq i32 %17, 1, !dbg !600
  br i1 %18, label %19, label %23, !dbg !601

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !591
  %21 = load i32, ptr %20, align 4, !dbg !591
  %22 = tail call i32 @llvm.smax.i32(i32 %12, i32 %21), !dbg !602
  br label %23, !dbg !602

23:                                               ; preds = %19, %14
  %24 = phi i32 [ %12, %14 ], [ %22, %19 ], !dbg !582
    #dbg_value(i32 %24, !580, !DIExpression(), !582)
  %25 = add nuw nsw i64 %2, 2, !dbg !603
    #dbg_value(i64 %25, !581, !DIExpression(), !582)
  br label %1, !dbg !604

26:                                               ; preds = %11
  ret i32 %12, !dbg !605
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SpuHeap_Walk() local_unnamed_addr #1 !dbg !606 {
    #dbg_value(i32 20496, !608, !DIExpression(), !610)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 4), align 4, !dbg !611
  %2 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 16), align 4
  %3 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 28), align 4
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 40), align 4
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 52), align 4
  %6 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 64), align 4
  %7 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 76), align 4
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 88), align 4
  %9 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 100), align 4
  %10 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 112), align 4
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 124), align 4
  %12 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 136), align 4
  %13 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 148), align 4
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 160), align 4
  %15 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 172), align 4
  %16 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 184), align 4
  %17 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 196), align 4
  br label %18, !dbg !613

18:                                               ; preds = %56, %0
  %19 = phi i32 [ 20496, %0 ], [ %59, %56 ], !dbg !610
    #dbg_value(i32 %19, !608, !DIExpression(), !610)
    #dbg_value(i32 %19, !69, !DIExpression(), !614)
    #dbg_value(i32 0, !70, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) null, !71, !DIExpression(), !614)
    #dbg_value(i32 0, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), !73, !DIExpression(), !614)
    #dbg_value(i32 %1, !74, !DIExpression(), !614)
  %20 = icmp eq i32 %1, %19, !dbg !615
  br i1 %20, label %53, label %21, !dbg !616

21:                                               ; preds = %18
    #dbg_value(i32 1, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %2, !74, !DIExpression(), !614)
  %22 = icmp eq i32 %2, %19, !dbg !617
  br i1 %22, label %53, label %23, !dbg !618

23:                                               ; preds = %21
    #dbg_value(i32 2, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %3, !74, !DIExpression(), !614)
  %24 = icmp eq i32 %3, %19, !dbg !619
  br i1 %24, label %53, label %25, !dbg !620

25:                                               ; preds = %23
    #dbg_value(i32 3, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %4, !74, !DIExpression(), !614)
  %26 = icmp eq i32 %4, %19, !dbg !621
  br i1 %26, label %53, label %27, !dbg !622

27:                                               ; preds = %25
    #dbg_value(i32 4, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %5, !74, !DIExpression(), !614)
  %28 = icmp eq i32 %5, %19, !dbg !623
  br i1 %28, label %53, label %29, !dbg !624

29:                                               ; preds = %27
    #dbg_value(i32 5, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %6, !74, !DIExpression(), !614)
  %30 = icmp eq i32 %6, %19, !dbg !625
  br i1 %30, label %53, label %31, !dbg !626

31:                                               ; preds = %29
    #dbg_value(i32 6, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %7, !74, !DIExpression(), !614)
  %32 = icmp eq i32 %7, %19, !dbg !627
  br i1 %32, label %53, label %33, !dbg !628

33:                                               ; preds = %31
    #dbg_value(i32 7, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %8, !74, !DIExpression(), !614)
  %34 = icmp eq i32 %8, %19, !dbg !629
  br i1 %34, label %53, label %35, !dbg !630

35:                                               ; preds = %33
    #dbg_value(i32 8, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %9, !74, !DIExpression(), !614)
  %36 = icmp eq i32 %9, %19, !dbg !631
  br i1 %36, label %53, label %37, !dbg !632

37:                                               ; preds = %35
    #dbg_value(i32 9, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %10, !74, !DIExpression(), !614)
  %38 = icmp eq i32 %10, %19, !dbg !633
  br i1 %38, label %53, label %39, !dbg !634

39:                                               ; preds = %37
    #dbg_value(i32 10, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %11, !74, !DIExpression(), !614)
  %40 = icmp eq i32 %11, %19, !dbg !635
  br i1 %40, label %53, label %41, !dbg !636

41:                                               ; preds = %39
    #dbg_value(i32 11, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %12, !74, !DIExpression(), !614)
  %42 = icmp eq i32 %12, %19, !dbg !637
  br i1 %42, label %53, label %43, !dbg !638

43:                                               ; preds = %41
    #dbg_value(i32 12, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %13, !74, !DIExpression(), !614)
  %44 = icmp eq i32 %13, %19, !dbg !639
  br i1 %44, label %53, label %45, !dbg !640

45:                                               ; preds = %43
    #dbg_value(i32 13, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %14, !74, !DIExpression(), !614)
  %46 = icmp eq i32 %14, %19, !dbg !641
  br i1 %46, label %53, label %47, !dbg !642

47:                                               ; preds = %45
    #dbg_value(i32 14, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %15, !74, !DIExpression(), !614)
  %48 = icmp eq i32 %15, %19, !dbg !643
  br i1 %48, label %53, label %49, !dbg !644

49:                                               ; preds = %47
    #dbg_value(i32 15, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %16, !74, !DIExpression(), !614)
  %50 = icmp eq i32 %16, %19, !dbg !645
  br i1 %50, label %53, label %51, !dbg !646

51:                                               ; preds = %49
    #dbg_value(i32 16, !75, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), !73, !DIExpression(), !614)
    #dbg_value(i32 poison, !74, !DIExpression(), !614)
    #dbg_value(i32 %17, !74, !DIExpression(), !614)
  %52 = icmp eq i32 %17, %19, !dbg !647
  br i1 %52, label %53, label %60, !dbg !648

53:                                               ; preds = %51, %49, %47, %45, %43, %41, %39, %37, %35, %33, %31, %29, %27, %25, %23, %21, %18
  %54 = phi ptr addrspace(271) [ addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), %18 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 12), %21 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 24), %23 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 36), %25 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 48), %27 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 60), %29 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 72), %31 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 84), %33 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 96), %35 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 108), %37 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 120), %39 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 132), %41 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 144), %43 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 156), %45 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 168), %47 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 180), %49 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gSpuHeapBlocks to ptr addrspace(271)), i32 192), %51 ]
    #dbg_value(ptr addrspace(271) %54, !71, !DIExpression(), !614)
    #dbg_value(ptr addrspace(271) %54, !609, !DIExpression(), !610)
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !649
  br i1 %55, label %60, label %56, !dbg !650

56:                                               ; preds = %53
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !651
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !651
  %59 = add nsw i32 %58, %19, !dbg !653
    #dbg_value(i32 %59, !608, !DIExpression(), !610)
  br label %18, !dbg !613, !llvm.loop !654

60:                                               ; preds = %53, %51
  ret void, !dbg !656
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/spu_heap.c", directory: "/src")
!2 = !{!3}
!3 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !4, line: 16, baseType: !5, size: 32, elements: !6)
!4 = !DIFile(filename: "include/sys/spu_heap.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !{!7, !8, !9}
!7 = !DIEnumerator(name: "SPU_BLOCK_NONE", value: 0)
!8 = !DIEnumerator(name: "SPU_BLOCK_FREE", value: 1)
!9 = !DIEnumerator(name: "SPU_BLOCK_USED", value: 2)
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "SpuBlock_Clear", scope: !19, file: !19, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !32, keyInstructions: true)
!19 = !DIFile(filename: "src/sys/spu_heap.c", directory: "/src")
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "SpuBlock", file: !4, line: 27, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SpuBlock", file: !4, line: 23, size: 96, elements: !25)
!25 = !{!26, !30, !31}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !24, file: !4, line: 24, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !28, line: 17, baseType: !29)
!28 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "addr", scope: !24, file: !4, line: 25, baseType: !27, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !24, file: !4, line: 26, baseType: !27, size: 32, offset: 64)
!32 = !{!33}
!33 = !DILocalVariable(name: "block", arg: 1, scope: !18, file: !19, line: 26, type: !22)
!34 = !DILocation(line: 0, scope: !18)
!35 = !DILocation(line: 27, column: 18, scope: !18, atomGroup: 1, atomRank: 1)
!36 = !DILocation(line: 28, column: 12, scope: !18)
!37 = !DILocation(line: 28, column: 17, scope: !18, atomGroup: 2, atomRank: 1)
!38 = !DILocation(line: 29, column: 12, scope: !18)
!39 = !DILocation(line: 29, column: 17, scope: !18, atomGroup: 3, atomRank: 1)
!40 = !DILocation(line: 30, column: 1, scope: !18, atomGroup: 4, atomRank: 1)
!41 = distinct !DISubprogram(name: "SpuBlock_SetFree", scope: !19, file: !19, line: 33, type: !42, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !44, keyInstructions: true)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !22, !27, !27}
!44 = !{!45, !46, !47}
!45 = !DILocalVariable(name: "block", arg: 1, scope: !41, file: !19, line: 33, type: !22)
!46 = !DILocalVariable(name: "addr", arg: 2, scope: !41, file: !19, line: 33, type: !27)
!47 = !DILocalVariable(name: "size", arg: 3, scope: !41, file: !19, line: 33, type: !27)
!48 = !DILocation(line: 0, scope: !41)
!49 = !DILocation(line: 34, column: 14, scope: !50, atomGroup: 1, atomRank: 2)
!50 = distinct !DILexicalBlock(scope: !41, file: !19, line: 34, column: 9)
!51 = !DILocation(line: 34, column: 14, scope: !50, atomGroup: 1, atomRank: 1)
!52 = !DILocation(line: 41, column: 1, scope: !41, atomGroup: 6, atomRank: 1)
!53 = distinct !DISubprogram(name: "SpuBlock_SetUsed", scope: !19, file: !19, line: 44, type: !42, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !54, keyInstructions: true)
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "block", arg: 1, scope: !53, file: !19, line: 44, type: !22)
!56 = !DILocalVariable(name: "addr", arg: 2, scope: !53, file: !19, line: 44, type: !27)
!57 = !DILocalVariable(name: "size", arg: 3, scope: !53, file: !19, line: 44, type: !27)
!58 = !DILocation(line: 0, scope: !53)
!59 = !DILocation(line: 45, column: 18, scope: !53, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 46, column: 12, scope: !53)
!61 = !DILocation(line: 46, column: 17, scope: !53, atomGroup: 2, atomRank: 1)
!62 = !DILocation(line: 47, column: 12, scope: !53)
!63 = !DILocation(line: 47, column: 17, scope: !53, atomGroup: 3, atomRank: 1)
!64 = !DILocation(line: 48, column: 1, scope: !53, atomGroup: 4, atomRank: 1)
!65 = distinct !DISubprogram(name: "SpuHeap_FindBlock", scope: !19, file: !19, line: 51, type: !66, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !68, keyInstructions: true)
!66 = !DISubroutineType(types: !67)
!67 = !{!22, !27, !27}
!68 = !{!69, !70, !71, !73, !74, !75}
!69 = !DILocalVariable(name: "addr", arg: 1, scope: !65, file: !19, line: 51, type: !27)
!70 = !DILocalVariable(name: "byEnd", arg: 2, scope: !65, file: !19, line: 51, type: !27)
!71 = !DILocalVariable(name: "found", scope: !65, file: !19, line: 52, type: !72)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!73 = !DILocalVariable(name: "block", scope: !65, file: !19, line: 53, type: !72)
!74 = !DILocalVariable(name: "key", scope: !65, file: !19, line: 54, type: !27)
!75 = !DILocalVariable(name: "i", scope: !65, file: !19, line: 55, type: !27)
!76 = !DILocation(line: 0, scope: !65)
!77 = !DILocation(line: 57, column: 5, scope: !65, atomGroup: 26, atomRank: 1)
!78 = !DILocation(line: 58, column: 9, scope: !79, atomGroup: 7, atomRank: 1)
!79 = distinct !DILexicalBlock(scope: !80, file: !19, line: 57, column: 39)
!80 = distinct !DILexicalBlock(scope: !65, file: !19, line: 57, column: 5)
!81 = !DILocation(line: 60, column: 26, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !19, line: 58, column: 24)
!83 = !DILocation(line: 60, column: 26, scope: !82, atomGroup: 8, atomRank: 2)
!84 = !DILocation(line: 61, column: 13, scope: !82, atomGroup: 9, atomRank: 1)
!85 = !DILocation(line: 63, column: 26, scope: !82)
!86 = !DILocation(line: 63, column: 40, scope: !82)
!87 = !DILocation(line: 63, column: 31, scope: !82, atomGroup: 10, atomRank: 2)
!88 = !DILocation(line: 64, column: 13, scope: !82, atomGroup: 11, atomRank: 1)
!89 = !DILocation(line: 66, column: 17, scope: !90, atomGroup: 12, atomRank: 2)
!90 = distinct !DILexicalBlock(scope: !79, file: !19, line: 66, column: 13)
!91 = !DILocation(line: 66, column: 17, scope: !90, atomGroup: 12, atomRank: 1)
!92 = !DILocation(line: 57, column: 19, scope: !80, atomGroup: 5, atomRank: 1)
!93 = !DILocation(line: 57, column: 5, scope: !65, atomGroup: 6, atomRank: 1)
!94 = distinct !{!94, !95, !96}
!95 = !DILocation(line: 57, column: 5, scope: !65)
!96 = !DILocation(line: 70, column: 5, scope: !65)
!97 = !DILocation(line: 58, column: 9, scope: !79, atomGroup: 763, atomRank: 1)
!98 = !DILocation(line: 63, column: 31, scope: !82, atomGroup: 764, atomRank: 2)
!99 = !DILocation(line: 64, column: 13, scope: !82, atomGroup: 765, atomRank: 1)
!100 = !DILocation(line: 60, column: 26, scope: !82, atomGroup: 766, atomRank: 2)
!101 = !DILocation(line: 61, column: 13, scope: !82, atomGroup: 767, atomRank: 1)
!102 = !DILocation(line: 66, column: 17, scope: !90, atomGroup: 768, atomRank: 2)
!103 = !DILocation(line: 66, column: 17, scope: !90, atomGroup: 768, atomRank: 1)
!104 = !DILocation(line: 57, column: 26, scope: !80, atomGroup: 769, atomRank: 2)
!105 = !DILocation(line: 57, column: 35, scope: !80, atomGroup: 770, atomRank: 2)
!106 = !DILocation(line: 57, column: 5, scope: !65, atomGroup: 772, atomRank: 1)
!107 = !DILocation(line: 71, column: 12, scope: !65, atomGroup: 19, atomRank: 2)
!108 = !DILocation(line: 71, column: 5, scope: !65, atomGroup: 19, atomRank: 1)
!109 = distinct !DISubprogram(name: "SpuHeap_Init", scope: !19, file: !19, line: 75, type: !110, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!110 = !DISubroutineType(types: !111)
!111 = !{null}
!112 = !DILocation(line: 76, column: 5, scope: !109)
!113 = !DILocation(line: 0, scope: !41, inlinedAt: !114)
!114 = distinct !DILocation(line: 77, column: 5, scope: !109)
!115 = !DILocation(line: 78, column: 1, scope: !109, atomGroup: 1, atomRank: 1)
!116 = !DISubprogram(name: "memset", scope: !19, file: !19, line: 21, type: !117, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!117 = !DISubroutineType(types: !118)
!118 = !{!119, !119, !27, !120}
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !28, line: 18, baseType: !5)
!121 = distinct !DISubprogram(name: "SpuHeap_Alloc", scope: !19, file: !19, line: 81, type: !122, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !124, keyInstructions: true)
!122 = !DISubroutineType(types: !123)
!123 = !{!27, !27}
!124 = !{!125, !126, !127, !128, !129, !130}
!125 = !DILocalVariable(name: "size", arg: 1, scope: !121, file: !19, line: 81, type: !27)
!126 = !DILocalVariable(name: "addr", scope: !121, file: !19, line: 82, type: !27)
!127 = !DILocalVariable(name: "fit", scope: !121, file: !19, line: 83, type: !72)
!128 = !DILocalVariable(name: "used", scope: !121, file: !19, line: 84, type: !72)
!129 = !DILocalVariable(name: "block", scope: !121, file: !19, line: 85, type: !72)
!130 = !DILocalVariable(name: "i", scope: !121, file: !19, line: 86, type: !27)
!131 = !DILocation(line: 0, scope: !121)
!132 = !DILocation(line: 88, column: 13, scope: !121)
!133 = !DILocation(line: 88, column: 10, scope: !121, atomGroup: 4, atomRank: 2)
!134 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !135, atomGroup: 8, atomRank: 2)
!135 = distinct !DILocation(line: 89, column: 21, scope: !121)
!136 = !DILocation(line: 89, column: 5, scope: !121)
!137 = !DILocation(line: 0, scope: !65, inlinedAt: !135)
!138 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 12, atomRank: 2)
!139 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 12, atomRank: 1)
!140 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 32, atomRank: 2)
!141 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 32, atomRank: 1)
!142 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 38, atomRank: 2)
!143 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 38, atomRank: 1)
!144 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 44, atomRank: 2)
!145 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 44, atomRank: 1)
!146 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 50, atomRank: 2)
!147 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 50, atomRank: 1)
!148 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 56, atomRank: 2)
!149 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 56, atomRank: 1)
!150 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 62, atomRank: 2)
!151 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 62, atomRank: 1)
!152 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 68, atomRank: 2)
!153 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 68, atomRank: 1)
!154 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 74, atomRank: 2)
!155 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 74, atomRank: 1)
!156 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 80, atomRank: 2)
!157 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 80, atomRank: 1)
!158 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 86, atomRank: 2)
!159 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 86, atomRank: 1)
!160 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 92, atomRank: 2)
!161 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 92, atomRank: 1)
!162 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 98, atomRank: 2)
!163 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 98, atomRank: 1)
!164 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 104, atomRank: 2)
!165 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 104, atomRank: 1)
!166 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 110, atomRank: 2)
!167 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 110, atomRank: 1)
!168 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 116, atomRank: 2)
!169 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 116, atomRank: 1)
!170 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 122, atomRank: 2)
!171 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !135, atomGroup: 122, atomRank: 1)
!172 = !DILocation(line: 89, column: 49, scope: !121, atomGroup: 6, atomRank: 1)
!173 = !DILocation(line: 89, column: 5, scope: !121, atomGroup: 7, atomRank: 1)
!174 = !DILocation(line: 90, column: 20, scope: !175)
!175 = distinct !DILexicalBlock(scope: !176, file: !19, line: 90, column: 13)
!176 = distinct !DILexicalBlock(scope: !121, file: !19, line: 89, column: 55)
!177 = !DILocation(line: 90, column: 26, scope: !175, atomGroup: 8, atomRank: 2)
!178 = !DILocation(line: 0, scope: !176)
!179 = !DILocation(line: 90, column: 44, scope: !175, atomGroup: 8, atomRank: 1)
!180 = !DILocation(line: 94, column: 14, scope: !176, atomGroup: 12, atomRank: 2)
!181 = distinct !{!181, !136, !182}
!182 = !DILocation(line: 95, column: 5, scope: !121)
!183 = !DILocation(line: 97, column: 20, scope: !184)
!184 = distinct !DILexicalBlock(scope: !185, file: !19, line: 97, column: 13)
!185 = distinct !DILexicalBlock(scope: !186, file: !19, line: 96, column: 63)
!186 = distinct !DILexicalBlock(scope: !121, file: !19, line: 96, column: 5)
!187 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 17, atomRank: 2)
!188 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 17, atomRank: 1)
!189 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 127, atomRank: 2)
!190 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 127, atomRank: 1)
!191 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 132, atomRank: 2)
!192 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 132, atomRank: 1)
!193 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 137, atomRank: 2)
!194 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 137, atomRank: 1)
!195 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 142, atomRank: 2)
!196 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 142, atomRank: 1)
!197 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 147, atomRank: 2)
!198 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 147, atomRank: 1)
!199 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 152, atomRank: 2)
!200 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 152, atomRank: 1)
!201 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 157, atomRank: 2)
!202 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 157, atomRank: 1)
!203 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 162, atomRank: 2)
!204 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 162, atomRank: 1)
!205 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 167, atomRank: 2)
!206 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 167, atomRank: 1)
!207 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 172, atomRank: 2)
!208 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 172, atomRank: 1)
!209 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 177, atomRank: 2)
!210 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 177, atomRank: 1)
!211 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 182, atomRank: 2)
!212 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 182, atomRank: 1)
!213 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 187, atomRank: 2)
!214 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 187, atomRank: 1)
!215 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 192, atomRank: 2)
!216 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 192, atomRank: 1)
!217 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 197, atomRank: 2)
!218 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 197, atomRank: 1)
!219 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 202, atomRank: 2)
!220 = !DILocation(line: 97, column: 26, scope: !184, atomGroup: 202, atomRank: 1)
!221 = !DILocation(line: 102, column: 22, scope: !121)
!222 = !DILocation(line: 102, column: 33, scope: !121)
!223 = !DILocation(line: 0, scope: !53, inlinedAt: !224)
!224 = distinct !DILocation(line: 102, column: 5, scope: !121)
!225 = !DILocation(line: 45, column: 18, scope: !53, inlinedAt: !224, atomGroup: 1, atomRank: 1)
!226 = !DILocation(line: 46, column: 12, scope: !53, inlinedAt: !224)
!227 = !DILocation(line: 46, column: 17, scope: !53, inlinedAt: !224, atomGroup: 2, atomRank: 1)
!228 = !DILocation(line: 47, column: 12, scope: !53, inlinedAt: !224)
!229 = !DILocation(line: 47, column: 17, scope: !53, inlinedAt: !224, atomGroup: 3, atomRank: 1)
!230 = !DILocation(line: 103, column: 22, scope: !121)
!231 = !DILocation(line: 103, column: 32, scope: !121)
!232 = !DILocation(line: 103, column: 37, scope: !121)
!233 = !DILocation(line: 103, column: 56, scope: !121)
!234 = !DILocation(line: 103, column: 61, scope: !121)
!235 = !DILocation(line: 0, scope: !41, inlinedAt: !236)
!236 = distinct !DILocation(line: 103, column: 5, scope: !121)
!237 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !236, atomGroup: 1, atomRank: 2)
!238 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !236, atomGroup: 1, atomRank: 1)
!239 = !DILocation(line: 104, column: 18, scope: !121)
!240 = !DILocation(line: 104, column: 18, scope: !121, atomGroup: 24, atomRank: 2)
!241 = !DILocation(line: 104, column: 5, scope: !121, atomGroup: 24, atomRank: 1)
!242 = !DISubprogram(name: "Mem_Align16Pad", scope: !243, file: !243, line: 14, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = !DIFile(filename: "include/sys/align.h", directory: "/src")
!244 = !DISubroutineType(types: !245)
!245 = !{!27, !120}
!246 = distinct !DISubprogram(name: "SpuHeap_Free", scope: !19, file: !19, line: 108, type: !247, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !249, keyInstructions: true)
!247 = !DISubroutineType(types: !248)
!248 = !{null, !27}
!249 = !{!250, !251, !252, !253, !254, !255}
!250 = !DILocalVariable(name: "addr", arg: 1, scope: !246, file: !19, line: 108, type: !27)
!251 = !DILocalVariable(name: "block", scope: !246, file: !19, line: 109, type: !72)
!252 = !DILocalVariable(name: "prev", scope: !246, file: !19, line: 110, type: !72)
!253 = !DILocalVariable(name: "next", scope: !246, file: !19, line: 111, type: !72)
!254 = !DILocalVariable(name: "end", scope: !246, file: !19, line: 112, type: !27)
!255 = !DILocalVariable(name: "merge", scope: !246, file: !19, line: 113, type: !27)
!256 = !DILocation(line: 0, scope: !246)
!257 = !DILocation(line: 0, scope: !65, inlinedAt: !258)
!258 = distinct !DILocation(line: 115, column: 13, scope: !246)
!259 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 8, atomRank: 2)
!260 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 12, atomRank: 2)
!261 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 12, atomRank: 1)
!262 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 207, atomRank: 2)
!263 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 208, atomRank: 2)
!264 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 208, atomRank: 1)
!265 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 213, atomRank: 2)
!266 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 214, atomRank: 2)
!267 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 214, atomRank: 1)
!268 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 219, atomRank: 2)
!269 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 220, atomRank: 2)
!270 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 220, atomRank: 1)
!271 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 225, atomRank: 2)
!272 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 226, atomRank: 2)
!273 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 226, atomRank: 1)
!274 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 231, atomRank: 2)
!275 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 232, atomRank: 2)
!276 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 232, atomRank: 1)
!277 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 237, atomRank: 2)
!278 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 238, atomRank: 2)
!279 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 238, atomRank: 1)
!280 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 243, atomRank: 2)
!281 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 244, atomRank: 2)
!282 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 244, atomRank: 1)
!283 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 249, atomRank: 2)
!284 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 250, atomRank: 2)
!285 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 250, atomRank: 1)
!286 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 255, atomRank: 2)
!287 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 256, atomRank: 2)
!288 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 256, atomRank: 1)
!289 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 261, atomRank: 2)
!290 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 262, atomRank: 2)
!291 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 262, atomRank: 1)
!292 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 267, atomRank: 2)
!293 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 268, atomRank: 2)
!294 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 268, atomRank: 1)
!295 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 273, atomRank: 2)
!296 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 274, atomRank: 2)
!297 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 274, atomRank: 1)
!298 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 279, atomRank: 2)
!299 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 280, atomRank: 2)
!300 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 280, atomRank: 1)
!301 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 285, atomRank: 2)
!302 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 286, atomRank: 2)
!303 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 286, atomRank: 1)
!304 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 291, atomRank: 2)
!305 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 292, atomRank: 2)
!306 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 292, atomRank: 1)
!307 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !258, atomGroup: 297, atomRank: 2)
!308 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 298, atomRank: 2)
!309 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !258, atomGroup: 298, atomRank: 1)
!310 = !DILocation(line: 116, column: 18, scope: !246)
!311 = !DILocation(line: 57, column: 5, scope: !65, inlinedAt: !258, atomGroup: 302, atomRank: 1)
!312 = !DILocation(line: 71, column: 12, scope: !65, inlinedAt: !258, atomGroup: 19, atomRank: 2)
!313 = !DILocation(line: 116, column: 32, scope: !246)
!314 = !DILocation(line: 116, column: 23, scope: !246, atomGroup: 2, atomRank: 2)
!315 = !DILocation(line: 0, scope: !65, inlinedAt: !316)
!316 = distinct !DILocation(line: 118, column: 12, scope: !246)
!317 = !DILocation(line: 63, column: 40, scope: !82, inlinedAt: !316)
!318 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 10, atomRank: 2)
!319 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 12, atomRank: 2)
!320 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 12, atomRank: 1)
!321 = !DILocation(line: 63, column: 26, scope: !82, inlinedAt: !316)
!322 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 303, atomRank: 2)
!323 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 304, atomRank: 2)
!324 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 304, atomRank: 1)
!325 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 309, atomRank: 2)
!326 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 310, atomRank: 2)
!327 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 310, atomRank: 1)
!328 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 315, atomRank: 2)
!329 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 316, atomRank: 2)
!330 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 316, atomRank: 1)
!331 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 321, atomRank: 2)
!332 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 322, atomRank: 2)
!333 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 322, atomRank: 1)
!334 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 327, atomRank: 2)
!335 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 328, atomRank: 2)
!336 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 328, atomRank: 1)
!337 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 333, atomRank: 2)
!338 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 334, atomRank: 2)
!339 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 334, atomRank: 1)
!340 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 339, atomRank: 2)
!341 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 340, atomRank: 2)
!342 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 340, atomRank: 1)
!343 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 345, atomRank: 2)
!344 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 346, atomRank: 2)
!345 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 346, atomRank: 1)
!346 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 351, atomRank: 2)
!347 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 352, atomRank: 2)
!348 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 352, atomRank: 1)
!349 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 357, atomRank: 2)
!350 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 358, atomRank: 2)
!351 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 358, atomRank: 1)
!352 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 363, atomRank: 2)
!353 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 364, atomRank: 2)
!354 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 364, atomRank: 1)
!355 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 369, atomRank: 2)
!356 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 370, atomRank: 2)
!357 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 370, atomRank: 1)
!358 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 375, atomRank: 2)
!359 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 376, atomRank: 2)
!360 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 376, atomRank: 1)
!361 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 381, atomRank: 2)
!362 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 382, atomRank: 2)
!363 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 382, atomRank: 1)
!364 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 387, atomRank: 2)
!365 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 388, atomRank: 2)
!366 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 388, atomRank: 1)
!367 = !DILocation(line: 63, column: 31, scope: !82, inlinedAt: !316, atomGroup: 393, atomRank: 2)
!368 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 394, atomRank: 2)
!369 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !316, atomGroup: 394, atomRank: 1)
!370 = !DILocation(line: 71, column: 12, scope: !65, inlinedAt: !316, atomGroup: 19, atomRank: 2)
!371 = !DILocation(line: 0, scope: !65, inlinedAt: !372)
!372 = distinct !DILocation(line: 119, column: 12, scope: !246)
!373 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 12, atomRank: 2)
!374 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 12, atomRank: 1)
!375 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 399, atomRank: 2)
!376 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 400, atomRank: 2)
!377 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 400, atomRank: 1)
!378 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 405, atomRank: 2)
!379 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 406, atomRank: 2)
!380 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 406, atomRank: 1)
!381 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 411, atomRank: 2)
!382 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 412, atomRank: 2)
!383 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 412, atomRank: 1)
!384 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 417, atomRank: 2)
!385 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 418, atomRank: 2)
!386 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 418, atomRank: 1)
!387 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 423, atomRank: 2)
!388 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 424, atomRank: 2)
!389 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 424, atomRank: 1)
!390 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 429, atomRank: 2)
!391 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 430, atomRank: 2)
!392 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 430, atomRank: 1)
!393 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 435, atomRank: 2)
!394 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 436, atomRank: 2)
!395 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 436, atomRank: 1)
!396 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 441, atomRank: 2)
!397 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 442, atomRank: 2)
!398 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 442, atomRank: 1)
!399 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 447, atomRank: 2)
!400 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 448, atomRank: 2)
!401 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 448, atomRank: 1)
!402 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 453, atomRank: 2)
!403 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 454, atomRank: 2)
!404 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 454, atomRank: 1)
!405 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 459, atomRank: 2)
!406 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 460, atomRank: 2)
!407 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 460, atomRank: 1)
!408 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 465, atomRank: 2)
!409 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 466, atomRank: 2)
!410 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 466, atomRank: 1)
!411 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 471, atomRank: 2)
!412 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 472, atomRank: 2)
!413 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 472, atomRank: 1)
!414 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 477, atomRank: 2)
!415 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 478, atomRank: 2)
!416 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 478, atomRank: 1)
!417 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 483, atomRank: 2)
!418 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 484, atomRank: 2)
!419 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 484, atomRank: 1)
!420 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !372, atomGroup: 489, atomRank: 2)
!421 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 490, atomRank: 2)
!422 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !372, atomGroup: 490, atomRank: 1)
!423 = !DILocation(line: 71, column: 12, scope: !65, inlinedAt: !372, atomGroup: 19, atomRank: 2)
!424 = !DILocation(line: 121, column: 14, scope: !425, atomGroup: 6, atomRank: 2)
!425 = distinct !DILexicalBlock(scope: !246, file: !19, line: 121, column: 9)
!426 = !DILocation(line: 121, column: 14, scope: !425, atomGroup: 6, atomRank: 1)
!427 = !DILocation(line: 122, column: 23, scope: !428)
!428 = distinct !DILexicalBlock(scope: !425, file: !19, line: 121, column: 20)
!429 = !DILocation(line: 122, column: 29, scope: !428, atomGroup: 7, atomRank: 3)
!430 = !DILocation(line: 122, column: 29, scope: !428, atomGroup: 7, atomRank: 2)
!431 = !DILocation(line: 123, column: 5, scope: !428)
!432 = !DILocation(line: 124, column: 14, scope: !433, atomGroup: 8, atomRank: 2)
!433 = distinct !DILexicalBlock(scope: !246, file: !19, line: 124, column: 9)
!434 = !DILocation(line: 124, column: 19, scope: !433, atomGroup: 8, atomRank: 1)
!435 = !DILocation(line: 124, column: 28, scope: !433)
!436 = !DILocation(line: 124, column: 34, scope: !433, atomGroup: 9, atomRank: 2)
!437 = !DILocation(line: 124, column: 19, scope: !433, atomGroup: 9, atomRank: 1)
!438 = !DILocation(line: 127, column: 5, scope: !246, atomGroup: 11, atomRank: 1)
!439 = !DILocation(line: 0, scope: !41, inlinedAt: !440)
!440 = distinct !DILocation(line: 129, column: 9, scope: !441)
!441 = distinct !DILexicalBlock(scope: !246, file: !19, line: 127, column: 20)
!442 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !440, atomGroup: 1, atomRank: 2)
!443 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !440, atomGroup: 1, atomRank: 1)
!444 = !DILocation(line: 130, column: 9, scope: !441, atomGroup: 12, atomRank: 1)
!445 = !DILocation(line: 132, column: 38, scope: !441)
!446 = !DILocation(line: 132, column: 50, scope: !441)
!447 = !DILocation(line: 132, column: 55, scope: !441)
!448 = !DILocation(line: 0, scope: !41, inlinedAt: !449)
!449 = distinct !DILocation(line: 132, column: 9, scope: !441)
!450 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !449, atomGroup: 1, atomRank: 2)
!451 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !449, atomGroup: 1, atomRank: 1)
!452 = !DILocation(line: 0, scope: !18, inlinedAt: !453)
!453 = distinct !DILocation(line: 133, column: 9, scope: !441)
!454 = !DILocation(line: 27, column: 18, scope: !18, inlinedAt: !453, atomGroup: 1, atomRank: 1)
!455 = !DILocation(line: 134, column: 9, scope: !441, atomGroup: 13, atomRank: 1)
!456 = !DILocation(line: 136, column: 66, scope: !441)
!457 = !DILocation(line: 136, column: 58, scope: !441)
!458 = !DILocation(line: 0, scope: !41, inlinedAt: !459)
!459 = distinct !DILocation(line: 136, column: 9, scope: !441)
!460 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !459, atomGroup: 1, atomRank: 2)
!461 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !459, atomGroup: 1, atomRank: 1)
!462 = !DILocation(line: 0, scope: !18, inlinedAt: !463)
!463 = distinct !DILocation(line: 137, column: 9, scope: !441)
!464 = !DILocation(line: 27, column: 18, scope: !18, inlinedAt: !463, atomGroup: 1, atomRank: 1)
!465 = !DILocation(line: 138, column: 9, scope: !441, atomGroup: 14, atomRank: 1)
!466 = !DILocation(line: 140, column: 38, scope: !441)
!467 = !DILocation(line: 140, column: 50, scope: !441)
!468 = !DILocation(line: 140, column: 55, scope: !441)
!469 = !DILocation(line: 140, column: 77, scope: !441)
!470 = !DILocation(line: 140, column: 69, scope: !441)
!471 = !DILocation(line: 0, scope: !41, inlinedAt: !472)
!472 = distinct !DILocation(line: 140, column: 9, scope: !441)
!473 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !472, atomGroup: 1, atomRank: 2)
!474 = !DILocation(line: 34, column: 14, scope: !50, inlinedAt: !472, atomGroup: 1, atomRank: 1)
!475 = !DILocation(line: 0, scope: !18, inlinedAt: !476)
!476 = distinct !DILocation(line: 141, column: 9, scope: !441)
!477 = !DILocation(line: 27, column: 18, scope: !18, inlinedAt: !476, atomGroup: 1, atomRank: 1)
!478 = !DILocation(line: 28, column: 12, scope: !18, inlinedAt: !476)
!479 = !DILocation(line: 28, column: 17, scope: !18, inlinedAt: !476, atomGroup: 2, atomRank: 1)
!480 = !DILocation(line: 29, column: 12, scope: !18, inlinedAt: !476)
!481 = !DILocation(line: 29, column: 17, scope: !18, inlinedAt: !476, atomGroup: 3, atomRank: 1)
!482 = !DILocation(line: 0, scope: !18, inlinedAt: !483)
!483 = distinct !DILocation(line: 142, column: 9, scope: !441)
!484 = !DILocation(line: 27, column: 18, scope: !18, inlinedAt: !483, atomGroup: 1, atomRank: 1)
!485 = !DILocation(line: 143, column: 9, scope: !441, atomGroup: 15, atomRank: 1)
!486 = !DILocation(line: 0, scope: !441)
!487 = !DILocation(line: 145, column: 1, scope: !246, atomGroup: 16, atomRank: 1)
!488 = distinct !DISubprogram(name: "SpuHeap_GetUsedSize", scope: !19, file: !19, line: 148, type: !489, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !491, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{!27}
!491 = !{!492, !493}
!492 = !DILocalVariable(name: "total", scope: !488, file: !19, line: 149, type: !27)
!493 = !DILocalVariable(name: "i", scope: !488, file: !19, line: 150, type: !27)
!494 = !DILocation(line: 0, scope: !488)
!495 = !DILocation(line: 153, column: 31, scope: !496)
!496 = distinct !DILexicalBlock(scope: !497, file: !19, line: 153, column: 13)
!497 = distinct !DILexicalBlock(scope: !498, file: !19, line: 152, column: 30)
!498 = distinct !DILexicalBlock(scope: !488, file: !19, line: 152, column: 5)
!499 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 5, atomRank: 2)
!500 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 5, atomRank: 1)
!501 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 501, atomRank: 2)
!502 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 501, atomRank: 1)
!503 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 506, atomRank: 2)
!504 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 506, atomRank: 1)
!505 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 511, atomRank: 2)
!506 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 511, atomRank: 1)
!507 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 516, atomRank: 2)
!508 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 516, atomRank: 1)
!509 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 521, atomRank: 2)
!510 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 521, atomRank: 1)
!511 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 526, atomRank: 2)
!512 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 526, atomRank: 1)
!513 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 531, atomRank: 2)
!514 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 531, atomRank: 1)
!515 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 536, atomRank: 2)
!516 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 536, atomRank: 1)
!517 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 541, atomRank: 2)
!518 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 541, atomRank: 1)
!519 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 546, atomRank: 2)
!520 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 546, atomRank: 1)
!521 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 551, atomRank: 2)
!522 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 551, atomRank: 1)
!523 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 556, atomRank: 2)
!524 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 556, atomRank: 1)
!525 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 561, atomRank: 2)
!526 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 561, atomRank: 1)
!527 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 566, atomRank: 2)
!528 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 566, atomRank: 1)
!529 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 571, atomRank: 2)
!530 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 571, atomRank: 1)
!531 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 576, atomRank: 2)
!532 = !DILocation(line: 153, column: 37, scope: !496, atomGroup: 576, atomRank: 1)
!533 = !DILocation(line: 157, column: 5, scope: !488, atomGroup: 10, atomRank: 1)
!534 = distinct !DISubprogram(name: "SpuHeap_GetFreeSize", scope: !19, file: !19, line: 161, type: !489, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !535, keyInstructions: true)
!535 = !{!536, !537}
!536 = !DILocalVariable(name: "total", scope: !534, file: !19, line: 162, type: !27)
!537 = !DILocalVariable(name: "i", scope: !534, file: !19, line: 163, type: !27)
!538 = !DILocation(line: 0, scope: !534)
!539 = !DILocation(line: 166, column: 31, scope: !540)
!540 = distinct !DILexicalBlock(scope: !541, file: !19, line: 166, column: 13)
!541 = distinct !DILexicalBlock(scope: !542, file: !19, line: 165, column: 30)
!542 = distinct !DILexicalBlock(scope: !534, file: !19, line: 165, column: 5)
!543 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 5, atomRank: 2)
!544 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 5, atomRank: 1)
!545 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 583, atomRank: 2)
!546 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 583, atomRank: 1)
!547 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 588, atomRank: 2)
!548 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 588, atomRank: 1)
!549 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 593, atomRank: 2)
!550 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 593, atomRank: 1)
!551 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 598, atomRank: 2)
!552 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 598, atomRank: 1)
!553 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 603, atomRank: 2)
!554 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 603, atomRank: 1)
!555 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 608, atomRank: 2)
!556 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 608, atomRank: 1)
!557 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 613, atomRank: 2)
!558 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 613, atomRank: 1)
!559 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 618, atomRank: 2)
!560 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 618, atomRank: 1)
!561 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 623, atomRank: 2)
!562 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 623, atomRank: 1)
!563 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 628, atomRank: 2)
!564 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 628, atomRank: 1)
!565 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 633, atomRank: 2)
!566 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 633, atomRank: 1)
!567 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 638, atomRank: 2)
!568 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 638, atomRank: 1)
!569 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 643, atomRank: 2)
!570 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 643, atomRank: 1)
!571 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 648, atomRank: 2)
!572 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 648, atomRank: 1)
!573 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 653, atomRank: 2)
!574 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 653, atomRank: 1)
!575 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 658, atomRank: 2)
!576 = !DILocation(line: 166, column: 37, scope: !540, atomGroup: 658, atomRank: 1)
!577 = !DILocation(line: 170, column: 5, scope: !534, atomGroup: 10, atomRank: 1)
!578 = distinct !DISubprogram(name: "SpuHeap_GetMaxFree", scope: !19, file: !19, line: 174, type: !489, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !579, keyInstructions: true)
!579 = !{!580, !581}
!580 = !DILocalVariable(name: "max", scope: !578, file: !19, line: 175, type: !27)
!581 = !DILocalVariable(name: "i", scope: !578, file: !19, line: 176, type: !27)
!582 = !DILocation(line: 0, scope: !578)
!583 = !DILocation(line: 178, column: 5, scope: !578, atomGroup: 664, atomRank: 1)
!584 = !DILocation(line: 179, column: 13, scope: !585)
!585 = distinct !DILexicalBlock(scope: !586, file: !19, line: 179, column: 13)
!586 = distinct !DILexicalBlock(scope: !587, file: !19, line: 178, column: 30)
!587 = distinct !DILexicalBlock(scope: !578, file: !19, line: 178, column: 5)
!588 = !DILocation(line: 179, column: 31, scope: !585)
!589 = !DILocation(line: 179, column: 37, scope: !585, atomGroup: 5, atomRank: 2)
!590 = !DILocation(line: 179, column: 37, scope: !585, atomGroup: 5, atomRank: 1)
!591 = !DILocation(line: 180, column: 41, scope: !592)
!592 = distinct !DILexicalBlock(scope: !593, file: !19, line: 180, column: 17)
!593 = distinct !DILexicalBlock(scope: !585, file: !19, line: 179, column: 56)
!594 = !DILocation(line: 180, column: 21, scope: !592, atomGroup: 6, atomRank: 1)
!595 = !DILocation(line: 178, column: 19, scope: !587, atomGroup: 3, atomRank: 1)
!596 = !DILocation(line: 178, column: 5, scope: !578, atomGroup: 4, atomRank: 1)
!597 = distinct !{!597, !598, !599}
!598 = !DILocation(line: 178, column: 5, scope: !578)
!599 = !DILocation(line: 184, column: 5, scope: !578)
!600 = !DILocation(line: 179, column: 37, scope: !585, atomGroup: 773, atomRank: 2)
!601 = !DILocation(line: 179, column: 37, scope: !585, atomGroup: 773, atomRank: 1)
!602 = !DILocation(line: 180, column: 21, scope: !592, atomGroup: 774, atomRank: 1)
!603 = !DILocation(line: 178, column: 26, scope: !587, atomGroup: 775, atomRank: 2)
!604 = !DILocation(line: 178, column: 5, scope: !578, atomGroup: 777, atomRank: 1)
!605 = !DILocation(line: 185, column: 5, scope: !578, atomGroup: 11, atomRank: 1)
!606 = distinct !DISubprogram(name: "SpuHeap_Walk", scope: !19, file: !19, line: 189, type: !110, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !607, keyInstructions: true)
!607 = !{!608, !609}
!608 = !DILocalVariable(name: "addr", scope: !606, file: !19, line: 190, type: !27)
!609 = !DILocalVariable(name: "block", scope: !606, file: !19, line: 191, type: !72)
!610 = !DILocation(line: 0, scope: !606)
!611 = !DILocation(line: 60, column: 26, scope: !82, inlinedAt: !612, atomGroup: 8, atomRank: 2)
!612 = distinct !DILocation(line: 193, column: 21, scope: !606)
!613 = !DILocation(line: 193, column: 5, scope: !606)
!614 = !DILocation(line: 0, scope: !65, inlinedAt: !612)
!615 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 12, atomRank: 2)
!616 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 12, atomRank: 1)
!617 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 668, atomRank: 2)
!618 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 668, atomRank: 1)
!619 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 674, atomRank: 2)
!620 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 674, atomRank: 1)
!621 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 680, atomRank: 2)
!622 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 680, atomRank: 1)
!623 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 686, atomRank: 2)
!624 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 686, atomRank: 1)
!625 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 692, atomRank: 2)
!626 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 692, atomRank: 1)
!627 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 698, atomRank: 2)
!628 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 698, atomRank: 1)
!629 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 704, atomRank: 2)
!630 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 704, atomRank: 1)
!631 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 710, atomRank: 2)
!632 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 710, atomRank: 1)
!633 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 716, atomRank: 2)
!634 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 716, atomRank: 1)
!635 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 722, atomRank: 2)
!636 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 722, atomRank: 1)
!637 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 728, atomRank: 2)
!638 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 728, atomRank: 1)
!639 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 734, atomRank: 2)
!640 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 734, atomRank: 1)
!641 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 740, atomRank: 2)
!642 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 740, atomRank: 1)
!643 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 746, atomRank: 2)
!644 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 746, atomRank: 1)
!645 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 752, atomRank: 2)
!646 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 752, atomRank: 1)
!647 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 758, atomRank: 2)
!648 = !DILocation(line: 66, column: 17, scope: !90, inlinedAt: !612, atomGroup: 758, atomRank: 1)
!649 = !DILocation(line: 193, column: 49, scope: !606, atomGroup: 3, atomRank: 1)
!650 = !DILocation(line: 193, column: 5, scope: !606, atomGroup: 4, atomRank: 1)
!651 = !DILocation(line: 194, column: 24, scope: !652)
!652 = distinct !DILexicalBlock(scope: !606, file: !19, line: 193, column: 55)
!653 = !DILocation(line: 194, column: 14, scope: !652, atomGroup: 5, atomRank: 2)
!654 = distinct !{!654, !613, !655}
!655 = !DILocation(line: 195, column: 5, scope: !606)
!656 = !DILocation(line: 196, column: 1, scope: !606, atomGroup: 6, atomRank: 1)
