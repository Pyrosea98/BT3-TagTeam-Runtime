; ModuleID = '/tmp/bulma-ref/src/battle/view_a_d.c'
source_filename = "/tmp/bulma-ref/src/battle/view_a_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.ChrViewFile = type { i32, i32, i32, i32 }
%struct.anon.1 = type { i32, float }
%struct.RefDeform = type { i32, float, float, float, float, float, float }
%struct.ChrViewInfo = type { [48 x i8], float, float, [4 x i8] }
%struct.ChrViewGround = type { float, float, float, [36 x i8] }
%struct.anon = type { float, float, float, [36 x i8] }
%struct.anon.0 = type { float, float, float, [36 x i8] }

@sChrViewTournament = internal unnamed_addr global i32 0, align 4, !dbg !0
@gChrView = dso_local local_unnamed_addr global i32 0, align 4, !dbg !74
@gCommonRes = external local_unnamed_addr global i32, align 4
@sChrViewDynamic = internal unnamed_addr global i32 0, align 4, !dbg !234
@sChrViewFitPending = internal unnamed_addr global i32 0, align 4, !dbg !230
@sChrViewFitChara = internal unnamed_addr global i32 0, align 4, !dbg !232
@sStagePreviewId = internal unnamed_addr global i32 -1, align 4, !dbg !280
@sStagePreviewFile = internal unnamed_addr global i32 -1, align 4, !dbg !282
@sStagePreviewBuffer = internal unnamed_addr global i32 0, align 4, !dbg !242
@.str = private unnamed_addr constant [23 x i8] c"Other World Tournament\00", align 1, !dbg !120
@.str.1 = private unnamed_addr constant [44 x i8] c"Tournament character select kind/stage/file\00", align 1, !dbg !126
@gBattleProf = external global [0 x i8], align 1
@gBtlStage = external local_unnamed_addr global i32, align 4
@refStreetActive = internal unnamed_addr global i1 false, align 4, !dbg !326
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.ChrView_Update.sun = private unnamed_addr constant %struct.Vec4 { float 0xBFE428F5C0000000, float 0xBFE4CCCCC0000000, float 0x3FDB851EA0000000, float 1.000000e+00 }, align 4
@__const.ChrView_Update.highlight = private unnamed_addr constant %struct.Vec4 { float 3.000000e+00, float 3.000000e+00, float 4.000000e+00, float 1.200000e+01 }, align 4
@sStagePreviewLoading = internal unnamed_addr global i1 false, align 4, !dbg !327
@sStagePreviewSize = internal unnamed_addr global i32 0, align 4, !dbg !236
@sStagePreviewAngle = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !244
@.str.2 = private unnamed_addr constant [21 x i8] c"Laboratorio_Gero.unk\00", align 1, !dbg !131
@sStagePreviewGero = internal unnamed_addr global i32 0, align 4, !dbg !240
@sStagePreviewPitch = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !246
@.str.3 = private unnamed_addr constant [28 x i8] c"Grand_Tournament_Island.unk\00", align 1, !dbg !136
@visitObj = internal unnamed_addr global i32 -1, align 4, !dbg !284
@visitFace = internal unnamed_addr global i32 -1, align 4, !dbg !286
@simSlot = internal unnamed_addr global i32 -1, align 4, !dbg !288
@simActor = internal unnamed_addr global i32 -1, align 4, !dbg !290
@simEarthUnavailable = internal unnamed_addr global i1 false, align 4, !dbg !328
@simHeight = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !250
@simPose = internal unnamed_addr global i32 -1, align 4, !dbg !292
@simTicks = internal unnamed_addr global i32 0, align 4, !dbg !252
@Port_SimPaozDraw.lastAction = internal unnamed_addr global i32 -1, align 4, !dbg !141
@__const.Port_SimPaozDraw.rush = private unnamed_addr constant [3 x i32] [i32 55, i32 56, i32 57], align 4
@__const.Port_SimPaozDraw.sway = private unnamed_addr constant [3 x i32] [i32 403, i32 404, i32 405], align 4
@.str.4 = private unnamed_addr constant [17 x i8] c"mod_title_motion\00", align 1, !dbg !219
@simOrbit = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !264
@visitCenter = internal global %struct.Vec4 zeroinitializer, align 4, !dbg !256
@visitFrames = internal unnamed_addr global i32 0, align 4, !dbg !258
@visitSole = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !260
@refLine = internal unnamed_addr global i32 -1, align 4, !dbg !294
@refKeyCount = internal unnamed_addr global i32 0, align 4, !dbg !276
@refLipFrame = internal unnamed_addr global i32 0, align 4, !dbg !278
@refSpeech = internal unnamed_addr global i32 0, align 4, !dbg !268
@refKeys = internal unnamed_addr global i32 0, align 4, !dbg !274
@visitFiles = internal global [3 x %struct.ChrViewFile] zeroinitializer, align 16, !dbg !254
@.str.5 = private unnamed_addr constant [51 x i8] c"Bulma dialogue track / duration / key count / line\00", align 1, !dbg !224
@refAperture = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !272
@refHeight = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !270
@refScene = internal unnamed_addr global i1 false, align 4, !dbg !329
@__const.Port_RefDraw.probe = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float -1.000000e+03, float 0.000000e+00, float 1.000000e+00 }, align 4
@gOrbitCam = external local_unnamed_addr global i32, align 4
@__const.refHostPose.jaw = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4
@refMouthUV = internal unnamed_addr constant [234 x %struct.anon.1] [%struct.anon.1 { i32 569604, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 569652, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 569700, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 569748, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 569796, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 569844, float 0x3FE30B2C20000000 }, %struct.anon.1 { i32 571072, float 0x3FE277DE20000000 }, %struct.anon.1 { i32 571120, float 0x3FE30B2C20000000 }, %struct.anon.1 { i32 571168, float 0x3FE2A91A40000000 }, %struct.anon.1 { i32 571216, float 0x3FE2A91A40000000 }, %struct.anon.1 { i32 571264, float 0x3FE30B2C20000000 }, %struct.anon.1 { i32 571312, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 571360, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 571408, float 0x3FE2A91A40000000 }, %struct.anon.1 { i32 571456, float 0x3FE2B54620000000 }, %struct.anon.1 { i32 571504, float 0x3FE2B54620000000 }, %struct.anon.1 { i32 571552, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 571600, float 0x3FE29EE2A0000000 }, %struct.anon.1 { i32 571648, float 0x3FE29EE2A0000000 }, %struct.anon.1 { i32 571696, float 0x3FE348A7E0000000 }, %struct.anon.1 { i32 571744, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 571792, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 571840, float 0x3FE29EE2A0000000 }, %struct.anon.1 { i32 571888, float 0x3FE278A4A0000000 }, %struct.anon.1 { i32 572264, float 0x3FE282A9C0000000 }, %struct.anon.1 { i32 572312, float 0x3FE278A4A0000000 }, %struct.anon.1 { i32 572360, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 572408, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 572456, float 0x3FE282A9C0000000 }, %struct.anon.1 { i32 572504, float 0x3FE23FCBE0000000 }, %struct.anon.1 { i32 573260, float 0x3FE30B2C20000000 }, %struct.anon.1 { i32 573308, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 573356, float 0x3FE277DE20000000 }, %struct.anon.1 { i32 573404, float 0x3FE277DE20000000 }, %struct.anon.1 { i32 573452, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 573500, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 573548, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 573596, float 0x3FE277DE20000000 }, %struct.anon.1 { i32 573644, float 0x3FE27EB480000000 }, %struct.anon.1 { i32 573692, float 0x3FE27EB480000000 }, %struct.anon.1 { i32 573740, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 573788, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 573836, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 573884, float 0x3FE27EB480000000 }, %struct.anon.1 { i32 573932, float 0x3FE28A3960000000 }, %struct.anon.1 { i32 573980, float 0x3FE28A3960000000 }, %struct.anon.1 { i32 574028, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 574076, float 0x3FE282A9C0000000 }, %struct.anon.1 { i32 574124, float 0x3FE282A9C0000000 }, %struct.anon.1 { i32 574172, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 574220, float 0x3FE23FCBE0000000 }, %struct.anon.1 { i32 574268, float 0x3FE23FCBE0000000 }, %struct.anon.1 { i32 574316, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 574364, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 574412, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 574460, float 0x3FE23FCBE0000000 }, %struct.anon.1 { i32 574508, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 574556, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 574604, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 574652, float 0x3FE12B4A40000000 }, %struct.anon.1 { i32 574792, float 0x3FE3F0C5C0000000 }, %struct.anon.1 { i32 574840, float 0x3FE30F1B40000000 }, %struct.anon.1 { i32 574888, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 574936, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 574984, float 0x3FE30F1B40000000 }, %struct.anon.1 { i32 575032, float 0x3FE1EBED00000000 }, %struct.anon.1 { i32 575080, float 0x3FE1EBED00000000 }, %struct.anon.1 { i32 575128, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 575176, float 0x3FE1819700000000 }, %struct.anon.1 { i32 575224, float 0x3FE1819700000000 }, %struct.anon.1 { i32 575272, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 575320, float 0x3FE1298980000000 }, %struct.anon.1 { i32 575368, float 0x3FE1298980000000 }, %struct.anon.1 { i32 575416, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 575464, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 575512, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 575560, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 575608, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 575656, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 575704, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 575752, float 0x3FE4F17E00000000 }, %struct.anon.1 { i32 575800, float 0x3FE4F17E00000000 }, %struct.anon.1 { i32 575848, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 575896, float 0x3FE4C8CC20000000 }, %struct.anon.1 { i32 575944, float 0x3FE4C8CC20000000 }, %struct.anon.1 { i32 575992, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 576040, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 576088, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 576136, float 0x3FE3390D60000000 }, %struct.anon.1 { i32 576184, float 0x3FE30B2C20000000 }, %struct.anon.1 { i32 576324, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 576372, float 0x3FE278A4A0000000 }, %struct.anon.1 { i32 576420, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 576468, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 576516, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 576564, float 0x3FE29A7AC0000000 }, %struct.anon.1 { i32 576612, float 0x3FE29A7AC0000000 }, %struct.anon.1 { i32 576660, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 576708, float 0x3FE4C0C200000000 }, %struct.anon.1 { i32 576756, float 0x3FE4C0C200000000 }, %struct.anon.1 { i32 576804, float 0x3FE31F2880000000 }, %struct.anon.1 { i32 576852, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 576900, float 0x3FE37D58A0000000 }, %struct.anon.1 { i32 576948, float 0x3FE4C8CC20000000 }, %struct.anon.1 { i32 576996, float 0x3FE4C0C200000000 }, %struct.anon.1 { i32 577044, float 0x3FE4C0C200000000 }, %struct.anon.1 { i32 577092, float 0x3FE5200000000000 }, %struct.anon.1 { i32 577140, float 0x3FE4C8CC20000000 }, %struct.anon.1 { i32 577188, float 0x3FE4C8CC20000000 }, %struct.anon.1 { i32 577236, float 0x3FE5200000000000 }, %struct.anon.1 { i32 577284, float 0x3FE4F17E00000000 }, %struct.anon.1 { i32 577332, float 0x3FE4F17E00000000 }, %struct.anon.1 { i32 577380, float 0x3FE5200000000000 }, %struct.anon.1 { i32 577428, float 0x3FE4728C00000000 }, %struct.anon.1 { i32 577476, float 0x3FE4728C00000000 }, %struct.anon.1 { i32 577524, float 0x3FE4F17E00000000 }, %struct.anon.1 { i32 577572, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 577620, float 0x3FE2995A20000000 }, %struct.anon.1 { i32 577668, float 0x3FE4728C00000000 }, %struct.anon.1 { i32 577716, float 0x3FE3F0C5C0000000 }, %struct.anon.1 { i32 580960, float 0x3FE12B4A40000000 }, %struct.anon.1 { i32 581008, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 581056, float 0x3FE12C1DC0000000 }, %struct.anon.1 { i32 581104, float 0x3FE12C1DC0000000 }, %struct.anon.1 { i32 581152, float 0x3FE21BC260000000 }, %struct.anon.1 { i32 581200, float 0x3FE29A7AC0000000 }, %struct.anon.1 { i32 581248, float 0x3FE29A7AC0000000 }, %struct.anon.1 { i32 581296, float 0x3FE184BEC0000000 }, %struct.anon.1 { i32 581344, float 0x3FE12C1DC0000000 }, %struct.anon.1 { i32 581392, float 0x3FE12C1DC0000000 }, %struct.anon.1 { i32 581440, float 0x3FE184BEC0000000 }, %struct.anon.1 { i32 581488, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581536, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581584, float 0x3FE184BEC0000000 }, %struct.anon.1 { i32 581632, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581680, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581728, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581776, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581824, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581872, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581920, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 581968, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582016, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582064, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582112, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582160, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582208, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582256, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582304, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 582352, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588136, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 588184, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 588232, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 588280, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 588328, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 588376, float 0x3FE12A7060000000 }, %struct.anon.1 { i32 588424, float 0x3FE12A7060000000 }, %struct.anon.1 { i32 588472, float 0x3FE21833E0000000 }, %struct.anon.1 { i32 588520, float 0x3FE1298980000000 }, %struct.anon.1 { i32 588568, float 0x3FE1298980000000 }, %struct.anon.1 { i32 588616, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588664, float 0x3FE12A7060000000 }, %struct.anon.1 { i32 588712, float 0x3FE12A7060000000 }, %struct.anon.1 { i32 588760, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588808, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588856, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588904, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 588952, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589000, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589048, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589096, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589144, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589192, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589240, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589288, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589336, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589384, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589432, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589480, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589528, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 589668, float 0x3FE1304CE0000000 }, %struct.anon.1 { i32 589716, float 0x3FE12A7060000000 }, %struct.anon.1 { i32 589764, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 589812, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 589860, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 589908, float 0x3FE1304CE0000000 }, %struct.anon.1 { i32 589956, float 0x3FE1304CE0000000 }, %struct.anon.1 { i32 590004, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 590052, float 0x3FE0A29A80000000 }, %struct.anon.1 { i32 590100, float 0x3FE0A29A80000000 }, %struct.anon.1 { i32 590148, float 0x3FE1304CE0000000 }, %struct.anon.1 { i32 590196, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 590244, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 590292, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 590340, float 0x3FE0A29A80000000 }, %struct.anon.1 { i32 590388, float 0x3FE0A29A80000000 }, %struct.anon.1 { i32 590436, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 590484, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 590532, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 590580, float 0x3FE0A00000000000 }, %struct.anon.1 { i32 590628, float 0x3FE12B4A40000000 }, %struct.anon.1 { i32 590676, float 0x3FE12B4A40000000 }, %struct.anon.1 { i32 590724, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 590772, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 590820, float 0x3FE13E7900000000 }, %struct.anon.1 { i32 590868, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 590916, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 590964, float 0x3FE1E5D060000000 }, %struct.anon.1 { i32 591012, float 0x3FE1D086C0000000 }, %struct.anon.1 { i32 591060, float 0x3FE2629B40000000 }, %struct.anon.1 { i32 598992, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599040, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599088, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599228, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599276, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599324, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599464, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599512, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599560, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599700, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599748, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599796, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 599936, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 599984, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 600032, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 600172, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 600220, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 600268, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 600408, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 600456, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 600504, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 600644, float 0x3FE1E59020000000 }, %struct.anon.1 { i32 600692, float 0x3FE3F379C0000000 }, %struct.anon.1 { i32 600740, float 0x3FE3F379C0000000 }], align 16, !dbg !296
@facialVerts = internal unnamed_addr constant [1131 x %struct.RefDeform] [%struct.RefDeform { i32 485176, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485272, float 0x3F7DE69AC0000000, float 0xC02E6C0820000000, float 0x3F6A7F72A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485412, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485460, float 0xBFE822D920000000, float 0xC02AEF2BA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485508, float 0xBFEBD46F40000000, float 0xC02AF132C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485648, float 0xBFE9A267E0000000, float 0xC02B4BC2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485696, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485744, float 0xBFE5373060000000, float 0xC02ABBEDE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485884, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485932, float 0x3FDDF37FA0000000, float 0xC029F35680000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 485980, float 0x3FDFF90540000000, float 0xC02A071CA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486120, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486168, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486216, float 0xBFEB7B5480000000, float 0xC02BD65800000000, float 0x3FB6E796A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486264, float 0xBFEB7B5480000000, float 0xC02BD65800000000, float 0x3FB6E796A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486312, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486360, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486500, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486548, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486596, float 0xBFADE6FF60000000, float 0xC02BFF3B40000000, float 0x3FB538F4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486644, float 0xBFADE6FF60000000, float 0xC02BFF3B40000000, float 0x3FB538F4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486692, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486740, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 486976, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487024, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487072, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487216, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487264, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487312, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487408, float 0x3F71E646E0000000, float 0xC02E9B90C0000000, float 0x3F2697C700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487548, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487596, float 0x3FB752B900000000, float 0xC02D13ED40000000, float 0x3F9B4EC900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487644, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487784, float 0x3FEC9845E0000000, float 0xC02C0B3520000000, float 0x3FAA6D74E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487832, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 487880, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488020, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488068, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488116, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488164, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488212, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488260, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488308, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488356, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488404, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488544, float 0xBFDCE4B020000000, float 0xC02A0C38C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488592, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488640, float 0xBFE370AC20000000, float 0xC02A77F8C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488780, float 0xBFE7DDBBA0000000, float 0xC02D3C78C0000000, float 0x3F97C3C260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488828, float 0xBFE97AF840000000, float 0xC02D0C4700000000, float 0x3F9BFD1D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 488876, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489016, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489064, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489112, float 0xBFEB2AC740000000, float 0xC02AB50700000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489160, float 0xBFEB2AC740000000, float 0xC02AB50700000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489208, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489256, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489304, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489352, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489400, float 0xBFE9A267E0000000, float 0xC02B4BC2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489448, float 0xBFE9A267E0000000, float 0xC02B4BC2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489496, float 0xBFEB102DE0000000, float 0xC02BB0C080000000, float 0x3FAF322700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489544, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489592, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489640, float 0xBFEB102DE0000000, float 0xC02BB0C080000000, float 0x3FAF322700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489688, float 0xBFEB8118E0000000, float 0xC02C3C3600000000, float 0x3FA7EC4960000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489828, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489876, float 0xBFF36D47E0000000, float 0xC02CF00BC0000000, float 0x3F9E88F140000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 489924, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490064, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490112, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490160, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490208, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490256, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490304, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490352, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490400, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490448, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490496, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490544, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490592, float 0xBFE97AF840000000, float 0xC02D0C4700000000, float 0x3F9BFD1D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490640, float 0xBFE97AF840000000, float 0xC02D0C4700000000, float 0x3F9BFD1D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490688, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490736, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490784, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490832, float 0xBFE97AF840000000, float 0xC02D0C4700000000, float 0x3F9BFD1D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490880, float 0xBFE925E780000000, float 0xC02D0EC2A0000000, float 0x3FA5C96020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490928, float 0xBFE925E780000000, float 0xC02D0EC2A0000000, float 0x3FA5C96020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 490976, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491024, float 0xBFE7A53FC0000000, float 0xC02D1CF940000000, float 0x3FA4CC51A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491164, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491212, float 0xBFE49F3820000000, float 0xC02B1D5120000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491260, float 0xBFDFA3F440000000, float 0xC02B5E26C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491400, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491448, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491496, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491544, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491592, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491640, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491688, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491736, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491784, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491832, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491880, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491928, float 0xBFF04203E0000000, float 0xC02B5AAA20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 491976, float 0xBFF04203E0000000, float 0xC02B5AAA20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492024, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492072, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492120, float 0xBFF1043A00000000, float 0xC02C02D0E0000000, float 0x3FAADCB6A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492168, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492216, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492264, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492312, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492360, float 0xBFE97605A0000000, float 0xC02B552A60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492500, float 0xBFEB037940000000, float 0xC02B0FEAE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492548, float 0xBFEB7B5480000000, float 0xC02BD65800000000, float 0x3FB6E796A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492596, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492644, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492692, float 0xBFEB037940000000, float 0xC02B0FEAE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492740, float 0xBFE96544E0000000, float 0xC02AFB8520000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492788, float 0xBFE96544E0000000, float 0xC02AFB8520000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492836, float 0xBFEB037940000000, float 0xC02B0FEAE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492884, float 0xBFE9D5D3E0000000, float 0xC02B3089A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492932, float 0xBFE9D5D3E0000000, float 0xC02B3089A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 492980, float 0xBFEB037940000000, float 0xC02B0FEAE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493028, float 0xBFEB7B5480000000, float 0xC02BD65800000000, float 0x3FB6E796A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493168, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493216, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493264, float 0x3FE846E2A0000000, float 0xC02D72D4E0000000, float 0x3F933399E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493404, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493452, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493500, float 0x3FE8EE7E40000000, float 0xC02B0A35A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493548, float 0x3FE8EE7E40000000, float 0xC02B0A35A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493596, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493644, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493692, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493740, float 0x3FE8EE7E40000000, float 0xC02B0A35A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493788, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493836, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493884, float 0x3FE8EE7E40000000, float 0xC02B0A35A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 493932, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494072, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494120, float 0xBFD6B7E0A0000000, float 0xC02BB0B3A0000000, float 0x3FB87A9B40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494168, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494216, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494264, float 0xBFD6B7E0A0000000, float 0xC02BB0B3A0000000, float 0x3FB87A9B40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494312, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494360, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494408, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494456, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494504, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494552, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494600, float 0xBFADE6FF60000000, float 0xC02BFF3B40000000, float 0x3FB538F4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494648, float 0xBFADE6FF60000000, float 0xC02BFF3B40000000, float 0x3FB538F4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494696, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494744, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494792, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494840, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 494888, float 0xBFDFA3F440000000, float 0xC02B5E26C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495028, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495076, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495124, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495264, float 0xBFDED64D60000000, float 0xC02BD82920000000, float 0x3FB6D449C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495312, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495360, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495408, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495456, float 0xBFDED64D60000000, float 0xC02BD82920000000, float 0x3FB6D449C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495504, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495644, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495692, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495740, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495788, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495836, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495884, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495932, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 495980, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496028, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496168, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496216, float 0xBFF04203E0000000, float 0xC02B5AAA20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496264, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496312, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496360, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496408, float 0xBFEF3964A0000000, float 0xC02BC64D80000000, float 0x3FB7929380000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496548, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496596, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496644, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496784, float 0x3FB752B900000000, float 0xC02D13ED40000000, float 0x3F9B4EC900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496832, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496880, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496928, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 496976, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497024, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497072, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497120, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497168, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497216, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497264, float 0xBFEC365640000000, float 0xC02C3F5D60000000, float 0x3FA7C387E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497312, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497360, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497408, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497456, float 0xBFEC365640000000, float 0xC02C3F5D60000000, float 0x3FA7C387E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497504, float 0xBFEC365640000000, float 0xC02C3F5D60000000, float 0x3FA7C387E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497552, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497600, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497648, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497696, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497744, float 0xBFEC365640000000, float 0xC02C3F5D60000000, float 0x3FA7C387E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497792, float 0xBFEC365640000000, float 0xC02C3F5D60000000, float 0x3FA7C387E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497840, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 497888, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498028, float 0x3FEC9845E0000000, float 0xC02C0B3520000000, float 0x3FAA6D74E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498076, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498124, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498172, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498220, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498268, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498316, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498364, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498412, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498460, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498508, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498556, float 0x3FE6B04020000000, float 0xC02AB29740000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498604, float 0x3FE6B04020000000, float 0xC02AB29740000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498652, float 0x3FE414CAA0000000, float 0xC02B532B60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498700, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498748, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498796, float 0x3FEB668E20000000, float 0xC02A9F3E00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498844, float 0x3FE6B04020000000, float 0xC02AB29740000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498892, float 0x3FE6B04020000000, float 0xC02AB29740000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498940, float 0x3FEB668E20000000, float 0xC02A9F3E00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 498988, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499036, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499084, float 0x3FE6B04020000000, float 0xC02AB29740000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499132, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499272, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499320, float 0x3FEC9845E0000000, float 0xC02C0B3520000000, float 0x3FAA6D74E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499368, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499416, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499464, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499512, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499560, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499608, float 0x3FE846E2A0000000, float 0xC02D72D4E0000000, float 0x3F933399E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499656, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499704, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499752, float 0x3FE846E2A0000000, float 0xC02D72D4E0000000, float 0x3F933399E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499800, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499940, float 0xBFD9874840000000, float 0xC02C77B9E0000000, float 0x3FB0724740000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 499988, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500036, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500176, float 0x3FF1060560000000, float 0xC02C0EE8E0000000, float 0x3FB495DFE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500224, float 0x3FEBF2E060000000, float 0xC02BA1DBA0000000, float 0x3FB91B3560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500272, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500320, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500368, float 0x3FEBF2E060000000, float 0xC02BA1DBA0000000, float 0x3FB91B3560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500416, float 0x3FEA8E1F60000000, float 0xC02B42B540000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500556, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500604, float 0xBFCFBC5DE0000000, float 0xC029E03D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500652, float 0xBFD1768DE0000000, float 0xC029CF17E0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500700, float 0xBFD1768DE0000000, float 0xC029CF17E0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500748, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500796, float 0xBFDCE4B020000000, float 0xC02A0C38C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500936, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 500984, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501032, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501080, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501128, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501176, float 0x3FEC9845E0000000, float 0xC02C0B3520000000, float 0x3FAA6D74E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501224, float 0x3FEC9845E0000000, float 0xC02C0B3520000000, float 0x3FAA6D74E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501272, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501320, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501368, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501416, float 0x3FE9582DA0000000, float 0xC02C912EC0000000, float 0x3FA3B8EEC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501464, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501512, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501560, float 0x3FF2515E00000000, float 0xC02C275A40000000, float 0x3FA8FB6700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501608, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501656, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501704, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501752, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501800, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501848, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501896, float 0x3FF36670E0000000, float 0xC02CE09960000000, float 0x3F9FF308C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501944, float 0x3FF36670E0000000, float 0xC02CE09960000000, float 0x3F9FF308C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 501992, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502040, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502088, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502136, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502184, float 0x3FE8872F20000000, float 0xC02E545240000000, float 0x3F6AC1B260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502232, float 0x3FE8872F20000000, float 0xC02E545240000000, float 0x3F6AC1B260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502280, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502328, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502376, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502424, float 0x3FE8872F20000000, float 0xC02E545240000000, float 0x3F6AC1B260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502472, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502612, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502660, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502708, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502756, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502804, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502852, float 0xBFB27913E0000000, float 0xC02ABA7D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502900, float 0xBFB27913E0000000, float 0xC02ABA7D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502948, float 0x3FDB177EA0000000, float 0xC02AA732C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 502996, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503044, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503092, float 0xBFB27913E0000000, float 0xC02ABA7D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503140, float 0xBFCDE81460000000, float 0xC02B5FFD40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503188, float 0xBFCDE81460000000, float 0xC02B5FFD40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503236, float 0xBFB27913E0000000, float 0xC02ABA7D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503284, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503332, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503380, float 0xBFB27913E0000000, float 0xC02ABA7D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503428, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503568, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503616, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503664, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503712, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503760, float 0x3FDD5F2440000000, float 0xC02CC68B20000000, float 0x3FAAF73C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503808, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503856, float 0x3FD03BAB80000000, float 0xC02D3ECD20000000, float 0x3FA27D3980000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503904, float 0x3FDD5F2440000000, float 0xC02CC68B20000000, float 0x3FAAF73C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 503952, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504000, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504048, float 0x3FDD5F2440000000, float 0xC02CC68B20000000, float 0x3FAAF73C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504096, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504144, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504192, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504240, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504380, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504428, float 0x3FED459B80000000, float 0xC02D0C51A0000000, float 0x3F9BFC2D80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504476, float 0x3FF0F647C0000000, float 0xC02C7BB420000000, float 0x3FA4C431E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504524, float 0x3FF0F647C0000000, float 0xC02C7BB420000000, float 0x3FA4C431E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504572, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504620, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504668, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504716, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504764, float 0x3FF36670E0000000, float 0xC02CE09960000000, float 0x3F9FF308C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504812, float 0x3FF36670E0000000, float 0xC02CE09960000000, float 0x3F9FF308C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504860, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504908, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 504956, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505004, float 0x3FF36670E0000000, float 0xC02CE09960000000, float 0x3F9FF308C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505052, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505100, float 0x3FF3563BA0000000, float 0xC02CCC7640000000, float 0x3FA0E856E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505148, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505196, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505244, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505292, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505340, float 0x3FF2B6AA40000000, float 0xC02B6E7BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505388, float 0x3FF2B6AA40000000, float 0xC02B6E7BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505436, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505484, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505532, float 0x3FF3E938E0000000, float 0xC02C091680000000, float 0x3FAA8984E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505580, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505628, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505676, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505724, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505772, float 0x3FF1060560000000, float 0xC02C0EE8E0000000, float 0x3FB495DFE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505820, float 0x3FF1060560000000, float 0xC02C0EE8E0000000, float 0x3FB495DFE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505868, float 0x3FF25A8480000000, float 0xC02C4E8540000000, float 0x3FA70091C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 505916, float 0x3FF0F647C0000000, float 0xC02C7BB420000000, float 0x3FA4C431E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506056, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506104, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506152, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506200, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506248, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506296, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506344, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506392, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506440, float 0x3FEAB671A0000000, float 0xC02B760BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506488, float 0x3FEAB671A0000000, float 0xC02B760BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506536, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506584, float 0x3FE83CD560000000, float 0xC02ACA8D60000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506632, float 0x3FE83CD560000000, float 0xC02ACA8D60000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506680, float 0x3FEAB671A0000000, float 0xC02B760BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506728, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506868, float 0x3FE9A16C60000000, float 0xC02CD0B760000000, float 0x3FAA3891C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506916, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 506964, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507012, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507060, float 0x3FE9A16C60000000, float 0xC02CD0B760000000, float 0x3FAA3891C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507108, float 0x3FEB388440000000, float 0xC02CB17420000000, float 0x3FAC865CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507156, float 0x3FEB388440000000, float 0xC02CB17420000000, float 0x3FAC865CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507204, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507252, float 0x3FEC51DEC0000000, float 0xC02C864460000000, float 0x3FA4405C20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507300, float 0x3FEC51DEC0000000, float 0xC02C864460000000, float 0x3FA4405C20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507348, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507396, float 0x3FEAB671A0000000, float 0xC02B760BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507444, float 0x3FEAB671A0000000, float 0xC02B760BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507492, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507540, float 0x3FEC51DEC0000000, float 0xC02C864460000000, float 0x3FA4405C20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507588, float 0x3FEC51DEC0000000, float 0xC02C864460000000, float 0x3FA4405C20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507636, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507684, float 0x3FF225A8A0000000, float 0xC02C8EF320000000, float 0x3FA3D49000000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507732, float 0x3FF225A8A0000000, float 0xC02C8EF320000000, float 0x3FA3D49000000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507780, float 0x3FEC51DEC0000000, float 0xC02C864460000000, float 0x3FA4405C20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507828, float 0x3FED459B80000000, float 0xC02D0C51A0000000, float 0x3F9BFC2D80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507876, float 0x3FED459B80000000, float 0xC02D0C51A0000000, float 0x3F9BFC2D80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507924, float 0x3FF225A8A0000000, float 0xC02C8EF320000000, float 0x3FA3D49000000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 507972, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508020, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508068, float 0x3FF225A8A0000000, float 0xC02C8EF320000000, float 0x3FA3D49000000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508116, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508164, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508212, float 0x3FF225A8A0000000, float 0xC02C8EF320000000, float 0x3FA3D49000000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508260, float 0x3FF1CBC460000000, float 0xC02BE86EC0000000, float 0x3FB62824A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508400, float 0xBFEB05D940000000, float 0xC02E1B4780000000, float 0x3F7B0594E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508448, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508496, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508544, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508592, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508640, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508688, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508736, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508784, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508832, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508880, float 0xBFD60068C0000000, float 0xC02E85DB80000000, float 0x3F57A15180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508928, float 0x3F7DE69AC0000000, float 0xC02E6C0820000000, float 0x3F6A7F72A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 508976, float 0x3F7DE69AC0000000, float 0xC02E6C0820000000, float 0x3F6A7F72A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509024, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509072, float 0x3FBA8522E0000000, float 0xC02E10B3A0000000, float 0x3F875C6AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509212, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509260, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509308, float 0x3FE4EA5720000000, float 0xC02C52C900000000, float 0x3FB1E16CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509356, float 0x3FE4EA5720000000, float 0xC02C52C900000000, float 0x3FB1E16CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509404, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509452, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509500, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509548, float 0x3FE4EA5720000000, float 0xC02C52C900000000, float 0x3FB1E16CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509596, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509644, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509692, float 0x3FE4EA5720000000, float 0xC02C52C900000000, float 0x3FB1E16CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509740, float 0x3FE3EA9800000000, float 0xC02BBB8A40000000, float 0x3FB805ED40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509788, float 0x3FE3EA9800000000, float 0xC02BBB8A40000000, float 0x3FB805ED40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509836, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509884, float 0x3FE16B8740000000, float 0xC02B7FF1A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509932, float 0x3FE16B8740000000, float 0xC02B7FF1A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 509980, float 0x3FE3EA9800000000, float 0xC02BBB8A40000000, float 0x3FB805ED40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510028, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510076, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510124, float 0x3FE3EA9800000000, float 0xC02BBB8A40000000, float 0x3FB805ED40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510172, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510220, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510268, float 0x3FE3EA9800000000, float 0xC02BBB8A40000000, float 0x3FB805ED40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510316, float 0x3FE4EA5720000000, float 0xC02C52C900000000, float 0x3FB1E16CE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510456, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510504, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510552, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510600, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510648, float 0xBFEC49ABC0000000, float 0xC02CFA18C0000000, float 0x3FA73E0B20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510696, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510744, float 0xBFE4D785E0000000, float 0xC02D9A9920000000, float 0x3F9920ACE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510792, float 0xBFEC49ABC0000000, float 0xC02CFA18C0000000, float 0x3FA73E0B20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510840, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510888, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510936, float 0xBFEC49ABC0000000, float 0xC02CFA18C0000000, float 0x3FA73E0B20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 510984, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511032, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511080, float 0xBFF06DB0E0000000, float 0xC02D0C9B00000000, float 0x3F9BF5A080000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511128, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511176, float 0xBFF15D1600000000, float 0xC02BCB4A00000000, float 0x3FB75D4C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511224, float 0xBFEF3964A0000000, float 0xC02BC64D80000000, float 0x3FB7929380000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511272, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511320, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511368, float 0xBFEF3964A0000000, float 0xC02BC64D80000000, float 0x3FB7929380000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511416, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511464, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511512, float 0xBFEF3964A0000000, float 0xC02BC64D80000000, float 0x3FB7929380000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511560, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511608, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511656, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511704, float 0xBFE835B700000000, float 0xC02AC00BC0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511844, float 0x3F67B74140000000, float 0xC02B5B5200000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511892, float 0x3FC833B520000000, float 0xC02B8CEB00000000, float 0x3FB9FF5CC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511940, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 511988, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512036, float 0x3FC833B520000000, float 0xC02B8CEB00000000, float 0x3FB9FF5CC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512084, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512132, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512180, float 0x3FC833B520000000, float 0xC02B8CEB00000000, float 0x3FB9FF5CC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512228, float 0x3F67B74140000000, float 0xC02B5B5200000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512276, float 0x3F67B74140000000, float 0xC02B5B5200000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512324, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512372, float 0xBFD26CEBA0000000, float 0xC02B545240000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512420, float 0xBFD26CEBA0000000, float 0xC02B545240000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512468, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512516, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512564, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512612, float 0xBFD26CEBA0000000, float 0xC02B545240000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512660, float 0x3F67B74140000000, float 0xC02B5B5200000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512800, float 0xBFDC3D5320000000, float 0xC02B886820000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512848, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512896, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512944, float 0xBFD40F8820000000, float 0xC02BC35940000000, float 0x3FB7B23020000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 512992, float 0xBFDFA3F440000000, float 0xC02B5E26C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513040, float 0xBFDC3D5320000000, float 0xC02B886820000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513088, float 0xBFDC3D5320000000, float 0xC02B886820000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513136, float 0xBFDFA3F440000000, float 0xC02B5E26C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513184, float 0xBFE49F3820000000, float 0xC02B1D5120000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513232, float 0xBFE49F3820000000, float 0xC02B1D5120000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513280, float 0xBFDC3D5320000000, float 0xC02B886820000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513328, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513376, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513424, float 0xBFDC3D5320000000, float 0xC02B886820000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513472, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513520, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513568, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513616, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513664, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513712, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513760, float 0xBFCEE43240000000, float 0xC02D37B360000000, float 0x3FA2F7F780000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513808, float 0xBFCEE43240000000, float 0xC02D37B360000000, float 0x3FA2F7F780000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513856, float 0x3FB1F6BA00000000, float 0xC02D2A5500000000, float 0x3FA3E0FE40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513904, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 513952, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514000, float 0x3FB1F6BA00000000, float 0xC02D2A5500000000, float 0x3FA3E0FE40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514048, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514096, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514144, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514192, float 0x3F67B74140000000, float 0xC02B5B5200000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514332, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514380, float 0x3FA76BC1E0000000, float 0xC029B2DA00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514428, float 0xBFBA202520000000, float 0xC029BE4B80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514476, float 0xBFBA202520000000, float 0xC029BE4B80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514524, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514572, float 0xBFCFBC5DE0000000, float 0xC029E03D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514712, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514760, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514808, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514856, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514904, float 0x3FF03E8CC0000000, float 0xC02B61C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 514952, float 0x3FEB668E20000000, float 0xC02A9F3E00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515000, float 0x3FEB668E20000000, float 0xC02A9F3E00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515048, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515096, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515144, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515192, float 0x3FEB668E20000000, float 0xC02A9F3E00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515240, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515288, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515336, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515384, float 0x3FDDF37FA0000000, float 0xC029F35680000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515432, float 0x3FDDF37FA0000000, float 0xC029F35680000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515480, float 0x3FD6457C00000000, float 0xC029CEBC20000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515528, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515576, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515624, float 0x3FD6457C00000000, float 0xC029CEBC20000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515672, float 0x3FD4BD8BC0000000, float 0xC029DFF2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515720, float 0x3FD4BD8BC0000000, float 0xC029DFF2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515768, float 0x3FD618B0C0000000, float 0xC029C8A5A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515816, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515864, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515912, float 0x3FD4BD8BC0000000, float 0xC029DFF2C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 515960, float 0x3FC7578A20000000, float 0xC029BF80C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516008, float 0x3FC7578A20000000, float 0xC029BF80C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516056, float 0x3FA76BC1E0000000, float 0xC029B2DA00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516104, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516244, float 0x3FE29A0D00000000, float 0xC02A24CAC0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516292, float 0x3FE87631C0000000, float 0xC02ABB1DA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516340, float 0x3FE9729B00000000, float 0xC02ACEDE60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516388, float 0x3FE9729B00000000, float 0xC02ACEDE60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516436, float 0x3FDFF90540000000, float 0xC02A071CA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516484, float 0x3FE29A0D00000000, float 0xC02A24CAC0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516532, float 0x3FE29A0D00000000, float 0xC02A24CAC0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516580, float 0x3FDFF90540000000, float 0xC02A071CA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516628, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516676, float 0x3FE06CB720000000, float 0xC029E43960000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516724, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516772, float 0x3FE29A0D00000000, float 0xC02A24CAC0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516820, float 0x3FE29A0D00000000, float 0xC02A24CAC0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516868, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516916, float 0x3FE87631C0000000, float 0xC02ABB1DA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 516964, float 0x3FE87631C0000000, float 0xC02ABB1DA0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517012, float 0x3FEA8E1F60000000, float 0xC02B42B540000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517060, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517108, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517156, float 0x3FEA8E1F60000000, float 0xC02B42B540000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517204, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517252, float 0x3FF0C5EC40000000, float 0xC02B618400000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517300, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517348, float 0x3FF2B6AA40000000, float 0xC02B6E7BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517396, float 0x3FF2B6AA40000000, float 0xC02B6E7BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517444, float 0x3FEC087020000000, float 0xC02AB58A40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517492, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517540, float 0x3FF1B708A0000000, float 0xC02B1DB200000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517588, float 0x3FF2B6AA40000000, float 0xC02B6E7BE0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517636, float 0x3FF3B08760000000, float 0xC02BFAE3E0000000, float 0x3FAB462D20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517824, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517872, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 517920, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518016, float 0x3FDAB7AA00000000, float 0xC02E8F5AE0000000, float 0x3F425ACB60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518064, float 0x3FDAB7AA00000000, float 0xC02E8F5AE0000000, float 0x3F425ACB60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518112, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518160, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518208, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518256, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518304, float 0x3FE02500E0000000, float 0xC02E2335E0000000, float 0x3F839D77C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518352, float 0x3FE02500E0000000, float 0xC02E2335E0000000, float 0x3F839D77C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518400, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518448, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518588, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518636, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518684, float 0x3FE846E2A0000000, float 0xC02D72D4E0000000, float 0x3F933399E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518732, float 0x3FE846E2A0000000, float 0xC02D72D4E0000000, float 0x3F933399E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518780, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518828, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518876, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518924, float 0x3FF04EA060000000, float 0xC02D5100C0000000, float 0x3F9603D6C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 518972, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519020, float 0x3FF02CBFA0000000, float 0xC02DDF2280000000, float 0x3F85B68DC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519068, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519116, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519164, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519212, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519260, float 0x3FE2EBDF40000000, float 0xC02E831E20000000, float 0x3F50DEF560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519308, float 0x3FE2EBDF40000000, float 0xC02E831E20000000, float 0x3F50DEF560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519356, float 0x3FE76733E0000000, float 0xC02E89CA20000000, float 0x3F49162680000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519500, float 0x3FE2EBDF40000000, float 0xC02E831E20000000, float 0x3F50DEF560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519548, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519596, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519644, float 0x3FE2EBDF40000000, float 0xC02E831E20000000, float 0x3F50DEF560000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519692, float 0x3FEA260B20000000, float 0xC02E1ECE80000000, float 0x3F7A1E2BE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519832, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519880, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519928, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 519976, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520024, float 0xBFD6B7E0A0000000, float 0xC02BB0B3A0000000, float 0x3FB87A9B40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520072, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520120, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520168, float 0xBFD6B7E0A0000000, float 0xC02BB0B3A0000000, float 0x3FB87A9B40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520216, float 0xBFDED64D60000000, float 0xC02BD82920000000, float 0x3FB6D449C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520264, float 0xBFDED64D60000000, float 0xC02BD82920000000, float 0x3FB6D449C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520312, float 0xBFD6B7E0A0000000, float 0xC02BB0B3A0000000, float 0x3FB87A9B40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520360, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520408, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520456, float 0xBFDED64D60000000, float 0xC02BD82920000000, float 0x3FB6D449C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520504, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520552, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520600, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520648, float 0xBFE751BB20000000, float 0xC02B08F080000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520788, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520836, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520884, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520932, float 0xBFF03638E0000000, float 0xC02C4B3280000000, float 0x3FB22DB4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 520980, float 0xBFEC49ABC0000000, float 0xC02CFA18C0000000, float 0x3FA73E0B20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521028, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521076, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521124, float 0xBFEC49ABC0000000, float 0xC02CFA18C0000000, float 0x3FA73E0B20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521172, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521220, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521268, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521316, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521364, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521412, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521460, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521508, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521556, float 0xBFE38A7E60000000, float 0xC02CFCD480000000, float 0x3FA70C6BC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521604, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521652, float 0xBFD4B317E0000000, float 0xC02DF41F00000000, float 0x3F8D6CB280000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521700, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521748, float 0x3FBA8522E0000000, float 0xC02E10B3A0000000, float 0x3F875C6AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521796, float 0x3FBA8522E0000000, float 0xC02E10B3A0000000, float 0x3F875C6AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521844, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521892, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521940, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 521988, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522036, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522084, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522132, float 0xBFCD3BE200000000, float 0xC02D295FC0000000, float 0x3FA3F1C7A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522180, float 0xBFD8AD9AE0000000, float 0xC02C5685E0000000, float 0x3FB1BBF4A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522320, float 0xBFE97605A0000000, float 0xC02B552A60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522368, float 0xBFE822D920000000, float 0xC02AEF2BA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522416, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522464, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522512, float 0xBFE822D920000000, float 0xC02AEF2BA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522560, float 0xBFEBD46F40000000, float 0xC02AF132C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522608, float 0xBFEBD46F40000000, float 0xC02AF132C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522656, float 0xBFECB70460000000, float 0xC02B1BF460000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522704, float 0xBFF04203E0000000, float 0xC02B5AAA20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522752, float 0xBFF04203E0000000, float 0xC02B5AAA20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522800, float 0xBFEBD46F40000000, float 0xC02AF132C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522848, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522896, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522944, float 0xBFEBD46F40000000, float 0xC02AF132C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 522992, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523040, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523088, float 0xBFEDF32DE0000000, float 0xC02B313D40000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523136, float 0xBFE835B700000000, float 0xC02AC00BC0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523184, float 0xBFE835B700000000, float 0xC02AC00BC0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523232, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523280, float 0xBFE9A46160000000, float 0xC02B62BAA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523328, float 0xBFE9A46160000000, float 0xC02B62BAA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523376, float 0xBFE835B700000000, float 0xC02AC00BC0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523424, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523472, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523520, float 0xBFE9A46160000000, float 0xC02B62BAA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523568, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523616, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523664, float 0xBFEC357C20000000, float 0xC02B84F220000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523712, float 0xBFEAB24620000000, float 0xC02C5620E0000000, float 0x3FB1BFE860000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523852, float 0xBFD9874840000000, float 0xC02C77B9E0000000, float 0x3FB0724740000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523900, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523948, float 0xBFCEE43240000000, float 0xC02D37B360000000, float 0x3FA2F7F780000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 523996, float 0xBFCEE43240000000, float 0xC02D37B360000000, float 0x3FA2F7F780000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524044, float 0xBFD9874840000000, float 0xC02C77B9E0000000, float 0x3FB0724740000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524092, float 0xBFE1EA9600000000, float 0xC02D27C580000000, float 0x3FA40DE700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524140, float 0xBFE1EA9600000000, float 0xC02D27C580000000, float 0x3FA40DE700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524188, float 0xBFD9874840000000, float 0xC02C77B9E0000000, float 0x3FB0724740000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524236, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524284, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524332, float 0xBFE1EA9600000000, float 0xC02D27C580000000, float 0x3FA40DE700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524380, float 0xBFE7A53FC0000000, float 0xC02D1CF940000000, float 0x3FA4CC51A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524428, float 0xBFE7A53FC0000000, float 0xC02D1CF940000000, float 0x3FA4CC51A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524476, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524524, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524572, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524620, float 0xBFEE645A20000000, float 0xC02C6D7880000000, float 0x3FA57709E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524668, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524716, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524764, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524812, float 0xBFE9A46160000000, float 0xC02B62BAA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524860, float 0xBFE9A46160000000, float 0xC02B62BAA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524908, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 524956, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525004, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525052, float 0xBFEADCC420000000, float 0xC02B401CE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525100, float 0xBFE822D920000000, float 0xC02AEF2BA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525148, float 0xBFE822D920000000, float 0xC02AEF2BA0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525196, float 0xBFED2836E0000000, float 0xC02BA54F20000000, float 0x3FAFCFD760000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525244, float 0xBFE97605A0000000, float 0xC02B552A60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525384, float 0xBFE9D5D3E0000000, float 0xC02B3089A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525432, float 0xBFEB7B5480000000, float 0xC02BD65800000000, float 0x3FB6E796A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525480, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525528, float 0xBFE801CF60000000, float 0xC02C070F60000000, float 0x3FB4E76120000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525576, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525624, float 0xBFE9D5D3E0000000, float 0xC02B3089A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525672, float 0xBFE9D5D3E0000000, float 0xC02B3089A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525720, float 0xBFE96544E0000000, float 0xC02AFB8520000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525768, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525816, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525864, float 0xBFE96544E0000000, float 0xC02AFB8520000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525912, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 525960, float 0xBFE63D5100000000, float 0xC02B9FE460000000, float 0x3FB9308C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526008, float 0xBFE751BB20000000, float 0xC02B08F080000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526056, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526104, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526152, float 0xBFE751BB20000000, float 0xC02B08F080000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526200, float 0xBFE1107740000000, float 0xC02B670380000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526248, float 0xBFE1107740000000, float 0xC02B670380000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526296, float 0xBFE751BB20000000, float 0xC02B08F080000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526344, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526392, float 0xBFE37CCE20000000, float 0xC02B4A57A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526440, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526488, float 0xBFE1107740000000, float 0xC02B670380000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526536, float 0xBFE1107740000000, float 0xC02B670380000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526584, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526632, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526680, float 0xBFE40B34E0000000, float 0xC02BABC680000000, float 0x3FB8AFCC80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526728, float 0xBFCF914F40000000, float 0xC02BEE6980000000, float 0x3FB5E92DA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526776, float 0xBFD9874840000000, float 0xC02C77B9E0000000, float 0x3FB0724740000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526916, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 526964, float 0x3FE2AE35E0000000, float 0xC02D08DF80000000, float 0x3FA632FD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527012, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527060, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527108, float 0x3FE2AE35E0000000, float 0xC02D08DF80000000, float 0x3FA632FD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527156, float 0x3FE9A16C60000000, float 0xC02CD0B760000000, float 0x3FAA3891C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527296, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527344, float 0xBFDFA3F440000000, float 0xC02B5E26C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527392, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527440, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527488, float 0xBFD0D43060000000, float 0xC02B665020000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527536, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527584, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527632, float 0xBFB175F2C0000000, float 0xC02BABDA40000000, float 0x3FB8AEF6E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527680, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527728, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527776, float 0x3FB7756420000000, float 0xC02C127280000000, float 0x3FB4713C40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527824, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527872, float 0x3FA0895D00000000, float 0xC02BD0B8A0000000, float 0x3FB7236320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527920, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 527968, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528016, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528064, float 0x3FD0E7A740000000, float 0xC02C854F20000000, float 0x3FAFDA2920000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528112, float 0x3FDD5F2440000000, float 0xC02CC68B20000000, float 0x3FAAF73C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528160, float 0x3FDD5F2440000000, float 0xC02CC68B20000000, float 0x3FAAF73C60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528208, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528256, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528304, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528352, float 0x3FE2F5C480000000, float 0xC02C960160000000, float 0x3FAE9573C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528400, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528448, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528496, float 0x3FDA71A3A0000000, float 0xC02BF57A80000000, float 0x3FB59EFD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528544, float 0x3FB1F6BA00000000, float 0xC02D2A5500000000, float 0x3FA3E0FE40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528592, float 0x3FB1F6BA00000000, float 0xC02D2A5500000000, float 0x3FA3E0FE40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528640, float 0x3FE2AE35E0000000, float 0xC02D08DF80000000, float 0x3FA632FD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528688, float 0x3FE213BA00000000, float 0xC02C8DE520000000, float 0x3FAF32CD20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528828, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528876, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528924, float 0x3FBA8522E0000000, float 0xC02E10B3A0000000, float 0x3F875C6AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 528972, float 0x3FBA8522E0000000, float 0xC02E10B3A0000000, float 0x3F875C6AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529020, float 0x3F7DE69AC0000000, float 0xC02E6C0820000000, float 0x3F6A7F72A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529068, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529116, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529164, float 0x3F7DE69AC0000000, float 0xC02E6C0820000000, float 0x3F6A7F72A0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529308, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529356, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529404, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529928, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 529976, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530024, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530072, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530120, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530264, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530312, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530360, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530456, float 0x3FDAB7AA00000000, float 0xC02E8F5AE0000000, float 0x3F425ACB60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530504, float 0x3FDAB7AA00000000, float 0xC02E8F5AE0000000, float 0x3F425ACB60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530552, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530600, float 0x3FD47D3D40000000, float 0xC02E631640000000, float 0x3F647C63C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530648, float 0x3FD47D3D40000000, float 0xC02E631640000000, float 0x3F647C63C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530696, float 0x3FDAB7AA00000000, float 0xC02E8F5AE0000000, float 0x3F425ACB60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530744, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530792, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530840, float 0x3FD47D3D40000000, float 0xC02E631640000000, float 0x3F647C63C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530888, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530936, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 530984, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531032, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531080, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531128, float 0x3FDA2B2BE0000000, float 0xC02E250F00000000, float 0x3F833FE1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531176, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531224, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531272, float 0x3FCAD26FA0000000, float 0xC02DA80200000000, float 0x3F977D27E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531320, float 0x3FCBF11700000000, float 0xC02E6F28E0000000, float 0x3F68956800000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531460, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531508, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531556, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531604, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531652, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531700, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531748, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531796, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531844, float 0xBFCDE81460000000, float 0xC02B5FFD40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531892, float 0xBFCDE81460000000, float 0xC02B5FFD40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531940, float 0xBFE5EFB4A0000000, float 0xC02B73F660000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 531988, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532036, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532084, float 0xBFCDE81460000000, float 0xC02B5FFD40000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532132, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532180, float 0x3FCC3F24C0000000, float 0xC02B576C60000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532228, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532276, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532324, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532372, float 0xBFD0727DC0000000, float 0xC02C0D5640000000, float 0x3FAA514900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532420, float 0x3FB752B900000000, float 0xC02D13ED40000000, float 0x3F9B4EC900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532468, float 0x3FB752B900000000, float 0xC02D13ED40000000, float 0x3F9B4EC900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532516, float 0x3FD7AB8200000000, float 0xC02BF60D40000000, float 0x3FAB86BD00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532564, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532612, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532660, float 0x3FB752B900000000, float 0xC02D13ED40000000, float 0x3F9B4EC900000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532708, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532756, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532804, float 0x3FDD211CA0000000, float 0xC02D6273E0000000, float 0x3F948D7CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532852, float 0x3FE38F7320000000, float 0xC02E2A5E20000000, float 0x3F7734DD40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 532992, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533040, float 0xBFCFBC5DE0000000, float 0xC029E03D80000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533088, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533136, float 0x3F93EC02E0000000, float 0xC0299BD7C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533184, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533232, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533280, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533328, float 0xBFE3945F80000000, float 0xC02AC1C420000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533376, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533424, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533472, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533520, float 0xBFDF7BE960000000, float 0xC029F8F9A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533568, float 0xBFDF7BE960000000, float 0xC029F8F9A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533616, float 0xBFD0F21B20000000, float 0xC029C906A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533664, float 0xBFDCE4B020000000, float 0xC02A0C38C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533712, float 0xBFDCE4B020000000, float 0xC02A0C38C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533760, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533808, float 0xBFDF7BE960000000, float 0xC029F8F9A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533856, float 0xBFDF7BE960000000, float 0xC029F8F9A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533904, float 0xBFE86BFA60000000, float 0xC02AC09C00000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 533952, float 0xBFEB2AC740000000, float 0xC02AB50700000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534000, float 0xBFEB2AC740000000, float 0xC02AB50700000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534048, float 0xBFDF7BE960000000, float 0xC029F8F9A0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534096, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534144, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534192, float 0xBFEB2AC740000000, float 0xC02AB50700000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534240, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534288, float 0xBFF352B4E0000000, float 0xC02BA03980000000, float 0x3FB00B1180000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534336, float 0xBFE9E3F340000000, float 0xC02AAF5180000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534384, float 0xBFF14DD400000000, float 0xC02B88B020000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534524, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534572, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534620, float 0x3FE9393680000000, float 0xC02B896920000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534668, float 0x3FE9393680000000, float 0xC02B896920000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534716, float 0x3FE3A90EE0000000, float 0xC02B3D7720000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534764, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534812, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534860, float 0x3FE3A90EE0000000, float 0xC02B3D7720000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534908, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 534956, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535004, float 0x3FE3A90EE0000000, float 0xC02B3D7720000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535052, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535100, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535148, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535196, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535244, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535292, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535340, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535388, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535436, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535484, float 0x3FE885E3C0000000, float 0xC02B2F91C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535532, float 0x3FE885E3C0000000, float 0xC02B2F91C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535580, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535628, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535676, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535724, float 0x3FE9393680000000, float 0xC02B896920000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535772, float 0x3FE885E3C0000000, float 0xC02B2F91C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535820, float 0x3FE885E3C0000000, float 0xC02B2F91C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535868, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535916, float 0x3FE9393680000000, float 0xC02B896920000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 535964, float 0x3FE9393680000000, float 0xC02B896920000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536012, float 0x3FEBAC01E0000000, float 0xC02B7EB440000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536060, float 0x3FE3A90EE0000000, float 0xC02B3D7720000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536200, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536248, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536296, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536344, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536392, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536440, float 0x3FE2BCEE80000000, float 0xC02B5CAE80000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536488, float 0x3FE2BCEE80000000, float 0xC02B5CAE80000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536536, float 0x3FE8E0A200000000, float 0xC02B86A7C0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536584, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536632, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536680, float 0x3FE5515240000000, float 0xC02BB732C0000000, float 0x3FB8349AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536728, float 0x3FE2BCEE80000000, float 0xC02B5CAE80000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536776, float 0x3FE2BCEE80000000, float 0xC02B5CAE80000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536824, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536872, float 0x3FE5515240000000, float 0xC02BB732C0000000, float 0x3FB8349AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536920, float 0x3FE5515240000000, float 0xC02BB732C0000000, float 0x3FB8349AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 536968, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537016, float 0x3FE16B8740000000, float 0xC02B7FF1A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537064, float 0x3FE16B8740000000, float 0xC02B7FF1A0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537112, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537160, float 0x3FE5515240000000, float 0xC02BB732C0000000, float 0x3FB8349AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537208, float 0x3FE5515240000000, float 0xC02BB732C0000000, float 0x3FB8349AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537256, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537304, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537352, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537400, float 0x3FE4549F80000000, float 0xC02C4F28E0000000, float 0x3FB205D4C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537448, float 0x3FE9A16C60000000, float 0xC02CD0B760000000, float 0x3FAA3891C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537496, float 0x3FE9A16C60000000, float 0xC02CD0B760000000, float 0x3FAA3891C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537544, float 0x3FEAE59F20000000, float 0xC02B8E8540000000, float 0x3FB9EDD640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537592, float 0x3FE712CAC0000000, float 0xC02BA21E80000000, float 0x3FB9185FC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537732, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537780, float 0x3FEF741280000000, float 0xC02C932CA0000000, float 0x3FAECC4DE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537828, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537876, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537924, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 537972, float 0x3FE8872F20000000, float 0xC02E545240000000, float 0x3F6AC1B260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538020, float 0x3FE8872F20000000, float 0xC02E545240000000, float 0x3F6AC1B260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538068, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538116, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538164, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538212, float 0x3FE388EFE0000000, float 0xC02E7A3960000000, float 0x3F62181AE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538260, float 0x3FE02500E0000000, float 0xC02E2335E0000000, float 0x3F839D77C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538308, float 0x3FE02500E0000000, float 0xC02E2335E0000000, float 0x3F839D77C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538356, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538404, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538452, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538500, float 0x3FE0278480000000, float 0xC02D9D8420000000, float 0x3F98C4D400000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538548, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538596, float 0x3FE261C160000000, float 0xC02D1469C0000000, float 0x3FA5646880000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538644, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538692, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538740, float 0x3FE6CCF480000000, float 0xC02DF7A100000000, float 0x3F8CA9D320000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538788, float 0x3FEF741280000000, float 0xC02C932CA0000000, float 0x3FAECC4DE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538836, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538884, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538932, float 0x3FEF741280000000, float 0xC02C932CA0000000, float 0x3FAECC4DE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 538980, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539028, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539076, float 0x3FEBE4ABE0000000, float 0xC02C8B50C0000000, float 0x3FAF650220000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539124, float 0x3FE6A35B20000000, float 0xC02BA6CC80000000, float 0x3FB8E5A500000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539264, float 0x3FE984A0C0000000, float 0xC02AEE8D20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539312, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539360, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539408, float 0x3FEB130360000000, float 0xC02B568340000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539456, float 0x3FE83CD560000000, float 0xC02ACA8D60000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539504, float 0x3FE984A0C0000000, float 0xC02AEE8D20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539552, float 0x3FE984A0C0000000, float 0xC02AEE8D20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539600, float 0x3FE83CD560000000, float 0xC02ACA8D60000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539648, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539696, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539744, float 0x3FE984A0C0000000, float 0xC02AEE8D20000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539792, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539840, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539888, float 0x3FEEE24360000000, float 0xC02B2E7960000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539936, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 539984, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540032, float 0x3FECD1C5C0000000, float 0xC02B27DBE0000000, float 0x3FBA1CAC00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540080, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540128, float 0x3FEE1BC960000000, float 0xC02B8E7AC0000000, float 0x3FB9EE4940000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540176, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540224, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540272, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540320, float 0x3FF14BA820000000, float 0xC02BA66280000000, float 0x3FB8EA2260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540368, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540416, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540464, float 0x3FEE144660000000, float 0xC02C050B00000000, float 0x3FB4FC6060000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540512, float 0x3FEF741280000000, float 0xC02C932CA0000000, float 0x3FAECC4DE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540560, float 0x3FEF741280000000, float 0xC02C932CA0000000, float 0x3FAECC4DE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540608, float 0x3FF1ECE680000000, float 0xC02C72DA00000000, float 0x3FB0A24FE0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540656, float 0x3FF08231E0000000, float 0xC02D721BE0000000, float 0x3F9342BCA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540796, float 0x3FD47D3D40000000, float 0xC02E631640000000, float 0x3F647C63C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540844, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540892, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540940, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 540988, float 0x3FD1679020000000, float 0xC02E8CCE20000000, float 0x3F50C62B80000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541180, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541228, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541324, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541372, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541564, float 0x3F71E646E0000000, float 0xC02E9B90C0000000, float 0x3F2697C700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541612, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541660, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541708, float 0x3F71E646E0000000, float 0xC02E9B90C0000000, float 0x3F2697C700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541756, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541804, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541852, float 0x3F71E646E0000000, float 0xC02E9B90C0000000, float 0x3F2697C700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541900, float 0xBFD2D7C6E0000000, float 0xC02E3FCB80000000, float 0x3F72082D60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541948, float 0xBFD2D7C6E0000000, float 0xC02E3FCB80000000, float 0x3F72082D60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 541996, float 0x3F71E646E0000000, float 0xC02E9B90C0000000, float 0x3F2697C700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542044, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542092, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542140, float 0xBFD2D7C6E0000000, float 0xC02E3FCB80000000, float 0x3F72082D60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542188, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542328, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542376, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542424, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542472, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542520, float 0xBFE466AFC0000000, float 0xC02C597E00000000, float 0x3FA6745720000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542568, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542616, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542664, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542712, float 0xBFD2D7C6E0000000, float 0xC02E3FCB80000000, float 0x3F72082D60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542760, float 0xBFD2D7C6E0000000, float 0xC02E3FCB80000000, float 0x3F72082D60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542808, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542856, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542904, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 542952, float 0xBFC3A3B140000000, float 0xC02D74DE60000000, float 0x3F9308F3E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543000, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543048, float 0x3FD21F89E0000000, float 0xC02DD4C5A0000000, float 0x3F87363640000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543096, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543144, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543192, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543240, float 0x3FBB555820000000, float 0xC02E62EDC0000000, float 0x3F648D1AA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543288, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543336, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543384, float 0x3FD3EBE9A0000000, float 0xC02E243A80000000, float 0x3F78BE1CA0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543432, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543480, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543528, float 0x3FCC7C06E0000000, float 0xC02EA0D2E0000000, float 0x3F08550B60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543576, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543624, float 0x3FD116B100000000, float 0xC02EA2CF80000000, float 0x3EE80DE8C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543672, float 0x3FD59C8420000000, float 0xC02E66B640000000, float 0x3F6301FAC0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543720, float 0x3FD47D3D40000000, float 0xC02E631640000000, float 0x3F647C63C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543860, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543908, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 543956, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544004, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544052, float 0xBFF36D47E0000000, float 0xC02CF00BC0000000, float 0x3F9E88F140000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544100, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544148, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544196, float 0xBFF36D47E0000000, float 0xC02CF00BC0000000, float 0x3F9E88F140000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544244, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544292, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544340, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544388, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544436, float 0xBFE3A5D8E0000000, float 0xC02E2357E0000000, float 0x3F8396BB00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544484, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544532, float 0xBFEB05D940000000, float 0xC02E1B4780000000, float 0x3F7B0594E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544580, float 0xBFEB05D940000000, float 0xC02E1B4780000000, float 0x3F7B0594E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544628, float 0xBFF0531EC0000000, float 0xC02DAC8200000000, float 0x3F8D3E42C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544676, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544724, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544772, float 0xBFEB05D940000000, float 0xC02E1B4780000000, float 0x3F7B0594E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544820, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544868, float 0xBFE0DD1E40000000, float 0xC02E8D4AA0000000, float 0x3F44CB3E20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544916, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 544964, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545012, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545060, float 0xBFDE8C2E80000000, float 0xC02E7BADA0000000, float 0x3F5604E480000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545108, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545156, float 0xBFE0AF7F20000000, float 0xC02DB53A40000000, float 0x3F8BE8FF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545204, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545252, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545392, float 0xBFEAA73720000000, float 0xC02CB4E640000000, float 0x3FA203AF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545440, float 0xBFE7DDBBA0000000, float 0xC02D3C78C0000000, float 0x3F97C3C260000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545488, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545536, float 0xBFEDD4F140000000, float 0xC02D9BD8E0000000, float 0x3F8FD45A40000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545584, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545632, float 0xBFEAA73720000000, float 0xC02CB4E640000000, float 0x3FA203AF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545680, float 0xBFEAA73720000000, float 0xC02CB4E640000000, float 0x3FA203AF20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545728, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545776, float 0xBFEB8118E0000000, float 0xC02C3C3600000000, float 0x3FA7EC4960000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545824, float 0xBFEB8118E0000000, float 0xC02C3C3600000000, float 0x3FA7EC4960000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545872, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545920, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 545968, float 0xBFEF85F040000000, float 0xC02B5205C0000000, float 0x3FB0A3D700000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546016, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546064, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546112, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546160, float 0xBFF257B2E0000000, float 0xC02C8A35A0000000, float 0x3FA40F5A20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546208, float 0xBFF36D47E0000000, float 0xC02CF00BC0000000, float 0x3F9E88F140000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546256, float 0xBFF36D47E0000000, float 0xC02CF00BC0000000, float 0x3F9E88F140000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546304, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546352, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546400, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546448, float 0xBFF45CFBC0000000, float 0xC02C4169A0000000, float 0x3FA7A91A00000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546496, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546544, float 0xBFF2B93DC0000000, float 0xC02C3A25C0000000, float 0x3FA806FC60000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546592, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546640, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546688, float 0xBFF128F4C0000000, float 0xC02D3CC8C0000000, float 0x3F97BCE200000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546736, float 0xBFEDEFDA60000000, float 0xC02D135000000000, float 0x3F9B5CC1E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546784, float 0xBFE88D12E0000000, float 0xC02E05CBA0000000, float 0x3F805646C0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546924, float 0x3FB9813860000000, float 0xC02CCACC20000000, float 0x3FAAA759E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 546972, float 0xBFADE6FF60000000, float 0xC02BFF3B40000000, float 0x3FB538F4E0000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }, %struct.RefDeform { i32 547020, float 0xBFC4A2EC20000000, float 0xC02C3B0B40000000, float 0x3FB2D10F20000000, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00 }], align 16, !dbg !306
@.str.6 = private unnamed_addr constant [20 x i8] c"King_Kai_Planet.unk\00", align 1, !dbg !321
@switch.table.ChrView_StepLoadStage = private unnamed_addr constant [4 x i32] [i32 40, i32 6, i32 7, i32 19], align 4
@switch.table.SimVisit = private unnamed_addr constant [10 x i32] [i32 208, i32 poison, i32 poison, i32 poison, i32 187, i32 280, i32 poison, i32 poison, i32 poison, i32 58], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ChrViewTournament(i32 noundef %0) local_unnamed_addr #0 !dbg !338 {
    #dbg_value(i32 %0, !342, !DIExpression(), !343)
  store i32 %0, ptr @sChrViewTournament, align 4, !dbg !344
  ret void, !dbg !345
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ChrView_GetModelFile(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !346 {
    #dbg_value(i32 %0, !350, !DIExpression(), !353)
    #dbg_value(i32 %1, !351, !DIExpression(), !353)
    #dbg_value(i32 %2, !352, !DIExpression(), !353)
  %4 = mul nsw i32 %0, 10, !dbg !354
  %5 = icmp eq i32 %2, 0, !dbg !355
  %6 = select i1 %5, i32 0, i32 4, !dbg !355
  %7 = add i32 %1, 1424, !dbg !356
  %8 = add i32 %7, %4, !dbg !357
  %9 = add nsw i32 %8, %6, !dbg !358
  %10 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef 0, i32 noundef %9) #10, !dbg !359
  ret i32 %10, !dbg !360
}

; Function Attrs: noimplicitfloat
declare !dbg !361 dso_local i32 @Port_Beta8ResolveFile(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @ChrView_GetCharaInfo(i32 noundef %0) local_unnamed_addr #1 !dbg !365 {
    #dbg_value(i32 %0, !383, !DIExpression(), !389)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !390
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !390
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !390
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !391
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !391
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %6), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !389)
  %7 = icmp eq i32 %0, 244, !dbg !392
  %8 = select i1 %7, i32 29, i32 %0, !dbg !394
    #dbg_value(i32 %8, !383, !DIExpression(), !389)
  %9 = icmp eq i32 %8, 161, !dbg !395
  %10 = add i32 %8, -302
  %11 = icmp ult i32 %10, 4
  %12 = or i1 %9, %11, !dbg !397
  %13 = select i1 %12, i32 11, i32 %8, !dbg !397
    #dbg_value(i32 %13, !383, !DIExpression(), !389)
  %14 = icmp eq i32 %13, 170, !dbg !398
  %15 = add i32 %13, -306
  %16 = icmp ult i32 %15, 3
  %17 = or i1 %14, %16, !dbg !400
  %18 = select i1 %17, i32 28, i32 %13, !dbg !400
    #dbg_value(i32 %18, !383, !DIExpression(), !389)
  %19 = icmp ugt i32 %18, 160, !dbg !401
  br i1 %19, label %20, label %23, !dbg !402

20:                                               ; preds = %1
  %21 = tail call i32 @Port_Beta8StockAlias(i32 noundef %18) #10, !dbg !403
    #dbg_value(i32 %21, !386, !DIExpression(), !404)
  %22 = tail call i32 @llvm.smax.i32(i32 %21, i32 0), !dbg !405
    #dbg_value(i32 %22, !383, !DIExpression(), !389)
  br label %23, !dbg !406

23:                                               ; preds = %20, %1
  %24 = phi i32 [ %22, %20 ], [ %18, %1 ], !dbg !389
  %25 = and i32 %6, -4, !dbg !407
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %25), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !389)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %25, !dbg !408
    #dbg_value(ptr addrspace(271) %26, !384, !DIExpression(), !389)
    #dbg_value(i32 %24, !383, !DIExpression(), !389)
  %27 = icmp samesign ugt i32 %24, 160, !dbg !409
  %28 = getelementptr inbounds nuw %struct.ChrViewInfo, ptr addrspace(271) %26, i32 %24, !dbg !411
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !411
  %30 = select i1 %27, ptr null, ptr %29, !dbg !411
  ret ptr %30, !dbg !412
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local i32 @Port_Beta8StockAlias(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @ChrView_AllocSlot() local_unnamed_addr #1 !dbg !416 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !422
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 176, !dbg !423
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !424
  %4 = tail call ptr @SList_PopFront(ptr noundef %3) #10, !dbg !425
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !426
    #dbg_value(ptr addrspace(271) %5, !421, !DIExpression(), !427)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !428
  %7 = select i1 %6, ptr null, ptr %4, !dbg !427
  ret ptr %7, !dbg !430
}

; Function Attrs: noimplicitfloat
declare !dbg !431 dso_local ptr @SList_PopFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrView_FreeSlot(ptr noundef %0) local_unnamed_addr #1 !dbg !436 {
    #dbg_value(ptr %0, !440, !DIExpression(), !441)
  %2 = icmp eq ptr %0, null, !dbg !442
  br i1 %2, label %12, label %3, !dbg !444

3:                                                ; preds = %1
  %4 = load i32, ptr @sChrViewDynamic, align 4, !dbg !445
  %5 = icmp eq i32 %4, 0, !dbg !448
  br i1 %5, label %8, label %6, !dbg !449

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !450
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull %7) #10, !dbg !451
  br label %8, !dbg !451

8:                                                ; preds = %6, %3
  %9 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !452
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 176, !dbg !453
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !454
  tail call void @SList_PushFront(ptr noundef %11, ptr noundef nonnull %0) #10, !dbg !455
  br label %12, !dbg !456

12:                                               ; preds = %1, %8
  %13 = phi i32 [ 1, %8 ], [ 0, %1 ], !dbg !441
  ret i32 %13, !dbg !457
}

; Function Attrs: noimplicitfloat
declare !dbg !458 dso_local void @BtlRes_FreeSingle(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !462 dso_local void @SList_PushFront(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ChrView_Get() local_unnamed_addr #4 !dbg !465 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !469
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !470
  ret ptr %2, !dbg !471
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ChrView_GetCur() local_unnamed_addr #5 !dbg !472 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !473
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !474
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !475
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !476
  ret ptr %4, !dbg !477
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrView_SetCur(ptr noundef %0) local_unnamed_addr #6 !dbg !478 {
    #dbg_value(ptr %0, !482, !DIExpression(), !483)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !484
  %3 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !485
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !486
  store ptr addrspace(271) %2, ptr addrspace(271) %4, align 4, !dbg !487
  ret void, !dbg !488
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ChrView_IsLoading() local_unnamed_addr #5 !dbg !489 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !492
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !493
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !494
  ret i32 %3, !dbg !495
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrView_SetLoading(i32 noundef %0) local_unnamed_addr #6 !dbg !496 {
    #dbg_value(i32 %0, !500, !DIExpression(), !501)
  %2 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !502
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !503
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !504
  ret void, !dbg !505
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrView_SetupCamera(i32 noundef %0) local_unnamed_addr #1 !dbg !506 {
    #dbg_value(i32 %0, !508, !DIExpression(), !519)
    #dbg_value(i32 %0, !383, !DIExpression(), !520)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !522
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !522
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !522
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !523
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !523
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %6), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !520)
  %7 = icmp eq i32 %0, 244, !dbg !524
  %8 = select i1 %7, i32 29, i32 %0, !dbg !525
    #dbg_value(i32 %8, !383, !DIExpression(), !520)
  %9 = icmp eq i32 %8, 161, !dbg !526
  %10 = add i32 %8, -302
  %11 = icmp ult i32 %10, 4
  %12 = or i1 %9, %11, !dbg !527
  %13 = select i1 %12, i32 11, i32 %8, !dbg !527
    #dbg_value(i32 %13, !383, !DIExpression(), !520)
  %14 = icmp eq i32 %13, 170, !dbg !528
  %15 = add i32 %13, -306
  %16 = icmp ult i32 %15, 3
  %17 = or i1 %14, %16, !dbg !529
  %18 = select i1 %17, i32 28, i32 %13, !dbg !529
    #dbg_value(i32 %18, !383, !DIExpression(), !520)
  %19 = icmp ugt i32 %18, 160, !dbg !530
  br i1 %19, label %20, label %23, !dbg !531

20:                                               ; preds = %1
  %21 = tail call i32 @Port_Beta8StockAlias(i32 noundef %18) #10, !dbg !532
    #dbg_value(i32 %21, !386, !DIExpression(), !533)
  %22 = tail call i32 @llvm.smax.i32(i32 %21, i32 0), !dbg !534
    #dbg_value(i32 %22, !383, !DIExpression(), !520)
  br label %23, !dbg !535

23:                                               ; preds = %1, %20
  %24 = phi i32 [ %22, %20 ], [ %18, %1 ], !dbg !520
  %25 = and i32 %6, -4, !dbg !536
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %25), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !520)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %25, !dbg !537
    #dbg_value(ptr addrspace(271) %26, !384, !DIExpression(), !520)
    #dbg_value(i32 %24, !383, !DIExpression(), !520)
  %27 = icmp samesign ugt i32 %24, 160, !dbg !538
  %28 = getelementptr inbounds nuw %struct.ChrViewInfo, ptr addrspace(271) %26, i32 %24, !dbg !539
  %29 = select i1 %27, ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr addrspace(271) %28, !dbg !539
    #dbg_value(ptr addrspace(271) %29, !509, !DIExpression(), !519)
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !540
  br i1 %30, label %67, label %31, !dbg !541

31:                                               ; preds = %23
  %32 = load i32, ptr @sChrViewDynamic, align 4, !dbg !542
  %33 = icmp eq i32 %32, 0, !dbg !542
  %34 = select i1 %33, i32 0, i32 3, !dbg !543
  store i32 %34, ptr @sChrViewFitPending, align 4, !dbg !544
  store i32 %0, ptr @sChrViewFitChara, align 4, !dbg !545
  tail call void @OrbitCam_Reset() #10, !dbg !546
  tail call void @OrbitCam_SetFloorClamp(i32 noundef 1) #10, !dbg !547
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48, !dbg !548
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !548
  tail call void @OrbitCam_SetTarget(float noundef 0.000000e+00, float noundef %36, float noundef 0.000000e+00) #10, !dbg !549
  %37 = load i32, ptr @sStagePreviewId, align 4, !dbg !550
  %38 = icmp eq i32 %37, 41, !dbg !551
  %39 = select i1 %38, float 0.000000e+00, float 0x400921FB40000000, !dbg !550
  tail call void @OrbitCam_SetAngles(float noundef 0.000000e+00, float noundef %39, float noundef 0.000000e+00) #10, !dbg !552
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 52, !dbg !553
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !553
  tail call void @OrbitCam_SetDist(float noundef %41) #10, !dbg !554
  %42 = load i32, ptr @sChrViewDynamic, align 4, !dbg !555
  %43 = icmp eq i32 %42, 0, !dbg !556
  br i1 %43, label %58, label %44, !dbg !557

44:                                               ; preds = %31
  %45 = load float, ptr addrspace(271) %40, align 4, !dbg !558
  %46 = fmul float %45, 1.500000e+00, !dbg !559
    #dbg_value(float %46, !510, !DIExpression(), !560)
    #dbg_value(float 0.000000e+00, !515, !DIExpression(), !561)
  %47 = load float, ptr addrspace(271) %35, align 4, !dbg !562
  %48 = fmul float %45, 0x3FC3333320000000, !dbg !563
  %49 = fadd float %47, %48, !dbg !564
    #dbg_value(float %49, !517, !DIExpression(), !561)
  %50 = fmul float %46, 0x3FD0D4FDE0000000, !dbg !565
  %51 = tail call float @Port_WideFactor() #10, !dbg !566
  %52 = fmul float %50, %51, !dbg !567
  %53 = load i32, ptr @sStagePreviewId, align 4, !dbg !568
  %54 = icmp eq i32 %53, 41, !dbg !569
  %55 = select i1 %54, i32 -1, i32 1, !dbg !568
  %56 = sitofp i32 %55 to float, !dbg !570
  %57 = fmul float %52, %56, !dbg !571
    #dbg_value(float %57, !518, !DIExpression(), !561)
  tail call void @OrbitCam_SetTarget(float noundef %57, float noundef %49, float noundef 0.000000e+00) #10, !dbg !572
  tail call void @OrbitCam_SetDist(float noundef %46) #10, !dbg !573
  tail call void @OrbitCam_SetDistRange(float noundef %46, float noundef %46) #10, !dbg !574
  br label %66, !dbg !575

58:                                               ; preds = %31
  %59 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !576
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 56, !dbg !578
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !578
  %62 = icmp eq i32 %61, 0, !dbg !579
  br i1 %62, label %64, label %63, !dbg !580

63:                                               ; preds = %58
  tail call void @OrbitCam_SetDistRange(float noundef 3.000000e+00, float noundef 1.000000e+02) #10, !dbg !581
  br label %66, !dbg !583

64:                                               ; preds = %58
  %65 = load float, ptr addrspace(271) %40, align 4, !dbg !584
  tail call void @OrbitCam_SetDistRange(float noundef %65, float noundef %65) #10, !dbg !586
  br label %66

66:                                               ; preds = %63, %64, %44
  tail call void @OrbitCam_SetPitchLimit(float noundef 0x3FE921FB40000000) #10, !dbg !587
  br label %67, !dbg !588

67:                                               ; preds = %66, %23
  ret void, !dbg !589
}

; Function Attrs: noimplicitfloat
declare !dbg !590 dso_local void @OrbitCam_Reset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !594 dso_local void @OrbitCam_SetFloorClamp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !595 dso_local void @OrbitCam_SetTarget(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !598 dso_local void @OrbitCam_SetAngles(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !599 dso_local void @OrbitCam_SetDist(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !602 dso_local float @Port_WideFactor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @OrbitCam_SetDistRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @OrbitCam_SetPitchLimit(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrView_StepLoad(ptr noundef captures(none) %0) #1 !dbg !609 {
    #dbg_value(ptr %0, !614, !DIExpression(), !617)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !618
  %3 = load i32, ptr %2, align 4, !dbg !619
  switch i32 %3, label %131 [
    i32 0, label %4
    i32 1, label %21
    i32 2, label %50
    i32 3, label %89
  ], !dbg !620

4:                                                ; preds = %1
    #dbg_value(i32 1, !500, !DIExpression(), !621)
  %5 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !624
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !625
  store i32 1, ptr addrspace(271) %6, align 4, !dbg !626
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !627
  %8 = load i32, ptr %7, align 4, !dbg !629
  %9 = add nsw i32 %8, 1, !dbg !630
  store i32 %9, ptr %7, align 4, !dbg !631
  %10 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !632
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !633
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !633
  %13 = icmp slt i32 %8, %12, !dbg !634
  br i1 %13, label %18, label %14, !dbg !635

14:                                               ; preds = %4
  %15 = load i32, ptr %2, align 4, !dbg !636
  %16 = add nsw i32 %15, 1, !dbg !638
  store i32 %16, ptr %2, align 4, !dbg !639
  %17 = load i32, ptr addrspace(271) %11, align 4, !dbg !640
  br label %18, !dbg !642

18:                                               ; preds = %14, %4
  %19 = phi i32 [ %17, %14 ], [ %12, %4 ], !dbg !640
  %20 = icmp eq i32 %19, 0, !dbg !643
  br i1 %20, label %21, label %131, !dbg !644

21:                                               ; preds = %18, %1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !645
  %23 = load i32, ptr %22, align 4, !dbg !645
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !646
  %25 = load i32, ptr %24, align 4, !dbg !646
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !647
  %27 = load i32, ptr %26, align 4, !dbg !647
    #dbg_value(i32 %23, !350, !DIExpression(), !648)
    #dbg_value(i32 %25, !351, !DIExpression(), !648)
    #dbg_value(i32 %27, !352, !DIExpression(), !648)
  %28 = mul nsw i32 %23, 10, !dbg !650
  %29 = icmp eq i32 %27, 0, !dbg !651
  %30 = select i1 %29, i32 0, i32 4, !dbg !651
  %31 = add i32 %25, 1424, !dbg !652
  %32 = add i32 %31, %28, !dbg !653
  %33 = add nsw i32 %32, %30, !dbg !654
  %34 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %23, i32 noundef %25, i32 noundef %27, i32 noundef 0, i32 noundef %33) #10, !dbg !655
    #dbg_value(i32 %34, !615, !DIExpression(), !617)
  %35 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !656
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 176, !dbg !658
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !659
  %38 = tail call ptr @SList_PopFront(ptr noundef %37) #10, !dbg !660
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !661
    #dbg_value(ptr addrspace(271) %39, !421, !DIExpression(), !662)
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !663
  %41 = select i1 %40, ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr addrspace(271) %39, !dbg !662
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !664
  store ptr addrspace(271) %41, ptr %42, align 4, !dbg !665
  %43 = icmp eq ptr addrspace(271) %41, null, !dbg !666
  br i1 %43, label %131, label %44, !dbg !668

44:                                               ; preds = %21
  %45 = load i32, ptr @sChrViewDynamic, align 4, !dbg !669
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8, !dbg !670
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !671
  tail call void @BtlRes_LoadSingle(i32 noundef %45, ptr noundef %47, i32 noundef %34) #10, !dbg !672
  %48 = load i32, ptr %2, align 4, !dbg !673
  %49 = add nsw i32 %48, 1, !dbg !674
  store i32 %49, ptr %2, align 4, !dbg !675
  br label %131, !dbg !676

50:                                               ; preds = %1
  %51 = tail call i32 @File_UpdateRequests() #10, !dbg !677
  %52 = icmp eq i32 %51, 0, !dbg !679
  br i1 %52, label %131, label %53, !dbg !680

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !681
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !681
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !682
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !683
  %58 = tail call i32 @BtlObj_Create(i32 noundef 3, ptr noundef %57, i32 noundef 1) #10, !dbg !684
  %59 = load ptr addrspace(271), ptr %54, align 4, !dbg !685
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !686
  store i32 %58, ptr addrspace(271) %60, align 4, !dbg !687
  %61 = load ptr addrspace(271), ptr %54, align 4, !dbg !688
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !689
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !689
  %64 = tail call ptr @BtlObj_Get(i32 noundef %63) #10, !dbg !690
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !691
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !692
  store ptr addrspace(271) %65, ptr %66, align 4, !dbg !693
  %67 = load i32, ptr @sStagePreviewId, align 4, !dbg !694
  %68 = icmp eq i32 %67, 41, !dbg !696
  br i1 %68, label %69, label %75, !dbg !697

69:                                               ; preds = %53
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 2404, !dbg !698
  store float 0x400921FB40000000, ptr addrspace(271) %70, align 4, !dbg !700
  %71 = load ptr addrspace(271), ptr %66, align 4, !dbg !701
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !702
  tail call void @BtlObjXf_Update(ptr noundef %72) #10, !dbg !703
  %73 = load ptr addrspace(271), ptr %66, align 4, !dbg !704
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !705
  br label %75, !dbg !706

75:                                               ; preds = %53, %69
  %76 = phi ptr [ %74, %69 ], [ %64, %53 ], !dbg !704
  %77 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !707
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 40, !dbg !708
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !708
  tail call void @BtlObjAnim_PlayModel(ptr noundef %76, i32 noundef %79, i32 noundef 2) #10, !dbg !709
  %80 = load ptr addrspace(271), ptr %66, align 4, !dbg !710
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 2624, !dbg !711
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !712
  %83 = and i32 %82, -33554433, !dbg !713
  store i32 %83, ptr addrspace(271) %81, align 4, !dbg !714
  %84 = load ptr addrspace(271), ptr %66, align 4, !dbg !715
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !716
  tail call void @BtlObj_SetPartVisible(ptr noundef %85, i32 noundef 0, i32 noundef 0) #10, !dbg !717
  %86 = load i32, ptr %2, align 4, !dbg !718
  %87 = add nsw i32 %86, 1, !dbg !719
  store i32 %87, ptr %2, align 4, !dbg !720
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !721
  store i32 1, ptr %88, align 4, !dbg !723
  br label %131, !dbg !724

89:                                               ; preds = %1
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %91 = load i32, ptr %90, align 4, !dbg !725
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !721
  %93 = add nsw i32 %91, 1, !dbg !726
  store i32 %93, ptr %92, align 4, !dbg !727
  %94 = icmp sgt i32 %91, 2, !dbg !728
  br i1 %94, label %95, label %131, !dbg !729

95:                                               ; preds = %89
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !730
  %97 = load i32, ptr %96, align 4, !dbg !730
  tail call void @ChrView_SetupCamera(i32 noundef %97) #11, !dbg !732
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !733
  %99 = load ptr addrspace(271), ptr %98, align 4, !dbg !733
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !734
  tail call void @BtlObj_SetPartVisible(ptr noundef %100, i32 noundef 0, i32 noundef 1) #10, !dbg !735
  %101 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !736
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 60, !dbg !738
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 4, !dbg !739
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !740
    #dbg_value(ptr addrspace(271) %103, !616, !DIExpression(), !617)
  %105 = icmp eq ptr addrspace(271) %103, null, !dbg !741
  br i1 %105, label %120, label %106, !dbg !743

106:                                              ; preds = %95
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 4, !dbg !744
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !744
  %109 = tail call i32 @BtlObj_Destroy(i32 noundef %108) #10, !dbg !746
    #dbg_value(ptr %104, !440, !DIExpression(), !747)
  %110 = icmp eq ptr %104, null, !dbg !749
  br i1 %110, label %120, label %111, !dbg !750

111:                                              ; preds = %106
  %112 = load i32, ptr @sChrViewDynamic, align 4, !dbg !751
  %113 = icmp eq i32 %112, 0, !dbg !752
  br i1 %113, label %116, label %114, !dbg !753

114:                                              ; preds = %111
  %115 = getelementptr inbounds nuw i8, ptr %104, i64 8, !dbg !754
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull %115) #10, !dbg !755
  br label %116, !dbg !755

116:                                              ; preds = %114, %111
  %117 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !756
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 176, !dbg !757
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !758
  tail call void @SList_PushFront(ptr noundef %119, ptr noundef nonnull %104) #10, !dbg !759
  br label %120, !dbg !760

120:                                              ; preds = %116, %106, %95
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !761
  %122 = load ptr addrspace(271), ptr %121, align 4, !dbg !761
    #dbg_value(ptr poison, !482, !DIExpression(), !762)
  %123 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !764
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 60, !dbg !765
  store ptr addrspace(271) %122, ptr addrspace(271) %124, align 4, !dbg !766
  %125 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !767
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 48, !dbg !768
  store i32 1, ptr addrspace(271) %126, align 4, !dbg !769
  %127 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !770
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 52, !dbg !771
  store i32 1, ptr addrspace(271) %128, align 4, !dbg !772
  tail call void @StgAmb_Init() #10, !dbg !773
    #dbg_value(i32 0, !500, !DIExpression(), !774)
  %129 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !776
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 36, !dbg !777
  store i32 0, ptr addrspace(271) %130, align 4, !dbg !778
  br label %131, !dbg !779

131:                                              ; preds = %75, %44, %18, %89, %1, %50, %21, %120
  %132 = phi i32 [ 0, %50 ], [ 1, %1 ], [ 1, %120 ], [ 1, %21 ], [ 0, %89 ], [ 0, %18 ], [ 0, %44 ], [ 0, %75 ], !dbg !617
  ret i32 %132, !dbg !780
}

; Function Attrs: noimplicitfloat
declare !dbg !781 dso_local void @BtlRes_LoadSingle(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !784 dso_local i32 @File_UpdateRequests() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !786 dso_local i32 @BtlObj_Create(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !789 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !793 dso_local void @BtlObjXf_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !796 dso_local void @BtlObjAnim_PlayModel(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !799 dso_local void @BtlObj_SetPartVisible(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local i32 @BtlObj_Destroy(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !805 dso_local void @StgAmb_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrView_StepLoadStage(ptr noundef captures(none) %0) #1 !dbg !806 {
    #dbg_value(ptr %0, !808, !DIExpression(), !828)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !829
    #dbg_value(ptr addrspace(271) %2, !809, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !828)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !830
  %4 = load i32, ptr %3, align 4, !dbg !831
  switch i32 %4, label %72 [
    i32 0, label %5
    i32 1, label %68
  ], !dbg !832

5:                                                ; preds = %1
    #dbg_value(i32 407, !810, !DIExpression(), !833)
    #dbg_value(ptr addrspace(271) null, !813, !DIExpression(), !833)
  %6 = load i32, ptr @sStagePreviewFile, align 4, !dbg !834
  %7 = icmp sgt i32 %6, -1, !dbg !835
  br i1 %7, label %8, label %10, !dbg !836

8:                                                ; preds = %5
    #dbg_value(i32 %6, !810, !DIExpression(), !833)
  %9 = load ptr addrspace(271), ptr @sStagePreviewBuffer, align 4, !dbg !837
    #dbg_value(ptr addrspace(271) %9, !813, !DIExpression(), !833)
  store ptr addrspace(271) null, ptr @sStagePreviewBuffer, align 4, !dbg !839
  br label %59, !dbg !840

10:                                               ; preds = %5
  %11 = load i32, ptr @sChrViewTournament, align 4, !dbg !841
  switch i32 %11, label %21 [
    i32 0, label %59
    i32 5, label %12
    i32 2, label %15
    i32 3, label %22
    i32 4, label %18
    i32 1, label %13
  ], !dbg !842

12:                                               ; preds = %10
  br label %22, !dbg !843

13:                                               ; preds = %10
  %14 = tail call i32 @Port_WorldStage(i32 noundef 0) #10, !dbg !853
    #dbg_value(i32 %14, !814, !DIExpression(), !855)
  br label %25, !dbg !856

15:                                               ; preds = %10
  %16 = tail call i32 @PortStages_GrandTournamentIsland() #10, !dbg !857
    #dbg_value(i32 %16, !818, !DIExpression(), !858)
  %17 = icmp sgt i32 %16, -1, !dbg !859
    #dbg_value(i32 poison, !814, !DIExpression(), !855)
  br i1 %17, label %25, label %22, !dbg !858

18:                                               ; preds = %10
  %19 = tail call i32 @PortStages_Find(ptr noundef nonnull @.str) #10, !dbg !861
    #dbg_value(i32 %19, !822, !DIExpression(), !862)
  %20 = icmp sgt i32 %19, -1, !dbg !863
    #dbg_value(i32 poison, !814, !DIExpression(), !855)
  br i1 %20, label %25, label %22, !dbg !862

21:                                               ; preds = %10
  br label %22, !dbg !865

22:                                               ; preds = %10, %21, %12, %15, %18
  %23 = phi i32 [ 6, %10 ], [ 40, %15 ], [ 7, %18 ], [ 19, %12 ], [ 4, %21 ]
    #dbg_value(i32 %23, !814, !DIExpression(), !855)
  %24 = add nuw nsw i32 %23, 1142, !dbg !865
    #dbg_value(i32 %24, !810, !DIExpression(), !833)
  br label %53, !dbg !866

25:                                               ; preds = %18, %15, %13
  %26 = phi i32 [ %14, %13 ], [ %16, %15 ], [ %19, %18 ], !dbg !855
    #dbg_value(i32 %26, !814, !DIExpression(), !855)
  %27 = icmp sgt i32 %26, 41, !dbg !867
  %28 = add nuw nsw i32 %26, 73358, !dbg !868
  %29 = add nsw i32 %26, 1142, !dbg !868
    #dbg_value(i32 poison, !810, !DIExpression(), !833)
  br i1 %27, label %30, label %53, !dbg !866

30:                                               ; preds = %25
  %31 = tail call i32 @File_GetSize(i32 noundef %28) #10, !dbg !869
    #dbg_value(i32 %31, !825, !DIExpression(), !870)
  %32 = icmp sgt i32 %31, 7124992, !dbg !871
  br i1 %32, label %33, label %36, !dbg !873

33:                                               ; preds = %30
  %34 = tail call i32 @Port_GameBigAlloc(i32 noundef %31) #10, !dbg !874
  %35 = inttoptr i32 %34 to ptr addrspace(271), !dbg !875
    #dbg_value(ptr addrspace(271) %35, !813, !DIExpression(), !833)
  br label %36, !dbg !876

36:                                               ; preds = %33, %30
  %37 = phi ptr addrspace(271) [ %35, %33 ], [ null, %30 ], !dbg !833
    #dbg_value(ptr addrspace(271) %37, !813, !DIExpression(), !833)
  %38 = icmp slt i32 %31, 9, !dbg !877
  %39 = icmp eq ptr addrspace(271) %37, null
  %40 = select i1 %32, i1 %39, i1 false
  %41 = select i1 %38, i1 true, i1 %40, !dbg !879
  br i1 %41, label %42, label %53, !dbg !879

42:                                               ; preds = %36
  %43 = load i32, ptr @sChrViewTournament, align 4, !dbg !880
    #dbg_value(i32 %43, !850, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !882)
    #dbg_value(i32 -1, !851, !DIExpression(), !882)
  %44 = add i32 %43, -2, !dbg !884
  %45 = icmp ult i32 %44, 4, !dbg !884
  br i1 %45, label %46, label %50, !dbg !884

46:                                               ; preds = %42
  %47 = zext nneg i32 %44 to i64, !dbg !884
  %48 = getelementptr inbounds nuw i32, ptr @switch.table.ChrView_StepLoadStage, i64 %47, !dbg !884
  %49 = load i32, ptr %48, align 4, !dbg !884
  br label %50, !dbg !884

50:                                               ; preds = %42, %46
  %51 = phi i32 [ %49, %46 ], [ 4, %42 ], !dbg !885
    #dbg_value(i32 %51, !814, !DIExpression(), !855)
  %52 = add nuw nsw i32 %51, 1142, !dbg !886
    #dbg_value(i32 %52, !810, !DIExpression(), !833)
  br label %53, !dbg !887

53:                                               ; preds = %22, %50, %36, %25
  %54 = phi i32 [ %26, %25 ], [ %51, %50 ], [ %26, %36 ], [ %23, %22 ], !dbg !855
  %55 = phi ptr addrspace(271) [ null, %25 ], [ %37, %50 ], [ %37, %36 ], [ null, %22 ], !dbg !833
  %56 = phi i32 [ %29, %25 ], [ %52, %50 ], [ %28, %36 ], [ %24, %22 ], !dbg !855
    #dbg_value(i32 %56, !810, !DIExpression(), !833)
    #dbg_value(ptr addrspace(271) %55, !813, !DIExpression(), !833)
    #dbg_value(i32 %54, !814, !DIExpression(), !855)
  %57 = load i32, ptr @sChrViewTournament, align 4, !dbg !888
  %58 = add nsw i32 %57, -1, !dbg !889
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %58, i32 noundef %54, i32 noundef %56, i32 noundef 0) #10, !dbg !890
  br label %59, !dbg !891

59:                                               ; preds = %10, %53, %8
  %60 = phi ptr addrspace(271) [ %9, %8 ], [ %55, %53 ], [ null, %10 ], !dbg !833
  %61 = phi i32 [ %6, %8 ], [ %56, %53 ], [ 407, %10 ], !dbg !833
    #dbg_value(i32 %61, !810, !DIExpression(), !833)
    #dbg_value(ptr addrspace(271) %60, !813, !DIExpression(), !833)
  %62 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !892
  %63 = tail call ptr @File_Request(i32 noundef %61, ptr noundef %62, i32 noundef 0) #10, !dbg !893
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !894
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !895
  store ptr addrspace(271) %64, ptr addrspace(271) %65, align 4, !dbg !896
  %66 = load i32, ptr %3, align 4, !dbg !897
  %67 = add nsw i32 %66, 1, !dbg !898
  store i32 %67, ptr %3, align 4, !dbg !899
  br label %72, !dbg !900

68:                                               ; preds = %1
  %69 = tail call i32 @File_UpdateRequests() #10, !dbg !901
  %70 = icmp ne i32 %69, 0, !dbg !902
  %71 = zext i1 %70 to i32, !dbg !903
  br label %72, !dbg !904

72:                                               ; preds = %1, %59, %68
  %73 = phi i32 [ %71, %68 ], [ 0, %59 ], [ 1, %1 ], !dbg !828
  ret i32 %73, !dbg !905
}

; Function Attrs: noimplicitfloat
declare !dbg !906 dso_local i32 @Port_WorldStage(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !907 dso_local i32 @PortStages_GrandTournamentIsland() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !911 dso_local i32 @PortStages_Find(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !916 dso_local i32 @File_GetSize(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !917 dso_local i32 @Port_GameBigAlloc(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !920 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !923 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrView_CancelLoad() local_unnamed_addr #1 !dbg !926 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !933
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !935
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !936
  %4 = icmp eq i32 %3, 1, !dbg !937
  br i1 %4, label %5, label %64, !dbg !938

5:                                                ; preds = %0
  %6 = load i32, ptr @sChrViewDynamic, align 4, !dbg !939
  %7 = icmp eq i32 %6, 0, !dbg !940
  br i1 %7, label %30, label %8, !dbg !941

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !942
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !942
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !944
  br i1 %11, label %28, label %12, !dbg !945

12:                                               ; preds = %8
    #dbg_value(i32 0, !928, !DIExpression(), !946)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !947
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !949
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !950
  tail call void @Port_FileKeepRequestBuffer(ptr noundef %15) #10, !dbg !951
    #dbg_value(i32 1, !928, !DIExpression(), !946)
  %16 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !950
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !952
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !952
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !950
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !949
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !950
  tail call void @Port_FileKeepRequestBuffer(ptr noundef %21) #10, !dbg !951
    #dbg_value(i32 2, !928, !DIExpression(), !946)
  %22 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !950
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 28, !dbg !952
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !952
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40, !dbg !950
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !949
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !950
  tail call void @Port_FileKeepRequestBuffer(ptr noundef %27) #10, !dbg !951
    #dbg_value(i32 3, !928, !DIExpression(), !946)
  br label %28, !dbg !953

28:                                               ; preds = %12, %8
  tail call void @File_CancelRequests() #10, !dbg !953
  %29 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !954
  br label %30, !dbg !956

30:                                               ; preds = %28, %5
  %31 = phi ptr addrspace(271) [ %29, %28 ], [ %1, %5 ], !dbg !954
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 28, !dbg !957
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !957
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !958
  br i1 %34, label %61, label %35, !dbg !959

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !960
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !960
  %38 = icmp sgt i32 %37, 2, !dbg !963
  br i1 %38, label %39, label %46, !dbg !964

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !965
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !965
  %42 = tail call i32 @BtlObj_Destroy(i32 noundef %41) #10, !dbg !967
  %43 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !968
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 28
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !969
  br label %46, !dbg !970

46:                                               ; preds = %39, %35
  %47 = phi ptr addrspace(271) [ %45, %39 ], [ %33, %35 ], !dbg !969
  %48 = phi ptr addrspace(271) [ %43, %39 ], [ %31, %35 ], !dbg !968
  %49 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !968
    #dbg_value(ptr %49, !440, !DIExpression(), !971)
  %50 = icmp eq ptr %49, null, !dbg !973
  br i1 %50, label %61, label %51, !dbg !974

51:                                               ; preds = %46
  %52 = load i32, ptr @sChrViewDynamic, align 4, !dbg !975
  %53 = icmp eq i32 %52, 0, !dbg !976
  br i1 %53, label %57, label %54, !dbg !977

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 8, !dbg !978
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull %55) #10, !dbg !979
  %56 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !980
  br label %57, !dbg !979

57:                                               ; preds = %54, %51
  %58 = phi ptr addrspace(271) [ %56, %54 ], [ %48, %51 ], !dbg !980
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 176, !dbg !981
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !982
  tail call void @SList_PushFront(ptr noundef %60, ptr noundef nonnull %49) #10, !dbg !983
  br label %61, !dbg !984

61:                                               ; preds = %57, %46, %30
  tail call void @File_CancelRequests() #10, !dbg !985
  tail call void @Job_Clear() #10, !dbg !986
    #dbg_value(i32 0, !500, !DIExpression(), !987)
  %62 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !989
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 36, !dbg !990
  store i32 0, ptr addrspace(271) %63, align 4, !dbg !991
  br label %64, !dbg !992

64:                                               ; preds = %0, %61
  %65 = phi i32 [ 1, %61 ], [ 0, %0 ], !dbg !993
  ret i32 %65, !dbg !994
}

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local void @Port_FileKeepRequestBuffer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local void @File_CancelRequests() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !997 dso_local void @Job_Clear() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrView_Hide() local_unnamed_addr #1 !dbg !998 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1001
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !1003
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1004
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1005
    #dbg_value(ptr addrspace(271) %3, !1000, !DIExpression(), !1006)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1007
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1008
  tail call void @StgAmb_Term() #10, !dbg !1009
  %6 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1010
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !1011
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !1012
  %8 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1013
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !1016
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1017
  %11 = icmp eq i32 %10, 1, !dbg !1018
  br i1 %11, label %12, label %14, !dbg !1019

12:                                               ; preds = %0
  %13 = tail call i32 @ChrView_CancelLoad() #11, !dbg !1020
  br label %14, !dbg !1022

14:                                               ; preds = %12, %0
  %15 = icmp eq ptr addrspace(271) %3, null, !dbg !1023
  br i1 %15, label %33, label %16, !dbg !1025

16:                                               ; preds = %14
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1026
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1026
  %19 = tail call i32 @BtlObj_Destroy(i32 noundef %18) #10, !dbg !1028
    #dbg_value(ptr %4, !440, !DIExpression(), !1029)
  %20 = icmp eq ptr %4, null, !dbg !1031
  br i1 %20, label %30, label %21, !dbg !1032

21:                                               ; preds = %16
  %22 = load i32, ptr @sChrViewDynamic, align 4, !dbg !1033
  %23 = icmp eq i32 %22, 0, !dbg !1034
  br i1 %23, label %26, label %24, !dbg !1035

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1036
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull %25) #10, !dbg !1037
  br label %26, !dbg !1037

26:                                               ; preds = %24, %21
  %27 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1038
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 176, !dbg !1039
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1040
  tail call void @SList_PushFront(ptr noundef %29, ptr noundef nonnull %4) #10, !dbg !1041
  br label %30, !dbg !1042

30:                                               ; preds = %16, %26
    #dbg_value(ptr null, !482, !DIExpression(), !1043)
  %31 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1045
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 60, !dbg !1046
  store ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr addrspace(271) %32, align 4, !dbg !1047
  br label %33, !dbg !1048

33:                                               ; preds = %14, %30
  %34 = phi i32 [ 1, %30 ], [ 0, %14 ], !dbg !1006
  ret i32 %34, !dbg !1049
}

; Function Attrs: noimplicitfloat
declare !dbg !1050 dso_local void @StgAmb_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @ChrView_Show(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1051 {
    #dbg_value(i32 %0, !1053, !DIExpression(), !1058)
    #dbg_value(i32 %1, !1054, !DIExpression(), !1058)
    #dbg_value(i32 %2, !1055, !DIExpression(), !1058)
  %4 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1059
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1062
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1063
  %7 = icmp eq i32 %6, 1, !dbg !1064
  br i1 %7, label %8, label %11, !dbg !1065

8:                                                ; preds = %3
  %9 = tail call i32 @ChrView_CancelLoad() #11, !dbg !1066
  %10 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1068
  br label %11, !dbg !1070

11:                                               ; preds = %8, %3
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %3 ], !dbg !1068
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1071
    #dbg_value(ptr addrspace(271) %12, !1056, !DIExpression(), !1058)
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 36) #10, !dbg !1072
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1073
  store ptr addrspace(271) addrspacecast (ptr @ChrView_StepLoad to ptr addrspace(271)), ptr addrspace(271) %15, align 4, !dbg !1074
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1075
  store i32 %0, ptr addrspace(271) %16, align 4, !dbg !1076
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !1077
  store i32 %1, ptr addrspace(271) %17, align 4, !dbg !1078
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !1079
  store i32 %2, ptr addrspace(271) %18, align 4, !dbg !1080
  %19 = tail call i32 @Job_Push(ptr noundef %13) #10, !dbg !1081
  ret i32 1, !dbg !1082
}

; Function Attrs: noimplicitfloat
declare !dbg !1083 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1086 dso_local i32 @Job_Push(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrView_Update() local_unnamed_addr #1 !dbg !1090 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !1191
    #dbg_value(ptr poison, !1192, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1209)
    #dbg_value(ptr poison, !1192, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1209)
    #dbg_value(ptr poison, !1211, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1223)
    #dbg_value(ptr poison, !1211, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1223)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1226
    #dbg_assign(i1 poison, !1156, !DIExpression(), !1226, ptr %2, !DIExpression(), !1227)
  %3 = alloca %struct.ChrViewGround, align 4, !DIAssignID !1228
    #dbg_assign(i1 poison, !1159, !DIExpression(), !1228, ptr %3, !DIExpression(), !1229)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1230
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1230, ptr %4, !DIExpression(), !1229)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1231
    #dbg_assign(i1 poison, !1183, !DIExpression(), !1231, ptr %5, !DIExpression(), !1232)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1233
    #dbg_assign(i1 poison, !1188, !DIExpression(), !1233, ptr %6, !DIExpression(), !1232)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1234
    #dbg_assign(i1 poison, !1189, !DIExpression(), !1234, ptr %7, !DIExpression(), !1232)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1235
    #dbg_assign(i1 poison, !1190, !DIExpression(), !1235, ptr %8, !DIExpression(), !1232)
  tail call void @OrbitCam_Update(i32 noundef 1) #10, !dbg !1236
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1237
  %9 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1238
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !1240
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1240
  %12 = icmp eq i32 %11, 0, !dbg !1241
  %13 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1242
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !1242
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1242
  %16 = and i32 %15, -2, !dbg !1243
  %17 = zext i1 %12 to i32, !dbg !1243
  %18 = or disjoint i32 %16, %17, !dbg !1243
  store i32 %18, ptr addrspace(271) %14, align 4, !dbg !1242
  tail call void @BtlObj_UpdateAll() #10, !dbg !1244
  %19 = load i1, ptr @refStreetActive, align 4, !dbg !1245
  br i1 %19, label %20, label %179, !dbg !1247

20:                                               ; preds = %0
    #dbg_assign(i1 poison, !1248, !DIExpression(), !1191, ptr %1, !DIExpression(), !1256)
  %21 = load i32, ptr @visitObj, align 4
  %22 = icmp sgt i32 %21, -1
  br i1 %22, label %23, label %179, !dbg !1258

23:                                               ; preds = %20
  %24 = tail call ptr @BtlObj_Get(i32 noundef %21) #10, !dbg !1260
    #dbg_value(ptr addrspace(271) poison, !1251, !DIExpression(), !1256)
  %25 = tail call i32 @Port_RefWindStep() #10, !dbg !1261
    #dbg_value(float poison, !1252, !DIExpression(), !1256)
  %26 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 1) #10, !dbg !1262
  %27 = icmp eq i32 %26, 0, !dbg !1263
  br i1 %27, label %39, label %28, !dbg !1264

28:                                               ; preds = %23
  %29 = sitofp i32 %25 to float, !dbg !1261
  %30 = fmul float %29, 0x3F51DF46A0000000, !dbg !1265
    #dbg_value(float %30, !1252, !DIExpression(), !1256)
  %31 = fmul float %30, 2.000000e+00, !dbg !1266
  %32 = fadd float %31, 0xBFB9999980000000, !dbg !1267
  %33 = tail call float @Mathf_Sin(float noundef %32) #10, !dbg !1268
  %34 = fmul float %30, 3.000000e+00, !dbg !1269
  %35 = fadd float %34, 0xBFC47AE140000000, !dbg !1270
  %36 = tail call float @Mathf_Sin(float noundef %35) #10, !dbg !1271
  %37 = fmul float %36, 0x3FD1EB8500000000, !dbg !1272
  %38 = fadd float %33, %37, !dbg !1273
  br label %39, !dbg !1262

39:                                               ; preds = %28, %23
  %40 = phi float [ %38, %28 ], [ 0.000000e+00, %23 ], !dbg !1274
    #dbg_value(float %40, !1253, !DIExpression(), !1256)
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 8, float noundef 0.000000e+00, float noundef 0x3F99999980000000, float noundef 0xBFA70A3D60000000) #11, !dbg !1275
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 12, float noundef 0.000000e+00, float noundef 0xBFB3333320000000, float noundef 0x3FB1EB8500000000) #11, !dbg !1276
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 9, float noundef 0xBFA1EB8500000000, float noundef 0.000000e+00, float noundef 0x3FAEB851E0000000) #11, !dbg !1277
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 13, float noundef 0x3FC3333320000000, float noundef 0.000000e+00, float noundef 0xBFB70A3D60000000) #11, !dbg !1278
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 17, float noundef 0.000000e+00, float noundef 0xBFB1EB8500000000, float noundef 0x3FA1EB8500000000) #11, !dbg !1279
    #dbg_value(i32 18, !1254, !DIExpression(), !1256)
  br label %41, !dbg !1280

41:                                               ; preds = %41, %39
  %42 = phi i32 [ 18, %39 ], [ %43, %41 ]
    #dbg_value(i32 %42, !1254, !DIExpression(), !1256)
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef %42, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1281
  %43 = add nuw nsw i32 %42, 1, !dbg !1283
    #dbg_value(i32 %43, !1254, !DIExpression(), !1256)
  %44 = icmp eq i32 %43, 45, !dbg !1284
  br i1 %44, label %45, label %41, !dbg !1285, !llvm.loop !1286

45:                                               ; preds = %41
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 46, float noundef 0.000000e+00, float noundef 0x3FA9999980000000, float noundef 0xBF9A9FBE60000000) #11, !dbg !1289
  tail call fastcc void @refJoint(ptr noundef %24, i32 noundef 47, float noundef 0.000000e+00, float noundef 0x3F947AE140000000, float noundef 0x3F947AE140000000) #11, !dbg !1290
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1291
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %1, ptr noundef nonnull align 4 dereferenceable(16) @__const.refHostPose.jaw, i64 16, i1 false), !dbg !1292, !DIAssignID !1293
    #dbg_assign(i1 poison, !1248, !DIExpression(), !1293, ptr %1, !DIExpression(), !1256)
  %46 = load i32, ptr @refSpeech, align 4, !dbg !1294
  %47 = icmp sgt i32 %46, 0, !dbg !1296
  br i1 %47, label %48, label %54, !dbg !1297

48:                                               ; preds = %45
  %49 = call i32 @BtlObj_GetJawRot(ptr noundef %24, ptr noundef nonnull %1) #10, !dbg !1298
  %50 = icmp eq i32 %49, 0, !dbg !1299
  br i1 %50, label %54, label %51, !dbg !1300

51:                                               ; preds = %48
  %52 = load float, ptr %1, align 4, !dbg !1301
  %53 = fmul float %52, 0x3FEE666660000000, !dbg !1302
  br label %54, !dbg !1303

54:                                               ; preds = %51, %48, %45
  %55 = phi float [ %53, %51 ], [ 0.000000e+00, %48 ], [ 0.000000e+00, %45 ]
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 49, float noundef %55, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1304
    #dbg_value(i32 79, !1255, !DIExpression(), !1256)
  %56 = fmul float %40, 0x3F8A9FBE60000000
  %57 = fmul float %40, 0x3F926E9780000000
  %58 = fmul float %40, 0x3F9FBE76C0000000, !dbg !1305
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 79, float noundef %56, float noundef %57, float noundef %58) #11, !dbg !1307
    #dbg_value(i32 80, !1255, !DIExpression(), !1256)
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 80, float noundef %56, float noundef %57, float noundef %58) #11, !dbg !1307
    #dbg_value(i32 81, !1255, !DIExpression(), !1256)
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 81, float noundef %56, float noundef %57, float noundef %58) #11, !dbg !1307
    #dbg_value(i32 82, !1255, !DIExpression(), !1256)
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 82, float noundef %56, float noundef %57, float noundef %58) #11, !dbg !1307
    #dbg_value(i32 83, !1255, !DIExpression(), !1256)
  %59 = fmul float %40, 0x3FA6872B00000000, !dbg !1305
  call fastcc void @refJoint(ptr noundef %24, i32 noundef 83, float noundef %56, float noundef %57, float noundef %59) #11, !dbg !1307
    #dbg_value(i32 84, !1255, !DIExpression(), !1256)
    #dbg_value(float %40, !1308, !DIExpression(), !1326)
    #dbg_value(float 0.000000e+00, !1313, !DIExpression(), !1326)
  %60 = load ptr addrspace(271), ptr @refKeys, align 4, !dbg !1328
  %61 = icmp ne ptr addrspace(271) %60, null, !dbg !1329
  %62 = load i32, ptr @refSpeech, align 4
  %63 = icmp sgt i32 %62, 0
  %64 = select i1 %61, i1 %63, i1 false, !dbg !1330
  br i1 %64, label %65, label %101, !dbg !1330

65:                                               ; preds = %54
  %66 = load i32, ptr @refKeyCount, align 4
  %67 = load i32, ptr @refLipFrame, align 4
  %68 = call i32 @llvm.smax.i32(i32 %66, i32 1), !dbg !1331
  %69 = add nsw i32 %68, -1, !dbg !1331
  br label %70, !dbg !1331

70:                                               ; preds = %73, %65
  %71 = phi i32 [ %74, %73 ], [ 0, %65 ], !dbg !1332
    #dbg_value(i32 %71, !1314, !DIExpression(), !1332)
  %72 = icmp eq i32 %71, %69, !dbg !1333
  br i1 %72, label %80, label %73, !dbg !1331

73:                                               ; preds = %70
  %74 = add nuw nsw i32 %71, 1, !dbg !1334
  %75 = shl nsw i32 %74, 2, !dbg !1335
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 %75, !dbg !1335
  %77 = load i16, ptr addrspace(271) %76, align 2, !dbg !1335
  %78 = zext i16 %77 to i32, !dbg !1335
  %79 = icmp slt i32 %67, %78, !dbg !1336
  br i1 %79, label %80, label %70, !dbg !1337

80:                                               ; preds = %73, %70
  %81 = phi i32 [ %69, %70 ], [ %71, %73 ], !dbg !1332
  %82 = shl nuw nsw i32 %81, 2, !dbg !1338
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 %82, !dbg !1338
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 2, !dbg !1338
  %85 = load i16, ptr addrspace(271) %84, align 2, !dbg !1338
  %86 = icmp eq i16 %85, 0, !dbg !1340
  br i1 %86, label %97, label %87, !dbg !1341

87:                                               ; preds = %80
  %88 = load i16, ptr addrspace(271) %83, align 2, !dbg !1342
  %89 = zext i16 %88 to i32, !dbg !1342
  %90 = sub nsw i32 %67, %89, !dbg !1343
  %91 = sitofp i32 %90 to float, !dbg !1344
  %92 = fmul float %91, 0x3FD9999980000000, !dbg !1345
  %93 = call float @Mathf_Sin(float noundef %92) #10, !dbg !1346
  %94 = fmul float %93, 0x3FD147AE00000000, !dbg !1347
  %95 = fadd float %94, 0x3FE51EB840000000, !dbg !1348
    #dbg_value(float %95, !1313, !DIExpression(), !1326)
  %96 = load i32, ptr @refLipFrame, align 4, !dbg !1349
  br label %97, !dbg !1350

97:                                               ; preds = %87, %80
  %98 = phi i32 [ %96, %87 ], [ %67, %80 ], !dbg !1349
  %99 = phi float [ %95, %87 ], [ 0.000000e+00, %80 ], !dbg !1326
    #dbg_value(float %99, !1313, !DIExpression(), !1326)
  %100 = add nsw i32 %98, 2, !dbg !1351
  store i32 %100, ptr @refLipFrame, align 4, !dbg !1352
  br label %101, !dbg !1353

101:                                              ; preds = %97, %54
  %102 = phi float [ %99, %97 ], [ 0.000000e+00, %54 ], !dbg !1326
    #dbg_value(float %102, !1313, !DIExpression(), !1326)
  %103 = load float, ptr @refAperture, align 4, !dbg !1354
  %104 = fsub float %102, %103, !dbg !1355
  %105 = fmul float %104, 0x3FDCCCCCC0000000, !dbg !1356
  %106 = fadd float %103, %105, !dbg !1357
  store float %106, ptr @refAperture, align 4, !dbg !1358
  %107 = load i32, ptr getelementptr inbounds nuw (i8, ptr @visitFiles, i64 4), align 4, !dbg !1359
  %108 = icmp eq i32 %107, 1099872, !dbg !1361
  br i1 %108, label %109, label %173, !dbg !1362

109:                                              ; preds = %101
  %110 = load ptr addrspace(271), ptr @visitFiles, align 16, !dbg !1363
    #dbg_value(ptr addrspace(271) %110, !1317, !DIExpression(), !1326)
  %111 = fcmp olt float %106, 0x3FC70A3D60000000, !dbg !1364
  %112 = fcmp olt float %106, 0x3FE4CCCCC0000000, !dbg !1365
  %113 = select i1 %112, float 1.562500e-01, float 3.125000e-01, !dbg !1365
  %114 = select i1 %111, float 0.000000e+00, float %113, !dbg !1365
    #dbg_value(i32 poison, !1318, !DIExpression(), !1326)
    #dbg_value(i32 0, !1319, !DIExpression(), !1326)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 258464
  br label %116, !dbg !1366

116:                                              ; preds = %116, %109
  %117 = phi i64 [ 0, %109 ], [ %138, %116 ]
    #dbg_value(i64 %117, !1319, !DIExpression(), !1326)
  %118 = getelementptr inbounds nuw %struct.anon.1, ptr @refMouthUV, i64 %117, !dbg !1367
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 4, !dbg !1370
  %120 = load float, ptr %119, align 4, !dbg !1370
  %121 = fadd float %114, %120, !dbg !1371
  %122 = load i32, ptr %118, align 8, !dbg !1372
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 %122, !dbg !1373
  store float %121, ptr addrspace(271) %123, align 4, !dbg !1374
    #dbg_value(i64 %117, !1319, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1326)
  %124 = getelementptr inbounds nuw %struct.anon.1, ptr @refMouthUV, i64 %117, !dbg !1367
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 8, !dbg !1367
  %126 = getelementptr inbounds nuw i8, ptr %124, i64 12, !dbg !1370
  %127 = load float, ptr %126, align 4, !dbg !1370
  %128 = fadd float %114, %127, !dbg !1375
  %129 = load i32, ptr %125, align 8, !dbg !1372
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 %129, !dbg !1373
  store float %128, ptr addrspace(271) %130, align 4, !dbg !1376
    #dbg_value(i64 %117, !1319, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1326)
  %131 = getelementptr inbounds nuw %struct.anon.1, ptr @refMouthUV, i64 %117, !dbg !1367
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 16, !dbg !1367
  %133 = getelementptr inbounds nuw i8, ptr %131, i64 20, !dbg !1370
  %134 = load float, ptr %133, align 4, !dbg !1370
  %135 = fadd float %114, %134, !dbg !1377
  %136 = load i32, ptr %132, align 8, !dbg !1372
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 %136, !dbg !1373
  store float %135, ptr addrspace(271) %137, align 4, !dbg !1378
  %138 = add nuw nsw i64 %117, 3, !dbg !1379
    #dbg_value(i64 %138, !1319, !DIExpression(), !1326)
  %139 = icmp eq i64 %138, 234, !dbg !1380
  br i1 %139, label %140, label %116, !dbg !1381, !llvm.loop !1382

140:                                              ; preds = %116, %155
  %141 = phi i64 [ %171, %155 ], [ 0, %116 ]
    #dbg_value(i64 %141, !1320, !DIExpression(), !1326)
  %142 = getelementptr inbounds nuw %struct.RefDeform, ptr @facialVerts, i64 %141, !dbg !1385
  %143 = addrspacecast ptr %142 to ptr addrspace(271), !dbg !1386
    #dbg_value(ptr addrspace(271) %143, !1321, !DIExpression(), !1387)
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !1388
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 %144, !dbg !1389
    #dbg_value(ptr addrspace(271) %145, !1325, !DIExpression(), !1387)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 24, !dbg !1390
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1390
  %148 = fcmp une float %147, 0.000000e+00, !dbg !1392
  br i1 %148, label %149, label %155, !dbg !1393

149:                                              ; preds = %140
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 20, !dbg !1394
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !1394
  %152 = fmul float %106, %147, !dbg !1395
  %153 = fsub float %151, %152, !dbg !1396
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 8, !dbg !1397
  store float %153, ptr addrspace(271) %154, align 4, !dbg !1398
  br label %155, !dbg !1397

155:                                              ; preds = %149, %140
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4, !dbg !1399
  %157 = load float, ptr addrspace(271) %156, align 4, !dbg !1399
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 12, !dbg !1400
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !1400
  %160 = fmul float %40, %159, !dbg !1401
  %161 = fadd float %157, %160, !dbg !1402
  store float %161, ptr addrspace(271) %145, align 4, !dbg !1403
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 8, !dbg !1404
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1404
  %164 = fmul float %160, 0x3FD6666660000000, !dbg !1405
  %165 = fadd float %163, %164, !dbg !1406
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !1407
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !1407
  %168 = fmul float %106, %167, !dbg !1408
  %169 = fadd float %165, %168, !dbg !1409
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 4, !dbg !1410
  store float %169, ptr addrspace(271) %170, align 4, !dbg !1411
  %171 = add nuw nsw i64 %141, 1, !dbg !1412
    #dbg_value(i64 %171, !1320, !DIExpression(), !1326)
  %172 = icmp eq i64 %171, 1131, !dbg !1413
  br i1 %172, label %173, label %140, !dbg !1414, !llvm.loop !1415

173:                                              ; preds = %155, %101
  call void @BtlObjPose_CalcMatrices(ptr noundef %24) #10, !dbg !1418
  %174 = load i32, ptr @refSpeech, align 4, !dbg !1419
  %175 = icmp sgt i32 %174, 0, !dbg !1421
  br i1 %175, label %176, label %178, !dbg !1422

176:                                              ; preds = %173
  %177 = add nsw i32 %174, -1, !dbg !1423
  store i32 %177, ptr @refSpeech, align 4, !dbg !1424
  br label %178, !dbg !1425

178:                                              ; preds = %176, %173
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1426
  br label %179, !dbg !1426

179:                                              ; preds = %178, %20, %0
  %180 = load i32, ptr @sChrViewDynamic, align 4, !dbg !1427
  %181 = icmp ne i32 %180, 0, !dbg !1428
  %182 = load i32, ptr @sChrViewFitPending, align 4
  %183 = icmp ne i32 %182, 0
  %184 = select i1 %181, i1 %183, i1 false, !dbg !1429
  br i1 %184, label %185, label %473, !dbg !1429

185:                                              ; preds = %179
  %186 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1430
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 60, !dbg !1431
  %188 = load ptr addrspace(271), ptr addrspace(271) %187, align 4, !dbg !1431
  %189 = icmp eq ptr addrspace(271) %188, null, !dbg !1432
  br i1 %189, label %473, label %190, !dbg !1433

190:                                              ; preds = %185
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 52, !dbg !1434
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !1434
  %193 = icmp eq i32 %192, 0, !dbg !1435
  br i1 %193, label %473, label %194, !dbg !1436

194:                                              ; preds = %190
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 4, !dbg !1437
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !1437
  %197 = call ptr @BtlObj_Get(i32 noundef %196) #10, !dbg !1438
  %198 = addrspacecast ptr %197 to ptr addrspace(271), !dbg !1439
    #dbg_value(ptr addrspace(271) %198, !1130, !DIExpression(), !1440)
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2804, !dbg !1441
    #dbg_value(ptr addrspace(271) %199, !1133, !DIExpression(), !1440)
  %200 = call float @Port_WideFactor() #10, !dbg !1442
    #dbg_value(float %200, !1136, !DIExpression(), !1440)
  %201 = call ptr @BtlObj_GetNode(ptr noundef %197, i32 noundef 11) #10, !dbg !1443
  %202 = addrspacecast ptr %201 to ptr addrspace(271), !dbg !1444
    #dbg_value(ptr addrspace(271) %202, !1141, !DIExpression(), !1440)
  %203 = call ptr @BtlObj_GetNode(ptr noundef %197, i32 noundef 15) #10, !dbg !1445
  %204 = addrspacecast ptr %203 to ptr addrspace(271), !dbg !1446
    #dbg_value(ptr addrspace(271) %204, !1142, !DIExpression(), !1440)
  %205 = icmp ne ptr addrspace(271) %202, null, !dbg !1447
  %206 = icmp ne ptr addrspace(271) %204, null
  %207 = select i1 %205, i1 %206, i1 false, !dbg !1448
  br i1 %207, label %208, label %281, !dbg !1448

208:                                              ; preds = %194
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2820, !dbg !1449
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !1450
    #dbg_value(float %210, !1146, !DIExpression(), !1451)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2808, !dbg !1452
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !1453
    #dbg_value(float %212, !1148, !DIExpression(), !1451)
  %213 = fsub float %210, %212, !dbg !1454
  %214 = call fastcc float @ChrView_FootBottom(ptr noundef %197, ptr noundef %203, i32 noundef 15, float noundef %213) #11, !dbg !1455
    #dbg_value(float %214, !1149, !DIExpression(), !1451)
  %215 = load float, ptr addrspace(271) %209, align 4, !dbg !1456
  %216 = load float, ptr addrspace(271) %211, align 4, !dbg !1457
  %217 = fsub float %215, %216, !dbg !1458
  %218 = call fastcc float @ChrView_FootBottom(ptr noundef %197, ptr noundef %201, i32 noundef 11, float noundef %217) #11, !dbg !1459
    #dbg_value(float %218, !1150, !DIExpression(), !1451)
    #dbg_value(float %218, !1460, !DIExpression(), !1470)
    #dbg_value(float %214, !1465, !DIExpression(), !1470)
    #dbg_value(float %212, !1466, !DIExpression(), !1470)
    #dbg_value(float %210, !1467, !DIExpression(), !1470)
    #dbg_value(float %213, !1468, !DIExpression(), !1470)
  %219 = fcmp ogt float %218, %214, !dbg !1472
  %220 = select i1 %219, float %218, float %214, !dbg !1473
    #dbg_value(float %220, !1469, !DIExpression(), !1470)
  %221 = fcmp ogt float %213, 0x3F847AE140000000, !dbg !1474
  %222 = fcmp olt float %213, 1.000000e+05
  %223 = and i1 %221, %222, !dbg !1476
  %224 = call float @llvm.fabs.f32(float %218), !dbg !1476
  %225 = fcmp olt float %224, 1.000000e+05, !dbg !1476
  %226 = and i1 %223, %225, !dbg !1476
  %227 = call float @llvm.fabs.f32(float %214), !dbg !1476
  %228 = fcmp olt float %227, 1.000000e+05, !dbg !1476
  %229 = and i1 %228, %226, !dbg !1476
  br i1 %229, label %230, label %241, !dbg !1476

230:                                              ; preds = %208
  %231 = fmul float %213, 0x3FB9999980000000, !dbg !1477
  %232 = fsub float %212, %231, !dbg !1479
  %233 = fcmp ult float %220, %232, !dbg !1480
  br i1 %233, label %241, label %234, !dbg !1481

234:                                              ; preds = %230
  %235 = fadd float %210, %231, !dbg !1482
  %236 = fcmp ugt float %220, %235, !dbg !1483
  %237 = fcmp ole float %220, 5.000000e-01
  %238 = or i1 %237, %236, !dbg !1484
  %239 = fsub float 0xBFA9999980000000, %220
  %240 = select i1 %238, float 0.000000e+00, float %239, !dbg !1484
  br label %241, !dbg !1484

241:                                              ; preds = %208, %230, %234
  %242 = phi float [ 0.000000e+00, %208 ], [ 0.000000e+00, %230 ], [ %240, %234 ], !dbg !1470
    #dbg_value(float %242, !1143, !DIExpression(), !1485)
  %243 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1486
  %244 = icmp eq i32 %243, 187, !dbg !1487
  %245 = fcmp oeq float %242, 0.000000e+00
  %246 = select i1 %244, i1 %245, i1 false, !dbg !1488
  br i1 %246, label %247, label %263, !dbg !1488

247:                                              ; preds = %241
  %248 = load float, ptr addrspace(271) %209, align 4, !dbg !1489
  %249 = load float, ptr addrspace(271) %211, align 4, !dbg !1490
  %250 = fsub float %248, %249, !dbg !1491
  %251 = call fastcc float @ChrView_FootBottom(ptr noundef %197, ptr noundef %201, i32 noundef 11, float noundef %250) #11, !dbg !1492
    #dbg_value(float %251, !1151, !DIExpression(), !1493)
  %252 = load float, ptr addrspace(271) %209, align 4, !dbg !1494
  %253 = load float, ptr addrspace(271) %211, align 4, !dbg !1495
  %254 = fsub float %252, %253, !dbg !1496
  %255 = call fastcc float @ChrView_FootBottom(ptr noundef %197, ptr noundef %203, i32 noundef 15, float noundef %254) #11, !dbg !1497
    #dbg_value(float %255, !1154, !DIExpression(), !1493)
  %256 = fcmp ogt float %251, %255, !dbg !1498
  %257 = select i1 %256, float %251, float %255, !dbg !1499
    #dbg_value(float %257, !1155, !DIExpression(), !1493)
  %258 = fcmp olt float %257, -5.000000e-01, !dbg !1500
  %259 = fcmp ogt float %257, -1.000000e+03
  %260 = and i1 %258, %259, !dbg !1502
  %261 = fsub float 0xBFA9999980000000, %257
  %262 = select i1 %260, float %261, float %242, !dbg !1502
    #dbg_value(float %262, !1143, !DIExpression(), !1485)
  br label %263, !dbg !1503

263:                                              ; preds = %247, %241
  %264 = phi float [ %262, %247 ], [ %242, %241 ], !dbg !1485
    #dbg_value(float %264, !1143, !DIExpression(), !1485)
  %265 = fcmp une float %264, 0.000000e+00, !dbg !1504
  br i1 %265, label %266, label %281, !dbg !1505

266:                                              ; preds = %263
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1506
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2388, !dbg !1507
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !1508
  %269 = fadd float %264, %268, !dbg !1509
  store float %269, ptr addrspace(271) %267, align 4, !dbg !1510
  call void @BtlObjXf_Update(ptr noundef %197) #10, !dbg !1511
  call void @BtlObjPose_CalcMatrices(ptr noundef %197) #10, !dbg !1512
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2624, !dbg !1513
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !1514
  call void @BtlObj_UpdateBounds(ptr noundef %197, ptr noundef %271) #10, !dbg !1515
  call void @OrbitCam_GetTarget(ptr noundef nonnull %2) #10, !dbg !1516
  %272 = load float, ptr %2, align 4, !dbg !1517
  %273 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1518
  %274 = load float, ptr %273, align 4, !dbg !1518
  %275 = fadd float %264, %274, !dbg !1519
  %276 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1520
  %277 = load float, ptr %276, align 4, !dbg !1520
  call void @OrbitCam_SetTarget(float noundef %272, float noundef %275, float noundef %277) #10, !dbg !1521
  call void @OrbitCam_Update(i32 noundef 0) #10, !dbg !1522
  %278 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1523
  %279 = fmul float %264, 1.000000e+02, !dbg !1524
  %280 = fptosi float %279 to i32, !dbg !1525
  call void @Port_ModSelectTrace(i32 noundef 6, i32 noundef %278, i32 noundef %280) #10, !dbg !1526
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1527
  br label %281, !dbg !1528

281:                                              ; preds = %263, %266, %194
  %282 = load i32, ptr @sChrViewTournament, align 4, !dbg !1529
  %283 = icmp eq i32 %282, 0, !dbg !1530
  br i1 %283, label %303, label %284, !dbg !1531

284:                                              ; preds = %281
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1532
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1533
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) @__const.Port_RefDraw.probe, i64 16, i1 false), !dbg !1534, !DIAssignID !1535
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1535, ptr %4, !DIExpression(), !1229)
  %285 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 48) #10, !dbg !1536
  %286 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %4, ptr noundef nonnull %3) #10, !dbg !1537
  %287 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1538
  %288 = load float, ptr %287, align 4, !dbg !1538
  %289 = fcmp ogt float %288, -9.990000e+02, !dbg !1540
  %290 = fcmp olt float %288, 1.000000e+04
  %291 = and i1 %289, %290, !dbg !1541
  br i1 %291, label %292, label %302, !dbg !1541

292:                                              ; preds = %284
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2388, !dbg !1542
  %294 = load float, ptr addrspace(271) %293, align 4, !dbg !1544
  %295 = fadd float %288, %294, !dbg !1545
  store float %295, ptr addrspace(271) %293, align 4, !dbg !1546
  call void @BtlObjXf_Update(ptr noundef %197) #10, !dbg !1547
  call void @BtlObjPose_CalcMatrices(ptr noundef %197) #10, !dbg !1548
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2624, !dbg !1549
  %297 = addrspacecast ptr addrspace(271) %296 to ptr, !dbg !1550
  call void @BtlObj_UpdateBounds(ptr noundef %197, ptr noundef %297) #10, !dbg !1551
  %298 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1552
  %299 = load float, ptr %287, align 4, !dbg !1553
  %300 = fmul float %299, 1.000000e+02, !dbg !1554
  %301 = fptosi float %300 to i32, !dbg !1555
  call void @Port_ModSelectTrace(i32 noundef 6, i32 noundef %298, i32 noundef %301) #10, !dbg !1556
  br label %302, !dbg !1557

302:                                              ; preds = %292, %284
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1558
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1558
  br label %303, !dbg !1559

303:                                              ; preds = %302, %281
    #dbg_value(i64 0, !1169, !DIExpression(), !1560)
  %304 = load float, ptr addrspace(271) %199, align 4, !dbg !1561
    #dbg_value(float %304, !1137, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1440)
    #dbg_value(i64 1, !1169, !DIExpression(), !1560)
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2808, !dbg !1563
  %306 = load float, ptr addrspace(271) %305, align 4, !dbg !1564
    #dbg_value(float %306, !1137, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1440)
    #dbg_value(i64 2, !1169, !DIExpression(), !1560)
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2812, !dbg !1563
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !1565
    #dbg_value(float %308, !1137, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1440)
    #dbg_value(i64 3, !1169, !DIExpression(), !1560)
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2816, !dbg !1563
  %310 = load float, ptr addrspace(271) %309, align 4, !dbg !1566
    #dbg_value(float %310, !1137, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1440)
    #dbg_value(i64 4, !1169, !DIExpression(), !1560)
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2820, !dbg !1563
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1567
    #dbg_value(float %312, !1137, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1440)
    #dbg_value(i64 5, !1169, !DIExpression(), !1560)
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2824, !dbg !1563
  %314 = load float, ptr addrspace(271) %313, align 4, !dbg !1568
    #dbg_value(float %314, !1137, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1440)
    #dbg_value(i64 6, !1169, !DIExpression(), !1560)
  %315 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1569
  switch i32 %315, label %316 [
    i32 170, label %319
    i32 161, label %319
  ], !dbg !1570

316:                                              ; preds = %303
  %317 = add i32 %315, -302, !dbg !1571
  %318 = icmp ult i32 %317, 7, !dbg !1571
  br i1 %318, label %319, label %351, !dbg !1571

319:                                              ; preds = %303, %303, %316
  %320 = call ptr @BtlObj_GetNode(ptr noundef %197, i32 noundef 48) #10, !dbg !1572
  %321 = addrspacecast ptr %320 to ptr addrspace(271), !dbg !1573
    #dbg_value(ptr addrspace(271) %321, !1171, !DIExpression(), !1574)
  %322 = icmp ne ptr addrspace(271) %321, null, !dbg !1575
  %323 = and i1 %205, %322, !dbg !1576
  %324 = select i1 %323, i1 %206, i1 false, !dbg !1576
  br i1 %324, label %325, label %351, !dbg !1576

325:                                              ; preds = %319
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 68, !dbg !1577
  %327 = load float, ptr addrspace(271) %326, align 4, !dbg !1577
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 68, !dbg !1578
  %329 = load float, ptr addrspace(271) %328, align 4, !dbg !1578
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 68, !dbg !1579
  %331 = load float, ptr addrspace(271) %330, align 4, !dbg !1579
    #dbg_value(ptr undef, !1211, !DIExpression(), !1223)
    #dbg_value(float %327, !1216, !DIExpression(), !1223)
    #dbg_value(float %329, !1217, !DIExpression(), !1223)
    #dbg_value(float %331, !1218, !DIExpression(), !1223)
  %332 = fcmp ogt float %329, %331, !dbg !1580
  %333 = select i1 %332, float %329, float %331, !dbg !1581
    #dbg_value(float %333, !1219, !DIExpression(), !1223)
  %334 = fsub float %333, %327, !dbg !1582
    #dbg_value(float %334, !1220, !DIExpression(), !1223)
  %335 = fcmp ogt float %334, 5.000000e-01, !dbg !1583
  %336 = fcmp olt float %334, 5.000000e+01
  %337 = and i1 %335, %336, !dbg !1585
  %338 = fcmp ogt float %327, -1.000000e+05
  %339 = and i1 %338, %337, !dbg !1585
  %340 = fcmp olt float %333, 1.000000e+05
  %341 = and i1 %340, %339, !dbg !1585
  br i1 %341, label %342, label %351, !dbg !1585

342:                                              ; preds = %325
  %343 = fmul float %334, 0x3FE9999980000000, !dbg !1586
  %344 = fsub float %327, %343, !dbg !1587
    #dbg_value(float %344, !1221, !DIExpression(), !1223)
  %345 = fmul float %334, 0x3FC47AE140000000, !dbg !1588
  %346 = fadd float %333, %345, !dbg !1589
    #dbg_value(float %346, !1222, !DIExpression(), !1223)
  %347 = fcmp olt float %306, %344, !dbg !1590
  %348 = select i1 %347, float %344, float %306, !dbg !1592
    #dbg_value(float %348, !1137, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1440)
  %349 = fcmp ogt float %312, %346, !dbg !1593
  br i1 %349, label %350, label %351, !dbg !1595

350:                                              ; preds = %342
    #dbg_value(float %346, !1137, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1440)
  br label %351, !dbg !1596

351:                                              ; preds = %342, %350, %325, %319, %316
  %352 = phi float [ %348, %350 ], [ %348, %342 ], [ %306, %325 ], [ %306, %319 ], [ %306, %316 ], !dbg !1440
  %353 = phi float [ %346, %350 ], [ %312, %342 ], [ %312, %325 ], [ %312, %319 ], [ %312, %316 ], !dbg !1440
    #dbg_value(float %353, !1137, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1440)
    #dbg_value(float %352, !1137, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1440)
    #dbg_value(ptr undef, !1192, !DIExpression(), !1209)
    #dbg_value(ptr undef, !1201, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1209)
    #dbg_value(float %200, !1202, !DIExpression(), !1209)
    #dbg_value(ptr poison, !1203, !DIExpression(), !1209)
    #dbg_value(ptr poison, !1204, !DIExpression(), !1209)
    #dbg_value(i64 0, !1208, !DIExpression(), !1209)
  %354 = fcmp ogt float %304, -1.000000e+05, !dbg !1597
  br i1 %354, label %370, label %468, !dbg !1600

355:                                              ; preds = %370
  %356 = fcmp olt float %353, 1.000000e+05, !dbg !1601
  %357 = fcmp oge float %353, %352
  %358 = and i1 %356, %357, !dbg !1602
    #dbg_value(i64 1, !1208, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1209)
    #dbg_value(i64 2, !1208, !DIExpression(), !1209)
  %359 = fcmp ogt float %308, -1.000000e+05
  %360 = select i1 %358, i1 %359, i1 false, !dbg !1602
  br i1 %360, label %361, label %468, !dbg !1602

361:                                              ; preds = %355
  %362 = fcmp uge float %314, 1.000000e+05, !dbg !1603
  %363 = fcmp ult float %314, %308
  %364 = or i1 %362, %363, !dbg !1604
    #dbg_value(i64 2, !1208, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1209)
  br i1 %364, label %468, label %365, !dbg !1604

365:                                              ; preds = %361
    #dbg_value(i64 3, !1208, !DIExpression(), !1209)
  %366 = fsub float %353, %352, !dbg !1605
    #dbg_value(float %366, !1205, !DIExpression(), !1209)
    #dbg_value(float poison, !1206, !DIExpression(), !1209)
    #dbg_value(float poison, !1207, !DIExpression(), !1209)
  %367 = fcmp olt float %366, 1.000000e+00, !dbg !1606
  %368 = fcmp ogt float %366, 1.000000e+04
  %369 = or i1 %367, %368, !dbg !1608
  br i1 %369, label %468, label %376, !dbg !1608

370:                                              ; preds = %351
    #dbg_value(ptr undef, !1201, !DIExpression(), !1209)
  %371 = fcmp olt float %310, 1.000000e+05, !dbg !1609
  %372 = fcmp oge float %310, %304
  %373 = and i1 %371, %372, !dbg !1610
    #dbg_value(i64 0, !1208, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1209)
    #dbg_value(i64 1, !1208, !DIExpression(), !1209)
  %374 = fcmp ogt float %352, -1.000000e+05
  %375 = select i1 %373, i1 %374, i1 false, !dbg !1610
  br i1 %375, label %355, label %468, !dbg !1610

376:                                              ; preds = %365
  %377 = fsub float %314, %308, !dbg !1611
    #dbg_value(float %377, !1207, !DIExpression(), !1209)
  %378 = fsub float %310, %304, !dbg !1612
    #dbg_value(float %378, !1206, !DIExpression(), !1209)
  %379 = fcmp ogt float %200, 5.000000e-01, !dbg !1613
  %380 = fcmp olt float %200, 4.000000e+00
  %381 = and i1 %379, %380, !dbg !1615
    #dbg_value(float poison, !1202, !DIExpression(), !1209)
  %382 = fmul float %200, 0x3FE6666660000000, !dbg !1616
  %383 = select i1 %381, float %382, float 0x3FE6666660000000, !dbg !1615
  %384 = fdiv float %378, %383, !dbg !1617
    #dbg_value(float %384, !1206, !DIExpression(), !1209)
  %385 = fcmp ogt float %366, %384, !dbg !1618
  %386 = select i1 %385, float %366, float %384, !dbg !1619
  %387 = fmul float %386, 0x4004CCCCC0000000, !dbg !1620
  %388 = fmul float %377, 5.000000e-01, !dbg !1621
  %389 = fadd float %387, %388, !dbg !1622
    #dbg_value(float %389, !1134, !DIExpression(), !1440)
  %390 = fadd float %352, %353, !dbg !1623
  %391 = fmul float %390, 5.000000e-01, !dbg !1624
  %392 = fmul float %366, 0x3FA9999980000000, !dbg !1625
  %393 = fadd float %392, %391, !dbg !1626
    #dbg_value(float %393, !1135, !DIExpression(), !1440)
  %394 = fcmp ule float %389, 1.000000e+00, !dbg !1627
  %395 = fcmp uge float %389, 1.000000e+05, !dbg !1628
  %396 = or i1 %394, %395, !dbg !1629
  br i1 %396, label %468, label %397, !dbg !1630

397:                                              ; preds = %376
  %398 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1631
  %399 = add i32 %398, -275, !dbg !1632
  %400 = icmp ult i32 %399, 2, !dbg !1632
  %401 = load float, ptr addrspace(271) %199, align 4, !dbg !1633
  br i1 %400, label %402, label %443, !dbg !1632

402:                                              ; preds = %397
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2820, !dbg !1634
  %404 = load float, ptr addrspace(271) %403, align 4, !dbg !1634
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2808, !dbg !1635
  %406 = load float, ptr addrspace(271) %405, align 4, !dbg !1635
  %407 = fsub float %404, %406, !dbg !1636
    #dbg_value(float %407, !1174, !DIExpression(), !1637)
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2816, !dbg !1638
  %409 = load float, ptr addrspace(271) %408, align 4, !dbg !1638
  %410 = fsub float %409, %401, !dbg !1639
  %411 = fdiv float %410, %382, !dbg !1640
    #dbg_value(float %411, !1179, !DIExpression(), !1637)
  %412 = fcmp ogt float %407, %411, !dbg !1641
  %413 = select i1 %412, float %407, float %411, !dbg !1642
  %414 = fmul float %413, 0x3FFE666660000000, !dbg !1643
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2824, !dbg !1644
  %416 = load float, ptr addrspace(271) %415, align 4, !dbg !1644
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2812, !dbg !1645
  %418 = load float, ptr addrspace(271) %417, align 4, !dbg !1645
  %419 = fsub float %416, %418, !dbg !1646
  %420 = fmul float %419, 0x3FC3333320000000, !dbg !1647
  %421 = fadd float %420, %414, !dbg !1648
    #dbg_value(float %421, !1134, !DIExpression(), !1440)
  %422 = icmp eq i32 %398, 275, !dbg !1649
  %423 = fcmp ogt float %421, 1.000000e+02
  %424 = select i1 %422, i1 %423, i1 false, !dbg !1650
  br i1 %424, label %425, label %443, !dbg !1650

425:                                              ; preds = %402
  %426 = fdiv float 1.000000e+02, %421, !dbg !1651
    #dbg_value(float %426, !1180, !DIExpression(), !1652)
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2592, !dbg !1653
  %428 = load float, ptr addrspace(271) %427, align 4, !dbg !1654
  %429 = fmul float %426, %428, !dbg !1655
  store float %429, ptr addrspace(271) %427, align 4, !dbg !1656
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2388, !dbg !1657
  %431 = load float, ptr addrspace(271) %430, align 4, !dbg !1658
  %432 = fmul float %426, %431, !dbg !1659
  store float %432, ptr addrspace(271) %430, align 4, !dbg !1660
  call void @BtlObjXf_Update(ptr noundef %197) #10, !dbg !1661
  call void @BtlObjPose_CalcMatrices(ptr noundef %197) #10, !dbg !1662
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2624, !dbg !1663
  %434 = addrspacecast ptr addrspace(271) %433 to ptr, !dbg !1664
  call void @BtlObj_UpdateBounds(ptr noundef %197, ptr noundef %434) #10, !dbg !1665
    #dbg_value(float 1.000000e+02, !1134, !DIExpression(), !1440)
  %435 = load float, ptr addrspace(271) %405, align 4, !dbg !1666
  %436 = load float, ptr addrspace(271) %403, align 4, !dbg !1667
  %437 = fadd float %435, %436, !dbg !1668
  %438 = fmul float %437, 5.000000e-01, !dbg !1669
  %439 = fsub float %436, %435, !dbg !1670
  %440 = fmul float %439, 0x3FA9999980000000, !dbg !1671
  %441 = fadd float %438, %440, !dbg !1672
    #dbg_value(float %441, !1135, !DIExpression(), !1440)
  %442 = load float, ptr addrspace(271) %199, align 4, !dbg !1633
  br label %443, !dbg !1673

443:                                              ; preds = %397, %425, %402
  %444 = phi float [ %442, %425 ], [ %401, %402 ], [ %401, %397 ], !dbg !1633
  %445 = phi float [ 1.000000e+02, %425 ], [ %421, %402 ], [ %389, %397 ], !dbg !1674
  %446 = phi float [ %441, %425 ], [ %393, %402 ], [ %393, %397 ]
    #dbg_value(float %446, !1135, !DIExpression(), !1440)
    #dbg_value(float %445, !1134, !DIExpression(), !1440)
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2816, !dbg !1675
  %448 = load float, ptr addrspace(271) %447, align 4, !dbg !1675
  %449 = fadd float %444, %448, !dbg !1676
  %450 = fmul float %449, 5.000000e-01, !dbg !1677
  %451 = fmul float %445, 0x3FD0D4FDE0000000, !dbg !1678
  %452 = fmul float %200, %451, !dbg !1679
  %453 = load i32, ptr @sStagePreviewId, align 4, !dbg !1680
  %454 = icmp eq i32 %453, 41, !dbg !1681
  %455 = select i1 %454, i32 -1, i32 1, !dbg !1680
  %456 = sitofp i32 %455 to float, !dbg !1682
  %457 = fmul float %452, %456, !dbg !1683
  %458 = fadd float %450, %457, !dbg !1684
  %459 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2812, !dbg !1685
  %460 = load float, ptr addrspace(271) %459, align 4, !dbg !1685
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 2824, !dbg !1686
  %462 = load float, ptr addrspace(271) %461, align 4, !dbg !1686
  %463 = fadd float %460, %462, !dbg !1687
  %464 = fmul float %463, 5.000000e-01, !dbg !1688
  call void @OrbitCam_SetTarget(float noundef %458, float noundef %446, float noundef %464) #10, !dbg !1689
  call void @OrbitCam_SetDist(float noundef %445) #10, !dbg !1690
  call void @OrbitCam_SetDistRange(float noundef %445, float noundef %445) #10, !dbg !1691
  call void @OrbitCam_Update(i32 noundef 0) #10, !dbg !1692
  %465 = load i32, ptr @sChrViewFitChara, align 4, !dbg !1693
  %466 = fmul float %445, 1.000000e+02, !dbg !1694
  %467 = fptosi float %466 to i32, !dbg !1695
  call void @Port_ModSelectTrace(i32 noundef 5, i32 noundef %465, i32 noundef %467) #10, !dbg !1696
  br label %471, !dbg !1697

468:                                              ; preds = %351, %370, %355, %361, %365, %376
  %469 = load i32, ptr @sChrViewFitPending, align 4, !dbg !1698
  %470 = add nsw i32 %469, -1, !dbg !1699
  br label %471

471:                                              ; preds = %468, %443
  %472 = phi i32 [ %470, %468 ], [ 0, %443 ], !dbg !1700
  store i32 %472, ptr @sChrViewFitPending, align 4, !dbg !1700
  br label %473, !dbg !1701

473:                                              ; preds = %471, %190, %185, %179
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !1702
  %474 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1703
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %474, i32 52, !dbg !1706
  %476 = load i32, ptr addrspace(271) %475, align 4, !dbg !1707
  %477 = icmp eq i32 %476, 0, !dbg !1708
  br i1 %477, label %501, label %478, !dbg !1709

478:                                              ; preds = %473
  call void @BtlObj_UpdateVisibility(i32 noundef 0) #10, !dbg !1710
  call void @BtlObj_FinishVisibility(i32 noundef 0) #10, !dbg !1711
  call void @BtlStage_Update() #10, !dbg !1712
  %479 = load i32, ptr @sStagePreviewFile, align 4, !dbg !1713
  %480 = icmp slt i32 %479, 0, !dbg !1715
  br i1 %480, label %481, label %482, !dbg !1716

481:                                              ; preds = %478
  call void @BtlScene_Update() #10, !dbg !1717
  br label %482, !dbg !1717

482:                                              ; preds = %481, %478
  %483 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1718
    #dbg_value(ptr addrspace(271) %483, !1092, !DIExpression(), !1719)
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1720
  call void @Gfx_MarkPass(i32 noundef 1) #10, !dbg !1721
  %484 = addrspacecast ptr addrspace(271) %483 to ptr, !dbg !1722
  call void @StgModel_Cull(ptr noundef %484) #10, !dbg !1723
  %485 = load i1, ptr @refStreetActive, align 4, !dbg !1724
  br i1 %485, label %487, label %486, !dbg !1726

486:                                              ; preds = %482
  call void @StgModel_Draw(ptr noundef %484) #10, !dbg !1727
  br label %487, !dbg !1727

487:                                              ; preds = %486, %482
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755520) #10, !dbg !1728
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1729
  call void @Gfx_MarkPass(i32 noundef 3) #10, !dbg !1730
  %488 = load i1, ptr @refStreetActive, align 4, !dbg !1731
  br i1 %488, label %490, label %489, !dbg !1733

489:                                              ; preds = %487
  call void @StgFx_DrawPreNoCheck() #10, !dbg !1734
  br label %490, !dbg !1734

490:                                              ; preds = %489, %487
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #10, !dbg !1735
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1736
  call void @Gfx_MarkPass(i32 noundef 2) #10, !dbg !1737
  %491 = load i1, ptr @refStreetActive, align 4, !dbg !1738
  br i1 %491, label %492, label %493, !dbg !1739

492:                                              ; preds = %490
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1740
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1740
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1740
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %7, ptr noundef nonnull align 4 dereferenceable(16) @__const.ChrView_Update.sun, i64 16, i1 false), !dbg !1741, !DIAssignID !1742
    #dbg_assign(i1 poison, !1189, !DIExpression(), !1742, ptr %7, !DIExpression(), !1232)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1740
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %8, ptr noundef nonnull align 4 dereferenceable(16) @__const.ChrView_Update.highlight, i64 16, i1 false), !dbg !1743, !DIAssignID !1744
    #dbg_assign(i1 poison, !1190, !DIExpression(), !1744, ptr %8, !DIExpression(), !1232)
  call void @BtlObjLight_GetDir(ptr noundef nonnull %5) #10, !dbg !1745
  call void @BtlObjLight_GetColor(ptr noundef nonnull %6) #10, !dbg !1746
  call void @BtlObjLight_SetDir(ptr noundef nonnull %7) #10, !dbg !1747
  call void @BtlObjLight_SetColor(ptr noundef nonnull %8) #10, !dbg !1748
  call void @BtlObjDraw_Draw() #10, !dbg !1749
  call void @BtlObjLight_SetDir(ptr noundef nonnull %5) #10, !dbg !1750
  call void @BtlObjLight_SetColor(ptr noundef nonnull %6) #10, !dbg !1751
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1752
  br label %494, !dbg !1753

493:                                              ; preds = %490
  call void @BtlObjDraw_Draw() #10, !dbg !1754
  br label %494

494:                                              ; preds = %493, %492
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143224000) #10, !dbg !1755
  call void @Gfx_MarkPass(i32 noundef 0) #10, !dbg !1756
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1757
  call void @Gfx_MarkPass(i32 noundef 4) #10, !dbg !1758
  call void @Gfx_AddDefaultEnv() #10, !dbg !1759
  %495 = load i32, ptr @sStagePreviewFile, align 4, !dbg !1760
  %496 = icmp sgt i32 %495, -1, !dbg !1762
  br i1 %496, label %497, label %498, !dbg !1763

497:                                              ; preds = %494
  call void @Port_StageSurfacePreviewDraw() #10, !dbg !1764
  br label %499, !dbg !1766

498:                                              ; preds = %494
  call void @BtlScene_Draw(i32 noundef 1) #10, !dbg !1767
  br label %499

499:                                              ; preds = %498, %497
  %500 = call i32 @Ot_Draw() #10, !dbg !1769
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272705) #10, !dbg !1770
  call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #10, !dbg !1771
  call void @Gfx_MarkPass(i32 noundef 0) #10, !dbg !1772
  call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272705) #10, !dbg !1773
  br label %501, !dbg !1774

501:                                              ; preds = %499, %473
  ret void, !dbg !1775
}

; Function Attrs: noimplicitfloat
declare !dbg !1776 dso_local void @OrbitCam_Update(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1777 dso_local void @Dbg_ProfMark(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1778 dso_local void @BtlObj_UpdateAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1779 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc float @ChrView_FootBottom(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef range(i32 11, 16) %2, float noundef %3) unnamed_addr #1 !dbg !1782 {
    #dbg_value(ptr poison, !1794, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1801)
    #dbg_value(ptr poison, !1794, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1801)
    #dbg_value(ptr %0, !1786, !DIExpression(), !1805)
    #dbg_value(ptr %1, !1787, !DIExpression(), !1805)
    #dbg_value(i32 %2, !1788, !DIExpression(), !1805)
    #dbg_value(float %3, !1789, !DIExpression(), !1805)
  %5 = tail call ptr @BtlObj_FindBound(ptr noundef %0, i32 noundef %2) #10, !dbg !1806
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1807
    #dbg_value(ptr addrspace(271) %6, !1790, !DIExpression(), !1805)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1808
  br i1 %7, label %64, label %8, !dbg !1809

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1810
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !1810
  %11 = icmp eq i16 %10, 0, !dbg !1811
  br i1 %11, label %64, label %12, !dbg !1812

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16
    #dbg_value(i32 0, !1793, !DIExpression(), !1805)
    #dbg_value(i64 0, !1793, !DIExpression(), !1805)
  %15 = load float, ptr addrspace(271) %13, align 4, !dbg !1813
  %16 = load float, ptr addrspace(271) %14, align 4, !dbg !1815
  %17 = fsub float %15, %16, !dbg !1816
    #dbg_value(float %17, !1791, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1805)
    #dbg_value(i64 1, !1793, !DIExpression(), !1805)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !1813
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1813
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1815
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1815
  %22 = fsub float %19, %21, !dbg !1817
    #dbg_value(float %22, !1791, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1805)
    #dbg_value(i64 2, !1793, !DIExpression(), !1805)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !1813
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1813
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !1815
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1815
  %27 = fsub float %24, %26, !dbg !1818
    #dbg_value(float %27, !1791, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1805)
    #dbg_value(i64 3, !1793, !DIExpression(), !1805)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !1819
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1820
    #dbg_value(ptr %1, !1799, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1801)
    #dbg_value(ptr undef, !1794, !DIExpression(), !1801)
    #dbg_value(ptr %29, !1800, !DIExpression(), !1801)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1821
  %31 = load float, ptr %30, align 4, !dbg !1821
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1822
  %33 = load float, ptr %32, align 4, !dbg !1822
  %34 = fmul float %17, %33, !dbg !1823
  %35 = fadd float %31, %34, !dbg !1824
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1825
  %37 = load float, ptr %36, align 4, !dbg !1825
  %38 = fmul float %22, %37, !dbg !1826
  %39 = fadd float %35, %38, !dbg !1827
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1828
  %41 = load float, ptr %40, align 4, !dbg !1828
  %42 = fmul float %27, %41, !dbg !1829
  %43 = fadd float %39, %42, !dbg !1830
  %44 = load float, ptr %29, align 4, !dbg !1831
  %45 = fmul float %33, %44, !dbg !1832
    #dbg_value(float %45, !1833, !DIExpression(), !1838)
  %46 = fcmp olt float %45, 0.000000e+00, !dbg !1840
  %47 = fneg float %45, !dbg !1841
  %48 = select i1 %46, float %47, float %45, !dbg !1841
  %49 = fadd float %43, %48, !dbg !1842
  %50 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !1843
  %51 = load float, ptr %50, align 4, !dbg !1843
  %52 = fmul float %37, %51, !dbg !1844
    #dbg_value(float %52, !1833, !DIExpression(), !1845)
  %53 = fcmp olt float %52, 0.000000e+00, !dbg !1847
  %54 = fneg float %52, !dbg !1848
  %55 = select i1 %53, float %54, float %52, !dbg !1848
  %56 = fadd float %49, %55, !dbg !1849
  %57 = getelementptr inbounds nuw i8, ptr %29, i64 8, !dbg !1850
  %58 = load float, ptr %57, align 4, !dbg !1850
  %59 = fmul float %41, %58, !dbg !1851
    #dbg_value(float %59, !1833, !DIExpression(), !1852)
  %60 = fcmp olt float %59, 0.000000e+00, !dbg !1854
  %61 = fneg float %59, !dbg !1855
  %62 = select i1 %60, float %61, float %59, !dbg !1855
  %63 = fadd float %56, %62, !dbg !1856
  br label %74, !dbg !1857

64:                                               ; preds = %8, %4
  %65 = fmul float %3, 0x3F99999980000000, !dbg !1858
    #dbg_value(float %65, !1789, !DIExpression(), !1805)
  %66 = fcmp ogt float %65, 1.000000e+00, !dbg !1859
  %67 = select i1 %66, float 1.000000e+00, float %65, !dbg !1861
    #dbg_value(float %67, !1789, !DIExpression(), !1805)
  %68 = fcmp olt float %67, 0x3FB9999980000000, !dbg !1862
  %69 = select i1 %68, float 0x3FB9999980000000, float %67, !dbg !1864
    #dbg_value(float %69, !1789, !DIExpression(), !1805)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1865
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !1865
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !1865
  %73 = fadd float %69, %72, !dbg !1866
  br label %74, !dbg !1867

74:                                               ; preds = %64, %12
  %75 = phi float [ %63, %12 ], [ %73, %64 ], !dbg !1805
  ret float %75, !dbg !1868
}

; Function Attrs: noimplicitfloat
declare !dbg !1869 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1870 dso_local void @BtlObj_UpdateBounds(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1873 dso_local void @OrbitCam_GetTarget(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1877 dso_local void @Port_ModSelectTrace(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat
declare !dbg !1878 dso_local i32 @BtlStage_ProbeGround(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1881 dso_local void @Dbg_ProfColor(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ChrView_IsVisible() local_unnamed_addr #5 !dbg !1704 {
  %1 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1884
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52, !dbg !1885
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1886
  ret i32 %3, !dbg !1887
}

; Function Attrs: noimplicitfloat
declare !dbg !1888 dso_local void @BtlObj_UpdateVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1889 dso_local void @BtlObj_FinishVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1890 dso_local void @BtlStage_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1891 dso_local void @BtlScene_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1892 dso_local void @Gfx_MarkPass(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1893 dso_local void @StgModel_Cull(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1894 dso_local void @StgModel_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1895 dso_local void @StgFx_DrawPreNoCheck() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1896 dso_local void @BtlObjLight_GetDir(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1897 dso_local void @BtlObjLight_GetColor(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1898 dso_local void @BtlObjLight_SetDir(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1899 dso_local void @BtlObjLight_SetColor(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1900 dso_local void @BtlObjDraw_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1901 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1902 dso_local void @Port_StageSurfacePreviewDraw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1903 dso_local void @BtlScene_Draw(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1904 dso_local i32 @Ot_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrView_Init() local_unnamed_addr #1 !dbg !1905 {
  tail call fastcc void @ChrView_Begin() #11, !dbg !1906
  tail call void @Load_RunBlocking() #10, !dbg !1907
  tail call fastcc void @ChrView_Finish() #11, !dbg !1908
  ret void, !dbg !1909
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @ChrView_Begin() unnamed_addr #1 !dbg !1910 {
  store i32 0, ptr @sChrViewFitPending, align 4, !dbg !1914
  %1 = tail call ptr @Battle_GetWork() #10, !dbg !1915
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1916
  %3 = load i64, ptr %2, align 8, !dbg !1917
  %4 = and i64 %3, -257, !dbg !1918
  store i64 %4, ptr %2, align 8, !dbg !1919
  %5 = tail call ptr @Heap_Alloc(i32 noundef 188, i32 noundef 32, i32 noundef 0, i32 noundef 2) #10, !dbg !1920
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1921
  store ptr addrspace(271) %6, ptr @gChrView, align 4, !dbg !1922
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 188) #10, !dbg !1923
  %8 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1924
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !1925
  store i32 7, ptr addrspace(271) %9, align 4, !dbg !1926
  %10 = tail call i32 @Port_ModSelectActive() #10, !dbg !1927
  %11 = icmp ne i32 %10, 0, !dbg !1928
  %12 = load i32, ptr @sStagePreviewFile, align 4, !dbg !1929
  %13 = icmp sgt i32 %12, -1, !dbg !1929
  %14 = select i1 %11, i1 true, i1 %13, !dbg !1929
  %15 = zext i1 %14 to i32, !dbg !1930
  store i32 %15, ptr @sChrViewDynamic, align 4, !dbg !1931
    #dbg_value(i32 0, !1912, !DIExpression(), !1932)
    #dbg_value(i32 0, !1912, !DIExpression(), !1932)
  br i1 %14, label %18, label %16, !dbg !1933

16:                                               ; preds = %0
  %17 = tail call ptr @Heap_Alloc(i32 noundef 843776, i32 noundef 64, i32 noundef 0, i32 noundef 2) #10, !dbg !1936
  br label %18, !dbg !1937

18:                                               ; preds = %0, %16
  %19 = phi ptr [ %17, %16 ], [ null, %0 ], !dbg !1938
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1939
  %21 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1940
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 72, !dbg !1941
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !1942
  %23 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1943
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 76, !dbg !1944
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1945
  %25 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1946
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 80, !dbg !1947
  store i32 -1, ptr addrspace(271) %26, align 4, !dbg !1948
  %27 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1949
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 72, !dbg !1951
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1952
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !1953
  br i1 %30, label %33, label %31, !dbg !1954

31:                                               ; preds = %18
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !1955
  %32 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1956
  br label %33, !dbg !1957

33:                                               ; preds = %31, %18
  %34 = phi ptr addrspace(271) [ %32, %31 ], [ %27, %18 ], !dbg !1956
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 176, !dbg !1958
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1959
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 64, !dbg !1960
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1961
  tail call void @SList_PushFront(ptr noundef %36, ptr noundef %38) #10, !dbg !1962
    #dbg_value(i32 1, !1912, !DIExpression(), !1932)
  %39 = load i32, ptr @sChrViewDynamic, align 4, !dbg !1937
  %40 = icmp eq i32 %39, 0, !dbg !1963
  br i1 %40, label %41, label %43, !dbg !1964

41:                                               ; preds = %33
  %42 = tail call ptr @Heap_Alloc(i32 noundef 843776, i32 noundef 64, i32 noundef 0, i32 noundef 2) #10, !dbg !1936
  br label %43, !dbg !1937

43:                                               ; preds = %41, %33
  %44 = phi ptr [ %42, %41 ], [ null, %33 ], !dbg !1965
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !1966
  %46 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1940
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 128, !dbg !1941
  store ptr addrspace(271) %45, ptr addrspace(271) %47, align 4, !dbg !1967
  %48 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1943
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 132, !dbg !1944
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1968
  %50 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1946
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 136, !dbg !1947
  store i32 -1, ptr addrspace(271) %51, align 4, !dbg !1969
  %52 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1949
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 128, !dbg !1951
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !1952
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !1970
  br i1 %55, label %58, label %56, !dbg !1971

56:                                               ; preds = %43
  store i32 0, ptr addrspace(271) %54, align 4, !dbg !1972
  %57 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1956
  br label %58, !dbg !1957

58:                                               ; preds = %56, %43
  %59 = phi ptr addrspace(271) [ %57, %56 ], [ %52, %43 ], !dbg !1956
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 176, !dbg !1958
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1959
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 120, !dbg !1973
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1961
  tail call void @SList_PushFront(ptr noundef %61, ptr noundef %63) #10, !dbg !1962
    #dbg_value(i32 2, !1912, !DIExpression(), !1932)
  tail call void @BtlObj_Init(i32 noundef 0) #10, !dbg !1974
  tail call void @BtlObj_SetUnk44FC4(float noundef 1.000000e+00) #10, !dbg !1975
  tail call void @OrbitCam_Init() #10, !dbg !1976
  tail call void @Job_Clear() #10, !dbg !1977
  %64 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !1978
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1980
    #dbg_value(ptr addrspace(271) %64, !1913, !DIExpression(), !1932)
  %66 = tail call ptr @memset(ptr noundef %65, i32 noundef 0, i32 noundef 36) #10, !dbg !1981
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !1982
  store ptr addrspace(271) addrspacecast (ptr @ChrView_StepLoadStage to ptr addrspace(271)), ptr addrspace(271) %67, align 4, !dbg !1983
  %68 = tail call i32 @Job_Push(ptr noundef %65) #10, !dbg !1984
  ret void, !dbg !1985
}

; Function Attrs: noimplicitfloat
declare !dbg !1986 dso_local void @Load_RunBlocking() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @ChrView_Finish() unnamed_addr #1 !dbg !1987 {
  tail call void @StgModel_InitStage() #10, !dbg !1988
  tail call void @StgAmb_Term() #10, !dbg !1989
  tail call void @StgFx_Init() #10, !dbg !1990
  tail call void @Ot_Init() #10, !dbg !1991
  %1 = load i32, ptr @sStagePreviewFile, align 4, !dbg !1992
  %2 = icmp sgt i32 %1, -1, !dbg !1994
  br i1 %2, label %3, label %5, !dbg !1995

3:                                                ; preds = %0
  %4 = load i32, ptr @sStagePreviewSize, align 4, !dbg !1996
  tail call void @Port_StageSurfacePreviewInit(i32 noundef %4) #10, !dbg !1998
  br label %6, !dbg !1999

5:                                                ; preds = %0
  tail call void @BtlScene_Init(i32 noundef 8) #10, !dbg !2000
  br label %6

6:                                                ; preds = %5, %3
  %7 = load i32, ptr @sStagePreviewFile, align 4, !dbg !2002
  %8 = icmp slt i32 %7, 0, !dbg !2004
  br i1 %8, label %9, label %10, !dbg !2005

9:                                                ; preds = %6
  tail call void @Fade_Start(i32 noundef 0, i32 noundef 1, float noundef 1.000000e+00) #10, !dbg !2006
  br label %10, !dbg !2006

10:                                               ; preds = %9, %6
  ret void, !dbg !2007
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrView_Term() local_unnamed_addr #1 !dbg !2008 {
    #dbg_value(i32 0, !2010, !DIExpression(), !2011)
    #dbg_value(i32 0, !2010, !DIExpression(), !2011)
  %1 = load i32, ptr @sChrViewDynamic, align 4, !dbg !2012
  %2 = icmp eq i32 %1, 0, !dbg !2016
  %3 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2017
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !2017
  br i1 %2, label %7, label %5, !dbg !2018

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2019
  tail call void @BtlRes_FreeSingle(ptr noundef %6) #10, !dbg !2020
  br label %10, !dbg !2020

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2021
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2022
  tail call void @Heap_Free(ptr noundef %9) #10, !dbg !2023
  br label %10

10:                                               ; preds = %5, %7
    #dbg_value(i32 1, !2010, !DIExpression(), !2011)
  %11 = load i32, ptr @sChrViewDynamic, align 4, !dbg !2012
  %12 = icmp eq i32 %11, 0, !dbg !2024
  %13 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2017
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !2017
  br i1 %12, label %17, label %15, !dbg !2025

15:                                               ; preds = %10
  %16 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2019
  tail call void @BtlRes_FreeSingle(ptr noundef %16) #10, !dbg !2020
  br label %20, !dbg !2020

17:                                               ; preds = %10
  %18 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2021
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2022
  tail call void @Heap_Free(ptr noundef %19) #10, !dbg !2023
  br label %20

20:                                               ; preds = %17, %15
    #dbg_value(i32 2, !2010, !DIExpression(), !2011)
  %21 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2026
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2026
  tail call void @Heap_Free(ptr noundef %22) #10, !dbg !2027
  store ptr addrspace(271) null, ptr @gChrView, align 4, !dbg !2028
  tail call void @File_CancelRequests() #10, !dbg !2029
  tail call void @Job_Clear() #10, !dbg !2030
  tail call void @BtlObj_Term() #10, !dbg !2031
  tail call void @OrbitCam_Term() #10, !dbg !2032
  %23 = load i32, ptr @sStagePreviewFile, align 4, !dbg !2033
  %24 = icmp sgt i32 %23, -1, !dbg !2035
  br i1 %24, label %25, label %26, !dbg !2036

25:                                               ; preds = %20
  tail call void @Port_StageSurfacePreviewTerm() #10, !dbg !2037
  br label %26, !dbg !2039

26:                                               ; preds = %25, %20
  tail call void @StgFx_Term() #10, !dbg !2040
  tail call void @BtlStage_Term() #10, !dbg !2041
  %27 = load i32, ptr @sStagePreviewFile, align 4, !dbg !2042
  %28 = icmp slt i32 %27, 0, !dbg !2044
  br i1 %28, label %29, label %30, !dbg !2045

29:                                               ; preds = %26
  tail call void @BtlScene_Term() #10, !dbg !2046
  br label %30, !dbg !2046

30:                                               ; preds = %29, %26
  tail call void @Ot_Term() #10, !dbg !2047
  tail call void @Dma_ResetBuffers() #10, !dbg !2048
  %31 = load i32, ptr @sStagePreviewFile, align 4, !dbg !2049
  %32 = icmp slt i32 %31, 0, !dbg !2051
  br i1 %32, label %33, label %34, !dbg !2052

33:                                               ; preds = %30
  tail call void @Adx_StopAll() #10, !dbg !2053
  br label %34, !dbg !2053

34:                                               ; preds = %33, %30
  %35 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2054
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 36, !dbg !2055
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !2055
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2056
  tail call void @Heap_Free(ptr noundef %38) #10, !dbg !2057
  tail call void @Fade_ResetAll() #10, !dbg !2058
  ret void, !dbg !2059
}

; Function Attrs: noimplicitfloat
declare !dbg !2060 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2062 dso_local void @BtlObj_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2063 dso_local void @OrbitCam_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2064 dso_local void @Port_StageSurfacePreviewTerm() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2065 dso_local void @StgFx_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2066 dso_local void @BtlStage_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2067 dso_local void @BtlScene_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local void @Ot_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2069 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2070 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2071 dso_local void @Fade_ResetAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StagePreviewCancelPending() local_unnamed_addr #1 !dbg !2073 {
  %1 = load i1, ptr @sStagePreviewLoading, align 4, !dbg !2076
  br i1 %1, label %2, label %11, !dbg !2078

2:                                                ; preds = %0
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2079
    #dbg_value(ptr addrspace(271) %3, !2075, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2080)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2081
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2081
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2082
  tail call void @Port_FileKeepRequestBuffer(ptr noundef %6) #10, !dbg !2083
  tail call void @File_CancelRequests() #10, !dbg !2084
  tail call void @Job_Clear() #10, !dbg !2085
  %7 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2086
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2087
  tail call void @Heap_Free(ptr noundef %8) #10, !dbg !2088
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !2089
  %9 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2090
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2090
  tail call void @Heap_Free(ptr noundef %10) #10, !dbg !2091
  store ptr addrspace(271) null, ptr @gChrView, align 4, !dbg !2092
  tail call void @BtlObj_Term() #10, !dbg !2093
  tail call void @OrbitCam_Term() #10, !dbg !2094
  store i1 false, ptr @sStagePreviewLoading, align 4, !dbg !2095
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !2096
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !2097
  br label %11, !dbg !2098

11:                                               ; preds = %0, %2
  ret void, !dbg !2099
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StagePreviewEnd() local_unnamed_addr #1 !dbg !2100 {
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !2101
  %1 = load i32, ptr @sStagePreviewId, align 4, !dbg !2102
  %2 = icmp sgt i32 %1, -1, !dbg !2104
  %3 = load ptr addrspace(271), ptr @gChrView, align 4
  %4 = icmp ne ptr addrspace(271) %3, null
  %5 = select i1 %2, i1 %4, i1 false, !dbg !2105
  br i1 %5, label %6, label %7, !dbg !2105

6:                                                ; preds = %0
  tail call void @ChrView_Term() #11, !dbg !2106
  br label %7, !dbg !2106

7:                                                ; preds = %6, %0
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !2107
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !2108
  ret void, !dbg !2109
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StagePreviewStep(i32 noundef %0) local_unnamed_addr #1 !dbg !2110 {
    #dbg_value(i32 %0, !2112, !DIExpression(), !2134)
  %2 = icmp slt i32 %0, 0, !dbg !2135
  %3 = icmp eq i32 %0, 35
  %4 = or i1 %2, %3, !dbg !2137
  br i1 %4, label %5, label %13, !dbg !2137

5:                                                ; preds = %1
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !2138
  %6 = load i32, ptr @sStagePreviewId, align 4, !dbg !2141
  %7 = icmp sgt i32 %6, -1, !dbg !2142
  %8 = load ptr addrspace(271), ptr @gChrView, align 4
  %9 = icmp ne ptr addrspace(271) %8, null
  %10 = select i1 %7, i1 %9, i1 false, !dbg !2143
  br i1 %10, label %11, label %12, !dbg !2143

11:                                               ; preds = %5
  tail call void @ChrView_Term() #11, !dbg !2144
  br label %12, !dbg !2144

12:                                               ; preds = %5, %11
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !2145
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !2146
  br label %96, !dbg !2147

13:                                               ; preds = %1
  %14 = load i32, ptr @sStagePreviewId, align 4, !dbg !2148
  %15 = icmp eq i32 %0, %14, !dbg !2150
  br i1 %15, label %37, label %16, !dbg !2151

16:                                               ; preds = %13
  %17 = tail call i32 @Port_IsAddedStage(i32 noundef %0) #10, !dbg !2152
  %18 = icmp eq i32 %17, 0, !dbg !2154
  %19 = select i1 %18, i32 1142, i32 73358, !dbg !2155
  %20 = add nuw nsw i32 %19, %0, !dbg !2155
    #dbg_value(i32 %20, !2113, !DIExpression(), !2134)
  %21 = tail call i32 @File_GetSize(i32 noundef %20) #10, !dbg !2156
    #dbg_value(i32 %21, !2114, !DIExpression(), !2134)
  %22 = icmp slt i32 %21, 9, !dbg !2157
  br i1 %22, label %96, label %23, !dbg !2159

23:                                               ; preds = %16
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !2160
  %24 = load i32, ptr @sStagePreviewId, align 4, !dbg !2162
  %25 = icmp sgt i32 %24, -1, !dbg !2163
  %26 = load ptr addrspace(271), ptr @gChrView, align 4
  %27 = icmp ne ptr addrspace(271) %26, null
  %28 = select i1 %25, i1 %27, i1 false, !dbg !2164
  br i1 %28, label %29, label %30, !dbg !2164

29:                                               ; preds = %23
  tail call void @ChrView_Term() #11, !dbg !2165
  br label %30, !dbg !2165

30:                                               ; preds = %23, %29
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !2166
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !2167
  %31 = icmp samesign ugt i32 %21, 7124992, !dbg !2168
  br i1 %31, label %32, label %36, !dbg !2170

32:                                               ; preds = %30
  %33 = tail call i32 @Port_GameBigAlloc(i32 noundef %21) #10, !dbg !2171
  %34 = inttoptr i32 %33 to ptr addrspace(271), !dbg !2173
  store ptr addrspace(271) %34, ptr @sStagePreviewBuffer, align 4, !dbg !2174
  %35 = icmp eq i32 %33, 0, !dbg !2175
  br i1 %35, label %96, label %36, !dbg !2177

36:                                               ; preds = %32, %30
  store i32 %20, ptr @sStagePreviewFile, align 4, !dbg !2178
  store i32 %21, ptr @sStagePreviewSize, align 4, !dbg !2179
  store i32 %0, ptr @sStagePreviewId, align 4, !dbg !2180
  store i1 true, ptr @sStagePreviewLoading, align 4, !dbg !2181
  tail call fastcc void @ChrView_Begin() #11, !dbg !2182
  br label %96, !dbg !2183

37:                                               ; preds = %13
  %38 = load i1, ptr @sStagePreviewLoading, align 4, !dbg !2184
  br i1 %38, label %39, label %84, !dbg !2185

39:                                               ; preds = %37
  %40 = tail call i32 @Job_Run() #10, !dbg !2186
  %41 = icmp eq i32 %40, 0, !dbg !2188
  br i1 %41, label %42, label %96, !dbg !2189

42:                                               ; preds = %39
  tail call fastcc void @ChrView_Finish() #11, !dbg !2190
  store i1 false, ptr @sStagePreviewLoading, align 4, !dbg !2191
  store float 0x400921F9E0000000, ptr @sStagePreviewAngle, align 4, !dbg !2192
  %43 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2193
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !2194
  store i32 1, ptr addrspace(271) %44, align 4, !dbg !2195
  %45 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2196
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 52, !dbg !2197
  store i32 1, ptr addrspace(271) %46, align 4, !dbg !2198
  tail call void @OrbitCam_SetFloorClamp(i32 noundef 0) #10, !dbg !2199
  tail call void @OrbitCam_SetPadLocked(i32 noundef 1) #10, !dbg !2200
  %47 = tail call float @BtlStage_GetRadius() #10, !dbg !2201
    #dbg_value(float %47, !2115, !DIExpression(), !2134)
  %48 = fcmp ogt float %47, 5.000000e+01, !dbg !2202
  %49 = fcmp olt float %47, 1.000000e+05
  %50 = and i1 %48, %49, !dbg !2204
  %51 = select i1 %50, float %47, float 4.000000e+02, !dbg !2204
    #dbg_value(float %51, !2115, !DIExpression(), !2134)
    #dbg_value(ptr @.str.2, !2116, !DIExpression(), !2205)
  %52 = tail call ptr @PortStages_File(i32 noundef %0) #10, !dbg !2206
    #dbg_value(ptr %52, !2121, !DIExpression(), !2205)
  %53 = tail call i32 @strcmp(ptr noundef %52, ptr noundef nonnull @.str.2) #10, !dbg !2207
  %54 = icmp eq i32 %53, 0, !dbg !2208
  %55 = zext i1 %54 to i32, !dbg !2209
  store i32 %55, ptr @sStagePreviewGero, align 4, !dbg !2210
  br i1 %54, label %56, label %62, !dbg !2211

56:                                               ; preds = %42
  %57 = fdiv float %51, 1.030000e+03, !dbg !2212
    #dbg_value(float %57, !2122, !DIExpression(), !2213)
  store float 0.000000e+00, ptr @sStagePreviewAngle, align 4, !dbg !2214
  store float 0.000000e+00, ptr @sStagePreviewPitch, align 4, !dbg !2215
  %58 = fmul float %57, -1.150000e+02, !dbg !2216
  %59 = fmul float %57, -1.440000e+02, !dbg !2217
  %60 = fmul float %57, 2.600000e+02, !dbg !2218
  tail call void @OrbitCam_SetTarget(float noundef %58, float noundef %59, float noundef %60) #10, !dbg !2219
  %61 = fmul float %57, 3.620000e+02, !dbg !2220
    #dbg_value(float %61, !2115, !DIExpression(), !2134)
  br label %82, !dbg !2221

62:                                               ; preds = %42
    #dbg_value(ptr @.str.3, !2125, !DIExpression(), !2222)
  %63 = tail call ptr @PortStages_File(i32 noundef %0) #10, !dbg !2223
    #dbg_value(ptr %63, !2128, !DIExpression(), !2222)
  %64 = tail call i32 @strcmp(ptr noundef %63, ptr noundef nonnull @.str.3) #10, !dbg !2224
  %65 = icmp eq i32 %64, 0, !dbg !2225
  br i1 %65, label %66, label %72, !dbg !2226

66:                                               ; preds = %62
  store float 0x4003D70A20000000, ptr @sStagePreviewAngle, align 4, !dbg !2227
  store float 0xBFDE147AE0000000, ptr @sStagePreviewPitch, align 4, !dbg !2228
  %67 = fdiv float %51, 1.030000e+03, !dbg !2229
    #dbg_value(float %67, !2129, !DIExpression(), !2230)
  %68 = fmul float %67, -1.000000e+02, !dbg !2231
  %69 = fmul float %67, -1.350000e+02, !dbg !2232
  %70 = fmul float %67, 7.500000e+01, !dbg !2233
  tail call void @OrbitCam_SetTarget(float noundef %68, float noundef %69, float noundef %70) #10, !dbg !2234
  %71 = fmul float %67, 1.090000e+03, !dbg !2235
    #dbg_value(float %71, !2115, !DIExpression(), !2134)
  br label %82, !dbg !2236

72:                                               ; preds = %62
  %73 = fmul float %51, 0x3FE1999980000000, !dbg !2237
    #dbg_value(float %73, !2115, !DIExpression(), !2134)
  %74 = and i32 %0, 2147483646, !dbg !2239
  %75 = icmp eq i32 %74, 20, !dbg !2239
  %76 = fmul float %73, 0x3FF9999980000000, !dbg !2239
  %77 = select i1 %75, float 0x3FDCCCCCC0000000, float 0x3FC3333320000000, !dbg !2239
  %78 = select i1 %75, float 0xBFDCCCCCC0000000, float -2.500000e-01, !dbg !2239
  %79 = select i1 %75, float %76, float %73, !dbg !2239
  store float %78, ptr @sStagePreviewPitch, align 4, !dbg !2241
    #dbg_value(float %79, !2115, !DIExpression(), !2134)
  %80 = fneg float %79, !dbg !2242
  %81 = fmul float %77, %80, !dbg !2243
  tail call void @OrbitCam_SetTarget(float noundef 0.000000e+00, float noundef %81, float noundef 0.000000e+00) #10, !dbg !2244
  br label %82

82:                                               ; preds = %66, %72, %56
  %83 = phi float [ %61, %56 ], [ %71, %66 ], [ %79, %72 ], !dbg !2245
    #dbg_value(float %83, !2115, !DIExpression(), !2134)
  tail call void @OrbitCam_SetDist(float noundef %83) #10, !dbg !2246
  tail call void @OrbitCam_SetDistRange(float noundef %83, float noundef %83) #10, !dbg !2247
  br label %84, !dbg !2248

84:                                               ; preds = %82, %37
  %85 = load i32, ptr @sStagePreviewGero, align 4, !dbg !2249
  %86 = icmp eq i32 %85, 0, !dbg !2249
  %87 = select i1 %86, float 0x3F589374A0000000, float 0x3F826E9780000000, !dbg !2249
  %88 = load float, ptr @sStagePreviewAngle, align 4, !dbg !2250
  %89 = fadd float %88, %87, !dbg !2251
  store float %89, ptr @sStagePreviewAngle, align 4, !dbg !2252
  br i1 %86, label %93, label %90, !dbg !2253

90:                                               ; preds = %84
  %91 = tail call float @Mathf_Sin(float noundef %89) #10, !dbg !2254
  %92 = fmul float %91, 0x3FB0A3D700000000, !dbg !2255
  br label %93, !dbg !2256

93:                                               ; preds = %84, %90
  %94 = phi float [ %92, %90 ], [ %89, %84 ], !dbg !2257
    #dbg_value(float %94, !2131, !DIExpression(), !2258)
  %95 = load float, ptr @sStagePreviewPitch, align 4, !dbg !2259
    #dbg_value(float %95, !2133, !DIExpression(), !2258)
  tail call void @OrbitCam_SetAngles(float noundef %95, float noundef %94, float noundef 0.000000e+00) #10, !dbg !2260
  tail call void @ChrView_Update() #11, !dbg !2261
  br label %96, !dbg !2262

96:                                               ; preds = %39, %32, %16, %93, %36, %12
  %97 = phi i32 [ 0, %12 ], [ 1, %93 ], [ 0, %36 ], [ 0, %16 ], [ 0, %32 ], [ 0, %39 ], !dbg !2134
  ret i32 %97, !dbg !2263
}

; Function Attrs: noimplicitfloat
declare !dbg !2264 dso_local i32 @Port_IsAddedStage(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2265 dso_local i32 @Job_Run() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2266 dso_local void @OrbitCam_SetPadLocked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2267 dso_local float @BtlStage_GetRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2270 dso_local ptr @PortStages_File(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2273 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2276 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @Port_SimGuestVisible() local_unnamed_addr #4 !dbg !2279 {
  %1 = load i32, ptr @visitObj, align 4, !dbg !2280
  %2 = load i32, ptr @visitFace, align 4, !dbg !2281
  %3 = add nsw i32 %2, 1, !dbg !2281
  %4 = icmp slt i32 %1, 0, !dbg !2281
  %5 = select i1 %4, i32 0, i32 %3, !dbg !2281
  ret i32 %5, !dbg !2282
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_SimPaozBegin(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !2283 {
    #dbg_value(i32 %0, !2285, !DIExpression(), !2294)
    #dbg_value(i32 %1, !2286, !DIExpression(), !2294)
    #dbg_value(i32 22, !2287, !DIExpression(), !2294)
    #dbg_value(i32 1164, !2288, !DIExpression(), !2294)
  %3 = tail call i32 @File_GetSize(i32 noundef 1164) #10, !dbg !2295
    #dbg_value(i32 %3, !2289, !DIExpression(), !2294)
  %4 = icmp slt i32 %3, 9, !dbg !2296
  br i1 %4, label %49, label %5, !dbg !2298

5:                                                ; preds = %2
  %6 = tail call i32 @Port_GameBigAlloc(i32 noundef %3) #10, !dbg !2299
  %7 = inttoptr i32 %6 to ptr addrspace(271), !dbg !2301
  store ptr addrspace(271) %7, ptr @sStagePreviewBuffer, align 4, !dbg !2302
  %8 = icmp eq i32 %6, 0, !dbg !2303
  br i1 %8, label %49, label %9, !dbg !2305

9:                                                ; preds = %5
  store i32 22, ptr @sStagePreviewId, align 4, !dbg !2306
  store i32 1164, ptr @sStagePreviewFile, align 4, !dbg !2307
  store i32 %3, ptr @sStagePreviewSize, align 4, !dbg !2308
  tail call fastcc void @ChrView_Begin() #11, !dbg !2309
  tail call void @Load_RunBlocking() #10, !dbg !2311
  tail call fastcc void @ChrView_Finish() #11, !dbg !2312
  %10 = mul nsw i32 %0, 10, !dbg !2313
  %11 = add nsw i32 %10, 1433, !dbg !2314
  %12 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 2, i32 noundef %11) #10, !dbg !2315
    #dbg_value(i32 %12, !2290, !DIExpression(), !2316)
  %13 = add nsw i32 %10, 1432, !dbg !2317
  %14 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 1, i32 noundef %13) #10, !dbg !2318
    #dbg_value(i32 %14, !2292, !DIExpression(), !2316)
    #dbg_value(i32 %0, !350, !DIExpression(), !2319)
    #dbg_value(i32 %1, !351, !DIExpression(), !2319)
    #dbg_value(i32 0, !352, !DIExpression(), !2319)
  %15 = add i32 %1, 1424, !dbg !2321
  %16 = add i32 %15, %10, !dbg !2322
  %17 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 0, i32 noundef %16) #10, !dbg !2323
    #dbg_value(i32 %17, !2293, !DIExpression(), !2316)
  %18 = tail call i32 @BtlRes_Request(i32 noundef 0, i32 noundef %17, i32 noundef %14, i32 noundef %12) #10, !dbg !2324
  store i32 %18, ptr @simSlot, align 4, !dbg !2325
  %19 = icmp sgt i32 %18, -1, !dbg !2326
  br i1 %19, label %20, label %26, !dbg !2328

20:                                               ; preds = %9, %20
  %21 = tail call i32 @File_UpdateRequests() #10, !dbg !2329
  %22 = icmp eq i32 %21, 0, !dbg !2331
  br i1 %22, label %20, label %23, !dbg !2332

23:                                               ; preds = %20
  %24 = load i32, ptr @simSlot, align 4, !dbg !2333
  %25 = tail call i32 @BtlObj_CreateChara(i32 noundef %24) #10, !dbg !2334
  store i32 %25, ptr @simActor, align 4, !dbg !2335
  br label %28, !dbg !2336

26:                                               ; preds = %9
  %27 = load i32, ptr @simActor, align 4, !dbg !2337
  br label %28, !dbg !2337

28:                                               ; preds = %26, %23
  %29 = phi i32 [ %27, %26 ], [ %25, %23 ], !dbg !2337
  %30 = icmp slt i32 %29, 0, !dbg !2339
  br i1 %30, label %31, label %39, !dbg !2340

31:                                               ; preds = %28
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !2341
  %32 = load i32, ptr @sStagePreviewId, align 4, !dbg !2344
  %33 = icmp sgt i32 %32, -1, !dbg !2345
  %34 = load ptr addrspace(271), ptr @gChrView, align 4
  %35 = icmp ne ptr addrspace(271) %34, null
  %36 = select i1 %33, i1 %35, i1 false, !dbg !2346
  br i1 %36, label %37, label %38, !dbg !2346

37:                                               ; preds = %31
  tail call void @ChrView_Term() #11, !dbg !2347
  br label %38, !dbg !2347

38:                                               ; preds = %31, %37
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !2348
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !2349
  store i32 -1, ptr @simSlot, align 4, !dbg !2350
  br label %49, !dbg !2351

39:                                               ; preds = %28
  %40 = tail call ptr @BtlObj_Get(i32 noundef %29) #10, !dbg !2352
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 2624, !dbg !2353
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !2353
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2354
  %44 = and i32 %43, -33554433, !dbg !2355
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !2356
  %45 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2357
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 52, !dbg !2358
  store i32 1, ptr addrspace(271) %46, align 4, !dbg !2359
  %47 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2360
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 48, !dbg !2361
  store i32 1, ptr addrspace(271) %48, align 4, !dbg !2362
  tail call void @OrbitCam_SetFloorClamp(i32 noundef 0) #10, !dbg !2363
  tail call void @OrbitCam_SetPadLocked(i32 noundef 1) #10, !dbg !2364
  tail call void @StgAmb_Init() #10, !dbg !2365
  store i1 false, ptr @simEarthUnavailable, align 4, !dbg !2366
  store float 0.000000e+00, ptr @simHeight, align 4, !dbg !2367
  store i32 -1, ptr @simPose, align 4, !dbg !2368
  store i32 0, ptr @simTicks, align 4, !dbg !2369
  br label %49, !dbg !2370

49:                                               ; preds = %5, %2, %39, %38
  %50 = phi i32 [ 0, %2 ], [ 0, %38 ], [ 1, %39 ], [ 0, %5 ], !dbg !2294
  ret i32 %50, !dbg !2371
}

; Function Attrs: noimplicitfloat
declare !dbg !2372 dso_local i32 @BtlRes_Request(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2375 dso_local i32 @BtlObj_CreateChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SimPaozDraw(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !143 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2376
    #dbg_assign(i1 poison, !170, !DIExpression(), !2376, ptr %4, !DIExpression(), !2377)
  %5 = alloca %struct.anon, align 4, !DIAssignID !2378
    #dbg_assign(i1 poison, !179, !DIExpression(), !2378, ptr %5, !DIExpression(), !2377)
    #dbg_value(i32 %0, !147, !DIExpression(), !2377)
    #dbg_value(i32 %1, !148, !DIExpression(), !2377)
    #dbg_value(i32 %2, !149, !DIExpression(), !2377)
  tail call fastcc void @SimVisit(i32 noundef %1, i32 noundef %2, i32 noundef %0) #11, !dbg !2379
  %6 = icmp sgt i32 %1, -1, !dbg !2380
  %7 = select i1 %6, i32 -1, i32 %0, !dbg !2382
    #dbg_value(i32 %7, !147, !DIExpression(), !2377)
  %8 = load i32, ptr @simActor, align 4, !dbg !2383
  %9 = tail call ptr @BtlObj_Get(i32 noundef %8) #10, !dbg !2384
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2385
    #dbg_value(ptr addrspace(271) %10, !150, !DIExpression(), !2377)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2384, !dbg !2386
    #dbg_value(ptr addrspace(271) %11, !151, !DIExpression(), !2377)
    #dbg_value(ptr addrspace(271) %10, !152, !DIExpression(DW_OP_plus_uconst, 2804, DW_OP_stack_value), !2377)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2820, !dbg !2387
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2387
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2808, !dbg !2388
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !2388
  %16 = fsub float %13, %15, !dbg !2389
    #dbg_value(float %16, !153, !DIExpression(), !2377)
  %17 = fcmp ogt float %16, 1.000000e+00, !dbg !2390
  %18 = fcmp olt float %16, 5.000000e+02
  %19 = and i1 %17, %18, !dbg !2392
  %20 = select i1 %19, float %16, float 1.000000e+01, !dbg !2392
    #dbg_value(float %20, !153, !DIExpression(), !2377)
  %21 = load i32, ptr @Port_SimPaozDraw.lastAction, align 4, !dbg !2393
  %22 = icmp eq i32 %7, %21, !dbg !2395
  %23 = load i32, ptr @simTicks, align 4, !dbg !2396
  %24 = select i1 %22, i32 %23, i32 0, !dbg !2396
  store i32 %7, ptr @Port_SimPaozDraw.lastAction, align 4, !dbg !2397
  %25 = add nsw i32 %24, 1, !dbg !2398
  store i32 %25, ptr @simTicks, align 4, !dbg !2399
    #dbg_value(i32 %24, !154, !DIExpression(), !2377)
  %26 = load float, ptr @simHeight, align 4, !dbg !2400
  %27 = fcmp oeq float %26, 0.000000e+00, !dbg !2402
  %28 = icmp slt i32 %7, 0
  %29 = and i1 %28, %27, !dbg !2403
  %30 = icmp sgt i32 %24, 3
  %31 = select i1 %29, i1 %30, i1 false, !dbg !2403
  br i1 %31, label %32, label %33, !dbg !2403

32:                                               ; preds = %3
  store float %20, ptr @simHeight, align 4, !dbg !2404
    #dbg_value(float %20, !153, !DIExpression(), !2377)
    #dbg_value(i32 0, !155, !DIExpression(), !2377)
    #dbg_assign(i1 poison, !156, !DIExpression(), !2405, ptr @__const.Port_SimPaozDraw.rush, !DIExpression(), !2377)
    #dbg_assign(i1 poison, !159, !DIExpression(), !2406, ptr @__const.Port_SimPaozDraw.sway, !DIExpression(), !2377)
  br label %53, !dbg !2407

33:                                               ; preds = %3
  %34 = fcmp une float %26, 0.000000e+00, !dbg !2409
  %35 = select i1 %34, float %26, float %20, !dbg !2411
    #dbg_value(float %35, !153, !DIExpression(), !2377)
    #dbg_value(i32 0, !155, !DIExpression(), !2377)
    #dbg_assign(i1 poison, !156, !DIExpression(), !2405, ptr @__const.Port_SimPaozDraw.rush, !DIExpression(), !2377)
    #dbg_assign(i1 poison, !159, !DIExpression(), !2406, ptr @__const.Port_SimPaozDraw.sway, !DIExpression(), !2377)
  switch i32 %7, label %53 [
    i32 0, label %36
    i32 1, label %42
    i32 2, label %48
  ], !dbg !2412

36:                                               ; preds = %33
  %37 = sdiv i32 %24, 22, !dbg !2413
  %38 = srem i32 %37, 3, !dbg !2414
  %39 = sext i32 %38 to i64, !dbg !2415
  %40 = getelementptr inbounds i32, ptr @__const.Port_SimPaozDraw.rush, i64 %39, !dbg !2415
  %41 = load i32, ptr %40, align 4, !dbg !2416
    #dbg_value(i32 %41, !155, !DIExpression(), !2377)
  br label %53, !dbg !2417

42:                                               ; preds = %33
  %43 = sdiv i32 %24, 22, !dbg !2418
  %44 = srem i32 %43, 3, !dbg !2420
  %45 = sext i32 %44 to i64, !dbg !2421
  %46 = getelementptr inbounds i32, ptr @__const.Port_SimPaozDraw.sway, i64 %45, !dbg !2421
  %47 = load i32, ptr %46, align 4, !dbg !2422
    #dbg_value(i32 %47, !155, !DIExpression(), !2377)
  br label %53, !dbg !2423

48:                                               ; preds = %33
  %49 = sdiv i32 %24, 38, !dbg !2424
  %50 = and i32 %49, 1, !dbg !2426
  %51 = icmp eq i32 %50, 0, !dbg !2426
  %52 = select i1 %51, i32 404, i32 57, !dbg !2427
    #dbg_value(i32 %52, !155, !DIExpression(), !2377)
  br label %53, !dbg !2428

53:                                               ; preds = %33, %36, %32, %42, %48
  %54 = phi float [ %35, %48 ], [ %35, %33 ], [ %35, %42 ], [ %20, %32 ], [ %35, %36 ]
  %55 = phi i32 [ %52, %48 ], [ 0, %33 ], [ %47, %42 ], [ 0, %32 ], [ %41, %36 ], !dbg !2377
    #dbg_value(i32 %55, !155, !DIExpression(), !2377)
  %56 = icmp eq i32 %7, 3, !dbg !2429
  %57 = select i1 %56, i32 25, i32 %55, !dbg !2431
    #dbg_value(i32 %57, !155, !DIExpression(), !2377)
  %58 = icmp eq i32 %7, 4, !dbg !2432
  %59 = select i1 %58, i32 388, i32 %57, !dbg !2434
    #dbg_value(i32 %59, !155, !DIExpression(), !2377)
  %60 = icmp eq i32 %7, 5, !dbg !2435
  %61 = icmp slt i32 %24, 38, !dbg !2437
  %62 = select i1 %61, i32 1, i32 413, !dbg !2437
  %63 = select i1 %60, i32 %62, i32 %59, !dbg !2437
    #dbg_value(i32 %63, !155, !DIExpression(), !2377)
  %64 = load i32, ptr @simPose, align 4, !dbg !2438
  %65 = icmp eq i32 %64, %63, !dbg !2440
  br i1 %65, label %68, label %66, !dbg !2441

66:                                               ; preds = %53
  %67 = select i1 %58, i32 1, i32 2, !dbg !2442
  tail call void @BtlObjAnim_PlayAuto(ptr noundef %9, i32 noundef %63, i32 noundef %67) #10, !dbg !2444
  store i32 %63, ptr @simPose, align 4, !dbg !2445
  br label %68, !dbg !2446

68:                                               ; preds = %66, %53
    #dbg_value(i1 %56, !160, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2377)
  br i1 %56, label %69, label %74, !dbg !2447

69:                                               ; preds = %68
  %70 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 1) #10, !dbg !2448
  %71 = freeze i32 %70, !dbg !2449
  %72 = icmp eq i32 %71, 0, !dbg !2449
    #dbg_value(i1 %72, !161, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2377)
  %73 = select i1 %72, i32 1440, i32 840, !dbg !2450
  br label %74, !dbg !2450

74:                                               ; preds = %69, %68
  %75 = phi i1 [ false, %68 ], [ %72, %69 ]
  %76 = phi i32 [ 840, %68 ], [ %73, %69 ], !dbg !2451
    #dbg_value(i32 %76, !162, !DIExpression(), !2377)
  %77 = srem i32 %24, %76, !dbg !2452
  %78 = sitofp i32 %77 to float, !dbg !2453
  %79 = uitofp nneg i32 %76 to float, !dbg !2454
  %80 = fdiv float 0x401921FB40000000, %79, !dbg !2455
  %81 = fmul float %80, %78, !dbg !2456
    #dbg_value(float %81, !163, !DIExpression(), !2377)
  %82 = tail call float @BtlStage_GetRadius() #10, !dbg !2457
  %83 = fmul float %82, 0x3FD47AE140000000, !dbg !2458
    #dbg_value(float %83, !165, !DIExpression(), !2377)
  %84 = fcmp ogt float %83, 8.000000e+01, !dbg !2459
  %85 = fcmp olt float %83, 2.000000e+03
  %86 = and i1 %84, %85, !dbg !2461
  %87 = select i1 %86, float %83, float 3.000000e+02, !dbg !2461
    #dbg_value(float %87, !165, !DIExpression(), !2377)
  br i1 %56, label %90, label %88, !dbg !2462

88:                                               ; preds = %74
  store float 0.000000e+00, ptr addrspace(271) %11, align 4, !dbg !2463
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2392, !dbg !2464
  store float 0.000000e+00, ptr addrspace(271) %89, align 4, !dbg !2465
  br label %124, !dbg !2466

90:                                               ; preds = %74
  %91 = tail call float @Mathf_Sin(float noundef %81) #10, !dbg !2467
  %92 = fmul float %87, %91, !dbg !2468
  store float %92, ptr addrspace(271) %11, align 4, !dbg !2469
  %93 = fadd float %81, 0x3FF921FB40000000, !dbg !2470
  %94 = tail call float @Mathf_Sin(float noundef %93) #10, !dbg !2471
  %95 = fsub float 1.000000e+00, %94, !dbg !2472
  %96 = fmul float %87, %95, !dbg !2473
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2392, !dbg !2464
  store float %96, ptr addrspace(271) %97, align 4, !dbg !2474
  %98 = load i32, ptr @sStagePreviewId, align 4
  %99 = icmp eq i32 %98, 28673
  br i1 %99, label %100, label %124, !dbg !2475

100:                                              ; preds = %90
  %101 = tail call ptr @Port_Pad(i32 noundef 0) #10, !dbg !2476
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 328, !dbg !2477
  %103 = load i32, ptr %102, align 8, !dbg !2478
    #dbg_value(i32 %103, !166, !DIExpression(), !2479)
  %104 = select i1 %75, float 0x3F66F00680000000, float 0x3F76872B00000000, !dbg !2480
    #dbg_value(float %104, !169, !DIExpression(), !2479)
  %105 = and i32 %103, 524304, !dbg !2481
  %106 = icmp eq i32 %105, 0, !dbg !2483
  %107 = fmul float %104, 0x3FF9999980000000
  %108 = select i1 %106, float %104, float %107, !dbg !2484
    #dbg_value(float %108, !169, !DIExpression(), !2479)
  %109 = and i32 %103, 262208, !dbg !2485
  %110 = icmp eq i32 %109, 0, !dbg !2487
  %111 = fmul float %108, 0x3FD6666660000000, !dbg !2488
  %112 = select i1 %110, float %108, float %111, !dbg !2488
    #dbg_value(float %112, !169, !DIExpression(), !2479)
  %113 = load float, ptr @simOrbit, align 4, !dbg !2489
  %114 = fadd float %113, %112, !dbg !2490
  %115 = fcmp ult float %114, 0x401921FB40000000, !dbg !2491
  %116 = fadd float %114, 0xC01921FB40000000, !dbg !2493
  %117 = select i1 %115, float %114, float %116, !dbg !2493
  store float %117, ptr @simOrbit, align 4, !dbg !2479
  %118 = tail call float @Mathf_Sin(float noundef %117) #10, !dbg !2494
  %119 = fmul float %118, 4.600000e+02, !dbg !2495
  store float %119, ptr addrspace(271) %11, align 4, !dbg !2496
  %120 = load float, ptr @simOrbit, align 4, !dbg !2497
  %121 = fadd float %120, 0x3FF921FB40000000, !dbg !2498
  %122 = tail call float @Mathf_Sin(float noundef %121) #10, !dbg !2499
  %123 = fmul float %122, 4.600000e+02, !dbg !2500
  store float %123, ptr addrspace(271) %97, align 4, !dbg !2501
  br label %124, !dbg !2502

124:                                              ; preds = %88, %100, %90
  %125 = phi float [ 0.000000e+00, %88 ], [ %123, %100 ], [ %96, %90 ]
  %126 = phi ptr addrspace(271) [ %89, %88 ], [ %97, %100 ], [ %97, %90 ]
  %127 = load i32, ptr @visitObj, align 4, !dbg !2503
  %128 = icmp sgt i32 %127, -1, !dbg !2505
  br i1 %128, label %131, label %129, !dbg !2506

129:                                              ; preds = %124
  %130 = load float, ptr addrspace(271) %11, align 4, !dbg !2507
  br label %136, !dbg !2506

131:                                              ; preds = %124
  %132 = load float, ptr @visitCenter, align 4, !dbg !2508
  %133 = fmul float %54, 0x3FE8F5C280000000, !dbg !2510
  %134 = fadd float %133, %132, !dbg !2511
  store float %134, ptr addrspace(271) %11, align 4, !dbg !2512
  %135 = load float, ptr getelementptr inbounds nuw (i8, ptr @visitCenter, i64 8), align 4, !dbg !2513
  store float %135, ptr addrspace(271) %126, align 4, !dbg !2514
  br label %136, !dbg !2515

136:                                              ; preds = %129, %131
  %137 = phi float [ %125, %129 ], [ %135, %131 ], !dbg !2516
  %138 = phi float [ %130, %129 ], [ %134, %131 ], !dbg !2507
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2517
  store float %138, ptr %4, align 4, !dbg !2518, !DIAssignID !2519
    #dbg_assign(float %138, !170, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2519, ptr %4, !DIExpression(), !2377)
  %139 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2520
  store float -1.000000e+03, ptr %139, align 4, !dbg !2518, !DIAssignID !2521
    #dbg_assign(float -1.000000e+03, !170, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2521, ptr %139, !DIExpression(), !2377)
  %140 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2520
  store float %137, ptr %140, align 4, !dbg !2518, !DIAssignID !2522
    #dbg_assign(float %137, !170, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2522, ptr %140, !DIExpression(), !2377)
  %141 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2520
  store float 1.000000e+00, ptr %141, align 4, !dbg !2518, !DIAssignID !2523
    #dbg_assign(float 1.000000e+00, !170, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2523, ptr %141, !DIExpression(), !2377)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2524
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %5, i8 0, i64 48, i1 false), !dbg !2525, !DIAssignID !2526
    #dbg_assign(i8 0, !179, !DIExpression(), !2526, ptr %5, !DIExpression(), !2377)
  %142 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %4, ptr noundef nonnull %5) #10, !dbg !2527
  %143 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2528
  %144 = load float, ptr %143, align 4, !dbg !2528
  %145 = fcmp ogt float %144, -9.990000e+02, !dbg !2529
  %146 = fcmp olt float %144, 1.000000e+04
  %147 = and i1 %145, %146, !dbg !2530
  %148 = select i1 %147, float %144, float 0.000000e+00, !dbg !2530
    #dbg_value(float %148, !189, !DIExpression(), !2377)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2388, !dbg !2531
  store float %148, ptr addrspace(271) %149, align 4, !dbg !2532
  br i1 %56, label %153, label %150, !dbg !2533

150:                                              ; preds = %136
  %151 = fsub float 0x3FF921FB40000000, %81, !dbg !2534
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2404, !dbg !2535
  store float 0xBFDCCCCCC0000000, ptr addrspace(271) %152, align 4, !dbg !2536
  br label %168, !dbg !2537

153:                                              ; preds = %136
  %154 = fmul float %87, 0xBFEB333320000000, !dbg !2539
    #dbg_value(float %154, !190, !DIExpression(), !2540)
  %155 = fsub float %148, %54, !dbg !2541
  %156 = fadd float %155, -8.000000e+01, !dbg !2542
  store float %156, ptr addrspace(271) %149, align 4, !dbg !2543
  %157 = load i32, ptr @sStagePreviewId, align 4, !dbg !2544
  %158 = icmp eq i32 %157, 28673, !dbg !2546
  %159 = select i1 %158, float -1.200000e+02, float %154, !dbg !2547
    #dbg_value(float %159, !190, !DIExpression(), !2540)
  %160 = fcmp ogt float %156, %159, !dbg !2548
  br i1 %160, label %161, label %162, !dbg !2550

161:                                              ; preds = %153
  store float %159, ptr addrspace(271) %149, align 4, !dbg !2551
  br label %162, !dbg !2552

162:                                              ; preds = %153, %161
  %163 = fsub float 0x3FF921FB40000000, %81, !dbg !2553
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2404, !dbg !2535
  store float %163, ptr addrspace(271) %164, align 4, !dbg !2554
  br i1 %158, label %165, label %168, !dbg !2555

165:                                              ; preds = %162
  %166 = load float, ptr @simOrbit, align 4, !dbg !2556
  %167 = fadd float %166, 0x3FF921FB40000000, !dbg !2557
  store float %167, ptr addrspace(271) %164, align 4, !dbg !2558
  br label %168, !dbg !2559

168:                                              ; preds = %150, %165, %162
  %169 = phi ptr addrspace(271) [ %152, %150 ], [ %164, %165 ], [ %164, %162 ]
  %170 = phi float [ %151, %150 ], [ %163, %165 ], [ %163, %162 ]
  %171 = load i32, ptr @visitObj, align 4, !dbg !2560
  %172 = icmp sgt i32 %171, -1, !dbg !2561
  br i1 %172, label %173, label %242, !dbg !2562

173:                                              ; preds = %168
  %174 = call ptr @BtlObj_Get(i32 noundef %171) #10, !dbg !2563
  %175 = addrspacecast ptr %174 to ptr addrspace(271), !dbg !2564
    #dbg_value(ptr addrspace(271) %175, !193, !DIExpression(), !2565)
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2384, !dbg !2566
    #dbg_value(ptr addrspace(271) %176, !196, !DIExpression(), !2565)
  %177 = load i32, ptr @visitFace, align 4, !dbg !2567
  %178 = icmp eq i32 %177, 1, !dbg !2568
  %179 = icmp eq i32 %177, 4
  %180 = or i1 %178, %179, !dbg !2569
  %181 = load i32, ptr @visitFrames, align 4
  %182 = icmp eq i32 %181, 4
  %183 = select i1 %180, i1 %182, i1 false, !dbg !2569
  br i1 %183, label %184, label %218, !dbg !2569

184:                                              ; preds = %173
    #dbg_value(ptr addrspace(271) %175, !197, !DIExpression(DW_OP_plus_uconst, 2804, DW_OP_stack_value), !2570)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2820, !dbg !2571
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !2572
    #dbg_value(float %186, !200, !DIExpression(), !2570)
  br i1 %179, label %187, label %207, !dbg !2573

187:                                              ; preds = %184
  %188 = call ptr @BtlObj_GetNode(ptr noundef %174, i32 noundef 11) #10, !dbg !2574
  %189 = addrspacecast ptr %188 to ptr addrspace(271), !dbg !2575
    #dbg_value(ptr addrspace(271) %189, !201, !DIExpression(), !2576)
  %190 = call ptr @BtlObj_GetNode(ptr noundef %174, i32 noundef 15) #10, !dbg !2577
  %191 = addrspacecast ptr %190 to ptr addrspace(271), !dbg !2578
    #dbg_value(ptr addrspace(271) %191, !204, !DIExpression(), !2576)
  %192 = icmp ne ptr addrspace(271) %189, null, !dbg !2579
  %193 = icmp ne ptr addrspace(271) %191, null
  %194 = select i1 %192, i1 %193, i1 false, !dbg !2580
  br i1 %194, label %195, label %207, !dbg !2580

195:                                              ; preds = %187
  %196 = load float, ptr addrspace(271) %185, align 4, !dbg !2581
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2808, !dbg !2582
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !2582
  %199 = fsub float %196, %198, !dbg !2583
  %200 = call fastcc float @ChrView_FootBottom(ptr noundef %174, ptr noundef %188, i32 noundef 11, float noundef %199) #11, !dbg !2584
    #dbg_value(float %200, !205, !DIExpression(), !2585)
  %201 = load float, ptr addrspace(271) %185, align 4, !dbg !2586
  %202 = load float, ptr addrspace(271) %197, align 4, !dbg !2587
  %203 = fsub float %201, %202, !dbg !2588
  %204 = call fastcc float @ChrView_FootBottom(ptr noundef %174, ptr noundef %190, i32 noundef 15, float noundef %203) #11, !dbg !2589
    #dbg_value(float %204, !208, !DIExpression(), !2585)
  %205 = fcmp ogt float %200, %204, !dbg !2590
  %206 = select i1 %205, float %200, float %204, !dbg !2591
    #dbg_value(float %206, !200, !DIExpression(), !2570)
  br label %207, !dbg !2592

207:                                              ; preds = %187, %195, %184
  %208 = phi float [ %186, %184 ], [ %206, %195 ], [ %186, %187 ], !dbg !2570
    #dbg_value(float %208, !200, !DIExpression(), !2570)
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2388, !dbg !2593
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !2593
  %211 = fcmp olt float %208, %210, !dbg !2595
  br i1 %211, label %212, label %218, !dbg !2596

212:                                              ; preds = %207
  %213 = fmul float %54, 2.000000e+00, !dbg !2597
  %214 = fsub float %210, %213, !dbg !2598
  %215 = fcmp ogt float %208, %214, !dbg !2599
  br i1 %215, label %216, label %218, !dbg !2600

216:                                              ; preds = %212
  %217 = fsub float %210, %208, !dbg !2601
  store float %217, ptr @visitSole, align 4, !dbg !2602
  br label %218, !dbg !2603

218:                                              ; preds = %207, %212, %216, %173
  %219 = load i32, ptr @visitFrames, align 4, !dbg !2604
  %220 = add nsw i32 %219, 1, !dbg !2605
  store i32 %220, ptr @visitFrames, align 4, !dbg !2606
  %221 = load float, ptr @visitCenter, align 4, !dbg !2607
  %222 = fmul float %54, 0x3FE8F5C280000000, !dbg !2608
  %223 = fsub float %221, %222, !dbg !2609
  store float %223, ptr addrspace(271) %176, align 4, !dbg !2610
  %224 = load float, ptr getelementptr inbounds nuw (i8, ptr @visitCenter, i64 8), align 4, !dbg !2611
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2392, !dbg !2612
  store float %224, ptr addrspace(271) %225, align 4, !dbg !2613
  store float %223, ptr %4, align 4, !dbg !2614, !DIAssignID !2615
    #dbg_assign(float %223, !170, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2615, ptr %4, !DIExpression(), !2377)
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !2616
  store float %226, ptr %140, align 4, !dbg !2617, !DIAssignID !2618
    #dbg_assign(float %226, !170, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2618, ptr %140, !DIExpression(), !2377)
  store float -1.000000e+03, ptr %139, align 4, !dbg !2619, !DIAssignID !2620
    #dbg_assign(float -1.000000e+03, !170, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2620, ptr %139, !DIExpression(), !2377)
  %227 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %4, ptr noundef nonnull %5) #10, !dbg !2621
  %228 = load float, ptr %143, align 4, !dbg !2622
  %229 = fcmp ogt float %228, -9.990000e+02, !dbg !2623
  %230 = fcmp olt float %228, 1.000000e+04
  %231 = and i1 %229, %230, !dbg !2624
  %232 = select i1 %231, float %228, float %148, !dbg !2624
  %233 = load float, ptr @visitSole, align 4, !dbg !2625
  %234 = fadd float %233, %232, !dbg !2626
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2388, !dbg !2627
  store float %234, ptr addrspace(271) %235, align 4, !dbg !2628
  %236 = load i32, ptr @visitFace, align 4, !dbg !2629
  %237 = icmp eq i32 %236, 8, !dbg !2631
  br i1 %237, label %238, label %240, !dbg !2632

238:                                              ; preds = %218
  %239 = fadd float %234, -7.000000e+00, !dbg !2633
  store float %239, ptr addrspace(271) %235, align 4, !dbg !2634
  br label %240, !dbg !2635

240:                                              ; preds = %238, %218
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 2404, !dbg !2636
  store float 0x3FF147AE00000000, ptr addrspace(271) %241, align 4, !dbg !2637
  store float 0xBFF147AE00000000, ptr addrspace(271) %169, align 4, !dbg !2638
  call void @BtlObjXf_Update(ptr noundef %174) #10, !dbg !2639
  br label %242, !dbg !2640

242:                                              ; preds = %240, %168
  call void @BtlObjXf_Update(ptr noundef %9) #10, !dbg !2641
  %243 = fmul float %54, 0x4006666660000000, !dbg !2642
    #dbg_value(float %243, !209, !DIExpression(), !2377)
  %244 = fmul float %243, 0x3FF7333320000000
  %245 = select i1 %56, float %244, float %243, !dbg !2643
    #dbg_value(float %245, !209, !DIExpression(), !2377)
  %246 = xor i1 %56, true, !dbg !2645
  %247 = or i1 %75, %246, !dbg !2646
  %248 = fadd float %170, 0x3FD47AE140000000, !dbg !2646
  %249 = select i1 %247, float 0x400921FB40000000, float %248, !dbg !2646
    #dbg_value(float %249, !210, !DIExpression(), !2377)
  %250 = load i32, ptr @sStagePreviewId, align 4
  %251 = icmp eq i32 %250, 28673
  %252 = select i1 %56, i1 %251, i1 false, !dbg !2647
  %253 = load float, ptr @simOrbit, align 4, !dbg !2647
  %254 = fadd float %253, 0x3FF921FB40000000, !dbg !2647
  %255 = select i1 %75, float 0.000000e+00, float %254, !dbg !2647
  %256 = select i1 %252, float %255, float %249, !dbg !2647
    #dbg_value(float %256, !210, !DIExpression(), !2377)
  %257 = select i1 %56, float 0xBFCEB851E0000000, float 0xBFB70A3D60000000, !dbg !2649
  call void @OrbitCam_SetAngles(float noundef %257, float noundef %256, float noundef 0.000000e+00) #10, !dbg !2650
  %258 = load float, ptr addrspace(271) %126, align 4, !dbg !2651
    #dbg_value(float %258, !211, !DIExpression(), !2652)
  %259 = load float, ptr addrspace(271) %149, align 4, !dbg !2653
  %260 = fmul float %54, 0x3FE0A3D700000000, !dbg !2654
  %261 = fsub float %259, %260, !dbg !2655
    #dbg_value(float %261, !213, !DIExpression(), !2652)
  %262 = load float, ptr addrspace(271) %11, align 4, !dbg !2656
  %263 = fmul float %245, 0x3FC1EB8500000000, !dbg !2657
  %264 = call float @Port_WideFactor() #10, !dbg !2658
  %265 = fmul float %263, %264, !dbg !2659
  %266 = fadd float %262, %265, !dbg !2660
    #dbg_value(float %266, !214, !DIExpression(), !2652)
  call void @OrbitCam_SetTarget(float noundef %266, float noundef %261, float noundef %258) #10, !dbg !2661
  %267 = load i32, ptr @visitObj, align 4, !dbg !2662
  %268 = icmp sgt i32 %267, -1, !dbg !2663
  br i1 %268, label %269, label %287, !dbg !2664

269:                                              ; preds = %242
  %270 = call ptr @BtlObj_Get(i32 noundef %267) #10, !dbg !2665
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 2804, !dbg !2666
  %272 = addrspacecast ptr %271 to ptr addrspace(271), !dbg !2667
    #dbg_value(ptr addrspace(271) %272, !215, !DIExpression(), !2668)
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 16, !dbg !2669
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !2669
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 4, !dbg !2670
  %276 = load float, ptr addrspace(271) %275, align 4, !dbg !2670
  %277 = fsub float %274, %276, !dbg !2671
    #dbg_value(float %277, !218, !DIExpression(), !2668)
  %278 = fcmp ogt float %277, %54, !dbg !2672
  %279 = fcmp olt float %277, 2.000000e+02
  %280 = and i1 %278, %279, !dbg !2674
  %281 = select i1 %280, float %277, float %54, !dbg !2674
    #dbg_value(float %281, !153, !DIExpression(), !2377)
  %282 = fmul float %281, 0x400B333320000000, !dbg !2675
    #dbg_value(float %282, !209, !DIExpression(), !2377)
  %283 = load float, ptr @visitCenter, align 4, !dbg !2676
  %284 = fmul float %281, 0x3FD70A3D60000000, !dbg !2677
  %285 = fsub float %148, %284, !dbg !2678
  %286 = load float, ptr getelementptr inbounds nuw (i8, ptr @visitCenter, i64 8), align 4, !dbg !2679
  call void @OrbitCam_SetTarget(float noundef %283, float noundef %285, float noundef %286) #10, !dbg !2680
  br label %287, !dbg !2681

287:                                              ; preds = %269, %242
  %288 = phi float [ %282, %269 ], [ %245, %242 ], !dbg !2377
    #dbg_value(float %288, !209, !DIExpression(), !2377)
  call void @OrbitCam_SetDistRange(float noundef %288, float noundef %288) #10, !dbg !2682
  call void @OrbitCam_SetDist(float noundef %288) #10, !dbg !2683
  call void @ChrView_Update() #11, !dbg !2684
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2685
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2685
  ret void, !dbg !2686
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @SimVisit(i32 noundef %0, i32 noundef %1, i32 noundef %2) unnamed_addr #1 !dbg !2687 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2715
    #dbg_assign(i1 poison, !2694, !DIExpression(), !2715, ptr %4, !DIExpression(), !2716)
    #dbg_value(i32 %0, !2689, !DIExpression(), !2717)
    #dbg_value(i32 %1, !2690, !DIExpression(), !2717)
    #dbg_value(i32 %2, !2691, !DIExpression(), !2717)
  %5 = icmp slt i32 %0, 0, !dbg !2718
  %6 = icmp eq i32 %2, 3
  %7 = and i1 %5, %6, !dbg !2719
  br i1 %7, label %30, label %8, !dbg !2719

8:                                                ; preds = %3
    #dbg_value(i32 %0, !2720, !DIExpression(), !2732)
    #dbg_value(i32 %1, !2723, !DIExpression(), !2732)
  switch i32 %0, label %28 [
    i32 0, label %9
    i32 1, label %30
    i32 5, label %22
    i32 4, label %23
    i32 6, label %29
    i32 3, label %29
    i32 2, label %29
    i32 8, label %26
    i32 9, label %27
  ], !dbg !2734

9:                                                ; preds = %8
    #dbg_value(i32 42, !2724, !DIExpression(), !2735)
  %10 = tail call i32 @PortStages_Count() #10, !dbg !2736
  %11 = icmp sgt i32 %10, 0, !dbg !2737
  br i1 %11, label %12, label %30, !dbg !2738

12:                                               ; preds = %9, %17
  %13 = phi i32 [ %18, %17 ], [ 42, %9 ]
    #dbg_value(i32 %13, !2724, !DIExpression(), !2735)
    #dbg_value(ptr @.str.6, !2727, !DIExpression(), !2739)
  %14 = tail call ptr @PortStages_File(i32 noundef %13) #10, !dbg !2740
    #dbg_value(ptr %14, !2731, !DIExpression(), !2739)
  %15 = tail call i32 @strcmp(ptr noundef %14, ptr noundef nonnull @.str.6) #10, !dbg !2741
  %16 = icmp eq i32 %15, 0, !dbg !2742
  br i1 %16, label %30, label %17, !dbg !2743

17:                                               ; preds = %12
  %18 = add nuw nsw i32 %13, 1, !dbg !2744
    #dbg_value(i32 %18, !2724, !DIExpression(), !2735)
  %19 = tail call i32 @PortStages_Count() #10, !dbg !2736
  %20 = add nsw i32 %19, 41, !dbg !2745
  %21 = icmp slt i32 %13, %20, !dbg !2745
  br i1 %21, label %12, label %30, !dbg !2746, !llvm.loop !2747

22:                                               ; preds = %8
  br label %30, !dbg !2750

23:                                               ; preds = %8
  %24 = icmp eq i32 %1, 33, !dbg !2752
  %25 = select i1 %24, i32 8, i32 5, !dbg !2754
  br label %30, !dbg !2755

26:                                               ; preds = %8
  br label %30, !dbg !2756

27:                                               ; preds = %8
  br label %30, !dbg !2758

28:                                               ; preds = %8
  br label %30, !dbg !2760

29:                                               ; preds = %8, %8, %8
  br label %30, !dbg !2761

30:                                               ; preds = %17, %12, %29, %28, %27, %26, %23, %22, %9, %8, %3
  %31 = phi i32 [ 28673, %3 ], [ 22, %28 ], [ 12, %29 ], [ 5, %22 ], [ %25, %23 ], [ 28672, %8 ], [ 19, %26 ], [ 7, %27 ], [ 7, %9 ], [ %13, %12 ], [ 7, %17 ], !dbg !2762
    #dbg_value(i32 %31, !2692, !DIExpression(), !2717)
  %32 = load i32, ptr @visitFace, align 4, !dbg !2763
  %33 = icmp eq i32 %0, %32, !dbg !2765
  br i1 %33, label %34, label %35, !dbg !2766

34:                                               ; preds = %30
  tail call fastcc void @SimChangeMap(i32 noundef %31) #11, !dbg !2767
  br label %92, !dbg !2769

35:                                               ; preds = %30
  %36 = tail call i32 @Port_SimClock() #10, !dbg !2770
    #dbg_value(i32 %36, !2693, !DIExpression(), !2717)
  %37 = load i32, ptr @visitObj, align 4, !dbg !2771
  %38 = icmp sgt i32 %37, -1, !dbg !2775
  br i1 %38, label %39, label %41, !dbg !2776

39:                                               ; preds = %35
  %40 = tail call i32 @BtlObj_Destroy(i32 noundef %37) #10, !dbg !2777
  br label %41, !dbg !2777

41:                                               ; preds = %35, %39
  store i32 -1, ptr @visitObj, align 4, !dbg !2778
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull @visitFiles) #10, !dbg !2779
  store i32 %0, ptr @visitFace, align 4, !dbg !2780
  tail call fastcc void @SimChangeMap(i32 noundef %31) #11, !dbg !2781
  store float 0.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @visitCenter, i64 8), align 4, !dbg !2782
  store float 0.000000e+00, ptr @visitCenter, align 4, !dbg !2783
  store i32 0, ptr @visitFrames, align 4, !dbg !2784
  store float 0.000000e+00, ptr @visitSole, align 4, !dbg !2785
  %42 = icmp sgt i32 %0, -1, !dbg !2786
  %43 = load i32, ptr @sStagePreviewId, align 4
  %44 = icmp eq i32 %43, 8
  %45 = select i1 %42, i1 %44, i1 false, !dbg !2787
  br i1 %45, label %46, label %48, !dbg !2787

46:                                               ; preds = %41
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2788
  %47 = call i32 @BtlStage_GetStartPlace(i32 noundef 0, ptr noundef nonnull @visitCenter, ptr noundef nonnull %4, i32 noundef 0) #10, !dbg !2789
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2790
  br label %49, !dbg !2791

48:                                               ; preds = %41
  br i1 %42, label %49, label %88, !dbg !2791

49:                                               ; preds = %46, %48
  %50 = icmp ult i32 %0, 10, !dbg !2792
  %51 = trunc i32 %0 to i16, !dbg !2793
  %52 = lshr i16 561, %51, !dbg !2793
  %53 = trunc i16 %52 to i1, !dbg !2793
  %54 = select i1 %50, i1 %53, i1 false, !dbg !2792
  br i1 %54, label %55, label %65, !dbg !2792

55:                                               ; preds = %49
  %56 = zext nneg i32 %0 to i64, !dbg !2792
  %57 = getelementptr inbounds nuw i32, ptr @switch.table.SimVisit, i64 %56, !dbg !2792
  %58 = load i32, ptr %57, align 4, !dbg !2792
    #dbg_value(i32 %58, !2697, !DIExpression(), !2794)
    #dbg_value(i32 %58, !350, !DIExpression(), !2795)
    #dbg_value(i32 0, !351, !DIExpression(), !2795)
    #dbg_value(i32 0, !352, !DIExpression(), !2795)
  %59 = mul nuw nsw i32 %58, 10, !dbg !2797
  %60 = add nuw nsw i32 %59, 1424, !dbg !2798
  %61 = call i32 @Port_Beta8ResolveFile(i32 noundef %58, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %60) #10, !dbg !2799
    #dbg_value(i32 %61, !2700, !DIExpression(), !2800)
    #dbg_value(ptr @visitFiles, !2704, !DIExpression(), !2800)
  call void @BtlRes_LoadSingle(i32 noundef 1, ptr noundef nonnull @visitFiles, i32 noundef %61) #10, !dbg !2801
  br label %62, !dbg !2802

62:                                               ; preds = %62, %55
  %63 = call i32 @File_UpdateRequests() #10, !dbg !2803
  %64 = icmp eq i32 %63, 0, !dbg !2804
  br i1 %64, label %62, label %72, !dbg !2805

65:                                               ; preds = %49
    #dbg_value(i32 -1, !2697, !DIExpression(), !2794)
  %66 = load i1, ptr @refStreetActive, align 4, !dbg !2806
  %67 = icmp eq i32 %0, 6
  %68 = and i1 %67, %66, !dbg !2808
  %69 = select i1 %68, i32 106, i32 %0, !dbg !2808
  %70 = call i32 @Port_SimReadModel(i32 noundef %69, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @visitFiles, i64 4)) #10, !dbg !2809
  %71 = inttoptr i32 %70 to ptr addrspace(271), !dbg !2810
  store ptr addrspace(271) %71, ptr @visitFiles, align 16, !dbg !2811
  store i32 1424, ptr getelementptr inbounds nuw (i8, ptr @visitFiles, i64 8), align 8, !dbg !2812
  br label %74

72:                                               ; preds = %62
  %73 = load ptr addrspace(271), ptr @visitFiles, align 16, !dbg !2813
  br label %74, !dbg !2813

74:                                               ; preds = %72, %65
  %75 = phi ptr addrspace(271) [ %73, %72 ], [ %71, %65 ], !dbg !2813
  %76 = icmp eq ptr addrspace(271) %75, null, !dbg !2814
  br i1 %76, label %88, label %77, !dbg !2815

77:                                               ; preds = %74
  %78 = call i32 @BtlObj_Create(i32 noundef 3, ptr noundef nonnull @visitFiles, i32 noundef 1) #10, !dbg !2816
  store i32 %78, ptr @visitObj, align 4, !dbg !2817
  %79 = icmp sgt i32 %78, -1, !dbg !2818
  br i1 %79, label %80, label %88, !dbg !2819

80:                                               ; preds = %77
  %81 = call ptr @BtlObj_Get(i32 noundef %78) #10, !dbg !2820
  %82 = addrspacecast ptr %81 to ptr addrspace(271), !dbg !2821
    #dbg_value(ptr addrspace(271) %82, !2706, !DIExpression(), !2822)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 2624, !dbg !2823
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !2824
  %85 = and i32 %84, -33554433, !dbg !2825
  store i32 %85, ptr addrspace(271) %83, align 4, !dbg !2826
  %86 = icmp eq i32 %0, 6, !dbg !2827
  %87 = select i1 %86, i32 1, i32 2, !dbg !2828
  call void @BtlObjAnim_PlayModel(ptr noundef %81, i32 noundef 7, i32 noundef %87) #10, !dbg !2829
  br label %88, !dbg !2830

88:                                               ; preds = %74, %80, %77, %48
  %89 = call i32 @Port_SimClock() #10, !dbg !2831
  %90 = sub nsw i32 %89, %36, !dbg !2832
    #dbg_value(i32 %90, !2711, !DIExpression(), !2833)
  %91 = load i32, ptr @sStagePreviewId, align 4, !dbg !2834
    #dbg_value(i32 %91, !2713, !DIExpression(), !2833)
    #dbg_value(i32 %0, !2714, !DIExpression(), !2833)
  call void @Port_SimTiming(i32 noundef %0, i32 noundef %91, i32 noundef %90) #10, !dbg !2835
  br label %92, !dbg !2836

92:                                               ; preds = %88, %34
  ret void, !dbg !2837
}

; Function Attrs: noimplicitfloat
declare !dbg !2838 dso_local void @BtlObjAnim_PlayAuto(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2841 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2844 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_RefSpeaking(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !2901 {
    #dbg_value(i32 %0, !2903, !DIExpression(), !2920)
    #dbg_value(i32 %1, !2904, !DIExpression(), !2920)
    #dbg_value(i32 %2, !2905, !DIExpression(), !2920)
  %4 = icmp sgt i32 %0, 1, !dbg !2921
  %5 = shl nsw i32 %0, 7, !dbg !2922
  %6 = shl nsw i32 %1, 3, !dbg !2922
  %7 = add nsw i32 %6, %5, !dbg !2922
  %8 = add nsw i32 %7, %2, !dbg !2922
  %9 = select i1 %4, i32 %8, i32 -1, !dbg !2922
    #dbg_value(i32 %9, !2906, !DIExpression(), !2920)
  %10 = load i32, ptr @refLine, align 4, !dbg !2923
  %11 = icmp eq i32 %9, %10, !dbg !2924
  br i1 %11, label %59, label %12, !dbg !2925

12:                                               ; preds = %3
  store i32 0, ptr @refKeyCount, align 4, !dbg !2926
  store i32 0, ptr @refLipFrame, align 4, !dbg !2927
  store i32 0, ptr @refSpeech, align 4, !dbg !2928
  store ptr addrspace(271) null, ptr @refKeys, align 4, !dbg !2929
  store i32 %9, ptr @refLine, align 4, !dbg !2930
  %13 = load i32, ptr @visitObj, align 4, !dbg !2931
  %14 = icmp sgt i32 %13, -1, !dbg !2932
  br i1 %14, label %15, label %59, !dbg !2933

15:                                               ; preds = %12
  %16 = icmp eq i32 %2, 0, !dbg !2934
  %17 = add nsw i32 %2, 4, !dbg !2935
  %18 = select i1 %16, i32 %1, i32 %17, !dbg !2935
  %19 = srem i32 %18, 10, !dbg !2936
    #dbg_value(i32 %19, !2907, !DIExpression(), !2937)
  %20 = icmp sgt i32 %9, -1, !dbg !2938
  %21 = load ptr addrspace(271), ptr @visitFiles, align 16
  %22 = icmp ne ptr addrspace(271) %21, null
  %23 = select i1 %20, i1 %22, i1 false, !dbg !2939
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @visitFiles, i64 4), align 4
  %25 = icmp sgt i32 %24, 252
  %26 = select i1 %23, i1 %25, i1 false, !dbg !2939
  br i1 %26, label %27, label %59, !dbg !2939

27:                                               ; preds = %15
    #dbg_value(ptr addrspace(271) %21, !2912, !DIExpression(), !2940)
  %28 = getelementptr i32, ptr addrspace(271) %21, i32 %19, !dbg !2941
  %29 = getelementptr i8, ptr addrspace(271) %28, i32 212, !dbg !2941
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2942
    #dbg_value(i32 %30, !2915, !DIExpression(), !2940)
  %31 = add nsw i32 %24, -20, !dbg !2943
  %32 = icmp ult i32 %30, %31, !dbg !2944
  br i1 %32, label %33, label %56, !dbg !2945

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %30, !dbg !2946
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !2946
  %36 = icmp eq i32 %35, 1397770572, !dbg !2947
  br i1 %36, label %37, label %56, !dbg !2948

37:                                               ; preds = %33
    #dbg_value(ptr addrspace(271) %34, !2916, !DIExpression(), !2949)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !2950
  %39 = load i16, ptr addrspace(271) %38, align 2, !dbg !2951
  %40 = zext i16 %39 to i32, !dbg !2952
    #dbg_value(i32 %40, !2919, !DIExpression(), !2949)
  %41 = add i16 %39, -1, !dbg !2953
  %42 = icmp ult i16 %41, 31, !dbg !2953
  br i1 %42, label %43, label %56, !dbg !2953

43:                                               ; preds = %37
  %44 = add nuw nsw i32 %30, 16, !dbg !2955
  %45 = shl nuw nsw i32 %40, 2, !dbg !2956
  %46 = add nuw i32 %44, %45, !dbg !2957
  %47 = icmp ugt i32 %46, %24, !dbg !2958
  br i1 %47, label %56, label %48, !dbg !2959

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !2960
  store ptr addrspace(271) %49, ptr @refKeys, align 4, !dbg !2962
  store i32 %40, ptr @refKeyCount, align 4, !dbg !2963
  %50 = getelementptr i8, ptr addrspace(271) %49, i32 %45, !dbg !2964
  %51 = getelementptr i8, ptr addrspace(271) %50, i32 -4, !dbg !2964
  %52 = load i16, ptr addrspace(271) %51, align 2, !dbg !2964
  %53 = lshr i16 %52, 1, !dbg !2965
  %54 = add nuw i16 %53, 1, !dbg !2966
  %55 = zext i16 %54 to i32, !dbg !2966
  store i32 %55, ptr @refSpeech, align 4, !dbg !2967
  br label %56, !dbg !2968

56:                                               ; preds = %37, %43, %48, %33, %27
  %57 = phi i32 [ 0, %37 ], [ 0, %43 ], [ %40, %48 ], [ 0, %33 ], [ 0, %27 ], !dbg !2969
  %58 = phi i32 [ 0, %37 ], [ 0, %43 ], [ %55, %48 ], [ 0, %33 ], [ 0, %27 ], !dbg !2970
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.5, i32 noundef %19, i32 noundef %58, i32 noundef %57, i32 noundef %9) #10, !dbg !2971
  br label %59, !dbg !2972

59:                                               ; preds = %15, %56, %12, %3
  ret void, !dbg !2973
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_RefBegin() local_unnamed_addr #1 !dbg !2974 {
    #dbg_value(i32 12, !2976, !DIExpression(), !2979)
    #dbg_value(i32 1154, !2977, !DIExpression(), !2979)
  %1 = tail call i32 @File_GetSize(i32 noundef 1154) #10, !dbg !2980
    #dbg_value(i32 %1, !2978, !DIExpression(), !2979)
  %2 = icmp slt i32 %1, 9, !dbg !2981
  br i1 %2, label %12, label %3, !dbg !2983

3:                                                ; preds = %0
  %4 = tail call i32 @Port_GameBigAlloc(i32 noundef %1) #10, !dbg !2984
  %5 = inttoptr i32 %4 to ptr addrspace(271), !dbg !2985
  store ptr addrspace(271) %5, ptr @sStagePreviewBuffer, align 4, !dbg !2986
  %6 = icmp eq i32 %4, 0, !dbg !2987
  br i1 %6, label %12, label %7, !dbg !2989

7:                                                ; preds = %3
  store i32 12, ptr @sStagePreviewId, align 4, !dbg !2990
  store i32 1154, ptr @sStagePreviewFile, align 4, !dbg !2991
  store i32 %1, ptr @sStagePreviewSize, align 4, !dbg !2992
  tail call fastcc void @ChrView_Begin() #11, !dbg !2993
  tail call void @Load_RunBlocking() #10, !dbg !2995
  tail call fastcc void @ChrView_Finish() #11, !dbg !2996
  %8 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !2997
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !2998
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !2999
  %10 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !3000
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !3001
  store i32 1, ptr addrspace(271) %11, align 4, !dbg !3002
  tail call void @OrbitCam_SetFloorClamp(i32 noundef 0) #10, !dbg !3003
  tail call void @OrbitCam_SetPadLocked(i32 noundef 1) #10, !dbg !3004
  tail call void @StgAmb_Init() #10, !dbg !3005
  store i1 true, ptr @refStreetActive, align 4, !dbg !3006
  tail call fastcc void @SimVisit(i32 noundef 6, i32 noundef 0, i32 noundef 0) #11, !dbg !3007
  store i32 -1, ptr @refLine, align 4, !dbg !3008
  store i32 0, ptr @refSpeech, align 4, !dbg !3009
  store float 0.000000e+00, ptr @refAperture, align 4, !dbg !3010
  store float 0.000000e+00, ptr @refHeight, align 4, !dbg !3011
  store ptr addrspace(271) null, ptr @refKeys, align 4, !dbg !3012
  store i1 true, ptr @refStreetActive, align 4, !dbg !3013
  store i1 true, ptr @refScene, align 4, !dbg !3014
  br label %12, !dbg !3015

12:                                               ; preds = %3, %0, %7
  ret void, !dbg !3016
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_RefDraw() local_unnamed_addr #1 !dbg !3017 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !3038
    #dbg_assign(i1 poison, !3025, !DIExpression(), !3038, ptr %1, !DIExpression(), !3039)
  %2 = alloca %struct.anon.0, align 4, !DIAssignID !3040
    #dbg_assign(i1 poison, !3026, !DIExpression(), !3040, ptr %2, !DIExpression(), !3039)
  %3 = load i1, ptr @refScene, align 4, !dbg !3041
  br i1 %3, label %4, label %77, !dbg !3043

4:                                                ; preds = %0
  %5 = load i32, ptr @visitObj, align 4, !dbg !3044
  %6 = icmp sgt i32 %5, -1, !dbg !3045
  br i1 %6, label %7, label %49, !dbg !3046

7:                                                ; preds = %4
  %8 = tail call ptr @BtlObj_Get(i32 noundef %5) #10, !dbg !3047
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3048
    #dbg_value(ptr addrspace(271) %9, !3019, !DIExpression(), !3039)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2384, !dbg !3049
    #dbg_value(ptr addrspace(271) %10, !3022, !DIExpression(), !3039)
    #dbg_value(ptr addrspace(271) %9, !3023, !DIExpression(DW_OP_plus_uconst, 2804, DW_OP_stack_value), !3039)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2820, !dbg !3050
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !3050
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2808, !dbg !3051
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !3051
  %15 = fsub float %12, %14, !dbg !3052
    #dbg_value(float %15, !3024, !DIExpression(), !3039)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !3053
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %1, ptr noundef nonnull align 4 dereferenceable(16) @__const.Port_RefDraw.probe, i64 16, i1 false), !dbg !3054, !DIAssignID !3055
    #dbg_assign(i1 poison, !3025, !DIExpression(), !3055, ptr %1, !DIExpression(), !3039)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3056
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %2, i8 0, i64 48, i1 false), !dbg !3057, !DIAssignID !3058
    #dbg_assign(i8 0, !3026, !DIExpression(), !3058, ptr %2, !DIExpression(), !3039)
  %16 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %1, ptr noundef nonnull %2) #10, !dbg !3059
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2392, !dbg !3060
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !3061
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !3062
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3063
  %19 = load float, ptr %18, align 4, !dbg !3063
  %20 = fcmp ogt float %19, -9.990000e+02, !dbg !3064
  %21 = fcmp olt float %19, 1.000000e+04
  %22 = and i1 %20, %21, !dbg !3065
  %23 = select i1 %22, float %19, float 0.000000e+00, !dbg !3065
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2388, !dbg !3066
  store float %23, ptr addrspace(271) %24, align 4, !dbg !3067
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2404, !dbg !3068
  store float 0x3FD851EB80000000, ptr addrspace(271) %25, align 4, !dbg !3069
  call void @BtlObjXf_Update(ptr noundef %8) #10, !dbg !3070
  %26 = fcmp ogt float %15, 1.000000e+01, !dbg !3071
  %27 = fcmp olt float %15, 2.000000e+02
  %28 = and i1 %26, %27, !dbg !3073
  %29 = select i1 %28, float %15, float 4.200000e+01, !dbg !3073
    #dbg_value(float %29, !3024, !DIExpression(), !3039)
  %30 = load float, ptr @refHeight, align 4, !dbg !3074
  %31 = fcmp oeq float %30, 0.000000e+00, !dbg !3076
  br i1 %31, label %32, label %40, !dbg !3077

32:                                               ; preds = %7
  %33 = load float, ptr addrspace(271) %11, align 4, !dbg !3078
  %34 = load float, ptr addrspace(271) %13, align 4, !dbg !3079
  %35 = fsub float %33, %34, !dbg !3080
  %36 = fcmp ogt float %35, 1.000000e+01, !dbg !3081
  %37 = fcmp olt float %35, 2.000000e+02
  %38 = and i1 %36, %37, !dbg !3082
  br i1 %38, label %39, label %40, !dbg !3082

39:                                               ; preds = %32
  store float %29, ptr @refHeight, align 4, !dbg !3083
  br label %40, !dbg !3084

40:                                               ; preds = %39, %32, %7
  %41 = phi float [ %29, %39 ], [ %30, %32 ], [ %30, %7 ], !dbg !3085
  %42 = fcmp ogt float %41, 0.000000e+00, !dbg !3086
  %43 = select i1 %42, float %41, float %29, !dbg !3087
    #dbg_value(float %43, !3033, !DIExpression(), !3039)
  %44 = fmul float %43, 0x3FEAE147A0000000, !dbg !3088
    #dbg_value(float %44, !3034, !DIExpression(), !3039)
  call void @OrbitCam_SetAngles(float noundef 0xBF926E9780000000, float noundef 0x400921F9E0000000, float noundef 0.000000e+00) #10, !dbg !3089
  %45 = fmul float %44, 0x3FD51EB840000000, !dbg !3090
  %46 = load float, ptr addrspace(271) %24, align 4, !dbg !3091
  %47 = fmul float %43, 0x3FE4CCCCC0000000, !dbg !3092
  %48 = fsub float %46, %47, !dbg !3093
  call void @OrbitCam_SetTarget(float noundef %45, float noundef %48, float noundef 0.000000e+00) #10, !dbg !3094
  call void @OrbitCam_SetDistRange(float noundef %44, float noundef %44) #10, !dbg !3095
  call void @OrbitCam_SetDist(float noundef %44) #10, !dbg !3096
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !3097
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !3097
  br label %49, !dbg !3098

49:                                               ; preds = %40, %4
  %50 = load ptr addrspace(271), ptr @gChrView, align 4, !dbg !3099
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !3100
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !3101
  %52 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3102
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 640, !dbg !3103
  %54 = load float, ptr addrspace(271) %53, align 16, !dbg !3104
    #dbg_value(float %54, !3035, !DIExpression(), !3105)
  %55 = call i32 @Port_PageAspectMilli() #10, !dbg !3106
  %56 = sitofp i32 %55 to float, !dbg !3106
  %57 = fmul float %56, 0x3F489374A0000000, !dbg !3107
    #dbg_value(float %57, !3036, !DIExpression(), !3105)
  %58 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3108
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 656, !dbg !3109
  %60 = load float, ptr addrspace(271) %59, align 16, !dbg !3110
    #dbg_value(float %60, !3037, !DIExpression(), !3105)
  %61 = fdiv float 1.000000e+00, %57, !dbg !3111
  %62 = fsub float 1.000000e+00, %61, !dbg !3112
  %63 = fmul float %62, 1.250000e+02, !dbg !3113
  %64 = fadd float %60, %63, !dbg !3114
  store float %64, ptr addrspace(271) %59, align 16, !dbg !3115
  %65 = fmul float %54, %57, !dbg !3116
  %66 = call float @Port_WideFactor() #10, !dbg !3117
  %67 = fdiv float %65, %66, !dbg !3118
  %68 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3119
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 640, !dbg !3120
  store float %67, ptr addrspace(271) %69, align 16, !dbg !3121
  %70 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3122
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 80, !dbg !3123
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !3124
  call void @View_BuildProjection(ptr noundef %72) #10, !dbg !3125
  call void @ChrView_Update() #11, !dbg !3126
  %73 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3127
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 656, !dbg !3128
  store float %60, ptr addrspace(271) %74, align 16, !dbg !3129
  %75 = load ptr addrspace(271), ptr @gOrbitCam, align 4, !dbg !3130
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 640, !dbg !3131
  store float %54, ptr addrspace(271) %76, align 16, !dbg !3132
  br label %77, !dbg !3133

77:                                               ; preds = %0, %49
  ret void, !dbg !3134
}

; Function Attrs: noimplicitfloat
declare !dbg !3135 dso_local i32 @Port_PageAspectMilli() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3136 dso_local void @View_BuildProjection(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_RefEnd() local_unnamed_addr #1 !dbg !3140 {
  %1 = load i1, ptr @refScene, align 4, !dbg !3141
  br i1 %1, label %2, label %15, !dbg !3143

2:                                                ; preds = %0
  %3 = load i32, ptr @visitObj, align 4, !dbg !3144
  %4 = icmp sgt i32 %3, -1, !dbg !3146
  br i1 %4, label %5, label %7, !dbg !3147

5:                                                ; preds = %2
  %6 = tail call i32 @BtlObj_Destroy(i32 noundef %3) #10, !dbg !3148
  br label %7, !dbg !3148

7:                                                ; preds = %2, %5
  store i32 -1, ptr @visitObj, align 4, !dbg !3149
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull @visitFiles) #10, !dbg !3150
  store i32 -1, ptr @visitFace, align 4, !dbg !3151
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !3152
  %8 = load i32, ptr @sStagePreviewId, align 4, !dbg !3154
  %9 = icmp sgt i32 %8, -1, !dbg !3155
  %10 = load ptr addrspace(271), ptr @gChrView, align 4
  %11 = icmp ne ptr addrspace(271) %10, null
  %12 = select i1 %9, i1 %11, i1 false, !dbg !3156
  br i1 %12, label %13, label %14, !dbg !3156

13:                                               ; preds = %7
  tail call void @ChrView_Term() #11, !dbg !3157
  br label %14, !dbg !3157

14:                                               ; preds = %7, %13
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !3158
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !3159
  store i1 false, ptr @refStreetActive, align 4, !dbg !3160
  store i1 false, ptr @refScene, align 4, !dbg !3161
  br label %15, !dbg !3162

15:                                               ; preds = %0, %14
  ret void, !dbg !3163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SimPaozEnd() local_unnamed_addr #1 !dbg !3164 {
  %1 = load i32, ptr @visitObj, align 4, !dbg !3165
  %2 = icmp sgt i32 %1, -1, !dbg !3167
  br i1 %2, label %3, label %5, !dbg !3168

3:                                                ; preds = %0
  %4 = tail call i32 @BtlObj_Destroy(i32 noundef %1) #10, !dbg !3169
  br label %5, !dbg !3169

5:                                                ; preds = %0, %3
  store i32 -1, ptr @visitObj, align 4, !dbg !3170
  tail call void @BtlRes_FreeSingle(ptr noundef nonnull @visitFiles) #10, !dbg !3171
  store i32 -1, ptr @visitFace, align 4, !dbg !3172
  %6 = load i32, ptr @simActor, align 4, !dbg !3173
  %7 = icmp sgt i32 %6, -1, !dbg !3175
  br i1 %7, label %8, label %10, !dbg !3176

8:                                                ; preds = %5
  %9 = tail call i32 @BtlObj_Destroy(i32 noundef %6) #10, !dbg !3177
  br label %10, !dbg !3177

10:                                               ; preds = %8, %5
  %11 = load i32, ptr @simSlot, align 4, !dbg !3178
  %12 = icmp sgt i32 %11, -1, !dbg !3180
  br i1 %12, label %13, label %14, !dbg !3181

13:                                               ; preds = %10
  tail call void @BtlRes_Free(i32 noundef %11) #10, !dbg !3182
  br label %14, !dbg !3182

14:                                               ; preds = %13, %10
  store i32 -1, ptr @simSlot, align 4, !dbg !3183
  store i32 -1, ptr @simActor, align 4, !dbg !3184
  tail call void @Port_StagePreviewCancelPending() #11, !dbg !3185
  %15 = load i32, ptr @sStagePreviewId, align 4, !dbg !3187
  %16 = icmp sgt i32 %15, -1, !dbg !3188
  %17 = load ptr addrspace(271), ptr @gChrView, align 4
  %18 = icmp ne ptr addrspace(271) %17, null
  %19 = select i1 %16, i1 %18, i1 false, !dbg !3189
  br i1 %19, label %20, label %21, !dbg !3189

20:                                               ; preds = %14
  tail call void @ChrView_Term() #11, !dbg !3190
  br label %21, !dbg !3190

21:                                               ; preds = %14, %20
  store i32 -1, ptr @sStagePreviewFile, align 4, !dbg !3191
  store i32 -1, ptr @sStagePreviewId, align 4, !dbg !3192
  ret void, !dbg !3193
}

; Function Attrs: noimplicitfloat
declare !dbg !3194 dso_local void @BtlRes_Free(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3195 dso_local ptr @BtlObj_FindBound(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3196 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3210 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3213 dso_local i32 @Port_ModSelectActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3215 dso_local void @BtlObj_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3216 dso_local void @BtlObj_SetUnk44FC4(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3217 dso_local void @OrbitCam_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3218 dso_local void @StgModel_InitStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3219 dso_local void @StgFx_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3220 dso_local void @Ot_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3221 dso_local void @Port_StageSurfacePreviewInit(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3222 dso_local void @BtlScene_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3223 dso_local void @Fade_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @SimChangeMap(i32 noundef %0) unnamed_addr #1 !dbg !3226 {
  %2 = alloca i32, align 4, !DIAssignID !3233
    #dbg_assign(i1 poison, !3229, !DIExpression(), !3233, ptr %2, !DIExpression(), !3234)
    #dbg_value(i32 %0, !3228, !DIExpression(), !3234)
  %3 = load i32, ptr @sStagePreviewId, align 4, !dbg !3235
  %4 = icmp eq i32 %3, %0, !dbg !3237
  br i1 %4, label %41, label %5, !dbg !3238

5:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3239
  store i32 0, ptr %2, align 4, !dbg !3240, !DIAssignID !3241
    #dbg_assign(i32 0, !3229, !DIExpression(), !3241, ptr %2, !DIExpression(), !3234)
    #dbg_value(i32 28673, !3230, !DIExpression(), !3234)
  switch i32 %0, label %14 [
    i32 28673, label %6
    i32 28672, label %20
  ], !dbg !3242

6:                                                ; preds = %5
  %7 = load i1, ptr @simEarthUnavailable, align 4, !dbg !3244
  br i1 %7, label %40, label %8, !dbg !3247

8:                                                ; preds = %6
  %9 = call i32 @Port_SimReadModel(i32 noundef -1, ptr noundef nonnull %2) #10, !dbg !3248
    #dbg_value(i32 %9, !3231, !DIExpression(), !3234)
  %10 = icmp eq i32 %9, 0, !dbg !3249
  br i1 %10, label %11, label %12, !dbg !3251

11:                                               ; preds = %8
  store i1 true, ptr @simEarthUnavailable, align 4, !dbg !3252
  br label %40, !dbg !3254

12:                                               ; preds = %8
  %13 = inttoptr i32 %9 to ptr addrspace(271), !dbg !3255
    #dbg_value(ptr addrspace(271) %13, !3231, !DIExpression(), !3234)
  store float 0.000000e+00, ptr @simOrbit, align 4, !dbg !3256
  br label %31, !dbg !3257

14:                                               ; preds = %5
  %15 = icmp sgt i32 %0, 41, !dbg !3258
  br i1 %15, label %16, label %18, !dbg !3260

16:                                               ; preds = %14
  %17 = add nuw nsw i32 %0, 73358, !dbg !3261
  br label %20, !dbg !3262

18:                                               ; preds = %14
  %19 = add nsw i32 %0, 1142, !dbg !3263
  br label %20, !dbg !3262

20:                                               ; preds = %5, %16, %18
  %21 = phi i32 [ 407, %5 ], [ %17, %16 ], [ %19, %18 ], !dbg !3264
    #dbg_value(i32 %21, !3230, !DIExpression(), !3234)
  %22 = tail call i32 @File_GetSize(i32 noundef %21) #10, !dbg !3265
  store i32 %22, ptr %2, align 4, !dbg !3266, !DIAssignID !3267
    #dbg_assign(i32 %22, !3229, !DIExpression(), !3267, ptr %2, !DIExpression(), !3234)
  %23 = icmp slt i32 %22, 9, !dbg !3268
  br i1 %23, label %40, label %24, !dbg !3270

24:                                               ; preds = %20
  %25 = tail call i32 @Port_GameBigAlloc(i32 noundef %22) #10, !dbg !3271
    #dbg_value(i32 %25, !3231, !DIExpression(), !3234)
  %26 = icmp eq i32 %25, 0, !dbg !3272
  br i1 %26, label %40, label %27, !dbg !3274

27:                                               ; preds = %24
  %28 = inttoptr i32 %25 to ptr addrspace(271), !dbg !3275
    #dbg_value(ptr addrspace(271) %28, !3231, !DIExpression(), !3234)
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3276
  %30 = tail call ptr @File_LoadSync(i32 noundef %21, ptr noundef %29, i32 noundef 0) #10, !dbg !3277
  br label %31

31:                                               ; preds = %27, %12
  %32 = phi ptr addrspace(271) [ %13, %12 ], [ %28, %27 ], !dbg !3278
  %33 = phi i32 [ 28673, %12 ], [ %21, %27 ], !dbg !3234
    #dbg_value(i32 %33, !3230, !DIExpression(), !3234)
    #dbg_value(ptr addrspace(271) %32, !3231, !DIExpression(), !3234)
  %34 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !3279
    #dbg_value(ptr addrspace(271) %34, !3232, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3234)
  call void @StgAmb_Term() #10, !dbg !3280
  call void @Port_StageSurfacePreviewTerm() #10, !dbg !3281
  call void @StgFx_Term() #10, !dbg !3282
  call void @BtlStage_Term() #10, !dbg !3283
  call void @Dma_ResetBuffers() #10, !dbg !3284
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 36, !dbg !3285
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !3285
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3286
  call void @Heap_Free(ptr noundef %37) #10, !dbg !3287
  store ptr addrspace(271) %32, ptr addrspace(271) %35, align 4, !dbg !3288
  store i32 %0, ptr @sStagePreviewId, align 4, !dbg !3289
  store i32 %33, ptr @sStagePreviewFile, align 4, !dbg !3290
  %38 = load i32, ptr %2, align 4, !dbg !3291
  store i32 %38, ptr @sStagePreviewSize, align 4, !dbg !3292
  call void @StgModel_InitStage() #10, !dbg !3293
  call void @StgFx_Init() #10, !dbg !3294
  %39 = load i32, ptr %2, align 4, !dbg !3295
  call void @Port_StageSurfacePreviewInit(i32 noundef %39) #10, !dbg !3296
  call void @StgAmb_Init() #10, !dbg !3297
  br label %40, !dbg !3298

40:                                               ; preds = %24, %20, %6, %31, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !3298
  br label %41

41:                                               ; preds = %1, %40
  ret void, !dbg !3299
}

; Function Attrs: noimplicitfloat
declare !dbg !3300 dso_local i32 @Port_SimClock() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3301 dso_local i32 @BtlStage_GetStartPlace(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3304 dso_local i32 @Port_SimReadModel(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3308 dso_local void @Port_SimTiming(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3309 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3310 dso_local i32 @Port_RefWindStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @refJoint(ptr noundef %0, i32 noundef %1, float noundef %2, float noundef %3, float noundef %4) unnamed_addr #1 !dbg !3311 {
    #dbg_value(ptr %0, !3315, !DIExpression(), !3328)
    #dbg_value(i32 %1, !3316, !DIExpression(), !3328)
    #dbg_value(float %2, !3317, !DIExpression(), !3328)
    #dbg_value(float %3, !3318, !DIExpression(), !3328)
    #dbg_value(float %4, !3319, !DIExpression(), !3328)
  %6 = tail call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %1) #10, !dbg !3329
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3330
    #dbg_value(ptr addrspace(271) %7, !3320, !DIExpression(), !3328)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3331
  br i1 %8, label %42, label %9, !dbg !3333

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !3334
    #dbg_value(ptr addrspace(271) %10, !3321, !DIExpression(), !3328)
  %11 = fmul float %2, 5.000000e-01, !dbg !3335
  %12 = tail call float @Mathf_Sin(float noundef %11) #10, !dbg !3336
    #dbg_value(float %12, !3322, !DIExpression(), !3328)
  %13 = fadd float %11, 0x3FF921FB40000000, !dbg !3337
  %14 = tail call float @Mathf_Sin(float noundef %13) #10, !dbg !3338
    #dbg_value(float %14, !3323, !DIExpression(), !3328)
  %15 = fmul float %3, 5.000000e-01, !dbg !3339
  %16 = tail call float @Mathf_Sin(float noundef %15) #10, !dbg !3340
    #dbg_value(float %16, !3324, !DIExpression(), !3328)
  %17 = fadd float %15, 0x3FF921FB40000000, !dbg !3341
  %18 = tail call float @Mathf_Sin(float noundef %17) #10, !dbg !3342
    #dbg_value(float %18, !3325, !DIExpression(), !3328)
  %19 = fmul float %4, 5.000000e-01, !dbg !3343
  %20 = tail call float @Mathf_Sin(float noundef %19) #10, !dbg !3344
    #dbg_value(float %20, !3326, !DIExpression(), !3328)
  %21 = fadd float %19, 0x3FF921FB40000000, !dbg !3345
  %22 = tail call float @Mathf_Sin(float noundef %21) #10, !dbg !3346
    #dbg_value(float %22, !3327, !DIExpression(), !3328)
  %23 = fmul float %12, %18, !dbg !3347
  %24 = fmul float %23, %22, !dbg !3348
  %25 = fmul float %14, %16, !dbg !3349
  %26 = fmul float %25, %20, !dbg !3350
  %27 = fsub float %24, %26, !dbg !3351
  store float %27, ptr addrspace(271) %10, align 4, !dbg !3352
  %28 = fmul float %25, %22, !dbg !3353
  %29 = fmul float %23, %20, !dbg !3354
  %30 = fadd float %29, %28, !dbg !3355
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !3356
  store float %30, ptr addrspace(271) %31, align 4, !dbg !3357
  %32 = fmul float %14, %18, !dbg !3358
  %33 = fmul float %32, %20, !dbg !3359
  %34 = fmul float %12, %16, !dbg !3360
  %35 = fmul float %34, %22, !dbg !3361
  %36 = fsub float %33, %35, !dbg !3362
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168, !dbg !3363
  store float %36, ptr addrspace(271) %37, align 4, !dbg !3364
  %38 = fmul float %32, %22, !dbg !3365
  %39 = fmul float %34, %20, !dbg !3366
  %40 = fadd float %39, %38, !dbg !3367
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 172, !dbg !3368
  store float %40, ptr addrspace(271) %41, align 4, !dbg !3369
  br label %42, !dbg !3370

42:                                               ; preds = %5, %9
  ret void, !dbg !3371
}

; Function Attrs: noimplicitfloat
declare !dbg !3372 dso_local i32 @BtlObj_GetJawRot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3375 dso_local i32 @PortStages_Count() local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #9

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!330, !331, !332, !333, !334, !335, !336}
!llvm.ident = !{!337}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sChrViewTournament", scope: !2, file: !6, line: 17, type: !33, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !11, globals: !73, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bulma-ref/src/battle/view_a_d.c", directory: "/tmp/bulma-ref")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 744, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "src/battle/view_a_d.c", directory: "/tmp/bulma-ref")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10}
!9 = !DIEnumerator(name: "SIM_KARIN_TOWER", value: 28672)
!10 = !DIEnumerator(name: "SIM_EARTH", value: 28673)
!11 = !{!12, !13, !17, !18, !19, !45, !48, !54, !33, !65, !7, !66, !69, !71, !72}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bulma-ref")
!16 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !7)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewSlot", file: !21, line: 197, baseType: !22)
!21 = !DIFile(filename: "include/battle/view_a.h", directory: "/tmp/bulma-ref")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewSlot", file: !21, line: 193, size: 448, elements: !23)
!23 = !{!24, !31, !34}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !22, file: !21, line: 194, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "SListNode", file: !26, line: 25, baseType: !27)
!26 = !DIFile(filename: "include/sys/list.h", directory: "/tmp/bulma-ref")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SListNode", file: !26, line: 23, size: 32, elements: !28)
!28 = !{!29}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !27, file: !26, line: 24, baseType: !30, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !22, file: !21, line: 195, baseType: !32, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !33)
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !22, file: !21, line: 196, baseType: !35, size: 384, offset: 64)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 384, elements: !43)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewFile", file: !21, line: 189, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewFile", file: !21, line: 184, size: 128, elements: !38)
!38 = !{!39, !40, !41, !42}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !37, file: !21, line: 185, baseType: !12, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !37, file: !21, line: 186, baseType: !32, size: 32, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !37, file: !21, line: 187, baseType: !32, size: 32, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "orig", scope: !37, file: !21, line: 188, baseType: !12, size: 32, offset: 96)
!43 = !{!44}
!44 = !DISubrange(count: 3)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !47)
!47 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewCommon", file: !6, line: 59, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewCommon", file: !6, line: 56, size: 64, elements: !51)
!51 = !{!52, !53}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !50, file: !6, line: 57, baseType: !32, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !50, file: !6, line: 58, baseType: !12, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "Job", file: !56, line: 13, baseType: !57)
!56 = !DIFile(filename: "include/sys/job.h", directory: "/tmp/bulma-ref")
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Job", file: !56, line: 10, size: 64, elements: !58)
!58 = !{!59, !60}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !57, file: !56, line: 11, baseType: !32, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !57, file: !56, line: 12, baseType: !61, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = !DISubroutineType(types: !63)
!63 = !{!32, !64}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !68)
!68 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !67)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!73 = !{!74, !120, !126, !131, !136, !141, !219, !224, !230, !232, !234, !0, !236, !238, !240, !242, !244, !246, !248, !250, !252, !254, !256, !258, !260, !262, !264, !266, !268, !270, !272, !274, !276, !278, !280, !282, !284, !286, !288, !290, !292, !294, !296, !306, !321}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "gChrView", scope: !2, file: !6, line: 107, type: !76, isLocal: false, isDefinition: true)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrView", file: !21, line: 223, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrView", file: !21, line: 212, size: 1504, elements: !79)
!79 = !{!80, !97, !98, !99, !100, !101, !102, !103, !104, !108}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "job", scope: !78, file: !21, line: 213, baseType: !81, size: 288)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewJob", file: !21, line: 210, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewJob", file: !21, line: 200, size: 288, elements: !83)
!83 = !{!84, !85, !90, !91, !92, !93, !94, !95, !96}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !82, file: !21, line: 201, baseType: !32, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !82, file: !21, line: 202, baseType: !86, size: 32, offset: 32)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!87 = !DISubroutineType(types: !88)
!88 = !{!32, !89}
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !82, file: !21, line: 203, baseType: !32, size: 32, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !82, file: !21, line: 204, baseType: !32, size: 32, offset: 96)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !82, file: !21, line: 205, baseType: !32, size: 32, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !82, file: !21, line: 206, baseType: !32, size: 32, offset: 160)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "damaged", scope: !82, file: !21, line: 207, baseType: !32, size: 32, offset: 192)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !82, file: !21, line: 208, baseType: !19, size: 32, offset: 224)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !82, file: !21, line: 209, baseType: !13, size: 32, offset: 256)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "loading", scope: !78, file: !21, line: 214, baseType: !32, size: 32, offset: 288)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !78, file: !21, line: 215, baseType: !32, size: 32, offset: 320)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !78, file: !21, line: 216, baseType: !32, size: 32, offset: 352)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "stageOn", scope: !78, file: !21, line: 217, baseType: !32, size: 32, offset: 384)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !78, file: !21, line: 218, baseType: !32, size: 32, offset: 416)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "zoom", scope: !78, file: !21, line: 219, baseType: !32, size: 32, offset: 448)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !78, file: !21, line: 220, baseType: !19, size: 32, offset: 480)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !78, file: !21, line: 221, baseType: !105, size: 896, offset: 512)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 896, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 2)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !78, file: !21, line: 222, baseType: !109, size: 96, offset: 1408)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "SList", file: !26, line: 32, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SList", file: !26, line: 28, size: 96, elements: !111)
!111 = !{!112, !114, !115}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !110, file: !26, line: 29, baseType: !113, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !110, file: !26, line: 30, baseType: !113, size: 32, offset: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, scope: !110, file: !26, line: 31, baseType: !116, size: 32, offset: 64)
!116 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !110, file: !26, line: 31, size: 32, elements: !117)
!117 = !{!118, !119}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !116, file: !26, line: 31, baseType: !32, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !116, file: !26, line: 31, baseType: !113, size: 32)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !6, line: 311, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 184, elements: !124)
!123 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!124 = !{!125}
!125 = !DISubrange(count: 23)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !6, line: 323, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 352, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 44)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !6, line: 690, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 168, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 21)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !6, line: 698, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 224, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 28)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(name: "lastAction", scope: !143, file: !6, line: 881, type: !33, isLocal: true, isDefinition: true)
!143 = distinct !DISubprogram(name: "Port_SimPaozDraw", scope: !6, file: !6, line: 875, type: !144, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !146, keyInstructions: true)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !33, !33, !33}
!146 = !{!147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !159, !160, !161, !162, !163, !165, !166, !169, !170, !179, !189, !190, !193, !196, !197, !200, !201, !204, !205, !208, !209, !210, !211, !213, !214, !215, !218}
!147 = !DILocalVariable(name: "action", arg: 1, scope: !143, file: !6, line: 875, type: !33)
!148 = !DILocalVariable(name: "face", arg: 2, scope: !143, file: !6, line: 875, type: !33)
!149 = !DILocalVariable(name: "event", arg: 3, scope: !143, file: !6, line: 875, type: !33)
!150 = !DILocalVariable(name: "obj", scope: !143, file: !6, line: 882, type: !13)
!151 = !DILocalVariable(name: "root", scope: !143, file: !6, line: 883, type: !45)
!152 = !DILocalVariable(name: "bounds", scope: !143, file: !6, line: 884, type: !45)
!153 = !DILocalVariable(name: "height", scope: !143, file: !6, line: 885, type: !46)
!154 = !DILocalVariable(name: "frame", scope: !143, file: !6, line: 889, type: !33)
!155 = !DILocalVariable(name: "motion", scope: !143, file: !6, line: 892, type: !33)
!156 = !DILocalVariable(name: "rush", scope: !143, file: !6, line: 894, type: !157)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 96, elements: !43)
!158 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!159 = !DILocalVariable(name: "sway", scope: !143, file: !6, line: 894, type: !157)
!160 = !DILocalVariable(name: "flying", scope: !143, file: !6, line: 907, type: !158)
!161 = !DILocalVariable(name: "reduced", scope: !143, file: !6, line: 908, type: !158)
!162 = !DILocalVariable(name: "lap", scope: !143, file: !6, line: 909, type: !158)
!163 = !DILocalVariable(name: "phase", scope: !143, file: !6, line: 910, type: !164)
!164 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!165 = !DILocalVariable(name: "radius", scope: !143, file: !6, line: 911, type: !46)
!166 = !DILocalVariable(name: "held", scope: !167, file: !6, line: 916, type: !7)
!167 = distinct !DILexicalBlock(scope: !168, file: !6, line: 915, column: 49)
!168 = distinct !DILexicalBlock(scope: !143, file: !6, line: 915, column: 9)
!169 = !DILocalVariable(name: "step", scope: !167, file: !6, line: 918, type: !46)
!170 = !DILocalVariable(name: "probe", scope: !143, file: !6, line: 928, type: !171)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !172, line: 13, baseType: !173)
!172 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bulma-ref")
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !172, line: 8, size: 128, elements: !174)
!174 = !{!175, !176, !177, !178}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !173, file: !172, line: 9, baseType: !47, size: 32)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !173, file: !172, line: 10, baseType: !47, size: 32, offset: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !173, file: !172, line: 11, baseType: !47, size: 32, offset: 64)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !173, file: !172, line: 12, baseType: !47, size: 32, offset: 96)
!179 = !DILocalVariable(name: "hit", scope: !143, file: !6, line: 929, type: !180)
!180 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !143, file: !6, line: 929, size: 384, elements: !181)
!181 = !{!182, !183, !184, !185}
!182 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !180, file: !6, line: 929, baseType: !46, size: 32)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !180, file: !6, line: 929, baseType: !46, size: 32, offset: 32)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !180, file: !6, line: 929, baseType: !46, size: 32, offset: 64)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !180, file: !6, line: 929, baseType: !186, size: 288, offset: 96)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 288, elements: !187)
!187 = !{!188}
!188 = !DISubrange(count: 36)
!189 = !DILocalVariable(name: "ground", scope: !143, file: !6, line: 931, type: !46)
!190 = !DILocalVariable(name: "ceiling", scope: !191, file: !6, line: 935, type: !46)
!191 = distinct !DILexicalBlock(scope: !192, file: !6, line: 933, column: 17)
!192 = distinct !DILexicalBlock(scope: !143, file: !6, line: 933, column: 9)
!193 = !DILocalVariable(name: "guest", scope: !194, file: !6, line: 944, type: !13)
!194 = distinct !DILexicalBlock(scope: !195, file: !6, line: 943, column: 24)
!195 = distinct !DILexicalBlock(scope: !143, file: !6, line: 943, column: 9)
!196 = !DILocalVariable(name: "p", scope: !194, file: !6, line: 945, type: !45)
!197 = !DILocalVariable(name: "box", scope: !198, file: !6, line: 948, type: !45)
!198 = distinct !DILexicalBlock(scope: !199, file: !6, line: 946, column: 69)
!199 = distinct !DILexicalBlock(scope: !194, file: !6, line: 946, column: 13)
!200 = !DILocalVariable(name: "bottom", scope: !198, file: !6, line: 949, type: !46)
!201 = !DILocalVariable(name: "left", scope: !202, file: !6, line: 951, type: !13)
!202 = distinct !DILexicalBlock(scope: !203, file: !6, line: 950, column: 33)
!203 = distinct !DILexicalBlock(scope: !198, file: !6, line: 950, column: 17)
!204 = !DILocalVariable(name: "right", scope: !202, file: !6, line: 951, type: !13)
!205 = !DILocalVariable(name: "lf", scope: !206, file: !6, line: 953, type: !46)
!206 = distinct !DILexicalBlock(scope: !207, file: !6, line: 952, column: 36)
!207 = distinct !DILexicalBlock(scope: !202, file: !6, line: 952, column: 21)
!208 = !DILocalVariable(name: "rf", scope: !206, file: !6, line: 954, type: !46)
!209 = !DILocalVariable(name: "dist", scope: !143, file: !6, line: 971, type: !46)
!210 = !DILocalVariable(name: "bearing", scope: !143, file: !6, line: 975, type: !46)
!211 = !DILocalVariable(name: "__r2l24", scope: !212, file: !6, line: 978, type: !46)
!212 = distinct !DILexicalBlock(scope: !143, file: !6, line: 978, column: 6)
!213 = !DILocalVariable(name: "__r2l25", scope: !212, file: !6, line: 978, type: !47)
!214 = !DILocalVariable(name: "__r2l26", scope: !212, file: !6, line: 978, type: !47)
!215 = !DILocalVariable(name: "box", scope: !216, file: !6, line: 980, type: !45)
!216 = distinct !DILexicalBlock(scope: !217, file: !6, line: 979, column: 24)
!217 = distinct !DILexicalBlock(scope: !143, file: !6, line: 979, column: 9)
!218 = !DILocalVariable(name: "h", scope: !216, file: !6, line: 981, type: !46)
!219 = !DIGlobalVariableExpression(var: !220, expr: !DIExpression())
!220 = distinct !DIGlobalVariable(scope: null, file: !6, line: 908, type: !221, isLocal: true, isDefinition: true)
!221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 136, elements: !222)
!222 = !{!223}
!223 = !DISubrange(count: 17)
!224 = !DIGlobalVariableExpression(var: !225, expr: !DIExpression())
!225 = distinct !DIGlobalVariable(scope: null, file: !226, line: 59, type: !227, isLocal: true, isDefinition: true)
!226 = !DIFile(filename: "src/battle/character_ref_scene.inc", directory: "/tmp/bulma-ref")
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 408, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 51)
!230 = !DIGlobalVariableExpression(var: !231, expr: !DIExpression())
!231 = distinct !DIGlobalVariable(name: "sChrViewFitPending", scope: !2, file: !6, line: 15, type: !33, isLocal: true, isDefinition: true)
!232 = !DIGlobalVariableExpression(var: !233, expr: !DIExpression())
!233 = distinct !DIGlobalVariable(name: "sChrViewFitChara", scope: !2, file: !6, line: 15, type: !33, isLocal: true, isDefinition: true)
!234 = !DIGlobalVariableExpression(var: !235, expr: !DIExpression())
!235 = distinct !DIGlobalVariable(name: "sChrViewDynamic", scope: !2, file: !6, line: 16, type: !33, isLocal: true, isDefinition: true)
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(name: "sStagePreviewSize", scope: !2, file: !6, line: 22, type: !32, isLocal: true, isDefinition: true)
!238 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression())
!239 = distinct !DIGlobalVariable(name: "sStagePreviewLoading", scope: !2, file: !6, line: 22, type: !32, isLocal: true, isDefinition: true)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(name: "sStagePreviewGero", scope: !2, file: !6, line: 22, type: !32, isLocal: true, isDefinition: true)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(name: "sStagePreviewBuffer", scope: !2, file: !6, line: 23, type: !12, isLocal: true, isDefinition: true)
!244 = !DIGlobalVariableExpression(var: !245, expr: !DIExpression())
!245 = distinct !DIGlobalVariable(name: "sStagePreviewAngle", scope: !2, file: !6, line: 24, type: !47, isLocal: true, isDefinition: true)
!246 = !DIGlobalVariableExpression(var: !247, expr: !DIExpression())
!247 = distinct !DIGlobalVariable(name: "sStagePreviewPitch", scope: !2, file: !6, line: 24, type: !47, isLocal: true, isDefinition: true)
!248 = !DIGlobalVariableExpression(var: !249, expr: !DIExpression())
!249 = distinct !DIGlobalVariable(name: "refStreetActive", scope: !2, file: !6, line: 416, type: !33, isLocal: true, isDefinition: true)
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(name: "simHeight", scope: !2, file: !6, line: 727, type: !46, isLocal: true, isDefinition: true)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(name: "simTicks", scope: !2, file: !6, line: 728, type: !33, isLocal: true, isDefinition: true)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(name: "visitFiles", scope: !2, file: !6, line: 730, type: !35, isLocal: true, isDefinition: true)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(name: "visitCenter", scope: !2, file: !6, line: 731, type: !171, isLocal: true, isDefinition: true)
!258 = !DIGlobalVariableExpression(var: !259, expr: !DIExpression())
!259 = distinct !DIGlobalVariable(name: "visitFrames", scope: !2, file: !6, line: 732, type: !33, isLocal: true, isDefinition: true)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(name: "visitSole", scope: !2, file: !6, line: 733, type: !46, isLocal: true, isDefinition: true)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(name: "simEarthUnavailable", scope: !2, file: !6, line: 761, type: !33, isLocal: true, isDefinition: true)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(name: "simOrbit", scope: !2, file: !6, line: 762, type: !46, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(name: "refScene", scope: !2, file: !226, line: 3, type: !33, isLocal: true, isDefinition: true)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(name: "refSpeech", scope: !2, file: !226, line: 7, type: !33, isLocal: true, isDefinition: true)
!270 = !DIGlobalVariableExpression(var: !271, expr: !DIExpression())
!271 = distinct !DIGlobalVariable(name: "refHeight", scope: !2, file: !226, line: 8, type: !47, isLocal: true, isDefinition: true)
!272 = !DIGlobalVariableExpression(var: !273, expr: !DIExpression())
!273 = distinct !DIGlobalVariable(name: "refAperture", scope: !2, file: !226, line: 8, type: !47, isLocal: true, isDefinition: true)
!274 = !DIGlobalVariableExpression(var: !275, expr: !DIExpression())
!275 = distinct !DIGlobalVariable(name: "refKeys", scope: !2, file: !226, line: 9, type: !69, isLocal: true, isDefinition: true)
!276 = !DIGlobalVariableExpression(var: !277, expr: !DIExpression())
!277 = distinct !DIGlobalVariable(name: "refKeyCount", scope: !2, file: !226, line: 10, type: !33, isLocal: true, isDefinition: true)
!278 = !DIGlobalVariableExpression(var: !279, expr: !DIExpression())
!279 = distinct !DIGlobalVariable(name: "refLipFrame", scope: !2, file: !226, line: 10, type: !33, isLocal: true, isDefinition: true)
!280 = !DIGlobalVariableExpression(var: !281, expr: !DIExpression())
!281 = distinct !DIGlobalVariable(name: "sStagePreviewId", scope: !2, file: !6, line: 24, type: !33, isLocal: true, isDefinition: true)
!282 = !DIGlobalVariableExpression(var: !283, expr: !DIExpression())
!283 = distinct !DIGlobalVariable(name: "sStagePreviewFile", scope: !2, file: !6, line: 24, type: !33, isLocal: true, isDefinition: true)
!284 = !DIGlobalVariableExpression(var: !285, expr: !DIExpression())
!285 = distinct !DIGlobalVariable(name: "visitObj", scope: !2, file: !6, line: 729, type: !33, isLocal: true, isDefinition: true)
!286 = !DIGlobalVariableExpression(var: !287, expr: !DIExpression())
!287 = distinct !DIGlobalVariable(name: "visitFace", scope: !2, file: !6, line: 729, type: !33, isLocal: true, isDefinition: true)
!288 = !DIGlobalVariableExpression(var: !289, expr: !DIExpression())
!289 = distinct !DIGlobalVariable(name: "simSlot", scope: !2, file: !6, line: 728, type: !33, isLocal: true, isDefinition: true)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(name: "simActor", scope: !2, file: !6, line: 728, type: !33, isLocal: true, isDefinition: true)
!292 = !DIGlobalVariableExpression(var: !293, expr: !DIExpression())
!293 = distinct !DIGlobalVariable(name: "simPose", scope: !2, file: !6, line: 728, type: !33, isLocal: true, isDefinition: true)
!294 = !DIGlobalVariableExpression(var: !295, expr: !DIExpression())
!295 = distinct !DIGlobalVariable(name: "refLine", scope: !2, file: !226, line: 7, type: !33, isLocal: true, isDefinition: true)
!296 = !DIGlobalVariableExpression(var: !297, expr: !DIExpression())
!297 = distinct !DIGlobalVariable(name: "refMouthUV", scope: !2, file: !226, line: 15, type: !298, isLocal: true, isDefinition: true)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !299, size: 14976, elements: !304)
!299 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !300)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !226, line: 15, size: 64, elements: !301)
!301 = !{!302, !303}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !300, file: !226, line: 15, baseType: !7, size: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !300, file: !226, line: 15, baseType: !47, size: 32, offset: 32)
!304 = !{!305}
!305 = !DISubrange(count: 234)
!306 = !DIGlobalVariableExpression(var: !307, expr: !DIExpression())
!307 = distinct !DIGlobalVariable(name: "facialVerts", scope: !2, file: !226, line: 12, type: !308, isLocal: true, isDefinition: true)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !309, size: 253344, elements: !319)
!309 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !310)
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RefDeform", file: !226, line: 11, size: 224, elements: !311)
!311 = !{!312, !313, !314, !315, !316, !317, !318}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !310, file: !226, line: 11, baseType: !7, size: 32)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 32)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 64)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "breeze", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 96)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "lip", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 128)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "restZ", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 160)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "advance", scope: !310, file: !226, line: 11, baseType: !47, size: 32, offset: 192)
!319 = !{!320}
!320 = !DISubrange(count: 1131)
!321 = !DIGlobalVariableExpression(var: !322, expr: !DIExpression())
!322 = distinct !DIGlobalVariable(scope: null, file: !6, line: 749, type: !323, isLocal: true, isDefinition: true)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 160, elements: !324)
!324 = !{!325}
!325 = !DISubrange(count: 20)
!326 = !DIGlobalVariableExpression(var: !249, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!327 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!328 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!329 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!330 = !{i32 7, !"Dwarf Version", i32 4}
!331 = !{i32 2, !"Debug Info Version", i32 3}
!332 = !{i32 1, !"wchar_size", i32 2}
!333 = !{i32 8, !"PIC Level", i32 2}
!334 = !{i32 7, !"uwtable", i32 2}
!335 = !{i32 1, !"MaxTLSAlign", i32 65536}
!336 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!337 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!338 = distinct !DISubprogram(name: "Port_ChrViewTournament", scope: !6, file: !6, line: 21, type: !339, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !341, keyInstructions: true)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !33}
!341 = !{!342}
!342 = !DILocalVariable(name: "on", arg: 1, scope: !338, file: !6, line: 21, type: !33)
!343 = !DILocation(line: 0, scope: !338)
!344 = !DILocation(line: 21, column: 55, scope: !338, atomGroup: 1, atomRank: 1)
!345 = !DILocation(line: 21, column: 59, scope: !338, atomGroup: 2, atomRank: 1)
!346 = distinct !DISubprogram(name: "ChrView_GetModelFile", scope: !6, file: !6, line: 112, type: !347, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !349, keyInstructions: true)
!347 = !DISubroutineType(types: !348)
!348 = !{!32, !32, !32, !32}
!349 = !{!350, !351, !352}
!350 = !DILocalVariable(name: "chara", arg: 1, scope: !346, file: !6, line: 112, type: !32)
!351 = !DILocalVariable(name: "costume", arg: 2, scope: !346, file: !6, line: 112, type: !32)
!352 = !DILocalVariable(name: "damaged", arg: 3, scope: !346, file: !6, line: 112, type: !32)
!353 = !DILocation(line: 0, scope: !346)
!354 = !DILocation(line: 114, column: 63, scope: !346)
!355 = !DILocation(line: 114, column: 83, scope: !346)
!356 = !DILocation(line: 114, column: 66, scope: !346)
!357 = !DILocation(line: 114, column: 74, scope: !346)
!358 = !DILocation(line: 114, column: 81, scope: !346)
!359 = !DILocation(line: 114, column: 12, scope: !346, atomGroup: 1, atomRank: 2)
!360 = !DILocation(line: 114, column: 5, scope: !346, atomGroup: 1, atomRank: 1)
!361 = !DISubprogram(name: "Port_Beta8ResolveFile", scope: !362, file: !362, line: 13, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/tmp/bulma-ref")
!363 = !DISubroutineType(types: !364)
!364 = !{!33, !33, !33, !33, !33, !33}
!365 = distinct !DISubprogram(name: "ChrView_GetCharaInfo", scope: !6, file: !6, line: 123, type: !366, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !382, keyInstructions: true)
!366 = !DISubroutineType(types: !367)
!367 = !{!368, !18}
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 64)
!369 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewInfo", file: !21, line: 231, baseType: !370)
!370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewInfo", file: !21, line: 226, size: 480, elements: !371)
!371 = !{!372, !376, !377, !378}
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !370, file: !21, line: 227, baseType: !373, size: 384)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 384, elements: !374)
!374 = !{!375}
!375 = !DISubrange(count: 48)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "targetY", scope: !370, file: !21, line: 228, baseType: !46, size: 32, offset: 384)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !370, file: !21, line: 229, baseType: !46, size: 32, offset: 416)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !370, file: !21, line: 230, baseType: !379, size: 32, offset: 448)
!379 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 32, elements: !380)
!380 = !{!381}
!381 = !DISubrange(count: 4)
!382 = !{!383, !384, !386}
!383 = !DILocalVariable(name: "chara", arg: 1, scope: !365, file: !6, line: 123, type: !18)
!384 = !DILocalVariable(name: "table", scope: !365, file: !6, line: 124, type: !385)
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 32)
!386 = !DILocalVariable(name: "alias", scope: !387, file: !6, line: 132, type: !33)
!387 = distinct !DILexicalBlock(scope: !388, file: !6, line: 132, column: 20)
!388 = distinct !DILexicalBlock(scope: !365, file: !6, line: 132, column: 8)
!389 = !DILocation(line: 0, scope: !365)
!390 = !DILocation(line: 124, column: 91, scope: !365)
!391 = !DILocation(line: 124, column: 116, scope: !365)
!392 = !DILocation(line: 127, column: 13, scope: !393, atomGroup: 2, atomRank: 2)
!393 = distinct !DILexicalBlock(scope: !365, file: !6, line: 127, column: 8)
!394 = !DILocation(line: 127, column: 13, scope: !393, atomGroup: 2, atomRank: 1)
!395 = !DILocation(line: 130, column: 13, scope: !396, atomGroup: 4, atomRank: 2)
!396 = distinct !DILexicalBlock(scope: !365, file: !6, line: 130, column: 8)
!397 = !DILocation(line: 130, column: 18, scope: !396, atomGroup: 4, atomRank: 1)
!398 = !DILocation(line: 131, column: 13, scope: !399, atomGroup: 8, atomRank: 2)
!399 = distinct !DILexicalBlock(scope: !365, file: !6, line: 131, column: 8)
!400 = !DILocation(line: 131, column: 18, scope: !399, atomGroup: 8, atomRank: 1)
!401 = !DILocation(line: 132, column: 13, scope: !388, atomGroup: 12, atomRank: 2)
!402 = !DILocation(line: 132, column: 13, scope: !388, atomGroup: 12, atomRank: 1)
!403 = !DILocation(line: 132, column: 31, scope: !387, atomGroup: 13, atomRank: 2)
!404 = !DILocation(line: 0, scope: !387)
!405 = !DILocation(line: 132, column: 65, scope: !387, atomGroup: 15, atomRank: 1)
!406 = !DILocation(line: 132, column: 87, scope: !387)
!407 = !DILocation(line: 124, column: 172, scope: !365)
!408 = !DILocation(line: 124, column: 112, scope: !365, atomGroup: 1, atomRank: 2)
!409 = !DILocation(line: 134, column: 15, scope: !410, atomGroup: 16, atomRank: 2)
!410 = distinct !DILexicalBlock(scope: !365, file: !6, line: 134, column: 9)
!411 = !DILocation(line: 134, column: 15, scope: !410, atomGroup: 16, atomRank: 1)
!412 = !DILocation(line: 138, column: 1, scope: !365, atomGroup: 19, atomRank: 1)
!413 = !DISubprogram(name: "Port_Beta8StockAlias", scope: !362, file: !362, line: 28, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DISubroutineType(types: !415)
!415 = !{!33, !33}
!416 = distinct !DISubprogram(name: "ChrView_AllocSlot", scope: !6, file: !6, line: 141, type: !417, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !420, keyInstructions: true)
!417 = !DISubroutineType(types: !418)
!418 = !{!419}
!419 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!420 = !{!421}
!421 = !DILocalVariable(name: "slot", scope: !416, file: !6, line: 142, type: !19)
!422 = !DILocation(line: 142, column: 88, scope: !416)
!423 = !DILocation(line: 142, column: 98, scope: !416)
!424 = !DILocation(line: 142, column: 87, scope: !416)
!425 = !DILocation(line: 142, column: 72, scope: !416, atomGroup: 1, atomRank: 3)
!426 = !DILocation(line: 142, column: 41, scope: !416, atomGroup: 1, atomRank: 2)
!427 = !DILocation(line: 0, scope: !416)
!428 = !DILocation(line: 144, column: 14, scope: !429, atomGroup: 2, atomRank: 2)
!429 = distinct !DILexicalBlock(scope: !416, file: !6, line: 144, column: 9)
!430 = !DILocation(line: 148, column: 1, scope: !416, atomGroup: 5, atomRank: 1)
!431 = !DISubprogram(name: "SList_PopFront", scope: !26, file: !26, line: 62, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!432 = !DISubroutineType(types: !433)
!433 = !{!434, !435}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!436 = distinct !DISubprogram(name: "ChrView_FreeSlot", scope: !6, file: !6, line: 151, type: !437, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !439, keyInstructions: true)
!437 = !DISubroutineType(types: !438)
!438 = !{!32, !419}
!439 = !{!440}
!440 = !DILocalVariable(name: "slot", arg: 1, scope: !436, file: !6, line: 151, type: !419)
!441 = !DILocation(line: 0, scope: !436)
!442 = !DILocation(line: 152, column: 14, scope: !443, atomGroup: 1, atomRank: 2)
!443 = distinct !DILexicalBlock(scope: !436, file: !6, line: 152, column: 9)
!444 = !DILocation(line: 152, column: 14, scope: !443, atomGroup: 1, atomRank: 1)
!445 = !DILocation(line: 154, column: 12, scope: !446)
!446 = distinct !DILexicalBlock(scope: !447, file: !6, line: 154, column: 12)
!447 = distinct !DILexicalBlock(scope: !443, file: !6, line: 152, column: 20)
!448 = !DILocation(line: 154, column: 12, scope: !446, atomGroup: 2, atomRank: 2)
!449 = !DILocation(line: 154, column: 12, scope: !446, atomGroup: 2, atomRank: 1)
!450 = !DILocation(line: 154, column: 53, scope: !446)
!451 = !DILocation(line: 154, column: 28, scope: !446)
!452 = !DILocation(line: 156, column: 26, scope: !447)
!453 = !DILocation(line: 156, column: 36, scope: !447)
!454 = !DILocation(line: 156, column: 25, scope: !447)
!455 = !DILocation(line: 156, column: 9, scope: !447)
!456 = !DILocation(line: 157, column: 9, scope: !447, atomGroup: 3, atomRank: 1)
!457 = !DILocation(line: 160, column: 1, scope: !436, atomGroup: 5, atomRank: 1)
!458 = !DISubprogram(name: "BtlRes_FreeSingle", scope: !6, file: !6, line: 27, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!459 = !DISubroutineType(types: !460)
!460 = !{null, !461}
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!462 = !DISubprogram(name: "SList_PushFront", scope: !26, file: !26, line: 58, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!463 = !DISubroutineType(types: !464)
!464 = !{null, !435, !434}
!465 = distinct !DISubprogram(name: "ChrView_Get", scope: !6, file: !6, line: 163, type: !466, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!466 = !DISubroutineType(types: !467)
!467 = !{!468}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 64)
!469 = !DILocation(line: 164, column: 12, scope: !465, atomGroup: 1, atomRank: 3)
!470 = !DILocation(line: 164, column: 12, scope: !465, atomGroup: 1, atomRank: 2)
!471 = !DILocation(line: 164, column: 5, scope: !465, atomGroup: 1, atomRank: 1)
!472 = distinct !DISubprogram(name: "ChrView_GetCur", scope: !6, file: !6, line: 168, type: !417, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!473 = !DILocation(line: 169, column: 12, scope: !472)
!474 = !DILocation(line: 169, column: 22, scope: !472)
!475 = !DILocation(line: 169, column: 22, scope: !472, atomGroup: 1, atomRank: 3)
!476 = !DILocation(line: 169, column: 12, scope: !472, atomGroup: 1, atomRank: 2)
!477 = !DILocation(line: 169, column: 5, scope: !472, atomGroup: 1, atomRank: 1)
!478 = distinct !DISubprogram(name: "ChrView_SetCur", scope: !6, file: !6, line: 172, type: !479, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !481, keyInstructions: true)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !419}
!481 = !{!482}
!482 = !DILocalVariable(name: "slot", arg: 1, scope: !478, file: !6, line: 172, type: !419)
!483 = !DILocation(line: 0, scope: !478)
!484 = !DILocation(line: 173, column: 21, scope: !478, atomGroup: 1, atomRank: 2)
!485 = !DILocation(line: 173, column: 5, scope: !478)
!486 = !DILocation(line: 173, column: 15, scope: !478)
!487 = !DILocation(line: 173, column: 19, scope: !478, atomGroup: 1, atomRank: 1)
!488 = !DILocation(line: 174, column: 1, scope: !478, atomGroup: 2, atomRank: 1)
!489 = distinct !DISubprogram(name: "ChrView_IsLoading", scope: !6, file: !6, line: 177, type: !490, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!490 = !DISubroutineType(types: !491)
!491 = !{!32}
!492 = !DILocation(line: 178, column: 12, scope: !489)
!493 = !DILocation(line: 178, column: 22, scope: !489)
!494 = !DILocation(line: 178, column: 22, scope: !489, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 178, column: 5, scope: !489, atomGroup: 1, atomRank: 1)
!496 = distinct !DISubprogram(name: "ChrView_SetLoading", scope: !6, file: !6, line: 181, type: !497, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !499, keyInstructions: true)
!497 = !DISubroutineType(types: !498)
!498 = !{null, !32}
!499 = !{!500}
!500 = !DILocalVariable(name: "loading", arg: 1, scope: !496, file: !6, line: 181, type: !32)
!501 = !DILocation(line: 0, scope: !496)
!502 = !DILocation(line: 182, column: 5, scope: !496)
!503 = !DILocation(line: 182, column: 15, scope: !496)
!504 = !DILocation(line: 182, column: 23, scope: !496, atomGroup: 1, atomRank: 1)
!505 = !DILocation(line: 183, column: 1, scope: !496, atomGroup: 2, atomRank: 1)
!506 = distinct !DISubprogram(name: "ChrView_SetupCamera", scope: !6, file: !6, line: 186, type: !497, scopeLine: 186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !507, keyInstructions: true)
!507 = !{!508, !509, !510, !515, !517, !518}
!508 = !DILocalVariable(name: "chara", arg: 1, scope: !506, file: !6, line: 186, type: !32)
!509 = !DILocalVariable(name: "info", scope: !506, file: !6, line: 187, type: !385)
!510 = !DILocalVariable(name: "dist", scope: !511, file: !6, line: 205, type: !46)
!511 = distinct !DILexicalBlock(scope: !512, file: !6, line: 203, column: 28)
!512 = distinct !DILexicalBlock(scope: !513, file: !6, line: 203, column: 12)
!513 = distinct !DILexicalBlock(scope: !514, file: !6, line: 189, column: 20)
!514 = distinct !DILexicalBlock(scope: !506, file: !6, line: 189, column: 9)
!515 = !DILocalVariable(name: "__r2l1", scope: !516, file: !6, line: 207, type: !47)
!516 = distinct !DILexicalBlock(scope: !511, file: !6, line: 207, column: 14)
!517 = !DILocalVariable(name: "__r2l2", scope: !516, file: !6, line: 207, type: !47)
!518 = !DILocalVariable(name: "__r2l3", scope: !516, file: !6, line: 207, type: !47)
!519 = !DILocation(line: 0, scope: !506)
!520 = !DILocation(line: 0, scope: !365, inlinedAt: !521)
!521 = distinct !DILocation(line: 187, column: 41, scope: !506)
!522 = !DILocation(line: 124, column: 91, scope: !365, inlinedAt: !521)
!523 = !DILocation(line: 124, column: 116, scope: !365, inlinedAt: !521)
!524 = !DILocation(line: 127, column: 13, scope: !393, inlinedAt: !521, atomGroup: 2, atomRank: 2)
!525 = !DILocation(line: 127, column: 13, scope: !393, inlinedAt: !521, atomGroup: 2, atomRank: 1)
!526 = !DILocation(line: 130, column: 13, scope: !396, inlinedAt: !521, atomGroup: 4, atomRank: 2)
!527 = !DILocation(line: 130, column: 18, scope: !396, inlinedAt: !521, atomGroup: 4, atomRank: 1)
!528 = !DILocation(line: 131, column: 13, scope: !399, inlinedAt: !521, atomGroup: 8, atomRank: 2)
!529 = !DILocation(line: 131, column: 18, scope: !399, inlinedAt: !521, atomGroup: 8, atomRank: 1)
!530 = !DILocation(line: 132, column: 13, scope: !388, inlinedAt: !521, atomGroup: 12, atomRank: 2)
!531 = !DILocation(line: 132, column: 13, scope: !388, inlinedAt: !521, atomGroup: 12, atomRank: 1)
!532 = !DILocation(line: 132, column: 31, scope: !387, inlinedAt: !521, atomGroup: 13, atomRank: 2)
!533 = !DILocation(line: 0, scope: !387, inlinedAt: !521)
!534 = !DILocation(line: 132, column: 65, scope: !387, inlinedAt: !521, atomGroup: 15, atomRank: 1)
!535 = !DILocation(line: 132, column: 87, scope: !387, inlinedAt: !521)
!536 = !DILocation(line: 124, column: 172, scope: !365, inlinedAt: !521)
!537 = !DILocation(line: 124, column: 112, scope: !365, inlinedAt: !521, atomGroup: 1, atomRank: 2)
!538 = !DILocation(line: 134, column: 15, scope: !410, inlinedAt: !521, atomGroup: 16, atomRank: 2)
!539 = !DILocation(line: 134, column: 15, scope: !410, inlinedAt: !521, atomGroup: 16, atomRank: 1)
!540 = !DILocation(line: 189, column: 14, scope: !514, atomGroup: 2, atomRank: 2)
!541 = !DILocation(line: 189, column: 14, scope: !514, atomGroup: 2, atomRank: 1)
!542 = !DILocation(line: 191, column: 28, scope: !513)
!543 = !DILocation(line: 191, column: 28, scope: !513, atomGroup: 3, atomRank: 2)
!544 = !DILocation(line: 191, column: 27, scope: !513, atomGroup: 3, atomRank: 1)
!545 = !DILocation(line: 191, column: 64, scope: !513, atomGroup: 4, atomRank: 1)
!546 = !DILocation(line: 193, column: 9, scope: !513)
!547 = !DILocation(line: 194, column: 9, scope: !513)
!548 = !DILocation(line: 195, column: 42, scope: !513)
!549 = !DILocation(line: 195, column: 9, scope: !513)
!550 = !DILocation(line: 198, column: 13, scope: !513)
!551 = !DILocation(line: 198, column: 28, scope: !513)
!552 = !DILocation(line: 196, column: 9, scope: !513)
!553 = !DILocation(line: 201, column: 32, scope: !513)
!554 = !DILocation(line: 201, column: 9, scope: !513)
!555 = !DILocation(line: 203, column: 12, scope: !512)
!556 = !DILocation(line: 203, column: 12, scope: !512, atomGroup: 5, atomRank: 2)
!557 = !DILocation(line: 203, column: 12, scope: !512, atomGroup: 5, atomRank: 1)
!558 = !DILocation(line: 205, column: 28, scope: !511)
!559 = !DILocation(line: 205, column: 32, scope: !511, atomGroup: 6, atomRank: 2)
!560 = !DILocation(line: 0, scope: !511)
!561 = !DILocation(line: 0, scope: !516)
!562 = !DILocation(line: 207, column: 75, scope: !516)
!563 = !DILocation(line: 207, column: 93, scope: !516)
!564 = !DILocation(line: 207, column: 82, scope: !516, atomGroup: 8, atomRank: 2)
!565 = !DILocation(line: 207, column: 136, scope: !516)
!566 = !DILocation(line: 207, column: 151, scope: !516)
!567 = !DILocation(line: 207, column: 150, scope: !516)
!568 = !DILocation(line: 207, column: 170, scope: !516)
!569 = !DILocation(line: 207, column: 185, scope: !516)
!570 = !DILocation(line: 207, column: 169, scope: !516)
!571 = !DILocation(line: 207, column: 168, scope: !516, atomGroup: 9, atomRank: 2)
!572 = !DILocation(line: 207, column: 198, scope: !516)
!573 = !DILocation(line: 208, column: 13, scope: !511)
!574 = !DILocation(line: 209, column: 13, scope: !511)
!575 = !DILocation(line: 210, column: 9, scope: !511)
!576 = !DILocation(line: 212, column: 13, scope: !577)
!577 = distinct !DILexicalBlock(scope: !512, file: !6, line: 212, column: 13)
!578 = !DILocation(line: 212, column: 23, scope: !577)
!579 = !DILocation(line: 212, column: 28, scope: !577, atomGroup: 10, atomRank: 2)
!580 = !DILocation(line: 212, column: 28, scope: !577, atomGroup: 10, atomRank: 1)
!581 = !DILocation(line: 213, column: 13, scope: !582)
!582 = distinct !DILexicalBlock(scope: !577, file: !6, line: 212, column: 34)
!583 = !DILocation(line: 214, column: 9, scope: !582)
!584 = !DILocation(line: 215, column: 41, scope: !585)
!585 = distinct !DILexicalBlock(scope: !577, file: !6, line: 214, column: 16)
!586 = !DILocation(line: 215, column: 13, scope: !585)
!587 = !DILocation(line: 217, column: 9, scope: !513)
!588 = !DILocation(line: 218, column: 5, scope: !513)
!589 = !DILocation(line: 219, column: 1, scope: !506, atomGroup: 11, atomRank: 1)
!590 = !DISubprogram(name: "OrbitCam_Reset", scope: !591, file: !591, line: 39, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!591 = !DIFile(filename: "include/battle/orbit_cam.h", directory: "/tmp/bulma-ref")
!592 = !DISubroutineType(types: !593)
!593 = !{null}
!594 = !DISubprogram(name: "OrbitCam_SetFloorClamp", scope: !591, file: !591, line: 55, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!595 = !DISubprogram(name: "OrbitCam_SetTarget", scope: !591, file: !591, line: 43, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!596 = !DISubroutineType(types: !597)
!597 = !{null, !46, !46, !46}
!598 = !DISubprogram(name: "OrbitCam_SetAngles", scope: !591, file: !591, line: 44, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!599 = !DISubprogram(name: "OrbitCam_SetDist", scope: !591, file: !591, line: 45, type: !600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!600 = !DISubroutineType(types: !601)
!601 = !{null, !46}
!602 = !DISubprogram(name: "Port_WideFactor", scope: !6, file: !6, line: 204, type: !603, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!603 = !DISubroutineType(types: !604)
!604 = !{!46}
!605 = !DISubprogram(name: "OrbitCam_SetDistRange", scope: !591, file: !591, line: 46, type: !606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubroutineType(types: !607)
!607 = !{null, !46, !46}
!608 = !DISubprogram(name: "OrbitCam_SetPitchLimit", scope: !591, file: !591, line: 47, type: !600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = distinct !DISubprogram(name: "ChrView_StepLoad", scope: !6, file: !6, line: 222, type: !610, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !613, keyInstructions: true)
!610 = !DISubroutineType(types: !611)
!611 = !{!32, !612}
!612 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!613 = !{!614, !615, !616}
!614 = !DILocalVariable(name: "job", arg: 1, scope: !609, file: !6, line: 222, type: !612)
!615 = !DILocalVariable(name: "file", scope: !609, file: !6, line: 223, type: !32)
!616 = !DILocalVariable(name: "old", scope: !609, file: !6, line: 224, type: !19)
!617 = !DILocation(line: 0, scope: !609)
!618 = !DILocation(line: 226, column: 18, scope: !609)
!619 = !DILocation(line: 226, column: 18, scope: !609, atomGroup: 1, atomRank: 2)
!620 = !DILocation(line: 226, column: 5, scope: !609, atomGroup: 1, atomRank: 1)
!621 = !DILocation(line: 0, scope: !496, inlinedAt: !622)
!622 = distinct !DILocation(line: 228, column: 9, scope: !623)
!623 = distinct !DILexicalBlock(scope: !609, file: !6, line: 226, column: 25)
!624 = !DILocation(line: 182, column: 5, scope: !496, inlinedAt: !622)
!625 = !DILocation(line: 182, column: 15, scope: !496, inlinedAt: !622)
!626 = !DILocation(line: 182, column: 23, scope: !496, inlinedAt: !622, atomGroup: 1, atomRank: 1)
!627 = !DILocation(line: 229, column: 18, scope: !628)
!628 = distinct !DILexicalBlock(scope: !623, file: !6, line: 229, column: 13)
!629 = !DILocation(line: 229, column: 23, scope: !628)
!630 = !DILocation(line: 229, column: 23, scope: !628, atomGroup: 2, atomRank: 2)
!631 = !DILocation(line: 229, column: 23, scope: !628, atomGroup: 2, atomRank: 1)
!632 = !DILocation(line: 229, column: 29, scope: !628)
!633 = !DILocation(line: 229, column: 39, scope: !628)
!634 = !DILocation(line: 229, column: 26, scope: !628, atomGroup: 3, atomRank: 2)
!635 = !DILocation(line: 229, column: 26, scope: !628, atomGroup: 3, atomRank: 1)
!636 = !DILocation(line: 230, column: 23, scope: !637)
!637 = distinct !DILexicalBlock(scope: !628, file: !6, line: 229, column: 46)
!638 = !DILocation(line: 230, column: 23, scope: !637, atomGroup: 4, atomRank: 2)
!639 = !DILocation(line: 230, column: 23, scope: !637, atomGroup: 4, atomRank: 1)
!640 = !DILocation(line: 232, column: 23, scope: !641)
!641 = distinct !DILexicalBlock(scope: !623, file: !6, line: 232, column: 13)
!642 = !DILocation(line: 231, column: 9, scope: !637)
!643 = !DILocation(line: 232, column: 29, scope: !641, atomGroup: 5, atomRank: 2)
!644 = !DILocation(line: 232, column: 29, scope: !641, atomGroup: 5, atomRank: 1)
!645 = !DILocation(line: 237, column: 42, scope: !623)
!646 = !DILocation(line: 237, column: 54, scope: !623)
!647 = !DILocation(line: 237, column: 68, scope: !623)
!648 = !DILocation(line: 0, scope: !346, inlinedAt: !649)
!649 = distinct !DILocation(line: 237, column: 16, scope: !623)
!650 = !DILocation(line: 114, column: 63, scope: !346, inlinedAt: !649)
!651 = !DILocation(line: 114, column: 83, scope: !346, inlinedAt: !649)
!652 = !DILocation(line: 114, column: 66, scope: !346, inlinedAt: !649)
!653 = !DILocation(line: 114, column: 74, scope: !346, inlinedAt: !649)
!654 = !DILocation(line: 114, column: 81, scope: !346, inlinedAt: !649)
!655 = !DILocation(line: 114, column: 12, scope: !346, inlinedAt: !649, atomGroup: 1, atomRank: 2)
!656 = !DILocation(line: 142, column: 88, scope: !416, inlinedAt: !657)
!657 = distinct !DILocation(line: 238, column: 21, scope: !623)
!658 = !DILocation(line: 142, column: 98, scope: !416, inlinedAt: !657)
!659 = !DILocation(line: 142, column: 87, scope: !416, inlinedAt: !657)
!660 = !DILocation(line: 142, column: 72, scope: !416, inlinedAt: !657, atomGroup: 1, atomRank: 3)
!661 = !DILocation(line: 142, column: 41, scope: !416, inlinedAt: !657, atomGroup: 1, atomRank: 2)
!662 = !DILocation(line: 0, scope: !416, inlinedAt: !657)
!663 = !DILocation(line: 144, column: 14, scope: !429, inlinedAt: !657, atomGroup: 2, atomRank: 2)
!664 = !DILocation(line: 238, column: 14, scope: !623)
!665 = !DILocation(line: 238, column: 19, scope: !623, atomGroup: 8, atomRank: 1)
!666 = !DILocation(line: 239, column: 23, scope: !667, atomGroup: 9, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !623, file: !6, line: 239, column: 13)
!668 = !DILocation(line: 239, column: 23, scope: !667, atomGroup: 9, atomRank: 1)
!669 = !DILocation(line: 244, column: 13, scope: !623)
!670 = !DILocation(line: 248, column: 25, scope: !623)
!671 = !DILocation(line: 248, column: 13, scope: !623)
!672 = !DILocation(line: 242, column: 9, scope: !623)
!673 = !DILocation(line: 249, column: 19, scope: !623)
!674 = !DILocation(line: 249, column: 19, scope: !623, atomGroup: 11, atomRank: 2)
!675 = !DILocation(line: 249, column: 19, scope: !623, atomGroup: 11, atomRank: 1)
!676 = !DILocation(line: 250, column: 9, scope: !623, atomGroup: 12, atomRank: 1)
!677 = !DILocation(line: 252, column: 13, scope: !678)
!678 = distinct !DILexicalBlock(scope: !623, file: !6, line: 252, column: 13)
!679 = !DILocation(line: 252, column: 35, scope: !678, atomGroup: 13, atomRank: 2)
!680 = !DILocation(line: 252, column: 35, scope: !678, atomGroup: 13, atomRank: 1)
!681 = !DILocation(line: 255, column: 49, scope: !623)
!682 = !DILocation(line: 255, column: 55, scope: !623)
!683 = !DILocation(line: 255, column: 43, scope: !623)
!684 = !DILocation(line: 255, column: 26, scope: !623, atomGroup: 15, atomRank: 2)
!685 = !DILocation(line: 255, column: 14, scope: !623)
!686 = !DILocation(line: 255, column: 20, scope: !623)
!687 = !DILocation(line: 255, column: 24, scope: !623, atomGroup: 15, atomRank: 1)
!688 = !DILocation(line: 256, column: 36, scope: !623)
!689 = !DILocation(line: 256, column: 42, scope: !623)
!690 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 16, atomRank: 3)
!691 = !DILocation(line: 256, column: 20, scope: !623, atomGroup: 16, atomRank: 2)
!692 = !DILocation(line: 256, column: 14, scope: !623)
!693 = !DILocation(line: 256, column: 18, scope: !623, atomGroup: 16, atomRank: 1)
!694 = !DILocation(line: 259, column: 12, scope: !695)
!695 = distinct !DILexicalBlock(scope: !623, file: !6, line: 259, column: 12)
!696 = !DILocation(line: 259, column: 27, scope: !695, atomGroup: 17, atomRank: 2)
!697 = !DILocation(line: 259, column: 27, scope: !695, atomGroup: 17, atomRank: 1)
!698 = !DILocation(line: 259, column: 66, scope: !699)
!699 = distinct !DILexicalBlock(scope: !695, file: !6, line: 259, column: 32)
!700 = !DILocation(line: 259, column: 106, scope: !699, atomGroup: 18, atomRank: 1)
!701 = !DILocation(line: 259, column: 142, scope: !699)
!702 = !DILocation(line: 259, column: 137, scope: !699)
!703 = !DILocation(line: 259, column: 121, scope: !699)
!704 = !DILocation(line: 261, column: 35, scope: !623)
!705 = !DILocation(line: 261, column: 30, scope: !623)
!706 = !DILocation(line: 259, column: 147, scope: !699)
!707 = !DILocation(line: 261, column: 40, scope: !623)
!708 = !DILocation(line: 261, column: 50, scope: !623)
!709 = !DILocation(line: 261, column: 9, scope: !623)
!710 = !DILocation(line: 262, column: 41, scope: !623)
!711 = !DILocation(line: 262, column: 10, scope: !623)
!712 = !DILocation(line: 262, column: 56, scope: !623)
!713 = !DILocation(line: 262, column: 56, scope: !623, atomGroup: 19, atomRank: 2)
!714 = !DILocation(line: 262, column: 56, scope: !623, atomGroup: 19, atomRank: 1)
!715 = !DILocation(line: 263, column: 36, scope: !623)
!716 = !DILocation(line: 263, column: 31, scope: !623)
!717 = !DILocation(line: 263, column: 9, scope: !623)
!718 = !DILocation(line: 265, column: 19, scope: !623)
!719 = !DILocation(line: 265, column: 19, scope: !623, atomGroup: 21, atomRank: 2)
!720 = !DILocation(line: 265, column: 19, scope: !623, atomGroup: 21, atomRank: 1)
!721 = !DILocation(line: 268, column: 18, scope: !722)
!722 = distinct !DILexicalBlock(scope: !623, file: !6, line: 268, column: 13)
!723 = !DILocation(line: 268, column: 23, scope: !722, atomGroup: 140, atomRank: 1)
!724 = !DILocation(line: 268, column: 26, scope: !722, atomGroup: 141, atomRank: 1)
!725 = !DILocation(line: 268, column: 23, scope: !722)
!726 = !DILocation(line: 268, column: 23, scope: !722, atomGroup: 22, atomRank: 2)
!727 = !DILocation(line: 268, column: 23, scope: !722, atomGroup: 22, atomRank: 1)
!728 = !DILocation(line: 268, column: 26, scope: !722, atomGroup: 23, atomRank: 2)
!729 = !DILocation(line: 268, column: 26, scope: !722, atomGroup: 23, atomRank: 1)
!730 = !DILocation(line: 269, column: 38, scope: !731)
!731 = distinct !DILexicalBlock(scope: !722, file: !6, line: 268, column: 32)
!732 = !DILocation(line: 269, column: 13, scope: !731)
!733 = !DILocation(line: 270, column: 40, scope: !731)
!734 = !DILocation(line: 270, column: 35, scope: !731)
!735 = !DILocation(line: 270, column: 13, scope: !731)
!736 = !DILocation(line: 169, column: 12, scope: !472, inlinedAt: !737)
!737 = distinct !DILocation(line: 271, column: 19, scope: !731)
!738 = !DILocation(line: 169, column: 22, scope: !472, inlinedAt: !737)
!739 = !DILocation(line: 169, column: 22, scope: !472, inlinedAt: !737, atomGroup: 1, atomRank: 3)
!740 = !DILocation(line: 169, column: 12, scope: !472, inlinedAt: !737, atomGroup: 1, atomRank: 2)
!741 = !DILocation(line: 272, column: 21, scope: !742, atomGroup: 25, atomRank: 2)
!742 = distinct !DILexicalBlock(scope: !731, file: !6, line: 272, column: 17)
!743 = !DILocation(line: 272, column: 21, scope: !742, atomGroup: 25, atomRank: 1)
!744 = !DILocation(line: 273, column: 37, scope: !745)
!745 = distinct !DILexicalBlock(scope: !742, file: !6, line: 272, column: 27)
!746 = !DILocation(line: 273, column: 17, scope: !745)
!747 = !DILocation(line: 0, scope: !436, inlinedAt: !748)
!748 = distinct !DILocation(line: 274, column: 17, scope: !745)
!749 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !748, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !748, atomGroup: 1, atomRank: 1)
!751 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !748)
!752 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !748, atomGroup: 2, atomRank: 2)
!753 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !748, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 154, column: 53, scope: !446, inlinedAt: !748)
!755 = !DILocation(line: 154, column: 28, scope: !446, inlinedAt: !748)
!756 = !DILocation(line: 156, column: 26, scope: !447, inlinedAt: !748)
!757 = !DILocation(line: 156, column: 36, scope: !447, inlinedAt: !748)
!758 = !DILocation(line: 156, column: 25, scope: !447, inlinedAt: !748)
!759 = !DILocation(line: 156, column: 9, scope: !447, inlinedAt: !748)
!760 = !DILocation(line: 157, column: 9, scope: !447, inlinedAt: !748, atomGroup: 3, atomRank: 1)
!761 = !DILocation(line: 276, column: 33, scope: !731)
!762 = !DILocation(line: 0, scope: !478, inlinedAt: !763)
!763 = distinct !DILocation(line: 276, column: 13, scope: !731)
!764 = !DILocation(line: 173, column: 5, scope: !478, inlinedAt: !763)
!765 = !DILocation(line: 173, column: 15, scope: !478, inlinedAt: !763)
!766 = !DILocation(line: 173, column: 19, scope: !478, inlinedAt: !763, atomGroup: 1, atomRank: 1)
!767 = !DILocation(line: 277, column: 13, scope: !731)
!768 = !DILocation(line: 277, column: 23, scope: !731)
!769 = !DILocation(line: 277, column: 31, scope: !731, atomGroup: 26, atomRank: 1)
!770 = !DILocation(line: 278, column: 13, scope: !731)
!771 = !DILocation(line: 278, column: 23, scope: !731)
!772 = !DILocation(line: 278, column: 31, scope: !731, atomGroup: 27, atomRank: 1)
!773 = !DILocation(line: 279, column: 13, scope: !731)
!774 = !DILocation(line: 0, scope: !496, inlinedAt: !775)
!775 = distinct !DILocation(line: 280, column: 13, scope: !731)
!776 = !DILocation(line: 182, column: 5, scope: !496, inlinedAt: !775)
!777 = !DILocation(line: 182, column: 15, scope: !496, inlinedAt: !775)
!778 = !DILocation(line: 182, column: 23, scope: !496, inlinedAt: !775, atomGroup: 1, atomRank: 1)
!779 = !DILocation(line: 281, column: 13, scope: !731, atomGroup: 28, atomRank: 1)
!780 = !DILocation(line: 288, column: 1, scope: !609, atomGroup: 32, atomRank: 1)
!781 = !DISubprogram(name: "BtlRes_LoadSingle", scope: !6, file: !6, line: 62, type: !782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!782 = !DISubroutineType(types: !783)
!783 = !{null, !32, !461, !32}
!784 = !DISubprogram(name: "File_UpdateRequests", scope: !785, file: !785, line: 108, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!785 = !DIFile(filename: "include/sys/file.h", directory: "/tmp/bulma-ref")
!786 = !DISubprogram(name: "BtlObj_Create", scope: !6, file: !6, line: 63, type: !787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!787 = !DISubroutineType(types: !788)
!788 = !{!32, !32, !461, !32}
!789 = !DISubprogram(name: "BtlObj_Get", scope: !6, file: !6, line: 64, type: !790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!790 = !DISubroutineType(types: !791)
!791 = !{!792, !32}
!792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!793 = !DISubprogram(name: "BtlObjXf_Update", scope: !6, file: !6, line: 259, type: !794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!794 = !DISubroutineType(types: !795)
!795 = !{null, !792}
!796 = !DISubprogram(name: "BtlObjAnim_PlayModel", scope: !6, file: !6, line: 66, type: !797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !792, !32, !32}
!799 = !DISubprogram(name: "BtlObj_SetPartVisible", scope: !6, file: !6, line: 67, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!800 = !DISubroutineType(types: !801)
!801 = !{null, !792, !18, !32}
!802 = !DISubprogram(name: "BtlObj_Destroy", scope: !6, file: !6, line: 65, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{!32, !32}
!805 = !DISubprogram(name: "StgAmb_Init", scope: !6, file: !6, line: 80, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!806 = distinct !DISubprogram(name: "ChrView_StepLoadStage", scope: !6, file: !6, line: 291, type: !610, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !807, keyInstructions: true)
!807 = !{!808, !809, !810, !813, !814, !818, !822, !825}
!808 = !DILocalVariable(name: "job", arg: 1, scope: !806, file: !6, line: 291, type: !612)
!809 = !DILocalVariable(name: "res", scope: !806, file: !6, line: 292, type: !48)
!810 = !DILocalVariable(name: "file", scope: !811, file: !6, line: 296, type: !33)
!811 = distinct !DILexicalBlock(scope: !812, file: !6, line: 295, column: 13)
!812 = distinct !DILexicalBlock(scope: !806, file: !6, line: 294, column: 25)
!813 = !DILocalVariable(name: "buffer", scope: !811, file: !6, line: 297, type: !12)
!814 = !DILocalVariable(name: "stage", scope: !815, file: !6, line: 304, type: !33)
!815 = distinct !DILexicalBlock(scope: !816, file: !6, line: 303, column: 40)
!816 = distinct !DILexicalBlock(scope: !817, file: !6, line: 303, column: 20)
!817 = distinct !DILexicalBlock(scope: !811, file: !6, line: 299, column: 13)
!818 = !DILocalVariable(name: "island", scope: !819, file: !6, line: 308, type: !33)
!819 = distinct !DILexicalBlock(scope: !820, file: !6, line: 307, column: 49)
!820 = distinct !DILexicalBlock(scope: !821, file: !6, line: 307, column: 24)
!821 = distinct !DILexicalBlock(scope: !815, file: !6, line: 305, column: 17)
!822 = !DILocalVariable(name: "other", scope: !823, file: !6, line: 311, type: !33)
!823 = distinct !DILexicalBlock(scope: !824, file: !6, line: 310, column: 49)
!824 = distinct !DILexicalBlock(scope: !820, file: !6, line: 310, column: 24)
!825 = !DILocalVariable(name: "size", scope: !826, file: !6, line: 316, type: !33)
!826 = distinct !DILexicalBlock(scope: !827, file: !6, line: 315, column: 32)
!827 = distinct !DILexicalBlock(scope: !815, file: !6, line: 315, column: 17)
!828 = !DILocation(line: 0, scope: !806)
!829 = !DILocation(line: 292, column: 75, scope: !806)
!830 = !DILocation(line: 294, column: 18, scope: !806)
!831 = !DILocation(line: 294, column: 18, scope: !806, atomGroup: 2, atomRank: 2)
!832 = !DILocation(line: 294, column: 5, scope: !806, atomGroup: 2, atomRank: 1)
!833 = !DILocation(line: 0, scope: !811)
!834 = !DILocation(line: 299, column: 13, scope: !817)
!835 = !DILocation(line: 299, column: 31, scope: !817, atomGroup: 5, atomRank: 2)
!836 = !DILocation(line: 299, column: 31, scope: !817, atomGroup: 5, atomRank: 1)
!837 = !DILocation(line: 301, column: 22, scope: !838, atomGroup: 7, atomRank: 2)
!838 = distinct !DILexicalBlock(scope: !817, file: !6, line: 299, column: 37)
!839 = !DILocation(line: 302, column: 33, scope: !838, atomGroup: 8, atomRank: 1)
!840 = !DILocation(line: 303, column: 9, scope: !838)
!841 = !DILocation(line: 303, column: 20, scope: !816)
!842 = !DILocation(line: 303, column: 20, scope: !816, atomGroup: 9, atomRank: 1)
!843 = !DILocation(line: 4, column: 146, scope: !844, inlinedAt: !852, atomGroup: 7, atomRank: 1)
!844 = distinct !DILexicalBlock(scope: !846, file: !845, line: 4, column: 58)
!845 = !DIFile(filename: "port/include/tag_tournament_theme.h", directory: "/tmp/bulma-ref")
!846 = distinct !DISubprogram(name: "TT_ThemeStage", scope: !845, file: !845, line: 4, type: !847, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !849, keyInstructions: true)
!847 = !DISubroutineType(types: !848)
!848 = !{!33, !33, !33}
!849 = !{!850, !851}
!850 = !DILocalVariable(name: "type", arg: 1, scope: !846, file: !845, line: 4, type: !33)
!851 = !DILocalVariable(name: "other", arg: 2, scope: !846, file: !845, line: 4, type: !33)
!852 = distinct !DILocation(line: 304, column: 25, scope: !815)
!853 = !DILocation(line: 306, column: 25, scope: !854, atomGroup: 12, atomRank: 2)
!854 = distinct !DILexicalBlock(scope: !821, file: !6, line: 305, column: 42)
!855 = !DILocation(line: 0, scope: !815)
!856 = !DILocation(line: 307, column: 13, scope: !854)
!857 = !DILocation(line: 308, column: 30, scope: !819, atomGroup: 14, atomRank: 2)
!858 = !DILocation(line: 0, scope: !819)
!859 = !DILocation(line: 309, column: 28, scope: !860, atomGroup: 15, atomRank: 2)
!860 = distinct !DILexicalBlock(scope: !819, file: !6, line: 309, column: 21)
!861 = !DILocation(line: 311, column: 29, scope: !823, atomGroup: 18, atomRank: 2)
!862 = !DILocation(line: 0, scope: !823)
!863 = !DILocation(line: 312, column: 27, scope: !864, atomGroup: 19, atomRank: 2)
!864 = distinct !DILexicalBlock(scope: !823, file: !6, line: 312, column: 21)
!865 = !DILocation(line: 314, column: 20, scope: !815, atomGroup: 142, atomRank: 1)
!866 = !DILocation(line: 315, column: 23, scope: !827, atomGroup: 23, atomRank: 1)
!867 = !DILocation(line: 314, column: 25, scope: !815, atomGroup: 22, atomRank: 2)
!868 = !DILocation(line: 314, column: 20, scope: !815, atomGroup: 22, atomRank: 1)
!869 = !DILocation(line: 316, column: 28, scope: !826, atomGroup: 24, atomRank: 2)
!870 = !DILocation(line: 0, scope: !826)
!871 = !DILocation(line: 317, column: 26, scope: !872, atomGroup: 25, atomRank: 2)
!872 = distinct !DILexicalBlock(scope: !826, file: !6, line: 317, column: 21)
!873 = !DILocation(line: 317, column: 26, scope: !872, atomGroup: 25, atomRank: 1)
!874 = !DILocation(line: 317, column: 71, scope: !872, atomGroup: 26, atomRank: 3)
!875 = !DILocation(line: 317, column: 47, scope: !872, atomGroup: 26, atomRank: 2)
!876 = !DILocation(line: 317, column: 38, scope: !872)
!877 = !DILocation(line: 318, column: 26, scope: !878, atomGroup: 27, atomRank: 2)
!878 = distinct !DILexicalBlock(scope: !826, file: !6, line: 318, column: 21)
!879 = !DILocation(line: 318, column: 31, scope: !878, atomGroup: 27, atomRank: 1)
!880 = !DILocation(line: 319, column: 43, scope: !881)
!881 = distinct !DILexicalBlock(scope: !878, file: !6, line: 318, column: 68)
!882 = !DILocation(line: 0, scope: !846, inlinedAt: !883)
!883 = distinct !DILocation(line: 319, column: 29, scope: !881)
!884 = !DILocation(line: 4, column: 46, scope: !846, inlinedAt: !883, atomGroup: 1, atomRank: 1)
!885 = !DILocation(line: 4, scope: !844, inlinedAt: !883, atomGroup: 2, atomRank: 1)
!886 = !DILocation(line: 320, column: 32, scope: !881, atomGroup: 31, atomRank: 2)
!887 = !DILocation(line: 321, column: 17, scope: !881)
!888 = !DILocation(line: 323, column: 69, scope: !815)
!889 = !DILocation(line: 323, column: 87, scope: !815)
!890 = !DILocation(line: 323, column: 13, scope: !815)
!891 = !DILocation(line: 324, column: 9, scope: !815)
!892 = !DILocation(line: 326, column: 41, scope: !811)
!893 = !DILocation(line: 326, column: 22, scope: !811, atomGroup: 32, atomRank: 3)
!894 = !DILocation(line: 326, column: 22, scope: !811, atomGroup: 32, atomRank: 2)
!895 = !DILocation(line: 326, column: 14, scope: !811)
!896 = !DILocation(line: 326, column: 20, scope: !811, atomGroup: 32, atomRank: 1)
!897 = !DILocation(line: 327, column: 19, scope: !811)
!898 = !DILocation(line: 327, column: 19, scope: !811, atomGroup: 33, atomRank: 2)
!899 = !DILocation(line: 327, column: 19, scope: !811, atomGroup: 33, atomRank: 1)
!900 = !DILocation(line: 335, column: 5, scope: !806, atomGroup: 37, atomRank: 1)
!901 = !DILocation(line: 331, column: 16, scope: !812)
!902 = !DILocation(line: 331, column: 38, scope: !812, atomGroup: 35, atomRank: 3)
!903 = !DILocation(line: 331, column: 38, scope: !812, atomGroup: 35, atomRank: 2)
!904 = !DILocation(line: 331, column: 9, scope: !812, atomGroup: 35, atomRank: 1)
!905 = !DILocation(line: 336, column: 1, scope: !806, atomGroup: 38, atomRank: 1)
!906 = !DISubprogram(name: "Port_WorldStage", scope: !6, file: !6, line: 18, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!907 = !DISubprogram(name: "PortStages_GrandTournamentIsland", scope: !908, file: !908, line: 22, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!908 = !DIFile(filename: "port/include/plat_stages.h", directory: "/tmp/bulma-ref")
!909 = !DISubroutineType(types: !910)
!910 = !{!33}
!911 = !DISubprogram(name: "PortStages_Find", scope: !908, file: !908, line: 26, type: !912, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!912 = !DISubroutineType(types: !913)
!913 = !{!33, !914}
!914 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !915, size: 64)
!915 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !123)
!916 = !DISubprogram(name: "File_GetSize", scope: !785, file: !785, line: 114, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!917 = !DISubprogram(name: "Port_GameBigAlloc", scope: !6, file: !6, line: 19, type: !918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!918 = !DISubroutineType(types: !919)
!919 = !{!7, !33}
!920 = !DISubprogram(name: "Port_Dbg3", scope: !6, file: !6, line: 20, type: !921, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!921 = !DISubroutineType(types: !922)
!922 = !{null, !914, !33, !33, !33, !33}
!923 = !DISubprogram(name: "File_Request3", linkageName: "File_Request", scope: !6, file: !6, line: 104, type: !924, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!924 = !DISubroutineType(types: !925)
!925 = !{!461, !32, !461, !32}
!926 = distinct !DISubprogram(name: "ChrView_CancelLoad", scope: !6, file: !6, line: 339, type: !490, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !927, keyInstructions: true)
!927 = !{!928}
!928 = !DILocalVariable(name: "i", scope: !929, file: !6, line: 343, type: !32)
!929 = distinct !DILexicalBlock(scope: !930, file: !6, line: 342, column: 28)
!930 = distinct !DILexicalBlock(scope: !931, file: !6, line: 342, column: 12)
!931 = distinct !DILexicalBlock(scope: !932, file: !6, line: 340, column: 35)
!932 = distinct !DILexicalBlock(scope: !926, file: !6, line: 340, column: 9)
!933 = !DILocation(line: 178, column: 12, scope: !489, inlinedAt: !934)
!934 = distinct !DILocation(line: 340, column: 9, scope: !932)
!935 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !934)
!936 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !934, atomGroup: 1, atomRank: 2)
!937 = !DILocation(line: 340, column: 29, scope: !932, atomGroup: 1, atomRank: 2)
!938 = !DILocation(line: 340, column: 29, scope: !932, atomGroup: 1, atomRank: 1)
!939 = !DILocation(line: 342, column: 12, scope: !930)
!940 = !DILocation(line: 342, column: 12, scope: !930, atomGroup: 2, atomRank: 2)
!941 = !DILocation(line: 342, column: 12, scope: !930, atomGroup: 2, atomRank: 1)
!942 = !DILocation(line: 346, column: 30, scope: !943)
!943 = distinct !DILexicalBlock(scope: !929, file: !6, line: 346, column: 16)
!944 = !DILocation(line: 346, column: 34, scope: !943, atomGroup: 3, atomRank: 2)
!945 = !DILocation(line: 346, column: 34, scope: !943, atomGroup: 3, atomRank: 1)
!946 = !DILocation(line: 0, scope: !929)
!947 = !DILocation(line: 347, column: 64, scope: !948)
!948 = distinct !DILexicalBlock(scope: !943, file: !6, line: 346, column: 38)
!949 = !DILocation(line: 347, column: 72, scope: !948)
!950 = !DILocation(line: 347, column: 44, scope: !948)
!951 = !DILocation(line: 347, column: 17, scope: !948)
!952 = !DILocation(line: 347, column: 58, scope: !948)
!953 = !DILocation(line: 348, column: 13, scope: !929)
!954 = !DILocation(line: 351, column: 13, scope: !955)
!955 = distinct !DILexicalBlock(scope: !931, file: !6, line: 351, column: 13)
!956 = !DILocation(line: 349, column: 9, scope: !929)
!957 = !DILocation(line: 351, column: 27, scope: !955)
!958 = !DILocation(line: 351, column: 32, scope: !955, atomGroup: 9, atomRank: 2)
!959 = !DILocation(line: 351, column: 32, scope: !955, atomGroup: 9, atomRank: 1)
!960 = !DILocation(line: 352, column: 31, scope: !961)
!961 = distinct !DILexicalBlock(scope: !962, file: !6, line: 352, column: 17)
!962 = distinct !DILexicalBlock(scope: !955, file: !6, line: 351, column: 38)
!963 = !DILocation(line: 352, column: 37, scope: !961, atomGroup: 10, atomRank: 2)
!964 = !DILocation(line: 352, column: 37, scope: !961, atomGroup: 10, atomRank: 1)
!965 = !DILocation(line: 353, column: 52, scope: !966)
!966 = distinct !DILexicalBlock(scope: !961, file: !6, line: 352, column: 43)
!967 = !DILocation(line: 353, column: 17, scope: !966)
!968 = !DILocation(line: 355, column: 30, scope: !962)
!969 = !DILocation(line: 355, column: 44, scope: !962)
!970 = !DILocation(line: 354, column: 13, scope: !966)
!971 = !DILocation(line: 0, scope: !436, inlinedAt: !972)
!972 = distinct !DILocation(line: 355, column: 13, scope: !962)
!973 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !972, atomGroup: 1, atomRank: 2)
!974 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !972, atomGroup: 1, atomRank: 1)
!975 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !972)
!976 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !972, atomGroup: 2, atomRank: 2)
!977 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !972, atomGroup: 2, atomRank: 1)
!978 = !DILocation(line: 154, column: 53, scope: !446, inlinedAt: !972)
!979 = !DILocation(line: 154, column: 28, scope: !446, inlinedAt: !972)
!980 = !DILocation(line: 156, column: 26, scope: !447, inlinedAt: !972)
!981 = !DILocation(line: 156, column: 36, scope: !447, inlinedAt: !972)
!982 = !DILocation(line: 156, column: 25, scope: !447, inlinedAt: !972)
!983 = !DILocation(line: 156, column: 9, scope: !447, inlinedAt: !972)
!984 = !DILocation(line: 157, column: 9, scope: !447, inlinedAt: !972, atomGroup: 3, atomRank: 1)
!985 = !DILocation(line: 357, column: 9, scope: !931)
!986 = !DILocation(line: 358, column: 9, scope: !931)
!987 = !DILocation(line: 0, scope: !496, inlinedAt: !988)
!988 = distinct !DILocation(line: 359, column: 9, scope: !931)
!989 = !DILocation(line: 182, column: 5, scope: !496, inlinedAt: !988)
!990 = !DILocation(line: 182, column: 15, scope: !496, inlinedAt: !988)
!991 = !DILocation(line: 182, column: 23, scope: !496, inlinedAt: !988, atomGroup: 1, atomRank: 1)
!992 = !DILocation(line: 360, column: 9, scope: !931, atomGroup: 11, atomRank: 1)
!993 = !DILocation(line: 0, scope: !926)
!994 = !DILocation(line: 363, column: 1, scope: !926, atomGroup: 13, atomRank: 1)
!995 = !DISubprogram(name: "Port_FileKeepRequestBuffer", scope: !785, file: !785, line: 105, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubprogram(name: "File_CancelRequests", scope: !785, file: !785, line: 103, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubprogram(name: "Job_Clear", scope: !56, file: !56, line: 17, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!998 = distinct !DISubprogram(name: "ChrView_Hide", scope: !6, file: !6, line: 366, type: !490, scopeLine: 366, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !999, keyInstructions: true)
!999 = !{!1000}
!1000 = !DILocalVariable(name: "slot", scope: !998, file: !6, line: 367, type: !19)
!1001 = !DILocation(line: 169, column: 12, scope: !472, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 367, column: 41, scope: !998)
!1003 = !DILocation(line: 169, column: 22, scope: !472, inlinedAt: !1002)
!1004 = !DILocation(line: 169, column: 22, scope: !472, inlinedAt: !1002, atomGroup: 1, atomRank: 3)
!1005 = !DILocation(line: 169, column: 12, scope: !472, inlinedAt: !1002, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 0, scope: !998)
!1007 = !DILocation(line: 369, column: 15, scope: !998)
!1008 = !DILocation(line: 369, column: 23, scope: !998, atomGroup: 2, atomRank: 1)
!1009 = !DILocation(line: 370, column: 5, scope: !998)
!1010 = !DILocation(line: 371, column: 5, scope: !998)
!1011 = !DILocation(line: 371, column: 15, scope: !998)
!1012 = !DILocation(line: 371, column: 23, scope: !998, atomGroup: 3, atomRank: 1)
!1013 = !DILocation(line: 178, column: 12, scope: !489, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 372, column: 9, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !998, file: !6, line: 372, column: 9)
!1016 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !1014)
!1017 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !1014, atomGroup: 1, atomRank: 2)
!1018 = !DILocation(line: 372, column: 29, scope: !1015, atomGroup: 4, atomRank: 2)
!1019 = !DILocation(line: 372, column: 29, scope: !1015, atomGroup: 4, atomRank: 1)
!1020 = !DILocation(line: 373, column: 9, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1015, file: !6, line: 372, column: 35)
!1022 = !DILocation(line: 374, column: 5, scope: !1021)
!1023 = !DILocation(line: 375, column: 14, scope: !1024, atomGroup: 5, atomRank: 2)
!1024 = distinct !DILexicalBlock(scope: !998, file: !6, line: 375, column: 9)
!1025 = !DILocation(line: 375, column: 14, scope: !1024, atomGroup: 5, atomRank: 1)
!1026 = !DILocation(line: 376, column: 30, scope: !1027)
!1027 = distinct !DILexicalBlock(scope: !1024, file: !6, line: 375, column: 20)
!1028 = !DILocation(line: 376, column: 9, scope: !1027)
!1029 = !DILocation(line: 0, scope: !436, inlinedAt: !1030)
!1030 = distinct !DILocation(line: 377, column: 9, scope: !1027)
!1031 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !1030, atomGroup: 1, atomRank: 2)
!1032 = !DILocation(line: 152, column: 14, scope: !443, inlinedAt: !1030, atomGroup: 1, atomRank: 1)
!1033 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !1030)
!1034 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !1030, atomGroup: 2, atomRank: 2)
!1035 = !DILocation(line: 154, column: 12, scope: !446, inlinedAt: !1030, atomGroup: 2, atomRank: 1)
!1036 = !DILocation(line: 154, column: 53, scope: !446, inlinedAt: !1030)
!1037 = !DILocation(line: 154, column: 28, scope: !446, inlinedAt: !1030)
!1038 = !DILocation(line: 156, column: 26, scope: !447, inlinedAt: !1030)
!1039 = !DILocation(line: 156, column: 36, scope: !447, inlinedAt: !1030)
!1040 = !DILocation(line: 156, column: 25, scope: !447, inlinedAt: !1030)
!1041 = !DILocation(line: 156, column: 9, scope: !447, inlinedAt: !1030)
!1042 = !DILocation(line: 157, column: 9, scope: !447, inlinedAt: !1030, atomGroup: 3, atomRank: 1)
!1043 = !DILocation(line: 0, scope: !478, inlinedAt: !1044)
!1044 = distinct !DILocation(line: 378, column: 9, scope: !1027)
!1045 = !DILocation(line: 173, column: 5, scope: !478, inlinedAt: !1044)
!1046 = !DILocation(line: 173, column: 15, scope: !478, inlinedAt: !1044)
!1047 = !DILocation(line: 173, column: 19, scope: !478, inlinedAt: !1044, atomGroup: 1, atomRank: 1)
!1048 = !DILocation(line: 379, column: 9, scope: !1027, atomGroup: 6, atomRank: 1)
!1049 = !DILocation(line: 382, column: 1, scope: !998, atomGroup: 8, atomRank: 1)
!1050 = !DISubprogram(name: "StgAmb_Term", scope: !6, file: !6, line: 81, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1051 = distinct !DISubprogram(name: "ChrView_Show", scope: !6, file: !6, line: 385, type: !347, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1052, keyInstructions: true)
!1052 = !{!1053, !1054, !1055, !1056}
!1053 = !DILocalVariable(name: "chara", arg: 1, scope: !1051, file: !6, line: 385, type: !32)
!1054 = !DILocalVariable(name: "costume", arg: 2, scope: !1051, file: !6, line: 385, type: !32)
!1055 = !DILocalVariable(name: "damaged", arg: 3, scope: !1051, file: !6, line: 385, type: !32)
!1056 = !DILocalVariable(name: "job", scope: !1051, file: !6, line: 386, type: !1057)
!1057 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!1058 = !DILocation(line: 0, scope: !1051)
!1059 = !DILocation(line: 178, column: 12, scope: !489, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 388, column: 9, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !1051, file: !6, line: 388, column: 9)
!1062 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !1060)
!1063 = !DILocation(line: 178, column: 22, scope: !489, inlinedAt: !1060, atomGroup: 1, atomRank: 2)
!1064 = !DILocation(line: 388, column: 29, scope: !1061, atomGroup: 1, atomRank: 2)
!1065 = !DILocation(line: 388, column: 29, scope: !1061, atomGroup: 1, atomRank: 1)
!1066 = !DILocation(line: 389, column: 9, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1061, file: !6, line: 388, column: 35)
!1068 = !DILocation(line: 164, column: 12, scope: !465, inlinedAt: !1069, atomGroup: 1, atomRank: 3)
!1069 = distinct !DILocation(line: 391, column: 12, scope: !1051)
!1070 = !DILocation(line: 390, column: 5, scope: !1067)
!1071 = !DILocation(line: 164, column: 12, scope: !465, inlinedAt: !1069, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 392, column: 5, scope: !1051)
!1073 = !DILocation(line: 393, column: 10, scope: !1051)
!1074 = !DILocation(line: 393, column: 15, scope: !1051, atomGroup: 3, atomRank: 1)
!1075 = !DILocation(line: 394, column: 10, scope: !1051)
!1076 = !DILocation(line: 394, column: 16, scope: !1051, atomGroup: 4, atomRank: 1)
!1077 = !DILocation(line: 395, column: 10, scope: !1051)
!1078 = !DILocation(line: 395, column: 18, scope: !1051, atomGroup: 5, atomRank: 1)
!1079 = !DILocation(line: 396, column: 10, scope: !1051)
!1080 = !DILocation(line: 396, column: 18, scope: !1051, atomGroup: 6, atomRank: 1)
!1081 = !DILocation(line: 397, column: 5, scope: !1051)
!1082 = !DILocation(line: 398, column: 5, scope: !1051, atomGroup: 8, atomRank: 1)
!1083 = !DISubprogram(name: "memset", scope: !6, file: !6, line: 42, type: !1084, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1084 = !DISubroutineType(types: !1085)
!1085 = !{!461, !461, !32, !18}
!1086 = !DISubprogram(name: "Job_Push", scope: !56, file: !56, line: 21, type: !1087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1087 = !DISubroutineType(types: !1088)
!1088 = !{!32, !1089}
!1089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!1090 = distinct !DISubprogram(name: "ChrView_Update", scope: !6, file: !6, line: 418, type: !592, scopeLine: 418, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1091, keyInstructions: true)
!1091 = !{!1092, !1130, !1133, !1134, !1135, !1136, !1137, !1141, !1142, !1143, !1146, !1148, !1149, !1150, !1151, !1154, !1155, !1156, !1159, !1168, !1169, !1171, !1174, !1179, !1180, !1183, !1188, !1189, !1190}
!1092 = !DILocalVariable(name: "view", scope: !1090, file: !6, line: 419, type: !1093)
!1093 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1094, size: 32)
!1094 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !1095, line: 92, baseType: !1096)
!1095 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/tmp/bulma-ref")
!1096 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !1095, line: 65, size: 4864, align: 128, elements: !1097)
!1097 = !{!1098, !1105, !1106, !1107, !1108, !1109, !1110, !1111, !1112, !1113, !1114, !1115, !1116, !1117, !1118, !1119, !1120, !1121, !1122, !1123, !1124, !1125, !1126, !1127, !1128, !1129}
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !1096, file: !1095, line: 66, baseType: !1099, size: 512)
!1099 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !172, line: 27, baseType: !1100)
!1100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !172, line: 25, size: 512, elements: !1101)
!1101 = !{!1102}
!1102 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1100, file: !172, line: 26, baseType: !1103, size: 512)
!1103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 512, elements: !1104)
!1104 = !{!381, !381}
!1105 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !1096, file: !1095, line: 67, baseType: !1099, size: 512, offset: 512)
!1106 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !1096, file: !1095, line: 68, baseType: !1099, size: 512, offset: 1024)
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !1096, file: !1095, line: 69, baseType: !1099, size: 512, offset: 1536)
!1108 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !1096, file: !1095, line: 70, baseType: !1099, size: 512, offset: 2048)
!1109 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !1096, file: !1095, line: 71, baseType: !1099, size: 512, offset: 2560)
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !1096, file: !1095, line: 72, baseType: !1099, size: 512, offset: 3072)
!1111 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !1096, file: !1095, line: 73, baseType: !1099, size: 512, offset: 3584)
!1112 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !1096, file: !1095, line: 74, baseType: !32, size: 32, offset: 4096)
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !1096, file: !1095, line: 75, baseType: !32, size: 32, offset: 4128)
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !1096, file: !1095, line: 76, baseType: !32, size: 32, offset: 4160)
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !1096, file: !1095, line: 77, baseType: !32, size: 32, offset: 4192)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !1096, file: !1095, line: 78, baseType: !171, size: 128, offset: 4224)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1096, file: !1095, line: 79, baseType: !171, size: 128, offset: 4352)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !1096, file: !1095, line: 80, baseType: !46, size: 32, offset: 4480)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !1096, file: !1095, line: 81, baseType: !46, size: 32, offset: 4512)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !1096, file: !1095, line: 82, baseType: !46, size: 32, offset: 4544)
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !1096, file: !1095, line: 83, baseType: !46, size: 32, offset: 4576)
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !1096, file: !1095, line: 84, baseType: !46, size: 32, offset: 4608)
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !1096, file: !1095, line: 85, baseType: !46, size: 32, offset: 4640)
!1124 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !1096, file: !1095, line: 86, baseType: !46, size: 32, offset: 4672)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !1096, file: !1095, line: 87, baseType: !46, size: 32, offset: 4704)
!1126 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !1096, file: !1095, line: 88, baseType: !46, size: 32, offset: 4736)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !1096, file: !1095, line: 89, baseType: !46, size: 32, offset: 4768)
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !1096, file: !1095, line: 90, baseType: !46, size: 32, offset: 4800)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !1096, file: !1095, line: 91, baseType: !46, size: 32, offset: 4832)
!1130 = !DILocalVariable(name: "obj", scope: !1131, file: !6, line: 437, type: !13)
!1131 = distinct !DILexicalBlock(scope: !1132, file: !6, line: 433, column: 78)
!1132 = distinct !DILexicalBlock(scope: !1090, file: !6, line: 433, column: 8)
!1133 = !DILocalVariable(name: "box", scope: !1131, file: !6, line: 437, type: !45)
!1134 = !DILocalVariable(name: "dist", scope: !1131, file: !6, line: 437, type: !46)
!1135 = !DILocalVariable(name: "y", scope: !1131, file: !6, line: 437, type: !46)
!1136 = !DILocalVariable(name: "wide", scope: !1131, file: !6, line: 437, type: !46)
!1137 = !DILocalVariable(name: "frameBox", scope: !1131, file: !6, line: 437, type: !1138)
!1138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 192, elements: !1139)
!1139 = !{!1140}
!1140 = !DISubrange(count: 6)
!1141 = !DILocalVariable(name: "left", scope: !1131, file: !6, line: 438, type: !13)
!1142 = !DILocalVariable(name: "right", scope: !1131, file: !6, line: 438, type: !13)
!1143 = !DILocalVariable(name: "lift", scope: !1144, file: !6, line: 441, type: !46)
!1144 = distinct !DILexicalBlock(scope: !1145, file: !6, line: 439, column: 24)
!1145 = distinct !DILexicalBlock(scope: !1131, file: !6, line: 439, column: 12)
!1146 = !DILocalVariable(name: "__r2l4", scope: !1147, file: !6, line: 441, type: !46)
!1147 = distinct !DILexicalBlock(scope: !1144, file: !6, line: 441, column: 23)
!1148 = !DILocalVariable(name: "__r2l5", scope: !1147, file: !6, line: 441, type: !46)
!1149 = !DILocalVariable(name: "__r2l6", scope: !1147, file: !6, line: 441, type: !46)
!1150 = !DILocalVariable(name: "__r2l7", scope: !1147, file: !6, line: 441, type: !46)
!1151 = !DILocalVariable(name: "lf", scope: !1152, file: !6, line: 442, type: !46)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !6, line: 442, column: 47)
!1153 = distinct !DILexicalBlock(scope: !1144, file: !6, line: 442, column: 16)
!1154 = !DILocalVariable(name: "rf", scope: !1152, file: !6, line: 442, type: !46)
!1155 = !DILocalVariable(name: "foot", scope: !1152, file: !6, line: 442, type: !46)
!1156 = !DILocalVariable(name: "target", scope: !1157, file: !6, line: 444, type: !171)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !6, line: 443, column: 24)
!1158 = distinct !DILexicalBlock(scope: !1144, file: !6, line: 443, column: 16)
!1159 = !DILocalVariable(name: "hit", scope: !1160, file: !6, line: 453, type: !1162)
!1160 = distinct !DILexicalBlock(scope: !1161, file: !6, line: 450, column: 31)
!1161 = distinct !DILexicalBlock(scope: !1131, file: !6, line: 450, column: 12)
!1162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewGround", scope: !1090, file: !6, line: 453, size: 384, elements: !1163)
!1163 = !{!1164, !1165, !1166, !1167}
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1162, file: !6, line: 453, baseType: !46, size: 32)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1162, file: !6, line: 453, baseType: !46, size: 32, offset: 32)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1162, file: !6, line: 453, baseType: !46, size: 32, offset: 64)
!1167 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !1162, file: !6, line: 453, baseType: !186, size: 288, offset: 96)
!1168 = !DILocalVariable(name: "probe", scope: !1160, file: !6, line: 455, type: !171)
!1169 = !DILocalVariable(name: "k", scope: !1170, file: !6, line: 464, type: !33)
!1170 = distinct !DILexicalBlock(scope: !1131, file: !6, line: 464, column: 9)
!1171 = !DILocalVariable(name: "head", scope: !1172, file: !6, line: 466, type: !13)
!1172 = distinct !DILexicalBlock(scope: !1173, file: !6, line: 465, column: 105)
!1173 = distinct !DILexicalBlock(scope: !1131, file: !6, line: 465, column: 12)
!1174 = !DILocalVariable(name: "body", scope: !1175, file: !6, line: 470, type: !47)
!1175 = distinct !DILexicalBlock(scope: !1176, file: !6, line: 470, column: 61)
!1176 = distinct !DILexicalBlock(scope: !1177, file: !6, line: 470, column: 16)
!1177 = distinct !DILexicalBlock(scope: !1178, file: !6, line: 469, column: 59)
!1178 = distinct !DILexicalBlock(scope: !1131, file: !6, line: 469, column: 12)
!1179 = !DILocalVariable(name: "width", scope: !1175, file: !6, line: 470, type: !47)
!1180 = !DILocalVariable(name: "factor", scope: !1181, file: !6, line: 473, type: !47)
!1181 = distinct !DILexicalBlock(scope: !1182, file: !6, line: 473, column: 48)
!1182 = distinct !DILexicalBlock(scope: !1177, file: !6, line: 473, column: 16)
!1183 = !DILocalVariable(name: "beforeDir", scope: !1184, file: !6, line: 504, type: !171)
!1184 = distinct !DILexicalBlock(scope: !1185, file: !6, line: 501, column: 30)
!1185 = distinct !DILexicalBlock(scope: !1186, file: !6, line: 501, column: 13)
!1186 = distinct !DILexicalBlock(scope: !1187, file: !6, line: 481, column: 30)
!1187 = distinct !DILexicalBlock(scope: !1090, file: !6, line: 481, column: 9)
!1188 = !DILocalVariable(name: "beforeColor", scope: !1184, file: !6, line: 504, type: !171)
!1189 = !DILocalVariable(name: "sun", scope: !1184, file: !6, line: 504, type: !171)
!1190 = !DILocalVariable(name: "highlight", scope: !1184, file: !6, line: 504, type: !171)
!1191 = distinct !DIAssignID()
!1192 = !DILocalVariable(name: "lo", arg: 1, scope: !1193, file: !1194, line: 15, type: !1197)
!1193 = distinct !DISubprogram(name: "MPF_FitBody", scope: !1194, file: !1194, line: 15, type: !1195, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1200, keyInstructions: true)
!1194 = !DIFile(filename: "port/include/mod_preview_frame.h", directory: "/tmp/bulma-ref")
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!33, !1197, !1197, !47, !1199, !1199}
!1197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1198, size: 64)
!1198 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !47)
!1199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!1200 = !{!1192, !1201, !1202, !1203, !1204, !1205, !1206, !1207, !1208}
!1201 = !DILocalVariable(name: "hi", arg: 2, scope: !1193, file: !1194, line: 15, type: !1197)
!1202 = !DILocalVariable(name: "wide", arg: 3, scope: !1193, file: !1194, line: 15, type: !47)
!1203 = !DILocalVariable(name: "dist", arg: 4, scope: !1193, file: !1194, line: 15, type: !1199)
!1204 = !DILocalVariable(name: "height", arg: 5, scope: !1193, file: !1194, line: 15, type: !1199)
!1205 = !DILocalVariable(name: "h", scope: !1193, file: !1194, line: 16, type: !47)
!1206 = !DILocalVariable(name: "w", scope: !1193, file: !1194, line: 16, type: !47)
!1207 = !DILocalVariable(name: "d", scope: !1193, file: !1194, line: 16, type: !47)
!1208 = !DILocalVariable(name: "i", scope: !1193, file: !1194, line: 16, type: !33)
!1209 = !DILocation(line: 0, scope: !1193, inlinedAt: !1210)
!1210 = distinct !DILocation(line: 469, column: 12, scope: !1178)
!1211 = !DILocalVariable(name: "box", arg: 1, scope: !1212, file: !1194, line: 25, type: !1199)
!1212 = distinct !DISubprogram(name: "MPF_ChildBounds", scope: !1194, file: !1194, line: 25, type: !1213, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1215, keyInstructions: true)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{!33, !1199, !47, !47, !47}
!1215 = !{!1211, !1216, !1217, !1218, !1219, !1220, !1221, !1222}
!1216 = !DILocalVariable(name: "head", arg: 2, scope: !1212, file: !1194, line: 25, type: !47)
!1217 = !DILocalVariable(name: "left", arg: 3, scope: !1212, file: !1194, line: 25, type: !47)
!1218 = !DILocalVariable(name: "right", arg: 4, scope: !1212, file: !1194, line: 25, type: !47)
!1219 = !DILocalVariable(name: "foot", scope: !1212, file: !1194, line: 26, type: !47)
!1220 = !DILocalVariable(name: "h", scope: !1212, file: !1194, line: 26, type: !47)
!1221 = !DILocalVariable(name: "top", scope: !1212, file: !1194, line: 26, type: !47)
!1222 = !DILocalVariable(name: "bottom", scope: !1212, file: !1194, line: 26, type: !47)
!1223 = !DILocation(line: 0, scope: !1212, inlinedAt: !1224)
!1224 = distinct !DILocation(line: 467, column: 34, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !1172, file: !6, line: 467, column: 16)
!1226 = distinct !DIAssignID()
!1227 = !DILocation(line: 0, scope: !1157)
!1228 = distinct !DIAssignID()
!1229 = !DILocation(line: 0, scope: !1160)
!1230 = distinct !DIAssignID()
!1231 = distinct !DIAssignID()
!1232 = !DILocation(line: 0, scope: !1184)
!1233 = distinct !DIAssignID()
!1234 = distinct !DIAssignID()
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 421, column: 5, scope: !1090)
!1237 = !DILocation(line: 422, column: 5, scope: !1090)
!1238 = !DILocation(line: 423, column: 9, scope: !1239)
!1239 = distinct !DILexicalBlock(scope: !1090, file: !6, line: 423, column: 9)
!1240 = !DILocation(line: 423, column: 19, scope: !1239)
!1241 = !DILocation(line: 423, column: 27, scope: !1239, atomGroup: 1, atomRank: 2)
!1242 = !DILocation(line: 0, scope: !1239)
!1243 = !DILocation(line: 423, column: 27, scope: !1239, atomGroup: 1, atomRank: 1)
!1244 = !DILocation(line: 428, column: 5, scope: !1090)
!1245 = !DILocation(line: 429, column: 8, scope: !1246)
!1246 = distinct !DILexicalBlock(scope: !1090, file: !6, line: 429, column: 8)
!1247 = !DILocation(line: 429, column: 8, scope: !1246, atomGroup: 4, atomRank: 1)
!1248 = !DILocalVariable(name: "jaw", scope: !1249, file: !226, line: 92, type: !171)
!1249 = distinct !DISubprogram(name: "refHostPose", scope: !226, file: !226, line: 75, type: !592, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1250, keyInstructions: true)
!1250 = !{!1251, !1252, !1253, !1254, !1248, !1255}
!1251 = !DILocalVariable(name: "body", scope: !1249, file: !226, line: 79, type: !13)
!1252 = !DILocalVariable(name: "phase", scope: !1249, file: !226, line: 81, type: !47)
!1253 = !DILocalVariable(name: "wind", scope: !1249, file: !226, line: 82, type: !47)
!1254 = !DILocalVariable(name: "arm", scope: !1249, file: !226, line: 88, type: !33)
!1255 = !DILocalVariable(name: "id", scope: !1249, file: !226, line: 95, type: !33)
!1256 = !DILocation(line: 0, scope: !1249, inlinedAt: !1257)
!1257 = distinct !DILocation(line: 429, column: 24, scope: !1246)
!1258 = !DILocation(line: 78, column: 24, scope: !1259, inlinedAt: !1257, atomGroup: 1, atomRank: 1)
!1259 = distinct !DILexicalBlock(scope: !1249, file: !226, line: 78, column: 8)
!1260 = !DILocation(line: 79, column: 30, scope: !1249, inlinedAt: !1257, atomGroup: 4, atomRank: 3)
!1261 = !DILocation(line: 81, column: 17, scope: !1249, inlinedAt: !1257)
!1262 = !DILocation(line: 82, column: 16, scope: !1249, inlinedAt: !1257)
!1263 = !DILocation(line: 82, column: 16, scope: !1249, inlinedAt: !1257, atomGroup: 7, atomRank: 2)
!1264 = !DILocation(line: 82, column: 16, scope: !1249, inlinedAt: !1257, atomGroup: 7, atomRank: 1)
!1265 = !DILocation(line: 81, column: 35, scope: !1249, inlinedAt: !1257, atomGroup: 5, atomRank: 2)
!1266 = !DILocation(line: 82, column: 62, scope: !1249, inlinedAt: !1257)
!1267 = !DILocation(line: 82, column: 68, scope: !1249, inlinedAt: !1257)
!1268 = !DILocation(line: 82, column: 51, scope: !1249, inlinedAt: !1257)
!1269 = !DILocation(line: 82, column: 109, scope: !1249, inlinedAt: !1257)
!1270 = !DILocation(line: 82, column: 115, scope: !1249, inlinedAt: !1257)
!1271 = !DILocation(line: 82, column: 98, scope: !1249, inlinedAt: !1257)
!1272 = !DILocation(line: 82, column: 97, scope: !1249, inlinedAt: !1257)
!1273 = !DILocation(line: 82, column: 83, scope: !1249, inlinedAt: !1257)
!1274 = !DILocation(line: 82, column: 16, scope: !1249, inlinedAt: !1257, atomGroup: 6, atomRank: 2)
!1275 = !DILocation(line: 85, column: 5, scope: !1249, inlinedAt: !1257)
!1276 = !DILocation(line: 85, column: 55, scope: !1249, inlinedAt: !1257)
!1277 = !DILocation(line: 86, column: 5, scope: !1249, inlinedAt: !1257)
!1278 = !DILocation(line: 86, column: 55, scope: !1249, inlinedAt: !1257)
!1279 = !DILocation(line: 87, column: 5, scope: !1249, inlinedAt: !1257)
!1280 = !DILocation(line: 88, column: 5, scope: !1249, inlinedAt: !1257, atomGroup: 159, atomRank: 1)
!1281 = !DILocation(line: 88, column: 34, scope: !1282, inlinedAt: !1257)
!1282 = distinct !DILexicalBlock(scope: !1249, file: !226, line: 88, column: 5)
!1283 = !DILocation(line: 88, column: 31, scope: !1282, inlinedAt: !1257, atomGroup: 11, atomRank: 2)
!1284 = !DILocation(line: 88, column: 23, scope: !1282, inlinedAt: !1257, atomGroup: 9, atomRank: 1)
!1285 = !DILocation(line: 88, column: 5, scope: !1249, inlinedAt: !1257, atomGroup: 10, atomRank: 1)
!1286 = distinct !{!1286, !1287, !1288}
!1287 = !DILocation(line: 88, column: 5, scope: !1249, inlinedAt: !1257)
!1288 = !DILocation(line: 88, column: 57, scope: !1249, inlinedAt: !1257)
!1289 = !DILocation(line: 89, column: 5, scope: !1249, inlinedAt: !1257)
!1290 = !DILocation(line: 90, column: 5, scope: !1249, inlinedAt: !1257)
!1291 = !DILocation(line: 92, column: 5, scope: !1249, inlinedAt: !1257)
!1292 = !DILocation(line: 92, column: 10, scope: !1249, inlinedAt: !1257, atomGroup: 13, atomRank: 1)
!1293 = distinct !DIAssignID()
!1294 = !DILocation(line: 93, column: 8, scope: !1295, inlinedAt: !1257)
!1295 = distinct !DILexicalBlock(scope: !1249, file: !226, line: 93, column: 8)
!1296 = !DILocation(line: 93, column: 17, scope: !1295, inlinedAt: !1257, atomGroup: 14, atomRank: 2)
!1297 = !DILocation(line: 93, column: 20, scope: !1295, inlinedAt: !1257, atomGroup: 14, atomRank: 1)
!1298 = !DILocation(line: 93, column: 23, scope: !1295, inlinedAt: !1257)
!1299 = !DILocation(line: 93, column: 23, scope: !1295, inlinedAt: !1257, atomGroup: 15, atomRank: 2)
!1300 = !DILocation(line: 93, column: 20, scope: !1295, inlinedAt: !1257, atomGroup: 15, atomRank: 1)
!1301 = !DILocation(line: 93, column: 72, scope: !1295, inlinedAt: !1257)
!1302 = !DILocation(line: 93, column: 73, scope: !1295, inlinedAt: !1257)
!1303 = !DILocation(line: 93, column: 51, scope: !1295, inlinedAt: !1257)
!1304 = !DILocation(line: 0, scope: !1295, inlinedAt: !1257)
!1305 = !DILocation(line: 95, column: 122, scope: !1306, inlinedAt: !1257)
!1306 = distinct !DILexicalBlock(scope: !1249, file: !226, line: 95, column: 5)
!1307 = !DILocation(line: 95, column: 31, scope: !1306, inlinedAt: !1257)
!1308 = !DILocalVariable(name: "wind", arg: 1, scope: !1309, file: !226, line: 18, type: !47)
!1309 = distinct !DISubprogram(name: "refExpression", scope: !226, file: !226, line: 18, type: !1310, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1312, keyInstructions: true)
!1310 = !DISubroutineType(types: !1311)
!1311 = !{null, !47}
!1312 = !{!1308, !1313, !1314, !1317, !1318, !1319, !1320, !1321, !1325}
!1313 = !DILocalVariable(name: "wanted", scope: !1309, file: !226, line: 19, type: !47)
!1314 = !DILocalVariable(name: "k", scope: !1315, file: !226, line: 21, type: !33)
!1315 = distinct !DILexicalBlock(scope: !1316, file: !226, line: 20, column: 31)
!1316 = distinct !DILexicalBlock(scope: !1309, file: !226, line: 20, column: 8)
!1317 = !DILocalVariable(name: "buf", scope: !1309, file: !226, line: 28, type: !13)
!1318 = !DILocalVariable(name: "frame", scope: !1309, file: !226, line: 29, type: !33)
!1319 = !DILocalVariable(name: "m", scope: !1309, file: !226, line: 30, type: !7)
!1320 = !DILocalVariable(name: "i", scope: !1309, file: !226, line: 33, type: !7)
!1321 = !DILocalVariable(name: "p", scope: !1322, file: !226, line: 34, type: !1324)
!1322 = distinct !DILexicalBlock(scope: !1323, file: !226, line: 33, column: 71)
!1323 = distinct !DILexicalBlock(scope: !1309, file: !226, line: 33, column: 5)
!1324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !309, size: 32)
!1325 = !DILocalVariable(name: "v", scope: !1322, file: !226, line: 35, type: !72)
!1326 = !DILocation(line: 0, scope: !1309, inlinedAt: !1327)
!1327 = distinct !DILocation(line: 96, column: 5, scope: !1249, inlinedAt: !1257)
!1328 = !DILocation(line: 20, column: 8, scope: !1316, inlinedAt: !1327)
!1329 = !DILocation(line: 20, column: 8, scope: !1316, inlinedAt: !1327, atomGroup: 2, atomRank: 2)
!1330 = !DILocation(line: 20, column: 16, scope: !1316, inlinedAt: !1327, atomGroup: 2, atomRank: 1)
!1331 = !DILocation(line: 22, column: 31, scope: !1315, inlinedAt: !1327, atomGroup: 5, atomRank: 1)
!1332 = !DILocation(line: 0, scope: !1315, inlinedAt: !1327)
!1333 = !DILocation(line: 22, column: 18, scope: !1315, inlinedAt: !1327, atomGroup: 5, atomRank: 2)
!1334 = !DILocation(line: 22, column: 16, scope: !1315, inlinedAt: !1327)
!1335 = !DILocation(line: 22, column: 34, scope: !1315, inlinedAt: !1327)
!1336 = !DILocation(line: 22, column: 50, scope: !1315, inlinedAt: !1327)
!1337 = !DILocation(line: 22, column: 9, scope: !1315, inlinedAt: !1327, atomGroup: 6, atomRank: 1)
!1338 = !DILocation(line: 23, column: 12, scope: !1339, inlinedAt: !1327)
!1339 = distinct !DILexicalBlock(scope: !1315, file: !226, line: 23, column: 12)
!1340 = !DILocation(line: 23, column: 12, scope: !1339, inlinedAt: !1327, atomGroup: 8, atomRank: 2)
!1341 = !DILocation(line: 23, column: 12, scope: !1339, inlinedAt: !1327, atomGroup: 8, atomRank: 1)
!1342 = !DILocation(line: 23, column: 85, scope: !1339, inlinedAt: !1327)
!1343 = !DILocation(line: 23, column: 84, scope: !1339, inlinedAt: !1327)
!1344 = !DILocation(line: 23, column: 72, scope: !1339, inlinedAt: !1327)
!1345 = !DILocation(line: 23, column: 98, scope: !1339, inlinedAt: !1327)
!1346 = !DILocation(line: 23, column: 62, scope: !1339, inlinedAt: !1327)
!1347 = !DILocation(line: 23, column: 61, scope: !1339, inlinedAt: !1327)
!1348 = !DILocation(line: 23, column: 47, scope: !1339, inlinedAt: !1327, atomGroup: 9, atomRank: 2)
!1349 = !DILocation(line: 24, column: 20, scope: !1315, inlinedAt: !1327)
!1350 = !DILocation(line: 23, column: 27, scope: !1339, inlinedAt: !1327)
!1351 = !DILocation(line: 24, column: 20, scope: !1315, inlinedAt: !1327, atomGroup: 10, atomRank: 2)
!1352 = !DILocation(line: 24, column: 20, scope: !1315, inlinedAt: !1327, atomGroup: 10, atomRank: 1)
!1353 = !DILocation(line: 25, column: 5, scope: !1315, inlinedAt: !1327)
!1354 = !DILocation(line: 26, column: 26, scope: !1309, inlinedAt: !1327)
!1355 = !DILocation(line: 26, column: 25, scope: !1309, inlinedAt: !1327)
!1356 = !DILocation(line: 26, column: 38, scope: !1309, inlinedAt: !1327)
!1357 = !DILocation(line: 26, column: 16, scope: !1309, inlinedAt: !1327, atomGroup: 11, atomRank: 2)
!1358 = !DILocation(line: 26, column: 16, scope: !1309, inlinedAt: !1327, atomGroup: 11, atomRank: 1)
!1359 = !DILocation(line: 27, column: 22, scope: !1360, inlinedAt: !1327)
!1360 = distinct !DILexicalBlock(scope: !1309, file: !226, line: 27, column: 8)
!1361 = !DILocation(line: 27, column: 26, scope: !1360, inlinedAt: !1327, atomGroup: 12, atomRank: 2)
!1362 = !DILocation(line: 27, column: 26, scope: !1360, inlinedAt: !1327, atomGroup: 12, atomRank: 1)
!1363 = !DILocation(line: 28, column: 43, scope: !1309, inlinedAt: !1327, atomGroup: 14, atomRank: 2)
!1364 = !DILocation(line: 29, column: 26, scope: !1309, inlinedAt: !1327, atomGroup: 16, atomRank: 2)
!1365 = !DILocation(line: 29, column: 15, scope: !1309, inlinedAt: !1327, atomGroup: 16, atomRank: 1)
!1366 = !DILocation(line: 30, column: 5, scope: !1309, inlinedAt: !1327, atomGroup: 155, atomRank: 1)
!1367 = !DILocation(line: 31, column: 69, scope: !1368, inlinedAt: !1327)
!1368 = distinct !DILexicalBlock(scope: !1369, file: !226, line: 30, column: 69)
!1369 = distinct !DILexicalBlock(scope: !1309, file: !226, line: 30, column: 5)
!1370 = !DILocation(line: 31, column: 83, scope: !1368, inlinedAt: !1327)
!1371 = !DILocation(line: 31, column: 84, scope: !1368, inlinedAt: !1327, atomGroup: 20, atomRank: 2)
!1372 = !DILocation(line: 31, column: 61, scope: !1368, inlinedAt: !1327)
!1373 = !DILocation(line: 31, column: 9, scope: !1368, inlinedAt: !1327)
!1374 = !DILocation(line: 31, column: 68, scope: !1368, inlinedAt: !1327, atomGroup: 20, atomRank: 1)
!1375 = !DILocation(line: 31, column: 84, scope: !1368, inlinedAt: !1327, atomGroup: 250, atomRank: 2)
!1376 = !DILocation(line: 31, column: 68, scope: !1368, inlinedAt: !1327, atomGroup: 250, atomRank: 1)
!1377 = !DILocation(line: 31, column: 84, scope: !1368, inlinedAt: !1327, atomGroup: 254, atomRank: 2)
!1378 = !DILocation(line: 31, column: 68, scope: !1368, inlinedAt: !1327, atomGroup: 254, atomRank: 1)
!1379 = !DILocation(line: 30, column: 66, scope: !1369, inlinedAt: !1327, atomGroup: 255, atomRank: 2)
!1380 = !DILocation(line: 30, column: 23, scope: !1369, inlinedAt: !1327, atomGroup: 256, atomRank: 1)
!1381 = !DILocation(line: 30, column: 5, scope: !1309, inlinedAt: !1327, atomGroup: 257, atomRank: 1)
!1382 = distinct !{!1382, !1383, !1384}
!1383 = !DILocation(line: 30, column: 5, scope: !1309, inlinedAt: !1327)
!1384 = !DILocation(line: 32, column: 5, scope: !1309, inlinedAt: !1327)
!1385 = !DILocation(line: 34, column: 62, scope: !1322, inlinedAt: !1327, atomGroup: 26, atomRank: 3)
!1386 = !DILocation(line: 34, column: 51, scope: !1322, inlinedAt: !1327, atomGroup: 26, atomRank: 2)
!1387 = !DILocation(line: 0, scope: !1322, inlinedAt: !1327)
!1388 = !DILocation(line: 35, column: 74, scope: !1322, inlinedAt: !1327)
!1389 = !DILocation(line: 35, column: 70, scope: !1322, inlinedAt: !1327, atomGroup: 27, atomRank: 2)
!1390 = !DILocation(line: 36, column: 15, scope: !1391, inlinedAt: !1327)
!1391 = distinct !DILexicalBlock(scope: !1322, file: !226, line: 36, column: 12)
!1392 = !DILocation(line: 36, column: 12, scope: !1391, inlinedAt: !1327, atomGroup: 28, atomRank: 2)
!1393 = !DILocation(line: 36, column: 12, scope: !1391, inlinedAt: !1327, atomGroup: 28, atomRank: 1)
!1394 = !DILocation(line: 36, column: 31, scope: !1391, inlinedAt: !1327)
!1395 = !DILocation(line: 36, column: 48, scope: !1391, inlinedAt: !1327)
!1396 = !DILocation(line: 36, column: 36, scope: !1391, inlinedAt: !1327, atomGroup: 29, atomRank: 2)
!1397 = !DILocation(line: 36, column: 23, scope: !1391, inlinedAt: !1327)
!1398 = !DILocation(line: 36, column: 27, scope: !1391, inlinedAt: !1327, atomGroup: 29, atomRank: 1)
!1399 = !DILocation(line: 37, column: 17, scope: !1322, inlinedAt: !1327)
!1400 = !DILocation(line: 37, column: 27, scope: !1322, inlinedAt: !1327)
!1401 = !DILocation(line: 37, column: 23, scope: !1322, inlinedAt: !1327)
!1402 = !DILocation(line: 37, column: 18, scope: !1322, inlinedAt: !1327, atomGroup: 30, atomRank: 2)
!1403 = !DILocation(line: 37, column: 13, scope: !1322, inlinedAt: !1327, atomGroup: 30, atomRank: 1)
!1404 = !DILocation(line: 38, column: 17, scope: !1322, inlinedAt: !1327)
!1405 = !DILocation(line: 38, column: 33, scope: !1322, inlinedAt: !1327)
!1406 = !DILocation(line: 38, column: 18, scope: !1322, inlinedAt: !1327)
!1407 = !DILocation(line: 38, column: 63, scope: !1322, inlinedAt: !1327)
!1408 = !DILocation(line: 38, column: 59, scope: !1322, inlinedAt: !1327)
!1409 = !DILocation(line: 38, column: 47, scope: !1322, inlinedAt: !1327, atomGroup: 31, atomRank: 2)
!1410 = !DILocation(line: 38, column: 9, scope: !1322, inlinedAt: !1327)
!1411 = !DILocation(line: 38, column: 13, scope: !1322, inlinedAt: !1327, atomGroup: 31, atomRank: 1)
!1412 = !DILocation(line: 33, column: 68, scope: !1323, inlinedAt: !1327, atomGroup: 32, atomRank: 2)
!1413 = !DILocation(line: 33, column: 23, scope: !1323, inlinedAt: !1327, atomGroup: 24, atomRank: 1)
!1414 = !DILocation(line: 33, column: 5, scope: !1309, inlinedAt: !1327, atomGroup: 25, atomRank: 1)
!1415 = distinct !{!1415, !1416, !1417}
!1416 = !DILocation(line: 33, column: 5, scope: !1309, inlinedAt: !1327)
!1417 = !DILocation(line: 39, column: 5, scope: !1309, inlinedAt: !1327)
!1418 = !DILocation(line: 97, column: 5, scope: !1249, inlinedAt: !1257)
!1419 = !DILocation(line: 98, column: 8, scope: !1420, inlinedAt: !1257)
!1420 = distinct !DILexicalBlock(scope: !1249, file: !226, line: 98, column: 8)
!1421 = !DILocation(line: 98, column: 17, scope: !1420, inlinedAt: !1257, atomGroup: 21, atomRank: 2)
!1422 = !DILocation(line: 98, column: 17, scope: !1420, inlinedAt: !1257, atomGroup: 21, atomRank: 1)
!1423 = !DILocation(line: 98, column: 29, scope: !1420, inlinedAt: !1257, atomGroup: 22, atomRank: 2)
!1424 = !DILocation(line: 98, column: 29, scope: !1420, inlinedAt: !1257, atomGroup: 22, atomRank: 1)
!1425 = !DILocation(line: 98, column: 20, scope: !1420, inlinedAt: !1257)
!1426 = !DILocation(line: 99, column: 1, scope: !1249, inlinedAt: !1257)
!1427 = !DILocation(line: 433, column: 8, scope: !1132)
!1428 = !DILocation(line: 433, column: 8, scope: !1132, atomGroup: 5, atomRank: 2)
!1429 = !DILocation(line: 433, column: 23, scope: !1132, atomGroup: 5, atomRank: 1)
!1430 = !DILocation(line: 433, column: 45, scope: !1132)
!1431 = !DILocation(line: 433, column: 55, scope: !1132)
!1432 = !DILocation(line: 433, column: 45, scope: !1132, atomGroup: 7, atomRank: 2)
!1433 = !DILocation(line: 433, column: 58, scope: !1132, atomGroup: 7, atomRank: 1)
!1434 = !DILocation(line: 433, column: 70, scope: !1132)
!1435 = !DILocation(line: 433, column: 60, scope: !1132, atomGroup: 8, atomRank: 2)
!1436 = !DILocation(line: 433, column: 58, scope: !1132, atomGroup: 8, atomRank: 1)
!1437 = !DILocation(line: 437, column: 59, scope: !1131)
!1438 = !DILocation(line: 437, column: 33, scope: !1131, atomGroup: 9, atomRank: 3)
!1439 = !DILocation(line: 437, column: 33, scope: !1131, atomGroup: 9, atomRank: 2)
!1440 = !DILocation(line: 0, scope: !1131)
!1441 = !DILocation(line: 437, column: 116, scope: !1131, atomGroup: 10, atomRank: 2)
!1442 = !DILocation(line: 437, column: 136, scope: !1131, atomGroup: 11, atomRank: 2)
!1443 = !DILocation(line: 438, column: 34, scope: !1131, atomGroup: 12, atomRank: 3)
!1444 = !DILocation(line: 438, column: 34, scope: !1131, atomGroup: 12, atomRank: 2)
!1445 = !DILocation(line: 438, column: 79, scope: !1131, atomGroup: 13, atomRank: 3)
!1446 = !DILocation(line: 438, column: 79, scope: !1131, atomGroup: 13, atomRank: 2)
!1447 = !DILocation(line: 439, column: 12, scope: !1145, atomGroup: 14, atomRank: 2)
!1448 = !DILocation(line: 439, column: 16, scope: !1145, atomGroup: 14, atomRank: 1)
!1449 = !DILocation(line: 441, column: 47, scope: !1147)
!1450 = !DILocation(line: 441, column: 47, scope: !1147, atomGroup: 17, atomRank: 2)
!1451 = !DILocation(line: 0, scope: !1147)
!1452 = !DILocation(line: 441, column: 78, scope: !1147)
!1453 = !DILocation(line: 441, column: 78, scope: !1147, atomGroup: 18, atomRank: 2)
!1454 = !DILocation(line: 441, column: 148, scope: !1147)
!1455 = !DILocation(line: 441, column: 109, scope: !1147, atomGroup: 19, atomRank: 2)
!1456 = !DILocation(line: 441, column: 213, scope: !1147)
!1457 = !DILocation(line: 441, column: 220, scope: !1147)
!1458 = !DILocation(line: 441, column: 219, scope: !1147)
!1459 = !DILocation(line: 441, column: 181, scope: !1147, atomGroup: 20, atomRank: 2)
!1460 = !DILocalVariable(name: "left", arg: 1, scope: !1461, file: !1194, line: 39, type: !47)
!1461 = distinct !DISubprogram(name: "MPF_GroundLift", scope: !1194, file: !1194, line: 39, type: !1462, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1464, keyInstructions: true)
!1462 = !DISubroutineType(types: !1463)
!1463 = !{!47, !47, !47, !47, !47}
!1464 = !{!1460, !1465, !1466, !1467, !1468, !1469}
!1465 = !DILocalVariable(name: "right", arg: 2, scope: !1461, file: !1194, line: 39, type: !47)
!1466 = !DILocalVariable(name: "top", arg: 3, scope: !1461, file: !1194, line: 39, type: !47)
!1467 = !DILocalVariable(name: "bottom", arg: 4, scope: !1461, file: !1194, line: 39, type: !47)
!1468 = !DILocalVariable(name: "h", scope: !1461, file: !1194, line: 40, type: !47)
!1469 = !DILocalVariable(name: "foot", scope: !1461, file: !1194, line: 40, type: !47)
!1470 = !DILocation(line: 0, scope: !1461, inlinedAt: !1471)
!1471 = distinct !DILocation(line: 441, column: 230, scope: !1147)
!1472 = !DILocation(line: 40, column: 30, scope: !1461, inlinedAt: !1471, atomGroup: 3, atomRank: 2)
!1473 = !DILocation(line: 40, column: 26, scope: !1461, inlinedAt: !1471, atomGroup: 3, atomRank: 1)
!1474 = !DILocation(line: 41, column: 8, scope: !1475, inlinedAt: !1471, atomGroup: 4, atomRank: 2)
!1475 = distinct !DILexicalBlock(scope: !1461, file: !1194, line: 41, column: 5)
!1476 = !DILocation(line: 41, column: 22, scope: !1475, inlinedAt: !1471, atomGroup: 4, atomRank: 1)
!1477 = !DILocation(line: 42, column: 18, scope: !1478, inlinedAt: !1471)
!1478 = distinct !DILexicalBlock(scope: !1461, file: !1194, line: 42, column: 5)
!1479 = !DILocation(line: 42, column: 16, scope: !1478, inlinedAt: !1471)
!1480 = !DILocation(line: 42, column: 11, scope: !1478, inlinedAt: !1471, atomGroup: 11, atomRank: 2)
!1481 = !DILocation(line: 42, column: 32, scope: !1478, inlinedAt: !1471, atomGroup: 11, atomRank: 1)
!1482 = !DILocation(line: 42, column: 46, scope: !1478, inlinedAt: !1471)
!1483 = !DILocation(line: 42, column: 38, scope: !1478, inlinedAt: !1471, atomGroup: 12, atomRank: 2)
!1484 = !DILocation(line: 42, column: 63, scope: !1478, inlinedAt: !1471, atomGroup: 12, atomRank: 1)
!1485 = !DILocation(line: 0, scope: !1144)
!1486 = !DILocation(line: 442, column: 16, scope: !1153)
!1487 = !DILocation(line: 442, column: 32, scope: !1153, atomGroup: 21, atomRank: 2)
!1488 = !DILocation(line: 442, column: 37, scope: !1153, atomGroup: 21, atomRank: 1)
!1489 = !DILocation(line: 442, column: 87, scope: !1152)
!1490 = !DILocation(line: 442, column: 94, scope: !1152)
!1491 = !DILocation(line: 442, column: 93, scope: !1152)
!1492 = !DILocation(line: 442, column: 55, scope: !1152, atomGroup: 23, atomRank: 2)
!1493 = !DILocation(line: 0, scope: !1152)
!1494 = !DILocation(line: 442, column: 138, scope: !1152)
!1495 = !DILocation(line: 442, column: 145, scope: !1152)
!1496 = !DILocation(line: 442, column: 144, scope: !1152)
!1497 = !DILocation(line: 442, column: 105, scope: !1152, atomGroup: 24, atomRank: 2)
!1498 = !DILocation(line: 442, column: 164, scope: !1152, atomGroup: 26, atomRank: 2)
!1499 = !DILocation(line: 442, column: 162, scope: !1152, atomGroup: 26, atomRank: 1)
!1500 = !DILocation(line: 442, column: 181, scope: !1501, atomGroup: 27, atomRank: 2)
!1501 = distinct !DILexicalBlock(scope: !1152, file: !6, line: 442, column: 177)
!1502 = !DILocation(line: 442, column: 198, scope: !1501, atomGroup: 27, atomRank: 1)
!1503 = !DILocation(line: 442, column: 236, scope: !1152)
!1504 = !DILocation(line: 443, column: 20, scope: !1158, atomGroup: 30, atomRank: 2)
!1505 = !DILocation(line: 443, column: 20, scope: !1158, atomGroup: 30, atomRank: 1)
!1506 = !DILocation(line: 444, column: 17, scope: !1157)
!1507 = !DILocation(line: 444, column: 29, scope: !1157)
!1508 = !DILocation(line: 444, column: 64, scope: !1157)
!1509 = !DILocation(line: 444, column: 64, scope: !1157, atomGroup: 31, atomRank: 2)
!1510 = !DILocation(line: 444, column: 64, scope: !1157, atomGroup: 31, atomRank: 1)
!1511 = !DILocation(line: 445, column: 17, scope: !1157)
!1512 = !DILocation(line: 445, column: 38, scope: !1157)
!1513 = !DILocation(line: 445, column: 94, scope: !1157)
!1514 = !DILocation(line: 445, column: 91, scope: !1157)
!1515 = !DILocation(line: 445, column: 67, scope: !1157)
!1516 = !DILocation(line: 446, column: 17, scope: !1157)
!1517 = !DILocation(line: 446, column: 71, scope: !1157)
!1518 = !DILocation(line: 446, column: 80, scope: !1157)
!1519 = !DILocation(line: 446, column: 81, scope: !1157)
!1520 = !DILocation(line: 446, column: 94, scope: !1157)
!1521 = !DILocation(line: 446, column: 45, scope: !1157)
!1522 = !DILocation(line: 446, column: 97, scope: !1157)
!1523 = !DILocation(line: 447, column: 39, scope: !1157)
!1524 = !DILocation(line: 447, column: 66, scope: !1157)
!1525 = !DILocation(line: 447, column: 56, scope: !1157)
!1526 = !DILocation(line: 447, column: 17, scope: !1157)
!1527 = !DILocation(line: 448, column: 13, scope: !1158)
!1528 = !DILocation(line: 448, column: 13, scope: !1157)
!1529 = !DILocation(line: 450, column: 12, scope: !1161)
!1530 = !DILocation(line: 450, column: 12, scope: !1161, atomGroup: 32, atomRank: 2)
!1531 = !DILocation(line: 450, column: 12, scope: !1161, atomGroup: 32, atomRank: 1)
!1532 = !DILocation(line: 453, column: 13, scope: !1160)
!1533 = !DILocation(line: 455, column: 13, scope: !1160)
!1534 = !DILocation(line: 455, column: 18, scope: !1160, atomGroup: 33, atomRank: 1)
!1535 = distinct !DIAssignID()
!1536 = !DILocation(line: 455, column: 38, scope: !1160)
!1537 = !DILocation(line: 456, column: 13, scope: !1160)
!1538 = !DILocation(line: 457, column: 20, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1160, file: !6, line: 457, column: 16)
!1540 = !DILocation(line: 457, column: 21, scope: !1539, atomGroup: 34, atomRank: 2)
!1541 = !DILocation(line: 457, column: 26, scope: !1539, atomGroup: 34, atomRank: 1)
!1542 = !DILocation(line: 458, column: 17, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1539, file: !6, line: 457, column: 40)
!1544 = !DILocation(line: 458, column: 52, scope: !1543)
!1545 = !DILocation(line: 458, column: 52, scope: !1543, atomGroup: 36, atomRank: 2)
!1546 = !DILocation(line: 458, column: 52, scope: !1543, atomGroup: 36, atomRank: 1)
!1547 = !DILocation(line: 459, column: 17, scope: !1543)
!1548 = !DILocation(line: 459, column: 38, scope: !1543)
!1549 = !DILocation(line: 459, column: 94, scope: !1543)
!1550 = !DILocation(line: 459, column: 91, scope: !1543)
!1551 = !DILocation(line: 459, column: 67, scope: !1543)
!1552 = !DILocation(line: 460, column: 39, scope: !1543)
!1553 = !DILocation(line: 460, column: 66, scope: !1543)
!1554 = !DILocation(line: 460, column: 67, scope: !1543)
!1555 = !DILocation(line: 460, column: 56, scope: !1543)
!1556 = !DILocation(line: 460, column: 17, scope: !1543)
!1557 = !DILocation(line: 461, column: 13, scope: !1543)
!1558 = !DILocation(line: 462, column: 9, scope: !1161)
!1559 = !DILocation(line: 462, column: 9, scope: !1160)
!1560 = !DILocation(line: 0, scope: !1170)
!1561 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 40, atomRank: 2)
!1562 = distinct !DILexicalBlock(scope: !1170, file: !6, line: 464, column: 16)
!1563 = !DILocation(line: 464, column: 44, scope: !1562)
!1564 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 200, atomRank: 2)
!1565 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 204, atomRank: 2)
!1566 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 208, atomRank: 2)
!1567 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 212, atomRank: 2)
!1568 = !DILocation(line: 464, column: 44, scope: !1562, atomGroup: 216, atomRank: 2)
!1569 = !DILocation(line: 465, column: 12, scope: !1173)
!1570 = !DILocation(line: 465, column: 33, scope: !1173, atomGroup: 43, atomRank: 1)
!1571 = !DILocation(line: 465, column: 80, scope: !1173, atomGroup: 45, atomRank: 1)
!1572 = !DILocation(line: 466, column: 38, scope: !1172, atomGroup: 47, atomRank: 3)
!1573 = !DILocation(line: 466, column: 38, scope: !1172, atomGroup: 47, atomRank: 2)
!1574 = !DILocation(line: 0, scope: !1172)
!1575 = !DILocation(line: 467, column: 16, scope: !1225, atomGroup: 48, atomRank: 2)
!1576 = !DILocation(line: 467, column: 20, scope: !1225, atomGroup: 48, atomRank: 1)
!1577 = !DILocation(line: 467, column: 59, scope: !1225)
!1578 = !DILocation(line: 467, column: 94, scope: !1225)
!1579 = !DILocation(line: 467, column: 129, scope: !1225)
!1580 = !DILocation(line: 26, column: 17, scope: !1212, inlinedAt: !1224, atomGroup: 2, atomRank: 2)
!1581 = !DILocation(line: 26, column: 13, scope: !1212, inlinedAt: !1224, atomGroup: 2, atomRank: 1)
!1582 = !DILocation(line: 26, column: 41, scope: !1212, inlinedAt: !1224, atomGroup: 3, atomRank: 2)
!1583 = !DILocation(line: 27, column: 8, scope: !1584, inlinedAt: !1224, atomGroup: 4, atomRank: 2)
!1584 = distinct !DILexicalBlock(scope: !1212, file: !1194, line: 27, column: 5)
!1585 = !DILocation(line: 27, column: 22, scope: !1584, inlinedAt: !1224, atomGroup: 4, atomRank: 1)
!1586 = !DILocation(line: 28, column: 12, scope: !1212, inlinedAt: !1224)
!1587 = !DILocation(line: 28, column: 10, scope: !1212, inlinedAt: !1224, atomGroup: 9, atomRank: 2)
!1588 = !DILocation(line: 28, column: 40, scope: !1212, inlinedAt: !1224)
!1589 = !DILocation(line: 28, column: 38, scope: !1212, inlinedAt: !1224, atomGroup: 10, atomRank: 2)
!1590 = !DILocation(line: 29, column: 11, scope: !1591, inlinedAt: !1224, atomGroup: 11, atomRank: 2)
!1591 = distinct !DILexicalBlock(scope: !1212, file: !1194, line: 29, column: 5)
!1592 = !DILocation(line: 29, column: 11, scope: !1591, inlinedAt: !1224, atomGroup: 11, atomRank: 1)
!1593 = !DILocation(line: 29, column: 36, scope: !1594, inlinedAt: !1224, atomGroup: 13, atomRank: 2)
!1594 = distinct !DILexicalBlock(scope: !1212, file: !1194, line: 29, column: 30)
!1595 = !DILocation(line: 29, column: 36, scope: !1594, inlinedAt: !1224, atomGroup: 13, atomRank: 1)
!1596 = !DILocation(line: 29, column: 44, scope: !1594, inlinedAt: !1224)
!1597 = !DILocation(line: 16, column: 46, scope: !1598, inlinedAt: !1210, atomGroup: 4, atomRank: 2)
!1598 = distinct !DILexicalBlock(scope: !1599, file: !1194, line: 16, column: 39)
!1599 = distinct !DILexicalBlock(scope: !1193, file: !1194, line: 16, column: 20)
!1600 = !DILocation(line: 16, column: 54, scope: !1598, inlinedAt: !1210, atomGroup: 4, atomRank: 1)
!1601 = !DILocation(line: 16, column: 61, scope: !1598, inlinedAt: !1210, atomGroup: 187, atomRank: 2)
!1602 = !DILocation(line: 16, column: 68, scope: !1598, inlinedAt: !1210, atomGroup: 187, atomRank: 1)
!1603 = !DILocation(line: 16, column: 61, scope: !1598, inlinedAt: !1210, atomGroup: 192, atomRank: 2)
!1604 = !DILocation(line: 16, column: 68, scope: !1598, inlinedAt: !1210, atomGroup: 192, atomRank: 1)
!1605 = !DILocation(line: 17, column: 9, scope: !1193, inlinedAt: !1210, atomGroup: 10, atomRank: 2)
!1606 = !DILocation(line: 17, column: 48, scope: !1607, inlinedAt: !1210, atomGroup: 13, atomRank: 2)
!1607 = distinct !DILexicalBlock(scope: !1193, file: !1194, line: 17, column: 47)
!1608 = !DILocation(line: 17, column: 50, scope: !1607, inlinedAt: !1210, atomGroup: 13, atomRank: 1)
!1609 = !DILocation(line: 16, column: 61, scope: !1598, inlinedAt: !1210, atomGroup: 5, atomRank: 2)
!1610 = !DILocation(line: 16, column: 68, scope: !1598, inlinedAt: !1210, atomGroup: 5, atomRank: 1)
!1611 = !DILocation(line: 17, column: 37, scope: !1193, inlinedAt: !1210, atomGroup: 12, atomRank: 2)
!1612 = !DILocation(line: 17, column: 23, scope: !1193, inlinedAt: !1210, atomGroup: 11, atomRank: 2)
!1613 = !DILocation(line: 18, column: 11, scope: !1614, inlinedAt: !1210, atomGroup: 16, atomRank: 2)
!1614 = distinct !DILexicalBlock(scope: !1193, file: !1194, line: 18, column: 5)
!1615 = !DILocation(line: 18, column: 25, scope: !1614, inlinedAt: !1210, atomGroup: 16, atomRank: 1)
!1616 = !DILocation(line: 19, column: 9, scope: !1193, inlinedAt: !1210)
!1617 = !DILocation(line: 19, column: 3, scope: !1193, inlinedAt: !1210, atomGroup: 19, atomRank: 2)
!1618 = !DILocation(line: 19, column: 32, scope: !1193, inlinedAt: !1210, atomGroup: 21, atomRank: 2)
!1619 = !DILocation(line: 19, column: 31, scope: !1193, inlinedAt: !1210, atomGroup: 21, atomRank: 1)
!1620 = !DILocation(line: 19, column: 39, scope: !1193, inlinedAt: !1210)
!1621 = !DILocation(line: 19, column: 55, scope: !1193, inlinedAt: !1210)
!1622 = !DILocation(line: 19, column: 53, scope: !1193, inlinedAt: !1210, atomGroup: 20, atomRank: 2)
!1623 = !DILocation(line: 20, column: 16, scope: !1193, inlinedAt: !1210)
!1624 = !DILocation(line: 20, column: 23, scope: !1193, inlinedAt: !1210)
!1625 = !DILocation(line: 20, column: 39, scope: !1193, inlinedAt: !1210)
!1626 = !DILocation(line: 20, column: 37, scope: !1193, inlinedAt: !1210, atomGroup: 22, atomRank: 2)
!1627 = !DILocation(line: 20, column: 66, scope: !1193, inlinedAt: !1210, atomGroup: 24, atomRank: 2)
!1628 = !DILocation(line: 20, column: 68, scope: !1193, inlinedAt: !1210, atomGroup: 24, atomRank: 1)
!1629 = !DILocation(line: 469, column: 12, scope: !1178, atomGroup: 51, atomRank: 2)
!1630 = !DILocation(line: 469, column: 12, scope: !1178, atomGroup: 51, atomRank: 1)
!1631 = !DILocation(line: 470, column: 16, scope: !1176)
!1632 = !DILocation(line: 470, column: 37, scope: !1176, atomGroup: 52, atomRank: 1)
!1633 = !DILocation(line: 474, column: 33, scope: !1177)
!1634 = !DILocation(line: 470, column: 73, scope: !1175)
!1635 = !DILocation(line: 470, column: 80, scope: !1175)
!1636 = !DILocation(line: 470, column: 79, scope: !1175, atomGroup: 54, atomRank: 2)
!1637 = !DILocation(line: 0, scope: !1175)
!1638 = !DILocation(line: 470, column: 94, scope: !1175)
!1639 = !DILocation(line: 470, column: 100, scope: !1175)
!1640 = !DILocation(line: 470, column: 108, scope: !1175, atomGroup: 55, atomRank: 2)
!1641 = !DILocation(line: 470, column: 140, scope: !1175, atomGroup: 57, atomRank: 2)
!1642 = !DILocation(line: 470, column: 136, scope: !1175, atomGroup: 57, atomRank: 1)
!1643 = !DILocation(line: 470, column: 158, scope: !1175)
!1644 = !DILocation(line: 470, column: 174, scope: !1175)
!1645 = !DILocation(line: 470, column: 181, scope: !1175)
!1646 = !DILocation(line: 470, column: 180, scope: !1175)
!1647 = !DILocation(line: 470, column: 188, scope: !1175)
!1648 = !DILocation(line: 470, column: 172, scope: !1175, atomGroup: 56, atomRank: 2)
!1649 = !DILocation(line: 473, column: 32, scope: !1182, atomGroup: 58, atomRank: 2)
!1650 = !DILocation(line: 473, column: 37, scope: !1182, atomGroup: 58, atomRank: 1)
!1651 = !DILocation(line: 473, column: 65, scope: !1181, atomGroup: 60, atomRank: 2)
!1652 = !DILocation(line: 0, scope: !1181)
!1653 = !DILocation(line: 473, column: 71, scope: !1181)
!1654 = !DILocation(line: 473, column: 105, scope: !1181)
!1655 = !DILocation(line: 473, column: 105, scope: !1181, atomGroup: 61, atomRank: 2)
!1656 = !DILocation(line: 473, column: 105, scope: !1181, atomGroup: 61, atomRank: 1)
!1657 = !DILocation(line: 473, column: 114, scope: !1181)
!1658 = !DILocation(line: 473, column: 148, scope: !1181)
!1659 = !DILocation(line: 473, column: 148, scope: !1181, atomGroup: 62, atomRank: 2)
!1660 = !DILocation(line: 473, column: 148, scope: !1181, atomGroup: 62, atomRank: 1)
!1661 = !DILocation(line: 473, column: 157, scope: !1181)
!1662 = !DILocation(line: 473, column: 178, scope: !1181)
!1663 = !DILocation(line: 473, column: 234, scope: !1181)
!1664 = !DILocation(line: 473, column: 231, scope: !1181)
!1665 = !DILocation(line: 473, column: 207, scope: !1181)
!1666 = !DILocation(line: 473, column: 254, scope: !1181)
!1667 = !DILocation(line: 473, column: 261, scope: !1181)
!1668 = !DILocation(line: 473, column: 260, scope: !1181)
!1669 = !DILocation(line: 473, column: 268, scope: !1181)
!1670 = !DILocation(line: 473, column: 290, scope: !1181)
!1671 = !DILocation(line: 473, column: 298, scope: !1181)
!1672 = !DILocation(line: 473, column: 282, scope: !1181, atomGroup: 64, atomRank: 2)
!1673 = !DILocation(line: 473, column: 313, scope: !1181)
!1674 = !DILocation(line: 0, scope: !1177)
!1675 = !DILocation(line: 474, column: 40, scope: !1177)
!1676 = !DILocation(line: 474, column: 39, scope: !1177)
!1677 = !DILocation(line: 474, column: 47, scope: !1177)
!1678 = !DILocation(line: 474, column: 66, scope: !1177)
!1679 = !DILocation(line: 474, column: 80, scope: !1177)
!1680 = !DILocation(line: 474, column: 87, scope: !1177)
!1681 = !DILocation(line: 474, column: 102, scope: !1177)
!1682 = !DILocation(line: 474, column: 86, scope: !1177)
!1683 = !DILocation(line: 474, column: 85, scope: !1177)
!1684 = !DILocation(line: 474, column: 61, scope: !1177)
!1685 = !DILocation(line: 474, column: 116, scope: !1177)
!1686 = !DILocation(line: 474, column: 123, scope: !1177)
!1687 = !DILocation(line: 474, column: 122, scope: !1177)
!1688 = !DILocation(line: 474, column: 130, scope: !1177)
!1689 = !DILocation(line: 474, column: 13, scope: !1177)
!1690 = !DILocation(line: 475, column: 13, scope: !1177)
!1691 = !DILocation(line: 475, column: 36, scope: !1177)
!1692 = !DILocation(line: 475, column: 69, scope: !1177)
!1693 = !DILocation(line: 476, column: 35, scope: !1177)
!1694 = !DILocation(line: 476, column: 62, scope: !1177)
!1695 = !DILocation(line: 476, column: 52, scope: !1177)
!1696 = !DILocation(line: 476, column: 13, scope: !1177)
!1697 = !DILocation(line: 477, column: 9, scope: !1177)
!1698 = !DILocation(line: 477, column: 15, scope: !1178)
!1699 = !DILocation(line: 477, column: 15, scope: !1178, atomGroup: 66, atomRank: 2)
!1700 = !DILocation(line: 0, scope: !1178)
!1701 = !DILocation(line: 478, column: 5, scope: !1131)
!1702 = !DILocation(line: 480, column: 5, scope: !1090)
!1703 = !DILocation(line: 533, column: 12, scope: !1704, inlinedAt: !1705)
!1704 = distinct !DISubprogram(name: "ChrView_IsVisible", scope: !6, file: !6, line: 532, type: !490, scopeLine: 532, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1705 = distinct !DILocation(line: 481, column: 9, scope: !1187)
!1706 = !DILocation(line: 533, column: 22, scope: !1704, inlinedAt: !1705)
!1707 = !DILocation(line: 533, column: 22, scope: !1704, inlinedAt: !1705, atomGroup: 1, atomRank: 2)
!1708 = !DILocation(line: 481, column: 9, scope: !1187, atomGroup: 67, atomRank: 2)
!1709 = !DILocation(line: 481, column: 9, scope: !1187, atomGroup: 67, atomRank: 1)
!1710 = !DILocation(line: 482, column: 9, scope: !1186)
!1711 = !DILocation(line: 483, column: 9, scope: !1186)
!1712 = !DILocation(line: 484, column: 9, scope: !1186)
!1713 = !DILocation(line: 486, column: 8, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1186, file: !6, line: 486, column: 8)
!1715 = !DILocation(line: 486, column: 25, scope: !1714, atomGroup: 68, atomRank: 2)
!1716 = !DILocation(line: 486, column: 25, scope: !1714, atomGroup: 68, atomRank: 1)
!1717 = !DILocation(line: 488, column: 5, scope: !1714)
!1718 = !DILocation(line: 489, column: 16, scope: !1186, atomGroup: 69, atomRank: 2)
!1719 = !DILocation(line: 0, scope: !1090)
!1720 = !DILocation(line: 490, column: 9, scope: !1186)
!1721 = !DILocation(line: 491, column: 9, scope: !1186)
!1722 = !DILocation(line: 492, column: 23, scope: !1186)
!1723 = !DILocation(line: 492, column: 9, scope: !1186)
!1724 = !DILocation(line: 493, column: 14, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1186, file: !6, line: 493, column: 13)
!1726 = !DILocation(line: 493, column: 13, scope: !1725, atomGroup: 70, atomRank: 1)
!1727 = !DILocation(line: 493, column: 31, scope: !1725)
!1728 = !DILocation(line: 494, column: 9, scope: !1186)
!1729 = !DILocation(line: 495, column: 9, scope: !1186)
!1730 = !DILocation(line: 496, column: 9, scope: !1186)
!1731 = !DILocation(line: 497, column: 14, scope: !1732)
!1732 = distinct !DILexicalBlock(scope: !1186, file: !6, line: 497, column: 13)
!1733 = !DILocation(line: 497, column: 13, scope: !1732, atomGroup: 71, atomRank: 1)
!1734 = !DILocation(line: 497, column: 31, scope: !1732)
!1735 = !DILocation(line: 498, column: 9, scope: !1186)
!1736 = !DILocation(line: 499, column: 9, scope: !1186)
!1737 = !DILocation(line: 500, column: 9, scope: !1186)
!1738 = !DILocation(line: 501, column: 13, scope: !1185)
!1739 = !DILocation(line: 501, column: 13, scope: !1185, atomGroup: 72, atomRank: 1)
!1740 = !DILocation(line: 504, column: 13, scope: !1184)
!1741 = !DILocation(line: 504, column: 40, scope: !1184, atomGroup: 73, atomRank: 1)
!1742 = distinct !DIAssignID()
!1743 = !DILocation(line: 504, column: 96, scope: !1184, atomGroup: 74, atomRank: 1)
!1744 = distinct !DIAssignID()
!1745 = !DILocation(line: 505, column: 13, scope: !1184)
!1746 = !DILocation(line: 505, column: 44, scope: !1184)
!1747 = !DILocation(line: 506, column: 13, scope: !1184)
!1748 = !DILocation(line: 506, column: 38, scope: !1184)
!1749 = !DILocation(line: 507, column: 13, scope: !1184)
!1750 = !DILocation(line: 508, column: 13, scope: !1184)
!1751 = !DILocation(line: 508, column: 44, scope: !1184)
!1752 = !DILocation(line: 509, column: 9, scope: !1185)
!1753 = !DILocation(line: 509, column: 9, scope: !1184)
!1754 = !DILocation(line: 509, column: 16, scope: !1185)
!1755 = !DILocation(line: 510, column: 9, scope: !1186)
!1756 = !DILocation(line: 511, column: 9, scope: !1186)
!1757 = !DILocation(line: 512, column: 9, scope: !1186)
!1758 = !DILocation(line: 513, column: 9, scope: !1186)
!1759 = !DILocation(line: 514, column: 9, scope: !1186)
!1760 = !DILocation(line: 516, column: 13, scope: !1761)
!1761 = distinct !DILexicalBlock(scope: !1186, file: !6, line: 516, column: 13)
!1762 = !DILocation(line: 516, column: 31, scope: !1761, atomGroup: 75, atomRank: 2)
!1763 = !DILocation(line: 516, column: 31, scope: !1761, atomGroup: 75, atomRank: 1)
!1764 = !DILocation(line: 517, column: 13, scope: !1765)
!1765 = distinct !DILexicalBlock(scope: !1761, file: !6, line: 516, column: 37)
!1766 = !DILocation(line: 518, column: 9, scope: !1765)
!1767 = !DILocation(line: 521, column: 13, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1761, file: !6, line: 520, column: 9)
!1769 = !DILocation(line: 523, column: 9, scope: !1186)
!1770 = !DILocation(line: 524, column: 9, scope: !1186)
!1771 = !DILocation(line: 525, column: 9, scope: !1186)
!1772 = !DILocation(line: 526, column: 9, scope: !1186)
!1773 = !DILocation(line: 527, column: 9, scope: !1186)
!1774 = !DILocation(line: 528, column: 5, scope: !1186)
!1775 = !DILocation(line: 529, column: 1, scope: !1090, atomGroup: 76, atomRank: 1)
!1776 = !DISubprogram(name: "OrbitCam_Update", scope: !591, file: !591, line: 42, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1777 = !DISubprogram(name: "Dbg_ProfMark", scope: !6, file: !6, line: 94, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1778 = !DISubprogram(name: "BtlObj_UpdateAll", scope: !6, file: !6, line: 71, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1779 = !DISubprogram(name: "ChrView_Node", linkageName: "BtlObj_GetNode", scope: !6, file: !6, line: 435, type: !1780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1780 = !DISubroutineType(types: !1781)
!1781 = !{!792, !792, !32}
!1782 = distinct !DISubprogram(name: "ChrView_FootBottom", scope: !6, file: !6, line: 402, type: !1783, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1785, keyInstructions: true)
!1783 = !DISubroutineType(types: !1784)
!1784 = !{!46, !792, !792, !32, !46}
!1785 = !{!1786, !1787, !1788, !1789, !1790, !1791, !1793}
!1786 = !DILocalVariable(name: "obj", arg: 1, scope: !1782, file: !6, line: 402, type: !792)
!1787 = !DILocalVariable(name: "part", arg: 2, scope: !1782, file: !6, line: 402, type: !792)
!1788 = !DILocalVariable(name: "node", arg: 3, scope: !1782, file: !6, line: 402, type: !32)
!1789 = !DILocalVariable(name: "bodyHeight", arg: 4, scope: !1782, file: !6, line: 402, type: !46)
!1790 = !DILocalVariable(name: "bound", scope: !1782, file: !6, line: 404, type: !13)
!1791 = !DILocalVariable(name: "rel", scope: !1782, file: !6, line: 404, type: !1792)
!1792 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 96, elements: !43)
!1793 = !DILocalVariable(name: "i", scope: !1782, file: !6, line: 404, type: !33)
!1794 = !DILocalVariable(name: "rel", arg: 2, scope: !1795, file: !1194, line: 34, type: !1197)
!1795 = distinct !DISubprogram(name: "MPF_FootBottom", scope: !1194, file: !1194, line: 34, type: !1796, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1798, keyInstructions: true)
!1796 = !DISubroutineType(types: !1797)
!1797 = !{!47, !1197, !1197, !1197}
!1798 = !{!1799, !1794, !1800}
!1799 = !DILocalVariable(name: "m", arg: 1, scope: !1795, file: !1194, line: 34, type: !1197)
!1800 = !DILocalVariable(name: "extent", arg: 3, scope: !1795, file: !1194, line: 34, type: !1197)
!1801 = !DILocation(line: 0, scope: !1795, inlinedAt: !1802)
!1802 = distinct !DILocation(line: 407, column: 10, scope: !1803)
!1803 = distinct !DILexicalBlock(scope: !1804, file: !6, line: 405, column: 46)
!1804 = distinct !DILexicalBlock(scope: !1782, file: !6, line: 405, column: 5)
!1805 = !DILocation(line: 0, scope: !1782)
!1806 = !DILocation(line: 404, column: 28, scope: !1782, atomGroup: 1, atomRank: 3)
!1807 = !DILocation(line: 404, column: 28, scope: !1782, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 405, column: 5, scope: !1804, atomGroup: 2, atomRank: 2)
!1809 = !DILocation(line: 405, column: 10, scope: !1804, atomGroup: 2, atomRank: 1)
!1810 = !DILocation(line: 405, column: 12, scope: !1804)
!1811 = !DILocation(line: 405, column: 12, scope: !1804, atomGroup: 3, atomRank: 2)
!1812 = !DILocation(line: 405, column: 10, scope: !1804, atomGroup: 3, atomRank: 1)
!1813 = !DILocation(line: 406, column: 26, scope: !1814)
!1814 = distinct !DILexicalBlock(scope: !1803, file: !6, line: 406, column: 3)
!1815 = !DILocation(line: 406, column: 67, scope: !1814)
!1816 = !DILocation(line: 406, column: 66, scope: !1814, atomGroup: 7, atomRank: 2)
!1817 = !DILocation(line: 406, column: 66, scope: !1814, atomGroup: 176, atomRank: 2)
!1818 = !DILocation(line: 406, column: 66, scope: !1814, atomGroup: 180, atomRank: 2)
!1819 = !DILocation(line: 407, column: 93, scope: !1803)
!1820 = !DILocation(line: 407, column: 64, scope: !1803)
!1821 = !DILocation(line: 35, column: 9, scope: !1795, inlinedAt: !1802)
!1822 = !DILocation(line: 35, column: 22, scope: !1795, inlinedAt: !1802)
!1823 = !DILocation(line: 35, column: 21, scope: !1795, inlinedAt: !1802)
!1824 = !DILocation(line: 35, column: 14, scope: !1795, inlinedAt: !1802)
!1825 = !DILocation(line: 35, column: 34, scope: !1795, inlinedAt: !1802)
!1826 = !DILocation(line: 35, column: 33, scope: !1795, inlinedAt: !1802)
!1827 = !DILocation(line: 35, column: 26, scope: !1795, inlinedAt: !1802)
!1828 = !DILocation(line: 35, column: 46, scope: !1795, inlinedAt: !1802)
!1829 = !DILocation(line: 35, column: 45, scope: !1795, inlinedAt: !1802)
!1830 = !DILocation(line: 35, column: 38, scope: !1795, inlinedAt: !1802)
!1831 = !DILocation(line: 36, column: 12, scope: !1795, inlinedAt: !1802)
!1832 = !DILocation(line: 36, column: 21, scope: !1795, inlinedAt: !1802)
!1833 = !DILocalVariable(name: "x", arg: 1, scope: !1834, file: !1194, line: 32, type: !47)
!1834 = distinct !DISubprogram(name: "MPF_Abs", scope: !1194, file: !1194, line: 32, type: !1835, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1837, keyInstructions: true)
!1835 = !DISubroutineType(types: !1836)
!1836 = !{!47, !47}
!1837 = !{!1833}
!1838 = !DILocation(line: 0, scope: !1834, inlinedAt: !1839)
!1839 = distinct !DILocation(line: 36, column: 4, scope: !1795, inlinedAt: !1802)
!1840 = !DILocation(line: 32, column: 39, scope: !1834, inlinedAt: !1839, atomGroup: 2, atomRank: 2)
!1841 = !DILocation(line: 32, column: 38, scope: !1834, inlinedAt: !1839, atomGroup: 2, atomRank: 1)
!1842 = !DILocation(line: 36, column: 3, scope: !1795, inlinedAt: !1802)
!1843 = !DILocation(line: 36, column: 36, scope: !1795, inlinedAt: !1802)
!1844 = !DILocation(line: 36, column: 45, scope: !1795, inlinedAt: !1802)
!1845 = !DILocation(line: 0, scope: !1834, inlinedAt: !1846)
!1846 = distinct !DILocation(line: 36, column: 28, scope: !1795, inlinedAt: !1802)
!1847 = !DILocation(line: 32, column: 39, scope: !1834, inlinedAt: !1846, atomGroup: 2, atomRank: 2)
!1848 = !DILocation(line: 32, column: 38, scope: !1834, inlinedAt: !1846, atomGroup: 2, atomRank: 1)
!1849 = !DILocation(line: 36, column: 27, scope: !1795, inlinedAt: !1802)
!1850 = !DILocation(line: 36, column: 60, scope: !1795, inlinedAt: !1802)
!1851 = !DILocation(line: 36, column: 69, scope: !1795, inlinedAt: !1802)
!1852 = !DILocation(line: 0, scope: !1834, inlinedAt: !1853)
!1853 = distinct !DILocation(line: 36, column: 52, scope: !1795, inlinedAt: !1802)
!1854 = !DILocation(line: 32, column: 39, scope: !1834, inlinedAt: !1853, atomGroup: 2, atomRank: 2)
!1855 = !DILocation(line: 32, column: 38, scope: !1834, inlinedAt: !1853, atomGroup: 2, atomRank: 1)
!1856 = !DILocation(line: 36, column: 51, scope: !1795, inlinedAt: !1802, atomGroup: 1, atomRank: 2)
!1857 = !DILocation(line: 407, column: 3, scope: !1803, atomGroup: 10, atomRank: 1)
!1858 = !DILocation(line: 410, column: 12, scope: !1782, atomGroup: 11, atomRank: 2)
!1859 = !DILocation(line: 410, column: 41, scope: !1860, atomGroup: 12, atomRank: 2)
!1860 = distinct !DILexicalBlock(scope: !1782, file: !6, line: 410, column: 31)
!1861 = !DILocation(line: 410, column: 41, scope: !1860, atomGroup: 12, atomRank: 1)
!1862 = !DILocation(line: 410, column: 70, scope: !1863, atomGroup: 14, atomRank: 2)
!1863 = distinct !DILexicalBlock(scope: !1782, file: !6, line: 410, column: 60)
!1864 = !DILocation(line: 410, column: 70, scope: !1863, atomGroup: 14, atomRank: 1)
!1865 = !DILocation(line: 411, column: 9, scope: !1782)
!1866 = !DILocation(line: 411, column: 44, scope: !1782, atomGroup: 16, atomRank: 2)
!1867 = !DILocation(line: 411, column: 2, scope: !1782, atomGroup: 16, atomRank: 1)
!1868 = !DILocation(line: 412, column: 1, scope: !1782, atomGroup: 17, atomRank: 1)
!1869 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !6, file: !6, line: 436, type: !794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1870 = !DISubprogram(name: "BtlObj_UpdateBounds", scope: !6, file: !6, line: 436, type: !1871, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1871 = !DISubroutineType(types: !1872)
!1872 = !{null, !792, !792}
!1873 = !DISubprogram(name: "OrbitCam_GetTarget", scope: !591, file: !591, line: 48, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1874 = !DISubroutineType(types: !1875)
!1875 = !{null, !1876}
!1876 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 64)
!1877 = !DISubprogram(name: "Port_ModSelectTrace", scope: !6, file: !6, line: 434, type: !144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1878 = !DISubprogram(name: "BtlStage_ProbeGround", scope: !6, file: !6, line: 454, type: !1879, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1879 = !DISubroutineType(types: !1880)
!1880 = !{!32, !32, !1876, !461}
!1881 = !DISubprogram(name: "Dbg_ProfColor", scope: !6, file: !6, line: 95, type: !1882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1882 = !DISubroutineType(types: !1883)
!1883 = !{null, !461, !18}
!1884 = !DILocation(line: 533, column: 12, scope: !1704)
!1885 = !DILocation(line: 533, column: 22, scope: !1704)
!1886 = !DILocation(line: 533, column: 22, scope: !1704, atomGroup: 1, atomRank: 2)
!1887 = !DILocation(line: 533, column: 5, scope: !1704, atomGroup: 1, atomRank: 1)
!1888 = !DISubprogram(name: "BtlObj_UpdateVisibility", scope: !6, file: !6, line: 72, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1889 = !DISubprogram(name: "BtlObj_FinishVisibility", scope: !6, file: !6, line: 73, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1890 = !DISubprogram(name: "BtlStage_Update", scope: !6, file: !6, line: 74, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1891 = !DISubprogram(name: "BtlScene_Update", scope: !6, file: !6, line: 78, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1892 = !DISubprogram(name: "Gfx_MarkPass", scope: !6, file: !6, line: 86, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1893 = !DISubprogram(name: "StgModel_Cull", scope: !6, file: !6, line: 96, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1894 = !DISubprogram(name: "StgModel_Draw", scope: !6, file: !6, line: 97, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1895 = !DISubprogram(name: "StgFx_DrawPreNoCheck", scope: !6, file: !6, line: 85, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1896 = !DISubprogram(name: "BtlObjLight_GetDir", scope: !6, file: !6, line: 502, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1897 = !DISubprogram(name: "BtlObjLight_GetColor", scope: !6, file: !6, line: 502, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1898 = !DISubprogram(name: "BtlObjLight_SetDir", scope: !6, file: !6, line: 503, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1899 = !DISubprogram(name: "BtlObjLight_SetColor", scope: !6, file: !6, line: 503, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1900 = !DISubprogram(name: "BtlObjDraw_Draw", scope: !6, file: !6, line: 98, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1901 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !6, file: !6, line: 87, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1902 = !DISubprogram(name: "Port_StageSurfacePreviewDraw", scope: !6, file: !6, line: 29, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1903 = !DISubprogram(name: "BtlScene_Draw", scope: !6, file: !6, line: 79, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1904 = !DISubprogram(name: "Ot_Draw", scope: !6, file: !6, line: 90, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1905 = distinct !DISubprogram(name: "ChrView_Init", scope: !6, file: !6, line: 591, type: !592, scopeLine: 591, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1906 = !DILocation(line: 592, column: 5, scope: !1905)
!1907 = !DILocation(line: 593, column: 5, scope: !1905)
!1908 = !DILocation(line: 594, column: 5, scope: !1905)
!1909 = !DILocation(line: 595, column: 1, scope: !1905, atomGroup: 1, atomRank: 1)
!1910 = distinct !DISubprogram(name: "ChrView_Begin", scope: !6, file: !6, line: 537, type: !592, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1911, keyInstructions: true)
!1911 = !{!1912, !1913}
!1912 = !DILocalVariable(name: "i", scope: !1910, file: !6, line: 541, type: !32)
!1913 = !DILocalVariable(name: "job", scope: !1910, file: !6, line: 542, type: !1057)
!1914 = !DILocation(line: 539, column: 23, scope: !1910, atomGroup: 1, atomRank: 1)
!1915 = !DILocation(line: 544, column: 5, scope: !1910)
!1916 = !DILocation(line: 544, column: 23, scope: !1910)
!1917 = !DILocation(line: 544, column: 29, scope: !1910)
!1918 = !DILocation(line: 544, column: 29, scope: !1910, atomGroup: 2, atomRank: 2)
!1919 = !DILocation(line: 544, column: 29, scope: !1910, atomGroup: 2, atomRank: 1)
!1920 = !DILocation(line: 545, column: 16, scope: !1910, atomGroup: 3, atomRank: 3)
!1921 = !DILocation(line: 545, column: 16, scope: !1910, atomGroup: 3, atomRank: 2)
!1922 = !DILocation(line: 545, column: 14, scope: !1910, atomGroup: 3, atomRank: 1)
!1923 = !DILocation(line: 546, column: 5, scope: !1910)
!1924 = !DILocation(line: 547, column: 5, scope: !1910)
!1925 = !DILocation(line: 547, column: 15, scope: !1910)
!1926 = !DILocation(line: 547, column: 20, scope: !1910, atomGroup: 4, atomRank: 1)
!1927 = !DILocation(line: 549, column: 21, scope: !1910)
!1928 = !DILocation(line: 549, column: 21, scope: !1910, atomGroup: 6, atomRank: 2)
!1929 = !DILocation(line: 549, column: 43, scope: !1910, atomGroup: 6, atomRank: 1)
!1930 = !DILocation(line: 549, column: 43, scope: !1910, atomGroup: 5, atomRank: 2)
!1931 = !DILocation(line: 549, column: 20, scope: !1910, atomGroup: 5, atomRank: 1)
!1932 = !DILocation(line: 0, scope: !1910)
!1933 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 11, atomRank: 1)
!1934 = distinct !DILexicalBlock(scope: !1935, file: !6, line: 551, column: 29)
!1935 = distinct !DILexicalBlock(scope: !1910, file: !6, line: 551, column: 5)
!1936 = !DILocation(line: 553, column: 59, scope: !1934)
!1937 = !DILocation(line: 553, column: 41, scope: !1934)
!1938 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 10, atomRank: 3)
!1939 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 10, atomRank: 2)
!1940 = !DILocation(line: 553, column: 9, scope: !1934)
!1941 = !DILocation(line: 553, column: 27, scope: !1934)
!1942 = !DILocation(line: 553, column: 39, scope: !1934, atomGroup: 10, atomRank: 1)
!1943 = !DILocation(line: 557, column: 9, scope: !1934)
!1944 = !DILocation(line: 557, column: 35, scope: !1934)
!1945 = !DILocation(line: 557, column: 40, scope: !1934, atomGroup: 12, atomRank: 1)
!1946 = !DILocation(line: 558, column: 9, scope: !1934)
!1947 = !DILocation(line: 558, column: 35, scope: !1934)
!1948 = !DILocation(line: 558, column: 38, scope: !1934, atomGroup: 13, atomRank: 1)
!1949 = !DILocation(line: 559, column: 12, scope: !1950)
!1950 = distinct !DILexicalBlock(scope: !1934, file: !6, line: 559, column: 12)
!1951 = !DILocation(line: 559, column: 30, scope: !1950)
!1952 = !DILocation(line: 559, column: 38, scope: !1950)
!1953 = !DILocation(line: 559, column: 12, scope: !1950, atomGroup: 14, atomRank: 2)
!1954 = !DILocation(line: 559, column: 12, scope: !1950, atomGroup: 14, atomRank: 1)
!1955 = !DILocation(line: 559, column: 96, scope: !1950, atomGroup: 15, atomRank: 1)
!1956 = !DILocation(line: 560, column: 26, scope: !1934)
!1957 = !DILocation(line: 559, column: 42, scope: !1950)
!1958 = !DILocation(line: 560, column: 36, scope: !1934)
!1959 = !DILocation(line: 560, column: 25, scope: !1934)
!1960 = !DILocation(line: 560, column: 53, scope: !1934)
!1961 = !DILocation(line: 560, column: 42, scope: !1934)
!1962 = !DILocation(line: 560, column: 9, scope: !1934)
!1963 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 222, atomRank: 2)
!1964 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 222, atomRank: 1)
!1965 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 223, atomRank: 3)
!1966 = !DILocation(line: 553, column: 41, scope: !1934, atomGroup: 223, atomRank: 2)
!1967 = !DILocation(line: 553, column: 39, scope: !1934, atomGroup: 223, atomRank: 1)
!1968 = !DILocation(line: 557, column: 40, scope: !1934, atomGroup: 224, atomRank: 1)
!1969 = !DILocation(line: 558, column: 38, scope: !1934, atomGroup: 225, atomRank: 1)
!1970 = !DILocation(line: 559, column: 12, scope: !1950, atomGroup: 226, atomRank: 2)
!1971 = !DILocation(line: 559, column: 12, scope: !1950, atomGroup: 226, atomRank: 1)
!1972 = !DILocation(line: 559, column: 96, scope: !1950, atomGroup: 227, atomRank: 1)
!1973 = !DILocation(line: 560, column: 43, scope: !1934)
!1974 = !DILocation(line: 562, column: 5, scope: !1910)
!1975 = !DILocation(line: 563, column: 5, scope: !1910)
!1976 = !DILocation(line: 564, column: 5, scope: !1910)
!1977 = !DILocation(line: 565, column: 5, scope: !1910)
!1978 = !DILocation(line: 164, column: 12, scope: !465, inlinedAt: !1979, atomGroup: 1, atomRank: 3)
!1979 = distinct !DILocation(line: 566, column: 12, scope: !1910)
!1980 = !DILocation(line: 164, column: 12, scope: !465, inlinedAt: !1979, atomGroup: 1, atomRank: 2)
!1981 = !DILocation(line: 567, column: 5, scope: !1910)
!1982 = !DILocation(line: 568, column: 10, scope: !1910)
!1983 = !DILocation(line: 568, column: 15, scope: !1910, atomGroup: 19, atomRank: 1)
!1984 = !DILocation(line: 569, column: 5, scope: !1910)
!1985 = !DILocation(line: 570, column: 1, scope: !1910, atomGroup: 20, atomRank: 1)
!1986 = !DISubprogram(name: "Load_RunBlocking", scope: !6, file: !6, line: 93, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1987 = distinct !DISubprogram(name: "ChrView_Finish", scope: !6, file: !6, line: 572, type: !592, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1988 = !DILocation(line: 573, column: 5, scope: !1987)
!1989 = !DILocation(line: 574, column: 5, scope: !1987)
!1990 = !DILocation(line: 575, column: 5, scope: !1987)
!1991 = !DILocation(line: 576, column: 5, scope: !1987)
!1992 = !DILocation(line: 578, column: 9, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1987, file: !6, line: 578, column: 9)
!1994 = !DILocation(line: 578, column: 27, scope: !1993, atomGroup: 1, atomRank: 2)
!1995 = !DILocation(line: 578, column: 27, scope: !1993, atomGroup: 1, atomRank: 1)
!1996 = !DILocation(line: 579, column: 38, scope: !1997)
!1997 = distinct !DILexicalBlock(scope: !1993, file: !6, line: 578, column: 33)
!1998 = !DILocation(line: 579, column: 9, scope: !1997)
!1999 = !DILocation(line: 580, column: 5, scope: !1997)
!2000 = !DILocation(line: 583, column: 9, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1993, file: !6, line: 582, column: 5)
!2002 = !DILocation(line: 586, column: 9, scope: !2003)
!2003 = distinct !DILexicalBlock(scope: !1987, file: !6, line: 586, column: 9)
!2004 = !DILocation(line: 586, column: 27, scope: !2003, atomGroup: 2, atomRank: 2)
!2005 = !DILocation(line: 586, column: 27, scope: !2003, atomGroup: 2, atomRank: 1)
!2006 = !DILocation(line: 588, column: 5, scope: !2003)
!2007 = !DILocation(line: 589, column: 1, scope: !1987, atomGroup: 3, atomRank: 1)
!2008 = distinct !DISubprogram(name: "ChrView_Term", scope: !6, file: !6, line: 598, type: !592, scopeLine: 598, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2009, keyInstructions: true)
!2009 = !{!2010}
!2010 = !DILocalVariable(name: "i", scope: !2008, file: !6, line: 599, type: !32)
!2011 = !DILocation(line: 0, scope: !2008)
!2012 = !DILocation(line: 603, column: 12, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !2014, file: !6, line: 603, column: 12)
!2014 = distinct !DILexicalBlock(scope: !2015, file: !6, line: 601, column: 29)
!2015 = distinct !DILexicalBlock(scope: !2008, file: !6, line: 601, column: 5)
!2016 = !DILocation(line: 603, column: 12, scope: !2013, atomGroup: 4, atomRank: 2)
!2017 = !DILocation(line: 0, scope: !2013)
!2018 = !DILocation(line: 603, column: 12, scope: !2013, atomGroup: 4, atomRank: 1)
!2019 = !DILocation(line: 603, column: 46, scope: !2013)
!2020 = !DILocation(line: 603, column: 28, scope: !2013)
!2021 = !DILocation(line: 606, column: 45, scope: !2013)
!2022 = !DILocation(line: 606, column: 19, scope: !2013)
!2023 = !DILocation(line: 606, column: 9, scope: !2013)
!2024 = !DILocation(line: 603, column: 12, scope: !2013, atomGroup: 233, atomRank: 2)
!2025 = !DILocation(line: 603, column: 12, scope: !2013, atomGroup: 233, atomRank: 1)
!2026 = !DILocation(line: 608, column: 15, scope: !2008)
!2027 = !DILocation(line: 608, column: 5, scope: !2008)
!2028 = !DILocation(line: 608, column: 33, scope: !2008, atomGroup: 7, atomRank: 1)
!2029 = !DILocation(line: 609, column: 5, scope: !2008)
!2030 = !DILocation(line: 610, column: 5, scope: !2008)
!2031 = !DILocation(line: 611, column: 5, scope: !2008)
!2032 = !DILocation(line: 612, column: 5, scope: !2008)
!2033 = !DILocation(line: 614, column: 9, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2008, file: !6, line: 614, column: 9)
!2035 = !DILocation(line: 614, column: 27, scope: !2034, atomGroup: 8, atomRank: 2)
!2036 = !DILocation(line: 614, column: 27, scope: !2034, atomGroup: 8, atomRank: 1)
!2037 = !DILocation(line: 615, column: 9, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2034, file: !6, line: 614, column: 33)
!2039 = !DILocation(line: 616, column: 5, scope: !2038)
!2040 = !DILocation(line: 618, column: 5, scope: !2008)
!2041 = !DILocation(line: 619, column: 5, scope: !2008)
!2042 = !DILocation(line: 621, column: 8, scope: !2043)
!2043 = distinct !DILexicalBlock(scope: !2008, file: !6, line: 621, column: 8)
!2044 = !DILocation(line: 621, column: 25, scope: !2043, atomGroup: 9, atomRank: 2)
!2045 = !DILocation(line: 621, column: 25, scope: !2043, atomGroup: 9, atomRank: 1)
!2046 = !DILocation(line: 623, column: 5, scope: !2043)
!2047 = !DILocation(line: 624, column: 5, scope: !2008)
!2048 = !DILocation(line: 625, column: 5, scope: !2008)
!2049 = !DILocation(line: 627, column: 8, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2008, file: !6, line: 627, column: 8)
!2051 = !DILocation(line: 627, column: 25, scope: !2050, atomGroup: 10, atomRank: 2)
!2052 = !DILocation(line: 627, column: 25, scope: !2050, atomGroup: 10, atomRank: 1)
!2053 = !DILocation(line: 629, column: 5, scope: !2050)
!2054 = !DILocation(line: 630, column: 49, scope: !2008)
!2055 = !DILocation(line: 630, column: 69, scope: !2008)
!2056 = !DILocation(line: 630, column: 15, scope: !2008)
!2057 = !DILocation(line: 630, column: 5, scope: !2008)
!2058 = !DILocation(line: 631, column: 5, scope: !2008)
!2059 = !DILocation(line: 632, column: 1, scope: !2008, atomGroup: 11, atomRank: 1)
!2060 = !DISubprogram(name: "Heap_Free", scope: !2061, file: !2061, line: 24, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2061 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bulma-ref")
!2062 = !DISubprogram(name: "BtlObj_Term", scope: !6, file: !6, line: 69, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2063 = !DISubprogram(name: "OrbitCam_Term", scope: !591, file: !591, line: 41, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2064 = !DISubprogram(name: "Port_StageSurfacePreviewTerm", scope: !6, file: !6, line: 30, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2065 = !DISubprogram(name: "StgFx_Term", scope: !6, file: !6, line: 84, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2066 = !DISubprogram(name: "BtlStage_Term", scope: !6, file: !6, line: 75, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2067 = !DISubprogram(name: "BtlScene_Term", scope: !6, file: !6, line: 77, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2068 = !DISubprogram(name: "Ot_Term", scope: !6, file: !6, line: 89, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = !DISubprogram(name: "Dma_ResetBuffers", scope: !6, file: !6, line: 91, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2070 = !DISubprogram(name: "Adx_StopAll", scope: !6, file: !6, line: 92, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2071 = !DISubprogram(name: "Fade_ResetAll", scope: !2072, file: !2072, line: 80, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2072 = !DIFile(filename: "include/sys/fade.h", directory: "/tmp/bulma-ref")
!2073 = distinct !DISubprogram(name: "Port_StagePreviewCancelPending", scope: !6, file: !6, line: 636, type: !592, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2074, keyInstructions: true)
!2074 = !{!2075}
!2075 = !DILocalVariable(name: "res", scope: !2073, file: !6, line: 638, type: !48)
!2076 = !DILocation(line: 637, column: 10, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 637, column: 9)
!2078 = !DILocation(line: 637, column: 9, scope: !2077, atomGroup: 1, atomRank: 1)
!2079 = !DILocation(line: 638, column: 75, scope: !2073)
!2080 = !DILocation(line: 0, scope: !2073)
!2081 = !DILocation(line: 640, column: 37, scope: !2073)
!2082 = !DILocation(line: 640, column: 32, scope: !2073)
!2083 = !DILocation(line: 640, column: 5, scope: !2073)
!2084 = !DILocation(line: 641, column: 5, scope: !2073)
!2085 = !DILocation(line: 642, column: 5, scope: !2073)
!2086 = !DILocation(line: 643, column: 20, scope: !2073)
!2087 = !DILocation(line: 643, column: 15, scope: !2073)
!2088 = !DILocation(line: 643, column: 5, scope: !2073)
!2089 = !DILocation(line: 644, column: 16, scope: !2073, atomGroup: 4, atomRank: 1)
!2090 = !DILocation(line: 645, column: 15, scope: !2073)
!2091 = !DILocation(line: 645, column: 5, scope: !2073)
!2092 = !DILocation(line: 646, column: 14, scope: !2073, atomGroup: 5, atomRank: 1)
!2093 = !DILocation(line: 647, column: 5, scope: !2073)
!2094 = !DILocation(line: 648, column: 5, scope: !2073)
!2095 = !DILocation(line: 649, column: 26, scope: !2073, atomGroup: 6, atomRank: 1)
!2096 = !DILocation(line: 650, column: 41, scope: !2073, atomGroup: 8, atomRank: 1)
!2097 = !DILocation(line: 650, column: 21, scope: !2073, atomGroup: 7, atomRank: 1)
!2098 = !DILocation(line: 651, column: 1, scope: !2073)
!2099 = !DILocation(line: 651, column: 1, scope: !2073, atomGroup: 9, atomRank: 1)
!2100 = distinct !DISubprogram(name: "Port_StagePreviewEnd", scope: !6, file: !6, line: 653, type: !592, scopeLine: 653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2101 = !DILocation(line: 654, column: 5, scope: !2100)
!2102 = !DILocation(line: 655, column: 9, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2100, file: !6, line: 655, column: 9)
!2104 = !DILocation(line: 655, column: 25, scope: !2103, atomGroup: 1, atomRank: 2)
!2105 = !DILocation(line: 655, column: 30, scope: !2103, atomGroup: 1, atomRank: 1)
!2106 = !DILocation(line: 655, column: 43, scope: !2103)
!2107 = !DILocation(line: 656, column: 41, scope: !2100, atomGroup: 4, atomRank: 1)
!2108 = !DILocation(line: 656, column: 21, scope: !2100, atomGroup: 3, atomRank: 1)
!2109 = !DILocation(line: 657, column: 1, scope: !2100, atomGroup: 5, atomRank: 1)
!2110 = distinct !DISubprogram(name: "Port_StagePreviewStep", scope: !6, file: !6, line: 658, type: !414, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2111, keyInstructions: true)
!2111 = !{!2112, !2113, !2114, !2115, !2116, !2121, !2122, !2125, !2128, !2129, !2131, !2133}
!2112 = !DILocalVariable(name: "stage", arg: 1, scope: !2110, file: !6, line: 658, type: !33)
!2113 = !DILocalVariable(name: "file", scope: !2110, file: !6, line: 659, type: !33)
!2114 = !DILocalVariable(name: "size", scope: !2110, file: !6, line: 659, type: !33)
!2115 = !DILocalVariable(name: "radius", scope: !2110, file: !6, line: 659, type: !47)
!2116 = !DILocalVariable(name: "__r2l8", scope: !2117, file: !6, line: 690, type: !2120)
!2117 = distinct !DILexicalBlock(scope: !2118, file: !6, line: 690, column: 24)
!2118 = distinct !DILexicalBlock(scope: !2119, file: !6, line: 680, column: 28)
!2119 = distinct !DILexicalBlock(scope: !2110, file: !6, line: 680, column: 6)
!2120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!2121 = !DILocalVariable(name: "__r2l9", scope: !2117, file: !6, line: 690, type: !914)
!2122 = !DILocalVariable(name: "scale", scope: !2123, file: !6, line: 693, type: !1198)
!2123 = distinct !DILexicalBlock(scope: !2124, file: !6, line: 691, column: 26)
!2124 = distinct !DILexicalBlock(scope: !2118, file: !6, line: 691, column: 7)
!2125 = !DILocalVariable(name: "__r2l10", scope: !2126, file: !6, line: 698, type: !2120)
!2126 = distinct !DILexicalBlock(scope: !2127, file: !6, line: 698, column: 15)
!2127 = distinct !DILexicalBlock(scope: !2124, file: !6, line: 698, column: 14)
!2128 = !DILocalVariable(name: "__r2l11", scope: !2126, file: !6, line: 698, type: !914)
!2129 = !DILocalVariable(name: "islandScale", scope: !2130, file: !6, line: 701, type: !1198)
!2130 = distinct !DILexicalBlock(scope: !2127, file: !6, line: 698, column: 155)
!2131 = !DILocalVariable(name: "__r2l12", scope: !2132, file: !6, line: 717, type: !47)
!2132 = distinct !DILexicalBlock(scope: !2110, file: !6, line: 717, column: 3)
!2133 = !DILocalVariable(name: "__r2l13", scope: !2132, file: !6, line: 717, type: !47)
!2134 = !DILocation(line: 0, scope: !2110)
!2135 = !DILocation(line: 660, column: 10, scope: !2136, atomGroup: 1, atomRank: 2)
!2136 = distinct !DILexicalBlock(scope: !2110, file: !6, line: 660, column: 5)
!2137 = !DILocation(line: 660, column: 12, scope: !2136, atomGroup: 1, atomRank: 1)
!2138 = !DILocation(line: 654, column: 5, scope: !2100, inlinedAt: !2139)
!2139 = distinct !DILocation(line: 660, column: 25, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2136, file: !6, line: 660, column: 24)
!2141 = !DILocation(line: 655, column: 9, scope: !2103, inlinedAt: !2139)
!2142 = !DILocation(line: 655, column: 25, scope: !2103, inlinedAt: !2139, atomGroup: 1, atomRank: 2)
!2143 = !DILocation(line: 655, column: 30, scope: !2103, inlinedAt: !2139, atomGroup: 1, atomRank: 1)
!2144 = !DILocation(line: 655, column: 43, scope: !2103, inlinedAt: !2139)
!2145 = !DILocation(line: 656, column: 41, scope: !2100, inlinedAt: !2139, atomGroup: 4, atomRank: 1)
!2146 = !DILocation(line: 656, column: 21, scope: !2100, inlinedAt: !2139, atomGroup: 3, atomRank: 1)
!2147 = !DILocation(line: 660, column: 48, scope: !2140, atomGroup: 3, atomRank: 1)
!2148 = !DILocation(line: 661, column: 12, scope: !2149)
!2149 = distinct !DILexicalBlock(scope: !2110, file: !6, line: 661, column: 5)
!2150 = !DILocation(line: 661, column: 10, scope: !2149, atomGroup: 4, atomRank: 2)
!2151 = !DILocation(line: 661, column: 10, scope: !2149, atomGroup: 4, atomRank: 1)
!2152 = !DILocation(line: 662, column: 8, scope: !2153)
!2153 = distinct !DILexicalBlock(scope: !2149, file: !6, line: 661, column: 28)
!2154 = !DILocation(line: 662, column: 8, scope: !2153, atomGroup: 6, atomRank: 2)
!2155 = !DILocation(line: 662, column: 8, scope: !2153, atomGroup: 6, atomRank: 1)
!2156 = !DILocation(line: 663, column: 8, scope: !2153, atomGroup: 7, atomRank: 2)
!2157 = !DILocation(line: 663, column: 34, scope: !2158, atomGroup: 8, atomRank: 2)
!2158 = distinct !DILexicalBlock(scope: !2153, file: !6, line: 663, column: 30)
!2159 = !DILocation(line: 663, column: 34, scope: !2158, atomGroup: 8, atomRank: 1)
!2160 = !DILocation(line: 654, column: 5, scope: !2100, inlinedAt: !2161)
!2161 = distinct !DILocation(line: 664, column: 3, scope: !2153)
!2162 = !DILocation(line: 655, column: 9, scope: !2103, inlinedAt: !2161)
!2163 = !DILocation(line: 655, column: 25, scope: !2103, inlinedAt: !2161, atomGroup: 1, atomRank: 2)
!2164 = !DILocation(line: 655, column: 30, scope: !2103, inlinedAt: !2161, atomGroup: 1, atomRank: 1)
!2165 = !DILocation(line: 655, column: 43, scope: !2103, inlinedAt: !2161)
!2166 = !DILocation(line: 656, column: 41, scope: !2100, inlinedAt: !2161, atomGroup: 4, atomRank: 1)
!2167 = !DILocation(line: 656, column: 21, scope: !2100, inlinedAt: !2161, atomGroup: 3, atomRank: 1)
!2168 = !DILocation(line: 669, column: 10, scope: !2169, atomGroup: 10, atomRank: 2)
!2169 = distinct !DILexicalBlock(scope: !2153, file: !6, line: 669, column: 6)
!2170 = !DILocation(line: 669, column: 10, scope: !2169, atomGroup: 10, atomRank: 1)
!2171 = !DILocation(line: 670, column: 48, scope: !2172, atomGroup: 11, atomRank: 3)
!2172 = distinct !DILexicalBlock(scope: !2169, file: !6, line: 669, column: 20)
!2173 = !DILocation(line: 670, column: 24, scope: !2172, atomGroup: 11, atomRank: 2)
!2174 = !DILocation(line: 670, column: 23, scope: !2172, atomGroup: 11, atomRank: 1)
!2175 = !DILocation(line: 671, column: 8, scope: !2176, atomGroup: 12, atomRank: 2)
!2176 = distinct !DILexicalBlock(scope: !2172, file: !6, line: 671, column: 7)
!2177 = !DILocation(line: 671, column: 7, scope: !2176, atomGroup: 12, atomRank: 1)
!2178 = !DILocation(line: 673, column: 20, scope: !2153, atomGroup: 14, atomRank: 1)
!2179 = !DILocation(line: 674, column: 20, scope: !2153, atomGroup: 15, atomRank: 1)
!2180 = !DILocation(line: 675, column: 18, scope: !2153, atomGroup: 16, atomRank: 1)
!2181 = !DILocation(line: 676, column: 23, scope: !2153, atomGroup: 17, atomRank: 1)
!2182 = !DILocation(line: 677, column: 3, scope: !2153)
!2183 = !DILocation(line: 678, column: 3, scope: !2153, atomGroup: 18, atomRank: 1)
!2184 = !DILocation(line: 680, column: 6, scope: !2119)
!2185 = !DILocation(line: 680, column: 6, scope: !2119, atomGroup: 19, atomRank: 1)
!2186 = !DILocation(line: 681, column: 7, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2118, file: !6, line: 681, column: 7)
!2188 = !DILocation(line: 681, column: 7, scope: !2187, atomGroup: 20, atomRank: 2)
!2189 = !DILocation(line: 681, column: 7, scope: !2187, atomGroup: 20, atomRank: 1)
!2190 = !DILocation(line: 682, column: 3, scope: !2118)
!2191 = !DILocation(line: 683, column: 23, scope: !2118, atomGroup: 22, atomRank: 1)
!2192 = !DILocation(line: 684, column: 21, scope: !2118, atomGroup: 23, atomRank: 1)
!2193 = !DILocation(line: 685, column: 3, scope: !2118)
!2194 = !DILocation(line: 685, column: 13, scope: !2118)
!2195 = !DILocation(line: 685, column: 20, scope: !2118, atomGroup: 24, atomRank: 1)
!2196 = !DILocation(line: 685, column: 23, scope: !2118)
!2197 = !DILocation(line: 685, column: 33, scope: !2118)
!2198 = !DILocation(line: 685, column: 40, scope: !2118, atomGroup: 25, atomRank: 1)
!2199 = !DILocation(line: 686, column: 3, scope: !2118)
!2200 = !DILocation(line: 687, column: 3, scope: !2118)
!2201 = !DILocation(line: 688, column: 10, scope: !2118, atomGroup: 26, atomRank: 2)
!2202 = !DILocation(line: 689, column: 14, scope: !2203, atomGroup: 27, atomRank: 2)
!2203 = distinct !DILexicalBlock(scope: !2118, file: !6, line: 689, column: 6)
!2204 = !DILocation(line: 689, column: 17, scope: !2203, atomGroup: 27, atomRank: 1)
!2205 = !DILocation(line: 0, scope: !2117)
!2206 = !DILocation(line: 690, column: 95, scope: !2117, atomGroup: 32, atomRank: 2)
!2207 = !DILocation(line: 690, column: 120, scope: !2117, atomGroup: 30, atomRank: 2)
!2208 = !DILocation(line: 690, column: 147, scope: !2118, atomGroup: 30, atomRank: 3)
!2209 = !DILocation(line: 690, column: 147, scope: !2118, atomGroup: 30, atomRank: 2)
!2210 = !DILocation(line: 690, column: 21, scope: !2118, atomGroup: 30, atomRank: 1)
!2211 = !DILocation(line: 691, column: 7, scope: !2124, atomGroup: 33, atomRank: 1)
!2212 = !DILocation(line: 693, column: 31, scope: !2123, atomGroup: 34, atomRank: 2)
!2213 = !DILocation(line: 0, scope: !2123)
!2214 = !DILocation(line: 694, column: 23, scope: !2123, atomGroup: 35, atomRank: 1)
!2215 = !DILocation(line: 695, column: 23, scope: !2123, atomGroup: 36, atomRank: 1)
!2216 = !DILocation(line: 696, column: 38, scope: !2123)
!2217 = !DILocation(line: 696, column: 61, scope: !2123)
!2218 = !DILocation(line: 696, column: 83, scope: !2123)
!2219 = !DILocation(line: 696, column: 4, scope: !2123)
!2220 = !DILocation(line: 697, column: 27, scope: !2123, atomGroup: 37, atomRank: 2)
!2221 = !DILocation(line: 698, column: 3, scope: !2123)
!2222 = !DILocation(line: 0, scope: !2126)
!2223 = !DILocation(line: 698, column: 95, scope: !2126, atomGroup: 39, atomRank: 2)
!2224 = !DILocation(line: 698, column: 120, scope: !2126)
!2225 = !DILocation(line: 698, column: 149, scope: !2127, atomGroup: 40, atomRank: 2)
!2226 = !DILocation(line: 698, column: 149, scope: !2127, atomGroup: 40, atomRank: 1)
!2227 = !DILocation(line: 699, column: 23, scope: !2130, atomGroup: 41, atomRank: 1)
!2228 = !DILocation(line: 700, column: 23, scope: !2130, atomGroup: 42, atomRank: 1)
!2229 = !DILocation(line: 701, column: 34, scope: !2130, atomGroup: 43, atomRank: 2)
!2230 = !DILocation(line: 0, scope: !2130)
!2231 = !DILocation(line: 702, column: 37, scope: !2130)
!2232 = !DILocation(line: 702, column: 64, scope: !2130)
!2233 = !DILocation(line: 702, column: 90, scope: !2130)
!2234 = !DILocation(line: 702, column: 4, scope: !2130)
!2235 = !DILocation(line: 703, column: 26, scope: !2130, atomGroup: 44, atomRank: 2)
!2236 = !DILocation(line: 704, column: 3, scope: !2130)
!2237 = !DILocation(line: 705, column: 11, scope: !2238, atomGroup: 45, atomRank: 2)
!2238 = distinct !DILexicalBlock(scope: !2127, file: !6, line: 704, column: 10)
!2239 = !DILocation(line: 707, column: 20, scope: !2240, atomGroup: 47, atomRank: 1)
!2240 = distinct !DILexicalBlock(scope: !2238, file: !6, line: 707, column: 8)
!2241 = !DILocation(line: 0, scope: !2238)
!2242 = !DILocation(line: 711, column: 25, scope: !2238)
!2243 = !DILocation(line: 711, column: 32, scope: !2238)
!2244 = !DILocation(line: 711, column: 4, scope: !2238)
!2245 = !DILocation(line: 0, scope: !2124)
!2246 = !DILocation(line: 713, column: 3, scope: !2118)
!2247 = !DILocation(line: 714, column: 3, scope: !2118)
!2248 = !DILocation(line: 715, column: 2, scope: !2118)
!2249 = !DILocation(line: 716, column: 24, scope: !2110)
!2250 = !DILocation(line: 716, column: 21, scope: !2110)
!2251 = !DILocation(line: 716, column: 21, scope: !2110, atomGroup: 52, atomRank: 2)
!2252 = !DILocation(line: 716, column: 21, scope: !2110, atomGroup: 52, atomRank: 1)
!2253 = !DILocation(line: 717, column: 28, scope: !2132, atomGroup: 54, atomRank: 1)
!2254 = !DILocation(line: 717, column: 48, scope: !2132)
!2255 = !DILocation(line: 717, column: 77, scope: !2132)
!2256 = !DILocation(line: 717, column: 28, scope: !2132)
!2257 = !DILocation(line: 717, column: 28, scope: !2132, atomGroup: 53, atomRank: 2)
!2258 = !DILocation(line: 0, scope: !2132)
!2259 = !DILocation(line: 717, column: 138, scope: !2132, atomGroup: 55, atomRank: 2)
!2260 = !DILocation(line: 717, column: 159, scope: !2132)
!2261 = !DILocation(line: 718, column: 2, scope: !2110)
!2262 = !DILocation(line: 719, column: 2, scope: !2110, atomGroup: 56, atomRank: 1)
!2263 = !DILocation(line: 720, column: 1, scope: !2110, atomGroup: 57, atomRank: 1)
!2264 = !DISubprogram(name: "Port_IsAddedStage", scope: !6, file: !6, line: 659, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2265 = !DISubprogram(name: "Job_Run", scope: !56, file: !56, line: 20, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2266 = !DISubprogram(name: "OrbitCam_SetPadLocked", scope: !591, file: !591, line: 54, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2267 = !DISubprogram(name: "BtlStage_GetRadius", scope: !6, file: !6, line: 659, type: !2268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2268 = !DISubroutineType(types: !2269)
!2269 = !{!47}
!2270 = !DISubprogram(name: "PortStages_File", scope: !908, file: !908, line: 16, type: !2271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2271 = !DISubroutineType(types: !2272)
!2272 = !{!914, !33}
!2273 = !DISubprogram(name: "strcmp", scope: !6, file: !6, line: 25, type: !2274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2274 = !DISubroutineType(types: !2275)
!2275 = !{!33, !914, !914}
!2276 = !DISubprogram(name: "Mathf_Sin", scope: !6, file: !6, line: 26, type: !2277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2277 = !DISubroutineType(types: !2278)
!2278 = !{!46, !46}
!2279 = distinct !DISubprogram(name: "Port_SimGuestVisible", scope: !6, file: !6, line: 838, type: !909, scopeLine: 838, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2280 = !DILocation(line: 838, column: 41, scope: !2279)
!2281 = !DILocation(line: 838, column: 41, scope: !2279, atomGroup: 2, atomRank: 1)
!2282 = !DILocation(line: 838, column: 34, scope: !2279, atomGroup: 1, atomRank: 1)
!2283 = distinct !DISubprogram(name: "Port_SimPaozBegin", scope: !6, file: !6, line: 839, type: !847, scopeLine: 839, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2284, keyInstructions: true)
!2284 = !{!2285, !2286, !2287, !2288, !2289, !2290, !2292, !2293}
!2285 = !DILocalVariable(name: "fighter", arg: 1, scope: !2283, file: !6, line: 839, type: !33)
!2286 = !DILocalVariable(name: "costume", arg: 2, scope: !2283, file: !6, line: 839, type: !33)
!2287 = !DILocalVariable(name: "stage", scope: !2283, file: !6, line: 842, type: !158)
!2288 = !DILocalVariable(name: "file", scope: !2283, file: !6, line: 842, type: !158)
!2289 = !DILocalVariable(name: "size", scope: !2283, file: !6, line: 843, type: !158)
!2290 = !DILocalVariable(name: "__r2l21", scope: !2291, file: !6, line: 853, type: !33)
!2291 = distinct !DILexicalBlock(scope: !2283, file: !6, line: 853, column: 16)
!2292 = !DILocalVariable(name: "__r2l22", scope: !2291, file: !6, line: 853, type: !33)
!2293 = !DILocalVariable(name: "__r2l23", scope: !2291, file: !6, line: 853, type: !32)
!2294 = !DILocation(line: 0, scope: !2283)
!2295 = !DILocation(line: 843, column: 22, scope: !2283, atomGroup: 3, atomRank: 2)
!2296 = !DILocation(line: 844, column: 14, scope: !2297, atomGroup: 4, atomRank: 2)
!2297 = distinct !DILexicalBlock(scope: !2283, file: !6, line: 844, column: 9)
!2298 = !DILocation(line: 844, column: 14, scope: !2297, atomGroup: 4, atomRank: 1)
!2299 = !DILocation(line: 846, column: 55, scope: !2300, atomGroup: 6, atomRank: 3)
!2300 = distinct !DILexicalBlock(scope: !2283, file: !6, line: 845, column: 5)
!2301 = !DILocation(line: 846, column: 31, scope: !2300, atomGroup: 6, atomRank: 2)
!2302 = !DILocation(line: 846, column: 29, scope: !2300, atomGroup: 6, atomRank: 1)
!2303 = !DILocation(line: 847, column: 14, scope: !2304, atomGroup: 7, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2300, file: !6, line: 847, column: 13)
!2305 = !DILocation(line: 847, column: 13, scope: !2304, atomGroup: 7, atomRank: 1)
!2306 = !DILocation(line: 849, column: 21, scope: !2283, atomGroup: 9, atomRank: 1)
!2307 = !DILocation(line: 850, column: 23, scope: !2283, atomGroup: 10, atomRank: 1)
!2308 = !DILocation(line: 851, column: 23, scope: !2283, atomGroup: 11, atomRank: 1)
!2309 = !DILocation(line: 592, column: 5, scope: !1905, inlinedAt: !2310)
!2310 = distinct !DILocation(line: 852, column: 5, scope: !2283)
!2311 = !DILocation(line: 593, column: 5, scope: !1905, inlinedAt: !2310)
!2312 = !DILocation(line: 594, column: 5, scope: !1905, inlinedAt: !2310)
!2313 = !DILocation(line: 853, column: 91, scope: !2291)
!2314 = !DILocation(line: 853, column: 88, scope: !2291)
!2315 = !DILocation(line: 853, column: 41, scope: !2291, atomGroup: 13, atomRank: 2)
!2316 = !DILocation(line: 0, scope: !2291)
!2317 = !DILocation(line: 853, column: 173, scope: !2291)
!2318 = !DILocation(line: 853, column: 126, scope: !2291, atomGroup: 14, atomRank: 2)
!2319 = !DILocation(line: 0, scope: !346, inlinedAt: !2320)
!2320 = distinct !DILocation(line: 853, column: 211, scope: !2291)
!2321 = !DILocation(line: 114, column: 66, scope: !346, inlinedAt: !2320)
!2322 = !DILocation(line: 114, column: 74, scope: !346, inlinedAt: !2320)
!2323 = !DILocation(line: 114, column: 12, scope: !346, inlinedAt: !2320, atomGroup: 1, atomRank: 2)
!2324 = !DILocation(line: 853, column: 253, scope: !2291, atomGroup: 12, atomRank: 2)
!2325 = !DILocation(line: 853, column: 13, scope: !2283, atomGroup: 12, atomRank: 1)
!2326 = !DILocation(line: 854, column: 17, scope: !2327, atomGroup: 16, atomRank: 2)
!2327 = distinct !DILexicalBlock(scope: !2283, file: !6, line: 854, column: 9)
!2328 = !DILocation(line: 854, column: 17, scope: !2327, atomGroup: 16, atomRank: 1)
!2329 = !DILocation(line: 855, column: 17, scope: !2330)
!2330 = distinct !DILexicalBlock(scope: !2327, file: !6, line: 854, column: 23)
!2331 = !DILocation(line: 855, column: 16, scope: !2330)
!2332 = !DILocation(line: 855, column: 9, scope: !2330, atomGroup: 18, atomRank: 1)
!2333 = !DILocation(line: 856, column: 39, scope: !2330)
!2334 = !DILocation(line: 856, column: 20, scope: !2330, atomGroup: 19, atomRank: 2)
!2335 = !DILocation(line: 856, column: 18, scope: !2330, atomGroup: 19, atomRank: 1)
!2336 = !DILocation(line: 857, column: 5, scope: !2330)
!2337 = !DILocation(line: 858, column: 9, scope: !2338)
!2338 = distinct !DILexicalBlock(scope: !2283, file: !6, line: 858, column: 9)
!2339 = !DILocation(line: 858, column: 18, scope: !2338, atomGroup: 20, atomRank: 2)
!2340 = !DILocation(line: 858, column: 18, scope: !2338, atomGroup: 20, atomRank: 1)
!2341 = !DILocation(line: 654, column: 5, scope: !2100, inlinedAt: !2342)
!2342 = distinct !DILocation(line: 859, column: 9, scope: !2343)
!2343 = distinct !DILexicalBlock(scope: !2338, file: !6, line: 858, column: 23)
!2344 = !DILocation(line: 655, column: 9, scope: !2103, inlinedAt: !2342)
!2345 = !DILocation(line: 655, column: 25, scope: !2103, inlinedAt: !2342, atomGroup: 1, atomRank: 2)
!2346 = !DILocation(line: 655, column: 30, scope: !2103, inlinedAt: !2342, atomGroup: 1, atomRank: 1)
!2347 = !DILocation(line: 655, column: 43, scope: !2103, inlinedAt: !2342)
!2348 = !DILocation(line: 656, column: 41, scope: !2100, inlinedAt: !2342, atomGroup: 4, atomRank: 1)
!2349 = !DILocation(line: 656, column: 21, scope: !2100, inlinedAt: !2342, atomGroup: 3, atomRank: 1)
!2350 = !DILocation(line: 860, column: 17, scope: !2343, atomGroup: 21, atomRank: 1)
!2351 = !DILocation(line: 861, column: 9, scope: !2343, atomGroup: 22, atomRank: 1)
!2352 = !DILocation(line: 863, column: 32, scope: !2283)
!2353 = !DILocation(line: 863, column: 6, scope: !2283)
!2354 = !DILocation(line: 863, column: 64, scope: !2283)
!2355 = !DILocation(line: 863, column: 64, scope: !2283, atomGroup: 23, atomRank: 2)
!2356 = !DILocation(line: 863, column: 64, scope: !2283, atomGroup: 23, atomRank: 1)
!2357 = !DILocation(line: 864, column: 25, scope: !2283)
!2358 = !DILocation(line: 864, column: 35, scope: !2283)
!2359 = !DILocation(line: 864, column: 43, scope: !2283, atomGroup: 25, atomRank: 1)
!2360 = !DILocation(line: 864, column: 5, scope: !2283)
!2361 = !DILocation(line: 864, column: 15, scope: !2283)
!2362 = !DILocation(line: 864, column: 23, scope: !2283, atomGroup: 24, atomRank: 1)
!2363 = !DILocation(line: 865, column: 5, scope: !2283)
!2364 = !DILocation(line: 866, column: 5, scope: !2283)
!2365 = !DILocation(line: 867, column: 5, scope: !2283)
!2366 = !DILocation(line: 868, column: 25, scope: !2283, atomGroup: 26, atomRank: 1)
!2367 = !DILocation(line: 869, column: 15, scope: !2283, atomGroup: 27, atomRank: 1)
!2368 = !DILocation(line: 870, column: 13, scope: !2283, atomGroup: 28, atomRank: 1)
!2369 = !DILocation(line: 871, column: 14, scope: !2283, atomGroup: 29, atomRank: 1)
!2370 = !DILocation(line: 872, column: 5, scope: !2283, atomGroup: 30, atomRank: 1)
!2371 = !DILocation(line: 873, column: 1, scope: !2283, atomGroup: 31, atomRank: 1)
!2372 = !DISubprogram(name: "BtlRes_Request", scope: !6, file: !6, line: 840, type: !2373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2373 = !DISubroutineType(types: !2374)
!2374 = !{!33, !33, !33, !33, !33}
!2375 = !DISubprogram(name: "BtlObj_CreateChara", scope: !6, file: !6, line: 840, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2376 = distinct !DIAssignID()
!2377 = !DILocation(line: 0, scope: !143)
!2378 = distinct !DIAssignID()
!2379 = !DILocation(line: 876, column: 5, scope: !143)
!2380 = !DILocation(line: 877, column: 14, scope: !2381, atomGroup: 1, atomRank: 2)
!2381 = distinct !DILexicalBlock(scope: !143, file: !6, line: 877, column: 9)
!2382 = !DILocation(line: 877, column: 14, scope: !2381, atomGroup: 1, atomRank: 1)
!2383 = !DILocation(line: 882, column: 42, scope: !143)
!2384 = !DILocation(line: 882, column: 31, scope: !143, atomGroup: 3, atomRank: 3)
!2385 = !DILocation(line: 882, column: 31, scope: !143, atomGroup: 3, atomRank: 2)
!2386 = !DILocation(line: 883, column: 60, scope: !143, atomGroup: 4, atomRank: 2)
!2387 = !DILocation(line: 885, column: 18, scope: !143)
!2388 = !DILocation(line: 885, column: 30, scope: !143)
!2389 = !DILocation(line: 885, column: 28, scope: !143, atomGroup: 6, atomRank: 2)
!2390 = !DILocation(line: 886, column: 18, scope: !2391, atomGroup: 7, atomRank: 2)
!2391 = distinct !DILexicalBlock(scope: !143, file: !6, line: 886, column: 9)
!2392 = !DILocation(line: 886, column: 22, scope: !2391, atomGroup: 7, atomRank: 1)
!2393 = !DILocation(line: 887, column: 19, scope: !2394)
!2394 = distinct !DILexicalBlock(scope: !143, file: !6, line: 887, column: 9)
!2395 = !DILocation(line: 887, column: 16, scope: !2394, atomGroup: 10, atomRank: 2)
!2396 = !DILocation(line: 887, column: 16, scope: !2394, atomGroup: 10, atomRank: 1)
!2397 = !DILocation(line: 888, column: 16, scope: !143, atomGroup: 12, atomRank: 1)
!2398 = !DILocation(line: 889, column: 25, scope: !143, atomGroup: 14, atomRank: 2)
!2399 = !DILocation(line: 889, column: 25, scope: !143, atomGroup: 14, atomRank: 1)
!2400 = !DILocation(line: 890, column: 10, scope: !2401)
!2401 = distinct !DILexicalBlock(scope: !143, file: !6, line: 890, column: 9)
!2402 = !DILocation(line: 890, column: 10, scope: !2401, atomGroup: 15, atomRank: 2)
!2403 = !DILocation(line: 890, column: 20, scope: !2401, atomGroup: 15, atomRank: 1)
!2404 = !DILocation(line: 890, column: 59, scope: !2401, atomGroup: 18, atomRank: 1)
!2405 = distinct !DIAssignID()
!2406 = distinct !DIAssignID()
!2407 = !DILocation(line: 895, column: 16, scope: !2408, atomGroup: 242, atomRank: 1)
!2408 = distinct !DILexicalBlock(scope: !143, file: !6, line: 895, column: 9)
!2409 = !DILocation(line: 891, column: 9, scope: !2410, atomGroup: 19, atomRank: 2)
!2410 = distinct !DILexicalBlock(scope: !143, file: !6, line: 891, column: 9)
!2411 = !DILocation(line: 891, column: 9, scope: !2410, atomGroup: 19, atomRank: 1)
!2412 = !DILocation(line: 895, column: 16, scope: !2408, atomGroup: 24, atomRank: 1)
!2413 = !DILocation(line: 895, column: 43, scope: !2408)
!2414 = !DILocation(line: 895, column: 49, scope: !2408)
!2415 = !DILocation(line: 895, column: 31, scope: !2408)
!2416 = !DILocation(line: 895, column: 31, scope: !2408, atomGroup: 25, atomRank: 2)
!2417 = !DILocation(line: 895, column: 22, scope: !2408)
!2418 = !DILocation(line: 896, column: 43, scope: !2419)
!2419 = distinct !DILexicalBlock(scope: !143, file: !6, line: 896, column: 9)
!2420 = !DILocation(line: 896, column: 49, scope: !2419)
!2421 = !DILocation(line: 896, column: 31, scope: !2419)
!2422 = !DILocation(line: 896, column: 31, scope: !2419, atomGroup: 27, atomRank: 2)
!2423 = !DILocation(line: 896, column: 22, scope: !2419)
!2424 = !DILocation(line: 897, column: 38, scope: !2425)
!2425 = distinct !DILexicalBlock(scope: !143, file: !6, line: 897, column: 9)
!2426 = !DILocation(line: 897, column: 31, scope: !2425)
!2427 = !DILocation(line: 897, column: 31, scope: !2425, atomGroup: 29, atomRank: 2)
!2428 = !DILocation(line: 897, column: 22, scope: !2425)
!2429 = !DILocation(line: 898, column: 16, scope: !2430, atomGroup: 30, atomRank: 2)
!2430 = distinct !DILexicalBlock(scope: !143, file: !6, line: 898, column: 9)
!2431 = !DILocation(line: 898, column: 16, scope: !2430, atomGroup: 30, atomRank: 1)
!2432 = !DILocation(line: 899, column: 16, scope: !2433, atomGroup: 32, atomRank: 2)
!2433 = distinct !DILexicalBlock(scope: !143, file: !6, line: 899, column: 9)
!2434 = !DILocation(line: 899, column: 16, scope: !2433, atomGroup: 32, atomRank: 1)
!2435 = !DILocation(line: 900, column: 16, scope: !2436, atomGroup: 34, atomRank: 2)
!2436 = distinct !DILexicalBlock(scope: !143, file: !6, line: 900, column: 9)
!2437 = !DILocation(line: 900, column: 16, scope: !2436, atomGroup: 34, atomRank: 1)
!2438 = !DILocation(line: 901, column: 9, scope: !2439)
!2439 = distinct !DILexicalBlock(scope: !143, file: !6, line: 901, column: 9)
!2440 = !DILocation(line: 901, column: 17, scope: !2439, atomGroup: 36, atomRank: 2)
!2441 = !DILocation(line: 901, column: 17, scope: !2439, atomGroup: 36, atomRank: 1)
!2442 = !DILocation(line: 902, column: 40, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2439, file: !6, line: 901, column: 28)
!2444 = !DILocation(line: 902, column: 9, scope: !2443)
!2445 = !DILocation(line: 903, column: 17, scope: !2443, atomGroup: 37, atomRank: 1)
!2446 = !DILocation(line: 904, column: 5, scope: !2443)
!2447 = !DILocation(line: 908, column: 32, scope: !143, atomGroup: 40, atomRank: 1)
!2448 = !DILocation(line: 908, column: 36, scope: !143)
!2449 = !DILocation(line: 908, column: 35, scope: !143)
!2450 = !DILocation(line: 909, column: 21, scope: !143)
!2451 = !DILocation(line: 909, column: 21, scope: !143, atomGroup: 41, atomRank: 2)
!2452 = !DILocation(line: 910, column: 30, scope: !143)
!2453 = !DILocation(line: 910, column: 23, scope: !143)
!2454 = !DILocation(line: 910, column: 56, scope: !143)
!2455 = !DILocation(line: 910, column: 54, scope: !143)
!2456 = !DILocation(line: 910, column: 37, scope: !143, atomGroup: 42, atomRank: 2)
!2457 = !DILocation(line: 911, column: 18, scope: !143)
!2458 = !DILocation(line: 911, column: 39, scope: !143, atomGroup: 43, atomRank: 2)
!2459 = !DILocation(line: 912, column: 18, scope: !2460, atomGroup: 44, atomRank: 2)
!2460 = distinct !DILexicalBlock(scope: !143, file: !6, line: 912, column: 9)
!2461 = !DILocation(line: 912, column: 23, scope: !2460, atomGroup: 44, atomRank: 1)
!2462 = !DILocation(line: 913, column: 15, scope: !143, atomGroup: 48, atomRank: 1)
!2463 = !DILocation(line: 913, column: 13, scope: !143, atomGroup: 139, atomRank: 1)
!2464 = !DILocation(line: 914, column: 5, scope: !143)
!2465 = !DILocation(line: 914, column: 13, scope: !143, atomGroup: 245, atomRank: 1)
!2466 = !DILocation(line: 915, column: 16, scope: !168, atomGroup: 246, atomRank: 1)
!2467 = !DILocation(line: 913, column: 31, scope: !143)
!2468 = !DILocation(line: 913, column: 30, scope: !143)
!2469 = !DILocation(line: 913, column: 13, scope: !143, atomGroup: 47, atomRank: 1)
!2470 = !DILocation(line: 914, column: 49, scope: !143)
!2471 = !DILocation(line: 914, column: 34, scope: !143)
!2472 = !DILocation(line: 914, column: 33, scope: !143)
!2473 = !DILocation(line: 914, column: 30, scope: !143)
!2474 = !DILocation(line: 914, column: 13, scope: !143, atomGroup: 49, atomRank: 1)
!2475 = !DILocation(line: 915, column: 16, scope: !168, atomGroup: 51, atomRank: 1)
!2476 = !DILocation(line: 916, column: 25, scope: !167)
!2477 = !DILocation(line: 916, column: 38, scope: !167)
!2478 = !DILocation(line: 916, column: 38, scope: !167, atomGroup: 53, atomRank: 2)
!2479 = !DILocation(line: 0, scope: !167)
!2480 = !DILocation(line: 918, column: 20, scope: !167, atomGroup: 54, atomRank: 2)
!2481 = !DILocation(line: 919, column: 18, scope: !2482)
!2482 = distinct !DILexicalBlock(scope: !167, file: !6, line: 919, column: 13)
!2483 = !DILocation(line: 919, column: 18, scope: !2482, atomGroup: 55, atomRank: 2)
!2484 = !DILocation(line: 919, column: 18, scope: !2482, atomGroup: 55, atomRank: 1)
!2485 = !DILocation(line: 920, column: 18, scope: !2486)
!2486 = distinct !DILexicalBlock(scope: !167, file: !6, line: 920, column: 13)
!2487 = !DILocation(line: 920, column: 18, scope: !2486, atomGroup: 57, atomRank: 2)
!2488 = !DILocation(line: 920, column: 18, scope: !2486, atomGroup: 57, atomRank: 1)
!2489 = !DILocation(line: 921, column: 18, scope: !167)
!2490 = !DILocation(line: 921, column: 18, scope: !167, atomGroup: 59, atomRank: 2)
!2491 = !DILocation(line: 922, column: 22, scope: !2492, atomGroup: 60, atomRank: 2)
!2492 = distinct !DILexicalBlock(scope: !167, file: !6, line: 922, column: 13)
!2493 = !DILocation(line: 922, column: 22, scope: !2492, atomGroup: 60, atomRank: 1)
!2494 = !DILocation(line: 923, column: 33, scope: !167)
!2495 = !DILocation(line: 923, column: 32, scope: !167, atomGroup: 62, atomRank: 2)
!2496 = !DILocation(line: 923, column: 17, scope: !167, atomGroup: 62, atomRank: 1)
!2497 = !DILocation(line: 924, column: 43, scope: !167)
!2498 = !DILocation(line: 924, column: 51, scope: !167)
!2499 = !DILocation(line: 924, column: 33, scope: !167)
!2500 = !DILocation(line: 924, column: 32, scope: !167, atomGroup: 63, atomRank: 2)
!2501 = !DILocation(line: 924, column: 17, scope: !167, atomGroup: 63, atomRank: 1)
!2502 = !DILocation(line: 926, column: 5, scope: !167)
!2503 = !DILocation(line: 927, column: 9, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !143, file: !6, line: 927, column: 9)
!2505 = !DILocation(line: 927, column: 18, scope: !2504, atomGroup: 64, atomRank: 2)
!2506 = !DILocation(line: 927, column: 18, scope: !2504, atomGroup: 64, atomRank: 1)
!2507 = !DILocation(line: 928, column: 19, scope: !143, atomGroup: 67, atomRank: 2)
!2508 = !DILocation(line: 927, column: 48, scope: !2509)
!2509 = distinct !DILexicalBlock(scope: !2504, file: !6, line: 927, column: 24)
!2510 = !DILocation(line: 927, column: 56, scope: !2509)
!2511 = !DILocation(line: 927, column: 49, scope: !2509, atomGroup: 65, atomRank: 2)
!2512 = !DILocation(line: 927, column: 34, scope: !2509, atomGroup: 65, atomRank: 1)
!2513 = !DILocation(line: 927, column: 94, scope: !2509, atomGroup: 66, atomRank: 2)
!2514 = !DILocation(line: 927, column: 80, scope: !2509, atomGroup: 66, atomRank: 1)
!2515 = !DILocation(line: 927, column: 97, scope: !2509)
!2516 = !DILocation(line: 928, column: 33, scope: !143, atomGroup: 67, atomRank: 2)
!2517 = !DILocation(line: 928, column: 5, scope: !143)
!2518 = !DILocation(line: 928, column: 18, scope: !143, atomGroup: 67, atomRank: 1)
!2519 = distinct !DIAssignID()
!2520 = !DILocation(line: 928, column: 18, scope: !143)
!2521 = distinct !DIAssignID()
!2522 = distinct !DIAssignID()
!2523 = distinct !DIAssignID()
!2524 = !DILocation(line: 929, column: 5, scope: !143)
!2525 = !DILocation(line: 929, column: 39, scope: !143, atomGroup: 68, atomRank: 1)
!2526 = distinct !DIAssignID()
!2527 = !DILocation(line: 930, column: 5, scope: !143)
!2528 = !DILocation(line: 931, column: 22, scope: !143)
!2529 = !DILocation(line: 931, column: 24, scope: !143, atomGroup: 70, atomRank: 2)
!2530 = !DILocation(line: 931, column: 31, scope: !143, atomGroup: 70, atomRank: 1)
!2531 = !DILocation(line: 932, column: 5, scope: !143)
!2532 = !DILocation(line: 932, column: 13, scope: !143, atomGroup: 72, atomRank: 1)
!2533 = !DILocation(line: 933, column: 9, scope: !192, atomGroup: 73, atomRank: 1)
!2534 = !DILocation(line: 940, column: 43, scope: !143, atomGroup: 247, atomRank: 1)
!2535 = !DILocation(line: 940, column: 5, scope: !143)
!2536 = !DILocation(line: 940, column: 41, scope: !143, atomGroup: 248, atomRank: 1)
!2537 = !DILocation(line: 941, column: 16, scope: !2538, atomGroup: 249, atomRank: 1)
!2538 = distinct !DILexicalBlock(scope: !143, file: !6, line: 941, column: 9)
!2539 = !DILocation(line: 935, column: 30, scope: !191, atomGroup: 74, atomRank: 2)
!2540 = !DILocation(line: 0, scope: !191)
!2541 = !DILocation(line: 936, column: 26, scope: !191)
!2542 = !DILocation(line: 936, column: 35, scope: !191, atomGroup: 75, atomRank: 2)
!2543 = !DILocation(line: 936, column: 17, scope: !191, atomGroup: 75, atomRank: 1)
!2544 = !DILocation(line: 937, column: 13, scope: !2545)
!2545 = distinct !DILexicalBlock(scope: !191, file: !6, line: 937, column: 13)
!2546 = !DILocation(line: 937, column: 29, scope: !2545, atomGroup: 76, atomRank: 2)
!2547 = !DILocation(line: 937, column: 29, scope: !2545, atomGroup: 76, atomRank: 1)
!2548 = !DILocation(line: 938, column: 21, scope: !2549, atomGroup: 78, atomRank: 2)
!2549 = distinct !DILexicalBlock(scope: !191, file: !6, line: 938, column: 13)
!2550 = !DILocation(line: 938, column: 21, scope: !2549, atomGroup: 78, atomRank: 1)
!2551 = !DILocation(line: 938, column: 40, scope: !2549, atomGroup: 79, atomRank: 1)
!2552 = !DILocation(line: 938, column: 32, scope: !2549)
!2553 = !DILocation(line: 940, column: 43, scope: !143, atomGroup: 81, atomRank: 1)
!2554 = !DILocation(line: 940, column: 41, scope: !143, atomGroup: 80, atomRank: 1)
!2555 = !DILocation(line: 941, column: 16, scope: !2538, atomGroup: 82, atomRank: 1)
!2556 = !DILocation(line: 941, column: 87, scope: !2538)
!2557 = !DILocation(line: 941, column: 95, scope: !2538, atomGroup: 84, atomRank: 2)
!2558 = !DILocation(line: 941, column: 85, scope: !2538, atomGroup: 84, atomRank: 1)
!2559 = !DILocation(line: 941, column: 49, scope: !2538)
!2560 = !DILocation(line: 943, column: 9, scope: !195)
!2561 = !DILocation(line: 943, column: 18, scope: !195, atomGroup: 85, atomRank: 2)
!2562 = !DILocation(line: 943, column: 18, scope: !195, atomGroup: 85, atomRank: 1)
!2563 = !DILocation(line: 944, column: 37, scope: !194, atomGroup: 86, atomRank: 3)
!2564 = !DILocation(line: 944, column: 37, scope: !194, atomGroup: 86, atomRank: 2)
!2565 = !DILocation(line: 0, scope: !194)
!2566 = !DILocation(line: 945, column: 63, scope: !194, atomGroup: 87, atomRank: 2)
!2567 = !DILocation(line: 946, column: 14, scope: !199)
!2568 = !DILocation(line: 946, column: 24, scope: !199, atomGroup: 88, atomRank: 2)
!2569 = !DILocation(line: 946, column: 29, scope: !199, atomGroup: 88, atomRank: 1)
!2570 = !DILocation(line: 0, scope: !198)
!2571 = !DILocation(line: 949, column: 26, scope: !198)
!2572 = !DILocation(line: 949, column: 26, scope: !198, atomGroup: 92, atomRank: 2)
!2573 = !DILocation(line: 950, column: 27, scope: !203, atomGroup: 93, atomRank: 1)
!2574 = !DILocation(line: 951, column: 44, scope: !202, atomGroup: 94, atomRank: 3)
!2575 = !DILocation(line: 951, column: 44, scope: !202, atomGroup: 94, atomRank: 2)
!2576 = !DILocation(line: 0, scope: !202)
!2577 = !DILocation(line: 951, column: 94, scope: !202, atomGroup: 95, atomRank: 3)
!2578 = !DILocation(line: 951, column: 94, scope: !202, atomGroup: 95, atomRank: 2)
!2579 = !DILocation(line: 952, column: 21, scope: !207, atomGroup: 96, atomRank: 2)
!2580 = !DILocation(line: 952, column: 26, scope: !207, atomGroup: 96, atomRank: 1)
!2581 = !DILocation(line: 953, column: 64, scope: !206)
!2582 = !DILocation(line: 953, column: 71, scope: !206)
!2583 = !DILocation(line: 953, column: 70, scope: !206)
!2584 = !DILocation(line: 953, column: 30, scope: !206, atomGroup: 98, atomRank: 2)
!2585 = !DILocation(line: 0, scope: !206)
!2586 = !DILocation(line: 954, column: 65, scope: !206)
!2587 = !DILocation(line: 954, column: 72, scope: !206)
!2588 = !DILocation(line: 954, column: 71, scope: !206)
!2589 = !DILocation(line: 954, column: 30, scope: !206, atomGroup: 99, atomRank: 2)
!2590 = !DILocation(line: 955, column: 33, scope: !206, atomGroup: 101, atomRank: 2)
!2591 = !DILocation(line: 955, column: 30, scope: !206, atomGroup: 101, atomRank: 1)
!2592 = !DILocation(line: 956, column: 17, scope: !206)
!2593 = !DILocation(line: 958, column: 26, scope: !2594)
!2594 = distinct !DILexicalBlock(scope: !198, file: !6, line: 958, column: 17)
!2595 = !DILocation(line: 958, column: 24, scope: !2594, atomGroup: 102, atomRank: 2)
!2596 = !DILocation(line: 958, column: 31, scope: !2594, atomGroup: 102, atomRank: 1)
!2597 = !DILocation(line: 958, column: 54, scope: !2594)
!2598 = !DILocation(line: 958, column: 47, scope: !2594)
!2599 = !DILocation(line: 958, column: 41, scope: !2594, atomGroup: 103, atomRank: 2)
!2600 = !DILocation(line: 958, column: 31, scope: !2594, atomGroup: 103, atomRank: 1)
!2601 = !DILocation(line: 958, column: 74, scope: !2594, atomGroup: 104, atomRank: 2)
!2602 = !DILocation(line: 958, column: 68, scope: !2594, atomGroup: 104, atomRank: 1)
!2603 = !DILocation(line: 958, column: 58, scope: !2594)
!2604 = !DILocation(line: 960, column: 9, scope: !194)
!2605 = !DILocation(line: 960, column: 9, scope: !194, atomGroup: 105, atomRank: 2)
!2606 = !DILocation(line: 960, column: 9, scope: !194, atomGroup: 105, atomRank: 1)
!2607 = !DILocation(line: 961, column: 28, scope: !194)
!2608 = !DILocation(line: 961, column: 36, scope: !194)
!2609 = !DILocation(line: 961, column: 29, scope: !194, atomGroup: 106, atomRank: 2)
!2610 = !DILocation(line: 961, column: 14, scope: !194, atomGroup: 106, atomRank: 1)
!2611 = !DILocation(line: 961, column: 71, scope: !194, atomGroup: 107, atomRank: 2)
!2612 = !DILocation(line: 961, column: 52, scope: !194)
!2613 = !DILocation(line: 961, column: 57, scope: !194, atomGroup: 107, atomRank: 1)
!2614 = !DILocation(line: 962, column: 17, scope: !194, atomGroup: 108, atomRank: 1)
!2615 = distinct !DIAssignID()
!2616 = !DILocation(line: 962, column: 35, scope: !194, atomGroup: 109, atomRank: 2)
!2617 = !DILocation(line: 962, column: 33, scope: !194, atomGroup: 109, atomRank: 1)
!2618 = distinct !DIAssignID()
!2619 = !DILocation(line: 962, column: 49, scope: !194, atomGroup: 110, atomRank: 1)
!2620 = distinct !DIAssignID()
!2621 = !DILocation(line: 963, column: 9, scope: !194)
!2622 = !DILocation(line: 964, column: 21, scope: !194)
!2623 = !DILocation(line: 964, column: 23, scope: !194, atomGroup: 112, atomRank: 2)
!2624 = !DILocation(line: 964, column: 30, scope: !194, atomGroup: 112, atomRank: 1)
!2625 = !DILocation(line: 964, column: 67, scope: !194)
!2626 = !DILocation(line: 964, column: 65, scope: !194, atomGroup: 111, atomRank: 2)
!2627 = !DILocation(line: 964, column: 9, scope: !194)
!2628 = !DILocation(line: 964, column: 14, scope: !194, atomGroup: 111, atomRank: 1)
!2629 = !DILocation(line: 965, column: 13, scope: !2630)
!2630 = distinct !DILexicalBlock(scope: !194, file: !6, line: 965, column: 13)
!2631 = !DILocation(line: 965, column: 23, scope: !2630, atomGroup: 114, atomRank: 2)
!2632 = !DILocation(line: 965, column: 23, scope: !2630, atomGroup: 114, atomRank: 1)
!2633 = !DILocation(line: 965, column: 34, scope: !2630, atomGroup: 115, atomRank: 2)
!2634 = !DILocation(line: 965, column: 34, scope: !2630, atomGroup: 115, atomRank: 1)
!2635 = !DILocation(line: 965, column: 29, scope: !2630)
!2636 = !DILocation(line: 966, column: 9, scope: !194)
!2637 = !DILocation(line: 966, column: 47, scope: !194, atomGroup: 116, atomRank: 1)
!2638 = !DILocation(line: 967, column: 45, scope: !194, atomGroup: 117, atomRank: 1)
!2639 = !DILocation(line: 968, column: 9, scope: !194)
!2640 = !DILocation(line: 969, column: 5, scope: !194)
!2641 = !DILocation(line: 970, column: 5, scope: !143)
!2642 = !DILocation(line: 971, column: 22, scope: !143, atomGroup: 118, atomRank: 2)
!2643 = !DILocation(line: 974, column: 9, scope: !2644, atomGroup: 119, atomRank: 1)
!2644 = distinct !DILexicalBlock(scope: !143, file: !6, line: 974, column: 9)
!2645 = !DILocation(line: 975, column: 19, scope: !143, atomGroup: 122, atomRank: 2)
!2646 = !DILocation(line: 975, column: 26, scope: !143, atomGroup: 122, atomRank: 1)
!2647 = !DILocation(line: 976, column: 16, scope: !2648, atomGroup: 124, atomRank: 1)
!2648 = distinct !DILexicalBlock(scope: !143, file: !6, line: 976, column: 9)
!2649 = !DILocation(line: 977, column: 24, scope: !143)
!2650 = !DILocation(line: 977, column: 5, scope: !143)
!2651 = !DILocation(line: 978, column: 31, scope: !212, atomGroup: 128, atomRank: 2)
!2652 = !DILocation(line: 0, scope: !212)
!2653 = !DILocation(line: 978, column: 64, scope: !212)
!2654 = !DILocation(line: 978, column: 78, scope: !212)
!2655 = !DILocation(line: 978, column: 71, scope: !212, atomGroup: 129, atomRank: 2)
!2656 = !DILocation(line: 978, column: 118, scope: !212)
!2657 = !DILocation(line: 978, column: 130, scope: !212)
!2658 = !DILocation(line: 978, column: 145, scope: !212)
!2659 = !DILocation(line: 978, column: 144, scope: !212)
!2660 = !DILocation(line: 978, column: 125, scope: !212, atomGroup: 130, atomRank: 2)
!2661 = !DILocation(line: 978, column: 165, scope: !212)
!2662 = !DILocation(line: 979, column: 9, scope: !217)
!2663 = !DILocation(line: 979, column: 18, scope: !217, atomGroup: 131, atomRank: 2)
!2664 = !DILocation(line: 979, column: 18, scope: !217, atomGroup: 131, atomRank: 1)
!2665 = !DILocation(line: 980, column: 60, scope: !216)
!2666 = !DILocation(line: 980, column: 80, scope: !216, atomGroup: 132, atomRank: 3)
!2667 = !DILocation(line: 980, column: 36, scope: !216, atomGroup: 132, atomRank: 2)
!2668 = !DILocation(line: 0, scope: !216)
!2669 = !DILocation(line: 981, column: 17, scope: !216)
!2670 = !DILocation(line: 981, column: 24, scope: !216)
!2671 = !DILocation(line: 981, column: 23, scope: !216, atomGroup: 133, atomRank: 2)
!2672 = !DILocation(line: 982, column: 15, scope: !2673, atomGroup: 134, atomRank: 2)
!2673 = distinct !DILexicalBlock(scope: !216, file: !6, line: 982, column: 13)
!2674 = !DILocation(line: 982, column: 24, scope: !2673, atomGroup: 134, atomRank: 1)
!2675 = !DILocation(line: 983, column: 22, scope: !216, atomGroup: 137, atomRank: 2)
!2676 = !DILocation(line: 984, column: 40, scope: !216)
!2677 = !DILocation(line: 984, column: 55, scope: !216)
!2678 = !DILocation(line: 984, column: 48, scope: !216)
!2679 = !DILocation(line: 984, column: 82, scope: !216)
!2680 = !DILocation(line: 984, column: 9, scope: !216)
!2681 = !DILocation(line: 985, column: 5, scope: !216)
!2682 = !DILocation(line: 986, column: 5, scope: !143)
!2683 = !DILocation(line: 987, column: 5, scope: !143)
!2684 = !DILocation(line: 988, column: 5, scope: !143)
!2685 = !DILocation(line: 989, column: 1, scope: !143)
!2686 = !DILocation(line: 989, column: 1, scope: !143, atomGroup: 138, atomRank: 1)
!2687 = distinct !DISubprogram(name: "SimVisit", scope: !6, file: !6, line: 799, type: !144, scopeLine: 799, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2688, keyInstructions: true)
!2688 = !{!2689, !2690, !2691, !2692, !2693, !2694, !2697, !2700, !2704, !2706, !2711, !2713, !2714}
!2689 = !DILocalVariable(name: "face", arg: 1, scope: !2687, file: !6, line: 799, type: !33)
!2690 = !DILocalVariable(name: "event", arg: 2, scope: !2687, file: !6, line: 799, type: !33)
!2691 = !DILocalVariable(name: "action", arg: 3, scope: !2687, file: !6, line: 799, type: !33)
!2692 = !DILocalVariable(name: "stage", scope: !2687, file: !6, line: 800, type: !33)
!2693 = !DILocalVariable(name: "start", scope: !2687, file: !6, line: 805, type: !33)
!2694 = !DILocalVariable(name: "rot", scope: !2695, file: !6, line: 814, type: !171)
!2695 = distinct !DILexicalBlock(scope: !2696, file: !6, line: 812, column: 44)
!2696 = distinct !DILexicalBlock(scope: !2687, file: !6, line: 812, column: 9)
!2697 = !DILocalVariable(name: "chara", scope: !2698, file: !6, line: 818, type: !33)
!2698 = distinct !DILexicalBlock(scope: !2699, file: !6, line: 817, column: 20)
!2699 = distinct !DILexicalBlock(scope: !2687, file: !6, line: 817, column: 9)
!2700 = !DILocalVariable(name: "__r2l16", scope: !2701, file: !6, line: 820, type: !32)
!2701 = distinct !DILexicalBlock(scope: !2702, file: !6, line: 820, column: 14)
!2702 = distinct !DILexicalBlock(scope: !2703, file: !6, line: 819, column: 25)
!2703 = distinct !DILexicalBlock(scope: !2698, file: !6, line: 819, column: 13)
!2704 = !DILocalVariable(name: "__r2l17", scope: !2701, file: !6, line: 820, type: !2705)
!2705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!2706 = !DILocalVariable(name: "guest", scope: !2707, file: !6, line: 829, type: !13)
!2707 = distinct !DILexicalBlock(scope: !2708, file: !6, line: 828, column: 32)
!2708 = distinct !DILexicalBlock(scope: !2709, file: !6, line: 828, column: 17)
!2709 = distinct !DILexicalBlock(scope: !2710, file: !6, line: 826, column: 32)
!2710 = distinct !DILexicalBlock(scope: !2698, file: !6, line: 826, column: 13)
!2711 = !DILocalVariable(name: "__r2l18", scope: !2712, file: !6, line: 835, type: !33)
!2712 = distinct !DILexicalBlock(scope: !2687, file: !6, line: 835, column: 6)
!2713 = !DILocalVariable(name: "__r2l19", scope: !2712, file: !6, line: 835, type: !33)
!2714 = !DILocalVariable(name: "__r2l20", scope: !2712, file: !6, line: 835, type: !33)
!2715 = distinct !DIAssignID()
!2716 = !DILocation(line: 0, scope: !2695)
!2717 = !DILocation(line: 0, scope: !2687)
!2718 = !DILocation(line: 800, column: 22, scope: !2687, atomGroup: 2, atomRank: 2)
!2719 = !DILocation(line: 800, column: 26, scope: !2687, atomGroup: 2, atomRank: 1)
!2720 = !DILocalVariable(name: "face", arg: 1, scope: !2721, file: !6, line: 746, type: !33)
!2721 = distinct !DISubprogram(name: "SimVisitStage", scope: !6, file: !6, line: 746, type: !847, scopeLine: 746, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2722, keyInstructions: true)
!2722 = !{!2720, !2723, !2724, !2727, !2731}
!2723 = !DILocalVariable(name: "event", arg: 2, scope: !2721, file: !6, line: 746, type: !33)
!2724 = !DILocalVariable(name: "id", scope: !2725, file: !6, line: 748, type: !33)
!2725 = distinct !DILexicalBlock(scope: !2726, file: !6, line: 747, column: 20)
!2726 = distinct !DILexicalBlock(scope: !2721, file: !6, line: 747, column: 9)
!2727 = !DILocalVariable(name: "__r2l14", scope: !2728, file: !6, line: 749, type: !2120)
!2728 = distinct !DILexicalBlock(scope: !2729, file: !6, line: 749, column: 19)
!2729 = distinct !DILexicalBlock(scope: !2730, file: !6, line: 749, column: 17)
!2730 = distinct !DILexicalBlock(scope: !2725, file: !6, line: 748, column: 9)
!2731 = !DILocalVariable(name: "__r2l15", scope: !2728, file: !6, line: 749, type: !914)
!2732 = !DILocation(line: 0, scope: !2721, inlinedAt: !2733)
!2733 = distinct !DILocation(line: 800, column: 55, scope: !2687)
!2734 = !DILocation(line: 747, column: 14, scope: !2726, inlinedAt: !2733, atomGroup: 1, atomRank: 1)
!2735 = !DILocation(line: 0, scope: !2725, inlinedAt: !2733)
!2736 = !DILocation(line: 748, column: 36, scope: !2730, inlinedAt: !2733)
!2737 = !DILocation(line: 748, column: 29, scope: !2730, inlinedAt: !2733, atomGroup: 237, atomRank: 1)
!2738 = !DILocation(line: 748, column: 9, scope: !2725, inlinedAt: !2733, atomGroup: 238, atomRank: 1)
!2739 = !DILocation(line: 0, scope: !2728, inlinedAt: !2733)
!2740 = !DILocation(line: 749, column: 91, scope: !2728, inlinedAt: !2733, atomGroup: 6, atomRank: 2)
!2741 = !DILocation(line: 749, column: 113, scope: !2728, inlinedAt: !2733)
!2742 = !DILocation(line: 749, column: 18, scope: !2729, inlinedAt: !2733, atomGroup: 7, atomRank: 2)
!2743 = !DILocation(line: 749, column: 17, scope: !2729, inlinedAt: !2733, atomGroup: 7, atomRank: 1)
!2744 = !DILocation(line: 748, column: 56, scope: !2730, inlinedAt: !2733, atomGroup: 9, atomRank: 2)
!2745 = !DILocation(line: 748, column: 29, scope: !2730, inlinedAt: !2733, atomGroup: 3, atomRank: 1)
!2746 = !DILocation(line: 748, column: 9, scope: !2725, inlinedAt: !2733, atomGroup: 4, atomRank: 1)
!2747 = distinct !{!2747, !2748, !2749}
!2748 = !DILocation(line: 748, column: 9, scope: !2725, inlinedAt: !2733)
!2749 = !DILocation(line: 749, column: 150, scope: !2725, inlinedAt: !2733)
!2750 = !DILocation(line: 753, column: 20, scope: !2751, inlinedAt: !2733, atomGroup: 15, atomRank: 1)
!2751 = distinct !DILexicalBlock(scope: !2721, file: !6, line: 753, column: 9)
!2752 = !DILocation(line: 754, column: 33, scope: !2753, inlinedAt: !2733)
!2753 = distinct !DILexicalBlock(scope: !2721, file: !6, line: 754, column: 9)
!2754 = !DILocation(line: 754, column: 27, scope: !2753, inlinedAt: !2733, atomGroup: 17, atomRank: 2)
!2755 = !DILocation(line: 754, column: 20, scope: !2753, inlinedAt: !2733, atomGroup: 17, atomRank: 1)
!2756 = !DILocation(line: 756, column: 20, scope: !2757, inlinedAt: !2733, atomGroup: 23, atomRank: 1)
!2757 = distinct !DILexicalBlock(scope: !2721, file: !6, line: 756, column: 9)
!2758 = !DILocation(line: 757, column: 20, scope: !2759, inlinedAt: !2733, atomGroup: 25, atomRank: 1)
!2759 = distinct !DILexicalBlock(scope: !2721, file: !6, line: 757, column: 9)
!2760 = !DILocation(line: 758, column: 5, scope: !2721, inlinedAt: !2733, atomGroup: 26, atomRank: 1)
!2761 = !DILocation(line: 759, column: 1, scope: !2721, inlinedAt: !2733, atomGroup: 27, atomRank: 1)
!2762 = !DILocation(line: 800, column: 17, scope: !2687, atomGroup: 1, atomRank: 2)
!2763 = !DILocation(line: 801, column: 17, scope: !2764)
!2764 = distinct !DILexicalBlock(scope: !2687, file: !6, line: 801, column: 9)
!2765 = !DILocation(line: 801, column: 14, scope: !2764, atomGroup: 4, atomRank: 2)
!2766 = !DILocation(line: 801, column: 14, scope: !2764, atomGroup: 4, atomRank: 1)
!2767 = !DILocation(line: 802, column: 9, scope: !2768)
!2768 = distinct !DILexicalBlock(scope: !2764, file: !6, line: 801, column: 28)
!2769 = !DILocation(line: 803, column: 9, scope: !2768, atomGroup: 5, atomRank: 1)
!2770 = !DILocation(line: 805, column: 17, scope: !2687, atomGroup: 6, atomRank: 2)
!2771 = !DILocation(line: 739, column: 9, scope: !2772, inlinedAt: !2774)
!2772 = distinct !DILexicalBlock(scope: !2773, file: !6, line: 739, column: 9)
!2773 = distinct !DISubprogram(name: "SimVisitClear", scope: !6, file: !6, line: 738, type: !592, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2774 = distinct !DILocation(line: 806, column: 5, scope: !2687)
!2775 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !2774, atomGroup: 1, atomRank: 2)
!2776 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !2774, atomGroup: 1, atomRank: 1)
!2777 = !DILocation(line: 739, column: 24, scope: !2772, inlinedAt: !2774)
!2778 = !DILocation(line: 740, column: 14, scope: !2773, inlinedAt: !2774, atomGroup: 2, atomRank: 1)
!2779 = !DILocation(line: 741, column: 5, scope: !2773, inlinedAt: !2774)
!2780 = !DILocation(line: 807, column: 15, scope: !2687, atomGroup: 7, atomRank: 1)
!2781 = !DILocation(line: 808, column: 5, scope: !2687)
!2782 = !DILocation(line: 809, column: 35, scope: !2687, atomGroup: 9, atomRank: 1)
!2783 = !DILocation(line: 809, column: 19, scope: !2687, atomGroup: 8, atomRank: 1)
!2784 = !DILocation(line: 810, column: 17, scope: !2687, atomGroup: 10, atomRank: 1)
!2785 = !DILocation(line: 811, column: 15, scope: !2687, atomGroup: 11, atomRank: 1)
!2786 = !DILocation(line: 812, column: 14, scope: !2696, atomGroup: 12, atomRank: 2)
!2787 = !DILocation(line: 812, column: 19, scope: !2696, atomGroup: 12, atomRank: 1)
!2788 = !DILocation(line: 814, column: 9, scope: !2695)
!2789 = !DILocation(line: 815, column: 9, scope: !2695)
!2790 = !DILocation(line: 816, column: 5, scope: !2696)
!2791 = !DILocation(line: 817, column: 14, scope: !2699, atomGroup: 14, atomRank: 1)
!2792 = !DILocation(line: 818, column: 21, scope: !2698, atomGroup: 16, atomRank: 1)
!2793 = !DILocation(line: 818, column: 21, scope: !2698, atomGroup: 258, atomRank: 1)
!2794 = !DILocation(line: 0, scope: !2698)
!2795 = !DILocation(line: 0, scope: !346, inlinedAt: !2796)
!2796 = distinct !DILocation(line: 820, column: 39, scope: !2701)
!2797 = !DILocation(line: 114, column: 63, scope: !346, inlinedAt: !2796)
!2798 = !DILocation(line: 114, column: 74, scope: !346, inlinedAt: !2796)
!2799 = !DILocation(line: 114, column: 12, scope: !346, inlinedAt: !2796, atomGroup: 1, atomRank: 2)
!2800 = !DILocation(line: 0, scope: !2701)
!2801 = !DILocation(line: 820, column: 109, scope: !2701)
!2802 = !DILocation(line: 821, column: 13, scope: !2702)
!2803 = !DILocation(line: 821, column: 21, scope: !2702)
!2804 = !DILocation(line: 821, column: 20, scope: !2702)
!2805 = !DILocation(line: 821, column: 13, scope: !2702, atomGroup: 23, atomRank: 1)
!2806 = !DILocation(line: 823, column: 75, scope: !2807)
!2807 = distinct !DILexicalBlock(scope: !2703, file: !6, line: 822, column: 16)
!2808 = !DILocation(line: 823, column: 91, scope: !2807, atomGroup: 25, atomRank: 1)
!2809 = !DILocation(line: 823, column: 57, scope: !2807, atomGroup: 24, atomRank: 3)
!2810 = !DILocation(line: 823, column: 33, scope: !2807, atomGroup: 24, atomRank: 2)
!2811 = !DILocation(line: 823, column: 31, scope: !2807, atomGroup: 24, atomRank: 1)
!2812 = !DILocation(line: 824, column: 30, scope: !2807, atomGroup: 27, atomRank: 1)
!2813 = !DILocation(line: 826, column: 27, scope: !2710)
!2814 = !DILocation(line: 826, column: 13, scope: !2710, atomGroup: 28, atomRank: 2)
!2815 = !DILocation(line: 826, column: 13, scope: !2710, atomGroup: 28, atomRank: 1)
!2816 = !DILocation(line: 827, column: 24, scope: !2709, atomGroup: 29, atomRank: 2)
!2817 = !DILocation(line: 827, column: 22, scope: !2709, atomGroup: 29, atomRank: 1)
!2818 = !DILocation(line: 828, column: 26, scope: !2708, atomGroup: 30, atomRank: 2)
!2819 = !DILocation(line: 828, column: 26, scope: !2708, atomGroup: 30, atomRank: 1)
!2820 = !DILocation(line: 829, column: 45, scope: !2707, atomGroup: 31, atomRank: 3)
!2821 = !DILocation(line: 829, column: 45, scope: !2707, atomGroup: 31, atomRank: 2)
!2822 = !DILocation(line: 0, scope: !2707)
!2823 = !DILocation(line: 830, column: 18, scope: !2707)
!2824 = !DILocation(line: 830, column: 61, scope: !2707)
!2825 = !DILocation(line: 830, column: 61, scope: !2707, atomGroup: 32, atomRank: 2)
!2826 = !DILocation(line: 830, column: 61, scope: !2707, atomGroup: 32, atomRank: 1)
!2827 = !DILocation(line: 831, column: 51, scope: !2707)
!2828 = !DILocation(line: 831, column: 46, scope: !2707)
!2829 = !DILocation(line: 831, column: 17, scope: !2707)
!2830 = !DILocation(line: 832, column: 13, scope: !2707)
!2831 = !DILocation(line: 835, column: 31, scope: !2712)
!2832 = !DILocation(line: 835, column: 46, scope: !2712, atomGroup: 33, atomRank: 2)
!2833 = !DILocation(line: 0, scope: !2712)
!2834 = !DILocation(line: 835, column: 78, scope: !2712, atomGroup: 34, atomRank: 2)
!2835 = !DILocation(line: 835, column: 126, scope: !2712)
!2836 = !DILocation(line: 836, column: 1, scope: !2687)
!2837 = !DILocation(line: 836, column: 1, scope: !2687, atomGroup: 36, atomRank: 1)
!2838 = !DISubprogram(name: "BtlObjAnim_PlayAuto", scope: !6, file: !6, line: 878, type: !2839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2839 = !DISubroutineType(types: !2840)
!2840 = !{null, !792, !33, !33}
!2841 = !DISubprogram(name: "Port_Setting", scope: !6, file: !6, line: 905, type: !2842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2842 = !DISubroutineType(types: !2843)
!2843 = !{!33, !914, !33}
!2844 = !DISubprogram(name: "Port_Pad", scope: !2845, file: !2845, line: 137, type: !2846, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2845 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bulma-ref")
!2846 = !DISubroutineType(types: !2847)
!2847 = !{!2848, !32}
!2848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2849, size: 64)
!2849 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !2845, line: 129, baseType: !2850)
!2850 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !2845, line: 93, size: 3584, align: 128, elements: !2851)
!2851 = !{!2852, !2856, !2857, !2858, !2859, !2860, !2861, !2865, !2866, !2867, !2869, !2871, !2872, !2873, !2874, !2875, !2876, !2877, !2878, !2879, !2880, !2881, !2882, !2886, !2887, !2888, !2889, !2890, !2891, !2892, !2893, !2894, !2895, !2896, !2897}
!2852 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !2850, file: !2845, line: 94, baseType: !2853, size: 2048)
!2853 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 2048, elements: !2854)
!2854 = !{!2855}
!2855 = !DISubrange(count: 256)
!2856 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !2850, file: !2845, line: 95, baseType: !32, size: 32, offset: 2048)
!2857 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2850, file: !2845, line: 96, baseType: !32, size: 32, offset: 2080)
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !2850, file: !2845, line: 97, baseType: !32, size: 32, offset: 2112)
!2859 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !2850, file: !2845, line: 98, baseType: !379, size: 32, offset: 2144)
!2860 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !2850, file: !2845, line: 99, baseType: !32, size: 32, offset: 2176)
!2861 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !2850, file: !2845, line: 100, baseType: !2862, size: 144, offset: 2208)
!2862 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 144, elements: !2863)
!2863 = !{!2864}
!2864 = !DISubrange(count: 18)
!2865 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !2850, file: !2845, line: 101, baseType: !32, size: 32, offset: 2368)
!2866 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !2850, file: !2845, line: 102, baseType: !67, size: 16, offset: 2400)
!2867 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !2850, file: !2845, line: 103, baseType: !2868, size: 16, offset: 2416)
!2868 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 16, elements: !106)
!2869 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !2850, file: !2845, line: 104, baseType: !2870, size: 64, offset: 2432)
!2870 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 64, elements: !106)
!2871 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !2850, file: !2845, line: 105, baseType: !2870, size: 64, offset: 2496)
!2872 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !2850, file: !2845, line: 106, baseType: !32, size: 32, offset: 2560)
!2873 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !2850, file: !2845, line: 107, baseType: !32, size: 32, offset: 2592)
!2874 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !2850, file: !2845, line: 108, baseType: !18, size: 32, offset: 2624)
!2875 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !2850, file: !2845, line: 109, baseType: !18, size: 32, offset: 2656)
!2876 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !2850, file: !2845, line: 110, baseType: !18, size: 32, offset: 2688)
!2877 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !2850, file: !2845, line: 111, baseType: !18, size: 32, offset: 2720)
!2878 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !2850, file: !2845, line: 112, baseType: !32, size: 32, offset: 2752)
!2879 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !2850, file: !2845, line: 113, baseType: !18, size: 32, offset: 2784)
!2880 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !2850, file: !2845, line: 114, baseType: !46, size: 32, offset: 2816)
!2881 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !2850, file: !2845, line: 115, baseType: !32, size: 32, offset: 2848)
!2882 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !2850, file: !2845, line: 116, baseType: !2883, size: 192, offset: 2880)
!2883 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 192, elements: !2884)
!2884 = !{!2885}
!2885 = !DISubrange(count: 24)
!2886 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !2850, file: !2845, line: 117, baseType: !32, size: 32, offset: 3072)
!2887 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !2850, file: !2845, line: 118, baseType: !32, size: 32, offset: 3104)
!2888 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !2850, file: !2845, line: 119, baseType: !18, size: 32, offset: 3136)
!2889 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !2850, file: !2845, line: 120, baseType: !18, size: 32, offset: 3168)
!2890 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !2850, file: !2845, line: 121, baseType: !18, size: 32, offset: 3200)
!2891 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !2850, file: !2845, line: 122, baseType: !32, size: 32, offset: 3232)
!2892 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !2850, file: !2845, line: 123, baseType: !18, size: 32, offset: 3264)
!2893 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !2850, file: !2845, line: 124, baseType: !32, size: 32, offset: 3296)
!2894 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !2850, file: !2845, line: 125, baseType: !32, size: 32, offset: 3328)
!2895 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !2850, file: !2845, line: 126, baseType: !2870, size: 64, offset: 3360)
!2896 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !2850, file: !2845, line: 127, baseType: !2870, size: 64, offset: 3424)
!2897 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !2850, file: !2845, line: 128, baseType: !2898, size: 96, offset: 3488)
!2898 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !2899)
!2899 = !{!2900}
!2900 = !DISubrange(count: 12)
!2901 = distinct !DISubprogram(name: "Port_RefSpeaking", scope: !226, file: !226, line: 41, type: !144, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2902, keyInstructions: true)
!2902 = !{!2903, !2904, !2905, !2906, !2907, !2912, !2915, !2916, !2919}
!2903 = !DILocalVariable(name: "page", arg: 1, scope: !2901, file: !226, line: 41, type: !33)
!2904 = !DILocalVariable(name: "row", arg: 2, scope: !2901, file: !226, line: 41, type: !33)
!2905 = !DILocalVariable(name: "notice", arg: 3, scope: !2901, file: !226, line: 41, type: !33)
!2906 = !DILocalVariable(name: "line", scope: !2901, file: !226, line: 42, type: !33)
!2907 = !DILocalVariable(name: "track", scope: !2908, file: !226, line: 48, type: !33)
!2908 = distinct !DILexicalBlock(scope: !2909, file: !226, line: 47, column: 24)
!2909 = distinct !DILexicalBlock(scope: !2910, file: !226, line: 47, column: 12)
!2910 = distinct !DILexicalBlock(scope: !2911, file: !226, line: 43, column: 22)
!2911 = distinct !DILexicalBlock(scope: !2901, file: !226, line: 43, column: 8)
!2912 = !DILocalVariable(name: "data", scope: !2913, file: !226, line: 50, type: !13)
!2913 = distinct !DILexicalBlock(scope: !2914, file: !226, line: 49, column: 71)
!2914 = distinct !DILexicalBlock(scope: !2908, file: !226, line: 49, column: 16)
!2915 = !DILocalVariable(name: "offset", scope: !2913, file: !226, line: 51, type: !7)
!2916 = !DILocalVariable(name: "lip", scope: !2917, file: !226, line: 53, type: !13)
!2917 = distinct !DILexicalBlock(scope: !2918, file: !226, line: 52, column: 116)
!2918 = distinct !DILexicalBlock(scope: !2913, file: !226, line: 52, column: 20)
!2919 = !DILocalVariable(name: "keys", scope: !2917, file: !226, line: 55, type: !33)
!2920 = !DILocation(line: 0, scope: !2901)
!2921 = !DILocation(line: 42, column: 18, scope: !2901, atomGroup: 2, atomRank: 2)
!2922 = !DILocation(line: 42, column: 14, scope: !2901, atomGroup: 2, atomRank: 1)
!2923 = !DILocation(line: 43, column: 14, scope: !2911)
!2924 = !DILocation(line: 43, column: 12, scope: !2911, atomGroup: 3, atomRank: 2)
!2925 = !DILocation(line: 43, column: 12, scope: !2911, atomGroup: 3, atomRank: 1)
!2926 = !DILocation(line: 46, column: 42, scope: !2910, atomGroup: 6, atomRank: 1)
!2927 = !DILocation(line: 46, column: 30, scope: !2910, atomGroup: 5, atomRank: 1)
!2928 = !DILocation(line: 46, column: 18, scope: !2910, atomGroup: 4, atomRank: 1)
!2929 = !DILocation(line: 46, column: 52, scope: !2910, atomGroup: 7, atomRank: 1)
!2930 = !DILocation(line: 46, column: 62, scope: !2910, atomGroup: 8, atomRank: 1)
!2931 = !DILocation(line: 47, column: 12, scope: !2909)
!2932 = !DILocation(line: 47, column: 20, scope: !2909, atomGroup: 9, atomRank: 2)
!2933 = !DILocation(line: 47, column: 20, scope: !2909, atomGroup: 9, atomRank: 1)
!2934 = !DILocation(line: 48, column: 24, scope: !2908, atomGroup: 11, atomRank: 2)
!2935 = !DILocation(line: 48, column: 24, scope: !2908, atomGroup: 11, atomRank: 1)
!2936 = !DILocation(line: 48, column: 44, scope: !2908, atomGroup: 10, atomRank: 2)
!2937 = !DILocation(line: 0, scope: !2908)
!2938 = !DILocation(line: 49, column: 20, scope: !2914, atomGroup: 12, atomRank: 2)
!2939 = !DILocation(line: 49, column: 24, scope: !2914, atomGroup: 12, atomRank: 1)
!2940 = !DILocation(line: 0, scope: !2913)
!2941 = !DILocation(line: 51, column: 33, scope: !2913)
!2942 = !DILocation(line: 51, column: 33, scope: !2913, atomGroup: 16, atomRank: 2)
!2943 = !DILocation(line: 52, column: 55, scope: !2918)
!2944 = !DILocation(line: 52, column: 26, scope: !2918, atomGroup: 17, atomRank: 2)
!2945 = !DILocation(line: 52, column: 59, scope: !2918, atomGroup: 17, atomRank: 1)
!2946 = !DILocation(line: 52, column: 62, scope: !2918)
!2947 = !DILocation(line: 52, column: 103, scope: !2918, atomGroup: 18, atomRank: 2)
!2948 = !DILocation(line: 52, column: 59, scope: !2918, atomGroup: 18, atomRank: 1)
!2949 = !DILocation(line: 0, scope: !2917)
!2950 = !DILocation(line: 55, column: 30, scope: !2917)
!2951 = !DILocation(line: 55, column: 30, scope: !2917, atomGroup: 20, atomRank: 3)
!2952 = !DILocation(line: 55, column: 30, scope: !2917, atomGroup: 20, atomRank: 2)
!2953 = !DILocation(line: 56, column: 31, scope: !2954, atomGroup: 21, atomRank: 1)
!2954 = distinct !DILexicalBlock(scope: !2917, file: !226, line: 56, column: 24)
!2955 = !DILocation(line: 56, column: 51, scope: !2954)
!2956 = !DILocation(line: 56, column: 59, scope: !2954)
!2957 = !DILocation(line: 56, column: 54, scope: !2954)
!2958 = !DILocation(line: 56, column: 61, scope: !2954, atomGroup: 23, atomRank: 2)
!2959 = !DILocation(line: 56, column: 42, scope: !2954, atomGroup: 23, atomRank: 1)
!2960 = !DILocation(line: 57, column: 66, scope: !2961, atomGroup: 24, atomRank: 2)
!2961 = distinct !DILexicalBlock(scope: !2954, file: !226, line: 57, column: 25)
!2962 = !DILocation(line: 57, column: 33, scope: !2961, atomGroup: 24, atomRank: 1)
!2963 = !DILocation(line: 57, column: 82, scope: !2961, atomGroup: 25, atomRank: 1)
!2964 = !DILocation(line: 57, column: 98, scope: !2961)
!2965 = !DILocation(line: 57, column: 117, scope: !2961)
!2966 = !DILocation(line: 57, column: 119, scope: !2961, atomGroup: 26, atomRank: 2)
!2967 = !DILocation(line: 57, column: 97, scope: !2961, atomGroup: 26, atomRank: 1)
!2968 = !DILocation(line: 57, column: 122, scope: !2961)
!2969 = !DILocation(line: 59, column: 96, scope: !2913)
!2970 = !DILocation(line: 59, column: 86, scope: !2913)
!2971 = !DILocation(line: 59, column: 17, scope: !2913)
!2972 = !DILocation(line: 60, column: 13, scope: !2913)
!2973 = !DILocation(line: 63, column: 1, scope: !2901, atomGroup: 27, atomRank: 1)
!2974 = distinct !DISubprogram(name: "Port_RefBegin", scope: !226, file: !226, line: 101, type: !592, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2975, keyInstructions: true)
!2975 = !{!2976, !2977, !2978}
!2976 = !DILocalVariable(name: "stage", scope: !2974, file: !226, line: 103, type: !158)
!2977 = !DILocalVariable(name: "file", scope: !2974, file: !226, line: 103, type: !158)
!2978 = !DILocalVariable(name: "size", scope: !2974, file: !226, line: 104, type: !158)
!2979 = !DILocation(line: 0, scope: !2974)
!2980 = !DILocation(line: 104, column: 22, scope: !2974, atomGroup: 3, atomRank: 2)
!2981 = !DILocation(line: 105, column: 14, scope: !2982, atomGroup: 4, atomRank: 2)
!2982 = distinct !DILexicalBlock(scope: !2974, file: !226, line: 105, column: 9)
!2983 = !DILocation(line: 105, column: 14, scope: !2982, atomGroup: 4, atomRank: 1)
!2984 = !DILocation(line: 106, column: 51, scope: !2974, atomGroup: 6, atomRank: 3)
!2985 = !DILocation(line: 106, column: 27, scope: !2974, atomGroup: 6, atomRank: 2)
!2986 = !DILocation(line: 106, column: 25, scope: !2974, atomGroup: 6, atomRank: 1)
!2987 = !DILocation(line: 107, column: 10, scope: !2988, atomGroup: 7, atomRank: 2)
!2988 = distinct !DILexicalBlock(scope: !2974, file: !226, line: 107, column: 9)
!2989 = !DILocation(line: 107, column: 9, scope: !2988, atomGroup: 7, atomRank: 1)
!2990 = !DILocation(line: 108, column: 21, scope: !2974, atomGroup: 9, atomRank: 1)
!2991 = !DILocation(line: 109, column: 23, scope: !2974, atomGroup: 10, atomRank: 1)
!2992 = !DILocation(line: 110, column: 23, scope: !2974, atomGroup: 11, atomRank: 1)
!2993 = !DILocation(line: 592, column: 5, scope: !1905, inlinedAt: !2994)
!2994 = distinct !DILocation(line: 111, column: 5, scope: !2974)
!2995 = !DILocation(line: 593, column: 5, scope: !1905, inlinedAt: !2994)
!2996 = !DILocation(line: 594, column: 5, scope: !1905, inlinedAt: !2994)
!2997 = !DILocation(line: 112, column: 25, scope: !2974)
!2998 = !DILocation(line: 112, column: 35, scope: !2974)
!2999 = !DILocation(line: 112, column: 43, scope: !2974, atomGroup: 13, atomRank: 1)
!3000 = !DILocation(line: 112, column: 5, scope: !2974)
!3001 = !DILocation(line: 112, column: 15, scope: !2974)
!3002 = !DILocation(line: 112, column: 23, scope: !2974, atomGroup: 12, atomRank: 1)
!3003 = !DILocation(line: 113, column: 5, scope: !2974)
!3004 = !DILocation(line: 114, column: 5, scope: !2974)
!3005 = !DILocation(line: 115, column: 5, scope: !2974)
!3006 = !DILocation(line: 116, column: 20, scope: !2974, atomGroup: 14, atomRank: 1)
!3007 = !DILocation(line: 117, column: 5, scope: !2974)
!3008 = !DILocation(line: 118, column: 12, scope: !2974, atomGroup: 15, atomRank: 1)
!3009 = !DILocation(line: 118, column: 25, scope: !2974, atomGroup: 16, atomRank: 1)
!3010 = !DILocation(line: 118, column: 49, scope: !2974, atomGroup: 18, atomRank: 1)
!3011 = !DILocation(line: 118, column: 37, scope: !2974, atomGroup: 17, atomRank: 1)
!3012 = !DILocation(line: 118, column: 59, scope: !2974, atomGroup: 19, atomRank: 1)
!3013 = !DILocation(line: 119, column: 32, scope: !2974, atomGroup: 21, atomRank: 1)
!3014 = !DILocation(line: 119, column: 14, scope: !2974, atomGroup: 20, atomRank: 1)
!3015 = !DILocation(line: 120, column: 1, scope: !2974)
!3016 = !DILocation(line: 120, column: 1, scope: !2974, atomGroup: 22, atomRank: 1)
!3017 = distinct !DISubprogram(name: "Port_RefDraw", scope: !226, file: !226, line: 122, type: !592, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3018, keyInstructions: true)
!3018 = !{!3019, !3022, !3023, !3024, !3025, !3026, !3033, !3034, !3035, !3036, !3037}
!3019 = !DILocalVariable(name: "body", scope: !3020, file: !226, line: 128, type: !13)
!3020 = distinct !DILexicalBlock(scope: !3021, file: !226, line: 127, column: 24)
!3021 = distinct !DILexicalBlock(scope: !3017, file: !226, line: 127, column: 9)
!3022 = !DILocalVariable(name: "root", scope: !3020, file: !226, line: 129, type: !45)
!3023 = !DILocalVariable(name: "box", scope: !3020, file: !226, line: 130, type: !45)
!3024 = !DILocalVariable(name: "height", scope: !3020, file: !226, line: 131, type: !46)
!3025 = !DILocalVariable(name: "probe", scope: !3020, file: !226, line: 132, type: !171)
!3026 = !DILocalVariable(name: "hit", scope: !3020, file: !226, line: 133, type: !3027)
!3027 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !3017, file: !226, line: 133, size: 384, elements: !3028)
!3028 = !{!3029, !3030, !3031, !3032}
!3029 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !3027, file: !226, line: 133, baseType: !46, size: 32)
!3030 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !3027, file: !226, line: 133, baseType: !46, size: 32, offset: 32)
!3031 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !3027, file: !226, line: 133, baseType: !46, size: 32, offset: 64)
!3032 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !3027, file: !226, line: 133, baseType: !186, size: 288, offset: 96)
!3033 = !DILocalVariable(name: "framing", scope: !3020, file: !226, line: 143, type: !47)
!3034 = !DILocalVariable(name: "dist", scope: !3020, file: !226, line: 144, type: !47)
!3035 = !DILocalVariable(name: "savedAspect", scope: !3017, file: !226, line: 153, type: !47)
!3036 = !DILocalVariable(name: "pageWide", scope: !3017, file: !226, line: 154, type: !47)
!3037 = !DILocalVariable(name: "savedCenter", scope: !3017, file: !226, line: 155, type: !47)
!3038 = distinct !DIAssignID()
!3039 = !DILocation(line: 0, scope: !3020)
!3040 = distinct !DIAssignID()
!3041 = !DILocation(line: 126, column: 10, scope: !3042)
!3042 = distinct !DILexicalBlock(scope: !3017, file: !226, line: 126, column: 9)
!3043 = !DILocation(line: 126, column: 9, scope: !3042, atomGroup: 1, atomRank: 1)
!3044 = !DILocation(line: 127, column: 9, scope: !3021)
!3045 = !DILocation(line: 127, column: 18, scope: !3021, atomGroup: 3, atomRank: 2)
!3046 = !DILocation(line: 127, column: 18, scope: !3021, atomGroup: 3, atomRank: 1)
!3047 = !DILocation(line: 128, column: 36, scope: !3020, atomGroup: 4, atomRank: 3)
!3048 = !DILocation(line: 128, column: 36, scope: !3020, atomGroup: 4, atomRank: 2)
!3049 = !DILocation(line: 129, column: 66, scope: !3020, atomGroup: 5, atomRank: 2)
!3050 = !DILocation(line: 131, column: 22, scope: !3020)
!3051 = !DILocation(line: 131, column: 31, scope: !3020)
!3052 = !DILocation(line: 131, column: 29, scope: !3020, atomGroup: 7, atomRank: 2)
!3053 = !DILocation(line: 132, column: 9, scope: !3020)
!3054 = !DILocation(line: 132, column: 14, scope: !3020, atomGroup: 8, atomRank: 1)
!3055 = distinct !DIAssignID()
!3056 = !DILocation(line: 133, column: 9, scope: !3020)
!3057 = !DILocation(line: 133, column: 48, scope: !3020, atomGroup: 9, atomRank: 1)
!3058 = distinct !DIAssignID()
!3059 = !DILocation(line: 134, column: 9, scope: !3020)
!3060 = !DILocation(line: 135, column: 19, scope: !3020)
!3061 = !DILocation(line: 135, column: 27, scope: !3020, atomGroup: 11, atomRank: 1)
!3062 = !DILocation(line: 135, column: 17, scope: !3020, atomGroup: 10, atomRank: 1)
!3063 = !DILocation(line: 136, column: 23, scope: !3020)
!3064 = !DILocation(line: 136, column: 25, scope: !3020, atomGroup: 13, atomRank: 2)
!3065 = !DILocation(line: 136, column: 32, scope: !3020, atomGroup: 13, atomRank: 1)
!3066 = !DILocation(line: 136, column: 9, scope: !3020)
!3067 = !DILocation(line: 136, column: 17, scope: !3020, atomGroup: 12, atomRank: 1)
!3068 = !DILocation(line: 137, column: 9, scope: !3020)
!3069 = !DILocation(line: 137, column: 48, scope: !3020, atomGroup: 15, atomRank: 1)
!3070 = !DILocation(line: 138, column: 9, scope: !3020)
!3071 = !DILocation(line: 139, column: 22, scope: !3072, atomGroup: 16, atomRank: 2)
!3072 = distinct !DILexicalBlock(scope: !3020, file: !226, line: 139, column: 13)
!3073 = !DILocation(line: 139, column: 27, scope: !3072, atomGroup: 16, atomRank: 1)
!3074 = !DILocation(line: 142, column: 12, scope: !3075)
!3075 = distinct !DILexicalBlock(scope: !3020, file: !226, line: 142, column: 12)
!3076 = !DILocation(line: 142, column: 21, scope: !3075, atomGroup: 19, atomRank: 2)
!3077 = !DILocation(line: 142, column: 25, scope: !3075, atomGroup: 19, atomRank: 1)
!3078 = !DILocation(line: 142, column: 28, scope: !3075)
!3079 = !DILocation(line: 142, column: 35, scope: !3075)
!3080 = !DILocation(line: 142, column: 34, scope: !3075)
!3081 = !DILocation(line: 142, column: 41, scope: !3075, atomGroup: 20, atomRank: 2)
!3082 = !DILocation(line: 142, column: 45, scope: !3075, atomGroup: 20, atomRank: 1)
!3083 = !DILocation(line: 142, column: 75, scope: !3075, atomGroup: 22, atomRank: 1)
!3084 = !DILocation(line: 142, column: 66, scope: !3075)
!3085 = !DILocation(line: 143, column: 23, scope: !3020)
!3086 = !DILocation(line: 143, column: 32, scope: !3020, atomGroup: 24, atomRank: 2)
!3087 = !DILocation(line: 143, column: 23, scope: !3020, atomGroup: 24, atomRank: 1)
!3088 = !DILocation(line: 144, column: 27, scope: !3020, atomGroup: 25, atomRank: 2)
!3089 = !DILocation(line: 145, column: 9, scope: !3020)
!3090 = !DILocation(line: 146, column: 32, scope: !3020)
!3091 = !DILocation(line: 146, column: 47, scope: !3020)
!3092 = !DILocation(line: 146, column: 62, scope: !3020)
!3093 = !DILocation(line: 146, column: 54, scope: !3020)
!3094 = !DILocation(line: 146, column: 9, scope: !3020)
!3095 = !DILocation(line: 147, column: 9, scope: !3020)
!3096 = !DILocation(line: 148, column: 9, scope: !3020)
!3097 = !DILocation(line: 149, column: 5, scope: !3021)
!3098 = !DILocation(line: 149, column: 5, scope: !3020)
!3099 = !DILocation(line: 150, column: 5, scope: !3017)
!3100 = !DILocation(line: 150, column: 15, scope: !3017)
!3101 = !DILocation(line: 150, column: 22, scope: !3017, atomGroup: 26, atomRank: 1)
!3102 = !DILocation(line: 153, column: 23, scope: !3017)
!3103 = !DILocation(line: 153, column: 39, scope: !3017)
!3104 = !DILocation(line: 153, column: 39, scope: !3017, atomGroup: 27, atomRank: 2)
!3105 = !DILocation(line: 0, scope: !3017)
!3106 = !DILocation(line: 154, column: 20, scope: !3017)
!3107 = !DILocation(line: 154, column: 42, scope: !3017, atomGroup: 28, atomRank: 2)
!3108 = !DILocation(line: 155, column: 23, scope: !3017)
!3109 = !DILocation(line: 155, column: 39, scope: !3017)
!3110 = !DILocation(line: 155, column: 39, scope: !3017, atomGroup: 29, atomRank: 2)
!3111 = !DILocation(line: 156, column: 83, scope: !3017)
!3112 = !DILocation(line: 156, column: 69, scope: !3017)
!3113 = !DILocation(line: 156, column: 54, scope: !3017)
!3114 = !DILocation(line: 156, column: 40, scope: !3017, atomGroup: 30, atomRank: 2)
!3115 = !DILocation(line: 156, column: 28, scope: !3017, atomGroup: 30, atomRank: 1)
!3116 = !DILocation(line: 157, column: 39, scope: !3017)
!3117 = !DILocation(line: 157, column: 49, scope: !3017)
!3118 = !DILocation(line: 157, column: 48, scope: !3017, atomGroup: 31, atomRank: 2)
!3119 = !DILocation(line: 157, column: 5, scope: !3017)
!3120 = !DILocation(line: 157, column: 21, scope: !3017)
!3121 = !DILocation(line: 157, column: 27, scope: !3017, atomGroup: 31, atomRank: 1)
!3122 = !DILocation(line: 158, column: 27, scope: !3017)
!3123 = !DILocation(line: 158, column: 38, scope: !3017)
!3124 = !DILocation(line: 158, column: 26, scope: !3017)
!3125 = !DILocation(line: 158, column: 5, scope: !3017)
!3126 = !DILocation(line: 159, column: 5, scope: !3017)
!3127 = !DILocation(line: 160, column: 5, scope: !3017)
!3128 = !DILocation(line: 160, column: 21, scope: !3017)
!3129 = !DILocation(line: 160, column: 28, scope: !3017, atomGroup: 32, atomRank: 1)
!3130 = !DILocation(line: 161, column: 5, scope: !3017)
!3131 = !DILocation(line: 161, column: 21, scope: !3017)
!3132 = !DILocation(line: 161, column: 27, scope: !3017, atomGroup: 33, atomRank: 1)
!3133 = !DILocation(line: 162, column: 1, scope: !3017)
!3134 = !DILocation(line: 162, column: 1, scope: !3017, atomGroup: 34, atomRank: 1)
!3135 = !DISubprogram(name: "Port_PageAspectMilli", scope: !226, file: !226, line: 152, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3136 = !DISubprogram(name: "View_BuildProjection", scope: !1095, file: !1095, line: 127, type: !3137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3137 = !DISubroutineType(types: !3138)
!3138 = !{null, !3139}
!3139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1094, size: 64)
!3140 = distinct !DISubprogram(name: "Port_RefEnd", scope: !226, file: !226, line: 164, type: !592, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3141 = !DILocation(line: 165, column: 10, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !3140, file: !226, line: 165, column: 9)
!3143 = !DILocation(line: 165, column: 9, scope: !3142, atomGroup: 1, atomRank: 1)
!3144 = !DILocation(line: 739, column: 9, scope: !2772, inlinedAt: !3145)
!3145 = distinct !DILocation(line: 166, column: 5, scope: !3140)
!3146 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !3145, atomGroup: 1, atomRank: 2)
!3147 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !3145, atomGroup: 1, atomRank: 1)
!3148 = !DILocation(line: 739, column: 24, scope: !2772, inlinedAt: !3145)
!3149 = !DILocation(line: 740, column: 14, scope: !2773, inlinedAt: !3145, atomGroup: 2, atomRank: 1)
!3150 = !DILocation(line: 741, column: 5, scope: !2773, inlinedAt: !3145)
!3151 = !DILocation(line: 167, column: 15, scope: !3140, atomGroup: 3, atomRank: 1)
!3152 = !DILocation(line: 654, column: 5, scope: !2100, inlinedAt: !3153)
!3153 = distinct !DILocation(line: 168, column: 5, scope: !3140)
!3154 = !DILocation(line: 655, column: 9, scope: !2103, inlinedAt: !3153)
!3155 = !DILocation(line: 655, column: 25, scope: !2103, inlinedAt: !3153, atomGroup: 1, atomRank: 2)
!3156 = !DILocation(line: 655, column: 30, scope: !2103, inlinedAt: !3153, atomGroup: 1, atomRank: 1)
!3157 = !DILocation(line: 655, column: 43, scope: !2103, inlinedAt: !3153)
!3158 = !DILocation(line: 656, column: 41, scope: !2100, inlinedAt: !3153, atomGroup: 4, atomRank: 1)
!3159 = !DILocation(line: 656, column: 21, scope: !2100, inlinedAt: !3153, atomGroup: 3, atomRank: 1)
!3160 = !DILocation(line: 169, column: 32, scope: !3140, atomGroup: 5, atomRank: 1)
!3161 = !DILocation(line: 169, column: 14, scope: !3140, atomGroup: 4, atomRank: 1)
!3162 = !DILocation(line: 170, column: 1, scope: !3140)
!3163 = !DILocation(line: 170, column: 1, scope: !3140, atomGroup: 6, atomRank: 1)
!3164 = distinct !DISubprogram(name: "Port_SimPaozEnd", scope: !6, file: !6, line: 995, type: !592, scopeLine: 995, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3165 = !DILocation(line: 739, column: 9, scope: !2772, inlinedAt: !3166)
!3166 = distinct !DILocation(line: 997, column: 5, scope: !3164)
!3167 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !3166, atomGroup: 1, atomRank: 2)
!3168 = !DILocation(line: 739, column: 18, scope: !2772, inlinedAt: !3166, atomGroup: 1, atomRank: 1)
!3169 = !DILocation(line: 739, column: 24, scope: !2772, inlinedAt: !3166)
!3170 = !DILocation(line: 740, column: 14, scope: !2773, inlinedAt: !3166, atomGroup: 2, atomRank: 1)
!3171 = !DILocation(line: 741, column: 5, scope: !2773, inlinedAt: !3166)
!3172 = !DILocation(line: 998, column: 15, scope: !3164, atomGroup: 1, atomRank: 1)
!3173 = !DILocation(line: 999, column: 9, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3164, file: !6, line: 999, column: 9)
!3175 = !DILocation(line: 999, column: 18, scope: !3174, atomGroup: 2, atomRank: 2)
!3176 = !DILocation(line: 999, column: 18, scope: !3174, atomGroup: 2, atomRank: 1)
!3177 = !DILocation(line: 999, column: 24, scope: !3174)
!3178 = !DILocation(line: 1000, column: 9, scope: !3179)
!3179 = distinct !DILexicalBlock(scope: !3164, file: !6, line: 1000, column: 9)
!3180 = !DILocation(line: 1000, column: 17, scope: !3179, atomGroup: 3, atomRank: 2)
!3181 = !DILocation(line: 1000, column: 17, scope: !3179, atomGroup: 3, atomRank: 1)
!3182 = !DILocation(line: 1000, column: 23, scope: !3179)
!3183 = !DILocation(line: 1001, column: 24, scope: !3164, atomGroup: 5, atomRank: 1)
!3184 = !DILocation(line: 1001, column: 14, scope: !3164, atomGroup: 4, atomRank: 1)
!3185 = !DILocation(line: 654, column: 5, scope: !2100, inlinedAt: !3186)
!3186 = distinct !DILocation(line: 1002, column: 5, scope: !3164)
!3187 = !DILocation(line: 655, column: 9, scope: !2103, inlinedAt: !3186)
!3188 = !DILocation(line: 655, column: 25, scope: !2103, inlinedAt: !3186, atomGroup: 1, atomRank: 2)
!3189 = !DILocation(line: 655, column: 30, scope: !2103, inlinedAt: !3186, atomGroup: 1, atomRank: 1)
!3190 = !DILocation(line: 655, column: 43, scope: !2103, inlinedAt: !3186)
!3191 = !DILocation(line: 656, column: 41, scope: !2100, inlinedAt: !3186, atomGroup: 4, atomRank: 1)
!3192 = !DILocation(line: 656, column: 21, scope: !2100, inlinedAt: !3186, atomGroup: 3, atomRank: 1)
!3193 = !DILocation(line: 1003, column: 1, scope: !3164, atomGroup: 6, atomRank: 1)
!3194 = !DISubprogram(name: "BtlRes_Free", scope: !6, file: !6, line: 996, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3195 = !DISubprogram(name: "ChrView_Bound", linkageName: "BtlObj_FindBound", scope: !6, file: !6, line: 403, type: !1780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3196 = !DISubprogram(name: "Battle_GetWork", scope: !6, file: !6, line: 61, type: !3197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3197 = !DISubroutineType(types: !3198)
!3198 = !{!3199}
!3199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3200, size: 64)
!3200 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrViewBattleWork", file: !6, line: 48, baseType: !3201)
!3201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrViewBattleWork", file: !6, line: 45, size: 53184, elements: !3202)
!3202 = !{!3203, !3207}
!3203 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3201, file: !6, line: 46, baseType: !3204, size: 53120)
!3204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 53120, elements: !3205)
!3205 = !{!3206}
!3206 = !DISubrange(count: 6640)
!3207 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3201, file: !6, line: 47, baseType: !3208, size: 64, offset: 53120)
!3208 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !15, line: 20, baseType: !3209)
!3209 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!3210 = !DISubprogram(name: "Heap_Alloc", scope: !2061, file: !2061, line: 23, type: !3211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3211 = !DISubroutineType(types: !3212)
!3212 = !{!461, !32, !18, !32, !32}
!3213 = !DISubprogram(name: "Port_ModSelectActive", scope: !3214, file: !3214, line: 30, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3214 = !DIFile(filename: "port/include/mod_select.h", directory: "/tmp/bulma-ref")
!3215 = !DISubprogram(name: "BtlObj_Init", scope: !6, file: !6, line: 68, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3216 = !DISubprogram(name: "BtlObj_SetUnk44FC4", scope: !6, file: !6, line: 70, type: !600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3217 = !DISubprogram(name: "OrbitCam_Init", scope: !591, file: !591, line: 40, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3218 = !DISubprogram(name: "StgModel_InitStage", scope: !6, file: !6, line: 82, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3219 = !DISubprogram(name: "StgFx_Init", scope: !6, file: !6, line: 83, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3220 = !DISubprogram(name: "Ot_Init", scope: !6, file: !6, line: 88, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3221 = !DISubprogram(name: "Port_StageSurfacePreviewInit", scope: !6, file: !6, line: 28, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3222 = !DISubprogram(name: "BtlScene_Init", scope: !6, file: !6, line: 76, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3223 = !DISubprogram(name: "Fade_Start", scope: !2072, file: !2072, line: 87, type: !3224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3224 = !DISubroutineType(types: !3225)
!3225 = !{null, !32, !32, !46}
!3226 = distinct !DISubprogram(name: "SimChangeMap", scope: !6, file: !6, line: 764, type: !339, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3227, keyInstructions: true)
!3227 = !{!3228, !3229, !3230, !3231, !3232}
!3228 = !DILocalVariable(name: "stage", arg: 1, scope: !3226, file: !6, line: 764, type: !33)
!3229 = !DILocalVariable(name: "size", scope: !3226, file: !6, line: 766, type: !33)
!3230 = !DILocalVariable(name: "file", scope: !3226, file: !6, line: 766, type: !33)
!3231 = !DILocalVariable(name: "next", scope: !3226, file: !6, line: 767, type: !12)
!3232 = !DILocalVariable(name: "res", scope: !3226, file: !6, line: 782, type: !48)
!3233 = distinct !DIAssignID()
!3234 = !DILocation(line: 0, scope: !3226)
!3235 = !DILocation(line: 765, column: 9, scope: !3236)
!3236 = distinct !DILexicalBlock(scope: !3226, file: !6, line: 765, column: 9)
!3237 = !DILocation(line: 765, column: 25, scope: !3236, atomGroup: 1, atomRank: 2)
!3238 = !DILocation(line: 765, column: 25, scope: !3236, atomGroup: 1, atomRank: 1)
!3239 = !DILocation(line: 766, column: 5, scope: !3226)
!3240 = !DILocation(line: 766, column: 9, scope: !3226, atomGroup: 3, atomRank: 1)
!3241 = distinct !DIAssignID()
!3242 = !DILocation(line: 768, column: 15, scope: !3243, atomGroup: 5, atomRank: 1)
!3243 = distinct !DILexicalBlock(scope: !3226, file: !6, line: 768, column: 9)
!3244 = !DILocation(line: 769, column: 13, scope: !3245)
!3245 = distinct !DILexicalBlock(scope: !3246, file: !6, line: 769, column: 13)
!3246 = distinct !DILexicalBlock(scope: !3243, file: !6, line: 768, column: 29)
!3247 = !DILocation(line: 769, column: 13, scope: !3245, atomGroup: 6, atomRank: 1)
!3248 = !DILocation(line: 770, column: 40, scope: !3246, atomGroup: 8, atomRank: 3)
!3249 = !DILocation(line: 771, column: 14, scope: !3250, atomGroup: 9, atomRank: 2)
!3250 = distinct !DILexicalBlock(scope: !3246, file: !6, line: 771, column: 13)
!3251 = !DILocation(line: 771, column: 13, scope: !3250, atomGroup: 9, atomRank: 1)
!3252 = !DILocation(line: 771, column: 42, scope: !3253, atomGroup: 10, atomRank: 1)
!3253 = distinct !DILexicalBlock(scope: !3250, file: !6, line: 771, column: 20)
!3254 = !DILocation(line: 771, column: 47, scope: !3253, atomGroup: 11, atomRank: 1)
!3255 = !DILocation(line: 770, column: 16, scope: !3246, atomGroup: 8, atomRank: 2)
!3256 = !DILocation(line: 772, column: 18, scope: !3246, atomGroup: 12, atomRank: 1)
!3257 = !DILocation(line: 773, column: 5, scope: !3246)
!3258 = !DILocation(line: 775, column: 19, scope: !3259, atomGroup: 15, atomRank: 2)
!3259 = distinct !DILexicalBlock(scope: !3243, file: !6, line: 773, column: 12)
!3260 = !DILocation(line: 775, column: 13, scope: !3259, atomGroup: 15, atomRank: 1)
!3261 = !DILocation(line: 775, column: 46, scope: !3259)
!3262 = !DILocation(line: 775, column: 13, scope: !3259)
!3263 = !DILocation(line: 775, column: 58, scope: !3259)
!3264 = !DILocation(line: 774, column: 16, scope: !3259, atomGroup: 13, atomRank: 2)
!3265 = !DILocation(line: 776, column: 16, scope: !3259, atomGroup: 16, atomRank: 2)
!3266 = !DILocation(line: 776, column: 14, scope: !3259, atomGroup: 16, atomRank: 1)
!3267 = distinct !DIAssignID()
!3268 = !DILocation(line: 777, column: 18, scope: !3269, atomGroup: 17, atomRank: 2)
!3269 = distinct !DILexicalBlock(scope: !3259, file: !6, line: 777, column: 13)
!3270 = !DILocation(line: 777, column: 18, scope: !3269, atomGroup: 17, atomRank: 1)
!3271 = !DILocation(line: 778, column: 40, scope: !3259, atomGroup: 19, atomRank: 3)
!3272 = !DILocation(line: 779, column: 14, scope: !3273, atomGroup: 20, atomRank: 2)
!3273 = distinct !DILexicalBlock(scope: !3259, file: !6, line: 779, column: 13)
!3274 = !DILocation(line: 779, column: 13, scope: !3273, atomGroup: 20, atomRank: 1)
!3275 = !DILocation(line: 778, column: 16, scope: !3259, atomGroup: 19, atomRank: 2)
!3276 = !DILocation(line: 780, column: 28, scope: !3259)
!3277 = !DILocation(line: 780, column: 9, scope: !3259)
!3278 = !DILocation(line: 0, scope: !3243)
!3279 = !DILocation(line: 782, column: 75, scope: !3226)
!3280 = !DILocation(line: 783, column: 5, scope: !3226)
!3281 = !DILocation(line: 784, column: 5, scope: !3226)
!3282 = !DILocation(line: 785, column: 5, scope: !3226)
!3283 = !DILocation(line: 786, column: 5, scope: !3226)
!3284 = !DILocation(line: 787, column: 5, scope: !3226)
!3285 = !DILocation(line: 788, column: 20, scope: !3226)
!3286 = !DILocation(line: 788, column: 15, scope: !3226)
!3287 = !DILocation(line: 788, column: 5, scope: !3226)
!3288 = !DILocation(line: 789, column: 16, scope: !3226, atomGroup: 23, atomRank: 1)
!3289 = !DILocation(line: 790, column: 21, scope: !3226, atomGroup: 24, atomRank: 1)
!3290 = !DILocation(line: 791, column: 23, scope: !3226, atomGroup: 25, atomRank: 1)
!3291 = !DILocation(line: 792, column: 25, scope: !3226, atomGroup: 26, atomRank: 2)
!3292 = !DILocation(line: 792, column: 23, scope: !3226, atomGroup: 26, atomRank: 1)
!3293 = !DILocation(line: 793, column: 5, scope: !3226)
!3294 = !DILocation(line: 794, column: 5, scope: !3226)
!3295 = !DILocation(line: 795, column: 34, scope: !3226)
!3296 = !DILocation(line: 795, column: 5, scope: !3226)
!3297 = !DILocation(line: 796, column: 5, scope: !3226)
!3298 = !DILocation(line: 797, column: 1, scope: !3226)
!3299 = !DILocation(line: 797, column: 1, scope: !3226, atomGroup: 27, atomRank: 1)
!3300 = !DISubprogram(name: "Port_SimClock", scope: !6, file: !6, line: 735, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3301 = !DISubprogram(name: "BtlStage_GetStartPlace", scope: !6, file: !6, line: 813, type: !3302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3302 = !DISubroutineType(types: !3303)
!3303 = !{!33, !33, !1876, !1876, !33}
!3304 = !DISubprogram(name: "Port_SimReadModel", scope: !6, file: !6, line: 734, type: !3305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3305 = !DISubroutineType(types: !3306)
!3306 = !{!33, !33, !3307}
!3307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!3308 = !DISubprogram(name: "Port_SimTiming", scope: !6, file: !6, line: 736, type: !144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3309 = !DISubprogram(name: "File_LoadSync", scope: !785, file: !785, line: 113, type: !924, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3310 = !DISubprogram(name: "Port_RefWindStep", scope: !226, file: !226, line: 80, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3311 = distinct !DISubprogram(name: "refJoint", scope: !226, file: !226, line: 64, type: !3312, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3314, keyInstructions: true)
!3312 = !DISubroutineType(types: !3313)
!3313 = !{null, !792, !33, !47, !47, !47}
!3314 = !{!3315, !3316, !3317, !3318, !3319, !3320, !3321, !3322, !3323, !3324, !3325, !3326, !3327}
!3315 = !DILocalVariable(name: "body", arg: 1, scope: !3311, file: !226, line: 64, type: !792)
!3316 = !DILocalVariable(name: "joint", arg: 2, scope: !3311, file: !226, line: 64, type: !33)
!3317 = !DILocalVariable(name: "x", arg: 3, scope: !3311, file: !226, line: 64, type: !47)
!3318 = !DILocalVariable(name: "y", arg: 4, scope: !3311, file: !226, line: 64, type: !47)
!3319 = !DILocalVariable(name: "z", arg: 5, scope: !3311, file: !226, line: 64, type: !47)
!3320 = !DILocalVariable(name: "part", scope: !3311, file: !226, line: 66, type: !13)
!3321 = !DILocalVariable(name: "q", scope: !3311, file: !226, line: 68, type: !72)
!3322 = !DILocalVariable(name: "sx", scope: !3311, file: !226, line: 69, type: !47)
!3323 = !DILocalVariable(name: "cx", scope: !3311, file: !226, line: 69, type: !47)
!3324 = !DILocalVariable(name: "sy", scope: !3311, file: !226, line: 70, type: !47)
!3325 = !DILocalVariable(name: "cy", scope: !3311, file: !226, line: 70, type: !47)
!3326 = !DILocalVariable(name: "sz", scope: !3311, file: !226, line: 71, type: !47)
!3327 = !DILocalVariable(name: "cz", scope: !3311, file: !226, line: 71, type: !47)
!3328 = !DILocation(line: 0, scope: !3311)
!3329 = !DILocation(line: 66, column: 30, scope: !3311, atomGroup: 1, atomRank: 3)
!3330 = !DILocation(line: 66, column: 30, scope: !3311, atomGroup: 1, atomRank: 2)
!3331 = !DILocation(line: 67, column: 9, scope: !3332, atomGroup: 2, atomRank: 2)
!3332 = distinct !DILexicalBlock(scope: !3311, file: !226, line: 67, column: 8)
!3333 = !DILocation(line: 67, column: 8, scope: !3332, atomGroup: 2, atomRank: 1)
!3334 = !DILocation(line: 68, column: 60, scope: !3311, atomGroup: 4, atomRank: 2)
!3335 = !DILocation(line: 69, column: 25, scope: !3311)
!3336 = !DILocation(line: 69, column: 14, scope: !3311, atomGroup: 5, atomRank: 2)
!3337 = !DILocation(line: 69, column: 69, scope: !3311)
!3338 = !DILocation(line: 69, column: 44, scope: !3311, atomGroup: 6, atomRank: 2)
!3339 = !DILocation(line: 70, column: 25, scope: !3311)
!3340 = !DILocation(line: 70, column: 14, scope: !3311, atomGroup: 7, atomRank: 2)
!3341 = !DILocation(line: 70, column: 69, scope: !3311)
!3342 = !DILocation(line: 70, column: 44, scope: !3311, atomGroup: 8, atomRank: 2)
!3343 = !DILocation(line: 71, column: 25, scope: !3311)
!3344 = !DILocation(line: 71, column: 14, scope: !3311, atomGroup: 9, atomRank: 2)
!3345 = !DILocation(line: 71, column: 69, scope: !3311)
!3346 = !DILocation(line: 71, column: 44, scope: !3311, atomGroup: 10, atomRank: 2)
!3347 = !DILocation(line: 72, column: 12, scope: !3311)
!3348 = !DILocation(line: 72, column: 15, scope: !3311)
!3349 = !DILocation(line: 72, column: 21, scope: !3311)
!3350 = !DILocation(line: 72, column: 24, scope: !3311)
!3351 = !DILocation(line: 72, column: 18, scope: !3311, atomGroup: 11, atomRank: 2)
!3352 = !DILocation(line: 72, column: 9, scope: !3311, atomGroup: 11, atomRank: 1)
!3353 = !DILocation(line: 72, column: 38, scope: !3311)
!3354 = !DILocation(line: 72, column: 47, scope: !3311)
!3355 = !DILocation(line: 72, column: 41, scope: !3311, atomGroup: 12, atomRank: 2)
!3356 = !DILocation(line: 72, column: 28, scope: !3311)
!3357 = !DILocation(line: 72, column: 32, scope: !3311, atomGroup: 12, atomRank: 1)
!3358 = !DILocation(line: 73, column: 12, scope: !3311)
!3359 = !DILocation(line: 73, column: 15, scope: !3311)
!3360 = !DILocation(line: 73, column: 21, scope: !3311)
!3361 = !DILocation(line: 73, column: 24, scope: !3311)
!3362 = !DILocation(line: 73, column: 18, scope: !3311, atomGroup: 13, atomRank: 2)
!3363 = !DILocation(line: 73, column: 5, scope: !3311)
!3364 = !DILocation(line: 73, column: 9, scope: !3311, atomGroup: 13, atomRank: 1)
!3365 = !DILocation(line: 73, column: 38, scope: !3311)
!3366 = !DILocation(line: 73, column: 47, scope: !3311)
!3367 = !DILocation(line: 73, column: 41, scope: !3311, atomGroup: 14, atomRank: 2)
!3368 = !DILocation(line: 73, column: 28, scope: !3311)
!3369 = !DILocation(line: 73, column: 32, scope: !3311, atomGroup: 14, atomRank: 1)
!3370 = !DILocation(line: 74, column: 1, scope: !3311)
!3371 = !DILocation(line: 74, column: 1, scope: !3311, atomGroup: 15, atomRank: 1)
!3372 = !DISubprogram(name: "BtlObj_GetJawRot", scope: !226, file: !226, line: 91, type: !3373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3373 = !DISubroutineType(types: !3374)
!3374 = !{!33, !792, !1876}
!3375 = !DISubprogram(name: "PortStages_Count", scope: !908, file: !908, line: 15, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
