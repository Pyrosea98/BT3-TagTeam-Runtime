; ModuleID = '/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c'
source_filename = "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.WishJointPose = type { i32, i32, [4 x [3 x float]] }
%struct.SkyPoint = type { i32, float, float }
%struct.StarFacet = type { i32, i32, [12 x float] }
%struct.WishElbowVertex = type { i32, float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.ShenGlint = type { i32, i16, i16 }

@gShenScene = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@farewellFrame = internal unnamed_addr global i32 -1, align 4, !dbg !233
@launchFrame = internal unnamed_addr global i32 -1, align 4, !dbg !235
@orbitFrame = internal unnamed_addr global i32 -1, align 4, !dbg !237
@spaceCueFrame = internal unnamed_addr global i32 -1, align 4, !dbg !239
@entranceObj = internal unnamed_addr global i32 0, align 4, !dbg !231
@ShenScene_StepSeq.c = internal unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, align 16, !dbg !87
@__const.ShenScene_StepSeq.p = private unnamed_addr constant [3 x %struct.Vec4] [%struct.Vec4 { float 0x3FEB851EA0000000, float 0xC056BF2B00000000, float 0xC0331C6A60000000, float 1.000000e+00 }, %struct.Vec4 { float 0xBFEC831260000000, float 0xC065378D40000000, float 0xC040A2B020000000, float 1.000000e+00 }, %struct.Vec4 { float 0xBFD9893740000000, float 0xC004604180000000, float 0xC024B74BC0000000, float 1.000000e+00 }], align 16
@__const.ShenScene_StepSeq.r = private unnamed_addr constant [3 x %struct.Vec4] [%struct.Vec4 { float 0x402570A3C0000000, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, %struct.Vec4 { float 0x4030C72B00000000, float 0xBFEA560400000000, float 0.000000e+00, float 1.000000e+00 }, %struct.Vec4 { float 0x4014916860000000, float 0x400C8D4FC0000000, float 0.000000e+00, float 1.000000e+00 }], align 16
@ShenScene_StepSeq.c.1 = internal unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0xBFD3333320000000, float 0x3FE1999980000000, float 1.000000e+00 }, align 16, !dbg !204
@.str = private unnamed_addr constant [16 x i8] c"BT3_SND_VERBOSE\00", align 1, !dbg !206
@.str.2 = private unnamed_addr constant [35 x i8] c"space farewell orbit %d, voice %d\0A\00", align 1, !dbg !211
@.str.3 = private unnamed_addr constant [39 x i8] c"space farewell launch %d, camera %.1f\0A\00", align 1, !dbg !216
@gCommonRes = external local_unnamed_addr global i32, align 4
@__const.ShenScene_StepLoad.files = private unnamed_addr constant [3 x [2 x i32]] [[2 x i32] [i32 3388, i32 3398], [2 x i32] [i32 3389, i32 3398], [2 x i32] [i32 3397, i32 3399]], align 16
@gPortStoryWishFilm = external local_unnamed_addr global i32, align 4
@.str.4 = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !221
@entranceSlot = internal unnamed_addr global i32 -1, align 4, !dbg !246
@gBattleProf = external global [0 x i8], align 1
@.str.5 = private unnamed_addr constant [17 x i8] c"mod_title_motion\00", align 1, !dbg !226
@__const.ShenScene_Init.eye = private unnamed_addr constant %struct.Vec4 { float 0x3FEB851EA0000000, float 0xC056BF2B00000000, float 0xC0331C6A60000000, float 1.000000e+00 }, align 4
@__const.ShenScene_Init.rot = private unnamed_addr constant %struct.Vec4 { float 0x3FC7F2E480000000, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4
@.str.6 = private unnamed_addr constant [55 x i8] c"space wish: reveal cue and close-up at scene frame %d\0A\00", align 1, !dbg !241
@SpaceWish_Direct.formation = internal unnamed_addr constant [7 x [2 x float]] [[2 x float] [float 0.000000e+00, float -2.200000e+01], [2 x float] [float -1.900000e+01, float -1.100000e+01], [2 x float] [float 1.900000e+01, float -1.100000e+01], [2 x float] zeroinitializer, [2 x float] [float -1.900000e+01, float 1.100000e+01], [2 x float] [float 1.900000e+01, float 1.100000e+01], [2 x float] [float 0.000000e+00, float 2.200000e+01]], align 16, !dbg !248
@.str.7 = private unnamed_addr constant [59 x i8] c"entrance age %d clip %.0f camera %.0f head %.2f %.2f %.2f\0A\00", align 1, !dbg !357
@spacePose = internal unnamed_addr constant [50 x %struct.WishJointPose] [%struct.WishJointPose { i32 0, i32 0, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] zeroinitializer] }, %struct.WishJointPose { i32 2, i32 0, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] zeroinitializer] }, %struct.WishJointPose { i32 3, i32 2, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] zeroinitializer] }, %struct.WishJointPose { i32 4, i32 3, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x3FF147ADA0000000]] }, %struct.WishJointPose { i32 5, i32 4, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFD99998C0000000, float 0xBFED70A2C0000000]] }, %struct.WishJointPose { i32 6, i32 5, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFE28F5A00000000, float 0xC0075C28C0000000]] }, %struct.WishJointPose { i32 7, i32 6, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFE28F5A00000000, float 0xC0075C28C0000000]] }, %struct.WishJointPose { i32 8, i32 5, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xBFE99999C0000000, float 0xBFEF5C2880000000, float 0xC01DFFFF80000000]] }, %struct.WishJointPose { i32 9, i32 8, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC00DEB84C0000000, float 0xBFDD70A280000000, float 0xC01BC28EC0000000]] }, %struct.WishJointPose { i32 10, i32 9, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC02228F520000000, float 0x3FDD70A360000000, float 0xBFE6666C00000000]] }, %struct.WishJointPose { i32 11, i32 10, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC02EEB8400000000, float 0x3FDAE14740000000, float 0x40240000E0000000]] }, %struct.WishJointPose { i32 12, i32 11, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC0370F5B80000000, float 0x3FDC28F540000000, float 0x4036AE1480000000]] }, %struct.WishJointPose { i32 13, i32 12, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC03D8A3CC0000000, float 0x3FDC28F540000000, float 0x4040B0A400000000]] }, %struct.WishJointPose { i32 14, i32 5, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x3FE99999C0000000, float 0xBFEF5C2880000000, float 0xC01DFFFF80000000]] }, %struct.WishJointPose { i32 15, i32 14, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x400DEB84C0000000, float 0xBFDD70A280000000, float 0xC01BC28EC0000000]] }, %struct.WishJointPose { i32 16, i32 15, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x402228F520000000, float 0x3FDD70A360000000, float 0xBFE6666C00000000]] }, %struct.WishJointPose { i32 17, i32 16, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x402EEB8400000000, float 0x3FDAE14740000000, float 0x40240000E0000000]] }, %struct.WishJointPose { i32 18, i32 17, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x40370F5B80000000, float 0x3FDC28F540000000, float 0x4036AE1480000000]] }, %struct.WishJointPose { i32 19, i32 18, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x403D8A3CC0000000, float 0x3FDC28F540000000, float 0x4040B0A400000000]] }, %struct.WishJointPose { i32 20, i32 4, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4012E148C0000000]] }, %struct.WishJointPose { i32 21, i32 20, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4028CCCD20000000]] }, %struct.WishJointPose { i32 22, i32 21, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4034147AE0000000]] }, %struct.WishJointPose { i32 23, i32 22, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC0033332E0000000, float 0xBFF66665E0000000, float 0x403BC28F20000000]] }, %struct.WishJointPose { i32 24, i32 23, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC00851EB00000000, float 0x3FFAE14700000000, float 0x403B75C280000000]] }, %struct.WishJointPose { i32 25, i32 24, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0xC00947AD80000000, float 0x400DEB8460000000, float 0x403828F5A0000000]] }, %struct.WishJointPose { i32 26, i32 22, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x40033332E0000000, float 0xBFF66665E0000000, float 0x403BC28F20000000]] }, %struct.WishJointPose { i32 27, i32 26, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x400851EB00000000, float 0x3FFAE14700000000, float 0x403B75C280000000]] }, %struct.WishJointPose { i32 28, i32 27, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0x400947AD80000000, float 0x400DEB8460000000, float 0x403828F5A0000000]] }, %struct.WishJointPose { i32 29, i32 22, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x403BC7AFC0000000]] }, %struct.WishJointPose { i32 30, i32 29, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4041B5C380000000]] }, %struct.WishJointPose { i32 31, i32 30, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x404591ECA0000000]] }, %struct.WishJointPose { i32 32, i32 31, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x404968F720000000]] }, %struct.WishJointPose { i32 33, i32 32, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x404D4001A0000000]] }, %struct.WishJointPose { i32 34, i32 33, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x40508B85E0000000]] }, %struct.WishJointPose { i32 35, i32 34, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4052747BC0000000]] }, %struct.WishJointPose { i32 36, i32 35, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4054600120000000]] }, %struct.WishJointPose { i32 37, i32 36, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x40564CCDE0000000]] }, %struct.WishJointPose { i32 38, i32 37, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x4058385300000000]] }, %struct.WishJointPose { i32 39, i32 38, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x405A214900000000]] }, %struct.WishJointPose { i32 40, i32 39, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x405C0F5D60000000]] }, %struct.WishJointPose { i32 41, i32 40, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0xBFF23D7020000000, float 0x405DFC2A20000000]] }, %struct.WishJointPose { i32 42, i32 2, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x4028C28F40000000]] }, %struct.WishJointPose { i32 43, i32 42, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x40340F5C80000000]] }, %struct.WishJointPose { i32 44, i32 43, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x403BB33380000000]] }, %struct.WishJointPose { i32 45, i32 44, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x4041AB8540000000]] }, %struct.WishJointPose { i32 46, i32 45, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x40457D70C0000000]] }, %struct.WishJointPose { i32 47, i32 46, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x40494F5C20000000]] }, %struct.WishJointPose { i32 48, i32 47, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x404D2147A0000000]] }, %struct.WishJointPose { i32 49, i32 48, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x40507999C0000000]] }, %struct.WishJointPose { i32 50, i32 49, [4 x [3 x float]] [[3 x float] [float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 1.000000e+00, float 0.000000e+00], [3 x float] [float 0.000000e+00, float 0.000000e+00, float 1.000000e+00], [3 x float] [float 0.000000e+00, float 0x4043785080000000, float 0x4052666680000000]] }], align 16, !dbg !403
@gBtlStage = external local_unnamed_addr global i32, align 4
@skyPoints = internal unnamed_addr constant [1069 x %struct.SkyPoint] [%struct.SkyPoint { i32 45240, float 0x3FA99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 45288, float 0x3FB3333340000000, float -1.000000e+00 }, %struct.SkyPoint { i32 45336, float 0x3FA99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 45384, float 0x3FB9999980000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 45432, float 0x3FB9999980000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 45480, float 0x3FC3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 45528, float 0x3FC3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 45576, float 0x3FC3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 45624, float 0x3FC99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 45672, float 0x3FC99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 45720, float 0x3FC99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 45768, float 2.500000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 45816, float 2.500000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 45864, float 2.500000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 45912, float 0x3FD3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 45960, float 0x3FD3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 46008, float 0x3FD3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 46056, float 0x3FD6666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 46104, float 0x3FD6666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 46152, float 0x3FD6666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 46200, float 0x3FD99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 46248, float 0x3FD99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 46296, float 0x3FD99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 46344, float 0x3FDCCCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 46392, float 0x3FDCCCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46440, float 0x3FDCCCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 46488, float 5.000000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46536, float 5.000000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 46584, float 5.000000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46632, float 0x3FE19999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46680, float 0x3FE19999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 46728, float 0x3FE19999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46776, float 0x3FE3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 46824, float 0x3FE3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 46872, float 0x3FE3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 46920, float 0x3FE4CCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 46968, float 0x3FE4CCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47016, float 0x3FE4CCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 47064, float 0x3FE6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47112, float 0x3FE6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 47160, float 0x3FE6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47208, float 7.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47256, float 7.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47304, float 7.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47352, float 0x3FE99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47400, float 0x3FE99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 47448, float 0x3FE99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47496, float 0x3FEB333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47544, float 0x3FEB333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 47592, float 0x3FEB333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47640, float 0x3FECCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 47688, float 0x3FECCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 47736, float 0x3FECCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 47784, float 0x3FEE666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 47832, float 0x3FECCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 47880, float 0x3FEE666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 47928, float 0x3FEE666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 47976, float 1.000000e+00, float -5.000000e-01 }, %struct.SkyPoint { i32 48024, float 0x3FEE666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 48072, float 1.000000e+00, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 48120, float 0x3FEE666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 48168, float 1.000000e+00, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 48216, float 0x3FEE666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 48324, float 0.000000e+00, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 48372, float 0x3F99999980000000, float -1.000000e+00 }, %struct.SkyPoint { i32 48420, float 0.000000e+00, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 48468, float 0x3FA99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 48516, float 0x3FA99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 48564, float 0x3FB9999980000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 48612, float 0x3FB9999980000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 48660, float 0x3FC3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 48708, float 0x3FC3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 48756, float 0x3FC3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 48804, float 0x3FC99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 48852, float 0x3FC99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 48900, float 0x3FC99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 48948, float 2.500000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 48996, float 2.500000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 49044, float 2.500000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 49092, float 0x3FD3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 49140, float 0x3FD3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 49188, float 0x3FD3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 49236, float 0x3FD6666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 49284, float 0x3FD6666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49332, float 0x3FD6666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 49380, float 0x3FD99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49428, float 0x3FD99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 49476, float 0x3FD99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49524, float 0x3FDCCCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49572, float 0x3FDCCCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 49620, float 0x3FDCCCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49668, float 5.000000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 49716, float 5.000000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 49764, float 5.000000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 49812, float 0x3FE19999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 49860, float 0x3FE19999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 49908, float 0x3FE19999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 49956, float 0x3FE3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 50004, float 0x3FE3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 50052, float 0x3FE3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 50100, float 0x3FE4CCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 50148, float 0x3FE4CCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50196, float 0x3FE4CCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 50244, float 0x3FE6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50292, float 0x3FE6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 50340, float 0x3FE6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50388, float 7.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50436, float 7.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 50484, float 7.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50532, float 0x3FE99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 50580, float 0x3FE99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 50628, float 0x3FE99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 50676, float 0x3FEB333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 50724, float 0x3FE99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 50772, float 0x3FEB333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 50820, float 0x3FEB333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 50868, float 0x3FECCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 50916, float 0x3FEB333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 50964, float 0x3FECCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 51012, float 0x3FEB333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 51060, float 0x3FECCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 51108, float 0x3FECCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 51156, float 0x3FEE666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 51204, float 0x3FECCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 51252, float 0x3FEE666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 51300, float 0x3FECCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 51408, float 0.000000e+00, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 51456, float 0.000000e+00, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 51504, float 0.000000e+00, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 51552, float 0x3FA99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 51600, float 0x3FA99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 51648, float 0x3FB9999980000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 51696, float 0x3FB9999980000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 51744, float 0x3FC3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 51792, float 0x3FC3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 51840, float 0x3FC3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 51888, float 0x3FC99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 51936, float 0x3FC99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 51984, float 0x3FC99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 52032, float 2.500000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 52080, float 2.500000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52128, float 2.500000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 52176, float 0x3FD3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52224, float 0x3FD3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 52272, float 0x3FD3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52320, float 0x3FD6666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52368, float 0x3FD6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52416, float 0x3FD6666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52464, float 0x3FD99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52512, float 0x3FD99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 52560, float 0x3FD99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52608, float 0x3FDCCCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52656, float 0x3FDCCCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 52704, float 0x3FDCCCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52752, float 5.000000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 52800, float 5.000000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 52848, float 5.000000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 52896, float 0x3FE19999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 52944, float 0x3FE19999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 52992, float 0x3FE19999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 53040, float 0x3FE3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 53088, float 0x3FE3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 53136, float 0x3FE3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 53184, float 0x3FE4CCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 53232, float 0x3FE4CCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 53280, float 0x3FE4CCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 53328, float 0x3FE6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 53376, float 0x3FE6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 53424, float 0x3FE6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 53472, float 7.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 53520, float 0x3FE6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 53568, float 7.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 53616, float 7.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 53664, float 0x3FE99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 53712, float 7.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 53760, float 0x3FE99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 53808, float 7.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 53856, float 0x3FE99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 53904, float 0x3FE99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 53952, float 0x3FEB333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 54000, float 0x3FE99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 54048, float 0x3FEB333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 54096, float 0x3FE99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 54144, float 0x3FEB333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 54192, float 0x3FEB333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 54240, float 0x3FECCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 54288, float 0x3FEB333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 54336, float 0x3FECCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 54384, float 0x3FEB333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 54492, float 0.000000e+00, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 54540, float 0.000000e+00, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 54588, float 0.000000e+00, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 54636, float 0x3FA99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 54684, float 0x3FA99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 54732, float 0x3FB9999980000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 54780, float 0x3FB9999980000000, float -7.500000e-01 }, %struct.SkyPoint { i32 54828, float 0x3FC3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 54876, float 0x3FC3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 54924, float 0x3FC3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 54972, float 0x3FC99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 55020, float 0x3FC99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 55068, float 0x3FC99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 55116, float 2.500000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 55164, float 2.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55212, float 2.500000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 55260, float 0x3FD3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55308, float 0x3FD3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 55356, float 0x3FD3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55404, float 0x3FD6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55452, float 0x3FD6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55500, float 0x3FD6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55548, float 0x3FD99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55596, float 0x3FD99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 55644, float 0x3FD99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55692, float 0x3FDCCCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55740, float 0x3FDCCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 55788, float 0x3FDCCCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55836, float 5.000000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 55884, float 5.000000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 55932, float 5.000000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 55980, float 0x3FE19999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 56028, float 0x3FE19999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56076, float 0x3FE19999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 56124, float 0x3FE3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56172, float 0x3FE3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 56220, float 0x3FE3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56268, float 0x3FE4CCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56316, float 0x3FE3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56364, float 0x3FE4CCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56412, float 0x3FE4CCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56460, float 0x3FE6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 56508, float 0x3FE4CCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56556, float 0x3FE6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56604, float 0x3FE4CCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 56652, float 0x3FE6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56700, float 0x3FE6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 56748, float 7.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 56796, float 0x3FE6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 56844, float 7.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 56892, float 0x3FE6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 56940, float 7.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 56988, float 7.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 57036, float 0x3FE99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 57084, float 7.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 57132, float 0x3FE99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 57180, float 7.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 57228, float 0x3FE99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 57276, float 0x3FE99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 57324, float 0x3FEB333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 57372, float 0x3FE99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 57420, float 0x3FEB333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 57468, float 0x3FE99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 57576, float 0.000000e+00, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 57624, float 0.000000e+00, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 57672, float 0.000000e+00, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 57720, float 0x3FA99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 57768, float 0x3FA99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 57816, float 0x3FB9999980000000, float -7.500000e-01 }, %struct.SkyPoint { i32 57864, float 0x3FB9999980000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 57912, float 0x3FC3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 57960, float 0x3FC3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58008, float 0x3FC3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 58056, float 0x3FC99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58104, float 0x3FC99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 58152, float 0x3FC99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58200, float 2.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58248, float 2.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58296, float 2.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58344, float 0x3FD3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58392, float 0x3FD3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 58440, float 0x3FD3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58488, float 0x3FD6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58536, float 0x3FD6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 58584, float 0x3FD6666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58632, float 0x3FD99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 58680, float 0x3FD99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 58728, float 0x3FD99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 58776, float 0x3FDCCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 58824, float 0x3FDCCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 58872, float 0x3FDCCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 58920, float 5.000000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 58968, float 5.000000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 59016, float 5.000000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 59064, float 0x3FE19999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 59112, float 5.000000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59160, float 0x3FE19999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 59208, float 0x3FE19999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59256, float 0x3FE3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 59304, float 0x3FE19999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59352, float 0x3FE3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59400, float 0x3FE19999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59448, float 0x3FE3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59496, float 0x3FE3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59544, float 0x3FE4CCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 59592, float 0x3FE3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59640, float 0x3FE4CCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59688, float 0x3FE3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 59736, float 0x3FE4CCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59784, float 0x3FE4CCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 59832, float 0x3FE6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 59880, float 0x3FE4CCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 59928, float 0x3FE6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 59976, float 0x3FE4CCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60024, float 0x3FE6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 60072, float 0x3FE6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60120, float 7.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 60168, float 0x3FE6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60216, float 7.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60264, float 0x3FE6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 60312, float 7.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60360, float 7.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 60408, float 0x3FE99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 60456, float 7.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 60504, float 0x3FE99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 60552, float 7.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 60660, float 0.000000e+00, float -7.500000e-01 }, %struct.SkyPoint { i32 60708, float 0.000000e+00, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 60756, float 0.000000e+00, float -7.500000e-01 }, %struct.SkyPoint { i32 60804, float 0x3FA99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 60852, float 0x3FA99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 60900, float 0x3FB9999980000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 60948, float 0x3FB9999980000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 60996, float 0x3FC3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 61044, float 0x3FC3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61092, float 0x3FC3333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 61140, float 0x3FC99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61188, float 0x3FC99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 61236, float 0x3FC99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61284, float 2.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61332, float 2.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61380, float 2.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61428, float 0x3FD3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61476, float 0x3FD3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 61524, float 0x3FD3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61572, float 0x3FD6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61620, float 0x3FD6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 61668, float 0x3FD6666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61716, float 0x3FD99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 61764, float 0x3FD99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 61812, float 0x3FD99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 61860, float 0x3FDCCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 61908, float 0x3FD99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 61956, float 0x3FDCCCCCA0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 62004, float 0x3FDCCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 62052, float 5.000000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 62100, float 0x3FDCCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 62148, float 5.000000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 62196, float 0x3FDCCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62244, float 5.000000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 62292, float 5.000000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62340, float 0x3FE19999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 62388, float 5.000000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62436, float 0x3FE19999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62484, float 5.000000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62532, float 0x3FE19999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62580, float 0x3FE19999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62628, float 0x3FE3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 62676, float 0x3FE19999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62724, float 0x3FE3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62772, float 0x3FE19999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 62820, float 0x3FE3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62868, float 0x3FE3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 62916, float 0x3FE4CCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 62964, float 0x3FE3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 63012, float 0x3FE4CCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 63060, float 0x3FE3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 63108, float 0x3FE4CCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 63156, float 0x3FE4CCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 63204, float 0x3FE6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 63252, float 0x3FE4CCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 63300, float 0x3FE6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 63348, float 0x3FE4CCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 63396, float 0x3FE6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 63444, float 0x3FE6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 63492, float 7.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 63540, float 0x3FE6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 63588, float 7.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 63636, float 0x3FE6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 63744, float 0.000000e+00, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 63792, float 0.000000e+00, float -7.500000e-01 }, %struct.SkyPoint { i32 63840, float 0.000000e+00, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 63888, float 0x3FA99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 63936, float 0x3FA99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 63984, float 0x3FB9999980000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 64032, float 0x3FB9999980000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 64080, float 0x3FC3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 64128, float 0x3FC3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64176, float 0x3FC3333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 64224, float 0x3FC99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64272, float 0x3FC99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 64320, float 0x3FC99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64368, float 2.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64416, float 2.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 64464, float 2.500000e-01, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64512, float 0x3FD3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 64560, float 0x3FD3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 64608, float 0x3FD3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 64656, float 0x3FD6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 64704, float 0x3FD3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 64752, float 0x3FD6666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 64800, float 0x3FD6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 64848, float 0x3FD99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 64896, float 0x3FD6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 64944, float 0x3FD99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 64992, float 0x3FD6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65040, float 0x3FD99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 65088, float 0x3FD99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65136, float 0x3FDCCCCCA0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 65184, float 0x3FD99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65232, float 0x3FDCCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65280, float 0x3FD99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65328, float 0x3FDCCCCCA0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65376, float 0x3FDCCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65424, float 5.000000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 65472, float 0x3FDCCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65520, float 5.000000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65568, float 0x3FDCCCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 65616, float 5.000000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65664, float 5.000000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 65712, float 0x3FE19999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 65760, float 5.000000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 65808, float 0x3FE19999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 65856, float 5.000000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 65904, float 0x3FE19999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 65952, float 0x3FE19999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 66000, float 0x3FE3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 66048, float 0x3FE19999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 66096, float 0x3FE3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 66144, float 0x3FE19999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66192, float 0x3FE3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 66240, float 0x3FE3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66288, float 0x3FE4CCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 66336, float 0x3FE3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66384, float 0x3FE4CCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66432, float 0x3FE3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 66480, float 0x3FE4CCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66528, float 0x3FE4CCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 66576, float 0x3FE6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 66624, float 0x3FE4CCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 66672, float 0x3FE6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 66720, float 0x3FE4CCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 66828, float 0.000000e+00, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 66876, float 0.000000e+00, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 66924, float 0.000000e+00, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 66972, float 0x3FA99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 67020, float 0x3FA99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 67068, float 0x3FB9999980000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 67116, float 0x3FB9999980000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 67164, float 0x3FC3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 67212, float 0x3FC3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 67260, float 0x3FC3333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 67308, float 0x3FC99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 67356, float 0x3FC99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 67404, float 0x3FC99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 67452, float 2.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 67500, float 0x3FC99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67548, float 2.500000e-01, float -5.000000e-01 }, %struct.SkyPoint { i32 67596, float 2.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67644, float 0x3FD3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 67692, float 2.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67740, float 0x3FD3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67788, float 2.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 67836, float 0x3FD3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67884, float 0x3FD3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 67932, float 0x3FD6666640000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 67980, float 0x3FD3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 68028, float 0x3FD6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 68076, float 0x3FD3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68124, float 0x3FD6666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 68172, float 0x3FD6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68220, float 0x3FD99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 68268, float 0x3FD6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68316, float 0x3FD99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68364, float 0x3FD6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68412, float 0x3FD99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68460, float 0x3FD99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68508, float 0x3FDCCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 68556, float 0x3FD99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68604, float 0x3FDCCCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68652, float 0x3FD99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 68700, float 0x3FDCCCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68748, float 0x3FDCCCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 68796, float 5.000000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 68844, float 0x3FDCCCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 68892, float 5.000000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 68940, float 0x3FDCCCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 68988, float 5.000000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 69036, float 5.000000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 69084, float 0x3FE19999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 69132, float 5.000000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 69180, float 0x3FE19999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 69228, float 5.000000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69276, float 0x3FE19999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 69324, float 0x3FE19999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69372, float 0x3FE3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 69420, float 0x3FE19999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69468, float 0x3FE3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69516, float 0x3FE19999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 69564, float 0x3FE3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69612, float 0x3FE3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 69660, float 0x3FE4CCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 69708, float 0x3FE3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 69756, float 0x3FE4CCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 69804, float 0x3FE3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 69912, float 0.000000e+00, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 69960, float 0.000000e+00, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 70008, float 0.000000e+00, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 70056, float 0x3FA99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 70104, float 0x3FA99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 70152, float 0x3FB9999980000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 70200, float 0x3FB9999980000000, float -5.000000e-01 }, %struct.SkyPoint { i32 70248, float 0x3FC3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 70296, float 0x3FB9999980000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70344, float 0x3FC3333340000000, float -5.000000e-01 }, %struct.SkyPoint { i32 70392, float 0x3FC3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70440, float 0x3FC99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 70488, float 0x3FC3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70536, float 0x3FC99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70584, float 0x3FC3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 70632, float 0x3FC99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70680, float 0x3FC99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 70728, float 2.500000e-01, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 70776, float 0x3FC99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 70824, float 2.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 70872, float 0x3FC99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 70920, float 2.500000e-01, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 70968, float 2.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 71016, float 0x3FD3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 71064, float 2.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 71112, float 0x3FD3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 71160, float 2.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71208, float 0x3FD3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 71256, float 0x3FD3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71304, float 0x3FD6666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 71352, float 0x3FD3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71400, float 0x3FD6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71448, float 0x3FD3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71496, float 0x3FD6666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71544, float 0x3FD6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71592, float 0x3FD99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 71640, float 0x3FD6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71688, float 0x3FD99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71736, float 0x3FD6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 71784, float 0x3FD99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71832, float 0x3FD99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 71880, float 0x3FDCCCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 71928, float 0x3FD99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 71976, float 0x3FDCCCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 72024, float 0x3FD99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72072, float 0x3FDCCCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 72120, float 0x3FDCCCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72168, float 5.000000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 72216, float 0x3FDCCCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72264, float 5.000000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72312, float 0x3FDCCCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 72360, float 5.000000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72408, float 5.000000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 72456, float 0x3FE19999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 72504, float 5.000000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 72552, float 0x3FE19999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 72600, float 5.000000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 72648, float 0x3FE19999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 72696, float 0x3FE0CCCCA0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 72804, float 0.000000e+00, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 72852, float 0.000000e+00, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 72900, float 0.000000e+00, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 72948, float 0x3FA99999A0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 72996, float 0x3FA99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 73044, float 0x3FB9999980000000, float -5.000000e-01 }, %struct.SkyPoint { i32 73092, float 0x3FA99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 73140, float 0x3FB9999980000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 73188, float 0x3FA99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73236, float 0x3FB9999980000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 73284, float 0x3FB9999980000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73332, float 0x3FC3333340000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 73380, float 0x3FB9999980000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73428, float 0x3FC3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73476, float 0x3FB9999980000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73524, float 0x3FC3333340000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73572, float 0x3FC3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73620, float 0x3FC99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 73668, float 0x3FC3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73716, float 0x3FC99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73764, float 0x3FC3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 73812, float 0x3FC99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73860, float 0x3FC99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 73908, float 2.500000e-01, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 73956, float 0x3FC99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 74004, float 2.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 74052, float 0x3FC99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 74100, float 2.500000e-01, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 74148, float 2.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 74196, float 0x3FD3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 74244, float 2.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 74292, float 0x3FD3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 74340, float 2.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74388, float 0x3FD3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 74436, float 0x3FD3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74484, float 0x3FD6666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 74532, float 0x3FD3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74580, float 0x3FD6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74628, float 0x3FD3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 74676, float 0x3FD6666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74724, float 0x3FD6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 74772, float 0x3FD99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 74820, float 0x3FD6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 74868, float 0x3FD99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 74916, float 0x3FD6666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 74964, float 0x3FD99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 75012, float 0x3FD99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 75060, float 0x3FDCCCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 75108, float 0x3FD99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 75156, float 0x3FDCCCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 75204, float 0x3FD99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 75252, float 0x3FDCCCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 75300, float 0x3FDB333340000000, float 0.000000e+00 }, %struct.SkyPoint { i32 75408, float 0.000000e+00, float -5.000000e-01 }, %struct.SkyPoint { i32 75456, float 0.000000e+00, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 75504, float 0.000000e+00, float -5.000000e-01 }, %struct.SkyPoint { i32 75552, float 0x3FA99999A0000000, float -5.000000e-01 }, %struct.SkyPoint { i32 75600, float 0.000000e+00, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 75648, float 0x3FA99999A0000000, float 0xBFDCCCCCA0000000 }, %struct.SkyPoint { i32 75696, float 0.000000e+00, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 75744, float 0x3FA99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 75792, float 0.000000e+00, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 75840, float 0x3FA99999A0000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 75888, float 0x3FA99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 75936, float 0x3FB9999980000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 75984, float 0x3FA99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 76032, float 0x3FB9999980000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 76080, float 0x3FA99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76128, float 0x3FB9999980000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 76176, float 0x3FB9999980000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76224, float 0x3FC3333340000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 76272, float 0x3FB9999980000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76320, float 0x3FC3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76368, float 0x3FB9999980000000, float -2.500000e-01 }, %struct.SkyPoint { i32 76416, float 0x3FC3333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76464, float 0x3FC3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 76512, float 0x3FC99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 76560, float 0x3FC3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 76608, float 0x3FC99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 76656, float 0x3FC3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 76704, float 0x3FC99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 76752, float 0x3FC99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 76800, float 2.500000e-01, float -2.500000e-01 }, %struct.SkyPoint { i32 76848, float 0x3FC99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 76896, float 2.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 76944, float 0x3FC99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 76992, float 2.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 77040, float 2.500000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 77088, float 0x3FD3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 77136, float 2.500000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 77184, float 0x3FD3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 77232, float 2.500000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 77280, float 0x3FD3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 77328, float 0x3FD3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 77376, float 0x3FD6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 77424, float 0x3FD3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 77472, float 0x3FD6666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 77520, float 0x3FD3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 77568, float 0x3FD6666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 77616, float 0x3FD4CCCCA0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 77724, float 0x3FEF333340000000, float -1.000000e+00 }, %struct.SkyPoint { i32 77772, float 1.000000e+00, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 77820, float 0x3FEE666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 77868, float 1.000000e+00, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 77916, float 0x3FEE666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 77964, float 1.000000e+00, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 78012, float 0x3FEE666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 78060, float 1.000000e+00, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 78108, float 0x3FEE666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 78156, float 1.000000e+00, float -7.500000e-01 }, %struct.SkyPoint { i32 78204, float 0x3FEE666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 78252, float 1.000000e+00, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 78300, float 0x3FEE666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 78348, float 1.000000e+00, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 78396, float 0x3FEE666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 78444, float 1.000000e+00, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 78492, float 0x3FEE666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 78540, float 1.000000e+00, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78588, float 0x3FEE666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78636, float 1.000000e+00, float -5.000000e-01 }, %struct.SkyPoint { i32 78684, float 0x3FEE666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78732, float 0x3FEE666640000000, float -5.000000e-01 }, %struct.SkyPoint { i32 78780, float 0x3FEE666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78828, float 0x3FECCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78876, float 0x3FEE666640000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 78924, float 0x3FECCCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 78972, float 0x3FEE666640000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 79020, float 0x3FECCCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 79068, float 0x3FEE666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 79116, float 0x3FECCCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 79164, float 0x3FEE666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 79212, float 0x3FECCCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 79260, float 0x3FEE666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 79308, float 0x3FECCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 79356, float 0x3FEE666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 79404, float 0x3FECCCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 79452, float 0x3FEE666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 79500, float 0x3FECCCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 79548, float 0x3FEE666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 79596, float 0x3FECCCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 79644, float 0x3FEE666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 79692, float 0x3FED9999A0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 79800, float 8.750000e-01, float -1.000000e+00 }, %struct.SkyPoint { i32 79848, float 0x3FECCCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 79896, float 0x3FEB333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 79944, float 0x3FECCCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 79992, float 0x3FEB333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 80040, float 0x3FECCCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 80088, float 0x3FEB333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 80136, float 0x3FECCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 80184, float 0x3FEB333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 80232, float 0x3FECCCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 80280, float 0x3FEB333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 80328, float 0x3FECCCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 80376, float 0x3FEB333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 80424, float 0x3FECCCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 80472, float 0x3FEB333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 80520, float 0x3FECCCCCA0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80568, float 0x3FEB333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80616, float 0x3FECCCCCA0000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 80664, float 0x3FEB333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80712, float 0x3FEB333340000000, float 0xBFE19999A0000000 }, %struct.SkyPoint { i32 80760, float 0x3FEB333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80808, float 0x3FE99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80856, float 0x3FEB333340000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 80904, float 0x3FE99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 80952, float 0x3FEB333340000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 81000, float 0x3FE99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 81048, float 0x3FEB333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 81096, float 0x3FE99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 81144, float 0x3FEB333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 81192, float 0x3FE99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 81240, float 0x3FEB333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 81288, float 0x3FE99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 81336, float 0x3FEB333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 81384, float 0x3FE99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 81432, float 0x3FEB333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 81480, float 0x3FE99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 81528, float 0x3FEB333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 81576, float 0x3FEA666640000000, float -1.000000e+00 }, %struct.SkyPoint { i32 81684, float 0x3FE8CCCCA0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 81732, float 0x3FE99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 81780, float 7.500000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 81828, float 0x3FE99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 81876, float 7.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 81924, float 0x3FE99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 81972, float 7.500000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 82020, float 0x3FE99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 82068, float 7.500000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 82116, float 0x3FE99999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 82164, float 7.500000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 82212, float 0x3FE99999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 82260, float 7.500000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 82308, float 0x3FE99999A0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82356, float 7.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82404, float 0x3FE99999A0000000, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 82452, float 7.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82500, float 7.500000e-01, float 0xBFE3333340000000 }, %struct.SkyPoint { i32 82548, float 7.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82596, float 0x3FE6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82644, float 7.500000e-01, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 82692, float 0x3FE6666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 82740, float 7.500000e-01, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 82788, float 0x3FE6666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 82836, float 7.500000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 82884, float 0x3FE6666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 82932, float 7.500000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 82980, float 0x3FE6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 83028, float 7.500000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 83076, float 0x3FE6666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 83124, float 7.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 83172, float 0x3FE6666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 83220, float 7.500000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 83268, float 0x3FE7333340000000, float -1.000000e+00 }, %struct.SkyPoint { i32 83376, float 0.000000e+00, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 83424, float 0x3FA99999A0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 83472, float 0.000000e+00, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 83520, float 0x3FA99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 83568, float 0.000000e+00, float -2.500000e-01 }, %struct.SkyPoint { i32 83616, float 0x3FA99999A0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 83664, float 0x3FA99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 83712, float 0x3FB9999980000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 83760, float 0x3FA99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 83808, float 0x3FB9999980000000, float -2.500000e-01 }, %struct.SkyPoint { i32 83856, float 0x3FA99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 83904, float 0x3FB9999980000000, float -2.500000e-01 }, %struct.SkyPoint { i32 83952, float 0x3FB9999980000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 84000, float 0x3FC3333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 84048, float 0x3FB9999980000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 84096, float 0x3FC3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 84144, float 0x3FB9999980000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84192, float 0x3FC3333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 84240, float 0x3FC3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84288, float 0x3FC99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 84336, float 0x3FC3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84384, float 0x3FC99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84432, float 0x3FC3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 84480, float 0x3FC99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84528, float 0x3FC99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 84576, float 2.500000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 84624, float 0x3FC99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 84672, float 2.500000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 84720, float 0x3FC99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 84768, float 2.500000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 84816, float 0x3FCCCCCCA0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 84924, float 0x3FE59999A0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 84972, float 0x3FE6666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 85020, float 0x3FE4CCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 85068, float 0x3FE6666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 85116, float 0x3FE4CCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 85164, float 0x3FE6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 85212, float 0x3FE4CCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 85260, float 0x3FE6666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 85308, float 0x3FE4CCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 85356, float 0x3FE6666640000000, float -7.500000e-01 }, %struct.SkyPoint { i32 85404, float 0x3FE4CCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 85452, float 0x3FE6666640000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85500, float 0x3FE4CCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85548, float 0x3FE6666640000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 85596, float 0x3FE4CCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85644, float 0x3FE4CCCCA0000000, float 0xBFE4CCCCA0000000 }, %struct.SkyPoint { i32 85692, float 0x3FE4CCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85740, float 0x3FE3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85788, float 0x3FE4CCCCA0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 85836, float 0x3FE3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 85884, float 0x3FE4CCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 85932, float 0x3FE3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 85980, float 0x3FE4CCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 86028, float 0x3FE3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 86076, float 0x3FE4CCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 86124, float 0x3FE3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 86172, float 0x3FE4CCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 86220, float 0x3FE3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 86268, float 0x3FE4CCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 86316, float 6.250000e-01, float -1.000000e+00 }, %struct.SkyPoint { i32 86424, float 0x3FE2666640000000, float -1.000000e+00 }, %struct.SkyPoint { i32 86472, float 0x3FE3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 86520, float 0x3FE19999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 86568, float 0x3FE3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 86616, float 0x3FE19999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 86664, float 0x3FE3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 86712, float 0x3FE19999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 86760, float 0x3FE3333340000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 86808, float 0x3FE19999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 86856, float 0x3FE3333340000000, float -7.500000e-01 }, %struct.SkyPoint { i32 86904, float 0x3FE19999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 86952, float 0x3FE3333340000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 87000, float 0x3FE19999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 87048, float 0x3FE19999A0000000, float 0xBFE6666640000000 }, %struct.SkyPoint { i32 87096, float 0x3FE19999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 87144, float 5.000000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 87192, float 0x3FE19999A0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 87240, float 5.000000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 87288, float 0x3FE19999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 87336, float 5.000000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 87384, float 0x3FE19999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 87432, float 5.000000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 87480, float 0x3FE19999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 87528, float 5.000000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 87576, float 0x3FE19999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 87624, float 0x3FE0CCCCA0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 87732, float 0x3FDE666640000000, float -1.000000e+00 }, %struct.SkyPoint { i32 87780, float 5.000000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 87828, float 0x3FDCCCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 87876, float 5.000000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 87924, float 0x3FDCCCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 87972, float 5.000000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 88020, float 0x3FDCCCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 88068, float 5.000000e-01, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88116, float 0x3FDCCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88164, float 5.000000e-01, float -7.500000e-01 }, %struct.SkyPoint { i32 88212, float 0x3FDCCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88260, float 0x3FDCCCCCA0000000, float -7.500000e-01 }, %struct.SkyPoint { i32 88308, float 0x3FDCCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88356, float 0x3FD99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88404, float 0x3FDCCCCCA0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 88452, float 0x3FD99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 88500, float 0x3FDCCCCCA0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 88548, float 0x3FD99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 88596, float 0x3FDCCCCCA0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 88644, float 0x3FD99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 88692, float 0x3FDCCCCCA0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 88740, float 0x3FDB333340000000, float -1.000000e+00 }, %struct.SkyPoint { i32 88848, float 0.000000e+00, float -2.500000e-01 }, %struct.SkyPoint { i32 88896, float 0x3FA99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 88944, float 0.000000e+00, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 88992, float 0x3FA99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 89040, float 0.000000e+00, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89088, float 0x3FA99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 89136, float 0x3FA99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89184, float 0x3FB9999980000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 89232, float 0x3FA99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89280, float 0x3FB9999980000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89328, float 0x3FA99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 89376, float 0x3FB9999980000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89424, float 0x3FB9999980000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 89472, float 0x3FC3333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 89520, float 0x3FB9999980000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 89568, float 0x3FC3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 89616, float 0x3FB9999980000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 89664, float 0x3FC3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 89712, float 1.250000e-01, float 0.000000e+00 }, %struct.SkyPoint { i32 89820, float 3.750000e-01, float -1.000000e+00 }, %struct.SkyPoint { i32 89868, float 0x3FD99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 89916, float 0x3FD6666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 89964, float 0x3FD99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 90012, float 0x3FD6666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 90060, float 0x3FD99999A0000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90108, float 0x3FD6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90156, float 0x3FD99999A0000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 90204, float 0x3FD6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90252, float 0x3FD6666640000000, float 0xBFE99999A0000000 }, %struct.SkyPoint { i32 90300, float 0x3FD6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90348, float 0x3FD3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90396, float 0x3FD6666640000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 90444, float 0x3FD3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 90492, float 0x3FD6666640000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 90540, float 0x3FD3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 90588, float 0x3FD6666640000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 90636, float 0x3FD4CCCCA0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 90744, float 1.000000e+00, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 90792, float 0x3FEE666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 90840, float 1.000000e+00, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 90888, float 0x3FEE666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 90936, float 1.000000e+00, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 90984, float 0x3FEE666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 91032, float 1.000000e+00, float -2.500000e-01 }, %struct.SkyPoint { i32 91080, float 0x3FEE666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 91128, float 1.000000e+00, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 91176, float 0x3FEE666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 91224, float 1.000000e+00, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 91272, float 0x3FEE666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 91320, float 1.000000e+00, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 91368, float 0x3FEE666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 91416, float 1.000000e+00, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 91464, float 0x3FEF333340000000, float 0.000000e+00 }, %struct.SkyPoint { i32 91572, float 0x3FEE666640000000, float 0xBFD99999A0000000 }, %struct.SkyPoint { i32 91620, float 0x3FECCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 91668, float 0x3FEE666640000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 91716, float 0x3FECCCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 91764, float 0x3FEE666640000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 91812, float 0x3FECCCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 91860, float 0x3FEE666640000000, float -2.500000e-01 }, %struct.SkyPoint { i32 91908, float 0x3FECCCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 91956, float 0x3FEE666640000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 92004, float 0x3FECCCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 92052, float 0x3FEE666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 92100, float 0x3FECCCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 92148, float 0x3FEE666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 92196, float 0x3FECCCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 92244, float 0x3FEE666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 92292, float 0x3FED9999A0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 92400, float 0x3FD19999A0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 92448, float 0x3FD3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 92496, float 2.500000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 92544, float 0x3FD3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92592, float 2.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92640, float 0x3FD3333340000000, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 92688, float 2.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92736, float 2.500000e-01, float 0xBFEB333340000000 }, %struct.SkyPoint { i32 92784, float 2.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92832, float 0x3FC99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92880, float 2.500000e-01, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 92928, float 0x3FC99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 92976, float 2.500000e-01, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 93024, float 0x3FCCCCCCA0000000, float -1.000000e+00 }, %struct.SkyPoint { i32 93132, float 0x3FECCCCCA0000000, float 0xBFD6666640000000 }, %struct.SkyPoint { i32 93180, float 0x3FEB333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 93228, float 0x3FECCCCCA0000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 93276, float 0x3FEB333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 93324, float 0x3FECCCCCA0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 93372, float 0x3FEB333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 93420, float 0x3FECCCCCA0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 93468, float 0x3FEB333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 93516, float 0x3FECCCCCA0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 93564, float 0x3FEB333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 93612, float 0x3FECCCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 93660, float 0x3FEB333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 93708, float 0x3FECCCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 93756, float 8.750000e-01, float 0.000000e+00 }, %struct.SkyPoint { i32 93864, float 0x3FEB333340000000, float 0xBFD3333340000000 }, %struct.SkyPoint { i32 93912, float 0x3FE99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 93960, float 0x3FEB333340000000, float -2.500000e-01 }, %struct.SkyPoint { i32 94008, float 0x3FE99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 94056, float 0x3FEB333340000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 94104, float 0x3FE99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 94152, float 0x3FEB333340000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 94200, float 0x3FE99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 94248, float 0x3FEB333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 94296, float 0x3FE99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 94344, float 0x3FEB333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 94392, float 0x3FEA666640000000, float 0.000000e+00 }, %struct.SkyPoint { i32 94500, float 0x3FE99999A0000000, float -2.500000e-01 }, %struct.SkyPoint { i32 94548, float 7.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 94596, float 0x3FE99999A0000000, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 94644, float 7.500000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 94692, float 0x3FE99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 94740, float 7.500000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 94788, float 0x3FE99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 94836, float 7.500000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 94884, float 0x3FE99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 94932, float 0x3FE8CCCCA0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 95040, float 0x3FC6666640000000, float -1.000000e+00 }, %struct.SkyPoint { i32 95088, float 0x3FC99999A0000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 95136, float 0x3FC3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 95184, float 0x3FC99999A0000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 95232, float 0x3FC3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 95280, float 0x3FC3333340000000, float 0xBFECCCCCA0000000 }, %struct.SkyPoint { i32 95328, float 0x3FC3333340000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 95376, float 0x3FB9999980000000, float 0xBFEE666640000000 }, %struct.SkyPoint { i32 95424, float 1.250000e-01, float -1.000000e+00 }, %struct.SkyPoint { i32 95532, float 7.500000e-01, float 0xBFC99999A0000000 }, %struct.SkyPoint { i32 95580, float 0x3FE6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 95628, float 7.500000e-01, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 95676, float 0x3FE6666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 95724, float 7.500000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 95772, float 0x3FE6666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 95820, float 7.500000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 95868, float 0x3FE7333340000000, float 0.000000e+00 }, %struct.SkyPoint { i32 95976, float 0.000000e+00, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 96024, float 0x3FA99999A0000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 96072, float 0.000000e+00, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96120, float 0x3FA99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96168, float 0.000000e+00, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96216, float 0x3FA99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96264, float 0x3F99999980000000, float 0.000000e+00 }, %struct.SkyPoint { i32 96372, float 0x3FE6666640000000, float 0xBFC3333340000000 }, %struct.SkyPoint { i32 96420, float 0x3FE4CCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96468, float 0x3FE6666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96516, float 0x3FE4CCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96564, float 0x3FE6666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96612, float 0x3FE59999A0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 96720, float 0x3FE19999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96768, float 0x3FE3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 96816, float 0x3FE19999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96864, float 0x3FE3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 96912, float 0x3FE2666640000000, float 0.000000e+00 }, %struct.SkyPoint { i32 97020, float 0x3FDCCCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97068, float 5.000000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97116, float 0x3FDCCCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97164, float 5.000000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97212, float 0x3FDE666640000000, float 0.000000e+00 }, %struct.SkyPoint { i32 97320, float 0x3FD6666640000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97368, float 0x3FD99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97416, float 0x3FD6666640000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97464, float 0x3FD99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97512, float 3.750000e-01, float 0.000000e+00 }, %struct.SkyPoint { i32 97620, float 2.500000e-01, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97668, float 0x3FD3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97716, float 2.500000e-01, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97764, float 0x3FD3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 97812, float 0x3FD19999A0000000, float 0.000000e+00 }, %struct.SkyPoint { i32 97920, float 0x3FC3333340000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 97968, float 0x3FC99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 98016, float 0x3FC3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98064, float 0x3FC99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98112, float 0x3FC6666640000000, float 0.000000e+00 }, %struct.SkyPoint { i32 98220, float 0x3FA99999A0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 98268, float 0x3FB9999980000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 98316, float 0x3FA99999A0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98364, float 0x3FB9999980000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98412, float 0x3FB3333340000000, float 0.000000e+00 }, %struct.SkyPoint { i32 98520, float 0x3FE4CCCCA0000000, float 0xBFB9999980000000 }, %struct.SkyPoint { i32 98568, float 0x3FE3333340000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98616, float 0x3FE4CCCCA0000000, float 0xBFA99999A0000000 }, %struct.SkyPoint { i32 98664, float 6.250000e-01, float 0.000000e+00 }], align 16, !dbg !362
@facets = internal unnamed_addr constant [24 x %struct.StarFacet] [%struct.StarFacet { i32 489544, i32 1, [12 x float] [float 0.000000e+00, float 0xC03A93E200000000, float 0xC029A2DC40000000, float 0x3FCCF29320000000, float 0xC03A6F5A80000000, float 0xC029A2DC40000000, float 0xBFD30A3780000000, float 0xC03A9B76E0000000, float 0xC029A2DC40000000, float 0xBFC3D0B720000000, float 0xC03AD55C00000000, float 0xC029A2DC40000000] }, %struct.StarFacet { i32 540248, i32 52, [12 x float] [float 0xC01D7B25C0000000, float 0xC03B09ACC0000000, float 0xC0106EE420000000, float 0xC01C8AEE80000000, float 0xC03AE3C8A0000000, float 0xC0106EE420000000, float 0xC01EB72540000000, float 0xC03B118A00000000, float 0xC0106EE420000000, float 0xC01E1F94C0000000, float 0xC03B4D97C0000000, float 0xC0106EE420000000] }, %struct.StarFacet { i32 610256, i32 81, [12 x float] [float 0xC01E1B6180000000, float 0xC02ADB0240000000, float 0xC01C57BF80000000, float 0xC01D2BB140000000, float 0xC02A8F64A0000000, float 0xC01C57BF80000000, float 0xC01F56AF60000000, float 0xC02AEAB3E0000000, float 0xC01C57BF80000000, float 0xC01EBF7400000000, float 0xC02B628C00000000, float 0xC01C57BF80000000] }, %struct.StarFacet { i32 610492, i32 34, [12 x float] [float 0xC0325735C0000000, float 0x3FF646FA00000000, float 0xC01D614CA0000000, float 0xC0321E54A0000000, float 0x3FF8853000000000, float 0xC01D614CA0000000, float 0xC032A208A0000000, float 0x3FF5CFCCE0000000, float 0xC01D614CA0000000, float 0xC0327E2540000000, float 0x3FF241BAE0000000, float 0xC01D614CA0000000] }, %struct.StarFacet { i32 644336, i32 74, [12 x float] [float 0xBFFC0507E0000000, float 0x40163693C0000000, float 0xC02034BA40000000, float 0xBFF8A44680000000, float 0x4016BEFB80000000, float 0xC02034BA40000000, float 0xC0003B4C60000000, float 0x40161A4440000000, float 0xC02034BA40000000, float 0xBFFE54FA20000000, float 0x40154213E0000000, float 0xC02034BA40000000] }, %struct.StarFacet { i32 644572, i32 53, [12 x float] [float 0x402B77E940000000, float 0x3FF57E2D80000000, float 0xC015B924A0000000, float 0x402BDEB1E0000000, float 0x3FF784FD80000000, float 0xC015B924A0000000, float 0x402AF0B3A0000000, float 0x3FF5127FE0000000, float 0xC015B924A0000000, float 0x402B318DA0000000, float 0x3FF1DC3AE0000000, float 0xC015B924A0000000] }, %struct.StarFacet { i32 690336, i32 26, [12 x float] [float 0x40368123E0000000, float 0xC0238A6500000000, float 0x400ABC8640000000, float 0x4036B33760000000, float 0xC0234B33E0000000, float 0x400ABC8640000000, float 0x40363F4400000000, float 0xC023978280000000, float 0x400ABC8640000000, float 0x40365EDC80000000, float 0xC023FBA9A0000000, float 0x400ABC8640000000] }, %struct.StarFacet { i32 737056, i32 1, [12 x float] [float 0x402B9C71E0000000, float 0xC034EA11E0000000, float 0x4022895F60000000, float 0x402BFE4F40000000, float 0xC034CB3220000000, float 0x4022895F60000000, float 0x402B1BB4A0000000, float 0xC034F07A40000000, float 0x4022895F60000000, float 0x402B597440000000, float 0xC035216900000000, float 0x4022895F60000000] }, %struct.StarFacet { i32 737292, i32 87, [12 x float] [float 0x4014F9D700000000, float 0xC0404AA8C0000000, float 0x4025A40B60000000, float 0x4015B90780000000, float 0xC0403B9480000000, float 0x4025A40B60000000, float 0x4013FE5580000000, float 0xC0404DC9E0000000, float 0x4025A40B60000000, float 0x401476F740000000, float 0xC04065B000000000, float 0x4025A40B60000000] }, %struct.StarFacet { i32 797248, i32 52, [12 x float] [float 0xC022821C00000000, float 0xC03E4D9500000000, float 0x40218AB680000000, float 0xC022253CE0000000, float 0xC03E304880000000, float 0x40218AB680000000, float 0xC022FC4780000000, float 0xC03E53A9A0000000, float 0x40218AB680000000, float 0xC022C1AEA0000000, float 0xC03E821940000000, float 0x40218AB680000000] }, %struct.StarFacet { i32 797484, i32 84, [12 x float] [float 0xC01B0FAA40000000, float 0xC033546980000000, float 0x40164D5720000000, float 0xC01A5C01E0000000, float 0xC0333812C0000000, float 0x40164D5720000000, float 0xC01BFC0000000000, float 0xC0335A4B40000000, float 0x40164D5720000000, float 0xC01B8AA500000000, float 0xC033873540000000, float 0x40164D5720000000] }, %struct.StarFacet { i32 848928, i32 24, [12 x float] [float 0x4015611200000000, float 0xC0234A14E0000000, float 0x40030CE8A0000000, float 0x40160F5AC0000000, float 0xC023131960000000, float 0x40030CE8A0000000, float 0x40147BCDE0000000, float 0xC023557E20000000, float 0x40030CE8A0000000, float 0x4014E9C4E0000000, float 0xC023ACA280000000, float 0x40030CE8A0000000] }, %struct.StarFacet { i32 878624, i32 47, [12 x float] [float 0x40277BC720000000, float 0xC01B89D220000000, float 0xBFD6A0CBA0000000, float 0x4027D04200000000, float 0xC01B1F3720000000, float 0xBFD6A0CBA0000000, float 0x40270CA5A0000000, float 0xC01B9FF240000000, float 0xBFD6A0CBA0000000, float 0x402741F320000000, float 0xC01C48E7E0000000, float 0xBFD6A0CBA0000000] }, %struct.StarFacet { i32 878860, i32 0, [12 x float] [float 0x4021B41300000000, float 0xBFBC0A1E60000000, float 0xC004AA1C60000000, float 0x402205E440000000, float 0xBF81D31680000000, float 0xC004AA1C60000000, float 0x4021487200000000, float 0xBFC0B2C400000000, float 0xC004AA1C60000000, float 0x40217C1180000000, float 0xBFD2938A20000000, float 0xC004AA1C60000000] }, %struct.StarFacet { i32 898128, i32 16, [12 x float] [float 0x3FFF791960000000, float 0x3FFCF685C0000000, float 0xC003EE4520000000, float 0x4000FA1AA0000000, float 0x3FFE873F20000000, float 0xC003EE4520000000, float 0x3FFC35A0C0000000, float 0x3FFCA35A80000000, float 0xC003EE4520000000, float 0x3FFDC65A20000000, float 0x3FFA283E80000000, float 0xC003EE4520000000] }, %struct.StarFacet { i32 898364, i32 58, [12 x float] [float 0xC00C32C940000000, float 0x401B0E4D80000000, float 0xBFFA2BB280000000, float 0xC00AFE6840000000, float 0x401B6F96C0000000, float 0xBFFA2BB280000000, float 0xC00DC873A0000000, float 0x401AFA1C80000000, float 0xBFFA2BB280000000, float 0xC00D05E100000000, float 0x401A5FEC00000000, float 0xBFFA2BB280000000] }, %struct.StarFacet { i32 928992, i32 0, [12 x float] [float 0xC02436C080000000, float 0x4021C90F20000000, float 0x3FD0066C20000000, float 0xC023EB8FE0000000, float 0x4021F88020000000, float 0x3FD0066C20000000, float 0xC02499A9A0000000, float 0x4021BF3680000000, float 0x3FD0066C20000000, float 0xC0246A38A0000000, float 0x40217405E0000000, float 0x3FD0066C20000000] }, %struct.StarFacet { i32 955840, i32 90, [12 x float] [float 0xC021A598C0000000, float 0x402D04CF40000000, float 0x3FBAB0B460000000, float 0xC0215C4E80000000, float 0x402D330D60000000, float 0x3FBAB0B460000000, float 0xC022060200000000, float 0x402CFB3660000000, float 0x3FBAB0B460000000, float 0xC021D7C400000000, float 0x402CB1EC20000000, float 0x3FBAB0B460000000] }, %struct.StarFacet { i32 956076, i32 2, [12 x float] [float 0xC0087DA8C0000000, float 0x40309BE3E0000000, float 0xBFF87A4740000000, float 0xC007601600000000, float 0x4030B269C0000000, float 0xBFF87A4740000000, float 0xC009F552C0000000, float 0x4030973740000000, float 0xBFF87A4740000000, float 0xC009412400000000, float 0x40307384E0000000, float 0xBFF87A4740000000] }, %struct.StarFacet { i32 989536, i32 95, [12 x float] [float 0x400D9B1C00000000, float 0x40313C37A0000000, float 0xC00A0F8720000000, float 0x400EB074A0000000, float 0x4031521760000000, float 0xC00A0F8720000000, float 0x400C2E4460000000, float 0x403137AD60000000, float 0xC00A0F8720000000, float 0x400CDD4260000000, float 0x4031150240000000, float 0xC00A0F8720000000] }, %struct.StarFacet { i32 1023952, i32 23, [12 x float] [float 0x401BAD29A0000000, float 0x402608D7C0000000, float 0xC00F8CD340000000, float 0x401C3394A0000000, float 0x4026333FA0000000, float 0xC00F8CD340000000, float 0x401AFC56C0000000, float 0x4026000AA0000000, float 0xC00F8CD340000000, float 0x401B512660000000, float 0x4025BCD520000000, float 0xC00F8CD340000000] }, %struct.StarFacet { i32 1024188, i32 13, [12 x float] [float 0x400FB0D500000000, float 0x4017271F80000000, float 0xBFF9F6DD20000000, float 0x40105AB480000000, float 0x4017795440000000, float 0xBFF9F6DD20000000, float 0x400E5A0C60000000, float 0x4017160FC0000000, float 0xBFF9F6DD20000000, float 0x400EFE75E0000000, float 0x401693C5C0000000, float 0xBFF9F6DD20000000] }, %struct.StarFacet { i32 1060480, i32 70, [12 x float] [float 0xBFFEBAE740000000, float 0x401C052F80000000, float 0x3FED24F620000000, float 0xBFFCC362C0000000, float 0x401C549C00000000, float 0x3FED24F620000000, float 0xC000A8A260000000, float 0x401BF4B380000000, float 0x3FED24F620000000, float 0xC00009C940000000, float 0x401B76D260000000, float 0x3FED24F620000000] }, %struct.StarFacet { i32 1060716, i32 31, [12 x float] [float 0xC013AA4C60000000, float 0x402962EC60000000, float 0x3FFEE3C840000000, float 0xC013314320000000, float 0x4029891B80000000, float 0x3FFEE3C840000000, float 0xC0144984C0000000, float 0x40295AFFA0000000, float 0x3FFEE3C840000000, float 0xC013FD26A0000000, float 0x40291E7B00000000, float 0x3FFEE3C840000000] }], align 16, !dbg !374
@wishElbows = internal unnamed_addr constant [32 x %struct.WishElbowVertex] [%struct.WishElbowVertex { i32 255408, float 0xC0272729E0000000, float 0xC035249360000000, float 0xBFC02E5F80000000, float 0x3FEE1CF640000000 }, %struct.WishElbowVertex { i32 255456, float 0xC026806DA0000000, float 0xC035434F20000000, float 0x3FBCF6CD40000000, float 0x3FEC46C720000000 }, %struct.WishElbowVertex { i32 255692, float 0xC026806DA0000000, float 0xC035434F20000000, float 0x3FBCF6CD40000000, float 0x3FEC46C720000000 }, %struct.WishElbowVertex { i32 255740, float 0xC026E8CAE0000000, float 0xC035D6A5A0000000, float 0x3FBB904CE0000000, float 0x3FE0CC1BC0000000 }, %struct.WishElbowVertex { i32 255976, float 0xC026E8CAE0000000, float 0xC035D6A5A0000000, float 0x3FBB904CE0000000, float 0x3FE0CC1BC0000000 }, %struct.WishElbowVertex { i32 256024, float 0xC026FFB2C0000000, float 0xC035E9D8A0000000, float 0x3FC70A75A0000000, float 0xBFB9361700000000 }, %struct.WishElbowVertex { i32 256260, float 0xC026FFB2C0000000, float 0xC035E9D8A0000000, float 0x3FC70A75A0000000, float 0xBFB9361700000000 }, %struct.WishElbowVertex { i32 256308, float 0xC028E93360000000, float 0xC036DF20A0000000, float 0x3FB2CE3C20000000, float 0xBFEC9CF7E0000000 }, %struct.WishElbowVertex { i32 256544, float 0xC028E93360000000, float 0xC036DF20A0000000, float 0x3FB2CE3C20000000, float 0xBFEC9CF7E0000000 }, %struct.WishElbowVertex { i32 256592, float 0xC0297D07A0000000, float 0xC036C987A0000000, float 0xBFC41BE100000000, float 0xBFED460C80000000 }, %struct.WishElbowVertex { i32 256828, float 0xC0297D07A0000000, float 0xC036C987A0000000, float 0xBFC41BE100000000, float 0xBFED460C80000000 }, %struct.WishElbowVertex { i32 256876, float 0xC029436D00000000, float 0xC036534F60000000, float 0xBFC9076CC0000000, float 0xBFE08CB440000000 }, %struct.WishElbowVertex { i32 257112, float 0xC029436D00000000, float 0xC036534F60000000, float 0xBFC9076CC0000000, float 0xBFE08CB440000000 }, %struct.WishElbowVertex { i32 257160, float 0xC028C2EE80000000, float 0xC035E81760000000, float 0xBFD2FEEF40000000, float 0x3FCC2CF440000000 }, %struct.WishElbowVertex { i32 257396, float 0xC028C2EE80000000, float 0xC035E81760000000, float 0xBFD2FEEF40000000, float 0x3FCC2CF440000000 }, %struct.WishElbowVertex { i32 257444, float 0xC0272729E0000000, float 0xC035249360000000, float 0xBFC02E5F80000000, float 0x3FEE1CF640000000 }, %struct.WishElbowVertex { i32 362784, float 0x40270AA6C0000000, float 0xC035EB77C0000000, float 0xBFCA0B92C0000000, float 0xBFBB42FE80000000 }, %struct.WishElbowVertex { i32 362832, float 0x4026F42AC0000000, float 0xC035D8BA00000000, float 0xBFB4C105E0000000, float 0x3FE10718E0000000 }, %struct.WishElbowVertex { i32 363068, float 0x4026F42AC0000000, float 0xC035D8BA00000000, float 0xBFB4C105E0000000, float 0x3FE10718E0000000 }, %struct.WishElbowVertex { i32 363116, float 0x4026873F40000000, float 0xC035372320000000, float 0xBFB44EC980000000, float 0x3FED2D0AE0000000 }, %struct.WishElbowVertex { i32 363352, float 0x4026873F40000000, float 0xC035372320000000, float 0xBFB44EC980000000, float 0x3FED2D0AE0000000 }, %struct.WishElbowVertex { i32 363400, float 0x40273F2540000000, float 0xC0352AC960000000, float 0x3FBDCA94E0000000, float 0x3FED4E7AA0000000 }, %struct.WishElbowVertex { i32 363636, float 0x40273F2540000000, float 0xC0352AC960000000, float 0x3FBDCA94E0000000, float 0x3FED4E7AA0000000 }, %struct.WishElbowVertex { i32 363684, float 0x4028ADDFE0000000, float 0xC035DF6A80000000, float 0x3FD22736A0000000, float 0x3FCCF83CA0000000 }, %struct.WishElbowVertex { i32 363920, float 0x4028ADDFE0000000, float 0xC035DF6A80000000, float 0x3FD22736A0000000, float 0x3FCCF83CA0000000 }, %struct.WishElbowVertex { i32 363968, float 0x40293BA740000000, float 0xC036544FE0000000, float 0x3FCE24E660000000, float 0xBFE0006B20000000 }, %struct.WishElbowVertex { i32 364204, float 0x40293BA740000000, float 0xC036544FE0000000, float 0x3FCE24E660000000, float 0xBFE0006B20000000 }, %struct.WishElbowVertex { i32 364252, float 0x4029751B40000000, float 0xC036D181A0000000, float 0x3FC6574040000000, float 0xBFED572360000000 }, %struct.WishElbowVertex { i32 364488, float 0x4029751B40000000, float 0xC036D181A0000000, float 0x3FC6574040000000, float 0xBFED572360000000 }, %struct.WishElbowVertex { i32 364536, float 0x4028E5B060000000, float 0xC036DED740000000, float 0xBFBD0E9400000000, float 0xBFECF7CA20000000 }, %struct.WishElbowVertex { i32 364772, float 0x4028E5B060000000, float 0xC036DED740000000, float 0xBFBD0E9400000000, float 0xBFECF7CA20000000 }, %struct.WishElbowVertex { i32 364820, float 0x40270AA6C0000000, float 0xC035EB77C0000000, float 0xBFCA0B92C0000000, float 0xBFBB42FE80000000 }], align 16, !dbg !389
@SpaceWish_OrbitAngle.angles = internal unnamed_addr constant [21 x float] [float 0.000000e+00, float 0x3FFD2B6AE0000000, float 0x400D2B3660000000, float 0x4015E075E0000000, float 0x401D2B8500000000, float 0x40223B22C0000000, float 0x4025E09020000000, float 0x402985FD80000000, float 0x402D8E7020000000, float 0x4030E91680000000, float 0x40330AF4E0000000, float 0x403523BCC0000000, float 0x4037459B20000000, float 0x40395E5C80000000, float 0x403C9AEE60000000, float 0x403FDB3660000000, float 0x40419A8580000000, float 0x404347BB20000000, float 0x4044CB2600000000, float 0x4045A82A80000000, float 0x4046037800000000], align 16, !dbg !408
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SpaceWish_StartFarewell() local_unnamed_addr #0 !dbg !430 {
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !433
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !435
  br i1 %2, label %6, label %3, !dbg !436

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 132, !dbg !437
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !438
  store i32 %5, ptr @farewellFrame, align 4, !dbg !439
  br label %6, !dbg !440

6:                                                ; preds = %3, %0
  ret void, !dbg !441
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenScene_StepSeq(ptr noundef captures(none) %0) #1 !dbg !89 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !442
    #dbg_assign(i1 poison, !96, !DIExpression(), !442, ptr %2, !DIExpression(), !443)
  %3 = alloca %struct.Vec4, align 16, !DIAssignID !444
    #dbg_assign(i1 poison, !97, !DIExpression(), !444, ptr %3, !DIExpression(), !443)
  %4 = alloca [3 x %struct.Vec4], align 16, !DIAssignID !445
    #dbg_assign(i1 poison, !155, !DIExpression(), !445, ptr %4, !DIExpression(), !446)
  %5 = alloca [3 x %struct.Vec4], align 16, !DIAssignID !447
    #dbg_assign(i1 poison, !161, !DIExpression(), !447, ptr %5, !DIExpression(), !446)
    #dbg_value(ptr %0, !95, !DIExpression(), !443)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !448
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !449
  %6 = load i32, ptr %0, align 4, !dbg !450
  switch i32 %6, label %445 [
    i32 0, label %7
    i32 1, label %81
    i32 2, label %124
    i32 3, label %190
    i32 4, label %225
    i32 5, label %275
    i32 6, label %302
  ], !dbg !451

7:                                                ; preds = %1
  %8 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !452
  %9 = icmp eq i32 %8, 0, !dbg !458
  %10 = load ptr addrspace(271), ptr @gShenScene, align 4
  %11 = icmp ne ptr addrspace(271) %10, null
  %12 = select i1 %9, i1 %11, i1 false, !dbg !459
  br i1 %12, label %13, label %21, !dbg !459

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 124, !dbg !460
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !460
  %16 = icmp eq i32 %15, 2, !dbg !461
  br i1 %16, label %17, label %21, !dbg !462

17:                                               ; preds = %13
  %18 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !463
  %19 = icmp eq i32 %18, 0, !dbg !464
  br i1 %19, label %21, label %20, !dbg !465

20:                                               ; preds = %17
  store i32 -1, ptr @launchFrame, align 4, !dbg !466
  store i32 -1, ptr @orbitFrame, align 4, !dbg !468
  store i32 -1, ptr @farewellFrame, align 4, !dbg !469
  store i32 -1, ptr @spaceCueFrame, align 4, !dbg !470
  br label %21, !dbg !471

21:                                               ; preds = %7, %13, %20, %17
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #10, !dbg !472
    #dbg_value(ptr %0, !473, !DIExpression(), !476)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !478
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !478
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !480
  br i1 %24, label %38, label %25, !dbg !481

25:                                               ; preds = %21
  %26 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !482
  call void @DemoCam_SetAnim(ptr noundef %26) #10, !dbg !484
  call void @DemoCam_SetTime(float noundef 0.000000e+00) #10, !dbg !485
  call void @DemoCam_StartAuto() #10, !dbg !486
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !487
  %28 = load i32, ptr %27, align 4, !dbg !488
  %29 = add nsw i32 %28, 1, !dbg !489
  store i32 %29, ptr %27, align 4, !dbg !490
  %30 = icmp sgt i32 %28, 0, !dbg !491
  br i1 %30, label %36, label %31, !dbg !493

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !494
  %33 = sext i32 %29 to i64, !dbg !496
  %34 = getelementptr inbounds ptr addrspace(271), ptr %32, i64 %33, !dbg !496
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !497
  br label %36

36:                                               ; preds = %31, %25
  %37 = phi ptr addrspace(271) [ %35, %31 ], [ null, %25 ], !dbg !498
  store ptr addrspace(271) %37, ptr %22, align 4, !dbg !498
  br label %38, !dbg !499

38:                                               ; preds = %21, %36
  %39 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !500
    #dbg_value(ptr addrspace(271) %39, !150, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !501)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 24, !dbg !502
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !502
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 2624, !dbg !503
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !504
  %44 = and i32 %43, -33554433, !dbg !505
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !506
  %45 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !507
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !508
  call void @BtlObjXf_SetMtx(ptr noundef %46, ptr noundef nonnull %2) #10, !dbg !509
  %47 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !510
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !511
  call void @BtlObjAnim_PlayModel(ptr noundef %48, i32 noundef 0, i32 noundef 2) #10, !dbg !512
  %49 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !513
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !515
  br i1 %50, label %60, label %51, !dbg !516

51:                                               ; preds = %38
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 2624, !dbg !517
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !519
  %54 = and i32 %53, -33554435, !dbg !520
  store i32 %54, ptr addrspace(271) %52, align 4, !dbg !521
  %55 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !522
  call void @BtlObjXf_SetMtx(ptr noundef %55, ptr noundef nonnull %2) #10, !dbg !523
  %56 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !524
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !524
  call void @BtlObjAnim_PlayModel(ptr noundef %57, i32 noundef 0, i32 noundef 2) #10, !dbg !525
  %58 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !526
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !526
  call void @BtlObj_SetUnkB30(ptr noundef %59, i32 noundef 64) #10, !dbg !527
  br label %60, !dbg !528

60:                                               ; preds = %51, %38
  %61 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !529
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !530
  call void @BtlObj_SetUnkB30(ptr noundef %62, i32 noundef 64) #10, !dbg !531
  %63 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !532
    #dbg_value(ptr addrspace(271) %63, !154, !DIExpression(), !501)
    #dbg_value(ptr addrspace(271) %63, !153, !DIExpression(DW_OP_plus_uconst, 52, DW_OP_stack_value), !501)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 64, !dbg !533
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !533
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 2624, !dbg !534
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !535
  %68 = and i32 %67, -33554433, !dbg !536
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !537
  %69 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !538
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !539
  call void @BtlObjXf_SetMtx(ptr noundef %70, ptr noundef nonnull %2) #10, !dbg !540
  %71 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !541
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !542
  call void @BtlObjAnim_PlayModel(ptr noundef %72, i32 noundef 0, i32 noundef 2) #10, !dbg !543
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 68, !dbg !544
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !545
  call void @Ramp_Start(ptr noundef %74, float noundef 5.000000e-01, float noundef 0.000000e+00, float noundef 1.270000e+02) #10, !dbg !546
  %75 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !547
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !548
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 84, !dbg !549
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !549
  %79 = fptoui float %78 to i32, !dbg !550
  %80 = and i32 %79, 255, !dbg !551
  call void @BtlObj_SetUnkB30(ptr noundef %76, i32 noundef %80) #10, !dbg !552
  br label %305

81:                                               ; preds = %1
  %82 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !553
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 68, !dbg !554
    #dbg_value(ptr addrspace(271) %83, !121, !DIExpression(), !443)
    #dbg_value(ptr addrspace(271) %82, !108, !DIExpression(DW_OP_plus_uconst, 52, DW_OP_stack_value), !443)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !555
  %85 = tail call i32 @Ramp_Step(ptr noundef %84) #10, !dbg !557
  %86 = icmp eq i32 %85, 0, !dbg !558
  br i1 %86, label %93, label %87, !dbg !559

87:                                               ; preds = %81
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 84, !dbg !560
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !560
  %90 = fcmp oeq float %89, 0.000000e+00, !dbg !563
  br i1 %90, label %91, label %92, !dbg !564

91:                                               ; preds = %87
  tail call void @Ramp_Start(ptr noundef %84, float noundef 5.000000e-01, float noundef 0.000000e+00, float noundef 1.270000e+02) #10, !dbg !565
  br label %93, !dbg !567

92:                                               ; preds = %87
  tail call void @Ramp_Start(ptr noundef %84, float noundef 5.000000e-01, float noundef 1.270000e+02, float noundef 0.000000e+00) #10, !dbg !568
  br label %93

93:                                               ; preds = %91, %92, %81
    #dbg_value(float 0.000000e+00, !106, !DIExpression(), !443)
    #dbg_value(float 1.000000e+00, !107, !DIExpression(), !443)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 64, !dbg !570
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !570
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !571
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 84, !dbg !572
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !572
  %99 = fptoui float %98 to i32, !dbg !573
  %100 = and i32 %99, 255, !dbg !574
  tail call void @BtlObj_SetUnkB30(ptr noundef %96, i32 noundef %100) #10, !dbg !575
  %101 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !576
  %102 = icmp eq i32 %101, 0, !dbg !579
  %103 = load ptr addrspace(271), ptr @gShenScene, align 4
  %104 = icmp ne ptr addrspace(271) %103, null
  %105 = select i1 %102, i1 %104, i1 false, !dbg !580
  br i1 %105, label %106, label %113, !dbg !580

106:                                              ; preds = %93
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 124, !dbg !581
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !581
  %109 = icmp eq i32 %108, 2, !dbg !582
  br i1 %109, label %110, label %113, !dbg !583

110:                                              ; preds = %106
  %111 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !584
  %112 = icmp eq i32 %111, 0, !dbg !585
  br i1 %112, label %113, label %117, !dbg !586

113:                                              ; preds = %93, %106, %110
  %114 = tail call float @DemoCam_GetTime() #10, !dbg !587
  %115 = fcmp ult float %114, 3.540000e+02, !dbg !588
  br i1 %115, label %117, label %116, !dbg !589

116:                                              ; preds = %113
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @ShenScene_StepSeq.c, i64 16, i1 false), !dbg !590, !DIAssignID !592
    #dbg_assign(i1 poison, !97, !DIExpression(), !592, ptr %3, !DIExpression(), !443)
    #dbg_value(i8 64, !593, !DIExpression(), !601)
    #dbg_value(i8 0, !598, !DIExpression(), !601)
    #dbg_value(i8 0, !599, !DIExpression(), !601)
    #dbg_value(i8 -128, !600, !DIExpression(), !601)
  tail call void @StgBlur_SetColor3Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef 64) #10, !dbg !603
  tail call void @StgBlur_SetColor0Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef 0) #10, !dbg !604
  tail call void @StgBlur_SetColor1Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef 0) #10, !dbg !605
  tail call void @StgBlur_SetColor2Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef -128) #10, !dbg !606
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef nonnull %3, i32 noundef 0) #10, !dbg !607
  br label %117, !dbg !608

117:                                              ; preds = %116, %113, %110
  %118 = call float @DemoCam_GetTime() #10, !dbg !609
    #dbg_value(float %118, !614, !DIExpression(), !617)
  %119 = call float @DemoCam_GetLength() #10, !dbg !618
  %120 = fcmp ult float %118, %119, !dbg !620
  br i1 %120, label %308, label %121, !dbg !621

121:                                              ; preds = %117
  %122 = load i32, ptr %0, align 4, !dbg !622
  %123 = add nsw i32 %122, 1, !dbg !623
  store i32 %123, ptr %0, align 4, !dbg !624
  br label %124, !dbg !625

124:                                              ; preds = %1, %121
  %125 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !626
  %126 = icmp eq i32 %125, 0, !dbg !629
  %127 = load ptr addrspace(271), ptr @gShenScene, align 4
  %128 = icmp ne ptr addrspace(271) %127, null
  %129 = select i1 %126, i1 %128, i1 false, !dbg !630
  br i1 %129, label %130, label %154, !dbg !630

130:                                              ; preds = %124
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 124, !dbg !631
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !631
  %133 = icmp eq i32 %132, 2, !dbg !632
  br i1 %133, label %134, label %154, !dbg !633

134:                                              ; preds = %130
  %135 = call i32 @Port_SpaceWishChosen() #10, !dbg !634
  %136 = icmp ne i32 %135, 0, !dbg !635
  %137 = load i32, ptr @spaceCueFrame, align 4
  %138 = icmp slt i32 %137, 0
  %139 = select i1 %136, i1 %138, i1 false, !dbg !636
  br i1 %139, label %140, label %154, !dbg !636

140:                                              ; preds = %134
    #dbg_value(i32 62, !637, !DIExpression(), !643)
    #dbg_value(i32 127, !642, !DIExpression(), !643)
  %141 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 62, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !646
  %142 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 62, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !647
  %143 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !648
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 132, !dbg !657
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !658
  store i32 %145, ptr @spaceCueFrame, align 4, !dbg !659
  %146 = call ptr @getenv(ptr noundef nonnull @.str) #10, !dbg !660
  %147 = icmp eq ptr %146, null, !dbg !661
  br i1 %147, label %152, label %148, !dbg !662

148:                                              ; preds = %140
  %149 = load i32, ptr @spaceCueFrame, align 4, !dbg !663
    #dbg_value(i32 %149, !651, !DIExpression(), !664)
    #dbg_value(ptr @.str.6, !654, !DIExpression(), !664)
  %150 = call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !665
    #dbg_value(ptr %150, !655, !DIExpression(), !664)
  %151 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %150, ptr noundef nonnull @.str.6, i32 noundef %149) #10, !dbg !666
  br label %152, !dbg !667

152:                                              ; preds = %140, %148
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !668
  store i32 1, ptr %153, align 4, !dbg !669
  br label %154, !dbg !670

154:                                              ; preds = %124, %130, %152, %134
  %155 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !671
    #dbg_value(ptr addrspace(271) %155, !122, !DIExpression(), !443)
    #dbg_value(float 0.000000e+00, !145, !DIExpression(), !443)
    #dbg_value(float 5.000000e-01, !146, !DIExpression(), !443)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 24, !dbg !672
  %157 = load ptr addrspace(271), ptr addrspace(271) %156, align 4, !dbg !672
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !673
  call void @BtlObjAnim_PlayModel(ptr noundef %158, i32 noundef 1, i32 noundef 2) #10, !dbg !674
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 28, !dbg !675
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !676
  call void @Ramp_Start(ptr noundef %160, float noundef 2.000000e+00, float noundef 6.400000e+01, float noundef 0.000000e+00) #10, !dbg !677
  %161 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !678
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 64, !dbg !679
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !679
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 2624, !dbg !680
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !681
  %166 = and i32 %165, -3, !dbg !682
  store i32 %166, ptr addrspace(271) %164, align 4, !dbg !683
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !684
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) @__const.ShenScene_StepSeq.p, i64 48, i1 false), !dbg !685, !DIAssignID !686
    #dbg_assign(i1 poison, !155, !DIExpression(), !686, ptr %4, !DIExpression(), !446)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !687
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %5, ptr noundef nonnull align 16 dereferenceable(48) @__const.ShenScene_StepSeq.r, i64 48, i1 false), !dbg !688, !DIAssignID !689
    #dbg_assign(i1 poison, !161, !DIExpression(), !689, ptr %5, !DIExpression(), !446)
  %167 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !690
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 124, !dbg !691
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !692
    #dbg_value(i32 %169, !147, !DIExpression(), !443)
  %170 = sext i32 %169 to i64, !dbg !693
  %171 = getelementptr inbounds %struct.Vec4, ptr %5, i64 %170, !dbg !693
  %172 = load float, ptr %171, align 16, !dbg !694
  %173 = fmul float %172, 0x400921FB40000000, !dbg !695
  %174 = fdiv float %173, 1.800000e+02, !dbg !696
  store float %174, ptr %171, align 16, !dbg !697
  %175 = getelementptr inbounds nuw i8, ptr %171, i64 4, !dbg !698
  %176 = load float, ptr %175, align 4, !dbg !698
  %177 = fmul float %176, 0x400921FB40000000, !dbg !699
  %178 = fdiv float %177, 1.800000e+02, !dbg !700
  store float %178, ptr %175, align 4, !dbg !701
  %179 = getelementptr inbounds nuw i8, ptr %171, i64 8, !dbg !702
  %180 = load float, ptr %179, align 8, !dbg !702
  %181 = fmul float %180, 0x400921FB40000000, !dbg !703
  %182 = fdiv float %181, 1.800000e+02, !dbg !704
  store float %182, ptr %179, align 8, !dbg !705
  %183 = getelementptr inbounds %struct.Vec4, ptr %4, i64 %170, !dbg !706
  call void @DemoCam_SetFixedPose(ptr noundef nonnull %183, ptr noundef nonnull %171) #10, !dbg !707
  call void @DemoCam_AddShake(float noundef 1.000000e+00) #10, !dbg !708
  %184 = getelementptr inbounds nuw i8, ptr %183, i64 8, !dbg !709
  store float 0.000000e+00, ptr %184, align 8, !dbg !710
  store float 0.000000e+00, ptr %183, align 16, !dbg !711
  %185 = call i32 @ScrWarp_Spawn(i32 noundef 0, ptr noundef nonnull %183, float noundef 0x400E666660000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 5.000000e-01) #10, !dbg !712
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !713
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !713
  call void @ScrXfade_RequestCapture() #10, !dbg !714
  call void @ScrXfade_Start(i32 noundef 1, float noundef 5.000000e-01) #10, !dbg !715
    #dbg_value(i32 1, !716, !DIExpression(), !723)
  %186 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !725
    #dbg_value(ptr addrspace(271) %186, !721, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !723)
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 120, !dbg !726
  store i32 1, ptr addrspace(271) %187, align 4, !dbg !727
  %188 = load i32, ptr %0, align 4, !dbg !728
  %189 = add nsw i32 %188, 1, !dbg !729
  store i32 %189, ptr %0, align 4, !dbg !730
  br label %190, !dbg !731

190:                                              ; preds = %1, %154
  %191 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !732
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 28, !dbg !733
    #dbg_value(ptr addrspace(271) %192, !121, !DIExpression(), !443)
    #dbg_value(ptr addrspace(271) %191, !108, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !443)
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !734
  %194 = call i32 @Ramp_Step(ptr noundef %193) #10, !dbg !736
  %195 = icmp eq i32 %194, 0, !dbg !737
  br i1 %195, label %202, label %196, !dbg !738

196:                                              ; preds = %190
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 44, !dbg !739
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !739
  %199 = fcmp oeq float %198, 0.000000e+00, !dbg !742
  br i1 %199, label %200, label %201, !dbg !743

200:                                              ; preds = %196
  call void @Ramp_Start(ptr noundef %193, float noundef 2.000000e+00, float noundef 0.000000e+00, float noundef 6.400000e+01) #10, !dbg !744
  br label %202, !dbg !746

201:                                              ; preds = %196
  call void @Ramp_Start(ptr noundef %193, float noundef 2.000000e+00, float noundef 6.400000e+01, float noundef 0.000000e+00) #10, !dbg !747
  br label %202

202:                                              ; preds = %200, %201, %190
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 24, !dbg !749
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !749
  %205 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !750
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 44, !dbg !751
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !751
  %208 = fptoui float %207 to i32, !dbg !752
  %209 = and i32 %208, 255, !dbg !753
  call void @BtlObj_SetUnkB30(ptr noundef %205, i32 noundef %209) #10, !dbg !754
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @ShenScene_StepSeq.c.1, i64 16, i1 false), !dbg !755, !DIAssignID !757
    #dbg_assign(i1 poison, !97, !DIExpression(), !757, ptr %3, !DIExpression(), !443)
  %210 = call float @DemoCam_GetShakeTime() #10, !dbg !758
    #dbg_value(float %210, !144, !DIExpression(), !443)
  %211 = fmul float %210, 9.600000e+01, !dbg !759
  %212 = fptoui float %211 to i32, !dbg !760
  %213 = trunc i32 %212 to i8, !dbg !760
  %214 = fmul float %210, 5.200000e+01, !dbg !761
  %215 = fptoui float %214 to i32, !dbg !762
  %216 = trunc i32 %215 to i8, !dbg !762
  %217 = fmul float %210, 1.280000e+02, !dbg !763
  %218 = fptoui float %217 to i32, !dbg !764
  %219 = trunc i32 %218 to i8, !dbg !764
    #dbg_value(i8 %213, !593, !DIExpression(), !765)
    #dbg_value(i8 0, !598, !DIExpression(), !765)
    #dbg_value(i8 %216, !599, !DIExpression(), !765)
    #dbg_value(i8 %219, !600, !DIExpression(), !765)
  call void @StgBlur_SetColor3Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef %213) #10, !dbg !767
  call void @StgBlur_SetColor0Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef 0) #10, !dbg !768
  call void @StgBlur_SetColor1Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef %216) #10, !dbg !769
  call void @StgBlur_SetColor2Rgba(i32 noundef 0, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef %219) #10, !dbg !770
  call void @StgBlur_SetCenter(i32 noundef 0, ptr noundef nonnull %3, i32 noundef 0) #10, !dbg !771
  %220 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !772
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 120, !dbg !776
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !777
  %223 = icmp eq i32 %222, 3, !dbg !778
  br i1 %223, label %224, label %308, !dbg !779

224:                                              ; preds = %202
    #dbg_value(i32 0, !716, !DIExpression(), !780)
    #dbg_value(ptr addrspace(271) %220, !721, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !780)
  store i32 0, ptr addrspace(271) %221, align 4, !dbg !782
  call void @ScrXfade_RequestCapture() #10, !dbg !783
  call void @ScrXfade_Start(i32 noundef 1, float noundef 1.000000e+00) #10, !dbg !784
  br label %305, !dbg !785

225:                                              ; preds = %1
  tail call void @DemoCam_ClearFixed() #10, !dbg !786
    #dbg_value(ptr %0, !473, !DIExpression(), !787)
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !789
  %227 = load ptr addrspace(271), ptr %226, align 4, !dbg !789
  %228 = icmp eq ptr addrspace(271) %227, null, !dbg !790
  br i1 %228, label %242, label %229, !dbg !791

229:                                              ; preds = %225
  %230 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !792
  tail call void @DemoCam_SetAnim(ptr noundef %230) #10, !dbg !793
  tail call void @DemoCam_SetTime(float noundef 0.000000e+00) #10, !dbg !794
  tail call void @DemoCam_StartAuto() #10, !dbg !795
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !796
  %232 = load i32, ptr %231, align 4, !dbg !797
  %233 = add nsw i32 %232, 1, !dbg !798
  store i32 %233, ptr %231, align 4, !dbg !799
  %234 = icmp sgt i32 %232, 0, !dbg !800
  br i1 %234, label %240, label %235, !dbg !801

235:                                              ; preds = %229
  %236 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !802
  %237 = sext i32 %233 to i64, !dbg !803
  %238 = getelementptr inbounds ptr addrspace(271), ptr %236, i64 %237, !dbg !803
  %239 = load ptr addrspace(271), ptr %238, align 4, !dbg !804
  br label %240

240:                                              ; preds = %235, %229
  %241 = phi ptr addrspace(271) [ %239, %235 ], [ null, %229 ], !dbg !805
  store ptr addrspace(271) %241, ptr %226, align 4, !dbg !805
  br label %242, !dbg !806

242:                                              ; preds = %225, %240
  %243 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !807
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 24, !dbg !808
  %245 = load ptr addrspace(271), ptr addrspace(271) %244, align 4, !dbg !808
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 2624, !dbg !809
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !810
  %248 = and i32 %247, -3, !dbg !811
  store i32 %248, ptr addrspace(271) %246, align 4, !dbg !812
  %249 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !813
    #dbg_value(ptr addrspace(271) %249, !162, !DIExpression(DW_OP_plus_uconst, 52, DW_OP_stack_value), !814)
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 64, !dbg !815
  %251 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !815
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 2624, !dbg !816
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !817
  %254 = or i32 %253, 2, !dbg !818
  store i32 %254, ptr addrspace(271) %252, align 4, !dbg !819
  %255 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !820
  %256 = icmp eq i32 %255, 0, !dbg !823
  %257 = load ptr addrspace(271), ptr @gShenScene, align 4
  %258 = icmp ne ptr addrspace(271) %257, null
  %259 = select i1 %256, i1 %258, i1 false, !dbg !824
  br i1 %259, label %260, label %267, !dbg !824

260:                                              ; preds = %242
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 124, !dbg !825
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !825
  %263 = icmp eq i32 %262, 2, !dbg !826
  br i1 %263, label %264, label %267, !dbg !827

264:                                              ; preds = %260
  %265 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !828
  %266 = icmp eq i32 %265, 0, !dbg !829
  br i1 %266, label %267, label %270, !dbg !830

267:                                              ; preds = %242, %260, %264
  %268 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !831
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !832
  tail call void @BtlObjAnim_PlayModel(ptr noundef %269, i32 noundef 1, i32 noundef 1) #10, !dbg !833
  br label %270, !dbg !833

270:                                              ; preds = %267, %264
  %271 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !834
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !835
  tail call void @BtlObj_SetUnkB30(ptr noundef %272, i32 noundef 127) #10, !dbg !836
  %273 = load i32, ptr %0, align 4, !dbg !837
  %274 = add nsw i32 %273, 1, !dbg !838
  store i32 %274, ptr %0, align 4, !dbg !839
  br label %275, !dbg !840

275:                                              ; preds = %1, %270
  %276 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !841
  %277 = icmp eq i32 %276, 0, !dbg !844
  %278 = load ptr addrspace(271), ptr @gShenScene, align 4
  %279 = icmp ne ptr addrspace(271) %278, null
  %280 = select i1 %277, i1 %279, i1 false, !dbg !845
  br i1 %280, label %281, label %297, !dbg !845

281:                                              ; preds = %275
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 124, !dbg !846
  %283 = load i32, ptr addrspace(271) %282, align 4, !dbg !846
  %284 = icmp eq i32 %283, 2, !dbg !847
  br i1 %284, label %285, label %297, !dbg !848

285:                                              ; preds = %281
  %286 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !849
  %287 = icmp eq i32 %286, 0, !dbg !850
  br i1 %287, label %297, label %288, !dbg !851

288:                                              ; preds = %285
  %289 = load i32, ptr @launchFrame, align 4, !dbg !852
  %290 = icmp sgt i32 %289, -1, !dbg !853
  br i1 %290, label %291, label %308, !dbg !854

291:                                              ; preds = %288
  %292 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !855
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 132, !dbg !856
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !856
  %295 = sub nsw i32 %294, %289, !dbg !857
  %296 = icmp sgt i32 %295, 57, !dbg !858
  br i1 %296, label %301, label %308, !dbg !859

297:                                              ; preds = %275, %281, %285
  %298 = tail call float @DemoCam_GetTime() #10, !dbg !860
    #dbg_value(float %298, !614, !DIExpression(), !862)
  %299 = tail call float @DemoCam_GetLength() #10, !dbg !863
  %300 = fcmp ult float %298, %299, !dbg !864
  br i1 %300, label %308, label %301, !dbg !865

301:                                              ; preds = %297, %291
  tail call void @Fade_Start(i32 noundef 0, i32 noundef 0, float noundef 1.000000e+00) #10, !dbg !866
  br label %305, !dbg !868

302:                                              ; preds = %1
  %303 = tail call i32 @Fade_IsDone(i32 noundef 0) #10, !dbg !869
  %304 = icmp eq i32 %303, 0, !dbg !871
  br i1 %304, label %308, label %445, !dbg !872

305:                                              ; preds = %60, %224, %301
  %306 = load i32, ptr %0, align 4, !dbg !873
  %307 = add nsw i32 %306, 1, !dbg !873
  store i32 %307, ptr %0, align 4, !dbg !873
  br label %308, !dbg !874

308:                                              ; preds = %305, %302, %288, %291, %297, %202, %117
  %309 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !874
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 132, !dbg !875
  %311 = load i32, ptr addrspace(271) %310, align 4, !dbg !876
    #dbg_value(i32 %311, !148, !DIExpression(), !443)
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !877
  %313 = load i32, ptr %312, align 4, !dbg !878
  switch i32 %313, label %445 [
    i32 0, label %314
    i32 1, label %357
    i32 2, label %384
  ], !dbg !879

314:                                              ; preds = %308
  %315 = load i32, ptr %0, align 4, !dbg !880
  %316 = icmp ult i32 %315, 2, !dbg !882
  br i1 %316, label %317, label %445, !dbg !883

317:                                              ; preds = %314
  %318 = call float @DemoCam_GetTime() #10, !dbg !884
  %319 = fcmp olt float %318, 3.540000e+02, !dbg !885
  br i1 %319, label %320, label %329, !dbg !886

320:                                              ; preds = %317
  %321 = call float @DemoCam_GetTime() #10, !dbg !887
    #dbg_value(float poison, !164, !DIExpression(), !888)
  %322 = srem i32 %311, 27, !dbg !889
  %323 = icmp eq i32 %322, 0, !dbg !891
  br i1 %323, label %324, label %445, !dbg !892

324:                                              ; preds = %320
  %325 = fdiv float %321, 4.200000e+02, !dbg !893
  %326 = fsub float 1.000000e+00, %325, !dbg !894
    #dbg_value(float %326, !164, !DIExpression(), !888)
  %327 = fmul float %326, 1.270000e+02, !dbg !895
  %328 = fptosi float %327 to i32, !dbg !897
    #dbg_value(i32 %328, !149, !DIExpression(), !443)
  call fastcc void @ShenScene_PlaySe(i32 noundef 61, i32 noundef %328) #11, !dbg !898
  br label %445, !dbg !899

329:                                              ; preds = %317
    #dbg_value(i32 62, !637, !DIExpression(), !900)
    #dbg_value(i32 127, !642, !DIExpression(), !900)
  %330 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 62, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !903
  %331 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 62, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !904
  %332 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !905
  %333 = icmp eq i32 %332, 0, !dbg !908
  %334 = load ptr addrspace(271), ptr @gShenScene, align 4
  %335 = icmp ne ptr addrspace(271) %334, null
  %336 = select i1 %333, i1 %335, i1 false, !dbg !909
  br i1 %336, label %337, label %354, !dbg !909

337:                                              ; preds = %329
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %334, i32 124, !dbg !910
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !910
  %340 = icmp eq i32 %339, 2, !dbg !911
  br i1 %340, label %341, label %354, !dbg !912

341:                                              ; preds = %337
  %342 = call i32 @Port_SpaceWishChosen() #10, !dbg !913
  %343 = icmp eq i32 %342, 0, !dbg !914
  br i1 %343, label %354, label %344, !dbg !915

344:                                              ; preds = %341
  %345 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !916
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 132, !dbg !918
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !919
  store i32 %347, ptr @spaceCueFrame, align 4, !dbg !920
  %348 = call ptr @getenv(ptr noundef nonnull @.str) #10, !dbg !921
  %349 = icmp eq ptr %348, null, !dbg !922
  br i1 %349, label %354, label %350, !dbg !923

350:                                              ; preds = %344
  %351 = load i32, ptr @spaceCueFrame, align 4, !dbg !924
    #dbg_value(i32 %351, !651, !DIExpression(), !925)
    #dbg_value(ptr @.str.6, !654, !DIExpression(), !925)
  %352 = call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !926
    #dbg_value(ptr %352, !655, !DIExpression(), !925)
  %353 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %352, ptr noundef nonnull @.str.6, i32 noundef %351) #10, !dbg !927
  br label %354, !dbg !928

354:                                              ; preds = %329, %337, %350, %344, %341
  %355 = load i32, ptr %312, align 4, !dbg !929
  %356 = add nsw i32 %355, 1, !dbg !930
  store i32 %356, ptr %312, align 4, !dbg !931
  br label %445

357:                                              ; preds = %308
  %358 = load i32, ptr %0, align 4, !dbg !932
  %359 = icmp eq i32 %358, 4, !dbg !933
  br i1 %359, label %360, label %445, !dbg !934

360:                                              ; preds = %357
  %361 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !935
  %362 = icmp eq i32 %361, 0, !dbg !937
  %363 = icmp ne ptr addrspace(271) %309, null
  %364 = and i1 %363, %362, !dbg !938
  br i1 %364, label %365, label %379, !dbg !938

365:                                              ; preds = %360
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 124, !dbg !939
  %367 = load i32, ptr addrspace(271) %366, align 4, !dbg !939
  %368 = icmp eq i32 %367, 2, !dbg !940
  br i1 %368, label %369, label %379, !dbg !941

369:                                              ; preds = %365
  %370 = call i32 @Port_SpaceWishChosen() #10, !dbg !942
  %371 = icmp eq i32 %370, 0, !dbg !943
  br i1 %371, label %379, label %372, !dbg !944

372:                                              ; preds = %369
  store i32 %311, ptr @orbitFrame, align 4, !dbg !945
  %373 = call ptr @getenv(ptr noundef nonnull @.str) #10, !dbg !946
  %374 = icmp eq ptr %373, null, !dbg !947
  br i1 %374, label %379, label %375, !dbg !948

375:                                              ; preds = %372
  %376 = load i32, ptr @farewellFrame, align 4, !dbg !949
    #dbg_value(i32 %376, !168, !DIExpression(), !950)
    #dbg_value(i32 %311, !175, !DIExpression(), !950)
    #dbg_value(ptr @.str.2, !176, !DIExpression(), !950)
  %377 = call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !951
    #dbg_value(ptr %377, !179, !DIExpression(), !950)
  %378 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %377, ptr noundef nonnull @.str.2, i32 noundef %311, i32 noundef %376) #10, !dbg !952
  br label %379, !dbg !953

379:                                              ; preds = %360, %365, %372, %375, %369
    #dbg_value(i32 63, !637, !DIExpression(), !954)
    #dbg_value(i32 127, !642, !DIExpression(), !954)
  %380 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 63, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !956
  %381 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 63, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !957
  %382 = load i32, ptr %312, align 4, !dbg !958
  %383 = add nsw i32 %382, 1, !dbg !959
  store i32 %383, ptr %312, align 4, !dbg !960
  br label %445, !dbg !961

384:                                              ; preds = %308
  %385 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !962
  %386 = icmp eq i32 %385, 0, !dbg !964
  %387 = icmp ne ptr addrspace(271) %309, null
  %388 = and i1 %387, %386, !dbg !965
  br i1 %388, label %389, label %416, !dbg !965

389:                                              ; preds = %384
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 124, !dbg !966
  %391 = load i32, ptr addrspace(271) %390, align 4, !dbg !966
  %392 = icmp eq i32 %391, 2, !dbg !967
  br i1 %392, label %393, label %416, !dbg !968

393:                                              ; preds = %389
  %394 = call i32 @Port_SpaceWishChosen() #10, !dbg !969
  %395 = icmp eq i32 %394, 0, !dbg !970
  br i1 %395, label %416, label %396, !dbg !971

396:                                              ; preds = %393
  %397 = load i32, ptr @orbitFrame, align 4, !dbg !972
  %398 = icmp sgt i32 %397, -1, !dbg !973
  br i1 %398, label %399, label %445, !dbg !974

399:                                              ; preds = %396
  %400 = load i32, ptr %0, align 4, !dbg !975
  %401 = icmp sgt i32 %400, 4, !dbg !976
  br i1 %401, label %402, label %445, !dbg !977

402:                                              ; preds = %399
  %403 = call float @DemoCam_GetLength() #10, !dbg !978
  %404 = fcmp ult float %403, 3.220000e+02, !dbg !979
  br i1 %404, label %412, label %405, !dbg !980

405:                                              ; preds = %402
  %406 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !981
  %407 = load i32, ptr %406, align 4, !dbg !981
  %408 = icmp sgt i32 %407, 1, !dbg !982
  br i1 %408, label %409, label %412, !dbg !983

409:                                              ; preds = %405
  %410 = call float @DemoCam_GetTime() #10, !dbg !984
  %411 = fcmp ult float %410, 3.220000e+02, !dbg !985
  br i1 %411, label %445, label %419, !dbg !986

412:                                              ; preds = %405, %402
  %413 = load i32, ptr @orbitFrame, align 4, !dbg !987
  %414 = sub nsw i32 %311, %413, !dbg !988
  %415 = icmp sgt i32 %414, 160, !dbg !989
  br i1 %415, label %419, label %445, !dbg !990

416:                                              ; preds = %384, %389, %393
  %417 = call float @DemoCam_GetTime() #10, !dbg !991
  %418 = fcmp ult float %417, 3.220000e+02, !dbg !992
  br i1 %418, label %445, label %419, !dbg !993

419:                                              ; preds = %416, %412, %409
  %420 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !994
  %421 = icmp eq i32 %420, 0, !dbg !996
  %422 = load ptr addrspace(271), ptr @gShenScene, align 4
  %423 = icmp ne ptr addrspace(271) %422, null
  %424 = select i1 %421, i1 %423, i1 false, !dbg !997
  br i1 %424, label %425, label %440, !dbg !997

425:                                              ; preds = %419
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 124, !dbg !998
  %427 = load i32, ptr addrspace(271) %426, align 4, !dbg !998
  %428 = icmp eq i32 %427, 2, !dbg !999
  br i1 %428, label %429, label %440, !dbg !1000

429:                                              ; preds = %425
  %430 = call i32 @Port_SpaceWishChosen() #10, !dbg !1001
  %431 = icmp eq i32 %430, 0, !dbg !1002
  br i1 %431, label %440, label %432, !dbg !1003

432:                                              ; preds = %429
  store i32 %311, ptr @launchFrame, align 4, !dbg !1004
  %433 = call ptr @getenv(ptr noundef nonnull @.str) #10, !dbg !1005
  %434 = icmp eq ptr %433, null, !dbg !1006
  br i1 %434, label %440, label %435, !dbg !1007

435:                                              ; preds = %432
  %436 = call float @DemoCam_GetTime() #10, !dbg !1008
    #dbg_value(float %436, !193, !DIExpression(), !1009)
    #dbg_value(i32 %311, !200, !DIExpression(), !1009)
    #dbg_value(ptr @.str.3, !201, !DIExpression(), !1009)
  %437 = call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !1010
    #dbg_value(ptr %437, !202, !DIExpression(), !1009)
  %438 = fpext float %436 to double, !dbg !1011
  %439 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %437, ptr noundef nonnull @.str.3, i32 noundef %311, double noundef %438) #10, !dbg !1012
  br label %440, !dbg !1013

440:                                              ; preds = %419, %425, %432, %435, %429
    #dbg_value(i32 64, !637, !DIExpression(), !1014)
    #dbg_value(i32 127, !642, !DIExpression(), !1014)
  %441 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 64, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !1016
  %442 = call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef 64, i32 noundef 127, i32 noundef 0, i32 noundef 0) #10, !dbg !1017
  %443 = load i32, ptr %312, align 4, !dbg !1018
  %444 = add nsw i32 %443, 1, !dbg !1019
  store i32 %444, ptr %312, align 4, !dbg !1020
  br label %445, !dbg !1021

445:                                              ; preds = %308, %314, %354, %379, %357, %440, %416, %412, %409, %399, %396, %324, %320, %1, %302
  %446 = phi i32 [ 1, %302 ], [ 1, %1 ], [ 0, %320 ], [ 0, %324 ], [ 0, %396 ], [ 0, %399 ], [ 0, %409 ], [ 0, %412 ], [ 0, %416 ], [ 0, %440 ], [ 0, %357 ], [ 0, %379 ], [ 0, %354 ], [ 0, %314 ], [ 0, %308 ], !dbg !443
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1022
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1022
  ret i32 %446, !dbg !1023
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenScene_NextCam(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !474 {
    #dbg_value(ptr %0, !473, !DIExpression(), !1028)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1029
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1029
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1030
  br i1 %4, label %18, label %5, !dbg !1031

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1032
  tail call void @DemoCam_SetAnim(ptr noundef %6) #10, !dbg !1033
  tail call void @DemoCam_SetTime(float noundef 0.000000e+00) #10, !dbg !1034
  tail call void @DemoCam_StartAuto() #10, !dbg !1035
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1036
  %8 = load i32, ptr %7, align 4, !dbg !1037
  %9 = add nsw i32 %8, 1, !dbg !1038
  store i32 %9, ptr %7, align 4, !dbg !1039
  %10 = icmp sgt i32 %8, 0, !dbg !1040
  br i1 %10, label %16, label %11, !dbg !1041

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1042
  %13 = sext i32 %9 to i64, !dbg !1043
  %14 = getelementptr inbounds ptr addrspace(271), ptr %12, i64 %13, !dbg !1043
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1044
  br label %16

16:                                               ; preds = %5, %11
  %17 = phi ptr addrspace(271) [ %15, %11 ], [ null, %5 ], !dbg !1045
  store ptr addrspace(271) %17, ptr %2, align 4, !dbg !1045
  br label %18, !dbg !1046

18:                                               ; preds = %1, %16
  %19 = phi i32 [ 1, %16 ], [ 0, %1 ], !dbg !1028
  ret i32 %19, !dbg !1047
}

; Function Attrs: noimplicitfloat
declare !dbg !1048 dso_local void @BtlObjXf_SetMtx(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local void @BtlObjAnim_PlayModel(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1055 dso_local void @BtlObj_SetUnkB30(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1058 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !1062 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local float @DemoCam_GetTime() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local void @StgBlur_SetCenter(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenScene_IsCamEnd() local_unnamed_addr #1 !dbg !610 {
  %1 = tail call float @DemoCam_GetTime() #10, !dbg !1072
    #dbg_value(float %1, !614, !DIExpression(), !1073)
  %2 = tail call float @DemoCam_GetLength() #10, !dbg !1074
  %3 = fcmp oge float %1, %2, !dbg !1075
  %4 = zext i1 %3 to i32, !dbg !1073
  ret i32 %4, !dbg !1076
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @ShenScene_PlaySe(i32 noundef range(i32 61, 65) %0, i32 noundef %1) unnamed_addr #5 !dbg !638 {
    #dbg_value(i32 %0, !637, !DIExpression(), !1077)
    #dbg_value(i32 %1, !642, !DIExpression(), !1077)
  %3 = tail call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 0) #10, !dbg !1078
  %4 = tail call i32 @Snd_PlaySeEx(i32 noundef 2, i32 noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 0) #10, !dbg !1079
  ret void, !dbg !1080
}

; Function Attrs: noimplicitfloat
declare !dbg !1081 dso_local void @DemoCam_SetFixedPose(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1084 dso_local void @DemoCam_AddShake(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1087 dso_local i32 @ScrWarp_Spawn(i32 noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1090 dso_local void @ScrXfade_RequestCapture() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1091 dso_local void @ScrXfade_Start(i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ShenScene_SetState(i32 noundef %0) local_unnamed_addr #6 !dbg !717 {
    #dbg_value(i32 %0, !716, !DIExpression(), !1094)
  %2 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1095
    #dbg_value(ptr addrspace(271) %2, !721, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !1094)
  %3 = icmp eq i32 %0, 3, !dbg !1096
  br i1 %3, label %4, label %8, !dbg !1098

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1099
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1101
  %7 = icmp eq i32 %6, 1, !dbg !1102
  br i1 %7, label %8, label %10, !dbg !1103

8:                                                ; preds = %4, %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1104
  store i32 %0, ptr addrspace(271) %9, align 4, !dbg !1105
  br label %10, !dbg !1106

10:                                               ; preds = %4, %8
  ret void, !dbg !1107
}

; Function Attrs: noimplicitfloat
declare !dbg !1108 dso_local float @DemoCam_GetShakeTime() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ShenScene_GetState() local_unnamed_addr #7 !dbg !773 {
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1109
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 120, !dbg !1110
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1111
  ret i32 %3, !dbg !1112
}

; Function Attrs: noimplicitfloat
declare !dbg !1113 dso_local void @DemoCam_ClearFixed() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1114 dso_local void @Fade_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1118 dso_local i32 @Fade_IsDone(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1121 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1126 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1129 dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1134 dso_local float @DemoCam_GetLength() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenScene_StepLoad(ptr noundef captures(none) %0) #1 !dbg !1135 {
  %2 = alloca [3 x [2 x i32]], align 16, !DIAssignID !1162
    #dbg_assign(i1 poison, !1146, !DIExpression(), !1162, ptr %2, !DIExpression(), !1163)
    #dbg_value(ptr %0, !1140, !DIExpression(), !1164)
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1165
    #dbg_value(ptr addrspace(271) %3, !1141, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1164)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1166
  %5 = load i32, ptr %4, align 4, !dbg !1167
  switch i32 %5, label %133 [
    i32 0, label %6
    i32 1, label %101
  ], !dbg !1168

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1169
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %2, ptr noundef nonnull align 16 dereferenceable(24) @__const.ShenScene_StepLoad.files, i64 24, i1 false), !dbg !1170, !DIAssignID !1171
    #dbg_assign(i1 poison, !1146, !DIExpression(), !1171, ptr %2, !DIExpression(), !1163)
  %7 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1172
  %8 = icmp eq i32 %7, 0, !dbg !1174
  br i1 %8, label %9, label %16, !dbg !1175

9:                                                ; preds = %6
  %10 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #10, !dbg !1176
  %11 = icmp eq ptr %10, null, !dbg !1177
  br i1 %11, label %16, label %12, !dbg !1178

12:                                               ; preds = %9
  store i32 1124080372, ptr %2, align 16, !dbg !1179, !DIAssignID !1181
    #dbg_assign(i32 1124080372, !1146, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1181, ptr %2, !DIExpression(), !1163)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1182
  store i32 1124080373, ptr %13, align 4, !dbg !1183, !DIAssignID !1184
    #dbg_assign(i32 1124080373, !1146, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1184, ptr %13, !DIExpression(), !1163)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1185
  store i32 1124081396, ptr %14, align 8, !dbg !1186, !DIAssignID !1187
    #dbg_assign(i32 1124081396, !1146, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1187, ptr %14, !DIExpression(), !1163)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1188
  store i32 1124081397, ptr %15, align 16, !dbg !1189, !DIAssignID !1190
    #dbg_assign(i32 1124081397, !1146, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1190, ptr %15, !DIExpression(), !1163)
  br label %16, !dbg !1191

16:                                               ; preds = %12, %9, %6
  %17 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1192
  %18 = icmp eq i32 %17, 0, !dbg !1195
  %19 = load ptr addrspace(271), ptr @gShenScene, align 4
  %20 = icmp ne ptr addrspace(271) %19, null
  %21 = select i1 %18, i1 %20, i1 false, !dbg !1196
  br i1 %21, label %22, label %34, !dbg !1196

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 124, !dbg !1197
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1197
  %25 = icmp eq i32 %24, 2, !dbg !1198
  br i1 %25, label %26, label %32, !dbg !1199

26:                                               ; preds = %22
  %27 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !1200
  %28 = icmp eq i32 %27, 0, !dbg !1201
  br i1 %28, label %32, label %29, !dbg !1202

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1203
  store i32 1124081393, ptr %30, align 16, !dbg !1205, !DIAssignID !1206
    #dbg_assign(i32 1124081393, !1146, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1206, ptr %30, !DIExpression(), !1163)
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1207
  store i32 1124081394, ptr %31, align 4, !dbg !1208, !DIAssignID !1209
    #dbg_assign(i32 1124081394, !1146, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1209, ptr %31, !DIExpression(), !1163)
  br label %32, !dbg !1210

32:                                               ; preds = %26, %29, %22
  %33 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1211
  br label %34, !dbg !1211

34:                                               ; preds = %32, %16
  %35 = phi i32 [ %33, %32 ], [ %17, %16 ], !dbg !1211
  %36 = icmp eq i32 %35, 0, !dbg !1213
  %37 = load ptr addrspace(271), ptr @gShenScene, align 4
  br i1 %36, label %44, label %38, !dbg !1214

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 124, !dbg !1215
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1215
  %41 = icmp eq i32 %40, 0, !dbg !1216
  br i1 %41, label %42, label %61, !dbg !1217

42:                                               ; preds = %38
  store i32 1124080372, ptr %2, align 16, !dbg !1218, !DIAssignID !1220
    #dbg_assign(i32 1124080372, !1146, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1220, ptr %2, !DIExpression(), !1163)
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1221
  store i32 1124080373, ptr %43, align 4, !dbg !1222, !DIAssignID !1223
    #dbg_assign(i32 1124080373, !1146, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1223, ptr %43, !DIExpression(), !1163)
  br label %61, !dbg !1224

44:                                               ; preds = %34
  %45 = icmp eq ptr addrspace(271) %37, null
  br i1 %45, label %56, label %46, !dbg !1225

46:                                               ; preds = %44
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 124, !dbg !1227
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1227
  %49 = icmp eq i32 %48, 2, !dbg !1228
  br i1 %49, label %50, label %56, !dbg !1229

50:                                               ; preds = %46
  %51 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !1230
  %52 = icmp eq i32 %51, 0, !dbg !1231
  br i1 %52, label %53, label %61, !dbg !1232

53:                                               ; preds = %50
  %54 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1233
  %55 = icmp eq i32 %54, 0, !dbg !1234
  br i1 %55, label %56, label %61, !dbg !1235

56:                                               ; preds = %46, %44, %53
  %57 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1236
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 124, !dbg !1237
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1237
  %60 = add nsw i32 %59, 404, !dbg !1238
  br label %61, !dbg !1233

61:                                               ; preds = %42, %38, %56, %53, %50
  %62 = phi i32 [ 1124081392, %50 ], [ %60, %56 ], [ 381, %53 ], [ 381, %38 ], [ 381, %42 ], !dbg !1239
    #dbg_value(i32 %62, !1151, !DIExpression(), !1240)
  %63 = tail call ptr @File_Request(i32 noundef %62, ptr noundef null, i32 noundef 0) #10, !dbg !1241
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !1242
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1243
  store ptr addrspace(271) %64, ptr addrspace(271) %65, align 4, !dbg !1244
    #dbg_value(i64 0, !1143, !DIExpression(), !1164)
  %66 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1245
    #dbg_value(ptr addrspace(271) %66, !1153, !DIExpression(), !1246)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 124, !dbg !1247
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1247
  %69 = sext i32 %68 to i64, !dbg !1248
  %70 = getelementptr inbounds [2 x i32], ptr %2, i64 %69, !dbg !1248
  %71 = load i32, ptr %70, align 8, !dbg !1248
  %72 = tail call i32 @BtlRes_Request(i32 noundef 0, i32 noundef %71, i32 noundef -1, i32 noundef -1) #10, !dbg !1249
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !1250
  store i32 %72, ptr addrspace(271) %73, align 4, !dbg !1251
    #dbg_value(i64 1, !1143, !DIExpression(), !1164)
  %74 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1245
    #dbg_value(ptr addrspace(271) %74, !1153, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !1246)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 124, !dbg !1247
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1247
  %77 = sext i32 %76 to i64, !dbg !1248
  %78 = getelementptr inbounds [2 x i32], ptr %2, i64 %77, !dbg !1248
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 4, !dbg !1248
  %80 = load i32, ptr %79, align 4, !dbg !1248
  %81 = tail call i32 @BtlRes_Request(i32 noundef 0, i32 noundef %80, i32 noundef -1, i32 noundef -1) #10, !dbg !1252
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 60, !dbg !1250
  store i32 %81, ptr addrspace(271) %82, align 4, !dbg !1253
    #dbg_value(i64 2, !1143, !DIExpression(), !1164)
  store ptr addrspace(271) null, ptr @entranceObj, align 4, !dbg !1254
  %83 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1255
  %84 = icmp eq i32 %83, 0, !dbg !1257
  %85 = load ptr addrspace(271), ptr @gShenScene, align 4
  %86 = icmp ne ptr addrspace(271) %85, null
  %87 = select i1 %84, i1 %86, i1 false, !dbg !1258
  br i1 %87, label %88, label %97, !dbg !1258

88:                                               ; preds = %61
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 124, !dbg !1259
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1259
  %91 = icmp eq i32 %90, 2, !dbg !1260
  br i1 %91, label %92, label %97, !dbg !1261

92:                                               ; preds = %88
  %93 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !1262
  %94 = icmp eq i32 %93, 0, !dbg !1263
  br i1 %94, label %97, label %95, !dbg !1264

95:                                               ; preds = %92
  %96 = tail call i32 @BtlRes_Request(i32 noundef 0, i32 noundef 1124081395, i32 noundef -1, i32 noundef -1) #10, !dbg !1265
  br label %97, !dbg !1266

97:                                               ; preds = %61, %88, %92, %95
  %98 = phi i32 [ %96, %95 ], [ -1, %92 ], [ -1, %88 ], [ -1, %61 ], !dbg !1267
  store i32 %98, ptr @entranceSlot, align 4, !dbg !1268
  %99 = load i32, ptr %4, align 4, !dbg !1269
  %100 = add nsw i32 %99, 1, !dbg !1270
  store i32 %100, ptr %4, align 4, !dbg !1271
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1272
  br label %133, !dbg !1273

101:                                              ; preds = %1
  %102 = tail call i32 @File_UpdateRequests() #10, !dbg !1274
  %103 = icmp eq i32 %102, 0, !dbg !1276
  br i1 %103, label %133, label %104, !dbg !1277

104:                                              ; preds = %101
    #dbg_value(i32 0, !1143, !DIExpression(), !1164)
  %105 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1278
    #dbg_value(ptr addrspace(271) %105, !1142, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1164)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 20, !dbg !1281
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1281
  %108 = tail call ptr @BtlRes_GetSlot(i32 noundef %107) #10, !dbg !1282
    #dbg_value(ptr addrspace(271) poison, !1144, !DIExpression(), !1164)
  %109 = tail call i32 @BtlObj_Create(i32 noundef 1, ptr noundef %108, i32 noundef 1) #10, !dbg !1283
  store i32 %109, ptr addrspace(271) %106, align 4, !dbg !1286
  %110 = tail call ptr @BtlObj_Get(i32 noundef %109) #10, !dbg !1287
  %111 = addrspacecast ptr %110 to ptr addrspace(271), !dbg !1288
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 24, !dbg !1289
  store ptr addrspace(271) %111, ptr addrspace(271) %112, align 4, !dbg !1290
    #dbg_value(i32 1, !1143, !DIExpression(), !1164)
  %113 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1278
    #dbg_value(ptr addrspace(271) %113, !1142, !DIExpression(DW_OP_plus_uconst, 52, DW_OP_stack_value), !1164)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 60, !dbg !1281
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1281
  %116 = tail call ptr @BtlRes_GetSlot(i32 noundef %115) #10, !dbg !1291
  %117 = tail call i32 @BtlObj_Create(i32 noundef 3, ptr noundef %116, i32 noundef 1) #10, !dbg !1292
  store i32 %117, ptr addrspace(271) %114, align 4, !dbg !1286
  %118 = tail call ptr @BtlObj_Get(i32 noundef %117) #10, !dbg !1294
  %119 = addrspacecast ptr %118 to ptr addrspace(271), !dbg !1295
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 64, !dbg !1289
  store ptr addrspace(271) %119, ptr addrspace(271) %120, align 4, !dbg !1296
    #dbg_value(i32 2, !1143, !DIExpression(), !1164)
  %121 = load i32, ptr @entranceSlot, align 4, !dbg !1297
  %122 = icmp sgt i32 %121, -1, !dbg !1298
  br i1 %122, label %123, label %133, !dbg !1299

123:                                              ; preds = %104
  %124 = tail call ptr @BtlRes_GetSlot(i32 noundef %121) #10, !dbg !1300
  %125 = addrspacecast ptr %124 to ptr addrspace(271), !dbg !1301
    #dbg_value(ptr addrspace(271) %125, !1156, !DIExpression(), !1302)
  %126 = icmp eq ptr addrspace(271) %125, null, !dbg !1303
  br i1 %126, label %133, label %127, !dbg !1304

127:                                              ; preds = %123
  %128 = tail call i32 @BtlObj_Create(i32 noundef 1, ptr noundef %124, i32 noundef 1) #10, !dbg !1305
    #dbg_value(i32 %128, !1159, !DIExpression(), !1306)
  %129 = icmp sgt i32 %128, -1, !dbg !1307
  br i1 %129, label %130, label %133, !dbg !1309

130:                                              ; preds = %127
  %131 = tail call ptr @BtlObj_Get(i32 noundef %128) #10, !dbg !1310
  %132 = addrspacecast ptr %131 to ptr addrspace(271), !dbg !1311
  store ptr addrspace(271) %132, ptr @entranceObj, align 4, !dbg !1312
  br label %133, !dbg !1313

133:                                              ; preds = %1, %104, %127, %130, %123, %101, %97
  %134 = phi i32 [ 1, %104 ], [ 0, %97 ], [ 0, %101 ], [ 1, %123 ], [ 1, %130 ], [ 1, %127 ], [ 1, %1 ], !dbg !1164
  ret i32 %134, !dbg !1314
}

; Function Attrs: noimplicitfloat
declare !dbg !1315 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1319 dso_local i32 @BtlRes_Request(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1322 dso_local i32 @File_UpdateRequests() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1324 dso_local ptr @BtlRes_GetSlot(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1327 dso_local i32 @BtlObj_Create(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1330 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenScene_InitCams(ptr noundef captures(none) initializes((12, 20)) %0) local_unnamed_addr #1 !dbg !1333 {
    #dbg_value(ptr %0, !1337, !DIExpression(), !1345)
  %2 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1346
    #dbg_value(ptr addrspace(271) %2, !1338, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1345)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1347
    #dbg_value(ptr addrspace(271) poison, !1339, !DIExpression(), !1345)
    #dbg_value(i32 0, !1340, !DIExpression(), !1345)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24
    #dbg_value(i32 0, !1340, !DIExpression(), !1345)
    #dbg_value(i64 0, !1340, !DIExpression(), !1345)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1348
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2312, !dbg !1349
    #dbg_value(ptr addrspace(271) %6, !1341, !DIExpression(), !1350)
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1351
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1353
  br i1 %8, label %9, label %20, !dbg !1354

9:                                                ; preds = %1
  %10 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1355
  %11 = icmp eq i32 %10, 0, !dbg !1356
  br i1 %11, label %12, label %17, !dbg !1357

12:                                               ; preds = %9
  %13 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #10, !dbg !1358
  %14 = icmp eq ptr %13, null, !dbg !1359
  br i1 %14, label %20, label %15, !dbg !1360

15:                                               ; preds = %12
  %16 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1361
  br label %17, !dbg !1360

17:                                               ; preds = %15, %9
  %18 = phi ptr addrspace(271) [ %16, %15 ], [ %5, %9 ], !dbg !1361
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 176, !dbg !1362
    #dbg_value(ptr addrspace(271) %19, !1341, !DIExpression(), !1350)
  br label %20, !dbg !1363

20:                                               ; preds = %17, %12, %1
  %21 = phi ptr addrspace(271) [ %6, %1 ], [ %19, %17 ], [ %6, %12 ], !dbg !1364
    #dbg_value(ptr addrspace(271) %21, !1341, !DIExpression(), !1350)
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1365
  store ptr addrspace(271) %22, ptr %3, align 4, !dbg !1366
    #dbg_value(i64 1, !1340, !DIExpression(), !1345)
  %23 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1348
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2312, !dbg !1367
    #dbg_value(ptr addrspace(271) %24, !1341, !DIExpression(), !1350)
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1351
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !1368
  br i1 %26, label %27, label %38, !dbg !1369

27:                                               ; preds = %20
  %28 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1355
  %29 = icmp eq i32 %28, 0, !dbg !1370
  br i1 %29, label %30, label %35, !dbg !1371

30:                                               ; preds = %27
  %31 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #10, !dbg !1358
  %32 = icmp eq ptr %31, null, !dbg !1372
  br i1 %32, label %38, label %33, !dbg !1373

33:                                               ; preds = %30
  %34 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1361
  br label %35, !dbg !1373

35:                                               ; preds = %33, %27
  %36 = phi ptr addrspace(271) [ %34, %33 ], [ %23, %27 ], !dbg !1361
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 176, !dbg !1374
    #dbg_value(ptr addrspace(271) %37, !1341, !DIExpression(), !1350)
  br label %38, !dbg !1363

38:                                               ; preds = %35, %30, %20
  %39 = phi ptr addrspace(271) [ %24, %20 ], [ %37, %35 ], [ %24, %30 ], !dbg !1375
    #dbg_value(ptr addrspace(271) %39, !1341, !DIExpression(), !1350)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !1376
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1377
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1378
  store ptr addrspace(271) %41, ptr %42, align 4, !dbg !1379
    #dbg_value(i64 2, !1340, !DIExpression(), !1345)
  %43 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1380
    #dbg_value(ptr addrspace(271) %43, !1339, !DIExpression(), !1345)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1381
  store i32 0, ptr %44, align 4, !dbg !1382
  %45 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !1383
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1384
  store ptr addrspace(271) %45, ptr %46, align 4, !dbg !1385
  ret void, !dbg !1386
}

; Function Attrs: noimplicitfloat
declare !dbg !1387 dso_local void @DemoCam_SetAnim(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local void @DemoCam_SetTime(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1391 dso_local void @DemoCam_StartAuto() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenScene_RunSeq() local_unnamed_addr #1 !dbg !1392 {
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1395
    #dbg_value(ptr addrspace(271) %1, !1394, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !1396)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 116, !dbg !1397
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1397
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1399
  br i1 %4, label %11, label %5, !dbg !1400

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 92, !dbg !1401
    #dbg_value(ptr addrspace(271) %6, !1394, !DIExpression(), !1396)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1402
  %p32fix.1 = addrspacecast ptr addrspace(271) %3 to ptr
  %8 = tail call i32 %p32fix.1(ptr noundef %7) #10, !dbg !1405
  %9 = icmp eq i32 %8, 0, !dbg !1406
  br i1 %9, label %11, label %10, !dbg !1407

10:                                               ; preds = %5
  store ptr addrspace(271) null, ptr addrspace(271) %2, align 4, !dbg !1408
  br label %11, !dbg !1409

11:                                               ; preds = %0, %10, %5
  %12 = phi i32 [ 0, %5 ], [ 1, %10 ], [ 1, %0 ], !dbg !1396
  ret i32 %12, !dbg !1410
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenScene_StartSeq() local_unnamed_addr #1 !dbg !1411 {
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1414
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 92, !dbg !1415
    #dbg_value(ptr addrspace(271) %2, !1413, !DIExpression(), !1416)
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1417
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 32) #10, !dbg !1418
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 116, !dbg !1419
  store ptr addrspace(271) addrspacecast (ptr @ShenScene_StepSeq to ptr addrspace(271)), ptr addrspace(271) %5, align 4, !dbg !1420
    #dbg_value(ptr %3, !1337, !DIExpression(), !1421)
  %6 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1423
    #dbg_value(ptr addrspace(271) %6, !1338, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1421)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1424
    #dbg_value(ptr addrspace(271) poison, !1339, !DIExpression(), !1421)
    #dbg_value(i32 0, !1340, !DIExpression(), !1421)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24
    #dbg_value(i32 0, !1340, !DIExpression(), !1421)
    #dbg_value(i64 0, !1340, !DIExpression(), !1421)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1425
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2312, !dbg !1426
    #dbg_value(ptr addrspace(271) %10, !1341, !DIExpression(), !1427)
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1428
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1429
  br i1 %12, label %13, label %24, !dbg !1430

13:                                               ; preds = %0
  %14 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1431
  %15 = icmp eq i32 %14, 0, !dbg !1432
  br i1 %15, label %16, label %21, !dbg !1433

16:                                               ; preds = %13
  %17 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #10, !dbg !1434
  %18 = icmp eq ptr %17, null, !dbg !1435
  br i1 %18, label %24, label %19, !dbg !1436

19:                                               ; preds = %16
  %20 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1437
  br label %21, !dbg !1436

21:                                               ; preds = %19, %13
  %22 = phi ptr addrspace(271) [ %20, %19 ], [ %9, %13 ], !dbg !1437
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 176, !dbg !1438
    #dbg_value(ptr addrspace(271) %23, !1341, !DIExpression(), !1427)
  br label %24, !dbg !1439

24:                                               ; preds = %21, %16, %0
  %25 = phi ptr addrspace(271) [ %10, %0 ], [ %23, %21 ], [ %10, %16 ], !dbg !1440
    #dbg_value(ptr addrspace(271) %25, !1341, !DIExpression(), !1427)
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1441
  store ptr addrspace(271) %26, ptr %7, align 4, !dbg !1442
    #dbg_value(i64 1, !1340, !DIExpression(), !1421)
  %27 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1425
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 2312, !dbg !1443
    #dbg_value(ptr addrspace(271) %28, !1341, !DIExpression(), !1427)
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1428
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !1444
  br i1 %30, label %31, label %42, !dbg !1445

31:                                               ; preds = %24
  %32 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1431
  %33 = icmp eq i32 %32, 0, !dbg !1446
  br i1 %33, label %34, label %39, !dbg !1447

34:                                               ; preds = %31
  %35 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #10, !dbg !1434
  %36 = icmp eq ptr %35, null, !dbg !1448
  br i1 %36, label %42, label %37, !dbg !1449

37:                                               ; preds = %34
  %38 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1437
  br label %39, !dbg !1449

39:                                               ; preds = %37, %31
  %40 = phi ptr addrspace(271) [ %38, %37 ], [ %27, %31 ], !dbg !1437
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 176, !dbg !1450
    #dbg_value(ptr addrspace(271) %41, !1341, !DIExpression(), !1427)
  br label %42, !dbg !1439

42:                                               ; preds = %24, %34, %39
  %43 = phi ptr addrspace(271) [ %28, %24 ], [ %41, %39 ], [ %28, %34 ], !dbg !1451
    #dbg_value(ptr addrspace(271) %43, !1341, !DIExpression(), !1427)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !1452
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1453
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1454
  store ptr addrspace(271) %45, ptr %46, align 4, !dbg !1455
    #dbg_value(i64 2, !1340, !DIExpression(), !1421)
  %47 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1456
    #dbg_value(ptr addrspace(271) %47, !1339, !DIExpression(), !1421)
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1457
  store i32 0, ptr %48, align 4, !dbg !1458
  %49 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !1459
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1460
  store ptr addrspace(271) %49, ptr %50, align 4, !dbg !1461
  ret void, !dbg !1462
}

; Function Attrs: noimplicitfloat
declare !dbg !1463 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ShenScene_Nop() local_unnamed_addr #8 !dbg !1466 {
  ret void, !dbg !1467
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ShenScene_Nop2() local_unnamed_addr #8 !dbg !1468 {
  ret void, !dbg !1469
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @ShenScene_Update() local_unnamed_addr #1 !dbg !1470 {
  %1 = tail call ptr @Battle_GetWork() #10, !dbg !1471
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1473
  %3 = load i64, ptr %2, align 8, !dbg !1473
  %4 = and i64 %3, 256, !dbg !1474
  %5 = icmp eq i64 %4, 0, !dbg !1475
  br i1 %5, label %6, label %21, !dbg !1476

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1477
    #dbg_value(ptr addrspace(271) %7, !1394, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !1481)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 116, !dbg !1482
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1482
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1483
  br i1 %10, label %18, label %11, !dbg !1484

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 92, !dbg !1485
    #dbg_value(ptr addrspace(271) %12, !1394, !DIExpression(), !1481)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1486
  %p32fix.2 = addrspacecast ptr addrspace(271) %9 to ptr
  %14 = tail call i32 %p32fix.2(ptr noundef %13) #10, !dbg !1487
  %15 = icmp eq i32 %14, 0, !dbg !1488
  br i1 %15, label %21, label %16, !dbg !1489

16:                                               ; preds = %11
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !1490
  %17 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1491
  br label %18, !dbg !1494

18:                                               ; preds = %16, %6
  %19 = phi ptr addrspace(271) [ %17, %16 ], [ %7, %6 ], !dbg !1491
    #dbg_value(i32 2, !716, !DIExpression(), !1495)
    #dbg_value(ptr addrspace(271) %19, !721, !DIExpression(DW_OP_plus_uconst, 92, DW_OP_stack_value), !1495)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 120, !dbg !1496
  store i32 2, ptr addrspace(271) %20, align 4, !dbg !1497
  br label %21, !dbg !1498

21:                                               ; preds = %11, %18, %0
  %22 = tail call i32 @DemoCam_IsActive() #10, !dbg !1499
  %23 = icmp eq i32 %22, 0, !dbg !1501
  br i1 %23, label %26, label %24, !dbg !1502

24:                                               ; preds = %21
  %25 = tail call i32 @DemoCam_Update() #10, !dbg !1503
  br label %26, !dbg !1505

26:                                               ; preds = %24, %21
  %27 = tail call ptr @Battle_GetWork() #10, !dbg !1506
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 6640, !dbg !1508
  %29 = load i64, ptr %28, align 8, !dbg !1508
  %30 = and i64 %29, 256, !dbg !1509
  %31 = icmp eq i64 %30, 0, !dbg !1510
  br i1 %31, label %32, label %150, !dbg !1511

32:                                               ; preds = %26
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1512
  tail call void @BtlObj_UpdateAll() #10, !dbg !1514
  %33 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !1515
  %34 = icmp eq i32 %33, 0, !dbg !1518
  %35 = load ptr addrspace(271), ptr @gShenScene, align 4
  %36 = icmp ne ptr addrspace(271) %35, null
  %37 = select i1 %34, i1 %36, i1 false, !dbg !1519
  br i1 %37, label %38, label %50, !dbg !1519

38:                                               ; preds = %32
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 124, !dbg !1520
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1520
  %41 = icmp eq i32 %40, 2, !dbg !1521
  br i1 %41, label %42, label %50, !dbg !1522

42:                                               ; preds = %38
  %43 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !1523
  %44 = icmp eq i32 %43, 0, !dbg !1524
  %45 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1525
  br i1 %44, label %50, label %46, !dbg !1548

46:                                               ; preds = %42
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 132, !dbg !1549
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1549
  %49 = sitofp i32 %48 to float, !dbg !1550
  tail call fastcc void @SpaceWish_Direct(float noundef %49) #11, !dbg !1551
  br label %141, !dbg !1551

50:                                               ; preds = %32, %38, %42
  %51 = phi ptr addrspace(271) [ %35, %32 ], [ %35, %38 ], [ %45, %42 ], !dbg !1525
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 24, !dbg !1552
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1553
    #dbg_value(ptr addrspace(271) %53, !1528, !DIExpression(), !1554)
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !1555
  br i1 %54, label %141, label %55, !dbg !1557

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 24, !dbg !1558
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1559
    #dbg_value(ptr addrspace(271) %57, !1529, !DIExpression(), !1554)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !1560
  br i1 %58, label %141, label %59, !dbg !1562

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 108, !dbg !1563
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1564
    #dbg_value(i32 %61, !1530, !DIExpression(), !1554)
  %62 = add i32 %61, -16385, !dbg !1565
  %63 = icmp ult i32 %62, -16225, !dbg !1565
  br i1 %63, label %141, label %64, !dbg !1565

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 144, !dbg !1567
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1567
  %67 = icmp eq i32 %66, 1414417479, !dbg !1569
  br i1 %67, label %68, label %141, !dbg !1570

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 148, !dbg !1571
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1571
  %71 = icmp eq i32 %70, 1, !dbg !1572
  br i1 %71, label %72, label %141, !dbg !1573

72:                                               ; preds = %68
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 152, !dbg !1574
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1575
    #dbg_value(i32 %74, !1531, !DIExpression(), !1554)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 156, !dbg !1576
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1577
    #dbg_value(i32 %76, !1532, !DIExpression(), !1554)
  %77 = add nsw i32 %61, -160, !dbg !1578
  %78 = lshr i32 %77, 3, !dbg !1580
  %79 = icmp ugt i32 %74, %78, !dbg !1581
  %80 = icmp ult i32 %76, 148
  %81 = select i1 %79, i1 true, i1 %80, !dbg !1582
  br i1 %81, label %141, label %82, !dbg !1582

82:                                               ; preds = %72
  %83 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 1) #10, !dbg !1583
    #dbg_value(i32 %83, !1535, !DIExpression(), !1554)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 160, !dbg !1584
    #dbg_value(ptr addrspace(271) %84, !1534, !DIExpression(), !1554)
    #dbg_value(i32 0, !1533, !DIExpression(), !1554)
  %85 = icmp eq i32 %74, 0, !dbg !1585
  br i1 %85, label %141, label %86, !dbg !1586

86:                                               ; preds = %82
  %87 = add i32 %76, -100
  %88 = icmp ne i32 %83, 0
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %61
  %90 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1587
  br label %91, !dbg !1586

91:                                               ; preds = %137, %86
  %92 = phi ptr addrspace(271) [ %90, %86 ], [ %138, %137 ], !dbg !1587
  %93 = phi i32 [ 0, %86 ], [ %139, %137 ]
    #dbg_value(i32 %93, !1533, !DIExpression(), !1554)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 132, !dbg !1588
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1588
  %96 = getelementptr inbounds nuw %struct.ShenGlint, ptr addrspace(271) %84, i32 %93, !dbg !1589
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !1590
  %98 = load i16, ptr addrspace(271) %97, align 4, !dbg !1590
  %99 = zext i16 %98 to i32, !dbg !1589
  %100 = add i32 %95, %99, !dbg !1591
  %101 = and i32 %100, 127, !dbg !1592
    #dbg_value(i32 %101, !1539, !DIExpression(), !1593)
    #dbg_value(i32 0, !1540, !DIExpression(), !1593)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 6, !dbg !1594
  %103 = load i16, ptr addrspace(271) %102, align 2, !dbg !1594
  %104 = icmp eq i16 %103, 3, !dbg !1596
  br i1 %104, label %105, label %137, !dbg !1597

105:                                              ; preds = %91
  %106 = load i32, ptr addrspace(271) %96, align 4, !dbg !1598
  %107 = and i32 %106, 3, !dbg !1599
  %108 = icmp ne i32 %107, 0, !dbg !1600
  %109 = icmp ugt i32 %106, %87
  %110 = select i1 %108, i1 true, i1 %109, !dbg !1601
  br i1 %110, label %137, label %111, !dbg !1601

111:                                              ; preds = %105
  %112 = icmp samesign ult i32 %101, 17
  %113 = select i1 %88, i1 %112, i1 false, !dbg !1602
  br i1 %113, label %114, label %127, !dbg !1602

114:                                              ; preds = %111
  %115 = icmp samesign ult i32 %101, 9, !dbg !1603
  %116 = sub nuw nsw i32 16, %101, !dbg !1604
  %117 = select i1 %115, i32 %101, i32 %116, !dbg !1604
    #dbg_value(i32 %117, !1541, !DIExpression(), !1605)
  %118 = icmp samesign ugt i32 %117, 6, !dbg !1606
  br i1 %118, label %127, label %119, !dbg !1607

119:                                              ; preds = %114
  %120 = icmp samesign ugt i32 %117, 4, !dbg !1608
  br i1 %120, label %127, label %121, !dbg !1609

121:                                              ; preds = %119
  %122 = icmp samesign ugt i32 %117, 2, !dbg !1610
  %123 = select i1 %122, i32 1, i32 10, !dbg !1611
  %124 = uitofp nneg i32 %123 to float, !dbg !1612
  %125 = fadd float %124, 5.000000e-01, !dbg !1613
  %126 = fmul float %125, 6.250000e-02, !dbg !1614
  br label %127, !dbg !1615

127:                                              ; preds = %121, %119, %114, %111
  %128 = phi float [ 3.125000e-02, %111 ], [ 4.687500e-01, %114 ], [ %126, %121 ], [ 2.187500e-01, %119 ], !dbg !1593
    #dbg_value(i32 poison, !1540, !DIExpression(), !1593)
    #dbg_value(i32 0, !1536, !DIExpression(), !1593)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %106, !dbg !1616
    #dbg_value(ptr addrspace(271) %129, !1544, !DIExpression(), !1617)
  store float %128, ptr addrspace(271) %129, align 4, !dbg !1618
    #dbg_value(i32 1, !1536, !DIExpression(), !1593)
  %130 = load i32, ptr addrspace(271) %96, align 4, !dbg !1619
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %130, !dbg !1616
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !1620
    #dbg_value(ptr addrspace(271) %132, !1544, !DIExpression(), !1617)
  store float %128, ptr addrspace(271) %132, align 4, !dbg !1621
    #dbg_value(i32 2, !1536, !DIExpression(), !1593)
  %133 = load i32, ptr addrspace(271) %96, align 4, !dbg !1619
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %133, !dbg !1616
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 96, !dbg !1622
    #dbg_value(ptr addrspace(271) %135, !1544, !DIExpression(), !1617)
  store float %128, ptr addrspace(271) %135, align 4, !dbg !1623
    #dbg_value(i32 3, !1536, !DIExpression(), !1593)
  %136 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1587
  br label %137, !dbg !1624

137:                                              ; preds = %127, %105, %91
  %138 = phi ptr addrspace(271) [ %136, %127 ], [ %92, %91 ], [ %92, %105 ]
  %139 = add nuw nsw i32 %93, 1, !dbg !1624
    #dbg_value(i32 %139, !1533, !DIExpression(), !1554)
  %140 = icmp eq i32 %139, %74, !dbg !1625
  br i1 %140, label %141, label %91, !dbg !1626, !llvm.loop !1627

141:                                              ; preds = %137, %82, %72, %68, %64, %59, %55, %50, %46
  tail call void @BtlObj_UpdateVisibility(i32 noundef 0) #10, !dbg !1630
  tail call void @BtlObj_FinishVisibility(i32 noundef 0) #10, !dbg !1631
  tail call void @BtlStage_Update() #10, !dbg !1632
  tail call void @BtlScene_Update() #10, !dbg !1633
  %142 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1634
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 128, !dbg !1635
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !1636
  %145 = fadd float %144, 2.000000e+00, !dbg !1637
  store float %145, ptr addrspace(271) %143, align 4, !dbg !1638
  %146 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1639
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 132, !dbg !1640
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1641
  %149 = add nsw i32 %148, 1, !dbg !1642
  store i32 %149, ptr addrspace(271) %147, align 4, !dbg !1643
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !1644
  br label %150, !dbg !1645

150:                                              ; preds = %141, %26
  tail call fastcc void @ShenScene_DrawFrame() #11, !dbg !1646
  ret i32 0, !dbg !1647
}

; Function Attrs: noimplicitfloat
declare !dbg !1648 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1662 dso_local i32 @DemoCam_IsActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1663 dso_local i32 @DemoCam_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1664 dso_local void @Dbg_ProfMark(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1665 dso_local void @BtlObj_UpdateAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @SpaceWish_Direct(float noundef %0) unnamed_addr #1 !dbg !250 {
    #dbg_value(float %0, !255, !DIExpression(), !1666)
  %2 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1667
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1668
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1669
    #dbg_value(ptr addrspace(271) %4, !256, !DIExpression(), !1666)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1670
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1671
    #dbg_value(ptr addrspace(271) %6, !257, !DIExpression(), !1666)
  %7 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 1) #10, !dbg !1672
    #dbg_value(i32 %7, !261, !DIExpression(), !1666)
  %8 = load i32, ptr @spaceCueFrame, align 4, !dbg !1673
  %9 = sitofp i32 %8 to float, !dbg !1674
  %10 = fsub float %0, %9, !dbg !1674
  %11 = fptosi float %10 to i32, !dbg !1675
  %12 = icmp sgt i32 %8, -1, !dbg !1674
  %13 = select i1 %12, i32 %11, i32 -1, !dbg !1674
    #dbg_value(i32 %13, !262, !DIExpression(), !1666)
  %14 = icmp slt i32 %13, 0, !dbg !1676
  %15 = icmp eq i32 %7, 0, !dbg !1666
  br i1 %14, label %29, label %16, !dbg !1677

16:                                               ; preds = %1
  br i1 %15, label %33, label %17, !dbg !1678

17:                                               ; preds = %16
  %18 = uitofp nneg i32 %13 to float, !dbg !1679
  %19 = fadd float %18, -2.600000e+01, !dbg !1680
  %20 = fdiv float %19, 8.400000e+01, !dbg !1681
    #dbg_value(float %20, !1682, !DIExpression(), !1687)
  %21 = fcmp olt float %20, 0.000000e+00, !dbg !1689
  br i1 %21, label %30, label %22, !dbg !1691

22:                                               ; preds = %17
  %23 = fcmp ogt float %20, 1.000000e+00, !dbg !1692
  br i1 %23, label %30, label %24, !dbg !1694

24:                                               ; preds = %22
  %25 = fmul float %20, %20, !dbg !1695
  %26 = fmul float %20, 2.000000e+00, !dbg !1696
  %27 = fsub float 3.000000e+00, %26, !dbg !1697
  %28 = fmul float %25, %27, !dbg !1698
  br label %30, !dbg !1699

29:                                               ; preds = %1
    #dbg_value(float 1.000000e+00, !263, !DIExpression(), !1666)
    #dbg_value(float 0.000000e+00, !264, !DIExpression(), !1666)
  br i1 %15, label %47, label %37, !dbg !1700

30:                                               ; preds = %17, %22, %24
  %31 = phi float [ 1.000000e+00, %22 ], [ 0.000000e+00, %17 ], [ %28, %24 ]
    #dbg_value(float %31, !263, !DIExpression(), !1666)
  %32 = fsub float 1.000000e+00, %31, !dbg !1701
    #dbg_value(float %32, !264, !DIExpression(), !1666)
    #dbg_value(float poison, !265, !DIExpression(), !1666)
  br label %37, !dbg !1702

33:                                               ; preds = %16
  %34 = icmp samesign ugt i32 %13, 67, !dbg !1703
  %35 = uitofp i1 %34 to float, !dbg !1704
    #dbg_value(float %35, !263, !DIExpression(), !1666)
  %36 = fsub float 1.000000e+00, %35, !dbg !1705
    #dbg_value(float %36, !264, !DIExpression(), !1666)
    #dbg_value(float 0.000000e+00, !265, !DIExpression(), !1666)
  br label %47, !dbg !1706

37:                                               ; preds = %29, %30
  %38 = phi float [ %32, %30 ], [ 0.000000e+00, %29 ]
  %39 = fmul float %0, 0x3FA6872B00000000, !dbg !1707
  %40 = tail call float @Mathf_Sin(float noundef %39) #10, !dbg !1708
  %41 = fmul float %40, 0x3FC5C28F40000000, !dbg !1709
  %42 = fmul float %38, 2.500000e-01, !dbg !1710
  %43 = fmul float %0, 0x3F989374A0000000, !dbg !1711
  %44 = tail call float @Mathf_Sin(float noundef %43) #10, !dbg !1712
  %45 = fmul float %44, 0x3FBAE147A0000000, !dbg !1713
  %46 = fsub float %45, %42, !dbg !1714
  br label %47, !dbg !1715

47:                                               ; preds = %29, %33, %37
  %48 = phi float [ %41, %37 ], [ 0.000000e+00, %33 ], [ 0.000000e+00, %29 ]
  %49 = phi float [ %38, %37 ], [ %36, %33 ], [ 0.000000e+00, %29 ]
  %50 = phi i1 [ true, %37 ], [ false, %33 ], [ false, %29 ]
  %51 = phi float [ %46, %37 ], [ 0.000000e+00, %33 ], [ 0.000000e+00, %29 ], !dbg !1716
    #dbg_value(float %51, !266, !DIExpression(), !1666)
  %52 = fadd float %51, 0x3FF921FB40000000, !dbg !1717
  %53 = tail call float @Mathf_Sin(float noundef %52) #10, !dbg !1718
    #dbg_value(float %53, !267, !DIExpression(), !1666)
  %54 = tail call float @Mathf_Sin(float noundef %51) #10, !dbg !1719
    #dbg_value(float %54, !268, !DIExpression(), !1666)
  %55 = load i32, ptr @orbitFrame, align 4, !dbg !1720
  %56 = icmp sgt i32 %55, -1, !dbg !1721
    #dbg_value(i1 %56, !269, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1666)
  %57 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !1722
  %58 = icmp ne ptr addrspace(271) %57, null, !dbg !1723
  %59 = icmp sgt i32 %13, -1
  %60 = and i1 %59, %58, !dbg !1724
  %61 = and i1 %50, %60, !dbg !1724
  br i1 %61, label %62, label %67, !dbg !1724

62:                                               ; preds = %47
  %63 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1725
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 92, !dbg !1726
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1727
  %66 = icmp eq i32 %65, 1, !dbg !1728
  br label %67

67:                                               ; preds = %62, %47
  %68 = phi i1 [ false, %47 ], [ %66, %62 ], !dbg !1666
    #dbg_value(i1 %68, !270, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1666)
  %69 = select i1 %56, i1 true, i1 %68, !dbg !1729
  %70 = xor i1 %69, true, !dbg !1729
  %71 = and i1 %59, %70, !dbg !1729
  br i1 %71, label %72, label %77, !dbg !1729

72:                                               ; preds = %67
  %73 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !1730
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 92, !dbg !1731
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1732
  %76 = icmp slt i32 %75, 5, !dbg !1733
  br label %77

77:                                               ; preds = %72, %67
  %78 = phi i1 [ false, %67 ], [ %76, %72 ], !dbg !1666
    #dbg_value(i1 %78, !271, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1666)
  %79 = icmp ne ptr addrspace(271) %4, null, !dbg !1734
  %80 = icmp ne ptr addrspace(271) %6, null
  %81 = select i1 %79, i1 %80, i1 false, !dbg !1736
  br i1 %81, label %82, label %679, !dbg !1736

82:                                               ; preds = %77
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2624, !dbg !1737
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1738
  %85 = and i32 %84, -805306385, !dbg !1739
  store i32 %85, ptr addrspace(271) %83, align 4, !dbg !1740
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2624, !dbg !1741
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1742
  %88 = and i32 %87, -805306385, !dbg !1743
  store i32 %88, ptr addrspace(271) %86, align 4, !dbg !1744
  %89 = icmp eq ptr addrspace(271) %57, null, !dbg !1745
  br i1 %89, label %96, label %90, !dbg !1747

90:                                               ; preds = %82
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 2624, !dbg !1748
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1750
  %93 = and i32 %92, -805306387, !dbg !1751
  store i32 %93, ptr addrspace(271) %91, align 4, !dbg !1752
  br i1 %68, label %94, label %127, !dbg !1753

94:                                               ; preds = %90
  %95 = or disjoint i32 %93, 2, !dbg !1755
  store i32 %95, ptr addrspace(271) %91, align 4, !dbg !1756
  br label %97, !dbg !1757

96:                                               ; preds = %82
  br i1 %68, label %97, label %127, !dbg !1757

97:                                               ; preds = %94, %96
  %98 = tail call ptr @getenv(ptr noundef nonnull @.str) #10, !dbg !1758
  %99 = icmp ne ptr %98, null, !dbg !1759
  %100 = and i32 %13, 15
  %101 = icmp eq i32 %100, 0
  %102 = and i1 %101, %99, !dbg !1760
  br i1 %102, label %103, label %127, !dbg !1760

103:                                              ; preds = %97
  %104 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !1761
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1761
  %106 = tail call ptr @BtlObj_GetNode(ptr noundef %105, i32 noundef 5) #10, !dbg !1762
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !1763
    #dbg_value(ptr addrspace(271) %107, !272, !DIExpression(), !1764)
  %108 = icmp eq ptr addrspace(271) %107, null, !dbg !1765
  br i1 %108, label %127, label %109, !dbg !1766

109:                                              ; preds = %103
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 64, !dbg !1767
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 72, !dbg !1767
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !1768
    #dbg_value(float %112, !275, !DIExpression(), !1769)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 68, !dbg !1770
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !1771
    #dbg_value(float %114, !278, !DIExpression(), !1769)
  %115 = load float, ptr addrspace(271) %110, align 4, !dbg !1772
    #dbg_value(float %115, !279, !DIExpression(), !1769)
  %116 = tail call float @DemoCam_GetTime() #10, !dbg !1773
    #dbg_value(float %116, !280, !DIExpression(), !1769)
  %117 = load ptr addrspace(271), ptr @entranceObj, align 4, !dbg !1774
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 3192, !dbg !1775
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !1776
    #dbg_value(float %119, !281, !DIExpression(), !1769)
    #dbg_value(i32 %13, !282, !DIExpression(), !1769)
    #dbg_value(ptr @.str.7, !283, !DIExpression(), !1769)
  %120 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !1777
    #dbg_value(ptr %120, !284, !DIExpression(), !1769)
  %121 = fpext float %119 to double, !dbg !1778
  %122 = fpext float %116 to double, !dbg !1779
  %123 = fpext float %115 to double, !dbg !1780
  %124 = fpext float %114 to double, !dbg !1781
  %125 = fpext float %112 to double, !dbg !1782
  %126 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %120, ptr noundef nonnull @.str.7, i32 noundef %13, double noundef %121, double noundef %122, double noundef %123, double noundef %124, double noundef %125) #10, !dbg !1783
  br label %127, !dbg !1784

127:                                              ; preds = %90, %103, %109, %97, %96
  br i1 %56, label %128, label %174, !dbg !1785

128:                                              ; preds = %127
  %129 = load i32, ptr @orbitFrame, align 4, !dbg !1786
  %130 = sitofp i32 %129 to float, !dbg !1786
  %131 = fsub float %0, %130, !dbg !1787
    #dbg_value(float %131, !285, !DIExpression(), !1788)
  %132 = load i32, ptr @launchFrame, align 4, !dbg !1789
  %133 = icmp sgt i32 %132, -1, !dbg !1790
  br i1 %133, label %134, label %153, !dbg !1791

134:                                              ; preds = %128
  br i1 %50, label %135, label %147, !dbg !1792

135:                                              ; preds = %134
  %136 = uitofp nneg i32 %132 to float, !dbg !1793
  %137 = fsub float %0, %136, !dbg !1794
  %138 = fdiv float %137, 3.600000e+01, !dbg !1795
    #dbg_value(float %138, !1682, !DIExpression(), !1796)
  %139 = fcmp olt float %138, 0.000000e+00, !dbg !1798
  br i1 %139, label %147, label %140, !dbg !1799

140:                                              ; preds = %135
  %141 = fcmp ogt float %138, 1.000000e+00, !dbg !1800
  br i1 %141, label %147, label %142, !dbg !1801

142:                                              ; preds = %140
  %143 = fmul float %138, %138, !dbg !1802
  %144 = fmul float %138, 2.000000e+00, !dbg !1803
  %145 = fsub float 3.000000e+00, %144, !dbg !1804
  %146 = fmul float %143, %145, !dbg !1805
  br label %147, !dbg !1806

147:                                              ; preds = %142, %140, %135, %134
  %148 = phi float [ 1.000000e+00, %134 ], [ %146, %142 ], [ 0.000000e+00, %135 ], [ 1.000000e+00, %140 ], !dbg !1807
    #dbg_value(float %148, !288, !DIExpression(), !1808)
  %149 = fmul float %148, 5.000000e+00, !dbg !1809
  %150 = fadd float %149, -2.300000e+01, !dbg !1810
  %151 = fmul float %148, 2.300000e+01, !dbg !1811
  %152 = fsub float -8.400000e+01, %151, !dbg !1812
  tail call void @SpaceWish_ApplyCamera(float noundef %150, float noundef -5.000000e+00, float noundef %152, float noundef 0.000000e+00, float noundef 0.000000e+00) #10, !dbg !1813
  br label %208, !dbg !1814

153:                                              ; preds = %128
  %154 = fcmp oge float %131, 7.600000e+01
  %155 = select i1 %50, i1 %154, i1 false, !dbg !1815
  br i1 %155, label %156, label %173, !dbg !1815

156:                                              ; preds = %153
  %157 = fadd float %131, -7.600000e+01, !dbg !1816
  %158 = fdiv float %157, 8.000000e+01, !dbg !1817
    #dbg_value(float %158, !1682, !DIExpression(), !1818)
  %159 = fcmp olt float %158, 0.000000e+00, !dbg !1820
  br i1 %159, label %167, label %160, !dbg !1821

160:                                              ; preds = %156
  %161 = fcmp ogt float %158, 1.000000e+00, !dbg !1822
  br i1 %161, label %167, label %162, !dbg !1823

162:                                              ; preds = %160
  %163 = fmul float %158, %158, !dbg !1824
  %164 = fmul float %158, 2.000000e+00, !dbg !1825
  %165 = fsub float 3.000000e+00, %164, !dbg !1826
  %166 = fmul float %163, %165, !dbg !1827
  br label %167, !dbg !1828

167:                                              ; preds = %156, %160, %162
  %168 = phi float [ %166, %162 ], [ 0.000000e+00, %156 ], [ 1.000000e+00, %160 ], !dbg !1818
    #dbg_value(float %168, !291, !DIExpression(), !1829)
  %169 = fmul float %168, 7.000000e+00, !dbg !1830
  %170 = fadd float %169, -4.900000e+01, !dbg !1831
  %171 = fmul float %168, 1.000000e+01, !dbg !1832
  %172 = fsub float -4.600000e+01, %171, !dbg !1833
  tail call void @SpaceWish_ApplyCamera(float noundef %170, float noundef -1.200000e+01, float noundef %172, float noundef 0.000000e+00, float noundef 0x3FBEB851E0000000) #10, !dbg !1834
  br label %208, !dbg !1835

173:                                              ; preds = %153
  tail call void @SpaceWish_ApplyCamera(float noundef -2.900000e+01, float noundef -7.000000e+00, float noundef -7.000000e+01, float noundef 0.000000e+00, float noundef 0.000000e+00) #10, !dbg !1836
  br label %208

174:                                              ; preds = %127
  %175 = load i32, ptr @farewellFrame, align 4, !dbg !1837
  %176 = icmp sgt i32 %175, -1, !dbg !1838
  br i1 %176, label %177, label %198, !dbg !1839

177:                                              ; preds = %174
  br i1 %50, label %178, label %190, !dbg !1840

178:                                              ; preds = %177
  %179 = uitofp nneg i32 %175 to float, !dbg !1841
  %180 = fsub float %0, %179, !dbg !1842
  %181 = fdiv float %180, 4.400000e+01, !dbg !1843
    #dbg_value(float %181, !1682, !DIExpression(), !1844)
  %182 = fcmp olt float %181, 0.000000e+00, !dbg !1846
  br i1 %182, label %190, label %183, !dbg !1847

183:                                              ; preds = %178
  %184 = fcmp ogt float %181, 1.000000e+00, !dbg !1848
  br i1 %184, label %190, label %185, !dbg !1849

185:                                              ; preds = %183
  %186 = fmul float %181, %181, !dbg !1850
  %187 = fmul float %181, 2.000000e+00, !dbg !1851
  %188 = fsub float 3.000000e+00, %187, !dbg !1852
  %189 = fmul float %186, %188, !dbg !1853
  br label %190, !dbg !1854

190:                                              ; preds = %185, %183, %178, %177
  %191 = phi float [ 0x3FE6666660000000, %177 ], [ %189, %185 ], [ 0.000000e+00, %178 ], [ 1.000000e+00, %183 ], !dbg !1855
    #dbg_value(float %191, !294, !DIExpression(), !1856)
  %192 = fmul float %191, 2.000000e+00, !dbg !1857
  %193 = fsub float 6.000000e+00, %192, !dbg !1858
  %194 = fmul float %191, 5.000000e+00, !dbg !1859
  %195 = fsub float 3.000000e+00, %194, !dbg !1860
  %196 = fmul float %191, 4.200000e+01, !dbg !1861
  %197 = fadd float %196, -9.800000e+01, !dbg !1862
  tail call void @SpaceWish_ApplyCamera(float noundef %193, float noundef %195, float noundef %197, float noundef 0.000000e+00, float noundef 0.000000e+00) #10, !dbg !1863
  br label %208, !dbg !1864

198:                                              ; preds = %174
  br i1 %14, label %199, label %200, !dbg !1865

199:                                              ; preds = %198
  tail call void @SpaceWish_ApplyCamera(float noundef -2.300000e+01, float noundef -3.000000e+00, float noundef -6.500000e+01, float noundef 0.000000e+00, float noundef 0.000000e+00) #10, !dbg !1867
  br label %208, !dbg !1867

200:                                              ; preds = %198
  br i1 %68, label %208, label %201, !dbg !1868

201:                                              ; preds = %200
  %202 = fmul float %49, 9.000000e+00, !dbg !1870
  %203 = fadd float %202, 6.000000e+00, !dbg !1871
  %204 = fmul float %49, 1.900000e+01, !dbg !1872
  %205 = fsub float 3.000000e+00, %204, !dbg !1873
  %206 = fmul float %49, 5.800000e+01, !dbg !1874
  %207 = fadd float %206, -9.800000e+01, !dbg !1875
  tail call void @SpaceWish_ApplyCamera(float noundef %203, float noundef %205, float noundef %207, float noundef 0.000000e+00, float noundef 0.000000e+00) #10, !dbg !1876
  br label %208, !dbg !1876

208:                                              ; preds = %147, %173, %167, %190, %200, %201, %199
  %209 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1877
  %210 = fptosi float %0 to i32, !dbg !1878
    #dbg_value(ptr %209, !1879, !DIExpression(), !1909)
    #dbg_value(i32 %210, !1884, !DIExpression(), !1909)
    #dbg_value(i32 %7, !1885, !DIExpression(), !1909)
  %211 = icmp eq i32 %7, 0, !dbg !1911
  br i1 %211, label %220, label %212, !dbg !1912

212:                                              ; preds = %208
  %213 = srem i32 %210, 32768, !dbg !1913
  %214 = sitofp i32 %213 to float, !dbg !1914
  %215 = fmul float %214, 0x3F00000000000000, !dbg !1915
    #dbg_value(float %215, !1889, !DIExpression(), !1909)
  %216 = sitofp i32 %210 to float, !dbg !1916
  %217 = fmul float %216, 0x3F70624DC0000000, !dbg !1917
  %218 = tail call float @Mathf_Sin(float noundef %217) #10, !dbg !1918
  %219 = fmul float %218, 0x3F889374A0000000, !dbg !1919
  br label %220, !dbg !1920

220:                                              ; preds = %212, %208
  %221 = phi float [ %215, %212 ], [ 0.000000e+00, %208 ]
  %222 = phi float [ %219, %212 ], [ 0.000000e+00, %208 ], !dbg !1921
    #dbg_value(float %222, !1890, !DIExpression(), !1909)
  %223 = getelementptr inbounds nuw i8, ptr %209, i64 24, !dbg !1922
  %224 = addrspacecast ptr %223 to ptr addrspace(271), !dbg !1922
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !1923
    #dbg_value(ptr addrspace(271) %225, !1891, !DIExpression(), !1909)
  %226 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1924
  %227 = icmp eq ptr addrspace(271) %226, null, !dbg !1925
  br i1 %227, label %262, label %228, !dbg !1926

228:                                              ; preds = %220
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 4, !dbg !1927
  %230 = load ptr addrspace(271), ptr addrspace(271) %229, align 4, !dbg !1927
  %231 = icmp eq ptr addrspace(271) %230, null, !dbg !1928
  br i1 %231, label %262, label %232, !dbg !1929

232:                                              ; preds = %228, %247
  %233 = phi i64 [ %261, %247 ], [ 0, %228 ]
    #dbg_value(i64 %233, !1886, !DIExpression(), !1909)
  %234 = getelementptr inbounds nuw %struct.SkyPoint, ptr @skyPoints, i64 %233, !dbg !1930
  %235 = addrspacecast ptr %234 to ptr addrspace(271), !dbg !1931
    #dbg_value(ptr addrspace(271) %235, !1892, !DIExpression(), !1932)
  %236 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1933
  %237 = load i32, ptr addrspace(271) %235, align 4, !dbg !1934
  %238 = getelementptr inbounds i8, ptr addrspace(271) %236, i32 %237, !dbg !1935
    #dbg_value(ptr addrspace(271) %238, !1898, !DIExpression(), !1932)
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 4, !dbg !1936
  %240 = load float, ptr addrspace(271) %239, align 4, !dbg !1936
  %241 = fadd float %221, %240, !dbg !1937
  store float %241, ptr addrspace(271) %238, align 4, !dbg !1938
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 8, !dbg !1939
  %243 = load float, ptr addrspace(271) %242, align 4, !dbg !1939
  %244 = fadd float %222, %243, !dbg !1940
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 4, !dbg !1941
  store float %244, ptr addrspace(271) %245, align 4, !dbg !1942
    #dbg_value(i64 %233, !1886, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1909)
  %246 = icmp eq i64 %233, 1068, !dbg !1943
  br i1 %246, label %262, label %247, !dbg !1944, !llvm.loop !1945

247:                                              ; preds = %232
    #dbg_value(i64 %233, !1886, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1909)
    #dbg_value(i64 %233, !1886, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1909)
  %248 = getelementptr inbounds nuw %struct.SkyPoint, ptr @skyPoints, i64 %233, !dbg !1948
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 12, !dbg !1948
  %250 = addrspacecast ptr %249 to ptr addrspace(271), !dbg !1949
    #dbg_value(ptr addrspace(271) %250, !1892, !DIExpression(), !1932)
  %251 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1933
  %252 = load i32, ptr addrspace(271) %250, align 4, !dbg !1934
  %253 = getelementptr inbounds i8, ptr addrspace(271) %251, i32 %252, !dbg !1950
    #dbg_value(ptr addrspace(271) %253, !1898, !DIExpression(), !1932)
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 4, !dbg !1936
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !1936
  %256 = fadd float %221, %255, !dbg !1951
  store float %256, ptr addrspace(271) %253, align 4, !dbg !1952
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 8, !dbg !1939
  %258 = load float, ptr addrspace(271) %257, align 4, !dbg !1939
  %259 = fadd float %222, %258, !dbg !1953
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 4, !dbg !1941
  store float %259, ptr addrspace(271) %260, align 4, !dbg !1954
  %261 = add nuw nsw i64 %233, 2, !dbg !1955
    #dbg_value(i64 %261, !1886, !DIExpression(), !1909)
  br label %232, !dbg !1956

262:                                              ; preds = %232, %228, %220
  %263 = icmp eq ptr addrspace(271) %225, null, !dbg !1957
  br i1 %263, label %368, label %264, !dbg !1959

264:                                              ; preds = %262
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 144, !dbg !1960
  %266 = load i32, ptr addrspace(271) %265, align 4, !dbg !1960
  %267 = icmp eq i32 %266, 1414417479, !dbg !1961
  br i1 %267, label %268, label %368, !dbg !1962

268:                                              ; preds = %264
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 152, !dbg !1963
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !1963
  %271 = icmp eq i32 %270, 24, !dbg !1964
  br i1 %271, label %272, label %368, !dbg !1965

272:                                              ; preds = %268
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 108
    #dbg_value(i32 0, !1886, !DIExpression(), !1909)
  br label %274, !dbg !1966

274:                                              ; preds = %298, %272
  %275 = phi i64 [ 0, %272 ], [ %366, %298 ]
    #dbg_value(i64 %275, !1886, !DIExpression(), !1909)
  %276 = getelementptr inbounds nuw %struct.StarFacet, ptr @facets, i64 %275, !dbg !1967
  %277 = addrspacecast ptr %276 to ptr addrspace(271), !dbg !1968
    #dbg_value(ptr addrspace(271) %277, !1899, !DIExpression(), !1969)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !1903, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_constu, 132, DW_OP_mod, DW_OP_stack_value), !1969)
  br i1 %211, label %298, label %278, !dbg !1970

278:                                              ; preds = %274
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 4, !dbg !1971
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1971
    #dbg_value(!DIArgList(i32 %210, i32 %280), !1903, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_constu, 132, DW_OP_mod, DW_OP_stack_value), !1969)
  %281 = add nsw i32 %280, %210, !dbg !1972
    #dbg_value(i32 %281, !1903, !DIExpression(DW_OP_constu, 132, DW_OP_mod, DW_OP_stack_value), !1969)
  %282 = srem i32 %281, 132, !dbg !1973
    #dbg_value(i32 %282, !1903, !DIExpression(), !1969)
  %283 = icmp sgt i32 %282, 10, !dbg !1974
  %284 = add nsw i32 %282, -10, !dbg !1975
  %285 = sub nsw i32 10, %282, !dbg !1975
  %286 = select i1 %283, i32 %284, i32 %285, !dbg !1975
  %287 = sitofp i32 %286 to float, !dbg !1976
  %288 = fdiv float %287, 1.000000e+01, !dbg !1977
  %289 = fsub float 1.000000e+00, %288, !dbg !1978
    #dbg_value(float %289, !1682, !DIExpression(), !1979)
  %290 = fcmp olt float %289, 0.000000e+00, !dbg !1981
  br i1 %290, label %298, label %291, !dbg !1982

291:                                              ; preds = %278
  %292 = fcmp ogt float %289, 1.000000e+00, !dbg !1983
  br i1 %292, label %298, label %293, !dbg !1984

293:                                              ; preds = %291
  %294 = fmul float %289, %289, !dbg !1985
  %295 = fmul float %289, 2.000000e+00, !dbg !1986
  %296 = fsub float 3.000000e+00, %295, !dbg !1987
  %297 = fmul float %294, %296, !dbg !1988
  br label %298, !dbg !1989

298:                                              ; preds = %293, %291, %278, %274
  %299 = phi float [ 0.000000e+00, %274 ], [ %297, %293 ], [ 0.000000e+00, %278 ], [ 1.000000e+00, %291 ], !dbg !1990
    #dbg_value(float %299, !1904, !DIExpression(), !1969)
  %300 = load i32, ptr addrspace(271) %273, align 4, !dbg !1991
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 %300, !dbg !1992
  %302 = load i32, ptr addrspace(271) %277, align 4, !dbg !1993
  %303 = getelementptr inbounds i8, ptr addrspace(271) %301, i32 %302, !dbg !1994
    #dbg_value(ptr addrspace(271) %303, !1905, !DIExpression(), !1969)
    #dbg_value(i32 0, !1887, !DIExpression(), !1909)
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 8
    #dbg_value(ptr addrspace(271) %303, !1906, !DIExpression(), !1995)
    #dbg_value(i32 0, !1888, !DIExpression(), !1909)
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 20
  %306 = load float, ptr addrspace(271) %304, align 4, !dbg !1996
  %307 = load float, ptr addrspace(271) %305, align 4, !dbg !1998
  %308 = fsub float %307, %306, !dbg !1999
  %309 = fmul float %299, %308, !dbg !2000
  %310 = fadd float %306, %309, !dbg !2001
  store float %310, ptr addrspace(271) %303, align 4, !dbg !2002
    #dbg_value(i32 1, !1888, !DIExpression(), !1909)
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 12, !dbg !1996
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1996
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 24, !dbg !1998
  %314 = load float, ptr addrspace(271) %313, align 4, !dbg !1998
  %315 = fsub float %314, %312, !dbg !1999
  %316 = fmul float %299, %315, !dbg !2000
  %317 = fadd float %312, %316, !dbg !2003
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 4, !dbg !2004
  store float %317, ptr addrspace(271) %318, align 4, !dbg !2005
    #dbg_value(i32 2, !1888, !DIExpression(), !1909)
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 16, !dbg !1996
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !1996
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 28, !dbg !1998
  %322 = load float, ptr addrspace(271) %321, align 4, !dbg !1998
  %323 = fsub float %322, %320, !dbg !1999
  %324 = fmul float %299, %323, !dbg !2000
  %325 = fadd float %320, %324, !dbg !2006
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 8, !dbg !2004
  store float %325, ptr addrspace(271) %326, align 4, !dbg !2007
    #dbg_value(i32 3, !1888, !DIExpression(), !1909)
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 32, !dbg !2008
  store float 2.187500e-01, ptr addrspace(271) %327, align 4, !dbg !2009
    #dbg_value(i32 1, !1887, !DIExpression(), !1909)
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 48, !dbg !2010
    #dbg_value(ptr addrspace(271) %328, !1906, !DIExpression(), !1995)
    #dbg_value(i32 0, !1888, !DIExpression(), !1909)
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 32
  %330 = load float, ptr addrspace(271) %329, align 4, !dbg !1998
  %331 = fsub float %330, %306, !dbg !1999
  %332 = fmul float %299, %331, !dbg !2000
  %333 = fadd float %306, %332, !dbg !2011
  store float %333, ptr addrspace(271) %328, align 4, !dbg !2012
    #dbg_value(i32 1, !1888, !DIExpression(), !1909)
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 36, !dbg !1998
  %335 = load float, ptr addrspace(271) %334, align 4, !dbg !1998
  %336 = fsub float %335, %312, !dbg !1999
  %337 = fmul float %299, %336, !dbg !2000
  %338 = fadd float %312, %337, !dbg !2013
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 52, !dbg !2004
  store float %338, ptr addrspace(271) %339, align 4, !dbg !2014
    #dbg_value(i32 2, !1888, !DIExpression(), !1909)
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 40, !dbg !1998
  %341 = load float, ptr addrspace(271) %340, align 4, !dbg !1998
  %342 = fsub float %341, %320, !dbg !1999
  %343 = fmul float %299, %342, !dbg !2000
  %344 = fadd float %320, %343, !dbg !2015
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 56, !dbg !2004
  store float %344, ptr addrspace(271) %345, align 4, !dbg !2016
    #dbg_value(i32 3, !1888, !DIExpression(), !1909)
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 80, !dbg !2008
  store float 2.187500e-01, ptr addrspace(271) %346, align 4, !dbg !2017
    #dbg_value(i32 2, !1887, !DIExpression(), !1909)
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 96, !dbg !2018
    #dbg_value(ptr addrspace(271) %347, !1906, !DIExpression(), !1995)
    #dbg_value(i32 0, !1888, !DIExpression(), !1909)
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 44
  %349 = load float, ptr addrspace(271) %348, align 4, !dbg !1998
  %350 = fsub float %349, %306, !dbg !1999
  %351 = fmul float %299, %350, !dbg !2000
  %352 = fadd float %306, %351, !dbg !2019
  store float %352, ptr addrspace(271) %347, align 4, !dbg !2020
    #dbg_value(i32 1, !1888, !DIExpression(), !1909)
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 48, !dbg !1998
  %354 = load float, ptr addrspace(271) %353, align 4, !dbg !1998
  %355 = fsub float %354, %312, !dbg !1999
  %356 = fmul float %299, %355, !dbg !2000
  %357 = fadd float %312, %356, !dbg !2021
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 100, !dbg !2004
  store float %357, ptr addrspace(271) %358, align 4, !dbg !2022
    #dbg_value(i32 2, !1888, !DIExpression(), !1909)
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 52, !dbg !1998
  %360 = load float, ptr addrspace(271) %359, align 4, !dbg !1998
  %361 = fsub float %360, %320, !dbg !1999
  %362 = fmul float %299, %361, !dbg !2000
  %363 = fadd float %320, %362, !dbg !2023
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 104, !dbg !2004
  store float %363, ptr addrspace(271) %364, align 4, !dbg !2024
    #dbg_value(i32 3, !1888, !DIExpression(), !1909)
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 128, !dbg !2008
  store float 2.187500e-01, ptr addrspace(271) %365, align 4, !dbg !2025
    #dbg_value(i32 3, !1887, !DIExpression(), !1909)
  %366 = add nuw nsw i64 %275, 1, !dbg !2026
    #dbg_value(i64 %366, !1886, !DIExpression(), !1909)
  %367 = icmp eq i64 %366, 24, !dbg !2027
  br i1 %367, label %368, label %274, !dbg !2028, !llvm.loop !2029

368:                                              ; preds = %298, %262, %264, %268
  br i1 %78, label %369, label %571, !dbg !2032

369:                                              ; preds = %368
  %370 = fmul float %49, 2.500000e-01, !dbg !2033
  %371 = fadd float %48, %370, !dbg !2034
    #dbg_value(ptr %209, !2035, !DIExpression(), !2054)
    #dbg_value(float %371, !2040, !DIExpression(), !2054)
  %372 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !2056
    #dbg_value(ptr addrspace(271) %372, !2041, !DIExpression(), !2054)
  %373 = icmp eq ptr addrspace(271) %372, null, !dbg !2057
  br i1 %373, label %425, label %374, !dbg !2059

374:                                              ; preds = %369
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 144, !dbg !2060
  %376 = load i32, ptr addrspace(271) %375, align 4, !dbg !2060
  %377 = icmp eq i32 %376, 1414417479, !dbg !2061
  br i1 %377, label %378, label %425, !dbg !2062

378:                                              ; preds = %374
    #dbg_value(i32 0, !2042, !DIExpression(), !2054)
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 108
  br label %380, !dbg !2063

380:                                              ; preds = %380, %378
  %381 = phi i64 [ 0, %378 ], [ %423, %380 ]
    #dbg_value(i64 %381, !2042, !DIExpression(), !2054)
  %382 = getelementptr inbounds nuw %struct.WishElbowVertex, ptr @wishElbows, i64 %381, !dbg !2064
  %383 = addrspacecast ptr %382 to ptr addrspace(271), !dbg !2065
    #dbg_value(ptr addrspace(271) %383, !2043, !DIExpression(), !2066)
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 4, !dbg !2067
  %385 = load float, ptr addrspace(271) %384, align 4, !dbg !2067
  %386 = fcmp olt float %385, 0.000000e+00, !dbg !2068
  %387 = select i1 %386, float -1.000000e+00, float 1.000000e+00, !dbg !2069
    #dbg_value(float %387, !2047, !DIExpression(), !2066)
  %388 = fneg float %387, !dbg !2070
  %389 = fmul float %371, %388, !dbg !2071
    #dbg_value(float %389, !2048, !DIExpression(), !2066)
  %390 = fadd float %389, 0x3FF921FB40000000, !dbg !2072
  %391 = tail call float @Mathf_Sin(float noundef %390) #10, !dbg !2073
    #dbg_value(float %391, !2049, !DIExpression(), !2066)
  %392 = tail call float @Mathf_Sin(float noundef %389) #10, !dbg !2074
    #dbg_value(float %392, !2050, !DIExpression(), !2066)
  %393 = fmul float %387, 1.200000e+01, !dbg !2075
  %394 = fsub float %385, %393, !dbg !2076
    #dbg_value(float %394, !2051, !DIExpression(), !2066)
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 8, !dbg !2077
  %396 = load float, ptr addrspace(271) %395, align 4, !dbg !2077
  %397 = fadd float %396, 2.200000e+01, !dbg !2078
    #dbg_value(float %397, !2052, !DIExpression(), !2066)
  %398 = load i32, ptr addrspace(271) %379, align 4, !dbg !2079
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 %398, !dbg !2080
  %400 = load i32, ptr addrspace(271) %383, align 4, !dbg !2081
  %401 = getelementptr inbounds i8, ptr addrspace(271) %399, i32 %400, !dbg !2082
    #dbg_value(ptr addrspace(271) %401, !2053, !DIExpression(), !2066)
  %402 = fmul float %391, %394, !dbg !2083
  %403 = fadd float %393, %402, !dbg !2084
  %404 = fmul float %392, %397, !dbg !2085
  %405 = fsub float %403, %404, !dbg !2086
  store float %405, ptr addrspace(271) %401, align 4, !dbg !2087
  %406 = fmul float %392, %394, !dbg !2088
  %407 = fadd float %406, -2.200000e+01, !dbg !2089
  %408 = fmul float %391, %397, !dbg !2090
  %409 = fadd float %408, %407, !dbg !2091
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 4, !dbg !2092
  store float %409, ptr addrspace(271) %410, align 4, !dbg !2093
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 12, !dbg !2094
  %412 = load float, ptr addrspace(271) %411, align 4, !dbg !2094
  %413 = fmul float %391, %412, !dbg !2095
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 16, !dbg !2096
  %415 = load float, ptr addrspace(271) %414, align 4, !dbg !2096
  %416 = fmul float %392, %415, !dbg !2097
  %417 = fsub float %413, %416, !dbg !2098
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 16, !dbg !2099
  store float %417, ptr addrspace(271) %418, align 4, !dbg !2100
  %419 = fmul float %392, %412, !dbg !2101
  %420 = fmul float %391, %415, !dbg !2102
  %421 = fadd float %419, %420, !dbg !2103
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 20, !dbg !2104
  store float %421, ptr addrspace(271) %422, align 4, !dbg !2105
  %423 = add nuw nsw i64 %381, 1, !dbg !2106
    #dbg_value(i64 %423, !2042, !DIExpression(), !2054)
  %424 = icmp eq i64 %423, 32, !dbg !2107
  br i1 %424, label %425, label %380, !dbg !2108, !llvm.loop !2109

425:                                              ; preds = %380, %369, %374
    #dbg_value(i32 0, !258, !DIExpression(), !1666)
  %426 = fmul float %0, 0x3FA5810620000000
  %427 = fmul float %0, 0x3FBB22D0E0000000
  %428 = fmul float %49, 3.000000e+00
  %429 = fmul float %49, 0x3FF1999980000000
  %430 = fadd float %53, -1.000000e+00
  %431 = fmul float %49, 1.500000e+00
  br label %432, !dbg !2112

432:                                              ; preds = %425, %565
  %433 = phi i64 [ 0, %425 ], [ %566, %565 ]
    #dbg_value(i64 %433, !258, !DIExpression(), !1666)
  %434 = getelementptr inbounds nuw %struct.WishJointPose, ptr @spacePose, i64 %433, !dbg !2113
  %435 = addrspacecast ptr %434 to ptr addrspace(271), !dbg !2114
    #dbg_value(ptr addrspace(271) %435, !297, !DIExpression(), !2115)
  %436 = load i32, ptr addrspace(271) %435, align 4, !dbg !2116
  %437 = tail call ptr @BtlObj_GetNode(ptr noundef %209, i32 noundef %436) #10, !dbg !2117
  %438 = addrspacecast ptr %437 to ptr addrspace(271), !dbg !2118
    #dbg_value(ptr addrspace(271) %438, !312, !DIExpression(), !2115)
  %439 = icmp eq ptr addrspace(271) %438, null, !dbg !2119
  br i1 %439, label %565, label %440, !dbg !2121

440:                                              ; preds = %432
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 16, !dbg !2122
    #dbg_value(ptr addrspace(271) %441, !313, !DIExpression(), !2115)
  %442 = addrspacecast ptr addrspace(271) %441 to ptr, !dbg !2123
  tail call void @Mtx_StoreIdentity(ptr noundef %442) #10, !dbg !2124
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 44, !dbg !2125
    #dbg_value(ptr addrspace(271) %443, !314, !DIExpression(), !2126)
  %444 = icmp eq i32 %436, 8, !dbg !2127
  %445 = icmp eq i32 %436, 14, !dbg !2128
  %446 = zext i1 %445 to i32, !dbg !2128
  %447 = select i1 %444, i32 -1, i32 %446, !dbg !2128
    #dbg_value(i32 %447, !318, !DIExpression(), !2126)
  %448 = icmp sgt i32 %436, 19, !dbg !2129
  br i1 %448, label %449, label %453, !dbg !2130

449:                                              ; preds = %440
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 52, !dbg !2131
  %451 = load float, ptr addrspace(271) %450, align 4, !dbg !2131
  %452 = fdiv float %451, 1.200000e+02, !dbg !2132
  br label %453, !dbg !2133

453:                                              ; preds = %440, %449
  %454 = phi float [ %452, %449 ], [ 0.000000e+00, %440 ], !dbg !2134
    #dbg_value(float %454, !319, !DIExpression(), !2126)
  %455 = icmp eq i32 %447, 0, !dbg !2135
  %456 = select i1 %455, float %454, float 0x3FBA740E00000000, !dbg !2137
    #dbg_value(float %456, !319, !DIExpression(), !2126)
  br i1 %50, label %457, label %461, !dbg !2138

457:                                              ; preds = %453
  %458 = fmul float %456, 0x4017333320000000, !dbg !2139
  %459 = fsub float %426, %458, !dbg !2140
  %460 = tail call float @Mathf_Sin(float noundef %459) #10, !dbg !2141
  br label %461, !dbg !2142

461:                                              ; preds = %453, %457
  %462 = phi float [ %460, %457 ], [ 0.000000e+00, %453 ], !dbg !2143
    #dbg_value(float %462, !320, !DIExpression(), !2126)
  %463 = sitofp i32 %447 to float, !dbg !2144
  %464 = fmul float %371, %463, !dbg !2145
    #dbg_value(float %464, !321, !DIExpression(), !2126)
  %465 = fadd float %464, 0x3FF921FB40000000, !dbg !2146
  %466 = tail call float @Mathf_Sin(float noundef %465) #10, !dbg !2147
    #dbg_value(float %466, !322, !DIExpression(), !2126)
  %467 = tail call float @Mathf_Sin(float noundef %464) #10, !dbg !2148
    #dbg_value(float %467, !323, !DIExpression(), !2126)
  %468 = fmul float %463, 1.200000e+01, !dbg !2149
    #dbg_value(float %468, !324, !DIExpression(), !2126)
    #dbg_value(float -2.200000e+01, !325, !DIExpression(), !2126)
  %469 = load float, ptr addrspace(271) %443, align 4, !dbg !2150
  %470 = fsub float %469, %468, !dbg !2151
  %471 = fmul float %466, %470, !dbg !2152
  %472 = fadd float %468, %471, !dbg !2153
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 48, !dbg !2154
  %474 = load float, ptr addrspace(271) %473, align 4, !dbg !2154
  %475 = fadd float %474, 2.200000e+01, !dbg !2155
  %476 = fmul float %467, %475, !dbg !2156
  %477 = fsub float %472, %476, !dbg !2157
    #dbg_value(float %477, !326, !DIExpression(), !2126)
    #dbg_value(float poison, !327, !DIExpression(), !2126)
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 52, !dbg !2158
  %479 = load float, ptr addrspace(271) %478, align 4, !dbg !2159
    #dbg_value(float %479, !328, !DIExpression(), !2126)
  %480 = fmul float %53, %466, !dbg !2160
  store float %480, ptr addrspace(271) %441, align 4, !dbg !2161
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 20, !dbg !2162
  store float %467, ptr addrspace(271) %481, align 4, !dbg !2163
  %482 = fneg float %466, !dbg !2164
  %483 = fmul float %54, %482, !dbg !2165
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 24, !dbg !2166
  store float %483, ptr addrspace(271) %484, align 4, !dbg !2167
  %485 = fneg float %467, !dbg !2168
  %486 = fmul float %53, %485, !dbg !2169
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 32, !dbg !2170
  store float %486, ptr addrspace(271) %487, align 4, !dbg !2171
  %488 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 36, !dbg !2172
  store float %466, ptr addrspace(271) %488, align 4, !dbg !2173
  %489 = fmul float %54, %467, !dbg !2174
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 40, !dbg !2175
  store float %489, ptr addrspace(271) %490, align 4, !dbg !2176
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 48, !dbg !2177
  store float %54, ptr addrspace(271) %491, align 4, !dbg !2178
  %492 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 56, !dbg !2179
  store float %53, ptr addrspace(271) %492, align 4, !dbg !2180
  %493 = icmp eq i32 %436, 6, !dbg !2181
  br i1 %493, label %500, label %494, !dbg !2182

494:                                              ; preds = %461
  %495 = fmul float %467, %470, !dbg !2183
  %496 = fadd float %495, -2.200000e+01, !dbg !2184
  %497 = fmul float %466, %475, !dbg !2185
  %498 = fadd float %496, %497, !dbg !2186
    #dbg_value(float %498, !327, !DIExpression(), !2126)
  %499 = icmp eq i32 %436, 7, !dbg !2187
  br i1 %499, label %500, label %526, !dbg !2188

500:                                              ; preds = %494, %461
  br i1 %50, label %501, label %505, !dbg !2189

501:                                              ; preds = %500
  %502 = tail call float @Mathf_Sin(float noundef %427) #10, !dbg !2190
  %503 = fmul float %502, 0x3FB0A3D700000000, !dbg !2191
  %504 = fadd float %503, 0x3FA70A3D60000000, !dbg !2192
  br label %505, !dbg !2193

505:                                              ; preds = %500, %501
  %506 = phi float [ %504, %501 ], [ 0x3FA1EB8500000000, %500 ], !dbg !2194
    #dbg_value(float %506, !329, !DIExpression(), !2195)
  %507 = tail call float @Mathf_Sin(float noundef %506) #10, !dbg !2196
    #dbg_value(float %507, !332, !DIExpression(), !2195)
  %508 = fadd float %506, 0x3FF921FB40000000, !dbg !2197
  %509 = tail call float @Mathf_Sin(float noundef %508) #10, !dbg !2198
    #dbg_value(float %509, !333, !DIExpression(), !2195)
    #dbg_value(float 0xC0299EB840000000, !334, !DIExpression(), !2195)
    #dbg_value(float 0xC03087AE00000000, !335, !DIExpression(), !2195)
  %510 = fadd float %474, 0x40299EB840000000, !dbg !2199
  %511 = fmul float %510, %509, !dbg !2200
  %512 = fadd float %511, 0xC0299EB840000000, !dbg !2201
  %513 = fadd float %479, 0x403087AE00000000, !dbg !2202
  %514 = fmul float %513, %507, !dbg !2203
  %515 = fsub float %512, %514, !dbg !2204
    #dbg_value(float %515, !327, !DIExpression(), !2126)
  %516 = fmul float %510, %507, !dbg !2205
  %517 = fadd float %516, 0xC03087AE00000000, !dbg !2206
  %518 = fmul float %513, %509, !dbg !2207
  %519 = fadd float %517, %518, !dbg !2208
    #dbg_value(float %519, !328, !DIExpression(), !2126)
  %520 = fmul float %54, %507, !dbg !2209
  store float %520, ptr addrspace(271) %487, align 4, !dbg !2210
  store float %509, ptr addrspace(271) %488, align 4, !dbg !2211
  %521 = fmul float %53, %507, !dbg !2212
  store float %521, ptr addrspace(271) %490, align 4, !dbg !2213
  %522 = fmul float %54, %509, !dbg !2214
  store float %522, ptr addrspace(271) %491, align 4, !dbg !2215
  %523 = fneg float %507, !dbg !2216
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 52, !dbg !2217
  store float %523, ptr addrspace(271) %524, align 4, !dbg !2218
  %525 = fmul float %53, %509, !dbg !2219
  store float %525, ptr addrspace(271) %492, align 4, !dbg !2220
  br label %526, !dbg !2221

526:                                              ; preds = %505, %494
  %527 = phi float [ %519, %505 ], [ %479, %494 ], !dbg !2126
  %528 = phi float [ %515, %505 ], [ %498, %494 ], !dbg !2126
    #dbg_value(float %528, !327, !DIExpression(), !2126)
    #dbg_value(float %527, !328, !DIExpression(), !2126)
  %529 = fmul float %53, %477, !dbg !2222
  %530 = fmul float %54, %527, !dbg !2223
  %531 = fadd float %529, %530, !dbg !2224
  %532 = fadd float %531, 4.000000e+00, !dbg !2225
  %533 = fadd float %428, %532, !dbg !2226
  %534 = fmul float %456, 0x4005999980000000, !dbg !2227
  %535 = fadd float %534, 0x3FF3333320000000, !dbg !2228
  %536 = fmul float %535, %462, !dbg !2229
  %537 = fadd float %536, %533, !dbg !2230
  %538 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 64, !dbg !2231
  store float %537, ptr addrspace(271) %538, align 4, !dbg !2232
  %539 = fsub float %528, %429, !dbg !2233
  %540 = fadd float %456, 0x3FF4CCCCC0000000, !dbg !2234
  %541 = fmul float %540, %462, !dbg !2235
  %542 = fadd float %541, %539, !dbg !2236
  %543 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 68, !dbg !2237
  store float %542, ptr addrspace(271) %543, align 4, !dbg !2238
  %544 = fmul float %54, %477, !dbg !2239
  %545 = fsub float %527, %544, !dbg !2239
  %546 = fmul float %430, %527, !dbg !2240
  %547 = fadd float %545, %546, !dbg !2241
  %548 = fadd float %431, %547, !dbg !2242
  %549 = fmul float %456, %462, !dbg !2243
  %550 = fmul float %549, 2.000000e+00, !dbg !2244
  %551 = fadd float %550, %548, !dbg !2245
  %552 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 72, !dbg !2246
  store float %551, ptr addrspace(271) %552, align 4, !dbg !2247
  %553 = icmp eq i32 %436, 0, !dbg !2248
  br i1 %553, label %554, label %556, !dbg !2249

554:                                              ; preds = %526
  %555 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 80, !dbg !2250
  %p32fix.3 = addrspacecast ptr addrspace(271) %555 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %441 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %p32fix.3, ptr noundef nonnull align 4 dereferenceable(64) %p32fix.4, i64 64, i1 false), !dbg !2251
  br label %565, !dbg !2250

556:                                              ; preds = %526
  %557 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 4, !dbg !2252
  %558 = load i32, ptr addrspace(271) %557, align 4, !dbg !2252
  %559 = tail call ptr @BtlObj_GetNode(ptr noundef %209, i32 noundef %558) #10, !dbg !2253
  %560 = addrspacecast ptr %559 to ptr addrspace(271), !dbg !2254
    #dbg_value(ptr addrspace(271) %560, !336, !DIExpression(), !2255)
  %561 = icmp eq ptr addrspace(271) %560, null, !dbg !2256
  br i1 %561, label %565, label %562, !dbg !2258

562:                                              ; preds = %556
  %563 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 80, !dbg !2259
  %564 = getelementptr inbounds nuw i8, ptr addrspace(271) %560, i32 16, !dbg !2260
  %p32fix.5 = addrspacecast ptr addrspace(271) %563 to ptr
  %p32fix.6 = addrspacecast ptr addrspace(271) %564 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %p32fix.5, ptr noundef nonnull align 4 dereferenceable(64) %p32fix.6, i64 64, i1 false), !dbg !2261
  br label %565, !dbg !2259

565:                                              ; preds = %554, %562, %556, %432
  %566 = add nuw nsw i64 %433, 1, !dbg !2262
    #dbg_value(i64 %566, !258, !DIExpression(), !1666)
  %567 = icmp eq i64 %566, 50, !dbg !2263
  br i1 %567, label %568, label %432, !dbg !2264, !llvm.loop !2265

568:                                              ; preds = %565
  %569 = load i32, ptr addrspace(271) %86, align 4, !dbg !2268
  %570 = or i32 %569, 2, !dbg !2269
  br label %574, !dbg !2270

571:                                              ; preds = %368
  %572 = load i32, ptr addrspace(271) %86, align 4, !dbg !2271
  %573 = and i32 %572, -3, !dbg !2272
  br label %574

574:                                              ; preds = %571, %568
  %575 = phi i32 [ %573, %571 ], [ %570, %568 ], !dbg !2273
  store i32 %575, ptr addrspace(271) %86, align 4, !dbg !2273
  %576 = load i32, ptr addrspace(271) %83, align 4, !dbg !2274
  %577 = or i32 %576, 2, !dbg !2275
  store i32 %577, ptr addrspace(271) %83, align 4, !dbg !2276
    #dbg_value(i32 0, !258, !DIExpression(), !1666)
  %578 = addrspacecast ptr addrspace(271) %6 to ptr
  %579 = select i1 %50, float 8.000000e+00, float 4.000000e+00
  br label %580, !dbg !2277

580:                                              ; preds = %574, %676
  %581 = phi i64 [ 0, %574 ], [ %677, %676 ]
    #dbg_value(i64 %581, !258, !DIExpression(), !1666)
  %582 = trunc i64 %581 to i32, !dbg !2278
  %583 = add i32 %582, 4, !dbg !2278
  %584 = tail call ptr @BtlObj_GetNode(ptr noundef %578, i32 noundef %583) #10, !dbg !2278
  %585 = addrspacecast ptr %584 to ptr addrspace(271), !dbg !2279
    #dbg_value(ptr addrspace(271) %585, !339, !DIExpression(), !2280)
  %586 = icmp eq ptr addrspace(271) %585, null, !dbg !2281
  br i1 %586, label %676, label %587, !dbg !2283

587:                                              ; preds = %580
  %588 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 16, !dbg !2284
    #dbg_value(ptr addrspace(271) %588, !343, !DIExpression(), !2280)
  %589 = addrspacecast ptr addrspace(271) %588 to ptr, !dbg !2285
  tail call void @Mtx_StoreIdentity(ptr noundef %589) #10, !dbg !2286
    #dbg_value(i32 0, !259, !DIExpression(), !1666)
  store float 0x4078BFFFE0000000, ptr addrspace(271) %588, align 4, !dbg !2287
    #dbg_value(i32 1, !259, !DIExpression(), !1666)
  %590 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 36, !dbg !2289
  store float 0x4078BFFFE0000000, ptr addrspace(271) %590, align 4, !dbg !2290
    #dbg_value(i32 2, !259, !DIExpression(), !1666)
  %591 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 56, !dbg !2289
  store float 0x4078BFFFE0000000, ptr addrspace(271) %591, align 4, !dbg !2291
    #dbg_value(i32 3, !259, !DIExpression(), !1666)
  %592 = getelementptr inbounds nuw [2 x float], ptr @SpaceWish_Direct.formation, i64 %581, !dbg !2292
  %593 = load float, ptr %592, align 8, !dbg !2292
  %594 = fadd float %593, -1.700000e+01, !dbg !2293
  %595 = fmul float %594, 0x3FFCCCCCC0000000, !dbg !2294
  %596 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 64, !dbg !2295
  store float %595, ptr addrspace(271) %596, align 4, !dbg !2296
  %597 = getelementptr inbounds nuw i8, ptr %592, i64 4, !dbg !2297
  %598 = load float, ptr %597, align 4, !dbg !2297
  %599 = fadd float %598, -5.000000e+00, !dbg !2298
  %600 = fmul float %599, 0x3FFCCCCCC0000000, !dbg !2299
  %601 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 68, !dbg !2300
  store float %600, ptr addrspace(271) %601, align 4, !dbg !2301
  %602 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 72, !dbg !2302
  store float 7.600000e+01, ptr addrspace(271) %602, align 4, !dbg !2303
  br i1 %56, label %603, label %674, !dbg !2304

603:                                              ; preds = %587
  %604 = load i32, ptr @launchFrame, align 4, !dbg !2305
  %605 = icmp slt i32 %604, 0, !dbg !2306
  %606 = sitofp i32 %604 to float, !dbg !2307
  %607 = select i1 %605, float %0, float %606, !dbg !2307
    #dbg_value(float %607, !344, !DIExpression(), !2308)
  %608 = load i32, ptr @orbitFrame, align 4, !dbg !2309
  %609 = sitofp i32 %608 to float, !dbg !2309
  %610 = fsub float %607, %609, !dbg !2310
    #dbg_value(float %610, !414, !DIExpression(), !2311)
    #dbg_value(i32 %7, !415, !DIExpression(), !2311)
  br i1 %211, label %611, label %613, !dbg !2313

611:                                              ; preds = %603
  %612 = fmul float %610, 0x3F747AE140000000, !dbg !2315
  br label %633, !dbg !2316

613:                                              ; preds = %603
  %614 = fcmp ugt float %610, 1.000000e+00, !dbg !2317
  br i1 %614, label %615, label %633, !dbg !2319

615:                                              ; preds = %613
  %616 = fadd float %610, -1.000000e+00, !dbg !2320
    #dbg_value(float %616, !416, !DIExpression(), !2311)
  %617 = fmul float %616, 1.250000e-01, !dbg !2321
  %618 = fptosi float %617 to i32, !dbg !2322
    #dbg_value(i32 %618, !417, !DIExpression(), !2311)
    #dbg_value(i32 20, !418, !DIExpression(), !2311)
  %619 = icmp sgt i32 %618, 19, !dbg !2323
  br i1 %619, label %633, label %620, !dbg !2325

620:                                              ; preds = %615
  %621 = sext i32 %618 to i64, !dbg !2326
  %622 = getelementptr inbounds float, ptr @SpaceWish_OrbitAngle.angles, i64 %621, !dbg !2326
  %623 = load float, ptr %622, align 4, !dbg !2326
  %624 = getelementptr i8, ptr %622, i64 4, !dbg !2327
  %625 = load float, ptr %624, align 4, !dbg !2327
  %626 = fsub float %625, %623, !dbg !2328
  %627 = sitofp i32 %618 to float, !dbg !2329
  %628 = fmul float %627, 8.000000e+00, !dbg !2330
  %629 = fsub float %616, %628, !dbg !2331
  %630 = fmul float %629, %626, !dbg !2332
  %631 = fmul float %630, 1.250000e-01, !dbg !2333
  %632 = fadd float %623, %631, !dbg !2334
  br label %633, !dbg !2335

633:                                              ; preds = %611, %613, %615, %620
  %634 = phi float [ %612, %611 ], [ 0.000000e+00, %613 ], [ %632, %620 ], [ 0x4046037800000000, %615 ], !dbg !2311
    #dbg_value(float %634, !347, !DIExpression(), !2308)
  %635 = tail call float @Mathf_Sin(float noundef %634) #10, !dbg !2336
    #dbg_value(float %635, !348, !DIExpression(), !2308)
  %636 = fadd float %634, 0x3FF921FB40000000, !dbg !2337
  %637 = tail call float @Mathf_Sin(float noundef %636) #10, !dbg !2338
    #dbg_value(float %637, !349, !DIExpression(), !2308)
  %638 = fmul float %593, %637, !dbg !2339
  %639 = fmul float %598, %635, !dbg !2340
  %640 = fsub float %638, %639, !dbg !2341
    #dbg_value(float %640, !350, !DIExpression(), !2308)
  %641 = fmul float %593, %635, !dbg !2342
  %642 = fmul float %598, %637, !dbg !2343
  %643 = fadd float %641, %642, !dbg !2344
    #dbg_value(float %643, !351, !DIExpression(), !2308)
  %644 = load i32, ptr @launchFrame, align 4, !dbg !2345
  %645 = icmp slt i32 %644, 0, !dbg !2346
  br i1 %645, label %650, label %646, !dbg !2347

646:                                              ; preds = %633
  %647 = uitofp nneg i32 %644 to float, !dbg !2348
  %648 = fsub float %0, %647, !dbg !2349
  %649 = fdiv float %648, 5.400000e+01, !dbg !2350
  br label %650, !dbg !2345

650:                                              ; preds = %633, %646
  %651 = phi float [ %649, %646 ], [ 0.000000e+00, %633 ], !dbg !2351
    #dbg_value(float %651, !352, !DIExpression(), !2308)
  %652 = fcmp ogt float %651, 1.000000e+00, !dbg !2352
  %653 = select i1 %652, float 1.000000e+00, float %651, !dbg !2354
    #dbg_value(float %653, !352, !DIExpression(), !2308)
  %654 = fmul float %579, %653, !dbg !2355
  %655 = fadd float %654, 0x3FFCCCCCC0000000, !dbg !2356
    #dbg_value(float %655, !353, !DIExpression(), !2308)
  %656 = fmul float %640, %655, !dbg !2357
  %657 = fadd float %656, 0xC03E999980000000, !dbg !2358
  store float %657, ptr addrspace(271) %596, align 4, !dbg !2359
  %658 = fmul float %643, %655, !dbg !2360
  %659 = fadd float %658, -9.000000e+00, !dbg !2361
  store float %659, ptr addrspace(271) %601, align 4, !dbg !2362
  %660 = fmul float %640, 0x3FCEB851E0000000, !dbg !2363
  %661 = fadd float %660, 7.600000e+01, !dbg !2364
  %662 = icmp eq i64 %581, 3, !dbg !2365
  %663 = select i1 %662, float 4.700000e+02, float 9.500000e+01, !dbg !2366
  %664 = fmul float %663, %653, !dbg !2367
  %665 = fadd float %661, %664, !dbg !2368
  store float %665, ptr addrspace(271) %602, align 4, !dbg !2369
    #dbg_value(i32 0, !259, !DIExpression(), !1666)
  %666 = fmul float %653, 0x3FEF0A3D60000000
  %667 = fsub float 1.000000e+00, %666
  %668 = load float, ptr addrspace(271) %588, align 4, !dbg !2370
  %669 = fmul float %667, %668, !dbg !2372
  store float %669, ptr addrspace(271) %588, align 4, !dbg !2373
    #dbg_value(i32 1, !259, !DIExpression(), !1666)
  %670 = load float, ptr addrspace(271) %590, align 4, !dbg !2370
  %671 = fmul float %667, %670, !dbg !2374
  store float %671, ptr addrspace(271) %590, align 4, !dbg !2375
    #dbg_value(i32 2, !259, !DIExpression(), !1666)
  %672 = load float, ptr addrspace(271) %591, align 4, !dbg !2370
  %673 = fmul float %667, %672, !dbg !2376
  store float %673, ptr addrspace(271) %591, align 4, !dbg !2377
    #dbg_value(i32 3, !259, !DIExpression(), !1666)
  br label %674, !dbg !2378

674:                                              ; preds = %650, %587
  %675 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 80, !dbg !2378
  %p32fix.7 = addrspacecast ptr addrspace(271) %675 to ptr
  %p32fix.8 = addrspacecast ptr addrspace(271) %588 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %p32fix.7, ptr noundef nonnull align 4 dereferenceable(64) %p32fix.8, i64 64, i1 false), !dbg !2379
  br label %676, !dbg !2380

676:                                              ; preds = %580, %674
  %677 = add nuw nsw i64 %581, 1, !dbg !2381
    #dbg_value(i64 %677, !258, !DIExpression(), !1666)
  %678 = icmp eq i64 %677, 7, !dbg !2382
  br i1 %678, label %679, label %580, !dbg !2383, !llvm.loop !2384

679:                                              ; preds = %676, %77
  ret void, !dbg !2387
}

; Function Attrs: noimplicitfloat
declare !dbg !2388 dso_local void @BtlObj_UpdateVisibility(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2389 dso_local void @BtlObj_FinishVisibility(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2390 dso_local void @BtlStage_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2391 dso_local void @BtlScene_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2392 dso_local void @Dbg_ProfColor(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @ShenScene_DrawFrame() unnamed_addr #1 !dbg !2395 {
  %1 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2398
    #dbg_value(ptr addrspace(271) %1, !2397, !DIExpression(), !2399)
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2400
  tail call void @Gfx_MarkPass(i32 noundef 1) #10, !dbg !2401
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2402
  tail call void @StgModel_Cull(ptr noundef %2) #10, !dbg !2403
  tail call void @StgModel_Draw(ptr noundef %2) #10, !dbg !2404
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755520) #10, !dbg !2405
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2406
  tail call void @Gfx_MarkPass(i32 noundef 3) #10, !dbg !2407
  tail call void @StgFx_DrawPreNoCheck() #10, !dbg !2408
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !2409
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2410
  tail call void @Gfx_MarkPass(i32 noundef 2) #10, !dbg !2411
  tail call void @BtlObjDraw_Draw() #10, !dbg !2412
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143224000) #10, !dbg !2413
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2414
  tail call void @Gfx_MarkPass(i32 noundef 3) #10, !dbg !2415
  tail call void @StgFx_DrawNop() #10, !dbg !2416
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !2417
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2418
  tail call void @Gfx_MarkPass(i32 noundef 4) #10, !dbg !2419
  tail call void @Gfx_AddDefaultEnv() #10, !dbg !2420
  tail call void @BtlScene_Draw(i32 noundef 1) #10, !dbg !2421
  %3 = tail call i32 @Ot_Draw() #10, !dbg !2422
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272705) #10, !dbg !2423
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2424
  tail call void @Gfx_MarkPass(i32 noundef 3) #10, !dbg !2425
  tail call void @StgFx_DrawPost() #10, !dbg !2426
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !2427
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !2428
  tail call void @Gfx_MarkPass(i32 noundef 3) #10, !dbg !2429
  tail call void @StgFx_DrawOverlay() #10, !dbg !2430
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !2431
  tail call void @Gfx_MarkPass(i32 noundef 0) #10, !dbg !2432
  ret void, !dbg !2433
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SpaceWish_HasHalfFrame() local_unnamed_addr #1 !dbg !2434 {
  %1 = load i32, ptr @gPortStoryWishFilm, align 4, !dbg !2435
  %2 = icmp eq i32 %1, 0, !dbg !2437
  %3 = load ptr addrspace(271), ptr @gShenScene, align 4
  %4 = icmp ne ptr addrspace(271) %3, null
  %5 = select i1 %2, i1 %4, i1 false, !dbg !2438
  br i1 %5, label %6, label %29, !dbg !2438

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !2439
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2439
  %9 = icmp eq i32 %8, 2, !dbg !2440
  br i1 %9, label %10, label %29, !dbg !2441

10:                                               ; preds = %6
  %11 = tail call i32 @Port_SpaceWishChosen() #10, !dbg !2442
  %12 = icmp ne i32 %11, 0, !dbg !2443
  %13 = load i32, ptr @orbitFrame, align 4
  %14 = icmp sgt i32 %13, -1
  %15 = select i1 %12, i1 %14, i1 false, !dbg !2444
  %16 = load i32, ptr @launchFrame, align 4
  %17 = icmp slt i32 %16, 0
  %18 = select i1 %15, i1 %17, i1 false, !dbg !2444
  br i1 %18, label %19, label %29, !dbg !2444

19:                                               ; preds = %10
  %20 = tail call ptr @Battle_GetWork() #10, !dbg !2445
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 6640, !dbg !2446
  %22 = load i64, ptr %21, align 8, !dbg !2446
  %23 = and i64 %22, 256, !dbg !2447
  %24 = icmp eq i64 %23, 0, !dbg !2448
  br i1 %24, label %25, label %29, !dbg !2449

25:                                               ; preds = %19
  %26 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 1) #10, !dbg !2450
  %27 = icmp ne i32 %26, 0, !dbg !2451
  %28 = zext i1 %27 to i32, !dbg !2452
  br label %29

29:                                               ; preds = %0, %6, %25, %19, %10
  %30 = phi i32 [ 0, %19 ], [ 0, %10 ], [ %28, %25 ], [ 0, %6 ], [ 0, %0 ], !dbg !2453
  ret i32 %30, !dbg !2454
}

; Function Attrs: noimplicitfloat
declare !dbg !2455 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SpaceWish_DrawHalfFrame() local_unnamed_addr #1 !dbg !2458 {
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !2459
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 132, !dbg !2460
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2460
  %4 = sitofp i32 %3 to float, !dbg !2459
  %5 = fadd float %4, -5.000000e-01, !dbg !2461
  tail call fastcc void @SpaceWish_Direct(float noundef %5) #11, !dbg !2462
  tail call void @BtlObj_UpdateVisibility(i32 noundef 0) #10, !dbg !2463
  tail call void @BtlObj_FinishVisibility(i32 noundef 0) #10, !dbg !2464
  tail call fastcc void @ShenScene_DrawFrame() #11, !dbg !2465
  ret void, !dbg !2466
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenScene_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !2467 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2475
    #dbg_assign(i1 poison, !2472, !DIExpression(), !2475, ptr %2, !DIExpression(), !2476)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2477
    #dbg_assign(i1 poison, !2474, !DIExpression(), !2477, ptr %3, !DIExpression(), !2476)
    #dbg_value(i32 %0, !2469, !DIExpression(), !2478)
  %4 = tail call ptr @Battle_GetWork() #10, !dbg !2479
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !2480
  %6 = load i64, ptr %5, align 8, !dbg !2481
  %7 = and i64 %6, -257, !dbg !2482
  store i64 %7, ptr %5, align 8, !dbg !2483
  %8 = tail call ptr @Heap_Alloc(i32 noundef 136, i32 noundef 32, i32 noundef 0, i32 noundef 2) #10, !dbg !2484
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2485
  store ptr addrspace(271) %9, ptr @gShenScene, align 4, !dbg !2486
  %10 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 136) #10, !dbg !2487
  %11 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !2488
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 124, !dbg !2489
  store i32 %0, ptr addrspace(271) %12, align 4, !dbg !2490
  tail call void @BtlObj_Init(i32 noundef 0) #10, !dbg !2491
  tail call void @BtlObj_SetUnk44FC4(float noundef 2.000000e+00) #10, !dbg !2492
  tail call void @Job_Clear() #10, !dbg !2493
  %13 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !2494
    #dbg_value(ptr addrspace(271) %13, !2470, !DIExpression(), !2478)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2495
  %15 = tail call ptr @memset(ptr noundef %14, i32 noundef 0, i32 noundef 12) #10, !dbg !2496
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2497
  store ptr addrspace(271) addrspacecast (ptr @ShenScene_StepLoad to ptr addrspace(271)), ptr addrspace(271) %16, align 4, !dbg !2498
  %17 = tail call i32 @Job_Push(ptr noundef %14) #10, !dbg !2499
  tail call void @Load_RunBlocking() #10, !dbg !2500
  tail call void @Battle_ClearWork() #10, !dbg !2501
  tail call void @DemoCam_Init() #10, !dbg !2502
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !2503
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) @__const.ShenScene_Init.eye, i64 16, i1 false), !dbg !2504, !DIAssignID !2505
    #dbg_assign(i1 poison, !2472, !DIExpression(), !2505, ptr %2, !DIExpression(), !2476)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !2503
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) @__const.ShenScene_Init.rot, i64 16, i1 false), !dbg !2506, !DIAssignID !2507
    #dbg_assign(i1 poison, !2474, !DIExpression(), !2507, ptr %3, !DIExpression(), !2476)
  call void @DemoCam_SetFixedPose(ptr noundef nonnull %2, ptr noundef nonnull %3) #10, !dbg !2508
  %18 = call i32 @DemoCam_Update() #10, !dbg !2509
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !2510
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !2510
  call void @StgModel_InitStage() #10, !dbg !2511
  call void @StgFx_Init() #10, !dbg !2512
  call void @Ot_Init() #10, !dbg !2513
  call void @BtlScene_Init(i32 noundef 8) #10, !dbg !2514
  call void @ShenScene_StartSeq() #11, !dbg !2515
  call void @Fade_Start(i32 noundef 0, i32 noundef 1, float noundef 1.000000e+00) #10, !dbg !2516
  ret void, !dbg !2517
}

; Function Attrs: noimplicitfloat
declare !dbg !2518 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2522 dso_local void @BtlObj_Init(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2523 dso_local void @BtlObj_SetUnk44FC4(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2524 dso_local void @Job_Clear() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2525 dso_local i32 @Job_Push(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2529 dso_local void @Load_RunBlocking() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2530 dso_local void @Battle_ClearWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2531 dso_local void @DemoCam_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2532 dso_local void @StgModel_InitStage() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2533 dso_local void @StgFx_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2534 dso_local void @Ot_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2535 dso_local void @BtlScene_Init(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenScene_Term() local_unnamed_addr #1 !dbg !2536 {
  store ptr addrspace(271) null, ptr @entranceObj, align 4, !dbg !2537
  store i32 -1, ptr @entranceSlot, align 4, !dbg !2538
  %1 = load ptr addrspace(271), ptr @gShenScene, align 4, !dbg !2539
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2539
  tail call void @Heap_Free(ptr noundef %2) #10, !dbg !2540
  tail call void @File_CancelRequests() #10, !dbg !2541
  tail call void @Job_Clear() #10, !dbg !2542
  tail call void @BtlObj_Term() #10, !dbg !2543
  tail call void @DemoCam_Term() #10, !dbg !2544
  tail call void @StgFx_Term() #10, !dbg !2545
  tail call void @BtlStage_Term() #10, !dbg !2546
  tail call void @BtlScene_Term() #10, !dbg !2547
  tail call void @Ot_Term() #10, !dbg !2548
  tail call void @Dma_ResetBuffers() #10, !dbg !2549
  tail call void @Adx_StopAll() #10, !dbg !2550
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2551
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2552
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2552
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2553
  tail call void @Heap_Free(ptr noundef %6) #10, !dbg !2554
  tail call void @Fade_ResetAll() #10, !dbg !2555
  ret void, !dbg !2556
}

; Function Attrs: noimplicitfloat
declare !dbg !2557 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2558 dso_local void @File_CancelRequests() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2559 dso_local void @BtlObj_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2560 dso_local void @DemoCam_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2561 dso_local void @StgFx_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2562 dso_local void @BtlStage_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2563 dso_local void @BtlScene_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2564 dso_local void @Ot_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2565 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2566 dso_local void @Adx_StopAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2567 dso_local void @Fade_ResetAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2568 dso_local void @StgBlur_SetColor3Rgba(i32 noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2571 dso_local void @StgBlur_SetColor0Rgba(i32 noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2572 dso_local void @StgBlur_SetColor1Rgba(i32 noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2573 dso_local void @StgBlur_SetColor2Rgba(i32 noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2574 dso_local i32 @Snd_PlaySeEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2577 dso_local i32 @Port_SpaceWishChosen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2578 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2579 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2582 dso_local void @SpaceWish_ApplyCamera(float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !2585 dso_local void @Gfx_MarkPass(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2586 dso_local void @StgModel_Cull(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2587 dso_local void @StgModel_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2588 dso_local void @StgFx_DrawPreNoCheck() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2589 dso_local void @BtlObjDraw_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2590 dso_local void @StgFx_DrawNop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2591 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2592 dso_local void @BtlScene_Draw(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2593 dso_local i32 @Ot_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2594 dso_local void @StgFx_DrawPost() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2595 dso_local void @StgFx_DrawOverlay() local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nounwind }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!422, !423, !424, !425, !426, !427, !428}
!llvm.ident = !{!429}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gShenScene", scope: !2, file: !28, line: 106, type: !123, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !86, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/battle/view_b_d.c", directory: "/tmp/bt3-wish-orbita-fluida")
!4 = !{!5, !9, !24, !6, !26, !34, !35, !52, !63, !72, !16, !73, !74, !75, !85}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-wish-orbita-fluida")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !11, line: 37, baseType: !12)
!11 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3-wish-orbita-fluida")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !11, line: 30, size: 192, elements: !13)
!13 = !{!14, !17, !18, !21, !22, !23}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !12, file: !11, line: 31, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !16)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !12, file: !11, line: 32, baseType: !15, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !12, file: !11, line: 33, baseType: !19, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !20)
!20 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !12, file: !11, line: 34, baseType: !19, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !12, file: !11, line: 35, baseType: !19, size: 32, offset: 128)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !12, file: !11, line: 36, baseType: !19, size: 32, offset: 160)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenCommon", file: !28, line: 32, baseType: !29)
!28 = !DIFile(filename: "port/build/gen/src/src/battle/view_b_d.c", directory: "/tmp/bt3-wish-orbita-fluida")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenCommon", file: !28, line: 29, size: 64, elements: !30)
!30 = !{!31, !32}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !29, file: !28, line: 30, baseType: !15, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !29, file: !28, line: 31, baseType: !33, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DISubroutineType(types: !37)
!37 = !{!15, !38}
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenSeq", file: !40, line: 247, size: 256, elements: !41)
!40 = !DIFile(filename: "include/battle/view_b.h", directory: "/tmp/bt3-wish-orbita-fluida")
!41 = !{!42, !43, !44, !45, !49, !50, !51}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !39, file: !40, line: 248, baseType: !15, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "seStep", scope: !39, file: !40, line: 249, baseType: !15, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "cam", scope: !39, file: !40, line: 250, baseType: !33, size: 32, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "cams", scope: !39, file: !40, line: 251, baseType: !46, size: 64, offset: 96)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 2)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "camIdx", scope: !39, file: !40, line: 252, baseType: !15, size: 32, offset: 160)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "fn", scope: !39, file: !40, line: 253, baseType: !35, size: 32, offset: 192)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !39, file: !40, line: 254, baseType: !15, size: 32, offset: 224)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "Job", file: !54, line: 13, baseType: !55)
!54 = !DIFile(filename: "include/sys/job.h", directory: "/tmp/bt3-wish-orbita-fluida")
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Job", file: !54, line: 10, size: 64, elements: !56)
!56 = !{!57, !58}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !55, file: !54, line: 11, baseType: !15, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !55, file: !54, line: 12, baseType: !59, size: 32, offset: 32)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!60 = !DISubroutineType(types: !61)
!61 = !{!15, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !65, line: 27, baseType: !66)
!65 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-wish-orbita-fluida")
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !65, line: 25, size: 512, elements: !67)
!67 = !{!68}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !66, file: !65, line: 26, baseType: !69, size: 512)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 512, elements: !70)
!70 = !{!71, !71}
!71 = !DISubrange(count: 4)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenGlint", file: !77, line: 8, baseType: !78)
!77 = !DIFile(filename: "src/battle/shen_glint.inc", directory: "/tmp/bt3-wish-orbita-fluida")
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenGlint", file: !77, line: 4, size: 64, elements: !79)
!79 = !{!80, !81, !84}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !78, file: !77, line: 5, baseType: !6, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !78, file: !77, line: 6, baseType: !82, size: 16, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !83)
!83 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "vertices", scope: !78, file: !77, line: 7, baseType: !82, size: 16, offset: 48)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!86 = !{!0, !87, !204, !206, !211, !216, !221, !226, !231, !233, !235, !237, !239, !241, !246, !248, !357, !362, !374, !389, !403, !408}
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "c", scope: !89, file: !28, line: 240, type: !203, isLocal: true, isDefinition: true)
!89 = distinct !DISubprogram(name: "ShenScene_StepSeq", scope: !28, file: !28, line: 181, type: !90, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !94, keyInstructions: true)
!90 = !DISubroutineType(types: !91)
!91 = !{!15, !92}
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenSeq", file: !40, line: 255, baseType: !39)
!94 = !{!95, !96, !97, !106, !107, !108, !121, !122, !144, !145, !146, !147, !148, !149, !150, !153, !154, !155, !161, !162, !164, !168, !175, !176, !179, !193, !200, !201, !202}
!95 = !DILocalVariable(name: "seq", arg: 1, scope: !89, file: !28, line: 181, type: !92)
!96 = !DILocalVariable(name: "m", scope: !89, file: !28, line: 182, type: !64)
!97 = !DILocalVariable(name: "center", scope: !89, file: !28, line: 183, type: !98)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenVec", file: !28, line: 155, baseType: !99, align: 128)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !65, line: 13, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !65, line: 8, size: 128, elements: !101)
!101 = !{!102, !103, !104, !105}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !100, file: !65, line: 9, baseType: !20, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !100, file: !65, line: 10, baseType: !20, size: 32, offset: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !100, file: !65, line: 11, baseType: !20, size: 32, offset: 64)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !100, file: !65, line: 12, baseType: !20, size: 32, offset: 96)
!106 = !DILocalVariable(name: "lo", scope: !89, file: !28, line: 184, type: !19)
!107 = !DILocalVariable(name: "hi", scope: !89, file: !28, line: 185, type: !19)
!108 = !DILocalVariable(name: "actor", scope: !89, file: !28, line: 186, type: !109)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenActor", file: !40, line: 263, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenActor", file: !40, line: 258, size: 320, elements: !112)
!112 = !{!113, !115, !116, !117}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !111, file: !40, line: 259, baseType: !114, size: 64)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !47)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !111, file: !40, line: 260, baseType: !15, size: 32, offset: 64)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !111, file: !40, line: 261, baseType: !74, size: 32, offset: 96)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !111, file: !40, line: 262, baseType: !118, size: 192, offset: 128)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 192, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 6)
!121 = !DILocalVariable(name: "ramp", scope: !89, file: !28, line: 187, type: !9)
!122 = !DILocalVariable(name: "work", scope: !89, file: !28, line: 188, type: !123)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenScene", file: !40, line: 279, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenScene", file: !40, line: 272, size: 1088, elements: !126)
!126 = !{!127, !138, !140, !141, !142, !143}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "job", scope: !125, file: !40, line: 273, baseType: !128, size: 96)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenJob", file: !40, line: 270, baseType: !129)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenJob", file: !40, line: 266, size: 96, elements: !130)
!130 = !{!131, !132, !137}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !129, file: !40, line: 267, baseType: !15, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !129, file: !40, line: 268, baseType: !133, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 32)
!134 = !DISubroutineType(types: !135)
!135 = !{!15, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !129, file: !40, line: 269, baseType: !15, size: 32, offset: 64)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "actor", scope: !125, file: !40, line: 274, baseType: !139, size: 640, offset: 96)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 640, elements: !47)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !125, file: !40, line: 275, baseType: !93, size: 256, offset: 736)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "dragon", scope: !125, file: !40, line: 276, baseType: !15, size: 32, offset: 992)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !125, file: !40, line: 277, baseType: !19, size: 32, offset: 1024)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !125, file: !40, line: 278, baseType: !15, size: 32, offset: 1056)
!144 = !DILocalVariable(name: "shake", scope: !89, file: !28, line: 189, type: !19)
!145 = !DILocalVariable(name: "zero", scope: !89, file: !28, line: 190, type: !19)
!146 = !DILocalVariable(name: "half", scope: !89, file: !28, line: 191, type: !19)
!147 = !DILocalVariable(name: "dragon", scope: !89, file: !28, line: 192, type: !15)
!148 = !DILocalVariable(name: "frame", scope: !89, file: !28, line: 193, type: !15)
!149 = !DILocalVariable(name: "volume", scope: !89, file: !28, line: 194, type: !15)
!150 = !DILocalVariable(name: "dragon", scope: !151, file: !28, line: 198, type: !109)
!151 = distinct !DILexicalBlock(scope: !152, file: !28, line: 197, column: 13)
!152 = distinct !DILexicalBlock(scope: !89, file: !28, line: 196, column: 24)
!153 = !DILocalVariable(name: "balls", scope: !151, file: !28, line: 199, type: !109)
!154 = !DILocalVariable(name: "w", scope: !151, file: !28, line: 200, type: !123)
!155 = !DILocalVariable(name: "p", scope: !156, file: !28, line: 264, type: !158)
!156 = distinct !DILexicalBlock(scope: !157, file: !28, line: 263, column: 9)
!157 = distinct !DILexicalBlock(scope: !152, file: !28, line: 251, column: 13)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 384, align: 128, elements: !159)
!159 = !{!160}
!160 = !DISubrange(count: 3)
!161 = !DILocalVariable(name: "r", scope: !156, file: !28, line: 269, type: !158)
!162 = !DILocalVariable(name: "balls", scope: !163, file: !28, line: 323, type: !109)
!163 = distinct !DILexicalBlock(scope: !152, file: !28, line: 322, column: 9)
!164 = !DILocalVariable(name: "level", scope: !165, file: !28, line: 352, type: !19)
!165 = distinct !DILexicalBlock(scope: !166, file: !28, line: 351, column: 48)
!166 = distinct !DILexicalBlock(scope: !167, file: !28, line: 351, column: 13)
!167 = distinct !DILexicalBlock(scope: !89, file: !28, line: 346, column: 26)
!168 = !DILocalVariable(name: "__r2l4", scope: !169, file: !28, line: 368, type: !16)
!169 = distinct !DILexicalBlock(scope: !170, file: !28, line: 368, column: 47)
!170 = distinct !DILexicalBlock(scope: !171, file: !28, line: 368, column: 20)
!171 = distinct !DILexicalBlock(scope: !172, file: !28, line: 366, column: 35)
!172 = distinct !DILexicalBlock(scope: !173, file: !28, line: 366, column: 16)
!173 = distinct !DILexicalBlock(scope: !174, file: !28, line: 365, column: 29)
!174 = distinct !DILexicalBlock(scope: !167, file: !28, line: 365, column: 13)
!175 = !DILocalVariable(name: "__r2l5", scope: !169, file: !28, line: 368, type: !15)
!176 = !DILocalVariable(name: "__r2l6", scope: !169, file: !28, line: 368, type: !177)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 64)
!178 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!179 = !DILocalVariable(name: "__r2l7", scope: !169, file: !28, line: 368, type: !180)
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 64)
!181 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !182, line: 34, baseType: !183)
!182 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !182, line: 24, size: 384, align: 64, elements: !184)
!184 = !{!185, !186, !187, !188, !189, !190, !191, !192}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !183, file: !182, line: 25, baseType: !177, size: 64)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !183, file: !182, line: 26, baseType: !16, size: 32, offset: 64)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !183, file: !182, line: 27, baseType: !177, size: 64, offset: 128)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !183, file: !182, line: 28, baseType: !16, size: 32, offset: 192)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !183, file: !182, line: 29, baseType: !16, size: 32, offset: 224)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !183, file: !182, line: 30, baseType: !16, size: 32, offset: 256)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !183, file: !182, line: 31, baseType: !16, size: 32, offset: 288)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !183, file: !182, line: 32, baseType: !177, size: 64, offset: 320)
!193 = !DILocalVariable(name: "__r2l8", scope: !194, file: !28, line: 380, type: !19)
!194 = distinct !DILexicalBlock(scope: !195, file: !28, line: 380, column: 47)
!195 = distinct !DILexicalBlock(scope: !196, file: !28, line: 380, column: 20)
!196 = distinct !DILexicalBlock(scope: !197, file: !28, line: 378, column: 35)
!197 = distinct !DILexicalBlock(scope: !198, file: !28, line: 378, column: 16)
!198 = distinct !DILexicalBlock(scope: !199, file: !28, line: 377, column: 112)
!199 = distinct !DILexicalBlock(scope: !167, file: !28, line: 375, column: 13)
!200 = !DILocalVariable(name: "__r2l9", scope: !194, file: !28, line: 380, type: !15)
!201 = !DILocalVariable(name: "__r2l10", scope: !194, file: !28, line: 380, type: !177)
!202 = !DILocalVariable(name: "__r2l11", scope: !194, file: !28, line: 380, type: !180)
!203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !98)
!204 = !DIGlobalVariableExpression(var: !205, expr: !DIExpression())
!205 = distinct !DIGlobalVariable(name: "c", scope: !89, file: !28, line: 303, type: !203, isLocal: true, isDefinition: true)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !28, line: 368, type: !208, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 128, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 16)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !28, line: 368, type: !213, isLocal: true, isDefinition: true)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 280, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 35)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(scope: null, file: !28, line: 380, type: !218, isLocal: true, isDefinition: true)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 312, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 39)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !28, line: 417, type: !223, isLocal: true, isDefinition: true)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 176, elements: !224)
!224 = !{!225}
!225 = !DISubrange(count: 22)
!226 = !DIGlobalVariableExpression(var: !227, expr: !DIExpression())
!227 = distinct !DIGlobalVariable(scope: null, file: !28, line: 629, type: !228, isLocal: true, isDefinition: true)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 136, elements: !229)
!229 = !{!230}
!230 = !DISubrange(count: 17)
!231 = !DIGlobalVariableExpression(var: !232, expr: !DIExpression())
!232 = distinct !DIGlobalVariable(name: "entranceObj", scope: !2, file: !28, line: 175, type: !74, isLocal: true, isDefinition: true)
!233 = !DIGlobalVariableExpression(var: !234, expr: !DIExpression())
!234 = distinct !DIGlobalVariable(name: "farewellFrame", scope: !2, file: !28, line: 169, type: !16, isLocal: true, isDefinition: true)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(name: "launchFrame", scope: !2, file: !28, line: 169, type: !16, isLocal: true, isDefinition: true)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(name: "orbitFrame", scope: !2, file: !28, line: 169, type: !16, isLocal: true, isDefinition: true)
!239 = !DIGlobalVariableExpression(var: !240, expr: !DIExpression())
!240 = distinct !DIGlobalVariable(name: "spaceCueFrame", scope: !2, file: !28, line: 174, type: !16, isLocal: true, isDefinition: true)
!241 = !DIGlobalVariableExpression(var: !242, expr: !DIExpression())
!242 = distinct !DIGlobalVariable(scope: null, file: !28, line: 178, type: !243, isLocal: true, isDefinition: true)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 440, elements: !244)
!244 = !{!245}
!245 = !DISubrange(count: 55)
!246 = !DIGlobalVariableExpression(var: !247, expr: !DIExpression())
!247 = distinct !DIGlobalVariable(name: "entranceSlot", scope: !2, file: !28, line: 174, type: !16, isLocal: true, isDefinition: true)
!248 = !DIGlobalVariableExpression(var: !249, expr: !DIExpression())
!249 = distinct !DIGlobalVariable(name: "formation", scope: !250, file: !251, line: 99, type: !354, isLocal: true, isDefinition: true)
!250 = distinct !DISubprogram(name: "SpaceWish_Direct", scope: !251, file: !251, line: 86, type: !252, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !254, keyInstructions: true)
!251 = !DIFile(filename: "src/battle/scene.inc", directory: "/tmp/bt3-wish-orbita-fluida")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !20}
!254 = !{!255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !275, !278, !279, !280, !281, !282, !283, !284, !285, !288, !291, !294, !297, !312, !313, !314, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !332, !333, !334, !335, !336, !339, !343, !344, !347, !348, !349, !350, !351, !352, !353}
!255 = !DILocalVariable(name: "frame", arg: 1, scope: !250, file: !251, line: 86, type: !20)
!256 = !DILocalVariable(name: "dragon", scope: !250, file: !251, line: 87, type: !74)
!257 = !DILocalVariable(name: "balls", scope: !250, file: !251, line: 87, type: !74)
!258 = !DILocalVariable(name: "i", scope: !250, file: !251, line: 88, type: !16)
!259 = !DILocalVariable(name: "j", scope: !250, file: !251, line: 88, type: !16)
!260 = !DILocalVariable(name: "k", scope: !250, file: !251, line: 88, type: !16)
!261 = !DILocalVariable(name: "motion", scope: !250, file: !251, line: 89, type: !16)
!262 = !DILocalVariable(name: "age", scope: !250, file: !251, line: 90, type: !16)
!263 = !DILocalVariable(name: "flight", scope: !250, file: !251, line: 91, type: !20)
!264 = !DILocalVariable(name: "trail", scope: !250, file: !251, line: 92, type: !20)
!265 = !DILocalVariable(name: "beat", scope: !250, file: !251, line: 93, type: !20)
!266 = !DILocalVariable(name: "yaw", scope: !250, file: !251, line: 94, type: !20)
!267 = !DILocalVariable(name: "cy", scope: !250, file: !251, line: 95, type: !20)
!268 = !DILocalVariable(name: "sy", scope: !250, file: !251, line: 95, type: !20)
!269 = !DILocalVariable(name: "farewell", scope: !250, file: !251, line: 96, type: !16)
!270 = !DILocalVariable(name: "nativeIntro", scope: !250, file: !251, line: 97, type: !16)
!271 = !DILocalVariable(name: "showDragon", scope: !250, file: !251, line: 98, type: !16)
!272 = !DILocalVariable(name: "neck", scope: !273, file: !251, line: 109, type: !74)
!273 = distinct !DILexicalBlock(scope: !274, file: !251, line: 108, column: 74)
!274 = distinct !DILexicalBlock(scope: !250, file: !251, line: 108, column: 8)
!275 = !DILocalVariable(name: "__r2l13", scope: !276, file: !251, line: 110, type: !20)
!276 = distinct !DILexicalBlock(scope: !277, file: !251, line: 110, column: 19)
!277 = distinct !DILexicalBlock(scope: !273, file: !251, line: 110, column: 12)
!278 = !DILocalVariable(name: "__r2l14", scope: !276, file: !251, line: 110, type: !20)
!279 = !DILocalVariable(name: "__r2l15", scope: !276, file: !251, line: 110, type: !20)
!280 = !DILocalVariable(name: "__r2l16", scope: !276, file: !251, line: 110, type: !19)
!281 = !DILocalVariable(name: "__r2l17", scope: !276, file: !251, line: 110, type: !20)
!282 = !DILocalVariable(name: "__r2l18", scope: !276, file: !251, line: 110, type: !16)
!283 = !DILocalVariable(name: "__r2l19", scope: !276, file: !251, line: 110, type: !177)
!284 = !DILocalVariable(name: "__r2l20", scope: !276, file: !251, line: 110, type: !180)
!285 = !DILocalVariable(name: "elapsed", scope: !286, file: !251, line: 113, type: !20)
!286 = distinct !DILexicalBlock(scope: !287, file: !251, line: 112, column: 17)
!287 = distinct !DILexicalBlock(scope: !250, file: !251, line: 112, column: 8)
!288 = !DILocalVariable(name: "pull", scope: !289, file: !251, line: 115, type: !20)
!289 = distinct !DILexicalBlock(scope: !290, file: !251, line: 114, column: 27)
!290 = distinct !DILexicalBlock(scope: !286, file: !251, line: 114, column: 12)
!291 = !DILocalVariable(name: "slide", scope: !292, file: !251, line: 118, type: !20)
!292 = distinct !DILexicalBlock(scope: !293, file: !251, line: 117, column: 40)
!293 = distinct !DILexicalBlock(scope: !290, file: !251, line: 117, column: 18)
!294 = !DILocalVariable(name: "push", scope: !295, file: !251, line: 122, type: !20)
!295 = distinct !DILexicalBlock(scope: !296, file: !251, line: 121, column: 31)
!296 = distinct !DILexicalBlock(scope: !287, file: !251, line: 121, column: 14)
!297 = !DILocalVariable(name: "joint", scope: !298, file: !251, line: 130, type: !302)
!298 = distinct !DILexicalBlock(scope: !299, file: !251, line: 129, column: 70)
!299 = distinct !DILexicalBlock(scope: !300, file: !251, line: 129, column: 9)
!300 = distinct !DILexicalBlock(scope: !301, file: !251, line: 127, column: 21)
!301 = distinct !DILexicalBlock(scope: !250, file: !251, line: 127, column: 9)
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !303, size: 32)
!303 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !304)
!304 = !DIDerivedType(tag: DW_TAG_typedef, name: "WishJointPose", file: !251, line: 4, baseType: !305)
!305 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "WishJointPose", file: !251, line: 4, size: 448, elements: !306)
!306 = !{!307, !308, !309}
!307 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !305, file: !251, line: 4, baseType: !16, size: 32)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !305, file: !251, line: 4, baseType: !16, size: 32, offset: 32)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "basis", scope: !305, file: !251, line: 4, baseType: !310, size: 384, offset: 64)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 384, elements: !311)
!311 = !{!71, !160}
!312 = !DILocalVariable(name: "part", scope: !298, file: !251, line: 131, type: !74)
!313 = !DILocalVariable(name: "m", scope: !298, file: !251, line: 132, type: !63)
!314 = !DILocalVariable(name: "bind", scope: !315, file: !251, line: 137, type: !316)
!315 = distinct !DILexicalBlock(scope: !298, file: !251, line: 136, column: 13)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !317, size: 32)
!317 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !20)
!318 = !DILocalVariable(name: "wing", scope: !315, file: !251, line: 138, type: !16)
!319 = !DILocalVariable(name: "station", scope: !315, file: !251, line: 139, type: !20)
!320 = !DILocalVariable(name: "wave", scope: !315, file: !251, line: 141, type: !20)
!321 = !DILocalVariable(name: "roll", scope: !315, file: !251, line: 142, type: !20)
!322 = !DILocalVariable(name: "cr", scope: !315, file: !251, line: 143, type: !20)
!323 = !DILocalVariable(name: "sr", scope: !315, file: !251, line: 143, type: !20)
!324 = !DILocalVariable(name: "px", scope: !315, file: !251, line: 144, type: !20)
!325 = !DILocalVariable(name: "py", scope: !315, file: !251, line: 144, type: !20)
!326 = !DILocalVariable(name: "x", scope: !315, file: !251, line: 145, type: !20)
!327 = !DILocalVariable(name: "y", scope: !315, file: !251, line: 146, type: !20)
!328 = !DILocalVariable(name: "z", scope: !315, file: !251, line: 147, type: !20)
!329 = !DILocalVariable(name: "angle", scope: !330, file: !251, line: 155, type: !20)
!330 = distinct !DILexicalBlock(scope: !331, file: !251, line: 152, column: 53)
!331 = distinct !DILexicalBlock(scope: !315, file: !251, line: 152, column: 20)
!332 = !DILocalVariable(name: "sn", scope: !330, file: !251, line: 156, type: !20)
!333 = !DILocalVariable(name: "cs", scope: !330, file: !251, line: 156, type: !20)
!334 = !DILocalVariable(name: "hy", scope: !330, file: !251, line: 157, type: !20)
!335 = !DILocalVariable(name: "hz", scope: !330, file: !251, line: 157, type: !20)
!336 = !DILocalVariable(name: "parent", scope: !337, file: !251, line: 169, type: !74)
!337 = distinct !DILexicalBlock(scope: !338, file: !251, line: 168, column: 18)
!338 = distinct !DILexicalBlock(scope: !298, file: !251, line: 167, column: 16)
!339 = !DILocalVariable(name: "part", scope: !340, file: !251, line: 178, type: !74)
!340 = distinct !DILexicalBlock(scope: !341, file: !251, line: 177, column: 26)
!341 = distinct !DILexicalBlock(scope: !342, file: !251, line: 177, column: 9)
!342 = distinct !DILexicalBlock(scope: !250, file: !251, line: 175, column: 5)
!343 = !DILocalVariable(name: "m", scope: !340, file: !251, line: 179, type: !63)
!344 = !DILocalVariable(name: "end", scope: !345, file: !251, line: 188, type: !20)
!345 = distinct !DILexicalBlock(scope: !346, file: !251, line: 185, column: 25)
!346 = distinct !DILexicalBlock(scope: !340, file: !251, line: 185, column: 16)
!347 = !DILocalVariable(name: "phase", scope: !345, file: !251, line: 189, type: !20)
!348 = !DILocalVariable(name: "sn", scope: !345, file: !251, line: 190, type: !20)
!349 = !DILocalVariable(name: "cs", scope: !345, file: !251, line: 190, type: !20)
!350 = !DILocalVariable(name: "x", scope: !345, file: !251, line: 191, type: !20)
!351 = !DILocalVariable(name: "y", scope: !345, file: !251, line: 192, type: !20)
!352 = !DILocalVariable(name: "flight", scope: !345, file: !251, line: 193, type: !20)
!353 = !DILocalVariable(name: "spread", scope: !345, file: !251, line: 195, type: !20)
!354 = !DICompositeType(tag: DW_TAG_array_type, baseType: !317, size: 448, elements: !355)
!355 = !{!356, !48}
!356 = !DISubrange(count: 7)
!357 = !DIGlobalVariableExpression(var: !358, expr: !DIExpression())
!358 = distinct !DIGlobalVariable(scope: null, file: !251, line: 110, type: !359, isLocal: true, isDefinition: true)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 472, elements: !360)
!360 = !{!361}
!361 = !DISubrange(count: 59)
!362 = !DIGlobalVariableExpression(var: !363, expr: !DIExpression())
!363 = distinct !DIGlobalVariable(name: "skyPoints", scope: !2, file: !251, line: 12, type: !364, isLocal: true, isDefinition: true)
!364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !365, size: 102624, elements: !372)
!365 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !366)
!366 = !DIDerivedType(tag: DW_TAG_typedef, name: "SkyPoint", file: !251, line: 9, baseType: !367)
!367 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !251, line: 9, size: 96, elements: !368)
!368 = !{!369, !370, !371}
!369 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !367, file: !251, line: 9, baseType: !16, size: 32)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !367, file: !251, line: 9, baseType: !20, size: 32, offset: 32)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !367, file: !251, line: 9, baseType: !20, size: 32, offset: 64)
!372 = !{!373}
!373 = !DISubrange(count: 1069)
!374 = !DIGlobalVariableExpression(var: !375, expr: !DIExpression())
!375 = distinct !DIGlobalVariable(name: "facets", scope: !2, file: !251, line: 16, type: !376, isLocal: true, isDefinition: true)
!376 = !DICompositeType(tag: DW_TAG_array_type, baseType: !377, size: 10752, elements: !387)
!377 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !378)
!378 = !DIDerivedType(tag: DW_TAG_typedef, name: "StarFacet", file: !251, line: 15, baseType: !379)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !251, line: 15, size: 448, elements: !380)
!380 = !{!381, !382, !383}
!381 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !379, file: !251, line: 15, baseType: !16, size: 32)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !379, file: !251, line: 15, baseType: !16, size: 32, offset: 32)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "coords", scope: !379, file: !251, line: 15, baseType: !384, size: 384, offset: 64)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 384, elements: !385)
!385 = !{!386}
!386 = !DISubrange(count: 12)
!387 = !{!388}
!388 = !DISubrange(count: 24)
!389 = !DIGlobalVariableExpression(var: !390, expr: !DIExpression())
!390 = distinct !DIGlobalVariable(name: "wishElbows", scope: !2, file: !251, line: 50, type: !391, isLocal: true, isDefinition: true)
!391 = !DICompositeType(tag: DW_TAG_array_type, baseType: !392, size: 5120, elements: !401)
!392 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !393)
!393 = !DIDerivedType(tag: DW_TAG_typedef, name: "WishElbowVertex", file: !251, line: 49, baseType: !394)
!394 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !251, line: 49, size: 160, elements: !395)
!395 = !{!396, !397, !398, !399, !400}
!396 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !394, file: !251, line: 49, baseType: !16, size: 32)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !394, file: !251, line: 49, baseType: !20, size: 32, offset: 32)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !394, file: !251, line: 49, baseType: !20, size: 32, offset: 64)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "nx", scope: !394, file: !251, line: 49, baseType: !20, size: 32, offset: 96)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "ny", scope: !394, file: !251, line: 49, baseType: !20, size: 32, offset: 128)
!401 = !{!402}
!402 = !DISubrange(count: 32)
!403 = !DIGlobalVariableExpression(var: !404, expr: !DIExpression())
!404 = distinct !DIGlobalVariable(name: "spacePose", scope: !2, file: !251, line: 5, type: !405, isLocal: true, isDefinition: true)
!405 = !DICompositeType(tag: DW_TAG_array_type, baseType: !303, size: 22400, elements: !406)
!406 = !{!407}
!407 = !DISubrange(count: 50)
!408 = !DIGlobalVariableExpression(var: !409, expr: !DIExpression())
!409 = distinct !DIGlobalVariable(name: "angles", scope: !410, file: !251, line: 72, type: !419, isLocal: true, isDefinition: true)
!410 = distinct !DISubprogram(name: "SpaceWish_OrbitAngle", scope: !251, file: !251, line: 71, type: !411, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !413, keyInstructions: true)
!411 = !DISubroutineType(types: !412)
!412 = !{!20, !20, !16}
!413 = !{!414, !415, !416, !417, !418}
!414 = !DILocalVariable(name: "elapsed", arg: 1, scope: !410, file: !251, line: 71, type: !20)
!415 = !DILocalVariable(name: "motion", arg: 2, scope: !410, file: !251, line: 71, type: !16)
!416 = !DILocalVariable(name: "frame", scope: !410, file: !251, line: 80, type: !20)
!417 = !DILocalVariable(name: "sample", scope: !410, file: !251, line: 81, type: !16)
!418 = !DILocalVariable(name: "last", scope: !410, file: !251, line: 82, type: !16)
!419 = !DICompositeType(tag: DW_TAG_array_type, baseType: !317, size: 672, elements: !420)
!420 = !{!421}
!421 = !DISubrange(count: 21)
!422 = !{i32 7, !"Dwarf Version", i32 4}
!423 = !{i32 2, !"Debug Info Version", i32 3}
!424 = !{i32 1, !"wchar_size", i32 2}
!425 = !{i32 8, !"PIC Level", i32 2}
!426 = !{i32 7, !"uwtable", i32 2}
!427 = !{i32 1, !"MaxTLSAlign", i32 65536}
!428 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!429 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!430 = distinct !DISubprogram(name: "SpaceWish_StartFarewell", scope: !28, file: !28, line: 170, type: !431, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!431 = !DISubroutineType(types: !432)
!432 = !{null}
!433 = !DILocation(line: 171, column: 8, scope: !434)
!434 = distinct !DILexicalBlock(scope: !430, file: !28, line: 171, column: 8)
!435 = !DILocation(line: 171, column: 8, scope: !434, atomGroup: 1, atomRank: 2)
!436 = !DILocation(line: 171, column: 8, scope: !434, atomGroup: 1, atomRank: 1)
!437 = !DILocation(line: 171, column: 45, scope: !434)
!438 = !DILocation(line: 171, column: 45, scope: !434, atomGroup: 2, atomRank: 2)
!439 = !DILocation(line: 171, column: 32, scope: !434, atomGroup: 2, atomRank: 1)
!440 = !DILocation(line: 171, column: 19, scope: !434)
!441 = !DILocation(line: 172, column: 1, scope: !430, atomGroup: 3, atomRank: 1)
!442 = distinct !DIAssignID()
!443 = !DILocation(line: 0, scope: !89)
!444 = distinct !DIAssignID()
!445 = distinct !DIAssignID()
!446 = !DILocation(line: 0, scope: !156)
!447 = distinct !DIAssignID()
!448 = !DILocation(line: 182, column: 5, scope: !89)
!449 = !DILocation(line: 183, column: 5, scope: !89)
!450 = !DILocation(line: 196, column: 18, scope: !89, atomGroup: 1, atomRank: 2)
!451 = !DILocation(line: 196, column: 5, scope: !89, atomGroup: 1, atomRank: 1)
!452 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !456)
!453 = distinct !DISubprogram(name: "SpaceWish_Active", scope: !28, file: !28, line: 401, type: !454, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!454 = !DISubroutineType(types: !455)
!455 = !{!16}
!456 = distinct !DILocation(line: 202, column: 12, scope: !457)
!457 = distinct !DILexicalBlock(scope: !151, file: !28, line: 202, column: 12)
!458 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !456, atomGroup: 2, atomRank: 2)
!459 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !456, atomGroup: 2, atomRank: 1)
!460 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !456)
!461 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !456, atomGroup: 4, atomRank: 2)
!462 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !456, atomGroup: 4, atomRank: 1)
!463 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !456)
!464 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !456)
!465 = !DILocation(line: 202, column: 12, scope: !457, atomGroup: 2, atomRank: 1)
!466 = !DILocation(line: 202, column: 85, scope: !467, atomGroup: 6, atomRank: 1)
!467 = distinct !DILexicalBlock(scope: !457, file: !28, line: 202, column: 31)
!468 = !DILocation(line: 202, column: 72, scope: !467, atomGroup: 5, atomRank: 1)
!469 = !DILocation(line: 202, column: 60, scope: !467, atomGroup: 4, atomRank: 1)
!470 = !DILocation(line: 202, column: 45, scope: !467, atomGroup: 3, atomRank: 1)
!471 = !DILocation(line: 202, column: 90, scope: !467)
!472 = !DILocation(line: 203, column: 9, scope: !151)
!473 = !DILocalVariable(name: "seq", arg: 1, scope: !474, file: !28, line: 487, type: !92)
!474 = distinct !DISubprogram(name: "ShenScene_NextCam", scope: !28, file: !28, line: 487, type: !90, scopeLine: 487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !475, keyInstructions: true)
!475 = !{!473}
!476 = !DILocation(line: 0, scope: !474, inlinedAt: !477)
!477 = distinct !DILocation(line: 204, column: 9, scope: !151)
!478 = !DILocation(line: 488, column: 14, scope: !479, inlinedAt: !477)
!479 = distinct !DILexicalBlock(scope: !474, file: !28, line: 488, column: 9)
!480 = !DILocation(line: 488, column: 18, scope: !479, inlinedAt: !477, atomGroup: 1, atomRank: 2)
!481 = !DILocation(line: 488, column: 18, scope: !479, inlinedAt: !477, atomGroup: 1, atomRank: 1)
!482 = !DILocation(line: 489, column: 25, scope: !483, inlinedAt: !477)
!483 = distinct !DILexicalBlock(scope: !479, file: !28, line: 488, column: 24)
!484 = !DILocation(line: 489, column: 9, scope: !483, inlinedAt: !477)
!485 = !DILocation(line: 490, column: 9, scope: !483, inlinedAt: !477)
!486 = !DILocation(line: 491, column: 9, scope: !483, inlinedAt: !477)
!487 = !DILocation(line: 492, column: 14, scope: !483, inlinedAt: !477)
!488 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !477)
!489 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !477, atomGroup: 2, atomRank: 2)
!490 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !477, atomGroup: 2, atomRank: 1)
!491 = !DILocation(line: 493, column: 25, scope: !492, inlinedAt: !477, atomGroup: 3, atomRank: 2)
!492 = distinct !DILexicalBlock(scope: !483, file: !28, line: 493, column: 13)
!493 = !DILocation(line: 493, column: 25, scope: !492, inlinedAt: !477, atomGroup: 3, atomRank: 1)
!494 = !DILocation(line: 496, column: 29, scope: !495, inlinedAt: !477)
!495 = distinct !DILexicalBlock(scope: !492, file: !28, line: 495, column: 16)
!496 = !DILocation(line: 496, column: 24, scope: !495, inlinedAt: !477)
!497 = !DILocation(line: 496, column: 24, scope: !495, inlinedAt: !477, atomGroup: 5, atomRank: 2)
!498 = !DILocation(line: 0, scope: !492, inlinedAt: !477)
!499 = !DILocation(line: 498, column: 9, scope: !483, inlinedAt: !477, atomGroup: 6, atomRank: 1)
!500 = !DILocation(line: 205, column: 19, scope: !151)
!501 = !DILocation(line: 0, scope: !151)
!502 = !DILocation(line: 206, column: 44, scope: !151)
!503 = !DILocation(line: 206, column: 10, scope: !151)
!504 = !DILocation(line: 206, column: 59, scope: !151)
!505 = !DILocation(line: 206, column: 59, scope: !151, atomGroup: 8, atomRank: 2)
!506 = !DILocation(line: 206, column: 59, scope: !151, atomGroup: 8, atomRank: 1)
!507 = !DILocation(line: 207, column: 33, scope: !151)
!508 = !DILocation(line: 207, column: 25, scope: !151)
!509 = !DILocation(line: 207, column: 9, scope: !151)
!510 = !DILocation(line: 208, column: 38, scope: !151)
!511 = !DILocation(line: 208, column: 30, scope: !151)
!512 = !DILocation(line: 208, column: 9, scope: !151)
!513 = !DILocation(line: 209, column: 12, scope: !514)
!514 = distinct !DILexicalBlock(scope: !151, file: !28, line: 209, column: 12)
!515 = !DILocation(line: 209, column: 12, scope: !514, atomGroup: 9, atomRank: 2)
!516 = !DILocation(line: 209, column: 12, scope: !514, atomGroup: 9, atomRank: 1)
!517 = !DILocation(line: 210, column: 14, scope: !518)
!518 = distinct !DILexicalBlock(scope: !514, file: !28, line: 209, column: 24)
!519 = !DILocation(line: 210, column: 62, scope: !518)
!520 = !DILocation(line: 210, column: 62, scope: !518, atomGroup: 10, atomRank: 2)
!521 = !DILocation(line: 210, column: 62, scope: !518, atomGroup: 10, atomRank: 1)
!522 = !DILocation(line: 211, column: 29, scope: !518)
!523 = !DILocation(line: 211, column: 13, scope: !518)
!524 = !DILocation(line: 212, column: 34, scope: !518)
!525 = !DILocation(line: 212, column: 13, scope: !518)
!526 = !DILocation(line: 213, column: 30, scope: !518)
!527 = !DILocation(line: 213, column: 13, scope: !518)
!528 = !DILocation(line: 214, column: 9, scope: !518)
!529 = !DILocation(line: 215, column: 34, scope: !151)
!530 = !DILocation(line: 215, column: 26, scope: !151)
!531 = !DILocation(line: 215, column: 9, scope: !151)
!532 = !DILocation(line: 216, column: 13, scope: !151, atomGroup: 11, atomRank: 2)
!533 = !DILocation(line: 218, column: 43, scope: !151)
!534 = !DILocation(line: 218, column: 10, scope: !151)
!535 = !DILocation(line: 218, column: 58, scope: !151)
!536 = !DILocation(line: 218, column: 58, scope: !151, atomGroup: 13, atomRank: 2)
!537 = !DILocation(line: 218, column: 58, scope: !151, atomGroup: 13, atomRank: 1)
!538 = !DILocation(line: 219, column: 32, scope: !151)
!539 = !DILocation(line: 219, column: 25, scope: !151)
!540 = !DILocation(line: 219, column: 9, scope: !151)
!541 = !DILocation(line: 220, column: 37, scope: !151)
!542 = !DILocation(line: 220, column: 30, scope: !151)
!543 = !DILocation(line: 220, column: 9, scope: !151)
!544 = !DILocation(line: 221, column: 61, scope: !151)
!545 = !DILocation(line: 221, column: 20, scope: !151)
!546 = !DILocation(line: 221, column: 9, scope: !151)
!547 = !DILocation(line: 222, column: 33, scope: !151)
!548 = !DILocation(line: 222, column: 26, scope: !151)
!549 = !DILocation(line: 222, column: 88, scope: !151)
!550 = !DILocation(line: 222, column: 42, scope: !151)
!551 = !DILocation(line: 222, column: 38, scope: !151)
!552 = !DILocation(line: 222, column: 9, scope: !151)
!553 = !DILocation(line: 227, column: 43, scope: !152)
!554 = !DILocation(line: 227, column: 66, scope: !152)
!555 = !DILocation(line: 229, column: 23, scope: !556)
!556 = distinct !DILexicalBlock(scope: !152, file: !28, line: 229, column: 13)
!557 = !DILocation(line: 229, column: 13, scope: !556)
!558 = !DILocation(line: 229, column: 13, scope: !556, atomGroup: 18, atomRank: 2)
!559 = !DILocation(line: 229, column: 13, scope: !556, atomGroup: 18, atomRank: 1)
!560 = !DILocation(line: 230, column: 58, scope: !561)
!561 = distinct !DILexicalBlock(scope: !562, file: !28, line: 230, column: 17)
!562 = distinct !DILexicalBlock(scope: !556, file: !28, line: 229, column: 30)
!563 = !DILocation(line: 230, column: 64, scope: !561, atomGroup: 19, atomRank: 2)
!564 = !DILocation(line: 230, column: 64, scope: !561, atomGroup: 19, atomRank: 1)
!565 = !DILocation(line: 231, column: 17, scope: !566)
!566 = distinct !DILexicalBlock(scope: !561, file: !28, line: 230, column: 75)
!567 = !DILocation(line: 232, column: 13, scope: !566)
!568 = !DILocation(line: 233, column: 17, scope: !569)
!569 = distinct !DILexicalBlock(scope: !561, file: !28, line: 232, column: 20)
!570 = !DILocation(line: 238, column: 33, scope: !152)
!571 = !DILocation(line: 238, column: 26, scope: !152)
!572 = !DILocation(line: 238, column: 88, scope: !152)
!573 = !DILocation(line: 238, column: 42, scope: !152)
!574 = !DILocation(line: 238, column: 38, scope: !152)
!575 = !DILocation(line: 238, column: 9, scope: !152)
!576 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !577)
!577 = distinct !DILocation(line: 239, column: 14, scope: !578)
!578 = distinct !DILexicalBlock(scope: !152, file: !28, line: 239, column: 13)
!579 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !577, atomGroup: 2, atomRank: 2)
!580 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !577, atomGroup: 2, atomRank: 1)
!581 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !577)
!582 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !577, atomGroup: 4, atomRank: 2)
!583 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !577, atomGroup: 4, atomRank: 1)
!584 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !577)
!585 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !577)
!586 = !DILocation(line: 239, column: 33, scope: !578, atomGroup: 22, atomRank: 1)
!587 = !DILocation(line: 239, column: 36, scope: !578)
!588 = !DILocation(line: 239, column: 54, scope: !578, atomGroup: 23, atomRank: 2)
!589 = !DILocation(line: 239, column: 33, scope: !578, atomGroup: 23, atomRank: 1)
!590 = !DILocation(line: 242, column: 22, scope: !591, atomGroup: 24, atomRank: 1)
!591 = distinct !DILexicalBlock(scope: !578, file: !28, line: 239, column: 72)
!592 = distinct !DIAssignID()
!593 = !DILocalVariable(name: "a3", arg: 1, scope: !594, file: !28, line: 158, type: !24)
!594 = distinct !DISubprogram(name: "ShenScene_SetBlur", scope: !28, file: !28, line: 158, type: !595, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !597, keyInstructions: true)
!595 = !DISubroutineType(types: !596)
!596 = !{null, !24, !24, !24, !24}
!597 = !{!593, !598, !599, !600}
!598 = !DILocalVariable(name: "a0", arg: 2, scope: !594, file: !28, line: 158, type: !24)
!599 = !DILocalVariable(name: "a1", arg: 3, scope: !594, file: !28, line: 158, type: !24)
!600 = !DILocalVariable(name: "a2", arg: 4, scope: !594, file: !28, line: 158, type: !24)
!601 = !DILocation(line: 0, scope: !594, inlinedAt: !602)
!602 = distinct !DILocation(line: 243, column: 13, scope: !591)
!603 = !DILocation(line: 159, column: 5, scope: !594, inlinedAt: !602)
!604 = !DILocation(line: 160, column: 5, scope: !594, inlinedAt: !602)
!605 = !DILocation(line: 161, column: 5, scope: !594, inlinedAt: !602)
!606 = !DILocation(line: 162, column: 5, scope: !594, inlinedAt: !602)
!607 = !DILocation(line: 244, column: 13, scope: !591)
!608 = !DILocation(line: 245, column: 9, scope: !591)
!609 = !DILocation(line: 505, column: 16, scope: !610, inlinedAt: !615, atomGroup: 1, atomRank: 2)
!610 = distinct !DISubprogram(name: "ShenScene_IsCamEnd", scope: !28, file: !28, line: 504, type: !611, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !613, keyInstructions: true)
!611 = !DISubroutineType(types: !612)
!612 = !{!15}
!613 = !{!614}
!614 = !DILocalVariable(name: "time", scope: !610, file: !28, line: 505, type: !19)
!615 = distinct !DILocation(line: 246, column: 14, scope: !616)
!616 = distinct !DILexicalBlock(scope: !152, file: !28, line: 246, column: 13)
!617 = !DILocation(line: 0, scope: !610, inlinedAt: !615)
!618 = !DILocation(line: 507, column: 17, scope: !619, inlinedAt: !615)
!619 = distinct !DILexicalBlock(scope: !610, file: !28, line: 507, column: 9)
!620 = !DILocation(line: 507, column: 14, scope: !619, inlinedAt: !615, atomGroup: 2, atomRank: 2)
!621 = !DILocation(line: 246, column: 13, scope: !616, atomGroup: 25, atomRank: 1)
!622 = !DILocation(line: 249, column: 18, scope: !152)
!623 = !DILocation(line: 249, column: 18, scope: !152, atomGroup: 27, atomRank: 2)
!624 = !DILocation(line: 249, column: 18, scope: !152, atomGroup: 27, atomRank: 1)
!625 = !DILocation(line: 249, column: 9, scope: !152)
!626 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !627)
!627 = distinct !DILocation(line: 252, column: 12, scope: !628)
!628 = distinct !DILexicalBlock(scope: !157, file: !28, line: 252, column: 12)
!629 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !627, atomGroup: 2, atomRank: 2)
!630 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !627, atomGroup: 2, atomRank: 1)
!631 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !627)
!632 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !627, atomGroup: 4, atomRank: 2)
!633 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !627, atomGroup: 4, atomRank: 1)
!634 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !627)
!635 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !627)
!636 = !DILocation(line: 252, column: 31, scope: !628, atomGroup: 28, atomRank: 1)
!637 = !DILocalVariable(name: "id", arg: 1, scope: !638, file: !28, line: 149, type: !15)
!638 = distinct !DISubprogram(name: "ShenScene_PlaySe", scope: !28, file: !28, line: 149, type: !639, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !641, keyInstructions: true)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !15, !15}
!641 = !{!637, !642}
!642 = !DILocalVariable(name: "volume", arg: 2, scope: !638, file: !28, line: 149, type: !15)
!643 = !DILocation(line: 0, scope: !638, inlinedAt: !644)
!644 = distinct !DILocation(line: 253, column: 13, scope: !645)
!645 = distinct !DILexicalBlock(scope: !628, file: !28, line: 252, column: 51)
!646 = !DILocation(line: 150, column: 5, scope: !638, inlinedAt: !644)
!647 = !DILocation(line: 151, column: 5, scope: !638, inlinedAt: !644)
!648 = !DILocation(line: 177, column: 19, scope: !649, inlinedAt: !656)
!649 = distinct !DISubprogram(name: "SpaceWish_RevealCue", scope: !28, file: !28, line: 176, type: !431, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !650, keyInstructions: true)
!650 = !{!651, !654, !655}
!651 = !DILocalVariable(name: "__r2l1", scope: !652, file: !28, line: 178, type: !16)
!652 = distinct !DILexicalBlock(scope: !653, file: !28, line: 178, column: 36)
!653 = distinct !DILexicalBlock(scope: !649, file: !28, line: 178, column: 8)
!654 = !DILocalVariable(name: "__r2l2", scope: !652, file: !28, line: 178, type: !177)
!655 = !DILocalVariable(name: "__r2l3", scope: !652, file: !28, line: 178, type: !180)
!656 = distinct !DILocation(line: 254, column: 13, scope: !645)
!657 = !DILocation(line: 177, column: 31, scope: !649, inlinedAt: !656)
!658 = !DILocation(line: 177, column: 31, scope: !649, inlinedAt: !656, atomGroup: 1, atomRank: 2)
!659 = !DILocation(line: 177, column: 18, scope: !649, inlinedAt: !656, atomGroup: 1, atomRank: 1)
!660 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !656)
!661 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !656, atomGroup: 2, atomRank: 2)
!662 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !656, atomGroup: 2, atomRank: 1)
!663 = !DILocation(line: 178, column: 60, scope: !652, inlinedAt: !656, atomGroup: 3, atomRank: 2)
!664 = !DILocation(line: 0, scope: !652, inlinedAt: !656)
!665 = !DILocation(line: 178, column: 181, scope: !652, inlinedAt: !656, atomGroup: 5, atomRank: 2)
!666 = !DILocation(line: 178, column: 203, scope: !652, inlinedAt: !656)
!667 = !DILocation(line: 178, column: 35, scope: !653, inlinedAt: !656)
!668 = !DILocation(line: 255, column: 18, scope: !645)
!669 = !DILocation(line: 255, column: 24, scope: !645, atomGroup: 30, atomRank: 1)
!670 = !DILocation(line: 256, column: 9, scope: !645)
!671 = !DILocation(line: 257, column: 16, scope: !157, atomGroup: 31, atomRank: 2)
!672 = !DILocation(line: 260, column: 45, scope: !157)
!673 = !DILocation(line: 260, column: 30, scope: !157)
!674 = !DILocation(line: 260, column: 9, scope: !157)
!675 = !DILocation(line: 261, column: 64, scope: !157)
!676 = !DILocation(line: 261, column: 20, scope: !157)
!677 = !DILocation(line: 261, column: 9, scope: !157)
!678 = !DILocation(line: 262, column: 36, scope: !157)
!679 = !DILocation(line: 262, column: 57, scope: !157)
!680 = !DILocation(line: 262, column: 10, scope: !157)
!681 = !DILocation(line: 262, column: 72, scope: !157)
!682 = !DILocation(line: 262, column: 72, scope: !157, atomGroup: 34, atomRank: 2)
!683 = !DILocation(line: 262, column: 72, scope: !157, atomGroup: 34, atomRank: 1)
!684 = !DILocation(line: 264, column: 13, scope: !156)
!685 = !DILocation(line: 264, column: 21, scope: !156, atomGroup: 35, atomRank: 1)
!686 = distinct !DIAssignID()
!687 = !DILocation(line: 269, column: 13, scope: !156)
!688 = !DILocation(line: 269, column: 21, scope: !156, atomGroup: 36, atomRank: 1)
!689 = distinct !DIAssignID()
!690 = !DILocation(line: 275, column: 22, scope: !156)
!691 = !DILocation(line: 275, column: 34, scope: !156)
!692 = !DILocation(line: 275, column: 34, scope: !156, atomGroup: 37, atomRank: 2)
!693 = !DILocation(line: 276, column: 27, scope: !156)
!694 = !DILocation(line: 276, column: 37, scope: !156)
!695 = !DILocation(line: 276, column: 39, scope: !156)
!696 = !DILocation(line: 276, column: 55, scope: !156, atomGroup: 38, atomRank: 2)
!697 = !DILocation(line: 276, column: 25, scope: !156, atomGroup: 38, atomRank: 1)
!698 = !DILocation(line: 277, column: 37, scope: !156)
!699 = !DILocation(line: 277, column: 39, scope: !156)
!700 = !DILocation(line: 277, column: 55, scope: !156, atomGroup: 39, atomRank: 2)
!701 = !DILocation(line: 277, column: 25, scope: !156, atomGroup: 39, atomRank: 1)
!702 = !DILocation(line: 278, column: 37, scope: !156)
!703 = !DILocation(line: 278, column: 39, scope: !156)
!704 = !DILocation(line: 278, column: 55, scope: !156, atomGroup: 40, atomRank: 2)
!705 = !DILocation(line: 278, column: 25, scope: !156, atomGroup: 40, atomRank: 1)
!706 = !DILocation(line: 279, column: 35, scope: !156)
!707 = !DILocation(line: 279, column: 13, scope: !156)
!708 = !DILocation(line: 280, column: 13, scope: !156)
!709 = !DILocation(line: 281, column: 23, scope: !156)
!710 = !DILocation(line: 281, column: 25, scope: !156, atomGroup: 41, atomRank: 1)
!711 = !DILocation(line: 282, column: 25, scope: !156, atomGroup: 42, atomRank: 1)
!712 = !DILocation(line: 283, column: 13, scope: !156)
!713 = !DILocation(line: 284, column: 9, scope: !157)
!714 = !DILocation(line: 285, column: 9, scope: !157)
!715 = !DILocation(line: 286, column: 9, scope: !157)
!716 = !DILocalVariable(name: "state", arg: 1, scope: !717, file: !28, line: 545, type: !15)
!717 = distinct !DISubprogram(name: "ShenScene_SetState", scope: !28, file: !28, line: 545, type: !718, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !720, keyInstructions: true)
!718 = !DISubroutineType(types: !719)
!719 = !{null, !15}
!720 = !{!716, !721}
!721 = !DILocalVariable(name: "seq", scope: !717, file: !28, line: 546, type: !722)
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!723 = !DILocation(line: 0, scope: !717, inlinedAt: !724)
!724 = distinct !DILocation(line: 287, column: 9, scope: !157)
!725 = !DILocation(line: 546, column: 37, scope: !717, inlinedAt: !724)
!726 = !DILocation(line: 551, column: 10, scope: !717, inlinedAt: !724)
!727 = !DILocation(line: 551, column: 16, scope: !717, inlinedAt: !724, atomGroup: 5, atomRank: 1)
!728 = !DILocation(line: 288, column: 18, scope: !157)
!729 = !DILocation(line: 288, column: 18, scope: !157, atomGroup: 43, atomRank: 2)
!730 = !DILocation(line: 288, column: 18, scope: !157, atomGroup: 43, atomRank: 1)
!731 = !DILocation(line: 289, column: 5, scope: !157)
!732 = !DILocation(line: 292, column: 43, scope: !152)
!733 = !DILocation(line: 292, column: 66, scope: !152)
!734 = !DILocation(line: 294, column: 23, scope: !735)
!735 = distinct !DILexicalBlock(scope: !152, file: !28, line: 294, column: 13)
!736 = !DILocation(line: 294, column: 13, scope: !735)
!737 = !DILocation(line: 294, column: 13, scope: !735, atomGroup: 46, atomRank: 2)
!738 = !DILocation(line: 294, column: 13, scope: !735, atomGroup: 46, atomRank: 1)
!739 = !DILocation(line: 295, column: 58, scope: !740)
!740 = distinct !DILexicalBlock(scope: !741, file: !28, line: 295, column: 17)
!741 = distinct !DILexicalBlock(scope: !735, file: !28, line: 294, column: 30)
!742 = !DILocation(line: 295, column: 64, scope: !740, atomGroup: 47, atomRank: 2)
!743 = !DILocation(line: 295, column: 64, scope: !740, atomGroup: 47, atomRank: 1)
!744 = !DILocation(line: 296, column: 17, scope: !745)
!745 = distinct !DILexicalBlock(scope: !740, file: !28, line: 295, column: 75)
!746 = !DILocation(line: 297, column: 13, scope: !745)
!747 = !DILocation(line: 298, column: 17, scope: !748)
!748 = distinct !DILexicalBlock(scope: !740, file: !28, line: 297, column: 20)
!749 = !DILocation(line: 301, column: 33, scope: !152)
!750 = !DILocation(line: 301, column: 26, scope: !152)
!751 = !DILocation(line: 301, column: 88, scope: !152)
!752 = !DILocation(line: 301, column: 42, scope: !152)
!753 = !DILocation(line: 301, column: 38, scope: !152)
!754 = !DILocation(line: 301, column: 9, scope: !152)
!755 = !DILocation(line: 305, column: 22, scope: !756, atomGroup: 48, atomRank: 1)
!756 = distinct !DILexicalBlock(scope: !152, file: !28, line: 302, column: 9)
!757 = distinct !DIAssignID()
!758 = !DILocation(line: 306, column: 21, scope: !756, atomGroup: 49, atomRank: 2)
!759 = !DILocation(line: 307, column: 43, scope: !756)
!760 = !DILocation(line: 307, column: 31, scope: !756)
!761 = !DILocation(line: 307, column: 96, scope: !756)
!762 = !DILocation(line: 307, column: 84, scope: !756)
!763 = !DILocation(line: 307, column: 126, scope: !756)
!764 = !DILocation(line: 307, column: 114, scope: !756)
!765 = !DILocation(line: 0, scope: !594, inlinedAt: !766)
!766 = distinct !DILocation(line: 307, column: 13, scope: !756)
!767 = !DILocation(line: 159, column: 5, scope: !594, inlinedAt: !766)
!768 = !DILocation(line: 160, column: 5, scope: !594, inlinedAt: !766)
!769 = !DILocation(line: 161, column: 5, scope: !594, inlinedAt: !766)
!770 = !DILocation(line: 162, column: 5, scope: !594, inlinedAt: !766)
!771 = !DILocation(line: 308, column: 13, scope: !756)
!772 = !DILocation(line: 541, column: 12, scope: !773, inlinedAt: !774)
!773 = distinct !DISubprogram(name: "ShenScene_GetState", scope: !28, file: !28, line: 540, type: !611, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!774 = distinct !DILocation(line: 310, column: 13, scope: !775)
!775 = distinct !DILexicalBlock(scope: !152, file: !28, line: 310, column: 13)
!776 = !DILocation(line: 541, column: 28, scope: !773, inlinedAt: !774)
!777 = !DILocation(line: 541, column: 28, scope: !773, inlinedAt: !774, atomGroup: 1, atomRank: 2)
!778 = !DILocation(line: 310, column: 34, scope: !775, atomGroup: 50, atomRank: 2)
!779 = !DILocation(line: 310, column: 34, scope: !775, atomGroup: 50, atomRank: 1)
!780 = !DILocation(line: 0, scope: !717, inlinedAt: !781)
!781 = distinct !DILocation(line: 313, column: 9, scope: !152)
!782 = !DILocation(line: 551, column: 16, scope: !717, inlinedAt: !781, atomGroup: 5, atomRank: 1)
!783 = !DILocation(line: 314, column: 9, scope: !152)
!784 = !DILocation(line: 315, column: 9, scope: !152)
!785 = !DILocation(line: 317, column: 9, scope: !152, atomGroup: 53, atomRank: 1)
!786 = !DILocation(line: 319, column: 9, scope: !152)
!787 = !DILocation(line: 0, scope: !474, inlinedAt: !788)
!788 = distinct !DILocation(line: 320, column: 9, scope: !152)
!789 = !DILocation(line: 488, column: 14, scope: !479, inlinedAt: !788)
!790 = !DILocation(line: 488, column: 18, scope: !479, inlinedAt: !788, atomGroup: 1, atomRank: 2)
!791 = !DILocation(line: 488, column: 18, scope: !479, inlinedAt: !788, atomGroup: 1, atomRank: 1)
!792 = !DILocation(line: 489, column: 25, scope: !483, inlinedAt: !788)
!793 = !DILocation(line: 489, column: 9, scope: !483, inlinedAt: !788)
!794 = !DILocation(line: 490, column: 9, scope: !483, inlinedAt: !788)
!795 = !DILocation(line: 491, column: 9, scope: !483, inlinedAt: !788)
!796 = !DILocation(line: 492, column: 14, scope: !483, inlinedAt: !788)
!797 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !788)
!798 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !788, atomGroup: 2, atomRank: 2)
!799 = !DILocation(line: 492, column: 20, scope: !483, inlinedAt: !788, atomGroup: 2, atomRank: 1)
!800 = !DILocation(line: 493, column: 25, scope: !492, inlinedAt: !788, atomGroup: 3, atomRank: 2)
!801 = !DILocation(line: 493, column: 25, scope: !492, inlinedAt: !788, atomGroup: 3, atomRank: 1)
!802 = !DILocation(line: 496, column: 29, scope: !495, inlinedAt: !788)
!803 = !DILocation(line: 496, column: 24, scope: !495, inlinedAt: !788)
!804 = !DILocation(line: 496, column: 24, scope: !495, inlinedAt: !788, atomGroup: 5, atomRank: 2)
!805 = !DILocation(line: 0, scope: !492, inlinedAt: !788)
!806 = !DILocation(line: 498, column: 9, scope: !483, inlinedAt: !788, atomGroup: 6, atomRank: 1)
!807 = !DILocation(line: 321, column: 36, scope: !152)
!808 = !DILocation(line: 321, column: 57, scope: !152)
!809 = !DILocation(line: 321, column: 10, scope: !152)
!810 = !DILocation(line: 321, column: 72, scope: !152)
!811 = !DILocation(line: 321, column: 72, scope: !152, atomGroup: 54, atomRank: 2)
!812 = !DILocation(line: 321, column: 72, scope: !152, atomGroup: 54, atomRank: 1)
!813 = !DILocation(line: 323, column: 49, scope: !163)
!814 = !DILocation(line: 0, scope: !163)
!815 = !DILocation(line: 325, column: 47, scope: !163)
!816 = !DILocation(line: 325, column: 14, scope: !163)
!817 = !DILocation(line: 325, column: 62, scope: !163)
!818 = !DILocation(line: 325, column: 62, scope: !163, atomGroup: 56, atomRank: 2)
!819 = !DILocation(line: 325, column: 62, scope: !163, atomGroup: 56, atomRank: 1)
!820 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !821)
!821 = distinct !DILocation(line: 326, column: 17, scope: !822)
!822 = distinct !DILexicalBlock(scope: !163, file: !28, line: 326, column: 16)
!823 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !821, atomGroup: 2, atomRank: 2)
!824 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !821, atomGroup: 2, atomRank: 1)
!825 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !821)
!826 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !821, atomGroup: 4, atomRank: 2)
!827 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !821, atomGroup: 4, atomRank: 1)
!828 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !821)
!829 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !821)
!830 = !DILocation(line: 326, column: 16, scope: !822, atomGroup: 57, atomRank: 1)
!831 = !DILocation(line: 326, column: 64, scope: !822)
!832 = !DILocation(line: 326, column: 57, scope: !822)
!833 = !DILocation(line: 326, column: 36, scope: !822)
!834 = !DILocation(line: 327, column: 37, scope: !163)
!835 = !DILocation(line: 327, column: 30, scope: !163)
!836 = !DILocation(line: 327, column: 13, scope: !163)
!837 = !DILocation(line: 329, column: 18, scope: !152)
!838 = !DILocation(line: 329, column: 18, scope: !152, atomGroup: 58, atomRank: 2)
!839 = !DILocation(line: 329, column: 18, scope: !152, atomGroup: 58, atomRank: 1)
!840 = !DILocation(line: 329, column: 9, scope: !152)
!841 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !842)
!842 = distinct !DILocation(line: 332, column: 13, scope: !843)
!843 = distinct !DILexicalBlock(scope: !152, file: !28, line: 332, column: 13)
!844 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !842, atomGroup: 2, atomRank: 2)
!845 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !842, atomGroup: 2, atomRank: 1)
!846 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !842)
!847 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !842, atomGroup: 4, atomRank: 2)
!848 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !842, atomGroup: 4, atomRank: 1)
!849 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !842)
!850 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !842)
!851 = !DILocation(line: 332, column: 13, scope: !843, atomGroup: 59, atomRank: 1)
!852 = !DILocation(line: 332, column: 33, scope: !843)
!853 = !DILocation(line: 332, column: 44, scope: !843, atomGroup: 60, atomRank: 2)
!854 = !DILocation(line: 332, column: 48, scope: !843, atomGroup: 60, atomRank: 1)
!855 = !DILocation(line: 332, column: 51, scope: !843)
!856 = !DILocation(line: 332, column: 63, scope: !843)
!857 = !DILocation(line: 332, column: 68, scope: !843)
!858 = !DILocation(line: 332, column: 80, scope: !843, atomGroup: 61, atomRank: 2)
!859 = !DILocation(line: 332, column: 13, scope: !843, atomGroup: 61, atomRank: 1)
!860 = !DILocation(line: 505, column: 16, scope: !610, inlinedAt: !861, atomGroup: 1, atomRank: 2)
!861 = distinct !DILocation(line: 332, column: 86, scope: !843)
!862 = !DILocation(line: 0, scope: !610, inlinedAt: !861)
!863 = !DILocation(line: 507, column: 17, scope: !619, inlinedAt: !861)
!864 = !DILocation(line: 507, column: 14, scope: !619, inlinedAt: !861, atomGroup: 2, atomRank: 2)
!865 = !DILocation(line: 332, column: 13, scope: !843, atomGroup: 62, atomRank: 1)
!866 = !DILocation(line: 333, column: 13, scope: !867)
!867 = distinct !DILexicalBlock(scope: !843, file: !28, line: 332, column: 108)
!868 = !DILocation(line: 335, column: 9, scope: !867)
!869 = !DILocation(line: 338, column: 13, scope: !870)
!870 = distinct !DILexicalBlock(scope: !152, file: !28, line: 338, column: 13)
!871 = !DILocation(line: 338, column: 13, scope: !870, atomGroup: 65, atomRank: 2)
!872 = !DILocation(line: 338, column: 13, scope: !870, atomGroup: 65, atomRank: 1)
!873 = !DILocation(line: 0, scope: !152)
!874 = !DILocation(line: 345, column: 13, scope: !89)
!875 = !DILocation(line: 345, column: 25, scope: !89)
!876 = !DILocation(line: 345, column: 25, scope: !89, atomGroup: 69, atomRank: 2)
!877 = !DILocation(line: 346, column: 18, scope: !89)
!878 = !DILocation(line: 346, column: 18, scope: !89, atomGroup: 70, atomRank: 2)
!879 = !DILocation(line: 346, column: 5, scope: !89, atomGroup: 70, atomRank: 1)
!880 = !DILocation(line: 348, column: 25, scope: !881)
!881 = distinct !DILexicalBlock(scope: !167, file: !28, line: 348, column: 13)
!882 = !DILocation(line: 348, column: 30, scope: !881, atomGroup: 71, atomRank: 2)
!883 = !DILocation(line: 348, column: 13, scope: !881, atomGroup: 71, atomRank: 1)
!884 = !DILocation(line: 351, column: 13, scope: !166)
!885 = !DILocation(line: 351, column: 31, scope: !166, atomGroup: 73, atomRank: 2)
!886 = !DILocation(line: 351, column: 31, scope: !166, atomGroup: 73, atomRank: 1)
!887 = !DILocation(line: 352, column: 41, scope: !165)
!888 = !DILocation(line: 0, scope: !165)
!889 = !DILocation(line: 354, column: 23, scope: !890)
!890 = distinct !DILexicalBlock(scope: !165, file: !28, line: 354, column: 17)
!891 = !DILocation(line: 354, column: 28, scope: !890, atomGroup: 75, atomRank: 2)
!892 = !DILocation(line: 354, column: 28, scope: !890, atomGroup: 75, atomRank: 1)
!893 = !DILocation(line: 352, column: 59, scope: !165)
!894 = !DILocation(line: 352, column: 39, scope: !165, atomGroup: 74, atomRank: 2)
!895 = !DILocation(line: 355, column: 32, scope: !896, atomGroup: 76, atomRank: 3)
!896 = distinct !DILexicalBlock(scope: !890, file: !28, line: 354, column: 34)
!897 = !DILocation(line: 355, column: 26, scope: !896, atomGroup: 76, atomRank: 2)
!898 = !DILocation(line: 356, column: 17, scope: !896)
!899 = !DILocation(line: 357, column: 13, scope: !896)
!900 = !DILocation(line: 0, scope: !638, inlinedAt: !901)
!901 = distinct !DILocation(line: 359, column: 13, scope: !902)
!902 = distinct !DILexicalBlock(scope: !166, file: !28, line: 358, column: 16)
!903 = !DILocation(line: 150, column: 5, scope: !638, inlinedAt: !901)
!904 = !DILocation(line: 151, column: 5, scope: !638, inlinedAt: !901)
!905 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !906)
!906 = distinct !DILocation(line: 360, column: 16, scope: !907)
!907 = distinct !DILexicalBlock(scope: !902, file: !28, line: 360, column: 16)
!908 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !906, atomGroup: 2, atomRank: 2)
!909 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !906, atomGroup: 2, atomRank: 1)
!910 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !906)
!911 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !906, atomGroup: 4, atomRank: 2)
!912 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !906, atomGroup: 4, atomRank: 1)
!913 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !906)
!914 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !906)
!915 = !DILocation(line: 360, column: 16, scope: !907, atomGroup: 77, atomRank: 1)
!916 = !DILocation(line: 177, column: 19, scope: !649, inlinedAt: !917)
!917 = distinct !DILocation(line: 360, column: 36, scope: !907)
!918 = !DILocation(line: 177, column: 31, scope: !649, inlinedAt: !917)
!919 = !DILocation(line: 177, column: 31, scope: !649, inlinedAt: !917, atomGroup: 1, atomRank: 2)
!920 = !DILocation(line: 177, column: 18, scope: !649, inlinedAt: !917, atomGroup: 1, atomRank: 1)
!921 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !917)
!922 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !917, atomGroup: 2, atomRank: 2)
!923 = !DILocation(line: 178, column: 8, scope: !653, inlinedAt: !917, atomGroup: 2, atomRank: 1)
!924 = !DILocation(line: 178, column: 60, scope: !652, inlinedAt: !917, atomGroup: 3, atomRank: 2)
!925 = !DILocation(line: 0, scope: !652, inlinedAt: !917)
!926 = !DILocation(line: 178, column: 181, scope: !652, inlinedAt: !917, atomGroup: 5, atomRank: 2)
!927 = !DILocation(line: 178, column: 203, scope: !652, inlinedAt: !917)
!928 = !DILocation(line: 178, column: 35, scope: !653, inlinedAt: !917)
!929 = !DILocation(line: 361, column: 24, scope: !902)
!930 = !DILocation(line: 361, column: 24, scope: !902, atomGroup: 78, atomRank: 2)
!931 = !DILocation(line: 361, column: 24, scope: !902, atomGroup: 78, atomRank: 1)
!932 = !DILocation(line: 365, column: 18, scope: !174)
!933 = !DILocation(line: 365, column: 23, scope: !174, atomGroup: 80, atomRank: 2)
!934 = !DILocation(line: 365, column: 23, scope: !174, atomGroup: 80, atomRank: 1)
!935 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !936)
!936 = distinct !DILocation(line: 366, column: 16, scope: !172)
!937 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !936, atomGroup: 2, atomRank: 2)
!938 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !936, atomGroup: 2, atomRank: 1)
!939 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !936)
!940 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !936, atomGroup: 4, atomRank: 2)
!941 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !936, atomGroup: 4, atomRank: 1)
!942 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !936)
!943 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !936)
!944 = !DILocation(line: 366, column: 16, scope: !172, atomGroup: 81, atomRank: 1)
!945 = !DILocation(line: 367, column: 27, scope: !171, atomGroup: 82, atomRank: 1)
!946 = !DILocation(line: 368, column: 20, scope: !170)
!947 = !DILocation(line: 368, column: 20, scope: !170, atomGroup: 83, atomRank: 2)
!948 = !DILocation(line: 368, column: 20, scope: !170, atomGroup: 83, atomRank: 1)
!949 = !DILocation(line: 368, column: 71, scope: !169, atomGroup: 84, atomRank: 2)
!950 = !DILocation(line: 0, scope: !169)
!951 = !DILocation(line: 368, column: 202, scope: !169, atomGroup: 87, atomRank: 2)
!952 = !DILocation(line: 368, column: 224, scope: !169)
!953 = !DILocation(line: 368, column: 46, scope: !170)
!954 = !DILocation(line: 0, scope: !638, inlinedAt: !955)
!955 = distinct !DILocation(line: 370, column: 13, scope: !173)
!956 = !DILocation(line: 150, column: 5, scope: !638, inlinedAt: !955)
!957 = !DILocation(line: 151, column: 5, scope: !638, inlinedAt: !955)
!958 = !DILocation(line: 371, column: 24, scope: !173)
!959 = !DILocation(line: 371, column: 24, scope: !173, atomGroup: 88, atomRank: 2)
!960 = !DILocation(line: 371, column: 24, scope: !173, atomGroup: 88, atomRank: 1)
!961 = !DILocation(line: 372, column: 9, scope: !173)
!962 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !963)
!963 = distinct !DILocation(line: 375, column: 13, scope: !199)
!964 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !963, atomGroup: 2, atomRank: 2)
!965 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !963, atomGroup: 2, atomRank: 1)
!966 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !963)
!967 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !963, atomGroup: 4, atomRank: 2)
!968 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !963, atomGroup: 4, atomRank: 1)
!969 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !963)
!970 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !963)
!971 = !DILocation(line: 375, column: 13, scope: !199, atomGroup: 90, atomRank: 1)
!972 = !DILocation(line: 376, column: 14, scope: !199)
!973 = !DILocation(line: 376, column: 24, scope: !199, atomGroup: 91, atomRank: 2)
!974 = !DILocation(line: 376, column: 28, scope: !199, atomGroup: 91, atomRank: 1)
!975 = !DILocation(line: 376, column: 36, scope: !199)
!976 = !DILocation(line: 376, column: 40, scope: !199, atomGroup: 92, atomRank: 2)
!977 = !DILocation(line: 376, column: 44, scope: !199, atomGroup: 92, atomRank: 1)
!978 = !DILocation(line: 376, column: 48, scope: !199)
!979 = !DILocation(line: 376, column: 67, scope: !199, atomGroup: 93, atomRank: 2)
!980 = !DILocation(line: 376, column: 83, scope: !199, atomGroup: 93, atomRank: 1)
!981 = !DILocation(line: 376, column: 91, scope: !199)
!982 = !DILocation(line: 376, column: 97, scope: !199, atomGroup: 94, atomRank: 2)
!983 = !DILocation(line: 375, column: 13, scope: !199, atomGroup: 94, atomRank: 1)
!984 = !DILocation(line: 377, column: 17, scope: !199)
!985 = !DILocation(line: 377, column: 34, scope: !199, atomGroup: 95, atomRank: 2)
!986 = !DILocation(line: 376, column: 48, scope: !199, atomGroup: 95, atomRank: 1)
!987 = !DILocation(line: 377, column: 58, scope: !199)
!988 = !DILocation(line: 377, column: 57, scope: !199)
!989 = !DILocation(line: 377, column: 68, scope: !199, atomGroup: 96, atomRank: 2)
!990 = !DILocation(line: 375, column: 13, scope: !199, atomGroup: 96, atomRank: 1)
!991 = !DILocation(line: 377, column: 78, scope: !199)
!992 = !DILocation(line: 377, column: 95, scope: !199, atomGroup: 97, atomRank: 2)
!993 = !DILocation(line: 375, column: 13, scope: !199, atomGroup: 97, atomRank: 1)
!994 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !995)
!995 = distinct !DILocation(line: 378, column: 16, scope: !197)
!996 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !995, atomGroup: 2, atomRank: 2)
!997 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !995, atomGroup: 2, atomRank: 1)
!998 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !995)
!999 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !995, atomGroup: 4, atomRank: 2)
!1000 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !995, atomGroup: 4, atomRank: 1)
!1001 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !995)
!1002 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !995)
!1003 = !DILocation(line: 378, column: 16, scope: !197, atomGroup: 98, atomRank: 1)
!1004 = !DILocation(line: 379, column: 28, scope: !196, atomGroup: 99, atomRank: 1)
!1005 = !DILocation(line: 380, column: 20, scope: !195)
!1006 = !DILocation(line: 380, column: 20, scope: !195, atomGroup: 100, atomRank: 2)
!1007 = !DILocation(line: 380, column: 20, scope: !195, atomGroup: 100, atomRank: 1)
!1008 = !DILocation(line: 380, column: 71, scope: !194, atomGroup: 101, atomRank: 2)
!1009 = !DILocation(line: 0, scope: !194)
!1010 = !DILocation(line: 380, column: 212, scope: !194, atomGroup: 104, atomRank: 2)
!1011 = !DILocation(line: 380, column: 268, scope: !194)
!1012 = !DILocation(line: 380, column: 234, scope: !194)
!1013 = !DILocation(line: 380, column: 46, scope: !195)
!1014 = !DILocation(line: 0, scope: !638, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 382, column: 13, scope: !198)
!1016 = !DILocation(line: 150, column: 5, scope: !638, inlinedAt: !1015)
!1017 = !DILocation(line: 151, column: 5, scope: !638, inlinedAt: !1015)
!1018 = !DILocation(line: 383, column: 24, scope: !198)
!1019 = !DILocation(line: 383, column: 24, scope: !198, atomGroup: 105, atomRank: 2)
!1020 = !DILocation(line: 383, column: 24, scope: !198, atomGroup: 105, atomRank: 1)
!1021 = !DILocation(line: 384, column: 9, scope: !198)
!1022 = !DILocation(line: 388, column: 1, scope: !89)
!1023 = !DILocation(line: 388, column: 1, scope: !89, atomGroup: 108, atomRank: 1)
!1024 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !28, file: !28, line: 83, type: !1025, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{null, !1027}
!1027 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!1028 = !DILocation(line: 0, scope: !474)
!1029 = !DILocation(line: 488, column: 14, scope: !479)
!1030 = !DILocation(line: 488, column: 18, scope: !479, atomGroup: 1, atomRank: 2)
!1031 = !DILocation(line: 488, column: 18, scope: !479, atomGroup: 1, atomRank: 1)
!1032 = !DILocation(line: 489, column: 25, scope: !483)
!1033 = !DILocation(line: 489, column: 9, scope: !483)
!1034 = !DILocation(line: 490, column: 9, scope: !483)
!1035 = !DILocation(line: 491, column: 9, scope: !483)
!1036 = !DILocation(line: 492, column: 14, scope: !483)
!1037 = !DILocation(line: 492, column: 20, scope: !483)
!1038 = !DILocation(line: 492, column: 20, scope: !483, atomGroup: 2, atomRank: 2)
!1039 = !DILocation(line: 492, column: 20, scope: !483, atomGroup: 2, atomRank: 1)
!1040 = !DILocation(line: 493, column: 25, scope: !492, atomGroup: 3, atomRank: 2)
!1041 = !DILocation(line: 493, column: 25, scope: !492, atomGroup: 3, atomRank: 1)
!1042 = !DILocation(line: 496, column: 29, scope: !495)
!1043 = !DILocation(line: 496, column: 24, scope: !495)
!1044 = !DILocation(line: 496, column: 24, scope: !495, atomGroup: 5, atomRank: 2)
!1045 = !DILocation(line: 0, scope: !492)
!1046 = !DILocation(line: 498, column: 9, scope: !483, atomGroup: 6, atomRank: 1)
!1047 = !DILocation(line: 501, column: 1, scope: !474, atomGroup: 8, atomRank: 1)
!1048 = !DISubprogram(name: "BtlObjXf_SetMtx", scope: !28, file: !28, line: 41, type: !1049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1049 = !DISubroutineType(types: !1050)
!1050 = !{null, !1051, !1027}
!1051 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!1052 = !DISubprogram(name: "BtlObjAnim_PlayModel", scope: !28, file: !28, line: 40, type: !1053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{null, !1051, !15, !15}
!1055 = !DISubprogram(name: "BtlObj_SetUnkB30", scope: !28, file: !28, line: 42, type: !1056, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1056 = !DISubroutineType(types: !1057)
!1057 = !{null, !1051, !15}
!1058 = !DISubprogram(name: "Ramp_Start", scope: !11, file: !11, line: 40, type: !1059, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1059 = !DISubroutineType(types: !1060)
!1060 = !{null, !1061, !19, !19, !19}
!1061 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!1062 = !DISubprogram(name: "Ramp_Step", scope: !11, file: !11, line: 41, type: !1063, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1063 = !DISubroutineType(types: !1064)
!1064 = !{!15, !1061}
!1065 = !DISubprogram(name: "DemoCam_GetTime", scope: !28, file: !28, line: 90, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!19}
!1068 = !DISubprogram(name: "StgBlur_SetCenter", scope: !28, file: !28, line: 64, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{null, !15, !1071, !15}
!1071 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!1072 = !DILocation(line: 505, column: 16, scope: !610, atomGroup: 1, atomRank: 2)
!1073 = !DILocation(line: 0, scope: !610)
!1074 = !DILocation(line: 507, column: 17, scope: !619)
!1075 = !DILocation(line: 507, column: 14, scope: !619, atomGroup: 2, atomRank: 2)
!1076 = !DILocation(line: 511, column: 1, scope: !610, atomGroup: 5, atomRank: 1)
!1077 = !DILocation(line: 0, scope: !638)
!1078 = !DILocation(line: 150, column: 5, scope: !638)
!1079 = !DILocation(line: 151, column: 5, scope: !638)
!1080 = !DILocation(line: 152, column: 1, scope: !638, atomGroup: 1, atomRank: 1)
!1081 = !DISubprogram(name: "DemoCam_SetFixedPose", scope: !28, file: !28, line: 96, type: !1082, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1082 = !DISubroutineType(types: !1083)
!1083 = !{null, !1071, !1071}
!1084 = !DISubprogram(name: "DemoCam_AddShake", scope: !28, file: !28, line: 94, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{null, !19}
!1087 = !DISubprogram(name: "ScrWarp_Spawn", scope: !28, file: !28, line: 69, type: !1088, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!15, !15, !1071, !19, !19, !19, !19, !19}
!1090 = !DISubprogram(name: "ScrXfade_RequestCapture", scope: !28, file: !28, line: 70, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1091 = !DISubprogram(name: "ScrXfade_Start", scope: !28, file: !28, line: 71, type: !1092, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1092 = !DISubroutineType(types: !1093)
!1093 = !{null, !15, !19}
!1094 = !DILocation(line: 0, scope: !717)
!1095 = !DILocation(line: 546, column: 37, scope: !717)
!1096 = !DILocation(line: 548, column: 15, scope: !1097, atomGroup: 2, atomRank: 2)
!1097 = distinct !DILexicalBlock(scope: !717, file: !28, line: 548, column: 9)
!1098 = !DILocation(line: 548, column: 20, scope: !1097, atomGroup: 2, atomRank: 1)
!1099 = !DILocation(line: 541, column: 28, scope: !773, inlinedAt: !1100)
!1100 = distinct !DILocation(line: 548, column: 23, scope: !1097)
!1101 = !DILocation(line: 541, column: 28, scope: !773, inlinedAt: !1100, atomGroup: 1, atomRank: 2)
!1102 = !DILocation(line: 548, column: 44, scope: !1097, atomGroup: 3, atomRank: 2)
!1103 = !DILocation(line: 548, column: 20, scope: !1097, atomGroup: 3, atomRank: 1)
!1104 = !DILocation(line: 551, column: 10, scope: !717)
!1105 = !DILocation(line: 551, column: 16, scope: !717, atomGroup: 5, atomRank: 1)
!1106 = !DILocation(line: 552, column: 1, scope: !717)
!1107 = !DILocation(line: 552, column: 1, scope: !717, atomGroup: 6, atomRank: 1)
!1108 = !DISubprogram(name: "DemoCam_GetShakeTime", scope: !28, file: !28, line: 95, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1109 = !DILocation(line: 541, column: 12, scope: !773)
!1110 = !DILocation(line: 541, column: 28, scope: !773)
!1111 = !DILocation(line: 541, column: 28, scope: !773, atomGroup: 1, atomRank: 2)
!1112 = !DILocation(line: 541, column: 5, scope: !773, atomGroup: 1, atomRank: 1)
!1113 = !DISubprogram(name: "DemoCam_ClearFixed", scope: !28, file: !28, line: 97, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1114 = !DISubprogram(name: "Fade_Start", scope: !1115, file: !1115, line: 87, type: !1116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1115 = !DIFile(filename: "include/sys/fade.h", directory: "/tmp/bt3-wish-orbita-fluida")
!1116 = !DISubroutineType(types: !1117)
!1117 = !{null, !15, !15, !19}
!1118 = !DISubprogram(name: "Fade_IsDone", scope: !1115, file: !1115, line: 86, type: !1119, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1119 = !DISubroutineType(types: !1120)
!1120 = !{!15, !15}
!1121 = !DISubprogram(name: "getenv", scope: !28, file: !28, line: 167, type: !1122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!177, !1124}
!1124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1125, size: 64)
!1125 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !178)
!1126 = !DISubprogram(name: "__acrt_iob_func", scope: !182, file: !182, line: 80, type: !1127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1127 = !DISubroutineType(types: !1128)
!1128 = !{!180, !8}
!1129 = !DISubprogram(name: "fprintf", scope: !182, file: !182, line: 561, type: !1130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{!16, !1132, !1133, null}
!1132 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !180)
!1133 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1124)
!1134 = !DISubprogram(name: "DemoCam_GetLength", scope: !28, file: !28, line: 89, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1135 = distinct !DISubprogram(name: "ShenScene_StepLoad", scope: !28, file: !28, line: 405, type: !1136, scopeLine: 405, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1139, keyInstructions: true)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!15, !1138}
!1138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 64)
!1139 = !{!1140, !1141, !1142, !1143, !1144, !1145, !1146, !1151, !1153, !1156, !1159}
!1140 = !DILocalVariable(name: "job", arg: 1, scope: !1135, file: !28, line: 405, type: !1138)
!1141 = !DILocalVariable(name: "res", scope: !1135, file: !28, line: 406, type: !26)
!1142 = !DILocalVariable(name: "actor", scope: !1135, file: !28, line: 407, type: !109)
!1143 = !DILocalVariable(name: "i", scope: !1135, file: !28, line: 408, type: !15)
!1144 = !DILocalVariable(name: "slot", scope: !1135, file: !28, line: 409, type: !33)
!1145 = !DILocalVariable(name: "work", scope: !1135, file: !28, line: 410, type: !123)
!1146 = !DILocalVariable(name: "files", scope: !1147, file: !28, line: 414, type: !1149)
!1147 = distinct !DILexicalBlock(scope: !1148, file: !28, line: 413, column: 13)
!1148 = distinct !DILexicalBlock(scope: !1135, file: !28, line: 412, column: 25)
!1149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 192, elements: !1150)
!1150 = !{!160, !48}
!1151 = !DILocalVariable(name: "__r2l12", scope: !1152, file: !28, line: 427, type: !16)
!1152 = distinct !DILexicalBlock(scope: !1147, file: !28, line: 427, column: 23)
!1153 = !DILocalVariable(name: "a", scope: !1154, file: !28, line: 432, type: !109)
!1154 = distinct !DILexicalBlock(scope: !1155, file: !28, line: 431, column: 33)
!1155 = distinct !DILexicalBlock(scope: !1147, file: !28, line: 431, column: 9)
!1156 = !DILocalVariable(name: "entranceRes", scope: !1157, file: !28, line: 456, type: !33)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !28, line: 455, column: 29)
!1158 = distinct !DILexicalBlock(scope: !1148, file: !28, line: 455, column: 12)
!1159 = !DILocalVariable(name: "id", scope: !1160, file: !28, line: 458, type: !16)
!1160 = distinct !DILexicalBlock(scope: !1161, file: !28, line: 457, column: 28)
!1161 = distinct !DILexicalBlock(scope: !1157, file: !28, line: 457, column: 16)
!1162 = distinct !DIAssignID()
!1163 = !DILocation(line: 0, scope: !1147)
!1164 = !DILocation(line: 0, scope: !1135)
!1165 = !DILocation(line: 406, column: 69, scope: !1135)
!1166 = !DILocation(line: 412, column: 18, scope: !1135)
!1167 = !DILocation(line: 412, column: 18, scope: !1135, atomGroup: 2, atomRank: 2)
!1168 = !DILocation(line: 412, column: 5, scope: !1135, atomGroup: 2, atomRank: 1)
!1169 = !DILocation(line: 414, column: 9, scope: !1147)
!1170 = !DILocation(line: 414, column: 13, scope: !1147, atomGroup: 3, atomRank: 1)
!1171 = distinct !DIAssignID()
!1172 = !DILocation(line: 417, column: 13, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1147, file: !28, line: 417, column: 12)
!1174 = !DILocation(line: 417, column: 13, scope: !1173, atomGroup: 4, atomRank: 2)
!1175 = !DILocation(line: 417, column: 32, scope: !1173, atomGroup: 4, atomRank: 1)
!1176 = !DILocation(line: 417, column: 35, scope: !1173)
!1177 = !DILocation(line: 417, column: 35, scope: !1173, atomGroup: 5, atomRank: 2)
!1178 = !DILocation(line: 417, column: 32, scope: !1173, atomGroup: 5, atomRank: 1)
!1179 = !DILocation(line: 418, column: 24, scope: !1180, atomGroup: 6, atomRank: 1)
!1180 = distinct !DILexicalBlock(scope: !1173, file: !28, line: 417, column: 67)
!1181 = distinct !DIAssignID()
!1182 = !DILocation(line: 418, column: 37, scope: !1180)
!1183 = !DILocation(line: 418, column: 48, scope: !1180, atomGroup: 7, atomRank: 1)
!1184 = distinct !DIAssignID()
!1185 = !DILocation(line: 419, column: 13, scope: !1180)
!1186 = !DILocation(line: 419, column: 24, scope: !1180, atomGroup: 8, atomRank: 1)
!1187 = distinct !DIAssignID()
!1188 = !DILocation(line: 419, column: 37, scope: !1180)
!1189 = !DILocation(line: 419, column: 48, scope: !1180, atomGroup: 9, atomRank: 1)
!1190 = distinct !DIAssignID()
!1191 = !DILocation(line: 420, column: 9, scope: !1180)
!1192 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1193)
!1193 = distinct !DILocation(line: 421, column: 12, scope: !1194)
!1194 = distinct !DILexicalBlock(scope: !1147, file: !28, line: 421, column: 12)
!1195 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1193, atomGroup: 2, atomRank: 2)
!1196 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !1193, atomGroup: 2, atomRank: 1)
!1197 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !1193)
!1198 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !1193, atomGroup: 4, atomRank: 2)
!1199 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1193, atomGroup: 4, atomRank: 1)
!1200 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !1193)
!1201 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1193)
!1202 = !DILocation(line: 421, column: 12, scope: !1194, atomGroup: 10, atomRank: 1)
!1203 = !DILocation(line: 421, column: 33, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1194, file: !28, line: 421, column: 32)
!1205 = !DILocation(line: 421, column: 44, scope: !1204, atomGroup: 11, atomRank: 1)
!1206 = distinct !DIAssignID()
!1207 = !DILocation(line: 421, column: 56, scope: !1204)
!1208 = !DILocation(line: 421, column: 67, scope: !1204, atomGroup: 12, atomRank: 1)
!1209 = distinct !DIAssignID()
!1210 = !DILocation(line: 421, column: 79, scope: !1204)
!1211 = !DILocation(line: 422, column: 12, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1147, file: !28, line: 422, column: 12)
!1213 = !DILocation(line: 422, column: 12, scope: !1212, atomGroup: 13, atomRank: 2)
!1214 = !DILocation(line: 422, column: 30, scope: !1212, atomGroup: 13, atomRank: 1)
!1215 = !DILocation(line: 422, column: 44, scope: !1212)
!1216 = !DILocation(line: 422, column: 50, scope: !1212, atomGroup: 14, atomRank: 2)
!1217 = !DILocation(line: 422, column: 30, scope: !1212, atomGroup: 14, atomRank: 1)
!1218 = !DILocation(line: 422, column: 66, scope: !1219, atomGroup: 15, atomRank: 1)
!1219 = distinct !DILexicalBlock(scope: !1212, file: !28, line: 422, column: 54)
!1220 = distinct !DIAssignID()
!1221 = !DILocation(line: 422, column: 78, scope: !1219)
!1222 = !DILocation(line: 422, column: 89, scope: !1219, atomGroup: 16, atomRank: 1)
!1223 = distinct !DIAssignID()
!1224 = !DILocation(line: 422, column: 101, scope: !1219)
!1225 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !1226, atomGroup: 2, atomRank: 1)
!1226 = distinct !DILocation(line: 427, column: 48, scope: !1152)
!1227 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !1226)
!1228 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !1226, atomGroup: 4, atomRank: 2)
!1229 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1226, atomGroup: 4, atomRank: 1)
!1230 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !1226)
!1231 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1226)
!1232 = !DILocation(line: 427, column: 48, scope: !1152, atomGroup: 19, atomRank: 1)
!1233 = !DILocation(line: 427, column: 83, scope: !1152)
!1234 = !DILocation(line: 427, column: 83, scope: !1152, atomGroup: 20, atomRank: 2)
!1235 = !DILocation(line: 427, column: 83, scope: !1152, atomGroup: 20, atomRank: 1)
!1236 = !DILocation(line: 427, column: 117, scope: !1152)
!1237 = !DILocation(line: 427, column: 129, scope: !1152)
!1238 = !DILocation(line: 427, column: 136, scope: !1152)
!1239 = !DILocation(line: 427, column: 48, scope: !1152, atomGroup: 18, atomRank: 2)
!1240 = !DILocation(line: 0, scope: !1152)
!1241 = !DILocation(line: 427, column: 147, scope: !1152, atomGroup: 17, atomRank: 2)
!1242 = !DILocation(line: 427, column: 22, scope: !1147, atomGroup: 17, atomRank: 2)
!1243 = !DILocation(line: 427, column: 14, scope: !1147)
!1244 = !DILocation(line: 427, column: 20, scope: !1147, atomGroup: 17, atomRank: 1)
!1245 = !DILocation(line: 432, column: 45, scope: !1154)
!1246 = !DILocation(line: 0, scope: !1154)
!1247 = !DILocation(line: 434, column: 57, scope: !1154)
!1248 = !DILocation(line: 434, column: 39, scope: !1154)
!1249 = !DILocation(line: 434, column: 21, scope: !1154, atomGroup: 25, atomRank: 2)
!1250 = !DILocation(line: 434, column: 16, scope: !1154)
!1251 = !DILocation(line: 434, column: 19, scope: !1154, atomGroup: 25, atomRank: 1)
!1252 = !DILocation(line: 434, column: 21, scope: !1154, atomGroup: 193, atomRank: 2)
!1253 = !DILocation(line: 434, column: 19, scope: !1154, atomGroup: 193, atomRank: 1)
!1254 = !DILocation(line: 436, column: 20, scope: !1147, atomGroup: 28, atomRank: 1)
!1255 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1256)
!1256 = distinct !DILocation(line: 437, column: 22, scope: !1147)
!1257 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1256, atomGroup: 2, atomRank: 2)
!1258 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !1256, atomGroup: 2, atomRank: 1)
!1259 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !1256)
!1260 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !1256, atomGroup: 4, atomRank: 2)
!1261 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1256, atomGroup: 4, atomRank: 1)
!1262 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !1256)
!1263 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1256)
!1264 = !DILocation(line: 437, column: 22, scope: !1147, atomGroup: 30, atomRank: 1)
!1265 = !DILocation(line: 437, column: 41, scope: !1147)
!1266 = !DILocation(line: 437, column: 22, scope: !1147)
!1267 = !DILocation(line: 437, column: 22, scope: !1147, atomGroup: 29, atomRank: 2)
!1268 = !DILocation(line: 437, column: 21, scope: !1147, atomGroup: 29, atomRank: 1)
!1269 = !DILocation(line: 438, column: 19, scope: !1147)
!1270 = !DILocation(line: 438, column: 19, scope: !1147, atomGroup: 31, atomRank: 2)
!1271 = !DILocation(line: 438, column: 19, scope: !1147, atomGroup: 31, atomRank: 1)
!1272 = !DILocation(line: 440, column: 5, scope: !1148)
!1273 = !DILocation(line: 466, column: 5, scope: !1135, atomGroup: 54, atomRank: 1)
!1274 = !DILocation(line: 442, column: 13, scope: !1275)
!1275 = distinct !DILexicalBlock(scope: !1148, file: !28, line: 442, column: 13)
!1276 = !DILocation(line: 442, column: 35, scope: !1275, atomGroup: 33, atomRank: 2)
!1277 = !DILocation(line: 442, column: 35, scope: !1275, atomGroup: 33, atomRank: 1)
!1278 = !DILocation(line: 446, column: 22, scope: !1279)
!1279 = distinct !DILexicalBlock(scope: !1280, file: !28, line: 445, column: 33)
!1280 = distinct !DILexicalBlock(scope: !1148, file: !28, line: 445, column: 9)
!1281 = !DILocation(line: 447, column: 42, scope: !1279)
!1282 = !DILocation(line: 447, column: 20, scope: !1279, atomGroup: 39, atomRank: 3)
!1283 = !DILocation(line: 449, column: 29, scope: !1284, atomGroup: 41, atomRank: 2)
!1284 = distinct !DILexicalBlock(scope: !1285, file: !28, line: 448, column: 25)
!1285 = distinct !DILexicalBlock(scope: !1279, file: !28, line: 448, column: 17)
!1286 = !DILocation(line: 0, scope: !1285)
!1287 = !DILocation(line: 453, column: 26, scope: !1279, atomGroup: 43, atomRank: 3)
!1288 = !DILocation(line: 453, column: 26, scope: !1279, atomGroup: 43, atomRank: 2)
!1289 = !DILocation(line: 453, column: 20, scope: !1279)
!1290 = !DILocation(line: 453, column: 24, scope: !1279, atomGroup: 43, atomRank: 1)
!1291 = !DILocation(line: 447, column: 20, scope: !1279, atomGroup: 184, atomRank: 3)
!1292 = !DILocation(line: 451, column: 29, scope: !1293, atomGroup: 186, atomRank: 2)
!1293 = distinct !DILexicalBlock(scope: !1285, file: !28, line: 450, column: 20)
!1294 = !DILocation(line: 453, column: 26, scope: !1279, atomGroup: 188, atomRank: 3)
!1295 = !DILocation(line: 453, column: 26, scope: !1279, atomGroup: 188, atomRank: 2)
!1296 = !DILocation(line: 453, column: 24, scope: !1279, atomGroup: 188, atomRank: 1)
!1297 = !DILocation(line: 455, column: 12, scope: !1158)
!1298 = !DILocation(line: 455, column: 24, scope: !1158, atomGroup: 46, atomRank: 2)
!1299 = !DILocation(line: 455, column: 24, scope: !1158, atomGroup: 46, atomRank: 1)
!1300 = !DILocation(line: 456, column: 47, scope: !1157, atomGroup: 47, atomRank: 3)
!1301 = !DILocation(line: 456, column: 47, scope: !1157, atomGroup: 47, atomRank: 2)
!1302 = !DILocation(line: 0, scope: !1157)
!1303 = !DILocation(line: 457, column: 16, scope: !1161, atomGroup: 48, atomRank: 2)
!1304 = !DILocation(line: 457, column: 16, scope: !1161, atomGroup: 48, atomRank: 1)
!1305 = !DILocation(line: 458, column: 24, scope: !1160, atomGroup: 49, atomRank: 2)
!1306 = !DILocation(line: 0, scope: !1160)
!1307 = !DILocation(line: 459, column: 22, scope: !1308, atomGroup: 50, atomRank: 2)
!1308 = distinct !DILexicalBlock(scope: !1160, file: !28, line: 459, column: 20)
!1309 = !DILocation(line: 459, column: 22, scope: !1308, atomGroup: 50, atomRank: 1)
!1310 = !DILocation(line: 459, column: 38, scope: !1308, atomGroup: 51, atomRank: 3)
!1311 = !DILocation(line: 459, column: 38, scope: !1308, atomGroup: 51, atomRank: 2)
!1312 = !DILocation(line: 459, column: 37, scope: !1308, atomGroup: 51, atomRank: 1)
!1313 = !DILocation(line: 459, column: 26, scope: !1308)
!1314 = !DILocation(line: 467, column: 1, scope: !1135, atomGroup: 55, atomRank: 1)
!1315 = !DISubprogram(name: "File_Request3", linkageName: "File_Request", scope: !28, file: !28, line: 103, type: !1316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{!1318, !15, !1318, !15}
!1318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1319 = !DISubprogram(name: "BtlRes_Request", scope: !28, file: !28, line: 36, type: !1320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1320 = !DISubroutineType(types: !1321)
!1321 = !{!15, !15, !15, !15, !15}
!1322 = !DISubprogram(name: "File_UpdateRequests", scope: !1323, file: !1323, line: 108, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1323 = !DIFile(filename: "include/sys/file.h", directory: "/tmp/bt3-wish-orbita-fluida")
!1324 = !DISubprogram(name: "BtlRes_GetSlot", scope: !28, file: !28, line: 37, type: !1325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{!1318, !15}
!1327 = !DISubprogram(name: "BtlObj_Create", scope: !28, file: !28, line: 38, type: !1328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1328 = !DISubroutineType(types: !1329)
!1329 = !{!15, !15, !1318, !15}
!1330 = !DISubprogram(name: "BtlObj_Get", scope: !28, file: !28, line: 39, type: !1331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1331 = !DISubroutineType(types: !1332)
!1332 = !{!1051, !15}
!1333 = distinct !DISubprogram(name: "ShenScene_InitCams", scope: !28, file: !28, line: 470, type: !1334, scopeLine: 470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1336, keyInstructions: true)
!1334 = !DISubroutineType(types: !1335)
!1335 = !{null, !92}
!1336 = !{!1337, !1338, !1339, !1340, !1341}
!1337 = !DILocalVariable(name: "seq", arg: 1, scope: !1333, file: !28, line: 470, type: !92)
!1338 = !DILocalVariable(name: "actor", scope: !1333, file: !28, line: 471, type: !109)
!1339 = !DILocalVariable(name: "cams", scope: !1333, file: !28, line: 472, type: !34)
!1340 = !DILocalVariable(name: "i", scope: !1333, file: !28, line: 473, type: !15)
!1341 = !DILocalVariable(name: "cams", scope: !1342, file: !28, line: 477, type: !34)
!1342 = distinct !DILexicalBlock(scope: !1343, file: !28, line: 477, column: 9)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !28, line: 475, column: 29)
!1344 = distinct !DILexicalBlock(scope: !1333, file: !28, line: 475, column: 5)
!1345 = !DILocation(line: 0, scope: !1333)
!1346 = !DILocation(line: 471, column: 41, scope: !1333)
!1347 = !DILocation(line: 472, column: 56, scope: !1333)
!1348 = !DILocation(line: 477, column: 104, scope: !1342)
!1349 = !DILocation(line: 477, column: 109, scope: !1342, atomGroup: 6, atomRank: 2)
!1350 = !DILocation(line: 0, scope: !1342)
!1351 = !DILocation(line: 477, column: 123, scope: !1352)
!1352 = distinct !DILexicalBlock(scope: !1342, file: !28, line: 477, column: 122)
!1353 = !DILocation(line: 477, column: 123, scope: !1352, atomGroup: 7, atomRank: 2)
!1354 = !DILocation(line: 477, column: 131, scope: !1352, atomGroup: 7, atomRank: 1)
!1355 = !DILocation(line: 477, column: 135, scope: !1352)
!1356 = !DILocation(line: 477, column: 135, scope: !1352, atomGroup: 8, atomRank: 2)
!1357 = !DILocation(line: 477, column: 154, scope: !1352, atomGroup: 8, atomRank: 1)
!1358 = !DILocation(line: 477, column: 157, scope: !1352)
!1359 = !DILocation(line: 477, column: 157, scope: !1352, atomGroup: 9, atomRank: 2)
!1360 = !DILocation(line: 477, column: 131, scope: !1352, atomGroup: 9, atomRank: 1)
!1361 = !DILocation(line: 477, column: 243, scope: !1352)
!1362 = !DILocation(line: 477, column: 246, scope: !1352, atomGroup: 10, atomRank: 2)
!1363 = !DILocation(line: 477, column: 190, scope: !1352)
!1364 = !DILocation(line: 477, scope: !1342, atomGroup: 6, atomRank: 1)
!1365 = !DILocation(line: 477, column: 266, scope: !1342, atomGroup: 11, atomRank: 2)
!1366 = !DILocation(line: 477, column: 265, scope: !1342, atomGroup: 11, atomRank: 1)
!1367 = !DILocation(line: 477, column: 109, scope: !1342, atomGroup: 199, atomRank: 2)
!1368 = !DILocation(line: 477, column: 123, scope: !1352, atomGroup: 200, atomRank: 2)
!1369 = !DILocation(line: 477, column: 131, scope: !1352, atomGroup: 200, atomRank: 1)
!1370 = !DILocation(line: 477, column: 135, scope: !1352, atomGroup: 201, atomRank: 2)
!1371 = !DILocation(line: 477, column: 154, scope: !1352, atomGroup: 201, atomRank: 1)
!1372 = !DILocation(line: 477, column: 157, scope: !1352, atomGroup: 202, atomRank: 2)
!1373 = !DILocation(line: 477, column: 131, scope: !1352, atomGroup: 202, atomRank: 1)
!1374 = !DILocation(line: 477, column: 246, scope: !1352, atomGroup: 203, atomRank: 2)
!1375 = !DILocation(line: 477, scope: !1342, atomGroup: 204, atomRank: 1)
!1376 = !DILocation(line: 477, column: 266, scope: !1342)
!1377 = !DILocation(line: 477, column: 266, scope: !1342, atomGroup: 205, atomRank: 2)
!1378 = !DILocation(line: 477, column: 253, scope: !1342)
!1379 = !DILocation(line: 477, column: 265, scope: !1342, atomGroup: 205, atomRank: 1)
!1380 = !DILocation(line: 472, column: 51, scope: !1333, atomGroup: 2, atomRank: 2)
!1381 = !DILocation(line: 482, column: 10, scope: !1333)
!1382 = !DILocation(line: 482, column: 17, scope: !1333, atomGroup: 14, atomRank: 1)
!1383 = !DILocation(line: 483, column: 16, scope: !1333, atomGroup: 15, atomRank: 2)
!1384 = !DILocation(line: 483, column: 10, scope: !1333)
!1385 = !DILocation(line: 483, column: 14, scope: !1333, atomGroup: 15, atomRank: 1)
!1386 = !DILocation(line: 484, column: 1, scope: !1333, atomGroup: 16, atomRank: 1)
!1387 = !DISubprogram(name: "DemoCam_SetAnim", scope: !28, file: !28, line: 87, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1388 = !DISubroutineType(types: !1389)
!1389 = !{null, !1318}
!1390 = !DISubprogram(name: "DemoCam_SetTime", scope: !28, file: !28, line: 91, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = !DISubprogram(name: "DemoCam_StartAuto", scope: !28, file: !28, line: 93, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1392 = distinct !DISubprogram(name: "ShenScene_RunSeq", scope: !28, file: !28, line: 514, type: !611, scopeLine: 514, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1393, keyInstructions: true)
!1393 = !{!1394}
!1394 = !DILocalVariable(name: "seq", scope: !1392, file: !28, line: 515, type: !722)
!1395 = !DILocation(line: 515, column: 37, scope: !1392)
!1396 = !DILocation(line: 0, scope: !1392)
!1397 = !DILocation(line: 517, column: 14, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1392, file: !28, line: 517, column: 9)
!1399 = !DILocation(line: 517, column: 17, scope: !1398, atomGroup: 2, atomRank: 2)
!1400 = !DILocation(line: 517, column: 17, scope: !1398, atomGroup: 2, atomRank: 1)
!1401 = !DILocation(line: 515, column: 49, scope: !1392, atomGroup: 1, atomRank: 2)
!1402 = !DILocation(line: 518, column: 51, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !28, line: 518, column: 13)
!1404 = distinct !DILexicalBlock(scope: !1398, file: !28, line: 517, column: 23)
!1405 = !DILocation(line: 518, column: 13, scope: !1403)
!1406 = !DILocation(line: 518, column: 56, scope: !1403, atomGroup: 3, atomRank: 2)
!1407 = !DILocation(line: 518, column: 56, scope: !1403, atomGroup: 3, atomRank: 1)
!1408 = !DILocation(line: 521, column: 17, scope: !1404, atomGroup: 5, atomRank: 1)
!1409 = !DILocation(line: 522, column: 5, scope: !1404)
!1410 = !DILocation(line: 524, column: 1, scope: !1392, atomGroup: 7, atomRank: 1)
!1411 = distinct !DISubprogram(name: "ShenScene_StartSeq", scope: !28, file: !28, line: 527, type: !431, scopeLine: 527, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1412, keyInstructions: true)
!1412 = !{!1413}
!1413 = !DILocalVariable(name: "seq", scope: !1411, file: !28, line: 528, type: !722)
!1414 = !DILocation(line: 528, column: 37, scope: !1411)
!1415 = !DILocation(line: 528, column: 49, scope: !1411, atomGroup: 1, atomRank: 2)
!1416 = !DILocation(line: 0, scope: !1411)
!1417 = !DILocation(line: 530, column: 12, scope: !1411)
!1418 = !DILocation(line: 530, column: 5, scope: !1411)
!1419 = !DILocation(line: 531, column: 10, scope: !1411)
!1420 = !DILocation(line: 531, column: 13, scope: !1411, atomGroup: 2, atomRank: 1)
!1421 = !DILocation(line: 0, scope: !1333, inlinedAt: !1422)
!1422 = distinct !DILocation(line: 532, column: 5, scope: !1411)
!1423 = !DILocation(line: 471, column: 41, scope: !1333, inlinedAt: !1422)
!1424 = !DILocation(line: 472, column: 56, scope: !1333, inlinedAt: !1422)
!1425 = !DILocation(line: 477, column: 104, scope: !1342, inlinedAt: !1422)
!1426 = !DILocation(line: 477, column: 109, scope: !1342, inlinedAt: !1422, atomGroup: 6, atomRank: 2)
!1427 = !DILocation(line: 0, scope: !1342, inlinedAt: !1422)
!1428 = !DILocation(line: 477, column: 123, scope: !1352, inlinedAt: !1422)
!1429 = !DILocation(line: 477, column: 123, scope: !1352, inlinedAt: !1422, atomGroup: 7, atomRank: 2)
!1430 = !DILocation(line: 477, column: 131, scope: !1352, inlinedAt: !1422, atomGroup: 7, atomRank: 1)
!1431 = !DILocation(line: 477, column: 135, scope: !1352, inlinedAt: !1422)
!1432 = !DILocation(line: 477, column: 135, scope: !1352, inlinedAt: !1422, atomGroup: 8, atomRank: 2)
!1433 = !DILocation(line: 477, column: 154, scope: !1352, inlinedAt: !1422, atomGroup: 8, atomRank: 1)
!1434 = !DILocation(line: 477, column: 157, scope: !1352, inlinedAt: !1422)
!1435 = !DILocation(line: 477, column: 157, scope: !1352, inlinedAt: !1422, atomGroup: 9, atomRank: 2)
!1436 = !DILocation(line: 477, column: 131, scope: !1352, inlinedAt: !1422, atomGroup: 9, atomRank: 1)
!1437 = !DILocation(line: 477, column: 243, scope: !1352, inlinedAt: !1422)
!1438 = !DILocation(line: 477, column: 246, scope: !1352, inlinedAt: !1422, atomGroup: 10, atomRank: 2)
!1439 = !DILocation(line: 477, column: 190, scope: !1352, inlinedAt: !1422)
!1440 = !DILocation(line: 477, scope: !1342, inlinedAt: !1422, atomGroup: 6, atomRank: 1)
!1441 = !DILocation(line: 477, column: 266, scope: !1342, inlinedAt: !1422, atomGroup: 11, atomRank: 2)
!1442 = !DILocation(line: 477, column: 265, scope: !1342, inlinedAt: !1422, atomGroup: 11, atomRank: 1)
!1443 = !DILocation(line: 477, column: 109, scope: !1342, inlinedAt: !1422, atomGroup: 199, atomRank: 2)
!1444 = !DILocation(line: 477, column: 123, scope: !1352, inlinedAt: !1422, atomGroup: 200, atomRank: 2)
!1445 = !DILocation(line: 477, column: 131, scope: !1352, inlinedAt: !1422, atomGroup: 200, atomRank: 1)
!1446 = !DILocation(line: 477, column: 135, scope: !1352, inlinedAt: !1422, atomGroup: 201, atomRank: 2)
!1447 = !DILocation(line: 477, column: 154, scope: !1352, inlinedAt: !1422, atomGroup: 201, atomRank: 1)
!1448 = !DILocation(line: 477, column: 157, scope: !1352, inlinedAt: !1422, atomGroup: 202, atomRank: 2)
!1449 = !DILocation(line: 477, column: 131, scope: !1352, inlinedAt: !1422, atomGroup: 202, atomRank: 1)
!1450 = !DILocation(line: 477, column: 246, scope: !1352, inlinedAt: !1422, atomGroup: 203, atomRank: 2)
!1451 = !DILocation(line: 477, scope: !1342, inlinedAt: !1422, atomGroup: 204, atomRank: 1)
!1452 = !DILocation(line: 477, column: 266, scope: !1342, inlinedAt: !1422)
!1453 = !DILocation(line: 477, column: 266, scope: !1342, inlinedAt: !1422, atomGroup: 205, atomRank: 2)
!1454 = !DILocation(line: 477, column: 253, scope: !1342, inlinedAt: !1422)
!1455 = !DILocation(line: 477, column: 265, scope: !1342, inlinedAt: !1422, atomGroup: 205, atomRank: 1)
!1456 = !DILocation(line: 472, column: 51, scope: !1333, inlinedAt: !1422, atomGroup: 2, atomRank: 2)
!1457 = !DILocation(line: 482, column: 10, scope: !1333, inlinedAt: !1422)
!1458 = !DILocation(line: 482, column: 17, scope: !1333, inlinedAt: !1422, atomGroup: 14, atomRank: 1)
!1459 = !DILocation(line: 483, column: 16, scope: !1333, inlinedAt: !1422, atomGroup: 15, atomRank: 2)
!1460 = !DILocation(line: 483, column: 10, scope: !1333, inlinedAt: !1422)
!1461 = !DILocation(line: 483, column: 14, scope: !1333, inlinedAt: !1422, atomGroup: 15, atomRank: 1)
!1462 = !DILocation(line: 533, column: 1, scope: !1411, atomGroup: 3, atomRank: 1)
!1463 = !DISubprogram(name: "memset", scope: !28, file: !28, line: 20, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1464 = !DISubroutineType(types: !1465)
!1465 = !{!1318, !1318, !15, !6}
!1466 = distinct !DISubprogram(name: "ShenScene_Nop", scope: !28, file: !28, line: 536, type: !431, scopeLine: 536, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1467 = !DILocation(line: 537, column: 1, scope: !1466, atomGroup: 1, atomRank: 1)
!1468 = distinct !DISubprogram(name: "ShenScene_Nop2", scope: !28, file: !28, line: 555, type: !431, scopeLine: 555, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1469 = !DILocation(line: 556, column: 1, scope: !1468, atomGroup: 1, atomRank: 1)
!1470 = distinct !DISubprogram(name: "ShenScene_Update", scope: !28, file: !28, line: 596, type: !611, scopeLine: 596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1471 = !DILocation(line: 599, column: 11, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1470, file: !28, line: 599, column: 9)
!1473 = !DILocation(line: 599, column: 29, scope: !1472)
!1474 = !DILocation(line: 599, column: 35, scope: !1472)
!1475 = !DILocation(line: 599, column: 35, scope: !1472, atomGroup: 1, atomRank: 2)
!1476 = !DILocation(line: 599, column: 9, scope: !1472, atomGroup: 1, atomRank: 1)
!1477 = !DILocation(line: 515, column: 37, scope: !1392, inlinedAt: !1478)
!1478 = distinct !DILocation(line: 600, column: 13, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1480, file: !28, line: 600, column: 13)
!1480 = distinct !DILexicalBlock(scope: !1472, file: !28, line: 599, column: 45)
!1481 = !DILocation(line: 0, scope: !1392, inlinedAt: !1478)
!1482 = !DILocation(line: 517, column: 14, scope: !1398, inlinedAt: !1478)
!1483 = !DILocation(line: 517, column: 17, scope: !1398, inlinedAt: !1478, atomGroup: 2, atomRank: 2)
!1484 = !DILocation(line: 517, column: 17, scope: !1398, inlinedAt: !1478, atomGroup: 2, atomRank: 1)
!1485 = !DILocation(line: 515, column: 49, scope: !1392, inlinedAt: !1478, atomGroup: 1, atomRank: 2)
!1486 = !DILocation(line: 518, column: 51, scope: !1403, inlinedAt: !1478)
!1487 = !DILocation(line: 518, column: 13, scope: !1403, inlinedAt: !1478)
!1488 = !DILocation(line: 518, column: 56, scope: !1403, inlinedAt: !1478, atomGroup: 3, atomRank: 2)
!1489 = !DILocation(line: 518, column: 56, scope: !1403, inlinedAt: !1478, atomGroup: 3, atomRank: 1)
!1490 = !DILocation(line: 521, column: 17, scope: !1404, inlinedAt: !1478, atomGroup: 5, atomRank: 1)
!1491 = !DILocation(line: 546, column: 37, scope: !717, inlinedAt: !1492)
!1492 = distinct !DILocation(line: 601, column: 13, scope: !1493)
!1493 = distinct !DILexicalBlock(scope: !1479, file: !28, line: 600, column: 33)
!1494 = !DILocation(line: 522, column: 5, scope: !1404, inlinedAt: !1478)
!1495 = !DILocation(line: 0, scope: !717, inlinedAt: !1492)
!1496 = !DILocation(line: 551, column: 10, scope: !717, inlinedAt: !1492)
!1497 = !DILocation(line: 551, column: 16, scope: !717, inlinedAt: !1492, atomGroup: 5, atomRank: 1)
!1498 = !DILocation(line: 602, column: 9, scope: !1493)
!1499 = !DILocation(line: 604, column: 9, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1470, file: !28, line: 604, column: 9)
!1501 = !DILocation(line: 604, column: 9, scope: !1500, atomGroup: 3, atomRank: 2)
!1502 = !DILocation(line: 604, column: 9, scope: !1500, atomGroup: 3, atomRank: 1)
!1503 = !DILocation(line: 605, column: 9, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1500, file: !28, line: 604, column: 29)
!1505 = !DILocation(line: 606, column: 5, scope: !1504)
!1506 = !DILocation(line: 607, column: 11, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1470, file: !28, line: 607, column: 9)
!1508 = !DILocation(line: 607, column: 29, scope: !1507)
!1509 = !DILocation(line: 607, column: 35, scope: !1507)
!1510 = !DILocation(line: 607, column: 35, scope: !1507, atomGroup: 4, atomRank: 2)
!1511 = !DILocation(line: 607, column: 9, scope: !1507, atomGroup: 4, atomRank: 1)
!1512 = !DILocation(line: 608, column: 9, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1507, file: !28, line: 607, column: 45)
!1514 = !DILocation(line: 609, column: 9, scope: !1513)
!1515 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1516)
!1516 = distinct !DILocation(line: 611, column: 12, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1513, file: !28, line: 611, column: 12)
!1518 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !1516, atomGroup: 2, atomRank: 2)
!1519 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !1516, atomGroup: 2, atomRank: 1)
!1520 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !1516)
!1521 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !1516, atomGroup: 4, atomRank: 2)
!1522 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1516, atomGroup: 4, atomRank: 1)
!1523 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !1516)
!1524 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !1516)
!1525 = !DILocation(line: 11, column: 31, scope: !1526, inlinedAt: !1547)
!1526 = distinct !DISubprogram(name: "Shen_UpdateGlints", scope: !77, file: !77, line: 10, type: !431, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1527, keyInstructions: true)
!1527 = !{!1528, !1529, !1530, !1531, !1532, !1533, !1534, !1535, !1536, !1539, !1540, !1541, !1544}
!1528 = !DILocalVariable(name: "obj", scope: !1526, file: !77, line: 11, type: !74)
!1529 = !DILocalVariable(name: "file", scope: !1526, file: !77, line: 12, type: !74)
!1530 = !DILocalVariable(name: "meshOfs", scope: !1526, file: !77, line: 13, type: !6)
!1531 = !DILocalVariable(name: "count", scope: !1526, file: !77, line: 13, type: !6)
!1532 = !DILocalVariable(name: "bytes", scope: !1526, file: !77, line: 13, type: !6)
!1533 = !DILocalVariable(name: "i", scope: !1526, file: !77, line: 13, type: !6)
!1534 = !DILocalVariable(name: "entry", scope: !1526, file: !77, line: 14, type: !75)
!1535 = !DILocalVariable(name: "motion", scope: !1526, file: !77, line: 15, type: !16)
!1536 = !DILocalVariable(name: "j", scope: !1537, file: !77, line: 28, type: !6)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !77, line: 27, column: 29)
!1538 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 27, column: 5)
!1539 = !DILocalVariable(name: "step", scope: !1537, file: !77, line: 28, type: !6)
!1540 = !DILocalVariable(name: "slot", scope: !1537, file: !77, line: 29, type: !6)
!1541 = !DILocalVariable(name: "level", scope: !1542, file: !77, line: 32, type: !6)
!1542 = distinct !DILexicalBlock(scope: !1543, file: !77, line: 31, column: 34)
!1543 = distinct !DILexicalBlock(scope: !1537, file: !77, line: 31, column: 13)
!1544 = !DILocalVariable(name: "u", scope: !1545, file: !77, line: 36, type: !85)
!1545 = distinct !DILexicalBlock(scope: !1546, file: !77, line: 35, column: 29)
!1546 = distinct !DILexicalBlock(scope: !1537, file: !77, line: 35, column: 9)
!1547 = distinct !DILocation(line: 611, column: 74, scope: !1517)
!1548 = !DILocation(line: 611, column: 12, scope: !1517, atomGroup: 5, atomRank: 1)
!1549 = !DILocation(line: 611, column: 61, scope: !1517)
!1550 = !DILocation(line: 611, column: 49, scope: !1517)
!1551 = !DILocation(line: 611, column: 32, scope: !1517)
!1552 = !DILocation(line: 11, column: 52, scope: !1526, inlinedAt: !1547)
!1553 = !DILocation(line: 11, column: 52, scope: !1526, inlinedAt: !1547, atomGroup: 1, atomRank: 2)
!1554 = !DILocation(line: 0, scope: !1526, inlinedAt: !1547)
!1555 = !DILocation(line: 16, column: 10, scope: !1556, inlinedAt: !1547, atomGroup: 2, atomRank: 2)
!1556 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 16, column: 9)
!1557 = !DILocation(line: 16, column: 9, scope: !1556, inlinedAt: !1547, atomGroup: 2, atomRank: 1)
!1558 = !DILocation(line: 17, column: 12, scope: !1526, inlinedAt: !1547)
!1559 = !DILocation(line: 17, column: 12, scope: !1526, inlinedAt: !1547, atomGroup: 4, atomRank: 2)
!1560 = !DILocation(line: 18, column: 10, scope: !1561, inlinedAt: !1547, atomGroup: 5, atomRank: 2)
!1561 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 18, column: 9)
!1562 = !DILocation(line: 18, column: 9, scope: !1561, inlinedAt: !1547, atomGroup: 5, atomRank: 1)
!1563 = !DILocation(line: 19, column: 15, scope: !1526, inlinedAt: !1547)
!1564 = !DILocation(line: 19, column: 15, scope: !1526, inlinedAt: !1547, atomGroup: 7, atomRank: 2)
!1565 = !DILocation(line: 20, column: 23, scope: !1566, inlinedAt: !1547, atomGroup: 8, atomRank: 1)
!1566 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 20, column: 9)
!1567 = !DILocation(line: 21, column: 9, scope: !1568, inlinedAt: !1547)
!1568 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 21, column: 9)
!1569 = !DILocation(line: 21, column: 46, scope: !1568, inlinedAt: !1547, atomGroup: 11, atomRank: 2)
!1570 = !DILocation(line: 21, column: 60, scope: !1568, inlinedAt: !1547, atomGroup: 11, atomRank: 1)
!1571 = !DILocation(line: 21, column: 63, scope: !1568, inlinedAt: !1547)
!1572 = !DILocation(line: 21, column: 100, scope: !1568, inlinedAt: !1547, atomGroup: 12, atomRank: 2)
!1573 = !DILocation(line: 21, column: 60, scope: !1568, inlinedAt: !1547, atomGroup: 12, atomRank: 1)
!1574 = !DILocation(line: 22, column: 13, scope: !1526, inlinedAt: !1547)
!1575 = !DILocation(line: 22, column: 13, scope: !1526, inlinedAt: !1547, atomGroup: 14, atomRank: 2)
!1576 = !DILocation(line: 23, column: 13, scope: !1526, inlinedAt: !1547)
!1577 = !DILocation(line: 23, column: 13, scope: !1526, inlinedAt: !1547, atomGroup: 15, atomRank: 2)
!1578 = !DILocation(line: 24, column: 25, scope: !1579, inlinedAt: !1547)
!1579 = distinct !DILexicalBlock(scope: !1526, file: !77, line: 24, column: 9)
!1580 = !DILocation(line: 24, column: 30, scope: !1579, inlinedAt: !1547)
!1581 = !DILocation(line: 24, column: 15, scope: !1579, inlinedAt: !1547, atomGroup: 16, atomRank: 2)
!1582 = !DILocation(line: 24, column: 49, scope: !1579, inlinedAt: !1547, atomGroup: 16, atomRank: 1)
!1583 = !DILocation(line: 25, column: 14, scope: !1526, inlinedAt: !1547, atomGroup: 19, atomRank: 2)
!1584 = !DILocation(line: 26, column: 48, scope: !1526, inlinedAt: !1547, atomGroup: 20, atomRank: 2)
!1585 = !DILocation(line: 27, column: 16, scope: !1538, inlinedAt: !1547, atomGroup: 280, atomRank: 1)
!1586 = !DILocation(line: 27, column: 5, scope: !1526, inlinedAt: !1547, atomGroup: 281, atomRank: 1)
!1587 = !DILocation(line: 28, column: 29, scope: !1537, inlinedAt: !1547)
!1588 = !DILocation(line: 28, column: 41, scope: !1537, inlinedAt: !1547)
!1589 = !DILocation(line: 28, column: 49, scope: !1537, inlinedAt: !1547)
!1590 = !DILocation(line: 28, column: 58, scope: !1537, inlinedAt: !1547)
!1591 = !DILocation(line: 28, column: 47, scope: !1537, inlinedAt: !1547)
!1592 = !DILocation(line: 28, column: 65, scope: !1537, inlinedAt: !1547, atomGroup: 24, atomRank: 2)
!1593 = !DILocation(line: 0, scope: !1537, inlinedAt: !1547)
!1594 = !DILocation(line: 30, column: 22, scope: !1595, inlinedAt: !1547)
!1595 = distinct !DILexicalBlock(scope: !1537, file: !77, line: 30, column: 13)
!1596 = !DILocation(line: 30, column: 31, scope: !1595, inlinedAt: !1547, atomGroup: 26, atomRank: 2)
!1597 = !DILocation(line: 30, column: 36, scope: !1595, inlinedAt: !1547, atomGroup: 26, atomRank: 1)
!1598 = !DILocation(line: 30, column: 49, scope: !1595, inlinedAt: !1547)
!1599 = !DILocation(line: 30, column: 56, scope: !1595, inlinedAt: !1547)
!1600 = !DILocation(line: 30, column: 56, scope: !1595, inlinedAt: !1547, atomGroup: 27, atomRank: 2)
!1601 = !DILocation(line: 30, column: 61, scope: !1595, inlinedAt: !1547, atomGroup: 27, atomRank: 1)
!1602 = !DILocation(line: 31, column: 20, scope: !1543, inlinedAt: !1547, atomGroup: 30, atomRank: 1)
!1603 = !DILocation(line: 32, column: 30, scope: !1542, inlinedAt: !1547, atomGroup: 33, atomRank: 2)
!1604 = !DILocation(line: 32, column: 25, scope: !1542, inlinedAt: !1547, atomGroup: 33, atomRank: 1)
!1605 = !DILocation(line: 0, scope: !1542, inlinedAt: !1547)
!1606 = !DILocation(line: 33, column: 26, scope: !1542, inlinedAt: !1547, atomGroup: 35, atomRank: 2)
!1607 = !DILocation(line: 33, column: 20, scope: !1542, inlinedAt: !1547, atomGroup: 35, atomRank: 1)
!1608 = !DILocation(line: 33, column: 43, scope: !1542, inlinedAt: !1547, atomGroup: 36, atomRank: 2)
!1609 = !DILocation(line: 33, column: 37, scope: !1542, inlinedAt: !1547, atomGroup: 36, atomRank: 1)
!1610 = !DILocation(line: 33, column: 60, scope: !1542, inlinedAt: !1547)
!1611 = !DILocation(line: 33, column: 54, scope: !1542, inlinedAt: !1547)
!1612 = !DILocation(line: 37, column: 19, scope: !1545, inlinedAt: !1547)
!1613 = !DILocation(line: 37, column: 24, scope: !1545, inlinedAt: !1547)
!1614 = !DILocation(line: 37, column: 40, scope: !1545, inlinedAt: !1547, atomGroup: 41, atomRank: 2)
!1615 = !DILocation(line: 33, column: 37, scope: !1542, inlinedAt: !1547)
!1616 = !DILocation(line: 36, column: 77, scope: !1545, inlinedAt: !1547)
!1617 = !DILocation(line: 0, scope: !1545, inlinedAt: !1547)
!1618 = !DILocation(line: 37, column: 16, scope: !1545, inlinedAt: !1547, atomGroup: 41, atomRank: 1)
!1619 = !DILocation(line: 36, column: 88, scope: !1545, inlinedAt: !1547)
!1620 = !DILocation(line: 36, column: 95, scope: !1545, inlinedAt: !1547, atomGroup: 282, atomRank: 2)
!1621 = !DILocation(line: 37, column: 16, scope: !1545, inlinedAt: !1547, atomGroup: 283, atomRank: 1)
!1622 = !DILocation(line: 36, column: 95, scope: !1545, inlinedAt: !1547, atomGroup: 287, atomRank: 2)
!1623 = !DILocation(line: 37, column: 16, scope: !1545, inlinedAt: !1547, atomGroup: 288, atomRank: 1)
!1624 = !DILocation(line: 27, column: 24, scope: !1538, inlinedAt: !1547, atomGroup: 44, atomRank: 2)
!1625 = !DILocation(line: 27, column: 16, scope: !1538, inlinedAt: !1547, atomGroup: 22, atomRank: 1)
!1626 = !DILocation(line: 27, column: 5, scope: !1526, inlinedAt: !1547, atomGroup: 23, atomRank: 1)
!1627 = distinct !{!1627, !1628, !1629}
!1628 = !DILocation(line: 27, column: 5, scope: !1526, inlinedAt: !1547)
!1629 = !DILocation(line: 39, column: 5, scope: !1526, inlinedAt: !1547)
!1630 = !DILocation(line: 613, column: 9, scope: !1513)
!1631 = !DILocation(line: 614, column: 9, scope: !1513)
!1632 = !DILocation(line: 615, column: 9, scope: !1513)
!1633 = !DILocation(line: 616, column: 9, scope: !1513)
!1634 = !DILocation(line: 617, column: 9, scope: !1513)
!1635 = !DILocation(line: 617, column: 21, scope: !1513)
!1636 = !DILocation(line: 617, column: 26, scope: !1513)
!1637 = !DILocation(line: 617, column: 26, scope: !1513, atomGroup: 6, atomRank: 2)
!1638 = !DILocation(line: 617, column: 26, scope: !1513, atomGroup: 6, atomRank: 1)
!1639 = !DILocation(line: 618, column: 9, scope: !1513)
!1640 = !DILocation(line: 618, column: 21, scope: !1513)
!1641 = !DILocation(line: 618, column: 26, scope: !1513)
!1642 = !DILocation(line: 618, column: 26, scope: !1513, atomGroup: 7, atomRank: 2)
!1643 = !DILocation(line: 618, column: 26, scope: !1513, atomGroup: 7, atomRank: 1)
!1644 = !DILocation(line: 619, column: 9, scope: !1513)
!1645 = !DILocation(line: 620, column: 5, scope: !1513)
!1646 = !DILocation(line: 621, column: 5, scope: !1470)
!1647 = !DILocation(line: 622, column: 5, scope: !1470, atomGroup: 8, atomRank: 1)
!1648 = !DISubprogram(name: "Battle_GetWork", scope: !28, file: !28, line: 34, type: !1649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = !DISubroutineType(types: !1650)
!1650 = !{!1651}
!1651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1652, size: 64)
!1652 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenBattleWork", file: !28, line: 26, baseType: !1653)
!1653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenBattleWork", file: !28, line: 23, size: 53184, elements: !1654)
!1654 = !{!1655, !1659}
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1653, file: !28, line: 24, baseType: !1656, size: 53120)
!1656 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 53120, elements: !1657)
!1657 = !{!1658}
!1658 = !DISubrange(count: 6640)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1653, file: !28, line: 25, baseType: !1660, size: 64, offset: 53120)
!1660 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !1661)
!1661 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1662 = !DISubprogram(name: "DemoCam_IsActive", scope: !28, file: !28, line: 92, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1663 = !DISubprogram(name: "DemoCam_Update", scope: !28, file: !28, line: 88, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1664 = !DISubprogram(name: "Dbg_ProfMark", scope: !28, file: !28, line: 81, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1665 = !DISubprogram(name: "BtlObj_UpdateAll", scope: !28, file: !28, line: 46, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1666 = !DILocation(line: 0, scope: !250)
!1667 = !DILocation(line: 87, column: 32, scope: !250)
!1668 = !DILocation(line: 87, column: 53, scope: !250)
!1669 = !DILocation(line: 87, column: 53, scope: !250, atomGroup: 1, atomRank: 2)
!1670 = !DILocation(line: 87, column: 101, scope: !250)
!1671 = !DILocation(line: 87, column: 101, scope: !250, atomGroup: 2, atomRank: 2)
!1672 = !DILocation(line: 89, column: 16, scope: !250, atomGroup: 3, atomRank: 2)
!1673 = !DILocation(line: 90, column: 13, scope: !250)
!1674 = !DILocation(line: 90, column: 13, scope: !250, atomGroup: 5, atomRank: 1)
!1675 = !DILocation(line: 90, column: 13, scope: !250, atomGroup: 4, atomRank: 2)
!1676 = !DILocation(line: 91, column: 21, scope: !250, atomGroup: 7, atomRank: 2)
!1677 = !DILocation(line: 91, column: 18, scope: !250, atomGroup: 7, atomRank: 1)
!1678 = !DILocation(line: 91, column: 27, scope: !250, atomGroup: 8, atomRank: 1)
!1679 = !DILocation(line: 91, column: 50, scope: !250)
!1680 = !DILocation(line: 91, column: 53, scope: !250)
!1681 = !DILocation(line: 91, column: 68, scope: !250)
!1682 = !DILocalVariable(name: "t", arg: 1, scope: !1683, file: !251, line: 19, type: !20)
!1683 = distinct !DISubprogram(name: "SpaceWish_Ease", scope: !251, file: !251, line: 19, type: !1684, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1686, keyInstructions: true)
!1684 = !DISubroutineType(types: !1685)
!1685 = !{!20, !20}
!1686 = !{!1682}
!1687 = !DILocation(line: 0, scope: !1683, inlinedAt: !1688)
!1688 = distinct !DILocation(line: 91, column: 34, scope: !250)
!1689 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1688, atomGroup: 1, atomRank: 2)
!1690 = distinct !DILexicalBlock(scope: !1683, file: !251, line: 20, column: 8)
!1691 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1688, atomGroup: 1, atomRank: 1)
!1692 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1688, atomGroup: 3, atomRank: 2)
!1693 = distinct !DILexicalBlock(scope: !1683, file: !251, line: 21, column: 8)
!1694 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1688, atomGroup: 3, atomRank: 1)
!1695 = !DILocation(line: 22, column: 13, scope: !1683, inlinedAt: !1688)
!1696 = !DILocation(line: 22, column: 20, scope: !1683, inlinedAt: !1688)
!1697 = !DILocation(line: 22, column: 18, scope: !1683, inlinedAt: !1688)
!1698 = !DILocation(line: 22, column: 15, scope: !1683, inlinedAt: !1688, atomGroup: 5, atomRank: 2)
!1699 = !DILocation(line: 22, column: 5, scope: !1683, inlinedAt: !1688, atomGroup: 5, atomRank: 1)
!1700 = !DILocation(line: 93, column: 16, scope: !250, atomGroup: 11, atomRank: 1)
!1701 = !DILocation(line: 92, column: 18, scope: !250, atomGroup: 247, atomRank: 2)
!1702 = !DILocation(line: 94, column: 15, scope: !250, atomGroup: 253, atomRank: 1)
!1703 = !DILocation(line: 91, column: 88, scope: !250)
!1704 = !DILocation(line: 91, column: 84, scope: !250)
!1705 = !DILocation(line: 92, column: 18, scope: !250, atomGroup: 250, atomRank: 2)
!1706 = !DILocation(line: 94, column: 15, scope: !250, atomGroup: 13, atomRank: 1)
!1707 = !DILocation(line: 93, column: 38, scope: !250)
!1708 = !DILocation(line: 93, column: 23, scope: !250)
!1709 = !DILocation(line: 128, column: 50, scope: !300)
!1710 = !DILocation(line: 94, column: 36, scope: !250)
!1711 = !DILocation(line: 94, column: 72, scope: !250)
!1712 = !DILocation(line: 94, column: 57, scope: !250)
!1713 = !DILocation(line: 94, column: 56, scope: !250)
!1714 = !DILocation(line: 94, column: 42, scope: !250)
!1715 = !DILocation(line: 94, column: 15, scope: !250)
!1716 = !DILocation(line: 94, column: 15, scope: !250, atomGroup: 12, atomRank: 2)
!1717 = !DILocation(line: 95, column: 27, scope: !250)
!1718 = !DILocation(line: 95, column: 14, scope: !250, atomGroup: 14, atomRank: 2)
!1719 = !DILocation(line: 95, column: 47, scope: !250, atomGroup: 15, atomRank: 2)
!1720 = !DILocation(line: 96, column: 18, scope: !250)
!1721 = !DILocation(line: 96, column: 28, scope: !250, atomGroup: 16, atomRank: 3)
!1722 = !DILocation(line: 97, column: 21, scope: !250)
!1723 = !DILocation(line: 97, column: 21, scope: !250, atomGroup: 18, atomRank: 2)
!1724 = !DILocation(line: 97, column: 33, scope: !250, atomGroup: 18, atomRank: 1)
!1725 = !DILocation(line: 97, column: 56, scope: !250)
!1726 = !DILocation(line: 97, column: 68, scope: !250)
!1727 = !DILocation(line: 97, column: 72, scope: !250)
!1728 = !DILocation(line: 97, column: 76, scope: !250)
!1729 = !DILocation(line: 98, column: 30, scope: !250, atomGroup: 22, atomRank: 1)
!1730 = !DILocation(line: 98, column: 59, scope: !250)
!1731 = !DILocation(line: 98, column: 71, scope: !250)
!1732 = !DILocation(line: 98, column: 75, scope: !250)
!1733 = !DILocation(line: 98, column: 79, scope: !250)
!1734 = !DILocation(line: 100, column: 10, scope: !1735, atomGroup: 25, atomRank: 2)
!1735 = distinct !DILexicalBlock(scope: !250, file: !251, line: 100, column: 9)
!1736 = !DILocation(line: 100, column: 17, scope: !1735, atomGroup: 25, atomRank: 1)
!1737 = !DILocation(line: 102, column: 6, scope: !250)
!1738 = !DILocation(line: 102, column: 48, scope: !250)
!1739 = !DILocation(line: 102, column: 48, scope: !250, atomGroup: 28, atomRank: 2)
!1740 = !DILocation(line: 102, column: 48, scope: !250, atomGroup: 28, atomRank: 1)
!1741 = !DILocation(line: 103, column: 6, scope: !250)
!1742 = !DILocation(line: 103, column: 49, scope: !250)
!1743 = !DILocation(line: 103, column: 49, scope: !250, atomGroup: 29, atomRank: 2)
!1744 = !DILocation(line: 103, column: 49, scope: !250, atomGroup: 29, atomRank: 1)
!1745 = !DILocation(line: 104, column: 8, scope: !1746, atomGroup: 30, atomRank: 2)
!1746 = distinct !DILexicalBlock(scope: !250, file: !251, line: 104, column: 8)
!1747 = !DILocation(line: 104, column: 8, scope: !1746, atomGroup: 30, atomRank: 1)
!1748 = !DILocation(line: 105, column: 10, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1746, file: !251, line: 104, column: 20)
!1750 = !DILocation(line: 105, column: 58, scope: !1749)
!1751 = !DILocation(line: 105, column: 58, scope: !1749, atomGroup: 31, atomRank: 2)
!1752 = !DILocation(line: 105, column: 58, scope: !1749, atomGroup: 31, atomRank: 1)
!1753 = !DILocation(line: 106, column: 12, scope: !1754, atomGroup: 32, atomRank: 1)
!1754 = distinct !DILexicalBlock(scope: !1749, file: !251, line: 106, column: 12)
!1755 = !DILocation(line: 106, column: 74, scope: !1754, atomGroup: 33, atomRank: 2)
!1756 = !DILocation(line: 106, column: 74, scope: !1754, atomGroup: 33, atomRank: 1)
!1757 = !DILocation(line: 108, column: 20, scope: !274, atomGroup: 34, atomRank: 1)
!1758 = !DILocation(line: 108, column: 23, scope: !274)
!1759 = !DILocation(line: 108, column: 23, scope: !274, atomGroup: 35, atomRank: 2)
!1760 = !DILocation(line: 108, column: 49, scope: !274, atomGroup: 35, atomRank: 1)
!1761 = !DILocation(line: 109, column: 49, scope: !273)
!1762 = !DILocation(line: 109, column: 34, scope: !273, atomGroup: 38, atomRank: 3)
!1763 = !DILocation(line: 109, column: 34, scope: !273, atomGroup: 38, atomRank: 2)
!1764 = !DILocation(line: 0, scope: !273)
!1765 = !DILocation(line: 110, column: 12, scope: !277, atomGroup: 39, atomRank: 2)
!1766 = !DILocation(line: 110, column: 12, scope: !277, atomGroup: 39, atomRank: 1)
!1767 = !DILocation(line: 110, column: 44, scope: !276)
!1768 = !DILocation(line: 110, column: 44, scope: !276, atomGroup: 40, atomRank: 2)
!1769 = !DILocation(line: 0, scope: !276)
!1770 = !DILocation(line: 110, column: 115, scope: !276)
!1771 = !DILocation(line: 110, column: 115, scope: !276, atomGroup: 41, atomRank: 2)
!1772 = !DILocation(line: 110, column: 186, scope: !276, atomGroup: 42, atomRank: 2)
!1773 = !DILocation(line: 110, column: 257, scope: !276, atomGroup: 43, atomRank: 2)
!1774 = !DILocation(line: 110, column: 327, scope: !276)
!1775 = !DILocation(line: 110, column: 300, scope: !276)
!1776 = !DILocation(line: 110, column: 300, scope: !276, atomGroup: 44, atomRank: 2)
!1777 = !DILocation(line: 110, column: 488, scope: !276, atomGroup: 47, atomRank: 2)
!1778 = !DILocation(line: 110, column: 545, scope: !276)
!1779 = !DILocation(line: 110, column: 554, scope: !276)
!1780 = !DILocation(line: 110, column: 563, scope: !276)
!1781 = !DILocation(line: 110, column: 572, scope: !276)
!1782 = !DILocation(line: 110, column: 581, scope: !276)
!1783 = !DILocation(line: 110, column: 510, scope: !276)
!1784 = !DILocation(line: 110, column: 18, scope: !277)
!1785 = !DILocation(line: 112, column: 8, scope: !287, atomGroup: 48, atomRank: 1)
!1786 = !DILocation(line: 113, column: 29, scope: !286)
!1787 = !DILocation(line: 113, column: 28, scope: !286, atomGroup: 49, atomRank: 2)
!1788 = !DILocation(line: 0, scope: !286)
!1789 = !DILocation(line: 114, column: 12, scope: !290)
!1790 = !DILocation(line: 114, column: 23, scope: !290, atomGroup: 50, atomRank: 2)
!1791 = !DILocation(line: 114, column: 23, scope: !290, atomGroup: 50, atomRank: 1)
!1792 = !DILocation(line: 115, column: 24, scope: !289, atomGroup: 52, atomRank: 1)
!1793 = !DILocation(line: 115, column: 53, scope: !289)
!1794 = !DILocation(line: 115, column: 52, scope: !289)
!1795 = !DILocation(line: 115, column: 65, scope: !289)
!1796 = !DILocation(line: 0, scope: !1683, inlinedAt: !1797)
!1797 = distinct !DILocation(line: 115, column: 31, scope: !289)
!1798 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1797, atomGroup: 1, atomRank: 2)
!1799 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1797, atomGroup: 1, atomRank: 1)
!1800 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1797, atomGroup: 3, atomRank: 2)
!1801 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1797, atomGroup: 3, atomRank: 1)
!1802 = !DILocation(line: 22, column: 13, scope: !1683, inlinedAt: !1797)
!1803 = !DILocation(line: 22, column: 20, scope: !1683, inlinedAt: !1797)
!1804 = !DILocation(line: 22, column: 18, scope: !1683, inlinedAt: !1797)
!1805 = !DILocation(line: 22, column: 15, scope: !1683, inlinedAt: !1797, atomGroup: 5, atomRank: 2)
!1806 = !DILocation(line: 22, column: 5, scope: !1683, inlinedAt: !1797, atomGroup: 5, atomRank: 1)
!1807 = !DILocation(line: 115, column: 24, scope: !289, atomGroup: 51, atomRank: 2)
!1808 = !DILocation(line: 0, scope: !289)
!1809 = !DILocation(line: 116, column: 65, scope: !289)
!1810 = !DILocation(line: 116, column: 51, scope: !289)
!1811 = !DILocation(line: 116, column: 118, scope: !289)
!1812 = !DILocation(line: 116, column: 104, scope: !289)
!1813 = !DILocation(line: 116, column: 13, scope: !289)
!1814 = !DILocation(line: 117, column: 9, scope: !289)
!1815 = !DILocation(line: 117, column: 25, scope: !293, atomGroup: 53, atomRank: 1)
!1816 = !DILocation(line: 118, column: 48, scope: !292)
!1817 = !DILocation(line: 118, column: 63, scope: !292)
!1818 = !DILocation(line: 0, scope: !1683, inlinedAt: !1819)
!1819 = distinct !DILocation(line: 118, column: 25, scope: !292)
!1820 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1819, atomGroup: 1, atomRank: 2)
!1821 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1819, atomGroup: 1, atomRank: 1)
!1822 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1819, atomGroup: 3, atomRank: 2)
!1823 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1819, atomGroup: 3, atomRank: 1)
!1824 = !DILocation(line: 22, column: 13, scope: !1683, inlinedAt: !1819)
!1825 = !DILocation(line: 22, column: 20, scope: !1683, inlinedAt: !1819)
!1826 = !DILocation(line: 22, column: 18, scope: !1683, inlinedAt: !1819)
!1827 = !DILocation(line: 22, column: 15, scope: !1683, inlinedAt: !1819, atomGroup: 5, atomRank: 2)
!1828 = !DILocation(line: 22, column: 5, scope: !1683, inlinedAt: !1819, atomGroup: 5, atomRank: 1)
!1829 = !DILocation(line: 0, scope: !292)
!1830 = !DILocation(line: 119, column: 65, scope: !292)
!1831 = !DILocation(line: 119, column: 51, scope: !292)
!1832 = !DILocation(line: 119, column: 119, scope: !292)
!1833 = !DILocation(line: 119, column: 105, scope: !292)
!1834 = !DILocation(line: 119, column: 13, scope: !292)
!1835 = !DILocation(line: 120, column: 9, scope: !292)
!1836 = !DILocation(line: 120, column: 15, scope: !293)
!1837 = !DILocation(line: 121, column: 14, scope: !296)
!1838 = !DILocation(line: 121, column: 27, scope: !296, atomGroup: 56, atomRank: 2)
!1839 = !DILocation(line: 121, column: 27, scope: !296, atomGroup: 56, atomRank: 1)
!1840 = !DILocation(line: 122, column: 20, scope: !295, atomGroup: 58, atomRank: 1)
!1841 = !DILocation(line: 122, column: 49, scope: !295)
!1842 = !DILocation(line: 122, column: 48, scope: !295)
!1843 = !DILocation(line: 122, column: 63, scope: !295)
!1844 = !DILocation(line: 0, scope: !1683, inlinedAt: !1845)
!1845 = distinct !DILocation(line: 122, column: 27, scope: !295)
!1846 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1845, atomGroup: 1, atomRank: 2)
!1847 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1845, atomGroup: 1, atomRank: 1)
!1848 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1845, atomGroup: 3, atomRank: 2)
!1849 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1845, atomGroup: 3, atomRank: 1)
!1850 = !DILocation(line: 22, column: 13, scope: !1683, inlinedAt: !1845)
!1851 = !DILocation(line: 22, column: 20, scope: !1683, inlinedAt: !1845)
!1852 = !DILocation(line: 22, column: 18, scope: !1683, inlinedAt: !1845)
!1853 = !DILocation(line: 22, column: 15, scope: !1683, inlinedAt: !1845, atomGroup: 5, atomRank: 2)
!1854 = !DILocation(line: 22, column: 5, scope: !1683, inlinedAt: !1845, atomGroup: 5, atomRank: 1)
!1855 = !DILocation(line: 122, column: 20, scope: !295, atomGroup: 57, atomRank: 2)
!1856 = !DILocation(line: 0, scope: !295)
!1857 = !DILocation(line: 123, column: 58, scope: !295)
!1858 = !DILocation(line: 123, column: 44, scope: !295)
!1859 = !DILocation(line: 123, column: 91, scope: !295)
!1860 = !DILocation(line: 123, column: 77, scope: !295)
!1861 = !DILocation(line: 123, column: 127, scope: !295)
!1862 = !DILocation(line: 123, column: 113, scope: !295)
!1863 = !DILocation(line: 123, column: 9, scope: !295)
!1864 = !DILocation(line: 124, column: 5, scope: !295)
!1865 = !DILocation(line: 124, column: 17, scope: !1866, atomGroup: 59, atomRank: 1)
!1866 = distinct !DILexicalBlock(scope: !296, file: !251, line: 124, column: 14)
!1867 = !DILocation(line: 124, column: 21, scope: !1866)
!1868 = !DILocation(line: 125, column: 13, scope: !1869, atomGroup: 60, atomRank: 1)
!1869 = distinct !DILexicalBlock(scope: !1866, file: !251, line: 125, column: 13)
!1870 = !DILocation(line: 125, column: 52, scope: !1869)
!1871 = !DILocation(line: 125, column: 50, scope: !1869)
!1872 = !DILocation(line: 125, column: 63, scope: !1869)
!1873 = !DILocation(line: 125, column: 60, scope: !1869)
!1874 = !DILocation(line: 125, column: 76, scope: !1869)
!1875 = !DILocation(line: 125, column: 73, scope: !1869)
!1876 = !DILocation(line: 125, column: 27, scope: !1869)
!1877 = !DILocation(line: 126, column: 22, scope: !250)
!1878 = !DILocation(line: 126, column: 29, scope: !250)
!1879 = !DILocalVariable(name: "dragon", arg: 1, scope: !1880, file: !251, line: 24, type: !1051)
!1880 = distinct !DISubprogram(name: "SpaceWish_Motion", scope: !251, file: !251, line: 24, type: !1881, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1883, keyInstructions: true)
!1881 = !DISubroutineType(types: !1882)
!1882 = !{null, !1051, !16, !16}
!1883 = !{!1879, !1884, !1885, !1886, !1887, !1888, !1889, !1890, !1891, !1892, !1898, !1899, !1903, !1904, !1905, !1906}
!1884 = !DILocalVariable(name: "frame", arg: 2, scope: !1880, file: !251, line: 24, type: !16)
!1885 = !DILocalVariable(name: "motion", arg: 3, scope: !1880, file: !251, line: 24, type: !16)
!1886 = !DILocalVariable(name: "i", scope: !1880, file: !251, line: 25, type: !16)
!1887 = !DILocalVariable(name: "j", scope: !1880, file: !251, line: 25, type: !16)
!1888 = !DILocalVariable(name: "k", scope: !1880, file: !251, line: 25, type: !16)
!1889 = !DILocalVariable(name: "u", scope: !1880, file: !251, line: 26, type: !20)
!1890 = !DILocalVariable(name: "v", scope: !1880, file: !251, line: 27, type: !20)
!1891 = !DILocalVariable(name: "file", scope: !1880, file: !251, line: 28, type: !74)
!1892 = !DILocalVariable(name: "pt", scope: !1893, file: !251, line: 31, type: !1897)
!1893 = distinct !DILexicalBlock(scope: !1894, file: !251, line: 30, column: 69)
!1894 = distinct !DILexicalBlock(scope: !1895, file: !251, line: 30, column: 9)
!1895 = distinct !DILexicalBlock(scope: !1896, file: !251, line: 29, column: 37)
!1896 = distinct !DILexicalBlock(scope: !1880, file: !251, line: 29, column: 8)
!1897 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !365, size: 32)
!1898 = !DILocalVariable(name: "uv", scope: !1893, file: !251, line: 32, type: !72)
!1899 = !DILocalVariable(name: "f", scope: !1900, file: !251, line: 38, type: !1902)
!1900 = distinct !DILexicalBlock(scope: !1901, file: !251, line: 37, column: 59)
!1901 = distinct !DILexicalBlock(scope: !1880, file: !251, line: 37, column: 5)
!1902 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 32)
!1903 = !DILocalVariable(name: "age", scope: !1900, file: !251, line: 39, type: !16)
!1904 = !DILocalVariable(name: "glow", scope: !1900, file: !251, line: 40, type: !20)
!1905 = !DILocalVariable(name: "pos", scope: !1900, file: !251, line: 41, type: !74)
!1906 = !DILocalVariable(name: "vert", scope: !1907, file: !251, line: 43, type: !72)
!1907 = distinct !DILexicalBlock(scope: !1908, file: !251, line: 42, column: 25)
!1908 = distinct !DILexicalBlock(scope: !1900, file: !251, line: 42, column: 9)
!1909 = !DILocation(line: 0, scope: !1880, inlinedAt: !1910)
!1910 = distinct !DILocation(line: 126, column: 5, scope: !250)
!1911 = !DILocation(line: 26, column: 13, scope: !1880, inlinedAt: !1910, atomGroup: 2, atomRank: 2)
!1912 = !DILocation(line: 26, column: 13, scope: !1880, inlinedAt: !1910, atomGroup: 2, atomRank: 1)
!1913 = !DILocation(line: 26, column: 26, scope: !1880, inlinedAt: !1910)
!1914 = !DILocation(line: 26, column: 20, scope: !1880, inlinedAt: !1910)
!1915 = !DILocation(line: 26, column: 33, scope: !1880, inlinedAt: !1910)
!1916 = !DILocation(line: 27, column: 44, scope: !1880, inlinedAt: !1910)
!1917 = !DILocation(line: 27, column: 49, scope: !1880, inlinedAt: !1910)
!1918 = !DILocation(line: 27, column: 34, scope: !1880, inlinedAt: !1910)
!1919 = !DILocation(line: 27, column: 33, scope: !1880, inlinedAt: !1910)
!1920 = !DILocation(line: 27, column: 13, scope: !1880, inlinedAt: !1910)
!1921 = !DILocation(line: 27, column: 13, scope: !1880, inlinedAt: !1910, atomGroup: 3, atomRank: 2)
!1922 = !DILocation(line: 28, column: 30, scope: !1880, inlinedAt: !1910)
!1923 = !DILocation(line: 28, column: 30, scope: !1880, inlinedAt: !1910, atomGroup: 5, atomRank: 2)
!1924 = !DILocation(line: 29, column: 8, scope: !1896, inlinedAt: !1910)
!1925 = !DILocation(line: 29, column: 8, scope: !1896, inlinedAt: !1910, atomGroup: 6, atomRank: 2)
!1926 = !DILocation(line: 29, column: 18, scope: !1896, inlinedAt: !1910, atomGroup: 6, atomRank: 1)
!1927 = !DILocation(line: 29, column: 32, scope: !1896, inlinedAt: !1910)
!1928 = !DILocation(line: 29, column: 21, scope: !1896, inlinedAt: !1910, atomGroup: 7, atomRank: 2)
!1929 = !DILocation(line: 29, column: 18, scope: !1896, inlinedAt: !1910, atomGroup: 7, atomRank: 1)
!1930 = !DILocation(line: 31, column: 49, scope: !1893, inlinedAt: !1910, atomGroup: 11, atomRank: 3)
!1931 = !DILocation(line: 31, column: 48, scope: !1893, inlinedAt: !1910, atomGroup: 11, atomRank: 2)
!1932 = !DILocation(line: 0, scope: !1893, inlinedAt: !1910)
!1933 = !DILocation(line: 32, column: 87, scope: !1893, inlinedAt: !1910)
!1934 = !DILocation(line: 32, column: 101, scope: !1893, inlinedAt: !1910)
!1935 = !DILocation(line: 32, column: 96, scope: !1893, inlinedAt: !1910, atomGroup: 12, atomRank: 2)
!1936 = !DILocation(line: 33, column: 23, scope: !1893, inlinedAt: !1910)
!1937 = !DILocation(line: 33, column: 24, scope: !1893, inlinedAt: !1910, atomGroup: 13, atomRank: 2)
!1938 = !DILocation(line: 33, column: 18, scope: !1893, inlinedAt: !1910, atomGroup: 13, atomRank: 1)
!1939 = !DILocation(line: 33, column: 37, scope: !1893, inlinedAt: !1910)
!1940 = !DILocation(line: 33, column: 38, scope: !1893, inlinedAt: !1910, atomGroup: 14, atomRank: 2)
!1941 = !DILocation(line: 33, column: 27, scope: !1893, inlinedAt: !1910)
!1942 = !DILocation(line: 33, column: 32, scope: !1893, inlinedAt: !1910, atomGroup: 14, atomRank: 1)
!1943 = !DILocation(line: 30, column: 18, scope: !1894, inlinedAt: !1910, atomGroup: 9, atomRank: 1)
!1944 = !DILocation(line: 30, column: 9, scope: !1895, inlinedAt: !1910, atomGroup: 10, atomRank: 1)
!1945 = distinct !{!1945, !1946, !1947}
!1946 = !DILocation(line: 30, column: 9, scope: !1895, inlinedAt: !1910)
!1947 = !DILocation(line: 34, column: 9, scope: !1895, inlinedAt: !1910)
!1948 = !DILocation(line: 31, column: 49, scope: !1893, inlinedAt: !1910, atomGroup: 295, atomRank: 3)
!1949 = !DILocation(line: 31, column: 48, scope: !1893, inlinedAt: !1910, atomGroup: 295, atomRank: 2)
!1950 = !DILocation(line: 32, column: 96, scope: !1893, inlinedAt: !1910, atomGroup: 296, atomRank: 2)
!1951 = !DILocation(line: 33, column: 24, scope: !1893, inlinedAt: !1910, atomGroup: 297, atomRank: 2)
!1952 = !DILocation(line: 33, column: 18, scope: !1893, inlinedAt: !1910, atomGroup: 297, atomRank: 1)
!1953 = !DILocation(line: 33, column: 38, scope: !1893, inlinedAt: !1910, atomGroup: 298, atomRank: 2)
!1954 = !DILocation(line: 33, column: 32, scope: !1893, inlinedAt: !1910, atomGroup: 298, atomRank: 1)
!1955 = !DILocation(line: 30, column: 65, scope: !1894, inlinedAt: !1910, atomGroup: 299, atomRank: 2)
!1956 = !DILocation(line: 30, column: 9, scope: !1895, inlinedAt: !1910, atomGroup: 301, atomRank: 1)
!1957 = !DILocation(line: 36, column: 9, scope: !1958, inlinedAt: !1910, atomGroup: 17, atomRank: 2)
!1958 = distinct !DILexicalBlock(scope: !1880, file: !251, line: 36, column: 8)
!1959 = !DILocation(line: 36, column: 14, scope: !1958, inlinedAt: !1910, atomGroup: 17, atomRank: 1)
!1960 = !DILocation(line: 36, column: 17, scope: !1958, inlinedAt: !1910)
!1961 = !DILocation(line: 36, column: 51, scope: !1958, inlinedAt: !1910, atomGroup: 18, atomRank: 2)
!1962 = !DILocation(line: 36, column: 64, scope: !1958, inlinedAt: !1910, atomGroup: 18, atomRank: 1)
!1963 = !DILocation(line: 36, column: 67, scope: !1958, inlinedAt: !1910)
!1964 = !DILocation(line: 36, column: 101, scope: !1958, inlinedAt: !1910, atomGroup: 19, atomRank: 2)
!1965 = !DILocation(line: 36, column: 64, scope: !1958, inlinedAt: !1910, atomGroup: 19, atomRank: 1)
!1966 = !DILocation(line: 37, column: 5, scope: !1880, inlinedAt: !1910, atomGroup: 217, atomRank: 1)
!1967 = !DILocation(line: 38, column: 45, scope: !1900, inlinedAt: !1910, atomGroup: 24, atomRank: 3)
!1968 = !DILocation(line: 38, column: 44, scope: !1900, inlinedAt: !1910, atomGroup: 24, atomRank: 2)
!1969 = !DILocation(line: 0, scope: !1900, inlinedAt: !1910)
!1970 = !DILocation(line: 40, column: 20, scope: !1900, inlinedAt: !1910, atomGroup: 27, atomRank: 1)
!1971 = !DILocation(line: 39, column: 27, scope: !1900, inlinedAt: !1910)
!1972 = !DILocation(line: 39, column: 23, scope: !1900, inlinedAt: !1910)
!1973 = !DILocation(line: 39, column: 33, scope: !1900, inlinedAt: !1910, atomGroup: 25, atomRank: 2)
!1974 = !DILocation(line: 40, column: 60, scope: !1900, inlinedAt: !1910, atomGroup: 28, atomRank: 2)
!1975 = !DILocation(line: 40, column: 57, scope: !1900, inlinedAt: !1910, atomGroup: 28, atomRank: 1)
!1976 = !DILocation(line: 40, column: 56, scope: !1900, inlinedAt: !1910)
!1977 = !DILocation(line: 40, column: 78, scope: !1900, inlinedAt: !1910)
!1978 = !DILocation(line: 40, column: 55, scope: !1900, inlinedAt: !1910)
!1979 = !DILocation(line: 0, scope: !1683, inlinedAt: !1980)
!1980 = distinct !DILocation(line: 40, column: 27, scope: !1900, inlinedAt: !1910)
!1981 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1980, atomGroup: 1, atomRank: 2)
!1982 = !DILocation(line: 20, column: 9, scope: !1690, inlinedAt: !1980, atomGroup: 1, atomRank: 1)
!1983 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1980, atomGroup: 3, atomRank: 2)
!1984 = !DILocation(line: 21, column: 9, scope: !1693, inlinedAt: !1980, atomGroup: 3, atomRank: 1)
!1985 = !DILocation(line: 22, column: 13, scope: !1683, inlinedAt: !1980)
!1986 = !DILocation(line: 22, column: 20, scope: !1683, inlinedAt: !1980)
!1987 = !DILocation(line: 22, column: 18, scope: !1683, inlinedAt: !1980)
!1988 = !DILocation(line: 22, column: 15, scope: !1683, inlinedAt: !1980, atomGroup: 5, atomRank: 2)
!1989 = !DILocation(line: 22, column: 5, scope: !1683, inlinedAt: !1980, atomGroup: 5, atomRank: 1)
!1990 = !DILocation(line: 40, column: 20, scope: !1900, inlinedAt: !1910, atomGroup: 26, atomRank: 2)
!1991 = !DILocation(line: 41, column: 38, scope: !1900, inlinedAt: !1910)
!1992 = !DILocation(line: 41, column: 37, scope: !1900, inlinedAt: !1910)
!1993 = !DILocation(line: 41, column: 76, scope: !1900, inlinedAt: !1910)
!1994 = !DILocation(line: 41, column: 72, scope: !1900, inlinedAt: !1910, atomGroup: 29, atomRank: 2)
!1995 = !DILocation(line: 0, scope: !1907, inlinedAt: !1910)
!1996 = !DILocation(line: 44, column: 37, scope: !1997, inlinedAt: !1910)
!1997 = distinct !DILexicalBlock(scope: !1907, file: !251, line: 44, column: 13)
!1998 = !DILocation(line: 44, column: 56, scope: !1997, inlinedAt: !1910)
!1999 = !DILocation(line: 44, column: 74, scope: !1997, inlinedAt: !1910)
!2000 = !DILocation(line: 44, column: 54, scope: !1997, inlinedAt: !1910)
!2001 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 37, atomRank: 2)
!2002 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 37, atomRank: 1)
!2003 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 218, atomRank: 2)
!2004 = !DILocation(line: 44, column: 29, scope: !1997, inlinedAt: !1910)
!2005 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 218, atomRank: 1)
!2006 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 222, atomRank: 2)
!2007 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 222, atomRank: 1)
!2008 = !DILocation(line: 45, column: 13, scope: !1907, inlinedAt: !1910)
!2009 = !DILocation(line: 45, column: 20, scope: !1907, inlinedAt: !1910, atomGroup: 40, atomRank: 1)
!2010 = !DILocation(line: 43, column: 70, scope: !1907, inlinedAt: !1910, atomGroup: 226, atomRank: 2)
!2011 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 228, atomRank: 2)
!2012 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 228, atomRank: 1)
!2013 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 229, atomRank: 2)
!2014 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 229, atomRank: 1)
!2015 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 230, atomRank: 2)
!2016 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 230, atomRank: 1)
!2017 = !DILocation(line: 45, column: 20, scope: !1907, inlinedAt: !1910, atomGroup: 231, atomRank: 1)
!2018 = !DILocation(line: 43, column: 70, scope: !1907, inlinedAt: !1910, atomGroup: 235, atomRank: 2)
!2019 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 237, atomRank: 2)
!2020 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 237, atomRank: 1)
!2021 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 238, atomRank: 2)
!2022 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 238, atomRank: 1)
!2023 = !DILocation(line: 44, column: 49, scope: !1997, inlinedAt: !1910, atomGroup: 239, atomRank: 2)
!2024 = !DILocation(line: 44, column: 36, scope: !1997, inlinedAt: !1910, atomGroup: 239, atomRank: 1)
!2025 = !DILocation(line: 45, column: 20, scope: !1907, inlinedAt: !1910, atomGroup: 240, atomRank: 1)
!2026 = !DILocation(line: 37, column: 55, scope: !1901, inlinedAt: !1910, atomGroup: 43, atomRank: 2)
!2027 = !DILocation(line: 37, column: 14, scope: !1901, inlinedAt: !1910, atomGroup: 22, atomRank: 1)
!2028 = !DILocation(line: 37, column: 5, scope: !1880, inlinedAt: !1910, atomGroup: 23, atomRank: 1)
!2029 = distinct !{!2029, !2030, !2031}
!2030 = !DILocation(line: 37, column: 5, scope: !1880, inlinedAt: !1910)
!2031 = !DILocation(line: 47, column: 5, scope: !1880, inlinedAt: !1910)
!2032 = !DILocation(line: 127, column: 9, scope: !301, atomGroup: 61, atomRank: 1)
!2033 = !DILocation(line: 128, column: 69, scope: !300)
!2034 = !DILocation(line: 128, column: 55, scope: !300)
!2035 = !DILocalVariable(name: "obj", arg: 1, scope: !2036, file: !251, line: 53, type: !1051)
!2036 = distinct !DISubprogram(name: "SpaceWish_WeldElbows", scope: !251, file: !251, line: 53, type: !2037, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2039, keyInstructions: true)
!2037 = !DISubroutineType(types: !2038)
!2038 = !{null, !1051, !20}
!2039 = !{!2035, !2040, !2041, !2042, !2043, !2047, !2048, !2049, !2050, !2051, !2052, !2053}
!2040 = !DILocalVariable(name: "amplitude", arg: 2, scope: !2036, file: !251, line: 53, type: !20)
!2041 = !DILocalVariable(name: "file", scope: !2036, file: !251, line: 54, type: !74)
!2042 = !DILocalVariable(name: "i", scope: !2036, file: !251, line: 55, type: !16)
!2043 = !DILocalVariable(name: "v", scope: !2044, file: !251, line: 58, type: !2046)
!2044 = distinct !DILexicalBlock(scope: !2045, file: !251, line: 57, column: 67)
!2045 = distinct !DILexicalBlock(scope: !2036, file: !251, line: 57, column: 5)
!2046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !392, size: 32)
!2047 = !DILocalVariable(name: "side", scope: !2044, file: !251, line: 59, type: !20)
!2048 = !DILocalVariable(name: "roll", scope: !2044, file: !251, line: 60, type: !20)
!2049 = !DILocalVariable(name: "c", scope: !2044, file: !251, line: 60, type: !20)
!2050 = !DILocalVariable(name: "s", scope: !2044, file: !251, line: 60, type: !20)
!2051 = !DILocalVariable(name: "dx", scope: !2044, file: !251, line: 61, type: !20)
!2052 = !DILocalVariable(name: "dy", scope: !2044, file: !251, line: 61, type: !20)
!2053 = !DILocalVariable(name: "out", scope: !2044, file: !251, line: 62, type: !72)
!2054 = !DILocation(line: 0, scope: !2036, inlinedAt: !2055)
!2055 = distinct !DILocation(line: 128, column: 9, scope: !300)
!2056 = !DILocation(line: 54, column: 30, scope: !2036, inlinedAt: !2055, atomGroup: 1, atomRank: 2)
!2057 = !DILocation(line: 56, column: 9, scope: !2058, inlinedAt: !2055, atomGroup: 2, atomRank: 2)
!2058 = distinct !DILexicalBlock(scope: !2036, file: !251, line: 56, column: 8)
!2059 = !DILocation(line: 56, column: 14, scope: !2058, inlinedAt: !2055, atomGroup: 2, atomRank: 1)
!2060 = !DILocation(line: 56, column: 17, scope: !2058, inlinedAt: !2055)
!2061 = !DILocation(line: 56, column: 51, scope: !2058, inlinedAt: !2055, atomGroup: 3, atomRank: 2)
!2062 = !DILocation(line: 56, column: 14, scope: !2058, inlinedAt: !2055, atomGroup: 3, atomRank: 1)
!2063 = !DILocation(line: 57, column: 5, scope: !2036, inlinedAt: !2055, atomGroup: 245, atomRank: 1)
!2064 = !DILocation(line: 58, column: 51, scope: !2044, inlinedAt: !2055, atomGroup: 8, atomRank: 3)
!2065 = !DILocation(line: 58, column: 50, scope: !2044, inlinedAt: !2055, atomGroup: 8, atomRank: 2)
!2066 = !DILocation(line: 0, scope: !2044, inlinedAt: !2055)
!2067 = !DILocation(line: 59, column: 23, scope: !2044, inlinedAt: !2055)
!2068 = !DILocation(line: 59, column: 24, scope: !2044, inlinedAt: !2055)
!2069 = !DILocation(line: 59, column: 20, scope: !2044, inlinedAt: !2055, atomGroup: 9, atomRank: 2)
!2070 = !DILocation(line: 60, column: 20, scope: !2044, inlinedAt: !2055)
!2071 = !DILocation(line: 60, column: 25, scope: !2044, inlinedAt: !2055, atomGroup: 10, atomRank: 2)
!2072 = !DILocation(line: 60, column: 52, scope: !2044, inlinedAt: !2055)
!2073 = !DILocation(line: 60, column: 38, scope: !2044, inlinedAt: !2055, atomGroup: 11, atomRank: 2)
!2074 = !DILocation(line: 60, column: 70, scope: !2044, inlinedAt: !2055, atomGroup: 12, atomRank: 2)
!2075 = !DILocation(line: 61, column: 27, scope: !2044, inlinedAt: !2055)
!2076 = !DILocation(line: 61, column: 22, scope: !2044, inlinedAt: !2055, atomGroup: 13, atomRank: 2)
!2077 = !DILocation(line: 61, column: 48, scope: !2044, inlinedAt: !2055)
!2078 = !DILocation(line: 61, column: 49, scope: !2044, inlinedAt: !2055, atomGroup: 14, atomRank: 2)
!2079 = !DILocation(line: 62, column: 67, scope: !2044, inlinedAt: !2055)
!2080 = !DILocation(line: 62, column: 66, scope: !2044, inlinedAt: !2055)
!2081 = !DILocation(line: 62, column: 105, scope: !2044, inlinedAt: !2055)
!2082 = !DILocation(line: 62, column: 101, scope: !2044, inlinedAt: !2055, atomGroup: 15, atomRank: 2)
!2083 = !DILocation(line: 63, column: 36, scope: !2044, inlinedAt: !2055)
!2084 = !DILocation(line: 63, column: 34, scope: !2044, inlinedAt: !2055)
!2085 = !DILocation(line: 63, column: 41, scope: !2044, inlinedAt: !2055)
!2086 = !DILocation(line: 63, column: 39, scope: !2044, inlinedAt: !2055, atomGroup: 16, atomRank: 2)
!2087 = !DILocation(line: 63, column: 15, scope: !2044, inlinedAt: !2055, atomGroup: 16, atomRank: 1)
!2088 = !DILocation(line: 63, column: 70, scope: !2044, inlinedAt: !2055)
!2089 = !DILocation(line: 63, column: 68, scope: !2044, inlinedAt: !2055)
!2090 = !DILocation(line: 63, column: 75, scope: !2044, inlinedAt: !2055)
!2091 = !DILocation(line: 63, column: 73, scope: !2044, inlinedAt: !2055, atomGroup: 17, atomRank: 2)
!2092 = !DILocation(line: 63, column: 45, scope: !2044, inlinedAt: !2055)
!2093 = !DILocation(line: 63, column: 51, scope: !2044, inlinedAt: !2055, atomGroup: 17, atomRank: 1)
!2094 = !DILocation(line: 64, column: 21, scope: !2044, inlinedAt: !2055)
!2095 = !DILocation(line: 64, column: 17, scope: !2044, inlinedAt: !2055)
!2096 = !DILocation(line: 64, column: 29, scope: !2044, inlinedAt: !2055)
!2097 = !DILocation(line: 64, column: 25, scope: !2044, inlinedAt: !2055)
!2098 = !DILocation(line: 64, column: 23, scope: !2044, inlinedAt: !2055, atomGroup: 18, atomRank: 2)
!2099 = !DILocation(line: 64, column: 9, scope: !2044, inlinedAt: !2055)
!2100 = !DILocation(line: 64, column: 15, scope: !2044, inlinedAt: !2055, atomGroup: 18, atomRank: 1)
!2101 = !DILocation(line: 64, column: 40, scope: !2044, inlinedAt: !2055)
!2102 = !DILocation(line: 64, column: 48, scope: !2044, inlinedAt: !2055)
!2103 = !DILocation(line: 64, column: 46, scope: !2044, inlinedAt: !2055, atomGroup: 19, atomRank: 2)
!2104 = !DILocation(line: 64, column: 32, scope: !2044, inlinedAt: !2055)
!2105 = !DILocation(line: 64, column: 38, scope: !2044, inlinedAt: !2055, atomGroup: 19, atomRank: 1)
!2106 = !DILocation(line: 57, column: 63, scope: !2045, inlinedAt: !2055, atomGroup: 20, atomRank: 2)
!2107 = !DILocation(line: 57, column: 14, scope: !2045, inlinedAt: !2055, atomGroup: 6, atomRank: 1)
!2108 = !DILocation(line: 57, column: 5, scope: !2036, inlinedAt: !2055, atomGroup: 7, atomRank: 1)
!2109 = distinct !{!2109, !2110, !2111}
!2110 = !DILocation(line: 57, column: 5, scope: !2036, inlinedAt: !2055)
!2111 = !DILocation(line: 65, column: 5, scope: !2036, inlinedAt: !2055)
!2112 = !DILocation(line: 129, column: 9, scope: !300, atomGroup: 255, atomRank: 1)
!2113 = !DILocation(line: 130, column: 57, scope: !298, atomGroup: 65, atomRank: 3)
!2114 = !DILocation(line: 130, column: 56, scope: !298, atomGroup: 65, atomRank: 2)
!2115 = !DILocation(line: 0, scope: !298)
!2116 = !DILocation(line: 131, column: 67, scope: !298)
!2117 = !DILocation(line: 131, column: 38, scope: !298, atomGroup: 66, atomRank: 3)
!2118 = !DILocation(line: 131, column: 38, scope: !298, atomGroup: 66, atomRank: 2)
!2119 = !DILocation(line: 133, column: 17, scope: !2120, atomGroup: 67, atomRank: 2)
!2120 = distinct !DILexicalBlock(scope: !298, file: !251, line: 133, column: 16)
!2121 = !DILocation(line: 133, column: 16, scope: !2120, atomGroup: 67, atomRank: 1)
!2122 = !DILocation(line: 134, column: 45, scope: !298, atomGroup: 69, atomRank: 2)
!2123 = !DILocation(line: 135, column: 31, scope: !298)
!2124 = !DILocation(line: 135, column: 13, scope: !298)
!2125 = !DILocation(line: 137, column: 51, scope: !315)
!2126 = !DILocation(line: 0, scope: !315)
!2127 = !DILocation(line: 138, column: 37, scope: !315, atomGroup: 72, atomRank: 2)
!2128 = !DILocation(line: 138, column: 26, scope: !315, atomGroup: 72, atomRank: 1)
!2129 = !DILocation(line: 139, column: 42, scope: !315, atomGroup: 74, atomRank: 2)
!2130 = !DILocation(line: 139, column: 31, scope: !315, atomGroup: 74, atomRank: 1)
!2131 = !DILocation(line: 139, column: 47, scope: !315)
!2132 = !DILocation(line: 139, column: 54, scope: !315)
!2133 = !DILocation(line: 139, column: 31, scope: !315)
!2134 = !DILocation(line: 139, column: 31, scope: !315, atomGroup: 73, atomRank: 2)
!2135 = !DILocation(line: 140, column: 20, scope: !2136, atomGroup: 75, atomRank: 2)
!2136 = distinct !DILexicalBlock(scope: !315, file: !251, line: 140, column: 20)
!2137 = !DILocation(line: 140, column: 20, scope: !2136, atomGroup: 75, atomRank: 1)
!2138 = !DILocation(line: 141, column: 28, scope: !315, atomGroup: 78, atomRank: 1)
!2139 = !DILocation(line: 141, column: 72, scope: !315)
!2140 = !DILocation(line: 141, column: 64, scope: !315)
!2141 = !DILocation(line: 141, column: 35, scope: !315)
!2142 = !DILocation(line: 141, column: 28, scope: !315)
!2143 = !DILocation(line: 141, column: 28, scope: !315, atomGroup: 77, atomRank: 2)
!2144 = !DILocation(line: 142, column: 28, scope: !315)
!2145 = !DILocation(line: 142, column: 32, scope: !315, atomGroup: 79, atomRank: 2)
!2146 = !DILocation(line: 143, column: 40, scope: !315)
!2147 = !DILocation(line: 143, column: 26, scope: !315, atomGroup: 80, atomRank: 2)
!2148 = !DILocation(line: 143, column: 59, scope: !315, atomGroup: 81, atomRank: 2)
!2149 = !DILocation(line: 144, column: 30, scope: !315, atomGroup: 82, atomRank: 2)
!2150 = !DILocation(line: 145, column: 29, scope: !315)
!2151 = !DILocation(line: 145, column: 36, scope: !315)
!2152 = !DILocation(line: 145, column: 40, scope: !315)
!2153 = !DILocation(line: 145, column: 27, scope: !315)
!2154 = !DILocation(line: 145, column: 45, scope: !315)
!2155 = !DILocation(line: 145, column: 52, scope: !315)
!2156 = !DILocation(line: 145, column: 56, scope: !315)
!2157 = !DILocation(line: 145, column: 43, scope: !315, atomGroup: 84, atomRank: 2)
!2158 = !DILocation(line: 147, column: 25, scope: !315)
!2159 = !DILocation(line: 147, column: 25, scope: !315, atomGroup: 86, atomRank: 2)
!2160 = !DILocation(line: 149, column: 30, scope: !315, atomGroup: 87, atomRank: 2)
!2161 = !DILocation(line: 149, column: 27, scope: !315, atomGroup: 87, atomRank: 1)
!2162 = !DILocation(line: 149, column: 34, scope: !315)
!2163 = !DILocation(line: 149, column: 44, scope: !315, atomGroup: 88, atomRank: 1)
!2164 = !DILocation(line: 149, column: 59, scope: !315)
!2165 = !DILocation(line: 149, column: 62, scope: !315, atomGroup: 89, atomRank: 2)
!2166 = !DILocation(line: 149, column: 48, scope: !315)
!2167 = !DILocation(line: 149, column: 58, scope: !315, atomGroup: 89, atomRank: 1)
!2168 = !DILocation(line: 150, column: 28, scope: !315)
!2169 = !DILocation(line: 150, column: 31, scope: !315, atomGroup: 90, atomRank: 2)
!2170 = !DILocation(line: 150, column: 17, scope: !315)
!2171 = !DILocation(line: 150, column: 27, scope: !315, atomGroup: 90, atomRank: 1)
!2172 = !DILocation(line: 150, column: 35, scope: !315)
!2173 = !DILocation(line: 150, column: 45, scope: !315, atomGroup: 91, atomRank: 1)
!2174 = !DILocation(line: 150, column: 62, scope: !315, atomGroup: 92, atomRank: 2)
!2175 = !DILocation(line: 150, column: 49, scope: !315)
!2176 = !DILocation(line: 150, column: 59, scope: !315, atomGroup: 92, atomRank: 1)
!2177 = !DILocation(line: 151, column: 17, scope: !315)
!2178 = !DILocation(line: 151, column: 27, scope: !315, atomGroup: 93, atomRank: 1)
!2179 = !DILocation(line: 151, column: 31, scope: !315)
!2180 = !DILocation(line: 151, column: 41, scope: !315, atomGroup: 94, atomRank: 1)
!2181 = !DILocation(line: 152, column: 31, scope: !331, atomGroup: 95, atomRank: 2)
!2182 = !DILocation(line: 152, column: 35, scope: !331, atomGroup: 95, atomRank: 1)
!2183 = !DILocation(line: 146, column: 40, scope: !315)
!2184 = !DILocation(line: 146, column: 27, scope: !315)
!2185 = !DILocation(line: 146, column: 56, scope: !315)
!2186 = !DILocation(line: 146, column: 43, scope: !315, atomGroup: 85, atomRank: 2)
!2187 = !DILocation(line: 152, column: 49, scope: !331, atomGroup: 96, atomRank: 2)
!2188 = !DILocation(line: 152, column: 35, scope: !331, atomGroup: 96, atomRank: 1)
!2189 = !DILocation(line: 155, column: 33, scope: !330, atomGroup: 98, atomRank: 1)
!2190 = !DILocation(line: 155, column: 70, scope: !330)
!2191 = !DILocation(line: 155, column: 69, scope: !330)
!2192 = !DILocation(line: 155, column: 55, scope: !330)
!2193 = !DILocation(line: 155, column: 33, scope: !330)
!2194 = !DILocation(line: 155, column: 33, scope: !330, atomGroup: 97, atomRank: 2)
!2195 = !DILocation(line: 0, scope: !330)
!2196 = !DILocation(line: 156, column: 30, scope: !330, atomGroup: 99, atomRank: 2)
!2197 = !DILocation(line: 156, column: 65, scope: !330)
!2198 = !DILocation(line: 156, column: 50, scope: !330, atomGroup: 100, atomRank: 2)
!2199 = !DILocation(line: 158, column: 37, scope: !330)
!2200 = !DILocation(line: 158, column: 28, scope: !330)
!2201 = !DILocation(line: 158, column: 25, scope: !330)
!2202 = !DILocation(line: 158, column: 53, scope: !330)
!2203 = !DILocation(line: 158, column: 44, scope: !330)
!2204 = !DILocation(line: 158, column: 41, scope: !330, atomGroup: 103, atomRank: 2)
!2205 = !DILocation(line: 159, column: 28, scope: !330)
!2206 = !DILocation(line: 159, column: 25, scope: !330)
!2207 = !DILocation(line: 159, column: 44, scope: !330)
!2208 = !DILocation(line: 159, column: 41, scope: !330, atomGroup: 104, atomRank: 2)
!2209 = !DILocation(line: 160, column: 34, scope: !330, atomGroup: 105, atomRank: 2)
!2210 = !DILocation(line: 160, column: 31, scope: !330, atomGroup: 105, atomRank: 1)
!2211 = !DILocation(line: 160, column: 49, scope: !330, atomGroup: 106, atomRank: 1)
!2212 = !DILocation(line: 160, column: 67, scope: !330, atomGroup: 107, atomRank: 2)
!2213 = !DILocation(line: 160, column: 64, scope: !330, atomGroup: 107, atomRank: 1)
!2214 = !DILocation(line: 161, column: 34, scope: !330, atomGroup: 108, atomRank: 2)
!2215 = !DILocation(line: 161, column: 31, scope: !330, atomGroup: 108, atomRank: 1)
!2216 = !DILocation(line: 161, column: 50, scope: !330, atomGroup: 109, atomRank: 2)
!2217 = !DILocation(line: 161, column: 39, scope: !330)
!2218 = !DILocation(line: 161, column: 49, scope: !330, atomGroup: 109, atomRank: 1)
!2219 = !DILocation(line: 161, column: 68, scope: !330, atomGroup: 110, atomRank: 2)
!2220 = !DILocation(line: 161, column: 65, scope: !330, atomGroup: 110, atomRank: 1)
!2221 = !DILocation(line: 162, column: 17, scope: !330)
!2222 = !DILocation(line: 163, column: 29, scope: !315)
!2223 = !DILocation(line: 163, column: 34, scope: !315)
!2224 = !DILocation(line: 163, column: 32, scope: !315)
!2225 = !DILocation(line: 163, column: 37, scope: !315)
!2226 = !DILocation(line: 163, column: 39, scope: !315)
!2227 = !DILocation(line: 163, column: 81, scope: !315)
!2228 = !DILocation(line: 163, column: 67, scope: !315)
!2229 = !DILocation(line: 163, column: 52, scope: !315)
!2230 = !DILocation(line: 163, column: 47, scope: !315, atomGroup: 111, atomRank: 2)
!2231 = !DILocation(line: 163, column: 17, scope: !315)
!2232 = !DILocation(line: 163, column: 27, scope: !315, atomGroup: 111, atomRank: 1)
!2233 = !DILocation(line: 164, column: 29, scope: !315)
!2234 = !DILocation(line: 164, column: 69, scope: !315)
!2235 = !DILocation(line: 164, column: 54, scope: !315)
!2236 = !DILocation(line: 164, column: 49, scope: !315, atomGroup: 112, atomRank: 2)
!2237 = !DILocation(line: 164, column: 17, scope: !315)
!2238 = !DILocation(line: 164, column: 27, scope: !315, atomGroup: 112, atomRank: 1)
!2239 = !DILocation(line: 165, column: 33, scope: !315)
!2240 = !DILocation(line: 165, column: 37, scope: !315)
!2241 = !DILocation(line: 165, column: 35, scope: !315)
!2242 = !DILocation(line: 165, column: 44, scope: !315)
!2243 = !DILocation(line: 165, column: 72, scope: !315)
!2244 = !DILocation(line: 165, column: 77, scope: !315)
!2245 = !DILocation(line: 165, column: 64, scope: !315, atomGroup: 113, atomRank: 2)
!2246 = !DILocation(line: 165, column: 17, scope: !315)
!2247 = !DILocation(line: 165, column: 27, scope: !315, atomGroup: 113, atomRank: 1)
!2248 = !DILocation(line: 167, column: 27, scope: !338, atomGroup: 114, atomRank: 2)
!2249 = !DILocation(line: 167, column: 27, scope: !338, atomGroup: 114, atomRank: 1)
!2250 = !DILocation(line: 167, column: 32, scope: !338)
!2251 = !DILocation(line: 167, column: 70, scope: !338, atomGroup: 115, atomRank: 1)
!2252 = !DILocation(line: 169, column: 73, scope: !337)
!2253 = !DILocation(line: 169, column: 44, scope: !337, atomGroup: 116, atomRank: 3)
!2254 = !DILocation(line: 169, column: 44, scope: !337, atomGroup: 116, atomRank: 2)
!2255 = !DILocation(line: 0, scope: !337)
!2256 = !DILocation(line: 170, column: 20, scope: !2257, atomGroup: 117, atomRank: 2)
!2257 = distinct !DILexicalBlock(scope: !337, file: !251, line: 170, column: 20)
!2258 = !DILocation(line: 170, column: 20, scope: !2257, atomGroup: 117, atomRank: 1)
!2259 = !DILocation(line: 170, column: 28, scope: !2257)
!2260 = !DILocation(line: 170, column: 66, scope: !2257)
!2261 = !DILocation(line: 170, column: 66, scope: !2257, atomGroup: 118, atomRank: 1)
!2262 = !DILocation(line: 129, column: 65, scope: !299, atomGroup: 119, atomRank: 2)
!2263 = !DILocation(line: 129, column: 18, scope: !299, atomGroup: 63, atomRank: 1)
!2264 = !DILocation(line: 129, column: 9, scope: !300, atomGroup: 64, atomRank: 1)
!2265 = distinct !{!2265, !2266, !2267}
!2266 = !DILocation(line: 129, column: 9, scope: !300)
!2267 = !DILocation(line: 172, column: 9, scope: !300)
!2268 = !DILocation(line: 173, column: 53, scope: !300)
!2269 = !DILocation(line: 173, column: 53, scope: !300, atomGroup: 121, atomRank: 2)
!2270 = !DILocation(line: 174, column: 5, scope: !300)
!2271 = !DILocation(line: 174, column: 56, scope: !301)
!2272 = !DILocation(line: 174, column: 56, scope: !301, atomGroup: 122, atomRank: 2)
!2273 = !DILocation(line: 0, scope: !301)
!2274 = !DILocation(line: 176, column: 52, scope: !342)
!2275 = !DILocation(line: 176, column: 52, scope: !342, atomGroup: 123, atomRank: 2)
!2276 = !DILocation(line: 176, column: 52, scope: !342, atomGroup: 123, atomRank: 1)
!2277 = !DILocation(line: 177, column: 9, scope: !342, atomGroup: 261, atomRank: 1)
!2278 = !DILocation(line: 178, column: 38, scope: !340, atomGroup: 127, atomRank: 3)
!2279 = !DILocation(line: 178, column: 38, scope: !340, atomGroup: 127, atomRank: 2)
!2280 = !DILocation(line: 0, scope: !340)
!2281 = !DILocation(line: 180, column: 17, scope: !2282, atomGroup: 128, atomRank: 2)
!2282 = distinct !DILexicalBlock(scope: !340, file: !251, line: 180, column: 16)
!2283 = !DILocation(line: 180, column: 16, scope: !2282, atomGroup: 128, atomRank: 1)
!2284 = !DILocation(line: 181, column: 45, scope: !340, atomGroup: 130, atomRank: 2)
!2285 = !DILocation(line: 182, column: 31, scope: !340)
!2286 = !DILocation(line: 182, column: 13, scope: !340)
!2287 = !DILocation(line: 183, column: 39, scope: !2288, atomGroup: 134, atomRank: 1)
!2288 = distinct !DILexicalBlock(scope: !340, file: !251, line: 183, column: 13)
!2289 = !DILocation(line: 183, column: 29, scope: !2288)
!2290 = !DILocation(line: 183, column: 39, scope: !2288, atomGroup: 262, atomRank: 1)
!2291 = !DILocation(line: 183, column: 39, scope: !2288, atomGroup: 266, atomRank: 1)
!2292 = !DILocation(line: 184, column: 25, scope: !340)
!2293 = !DILocation(line: 184, column: 40, scope: !340)
!2294 = !DILocation(line: 184, column: 44, scope: !340, atomGroup: 137, atomRank: 2)
!2295 = !DILocation(line: 184, column: 13, scope: !340)
!2296 = !DILocation(line: 184, column: 23, scope: !340, atomGroup: 137, atomRank: 1)
!2297 = !DILocation(line: 184, column: 71, scope: !340)
!2298 = !DILocation(line: 184, column: 86, scope: !340)
!2299 = !DILocation(line: 184, column: 89, scope: !340, atomGroup: 138, atomRank: 2)
!2300 = !DILocation(line: 184, column: 59, scope: !340)
!2301 = !DILocation(line: 184, column: 69, scope: !340, atomGroup: 138, atomRank: 1)
!2302 = !DILocation(line: 184, column: 104, scope: !340)
!2303 = !DILocation(line: 184, column: 114, scope: !340, atomGroup: 139, atomRank: 1)
!2304 = !DILocation(line: 185, column: 16, scope: !346, atomGroup: 140, atomRank: 1)
!2305 = !DILocation(line: 188, column: 27, scope: !345)
!2306 = !DILocation(line: 188, column: 38, scope: !345, atomGroup: 142, atomRank: 2)
!2307 = !DILocation(line: 188, column: 27, scope: !345, atomGroup: 142, atomRank: 1)
!2308 = !DILocation(line: 0, scope: !345)
!2309 = !DILocation(line: 189, column: 54, scope: !345)
!2310 = !DILocation(line: 189, column: 53, scope: !345)
!2311 = !DILocation(line: 0, scope: !410, inlinedAt: !2312)
!2312 = distinct !DILocation(line: 189, column: 29, scope: !345)
!2313 = !DILocation(line: 78, column: 8, scope: !2314, inlinedAt: !2312, atomGroup: 1, atomRank: 1)
!2314 = distinct !DILexicalBlock(scope: !410, file: !251, line: 78, column: 8)
!2315 = !DILocation(line: 78, column: 30, scope: !2314, inlinedAt: !2312, atomGroup: 2, atomRank: 2)
!2316 = !DILocation(line: 78, column: 16, scope: !2314, inlinedAt: !2312, atomGroup: 2, atomRank: 1)
!2317 = !DILocation(line: 79, column: 15, scope: !2318, inlinedAt: !2312, atomGroup: 3, atomRank: 2)
!2318 = distinct !DILexicalBlock(scope: !410, file: !251, line: 79, column: 8)
!2319 = !DILocation(line: 79, column: 15, scope: !2318, inlinedAt: !2312, atomGroup: 3, atomRank: 1)
!2320 = !DILocation(line: 80, column: 24, scope: !410, inlinedAt: !2312, atomGroup: 5, atomRank: 2)
!2321 = !DILocation(line: 81, column: 27, scope: !410, inlinedAt: !2312, atomGroup: 6, atomRank: 3)
!2322 = !DILocation(line: 81, column: 16, scope: !410, inlinedAt: !2312, atomGroup: 6, atomRank: 2)
!2323 = !DILocation(line: 83, column: 14, scope: !2324, inlinedAt: !2312, atomGroup: 8, atomRank: 2)
!2324 = distinct !DILexicalBlock(scope: !410, file: !251, line: 83, column: 8)
!2325 = !DILocation(line: 83, column: 14, scope: !2324, inlinedAt: !2312, atomGroup: 8, atomRank: 1)
!2326 = !DILocation(line: 84, column: 12, scope: !410, inlinedAt: !2312)
!2327 = !DILocation(line: 84, column: 28, scope: !410, inlinedAt: !2312)
!2328 = !DILocation(line: 84, column: 44, scope: !410, inlinedAt: !2312)
!2329 = !DILocation(line: 84, column: 82, scope: !410, inlinedAt: !2312)
!2330 = !DILocation(line: 84, column: 81, scope: !410, inlinedAt: !2312)
!2331 = !DILocation(line: 84, column: 67, scope: !410, inlinedAt: !2312)
!2332 = !DILocation(line: 84, column: 60, scope: !410, inlinedAt: !2312)
!2333 = !DILocation(line: 84, column: 89, scope: !410, inlinedAt: !2312)
!2334 = !DILocation(line: 84, column: 26, scope: !410, inlinedAt: !2312, atomGroup: 10, atomRank: 2)
!2335 = !DILocation(line: 84, column: 5, scope: !410, inlinedAt: !2312, atomGroup: 10, atomRank: 1)
!2336 = !DILocation(line: 190, column: 26, scope: !345, atomGroup: 144, atomRank: 2)
!2337 = !DILocation(line: 190, column: 61, scope: !345)
!2338 = !DILocation(line: 190, column: 46, scope: !345, atomGroup: 145, atomRank: 2)
!2339 = !DILocation(line: 191, column: 40, scope: !345)
!2340 = !DILocation(line: 191, column: 59, scope: !345)
!2341 = !DILocation(line: 191, column: 43, scope: !345, atomGroup: 146, atomRank: 2)
!2342 = !DILocation(line: 192, column: 40, scope: !345)
!2343 = !DILocation(line: 192, column: 59, scope: !345)
!2344 = !DILocation(line: 192, column: 43, scope: !345, atomGroup: 147, atomRank: 2)
!2345 = !DILocation(line: 193, column: 30, scope: !345)
!2346 = !DILocation(line: 193, column: 41, scope: !345, atomGroup: 149, atomRank: 2)
!2347 = !DILocation(line: 193, column: 30, scope: !345, atomGroup: 149, atomRank: 1)
!2348 = !DILocation(line: 193, column: 58, scope: !345)
!2349 = !DILocation(line: 193, column: 57, scope: !345)
!2350 = !DILocation(line: 193, column: 70, scope: !345)
!2351 = !DILocation(line: 193, column: 30, scope: !345, atomGroup: 148, atomRank: 2)
!2352 = !DILocation(line: 194, column: 26, scope: !2353, atomGroup: 150, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !345, file: !251, line: 194, column: 20)
!2354 = !DILocation(line: 194, column: 26, scope: !2353, atomGroup: 150, atomRank: 1)
!2355 = !DILocation(line: 195, column: 50, scope: !345)
!2356 = !DILocation(line: 195, column: 43, scope: !345, atomGroup: 152, atomRank: 2)
!2357 = !DILocation(line: 196, column: 46, scope: !345)
!2358 = !DILocation(line: 196, column: 44, scope: !345, atomGroup: 153, atomRank: 2)
!2359 = !DILocation(line: 196, column: 27, scope: !345, atomGroup: 153, atomRank: 1)
!2360 = !DILocation(line: 197, column: 46, scope: !345)
!2361 = !DILocation(line: 197, column: 44, scope: !345, atomGroup: 154, atomRank: 2)
!2362 = !DILocation(line: 197, column: 27, scope: !345, atomGroup: 154, atomRank: 1)
!2363 = !DILocation(line: 198, column: 43, scope: !345)
!2364 = !DILocation(line: 198, column: 41, scope: !345)
!2365 = !DILocation(line: 198, column: 67, scope: !345)
!2366 = !DILocation(line: 198, column: 66, scope: !345)
!2367 = !DILocation(line: 198, column: 64, scope: !345)
!2368 = !DILocation(line: 198, column: 57, scope: !345, atomGroup: 155, atomRank: 2)
!2369 = !DILocation(line: 198, column: 27, scope: !345, atomGroup: 155, atomRank: 1)
!2370 = !DILocation(line: 199, column: 43, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !345, file: !251, line: 199, column: 17)
!2372 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 159, atomRank: 2)
!2373 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 159, atomRank: 1)
!2374 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 270, atomRank: 2)
!2375 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 270, atomRank: 1)
!2376 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 274, atomRank: 2)
!2377 = !DILocation(line: 199, column: 43, scope: !2371, atomGroup: 274, atomRank: 1)
!2378 = !DILocation(line: 202, column: 13, scope: !340)
!2379 = !DILocation(line: 202, column: 51, scope: !340, atomGroup: 162, atomRank: 1)
!2380 = !DILocation(line: 203, column: 9, scope: !341)
!2381 = !DILocation(line: 177, column: 21, scope: !341, atomGroup: 163, atomRank: 2)
!2382 = !DILocation(line: 177, column: 18, scope: !341, atomGroup: 125, atomRank: 1)
!2383 = !DILocation(line: 177, column: 9, scope: !342, atomGroup: 126, atomRank: 1)
!2384 = distinct !{!2384, !2385, !2386}
!2385 = !DILocation(line: 177, column: 9, scope: !342)
!2386 = !DILocation(line: 203, column: 9, scope: !342)
!2387 = !DILocation(line: 205, column: 1, scope: !250, atomGroup: 165, atomRank: 1)
!2388 = !DISubprogram(name: "BtlObj_UpdateVisibility", scope: !28, file: !28, line: 47, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2389 = !DISubprogram(name: "BtlObj_FinishVisibility", scope: !28, file: !28, line: 48, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2390 = !DISubprogram(name: "BtlStage_Update", scope: !28, file: !28, line: 49, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2391 = !DISubprogram(name: "BtlScene_Update", scope: !28, file: !28, line: 53, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2392 = !DISubprogram(name: "Dbg_ProfColor", scope: !28, file: !28, line: 82, type: !2393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2393 = !DISubroutineType(types: !2394)
!2394 = !{null, !1318, !6}
!2395 = distinct !DISubprogram(name: "ShenScene_DrawFrame", scope: !28, file: !28, line: 561, type: !431, scopeLine: 561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2396, keyInstructions: true)
!2396 = !{!2397}
!2397 = !DILocalVariable(name: "view", scope: !2395, file: !28, line: 562, type: !33)
!2398 = !DILocation(line: 562, column: 34, scope: !2395, atomGroup: 1, atomRank: 2)
!2399 = !DILocation(line: 0, scope: !2395)
!2400 = !DILocation(line: 563, column: 5, scope: !2395)
!2401 = !DILocation(line: 564, column: 5, scope: !2395)
!2402 = !DILocation(line: 565, column: 19, scope: !2395)
!2403 = !DILocation(line: 565, column: 5, scope: !2395)
!2404 = !DILocation(line: 566, column: 5, scope: !2395)
!2405 = !DILocation(line: 567, column: 5, scope: !2395)
!2406 = !DILocation(line: 568, column: 5, scope: !2395)
!2407 = !DILocation(line: 569, column: 5, scope: !2395)
!2408 = !DILocation(line: 570, column: 5, scope: !2395)
!2409 = !DILocation(line: 571, column: 5, scope: !2395)
!2410 = !DILocation(line: 572, column: 5, scope: !2395)
!2411 = !DILocation(line: 573, column: 5, scope: !2395)
!2412 = !DILocation(line: 574, column: 5, scope: !2395)
!2413 = !DILocation(line: 575, column: 5, scope: !2395)
!2414 = !DILocation(line: 576, column: 5, scope: !2395)
!2415 = !DILocation(line: 577, column: 5, scope: !2395)
!2416 = !DILocation(line: 578, column: 5, scope: !2395)
!2417 = !DILocation(line: 579, column: 5, scope: !2395)
!2418 = !DILocation(line: 580, column: 5, scope: !2395)
!2419 = !DILocation(line: 581, column: 5, scope: !2395)
!2420 = !DILocation(line: 582, column: 5, scope: !2395)
!2421 = !DILocation(line: 583, column: 5, scope: !2395)
!2422 = !DILocation(line: 584, column: 5, scope: !2395)
!2423 = !DILocation(line: 585, column: 5, scope: !2395)
!2424 = !DILocation(line: 586, column: 5, scope: !2395)
!2425 = !DILocation(line: 587, column: 5, scope: !2395)
!2426 = !DILocation(line: 588, column: 5, scope: !2395)
!2427 = !DILocation(line: 589, column: 5, scope: !2395)
!2428 = !DILocation(line: 590, column: 5, scope: !2395)
!2429 = !DILocation(line: 591, column: 5, scope: !2395)
!2430 = !DILocation(line: 592, column: 5, scope: !2395)
!2431 = !DILocation(line: 593, column: 5, scope: !2395)
!2432 = !DILocation(line: 594, column: 5, scope: !2395)
!2433 = !DILocation(line: 595, column: 1, scope: !2395, atomGroup: 2, atomRank: 1)
!2434 = distinct !DISubprogram(name: "SpaceWish_HasHalfFrame", scope: !28, file: !28, line: 627, type: !454, scopeLine: 627, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2435 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !2436)
!2436 = distinct !DILocation(line: 628, column: 12, scope: !2434)
!2437 = !DILocation(line: 402, column: 13, scope: !453, inlinedAt: !2436, atomGroup: 2, atomRank: 2)
!2438 = !DILocation(line: 402, column: 32, scope: !453, inlinedAt: !2436, atomGroup: 2, atomRank: 1)
!2439 = !DILocation(line: 402, column: 61, scope: !453, inlinedAt: !2436)
!2440 = !DILocation(line: 402, column: 67, scope: !453, inlinedAt: !2436, atomGroup: 4, atomRank: 2)
!2441 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !2436, atomGroup: 4, atomRank: 1)
!2442 = !DILocation(line: 402, column: 74, scope: !453, inlinedAt: !2436)
!2443 = !DILocation(line: 402, column: 71, scope: !453, inlinedAt: !2436)
!2444 = !DILocation(line: 628, column: 31, scope: !2434, atomGroup: 2, atomRank: 1)
!2445 = !DILocation(line: 629, column: 14, scope: !2434)
!2446 = !DILocation(line: 629, column: 32, scope: !2434)
!2447 = !DILocation(line: 629, column: 38, scope: !2434)
!2448 = !DILocation(line: 629, column: 38, scope: !2434, atomGroup: 5, atomRank: 2)
!2449 = !DILocation(line: 629, column: 47, scope: !2434, atomGroup: 5, atomRank: 1)
!2450 = !DILocation(line: 629, column: 50, scope: !2434)
!2451 = !DILocation(line: 629, column: 47, scope: !2434)
!2452 = !DILocation(line: 629, column: 47, scope: !2434, atomGroup: 1, atomRank: 2)
!2453 = !DILocation(line: 0, scope: !2434)
!2454 = !DILocation(line: 628, column: 5, scope: !2434, atomGroup: 1, atomRank: 1)
!2455 = !DISubprogram(name: "Port_Setting", scope: !77, file: !77, line: 3, type: !2456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2456 = !DISubroutineType(types: !2457)
!2457 = !{!16, !1124, !16}
!2458 = distinct !DISubprogram(name: "SpaceWish_DrawHalfFrame", scope: !28, file: !28, line: 631, type: !431, scopeLine: 631, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2459 = !DILocation(line: 632, column: 22, scope: !2458)
!2460 = !DILocation(line: 632, column: 34, scope: !2458)
!2461 = !DILocation(line: 632, column: 39, scope: !2458)
!2462 = !DILocation(line: 632, column: 5, scope: !2458)
!2463 = !DILocation(line: 633, column: 5, scope: !2458)
!2464 = !DILocation(line: 634, column: 5, scope: !2458)
!2465 = !DILocation(line: 635, column: 5, scope: !2458)
!2466 = !DILocation(line: 636, column: 1, scope: !2458, atomGroup: 1, atomRank: 1)
!2467 = distinct !DISubprogram(name: "ShenScene_Init", scope: !28, file: !28, line: 640, type: !718, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2468, keyInstructions: true)
!2468 = !{!2469, !2470, !2472, !2474}
!2469 = !DILocalVariable(name: "dragon", arg: 1, scope: !2467, file: !28, line: 640, type: !15)
!2470 = !DILocalVariable(name: "job", scope: !2467, file: !28, line: 641, type: !2471)
!2471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 32)
!2472 = !DILocalVariable(name: "eye", scope: !2473, file: !28, line: 658, type: !99)
!2473 = distinct !DILexicalBlock(scope: !2467, file: !28, line: 658, column: 5)
!2474 = !DILocalVariable(name: "rot", scope: !2473, file: !28, line: 658, type: !99)
!2475 = distinct !DIAssignID()
!2476 = !DILocation(line: 0, scope: !2473)
!2477 = distinct !DIAssignID()
!2478 = !DILocation(line: 0, scope: !2467)
!2479 = !DILocation(line: 643, column: 5, scope: !2467)
!2480 = !DILocation(line: 643, column: 23, scope: !2467)
!2481 = !DILocation(line: 643, column: 29, scope: !2467)
!2482 = !DILocation(line: 643, column: 29, scope: !2467, atomGroup: 1, atomRank: 2)
!2483 = !DILocation(line: 643, column: 29, scope: !2467, atomGroup: 1, atomRank: 1)
!2484 = !DILocation(line: 644, column: 18, scope: !2467, atomGroup: 2, atomRank: 3)
!2485 = !DILocation(line: 644, column: 18, scope: !2467, atomGroup: 2, atomRank: 2)
!2486 = !DILocation(line: 644, column: 16, scope: !2467, atomGroup: 2, atomRank: 1)
!2487 = !DILocation(line: 645, column: 5, scope: !2467)
!2488 = !DILocation(line: 646, column: 5, scope: !2467)
!2489 = !DILocation(line: 646, column: 17, scope: !2467)
!2490 = !DILocation(line: 646, column: 24, scope: !2467, atomGroup: 3, atomRank: 1)
!2491 = !DILocation(line: 647, column: 5, scope: !2467)
!2492 = !DILocation(line: 648, column: 5, scope: !2467)
!2493 = !DILocation(line: 649, column: 5, scope: !2467)
!2494 = !DILocation(line: 650, column: 12, scope: !2467)
!2495 = !DILocation(line: 651, column: 12, scope: !2467)
!2496 = !DILocation(line: 651, column: 5, scope: !2467)
!2497 = !DILocation(line: 652, column: 10, scope: !2467)
!2498 = !DILocation(line: 652, column: 15, scope: !2467, atomGroup: 5, atomRank: 1)
!2499 = !DILocation(line: 653, column: 5, scope: !2467)
!2500 = !DILocation(line: 654, column: 5, scope: !2467)
!2501 = !DILocation(line: 655, column: 5, scope: !2467)
!2502 = !DILocation(line: 656, column: 5, scope: !2467)
!2503 = !DILocation(line: 658, column: 6, scope: !2473)
!2504 = !DILocation(line: 658, column: 11, scope: !2473, atomGroup: 6, atomRank: 1)
!2505 = distinct !DIAssignID()
!2506 = !DILocation(line: 658, column: 67, scope: !2473, atomGroup: 7, atomRank: 1)
!2507 = distinct !DIAssignID()
!2508 = !DILocation(line: 659, column: 6, scope: !2473)
!2509 = !DILocation(line: 659, column: 38, scope: !2473)
!2510 = !DILocation(line: 659, column: 55, scope: !2467)
!2511 = !DILocation(line: 661, column: 5, scope: !2467)
!2512 = !DILocation(line: 662, column: 5, scope: !2467)
!2513 = !DILocation(line: 663, column: 5, scope: !2467)
!2514 = !DILocation(line: 664, column: 5, scope: !2467)
!2515 = !DILocation(line: 665, column: 5, scope: !2467)
!2516 = !DILocation(line: 666, column: 5, scope: !2467)
!2517 = !DILocation(line: 667, column: 1, scope: !2467, atomGroup: 8, atomRank: 1)
!2518 = !DISubprogram(name: "Heap_Alloc", scope: !2519, file: !2519, line: 23, type: !2520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2519 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-wish-orbita-fluida")
!2520 = !DISubroutineType(types: !2521)
!2521 = !{!1318, !15, !6, !15, !15}
!2522 = !DISubprogram(name: "BtlObj_Init", scope: !28, file: !28, line: 43, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2523 = !DISubprogram(name: "BtlObj_SetUnk44FC4", scope: !28, file: !28, line: 45, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2524 = !DISubprogram(name: "Job_Clear", scope: !54, file: !54, line: 17, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2525 = !DISubprogram(name: "Job_Push", scope: !54, file: !54, line: 21, type: !2526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2526 = !DISubroutineType(types: !2527)
!2527 = !{!15, !2528}
!2528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!2529 = !DISubprogram(name: "Load_RunBlocking", scope: !28, file: !28, line: 80, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2530 = !DISubprogram(name: "Battle_ClearWork", scope: !28, file: !28, line: 35, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2531 = !DISubprogram(name: "DemoCam_Init", scope: !28, file: !28, line: 85, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2532 = !DISubprogram(name: "StgModel_InitStage", scope: !28, file: !28, line: 55, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2533 = !DISubprogram(name: "StgFx_Init", scope: !28, file: !28, line: 58, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2534 = !DISubprogram(name: "Ot_Init", scope: !28, file: !28, line: 75, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2535 = !DISubprogram(name: "BtlScene_Init", scope: !28, file: !28, line: 51, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2536 = distinct !DISubprogram(name: "ShenScene_Term", scope: !28, file: !28, line: 670, type: !431, scopeLine: 670, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2537 = !DILocation(line: 672, column: 16, scope: !2536, atomGroup: 1, atomRank: 1)
!2538 = !DILocation(line: 672, column: 32, scope: !2536, atomGroup: 2, atomRank: 1)
!2539 = !DILocation(line: 673, column: 15, scope: !2536)
!2540 = !DILocation(line: 673, column: 5, scope: !2536)
!2541 = !DILocation(line: 674, column: 5, scope: !2536)
!2542 = !DILocation(line: 675, column: 5, scope: !2536)
!2543 = !DILocation(line: 676, column: 5, scope: !2536)
!2544 = !DILocation(line: 677, column: 5, scope: !2536)
!2545 = !DILocation(line: 678, column: 5, scope: !2536)
!2546 = !DILocation(line: 679, column: 5, scope: !2536)
!2547 = !DILocation(line: 680, column: 5, scope: !2536)
!2548 = !DILocation(line: 681, column: 5, scope: !2536)
!2549 = !DILocation(line: 682, column: 5, scope: !2536)
!2550 = !DILocation(line: 683, column: 5, scope: !2536)
!2551 = !DILocation(line: 684, column: 46, scope: !2536)
!2552 = !DILocation(line: 684, column: 66, scope: !2536)
!2553 = !DILocation(line: 684, column: 15, scope: !2536)
!2554 = !DILocation(line: 684, column: 5, scope: !2536)
!2555 = !DILocation(line: 685, column: 5, scope: !2536)
!2556 = !DILocation(line: 686, column: 1, scope: !2536, atomGroup: 3, atomRank: 1)
!2557 = !DISubprogram(name: "Heap_Free", scope: !2519, file: !2519, line: 24, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2558 = !DISubprogram(name: "File_CancelRequests", scope: !1323, file: !1323, line: 103, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2559 = !DISubprogram(name: "BtlObj_Term", scope: !28, file: !28, line: 44, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2560 = !DISubprogram(name: "DemoCam_Term", scope: !28, file: !28, line: 86, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2561 = !DISubprogram(name: "StgFx_Term", scope: !28, file: !28, line: 59, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2562 = !DISubprogram(name: "BtlStage_Term", scope: !28, file: !28, line: 50, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2563 = !DISubprogram(name: "BtlScene_Term", scope: !28, file: !28, line: 52, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2564 = !DISubprogram(name: "Ot_Term", scope: !28, file: !28, line: 76, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2565 = !DISubprogram(name: "Dma_ResetBuffers", scope: !28, file: !28, line: 78, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2566 = !DISubprogram(name: "Adx_StopAll", scope: !28, file: !28, line: 79, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2567 = !DISubprogram(name: "Fade_ResetAll", scope: !1115, file: !1115, line: 80, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2568 = !DISubprogram(name: "StgBlur_SetColor3Rgba", scope: !28, file: !28, line: 68, type: !2569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2569 = !DISubroutineType(types: !2570)
!2570 = !{null, !15, !24, !24, !24, !24}
!2571 = !DISubprogram(name: "StgBlur_SetColor0Rgba", scope: !28, file: !28, line: 65, type: !2569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2572 = !DISubprogram(name: "StgBlur_SetColor1Rgba", scope: !28, file: !28, line: 66, type: !2569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2573 = !DISubprogram(name: "StgBlur_SetColor2Rgba", scope: !28, file: !28, line: 67, type: !2569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2574 = !DISubprogram(name: "Snd_PlaySeEx", scope: !28, file: !28, line: 84, type: !2575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2575 = !DISubroutineType(types: !2576)
!2576 = !{!15, !6, !15, !15, !15, !15}
!2577 = !DISubprogram(name: "Port_SpaceWishChosen", scope: !28, file: !28, line: 168, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2578 = !DISubprogram(name: "Mathf_Sin", scope: !251, file: !251, line: 8, type: !1684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2579 = !DISubprogram(name: "BtlObj_GetNode", scope: !251, file: !251, line: 2, type: !2580, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2580 = !DISubroutineType(types: !2581)
!2581 = !{!1051, !1318, !15}
!2582 = !DISubprogram(name: "SpaceWish_ApplyCamera", scope: !251, file: !251, line: 3, type: !2583, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2583 = !DISubroutineType(types: !2584)
!2584 = !{null, !20, !20, !20, !20, !20}
!2585 = !DISubprogram(name: "Gfx_MarkPass", scope: !28, file: !28, line: 73, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2586 = !DISubprogram(name: "StgModel_Cull", scope: !28, file: !28, line: 56, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2587 = !DISubprogram(name: "StgModel_Draw", scope: !28, file: !28, line: 57, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2588 = !DISubprogram(name: "StgFx_DrawPreNoCheck", scope: !28, file: !28, line: 60, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2589 = !DISubprogram(name: "BtlObjDraw_Draw", scope: !28, file: !28, line: 72, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2590 = !DISubprogram(name: "StgFx_DrawNop", scope: !28, file: !28, line: 61, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2591 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !28, file: !28, line: 74, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2592 = !DISubprogram(name: "BtlScene_Draw", scope: !28, file: !28, line: 54, type: !718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2593 = !DISubprogram(name: "Ot_Draw", scope: !28, file: !28, line: 77, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2594 = !DISubprogram(name: "StgFx_DrawPost", scope: !28, file: !28, line: 62, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2595 = !DISubprogram(name: "StgFx_DrawOverlay", scope: !28, file: !28, line: 63, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
