; ModuleID = '/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c'
source_filename = "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.WishEntry = type { i32, i32, [2 x i32], [2 x i32] }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.ShenEsenciaRow = type { i32, i32, i32, [64 x i16] }
%struct.ShenWork = type { i32, i32, [1 x %struct.Flash], i32, [8 x i32], i32, [60 x i8], i32, [5 x %struct.TextBox], i32, i32, i32, i32, i32, i32, i32, i32, %struct.ShenNode, i32, i32, i32, i32, i32, i32 }
%struct.Flash = type { [3 x i32], i32, [7 x i32] }
%struct.TextBox = type { i32, i32, i32, i32, i32, [28 x i8], [4 x i8], [4 x i8], [4 x i32], [8 x i8], i32, [44 x i8], i32, [8 x i8] }
%struct.ShenNode = type { i32, %struct.ShenWish, i32, i32 }
%struct.ShenWish = type { i32, i32 }
%struct.FlashRef = type { i32, i32 }
%struct.FlashUv = type { i32, i32, i32, i32, i32 }
%struct.ShenItem = type { i8, [39 x i8] }

@gMenuArc12 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@wishDragon = internal unnamed_addr global i32 -1, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !35
@starts = internal unnamed_addr constant [5 x i32] [i32 0, i32 6, i32 10, i32 14, i32 19], align 16, !dbg !191
@wishes = internal constant [19 x %struct.WishEntry] [%struct.WishEntry { i32 0, i32 1, [2 x i32] [i32 ptrtoint (ptr @.str.28 to i32), i32 ptrtoint (ptr @.str.29 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.30 to i32), i32 ptrtoint (ptr @.str.31 to i32)] }, %struct.WishEntry { i32 1, i32 214, [2 x i32] [i32 ptrtoint (ptr @.str.32 to i32), i32 ptrtoint (ptr @.str.33 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.34 to i32), i32 ptrtoint (ptr @.str.35 to i32)] }, %struct.WishEntry { i32 1, i32 224, [2 x i32] [i32 ptrtoint (ptr @.str.36 to i32), i32 ptrtoint (ptr @.str.37 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.38 to i32), i32 ptrtoint (ptr @.str.39 to i32)] }, %struct.WishEntry { i32 1, i32 234, [2 x i32] [i32 ptrtoint (ptr @.str.40 to i32), i32 ptrtoint (ptr @.str.41 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.42 to i32), i32 ptrtoint (ptr @.str.43 to i32)] }, %struct.WishEntry { i32 2, i32 50000, [2 x i32] [i32 ptrtoint (ptr @.str.44 to i32), i32 ptrtoint (ptr @.str.45 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.46 to i32), i32 ptrtoint (ptr @.str.47 to i32)] }, %struct.WishEntry { i32 3, i32 0, [2 x i32] [i32 ptrtoint (ptr @.str.48 to i32), i32 ptrtoint (ptr @.str.49 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.50 to i32), i32 ptrtoint (ptr @.str.51 to i32)] }, %struct.WishEntry { i32 0, i32 0, [2 x i32] [i32 ptrtoint (ptr @.str.52 to i32), i32 ptrtoint (ptr @.str.53 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.54 to i32), i32 ptrtoint (ptr @.str.55 to i32)] }, %struct.WishEntry { i32 1, i32 247, [2 x i32] [i32 ptrtoint (ptr @.str.56 to i32), i32 ptrtoint (ptr @.str.57 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.58 to i32), i32 ptrtoint (ptr @.str.59 to i32)] }, %struct.WishEntry { i32 2, i32 100000, [2 x i32] [i32 ptrtoint (ptr @.str.60 to i32), i32 ptrtoint (ptr @.str.61 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.62 to i32), i32 ptrtoint (ptr @.str.63 to i32)] }, %struct.WishEntry { i32 3, i32 1, [2 x i32] [i32 ptrtoint (ptr @.str.64 to i32), i32 ptrtoint (ptr @.str.65 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.66 to i32), i32 ptrtoint (ptr @.str.67 to i32)] }, %struct.WishEntry { i32 0, i32 3, [2 x i32] [i32 ptrtoint (ptr @.str.68 to i32), i32 ptrtoint (ptr @.str.69 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.70 to i32), i32 ptrtoint (ptr @.str.71 to i32)] }, %struct.WishEntry { i32 1, i32 194, [2 x i32] [i32 ptrtoint (ptr @.str.72 to i32), i32 ptrtoint (ptr @.str.73 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.74 to i32), i32 ptrtoint (ptr @.str.75 to i32)] }, %struct.WishEntry { i32 2, i32 1000000, [2 x i32] [i32 ptrtoint (ptr @.str.76 to i32), i32 ptrtoint (ptr @.str.77 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.78 to i32), i32 ptrtoint (ptr @.str.79 to i32)] }, %struct.WishEntry { i32 3, i32 2, [2 x i32] [i32 ptrtoint (ptr @.str.80 to i32), i32 ptrtoint (ptr @.str.81 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.82 to i32), i32 ptrtoint (ptr @.str.83 to i32)] }, %struct.WishEntry { i32 0, i32 2, [2 x i32] [i32 ptrtoint (ptr @.str.84 to i32), i32 ptrtoint (ptr @.str.85 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.86 to i32), i32 ptrtoint (ptr @.str.87 to i32)] }, %struct.WishEntry { i32 1, i32 60, [2 x i32] [i32 ptrtoint (ptr @.str.88 to i32), i32 ptrtoint (ptr @.str.89 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.90 to i32), i32 ptrtoint (ptr @.str.91 to i32)] }, %struct.WishEntry { i32 1, i32 164, [2 x i32] [i32 ptrtoint (ptr @.str.92 to i32), i32 ptrtoint (ptr @.str.93 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.94 to i32), i32 ptrtoint (ptr @.str.95 to i32)] }, %struct.WishEntry { i32 2, i32 100000000, [2 x i32] [i32 ptrtoint (ptr @.str.96 to i32), i32 ptrtoint (ptr @.str.97 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.98 to i32), i32 ptrtoint (ptr @.str.99 to i32)] }, %struct.WishEntry { i32 3, i32 3, [2 x i32] [i32 ptrtoint (ptr @.str.100 to i32), i32 ptrtoint (ptr @.str.101 to i32)], [2 x i32] [i32 ptrtoint (ptr @.str.102 to i32), i32 ptrtoint (ptr @.str.103 to i32)] }], align 16, !dbg !422
@.str.1 = private unnamed_addr constant [19 x i8] c"content_unlock_all\00", align 1, !dbg !42
@gShenPlateFmt = dso_local constant [17 x i8] c"mc_menu_plate_%d\00", align 8, !dbg !47
@.str.2 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !53
@.str.3 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !58
@.str.4 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !63
@.str.5 = private unnamed_addr constant [13 x i8] c"fl_list_down\00", align 1, !dbg !68
@.str.6 = private unnamed_addr constant [11 x i8] c"fl_list_up\00", align 1, !dbg !70
@.str.7 = private unnamed_addr constant [15 x i8] c"mc_yajirusi_up\00", align 1, !dbg !75
@.str.8 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !80
@.str.9 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_down\00", align 1, !dbg !85
@.str.10 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !88
@gShenIconClip = dso_local constant [13 x i8] c"mc_icon_play\00", align 8, !dbg !90
@gShenTextClip = dso_local constant [17 x i8] c"mc_menu_text_off\00", align 8, !dbg !93
@sEsenciaWish = internal unnamed_addr global i32 0, align 4, !dbg !160
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.23 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !149
@spacePrompted = internal unnamed_addr global i1 false, align 4, !dbg !463
@spaceIdleFrames = internal unnamed_addr global i32 0, align 4, !dbg !156
@spaceVoice = internal unnamed_addr global i32 0, align 4, !dbg !154
@gPortStoryWishFilm = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !162
@.str.24 = private unnamed_addr constant [21 x i8] c"Laboratorio_Gero.unk\00", align 1, !dbg !164
@.str.25 = private unnamed_addr constant [18 x i8] c"Inside_Buu_v2.unk\00", align 1, !dbg !170
@.str.26 = private unnamed_addr constant [23 x i8] c"Base_Patrulla_Roja.unk\00", align 1, !dbg !175
@.str.27 = private unnamed_addr constant [28 x i8] c"Grand_Tournament_Island.unk\00", align 1, !dbg !180
@.str.28 = private unnamed_addr constant [35 x i8] c"I want a battle at breakneck speed\00", align 1, !dbg !197
@.str.29 = private unnamed_addr constant [44 x i8] c"Quiero que la batalla vaya a toda velocidad\00", align 1, !dbg !203
@.str.30 = private unnamed_addr constant [50 x i8] c"Reveal the Turbo code. Combat runs at 150% speed.\00", align 1, !dbg !205
@.str.31 = private unnamed_addr constant [66 x i8] c"Revela la combinaci\C3\B3n de Turbo, que acelera el combate al 150 %.\00", align 1, !dbg !207
@.str.32 = private unnamed_addr constant [43 x i8] c"I want to face the power of father and son\00", align 1, !dbg !212
@.str.33 = private unnamed_addr constant [44 x i8] c"Quiero enfrentarme al poder de padre e hijo\00", align 1, !dbg !217
@.str.34 = private unnamed_addr constant [15 x i8] c"Unlock Gokhan.\00", align 1, !dbg !219
@.str.35 = private unnamed_addr constant [21 x i8] c"Desbloquea a Gokhan.\00", align 1, !dbg !221
@.str.36 = private unnamed_addr constant [51 x i8] c"I want to challenge the master of the Fusion Dance\00", align 1, !dbg !223
@.str.37 = private unnamed_addr constant [53 x i8] c"Quiero desafiar al maestro de la danza de la fusi\C3\B3n\00", align 1, !dbg !228
@.str.38 = private unnamed_addr constant [28 x i8] c"Unlock Gogetto (Metamoran).\00", align 1, !dbg !233
@.str.39 = private unnamed_addr constant [34 x i8] c"Desbloquea a Gogetto (Metamoran).\00", align 1, !dbg !235
@.str.40 = private unnamed_addr constant [54 x i8] c"I want to challenge the master of the Potara earrings\00", align 1, !dbg !240
@.str.41 = private unnamed_addr constant [53 x i8] c"Quiero desafiar al maestro de los pendientes Pothala\00", align 1, !dbg !245
@.str.42 = private unnamed_addr constant [25 x i8] c"Unlock Gogetto (Potara).\00", align 1, !dbg !247
@.str.43 = private unnamed_addr constant [32 x i8] c"Desbloquea a Gogetto (Pothala).\00", align 1, !dbg !252
@.str.44 = private unnamed_addr constant [26 x i8] c"I want to fill my pockets\00", align 1, !dbg !257
@.str.45 = private unnamed_addr constant [28 x i8] c"Quiero llenar mis bolsillos\00", align 1, !dbg !262
@.str.46 = private unnamed_addr constant [21 x i8] c"Receive 50,000 Zeni.\00", align 1, !dbg !264
@.str.47 = private unnamed_addr constant [20 x i8] c"Recibe 50.000 zeni.\00", align 1, !dbg !266
@.str.48 = private unnamed_addr constant [28 x i8] c"I want to meet the androids\00", align 1, !dbg !268
@.str.49 = private unnamed_addr constant [31 x i8] c"Quiero conocer a los androides\00", align 1, !dbg !270
@.str.50 = private unnamed_addr constant [32 x i8] c"Unlock Dr. Gero\E2\80\99s Laboratory.\00", align 1, !dbg !275
@.str.51 = private unnamed_addr constant [35 x i8] c"Desbloquea el Laboratorio de Gero.\00", align 1, !dbg !277
@.str.52 = private unnamed_addr constant [44 x i8] c"I want each second of battle to last longer\00", align 1, !dbg !279
@.str.53 = private unnamed_addr constant [45 x i8] c"Quiero que cada segundo de combate dure m\C3\A1s\00", align 1, !dbg !281
@.str.54 = private unnamed_addr constant [55 x i8] c"Reveal the Slow Motion code. Combat runs at 75% speed.\00", align 1, !dbg !283
@.str.55 = private unnamed_addr constant [86 x i8] c"Revela la combinaci\C3\B3n de C\C3\A1mara lenta, que reduce la velocidad del combate al 75 %.\00", align 1, !dbg !285
@.str.56 = private unnamed_addr constant [34 x i8] c"I want to face an unlikely fusion\00", align 1, !dbg !290
@.str.57 = private unnamed_addr constant [44 x i8] c"Quiero enfrentarme a una fusi\C3\B3n inesperada\00", align 1, !dbg !292
@.str.58 = private unnamed_addr constant [15 x i8] c"Unlock Gokoro.\00", align 1, !dbg !294
@.str.59 = private unnamed_addr constant [21 x i8] c"Desbloquea a Gokoro.\00", align 1, !dbg !296
@.str.60 = private unnamed_addr constant [18 x i8] c"I want to be rich\00", align 1, !dbg !298
@.str.61 = private unnamed_addr constant [20 x i8] c"Quiero hacerme rico\00", align 1, !dbg !300
@.str.62 = private unnamed_addr constant [22 x i8] c"Receive 100,000 Zeni.\00", align 1, !dbg !302
@.str.63 = private unnamed_addr constant [21 x i8] c"Recibe 100.000 zeni.\00", align 1, !dbg !304
@.str.64 = private unnamed_addr constant [37 x i8] c"I want to fight in Buu\E2\80\99s labyrinth\00", align 1, !dbg !306
@.str.65 = private unnamed_addr constant [39 x i8] c"Quiero combatir en el laberinto de Buu\00", align 1, !dbg !311
@.str.66 = private unnamed_addr constant [19 x i8] c"Unlock Inside Buu.\00", align 1, !dbg !316
@.str.67 = private unnamed_addr constant [31 x i8] c"Desbloquea el Interior de Buu.\00", align 1, !dbg !318
@.str.68 = private unnamed_addr constant [37 x i8] c"I want even my allies to surprise me\00", align 1, !dbg !320
@.str.69 = private unnamed_addr constant [48 x i8] c"Quiero que hasta mis aliados sean impredecibles\00", align 1, !dbg !322
@.str.70 = private unnamed_addr constant [92 x i8] c"Reveal the Switcharoo code. Every 30 seconds, two opponents swap teams and retain their HP.\00", align 1, !dbg !324
@.str.71 = private unnamed_addr constant [128 x i8] c"Revela la combinaci\C3\B3n de Switcharoo. Cada 30 segundos intercambia a un luchador de cada equipo sin alterar sus puntos de vida.\00", align 1, !dbg !329
@.str.72 = private unnamed_addr constant [49 x i8] c"I want to challenge a Saiyan who defies the gods\00", align 1, !dbg !334
@.str.73 = private unnamed_addr constant [53 x i8] c"Quiero retar a un saiyajin que desaf\C3\ADa a los dioses\00", align 1, !dbg !339
@.str.74 = private unnamed_addr constant [22 x i8] c"Unlock Zaiko (Xicor).\00", align 1, !dbg !341
@.str.75 = private unnamed_addr constant [20 x i8] c"Desbloquea a Zaiko.\00", align 1, !dbg !343
@.str.76 = private unnamed_addr constant [27 x i8] c"I want to be a millionaire\00", align 1, !dbg !345
@.str.77 = private unnamed_addr constant [33 x i8] c"Quiero convertirme en millonario\00", align 1, !dbg !350
@.str.78 = private unnamed_addr constant [24 x i8] c"Receive 1,000,000 Zeni.\00", align 1, !dbg !355
@.str.79 = private unnamed_addr constant [26 x i8] c"Recibe 1.000.000 de zeni.\00", align 1, !dbg !360
@.str.80 = private unnamed_addr constant [41 x i8] c"I want to bring down the Red Ribbon Army\00", align 1, !dbg !362
@.str.81 = private unnamed_addr constant [35 x i8] c"Quiero acabar con la Patrulla Roja\00", align 1, !dbg !367
@.str.82 = private unnamed_addr constant [33 x i8] c"Unlock the Red Ribbon Army base.\00", align 1, !dbg !369
@.str.83 = private unnamed_addr constant [40 x i8] c"Desbloquea el Base de la Patrulla Roja.\00", align 1, !dbg !371
@.str.84 = private unnamed_addr constant [27 x i8] c"I want a god\E2\80\99s challenge\00", align 1, !dbg !373
@.str.85 = private unnamed_addr constant [26 x i8] c"Quiero el reto de un dios\00", align 1, !dbg !375
@.str.86 = private unnamed_addr constant [82 x i8] c"Reveal the Impartial Beerus code. Hit a rival to pass the mark within 20 seconds.\00", align 1, !dbg !377
@.str.87 = private unnamed_addr constant [135 x i8] c"Revela la combinaci\C3\B3n de Bills imparcial. Tienes 20 segundos para pasarle la marca a un rival con un golpe antes de que Bills ataque.\00", align 1, !dbg !382
@.str.88 = private unnamed_addr constant [27 x i8] c"I want to face destruction\00", align 1, !dbg !387
@.str.89 = private unnamed_addr constant [37 x i8] c"Quiero enfrentarme a la destrucci\C3\B3n\00", align 1, !dbg !389
@.str.90 = private unnamed_addr constant [15 x i8] c"Unlock Beerus.\00", align 1, !dbg !391
@.str.91 = private unnamed_addr constant [20 x i8] c"Desbloquea a Bills.\00", align 1, !dbg !393
@.str.92 = private unnamed_addr constant [29 x i8] c"I want to face the Omni-King\00", align 1, !dbg !395
@.str.93 = private unnamed_addr constant [35 x i8] c"Quiero enfrentarme al Rey del Todo\00", align 1, !dbg !400
@.str.94 = private unnamed_addr constant [13 x i8] c"Unlock Zeno.\00", align 1, !dbg !402
@.str.95 = private unnamed_addr constant [24 x i8] c"Desbloquea a Zeno-sama.\00", align 1, !dbg !404
@.str.96 = private unnamed_addr constant [47 x i8] c"I want to be the richest being in the universe\00", align 1, !dbg !406
@.str.97 = private unnamed_addr constant [45 x i8] c"Quiero ser la persona m\C3\A1s rica del universo\00", align 1, !dbg !408
@.str.98 = private unnamed_addr constant [26 x i8] c"Receive 100,000,000 Zeni.\00", align 1, !dbg !410
@.str.99 = private unnamed_addr constant [28 x i8] c"Recibe 100.000.000 de zeni.\00", align 1, !dbg !412
@.str.100 = private unnamed_addr constant [50 x i8] c"I want to enter the world champion\E2\80\99s tournament\00", align 1, !dbg !414
@.str.101 = private unnamed_addr constant [47 x i8] c"Quiero entrar al torneo del campe\C3\B3n del mundo\00", align 1, !dbg !416
@.str.102 = private unnamed_addr constant [32 x i8] c"Unlock Grand Tournament Island.\00", align 1, !dbg !418
@.str.103 = private unnamed_addr constant [53 x i8] c"Desbloquea el recinto del Gran Torneo de Mr. Sat\C3\A1n.\00", align 1, !dbg !420
@SpaceVoice_Say.greetings = internal unnamed_addr constant [3 x i32] [i32 10, i32 11, i32 4], align 4, !dbg !436
@SpaceVoice_Say.grants = internal unnamed_addr constant [3 x i32] [i32 1, i32 9, i32 6], align 4, !dbg !446
@SpaceVoice_Say.farewells = internal unnamed_addr constant [2 x i32] [i32 2, i32 3], align 4, !dbg !448
@spaceVoiceClock = internal unnamed_addr global i32 0, align 4, !dbg !453
@.str.104 = private unnamed_addr constant [15 x i8] c"SUPER/%02d.ADX\00", align 1, !dbg !451
@.str.105 = private unnamed_addr constant [24 x i8] c"BT3_WISH_PREVIEW_DRAGON\00", align 1, !dbg !455
@choice = internal unnamed_addr global i32 0, align 4, !dbg !459
@confirmYes = internal unnamed_addr global i32 0, align 4, !dbg !461
@.str.106 = private unnamed_addr constant [17 x i8] c"wish_last_dragon\00", align 1, !dbg !457
@__const.Wish_DrawDragon.weights = private unnamed_addr constant [4 x i32] [i32 40, i32 20, i32 20, i32 20], align 16
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4
@gShenCfm = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef range(i32 0, 2) i32 @Shen_Main() local_unnamed_addr #0 !dbg !472 {
    #dbg_value(i32 0, !476, !DIExpression(), !478)
    #dbg_value(i32 1, !477, !DIExpression(), !478)
  %1 = load ptr addrspace(271), ptr @gMenuArc12, align 4, !dbg !479
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !481
  br i1 %2, label %3, label %10, !dbg !482

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !483
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !485
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !485
  %7 = add nsw i32 %6, 24, !dbg !486
  %8 = tail call ptr @File_LoadSync(i32 noundef %7, ptr noundef null, i32 noundef 0) #11, !dbg !487
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !488
  store ptr addrspace(271) %9, ptr @gMenuArc12, align 4, !dbg !489
  br label %10, !dbg !490

10:                                               ; preds = %3, %0
  br label %11, !dbg !491

11:                                               ; preds = %10, %19
    #dbg_value(i32 1, !477, !DIExpression(), !478)
    #dbg_value(i32 0, !476, !DIExpression(), !478)
  %12 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !492
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !494
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !495
  switch i32 %14, label %19 [
    i32 70, label %15
    i32 71, label %21
  ], !dbg !496

15:                                               ; preds = %11
  tail call void @Bgm_Play(i32 noundef 68376) #11, !dbg !497
  tail call void @Pad_SetRepeat(i32 noundef 20, i32 noundef 1) #11, !dbg !499
  %16 = tail call i32 @Shen_Run(i32 noundef 2) #12, !dbg !500
  tail call void @Adx_StopAll() #11, !dbg !501
  tail call void @Pad_SetRepeat(i32 noundef 40, i32 noundef 3) #11, !dbg !502
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !503
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !504
  store i32 71, ptr addrspace(271) %18, align 4, !dbg !505
  br label %19, !dbg !506

19:                                               ; preds = %11, %15
    #dbg_value(i32 1, !477, !DIExpression(), !478)
    #dbg_value(i32 0, !476, !DIExpression(), !478)
  %20 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #11, !dbg !507
  br label %11, !dbg !508, !llvm.loop !509

21:                                               ; preds = %11
  %22 = tail call i32 @ShenSave_Run(i32 noundef 2) #11, !dbg !511
    #dbg_value(i32 0, !477, !DIExpression(), !478)
  tail call void @Adx_StopAll() #11, !dbg !512
    #dbg_value(i32 1, !476, !DIExpression(), !478)
  %23 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !513
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 24, !dbg !514
  store i32 4, ptr addrspace(271) %24, align 4, !dbg !515
  %25 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #11, !dbg !507
  %26 = load ptr addrspace(271), ptr @gMenuArc12, align 4, !dbg !516
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !518
  br i1 %27, label %30, label %28, !dbg !519

28:                                               ; preds = %21
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !520
  tail call void @Heap_Free(ptr noundef %29) #11, !dbg !522
  store ptr addrspace(271) null, ptr @gMenuArc12, align 4, !dbg !523
  br label %30, !dbg !524

30:                                               ; preds = %28, %21
  ret i32 0, !dbg !525
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !526 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !530 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local void @Pad_SetRepeat(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Shen_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !536 {
  %2 = alloca [4 x %struct.ShenEsenciaRow], align 16, !DIAssignID !635
  %3 = alloca %struct.ShenWork, align 4, !DIAssignID !636
    #dbg_assign(i1 poison, !541, !DIExpression(), !636, ptr %3, !DIExpression(), !637)
    #dbg_value(i32 %0, !540, !DIExpression(), !637)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !638
  %4 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 932) #11, !dbg !639
  %5 = call ptr @getenv(ptr noundef nonnull @.str) #11, !dbg !640
  %6 = icmp ne ptr %5, null, !dbg !641
  %7 = zext i1 %6 to i32, !dbg !642
  store i32 %7, ptr @sEsenciaWish, align 4, !dbg !643
  store i1 false, ptr @spacePrompted, align 4, !dbg !644
  store i32 0, ptr @spaceIdleFrames, align 4, !dbg !645
  store i32 0, ptr @spaceVoice, align 4, !dbg !646
  call void @Shen_Init(ptr noundef nonnull %3, i32 noundef %0) #12, !dbg !647
  call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #11, !dbg !648
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 924
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 868
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 908
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 152
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 876
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 916
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 884
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 880
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 864
  br label %18, !dbg !649

18:                                               ; preds = %235, %1
  call void @Gfx_BeginFrame() #11, !dbg !650
  call void @Pad_Update() #11, !dbg !651
  call void @ColorFade_Update() #11, !dbg !652
  call void @Snd_Update() #11, !dbg !653
    #dbg_value(ptr %3, !654, !DIExpression(), !661)
    #dbg_value(i32 poison, !660, !DIExpression(), !661)
  call void @Flash_Advance(ptr noundef nonnull %8) #11, !dbg !663
  call void @Shen_Draw(ptr noundef nonnull %3) #12, !dbg !666
  call void @ColorFade_Draw() #11, !dbg !667
    #dbg_value(ptr %3, !668, !DIExpression(), !688)
    #dbg_value(i32 0, !675, !DIExpression(), !688)
  %19 = load i32, ptr @sEsenciaWish, align 4, !dbg !690
  %20 = icmp eq i32 %19, 0, !dbg !692
  br i1 %20, label %227, label %21, !dbg !693

21:                                               ; preds = %18
  %22 = load i32, ptr @wishDragon, align 4, !dbg !694
  %23 = icmp sgt i32 %22, -1, !dbg !695
  %24 = load i32, ptr %9, align 4, !dbg !688
  %25 = and i32 %24, 3, !dbg !688
  %26 = icmp eq i32 %25, 1, !dbg !688
  br i1 %23, label %27, label %108, !dbg !696

27:                                               ; preds = %21
    #dbg_value(i1 %26, !676, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !697)
  br i1 %26, label %28, label %36, !dbg !698

28:                                               ; preds = %27
  %29 = load i32, ptr %10, align 4, !dbg !699
  switch i32 %29, label %34 [
    i32 1, label %36
    i32 2, label %35
    i32 0, label %30
  ], !dbg !700

30:                                               ; preds = %28
  %31 = and i32 %24, 512, !dbg !701
  %32 = icmp eq i32 %31, 0, !dbg !702
  %33 = select i1 %32, i32 1, i32 2, !dbg !703
  br label %36

34:                                               ; preds = %28
  br label %36, !dbg !704

35:                                               ; preds = %28
  br label %36, !dbg !705

36:                                               ; preds = %35, %34, %30, %28, %27
  %37 = phi i32 [ 0, %27 ], [ 3, %28 ], [ 4, %35 ], [ %33, %30 ], [ 1, %34 ], !dbg !706
    #dbg_value(i32 %37, !679, !DIExpression(), !697)
    #dbg_value(i32 0, !680, !DIExpression(), !697)
  %38 = zext nneg i32 %22 to i64, !dbg !707
  %39 = getelementptr inbounds nuw i32, ptr @starts, i64 %38, !dbg !707
  %40 = load i32, ptr %39, align 4, !dbg !708
    #dbg_value(i32 %40, !681, !DIExpression(), !697)
  %41 = getelementptr i8, ptr %39, i64 4, !dbg !709
  %42 = load i32, ptr %41, align 4, !dbg !709
  %43 = icmp slt i32 %40, %42, !dbg !711
  br i1 %43, label %44, label %71, !dbg !712

44:                                               ; preds = %36
  %45 = sext i32 %40 to i64, !dbg !713
  br label %46, !dbg !713

46:                                               ; preds = %61, %44
  %47 = phi i64 [ %45, %44 ], [ %63, %61 ]
  %48 = phi i32 [ 0, %44 ], [ %62, %61 ]
    #dbg_value(i32 %48, !680, !DIExpression(), !697)
    #dbg_value(i64 %47, !681, !DIExpression(), !697)
  %49 = getelementptr inbounds %struct.WishEntry, ptr @wishes, i64 %47, !dbg !714
  %50 = call fastcc i32 @Wish_Owned(ptr noundef nonnull %49) #12, !dbg !716
  %51 = icmp eq i32 %50, 0, !dbg !717
  %52 = load i32, ptr @wishDragon, align 4, !dbg !718
  %53 = sext i32 %52 to i64, !dbg !719
  br i1 %51, label %61, label %54, !dbg !720

54:                                               ; preds = %46
  %55 = getelementptr inbounds i32, ptr @starts, i64 %53, !dbg !721
  %56 = load i32, ptr %55, align 4, !dbg !721
  %57 = trunc nsw i64 %47 to i32, !dbg !722
  %58 = sub nsw i32 %57, %56, !dbg !722
  %59 = shl nuw i32 1, %58, !dbg !723
  %60 = or i32 %59, %48, !dbg !724
    #dbg_value(i32 %60, !680, !DIExpression(), !697)
  br label %61, !dbg !725

61:                                               ; preds = %54, %46
  %62 = phi i32 [ %60, %54 ], [ %48, %46 ], !dbg !697
    #dbg_value(i32 %62, !680, !DIExpression(), !697)
  %63 = add nsw i64 %47, 1, !dbg !726
    #dbg_value(i64 %63, !681, !DIExpression(), !697)
  %64 = getelementptr i32, ptr @starts, i64 %53, !dbg !709
  %65 = getelementptr i8, ptr %64, i64 4, !dbg !709
  %66 = load i32, ptr %65, align 4, !dbg !709
  %67 = sext i32 %66 to i64, !dbg !727
  %68 = icmp slt i64 %63, %67, !dbg !727
  br i1 %68, label %46, label %69, !dbg !728, !llvm.loop !729

69:                                               ; preds = %61
  %70 = load i32, ptr %9, align 4, !dbg !731
  br label %71, !dbg !731

71:                                               ; preds = %69, %36
  %72 = phi i32 [ %22, %36 ], [ %52, %69 ]
  %73 = phi i32 [ %24, %36 ], [ %70, %69 ], !dbg !731
  %74 = phi i32 [ 0, %36 ], [ %62, %69 ], !dbg !697
  %75 = and i32 %73, 256, !dbg !732
  %76 = icmp eq i32 %75, 0, !dbg !733
  br i1 %76, label %77, label %83, !dbg !734

77:                                               ; preds = %71
    #dbg_value(i1 poison, !682, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !697)
  %78 = load i32, ptr @choice, align 4, !dbg !735
  %79 = load i32, ptr @confirmYes, align 4, !dbg !736
  %80 = load i32, ptr %15, align 4, !dbg !737
  %81 = load i32, ptr %16, align 4, !dbg !738
  %82 = sub nsw i32 %80, %81, !dbg !739
  br label %98, !dbg !740

83:                                               ; preds = %71
  %84 = call i32 @Voice_GetStat(i32 noundef 0) #11, !dbg !741
  %85 = icmp eq i32 %84, 5, !dbg !742
    #dbg_value(i1 %85, !682, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !697)
  %86 = load i32, ptr @wishDragon, align 4, !dbg !743
  %87 = load i32, ptr @choice, align 4, !dbg !735
  %88 = load i32, ptr @confirmYes, align 4, !dbg !736
  %89 = load i32, ptr %15, align 4, !dbg !737
  %90 = load i32, ptr %16, align 4, !dbg !738
  %91 = sub nsw i32 %89, %90, !dbg !739
  br i1 %85, label %98, label %92, !dbg !740

92:                                               ; preds = %83
  %93 = icmp eq i32 %86, 3, !dbg !744
  br i1 %93, label %94, label %96, !dbg !745

94:                                               ; preds = %92
  %95 = load i32, ptr @spaceVoice, align 4, !dbg !746
  br label %98, !dbg !747

96:                                               ; preds = %92
  %97 = load i32, ptr %17, align 4, !dbg !748
  br label %98, !dbg !747

98:                                               ; preds = %96, %94, %83, %77
  %99 = phi i32 [ %91, %96 ], [ %91, %94 ], [ %91, %83 ], [ %82, %77 ]
  %100 = phi i32 [ %88, %96 ], [ %88, %94 ], [ %88, %83 ], [ %79, %77 ]
  %101 = phi i32 [ %87, %96 ], [ %87, %94 ], [ %87, %83 ], [ %78, %77 ]
  %102 = phi i32 [ %86, %96 ], [ 3, %94 ], [ %86, %83 ], [ %72, %77 ]
  %103 = phi i32 [ %97, %96 ], [ %95, %94 ], [ -1, %83 ], [ -1, %77 ], !dbg !749
  call void @Port_WishView(i32 noundef %102, i32 noundef %101, i32 noundef %37, i32 noundef %100, i32 noundef %74, i32 noundef %99, i32 noundef %103) #11, !dbg !750
  %104 = load i32, ptr %16, align 4, !dbg !751
  %105 = load i32, ptr %15, align 4, !dbg !752
  %106 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !753
  %107 = zext i8 %106 to i32, !dbg !754
  call void @Port_EsenciaWishFrame(i32 noundef %37, i32 noundef %104, i32 noundef %105, i32 noundef %107) #11, !dbg !755
  br label %227

108:                                              ; preds = %21
  br i1 %26, label %109, label %210, !dbg !756

109:                                              ; preds = %108
    #dbg_value(i32 1, !675, !DIExpression(), !688)
  %110 = load i32, ptr %10, align 4, !dbg !758
  switch i32 %110, label %210 [
    i32 1, label %111
    i32 2, label %117
    i32 0, label %121
  ], !dbg !761

111:                                              ; preds = %109
  %112 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !762
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 72, !dbg !764
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !764
  %115 = icmp eq i32 %114, 0, !dbg !762
  %116 = select i1 %115, i32 3, i32 5, !dbg !765
    #dbg_value(i32 %116, !675, !DIExpression(), !688)
  br label %210, !dbg !766

117:                                              ; preds = %109
  %118 = call i32 @GetWin_IsAnimating() #11, !dbg !767
  %119 = icmp eq i32 %118, 0, !dbg !767
  %120 = select i1 %119, i32 4, i32 1, !dbg !770
    #dbg_value(i32 %120, !675, !DIExpression(), !688)
  br label %210, !dbg !771

121:                                              ; preds = %109
  %122 = and i32 %24, 512, !dbg !772
  %123 = icmp eq i32 %122, 0, !dbg !774
  br i1 %123, label %210, label %124, !dbg !775

124:                                              ; preds = %121
    #dbg_value(i32 2, !675, !DIExpression(), !688)
    #dbg_assign(i1 poison, !776, !DIExpression(), !635, ptr %2, !DIExpression(), !804)
    #dbg_value(ptr %3, !779, !DIExpression(), !804)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !807
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(560) %2, i8 0, i64 560, i1 false), !dbg !808, !DIAssignID !809
    #dbg_assign(i8 0, !776, !DIExpression(), !809, ptr %2, !DIExpression(), !804)
  %125 = load ptr addrspace(271), ptr %11, align 4, !dbg !810
    #dbg_value(ptr addrspace(271) %125, !780, !DIExpression(), !804)
  %126 = load ptr addrspace(271), ptr %12, align 4, !dbg !811
    #dbg_value(ptr addrspace(271) %126, !783, !DIExpression(), !804)
    #dbg_value(i32 0, !786, !DIExpression(), !804)
  %127 = load i32, ptr %13, align 4
  %128 = icmp eq i32 %127, 1
  %129 = icmp eq i32 %127, 2
  %130 = select i1 %129, i32 11, i32 0
  %131 = select i1 %128, i32 4, i32 %130
  %132 = getelementptr i32, ptr addrspace(271) %126, i32 %131, !dbg !812
  %133 = load ptr addrspace(271), ptr @gSaveData, align 4
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 3088
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 3112
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 11976
  br label %137, !dbg !813

137:                                              ; preds = %203, %124
  %138 = phi i64 [ 0, %124 ], [ %204, %203 ]
  %139 = phi ptr addrspace(271) [ %125, %124 ], [ %206, %203 ]
    #dbg_value(ptr addrspace(271) %139, !780, !DIExpression(), !804)
    #dbg_value(i64 %138, !786, !DIExpression(), !804)
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !814
    #dbg_value(!DIArgList(i32 %140, i32 %131), !787, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !815)
  %141 = getelementptr i32, ptr addrspace(271) %132, i32 %140, !dbg !816
  %142 = getelementptr i8, ptr addrspace(271) %141, i32 4, !dbg !816
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !816
  %144 = and i32 %143, -4, !dbg !817
    #dbg_value(i32 %144, !790, !DIExpression(), !815)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 %144, !dbg !818
    #dbg_value(ptr addrspace(271) %145, !791, !DIExpression(), !815)
    #dbg_value(i32 0, !792, !DIExpression(), !815)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 4, !dbg !819
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 8, !dbg !820
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !821
  %149 = getelementptr inbounds nuw %struct.ShenEsenciaRow, ptr %2, i64 %138, !dbg !822
  store i32 %148, ptr %149, align 4, !dbg !823
  %150 = load i32, ptr addrspace(271) %146, align 4, !dbg !824
  %151 = getelementptr inbounds nuw i8, ptr %149, i64 4, !dbg !825
  store i32 %150, ptr %151, align 4, !dbg !826
  %152 = add nsw i32 %150, -1, !dbg !827
    #dbg_value(i32 %148, !828, !DIExpression(), !834)
    #dbg_value(i32 %152, !833, !DIExpression(), !834)
  switch i32 %148, label %173 [
    i32 0, label %153
    i32 1, label %158
    i32 2, label %164
  ], !dbg !836

153:                                              ; preds = %137
  %154 = getelementptr inbounds i8, ptr addrspace(271) %136, i32 %152, !dbg !837
  %155 = load i8, ptr addrspace(271) %154, align 1, !dbg !837
  %156 = and i8 %155, 1, !dbg !839
  %157 = zext nneg i8 %156 to i32, !dbg !840
  br label %173, !dbg !841

158:                                              ; preds = %137
  %159 = load i64, ptr addrspace(271) %135, align 8, !dbg !842
  %160 = zext nneg i32 %152 to i64, !dbg !843
  %161 = lshr i64 %159, %160, !dbg !844
  %162 = trunc i64 %161 to i32, !dbg !844
  %163 = and i32 %162, 1, !dbg !844
  br label %173, !dbg !845

164:                                              ; preds = %137
  %165 = sdiv i32 %152, 64, !dbg !846
  %166 = getelementptr inbounds i64, ptr addrspace(271) %134, i32 %165, !dbg !847
  %167 = load i64, ptr addrspace(271) %166, align 8, !dbg !847
  %168 = srem i32 %152, 64, !dbg !848
  %169 = zext nneg i32 %168 to i64, !dbg !849
  %170 = lshr i64 %167, %169, !dbg !850
  %171 = trunc i64 %170 to i32, !dbg !850
  %172 = and i32 %171, 1, !dbg !850
  br label %173, !dbg !851

173:                                              ; preds = %164, %158, %153, %137
  %174 = phi i32 [ %172, %164 ], [ %157, %153 ], [ %163, %158 ], [ 0, %137 ], !dbg !834
  %175 = getelementptr inbounds nuw i8, ptr %149, i64 8, !dbg !852
  store i32 %174, ptr %175, align 4, !dbg !853
  %176 = load i16, ptr addrspace(271) %145, align 2, !dbg !854
  %177 = icmp eq i16 %176, -257, !dbg !856
  %178 = select i1 %177, i32 2, i32 0, !dbg !857
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 %178, !dbg !857
    #dbg_value(ptr addrspace(271) %179, !791, !DIExpression(), !815)
    #dbg_value(i32 0, !792, !DIExpression(), !815)
  %180 = getelementptr inbounds nuw i8, ptr %149, i64 12
  br label %181, !dbg !858

181:                                              ; preds = %197, %173
  %182 = phi i64 [ 0, %173 ], [ %199, %197 ]
  %183 = phi ptr addrspace(271) [ %179, %173 ], [ %198, %197 ]
    #dbg_value(i64 %182, !792, !DIExpression(), !815)
    #dbg_value(ptr addrspace(271) %183, !791, !DIExpression(), !815)
  %184 = load i16, ptr addrspace(271) %183, align 2, !dbg !859
  %185 = icmp ugt i16 %184, 31, !dbg !860
  br i1 %185, label %186, label %203, !dbg !861

186:                                              ; preds = %181
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 2, !dbg !862
    #dbg_value(ptr addrspace(271) %187, !791, !DIExpression(), !815)
    #dbg_value(i64 %182, !792, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !815)
  %188 = getelementptr inbounds nuw i16, ptr %180, i64 %182, !dbg !863
  store i16 %184, ptr %188, align 2, !dbg !864
  %189 = load i16, ptr addrspace(271) %187, align 2, !dbg !859
  %190 = icmp ugt i16 %189, 31, !dbg !860
  br i1 %190, label %191, label %203, !dbg !865

191:                                              ; preds = %186
    #dbg_value(i64 %182, !792, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !815)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !866
    #dbg_value(ptr addrspace(271) %192, !791, !DIExpression(), !815)
    #dbg_value(i64 %182, !792, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !815)
  %193 = getelementptr inbounds nuw i16, ptr %180, i64 %182, !dbg !863
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 2, !dbg !863
  store i16 %189, ptr %194, align 2, !dbg !867
  %195 = load i16, ptr addrspace(271) %192, align 2, !dbg !859
  %196 = icmp ugt i16 %195, 31, !dbg !860
  br i1 %196, label %197, label %203, !dbg !868

197:                                              ; preds = %191
    #dbg_value(i64 %182, !792, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !815)
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 6, !dbg !869
    #dbg_value(ptr addrspace(271) %198, !791, !DIExpression(), !815)
  %199 = add nuw nsw i64 %182, 3, !dbg !870
    #dbg_value(i64 %199, !792, !DIExpression(), !815)
  %200 = getelementptr inbounds nuw i16, ptr %180, i64 %182, !dbg !863
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 4, !dbg !863
  store i16 %195, ptr %201, align 2, !dbg !871
  %202 = icmp eq i64 %199, 63, !dbg !872
  br i1 %202, label %203, label %181, !dbg !873, !llvm.loop !874

203:                                              ; preds = %197, %191, %186, %181
  %204 = add nuw nsw i64 %138, 1, !dbg !877
    #dbg_value(i64 %204, !786, !DIExpression(), !804)
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 16, !dbg !878
  %206 = load ptr addrspace(271), ptr addrspace(271) %205, align 4, !dbg !879
    #dbg_value(ptr addrspace(271) %206, !780, !DIExpression(), !804)
  %207 = icmp eq i64 %204, 4, !dbg !880
  br i1 %207, label %208, label %137, !dbg !881, !llvm.loop !882

208:                                              ; preds = %203
  %209 = load i32, ptr %14, align 4, !dbg !885
  call void @Port_EsenciaWishRows(ptr noundef nonnull %2, i32 noundef %209) #11, !dbg !886
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !887
  br label %210, !dbg !888

210:                                              ; preds = %208, %121, %117, %111, %109, %108
  %211 = phi i32 [ 0, %108 ], [ %116, %111 ], [ %120, %117 ], [ 2, %208 ], [ 1, %121 ], [ 1, %109 ], !dbg !688
    #dbg_value(i32 %211, !675, !DIExpression(), !688)
  %212 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !889
    #dbg_value(i8 %212, !683, !DIExpression(), !890)
  %213 = load i32, ptr %15, align 4, !dbg !891
    #dbg_value(i32 %213, !685, !DIExpression(), !890)
  %214 = load i32, ptr %16, align 4, !dbg !892
    #dbg_value(i32 %214, !686, !DIExpression(), !890)
    #dbg_value(ptr %3, !893, !DIExpression(), !898)
  %215 = load i32, ptr @wishDragon, align 4, !dbg !900
  %216 = icmp eq i32 %215, 3, !dbg !901
  br i1 %216, label %217, label %224, !dbg !902

217:                                              ; preds = %210
  %218 = load i32, ptr %17, align 4, !dbg !903
  %219 = load i32, ptr @spaceVoice, align 4
  %220 = icmp slt i32 %218, 0, !dbg !904
  %221 = shl i32 %219, 16, !dbg !905
  %222 = select i1 %220, i32 0, i32 %221, !dbg !904
  %223 = or disjoint i32 %222, %211, !dbg !906
  br label %224, !dbg !904

224:                                              ; preds = %217, %210
  %225 = phi i32 [ %211, %210 ], [ %223, %217 ], !dbg !907
    #dbg_value(i32 %225, !687, !DIExpression(), !890)
  %226 = zext i8 %212 to i32, !dbg !908
  call void @Port_EsenciaWishFrame(i32 noundef %225, i32 noundef %214, i32 noundef %213, i32 noundef %226) #11, !dbg !909
  br label %227, !dbg !910

227:                                              ; preds = %18, %98, %224
  %228 = call i32 @SpaceWish_HasHalfFrame() #11, !dbg !911
    #dbg_value(i32 %228, !632, !DIExpression(), !912)
  %229 = icmp eq i32 %228, 0, !dbg !913
  %230 = select i1 %229, i32 2, i32 1, !dbg !913
  call void @Gfx_EndFrame(i32 noundef %230) #11, !dbg !914
  br i1 %229, label %232, label %231, !dbg !915

231:                                              ; preds = %227
  call void @Dma_Flush() #11, !dbg !917
  call void @SpaceWish_DrawHalfFrame() #11, !dbg !919
  call void @ColorFade_Draw() #11, !dbg !920
  call void @Gfx_EndFrame(i32 noundef 1) #11, !dbg !921
  br label %232, !dbg !922

232:                                              ; preds = %231, %227
  call void @Dma_Flush() #11, !dbg !923
  call void @File_Stub264D90() #11, !dbg !924
  %233 = call i32 @Shen_UpdateExit(ptr noundef nonnull %3) #12, !dbg !925
  %234 = icmp eq i32 %233, 0, !dbg !927
  br i1 %234, label %235, label %236, !dbg !928

235:                                              ; preds = %232
  call void @Shen_Update(ptr noundef nonnull %3) #12, !dbg !929
  br label %18

236:                                              ; preds = %232
  call void @Port_EsenciaWishFrame(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #11, !dbg !930
  store i32 -1, ptr @wishDragon, align 4, !dbg !931
  call void @Port_WishView(i32 noundef -1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef -1) #11, !dbg !932
  store i32 0, ptr @sEsenciaWish, align 4, !dbg !933
  call void @Shen_Term(ptr noundef nonnull %3) #12, !dbg !934
  call void @Dma_ResetBuffers() #11, !dbg !935
  %237 = getelementptr inbounds nuw i8, ptr %3, i64 860, !dbg !936
  %238 = load i32, ptr %237, align 4, !dbg !937
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !938
  ret i32 %238, !dbg !939
}

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !943 dso_local i32 @ShenSave_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !944 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !947 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenList_Free(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !951 {
    #dbg_value(ptr %0, !956, !DIExpression(), !959)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !960
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !961
    #dbg_value(ptr addrspace(271) %3, !957, !DIExpression(), !959)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !962
  %5 = icmp eq i32 %4, 0, !dbg !963
  br i1 %5, label %13, label %6, !dbg !964

6:                                                ; preds = %1, %6
  %7 = phi ptr addrspace(271) [ %9, %6 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %7, !957, !DIExpression(), !959)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !965
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !967
    #dbg_value(ptr addrspace(271) %9, !958, !DIExpression(), !959)
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !968
  tail call void @Heap_Free(ptr noundef %10) #11, !dbg !969
    #dbg_value(ptr addrspace(271) %9, !957, !DIExpression(), !959)
  %11 = load i32, ptr addrspace(271) %9, align 4, !dbg !962
  %12 = icmp eq i32 %11, 0, !dbg !970
  br i1 %12, label %13, label %6, !dbg !971, !llvm.loop !972

13:                                               ; preds = %6, %1
  ret void, !dbg !975
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenList_Build(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !976 {
    #dbg_value(ptr %0, !980, !DIExpression(), !988)
    #dbg_value(i32 %1, !981, !DIExpression(), !988)
    #dbg_value(i32 1, !982, !DIExpression(), !988)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !989
    #dbg_value(ptr addrspace(271) %3, !983, !DIExpression(), !988)
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !990
    #dbg_value(i32 0, !984, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) null, !985, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %3, !986, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) null, !987, !DIExpression(), !988)
  %4 = icmp ugt i32 %1, 1, !dbg !991
  br i1 %4, label %5, label %36, !dbg !993

5:                                                ; preds = %2
  %6 = add i32 %1, -2
  %7 = icmp eq i32 %6, 0, !dbg !994
  br i1 %7, label %25, label %8, !dbg !994

8:                                                ; preds = %5
  %9 = add i32 %1, -3
  br label %10, !dbg !993

10:                                               ; preds = %8, %10
  %11 = phi i32 [ 1, %8 ], [ %21, %10 ]
  %12 = phi ptr addrspace(271) [ null, %8 ], [ %14, %10 ]
  %13 = phi i32 [ 0, %8 ], [ %18, %10 ]
  %14 = phi ptr addrspace(271) [ %3, %8 ], [ %16, %10 ]
    #dbg_value(i32 %11, !982, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %12, !985, !DIExpression(), !988)
    #dbg_value(i32 %13, !984, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %14, !983, !DIExpression(), !988)
  %15 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !995
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !997
    #dbg_value(ptr addrspace(271) %16, !987, !DIExpression(), !988)
  %17 = tail call ptr @memset(ptr noundef %15, i32 noundef 0, i32 noundef 20) #11, !dbg !998
  %18 = add i32 %13, 1, !dbg !999
    #dbg_value(i32 %18, !984, !DIExpression(), !988)
  store i32 %11, ptr addrspace(271) %16, align 4, !dbg !1000
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !1001
  store ptr addrspace(271) %12, ptr addrspace(271) %19, align 4, !dbg !1002
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1003
  store ptr addrspace(271) %16, ptr addrspace(271) %20, align 4, !dbg !1004
    #dbg_value(ptr addrspace(271) %14, !985, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %16, !983, !DIExpression(), !988)
  %21 = add nuw i32 %11, 1, !dbg !1005
    #dbg_value(i32 %21, !982, !DIExpression(), !988)
  %22 = icmp eq i32 %13, %9, !dbg !1006
  br i1 %22, label %23, label %10, !dbg !1007, !llvm.loop !1008

23:                                               ; preds = %10
  %24 = icmp eq i32 %18, %6, !dbg !1011
  br label %25, !dbg !1013

25:                                               ; preds = %23, %5
  %26 = phi i32 [ 1, %5 ], [ %21, %23 ], !dbg !1013
  %27 = phi ptr addrspace(271) [ null, %5 ], [ %14, %23 ], !dbg !1013
  %28 = phi i1 [ true, %5 ], [ %24, %23 ], !dbg !1013
  %29 = phi ptr addrspace(271) [ %3, %5 ], [ %16, %23 ], !dbg !1013
    #dbg_value(i32 %26, !982, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %27, !985, !DIExpression(), !988)
    #dbg_value(i32 poison, !984, !DIExpression(), !988)
    #dbg_value(ptr addrspace(271) %29, !983, !DIExpression(), !988)
  %30 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !1014
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !1015
    #dbg_value(ptr addrspace(271) %31, !987, !DIExpression(), !988)
  %32 = tail call ptr @memset(ptr noundef %30, i32 noundef 0, i32 noundef 20) #11, !dbg !998
    #dbg_value(i32 poison, !984, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !988)
  store i32 %26, ptr addrspace(271) %31, align 4, !dbg !1016
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !1001
  store ptr addrspace(271) %27, ptr addrspace(271) %33, align 4, !dbg !1017
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1003
  store ptr addrspace(271) %31, ptr addrspace(271) %34, align 4, !dbg !1018
    #dbg_value(ptr addrspace(271) %29, !985, !DIExpression(), !988)
  %35 = select i1 %28, ptr addrspace(271) %29, ptr addrspace(271) %31, !dbg !1019
  br label %36, !dbg !1019

36:                                               ; preds = %25, %2
  %37 = phi ptr addrspace(271) [ %3, %2 ], [ %35, %25 ], !dbg !988
  %38 = phi ptr addrspace(271) [ null, %2 ], [ %31, %25 ], !dbg !988
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1013
  store ptr addrspace(271) %38, ptr addrspace(271) %39, align 4, !dbg !1020
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !1021
  store ptr addrspace(271) %3, ptr addrspace(271) %40, align 4, !dbg !1022
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !1023
  store ptr addrspace(271) %37, ptr addrspace(271) %41, align 4, !dbg !1024
  ret void, !dbg !1025
}

; Function Attrs: noimplicitfloat
declare !dbg !1026 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1029 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ShenList_Find(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1032 {
    #dbg_value(ptr %0, !1036, !DIExpression(), !1039)
    #dbg_value(i32 %1, !1037, !DIExpression(), !1039)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1040
    #dbg_value(ptr addrspace(271) %3, !1038, !DIExpression(), !1039)
  %4 = icmp slt i32 %1, 0, !dbg !1041
  br i1 %4, label %5, label %10, !dbg !1043

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1044
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1044
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1045
  %9 = icmp ult i32 %8, %1, !dbg !1046
  br i1 %9, label %21, label %10, !dbg !1047

10:                                               ; preds = %5, %2
  %11 = load i32, ptr %0, align 4, !dbg !1048
  %12 = icmp eq i32 %11, %1, !dbg !1050
  br i1 %12, label %21, label %13, !dbg !1051

13:                                               ; preds = %10, %13
  %14 = phi ptr addrspace(271) [ %16, %13 ], [ %3, %10 ], !dbg !1039
    #dbg_value(ptr addrspace(271) %14, !1038, !DIExpression(), !1039)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1052
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1055
    #dbg_value(ptr addrspace(271) %16, !1038, !DIExpression(), !1039)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1056
  %18 = icmp eq i32 %17, %1, !dbg !1057
  br i1 %18, label %19, label %13, !dbg !1058, !llvm.loop !1059

19:                                               ; preds = %13
  %20 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1062
  br label %21, !dbg !1062

21:                                               ; preds = %10, %19, %5
  %22 = phi ptr [ null, %5 ], [ %0, %10 ], [ %20, %19 ], !dbg !1039
  ret ptr %22, !dbg !1063
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @ShenList_StepWish(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1064 {
    #dbg_value(ptr %0, !1069, !DIExpression(), !1073)
    #dbg_value(i32 %1, !1070, !DIExpression(), !1073)
    #dbg_value(i32 %1, !1071, !DIExpression(), !1073)
    #dbg_value(i32 0, !1072, !DIExpression(), !1073)
  %3 = icmp eq i32 %1, 0, !dbg !1074
  br i1 %3, label %54, label %4, !dbg !1076

4:                                                ; preds = %2
  %5 = icmp slt i32 %1, 0, !dbg !1077
  %6 = tail call i32 @llvm.abs.i32(i32 %1, i1 true), !dbg !1079
    #dbg_value(i32 %6, !1070, !DIExpression(), !1073)
  %7 = select i1 %5, i64 12, i64 16
    #dbg_value(i32 0, !1072, !DIExpression(), !1073)
    #dbg_value(ptr %0, !1069, !DIExpression(), !1073)
  %8 = and i32 %6, 7, !dbg !1080
  %9 = icmp samesign ult i32 %6, 8, !dbg !1080
  br i1 %9, label %43, label %10, !dbg !1080

10:                                               ; preds = %4
  %11 = and i32 %6, 2147483640, !dbg !1081
  br label %12, !dbg !1081

12:                                               ; preds = %12, %10
  %13 = phi ptr [ %0, %10 ], [ %38, %12 ]
  %14 = phi i32 [ 0, %10 ], [ %39, %12 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !1073)
    #dbg_value(ptr %13, !1069, !DIExpression(), !1073)
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 %7, !dbg !1082
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !1086
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1086
    #dbg_value(ptr %17, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1073)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %7, !dbg !1087
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !1086
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1086
    #dbg_value(ptr %20, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1073)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 %7, !dbg !1088
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !1086
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1086
    #dbg_value(ptr %23, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1073)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %7, !dbg !1089
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1086
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1086
    #dbg_value(ptr %26, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1073)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 %7, !dbg !1090
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !1086
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1086
    #dbg_value(ptr %29, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1073)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 %7, !dbg !1091
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !1086
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1086
    #dbg_value(ptr %32, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1073)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %7, !dbg !1092
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !1086
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1086
    #dbg_value(ptr %35, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1073)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %7, !dbg !1093
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !1086
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1086
    #dbg_value(ptr %38, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1073)
  %39 = add i32 %14, 8, !dbg !1094
  %40 = icmp eq i32 %39, %11, !dbg !1094
  br i1 %40, label %41, label %12, !dbg !1094, !llvm.loop !1095

41:                                               ; preds = %12
  %42 = icmp eq i32 %8, 0, !dbg !1080
  br i1 %42, label %54, label %43, !dbg !1080

43:                                               ; preds = %41, %4
  %44 = phi ptr [ %0, %4 ], [ %38, %41 ]
  %45 = icmp ne i32 %8, 0, !dbg !1097
  tail call void @llvm.assume(i1 %45), !dbg !1097
  br label %46, !dbg !1097

46:                                               ; preds = %46, %43
  %47 = phi ptr [ %44, %43 ], [ %51, %46 ]
  %48 = phi i32 [ 0, %43 ], [ %52, %46 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !1073)
    #dbg_value(ptr %47, !1069, !DIExpression(), !1073)
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 %7, !dbg !1098
  %50 = load ptr addrspace(271), ptr %49, align 4, !dbg !1086
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1086
    #dbg_value(ptr %51, !1069, !DIExpression(), !1073)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1073)
  %52 = add i32 %48, 1, !dbg !1099
  %53 = icmp eq i32 %52, %8, !dbg !1099
  br i1 %53, label %54, label %46, !dbg !1099, !llvm.loop !1100

54:                                               ; preds = %41, %46, %2
  %55 = phi ptr [ %0, %2 ], [ %38, %41 ], [ %51, %46 ]
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 4, !dbg !1073
  ret ptr %56, !dbg !1102
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ShenList_Step(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1103 {
    #dbg_value(ptr %0, !1105, !DIExpression(), !1109)
    #dbg_value(i32 %1, !1106, !DIExpression(), !1109)
    #dbg_value(i32 %1, !1107, !DIExpression(), !1109)
    #dbg_value(i32 0, !1108, !DIExpression(), !1109)
  %3 = icmp eq i32 %1, 0, !dbg !1110
  br i1 %3, label %54, label %4, !dbg !1112

4:                                                ; preds = %2
  %5 = icmp slt i32 %1, 0, !dbg !1113
  %6 = tail call i32 @llvm.abs.i32(i32 %1, i1 true), !dbg !1115
    #dbg_value(i32 %6, !1106, !DIExpression(), !1109)
  %7 = select i1 %5, i64 12, i64 16
    #dbg_value(i32 0, !1108, !DIExpression(), !1109)
    #dbg_value(ptr %0, !1105, !DIExpression(), !1109)
  %8 = and i32 %6, 7, !dbg !1116
  %9 = icmp samesign ult i32 %6, 8, !dbg !1116
  br i1 %9, label %43, label %10, !dbg !1116

10:                                               ; preds = %4
  %11 = and i32 %6, 2147483640, !dbg !1117
  br label %12, !dbg !1117

12:                                               ; preds = %12, %10
  %13 = phi ptr [ %0, %10 ], [ %38, %12 ]
  %14 = phi i32 [ 0, %10 ], [ %39, %12 ]
    #dbg_value(i32 poison, !1108, !DIExpression(), !1109)
    #dbg_value(ptr %13, !1105, !DIExpression(), !1109)
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 %7, !dbg !1118
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !1122
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1122
    #dbg_value(ptr %17, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1109)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %7, !dbg !1123
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !1122
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1122
    #dbg_value(ptr %20, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1109)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 %7, !dbg !1124
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !1122
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1122
    #dbg_value(ptr %23, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1109)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 %7, !dbg !1125
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1122
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1122
    #dbg_value(ptr %26, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1109)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 %7, !dbg !1126
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !1122
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1122
    #dbg_value(ptr %29, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1109)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 %7, !dbg !1127
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !1122
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1122
    #dbg_value(ptr %32, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1109)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %7, !dbg !1128
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !1122
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1122
    #dbg_value(ptr %35, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1109)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %7, !dbg !1129
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !1122
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1122
    #dbg_value(ptr %38, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1109)
  %39 = add i32 %14, 8, !dbg !1130
  %40 = icmp eq i32 %39, %11, !dbg !1130
  br i1 %40, label %41, label %12, !dbg !1130, !llvm.loop !1131

41:                                               ; preds = %12
  %42 = icmp eq i32 %8, 0, !dbg !1116
  br i1 %42, label %54, label %43, !dbg !1116

43:                                               ; preds = %41, %4
  %44 = phi ptr [ %0, %4 ], [ %38, %41 ]
  %45 = icmp ne i32 %8, 0, !dbg !1133
  tail call void @llvm.assume(i1 %45), !dbg !1133
  br label %46, !dbg !1133

46:                                               ; preds = %46, %43
  %47 = phi ptr [ %44, %43 ], [ %51, %46 ]
  %48 = phi i32 [ 0, %43 ], [ %52, %46 ]
    #dbg_value(i32 poison, !1108, !DIExpression(), !1109)
    #dbg_value(ptr %47, !1105, !DIExpression(), !1109)
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 %7, !dbg !1134
  %50 = load ptr addrspace(271), ptr %49, align 4, !dbg !1122
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1122
    #dbg_value(ptr %51, !1105, !DIExpression(), !1109)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1109)
  %52 = add i32 %48, 1, !dbg !1135
  %53 = icmp eq i32 %52, %8, !dbg !1135
  br i1 %53, label %54, label %46, !dbg !1135, !llvm.loop !1136

54:                                               ; preds = %41, %46, %2
  %55 = phi ptr [ %0, %2 ], [ %38, %41 ], [ %51, %46 ], !dbg !1109
  ret ptr %55, !dbg !1137
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_SpaceWishChosen() local_unnamed_addr #4 !dbg !1138 {
  %1 = load i32, ptr @wishDragon, align 4, !dbg !1141
  %2 = icmp eq i32 %1, 3, !dbg !1142
  %3 = zext i1 %2 to i32, !dbg !1143
  ret i32 %3, !dbg !1144
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_WishCharaOpen(i32 noundef %0) local_unnamed_addr #0 !dbg !1145 {
    #dbg_value(i32 %0, !1149, !DIExpression(), !1151)
  %2 = tail call fastcc i32 @Wish_CharBit(i32 noundef %0) #12, !dbg !1152
    #dbg_value(i32 %2, !1150, !DIExpression(), !1151)
  %3 = icmp sgt i32 %2, -1, !dbg !1153
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4
  %5 = icmp ne ptr addrspace(271) %4, null
  %6 = select i1 %3, i1 %5, i1 false, !dbg !1154
  br i1 %6, label %7, label %21, !dbg !1154

7:                                                ; preds = %1
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str) #11, !dbg !1155
  %9 = icmp eq ptr %8, null, !dbg !1156
  br i1 %9, label %21, label %10, !dbg !1157

10:                                               ; preds = %7
  %11 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1158
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3088, !dbg !1159
  %13 = lshr i32 %2, 6, !dbg !1160
  %14 = getelementptr inbounds nuw i64, ptr addrspace(271) %12, i32 %13, !dbg !1161
  %15 = load i64, ptr addrspace(271) %14, align 8, !dbg !1161
  %16 = and i32 %2, 63, !dbg !1162
  %17 = zext nneg i32 %16 to i64, !dbg !1163
  %18 = lshr i64 %15, %17, !dbg !1164
  %19 = trunc i64 %18 to i32, !dbg !1164
  %20 = and i32 %19, 1, !dbg !1164
  br label %21, !dbg !1165

21:                                               ; preds = %10, %7, %1
  %22 = phi i32 [ 1, %7 ], [ %20, %10 ], [ 1, %1 ]
  ret i32 %22, !dbg !1166
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc range(i32 -1, 171) i32 @Wish_CharBit(i32 noundef %0) unnamed_addr #5 !dbg !1167 {
    #dbg_value(i32 %0, !1169, !DIExpression(), !1170)
  switch i32 %0, label %8 [
    i32 60, label %9
    i32 214, label %2
    i32 216, label %2
    i32 218, label %2
    i32 219, label %2
    i32 224, label %3
    i32 225, label %3
    i32 226, label %3
    i32 229, label %3
    i32 230, label %3
    i32 234, label %4
    i32 235, label %4
    i32 238, label %4
    i32 239, label %4
    i32 241, label %4
    i32 247, label %5
    i32 194, label %6
    i32 164, label %7
  ], !dbg !1171

2:                                                ; preds = %1, %1, %1, %1
  br label %9, !dbg !1172

3:                                                ; preds = %1, %1, %1, %1, %1
  br label %9, !dbg !1174

4:                                                ; preds = %1, %1, %1, %1, %1
  br label %9, !dbg !1175

5:                                                ; preds = %1
  br label %9, !dbg !1176

6:                                                ; preds = %1
  br label %9, !dbg !1177

7:                                                ; preds = %1
  br label %9, !dbg !1178

8:                                                ; preds = %1
  br label %9, !dbg !1179

9:                                                ; preds = %1, %8, %7, %6, %5, %4, %3, %2
  %10 = phi i32 [ -1, %8 ], [ 170, %7 ], [ 165, %2 ], [ 166, %3 ], [ 167, %4 ], [ 168, %5 ], [ 169, %6 ], [ %0, %1 ], !dbg !1180
  ret i32 %10, !dbg !1181
}

; Function Attrs: noimplicitfloat
declare !dbg !1182 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_WishStageOpen(i32 noundef %0) local_unnamed_addr #0 !dbg !1187 {
    #dbg_value(i32 %0, !1189, !DIExpression(), !1192)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1193
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1195
  br i1 %3, label %28, label %4, !dbg !1196

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str) #11, !dbg !1197
  %6 = icmp eq ptr %5, null, !dbg !1198
  br i1 %6, label %28, label %7, !dbg !1199

7:                                                ; preds = %4
  %8 = tail call ptr @PortStages_File(i32 noundef %0) #11, !dbg !1200
    #dbg_value(ptr addrspace(271) poison, !1191, !DIExpression(), !1192)
    #dbg_value(i64 0, !1190, !DIExpression(), !1192)
  %9 = tail call i32 @strcmp(ptr noundef %8, ptr noundef nonnull @.str.24) #11, !dbg !1201
  %10 = icmp eq i32 %9, 0, !dbg !1204
  br i1 %10, label %11, label %19, !dbg !1205

11:                                               ; preds = %25, %22, %19, %7
  %12 = phi i64 [ 56, %7 ], [ 57, %19 ], [ 58, %22 ], [ 59, %25 ]
  %13 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1206
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3112, !dbg !1207
  %15 = load i64, ptr addrspace(271) %14, align 8, !dbg !1207
  %16 = lshr i64 %15, %12, !dbg !1208
  %17 = trunc nuw nsw i64 %16 to i32, !dbg !1208
  %18 = and i32 %17, 1, !dbg !1208
  br label %28, !dbg !1209

19:                                               ; preds = %7
    #dbg_value(i64 1, !1190, !DIExpression(), !1192)
  %20 = tail call i32 @strcmp(ptr noundef %8, ptr noundef nonnull @.str.25) #11, !dbg !1201
  %21 = icmp eq i32 %20, 0, !dbg !1210
  br i1 %21, label %11, label %22, !dbg !1211

22:                                               ; preds = %19
    #dbg_value(i64 2, !1190, !DIExpression(), !1192)
  %23 = tail call i32 @strcmp(ptr noundef %8, ptr noundef nonnull @.str.26) #11, !dbg !1201
  %24 = icmp eq i32 %23, 0, !dbg !1212
  br i1 %24, label %11, label %25, !dbg !1213

25:                                               ; preds = %22
    #dbg_value(i64 3, !1190, !DIExpression(), !1192)
  %26 = tail call i32 @strcmp(ptr noundef %8, ptr noundef nonnull @.str.27) #11, !dbg !1201
  %27 = icmp eq i32 %26, 0, !dbg !1214
  br i1 %27, label %11, label %28, !dbg !1215

28:                                               ; preds = %25, %11, %1, %4
  %29 = phi i32 [ 1, %1 ], [ 1, %4 ], [ %18, %11 ], [ 1, %25 ], !dbg !1192
  ret i32 %29, !dbg !1216
}

; Function Attrs: noimplicitfloat
declare !dbg !1217 dso_local ptr @PortStages_File(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1221 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_UnlockContentAllowed() local_unnamed_addr #0 !dbg !1224 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1225
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1226
  br i1 %2, label %7, label %3, !dbg !1227

3:                                                ; preds = %0
  %4 = tail call i32 @Port_NetSession() #11, !dbg !1228
  %5 = icmp eq i32 %4, 0, !dbg !1229
  %6 = zext i1 %5 to i32, !dbg !1230
  br label %7

7:                                                ; preds = %3, %0
  %8 = phi i32 [ 0, %0 ], [ %6, %3 ], !dbg !1231
  ret i32 %8, !dbg !1232
}

; Function Attrs: noimplicitfloat
declare !dbg !1233 dso_local i32 @Port_NetSession() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_UnlockContentAll() local_unnamed_addr #0 !dbg !1234 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1238
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1241
  br i1 %2, label %187, label %3, !dbg !1242

3:                                                ; preds = %0
  %4 = tail call i32 @Port_NetSession() #11, !dbg !1243
  %5 = icmp eq i32 %4, 0, !dbg !1244
  br i1 %5, label %6, label %187, !dbg !1245

6:                                                ; preds = %3, %18
  %7 = phi i32 [ %29, %18 ], [ 0, %3 ]
    #dbg_value(i32 %7, !1236, !DIExpression(), !1246)
  %8 = and i32 %7, 62, !dbg !1247
  %9 = zext nneg i32 %8 to i64, !dbg !1249
  %10 = shl nuw nsw i64 1, %9, !dbg !1249
  %11 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1250
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3088, !dbg !1251
  %13 = lshr i32 %7, 6, !dbg !1252
  %14 = getelementptr inbounds nuw i64, ptr addrspace(271) %12, i32 %13, !dbg !1250
  %15 = load i64, ptr addrspace(271) %14, align 8, !dbg !1253
  %16 = or i64 %15, %10, !dbg !1254
  store i64 %16, ptr addrspace(271) %14, align 8, !dbg !1255
    #dbg_value(i32 %7, !1236, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1246)
  %17 = icmp eq i32 %7, 160, !dbg !1256
  br i1 %17, label %30, label %18, !dbg !1257, !llvm.loop !1258

18:                                               ; preds = %6
    #dbg_value(i32 %7, !1236, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1246)
    #dbg_value(i32 %7, !1236, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1246)
  %19 = and i32 %7, 62, !dbg !1247
  %20 = or disjoint i32 %19, 1, !dbg !1247
  %21 = zext nneg i32 %20 to i64, !dbg !1249
  %22 = shl nuw i64 1, %21, !dbg !1249
  %23 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1250
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 3088, !dbg !1251
  %25 = lshr i32 %7, 6, !dbg !1252
  %26 = getelementptr inbounds nuw i64, ptr addrspace(271) %24, i32 %25, !dbg !1250
  %27 = load i64, ptr addrspace(271) %26, align 8, !dbg !1253
  %28 = or i64 %27, %22, !dbg !1261
  store i64 %28, ptr addrspace(271) %26, align 8, !dbg !1262
  %29 = add nuw nsw i32 %7, 2, !dbg !1263
    #dbg_value(i32 %29, !1236, !DIExpression(), !1246)
  br label %6, !dbg !1264

30:                                               ; preds = %6, %51
  %31 = phi i64 [ %52, %51 ], [ 0, %6 ]
    #dbg_value(i64 %31, !1236, !DIExpression(), !1246)
  %32 = shl nuw nsw i64 1, %31, !dbg !1265
  %33 = and i64 %32, 100494, !dbg !1265
  %34 = icmp eq i64 %33, 0, !dbg !1265
  br i1 %34, label %51, label %35, !dbg !1268

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw %struct.WishEntry, ptr @wishes, i64 %31, !dbg !1269
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !1270
  %38 = load i32, ptr %37, align 4, !dbg !1270
  %39 = tail call fastcc i32 @Wish_CharBit(i32 noundef %38) #12, !dbg !1272
    #dbg_value(i32 %39, !1237, !DIExpression(), !1246)
  %40 = icmp sgt i32 %39, -1, !dbg !1273
  br i1 %40, label %41, label %51, !dbg !1275

41:                                               ; preds = %35
  %42 = and i32 %39, 63, !dbg !1276
  %43 = zext nneg i32 %42 to i64, !dbg !1277
  %44 = shl nuw i64 1, %43, !dbg !1277
  %45 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1278
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 3088, !dbg !1279
  %47 = lshr i32 %39, 6, !dbg !1280
  %48 = getelementptr inbounds nuw i64, ptr addrspace(271) %46, i32 %47, !dbg !1278
  %49 = load i64, ptr addrspace(271) %48, align 8, !dbg !1281
  %50 = or i64 %49, %44, !dbg !1282
  store i64 %50, ptr addrspace(271) %48, align 8, !dbg !1283
  br label %51, !dbg !1278

51:                                               ; preds = %30, %41, %35
  %52 = add nuw nsw i64 %31, 1, !dbg !1284
    #dbg_value(i64 %52, !1236, !DIExpression(), !1246)
  %53 = icmp eq i64 %52, 19, !dbg !1285
  br i1 %53, label %54, label %30, !dbg !1286, !llvm.loop !1287

54:                                               ; preds = %51, %72
  %55 = phi i64 [ %78, %72 ], [ 0, %51 ]
    #dbg_value(i64 %55, !1236, !DIExpression(), !1246)
  %56 = shl nuw nsw i64 1, %55, !dbg !1290
  %57 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1292
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 3112, !dbg !1293
  %59 = load i64, ptr addrspace(271) %58, align 8, !dbg !1294
  %60 = or i64 %59, %56, !dbg !1295
  store i64 %60, ptr addrspace(271) %58, align 8, !dbg !1296
    #dbg_value(i64 %55, !1236, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1246)
  %61 = shl nuw nsw i64 2, %55, !dbg !1290
  %62 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1292
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 3112, !dbg !1293
  %64 = load i64, ptr addrspace(271) %63, align 8, !dbg !1294
  %65 = or i64 %64, %61, !dbg !1297
  store i64 %65, ptr addrspace(271) %63, align 8, !dbg !1298
    #dbg_value(i64 %55, !1236, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1246)
  %66 = shl nuw nsw i64 4, %55, !dbg !1290
  %67 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1292
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 3112, !dbg !1293
  %69 = load i64, ptr addrspace(271) %68, align 8, !dbg !1294
  %70 = or i64 %69, %66, !dbg !1299
  store i64 %70, ptr addrspace(271) %68, align 8, !dbg !1300
    #dbg_value(i64 %55, !1236, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1246)
  %71 = icmp eq i64 %55, 32, !dbg !1301
  br i1 %71, label %79, label %72, !dbg !1302, !llvm.loop !1303

72:                                               ; preds = %54
    #dbg_value(i64 %55, !1236, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1246)
    #dbg_value(i64 %55, !1236, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1246)
  %73 = shl nuw nsw i64 8, %55, !dbg !1290
  %74 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1292
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 3112, !dbg !1293
  %76 = load i64, ptr addrspace(271) %75, align 8, !dbg !1294
  %77 = or i64 %76, %73, !dbg !1306
  store i64 %77, ptr addrspace(271) %75, align 8, !dbg !1307
  %78 = add nuw nsw i64 %55, 4, !dbg !1308
    #dbg_value(i64 %78, !1236, !DIExpression(), !1246)
  br label %54, !dbg !1309

79:                                               ; preds = %54
    #dbg_value(i64 0, !1236, !DIExpression(), !1246)
  %80 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1310
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 3112, !dbg !1312
  %82 = load i64, ptr addrspace(271) %81, align 8, !dbg !1313
  %83 = or i64 %82, 72057594037927936, !dbg !1314
  store i64 %83, ptr addrspace(271) %81, align 8, !dbg !1315
    #dbg_value(i64 1, !1236, !DIExpression(), !1246)
  %84 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1310
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 3112, !dbg !1312
  %86 = load i64, ptr addrspace(271) %85, align 8, !dbg !1313
  %87 = or i64 %86, 144115188075855872, !dbg !1316
  store i64 %87, ptr addrspace(271) %85, align 8, !dbg !1317
    #dbg_value(i64 2, !1236, !DIExpression(), !1246)
  %88 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1310
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 3112, !dbg !1312
  %90 = load i64, ptr addrspace(271) %89, align 8, !dbg !1313
  %91 = or i64 %90, 288230376151711744, !dbg !1318
  store i64 %91, ptr addrspace(271) %89, align 8, !dbg !1319
    #dbg_value(i64 3, !1236, !DIExpression(), !1246)
  %92 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1310
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 3112, !dbg !1312
  %94 = load i64, ptr addrspace(271) %93, align 8, !dbg !1313
  %95 = or i64 %94, 576460752303423488, !dbg !1320
  store i64 %95, ptr addrspace(271) %93, align 8, !dbg !1321
    #dbg_value(i64 4, !1236, !DIExpression(), !1246)
  %96 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1322
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 3120, !dbg !1323
  %98 = load i32, ptr addrspace(271) %97, align 8, !dbg !1324
  %99 = or i32 %98, 1048575, !dbg !1325
  store i32 %99, ptr addrspace(271) %97, align 8, !dbg !1326
    #dbg_value(i32 0, !1236, !DIExpression(), !1246)
  br label %100, !dbg !1327

100:                                              ; preds = %100, %79
  %101 = phi i32 [ 0, %79 ], [ %112, %100 ]
    #dbg_value(i32 %101, !1236, !DIExpression(), !1246)
  %102 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1328
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 11976, !dbg !1330
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 %101, !dbg !1328
  %105 = load i8, ptr addrspace(271) %104, align 1, !dbg !1331
  %106 = or i8 %105, 1, !dbg !1332
  store i8 %106, ptr addrspace(271) %104, align 1, !dbg !1333
    #dbg_value(i32 %101, !1236, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1246)
  %107 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1328
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 11977, !dbg !1328
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 %101, !dbg !1328
  %110 = load i8, ptr addrspace(271) %109, align 1, !dbg !1331
  %111 = or i8 %110, 1, !dbg !1334
  store i8 %111, ptr addrspace(271) %109, align 1, !dbg !1335
  %112 = add nuw nsw i32 %101, 2, !dbg !1336
    #dbg_value(i32 %112, !1236, !DIExpression(), !1246)
  %113 = icmp eq i32 %112, 350, !dbg !1337
  br i1 %113, label %114, label %100, !dbg !1338, !llvm.loop !1339

114:                                              ; preds = %100
    #dbg_value(i32 0, !1236, !DIExpression(), !1246)
  %115 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 16, !dbg !1345
  %117 = load i32, ptr addrspace(271) %116, align 8, !dbg !1346
  %118 = or i32 %117, 3, !dbg !1347
  store i32 %118, ptr addrspace(271) %116, align 8, !dbg !1348
  %119 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 20, !dbg !1350
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1351
  %122 = or i32 %121, 65535, !dbg !1352
  store i32 %122, ptr addrspace(271) %120, align 4, !dbg !1353
    #dbg_value(i32 1, !1236, !DIExpression(), !1246)
  %123 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 32, !dbg !1342
  %125 = load i32, ptr addrspace(271) %124, align 8, !dbg !1346
  %126 = or i32 %125, 3, !dbg !1354
  store i32 %126, ptr addrspace(271) %124, align 8, !dbg !1355
  %127 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 36, !dbg !1350
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1351
  %130 = or i32 %129, 65535, !dbg !1356
  store i32 %130, ptr addrspace(271) %128, align 4, !dbg !1357
    #dbg_value(i32 2, !1236, !DIExpression(), !1246)
  %131 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !1342
  %133 = load i32, ptr addrspace(271) %132, align 8, !dbg !1346
  %134 = or i32 %133, 3, !dbg !1358
  store i32 %134, ptr addrspace(271) %132, align 8, !dbg !1359
  %135 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 52, !dbg !1350
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1351
  %138 = or i32 %137, 65535, !dbg !1360
  store i32 %138, ptr addrspace(271) %136, align 4, !dbg !1361
    #dbg_value(i32 3, !1236, !DIExpression(), !1246)
  %139 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 64, !dbg !1342
  %141 = load i32, ptr addrspace(271) %140, align 8, !dbg !1346
  %142 = or i32 %141, 3, !dbg !1362
  store i32 %142, ptr addrspace(271) %140, align 8, !dbg !1363
  %143 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 68, !dbg !1350
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1351
  %146 = or i32 %145, 65535, !dbg !1364
  store i32 %146, ptr addrspace(271) %144, align 4, !dbg !1365
    #dbg_value(i32 4, !1236, !DIExpression(), !1246)
  %147 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 80, !dbg !1342
  %149 = load i32, ptr addrspace(271) %148, align 8, !dbg !1346
  %150 = or i32 %149, 3, !dbg !1366
  store i32 %150, ptr addrspace(271) %148, align 8, !dbg !1367
  %151 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 84, !dbg !1350
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1351
  %154 = or i32 %153, 65535, !dbg !1368
  store i32 %154, ptr addrspace(271) %152, align 4, !dbg !1369
    #dbg_value(i32 5, !1236, !DIExpression(), !1246)
  %155 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 96, !dbg !1342
  %157 = load i32, ptr addrspace(271) %156, align 8, !dbg !1346
  %158 = or i32 %157, 3, !dbg !1370
  store i32 %158, ptr addrspace(271) %156, align 8, !dbg !1371
  %159 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 100, !dbg !1350
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1351
  %162 = or i32 %161, 65535, !dbg !1372
  store i32 %162, ptr addrspace(271) %160, align 4, !dbg !1373
    #dbg_value(i32 6, !1236, !DIExpression(), !1246)
  %163 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 112, !dbg !1342
  %165 = load i32, ptr addrspace(271) %164, align 8, !dbg !1346
  %166 = or i32 %165, 3, !dbg !1374
  store i32 %166, ptr addrspace(271) %164, align 8, !dbg !1375
  %167 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 116, !dbg !1350
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1351
  %170 = or i32 %169, 65535, !dbg !1376
  store i32 %170, ptr addrspace(271) %168, align 4, !dbg !1377
    #dbg_value(i32 7, !1236, !DIExpression(), !1246)
  %171 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 128, !dbg !1342
  %173 = load i32, ptr addrspace(271) %172, align 8, !dbg !1346
  %174 = or i32 %173, 3, !dbg !1378
  store i32 %174, ptr addrspace(271) %172, align 8, !dbg !1379
  %175 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 132, !dbg !1350
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1351
  %178 = or i32 %177, 65535, !dbg !1380
  store i32 %178, ptr addrspace(271) %176, align 4, !dbg !1381
    #dbg_value(i32 8, !1236, !DIExpression(), !1246)
  %179 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1342
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 144, !dbg !1342
  %181 = load i32, ptr addrspace(271) %180, align 8, !dbg !1346
  %182 = or i32 %181, 3, !dbg !1382
  store i32 %182, ptr addrspace(271) %180, align 8, !dbg !1383
  %183 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1349
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 148, !dbg !1350
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !1351
  %186 = or i32 %185, 65535, !dbg !1384
  store i32 %186, ptr addrspace(271) %184, align 4, !dbg !1385
    #dbg_value(i32 9, !1236, !DIExpression(), !1246)
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.1, i32 noundef 1) #11, !dbg !1386
  tail call void @Port_SettingsWrite() #11, !dbg !1387
  br label %187, !dbg !1388

187:                                              ; preds = %0, %3, %114
  %188 = phi i32 [ 1, %114 ], [ 0, %3 ], [ 0, %0 ], !dbg !1246
  ret i32 %188, !dbg !1389
}

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local void @Port_SettingSave(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1393 dso_local void @Port_SettingsWrite() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_WishCodeMask() local_unnamed_addr #0 !dbg !1394 {
  %1 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #11, !dbg !1398
  %2 = icmp eq i32 %1, 0, !dbg !1400
  br i1 %2, label %3, label %23, !dbg !1401

3:                                                ; preds = %0, %19
  %4 = phi i64 [ %21, %19 ], [ 0, %0 ]
  %5 = phi i32 [ %20, %19 ], [ 0, %0 ]
    #dbg_value(i64 %4, !1397, !DIExpression(), !1402)
    #dbg_value(i32 %5, !1396, !DIExpression(), !1402)
  %6 = getelementptr inbounds nuw %struct.WishEntry, ptr @wishes, i64 %4, !dbg !1403
  %7 = shl nuw nsw i64 1, %4, !dbg !1406
  %8 = and i64 %7, 17473, !dbg !1406
  %9 = icmp eq i64 %8, 0, !dbg !1406
  br i1 %9, label %19, label %10, !dbg !1407

10:                                               ; preds = %3
  %11 = trunc nuw nsw i64 %4 to i32, !dbg !1408
  %12 = tail call i32 @Port_AchievementAsked(i32 noundef %11) #11, !dbg !1408
  %13 = icmp eq i32 %12, 0, !dbg !1409
  br i1 %13, label %19, label %14, !dbg !1410

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1411
  %16 = load i32, ptr %15, align 4, !dbg !1411
  %17 = shl nuw i32 1, %16, !dbg !1412
  %18 = or i32 %17, %5, !dbg !1413
    #dbg_value(i32 %18, !1396, !DIExpression(), !1402)
  br label %19, !dbg !1414

19:                                               ; preds = %3, %10, %14
  %20 = phi i32 [ %18, %14 ], [ %5, %10 ], [ %5, %3 ], !dbg !1402
    #dbg_value(i32 %20, !1396, !DIExpression(), !1402)
  %21 = add nuw nsw i64 %4, 1, !dbg !1415
    #dbg_value(i64 %21, !1397, !DIExpression(), !1402)
  %22 = icmp eq i64 %21, 19, !dbg !1416
  br i1 %22, label %23, label %3, !dbg !1417, !llvm.loop !1418

23:                                               ; preds = %19, %0
  %24 = phi i32 [ 15, %0 ], [ %20, %19 ], !dbg !1402
  ret i32 %24, !dbg !1421
}

; Function Attrs: noimplicitfloat
declare !dbg !1422 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1425 dso_local i32 @Port_AchievementAsked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Say(ptr noundef writeonly captures(none) initializes((864, 868)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1426 {
  %3 = alloca [24 x i8], align 16, !DIAssignID !1432
  %4 = alloca [24 x i8], align 16, !DIAssignID !1433
  %5 = alloca [24 x i8], align 16, !DIAssignID !1434
    #dbg_value(ptr %0, !1430, !DIExpression(), !1435)
    #dbg_value(i32 %1, !1431, !DIExpression(), !1435)
    #dbg_value(ptr %0, !893, !DIExpression(), !1436)
  %6 = load i32, ptr @wishDragon, align 4, !dbg !1439
  %7 = icmp eq i32 %6, 3, !dbg !1440
  br i1 %7, label %8, label %32, !dbg !1441

8:                                                ; preds = %2
    #dbg_value(i32 %1, !442, !DIExpression(), !1442)
  %9 = icmp slt i32 %1, 3, !dbg !1444
  br i1 %9, label %10, label %17, !dbg !1446

10:                                               ; preds = %8
  store i1 false, ptr @spacePrompted, align 4, !dbg !1447
  store i32 0, ptr @spaceIdleFrames, align 4, !dbg !1449
  %11 = load i32, ptr @spaceVoiceClock, align 4, !dbg !1450
  %12 = urem i32 %11, 3, !dbg !1451
  %13 = zext nneg i32 %12 to i64, !dbg !1452
  %14 = getelementptr inbounds nuw i32, ptr @SpaceVoice_Say.greetings, i64 %13, !dbg !1452
  %15 = load i32, ptr %14, align 4, !dbg !1452
    #dbg_assign(i1 poison, !1453, !DIExpression(), !1434, ptr %5, !DIExpression(), !1457)
    #dbg_value(i32 %15, !1456, !DIExpression(), !1457)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1459
  %16 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.104, i32 noundef %15) #11, !dbg !1460
  call void @Adx_PlayFilePaused(i32 noundef 4, ptr noundef nonnull %5, i32 noundef 128, i32 noundef 0) #11, !dbg !1461
  call void @Adx_Resume(i32 noundef 4) #11, !dbg !1462
  store i32 %15, ptr @spaceVoice, align 4, !dbg !1463
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1464
  br label %37, !dbg !1465

17:                                               ; preds = %8
  %18 = icmp eq i32 %1, 7, !dbg !1466
  %19 = load i32, ptr @spaceVoiceClock, align 4, !dbg !1468
  br i1 %18, label %20, label %26, !dbg !1469

20:                                               ; preds = %17
  %21 = and i32 %19, 1, !dbg !1470
  %22 = zext nneg i32 %21 to i64, !dbg !1472
  %23 = getelementptr inbounds nuw i32, ptr @SpaceVoice_Say.farewells, i64 %22, !dbg !1472
  %24 = load i32, ptr %23, align 4, !dbg !1472
    #dbg_assign(i1 poison, !1453, !DIExpression(), !1433, ptr %4, !DIExpression(), !1473)
    #dbg_value(i32 %24, !1456, !DIExpression(), !1473)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1475
  %25 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.104, i32 noundef %24) #11, !dbg !1476
  call void @Adx_PlayFilePaused(i32 noundef 4, ptr noundef nonnull %4, i32 noundef 128, i32 noundef 0) #11, !dbg !1477
  call void @Adx_Resume(i32 noundef 4) #11, !dbg !1478
  store i32 %24, ptr @spaceVoice, align 4, !dbg !1479
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1480
  br label %37, !dbg !1481

26:                                               ; preds = %17
  %27 = urem i32 %19, 3, !dbg !1482
  %28 = zext nneg i32 %27 to i64, !dbg !1484
  %29 = getelementptr inbounds nuw i32, ptr @SpaceVoice_Say.grants, i64 %28, !dbg !1484
  %30 = load i32, ptr %29, align 4, !dbg !1484
    #dbg_assign(i1 poison, !1453, !DIExpression(), !1432, ptr %3, !DIExpression(), !1485)
    #dbg_value(i32 %30, !1456, !DIExpression(), !1485)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1487
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.104, i32 noundef %30) #11, !dbg !1488
  call void @Adx_PlayFilePaused(i32 noundef 4, ptr noundef nonnull %3, i32 noundef 128, i32 noundef 0) #11, !dbg !1489
  call void @Adx_Resume(i32 noundef 4) #11, !dbg !1490
  store i32 %30, ptr @spaceVoice, align 4, !dbg !1491
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1492
  br label %37

32:                                               ; preds = %2
  %33 = icmp sgt i32 %6, -1, !dbg !1493
  br i1 %33, label %34, label %36, !dbg !1495

34:                                               ; preds = %32
  %35 = add nsw i32 %1, 34231, !dbg !1496
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %35, i32 noundef 128, i32 noundef 0) #11, !dbg !1497
  br label %37, !dbg !1497

36:                                               ; preds = %32
  tail call void @Voice_PlayWithSubtitle(ptr noundef null, i32 noundef 34231, i32 noundef %1) #11, !dbg !1498
  br label %37

37:                                               ; preds = %26, %20, %10, %34, %36
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 864, !dbg !1499
  store i32 %1, ptr %38, align 4, !dbg !1500
  ret void, !dbg !1501
}

; Function Attrs: noimplicitfloat
declare !dbg !1502 dso_local void @Voice_Play(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @Shen_ClampCursor(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !1508 {
    #dbg_value(ptr %0, !1513, !DIExpression(), !1515)
    #dbg_value(i32 3, !1514, !DIExpression(), !1515)
  %2 = load i32, ptr %0, align 4, !dbg !1516
  %3 = icmp slt i32 %2, 0, !dbg !1518
  br i1 %3, label %6, label %4, !dbg !1519

4:                                                ; preds = %1
  %5 = icmp samesign ugt i32 %2, 3, !dbg !1520
  br i1 %5, label %6, label %8, !dbg !1522

6:                                                ; preds = %4, %1
  %7 = phi i32 [ 0, %1 ], [ 3, %4 ]
  store i32 %7, ptr %0, align 4, !dbg !1515
  br label %8, !dbg !1523

8:                                                ; preds = %6, %4
  %9 = phi i32 [ 0, %4 ], [ 1, %6 ], !dbg !1515
  ret i32 %9, !dbg !1523
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_PlayPlateOk(ptr noundef %0) local_unnamed_addr #0 !dbg !1524 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !1537
    #dbg_assign(i1 poison, !1527, !DIExpression(), !1537, ptr %2, !DIExpression(), !1538)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1539
    #dbg_assign(i1 poison, !1533, !DIExpression(), !1539, ptr %3, !DIExpression(), !1538)
    #dbg_value(ptr %0, !1526, !DIExpression(), !1538)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1540
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1541
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !1542
  %5 = load i32, ptr %4, align 4, !dbg !1542
  %6 = add nsw i32 %5, 1, !dbg !1543
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @gShenPlateFmt, i32 noundef %6) #11, !dbg !1544
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1545
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #11, !dbg !1546
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.2) #11, !dbg !1547
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1548
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1548
  ret void, !dbg !1549
}

; Function Attrs: noimplicitfloat
declare !dbg !1550 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1558 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_SetPlate(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1561 {
  %4 = alloca %struct.FlashRef, align 4, !DIAssignID !1570
    #dbg_assign(i1 poison, !1568, !DIExpression(), !1570, ptr %4, !DIExpression(), !1571)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1572
    #dbg_assign(i1 poison, !1569, !DIExpression(), !1572, ptr %5, !DIExpression(), !1571)
    #dbg_value(ptr %0, !1565, !DIExpression(), !1571)
    #dbg_value(i32 %1, !1566, !DIExpression(), !1571)
    #dbg_value(i32 %2, !1567, !DIExpression(), !1571)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1573
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1574
  %6 = add nsw i32 %1, 1, !dbg !1575
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @gShenPlateFmt, i32 noundef %6) #11, !dbg !1576
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !1577
  %8 = icmp eq i32 %2, 0, !dbg !1578
  %9 = select i1 %8, ptr @.str.4, ptr @.str.3
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %9) #11, !dbg !1580
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1581
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1581
  ret void, !dbg !1582
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_MoveCursor(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1583 {
  %3 = alloca %struct.FlashRef, align 4, !DIAssignID !1587
    #dbg_assign(i1 poison, !1568, !DIExpression(), !1587, ptr %3, !DIExpression(), !1588)
  %4 = alloca [256 x i8], align 16, !DIAssignID !1590
  %5 = alloca %struct.FlashRef, align 4, !DIAssignID !1591
    #dbg_assign(i1 poison, !1568, !DIExpression(), !1591, ptr %5, !DIExpression(), !1592)
  %6 = alloca [256 x i8], align 16, !DIAssignID !1594
    #dbg_value(ptr %0, !1585, !DIExpression(), !1595)
    #dbg_value(i32 %1, !1586, !DIExpression(), !1595)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1596
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !1597
  %9 = load i32, ptr %8, align 4, !dbg !1597
    #dbg_assign(i1 poison, !1569, !DIExpression(), !1594, ptr %6, !DIExpression(), !1592)
    #dbg_value(ptr %7, !1565, !DIExpression(), !1592)
    #dbg_value(i32 %9, !1566, !DIExpression(), !1592)
    #dbg_value(i32 0, !1567, !DIExpression(), !1592)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1598
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1599
  %10 = add nsw i32 %9, 1, !dbg !1600
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @gShenPlateFmt, i32 noundef %10) #11, !dbg !1601
  call void @Flash_FindLabel(ptr noundef nonnull %7, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %5) #11, !dbg !1602
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull @.str.4) #11, !dbg !1603
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1604
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1604
  %12 = icmp eq i32 %1, 0, !dbg !1605
  br i1 %12, label %13, label %16, !dbg !1607

13:                                               ; preds = %2
  %14 = load i32, ptr %8, align 4, !dbg !1608
  %15 = add nsw i32 %14, -1, !dbg !1610
  br label %21, !dbg !1611

16:                                               ; preds = %2
  %17 = icmp eq i32 %1, 1, !dbg !1612
  %18 = load i32, ptr %8, align 4, !dbg !1595
  br i1 %17, label %19, label %23, !dbg !1614

19:                                               ; preds = %16
  %20 = add nsw i32 %18, 1, !dbg !1615
  br label %21, !dbg !1617

21:                                               ; preds = %13, %19
  %22 = phi i32 [ %20, %19 ], [ %15, %13 ]
  store i32 %22, ptr %8, align 4, !dbg !1618
  br label %23, !dbg !1619

23:                                               ; preds = %21, %16
  %24 = phi i32 [ %18, %16 ], [ %22, %21 ], !dbg !1622
    #dbg_value(ptr %8, !1513, !DIExpression(), !1623)
    #dbg_value(i32 3, !1514, !DIExpression(), !1623)
  %25 = icmp slt i32 %24, 0, !dbg !1619
  br i1 %25, label %28, label %26, !dbg !1624

26:                                               ; preds = %23
  %27 = icmp samesign ugt i32 %24, 3, !dbg !1625
  br i1 %27, label %28, label %59, !dbg !1626

28:                                               ; preds = %26, %23
  %29 = phi i32 [ 0, %23 ], [ 3, %26 ]
  store i32 %29, ptr %8, align 4, !dbg !1623
  br i1 %12, label %30, label %44, !dbg !1627

30:                                               ; preds = %28
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !1630
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !1630
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12, !dbg !1632
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1633
  store ptr addrspace(271) %34, ptr %31, align 4, !dbg !1634
  call void @Flash_GotoLabel(ptr noundef nonnull %7, ptr noundef nonnull @.str.5, i32 noundef 1) #11, !dbg !1635
  %35 = load ptr addrspace(271), ptr %31, align 4, !dbg !1636
    #dbg_value(i32 4, !1107, !DIExpression(), !1637)
    #dbg_value(i32 4, !1106, !DIExpression(), !1637)
    #dbg_value(i32 0, !1108, !DIExpression(), !1637)
    #dbg_value(ptr poison, !1105, !DIExpression(), !1637)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1639
    #dbg_value(i32 0, !1108, !DIExpression(), !1637)
    #dbg_value(ptr %36, !1105, !DIExpression(), !1637)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16, !dbg !1640
  %38 = load ptr addrspace(271), ptr %37, align 4, !dbg !1641
    #dbg_value(ptr poison, !1105, !DIExpression(), !1637)
    #dbg_value(i32 1, !1108, !DIExpression(), !1637)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1639
    #dbg_value(ptr %39, !1105, !DIExpression(), !1637)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 16, !dbg !1642
  %41 = load ptr addrspace(271), ptr %40, align 4, !dbg !1641
    #dbg_value(ptr poison, !1105, !DIExpression(), !1637)
    #dbg_value(i32 2, !1108, !DIExpression(), !1637)
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1639
    #dbg_value(ptr %42, !1105, !DIExpression(), !1637)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 16, !dbg !1643
    #dbg_value(ptr poison, !1105, !DIExpression(), !1637)
    #dbg_value(i32 3, !1108, !DIExpression(), !1637)
    #dbg_value(ptr %55, !1105, !DIExpression(), !1637)
    #dbg_value(ptr poison, !1105, !DIExpression(), !1637)
    #dbg_value(i32 4, !1108, !DIExpression(), !1637)
  br label %51, !dbg !1644

44:                                               ; preds = %28
  %45 = icmp eq i32 %1, 1, !dbg !1645
  br i1 %45, label %46, label %59, !dbg !1647

46:                                               ; preds = %44
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !1648
  %48 = load ptr addrspace(271), ptr %47, align 4, !dbg !1648
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !1650
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !1651
  store ptr addrspace(271) %50, ptr %47, align 4, !dbg !1652
  call void @Flash_GotoLabel(ptr noundef nonnull %7, ptr noundef nonnull @.str.6, i32 noundef 1) #11, !dbg !1653
    #dbg_value(i32 -1, !1107, !DIExpression(), !1654)
    #dbg_value(i32 1, !1106, !DIExpression(), !1654)
    #dbg_value(i32 0, !1108, !DIExpression(), !1654)
    #dbg_value(ptr poison, !1105, !DIExpression(), !1654)
    #dbg_value(i32 0, !1108, !DIExpression(), !1654)
    #dbg_value(ptr %55, !1105, !DIExpression(), !1654)
    #dbg_value(ptr poison, !1105, !DIExpression(), !1654)
    #dbg_value(i32 1, !1108, !DIExpression(), !1654)
  br label %51, !dbg !1656

51:                                               ; preds = %46, %30
  %52 = phi ptr [ %43, %30 ], [ %47, %46 ]
  %53 = phi i64 [ 16, %30 ], [ 12, %46 ]
  %54 = load ptr addrspace(271), ptr %52, align 4, !dbg !1657
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1657
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 %53, !dbg !1658
  %57 = load ptr addrspace(271), ptr %56, align 4, !dbg !1659
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 912, !dbg !1657
  store ptr addrspace(271) %57, ptr %58, align 4, !dbg !1657
  br label %59, !dbg !1660

59:                                               ; preds = %51, %26, %44
  %60 = load i32, ptr %8, align 4, !dbg !1660
    #dbg_assign(i1 poison, !1569, !DIExpression(), !1590, ptr %4, !DIExpression(), !1588)
    #dbg_value(ptr %7, !1565, !DIExpression(), !1588)
    #dbg_value(i32 %60, !1566, !DIExpression(), !1588)
    #dbg_value(i32 1, !1567, !DIExpression(), !1588)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1661
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1662
  %61 = add nsw i32 %60, 1, !dbg !1663
  %62 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @gShenPlateFmt, i32 noundef %61) #11, !dbg !1664
  call void @Flash_FindLabel(ptr noundef nonnull %7, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #11, !dbg !1665
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %7, ptr noundef nonnull %3, ptr noundef nonnull @.str.3) #11, !dbg !1666
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1667
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1667
  %63 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #11, !dbg !1668
  ret void, !dbg !1669
}

; Function Attrs: noimplicitfloat
declare !dbg !1670 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1673 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_SetArrowUvs(ptr noundef %0) local_unnamed_addr #0 !dbg !1677 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !1691
  %3 = alloca %struct.FlashRef, align 4, !DIAssignID !1692
  %4 = alloca %struct.FlashUv, align 4, !DIAssignID !1693
    #dbg_assign(i1 poison, !1682, !DIExpression(), !1693, ptr %4, !DIExpression(), !1694)
    #dbg_value(ptr %0, !1681, !DIExpression(), !1694)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1695
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1696
  store i32 32, ptr %5, align 4, !dbg !1697, !DIAssignID !1698
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1698, ptr %5, !DIExpression(), !1694)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1699
  store i32 32, ptr %6, align 4, !dbg !1700, !DIAssignID !1701
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1701, ptr %6, !DIExpression(), !1694)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1702
  store i32 64, ptr %7, align 4, !dbg !1703, !DIAssignID !1704
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1704, ptr %7, !DIExpression(), !1694)
  store i32 0, ptr %4, align 4, !dbg !1705, !DIAssignID !1706
    #dbg_assign(i32 0, !1682, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1706, ptr %4, !DIExpression(), !1694)
    #dbg_assign(i1 poison, !1707, !DIExpression(), !1692, ptr %3, !DIExpression(), !1717)
    #dbg_value(ptr %0, !1713, !DIExpression(), !1717)
    #dbg_value(ptr @.str.7, !1714, !DIExpression(), !1717)
    #dbg_value(ptr @.str.8, !1715, !DIExpression(), !1717)
    #dbg_value(ptr %4, !1716, !DIExpression(), !1717)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1719
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.8, ptr noundef nonnull %3) #11, !dbg !1720
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #11, !dbg !1721
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1722
  store i32 32, ptr %4, align 4, !dbg !1723, !DIAssignID !1724
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1724, ptr %4, !DIExpression(), !1694)
  store i32 64, ptr %5, align 4, !dbg !1725, !DIAssignID !1726
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1726, ptr %5, !DIExpression(), !1694)
  store i32 32, ptr %6, align 4, !dbg !1727, !DIAssignID !1728
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1728, ptr %6, !DIExpression(), !1694)
  store i32 64, ptr %7, align 4, !dbg !1729, !DIAssignID !1730
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1730, ptr %7, !DIExpression(), !1694)
    #dbg_assign(i1 poison, !1707, !DIExpression(), !1691, ptr %2, !DIExpression(), !1731)
    #dbg_value(ptr %0, !1713, !DIExpression(), !1731)
    #dbg_value(ptr @.str.9, !1714, !DIExpression(), !1731)
    #dbg_value(ptr @.str.10, !1715, !DIExpression(), !1731)
    #dbg_value(ptr %4, !1716, !DIExpression(), !1731)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1733
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.10, ptr noundef nonnull %2) #11, !dbg !1734
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #11, !dbg !1735
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1736
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1737
  ret void, !dbg !1738
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_ScissorList() #0 !dbg !1739 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !1740
  ret void, !dbg !1741
}

; Function Attrs: noimplicitfloat
declare !dbg !1742 dso_local void @Sprite_SetScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_ScissorFull() #0 !dbg !1743 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #11, !dbg !1744
  ret void, !dbg !1745
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_DrawList(ptr noundef %0) local_unnamed_addr #0 !dbg !1746 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !1765
  %3 = alloca %struct.FlashRef, align 4, !DIAssignID !1766
  %4 = alloca %struct.FlashRef, align 4, !DIAssignID !1767
  %5 = alloca %struct.FlashUv, align 4, !DIAssignID !1768
  %6 = alloca [256 x i8], align 16, !DIAssignID !1769
    #dbg_assign(i1 poison, !1749, !DIExpression(), !1769, ptr %6, !DIExpression(), !1770)
  %7 = alloca %struct.FlashRef, align 4, !DIAssignID !1771
    #dbg_assign(i1 poison, !1750, !DIExpression(), !1771, ptr %7, !DIExpression(), !1770)
  %8 = alloca %struct.FlashUv, align 4, !DIAssignID !1772
    #dbg_assign(i1 poison, !1751, !DIExpression(), !1772, ptr %8, !DIExpression(), !1770)
    #dbg_value(ptr %0, !1748, !DIExpression(), !1770)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1773
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1774
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !1775
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1776
    #dbg_value(ptr addrspace(271) poison, !1752, !DIExpression(), !1770)
    #dbg_assign(i1 poison, !1682, !DIExpression(), !1768, ptr %5, !DIExpression(), !1777)
    #dbg_value(ptr %9, !1681, !DIExpression(), !1777)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1779
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1780
  store i32 32, ptr %10, align 4, !dbg !1781, !DIAssignID !1782
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1782, ptr %10, !DIExpression(), !1777)
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1783
  store i32 32, ptr %11, align 4, !dbg !1784, !DIAssignID !1785
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1785, ptr %11, !DIExpression(), !1777)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1786
  store i32 64, ptr %12, align 4, !dbg !1787, !DIAssignID !1788
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1788, ptr %12, !DIExpression(), !1777)
  store i32 0, ptr %5, align 4, !dbg !1789, !DIAssignID !1790
    #dbg_assign(i32 0, !1682, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1790, ptr %5, !DIExpression(), !1777)
    #dbg_assign(i1 poison, !1707, !DIExpression(), !1767, ptr %4, !DIExpression(), !1791)
    #dbg_value(ptr %9, !1713, !DIExpression(), !1791)
    #dbg_value(ptr @.str.7, !1714, !DIExpression(), !1791)
    #dbg_value(ptr @.str.8, !1715, !DIExpression(), !1791)
    #dbg_value(ptr %5, !1716, !DIExpression(), !1791)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1793
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.8, ptr noundef nonnull %4) #11, !dbg !1794
  call void @Flash_ClipSetUv(ptr noundef nonnull %9, ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1795
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1796
  store i32 32, ptr %5, align 4, !dbg !1797, !DIAssignID !1798
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1798, ptr %5, !DIExpression(), !1777)
  store i32 64, ptr %10, align 4, !dbg !1799, !DIAssignID !1800
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1800, ptr %10, !DIExpression(), !1777)
  store i32 32, ptr %11, align 4, !dbg !1801, !DIAssignID !1802
    #dbg_assign(i32 32, !1682, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1802, ptr %11, !DIExpression(), !1777)
  store i32 64, ptr %12, align 4, !dbg !1803, !DIAssignID !1804
    #dbg_assign(i32 64, !1682, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1804, ptr %12, !DIExpression(), !1777)
    #dbg_assign(i1 poison, !1707, !DIExpression(), !1766, ptr %3, !DIExpression(), !1805)
    #dbg_value(ptr %9, !1713, !DIExpression(), !1805)
    #dbg_value(ptr @.str.9, !1714, !DIExpression(), !1805)
    #dbg_value(ptr @.str.10, !1715, !DIExpression(), !1805)
    #dbg_value(ptr %5, !1716, !DIExpression(), !1805)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1807
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.10, ptr noundef nonnull %3) #11, !dbg !1808
  call void @Flash_ClipSetUv(ptr noundef nonnull %9, ptr noundef nonnull %3, ptr noundef nonnull %5) #11, !dbg !1809
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1810
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1811
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !1812
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1813
    #dbg_value(ptr addrspace(271) %14, !1754, !DIExpression(), !1770)
    #dbg_value(i32 0, !1755, !DIExpression(), !1770)
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 856
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 876
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 156
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 912
  br label %22, !dbg !1814

22:                                               ; preds = %1, %98
  %23 = phi i64 [ 0, %1 ], [ %25, %98 ]
  %24 = phi ptr addrspace(271) [ %14, %1 ], [ %99, %98 ]
    #dbg_value(ptr addrspace(271) %24, !1754, !DIExpression(), !1770)
    #dbg_value(i64 %23, !1755, !DIExpression(), !1770)
  %25 = add nuw nsw i64 %23, 1, !dbg !1815
  %26 = trunc nuw nsw i64 %25 to i32, !dbg !1816
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @gShenPlateFmt, i32 noundef %26) #11, !dbg !1816
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1817
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !1818
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1819
  switch i32 %30, label %47 [
    i32 0, label %31
    i32 1, label %42
    i32 2, label %43
    i32 3, label %44
  ], !dbg !1820

31:                                               ; preds = %22
  %32 = load i32, ptr addrspace(271) %28, align 4, !dbg !1821
    #dbg_value(i32 %32, !1756, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1822)
  %33 = load ptr addrspace(271), ptr %18, align 4, !dbg !1823
  %34 = getelementptr %struct.ShenItem, ptr addrspace(271) %33, i32 %32, !dbg !1825
  %35 = getelementptr i8, ptr addrspace(271) %34, i32 -40, !dbg !1825
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !1826
  %37 = icmp eq i8 %36, 0, !dbg !1827
  %38 = icmp eq i8 %36, 2, !dbg !1828
  %39 = select i1 %38, i32 64, i32 128, !dbg !1828
  %40 = select i1 %37, i32 192, i32 %39, !dbg !1828
    #dbg_value(i32 %40, !1761, !DIExpression(), !1822)
  store i32 %40, ptr %8, align 4, !dbg !1829, !DIAssignID !1830
    #dbg_assign(i32 %40, !1751, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1830, ptr %8, !DIExpression(), !1770)
  store i32 0, ptr %16, align 4, !dbg !1831, !DIAssignID !1832
    #dbg_assign(i32 0, !1751, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1832, ptr %16, !DIExpression(), !1770)
  %41 = add nuw nsw i32 %40, 64, !dbg !1833
  store i32 %41, ptr %15, align 4, !dbg !1834, !DIAssignID !1835
    #dbg_assign(i32 %41, !1751, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1835, ptr %15, !DIExpression(), !1770)
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1836, ptr %17, !DIExpression(), !1770)
  br label %45

42:                                               ; preds = %22
  store i32 64, ptr %8, align 4, !dbg !1837, !DIAssignID !1838
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1838, ptr %8, !DIExpression(), !1770)
  store i32 128, ptr %15, align 4, !dbg !1839, !DIAssignID !1840
    #dbg_assign(i32 128, !1751, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1840, ptr %15, !DIExpression(), !1770)
  store i32 64, ptr %16, align 4, !dbg !1841, !DIAssignID !1842
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1842, ptr %16, !DIExpression(), !1770)
    #dbg_assign(i32 128, !1751, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1836, ptr %17, !DIExpression(), !1770)
  br label %45, !dbg !1843

43:                                               ; preds = %22
  store i32 0, ptr %8, align 4, !dbg !1844, !DIAssignID !1845
    #dbg_assign(i32 0, !1751, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1845, ptr %8, !DIExpression(), !1770)
  store i32 64, ptr %15, align 4, !dbg !1846, !DIAssignID !1847
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1847, ptr %15, !DIExpression(), !1770)
  store i32 64, ptr %16, align 4, !dbg !1848, !DIAssignID !1849
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1849, ptr %16, !DIExpression(), !1770)
    #dbg_assign(i32 128, !1751, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1836, ptr %17, !DIExpression(), !1770)
  br label %45, !dbg !1850

44:                                               ; preds = %22
  store i32 0, ptr %8, align 4, !dbg !1851, !DIAssignID !1852
    #dbg_assign(i32 0, !1751, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1852, ptr %8, !DIExpression(), !1770)
  store i32 64, ptr %15, align 4, !dbg !1853, !DIAssignID !1854
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1854, ptr %15, !DIExpression(), !1770)
  store i32 0, ptr %16, align 4, !dbg !1855, !DIAssignID !1856
    #dbg_assign(i32 0, !1751, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1856, ptr %16, !DIExpression(), !1770)
    #dbg_assign(i32 64, !1751, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1836, ptr %17, !DIExpression(), !1770)
  br label %45, !dbg !1857

45:                                               ; preds = %31, %42, %43, %44
  %46 = phi i32 [ 64, %44 ], [ 128, %43 ], [ 128, %42 ], [ 64, %31 ]
  store i32 %46, ptr %17, align 4, !dbg !1858, !DIAssignID !1836
  br label %47, !dbg !1859

47:                                               ; preds = %45, %22
    #dbg_assign(i1 poison, !1707, !DIExpression(), !1765, ptr %2, !DIExpression(), !1861)
    #dbg_value(ptr %9, !1713, !DIExpression(), !1861)
    #dbg_value(ptr %6, !1714, !DIExpression(), !1861)
    #dbg_value(ptr @gShenIconClip, !1715, !DIExpression(), !1861)
    #dbg_value(ptr %8, !1716, !DIExpression(), !1861)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1859
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef nonnull %6, ptr noundef nonnull @gShenIconClip, ptr noundef nonnull %2) #11, !dbg !1862
  call void @Flash_ClipSetUv(ptr noundef nonnull %9, ptr noundef nonnull %2, ptr noundef nonnull %8) #11, !dbg !1863
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1864
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef nonnull %6, ptr noundef nonnull @gShenIconClip, ptr noundef nonnull %7) #11, !dbg !1865
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %9, ptr noundef nonnull %7, ptr noundef nonnull @Shen_ScissorList, i32 noundef 0) #11, !dbg !1866
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %9, ptr noundef nonnull %7, ptr noundef nonnull @Shen_ScissorFull, i32 noundef 0) #11, !dbg !1867
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !1868
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %9, ptr noundef nonnull %7, ptr noundef nonnull @Shen_ScissorList, i32 noundef 0) #11, !dbg !1869
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %9, ptr noundef nonnull %7, ptr noundef nonnull @Shen_ScissorFull, i32 noundef 0) #11, !dbg !1870
  %48 = load i32, ptr addrspace(271) %29, align 4, !dbg !1871
  %49 = load i32, ptr addrspace(271) %28, align 4, !dbg !1873
  %50 = add nsw i32 %49, -1, !dbg !1874
    #dbg_value(i32 %48, !828, !DIExpression(), !1875)
    #dbg_value(i32 %50, !833, !DIExpression(), !1875)
  switch i32 %48, label %80 [
    i32 0, label %51
    i32 1, label %58
    i32 2, label %66
  ], !dbg !1877

51:                                               ; preds = %47
  %52 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1878
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 11976, !dbg !1879
  %54 = getelementptr inbounds i8, ptr addrspace(271) %53, i32 %50, !dbg !1878
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !1878
  %56 = and i8 %55, 1, !dbg !1880
  %57 = zext nneg i8 %56 to i32, !dbg !1881
  br label %77, !dbg !1882

58:                                               ; preds = %47
  %59 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1883
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 3112, !dbg !1884
  %61 = load i64, ptr addrspace(271) %60, align 8, !dbg !1884
  %62 = zext nneg i32 %50 to i64, !dbg !1885
  %63 = lshr i64 %61, %62, !dbg !1886
  %64 = trunc i64 %63 to i32, !dbg !1886
  %65 = and i32 %64, 1, !dbg !1886
  br label %77, !dbg !1887

66:                                               ; preds = %47
  %67 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1888
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 3088, !dbg !1889
  %69 = sdiv i32 %50, 64, !dbg !1890
  %70 = getelementptr inbounds i64, ptr addrspace(271) %68, i32 %69, !dbg !1891
  %71 = load i64, ptr addrspace(271) %70, align 8, !dbg !1891
  %72 = srem i32 %50, 64, !dbg !1892
  %73 = zext nneg i32 %72 to i64, !dbg !1893
  %74 = lshr i64 %71, %73, !dbg !1894
  %75 = trunc i64 %74 to i32, !dbg !1894
  %76 = and i32 %75, 1, !dbg !1894
  br label %77, !dbg !1895

77:                                               ; preds = %51, %58, %66
  %78 = phi i32 [ %76, %66 ], [ %57, %51 ], [ %65, %58 ], !dbg !1875
  %79 = icmp eq i32 %78, 0, !dbg !1896
  br i1 %79, label %80, label %81, !dbg !1897

80:                                               ; preds = %47, %77
  br label %81

81:                                               ; preds = %77, %80
  %82 = phi float [ 1.000000e+00, %80 ], [ 5.000000e-01, %77 ]
  call void @Flash_ClipSetColor(ptr noundef nonnull %9, ptr noundef nonnull %7, float noundef %82) #11, !dbg !1898
    #dbg_value(ptr %9, !1899, !DIExpression(), !1905)
    #dbg_value(ptr %6, !1902, !DIExpression(), !1905)
    #dbg_value(ptr @gShenTextClip, !1903, !DIExpression(), !1905)
    #dbg_value(ptr %7, !1904, !DIExpression(), !1905)
  call void @Flash_FindLabel(ptr noundef nonnull %9, ptr noundef nonnull %6, ptr noundef nonnull @gShenTextClip, ptr noundef nonnull %7) #11, !dbg !1907
  %83 = load i32, ptr addrspace(271) %24, align 4, !dbg !1908
    #dbg_value(i32 %83, !1762, !DIExpression(), !1909)
  %84 = load i32, ptr %19, align 4, !dbg !1910
  switch i32 %84, label %89 [
    i32 1, label %85
    i32 2, label %87
  ], !dbg !1912

85:                                               ; preds = %81
  %86 = add nsw i32 %83, 4, !dbg !1913
    #dbg_value(i32 %86, !1764, !DIExpression(), !1909)
  br label %89, !dbg !1915

87:                                               ; preds = %81
  %88 = add nsw i32 %83, 11, !dbg !1916
    #dbg_value(i32 %88, !1764, !DIExpression(), !1909)
  br label %89, !dbg !1920

89:                                               ; preds = %81, %87, %85
  %90 = phi i32 [ %86, %85 ], [ %88, %87 ], [ %83, %81 ], !dbg !1921
    #dbg_value(i32 %90, !1764, !DIExpression(), !1909)
  %91 = getelementptr inbounds nuw %struct.TextBox, ptr %20, i64 %23, !dbg !1922
  call void @TextBox_AttachLine(ptr noundef nonnull %9, ptr noundef nonnull %7, i32 noundef 0, i32 noundef 0, i32 noundef %90, ptr noundef nonnull %91) #11, !dbg !1923
  %92 = icmp eq i64 %23, 3, !dbg !1924
  br i1 %92, label %93, label %95, !dbg !1926

93:                                               ; preds = %89
  %94 = load ptr addrspace(271), ptr %21, align 4, !dbg !1927
    #dbg_value(ptr addrspace(271) %94, !1754, !DIExpression(), !1770)
  br label %98, !dbg !1929

95:                                               ; preds = %89
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !1930
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !1932
    #dbg_value(ptr addrspace(271) %97, !1754, !DIExpression(), !1770)
  br label %98

98:                                               ; preds = %93, %95
  %99 = phi ptr addrspace(271) [ %94, %93 ], [ %97, %95 ], !dbg !1933
    #dbg_value(ptr addrspace(271) %99, !1754, !DIExpression(), !1770)
    #dbg_value(i64 %25, !1755, !DIExpression(), !1770)
  %100 = icmp eq i64 %25, 5, !dbg !1934
  br i1 %100, label %101, label %22, !dbg !1935, !llvm.loop !1936

101:                                              ; preds = %98
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !1939
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1939
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1939
  ret void, !dbg !1940
}

; Function Attrs: noimplicitfloat
declare !dbg !1941 dso_local void @Flash_ClipSetCallbackA(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1945 dso_local void @Flash_ClipSetCallbackB(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1946 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1951 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_SetupGetWin(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1955 {
    #dbg_value(ptr %0, !1957, !DIExpression(), !1960)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !1961
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1961
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1962
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !1963
  %6 = load i32, ptr %5, align 4, !dbg !1963
    #dbg_value(ptr %4, !1105, !DIExpression(), !1964)
    #dbg_value(i32 %6, !1106, !DIExpression(), !1964)
    #dbg_value(i32 %6, !1107, !DIExpression(), !1964)
    #dbg_value(i32 0, !1108, !DIExpression(), !1964)
  %7 = icmp eq i32 %6, 0, !dbg !1966
  br i1 %7, label %58, label %8, !dbg !1967

8:                                                ; preds = %1
  %9 = icmp slt i32 %6, 0, !dbg !1968
  %10 = tail call i32 @llvm.abs.i32(i32 %6, i1 true), !dbg !1969
    #dbg_value(i32 %10, !1106, !DIExpression(), !1964)
  %11 = select i1 %9, i64 12, i64 16
    #dbg_value(i32 0, !1108, !DIExpression(), !1964)
    #dbg_value(ptr %4, !1105, !DIExpression(), !1964)
  %12 = and i32 %10, 7, !dbg !1970
  %13 = icmp samesign ult i32 %10, 8, !dbg !1970
  br i1 %13, label %47, label %14, !dbg !1970

14:                                               ; preds = %8
  %15 = and i32 %10, 2147483640, !dbg !1971
  br label %16, !dbg !1971

16:                                               ; preds = %16, %14
  %17 = phi ptr [ %4, %14 ], [ %42, %16 ]
  %18 = phi i32 [ 0, %14 ], [ %43, %16 ]
    #dbg_value(i32 poison, !1108, !DIExpression(), !1964)
    #dbg_value(ptr %17, !1105, !DIExpression(), !1964)
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 %11, !dbg !1972
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !1973
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1973
    #dbg_value(ptr %21, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1964)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %11, !dbg !1974
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !1973
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1973
    #dbg_value(ptr %24, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1964)
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 %11, !dbg !1975
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !1973
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1973
    #dbg_value(ptr %27, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1964)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 %11, !dbg !1976
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !1973
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1973
    #dbg_value(ptr %30, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1964)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %11, !dbg !1977
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !1973
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1973
    #dbg_value(ptr %33, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1964)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 %11, !dbg !1978
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !1973
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1973
    #dbg_value(ptr %36, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1964)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 %11, !dbg !1979
  %38 = load ptr addrspace(271), ptr %37, align 4, !dbg !1973
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1973
    #dbg_value(ptr %39, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !1964)
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 %11, !dbg !1980
  %41 = load ptr addrspace(271), ptr %40, align 4, !dbg !1973
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1973
    #dbg_value(ptr %42, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1964)
  %43 = add i32 %18, 8, !dbg !1981
  %44 = icmp eq i32 %43, %15, !dbg !1981
  br i1 %44, label %45, label %16, !dbg !1981, !llvm.loop !1982

45:                                               ; preds = %16
  %46 = icmp eq i32 %12, 0, !dbg !1970
  br i1 %46, label %58, label %47, !dbg !1970

47:                                               ; preds = %45, %8
  %48 = phi ptr [ %4, %8 ], [ %42, %45 ]
  %49 = icmp ne i32 %12, 0, !dbg !1984
  tail call void @llvm.assume(i1 %49), !dbg !1984
  br label %50, !dbg !1984

50:                                               ; preds = %50, %47
  %51 = phi ptr [ %48, %47 ], [ %55, %50 ]
  %52 = phi i32 [ 0, %47 ], [ %56, %50 ]
    #dbg_value(i32 poison, !1108, !DIExpression(), !1964)
    #dbg_value(ptr %51, !1105, !DIExpression(), !1964)
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 %11, !dbg !1985
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !1973
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1973
    #dbg_value(ptr %55, !1105, !DIExpression(), !1964)
    #dbg_value(i32 poison, !1108, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1964)
  %56 = add i32 %52, 1, !dbg !1986
  %57 = icmp eq i32 %56, %12, !dbg !1986
  br i1 %57, label %58, label %50, !dbg !1986, !llvm.loop !1987

58:                                               ; preds = %45, %50, %1
  %59 = phi ptr [ %4, %1 ], [ %42, %45 ], [ %55, %50 ], !dbg !1964
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 4, !dbg !1988
  %61 = addrspacecast ptr %60 to ptr addrspace(271), !dbg !1989
    #dbg_value(ptr addrspace(271) %61, !1958, !DIExpression(), !1960)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !1990
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1991
  switch i32 %63, label %75 [
    i32 0, label %64
    i32 1, label %67
    i32 2, label %70
    i32 3, label %73
  ], !dbg !1992

64:                                               ; preds = %58
  %65 = load i32, ptr addrspace(271) %61, align 4, !dbg !1993
  %66 = add nsw i32 %65, -1, !dbg !1995
  tail call void @GetWin_Setup(i32 noundef 2, i32 noundef %66) #11, !dbg !1996
  br label %75, !dbg !1997

67:                                               ; preds = %58
  %68 = load i32, ptr addrspace(271) %61, align 4, !dbg !1998
  %69 = add nsw i32 %68, -1, !dbg !1999
  tail call void @GetWin_Setup(i32 noundef 1, i32 noundef %69) #11, !dbg !2000
  br label %75, !dbg !2001

70:                                               ; preds = %58
  %71 = load i32, ptr addrspace(271) %61, align 4, !dbg !2002
  %72 = add nsw i32 %71, -1, !dbg !2003
  tail call void @GetWin_Setup(i32 noundef 0, i32 noundef %72) #11, !dbg !2004
  br label %75, !dbg !2005

73:                                               ; preds = %58
  %74 = load i32, ptr addrspace(271) %61, align 4, !dbg !2006
  tail call void @GetWin_Setup(i32 noundef 6, i32 noundef %74) #11, !dbg !2007
  br label %75, !dbg !2008

75:                                               ; preds = %58, %73, %70, %67, %64
  ret void, !dbg !2009
}

; Function Attrs: noimplicitfloat
declare !dbg !2010 dso_local void @GetWin_Setup(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_BuildList(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !2011 {
    #dbg_value(ptr %0, !2024, !DIExpression(), !2031)
    #dbg_value(ptr %1, !2025, !DIExpression(), !2031)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2032
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2032
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !2034
  %6 = and i32 %5, 1, !dbg !2035
  %7 = icmp eq i32 %6, 0, !dbg !2036
  %8 = select i1 %7, i32 100, i32 60
  %9 = select i1 %7, i32 200, i32 100
    #dbg_value(i32 poison, !2026, !DIExpression(), !2031)
    #dbg_value(i32 %9, !2028, !DIExpression(), !2031)
    #dbg_value(i32 %8, !2027, !DIExpression(), !2031)
  %10 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !2037
    #dbg_value(i32 %10, !2029, !DIExpression(), !2031)
  %11 = icmp sge i32 %10, %8, !dbg !2038
  %12 = icmp slt i32 %10, %9
  %13 = and i1 %11, %12, !dbg !2040
  br i1 %13, label %14, label %79, !dbg !2040

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !2041
  store i32 2, ptr %15, align 4, !dbg !2043
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !2044
  store i32 1, ptr %16, align 4, !dbg !2045
  tail call void @ShenScene_Init(i32 noundef 2) #11, !dbg !2046
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 888, !dbg !2047
  tail call void @ShenList_Build(ptr noundef nonnull %17, i32 noundef 4) #12, !dbg !2048
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2049
    #dbg_value(ptr addrspace(271) %18, !2030, !DIExpression(), !2031)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !2050
    #dbg_value(ptr %17, !2051, !DIExpression(), !2059)
    #dbg_value(ptr %19, !2056, !DIExpression(), !2059)
    #dbg_value(i32 4, !2057, !DIExpression(), !2059)
    #dbg_value(i32 0, !2058, !DIExpression(), !2059)
    #dbg_value(i32 0, !2058, !DIExpression(), !2059)
    #dbg_value(ptr %19, !2056, !DIExpression(), !2059)
    #dbg_value(i32 0, !2058, !DIExpression(), !2059)
    #dbg_value(ptr %19, !2056, !DIExpression(), !2059)
    #dbg_value(ptr %17, !1036, !DIExpression(), !2061)
    #dbg_value(i32 0, !1037, !DIExpression(), !2061)
    #dbg_value(ptr addrspace(271) %18, !1038, !DIExpression(), !2061)
  %20 = load i32, ptr %17, align 4, !dbg !2065
  %21 = icmp eq i32 %20, 0, !dbg !2066
  br i1 %21, label %30, label %22, !dbg !2067

22:                                               ; preds = %14, %22
  %23 = phi ptr addrspace(271) [ %25, %22 ], [ %18, %14 ], !dbg !2061
    #dbg_value(ptr addrspace(271) %23, !1038, !DIExpression(), !2061)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !2068
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !2069
    #dbg_value(ptr addrspace(271) %25, !1038, !DIExpression(), !2061)
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2070
  %27 = icmp eq i32 %26, 0, !dbg !2071
  br i1 %27, label %28, label %22, !dbg !2072, !llvm.loop !2073

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2076
  br label %30, !dbg !2076

30:                                               ; preds = %28, %14
  %31 = phi ptr [ %29, %28 ], [ %17, %14 ], !dbg !2061
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 4, !dbg !2077
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2078
    #dbg_value(ptr %33, !2056, !DIExpression(), !2059)
  %34 = load i64, ptr %19, align 4, !dbg !2079
  store i64 %34, ptr %32, align 4, !dbg !2079
    #dbg_value(i32 1, !2058, !DIExpression(), !2059)
    #dbg_value(ptr %17, !1036, !DIExpression(), !2061)
    #dbg_value(i32 1, !1037, !DIExpression(), !2061)
    #dbg_value(ptr addrspace(271) %18, !1038, !DIExpression(), !2061)
  %35 = load i32, ptr %17, align 4, !dbg !2065
  %36 = icmp eq i32 %35, 1, !dbg !2080
  br i1 %36, label %45, label %37, !dbg !2081

37:                                               ; preds = %30, %37
  %38 = phi ptr addrspace(271) [ %40, %37 ], [ %18, %30 ], !dbg !2061
    #dbg_value(ptr addrspace(271) %38, !1038, !DIExpression(), !2061)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !2068
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2082
    #dbg_value(ptr addrspace(271) %40, !1038, !DIExpression(), !2061)
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2070
  %42 = icmp eq i32 %41, 1, !dbg !2083
  br i1 %42, label %43, label %37, !dbg !2084, !llvm.loop !2073

43:                                               ; preds = %37
  %44 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2085
  br label %45, !dbg !2085

45:                                               ; preds = %43, %30
  %46 = phi ptr [ %44, %43 ], [ %17, %30 ], !dbg !2061
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !2077
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2086
    #dbg_value(ptr %48, !2056, !DIExpression(), !2059)
  %49 = load i64, ptr %33, align 4, !dbg !2087
  store i64 %49, ptr %47, align 4, !dbg !2087
    #dbg_value(i32 2, !2058, !DIExpression(), !2059)
    #dbg_value(ptr %17, !1036, !DIExpression(), !2061)
    #dbg_value(i32 2, !1037, !DIExpression(), !2061)
    #dbg_value(ptr addrspace(271) %18, !1038, !DIExpression(), !2061)
  %50 = load i32, ptr %17, align 4, !dbg !2065
  %51 = icmp eq i32 %50, 2, !dbg !2088
  br i1 %51, label %60, label %52, !dbg !2089

52:                                               ; preds = %45, %52
  %53 = phi ptr addrspace(271) [ %55, %52 ], [ %18, %45 ], !dbg !2061
    #dbg_value(ptr addrspace(271) %53, !1038, !DIExpression(), !2061)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !2068
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !2090
    #dbg_value(ptr addrspace(271) %55, !1038, !DIExpression(), !2061)
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2070
  %57 = icmp eq i32 %56, 2, !dbg !2091
  br i1 %57, label %58, label %52, !dbg !2092, !llvm.loop !2073

58:                                               ; preds = %52
  %59 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !2093
  br label %60, !dbg !2093

60:                                               ; preds = %58, %45
  %61 = phi ptr [ %59, %58 ], [ %17, %45 ], !dbg !2061
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 4, !dbg !2077
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !2094
    #dbg_value(ptr %63, !2056, !DIExpression(), !2059)
  %64 = load i64, ptr %48, align 4, !dbg !2095
  store i64 %64, ptr %62, align 4, !dbg !2095
    #dbg_value(i32 3, !2058, !DIExpression(), !2059)
    #dbg_value(ptr %17, !1036, !DIExpression(), !2061)
    #dbg_value(i32 3, !1037, !DIExpression(), !2061)
    #dbg_value(ptr addrspace(271) %18, !1038, !DIExpression(), !2061)
  %65 = load i32, ptr %17, align 4, !dbg !2065
  %66 = icmp eq i32 %65, 3, !dbg !2096
  br i1 %66, label %75, label %67, !dbg !2097

67:                                               ; preds = %60, %67
  %68 = phi ptr addrspace(271) [ %70, %67 ], [ %18, %60 ], !dbg !2061
    #dbg_value(ptr addrspace(271) %68, !1038, !DIExpression(), !2061)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !2068
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !2098
    #dbg_value(ptr addrspace(271) %70, !1038, !DIExpression(), !2061)
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !2070
  %72 = icmp eq i32 %71, 3, !dbg !2099
  br i1 %72, label %73, label %67, !dbg !2100, !llvm.loop !2073

73:                                               ; preds = %67
  %74 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !2101
  br label %75, !dbg !2101

75:                                               ; preds = %73, %60
  %76 = phi ptr [ %74, %73 ], [ %17, %60 ], !dbg !2061
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 4, !dbg !2077
    #dbg_value(ptr %63, !2056, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2059)
  %78 = load i64, ptr %63, align 4, !dbg !2102
  store i64 %78, ptr %77, align 4, !dbg !2102
    #dbg_value(i32 4, !2058, !DIExpression(), !2059)
  br label %254, !dbg !2103

79:                                               ; preds = %2
  %80 = select i1 %7, i32 50, i32 40
    #dbg_value(i32 %80, !2026, !DIExpression(), !2031)
  %81 = icmp sge i32 %10, %80, !dbg !2104
  %82 = icmp slt i32 %10, %8
  %83 = and i1 %81, %82, !dbg !2106
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !2107
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !2107
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 888, !dbg !2107
  %87 = addrspacecast ptr %86 to ptr addrspace(271), !dbg !2107
  br i1 %83, label %88, label %194, !dbg !2106

88:                                               ; preds = %79
  store i32 1, ptr %84, align 4, !dbg !2108
  store i32 3, ptr %85, align 4, !dbg !2110
  tail call void @ShenScene_Init(i32 noundef 1) #11, !dbg !2111
  tail call void @ShenList_Build(ptr noundef nonnull %86, i32 noundef 7) #12, !dbg !2112
    #dbg_value(ptr addrspace(271) %87, !2030, !DIExpression(), !2031)
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2113
    #dbg_value(ptr %86, !2051, !DIExpression(), !2114)
    #dbg_value(ptr %89, !2056, !DIExpression(), !2114)
    #dbg_value(i32 7, !2057, !DIExpression(), !2114)
    #dbg_value(i32 0, !2058, !DIExpression(), !2114)
    #dbg_value(i32 0, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %89, !2056, !DIExpression(), !2114)
    #dbg_value(i32 0, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %89, !2056, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 0, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %90 = load i32, ptr %86, align 4, !dbg !2118
  %91 = icmp eq i32 %90, 0, !dbg !2119
  br i1 %91, label %100, label %92, !dbg !2120

92:                                               ; preds = %88, %92
  %93 = phi ptr addrspace(271) [ %95, %92 ], [ %87, %88 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %93, !1038, !DIExpression(), !2116)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 16, !dbg !2121
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2122
    #dbg_value(ptr addrspace(271) %95, !1038, !DIExpression(), !2116)
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !2123
  %97 = icmp eq i32 %96, 0, !dbg !2124
  br i1 %97, label %98, label %92, !dbg !2125, !llvm.loop !2126

98:                                               ; preds = %92
  %99 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2129
  br label %100, !dbg !2129

100:                                              ; preds = %98, %88
  %101 = phi ptr [ %99, %98 ], [ %86, %88 ], !dbg !2116
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 4, !dbg !2130
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2131
    #dbg_value(ptr %103, !2056, !DIExpression(), !2114)
  %104 = load i64, ptr %89, align 4, !dbg !2132
  store i64 %104, ptr %102, align 4, !dbg !2132
    #dbg_value(i32 1, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 1, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %105 = load i32, ptr %86, align 4, !dbg !2118
  %106 = icmp eq i32 %105, 1, !dbg !2133
  br i1 %106, label %115, label %107, !dbg !2134

107:                                              ; preds = %100, %107
  %108 = phi ptr addrspace(271) [ %110, %107 ], [ %87, %100 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %108, !1038, !DIExpression(), !2116)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !2121
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !2135
    #dbg_value(ptr addrspace(271) %110, !1038, !DIExpression(), !2116)
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !2123
  %112 = icmp eq i32 %111, 1, !dbg !2136
  br i1 %112, label %113, label %107, !dbg !2137, !llvm.loop !2126

113:                                              ; preds = %107
  %114 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !2138
  br label %115, !dbg !2138

115:                                              ; preds = %113, %100
  %116 = phi ptr [ %114, %113 ], [ %86, %100 ], !dbg !2116
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 4, !dbg !2130
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2139
    #dbg_value(ptr %118, !2056, !DIExpression(), !2114)
  %119 = load i64, ptr %103, align 4, !dbg !2140
  store i64 %119, ptr %117, align 4, !dbg !2140
    #dbg_value(i32 2, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 2, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %120 = load i32, ptr %86, align 4, !dbg !2118
  %121 = icmp eq i32 %120, 2, !dbg !2141
  br i1 %121, label %130, label %122, !dbg !2142

122:                                              ; preds = %115, %122
  %123 = phi ptr addrspace(271) [ %125, %122 ], [ %87, %115 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %123, !1038, !DIExpression(), !2116)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 16, !dbg !2121
  %125 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !2143
    #dbg_value(ptr addrspace(271) %125, !1038, !DIExpression(), !2116)
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !2123
  %127 = icmp eq i32 %126, 2, !dbg !2144
  br i1 %127, label %128, label %122, !dbg !2145, !llvm.loop !2126

128:                                              ; preds = %122
  %129 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !2146
  br label %130, !dbg !2146

130:                                              ; preds = %128, %115
  %131 = phi ptr [ %129, %128 ], [ %86, %115 ], !dbg !2116
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 4, !dbg !2130
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2147
    #dbg_value(ptr %133, !2056, !DIExpression(), !2114)
  %134 = load i64, ptr %118, align 4, !dbg !2148
  store i64 %134, ptr %132, align 4, !dbg !2148
    #dbg_value(i32 3, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 3, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %135 = load i32, ptr %86, align 4, !dbg !2118
  %136 = icmp eq i32 %135, 3, !dbg !2149
  br i1 %136, label %145, label %137, !dbg !2150

137:                                              ; preds = %130, %137
  %138 = phi ptr addrspace(271) [ %140, %137 ], [ %87, %130 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %138, !1038, !DIExpression(), !2116)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 16, !dbg !2121
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !2151
    #dbg_value(ptr addrspace(271) %140, !1038, !DIExpression(), !2116)
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !2123
  %142 = icmp eq i32 %141, 3, !dbg !2152
  br i1 %142, label %143, label %137, !dbg !2153, !llvm.loop !2126

143:                                              ; preds = %137
  %144 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !2154
  br label %145, !dbg !2154

145:                                              ; preds = %143, %130
  %146 = phi ptr [ %144, %143 ], [ %86, %130 ], !dbg !2116
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 4, !dbg !2130
  %148 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2155
    #dbg_value(ptr %148, !2056, !DIExpression(), !2114)
  %149 = load i64, ptr %133, align 4, !dbg !2156
  store i64 %149, ptr %147, align 4, !dbg !2156
    #dbg_value(i32 4, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 4, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %150 = load i32, ptr %86, align 4, !dbg !2118
  %151 = icmp eq i32 %150, 4, !dbg !2157
  br i1 %151, label %160, label %152, !dbg !2158

152:                                              ; preds = %145, %152
  %153 = phi ptr addrspace(271) [ %155, %152 ], [ %87, %145 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %153, !1038, !DIExpression(), !2116)
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 16, !dbg !2121
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !2159
    #dbg_value(ptr addrspace(271) %155, !1038, !DIExpression(), !2116)
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !2123
  %157 = icmp eq i32 %156, 4, !dbg !2160
  br i1 %157, label %158, label %152, !dbg !2161, !llvm.loop !2126

158:                                              ; preds = %152
  %159 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !2162
  br label %160, !dbg !2162

160:                                              ; preds = %158, %145
  %161 = phi ptr [ %159, %158 ], [ %86, %145 ], !dbg !2116
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 4, !dbg !2130
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !2163
    #dbg_value(ptr %163, !2056, !DIExpression(), !2114)
  %164 = load i64, ptr %148, align 4, !dbg !2164
  store i64 %164, ptr %162, align 4, !dbg !2164
    #dbg_value(i32 5, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 5, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %165 = load i32, ptr %86, align 4, !dbg !2118
  %166 = icmp eq i32 %165, 5, !dbg !2165
  br i1 %166, label %175, label %167, !dbg !2166

167:                                              ; preds = %160, %167
  %168 = phi ptr addrspace(271) [ %170, %167 ], [ %87, %160 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %168, !1038, !DIExpression(), !2116)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 16, !dbg !2121
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !2167
    #dbg_value(ptr addrspace(271) %170, !1038, !DIExpression(), !2116)
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !2123
  %172 = icmp eq i32 %171, 5, !dbg !2168
  br i1 %172, label %173, label %167, !dbg !2169, !llvm.loop !2126

173:                                              ; preds = %167
  %174 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !2170
  br label %175, !dbg !2170

175:                                              ; preds = %173, %160
  %176 = phi ptr [ %174, %173 ], [ %86, %160 ], !dbg !2116
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 4, !dbg !2130
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2171
    #dbg_value(ptr %178, !2056, !DIExpression(), !2114)
  %179 = load i64, ptr %163, align 4, !dbg !2172
  store i64 %179, ptr %177, align 4, !dbg !2172
    #dbg_value(i32 6, !2058, !DIExpression(), !2114)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2116)
    #dbg_value(i32 6, !1037, !DIExpression(), !2116)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2116)
  %180 = load i32, ptr %86, align 4, !dbg !2118
  %181 = icmp eq i32 %180, 6, !dbg !2173
  br i1 %181, label %190, label %182, !dbg !2174

182:                                              ; preds = %175, %182
  %183 = phi ptr addrspace(271) [ %185, %182 ], [ %87, %175 ], !dbg !2116
    #dbg_value(ptr addrspace(271) %183, !1038, !DIExpression(), !2116)
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 16, !dbg !2121
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !2175
    #dbg_value(ptr addrspace(271) %185, !1038, !DIExpression(), !2116)
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !2123
  %187 = icmp eq i32 %186, 6, !dbg !2176
  br i1 %187, label %188, label %182, !dbg !2177, !llvm.loop !2126

188:                                              ; preds = %182
  %189 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !2178
  br label %190, !dbg !2178

190:                                              ; preds = %188, %175
  %191 = phi ptr [ %189, %188 ], [ %86, %175 ], !dbg !2116
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 4, !dbg !2130
    #dbg_value(ptr %178, !2056, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2114)
  %193 = load i64, ptr %178, align 4, !dbg !2179
  store i64 %193, ptr %192, align 4, !dbg !2179
    #dbg_value(i32 7, !2058, !DIExpression(), !2114)
  br label %254, !dbg !2180

194:                                              ; preds = %79
  store i32 0, ptr %84, align 4, !dbg !2181
  store i32 1, ptr %85, align 4, !dbg !2183
  tail call void @ShenScene_Init(i32 noundef 0) #11, !dbg !2184
  tail call void @ShenList_Build(ptr noundef nonnull %86, i32 noundef 4) #12, !dbg !2185
    #dbg_value(ptr addrspace(271) %87, !2030, !DIExpression(), !2031)
    #dbg_value(ptr %86, !2051, !DIExpression(), !2186)
    #dbg_value(ptr %1, !2056, !DIExpression(), !2186)
    #dbg_value(i32 4, !2057, !DIExpression(), !2186)
    #dbg_value(i32 0, !2058, !DIExpression(), !2186)
    #dbg_value(i32 0, !2058, !DIExpression(), !2186)
    #dbg_value(ptr %1, !2056, !DIExpression(), !2186)
    #dbg_value(i32 0, !2058, !DIExpression(), !2186)
    #dbg_value(ptr %1, !2056, !DIExpression(), !2186)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2188)
    #dbg_value(i32 0, !1037, !DIExpression(), !2188)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2188)
  %195 = load i32, ptr %86, align 4, !dbg !2190
  %196 = icmp eq i32 %195, 0, !dbg !2191
  br i1 %196, label %205, label %197, !dbg !2192

197:                                              ; preds = %194, %197
  %198 = phi ptr addrspace(271) [ %200, %197 ], [ %87, %194 ], !dbg !2188
    #dbg_value(ptr addrspace(271) %198, !1038, !DIExpression(), !2188)
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 16, !dbg !2193
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !2194
    #dbg_value(ptr addrspace(271) %200, !1038, !DIExpression(), !2188)
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !2195
  %202 = icmp eq i32 %201, 0, !dbg !2196
  br i1 %202, label %203, label %197, !dbg !2197, !llvm.loop !2198

203:                                              ; preds = %197
  %204 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !2201
  br label %205, !dbg !2201

205:                                              ; preds = %203, %194
  %206 = phi ptr [ %204, %203 ], [ %86, %194 ], !dbg !2188
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 4, !dbg !2202
  %208 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2203
    #dbg_value(ptr %208, !2056, !DIExpression(), !2186)
  %209 = load i64, ptr %1, align 4, !dbg !2204
  store i64 %209, ptr %207, align 4, !dbg !2204
    #dbg_value(i32 1, !2058, !DIExpression(), !2186)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2188)
    #dbg_value(i32 1, !1037, !DIExpression(), !2188)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2188)
  %210 = load i32, ptr %86, align 4, !dbg !2190
  %211 = icmp eq i32 %210, 1, !dbg !2205
  br i1 %211, label %220, label %212, !dbg !2206

212:                                              ; preds = %205, %212
  %213 = phi ptr addrspace(271) [ %215, %212 ], [ %87, %205 ], !dbg !2188
    #dbg_value(ptr addrspace(271) %213, !1038, !DIExpression(), !2188)
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 16, !dbg !2193
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !2207
    #dbg_value(ptr addrspace(271) %215, !1038, !DIExpression(), !2188)
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !2195
  %217 = icmp eq i32 %216, 1, !dbg !2208
  br i1 %217, label %218, label %212, !dbg !2209, !llvm.loop !2198

218:                                              ; preds = %212
  %219 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !2210
  br label %220, !dbg !2210

220:                                              ; preds = %218, %205
  %221 = phi ptr [ %219, %218 ], [ %86, %205 ], !dbg !2188
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 4, !dbg !2202
  %223 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2211
    #dbg_value(ptr %223, !2056, !DIExpression(), !2186)
  %224 = load i64, ptr %208, align 4, !dbg !2212
  store i64 %224, ptr %222, align 4, !dbg !2212
    #dbg_value(i32 2, !2058, !DIExpression(), !2186)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2188)
    #dbg_value(i32 2, !1037, !DIExpression(), !2188)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2188)
  %225 = load i32, ptr %86, align 4, !dbg !2190
  %226 = icmp eq i32 %225, 2, !dbg !2213
  br i1 %226, label %235, label %227, !dbg !2214

227:                                              ; preds = %220, %227
  %228 = phi ptr addrspace(271) [ %230, %227 ], [ %87, %220 ], !dbg !2188
    #dbg_value(ptr addrspace(271) %228, !1038, !DIExpression(), !2188)
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 16, !dbg !2193
  %230 = load ptr addrspace(271), ptr addrspace(271) %229, align 4, !dbg !2215
    #dbg_value(ptr addrspace(271) %230, !1038, !DIExpression(), !2188)
  %231 = load i32, ptr addrspace(271) %230, align 4, !dbg !2195
  %232 = icmp eq i32 %231, 2, !dbg !2216
  br i1 %232, label %233, label %227, !dbg !2217, !llvm.loop !2198

233:                                              ; preds = %227
  %234 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !2218
  br label %235, !dbg !2218

235:                                              ; preds = %233, %220
  %236 = phi ptr [ %234, %233 ], [ %86, %220 ], !dbg !2188
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 4, !dbg !2202
  %238 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2219
    #dbg_value(ptr %238, !2056, !DIExpression(), !2186)
  %239 = load i64, ptr %223, align 4, !dbg !2220
  store i64 %239, ptr %237, align 4, !dbg !2220
    #dbg_value(i32 3, !2058, !DIExpression(), !2186)
    #dbg_value(ptr %86, !1036, !DIExpression(), !2188)
    #dbg_value(i32 3, !1037, !DIExpression(), !2188)
    #dbg_value(ptr addrspace(271) %87, !1038, !DIExpression(), !2188)
  %240 = load i32, ptr %86, align 4, !dbg !2190
  %241 = icmp eq i32 %240, 3, !dbg !2221
  br i1 %241, label %250, label %242, !dbg !2222

242:                                              ; preds = %235, %242
  %243 = phi ptr addrspace(271) [ %245, %242 ], [ %87, %235 ], !dbg !2188
    #dbg_value(ptr addrspace(271) %243, !1038, !DIExpression(), !2188)
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 16, !dbg !2193
  %245 = load ptr addrspace(271), ptr addrspace(271) %244, align 4, !dbg !2223
    #dbg_value(ptr addrspace(271) %245, !1038, !DIExpression(), !2188)
  %246 = load i32, ptr addrspace(271) %245, align 4, !dbg !2195
  %247 = icmp eq i32 %246, 3, !dbg !2224
  br i1 %247, label %248, label %242, !dbg !2225, !llvm.loop !2198

248:                                              ; preds = %242
  %249 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !2226
  br label %250, !dbg !2226

250:                                              ; preds = %248, %235
  %251 = phi ptr [ %249, %248 ], [ %86, %235 ], !dbg !2188
  %252 = getelementptr inbounds nuw i8, ptr %251, i64 4, !dbg !2202
    #dbg_value(ptr %238, !2056, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2186)
  %253 = load i64, ptr %238, align 4, !dbg !2227
  store i64 %253, ptr %252, align 4, !dbg !2227
    #dbg_value(i32 4, !2058, !DIExpression(), !2186)
  br label %254

254:                                              ; preds = %190, %250, %75
  %255 = phi ptr addrspace(271) [ %87, %190 ], [ %87, %250 ], [ %18, %75 ]
  %256 = getelementptr inbounds nuw i8, ptr %0, i64 912, !dbg !2228
  store ptr addrspace(271) %255, ptr %256, align 4, !dbg !2228
    #dbg_value(ptr addrspace(271) %255, !2030, !DIExpression(), !2031)
  %257 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !2229
  store ptr addrspace(271) %255, ptr %257, align 4, !dbg !2230
  ret void, !dbg !2231
}

; Function Attrs: noimplicitfloat
declare !dbg !2232 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2235 dso_local void @ShenScene_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Init(ptr noundef initializes((0, 8), (56, 88)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2236 {
  %3 = alloca [4 x i32], align 16, !DIAssignID !2248
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !2249
    #dbg_assign(i1 poison, !2240, !DIExpression(), !2249, ptr %4, !DIExpression(), !2250)
    #dbg_value(ptr %0, !2238, !DIExpression(), !2250)
    #dbg_value(i32 %1, !2239, !DIExpression(), !2250)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2251
    #dbg_assign(ptr addrspace(271) null, !2240, !DIExpression(), !2252, ptr %4, !DIExpression(), !2250)
  %5 = load ptr addrspace(271), ptr @gMenuArc12, align 4, !dbg !2253
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %1, !dbg !2254
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2254
  %8 = and i32 %7, -4, !dbg !2255
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !2256
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !2257
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2258
  %11 = tail call ptr @Sprite_Unpack(ptr noundef %10, ptr noundef null, ptr noundef null) #11, !dbg !2259
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2260
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2261
  store ptr addrspace(271) %12, ptr %13, align 4, !dbg !2262
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !2263
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2263
  %16 = and i32 %15, -4, !dbg !2264
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %16, !dbg !2265
  store ptr addrspace(271) %17, ptr %4, align 4, !dbg !2266, !DIAssignID !2267
    #dbg_assign(ptr addrspace(271) %17, !2240, !DIExpression(), !2267, ptr %4, !DIExpression(), !2250)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2268
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %18, ptr noundef %18) #11, !dbg !2269
  %19 = load ptr addrspace(271), ptr %4, align 4, !dbg !2270
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !2271
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2272
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2273
  store ptr addrspace(271) %21, ptr %22, align 4, !dbg !2274
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !2275
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2276
  store ptr addrspace(271) %23, ptr %24, align 4, !dbg !2277
  %25 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2278
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !2279
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2280
  store ptr addrspace(271) %26, ptr %27, align 4, !dbg !2281
  %28 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2282
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 192, !dbg !2283
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2284
  store ptr addrspace(271) %29, ptr %30, align 4, !dbg !2285
  %31 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2286
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 256, !dbg !2287
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2288
  store ptr addrspace(271) %32, ptr %33, align 4, !dbg !2289
  %34 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2290
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 320, !dbg !2291
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2292
  store ptr addrspace(271) %35, ptr %36, align 4, !dbg !2293
  %37 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2294
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 384, !dbg !2295
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2296
  store ptr addrspace(271) %38, ptr %39, align 4, !dbg !2297
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2298
  store ptr addrspace(271) null, ptr %40, align 4, !dbg !2299
    #dbg_value(i32 poison, !2247, !DIExpression(), !2250)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %42 = load ptr addrspace(271), ptr %13, align 4, !dbg !2300
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !2303
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !2303
  %45 = and i32 %44, -4, !dbg !2304
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 %45, !dbg !2305
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2306
  call void @Flash_Create(ptr noundef nonnull %41, ptr noundef %47, ptr noundef nonnull %22) #11, !dbg !2307
  %48 = load ptr addrspace(271), ptr %13, align 4, !dbg !2308
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !2309
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2309
  %51 = and i32 %50, -4, !dbg !2310
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %51, !dbg !2311
  store ptr addrspace(271) %52, ptr %4, align 4, !dbg !2312, !DIAssignID !2313
    #dbg_assign(ptr addrspace(271) %52, !2240, !DIExpression(), !2313, ptr %4, !DIExpression(), !2250)
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2314
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %53, ptr noundef %53) #11, !dbg !2315
  %54 = load ptr addrspace(271), ptr %13, align 4, !dbg !2316
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 32, !dbg !2317
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2317
  %57 = and i32 %56, -4, !dbg !2318
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 %57, !dbg !2319
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2320
  %60 = load ptr addrspace(271), ptr %4, align 4, !dbg !2321
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2321
  call void @IconWin_Init(ptr noundef %59, ptr noundef %61) #11, !dbg !2322
  %62 = load ptr addrspace(271), ptr %13, align 4, !dbg !2323
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !2324
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2324
  %65 = and i32 %64, -4, !dbg !2325
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 %65, !dbg !2326
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2327
  store ptr addrspace(271) %66, ptr %67, align 4, !dbg !2328
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 36, !dbg !2329
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !2329
  %70 = and i32 %69, -4, !dbg !2330
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 %70, !dbg !2331
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2332
  %73 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !2333
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2334
  call void @MsgWin_Init(ptr noundef %72, ptr noundef %73, i32 noundef 0, ptr noundef nonnull %74) #11, !dbg !2335
  %75 = load ptr addrspace(271), ptr %13, align 4, !dbg !2336
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 40, !dbg !2337
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !2337
  %78 = and i32 %77, -4, !dbg !2338
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 %78, !dbg !2339
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !2340
  %81 = load ptr addrspace(271), ptr %67, align 4, !dbg !2341
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !2342
  call void @Dialog_Init(ptr noundef %80, ptr noundef %82, i32 noundef 0) #11, !dbg !2343
  %83 = load ptr addrspace(271), ptr %13, align 4, !dbg !2344
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 24, !dbg !2345
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2345
  %86 = and i32 %85, -4, !dbg !2346
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 %86, !dbg !2347
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !2348
  call void @ShenCfm_Init(ptr noundef %88) #11, !dbg !2349
  %89 = load ptr addrspace(271), ptr %13, align 4, !dbg !2350
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 28, !dbg !2351
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !2351
  %92 = and i32 %91, -4, !dbg !2352
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %92, !dbg !2353
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 856, !dbg !2354
  store ptr addrspace(271) %93, ptr %94, align 4, !dbg !2355
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 44, !dbg !2356
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !2356
  %97 = and i32 %96, -4, !dbg !2357
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %97, !dbg !2358
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !2359
  call void @GetWin_Init(ptr noundef %99, i32 noundef 0) #11, !dbg !2360
  %100 = load ptr addrspace(271), ptr %13, align 4, !dbg !2361
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 52, !dbg !2362
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !2362
  %103 = and i32 %102, -4, !dbg !2363
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 %103, !dbg !2364
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !2365
  store ptr addrspace(271) %104, ptr %105, align 4, !dbg !2366
    #dbg_value(i32 0, !2247, !DIExpression(), !2250)
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 156
    #dbg_value(i64 0, !2247, !DIExpression(), !2250)
  %107 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !2367
  call void @TextBox_Init(ptr noundef nonnull %106, ptr noundef %107, i32 noundef 2) #11, !dbg !2370
  call void @TextBox_SetRect(ptr noundef nonnull %106, i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !2371
    #dbg_value(i64 1, !2247, !DIExpression(), !2250)
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !2372
  %109 = load ptr addrspace(271), ptr %105, align 4, !dbg !2373
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !2367
  call void @TextBox_Init(ptr noundef nonnull %108, ptr noundef %110, i32 noundef 2) #11, !dbg !2370
  call void @TextBox_SetRect(ptr noundef nonnull %108, i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !2371
    #dbg_value(i64 2, !2247, !DIExpression(), !2250)
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !2372
  %112 = load ptr addrspace(271), ptr %105, align 4, !dbg !2373
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !2367
  call void @TextBox_Init(ptr noundef nonnull %111, ptr noundef %113, i32 noundef 2) #11, !dbg !2370
  call void @TextBox_SetRect(ptr noundef nonnull %111, i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !2371
    #dbg_value(i64 3, !2247, !DIExpression(), !2250)
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !2372
  %115 = load ptr addrspace(271), ptr %105, align 4, !dbg !2373
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2367
  call void @TextBox_Init(ptr noundef nonnull %114, ptr noundef %116, i32 noundef 2) #11, !dbg !2370
  call void @TextBox_SetRect(ptr noundef nonnull %114, i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !2371
    #dbg_value(i64 4, !2247, !DIExpression(), !2250)
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 716, !dbg !2372
  %118 = load ptr addrspace(271), ptr %105, align 4, !dbg !2373
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !2367
  call void @TextBox_Init(ptr noundef nonnull %117, ptr noundef %119, i32 noundef 2) #11, !dbg !2370
  call void @TextBox_SetRect(ptr noundef nonnull %117, i32 noundef 0, i32 noundef 512, i32 noundef 106, i32 noundef 286) #11, !dbg !2371
    #dbg_value(i64 5, !2247, !DIExpression(), !2250)
  %120 = call ptr @getenv(ptr noundef nonnull @.str) #11, !dbg !2374
  %121 = icmp eq ptr %120, null, !dbg !2376
  br i1 %121, label %271, label %122, !dbg !2377

122:                                              ; preds = %2
    #dbg_value(ptr %0, !2378, !DIExpression(), !2382)
  %123 = call ptr @getenv(ptr noundef nonnull @.str.105) #11, !dbg !2384
  %124 = addrspacecast ptr %123 to ptr addrspace(271), !dbg !2385
    #dbg_value(ptr addrspace(271) %124, !2381, !DIExpression(), !2382)
  %125 = icmp eq ptr addrspace(271) %124, null, !dbg !2386
  br i1 %125, label %137, label %126, !dbg !2388

126:                                              ; preds = %122
  %127 = load i8, ptr addrspace(271) %124, align 1, !dbg !2389
  %128 = and i8 %127, -4, !dbg !2390
  %129 = icmp eq i8 %128, 48, !dbg !2390
  br i1 %129, label %130, label %137, !dbg !2390

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1, !dbg !2391
  %132 = load i8, ptr addrspace(271) %131, align 1, !dbg !2391
  %133 = icmp eq i8 %132, 0, !dbg !2392
  br i1 %133, label %134, label %137, !dbg !2393

134:                                              ; preds = %130
  %135 = add nsw i8 %127, -48, !dbg !2394
  %136 = zext nneg i8 %135 to i32, !dbg !2394
  br label %259, !dbg !2395

137:                                              ; preds = %130, %126, %122
  %138 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2396
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 144, !dbg !2396
  %140 = load i32, ptr addrspace(271) %139, align 8, !dbg !2397
  %141 = and i32 %140, 1, !dbg !2398
    #dbg_value(i32 %141, !2399, !DIExpression(), !2405)
  %142 = call i32 @Port_Setting(ptr noundef nonnull @.str.106, i32 noundef -1) #11, !dbg !2407
    #dbg_value(i32 %142, !2402, !DIExpression(), !2405)
    #dbg_value(i32 100, !2403, !DIExpression(), !2405)
  %143 = icmp sgt i32 %142, -1, !dbg !2408
  br i1 %143, label %144, label %152, !dbg !2410

144:                                              ; preds = %137
  %145 = icmp eq i32 %141, 0, !dbg !2411
  %146 = select i1 %145, i32 2, i32 4, !dbg !2411
  %147 = icmp samesign ult i32 %142, %146, !dbg !2412
  br i1 %147, label %148, label %152, !dbg !2413

148:                                              ; preds = %144
  %149 = icmp eq i32 %142, 0, !dbg !2414
  %150 = select i1 %149, i32 60, i32 80, !dbg !2414
  %151 = select i1 %145, i32 50, i32 %150, !dbg !2414
    #dbg_value(i32 %151, !2403, !DIExpression(), !2405)
  br label %152, !dbg !2415

152:                                              ; preds = %148, %144, %137
  %153 = phi i32 [ %151, %148 ], [ 100, %144 ], [ 100, %137 ], !dbg !2405
    #dbg_value(i32 %153, !2403, !DIExpression(), !2405)
  %154 = call i32 @Rand_Range(i32 noundef %153) #11, !dbg !2416
    #dbg_assign(i1 poison, !2417, !DIExpression(), !2248, ptr %3, !DIExpression(), !2429)
    #dbg_value(i32 %141, !2422, !DIExpression(), !2429)
    #dbg_value(i32 %142, !2423, !DIExpression(), !2429)
    #dbg_value(i32 %154, !2424, !DIExpression(), !2429)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2431
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.Wish_DrawDragon.weights, i64 16, i1 false), !dbg !2432, !DIAssignID !2433
    #dbg_assign(i1 poison, !2417, !DIExpression(), !2433, ptr %3, !DIExpression(), !2429)
  %155 = icmp eq i32 %141, 0, !dbg !2434
  %156 = select i1 %155, i64 2, i64 4, !dbg !2435
    #dbg_value(i32 poison, !2425, !DIExpression(), !2429)
    #dbg_value(i32 0, !2426, !DIExpression(), !2429)
  br i1 %155, label %157, label %159, !dbg !2436

157:                                              ; preds = %152
  %158 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2438
  store i32 50, ptr %158, align 4, !dbg !2439, !DIAssignID !2440
    #dbg_assign(i32 50, !2417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2440, ptr %158, !DIExpression(), !2429)
  store i32 50, ptr %3, align 16, !dbg !2441, !DIAssignID !2442
    #dbg_assign(i32 50, !2417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2442, ptr %3, !DIExpression(), !2429)
  br label %159, !dbg !2443

159:                                              ; preds = %157, %152
    #dbg_value(i32 0, !2427, !DIExpression(), !2429)
    #dbg_value(i32 0, !2426, !DIExpression(), !2429)
  %160 = zext i32 %142 to i64, !dbg !2444
  %161 = and i64 %156, 2, !dbg !2445
  br i1 %155, label %204, label %162, !dbg !2445

162:                                              ; preds = %159
  %163 = and i64 %156, 4, !dbg !2444
  br label %164, !dbg !2444

164:                                              ; preds = %197, %162
  %165 = phi i64 [ 0, %162 ], [ %199, %197 ]
  %166 = phi i32 [ 0, %162 ], [ %198, %197 ]
  %167 = phi i64 [ 0, %162 ], [ %200, %197 ]
    #dbg_value(i64 %165, !2427, !DIExpression(), !2429)
    #dbg_value(i32 %166, !2426, !DIExpression(), !2429)
  %168 = icmp eq i64 %165, %160, !dbg !2446
  br i1 %168, label %173, label %169, !dbg !2449

169:                                              ; preds = %164
  %170 = getelementptr inbounds nuw i32, ptr %3, i64 %165, !dbg !2450
  %171 = load i32, ptr %170, align 16, !dbg !2450
  %172 = add nsw i32 %171, %166, !dbg !2451
    #dbg_value(i32 %172, !2426, !DIExpression(), !2429)
  br label %173, !dbg !2452

173:                                              ; preds = %169, %164
  %174 = phi i32 [ %172, %169 ], [ %166, %164 ], !dbg !2429
    #dbg_value(i32 %174, !2426, !DIExpression(), !2429)
  %175 = or disjoint i64 %165, 1, !dbg !2453
    #dbg_value(i64 %175, !2427, !DIExpression(), !2429)
  %176 = icmp eq i64 %175, %160, !dbg !2454
  br i1 %176, label %181, label %177, !dbg !2455

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i32, ptr %3, i64 %175, !dbg !2450
  %179 = load i32, ptr %178, align 4, !dbg !2450
  %180 = add nsw i32 %179, %174, !dbg !2456
    #dbg_value(i32 %180, !2426, !DIExpression(), !2429)
  br label %181, !dbg !2452

181:                                              ; preds = %177, %173
  %182 = phi i32 [ %180, %177 ], [ %174, %173 ], !dbg !2429
    #dbg_value(i32 %182, !2426, !DIExpression(), !2429)
  %183 = or disjoint i64 %165, 2, !dbg !2457
    #dbg_value(i64 %183, !2427, !DIExpression(), !2429)
  %184 = icmp eq i64 %183, %160, !dbg !2458
  br i1 %184, label %189, label %185, !dbg !2459

185:                                              ; preds = %181
  %186 = getelementptr inbounds nuw i32, ptr %3, i64 %183, !dbg !2450
  %187 = load i32, ptr %186, align 8, !dbg !2450
  %188 = add nsw i32 %187, %182, !dbg !2460
    #dbg_value(i32 %188, !2426, !DIExpression(), !2429)
  br label %189, !dbg !2452

189:                                              ; preds = %185, %181
  %190 = phi i32 [ %188, %185 ], [ %182, %181 ], !dbg !2429
    #dbg_value(i32 %190, !2426, !DIExpression(), !2429)
  %191 = or disjoint i64 %165, 3, !dbg !2461
    #dbg_value(i64 %191, !2427, !DIExpression(), !2429)
  %192 = icmp eq i64 %191, %160, !dbg !2462
  br i1 %192, label %197, label %193, !dbg !2463

193:                                              ; preds = %189
  %194 = getelementptr inbounds nuw i32, ptr %3, i64 %191, !dbg !2450
  %195 = load i32, ptr %194, align 4, !dbg !2450
  %196 = add nsw i32 %195, %190, !dbg !2464
    #dbg_value(i32 %196, !2426, !DIExpression(), !2429)
  br label %197, !dbg !2452

197:                                              ; preds = %193, %189
  %198 = phi i32 [ %196, %193 ], [ %190, %189 ], !dbg !2429
    #dbg_value(i32 %198, !2426, !DIExpression(), !2429)
  %199 = add nuw nsw i64 %165, 4, !dbg !2465
    #dbg_value(i64 %199, !2427, !DIExpression(), !2429)
  %200 = add i64 %167, 4, !dbg !2466
  %201 = icmp eq i64 %200, %163, !dbg !2466
  br i1 %201, label %202, label %164, !dbg !2466, !llvm.loop !2467

202:                                              ; preds = %197
  %203 = icmp eq i64 %161, 0, !dbg !2469
  br i1 %203, label %222, label %204, !dbg !2469

204:                                              ; preds = %202, %159
  %205 = phi i64 [ 0, %159 ], [ %199, %202 ]
  %206 = phi i32 [ 0, %159 ], [ %198, %202 ]
  %207 = icmp ne i64 %161, 0, !dbg !2449
  call void @llvm.assume(i1 %207), !dbg !2449
  br label %208, !dbg !2449

208:                                              ; preds = %217, %204
  %209 = phi i64 [ %205, %204 ], [ %219, %217 ]
  %210 = phi i32 [ %206, %204 ], [ %218, %217 ]
  %211 = phi i64 [ 0, %204 ], [ %220, %217 ]
    #dbg_value(i64 %209, !2427, !DIExpression(), !2429)
    #dbg_value(i32 %210, !2426, !DIExpression(), !2429)
  %212 = icmp eq i64 %209, %160, !dbg !2470
  br i1 %212, label %217, label %213, !dbg !2471

213:                                              ; preds = %208
  %214 = getelementptr inbounds nuw i32, ptr %3, i64 %209, !dbg !2450
  %215 = load i32, ptr %214, align 4, !dbg !2450
  %216 = add nsw i32 %215, %210, !dbg !2472
    #dbg_value(i32 %216, !2426, !DIExpression(), !2429)
  br label %217, !dbg !2452

217:                                              ; preds = %213, %208
  %218 = phi i32 [ %216, %213 ], [ %210, %208 ], !dbg !2429
    #dbg_value(i32 %218, !2426, !DIExpression(), !2429)
  %219 = add nuw nsw i64 %209, 1, !dbg !2473
    #dbg_value(i64 %219, !2427, !DIExpression(), !2429)
  %220 = add i64 %211, 1, !dbg !2474
  %221 = icmp eq i64 %220, 2, !dbg !2474
  br i1 %221, label %222, label %208, !dbg !2474, !llvm.loop !2475

222:                                              ; preds = %217, %202
  %223 = phi i32 [ %198, %202 ], [ %218, %217 ], !dbg !2429
  %224 = icmp slt i32 %223, 1, !dbg !2476
  br i1 %224, label %257, label %225, !dbg !2478

225:                                              ; preds = %222
  %226 = srem i32 %154, %223, !dbg !2479
    #dbg_value(i32 %226, !2424, !DIExpression(), !2429)
  %227 = icmp slt i32 %226, 0, !dbg !2480
  %228 = select i1 %227, i32 %223, i32 0, !dbg !2482
  %229 = add nsw i32 %228, %226, !dbg !2482
    #dbg_value(i32 %229, !2424, !DIExpression(), !2429)
    #dbg_value(i32 0, !2427, !DIExpression(), !2429)
  br label %230, !dbg !2483

230:                                              ; preds = %250, %225
  %231 = phi i64 [ 0, %225 ], [ %252, %250 ]
  %232 = phi i32 [ %229, %225 ], [ %251, %250 ]
    #dbg_value(i64 %231, !2427, !DIExpression(), !2429)
    #dbg_value(i32 %232, !2424, !DIExpression(), !2429)
  %233 = icmp eq i64 %231, %160, !dbg !2484
  br i1 %233, label %240, label %234, !dbg !2487

234:                                              ; preds = %230
  %235 = getelementptr inbounds nuw i32, ptr %3, i64 %231, !dbg !2488
  %236 = load i32, ptr %235, align 8, !dbg !2488
  %237 = icmp slt i32 %232, %236, !dbg !2491
  br i1 %237, label %254, label %238, !dbg !2492

238:                                              ; preds = %234
  %239 = sub nsw i32 %232, %236, !dbg !2493
    #dbg_value(i32 %239, !2424, !DIExpression(), !2429)
  br label %240, !dbg !2494

240:                                              ; preds = %238, %230
  %241 = phi i32 [ %239, %238 ], [ %232, %230 ], !dbg !2429
    #dbg_value(i32 %241, !2424, !DIExpression(), !2429)
  %242 = or disjoint i64 %231, 1, !dbg !2495
    #dbg_value(i64 %242, !2427, !DIExpression(), !2429)
  %243 = icmp eq i64 %242, %160, !dbg !2496
  br i1 %243, label %250, label %244, !dbg !2497

244:                                              ; preds = %240
  %245 = getelementptr inbounds nuw i32, ptr %3, i64 %242, !dbg !2488
  %246 = load i32, ptr %245, align 4, !dbg !2488
  %247 = icmp slt i32 %241, %246, !dbg !2498
  br i1 %247, label %254, label %248, !dbg !2499

248:                                              ; preds = %244
  %249 = sub nsw i32 %241, %246, !dbg !2500
    #dbg_value(i32 %249, !2424, !DIExpression(), !2429)
  br label %250, !dbg !2494

250:                                              ; preds = %248, %240
  %251 = phi i32 [ %249, %248 ], [ %241, %240 ], !dbg !2429
    #dbg_value(i32 %251, !2424, !DIExpression(), !2429)
  %252 = add nuw nsw i64 %231, 2, !dbg !2501
    #dbg_value(i64 %252, !2427, !DIExpression(), !2429)
  %253 = icmp eq i64 %252, %156, !dbg !2502
  br i1 %253, label %257, label %230, !dbg !2503, !llvm.loop !2504

254:                                              ; preds = %244, %234
  %255 = phi i64 [ %231, %234 ], [ %242, %244 ]
  %256 = trunc nuw nsw i64 %255 to i32
  br label %257, !dbg !2507

257:                                              ; preds = %250, %254, %222
  %258 = phi i32 [ 0, %222 ], [ %256, %254 ], [ 0, %250 ], !dbg !2429
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2507
    #dbg_value(i32 %258, !2404, !DIExpression(), !2405)
  call void @Port_SettingSave(ptr noundef nonnull @.str.106, i32 noundef %258) #11, !dbg !2508
  call void @Port_SettingsWrite() #11, !dbg !2509
  br label %259

259:                                              ; preds = %134, %257
  %260 = phi i32 [ %136, %134 ], [ %258, %257 ], !dbg !2510
  store i32 %260, ptr @wishDragon, align 4, !dbg !2510
  store i32 0, ptr @choice, align 4, !dbg !2511
  store i32 0, ptr @confirmYes, align 4, !dbg !2512
  %261 = icmp eq i32 %260, 3, !dbg !2513
  %262 = select i1 %261, i32 2, i32 %260, !dbg !2514
  %263 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !2515
  store i32 %262, ptr %263, align 4, !dbg !2516
  %264 = icmp eq i32 %260, 1, !dbg !2517
  %265 = select i1 %264, i32 3, i32 1, !dbg !2518
  %266 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !2519
  store i32 %265, ptr %266, align 4, !dbg !2520
  call void @ShenScene_Init(i32 noundef %262) #11, !dbg !2521
  %267 = getelementptr inbounds nuw i8, ptr %0, i64 888, !dbg !2522
  call void @ShenList_Build(ptr noundef nonnull %267, i32 noundef 4) #12, !dbg !2523
  %268 = addrspacecast ptr %267 to ptr addrspace(271), !dbg !2524
  %269 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !2525
  store ptr addrspace(271) %268, ptr %269, align 4, !dbg !2526
  %270 = getelementptr inbounds nuw i8, ptr %0, i64 912, !dbg !2527
  store ptr addrspace(271) %268, ptr %270, align 4, !dbg !2528
  br label %278, !dbg !2529

271:                                              ; preds = %2
  %272 = load ptr addrspace(271), ptr %13, align 4, !dbg !2530
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 8, !dbg !2531
  %274 = load i32, ptr addrspace(271) %273, align 4, !dbg !2531
  %275 = and i32 %274, -4, !dbg !2532
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 %275, !dbg !2533
  %277 = addrspacecast ptr addrspace(271) %276 to ptr, !dbg !2534
  call void @Shen_BuildList(ptr noundef nonnull %0, ptr noundef %277) #12, !dbg !2535
  br label %278

278:                                              ; preds = %271, %259
  %279 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2536
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 8, !dbg !2537
  %281 = load i32, ptr addrspace(271) %280, align 8, !dbg !2538
  %282 = and i32 %281, -128, !dbg !2539
  store i32 %282, ptr addrspace(271) %280, align 8, !dbg !2540
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2541
  ret void, !dbg !2542
}

; Function Attrs: noimplicitfloat
declare !dbg !2543 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2546 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2549 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2552 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2557 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2560 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2563 dso_local void @ShenCfm_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2566 dso_local void @GetWin_Init(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2569 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2572 dso_local void @TextBox_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Advance(ptr noundef %0) local_unnamed_addr #0 !dbg !655 {
    #dbg_value(ptr %0, !654, !DIExpression(), !2575)
    #dbg_value(i32 0, !660, !DIExpression(), !2575)
    #dbg_value(i32 poison, !660, !DIExpression(), !2575)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  tail call void @Flash_Advance(ptr noundef nonnull %2) #11, !dbg !2576
    #dbg_value(i32 poison, !660, !DIExpression(), !2575)
  ret void, !dbg !2577
}

; Function Attrs: noimplicitfloat
declare !dbg !2578 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !2579 {
    #dbg_value(ptr %0, !2581, !DIExpression(), !2583)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !2584
  %3 = load i32, ptr %2, align 4, !dbg !2584
  %4 = and i32 %3, 1, !dbg !2586
  %5 = icmp eq i32 %4, 0, !dbg !2587
  br i1 %5, label %6, label %12, !dbg !2588

6:                                                ; preds = %1
  %7 = tail call i32 @ShenScene_GetState() #11, !dbg !2589
  %8 = icmp eq i32 %7, 1, !dbg !2592
  br i1 %8, label %9, label %20, !dbg !2593

9:                                                ; preds = %6
  %10 = load i32, ptr %2, align 4, !dbg !2594
  %11 = or i32 %10, 9, !dbg !2596
  br label %18, !dbg !2597

12:                                               ; preds = %1
  %13 = and i32 %3, 8, !dbg !2598
  %14 = icmp eq i32 %13, 0, !dbg !2600
  br i1 %14, label %20, label %15, !dbg !2601

15:                                               ; preds = %12
  tail call void @IconWin_Open() #11, !dbg !2602
  tail call void @MsgWin_Open() #11, !dbg !2604
  %16 = load i32, ptr %2, align 4, !dbg !2605
  %17 = xor i32 %16, 8, !dbg !2606
  br label %18, !dbg !2607

18:                                               ; preds = %9, %15
  %19 = phi i32 [ %17, %15 ], [ %11, %9 ]
  store i32 %19, ptr %2, align 4, !dbg !2608
  br label %20, !dbg !2609

20:                                               ; preds = %18, %12, %6
  %21 = load i32, ptr @wishDragon, align 4, !dbg !2609
  %22 = icmp slt i32 %21, 0, !dbg !2611
  br i1 %22, label %23, label %24, !dbg !2612

23:                                               ; preds = %20
  tail call void @Shen_DrawList(ptr noundef nonnull %0) #12, !dbg !2613
  br label %24, !dbg !2613

24:                                               ; preds = %23, %20
  tail call void @ShenScene_Update() #11, !dbg !2614
    #dbg_value(i32 poison, !2582, !DIExpression(), !2583)
  %25 = load i32, ptr @sEsenciaWish, align 4, !dbg !2615
  %26 = icmp eq i32 %25, 0, !dbg !2619
  br i1 %26, label %27, label %32, !dbg !2620

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 8
  tail call void @Flash_Draw(ptr noundef nonnull %28) #11, !dbg !2621
  %29 = load i32, ptr @sEsenciaWish, align 4, !dbg !2622
  %30 = icmp eq i32 %29, 0, !dbg !2624
    #dbg_value(i32 poison, !2582, !DIExpression(), !2583)
  br i1 %30, label %31, label %32, !dbg !2625

31:                                               ; preds = %27
  tail call void @IconWin_Draw() #11, !dbg !2626
  br label %32, !dbg !2626

32:                                               ; preds = %24, %31, %27
  tail call void @GetWin_Draw() #11, !dbg !2627
  %33 = load i32, ptr @wishDragon, align 4, !dbg !2628
  %34 = icmp slt i32 %33, 0, !dbg !2630
  br i1 %34, label %35, label %38, !dbg !2631

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 864, !dbg !2632
  %37 = load i32, ptr %36, align 4, !dbg !2632
  tail call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %37) #11, !dbg !2633
  br label %38, !dbg !2633

38:                                               ; preds = %35, %32
  tail call void @ShenCfm_Draw() #11, !dbg !2634
  tail call void @Dialog_Draw(i32 noundef 0) #11, !dbg !2635
  ret void, !dbg !2636
}

; Function Attrs: noimplicitfloat
declare !dbg !2637 dso_local i32 @ShenScene_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2638 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2639 dso_local void @MsgWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2640 dso_local void @ShenScene_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2641 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2642 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2643 dso_local void @GetWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2644 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2647 dso_local void @ShenCfm_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2648 dso_local void @Dialog_Draw(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Term(ptr noundef %0) local_unnamed_addr #0 !dbg !2649 {
    #dbg_value(ptr %0, !2651, !DIExpression(), !2653)
    #dbg_value(i32 poison, !2652, !DIExpression(), !2653)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  tail call void @Flash_Destroy(ptr noundef nonnull %2) #11, !dbg !2654
    #dbg_value(ptr %0, !956, !DIExpression(DW_OP_plus_uconst, 888, DW_OP_stack_value), !2657)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 904, !dbg !2659
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2660
    #dbg_value(ptr addrspace(271) %4, !957, !DIExpression(), !2657)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2661
  %6 = icmp eq i32 %5, 0, !dbg !2662
  br i1 %6, label %14, label %7, !dbg !2663

7:                                                ; preds = %1, %7
  %8 = phi ptr addrspace(271) [ %10, %7 ], [ %4, %1 ]
    #dbg_value(ptr addrspace(271) %8, !957, !DIExpression(), !2657)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2664
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2665
    #dbg_value(ptr addrspace(271) %10, !958, !DIExpression(), !2657)
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2666
  tail call void @Heap_Free(ptr noundef %11) #11, !dbg !2667
    #dbg_value(ptr addrspace(271) %10, !957, !DIExpression(), !2657)
  %12 = load i32, ptr addrspace(271) %10, align 4, !dbg !2661
  %13 = icmp eq i32 %12, 0, !dbg !2668
  br i1 %13, label %14, label %7, !dbg !2669, !llvm.loop !2670

14:                                               ; preds = %7, %1
  tail call void @ShenCfm_Term() #11, !dbg !2673
  tail call void @IconWin_Term() #11, !dbg !2674
  tail call void @Dialog_Term() #11, !dbg !2675
  tail call void @MsgWin_Term() #11, !dbg !2676
  tail call void @ShenScene_Term() #11, !dbg !2677
  tail call void @GetWin_Term() #11, !dbg !2678
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2679
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2679
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2681
  br i1 %17, label %20, label %18, !dbg !2682

18:                                               ; preds = %14
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2683
  tail call void @Heap_Free(ptr noundef %19) #11, !dbg !2685
  store ptr addrspace(271) null, ptr %15, align 4, !dbg !2686
  br label %20, !dbg !2687

20:                                               ; preds = %18, %14
  ret void, !dbg !2688
}

; Function Attrs: noimplicitfloat
declare !dbg !2689 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2690 dso_local void @ShenCfm_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2691 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2692 dso_local void @Dialog_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2693 dso_local void @MsgWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2694 dso_local void @ShenScene_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2695 dso_local void @GetWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Shen_UpdateTalk(ptr noundef %0) local_unnamed_addr #0 !dbg !2696 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !2704
    #dbg_assign(i1 poison, !1568, !DIExpression(), !2704, ptr %2, !DIExpression(), !2705)
  %3 = alloca [256 x i8], align 16, !DIAssignID !2713
    #dbg_value(ptr %0, !2700, !DIExpression(), !2714)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !2715
  %5 = load i32, ptr %4, align 4, !dbg !2715
  %6 = and i32 %5, 256, !dbg !2716
  %7 = icmp eq i32 %6, 0, !dbg !2717
  br i1 %7, label %8, label %19, !dbg !2718

8:                                                ; preds = %1
  %9 = tail call i32 @Rand_Range(i32 noundef 2) #11, !dbg !2719
    #dbg_value(i32 %9, !2701, !DIExpression(), !2720)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !2721
  %11 = load i32, ptr %10, align 4, !dbg !2721
  %12 = icmp eq i32 %11, 1, !dbg !2723
  %13 = icmp eq i32 %9, 1, !dbg !2724
  %14 = select i1 %13, i32 2, i32 %9, !dbg !2724
    #dbg_value(i32 %9, !2701, !DIExpression(), !2720)
  %15 = add nsw i32 %9, 8, !dbg !2725
  %16 = select i1 %12, i32 %15, i32 %14, !dbg !2725
  tail call void @Shen_Say(ptr noundef nonnull %0, i32 noundef %16) #12, !dbg !2726
  %17 = load i32, ptr %4, align 4, !dbg !2727
  %18 = or i32 %17, 256, !dbg !2728
  br label %89, !dbg !2729

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 864, !dbg !2730
  %21 = load i32, ptr %20, align 4, !dbg !2730
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !2731
  %23 = load i32, ptr %22, align 4, !dbg !2731
  %24 = icmp eq i32 %23, 1, !dbg !2732
  %25 = select i1 %24, i32 8, i32 0, !dbg !2733
  %26 = icmp eq i32 %21, %25, !dbg !2734
  %27 = select i1 %24, i32 9, i32 1
  %28 = icmp eq i32 %21, %27
  %29 = or i1 %26, %28, !dbg !2735
  %30 = select i1 %24, i32 10, i32 2
  %31 = icmp eq i32 %21, %30
  %32 = or i1 %31, %29, !dbg !2735
  br i1 %32, label %33, label %61, !dbg !2735

33:                                               ; preds = %19
  %34 = tail call i32 @Voice_GetStat(i32 noundef 0) #11, !dbg !2736
  %35 = icmp eq i32 %34, 5, !dbg !2738
  br i1 %35, label %42, label %36, !dbg !2739

36:                                               ; preds = %33
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2740
  %38 = and i32 %37, 512, !dbg !2744
  %39 = icmp eq i32 %38, 0, !dbg !2745
  br i1 %39, label %44, label %40, !dbg !2746

40:                                               ; preds = %36
  %41 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #11, !dbg !2747
  br label %42, !dbg !2749

42:                                               ; preds = %40, %33
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2750
  tail call void @Flash_Play(ptr noundef nonnull %43, i32 noundef 1) #11, !dbg !2752
  br label %44, !dbg !2753

44:                                               ; preds = %36, %42
  %45 = load i32, ptr %4, align 4, !dbg !2754
  %46 = and i32 %45, 512, !dbg !2755
  %47 = icmp eq i32 %46, 0, !dbg !2756
  br i1 %47, label %48, label %92, !dbg !2757

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2758
  %50 = load i32, ptr %49, align 4, !dbg !2758
  %51 = and i32 %50, 2, !dbg !2759
  %52 = icmp eq i32 %51, 0, !dbg !2760
  br i1 %52, label %92, label %53, !dbg !2761

53:                                               ; preds = %48
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2762
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !2763
  %56 = load i32, ptr %55, align 4, !dbg !2763
    #dbg_assign(i1 poison, !1569, !DIExpression(), !2713, ptr %3, !DIExpression(), !2705)
    #dbg_value(ptr %54, !1565, !DIExpression(), !2705)
    #dbg_value(i32 %56, !1566, !DIExpression(), !2705)
    #dbg_value(i32 1, !1567, !DIExpression(), !2705)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2764
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2765
  %57 = add nsw i32 %56, 1, !dbg !2766
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @gShenPlateFmt, i32 noundef %57) #11, !dbg !2767
  call void @Flash_FindLabel(ptr noundef nonnull %54, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #11, !dbg !2768
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %54, ptr noundef nonnull %2, ptr noundef nonnull @.str.3) #11, !dbg !2769
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2770
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2770
  %59 = load i32, ptr %4, align 4, !dbg !2771
  %60 = or i32 %59, 512, !dbg !2772
  br label %89, !dbg !2773

61:                                               ; preds = %19
  %62 = select i1 %24, i32 15, i32 7, !dbg !2774
  %63 = icmp eq i32 %21, %62, !dbg !2776
  %64 = and i32 %5, 1024
  %65 = icmp eq i32 %64, 0
  %66 = and i1 %65, %63, !dbg !2777
  br i1 %66, label %67, label %80, !dbg !2777

67:                                               ; preds = %61
  %68 = tail call i32 @Voice_GetStat(i32 noundef 0) #11, !dbg !2778
  %69 = icmp eq i32 %68, 5, !dbg !2781
  br i1 %69, label %76, label %70, !dbg !2782

70:                                               ; preds = %67
  %71 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2783
  %72 = and i32 %71, 512, !dbg !2785
  %73 = icmp eq i32 %72, 0, !dbg !2786
  br i1 %73, label %92, label %74, !dbg !2787

74:                                               ; preds = %70
  %75 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #11, !dbg !2788
  br label %76, !dbg !2789

76:                                               ; preds = %74, %67
  tail call void @MsgWin_Close() #11, !dbg !2790
  tail call void @IconWin_Close() #11, !dbg !2792
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2793
  store i32 40, ptr %77, align 4, !dbg !2794
  store i32 -1, ptr %20, align 4, !dbg !2795
  %78 = load i32, ptr %4, align 4, !dbg !2796
  %79 = or i32 %78, 1024, !dbg !2797
  br label %89, !dbg !2798

80:                                               ; preds = %61
  br i1 %65, label %92, label %81, !dbg !2799

81:                                               ; preds = %80
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2801
  %83 = load i32, ptr %82, align 4, !dbg !2803
  %84 = add nsw i32 %83, -1, !dbg !2804
  store i32 %84, ptr %82, align 4, !dbg !2805
  %85 = icmp eq i32 %83, 0, !dbg !2806
  br i1 %85, label %86, label %92, !dbg !2808

86:                                               ; preds = %81
  tail call void @ShenScene_SetState(i32 noundef 3) #11, !dbg !2809
  %87 = load i32, ptr %4, align 4, !dbg !2811
  %88 = xor i32 %87, 1024, !dbg !2812
  br label %89, !dbg !2813

89:                                               ; preds = %53, %86, %76, %8
  %90 = phi i32 [ %18, %8 ], [ %79, %76 ], [ %88, %86 ], [ %60, %53 ]
  %91 = phi i32 [ 1, %8 ], [ 1, %76 ], [ 1, %86 ], [ 0, %53 ]
  store i32 %90, ptr %4, align 4, !dbg !2814
  br label %92, !dbg !2815

92:                                               ; preds = %89, %70, %81, %80, %44, %48
  %93 = phi i32 [ 0, %44 ], [ 0, %80 ], [ 0, %48 ], [ 1, %81 ], [ 1, %70 ], [ %91, %89 ], !dbg !2714
  ret i32 %93, !dbg !2815
}

; Function Attrs: noimplicitfloat
declare !dbg !2816 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2817 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2820 dso_local void @MsgWin_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2821 dso_local void @IconWin_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2822 dso_local void @ShenScene_SetState(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Shen_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2823 {
  %2 = alloca [24 x i8], align 16, !DIAssignID !2843
    #dbg_value(ptr %0, !2825, !DIExpression(), !2844)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !2845
  %4 = load i32, ptr %3, align 4, !dbg !2845
  %5 = and i32 %4, 2, !dbg !2847
  %6 = icmp eq i32 %5, 0, !dbg !2848
  br i1 %6, label %7, label %414, !dbg !2849

7:                                                ; preds = %1
  %8 = tail call i32 @ShenScene_GetState() #11, !dbg !2850
    #dbg_value(i32 %8, !2826, !DIExpression(), !2844)
  %9 = icmp eq i32 %8, 1, !dbg !2851
  br i1 %9, label %10, label %414, !dbg !2853

10:                                               ; preds = %7
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2854
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !2856
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2856
  %14 = and i32 %13, 256, !dbg !2857
  %15 = icmp eq i32 %14, 0, !dbg !2858
  br i1 %15, label %16, label %414, !dbg !2859

16:                                               ; preds = %10
  %17 = tail call i32 @GetWin_IsAnimating() #11, !dbg !2860
  %18 = icmp eq i32 %17, 0, !dbg !2862
  br i1 %18, label %19, label %414, !dbg !2863

19:                                               ; preds = %16
    #dbg_value(ptr %0, !2864, !DIExpression(), !2867)
  %20 = load i32, ptr @spaceVoiceClock, align 4, !dbg !2869
  %21 = add i32 %20, 1, !dbg !2870
  store i32 %21, ptr @spaceVoiceClock, align 4, !dbg !2871
    #dbg_value(ptr %0, !893, !DIExpression(), !2872)
  %22 = load i32, ptr @wishDragon, align 4, !dbg !2875
  %23 = icmp eq i32 %22, 3, !dbg !2876
  br i1 %23, label %24, label %61, !dbg !2877

24:                                               ; preds = %19
  %25 = load i32, ptr @spaceVoice, align 4, !dbg !2878
  %26 = icmp eq i32 %25, 0, !dbg !2880
  br i1 %26, label %31, label %27, !dbg !2881

27:                                               ; preds = %24
  %28 = tail call i32 @Voice_GetStat(i32 noundef 0) #11, !dbg !2882
  %29 = icmp eq i32 %28, 5, !dbg !2883
  br i1 %29, label %30, label %31, !dbg !2884

30:                                               ; preds = %27
  store i32 0, ptr @spaceVoice, align 4, !dbg !2885
  br label %31, !dbg !2886

31:                                               ; preds = %30, %27, %24
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 868, !dbg !2887
  %33 = load i32, ptr %32, align 4, !dbg !2887
  %34 = icmp eq i32 %33, 0, !dbg !2889
  br i1 %34, label %35, label %45, !dbg !2890

35:                                               ; preds = %31
  %36 = load i32, ptr %3, align 4, !dbg !2891
  %37 = and i32 %36, 512, !dbg !2892
  %38 = icmp eq i32 %37, 0, !dbg !2893
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4
  %40 = icmp ne i32 %39, 0
  %41 = select i1 %38, i1 true, i1 %40, !dbg !2894
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16
  %43 = icmp ne i32 %42, 0
  %44 = select i1 %41, i1 true, i1 %43, !dbg !2894
  br i1 %44, label %45, label %46, !dbg !2894

45:                                               ; preds = %35, %31
  store i32 0, ptr @spaceIdleFrames, align 4, !dbg !2895
  br label %61, !dbg !2897

46:                                               ; preds = %35
  %47 = load i1, ptr @spacePrompted, align 4, !dbg !2898
  %48 = load i32, ptr @spaceVoice, align 4
  %49 = icmp ne i32 %48, 0
  %50 = select i1 %47, i1 true, i1 %49, !dbg !2900
  br i1 %50, label %61, label %51, !dbg !2900

51:                                               ; preds = %46
  %52 = load i32, ptr @spaceIdleFrames, align 4, !dbg !2901
  %53 = add nsw i32 %52, 1, !dbg !2902
  store i32 %53, ptr @spaceIdleFrames, align 4, !dbg !2903
  %54 = icmp sgt i32 %52, 898, !dbg !2904
  br i1 %54, label %55, label %61, !dbg !2905

55:                                               ; preds = %51
  store i1 true, ptr @spacePrompted, align 4, !dbg !2906
  %56 = load i32, ptr @spaceVoiceClock, align 4, !dbg !2908
  %57 = and i32 %56, 1, !dbg !2909
  %58 = icmp eq i32 %57, 0, !dbg !2908
  %59 = select i1 %58, i32 7, i32 5, !dbg !2908
    #dbg_assign(i1 poison, !1453, !DIExpression(), !2843, ptr %2, !DIExpression(), !2910)
    #dbg_value(i32 %59, !1456, !DIExpression(), !2910)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2912
  %60 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.104, i32 noundef %59) #11, !dbg !2913
  call void @Adx_PlayFilePaused(i32 noundef 4, ptr noundef nonnull %2, i32 noundef 128, i32 noundef 0) #11, !dbg !2914
  call void @Adx_Resume(i32 noundef 4) #11, !dbg !2915
  store i32 %59, ptr @spaceVoice, align 4, !dbg !2916
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2917
  br label %61, !dbg !2918

61:                                               ; preds = %19, %45, %46, %51, %55
  %62 = call i32 @Shen_UpdateTalk(ptr noundef nonnull %0) #12, !dbg !2919
  %63 = icmp eq i32 %62, 0, !dbg !2921
  br i1 %63, label %64, label %414, !dbg !2922

64:                                               ; preds = %61
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2923
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2925
  %67 = load i32, ptr %66, align 4, !dbg !2925
  %68 = and i32 %67, 2, !dbg !2926
  %69 = icmp eq i32 %68, 0, !dbg !2927
  br i1 %69, label %414, label %70, !dbg !2928

70:                                               ; preds = %64
  %71 = load i32, ptr @wishDragon, align 4, !dbg !2929
  %72 = icmp sgt i32 %71, -1, !dbg !2931
  br i1 %72, label %73, label %78, !dbg !2932

73:                                               ; preds = %70
  %74 = load i32, ptr %3, align 4, !dbg !2933
  %75 = and i32 %74, 512, !dbg !2936
  %76 = icmp eq i32 %75, 0, !dbg !2937
  br i1 %76, label %414, label %77, !dbg !2938

77:                                               ; preds = %73
  call fastcc void @Wish_Input(ptr noundef nonnull %0) #12, !dbg !2939
  br label %414, !dbg !2939

78:                                               ; preds = %70
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 868, !dbg !2940
  %80 = load i32, ptr %79, align 4, !dbg !2941
  switch i32 %80, label %414 [
    i32 0, label %81
    i32 1, label %211
    i32 2, label %320
  ], !dbg !2942

81:                                               ; preds = %78
  %82 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2943
  %83 = and i32 %82, 8, !dbg !2944
  %84 = icmp eq i32 %83, 0, !dbg !2945
  br i1 %84, label %86, label %85, !dbg !2946

85:                                               ; preds = %81
  call void @Shen_MoveCursor(ptr noundef nonnull %0, i32 noundef 0) #12, !dbg !2947
  br label %414, !dbg !2949

86:                                               ; preds = %81
  %87 = and i32 %82, 4, !dbg !2950
  %88 = icmp eq i32 %87, 0, !dbg !2951
  br i1 %88, label %90, label %89, !dbg !2952

89:                                               ; preds = %86
  call void @Shen_MoveCursor(ptr noundef nonnull %0, i32 noundef 1) #12, !dbg !2953
  br label %414, !dbg !2955

90:                                               ; preds = %86
  %91 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2956
  %92 = and i32 %91, 512, !dbg !2957
  %93 = icmp eq i32 %92, 0, !dbg !2958
  br i1 %93, label %414, label %94, !dbg !2959

94:                                               ; preds = %90
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !2960
  %96 = load ptr addrspace(271), ptr %95, align 4, !dbg !2960
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2961
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !2962
  %99 = load i32, ptr %98, align 4, !dbg !2962
    #dbg_value(ptr %97, !1069, !DIExpression(), !2963)
    #dbg_value(i32 %99, !1070, !DIExpression(), !2963)
    #dbg_value(i32 %99, !1071, !DIExpression(), !2963)
    #dbg_value(i32 0, !1072, !DIExpression(), !2963)
  %100 = icmp eq i32 %99, 0, !dbg !2965
  br i1 %100, label %101, label %104, !dbg !2966

101:                                              ; preds = %94
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 8, !dbg !2967
  %103 = load i32, ptr %102, align 4, !dbg !2968
    #dbg_value(i32 %103, !2828, !DIExpression(), !2969)
    #dbg_value(ptr %97, !1069, !DIExpression(), !2970)
    #dbg_value(i32 %99, !1070, !DIExpression(), !2970)
    #dbg_value(i32 %99, !1071, !DIExpression(), !2970)
    #dbg_value(i32 0, !1072, !DIExpression(), !2970)
  br label %204, !dbg !2972

104:                                              ; preds = %94
  %105 = icmp slt i32 %99, 0, !dbg !2973
  %106 = call i32 @llvm.abs.i32(i32 %99, i1 true), !dbg !2974
    #dbg_value(i32 %106, !1070, !DIExpression(), !2963)
  %107 = select i1 %105, i64 12, i64 16
    #dbg_value(i32 0, !1072, !DIExpression(), !2963)
    #dbg_value(ptr %97, !1069, !DIExpression(), !2963)
  %108 = and i32 %106, 7, !dbg !2975
  %109 = icmp samesign ult i32 %106, 8, !dbg !2975
  br i1 %109, label %143, label %110, !dbg !2975

110:                                              ; preds = %104
  %111 = and i32 %106, 2147483640, !dbg !2976
  br label %112, !dbg !2976

112:                                              ; preds = %112, %110
  %113 = phi ptr [ %97, %110 ], [ %138, %112 ]
  %114 = phi i32 [ 0, %110 ], [ %139, %112 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !2963)
    #dbg_value(ptr %113, !1069, !DIExpression(), !2963)
  %115 = getelementptr inbounds nuw i8, ptr %113, i64 %107, !dbg !2977
  %116 = load ptr addrspace(271), ptr %115, align 4, !dbg !2978
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !2978
    #dbg_value(ptr %117, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2963)
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 %107, !dbg !2979
  %119 = load ptr addrspace(271), ptr %118, align 4, !dbg !2978
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !2978
    #dbg_value(ptr %120, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2963)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 %107, !dbg !2980
  %122 = load ptr addrspace(271), ptr %121, align 4, !dbg !2978
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !2978
    #dbg_value(ptr %123, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2963)
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 %107, !dbg !2981
  %125 = load ptr addrspace(271), ptr %124, align 4, !dbg !2978
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !2978
    #dbg_value(ptr %126, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2963)
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 %107, !dbg !2982
  %128 = load ptr addrspace(271), ptr %127, align 4, !dbg !2978
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !2978
    #dbg_value(ptr %129, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !2963)
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 %107, !dbg !2983
  %131 = load ptr addrspace(271), ptr %130, align 4, !dbg !2978
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !2978
    #dbg_value(ptr %132, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !2963)
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 %107, !dbg !2984
  %134 = load ptr addrspace(271), ptr %133, align 4, !dbg !2978
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !2978
    #dbg_value(ptr %135, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !2963)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 %107, !dbg !2985
  %137 = load ptr addrspace(271), ptr %136, align 4, !dbg !2978
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !2978
    #dbg_value(ptr %138, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2963)
  %139 = add i32 %114, 8, !dbg !2986
  %140 = icmp eq i32 %139, %111, !dbg !2986
  br i1 %140, label %141, label %112, !dbg !2986, !llvm.loop !2987

141:                                              ; preds = %112
  %142 = icmp eq i32 %108, 0, !dbg !2975
  br i1 %142, label %154, label %143, !dbg !2975

143:                                              ; preds = %141, %104
  %144 = phi ptr [ %97, %104 ], [ %138, %141 ]
  %145 = icmp ne i32 %108, 0, !dbg !2989
  call void @llvm.assume(i1 %145), !dbg !2989
  br label %146, !dbg !2989

146:                                              ; preds = %146, %143
  %147 = phi ptr [ %144, %143 ], [ %151, %146 ]
  %148 = phi i32 [ 0, %143 ], [ %152, %146 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !2963)
    #dbg_value(ptr %147, !1069, !DIExpression(), !2963)
  %149 = getelementptr inbounds nuw i8, ptr %147, i64 %107, !dbg !2990
  %150 = load ptr addrspace(271), ptr %149, align 4, !dbg !2978
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !2978
    #dbg_value(ptr %151, !1069, !DIExpression(), !2963)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2963)
  %152 = add i32 %148, 1, !dbg !2991
  %153 = icmp eq i32 %152, %108, !dbg !2991
  br i1 %153, label %154, label %146, !dbg !2991, !llvm.loop !2992

154:                                              ; preds = %146, %141
  %155 = phi ptr [ %138, %141 ], [ %151, %146 ], !dbg !2978
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 8, !dbg !2967
  %157 = load i32, ptr %156, align 4, !dbg !2993
    #dbg_value(i32 %157, !2828, !DIExpression(), !2969)
    #dbg_value(ptr %97, !1069, !DIExpression(), !2970)
    #dbg_value(i32 %99, !1071, !DIExpression(), !2970)
    #dbg_value(i32 0, !1072, !DIExpression(), !2970)
    #dbg_value(i32 %106, !1070, !DIExpression(), !2970)
  %158 = and i32 %106, 7, !dbg !2994
  %159 = icmp samesign ult i32 %106, 8, !dbg !2994
  br i1 %159, label %193, label %160, !dbg !2994

160:                                              ; preds = %154
  %161 = and i32 %106, 2147483640, !dbg !2995
  br label %162, !dbg !2995

162:                                              ; preds = %162, %160
  %163 = phi ptr [ %97, %160 ], [ %188, %162 ]
  %164 = phi i32 [ 0, %160 ], [ %189, %162 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !2970)
    #dbg_value(ptr %163, !1069, !DIExpression(), !2970)
  %165 = getelementptr inbounds nuw i8, ptr %163, i64 %107, !dbg !2996
  %166 = load ptr addrspace(271), ptr %165, align 4, !dbg !2997
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !2997
    #dbg_value(ptr %167, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2970)
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 %107, !dbg !2998
  %169 = load ptr addrspace(271), ptr %168, align 4, !dbg !2997
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !2997
    #dbg_value(ptr %170, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2970)
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 %107, !dbg !2999
  %172 = load ptr addrspace(271), ptr %171, align 4, !dbg !2997
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !2997
    #dbg_value(ptr %173, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2970)
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 %107, !dbg !3000
  %175 = load ptr addrspace(271), ptr %174, align 4, !dbg !2997
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !2997
    #dbg_value(ptr %176, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2970)
  %177 = getelementptr inbounds nuw i8, ptr %176, i64 %107, !dbg !3001
  %178 = load ptr addrspace(271), ptr %177, align 4, !dbg !2997
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !2997
    #dbg_value(ptr %179, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !2970)
  %180 = getelementptr inbounds nuw i8, ptr %179, i64 %107, !dbg !3002
  %181 = load ptr addrspace(271), ptr %180, align 4, !dbg !2997
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !2997
    #dbg_value(ptr %182, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !2970)
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 %107, !dbg !3003
  %184 = load ptr addrspace(271), ptr %183, align 4, !dbg !2997
  %185 = addrspacecast ptr addrspace(271) %184 to ptr, !dbg !2997
    #dbg_value(ptr %185, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !2970)
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 %107, !dbg !3004
  %187 = load ptr addrspace(271), ptr %186, align 4, !dbg !2997
  %188 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !2997
    #dbg_value(ptr %188, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2970)
  %189 = add i32 %164, 8, !dbg !3005
  %190 = icmp eq i32 %189, %161, !dbg !3005
  br i1 %190, label %191, label %162, !dbg !3005, !llvm.loop !3006

191:                                              ; preds = %162
  %192 = icmp eq i32 %158, 0, !dbg !2994
  br i1 %192, label %204, label %193, !dbg !2994

193:                                              ; preds = %191, %154
  %194 = phi ptr [ %97, %154 ], [ %188, %191 ]
  %195 = icmp ne i32 %158, 0, !dbg !3008
  call void @llvm.assume(i1 %195), !dbg !3008
  br label %196, !dbg !3008

196:                                              ; preds = %196, %193
  %197 = phi ptr [ %194, %193 ], [ %201, %196 ]
  %198 = phi i32 [ 0, %193 ], [ %202, %196 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !2970)
    #dbg_value(ptr %197, !1069, !DIExpression(), !2970)
  %199 = getelementptr inbounds nuw i8, ptr %197, i64 %107, !dbg !3009
  %200 = load ptr addrspace(271), ptr %199, align 4, !dbg !2997
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !2997
    #dbg_value(ptr %201, !1069, !DIExpression(), !2970)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2970)
  %202 = add i32 %198, 1, !dbg !3010
  %203 = icmp eq i32 %202, %158, !dbg !3010
  br i1 %203, label %204, label %196, !dbg !3010, !llvm.loop !3011

204:                                              ; preds = %191, %196, %101
  %205 = phi i32 [ %103, %101 ], [ %157, %196 ], [ %157, %191 ]
  %206 = phi ptr [ %97, %101 ], [ %188, %191 ], [ %201, %196 ]
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 4, !dbg !2970
  %208 = load i32, ptr %207, align 4, !dbg !3012
  %209 = add nsw i32 %208, -1, !dbg !3013
    #dbg_value(i32 %209, !2834, !DIExpression(), !2969)
  store i32 1, ptr %79, align 4, !dbg !3014
  call void @Shen_PlayPlateOk(ptr noundef nonnull %0) #12, !dbg !3015
  call void @ShenCfm_Open(i32 noundef %205, i32 noundef %209) #11, !dbg !3016
  %210 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #11, !dbg !3017
  br label %414, !dbg !3018

211:                                              ; preds = %78
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 872, !dbg !3019
  %213 = call i32 @ShenCfm_Update(ptr noundef nonnull %212) #11, !dbg !3020
  %214 = icmp eq i32 %213, 0, !dbg !3021
  br i1 %214, label %414, label %215, !dbg !3022

215:                                              ; preds = %211
  %216 = load i32, ptr %212, align 4, !dbg !3023
  switch i32 %216, label %414 [
    i32 0, label %217
    i32 1, label %319
  ], !dbg !3024

217:                                              ; preds = %215
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !3025
  %219 = load i32, ptr %218, align 4, !dbg !3026
  %220 = add nsw i32 %219, 1, !dbg !3027
  store i32 %220, ptr %218, align 4, !dbg !3028
  store i32 2, ptr %79, align 4, !dbg !3029
  %221 = load i32, ptr %3, align 4, !dbg !3030
  %222 = or i32 %221, 64, !dbg !3031
  store i32 %222, ptr %3, align 4, !dbg !3032
  call void @ShenCfm_Close() #11, !dbg !3033
  call void @Shen_SetupGetWin(ptr noundef nonnull %0) #12, !dbg !3034
  call void @GetWin_Open() #11, !dbg !3035
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !3036
  %224 = load ptr addrspace(271), ptr %223, align 4, !dbg !3036
  %225 = addrspacecast ptr addrspace(271) %224 to ptr, !dbg !3037
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !3038
  %227 = load i32, ptr %226, align 4, !dbg !3038
    #dbg_value(ptr %225, !1069, !DIExpression(), !3039)
    #dbg_value(i32 %227, !1070, !DIExpression(), !3039)
    #dbg_value(i32 %227, !1071, !DIExpression(), !3039)
    #dbg_value(i32 0, !1072, !DIExpression(), !3039)
  %228 = icmp eq i32 %227, 0, !dbg !3041
  br i1 %228, label %279, label %229, !dbg !3042

229:                                              ; preds = %217
  %230 = icmp slt i32 %227, 0, !dbg !3043
  %231 = call i32 @llvm.abs.i32(i32 %227, i1 true), !dbg !3044
    #dbg_value(i32 %231, !1070, !DIExpression(), !3039)
  %232 = select i1 %230, i64 12, i64 16
    #dbg_value(i32 0, !1072, !DIExpression(), !3039)
    #dbg_value(ptr %225, !1069, !DIExpression(), !3039)
  %233 = and i32 %231, 7, !dbg !3045
  %234 = icmp samesign ult i32 %231, 8, !dbg !3045
  br i1 %234, label %268, label %235, !dbg !3045

235:                                              ; preds = %229
  %236 = and i32 %231, 2147483640, !dbg !3046
  br label %237, !dbg !3046

237:                                              ; preds = %237, %235
  %238 = phi ptr [ %225, %235 ], [ %263, %237 ]
  %239 = phi i32 [ 0, %235 ], [ %264, %237 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !3039)
    #dbg_value(ptr %238, !1069, !DIExpression(), !3039)
  %240 = getelementptr inbounds nuw i8, ptr %238, i64 %232, !dbg !3047
  %241 = load ptr addrspace(271), ptr %240, align 4, !dbg !3048
  %242 = addrspacecast ptr addrspace(271) %241 to ptr, !dbg !3048
    #dbg_value(ptr %242, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3039)
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 %232, !dbg !3049
  %244 = load ptr addrspace(271), ptr %243, align 4, !dbg !3048
  %245 = addrspacecast ptr addrspace(271) %244 to ptr, !dbg !3048
    #dbg_value(ptr %245, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3039)
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 %232, !dbg !3050
  %247 = load ptr addrspace(271), ptr %246, align 4, !dbg !3048
  %248 = addrspacecast ptr addrspace(271) %247 to ptr, !dbg !3048
    #dbg_value(ptr %248, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !3039)
  %249 = getelementptr inbounds nuw i8, ptr %248, i64 %232, !dbg !3051
  %250 = load ptr addrspace(271), ptr %249, align 4, !dbg !3048
  %251 = addrspacecast ptr addrspace(271) %250 to ptr, !dbg !3048
    #dbg_value(ptr %251, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !3039)
  %252 = getelementptr inbounds nuw i8, ptr %251, i64 %232, !dbg !3052
  %253 = load ptr addrspace(271), ptr %252, align 4, !dbg !3048
  %254 = addrspacecast ptr addrspace(271) %253 to ptr, !dbg !3048
    #dbg_value(ptr %254, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !3039)
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 %232, !dbg !3053
  %256 = load ptr addrspace(271), ptr %255, align 4, !dbg !3048
  %257 = addrspacecast ptr addrspace(271) %256 to ptr, !dbg !3048
    #dbg_value(ptr %257, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !3039)
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 %232, !dbg !3054
  %259 = load ptr addrspace(271), ptr %258, align 4, !dbg !3048
  %260 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !3048
    #dbg_value(ptr %260, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !3039)
  %261 = getelementptr inbounds nuw i8, ptr %260, i64 %232, !dbg !3055
  %262 = load ptr addrspace(271), ptr %261, align 4, !dbg !3048
  %263 = addrspacecast ptr addrspace(271) %262 to ptr, !dbg !3048
    #dbg_value(ptr %263, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3039)
  %264 = add i32 %239, 8, !dbg !3056
  %265 = icmp eq i32 %264, %236, !dbg !3056
  br i1 %265, label %266, label %237, !dbg !3056, !llvm.loop !3057

266:                                              ; preds = %237
  %267 = icmp eq i32 %233, 0, !dbg !3045
  br i1 %267, label %279, label %268, !dbg !3045

268:                                              ; preds = %266, %229
  %269 = phi ptr [ %225, %229 ], [ %263, %266 ]
  %270 = icmp ne i32 %233, 0, !dbg !3059
  call void @llvm.assume(i1 %270), !dbg !3059
  br label %271, !dbg !3059

271:                                              ; preds = %271, %268
  %272 = phi ptr [ %269, %268 ], [ %276, %271 ]
  %273 = phi i32 [ 0, %268 ], [ %277, %271 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !3039)
    #dbg_value(ptr %272, !1069, !DIExpression(), !3039)
  %274 = getelementptr inbounds nuw i8, ptr %272, i64 %232, !dbg !3060
  %275 = load ptr addrspace(271), ptr %274, align 4, !dbg !3048
  %276 = addrspacecast ptr addrspace(271) %275 to ptr, !dbg !3048
    #dbg_value(ptr %276, !1069, !DIExpression(), !3039)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3039)
  %277 = add i32 %273, 1, !dbg !3061
  %278 = icmp eq i32 %277, %233, !dbg !3061
  br i1 %278, label %279, label %271, !dbg !3061, !llvm.loop !3062

279:                                              ; preds = %266, %271, %217
  %280 = phi ptr [ %225, %217 ], [ %263, %266 ], [ %276, %271 ]
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 4, !dbg !3039
  %282 = addrspacecast ptr %281 to ptr addrspace(271), !dbg !3063
    #dbg_value(ptr addrspace(271) %282, !2827, !DIExpression(), !2844)
  %283 = call i32 @Rand_Range(i32 noundef 2) #11, !dbg !3064
    #dbg_value(i32 %283, !2835, !DIExpression(), !3065)
  %284 = icmp eq i32 %283, 0, !dbg !3066
  %285 = select i1 %284, i32 2, i32 %283, !dbg !3068
    #dbg_value(i32 %285, !2835, !DIExpression(), !3065)
  %286 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !3069
  %287 = load i32, ptr %286, align 4, !dbg !3069
  %288 = icmp eq i32 %287, 1, !dbg !3070
  %289 = select i1 %288, i32 11, i32 3, !dbg !3071
  %290 = add nsw i32 %289, %285, !dbg !3071
  call void @Shen_Say(ptr noundef nonnull %0, i32 noundef %290) #12, !dbg !3072
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !3073
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !3074
  switch i32 %292, label %414 [
    i32 0, label %293
    i32 1, label %296
    i32 2, label %305
    i32 3, label %317
  ], !dbg !3075

293:                                              ; preds = %279
  %294 = load i32, ptr addrspace(271) %282, align 4, !dbg !3076
  %295 = add nsw i32 %294, -1, !dbg !3078
  call void @Save_AddItem(i32 noundef %295) #11, !dbg !3079
  br label %414, !dbg !3080

296:                                              ; preds = %279
  %297 = load i32, ptr addrspace(271) %282, align 4, !dbg !3081
  %298 = add nsw i32 %297, -1, !dbg !3082
  %299 = zext nneg i32 %298 to i64, !dbg !3083
  %300 = shl nuw i64 1, %299, !dbg !3083
  %301 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3084
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 3112, !dbg !3085
  %303 = load i64, ptr addrspace(271) %302, align 8, !dbg !3086
  %304 = or i64 %300, %303, !dbg !3087
  store i64 %304, ptr addrspace(271) %302, align 8, !dbg !3088
  br label %414, !dbg !3089

305:                                              ; preds = %279
  %306 = load i32, ptr addrspace(271) %282, align 4, !dbg !3090
  %307 = add nsw i32 %306, -1, !dbg !3091
  %308 = srem i32 %307, 64, !dbg !3092
  %309 = zext nneg i32 %308 to i64, !dbg !3093
  %310 = shl nuw i64 1, %309, !dbg !3093
  %311 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3094
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 3088, !dbg !3095
  %313 = sdiv i32 %307, 64, !dbg !3096
  %314 = getelementptr inbounds i64, ptr addrspace(271) %312, i32 %313, !dbg !3097
  %315 = load i64, ptr addrspace(271) %314, align 8, !dbg !3098
  %316 = or i64 %310, %315, !dbg !3099
  store i64 %316, ptr addrspace(271) %314, align 8, !dbg !3100
  br label %414, !dbg !3101

317:                                              ; preds = %279
  %318 = load i32, ptr addrspace(271) %282, align 4, !dbg !3102
  call void @Save_AddMoney(i32 noundef %318) #11, !dbg !3103
  br label %414, !dbg !3104

319:                                              ; preds = %215
  store i32 0, ptr %79, align 4, !dbg !3105
  call void @ShenCfm_Close() #11, !dbg !3106
  br label %414, !dbg !3107

320:                                              ; preds = %78
  %321 = load i64, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 392) to ptr addrspace(271)), align 8, !dbg !3108
  %322 = and i64 %321, 6597069766656, !dbg !3109
  %323 = icmp eq i64 %322, 0, !dbg !3110
  br i1 %323, label %414, label %324, !dbg !3111

324:                                              ; preds = %320
  %325 = getelementptr inbounds nuw i8, ptr %0, i64 908, !dbg !3112
  %326 = load ptr addrspace(271), ptr %325, align 4, !dbg !3112
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !3113
  %328 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !3114
  %329 = load i32, ptr %328, align 4, !dbg !3114
    #dbg_value(ptr %327, !1069, !DIExpression(), !3115)
    #dbg_value(i32 %329, !1070, !DIExpression(), !3115)
    #dbg_value(i32 %329, !1071, !DIExpression(), !3115)
    #dbg_value(i32 0, !1072, !DIExpression(), !3115)
  %330 = icmp eq i32 %329, 0, !dbg !3117
  br i1 %330, label %381, label %331, !dbg !3118

331:                                              ; preds = %324
  %332 = icmp slt i32 %329, 0, !dbg !3119
  %333 = call i32 @llvm.abs.i32(i32 %329, i1 true), !dbg !3120
    #dbg_value(i32 %333, !1070, !DIExpression(), !3115)
  %334 = select i1 %332, i64 12, i64 16
    #dbg_value(i32 0, !1072, !DIExpression(), !3115)
    #dbg_value(ptr %327, !1069, !DIExpression(), !3115)
  %335 = and i32 %333, 7, !dbg !3121
  %336 = icmp samesign ult i32 %333, 8, !dbg !3121
  br i1 %336, label %370, label %337, !dbg !3121

337:                                              ; preds = %331
  %338 = and i32 %333, 2147483640, !dbg !3122
  br label %339, !dbg !3122

339:                                              ; preds = %339, %337
  %340 = phi ptr [ %327, %337 ], [ %365, %339 ]
  %341 = phi i32 [ 0, %337 ], [ %366, %339 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !3115)
    #dbg_value(ptr %340, !1069, !DIExpression(), !3115)
  %342 = getelementptr inbounds nuw i8, ptr %340, i64 %334, !dbg !3123
  %343 = load ptr addrspace(271), ptr %342, align 4, !dbg !3124
  %344 = addrspacecast ptr addrspace(271) %343 to ptr, !dbg !3124
    #dbg_value(ptr %344, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3115)
  %345 = getelementptr inbounds nuw i8, ptr %344, i64 %334, !dbg !3125
  %346 = load ptr addrspace(271), ptr %345, align 4, !dbg !3124
  %347 = addrspacecast ptr addrspace(271) %346 to ptr, !dbg !3124
    #dbg_value(ptr %347, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3115)
  %348 = getelementptr inbounds nuw i8, ptr %347, i64 %334, !dbg !3126
  %349 = load ptr addrspace(271), ptr %348, align 4, !dbg !3124
  %350 = addrspacecast ptr addrspace(271) %349 to ptr, !dbg !3124
    #dbg_value(ptr %350, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !3115)
  %351 = getelementptr inbounds nuw i8, ptr %350, i64 %334, !dbg !3127
  %352 = load ptr addrspace(271), ptr %351, align 4, !dbg !3124
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !3124
    #dbg_value(ptr %353, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !3115)
  %354 = getelementptr inbounds nuw i8, ptr %353, i64 %334, !dbg !3128
  %355 = load ptr addrspace(271), ptr %354, align 4, !dbg !3124
  %356 = addrspacecast ptr addrspace(271) %355 to ptr, !dbg !3124
    #dbg_value(ptr %356, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !3115)
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 %334, !dbg !3129
  %358 = load ptr addrspace(271), ptr %357, align 4, !dbg !3124
  %359 = addrspacecast ptr addrspace(271) %358 to ptr, !dbg !3124
    #dbg_value(ptr %359, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !3115)
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 %334, !dbg !3130
  %361 = load ptr addrspace(271), ptr %360, align 4, !dbg !3124
  %362 = addrspacecast ptr addrspace(271) %361 to ptr, !dbg !3124
    #dbg_value(ptr %362, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !3115)
  %363 = getelementptr inbounds nuw i8, ptr %362, i64 %334, !dbg !3131
  %364 = load ptr addrspace(271), ptr %363, align 4, !dbg !3124
  %365 = addrspacecast ptr addrspace(271) %364 to ptr, !dbg !3124
    #dbg_value(ptr %365, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3115)
  %366 = add i32 %341, 8, !dbg !3132
  %367 = icmp eq i32 %366, %338, !dbg !3132
  br i1 %367, label %368, label %339, !dbg !3132, !llvm.loop !3133

368:                                              ; preds = %339
  %369 = icmp eq i32 %335, 0, !dbg !3121
  br i1 %369, label %381, label %370, !dbg !3121

370:                                              ; preds = %368, %331
  %371 = phi ptr [ %327, %331 ], [ %365, %368 ]
  %372 = icmp ne i32 %335, 0, !dbg !3135
  call void @llvm.assume(i1 %372), !dbg !3135
  br label %373, !dbg !3135

373:                                              ; preds = %373, %370
  %374 = phi ptr [ %371, %370 ], [ %378, %373 ]
  %375 = phi i32 [ 0, %370 ], [ %379, %373 ]
    #dbg_value(i32 poison, !1072, !DIExpression(), !3115)
    #dbg_value(ptr %374, !1069, !DIExpression(), !3115)
  %376 = getelementptr inbounds nuw i8, ptr %374, i64 %334, !dbg !3136
  %377 = load ptr addrspace(271), ptr %376, align 4, !dbg !3124
  %378 = addrspacecast ptr addrspace(271) %377 to ptr, !dbg !3124
    #dbg_value(ptr %378, !1069, !DIExpression(), !3115)
    #dbg_value(i32 poison, !1072, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3115)
  %379 = add i32 %375, 1, !dbg !3137
  %380 = icmp eq i32 %379, %335, !dbg !3137
  br i1 %380, label %381, label %373, !dbg !3137, !llvm.loop !3138

381:                                              ; preds = %368, %373, %324
  %382 = phi ptr [ %327, %324 ], [ %365, %368 ], [ %378, %373 ]
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 4, !dbg !3115
  %384 = addrspacecast ptr %383 to ptr addrspace(271), !dbg !3139
    #dbg_value(ptr addrspace(271) %384, !2840, !DIExpression(), !3140)
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 4, !dbg !3141
  %386 = load i32, ptr addrspace(271) %385, align 4, !dbg !3141
  %387 = icmp eq i32 %386, 2, !dbg !3143
  br i1 %387, label %388, label %400, !dbg !3144

388:                                              ; preds = %381
  %389 = load i32, ptr addrspace(271) %384, align 4, !dbg !3145
  %390 = icmp eq i32 %389, 160, !dbg !3146
  br i1 %390, label %391, label %400, !dbg !3147

391:                                              ; preds = %388
    #dbg_value(i32 2, !828, !DIExpression(), !3148)
    #dbg_value(i32 160, !833, !DIExpression(), !3148)
  %392 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3150
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 3104, !dbg !3151
  %394 = load i64, ptr addrspace(271) %393, align 8, !dbg !3151
  %395 = and i64 %394, 4294967296, !dbg !3152
  %396 = icmp eq i64 %395, 0, !dbg !3152
  br i1 %396, label %397, label %400, !dbg !3153

397:                                              ; preds = %391
  %398 = or disjoint i64 %394, 4294967296, !dbg !3154
  store i64 %398, ptr addrspace(271) %393, align 8, !dbg !3156
  %399 = load i32, ptr addrspace(271) %384, align 4, !dbg !3157
  call void @GetWin_Setup(i32 noundef 0, i32 noundef %399) #11, !dbg !3158
  call void @GetWin_Next() #11, !dbg !3159
  br label %412, !dbg !3160

400:                                              ; preds = %391, %388, %381
  call void @GetWin_Close() #11, !dbg !3161
  %401 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !3163
  %402 = load i32, ptr %401, align 4, !dbg !3163
  %403 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !3165
  %404 = load i32, ptr %403, align 4, !dbg !3165
  %405 = icmp eq i32 %402, %404, !dbg !3166
  br i1 %405, label %406, label %411, !dbg !3167

406:                                              ; preds = %400
  %407 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !3168
  %408 = load i32, ptr %407, align 4, !dbg !3168
  %409 = icmp eq i32 %408, 1, !dbg !3170
  %410 = select i1 %409, i32 15, i32 7, !dbg !3171
  call void @Shen_Say(ptr noundef nonnull %0, i32 noundef %410) #12, !dbg !3172
  call void @Flash_GotoLabel(ptr noundef nonnull %65, ptr noundef nonnull @.str.23, i32 noundef 1) #11, !dbg !3173
  store i32 3, ptr %79, align 4, !dbg !3174
  br label %412, !dbg !3175

411:                                              ; preds = %400
  store i32 0, ptr %79, align 4, !dbg !3176
  br label %412

412:                                              ; preds = %406, %411, %397
  %413 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #11, !dbg !3178
  br label %414, !dbg !3179

414:                                              ; preds = %78, %89, %204, %90, %85, %319, %215, %211, %412, %320, %279, %317, %305, %296, %293, %73, %77, %64, %61, %16, %10, %7, %1
  ret void, !dbg !3180
}

; Function Attrs: noimplicitfloat
declare !dbg !3181 dso_local i32 @GetWin_IsAnimating() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Wish_Input(ptr noundef %0) unnamed_addr #0 !dbg !3182 {
    #dbg_value(ptr %0, !3184, !DIExpression(), !3190)
  %2 = load i32, ptr @wishDragon, align 4, !dbg !3191
  %3 = sext i32 %2 to i64, !dbg !3192
  %4 = getelementptr i32, ptr @starts, i64 %3, !dbg !3192
  %5 = getelementptr i8, ptr %4, i64 4, !dbg !3192
  %6 = load i32, ptr %5, align 4, !dbg !3192
  %7 = load i32, ptr %4, align 4, !dbg !3193
  %8 = sub nsw i32 %6, %7, !dbg !3194
    #dbg_value(i32 %8, !3185, !DIExpression(), !3190)
  %9 = load i32, ptr @choice, align 4, !dbg !3195
  %10 = add nsw i32 %9, %7, !dbg !3196
  %11 = sext i32 %10 to i64, !dbg !3197
  %12 = getelementptr inbounds %struct.WishEntry, ptr @wishes, i64 %11, !dbg !3198
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3199
    #dbg_value(ptr addrspace(271) %13, !3186, !DIExpression(), !3190)
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !3200
    #dbg_value(i32 %14, !3188, !DIExpression(), !3190)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3201
    #dbg_value(i32 %15, !3189, !DIExpression(), !3190)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 868, !dbg !3202
  %17 = load i32, ptr %16, align 4, !dbg !3203
  switch i32 %17, label %89 [
    i32 0, label %18
    i32 1, label %35
    i32 2, label %66
  ], !dbg !3204

18:                                               ; preds = %1
  %19 = and i32 %14, 12, !dbg !3205
  %20 = icmp eq i32 %19, 0, !dbg !3208
  br i1 %20, label %28, label %21, !dbg !3209

21:                                               ; preds = %18
  %22 = and i32 %14, 8, !dbg !3210
  %23 = icmp eq i32 %22, 0, !dbg !3212
  %24 = add nsw i32 %8, -1, !dbg !3213
  %25 = select i1 %23, i32 1, i32 %24, !dbg !3213
  %26 = add nsw i32 %25, %9, !dbg !3214
  %27 = srem i32 %26, %8, !dbg !3215
  store i32 %27, ptr @choice, align 4, !dbg !3216
  br label %86, !dbg !3217

28:                                               ; preds = %18
  %29 = and i32 %15, 512, !dbg !3218
  %30 = icmp eq i32 %29, 0, !dbg !3220
  br i1 %30, label %89, label %31, !dbg !3221

31:                                               ; preds = %28
  %32 = tail call fastcc i32 @Wish_Owned(ptr noundef nonnull %12) #12, !dbg !3222
  %33 = icmp eq i32 %32, 0, !dbg !3225
  br i1 %33, label %34, label %86, !dbg !3226

34:                                               ; preds = %31
  store i32 0, ptr @confirmYes, align 4, !dbg !3227
  store i32 1, ptr %16, align 4, !dbg !3228
  br label %86, !dbg !3229

35:                                               ; preds = %1
  %36 = and i32 %14, 15, !dbg !3230
  %37 = icmp eq i32 %36, 0, !dbg !3232
  br i1 %37, label %42, label %38, !dbg !3233

38:                                               ; preds = %35
  %39 = load i32, ptr @confirmYes, align 4, !dbg !3234
  %40 = icmp eq i32 %39, 0, !dbg !3236
  %41 = zext i1 %40 to i32, !dbg !3237
  store i32 %41, ptr @confirmYes, align 4, !dbg !3238
  br label %86, !dbg !3239

42:                                               ; preds = %35
  %43 = and i32 %15, 1024, !dbg !3240
  %44 = icmp eq i32 %43, 0, !dbg !3242
  br i1 %44, label %45, label %51, !dbg !3243

45:                                               ; preds = %42
  %46 = and i32 %15, 512, !dbg !3244
  %47 = icmp eq i32 %46, 0, !dbg !3245
  %48 = load i32, ptr @confirmYes, align 4
  %49 = icmp ne i32 %48, 0
  %50 = select i1 %47, i1 true, i1 %49, !dbg !3246
  br i1 %50, label %52, label %51, !dbg !3246

51:                                               ; preds = %45, %42
  store i32 0, ptr %16, align 4, !dbg !3247
  br label %86, !dbg !3249

52:                                               ; preds = %45
  br i1 %47, label %89, label %53, !dbg !3250

53:                                               ; preds = %52
  tail call fastcc void @Wish_Grant(ptr noundef nonnull %12) #12, !dbg !3252
  %54 = ptrtoint ptr addrspace(271) %13 to i32, !dbg !3254
  %55 = zext i32 %54 to i64, !dbg !3254
  %56 = sub i64 %55, ptrtoint (ptr @wishes to i64), !dbg !3254
  %57 = sdiv exact i64 %56, 24, !dbg !3254
  %58 = trunc i64 %57 to i32, !dbg !3255
  tail call void @Port_AchievementWish(i32 noundef %58) #11, !dbg !3256
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !3257
  %60 = load i32, ptr %59, align 4, !dbg !3258
  %61 = add nsw i32 %60, 1, !dbg !3259
  store i32 %61, ptr %59, align 4, !dbg !3260
  store i32 2, ptr %16, align 4, !dbg !3261
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !3262
  %63 = load i32, ptr %62, align 4, !dbg !3262
  %64 = icmp eq i32 %63, 1, !dbg !3263
  %65 = select i1 %64, i32 12, i32 4, !dbg !3264
  tail call void @Shen_Say(ptr noundef nonnull %0, i32 noundef %65) #12, !dbg !3265
  br label %86, !dbg !3266

66:                                               ; preds = %1
  %67 = and i32 %15, 1536, !dbg !3267
  %68 = icmp eq i32 %67, 0, !dbg !3269
  br i1 %68, label %89, label %69, !dbg !3270

69:                                               ; preds = %66
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !3271
  %71 = load i32, ptr %70, align 4, !dbg !3271
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 884, !dbg !3274
  %73 = load i32, ptr %72, align 4, !dbg !3274
  %74 = icmp eq i32 %71, %73, !dbg !3275
  br i1 %74, label %75, label %84, !dbg !3276

75:                                               ; preds = %69
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 876, !dbg !3277
  %77 = load i32, ptr %76, align 4, !dbg !3277
  %78 = icmp eq i32 %77, 1, !dbg !3279
  %79 = select i1 %78, i32 15, i32 7, !dbg !3280
  tail call void @Shen_Say(ptr noundef nonnull %0, i32 noundef %79) #12, !dbg !3281
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3282
  tail call void @Flash_GotoLabel(ptr noundef nonnull %80, ptr noundef nonnull @.str.23, i32 noundef 1) #11, !dbg !3283
  %81 = load i32, ptr @wishDragon, align 4, !dbg !3284
  %82 = icmp eq i32 %81, 3, !dbg !3286
  br i1 %82, label %83, label %84, !dbg !3287

83:                                               ; preds = %75
  tail call void @SpaceWish_StartFarewell() #11, !dbg !3288
  br label %84, !dbg !3288

84:                                               ; preds = %69, %75, %83
  %85 = phi i32 [ 3, %75 ], [ 3, %83 ], [ 0, %69 ], !dbg !3289
  store i32 %85, ptr %16, align 4, !dbg !3289
  br label %86, !dbg !3290

86:                                               ; preds = %31, %34, %21, %51, %53, %38, %84
  %87 = phi i32 [ 1, %84 ], [ 0, %38 ], [ 1, %53 ], [ 2, %51 ], [ 0, %21 ], [ 1, %34 ], [ 7, %31 ]
  %88 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %87) #11, !dbg !3291
  br label %89, !dbg !3292

89:                                               ; preds = %86, %66, %52, %28, %1
  ret void, !dbg !3292
}

; Function Attrs: noimplicitfloat
declare !dbg !3293 dso_local void @ShenCfm_Open(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3294 dso_local i32 @ShenCfm_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3295 dso_local void @ShenCfm_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3296 dso_local void @GetWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3297 dso_local void @Save_AddItem(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3299 dso_local void @Save_AddMoney(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3300 dso_local void @GetWin_Next() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3301 dso_local void @GetWin_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Shen_UpdateExit(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3302 {
    #dbg_value(ptr %0, !3304, !DIExpression(), !3305)
  %2 = tail call i32 @ShenScene_GetState() #11, !dbg !3306
  %3 = icmp eq i32 %2, 2, !dbg !3308
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 924
  %5 = load i32, ptr %4, align 4, !dbg !3305
  %6 = and i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = select i1 %3, i1 %7, i1 false, !dbg !3309
  br i1 %8, label %9, label %11, !dbg !3309

9:                                                ; preds = %1
  %10 = or disjoint i32 %5, 2, !dbg !3310
  store i32 %10, ptr %4, align 4, !dbg !3312
  br label %11, !dbg !3313

11:                                               ; preds = %1, %9
  %12 = phi i32 [ %5, %1 ], [ %10, %9 ], !dbg !3314
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !3314
  %14 = and i32 %12, 2, !dbg !3316
  %15 = icmp eq i32 %14, 0, !dbg !3317
  br i1 %15, label %30, label %16, !dbg !3318

16:                                               ; preds = %11
  %17 = and i32 %12, 4, !dbg !3319
  %18 = icmp eq i32 %17, 0, !dbg !3322
  br i1 %18, label %19, label %22, !dbg !3323

19:                                               ; preds = %16
  %20 = or disjoint i32 %12, 4, !dbg !3324
  store i32 %20, ptr %13, align 4, !dbg !3326
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 920, !dbg !3327
  store i32 30, ptr %21, align 4, !dbg !3328
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #11, !dbg !3329
  br label %22, !dbg !3330

22:                                               ; preds = %19, %16
  %23 = tail call i32 @ColorFade_IsFadingOut() #11, !dbg !3331
  %24 = icmp eq i32 %23, 0, !dbg !3333
  br i1 %24, label %30, label %25, !dbg !3334

25:                                               ; preds = %22
  tail call void @Voice_FadeOutStep(i32 noundef 0) #11, !dbg !3335
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 860, !dbg !3337
  %27 = load i32, ptr %26, align 4, !dbg !3337
  %28 = icmp eq i32 %27, 0, !dbg !3339
  br i1 %28, label %29, label %30, !dbg !3340

29:                                               ; preds = %25
  tail call void @Bgm_FadeOutStep() #11, !dbg !3341
  br label %30, !dbg !3343

30:                                               ; preds = %11, %25, %29, %22
  %31 = phi i32 [ 1, %22 ], [ 0, %29 ], [ 0, %25 ], [ 0, %11 ], !dbg !3305
  ret i32 %31, !dbg !3344
}

; Function Attrs: noimplicitfloat
declare !dbg !3345 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3347 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3348 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3349 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3350 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3351 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3352 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3353 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3354 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3355 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3356 dso_local i32 @SpaceWish_HasHalfFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3357 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3358 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3359 dso_local void @SpaceWish_DrawHalfFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3360 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3361 dso_local void @Port_EsenciaWishFrame(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3364 dso_local void @Port_WishView(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3367 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryWishScene() local_unnamed_addr #0 !dbg !3368 {
    #dbg_value(i32 0, !3371, !DIExpression(), !3372)
  store i32 1, ptr @gPortStoryWishFilm, align 4, !dbg !3373
  tail call void @Bgm_Play(i32 noundef 68376) #11, !dbg !3374
  tail call void @ShenScene_Init(i32 noundef 0) #11, !dbg !3375
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #11, !dbg !3376
    #dbg_value(i32 0, !3370, !DIExpression(), !3372)
    #dbg_value(i32 0, !3371, !DIExpression(), !3372)
  br label %1, !dbg !3377

1:                                                ; preds = %13, %0
  %2 = phi i32 [ 0, %0 ], [ %14, %13 ]
  %3 = phi i32 [ 0, %0 ], [ %17, %13 ]
    #dbg_value(i32 %2, !3371, !DIExpression(), !3372)
    #dbg_value(i32 %3, !3370, !DIExpression(), !3372)
  tail call void @Gfx_BeginFrame() #11, !dbg !3378
  tail call void @Pad_Update() #11, !dbg !3381
  tail call void @ColorFade_Update() #11, !dbg !3382
  tail call void @Snd_Update() #11, !dbg !3383
  tail call void @ShenScene_Update() #11, !dbg !3384
  tail call void @ColorFade_Draw() #11, !dbg !3385
  tail call void @Gfx_EndFrame(i32 noundef 2) #11, !dbg !3386
  tail call void @Dma_Flush() #11, !dbg !3387
  tail call void @File_Stub264D90() #11, !dbg !3388
  %4 = tail call i32 @ShenScene_GetState() #11, !dbg !3389
  %5 = icmp eq i32 %4, 1, !dbg !3391
  br i1 %5, label %6, label %13, !dbg !3392

6:                                                ; preds = %1
  %7 = add nsw i32 %2, 1, !dbg !3393
    #dbg_value(i32 %7, !3371, !DIExpression(), !3372)
  %8 = icmp eq i32 %2, 0, !dbg !3396
  br i1 %8, label %9, label %10, !dbg !3397

9:                                                ; preds = %6
  tail call void @Port_StorySubtitle(i32 noundef 5, i32 noundef 1, i32 noundef 1) #11, !dbg !3398
  br label %13, !dbg !3399

10:                                               ; preds = %6
  %11 = icmp sgt i32 %2, 208, !dbg !3401
  br i1 %11, label %12, label %13, !dbg !3402

12:                                               ; preds = %10
  tail call void @Port_StorySubtitle(i32 noundef -1, i32 noundef 0, i32 noundef 0) #11, !dbg !3403
  tail call void @ShenScene_SetState(i32 noundef 3) #11, !dbg !3405
  br label %13, !dbg !3406

13:                                               ; preds = %9, %10, %12, %1
  %14 = phi i32 [ %7, %12 ], [ %7, %10 ], [ %2, %1 ], [ 1, %9 ], !dbg !3372
    #dbg_value(i32 %14, !3371, !DIExpression(), !3372)
  %15 = tail call i32 @ShenScene_GetState() #11, !dbg !3407
  %16 = icmp eq i32 %15, 2, !dbg !3409
    #dbg_value(i32 %3, !3370, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3372)
  %17 = add nuw nsw i32 %3, 1
    #dbg_value(i32 %17, !3370, !DIExpression(), !3372)
    #dbg_value(i32 %14, !3371, !DIExpression(), !3372)
    #dbg_value(i32 %17, !3370, !DIExpression(), !3372)
  %18 = icmp eq i32 %17, 1800
  %19 = select i1 %16, i1 true, i1 %18, !dbg !3410
  br i1 %19, label %20, label %1, !dbg !3410, !llvm.loop !3411

20:                                               ; preds = %13
  tail call void @Port_StorySubtitle(i32 noundef -1, i32 noundef 0, i32 noundef 0) #11, !dbg !3414
  tail call void @ShenScene_Term() #11, !dbg !3415
  store i32 0, ptr @gPortStoryWishFilm, align 4, !dbg !3416
  tail call void @Dma_ResetBuffers() #11, !dbg !3417
  ret void, !dbg !3418
}

; Function Attrs: noimplicitfloat
declare !dbg !3419 dso_local void @Port_StorySubtitle(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3422 dso_local void @Adx_PlayFilePaused(i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3425 dso_local void @Adx_Resume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3426 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Wish_Owned(ptr noundef %0) unnamed_addr #0 !dbg !3429 {
    #dbg_value(ptr %0, !3434, !DIExpression(), !3438)
  %2 = load i32, ptr %0, align 4, !dbg !3439
  %3 = icmp eq i32 %2, 0, !dbg !3441
  br i1 %3, label %4, label %15, !dbg !3442

4:                                                ; preds = %1
  %5 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #11, !dbg !3443
  %6 = icmp eq i32 %5, 0, !dbg !3444
  br i1 %6, label %7, label %46, !dbg !3445

7:                                                ; preds = %4
  %8 = ptrtoint ptr %0 to i64, !dbg !3446
  %9 = sub i64 %8, ptrtoint (ptr @wishes to i64), !dbg !3446
  %10 = sdiv exact i64 %9, 24, !dbg !3446
  %11 = trunc i64 %10 to i32, !dbg !3447
  %12 = tail call i32 @Port_AchievementAsked(i32 noundef %11) #11, !dbg !3448
  %13 = icmp ne i32 %12, 0, !dbg !3449
  %14 = zext i1 %13 to i32, !dbg !3450
  br label %46, !dbg !3451

15:                                               ; preds = %1
  %16 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3452
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !3454
  br i1 %17, label %46, label %18, !dbg !3455

18:                                               ; preds = %15
  switch i32 %2, label %46 [
    i32 1, label %19
    i32 3, label %34
  ], !dbg !3456

19:                                               ; preds = %18
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3457
  %21 = load i32, ptr %20, align 4, !dbg !3457
  %22 = tail call fastcc i32 @Wish_CharBit(i32 noundef %21) #12, !dbg !3458
    #dbg_value(i32 %22, !3435, !DIExpression(), !3459)
  %23 = icmp sgt i32 %22, -1, !dbg !3460
  br i1 %23, label %24, label %46, !dbg !3461

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 3088, !dbg !3462
  %26 = lshr i32 %22, 6, !dbg !3463
  %27 = getelementptr inbounds nuw i64, ptr addrspace(271) %25, i32 %26, !dbg !3464
  %28 = load i64, ptr addrspace(271) %27, align 8, !dbg !3464
  %29 = and i32 %22, 63, !dbg !3465
  %30 = zext nneg i32 %29 to i64, !dbg !3466
  %31 = lshr i64 %28, %30, !dbg !3467
  %32 = trunc i64 %31 to i32, !dbg !3467
  %33 = and i32 %32, 1, !dbg !3467
  br label %46

34:                                               ; preds = %18
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3468
  %36 = load i32, ptr %35, align 4, !dbg !3468
  %37 = icmp ult i32 %36, 4, !dbg !3470
  br i1 %37, label %38, label %46, !dbg !3470

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 3112, !dbg !3471
  %40 = load i64, ptr addrspace(271) %39, align 8, !dbg !3471
  %41 = or disjoint i32 %36, 56, !dbg !3472
  %42 = zext nneg i32 %41 to i64, !dbg !3473
  %43 = lshr i64 %40, %42, !dbg !3474
  %44 = trunc nuw nsw i64 %43 to i32, !dbg !3474
  %45 = and i32 %44, 1, !dbg !3474
  br label %46

46:                                               ; preds = %18, %34, %38, %19, %24, %15, %4, %7
  %47 = phi i32 [ %14, %7 ], [ 0, %15 ], [ %33, %24 ], [ 0, %34 ], [ 1, %4 ], [ 0, %19 ], [ %45, %38 ], [ 0, %18 ], !dbg !3438
  ret i32 %47, !dbg !3475
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Wish_Grant(ptr noundef readonly captures(none) %0) unnamed_addr #0 !dbg !3476 {
    #dbg_value(ptr %0, !3480, !DIExpression(), !3484)
  %2 = load i32, ptr %0, align 4, !dbg !3485
  switch i32 %2, label %32 [
    i32 1, label %3
    i32 2, label %19
    i32 3, label %22
  ], !dbg !3486

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3487
  %5 = load i32, ptr %4, align 4, !dbg !3487
  %6 = tail call fastcc i32 @Wish_CharBit(i32 noundef %5) #12, !dbg !3488
    #dbg_value(i32 %6, !3481, !DIExpression(), !3489)
  %7 = trunc nsw i32 %6 to i16, !dbg !3490
  %8 = srem i16 %7, 64, !dbg !3490
  %9 = sext i16 %8 to i64, !dbg !3490
  %10 = and i64 %9, 4294967295, !dbg !3491
  %11 = shl nuw i64 1, %10, !dbg !3491
  %12 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3492
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3088, !dbg !3493
  %14 = sdiv i16 %7, 64, !dbg !3494
  %15 = zext nneg i16 %14 to i32, !dbg !3494
  %16 = getelementptr inbounds nuw i64, ptr addrspace(271) %13, i32 %15, !dbg !3495
  %17 = load i64, ptr addrspace(271) %16, align 8, !dbg !3496
  %18 = or i64 %11, %17, !dbg !3497
  store i64 %18, ptr addrspace(271) %16, align 8, !dbg !3498
  br label %32, !dbg !3499

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3500
  %21 = load i32, ptr %20, align 4, !dbg !3500
  tail call void @Save_AddMoney(i32 noundef %21) #11, !dbg !3502
  br label %32, !dbg !3502

22:                                               ; preds = %1
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3503
  %24 = load i32, ptr %23, align 4, !dbg !3503
  %25 = add nsw i32 %24, 56, !dbg !3505
  %26 = zext nneg i32 %25 to i64, !dbg !3506
  %27 = shl nuw i64 1, %26, !dbg !3506
  %28 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3507
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 3112, !dbg !3508
  %30 = load i64, ptr addrspace(271) %29, align 8, !dbg !3509
  %31 = or i64 %27, %30, !dbg !3510
  store i64 %31, ptr addrspace(271) %29, align 8, !dbg !3511
  br label %32, !dbg !3507

32:                                               ; preds = %1, %19, %22, %3
  ret void, !dbg !3512
}

; Function Attrs: noimplicitfloat
declare !dbg !3513 dso_local void @Port_AchievementWish(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3514 dso_local void @SpaceWish_StartFarewell() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !3515 dso_local void @Port_EsenciaWishRows(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #13 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!464, !465, !466, !467, !468, !469, !470}
!llvm.ident = !{!471}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "wishDragon", scope: !2, file: !37, line: 227, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !15, globals: !34, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 8, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/sys/adx.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14}
!9 = !DIEnumerator(name: "ADX_CH_BGM", value: 0)
!10 = !DIEnumerator(name: "ADX_CH_MAP", value: 1)
!11 = !DIEnumerator(name: "ADX_CH_SE0", value: 2)
!12 = !DIEnumerator(name: "ADX_CH_SE1", value: 3)
!13 = !DIEnumerator(name: "ADX_CH_VOICE0", value: 4)
!14 = !DIEnumerator(name: "ADX_CH_VOICE1", value: 5)
!15 = !{!16, !17, !21, !23, !24, !18, !26, !27, !28, !32}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !19, line: 14, baseType: !20)
!19 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !19, line: 18, baseType: !7)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !19, line: 20, baseType: !25)
!25 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !19, line: 17, baseType: !27)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !19, line: 16, baseType: !31)
!31 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!34 = !{!35, !42, !47, !53, !58, !63, !68, !70, !75, !80, !85, !88, !90, !93, !95, !100, !105, !110, !115, !120, !122, !127, !132, !137, !139, !144, !149, !154, !156, !158, !160, !162, !0, !164, !170, !175, !180, !185, !191, !197, !203, !205, !207, !212, !217, !219, !221, !223, !228, !233, !235, !240, !245, !247, !252, !257, !262, !264, !266, !268, !270, !275, !277, !279, !281, !283, !285, !290, !292, !294, !296, !298, !300, !302, !304, !306, !311, !316, !318, !320, !322, !324, !329, !334, !339, !341, !343, !345, !350, !355, !360, !362, !367, !369, !371, !373, !375, !377, !382, !387, !389, !391, !393, !395, !400, !402, !404, !406, !408, !410, !412, !414, !416, !418, !420, !422, !436, !446, !448, !451, !453, !455, !457, !459, !461}
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !37, line: 243, type: !38, isLocal: true, isDefinition: true)
!37 = !DIFile(filename: "bt3-wish-orbita-fluida/port/build/gen/src/src/sys/late_a.c", directory: "/tmp")
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 176, elements: !40)
!39 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!40 = !{!41}
!41 = !DISubrange(count: 22)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !37, line: 267, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 152, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 19)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "gShenPlateFmt", scope: !2, file: !37, line: 433, type: !49, isLocal: false, isDefinition: true, align: 64)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 136, elements: !51)
!50 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!51 = !{!52}
!52 = !DISubrange(count: 17)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !37, line: 442, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 48, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 6)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !37, line: 453, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 96, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 12)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !37, line: 455, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 104, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 13)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !37, line: 470, type: !65, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !37, line: 474, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 88, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 11)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !37, line: 498, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 120, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 15)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !37, line: 498, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 160, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 20)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !37, line: 503, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 136, elements: !51)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !37, line: 503, type: !38, isLocal: true, isDefinition: true)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "gShenIconClip", scope: !2, file: !37, line: 535, type: !92, isLocal: false, isDefinition: true, align: 64)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 104, elements: !66)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(name: "gShenTextClip", scope: !2, file: !37, line: 536, type: !49, isLocal: false, isDefinition: true, align: 64)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !37, line: 704, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 400, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 50)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !37, line: 715, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 320, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 40)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !37, line: 720, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 440, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 55)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !37, line: 723, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 368, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 46)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !37, line: 726, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 376, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 47)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !37, line: 728, type: !112, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !37, line: 730, type: !124, isLocal: true, isDefinition: true)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 416, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 52)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(scope: null, file: !37, line: 732, type: !129, isLocal: true, isDefinition: true)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 352, elements: !130)
!130 = !{!131}
!131 = !DISubrange(count: 44)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !37, line: 734, type: !134, isLocal: true, isDefinition: true)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 384, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 48)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !37, line: 736, type: !112, isLocal: true, isDefinition: true)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !37, line: 739, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 464, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 58)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !37, line: 746, type: !146, isLocal: true, isDefinition: true)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 360, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 45)
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(scope: null, file: !37, line: 1023, type: !151, isLocal: true, isDefinition: true)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 56, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 7)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(name: "spaceVoice", scope: !2, file: !37, line: 367, type: !27, isLocal: true, isDefinition: true)
!156 = !DIGlobalVariableExpression(var: !157, expr: !DIExpression())
!157 = distinct !DIGlobalVariable(name: "spaceIdleFrames", scope: !2, file: !37, line: 367, type: !27, isLocal: true, isDefinition: true)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(name: "spacePrompted", scope: !2, file: !37, line: 367, type: !27, isLocal: true, isDefinition: true)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "sEsenciaWish", scope: !2, file: !37, line: 770, type: !26, isLocal: true, isDefinition: true)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(name: "gPortStoryWishFilm", scope: !2, file: !37, line: 1114, type: !26, isLocal: false, isDefinition: true)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !166, line: 9, type: !167, isLocal: true, isDefinition: true)
!166 = !DIFile(filename: "bt3-wish-orbita-fluida/src/sys/catalogo.h", directory: "/tmp")
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 168, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 21)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !166, line: 9, type: !172, isLocal: true, isDefinition: true)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 144, elements: !173)
!173 = !{!174}
!174 = !DISubrange(count: 18)
!175 = !DIGlobalVariableExpression(var: !176, expr: !DIExpression())
!176 = distinct !DIGlobalVariable(scope: null, file: !166, line: 9, type: !177, isLocal: true, isDefinition: true)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 184, elements: !178)
!178 = !{!179}
!179 = !DISubrange(count: 23)
!180 = !DIGlobalVariableExpression(var: !181, expr: !DIExpression())
!181 = distinct !DIGlobalVariable(scope: null, file: !166, line: 9, type: !182, isLocal: true, isDefinition: true)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 224, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 28)
!185 = !DIGlobalVariableExpression(var: !186, expr: !DIExpression())
!186 = distinct !DIGlobalVariable(name: "stageFiles", scope: !2, file: !166, line: 9, type: !187, isLocal: true, isDefinition: true)
!187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !188, size: 128, elements: !189)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!189 = !{!190}
!190 = !DISubrange(count: 4)
!191 = !DIGlobalVariableExpression(var: !192, expr: !DIExpression())
!192 = distinct !DIGlobalVariable(name: "starts", scope: !2, file: !166, line: 8, type: !193, isLocal: true, isDefinition: true)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 160, elements: !195)
!194 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!195 = !{!196}
!196 = !DISubrange(count: 5)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !199, line: 1, type: !200, isLocal: true, isDefinition: true)
!199 = !DIFile(filename: "bt3-wish-orbita-fluida/src/sys/deseos.inc", directory: "/tmp")
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 280, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 35)
!203 = !DIGlobalVariableExpression(var: !204, expr: !DIExpression())
!204 = distinct !DIGlobalVariable(scope: null, file: !199, line: 1, type: !129, isLocal: true, isDefinition: true)
!205 = !DIGlobalVariableExpression(var: !206, expr: !DIExpression())
!206 = distinct !DIGlobalVariable(scope: null, file: !199, line: 1, type: !97, isLocal: true, isDefinition: true)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(scope: null, file: !199, line: 1, type: !209, isLocal: true, isDefinition: true)
!209 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 528, elements: !210)
!210 = !{!211}
!211 = !DISubrange(count: 66)
!212 = !DIGlobalVariableExpression(var: !213, expr: !DIExpression())
!213 = distinct !DIGlobalVariable(scope: null, file: !199, line: 2, type: !214, isLocal: true, isDefinition: true)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 344, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 43)
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !199, line: 2, type: !129, isLocal: true, isDefinition: true)
!219 = !DIGlobalVariableExpression(var: !220, expr: !DIExpression())
!220 = distinct !DIGlobalVariable(scope: null, file: !199, line: 2, type: !77, isLocal: true, isDefinition: true)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !199, line: 2, type: !167, isLocal: true, isDefinition: true)
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(scope: null, file: !199, line: 3, type: !225, isLocal: true, isDefinition: true)
!225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 408, elements: !226)
!226 = !{!227}
!227 = !DISubrange(count: 51)
!228 = !DIGlobalVariableExpression(var: !229, expr: !DIExpression())
!229 = distinct !DIGlobalVariable(scope: null, file: !199, line: 3, type: !230, isLocal: true, isDefinition: true)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 424, elements: !231)
!231 = !{!232}
!232 = !DISubrange(count: 53)
!233 = !DIGlobalVariableExpression(var: !234, expr: !DIExpression())
!234 = distinct !DIGlobalVariable(scope: null, file: !199, line: 3, type: !182, isLocal: true, isDefinition: true)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(scope: null, file: !199, line: 3, type: !237, isLocal: true, isDefinition: true)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 272, elements: !238)
!238 = !{!239}
!239 = !DISubrange(count: 34)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(scope: null, file: !199, line: 4, type: !242, isLocal: true, isDefinition: true)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 432, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 54)
!245 = !DIGlobalVariableExpression(var: !246, expr: !DIExpression())
!246 = distinct !DIGlobalVariable(scope: null, file: !199, line: 4, type: !230, isLocal: true, isDefinition: true)
!247 = !DIGlobalVariableExpression(var: !248, expr: !DIExpression())
!248 = distinct !DIGlobalVariable(scope: null, file: !199, line: 4, type: !249, isLocal: true, isDefinition: true)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 200, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 25)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(scope: null, file: !199, line: 4, type: !254, isLocal: true, isDefinition: true)
!254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 256, elements: !255)
!255 = !{!256}
!256 = !DISubrange(count: 32)
!257 = !DIGlobalVariableExpression(var: !258, expr: !DIExpression())
!258 = distinct !DIGlobalVariable(scope: null, file: !199, line: 5, type: !259, isLocal: true, isDefinition: true)
!259 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 208, elements: !260)
!260 = !{!261}
!261 = !DISubrange(count: 26)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(scope: null, file: !199, line: 5, type: !182, isLocal: true, isDefinition: true)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(scope: null, file: !199, line: 5, type: !167, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !199, line: 5, type: !82, isLocal: true, isDefinition: true)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(scope: null, file: !199, line: 6, type: !182, isLocal: true, isDefinition: true)
!270 = !DIGlobalVariableExpression(var: !271, expr: !DIExpression())
!271 = distinct !DIGlobalVariable(scope: null, file: !199, line: 6, type: !272, isLocal: true, isDefinition: true)
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 248, elements: !273)
!273 = !{!274}
!274 = !DISubrange(count: 31)
!275 = !DIGlobalVariableExpression(var: !276, expr: !DIExpression())
!276 = distinct !DIGlobalVariable(scope: null, file: !199, line: 6, type: !254, isLocal: true, isDefinition: true)
!277 = !DIGlobalVariableExpression(var: !278, expr: !DIExpression())
!278 = distinct !DIGlobalVariable(scope: null, file: !199, line: 6, type: !200, isLocal: true, isDefinition: true)
!279 = !DIGlobalVariableExpression(var: !280, expr: !DIExpression())
!280 = distinct !DIGlobalVariable(scope: null, file: !199, line: 7, type: !129, isLocal: true, isDefinition: true)
!281 = !DIGlobalVariableExpression(var: !282, expr: !DIExpression())
!282 = distinct !DIGlobalVariable(scope: null, file: !199, line: 7, type: !146, isLocal: true, isDefinition: true)
!283 = !DIGlobalVariableExpression(var: !284, expr: !DIExpression())
!284 = distinct !DIGlobalVariable(scope: null, file: !199, line: 7, type: !107, isLocal: true, isDefinition: true)
!285 = !DIGlobalVariableExpression(var: !286, expr: !DIExpression())
!286 = distinct !DIGlobalVariable(scope: null, file: !199, line: 7, type: !287, isLocal: true, isDefinition: true)
!287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 688, elements: !288)
!288 = !{!289}
!289 = !DISubrange(count: 86)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(scope: null, file: !199, line: 8, type: !237, isLocal: true, isDefinition: true)
!292 = !DIGlobalVariableExpression(var: !293, expr: !DIExpression())
!293 = distinct !DIGlobalVariable(scope: null, file: !199, line: 8, type: !129, isLocal: true, isDefinition: true)
!294 = !DIGlobalVariableExpression(var: !295, expr: !DIExpression())
!295 = distinct !DIGlobalVariable(scope: null, file: !199, line: 8, type: !77, isLocal: true, isDefinition: true)
!296 = !DIGlobalVariableExpression(var: !297, expr: !DIExpression())
!297 = distinct !DIGlobalVariable(scope: null, file: !199, line: 8, type: !167, isLocal: true, isDefinition: true)
!298 = !DIGlobalVariableExpression(var: !299, expr: !DIExpression())
!299 = distinct !DIGlobalVariable(scope: null, file: !199, line: 9, type: !172, isLocal: true, isDefinition: true)
!300 = !DIGlobalVariableExpression(var: !301, expr: !DIExpression())
!301 = distinct !DIGlobalVariable(scope: null, file: !199, line: 9, type: !82, isLocal: true, isDefinition: true)
!302 = !DIGlobalVariableExpression(var: !303, expr: !DIExpression())
!303 = distinct !DIGlobalVariable(scope: null, file: !199, line: 9, type: !38, isLocal: true, isDefinition: true)
!304 = !DIGlobalVariableExpression(var: !305, expr: !DIExpression())
!305 = distinct !DIGlobalVariable(scope: null, file: !199, line: 9, type: !167, isLocal: true, isDefinition: true)
!306 = !DIGlobalVariableExpression(var: !307, expr: !DIExpression())
!307 = distinct !DIGlobalVariable(scope: null, file: !199, line: 10, type: !308, isLocal: true, isDefinition: true)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 296, elements: !309)
!309 = !{!310}
!310 = !DISubrange(count: 37)
!311 = !DIGlobalVariableExpression(var: !312, expr: !DIExpression())
!312 = distinct !DIGlobalVariable(scope: null, file: !199, line: 10, type: !313, isLocal: true, isDefinition: true)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 312, elements: !314)
!314 = !{!315}
!315 = !DISubrange(count: 39)
!316 = !DIGlobalVariableExpression(var: !317, expr: !DIExpression())
!317 = distinct !DIGlobalVariable(scope: null, file: !199, line: 10, type: !44, isLocal: true, isDefinition: true)
!318 = !DIGlobalVariableExpression(var: !319, expr: !DIExpression())
!319 = distinct !DIGlobalVariable(scope: null, file: !199, line: 10, type: !272, isLocal: true, isDefinition: true)
!320 = !DIGlobalVariableExpression(var: !321, expr: !DIExpression())
!321 = distinct !DIGlobalVariable(scope: null, file: !199, line: 11, type: !308, isLocal: true, isDefinition: true)
!322 = !DIGlobalVariableExpression(var: !323, expr: !DIExpression())
!323 = distinct !DIGlobalVariable(scope: null, file: !199, line: 11, type: !134, isLocal: true, isDefinition: true)
!324 = !DIGlobalVariableExpression(var: !325, expr: !DIExpression())
!325 = distinct !DIGlobalVariable(scope: null, file: !199, line: 11, type: !326, isLocal: true, isDefinition: true)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 736, elements: !327)
!327 = !{!328}
!328 = !DISubrange(count: 92)
!329 = !DIGlobalVariableExpression(var: !330, expr: !DIExpression())
!330 = distinct !DIGlobalVariable(scope: null, file: !199, line: 11, type: !331, isLocal: true, isDefinition: true)
!331 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 1024, elements: !332)
!332 = !{!333}
!333 = !DISubrange(count: 128)
!334 = !DIGlobalVariableExpression(var: !335, expr: !DIExpression())
!335 = distinct !DIGlobalVariable(scope: null, file: !199, line: 12, type: !336, isLocal: true, isDefinition: true)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 392, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 49)
!339 = !DIGlobalVariableExpression(var: !340, expr: !DIExpression())
!340 = distinct !DIGlobalVariable(scope: null, file: !199, line: 12, type: !230, isLocal: true, isDefinition: true)
!341 = !DIGlobalVariableExpression(var: !342, expr: !DIExpression())
!342 = distinct !DIGlobalVariable(scope: null, file: !199, line: 12, type: !38, isLocal: true, isDefinition: true)
!343 = !DIGlobalVariableExpression(var: !344, expr: !DIExpression())
!344 = distinct !DIGlobalVariable(scope: null, file: !199, line: 12, type: !82, isLocal: true, isDefinition: true)
!345 = !DIGlobalVariableExpression(var: !346, expr: !DIExpression())
!346 = distinct !DIGlobalVariable(scope: null, file: !199, line: 13, type: !347, isLocal: true, isDefinition: true)
!347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 216, elements: !348)
!348 = !{!349}
!349 = !DISubrange(count: 27)
!350 = !DIGlobalVariableExpression(var: !351, expr: !DIExpression())
!351 = distinct !DIGlobalVariable(scope: null, file: !199, line: 13, type: !352, isLocal: true, isDefinition: true)
!352 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 264, elements: !353)
!353 = !{!354}
!354 = !DISubrange(count: 33)
!355 = !DIGlobalVariableExpression(var: !356, expr: !DIExpression())
!356 = distinct !DIGlobalVariable(scope: null, file: !199, line: 13, type: !357, isLocal: true, isDefinition: true)
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 192, elements: !358)
!358 = !{!359}
!359 = !DISubrange(count: 24)
!360 = !DIGlobalVariableExpression(var: !361, expr: !DIExpression())
!361 = distinct !DIGlobalVariable(scope: null, file: !199, line: 13, type: !259, isLocal: true, isDefinition: true)
!362 = !DIGlobalVariableExpression(var: !363, expr: !DIExpression())
!363 = distinct !DIGlobalVariable(scope: null, file: !199, line: 14, type: !364, isLocal: true, isDefinition: true)
!364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 328, elements: !365)
!365 = !{!366}
!366 = !DISubrange(count: 41)
!367 = !DIGlobalVariableExpression(var: !368, expr: !DIExpression())
!368 = distinct !DIGlobalVariable(scope: null, file: !199, line: 14, type: !200, isLocal: true, isDefinition: true)
!369 = !DIGlobalVariableExpression(var: !370, expr: !DIExpression())
!370 = distinct !DIGlobalVariable(scope: null, file: !199, line: 14, type: !352, isLocal: true, isDefinition: true)
!371 = !DIGlobalVariableExpression(var: !372, expr: !DIExpression())
!372 = distinct !DIGlobalVariable(scope: null, file: !199, line: 14, type: !102, isLocal: true, isDefinition: true)
!373 = !DIGlobalVariableExpression(var: !374, expr: !DIExpression())
!374 = distinct !DIGlobalVariable(scope: null, file: !199, line: 15, type: !347, isLocal: true, isDefinition: true)
!375 = !DIGlobalVariableExpression(var: !376, expr: !DIExpression())
!376 = distinct !DIGlobalVariable(scope: null, file: !199, line: 15, type: !259, isLocal: true, isDefinition: true)
!377 = !DIGlobalVariableExpression(var: !378, expr: !DIExpression())
!378 = distinct !DIGlobalVariable(scope: null, file: !199, line: 15, type: !379, isLocal: true, isDefinition: true)
!379 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 656, elements: !380)
!380 = !{!381}
!381 = !DISubrange(count: 82)
!382 = !DIGlobalVariableExpression(var: !383, expr: !DIExpression())
!383 = distinct !DIGlobalVariable(scope: null, file: !199, line: 15, type: !384, isLocal: true, isDefinition: true)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 1080, elements: !385)
!385 = !{!386}
!386 = !DISubrange(count: 135)
!387 = !DIGlobalVariableExpression(var: !388, expr: !DIExpression())
!388 = distinct !DIGlobalVariable(scope: null, file: !199, line: 16, type: !347, isLocal: true, isDefinition: true)
!389 = !DIGlobalVariableExpression(var: !390, expr: !DIExpression())
!390 = distinct !DIGlobalVariable(scope: null, file: !199, line: 16, type: !308, isLocal: true, isDefinition: true)
!391 = !DIGlobalVariableExpression(var: !392, expr: !DIExpression())
!392 = distinct !DIGlobalVariable(scope: null, file: !199, line: 16, type: !77, isLocal: true, isDefinition: true)
!393 = !DIGlobalVariableExpression(var: !394, expr: !DIExpression())
!394 = distinct !DIGlobalVariable(scope: null, file: !199, line: 16, type: !82, isLocal: true, isDefinition: true)
!395 = !DIGlobalVariableExpression(var: !396, expr: !DIExpression())
!396 = distinct !DIGlobalVariable(scope: null, file: !199, line: 17, type: !397, isLocal: true, isDefinition: true)
!397 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 232, elements: !398)
!398 = !{!399}
!399 = !DISubrange(count: 29)
!400 = !DIGlobalVariableExpression(var: !401, expr: !DIExpression())
!401 = distinct !DIGlobalVariable(scope: null, file: !199, line: 17, type: !200, isLocal: true, isDefinition: true)
!402 = !DIGlobalVariableExpression(var: !403, expr: !DIExpression())
!403 = distinct !DIGlobalVariable(scope: null, file: !199, line: 17, type: !65, isLocal: true, isDefinition: true)
!404 = !DIGlobalVariableExpression(var: !405, expr: !DIExpression())
!405 = distinct !DIGlobalVariable(scope: null, file: !199, line: 17, type: !357, isLocal: true, isDefinition: true)
!406 = !DIGlobalVariableExpression(var: !407, expr: !DIExpression())
!407 = distinct !DIGlobalVariable(scope: null, file: !199, line: 18, type: !117, isLocal: true, isDefinition: true)
!408 = !DIGlobalVariableExpression(var: !409, expr: !DIExpression())
!409 = distinct !DIGlobalVariable(scope: null, file: !199, line: 18, type: !146, isLocal: true, isDefinition: true)
!410 = !DIGlobalVariableExpression(var: !411, expr: !DIExpression())
!411 = distinct !DIGlobalVariable(scope: null, file: !199, line: 18, type: !259, isLocal: true, isDefinition: true)
!412 = !DIGlobalVariableExpression(var: !413, expr: !DIExpression())
!413 = distinct !DIGlobalVariable(scope: null, file: !199, line: 18, type: !182, isLocal: true, isDefinition: true)
!414 = !DIGlobalVariableExpression(var: !415, expr: !DIExpression())
!415 = distinct !DIGlobalVariable(scope: null, file: !199, line: 19, type: !97, isLocal: true, isDefinition: true)
!416 = !DIGlobalVariableExpression(var: !417, expr: !DIExpression())
!417 = distinct !DIGlobalVariable(scope: null, file: !199, line: 19, type: !117, isLocal: true, isDefinition: true)
!418 = !DIGlobalVariableExpression(var: !419, expr: !DIExpression())
!419 = distinct !DIGlobalVariable(scope: null, file: !199, line: 19, type: !254, isLocal: true, isDefinition: true)
!420 = !DIGlobalVariableExpression(var: !421, expr: !DIExpression())
!421 = distinct !DIGlobalVariable(scope: null, file: !199, line: 19, type: !230, isLocal: true, isDefinition: true)
!422 = !DIGlobalVariableExpression(var: !423, expr: !DIExpression())
!423 = distinct !DIGlobalVariable(name: "wishes", scope: !2, file: !166, line: 5, type: !424, isLocal: true, isDefinition: true)
!424 = !DICompositeType(tag: DW_TAG_array_type, baseType: !425, size: 3648, elements: !45)
!425 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !426)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "WishEntry", file: !166, line: 4, baseType: !427)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "WishEntry", file: !166, line: 1, size: 192, elements: !428)
!428 = !{!429, !430, !431, !435}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !427, file: !166, line: 2, baseType: !27, size: 32)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !427, file: !166, line: 2, baseType: !27, size: 32, offset: 32)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "title", scope: !427, file: !166, line: 3, baseType: !432, size: 64, offset: 64)
!432 = !DICompositeType(tag: DW_TAG_array_type, baseType: !188, size: 64, elements: !433)
!433 = !{!434}
!434 = !DISubrange(count: 2)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "description", scope: !427, file: !166, line: 3, baseType: !432, size: 64, offset: 128)
!436 = !DIGlobalVariableExpression(var: !437, expr: !DIExpression())
!437 = distinct !DIGlobalVariable(name: "greetings", scope: !438, file: !37, line: 383, type: !443, isLocal: true, isDefinition: true)
!438 = distinct !DISubprogram(name: "SpaceVoice_Say", scope: !37, file: !37, line: 382, type: !439, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !441, keyInstructions: true)
!439 = !DISubroutineType(types: !440)
!440 = !{null, !27}
!441 = !{!442}
!442 = !DILocalVariable(name: "line", arg: 1, scope: !438, file: !37, line: 382, type: !27)
!443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 96, elements: !444)
!444 = !{!445}
!445 = !DISubrange(count: 3)
!446 = !DIGlobalVariableExpression(var: !447, expr: !DIExpression())
!447 = distinct !DIGlobalVariable(name: "grants", scope: !438, file: !37, line: 383, type: !443, isLocal: true, isDefinition: true)
!448 = !DIGlobalVariableExpression(var: !449, expr: !DIExpression())
!449 = distinct !DIGlobalVariable(name: "farewells", scope: !438, file: !37, line: 383, type: !450, isLocal: true, isDefinition: true)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 64, elements: !433)
!451 = !DIGlobalVariableExpression(var: !452, expr: !DIExpression())
!452 = distinct !DIGlobalVariable(scope: null, file: !37, line: 376, type: !77, isLocal: true, isDefinition: true)
!453 = !DIGlobalVariableExpression(var: !454, expr: !DIExpression())
!454 = distinct !DIGlobalVariable(name: "spaceVoiceClock", scope: !2, file: !37, line: 368, type: !7, isLocal: true, isDefinition: true)
!455 = !DIGlobalVariableExpression(var: !456, expr: !DIExpression())
!456 = distinct !DIGlobalVariable(scope: null, file: !37, line: 320, type: !357, isLocal: true, isDefinition: true)
!457 = !DIGlobalVariableExpression(var: !458, expr: !DIExpression())
!458 = distinct !DIGlobalVariable(scope: null, file: !37, line: 310, type: !87, isLocal: true, isDefinition: true)
!459 = !DIGlobalVariableExpression(var: !460, expr: !DIExpression())
!460 = distinct !DIGlobalVariable(name: "choice", scope: !2, file: !37, line: 227, type: !27, isLocal: true, isDefinition: true)
!461 = !DIGlobalVariableExpression(var: !462, expr: !DIExpression())
!462 = distinct !DIGlobalVariable(name: "confirmYes", scope: !2, file: !37, line: 227, type: !27, isLocal: true, isDefinition: true)
!463 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!464 = !{i32 7, !"Dwarf Version", i32 4}
!465 = !{i32 2, !"Debug Info Version", i32 3}
!466 = !{i32 1, !"wchar_size", i32 2}
!467 = !{i32 8, !"PIC Level", i32 2}
!468 = !{i32 7, !"uwtable", i32 2}
!469 = !{i32 1, !"MaxTLSAlign", i32 65536}
!470 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!471 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!472 = distinct !DISubprogram(name: "Shen_Main", scope: !37, file: !37, line: 85, type: !473, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !475, keyInstructions: true)
!473 = !DISubroutineType(types: !474)
!474 = !{!26}
!475 = !{!476, !477}
!476 = !DILocalVariable(name: "done", scope: !472, file: !37, line: 86, type: !26)
!477 = !DILocalVariable(name: "ret", scope: !472, file: !37, line: 87, type: !26)
!478 = !DILocation(line: 0, scope: !472)
!479 = !DILocation(line: 89, column: 9, scope: !480)
!480 = distinct !DILexicalBlock(scope: !472, file: !37, line: 89, column: 9)
!481 = !DILocation(line: 89, column: 20, scope: !480, atomGroup: 3, atomRank: 2)
!482 = !DILocation(line: 89, column: 20, scope: !480, atomGroup: 3, atomRank: 1)
!483 = !DILocation(line: 90, column: 36, scope: !484)
!484 = distinct !DILexicalBlock(scope: !480, file: !37, line: 89, column: 26)
!485 = !DILocation(line: 90, column: 47, scope: !484)
!486 = !DILocation(line: 90, column: 52, scope: !484)
!487 = !DILocation(line: 90, column: 22, scope: !484, atomGroup: 4, atomRank: 3)
!488 = !DILocation(line: 90, column: 22, scope: !484, atomGroup: 4, atomRank: 2)
!489 = !DILocation(line: 90, column: 20, scope: !484, atomGroup: 4, atomRank: 1)
!490 = !DILocation(line: 91, column: 5, scope: !484)
!491 = !DILocation(line: 92, column: 5, scope: !472)
!492 = !DILocation(line: 93, column: 17, scope: !493)
!493 = distinct !DILexicalBlock(scope: !472, file: !37, line: 92, column: 8)
!494 = !DILocation(line: 93, column: 28, scope: !493)
!495 = !DILocation(line: 93, column: 28, scope: !493, atomGroup: 5, atomRank: 2)
!496 = !DILocation(line: 93, column: 9, scope: !493, atomGroup: 5, atomRank: 1)
!497 = !DILocation(line: 95, column: 13, scope: !498)
!498 = distinct !DILexicalBlock(scope: !493, file: !37, line: 93, column: 34)
!499 = !DILocation(line: 96, column: 13, scope: !498)
!500 = !DILocation(line: 97, column: 13, scope: !498)
!501 = !DILocation(line: 98, column: 13, scope: !498)
!502 = !DILocation(line: 99, column: 13, scope: !498)
!503 = !DILocation(line: 100, column: 13, scope: !498)
!504 = !DILocation(line: 100, column: 24, scope: !498)
!505 = !DILocation(line: 100, column: 29, scope: !498, atomGroup: 6, atomRank: 1)
!506 = !DILocation(line: 101, column: 13, scope: !498, atomGroup: 7, atomRank: 1)
!507 = !DILocation(line: 110, column: 9, scope: !493)
!508 = !DILocation(line: 111, column: 5, scope: !493, atomGroup: 13, atomRank: 1)
!509 = distinct !{!509, !491, !510}
!510 = !DILocation(line: 111, column: 19, scope: !472)
!511 = !DILocation(line: 103, column: 13, scope: !498)
!512 = !DILocation(line: 105, column: 13, scope: !498)
!513 = !DILocation(line: 107, column: 13, scope: !498)
!514 = !DILocation(line: 107, column: 24, scope: !498)
!515 = !DILocation(line: 107, column: 29, scope: !498, atomGroup: 10, atomRank: 1)
!516 = !DILocation(line: 112, column: 9, scope: !517)
!517 = distinct !DILexicalBlock(scope: !472, file: !37, line: 112, column: 9)
!518 = !DILocation(line: 112, column: 20, scope: !517, atomGroup: 14, atomRank: 2)
!519 = !DILocation(line: 112, column: 20, scope: !517, atomGroup: 14, atomRank: 1)
!520 = !DILocation(line: 113, column: 19, scope: !521)
!521 = distinct !DILexicalBlock(scope: !517, file: !37, line: 112, column: 26)
!522 = !DILocation(line: 113, column: 9, scope: !521)
!523 = !DILocation(line: 114, column: 20, scope: !521, atomGroup: 15, atomRank: 1)
!524 = !DILocation(line: 115, column: 5, scope: !521)
!525 = !DILocation(line: 116, column: 5, scope: !472, atomGroup: 17, atomRank: 1)
!526 = !DISubprogram(name: "File_LoadSync", scope: !37, file: !37, line: 21, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!527 = !DISubroutineType(types: !528)
!528 = !{!529, !26, !529, !26}
!529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!530 = !DISubprogram(name: "Bgm_Play", scope: !6, file: !6, line: 66, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!531 = !DISubroutineType(types: !532)
!532 = !{null, !26}
!533 = !DISubprogram(name: "Pad_SetRepeat", scope: !37, file: !37, line: 23, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DISubroutineType(types: !535)
!535 = !{null, !26, !26}
!536 = distinct !DISubprogram(name: "Shen_Run", scope: !37, file: !37, line: 1064, type: !537, scopeLine: 1064, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !539, keyInstructions: true)
!537 = !DISubroutineType(types: !538)
!538 = !{!26, !26}
!539 = !{!540, !541, !632}
!540 = !DILocalVariable(name: "section", arg: 1, scope: !536, file: !37, line: 1064, type: !26)
!541 = !DILocalVariable(name: "work", scope: !536, file: !37, line: 1065, type: !542)
!542 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenWork", file: !543, line: 124, baseType: !544)
!543 = !DIFile(filename: "include/sys/late_a.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenWork", file: !543, line: 99, size: 7456, elements: !545)
!545 = !{!546, !547, !548, !561, !562, !566, !567, !571, !572, !596, !604, !605, !606, !607, !608, !609, !610, !611, !625, !627, !628, !629, !630, !631}
!546 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !544, file: !543, line: 100, baseType: !17, size: 32)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !544, file: !543, line: 101, baseType: !21, size: 32, offset: 32)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !544, file: !543, line: 102, baseType: !549, size: 352, offset: 64)
!549 = !DICompositeType(tag: DW_TAG_array_type, baseType: !550, size: 352, elements: !559)
!550 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !551, line: 30, baseType: !552)
!551 = !DIFile(filename: "include/battle/view_a.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!552 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !551, line: 26, size: 352, elements: !553)
!553 = !{!554, !556, !557}
!554 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !552, file: !551, line: 27, baseType: !555, size: 96)
!555 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 96, elements: !444)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !552, file: !551, line: 28, baseType: !26, size: 32, offset: 96)
!557 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !552, file: !551, line: 29, baseType: !558, size: 224, offset: 128)
!558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 224, elements: !152)
!559 = !{!560}
!560 = !DISubrange(count: 1)
!561 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !544, file: !543, line: 103, baseType: !26, size: 32, offset: 416)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !544, file: !543, line: 104, baseType: !563, size: 256, offset: 448)
!563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 256, elements: !564)
!564 = !{!565}
!565 = !DISubrange(count: 8)
!566 = !DIDerivedType(tag: DW_TAG_member, name: "msg", scope: !544, file: !543, line: 105, baseType: !16, size: 32, offset: 704)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !544, file: !543, line: 106, baseType: !568, size: 480, offset: 736)
!568 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 480, elements: !569)
!569 = !{!570}
!570 = !DISubrange(count: 60)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "font", scope: !544, file: !543, line: 107, baseType: !16, size: 32, offset: 1216)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !544, file: !543, line: 108, baseType: !573, size: 5600, offset: 1248)
!573 = !DICompositeType(tag: DW_TAG_array_type, baseType: !574, size: 5600, elements: !195)
!574 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBox", file: !551, line: 84, baseType: !575)
!575 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBox", file: !551, line: 69, size: 1120, elements: !576)
!576 = !{!577, !578, !579, !580, !581, !582, !584, !586, !587, !589, !591, !592, !594, !595}
!577 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !575, file: !551, line: 70, baseType: !26, size: 32)
!578 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !575, file: !551, line: 71, baseType: !16, size: 32, offset: 32)
!579 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !575, file: !551, line: 72, baseType: !26, size: 32, offset: 64)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !575, file: !551, line: 73, baseType: !26, size: 32, offset: 96)
!581 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !575, file: !551, line: 74, baseType: !26, size: 32, offset: 128)
!582 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !575, file: !551, line: 75, baseType: !583, size: 224, offset: 160)
!583 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 224, elements: !183)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !575, file: !551, line: 76, baseType: !585, size: 32, offset: 384)
!585 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 32, elements: !189)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !575, file: !551, line: 77, baseType: !585, size: 32, offset: 416)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "rect", scope: !575, file: !551, line: 78, baseType: !588, size: 128, offset: 448)
!588 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 128, elements: !189)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !575, file: !551, line: 79, baseType: !590, size: 64, offset: 576)
!590 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 64, elements: !564)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !575, file: !551, line: 80, baseType: !26, size: 32, offset: 640)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !575, file: !551, line: 81, baseType: !593, size: 352, offset: 672)
!593 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 352, elements: !130)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !575, file: !551, line: 82, baseType: !26, size: 32, offset: 1024)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !575, file: !551, line: 83, baseType: !590, size: 64, offset: 1056)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !544, file: !543, line: 109, baseType: !597, size: 32, offset: 6848)
!597 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !598, size: 32)
!598 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenItem", file: !543, line: 96, baseType: !599)
!599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenItem", file: !543, line: 93, size: 320, elements: !600)
!600 = !{!601, !602}
!601 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !599, file: !543, line: 94, baseType: !18, size: 8)
!602 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !599, file: !543, line: 95, baseType: !603, size: 312, offset: 8)
!603 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 312, elements: !314)
!604 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !544, file: !543, line: 110, baseType: !26, size: 32, offset: 6880)
!605 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !544, file: !543, line: 111, baseType: !26, size: 32, offset: 6912)
!606 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !544, file: !543, line: 112, baseType: !26, size: 32, offset: 6944)
!607 = !DIDerivedType(tag: DW_TAG_member, name: "answer", scope: !544, file: !543, line: 113, baseType: !26, size: 32, offset: 6976)
!608 = !DIDerivedType(tag: DW_TAG_member, name: "dragon", scope: !544, file: !543, line: 114, baseType: !26, size: 32, offset: 7008)
!609 = !DIDerivedType(tag: DW_TAG_member, name: "granted", scope: !544, file: !543, line: 115, baseType: !26, size: 32, offset: 7040)
!610 = !DIDerivedType(tag: DW_TAG_member, name: "wishMax", scope: !544, file: !543, line: 116, baseType: !26, size: 32, offset: 7072)
!611 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !544, file: !543, line: 117, baseType: !612, size: 160, offset: 7104)
!612 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenNode", file: !543, line: 90, baseType: !613)
!613 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenNode", file: !543, line: 85, size: 160, elements: !614)
!614 = !{!615, !616, !622, !624}
!615 = !DIDerivedType(tag: DW_TAG_member, name: "no", scope: !613, file: !543, line: 86, baseType: !22, size: 32)
!616 = !DIDerivedType(tag: DW_TAG_member, name: "wish", scope: !613, file: !543, line: 87, baseType: !617, size: 64, offset: 32)
!617 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenWish", file: !543, line: 75, baseType: !618)
!618 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenWish", file: !543, line: 72, size: 64, elements: !619)
!619 = !{!620, !621}
!620 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !618, file: !543, line: 73, baseType: !26, size: 32)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !618, file: !543, line: 74, baseType: !22, size: 32, offset: 32)
!622 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !613, file: !543, line: 88, baseType: !623, size: 32, offset: 96)
!623 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !613, size: 32)
!624 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !613, file: !543, line: 89, baseType: !623, size: 32, offset: 128)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !544, file: !543, line: 118, baseType: !626, size: 32, offset: 7264)
!626 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !612, size: 32)
!627 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !544, file: !543, line: 119, baseType: !626, size: 32, offset: 7296)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !544, file: !543, line: 120, baseType: !26, size: 32, offset: 7328)
!629 = !DIDerivedType(tag: DW_TAG_member, name: "unk398", scope: !544, file: !543, line: 121, baseType: !26, size: 32, offset: 7360)
!630 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !544, file: !543, line: 122, baseType: !26, size: 32, offset: 7392)
!631 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !544, file: !543, line: 123, baseType: !26, size: 32, offset: 7424)
!632 = !DILocalVariable(name: "split", scope: !633, file: !37, line: 1087, type: !27)
!633 = distinct !DILexicalBlock(scope: !634, file: !37, line: 1074, column: 14)
!634 = distinct !DILexicalBlock(scope: !536, file: !37, line: 1074, column: 5)
!635 = distinct !DIAssignID()
!636 = distinct !DIAssignID()
!637 = !DILocation(line: 0, scope: !536)
!638 = !DILocation(line: 1065, column: 5, scope: !536)
!639 = !DILocation(line: 1067, column: 5, scope: !536)
!640 = !DILocation(line: 1069, column: 20, scope: !536)
!641 = !DILocation(line: 1069, column: 52, scope: !536, atomGroup: 1, atomRank: 3)
!642 = !DILocation(line: 1069, column: 52, scope: !536, atomGroup: 1, atomRank: 2)
!643 = !DILocation(line: 1069, column: 18, scope: !536, atomGroup: 1, atomRank: 1)
!644 = !DILocation(line: 1071, column: 45, scope: !536, atomGroup: 4, atomRank: 1)
!645 = !DILocation(line: 1071, column: 31, scope: !536, atomGroup: 3, atomRank: 1)
!646 = !DILocation(line: 1071, column: 15, scope: !536, atomGroup: 2, atomRank: 1)
!647 = !DILocation(line: 1072, column: 5, scope: !536)
!648 = !DILocation(line: 1073, column: 5, scope: !536)
!649 = !DILocation(line: 1074, column: 5, scope: !536)
!650 = !DILocation(line: 1075, column: 9, scope: !633)
!651 = !DILocation(line: 1076, column: 9, scope: !633)
!652 = !DILocation(line: 1077, column: 9, scope: !633)
!653 = !DILocation(line: 1078, column: 9, scope: !633)
!654 = !DILocalVariable(name: "work", arg: 1, scope: !655, file: !37, line: 753, type: !658)
!655 = distinct !DISubprogram(name: "Shen_Advance", scope: !37, file: !37, line: 753, type: !656, scopeLine: 753, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !659, keyInstructions: true)
!656 = !DISubroutineType(types: !657)
!657 = !{null, !658}
!658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !542, size: 64)
!659 = !{!654, !660}
!660 = !DILocalVariable(name: "i", scope: !655, file: !37, line: 754, type: !26)
!661 = !DILocation(line: 0, scope: !655, inlinedAt: !662)
!662 = distinct !DILocation(line: 1079, column: 9, scope: !633)
!663 = !DILocation(line: 757, column: 9, scope: !664, inlinedAt: !662)
!664 = distinct !DILexicalBlock(scope: !665, file: !37, line: 756, column: 29)
!665 = distinct !DILexicalBlock(scope: !655, file: !37, line: 756, column: 5)
!666 = !DILocation(line: 1080, column: 9, scope: !633)
!667 = !DILocation(line: 1081, column: 9, scope: !633)
!668 = !DILocalVariable(name: "work", arg: 1, scope: !669, file: !37, line: 791, type: !672)
!669 = distinct !DISubprogram(name: "Shen_PublishEsencia", scope: !37, file: !37, line: 791, type: !670, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !674, keyInstructions: true)
!670 = !DISubroutineType(types: !671)
!671 = !{null, !672}
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !673, size: 64)
!673 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !542)
!674 = !{!668, !675, !676, !679, !680, !681, !682, !683, !685, !686, !687}
!675 = !DILocalVariable(name: "phase", scope: !669, file: !37, line: 792, type: !26)
!676 = !DILocalVariable(name: "visible", scope: !677, file: !37, line: 795, type: !27)
!677 = distinct !DILexicalBlock(scope: !678, file: !37, line: 794, column: 22)
!678 = distinct !DILexicalBlock(scope: !669, file: !37, line: 794, column: 8)
!679 = !DILocalVariable(name: "phase", scope: !677, file: !37, line: 796, type: !27)
!680 = !DILocalVariable(name: "owned", scope: !677, file: !37, line: 798, type: !27)
!681 = !DILocalVariable(name: "i", scope: !677, file: !37, line: 799, type: !27)
!682 = !DILocalVariable(name: "talking", scope: !677, file: !37, line: 800, type: !27)
!683 = !DILocalVariable(name: "__r2l1", scope: !684, file: !37, line: 816, type: !18)
!684 = distinct !DILexicalBlock(scope: !669, file: !37, line: 816, column: 6)
!685 = !DILocalVariable(name: "__r2l2", scope: !684, file: !37, line: 816, type: !26)
!686 = !DILocalVariable(name: "__r2l3", scope: !684, file: !37, line: 816, type: !26)
!687 = !DILocalVariable(name: "__r2l4", scope: !684, file: !37, line: 816, type: !27)
!688 = !DILocation(line: 0, scope: !669, inlinedAt: !689)
!689 = distinct !DILocation(line: 1083, column: 9, scope: !633)
!690 = !DILocation(line: 793, column: 10, scope: !691, inlinedAt: !689)
!691 = distinct !DILexicalBlock(scope: !669, file: !37, line: 793, column: 9)
!692 = !DILocation(line: 793, column: 10, scope: !691, inlinedAt: !689, atomGroup: 2, atomRank: 2)
!693 = !DILocation(line: 793, column: 9, scope: !691, inlinedAt: !689, atomGroup: 2, atomRank: 1)
!694 = !DILocation(line: 794, column: 8, scope: !678, inlinedAt: !689)
!695 = !DILocation(line: 794, column: 18, scope: !678, inlinedAt: !689, atomGroup: 4, atomRank: 2)
!696 = !DILocation(line: 794, column: 18, scope: !678, inlinedAt: !689, atomGroup: 4, atomRank: 1)
!697 = !DILocation(line: 0, scope: !677, inlinedAt: !689)
!698 = !DILocation(line: 796, column: 19, scope: !677, inlinedAt: !689, atomGroup: 8, atomRank: 1)
!699 = !DILocation(line: 796, column: 36, scope: !677, inlinedAt: !689)
!700 = !DILocation(line: 796, column: 30, scope: !677, inlinedAt: !689, atomGroup: 9, atomRank: 1)
!701 = !DILocation(line: 797, column: 41, scope: !677, inlinedAt: !689)
!702 = !DILocation(line: 797, column: 27, scope: !677, inlinedAt: !689)
!703 = !DILocation(line: 797, column: 13, scope: !677, inlinedAt: !689)
!704 = !DILocation(line: 796, column: 47, scope: !677, inlinedAt: !689)
!705 = !DILocation(line: 799, column: 26, scope: !677, inlinedAt: !689)
!706 = !DILocation(line: 796, column: 19, scope: !677, inlinedAt: !689, atomGroup: 7, atomRank: 2)
!707 = !DILocation(line: 799, column: 19, scope: !677, inlinedAt: !689)
!708 = !DILocation(line: 799, column: 19, scope: !677, inlinedAt: !689, atomGroup: 13, atomRank: 2)
!709 = !DILocation(line: 799, column: 40, scope: !710, inlinedAt: !689)
!710 = distinct !DILexicalBlock(scope: !677, file: !37, line: 799, column: 9)
!711 = !DILocation(line: 799, column: 39, scope: !710, inlinedAt: !689, atomGroup: 229, atomRank: 1)
!712 = !DILocation(line: 799, column: 9, scope: !677, inlinedAt: !689, atomGroup: 230, atomRank: 1)
!713 = !DILocation(line: 799, column: 9, scope: !677, inlinedAt: !689)
!714 = !DILocation(line: 799, column: 80, scope: !715, inlinedAt: !689)
!715 = distinct !DILexicalBlock(scope: !710, file: !37, line: 799, column: 68)
!716 = !DILocation(line: 799, column: 68, scope: !715, inlinedAt: !689)
!717 = !DILocation(line: 799, column: 68, scope: !715, inlinedAt: !689, atomGroup: 16, atomRank: 2)
!718 = !DILocation(line: 799, column: 47, scope: !710, inlinedAt: !689)
!719 = !DILocation(line: 799, scope: !710, inlinedAt: !689)
!720 = !DILocation(line: 799, column: 68, scope: !715, inlinedAt: !689, atomGroup: 16, atomRank: 1)
!721 = !DILocation(line: 799, column: 104, scope: !715, inlinedAt: !689)
!722 = !DILocation(line: 799, column: 103, scope: !715, inlinedAt: !689)
!723 = !DILocation(line: 799, column: 99, scope: !715, inlinedAt: !689)
!724 = !DILocation(line: 799, column: 96, scope: !715, inlinedAt: !689, atomGroup: 17, atomRank: 2)
!725 = !DILocation(line: 799, column: 91, scope: !715, inlinedAt: !689)
!726 = !DILocation(line: 799, column: 62, scope: !710, inlinedAt: !689, atomGroup: 18, atomRank: 2)
!727 = !DILocation(line: 799, column: 39, scope: !710, inlinedAt: !689, atomGroup: 14, atomRank: 1)
!728 = !DILocation(line: 799, column: 9, scope: !677, inlinedAt: !689, atomGroup: 15, atomRank: 1)
!729 = distinct !{!729, !713, !730}
!730 = !DILocation(line: 799, column: 122, scope: !677, inlinedAt: !689)
!731 = !DILocation(line: 800, column: 28, scope: !677, inlinedAt: !689)
!732 = !DILocation(line: 800, column: 33, scope: !677, inlinedAt: !689)
!733 = !DILocation(line: 800, column: 33, scope: !677, inlinedAt: !689, atomGroup: 21, atomRank: 2)
!734 = !DILocation(line: 800, column: 40, scope: !677, inlinedAt: !689, atomGroup: 21, atomRank: 1)
!735 = !DILocation(line: 801, column: 34, scope: !677, inlinedAt: !689)
!736 = !DILocation(line: 801, column: 47, scope: !677, inlinedAt: !689)
!737 = !DILocation(line: 801, column: 70, scope: !677, inlinedAt: !689)
!738 = !DILocation(line: 801, column: 84, scope: !677, inlinedAt: !689)
!739 = !DILocation(line: 801, column: 77, scope: !677, inlinedAt: !689)
!740 = !DILocation(line: 801, column: 92, scope: !677, inlinedAt: !689, atomGroup: 22, atomRank: 1)
!741 = !DILocation(line: 800, column: 42, scope: !677, inlinedAt: !689)
!742 = !DILocation(line: 800, column: 58, scope: !677, inlinedAt: !689)
!743 = !DILocation(line: 801, column: 23, scope: !677, inlinedAt: !689)
!744 = !DILocation(line: 801, column: 111, scope: !677, inlinedAt: !689, atomGroup: 23, atomRank: 2)
!745 = !DILocation(line: 801, column: 101, scope: !677, inlinedAt: !689, atomGroup: 23, atomRank: 1)
!746 = !DILocation(line: 801, column: 115, scope: !677, inlinedAt: !689)
!747 = !DILocation(line: 801, column: 101, scope: !677, inlinedAt: !689)
!748 = !DILocation(line: 801, column: 132, scope: !677, inlinedAt: !689)
!749 = !DILocation(line: 801, column: 92, scope: !677, inlinedAt: !689)
!750 = !DILocation(line: 801, column: 9, scope: !677, inlinedAt: !689)
!751 = !DILocation(line: 802, column: 43, scope: !677, inlinedAt: !689)
!752 = !DILocation(line: 802, column: 57, scope: !677, inlinedAt: !689)
!753 = !DILocation(line: 802, column: 76, scope: !677, inlinedAt: !689)
!754 = !DILocation(line: 802, column: 65, scope: !677, inlinedAt: !689)
!755 = !DILocation(line: 802, column: 9, scope: !677, inlinedAt: !689)
!756 = !DILocation(line: 805, column: 31, scope: !757, inlinedAt: !689, atomGroup: 25, atomRank: 1)
!757 = distinct !DILexicalBlock(scope: !669, file: !37, line: 805, column: 9)
!758 = !DILocation(line: 807, column: 19, scope: !759, inlinedAt: !689)
!759 = distinct !DILexicalBlock(scope: !760, file: !37, line: 807, column: 13)
!760 = distinct !DILexicalBlock(scope: !757, file: !37, line: 805, column: 58)
!761 = !DILocation(line: 807, column: 25, scope: !759, inlinedAt: !689, atomGroup: 28, atomRank: 1)
!762 = !DILocation(line: 808, column: 21, scope: !763, inlinedAt: !689)
!763 = distinct !DILexicalBlock(scope: !759, file: !37, line: 807, column: 31)
!764 = !DILocation(line: 808, column: 31, scope: !763, inlinedAt: !689)
!765 = !DILocation(line: 808, column: 21, scope: !763, inlinedAt: !689, atomGroup: 29, atomRank: 2)
!766 = !DILocation(line: 809, column: 9, scope: !763, inlinedAt: !689)
!767 = !DILocation(line: 810, column: 21, scope: !768, inlinedAt: !689)
!768 = distinct !DILexicalBlock(scope: !769, file: !37, line: 809, column: 38)
!769 = distinct !DILexicalBlock(scope: !759, file: !37, line: 809, column: 20)
!770 = !DILocation(line: 810, column: 21, scope: !768, inlinedAt: !689, atomGroup: 31, atomRank: 2)
!771 = !DILocation(line: 811, column: 9, scope: !768, inlinedAt: !689)
!772 = !DILocation(line: 811, column: 53, scope: !773, inlinedAt: !689)
!773 = distinct !DILexicalBlock(scope: !769, file: !37, line: 811, column: 20)
!774 = !DILocation(line: 811, column: 53, scope: !773, inlinedAt: !689, atomGroup: 33, atomRank: 2)
!775 = !DILocation(line: 811, column: 37, scope: !773, inlinedAt: !689, atomGroup: 33, atomRank: 1)
!776 = !DILocalVariable(name: "rows", scope: !777, file: !37, line: 773, type: !793)
!777 = distinct !DISubprogram(name: "Shen_PublishRows", scope: !37, file: !37, line: 772, type: !670, scopeLine: 772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !778, keyInstructions: true)
!778 = !{!779, !776, !780, !783, !786, !787, !790, !791, !792}
!779 = !DILocalVariable(name: "work", arg: 1, scope: !777, file: !37, line: 772, type: !672)
!780 = !DILocalVariable(name: "node", scope: !777, file: !37, line: 774, type: !781)
!781 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !782, size: 32)
!782 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !612)
!783 = !DILocalVariable(name: "font", scope: !777, file: !37, line: 775, type: !784)
!784 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !785, size: 32)
!785 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!786 = !DILocalVariable(name: "i", scope: !777, file: !37, line: 776, type: !26)
!787 = !DILocalVariable(name: "line", scope: !788, file: !37, line: 778, type: !26)
!788 = distinct !DILexicalBlock(scope: !789, file: !37, line: 777, column: 48)
!789 = distinct !DILexicalBlock(scope: !777, file: !37, line: 777, column: 5)
!790 = !DILocalVariable(name: "offset", scope: !788, file: !37, line: 779, type: !22)
!791 = !DILocalVariable(name: "name", scope: !788, file: !37, line: 780, type: !28)
!792 = !DILocalVariable(name: "j", scope: !788, file: !37, line: 781, type: !26)
!793 = !DICompositeType(tag: DW_TAG_array_type, baseType: !794, size: 4480, elements: !189)
!794 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenEsenciaRow", file: !37, line: 768, baseType: !795)
!795 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !37, line: 765, size: 1120, elements: !796)
!796 = !{!797, !798, !799, !800}
!797 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !795, file: !37, line: 766, baseType: !26, size: 32)
!798 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !795, file: !37, line: 766, baseType: !26, size: 32, offset: 32)
!799 = !DIDerivedType(tag: DW_TAG_member, name: "owned", scope: !795, file: !37, line: 766, baseType: !26, size: 32, offset: 64)
!800 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !795, file: !37, line: 767, baseType: !801, size: 1024, offset: 96)
!801 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 1024, elements: !802)
!802 = !{!803}
!803 = !DISubrange(count: 64)
!804 = !DILocation(line: 0, scope: !777, inlinedAt: !805)
!805 = distinct !DILocation(line: 813, column: 13, scope: !806, inlinedAt: !689)
!806 = distinct !DILexicalBlock(scope: !773, file: !37, line: 811, column: 63)
!807 = !DILocation(line: 773, column: 5, scope: !777, inlinedAt: !805)
!808 = !DILocation(line: 773, column: 20, scope: !777, inlinedAt: !805, atomGroup: 1, atomRank: 1)
!809 = distinct !DIAssignID()
!810 = !DILocation(line: 774, column: 50, scope: !777, inlinedAt: !805, atomGroup: 2, atomRank: 2)
!811 = !DILocation(line: 775, column: 45, scope: !777, inlinedAt: !805, atomGroup: 3, atomRank: 2)
!812 = !DILocation(line: 777, column: 10, scope: !777, inlinedAt: !805)
!813 = !DILocation(line: 777, column: 5, scope: !777, inlinedAt: !805, atomGroup: 228, atomRank: 1)
!814 = !DILocation(line: 778, column: 26, scope: !788, inlinedAt: !805)
!815 = !DILocation(line: 0, scope: !788, inlinedAt: !805)
!816 = !DILocation(line: 779, column: 22, scope: !788, inlinedAt: !805)
!817 = !DILocation(line: 779, column: 37, scope: !788, inlinedAt: !805, atomGroup: 9, atomRank: 2)
!818 = !DILocation(line: 780, column: 106, scope: !788, inlinedAt: !805, atomGroup: 10, atomRank: 2)
!819 = !DILocation(line: 782, column: 30, scope: !788, inlinedAt: !805)
!820 = !DILocation(line: 782, column: 35, scope: !788, inlinedAt: !805)
!821 = !DILocation(line: 782, column: 35, scope: !788, inlinedAt: !805, atomGroup: 12, atomRank: 2)
!822 = !DILocation(line: 782, column: 9, scope: !788, inlinedAt: !805)
!823 = !DILocation(line: 782, column: 22, scope: !788, inlinedAt: !805, atomGroup: 12, atomRank: 1)
!824 = !DILocation(line: 783, column: 33, scope: !788, inlinedAt: !805, atomGroup: 13, atomRank: 2)
!825 = !DILocation(line: 783, column: 17, scope: !788, inlinedAt: !805)
!826 = !DILocation(line: 783, column: 20, scope: !788, inlinedAt: !805, atomGroup: 13, atomRank: 1)
!827 = !DILocation(line: 784, column: 69, scope: !788, inlinedAt: !805)
!828 = !DILocalVariable(name: "kind", arg: 1, scope: !829, file: !37, line: 517, type: !26)
!829 = distinct !DISubprogram(name: "Shen_IsOwned", scope: !37, file: !37, line: 517, type: !830, scopeLine: 517, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !832, keyInstructions: true)
!830 = !DISubroutineType(types: !831)
!831 = !{!26, !26, !26}
!832 = !{!828, !833}
!833 = !DILocalVariable(name: "n", arg: 2, scope: !829, file: !37, line: 517, type: !26)
!834 = !DILocation(line: 0, scope: !829, inlinedAt: !835)
!835 = distinct !DILocation(line: 784, column: 25, scope: !788, inlinedAt: !805)
!836 = !DILocation(line: 518, column: 5, scope: !829, inlinedAt: !835, atomGroup: 1, atomRank: 1)
!837 = !DILocation(line: 520, column: 21, scope: !838, inlinedAt: !835)
!838 = distinct !DILexicalBlock(scope: !829, file: !37, line: 518, column: 19)
!839 = !DILocation(line: 520, column: 40, scope: !838, inlinedAt: !835, atomGroup: 2, atomRank: 4)
!840 = !DILocation(line: 520, column: 16, scope: !838, inlinedAt: !835, atomGroup: 2, atomRank: 2)
!841 = !DILocation(line: 520, column: 9, scope: !838, inlinedAt: !835, atomGroup: 2, atomRank: 1)
!842 = !DILocation(line: 522, column: 34, scope: !838, inlinedAt: !835)
!843 = !DILocation(line: 522, column: 44, scope: !838, inlinedAt: !835)
!844 = !DILocation(line: 522, column: 55, scope: !838, inlinedAt: !835, atomGroup: 3, atomRank: 2)
!845 = !DILocation(line: 522, column: 9, scope: !838, inlinedAt: !835, atomGroup: 3, atomRank: 1)
!846 = !DILocation(line: 524, column: 55, scope: !838, inlinedAt: !835)
!847 = !DILocation(line: 524, column: 24, scope: !838, inlinedAt: !835)
!848 = !DILocation(line: 524, column: 68, scope: !838, inlinedAt: !835)
!849 = !DILocation(line: 524, column: 62, scope: !838, inlinedAt: !835)
!850 = !DILocation(line: 524, column: 80, scope: !838, inlinedAt: !835, atomGroup: 4, atomRank: 2)
!851 = !DILocation(line: 524, column: 9, scope: !838, inlinedAt: !835, atomGroup: 4, atomRank: 1)
!852 = !DILocation(line: 784, column: 17, scope: !788, inlinedAt: !805)
!853 = !DILocation(line: 784, column: 23, scope: !788, inlinedAt: !805, atomGroup: 14, atomRank: 1)
!854 = !DILocation(line: 785, column: 13, scope: !855, inlinedAt: !805)
!855 = distinct !DILexicalBlock(scope: !788, file: !37, line: 785, column: 13)
!856 = !DILocation(line: 785, column: 19, scope: !855, inlinedAt: !805, atomGroup: 15, atomRank: 2)
!857 = !DILocation(line: 785, column: 19, scope: !855, inlinedAt: !805, atomGroup: 15, atomRank: 1)
!858 = !DILocation(line: 786, column: 23, scope: !788, inlinedAt: !805, atomGroup: 226, atomRank: 1)
!859 = !DILocation(line: 786, column: 26, scope: !788, inlinedAt: !805)
!860 = !DILocation(line: 786, column: 32, scope: !788, inlinedAt: !805)
!861 = !DILocation(line: 786, column: 9, scope: !788, inlinedAt: !805, atomGroup: 18, atomRank: 1)
!862 = !DILocation(line: 786, column: 64, scope: !788, inlinedAt: !805, atomGroup: 20, atomRank: 2)
!863 = !DILocation(line: 786, column: 39, scope: !788, inlinedAt: !805)
!864 = !DILocation(line: 786, column: 57, scope: !788, inlinedAt: !805, atomGroup: 19, atomRank: 1)
!865 = !DILocation(line: 786, column: 9, scope: !788, inlinedAt: !805, atomGroup: 339, atomRank: 1)
!866 = !DILocation(line: 786, column: 64, scope: !788, inlinedAt: !805, atomGroup: 340, atomRank: 2)
!867 = !DILocation(line: 786, column: 57, scope: !788, inlinedAt: !805, atomGroup: 342, atomRank: 1)
!868 = !DILocation(line: 786, column: 9, scope: !788, inlinedAt: !805, atomGroup: 344, atomRank: 1)
!869 = !DILocation(line: 786, column: 64, scope: !788, inlinedAt: !805, atomGroup: 345, atomRank: 2)
!870 = !DILocation(line: 786, column: 53, scope: !788, inlinedAt: !805, atomGroup: 346, atomRank: 2)
!871 = !DILocation(line: 786, column: 57, scope: !788, inlinedAt: !805, atomGroup: 347, atomRank: 1)
!872 = !DILocation(line: 786, column: 18, scope: !788, inlinedAt: !805, atomGroup: 348, atomRank: 2)
!873 = !DILocation(line: 786, column: 23, scope: !788, inlinedAt: !805, atomGroup: 348, atomRank: 1)
!874 = distinct !{!874, !875, !876}
!875 = !DILocation(line: 786, column: 9, scope: !788, inlinedAt: !805)
!876 = !DILocation(line: 786, column: 64, scope: !788, inlinedAt: !805)
!877 = !DILocation(line: 777, column: 24, scope: !789, inlinedAt: !805, atomGroup: 22, atomRank: 2)
!878 = !DILocation(line: 777, column: 42, scope: !789, inlinedAt: !805)
!879 = !DILocation(line: 777, column: 42, scope: !789, inlinedAt: !805, atomGroup: 23, atomRank: 2)
!880 = !DILocation(line: 777, column: 19, scope: !789, inlinedAt: !805, atomGroup: 5, atomRank: 1)
!881 = !DILocation(line: 777, column: 5, scope: !777, inlinedAt: !805, atomGroup: 6, atomRank: 1)
!882 = distinct !{!882, !883, !884}
!883 = !DILocation(line: 777, column: 5, scope: !777, inlinedAt: !805)
!884 = !DILocation(line: 787, column: 5, scope: !777, inlinedAt: !805)
!885 = !DILocation(line: 788, column: 38, scope: !777, inlinedAt: !805)
!886 = !DILocation(line: 788, column: 5, scope: !777, inlinedAt: !805)
!887 = !DILocation(line: 789, column: 1, scope: !777, inlinedAt: !805)
!888 = !DILocation(line: 814, column: 9, scope: !806, inlinedAt: !689)
!889 = !DILocation(line: 816, column: 41, scope: !684, inlinedAt: !689, atomGroup: 35, atomRank: 2)
!890 = !DILocation(line: 0, scope: !684, inlinedAt: !689)
!891 = !DILocation(line: 816, column: 73, scope: !684, inlinedAt: !689, atomGroup: 36, atomRank: 2)
!892 = !DILocation(line: 816, column: 111, scope: !684, inlinedAt: !689, atomGroup: 37, atomRank: 2)
!893 = !DILocalVariable(name: "work", arg: 1, scope: !894, file: !37, line: 370, type: !672)
!894 = distinct !DISubprogram(name: "SpaceVoice_Active", scope: !37, file: !37, line: 370, type: !895, scopeLine: 370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !897, keyInstructions: true)
!895 = !DISubroutineType(types: !896)
!896 = !{!27, !672}
!897 = !{!893}
!898 = !DILocation(line: 0, scope: !894, inlinedAt: !899)
!899 = distinct !DILocation(line: 816, column: 153, scope: !684, inlinedAt: !689)
!900 = !DILocation(line: 371, column: 12, scope: !894, inlinedAt: !899)
!901 = !DILocation(line: 371, column: 22, scope: !894, inlinedAt: !899, atomGroup: 1, atomRank: 3)
!902 = !DILocation(line: 816, column: 177, scope: !684, inlinedAt: !689, atomGroup: 39, atomRank: 1)
!903 = !DILocation(line: 816, column: 186, scope: !684, inlinedAt: !689)
!904 = !DILocation(line: 816, column: 153, scope: !684, inlinedAt: !689, atomGroup: 40, atomRank: 1)
!905 = !DILocation(line: 816, column: 211, scope: !684, inlinedAt: !689)
!906 = !DILocation(line: 816, column: 149, scope: !684, inlinedAt: !689, atomGroup: 38, atomRank: 2)
!907 = !DILocation(line: 816, column: 153, scope: !684, inlinedAt: !689)
!908 = !DILocation(line: 816, column: 265, scope: !684, inlinedAt: !689)
!909 = !DILocation(line: 816, column: 219, scope: !684, inlinedAt: !689)
!910 = !DILocation(line: 817, column: 1, scope: !669, inlinedAt: !689)
!911 = !DILocation(line: 1087, column: 19, scope: !633, atomGroup: 5, atomRank: 2)
!912 = !DILocation(line: 0, scope: !633)
!913 = !DILocation(line: 1088, column: 22, scope: !633)
!914 = !DILocation(line: 1088, column: 9, scope: !633)
!915 = !DILocation(line: 1089, column: 12, scope: !916, atomGroup: 6, atomRank: 1)
!916 = distinct !DILexicalBlock(scope: !633, file: !37, line: 1089, column: 12)
!917 = !DILocation(line: 1090, column: 13, scope: !918)
!918 = distinct !DILexicalBlock(scope: !916, file: !37, line: 1089, column: 18)
!919 = !DILocation(line: 1091, column: 13, scope: !918)
!920 = !DILocation(line: 1092, column: 13, scope: !918)
!921 = !DILocation(line: 1093, column: 13, scope: !918)
!922 = !DILocation(line: 1094, column: 9, scope: !918)
!923 = !DILocation(line: 1095, column: 9, scope: !633)
!924 = !DILocation(line: 1096, column: 9, scope: !633)
!925 = !DILocation(line: 1097, column: 13, scope: !926)
!926 = distinct !DILexicalBlock(scope: !633, file: !37, line: 1097, column: 13)
!927 = !DILocation(line: 1097, column: 13, scope: !926, atomGroup: 7, atomRank: 2)
!928 = !DILocation(line: 1097, column: 13, scope: !926, atomGroup: 7, atomRank: 1)
!929 = !DILocation(line: 1100, column: 9, scope: !633)
!930 = !DILocation(line: 1103, column: 5, scope: !536)
!931 = !DILocation(line: 1104, column: 15, scope: !536, atomGroup: 10, atomRank: 1)
!932 = !DILocation(line: 1104, column: 20, scope: !536)
!933 = !DILocation(line: 1105, column: 18, scope: !536, atomGroup: 11, atomRank: 1)
!934 = !DILocation(line: 1107, column: 5, scope: !536)
!935 = !DILocation(line: 1108, column: 5, scope: !536)
!936 = !DILocation(line: 1109, column: 17, scope: !536)
!937 = !DILocation(line: 1109, column: 17, scope: !536, atomGroup: 13, atomRank: 2)
!938 = !DILocation(line: 1110, column: 1, scope: !536)
!939 = !DILocation(line: 1109, column: 5, scope: !536, atomGroup: 13, atomRank: 1)
!940 = !DISubprogram(name: "Adx_StopAll", scope: !6, file: !6, line: 50, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubroutineType(types: !942)
!942 = !{null}
!943 = !DISubprogram(name: "ShenSave_Run", scope: !37, file: !37, line: 71, type: !537, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!944 = !DISubprogram(name: "sceGsSyncPath", scope: !37, file: !37, line: 19, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!945 = !DISubroutineType(types: !946)
!946 = !{!26, !26, !30}
!947 = !DISubprogram(name: "Heap_Free", scope: !948, file: !948, line: 24, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!948 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!949 = !DISubroutineType(types: !950)
!950 = !{null, !529}
!951 = distinct !DISubprogram(name: "ShenList_Free", scope: !37, file: !37, line: 120, type: !952, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !955, keyInstructions: true)
!952 = !DISubroutineType(types: !953)
!953 = !{null, !954}
!954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !612, size: 64)
!955 = !{!956, !957, !958}
!956 = !DILocalVariable(name: "head", arg: 1, scope: !951, file: !37, line: 120, type: !954)
!957 = !DILocalVariable(name: "node", scope: !951, file: !37, line: 121, type: !626)
!958 = !DILocalVariable(name: "next", scope: !951, file: !37, line: 122, type: !626)
!959 = !DILocation(line: 0, scope: !951)
!960 = !DILocation(line: 121, column: 44, scope: !951)
!961 = !DILocation(line: 121, column: 44, scope: !951, atomGroup: 1, atomRank: 2)
!962 = !DILocation(line: 124, column: 18, scope: !951)
!963 = !DILocation(line: 124, column: 21, scope: !951, atomGroup: 252, atomRank: 1)
!964 = !DILocation(line: 124, column: 5, scope: !951, atomGroup: 253, atomRank: 1)
!965 = !DILocation(line: 125, column: 22, scope: !966)
!966 = distinct !DILexicalBlock(scope: !951, file: !37, line: 124, column: 27)
!967 = !DILocation(line: 125, column: 22, scope: !966, atomGroup: 4, atomRank: 2)
!968 = !DILocation(line: 126, column: 19, scope: !966)
!969 = !DILocation(line: 126, column: 9, scope: !966)
!970 = !DILocation(line: 124, column: 21, scope: !951, atomGroup: 2, atomRank: 1)
!971 = !DILocation(line: 124, column: 5, scope: !951, atomGroup: 3, atomRank: 1)
!972 = distinct !{!972, !973, !974}
!973 = !DILocation(line: 124, column: 5, scope: !951)
!974 = !DILocation(line: 128, column: 5, scope: !951)
!975 = !DILocation(line: 129, column: 1, scope: !951, atomGroup: 6, atomRank: 1)
!976 = distinct !DISubprogram(name: "ShenList_Build", scope: !37, file: !37, line: 132, type: !977, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !979, keyInstructions: true)
!977 = !DISubroutineType(types: !978)
!978 = !{null, !954, !22}
!979 = !{!980, !981, !982, !983, !984, !985, !986, !987}
!980 = !DILocalVariable(name: "head", arg: 1, scope: !976, file: !37, line: 132, type: !954)
!981 = !DILocalVariable(name: "count", arg: 2, scope: !976, file: !37, line: 132, type: !22)
!982 = !DILocalVariable(name: "i", scope: !976, file: !37, line: 133, type: !22)
!983 = !DILocalVariable(name: "cur", scope: !976, file: !37, line: 134, type: !626)
!984 = !DILocalVariable(name: "n", scope: !976, file: !37, line: 135, type: !26)
!985 = !DILocalVariable(name: "prev", scope: !976, file: !37, line: 136, type: !626)
!986 = !DILocalVariable(name: "first", scope: !976, file: !37, line: 137, type: !626)
!987 = !DILocalVariable(name: "node", scope: !976, file: !37, line: 138, type: !626)
!988 = !DILocation(line: 0, scope: !976)
!989 = !DILocation(line: 141, column: 11, scope: !976, atomGroup: 2, atomRank: 2)
!990 = !DILocation(line: 142, column: 13, scope: !976, atomGroup: 3, atomRank: 1)
!991 = !DILocation(line: 147, column: 14, scope: !992, atomGroup: 61, atomRank: 1)
!992 = distinct !DILexicalBlock(scope: !976, file: !37, line: 147, column: 5)
!993 = !DILocation(line: 147, column: 5, scope: !976, atomGroup: 62, atomRank: 1)
!994 = !DILocation(line: 147, column: 5, scope: !976)
!995 = !DILocation(line: 148, column: 16, scope: !996, atomGroup: 10, atomRank: 3)
!996 = distinct !DILexicalBlock(scope: !992, file: !37, line: 147, column: 28)
!997 = !DILocation(line: 148, column: 16, scope: !996, atomGroup: 10, atomRank: 2)
!998 = !DILocation(line: 149, column: 9, scope: !996)
!999 = !DILocation(line: 150, column: 10, scope: !996, atomGroup: 11, atomRank: 2)
!1000 = !DILocation(line: 151, column: 18, scope: !996, atomGroup: 12, atomRank: 1)
!1001 = !DILocation(line: 152, column: 14, scope: !996)
!1002 = !DILocation(line: 152, column: 19, scope: !996, atomGroup: 13, atomRank: 1)
!1003 = !DILocation(line: 153, column: 14, scope: !996)
!1004 = !DILocation(line: 153, column: 19, scope: !996, atomGroup: 14, atomRank: 1)
!1005 = !DILocation(line: 147, column: 24, scope: !992, atomGroup: 18, atomRank: 2)
!1006 = !DILocation(line: 147, column: 14, scope: !992, atomGroup: 8, atomRank: 1)
!1007 = !DILocation(line: 147, column: 5, scope: !976, atomGroup: 9, atomRank: 1)
!1008 = distinct !{!1008, !994, !1009, !1010}
!1009 = !DILocation(line: 158, column: 5, scope: !976)
!1010 = !{!"llvm.loop.peeled.count", i32 1}
!1011 = !DILocation(line: 155, column: 15, scope: !1012, atomGroup: 68, atomRank: 2)
!1012 = distinct !DILexicalBlock(scope: !996, file: !37, line: 155, column: 13)
!1013 = !DILocation(line: 159, column: 12, scope: !976)
!1014 = !DILocation(line: 148, column: 16, scope: !996, atomGroup: 63, atomRank: 3)
!1015 = !DILocation(line: 148, column: 16, scope: !996, atomGroup: 63, atomRank: 2)
!1016 = !DILocation(line: 151, column: 18, scope: !996, atomGroup: 65, atomRank: 1)
!1017 = !DILocation(line: 152, column: 19, scope: !996, atomGroup: 66, atomRank: 1)
!1018 = !DILocation(line: 153, column: 19, scope: !996, atomGroup: 67, atomRank: 1)
!1019 = !DILocation(line: 155, column: 15, scope: !1012)
!1020 = !DILocation(line: 159, column: 17, scope: !976, atomGroup: 20, atomRank: 1)
!1021 = !DILocation(line: 160, column: 11, scope: !976)
!1022 = !DILocation(line: 160, column: 16, scope: !976, atomGroup: 21, atomRank: 1)
!1023 = !DILocation(line: 161, column: 11, scope: !976)
!1024 = !DILocation(line: 161, column: 16, scope: !976, atomGroup: 22, atomRank: 1)
!1025 = !DILocation(line: 162, column: 1, scope: !976, atomGroup: 23, atomRank: 1)
!1026 = !DISubprogram(name: "Heap_Alloc", scope: !948, file: !948, line: 23, type: !1027, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1027 = !DISubroutineType(types: !1028)
!1028 = !{!529, !26, !22, !26, !26}
!1029 = !DISubprogram(name: "memset", scope: !37, file: !37, line: 17, type: !1030, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1030 = !DISubroutineType(types: !1031)
!1031 = !{!529, !529, !26, !22}
!1032 = distinct !DISubprogram(name: "ShenList_Find", scope: !37, file: !37, line: 165, type: !1033, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1035, keyInstructions: true)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{!954, !954, !26}
!1035 = !{!1036, !1037, !1038}
!1036 = !DILocalVariable(name: "head", arg: 1, scope: !1032, file: !37, line: 165, type: !954)
!1037 = !DILocalVariable(name: "no", arg: 2, scope: !1032, file: !37, line: 165, type: !26)
!1038 = !DILocalVariable(name: "node", scope: !1032, file: !37, line: 166, type: !626)
!1039 = !DILocation(line: 0, scope: !1032)
!1040 = !DILocation(line: 166, column: 38, scope: !1032, atomGroup: 1, atomRank: 2)
!1041 = !DILocation(line: 168, column: 12, scope: !1042, atomGroup: 2, atomRank: 2)
!1042 = distinct !DILexicalBlock(scope: !1032, file: !37, line: 168, column: 9)
!1043 = !DILocation(line: 168, column: 16, scope: !1042, atomGroup: 2, atomRank: 1)
!1044 = !DILocation(line: 168, column: 25, scope: !1042)
!1045 = !DILocation(line: 168, column: 31, scope: !1042)
!1046 = !DILocation(line: 168, column: 34, scope: !1042, atomGroup: 3, atomRank: 2)
!1047 = !DILocation(line: 168, column: 16, scope: !1042, atomGroup: 3, atomRank: 1)
!1048 = !DILocation(line: 171, column: 15, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1032, file: !37, line: 171, column: 9)
!1050 = !DILocation(line: 171, column: 18, scope: !1049, atomGroup: 5, atomRank: 2)
!1051 = !DILocation(line: 171, column: 18, scope: !1049, atomGroup: 5, atomRank: 1)
!1052 = !DILocation(line: 173, column: 26, scope: !1053)
!1053 = distinct !DILexicalBlock(scope: !1054, file: !37, line: 172, column: 12)
!1054 = distinct !DILexicalBlock(scope: !1049, file: !37, line: 171, column: 25)
!1055 = !DILocation(line: 173, column: 26, scope: !1053, atomGroup: 6, atomRank: 2)
!1056 = !DILocation(line: 174, column: 24, scope: !1054)
!1057 = !DILocation(line: 174, column: 27, scope: !1054, atomGroup: 7, atomRank: 1)
!1058 = !DILocation(line: 174, column: 9, scope: !1053, atomGroup: 8, atomRank: 1)
!1059 = distinct !{!1059, !1060, !1061}
!1060 = !DILocation(line: 172, column: 9, scope: !1054)
!1061 = !DILocation(line: 174, column: 32, scope: !1054)
!1062 = !DILocation(line: 176, column: 12, scope: !1032, atomGroup: 9, atomRank: 2)
!1063 = !DILocation(line: 177, column: 1, scope: !1032, atomGroup: 10, atomRank: 1)
!1064 = distinct !DISubprogram(name: "ShenList_StepWish", scope: !37, file: !37, line: 180, type: !1065, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1068, keyInstructions: true)
!1065 = !DISubroutineType(types: !1066)
!1066 = !{!1067, !954, !26}
!1067 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !617, size: 64)
!1068 = !{!1069, !1070, !1071, !1072}
!1069 = !DILocalVariable(name: "node", arg: 1, scope: !1064, file: !37, line: 180, type: !954)
!1070 = !DILocalVariable(name: "steps", arg: 2, scope: !1064, file: !37, line: 180, type: !26)
!1071 = !DILocalVariable(name: "dir", scope: !1064, file: !37, line: 181, type: !26)
!1072 = !DILocalVariable(name: "i", scope: !1064, file: !37, line: 182, type: !26)
!1073 = !DILocation(line: 0, scope: !1064)
!1074 = !DILocation(line: 184, column: 15, scope: !1075, atomGroup: 3, atomRank: 2)
!1075 = distinct !DILexicalBlock(scope: !1064, file: !37, line: 184, column: 9)
!1076 = !DILocation(line: 184, column: 15, scope: !1075, atomGroup: 3, atomRank: 1)
!1077 = !DILocation(line: 187, column: 15, scope: !1078, atomGroup: 5, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !1064, file: !37, line: 187, column: 9)
!1079 = !DILocation(line: 187, column: 15, scope: !1078, atomGroup: 5, atomRank: 1)
!1080 = !DILocation(line: 190, column: 5, scope: !1064)
!1081 = !DILocation(line: 190, column: 5, scope: !1064, atomGroup: 250, atomRank: 1)
!1082 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 9, atomRank: 1)
!1083 = distinct !DILexicalBlock(scope: !1084, file: !37, line: 191, column: 13)
!1084 = distinct !DILexicalBlock(scope: !1085, file: !37, line: 190, column: 29)
!1085 = distinct !DILexicalBlock(scope: !1064, file: !37, line: 190, column: 5)
!1086 = !DILocation(line: 0, scope: !1083)
!1087 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 353, atomRank: 1)
!1088 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 357, atomRank: 1)
!1089 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 361, atomRank: 1)
!1090 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 365, atomRank: 1)
!1091 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 369, atomRank: 1)
!1092 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 373, atomRank: 1)
!1093 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 377, atomRank: 1)
!1094 = !DILocation(line: 190, column: 5, scope: !1064, atomGroup: 380, atomRank: 1)
!1095 = distinct !{!1095, !1080, !1096}
!1096 = !DILocation(line: 196, column: 5, scope: !1064)
!1097 = !DILocation(line: 190, column: 5, scope: !1064, atomGroup: 8, atomRank: 1)
!1098 = !DILocation(line: 191, column: 17, scope: !1083, atomGroup: 349, atomRank: 1)
!1099 = !DILocation(line: 190, column: 5, scope: !1064, atomGroup: 352, atomRank: 1)
!1100 = distinct !{!1100, !1101}
!1101 = !{!"llvm.loop.unroll.disable"}
!1102 = !DILocation(line: 198, column: 1, scope: !1064, atomGroup: 16, atomRank: 1)
!1103 = distinct !DISubprogram(name: "ShenList_Step", scope: !37, file: !37, line: 201, type: !1033, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1104, keyInstructions: true)
!1104 = !{!1105, !1106, !1107, !1108}
!1105 = !DILocalVariable(name: "node", arg: 1, scope: !1103, file: !37, line: 201, type: !954)
!1106 = !DILocalVariable(name: "steps", arg: 2, scope: !1103, file: !37, line: 201, type: !26)
!1107 = !DILocalVariable(name: "dir", scope: !1103, file: !37, line: 202, type: !26)
!1108 = !DILocalVariable(name: "i", scope: !1103, file: !37, line: 203, type: !26)
!1109 = !DILocation(line: 0, scope: !1103)
!1110 = !DILocation(line: 205, column: 15, scope: !1111, atomGroup: 3, atomRank: 2)
!1111 = distinct !DILexicalBlock(scope: !1103, file: !37, line: 205, column: 9)
!1112 = !DILocation(line: 205, column: 15, scope: !1111, atomGroup: 3, atomRank: 1)
!1113 = !DILocation(line: 208, column: 15, scope: !1114, atomGroup: 5, atomRank: 2)
!1114 = distinct !DILexicalBlock(scope: !1103, file: !37, line: 208, column: 9)
!1115 = !DILocation(line: 208, column: 15, scope: !1114, atomGroup: 5, atomRank: 1)
!1116 = !DILocation(line: 211, column: 5, scope: !1103)
!1117 = !DILocation(line: 211, column: 5, scope: !1103, atomGroup: 234, atomRank: 1)
!1118 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 9, atomRank: 1)
!1119 = distinct !DILexicalBlock(scope: !1120, file: !37, line: 212, column: 13)
!1120 = distinct !DILexicalBlock(scope: !1121, file: !37, line: 211, column: 29)
!1121 = distinct !DILexicalBlock(scope: !1103, file: !37, line: 211, column: 5)
!1122 = !DILocation(line: 0, scope: !1119)
!1123 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 385, atomRank: 1)
!1124 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 389, atomRank: 1)
!1125 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 393, atomRank: 1)
!1126 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 397, atomRank: 1)
!1127 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 401, atomRank: 1)
!1128 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 405, atomRank: 1)
!1129 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 409, atomRank: 1)
!1130 = !DILocation(line: 211, column: 5, scope: !1103, atomGroup: 412, atomRank: 1)
!1131 = distinct !{!1131, !1116, !1132}
!1132 = !DILocation(line: 217, column: 5, scope: !1103)
!1133 = !DILocation(line: 211, column: 5, scope: !1103, atomGroup: 8, atomRank: 1)
!1134 = !DILocation(line: 212, column: 17, scope: !1119, atomGroup: 381, atomRank: 1)
!1135 = !DILocation(line: 211, column: 5, scope: !1103, atomGroup: 384, atomRank: 1)
!1136 = distinct !{!1136, !1101}
!1137 = !DILocation(line: 219, column: 1, scope: !1103, atomGroup: 16, atomRank: 1)
!1138 = distinct !DISubprogram(name: "Port_SpaceWishChosen", scope: !37, file: !37, line: 228, type: !1139, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1139 = !DISubroutineType(types: !1140)
!1140 = !{!27}
!1141 = !DILocation(line: 228, column: 39, scope: !1138)
!1142 = !DILocation(line: 228, column: 49, scope: !1138, atomGroup: 1, atomRank: 3)
!1143 = !DILocation(line: 228, column: 49, scope: !1138, atomGroup: 1, atomRank: 2)
!1144 = !DILocation(line: 228, column: 32, scope: !1138, atomGroup: 1, atomRank: 1)
!1145 = distinct !DISubprogram(name: "Port_WishCharaOpen", scope: !37, file: !37, line: 241, type: !1146, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1148, keyInstructions: true)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!27, !27}
!1148 = !{!1149, !1150}
!1149 = !DILocalVariable(name: "id", arg: 1, scope: !1145, file: !37, line: 241, type: !27)
!1150 = !DILocalVariable(name: "bit", scope: !1145, file: !37, line: 242, type: !27)
!1151 = !DILocation(line: 0, scope: !1145)
!1152 = !DILocation(line: 242, column: 13, scope: !1145, atomGroup: 1, atomRank: 2)
!1153 = !DILocation(line: 243, column: 15, scope: !1145, atomGroup: 3, atomRank: 2)
!1154 = !DILocation(line: 243, column: 18, scope: !1145, atomGroup: 3, atomRank: 1)
!1155 = !DILocation(line: 243, column: 36, scope: !1145)
!1156 = !DILocation(line: 243, column: 36, scope: !1145, atomGroup: 5, atomRank: 2)
!1157 = !DILocation(line: 243, column: 68, scope: !1145, atomGroup: 5, atomRank: 1)
!1158 = !DILocation(line: 243, column: 76, scope: !1145)
!1159 = !DILocation(line: 243, column: 88, scope: !1145)
!1160 = !DILocation(line: 243, column: 106, scope: !1145)
!1161 = !DILocation(line: 243, column: 73, scope: !1145)
!1162 = !DILocation(line: 243, column: 128, scope: !1145)
!1163 = !DILocation(line: 243, column: 118, scope: !1145)
!1164 = !DILocation(line: 243, column: 68, scope: !1145, atomGroup: 6, atomRank: 2)
!1165 = !DILocation(line: 243, column: 68, scope: !1145)
!1166 = !DILocation(line: 243, column: 5, scope: !1145, atomGroup: 6, atomRank: 1)
!1167 = distinct !DISubprogram(name: "Wish_CharBit", scope: !37, file: !37, line: 229, type: !1146, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1168, keyInstructions: true)
!1168 = !{!1169}
!1169 = !DILocalVariable(name: "id", arg: 1, scope: !1167, file: !37, line: 229, type: !27)
!1170 = !DILocation(line: 0, scope: !1167)
!1171 = !DILocation(line: 230, column: 5, scope: !1167, atomGroup: 1, atomRank: 1)
!1172 = !DILocation(line: 232, column: 41, scope: !1173, atomGroup: 3, atomRank: 1)
!1173 = distinct !DILexicalBlock(scope: !1167, file: !37, line: 230, column: 15)
!1174 = !DILocation(line: 233, column: 50, scope: !1173, atomGroup: 4, atomRank: 1)
!1175 = !DILocation(line: 234, column: 50, scope: !1173, atomGroup: 5, atomRank: 1)
!1176 = !DILocation(line: 235, column: 14, scope: !1173, atomGroup: 6, atomRank: 1)
!1177 = !DILocation(line: 236, column: 14, scope: !1173, atomGroup: 7, atomRank: 1)
!1178 = !DILocation(line: 237, column: 14, scope: !1173, atomGroup: 8, atomRank: 1)
!1179 = !DILocation(line: 238, column: 13, scope: !1173, atomGroup: 9, atomRank: 1)
!1180 = !DILocation(line: 0, scope: !1173)
!1181 = !DILocation(line: 240, column: 1, scope: !1167, atomGroup: 10, atomRank: 1)
!1182 = !DISubprogram(name: "getenv", scope: !37, file: !37, line: 222, type: !1183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{!1185, !1186}
!1185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!1186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!1187 = distinct !DISubprogram(name: "Port_WishStageOpen", scope: !37, file: !37, line: 245, type: !1146, scopeLine: 245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1188, keyInstructions: true)
!1188 = !{!1189, !1190, !1191}
!1189 = !DILocalVariable(name: "id", arg: 1, scope: !1187, file: !37, line: 245, type: !27)
!1190 = !DILocalVariable(name: "i", scope: !1187, file: !37, line: 246, type: !27)
!1191 = !DILocalVariable(name: "file", scope: !1187, file: !37, line: 248, type: !188)
!1192 = !DILocation(line: 0, scope: !1187)
!1193 = !DILocation(line: 247, column: 9, scope: !1194)
!1194 = distinct !DILexicalBlock(scope: !1187, file: !37, line: 247, column: 8)
!1195 = !DILocation(line: 247, column: 9, scope: !1194, atomGroup: 1, atomRank: 2)
!1196 = !DILocation(line: 247, column: 19, scope: !1194, atomGroup: 1, atomRank: 1)
!1197 = !DILocation(line: 247, column: 23, scope: !1194)
!1198 = !DILocation(line: 247, column: 23, scope: !1194, atomGroup: 2, atomRank: 2)
!1199 = !DILocation(line: 247, column: 19, scope: !1194, atomGroup: 2, atomRank: 1)
!1200 = !DILocation(line: 248, column: 38, scope: !1187, atomGroup: 4, atomRank: 3)
!1201 = !DILocation(line: 249, column: 25, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !1203, file: !37, line: 249, column: 24)
!1203 = distinct !DILexicalBlock(scope: !1187, file: !37, line: 249, column: 5)
!1204 = !DILocation(line: 249, column: 25, scope: !1202, atomGroup: 8, atomRank: 2)
!1205 = !DILocation(line: 249, column: 24, scope: !1202, atomGroup: 8, atomRank: 1)
!1206 = !DILocation(line: 249, column: 60, scope: !1202)
!1207 = !DILocation(line: 249, column: 71, scope: !1202)
!1208 = !DILocation(line: 249, column: 96, scope: !1202, atomGroup: 9, atomRank: 2)
!1209 = !DILocation(line: 249, column: 52, scope: !1202, atomGroup: 9, atomRank: 1)
!1210 = !DILocation(line: 249, column: 25, scope: !1202, atomGroup: 257, atomRank: 2)
!1211 = !DILocation(line: 249, column: 24, scope: !1202, atomGroup: 257, atomRank: 1)
!1212 = !DILocation(line: 249, column: 25, scope: !1202, atomGroup: 261, atomRank: 2)
!1213 = !DILocation(line: 249, column: 24, scope: !1202, atomGroup: 261, atomRank: 1)
!1214 = !DILocation(line: 249, column: 25, scope: !1202, atomGroup: 265, atomRank: 2)
!1215 = !DILocation(line: 249, column: 24, scope: !1202, atomGroup: 265, atomRank: 1)
!1216 = !DILocation(line: 251, column: 1, scope: !1187, atomGroup: 13, atomRank: 1)
!1217 = !DISubprogram(name: "PortStages_File", scope: !1218, file: !1218, line: 16, type: !1219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1218 = !DIFile(filename: "port/include/plat_stages.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1219 = !DISubroutineType(types: !1220)
!1220 = !{!1186, !27}
!1221 = !DISubprogram(name: "strcmp", scope: !37, file: !37, line: 225, type: !1222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{!27, !1186, !1186}
!1224 = distinct !DISubprogram(name: "Port_UnlockContentAllowed", scope: !37, file: !37, line: 256, type: !1139, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1225 = !DILocation(line: 256, column: 44, scope: !1224)
!1226 = !DILocation(line: 256, column: 53, scope: !1224, atomGroup: 2, atomRank: 2)
!1227 = !DILocation(line: 256, column: 56, scope: !1224, atomGroup: 2, atomRank: 1)
!1228 = !DILocation(line: 256, column: 59, scope: !1224)
!1229 = !DILocation(line: 256, column: 58, scope: !1224)
!1230 = !DILocation(line: 256, column: 56, scope: !1224, atomGroup: 1, atomRank: 2)
!1231 = !DILocation(line: 0, scope: !1224)
!1232 = !DILocation(line: 256, column: 37, scope: !1224, atomGroup: 1, atomRank: 1)
!1233 = !DISubprogram(name: "Port_NetSession", scope: !37, file: !37, line: 253, type: !1139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1234 = distinct !DISubprogram(name: "Port_UnlockContentAll", scope: !37, file: !37, line: 257, type: !1139, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1235, keyInstructions: true)
!1235 = !{!1236, !1237}
!1236 = !DILocalVariable(name: "i", scope: !1234, file: !37, line: 258, type: !27)
!1237 = !DILocalVariable(name: "bit", scope: !1234, file: !37, line: 258, type: !27)
!1238 = !DILocation(line: 256, column: 44, scope: !1224, inlinedAt: !1239)
!1239 = distinct !DILocation(line: 259, column: 9, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 259, column: 8)
!1241 = !DILocation(line: 256, column: 53, scope: !1224, inlinedAt: !1239, atomGroup: 2, atomRank: 2)
!1242 = !DILocation(line: 256, column: 56, scope: !1224, inlinedAt: !1239, atomGroup: 2, atomRank: 1)
!1243 = !DILocation(line: 256, column: 59, scope: !1224, inlinedAt: !1239)
!1244 = !DILocation(line: 256, column: 58, scope: !1224, inlinedAt: !1239)
!1245 = !DILocation(line: 259, column: 8, scope: !1240, atomGroup: 1, atomRank: 1)
!1246 = !DILocation(line: 0, scope: !1234)
!1247 = !DILocation(line: 260, column: 59, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 260, column: 5)
!1249 = !DILocation(line: 260, column: 55, scope: !1248)
!1250 = !DILocation(line: 260, column: 23, scope: !1248)
!1251 = !DILocation(line: 260, column: 34, scope: !1248)
!1252 = !DILocation(line: 260, column: 45, scope: !1248)
!1253 = !DILocation(line: 260, column: 49, scope: !1248)
!1254 = !DILocation(line: 260, column: 49, scope: !1248, atomGroup: 6, atomRank: 2)
!1255 = !DILocation(line: 260, column: 49, scope: !1248, atomGroup: 6, atomRank: 1)
!1256 = !DILocation(line: 260, column: 14, scope: !1248, atomGroup: 4, atomRank: 1)
!1257 = !DILocation(line: 260, column: 5, scope: !1234, atomGroup: 5, atomRank: 1)
!1258 = distinct !{!1258, !1259, !1260}
!1259 = !DILocation(line: 260, column: 5, scope: !1234)
!1260 = !DILocation(line: 260, column: 62, scope: !1234)
!1261 = !DILocation(line: 260, column: 49, scope: !1248, atomGroup: 413, atomRank: 2)
!1262 = !DILocation(line: 260, column: 49, scope: !1248, atomGroup: 413, atomRank: 1)
!1263 = !DILocation(line: 260, column: 20, scope: !1248, atomGroup: 414, atomRank: 2)
!1264 = !DILocation(line: 260, column: 5, scope: !1234, atomGroup: 416, atomRank: 1)
!1265 = !DILocation(line: 261, column: 46, scope: !1266, atomGroup: 12, atomRank: 2)
!1266 = distinct !DILexicalBlock(scope: !1267, file: !37, line: 261, column: 32)
!1267 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 261, column: 5)
!1268 = !DILocation(line: 261, column: 46, scope: !1266, atomGroup: 12, atomRank: 1)
!1269 = !DILocation(line: 261, column: 32, scope: !1266)
!1270 = !DILocation(line: 261, column: 78, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1266, file: !37, line: 261, column: 50)
!1272 = !DILocation(line: 261, column: 55, scope: !1271, atomGroup: 13, atomRank: 2)
!1273 = !DILocation(line: 261, column: 91, scope: !1274, atomGroup: 14, atomRank: 2)
!1274 = distinct !DILexicalBlock(scope: !1271, file: !37, line: 261, column: 88)
!1275 = !DILocation(line: 261, column: 91, scope: !1274, atomGroup: 14, atomRank: 1)
!1276 = !DILocation(line: 261, column: 135, scope: !1274)
!1277 = !DILocation(line: 261, column: 129, scope: !1274)
!1278 = !DILocation(line: 261, column: 95, scope: !1274)
!1279 = !DILocation(line: 261, column: 106, scope: !1274)
!1280 = !DILocation(line: 261, column: 119, scope: !1274)
!1281 = !DILocation(line: 261, column: 123, scope: !1274)
!1282 = !DILocation(line: 261, column: 123, scope: !1274, atomGroup: 15, atomRank: 2)
!1283 = !DILocation(line: 261, column: 123, scope: !1274, atomGroup: 15, atomRank: 1)
!1284 = !DILocation(line: 261, column: 26, scope: !1267, atomGroup: 16, atomRank: 2)
!1285 = !DILocation(line: 261, column: 14, scope: !1267, atomGroup: 10, atomRank: 1)
!1286 = !DILocation(line: 261, column: 5, scope: !1234, atomGroup: 11, atomRank: 1)
!1287 = distinct !{!1287, !1288, !1289}
!1288 = !DILocation(line: 261, column: 5, scope: !1234)
!1289 = !DILocation(line: 261, column: 140, scope: !1234)
!1290 = !DILocation(line: 262, column: 48, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 262, column: 5)
!1292 = !DILocation(line: 262, column: 22, scope: !1291)
!1293 = !DILocation(line: 262, column: 33, scope: !1291)
!1294 = !DILocation(line: 262, column: 42, scope: !1291)
!1295 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 21, atomRank: 2)
!1296 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 21, atomRank: 1)
!1297 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 417, atomRank: 2)
!1298 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 417, atomRank: 1)
!1299 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 421, atomRank: 2)
!1300 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 421, atomRank: 1)
!1301 = !DILocation(line: 262, column: 14, scope: !1291, atomGroup: 423, atomRank: 1)
!1302 = !DILocation(line: 262, column: 5, scope: !1234, atomGroup: 424, atomRank: 1)
!1303 = distinct !{!1303, !1304, !1305}
!1304 = !DILocation(line: 262, column: 5, scope: !1234)
!1305 = !DILocation(line: 262, column: 50, scope: !1234)
!1306 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 425, atomRank: 2)
!1307 = !DILocation(line: 262, column: 42, scope: !1291, atomGroup: 425, atomRank: 1)
!1308 = !DILocation(line: 262, column: 19, scope: !1291, atomGroup: 426, atomRank: 2)
!1309 = !DILocation(line: 262, column: 5, scope: !1234, atomGroup: 428, atomRank: 1)
!1310 = !DILocation(line: 263, column: 21, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 263, column: 5)
!1312 = !DILocation(line: 263, column: 32, scope: !1311)
!1313 = !DILocation(line: 263, column: 41, scope: !1311)
!1314 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 27, atomRank: 2)
!1315 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 27, atomRank: 1)
!1316 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 282, atomRank: 2)
!1317 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 282, atomRank: 1)
!1318 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 286, atomRank: 2)
!1319 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 286, atomRank: 1)
!1320 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 290, atomRank: 2)
!1321 = !DILocation(line: 263, column: 41, scope: !1311, atomGroup: 290, atomRank: 1)
!1322 = !DILocation(line: 264, column: 5, scope: !1234)
!1323 = !DILocation(line: 264, column: 16, scope: !1234)
!1324 = !DILocation(line: 264, column: 23, scope: !1234)
!1325 = !DILocation(line: 264, column: 23, scope: !1234, atomGroup: 30, atomRank: 2)
!1326 = !DILocation(line: 264, column: 23, scope: !1234, atomGroup: 30, atomRank: 1)
!1327 = !DILocation(line: 265, column: 5, scope: !1234, atomGroup: 279, atomRank: 1)
!1328 = !DILocation(line: 265, column: 23, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 265, column: 5)
!1330 = !DILocation(line: 265, column: 34, scope: !1329)
!1331 = !DILocation(line: 265, column: 41, scope: !1329)
!1332 = !DILocation(line: 265, column: 41, scope: !1329, atomGroup: 34, atomRank: 3)
!1333 = !DILocation(line: 265, column: 41, scope: !1329, atomGroup: 34, atomRank: 1)
!1334 = !DILocation(line: 265, column: 41, scope: !1329, atomGroup: 429, atomRank: 3)
!1335 = !DILocation(line: 265, column: 41, scope: !1329, atomGroup: 429, atomRank: 1)
!1336 = !DILocation(line: 265, column: 20, scope: !1329, atomGroup: 430, atomRank: 2)
!1337 = !DILocation(line: 265, column: 14, scope: !1329, atomGroup: 431, atomRank: 1)
!1338 = !DILocation(line: 265, column: 5, scope: !1234, atomGroup: 432, atomRank: 1)
!1339 = distinct !{!1339, !1340, !1341}
!1340 = !DILocation(line: 265, column: 5, scope: !1234)
!1341 = !DILocation(line: 265, column: 43, scope: !1234)
!1342 = !DILocation(line: 266, column: 22, scope: !1343)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !37, line: 266, column: 21)
!1344 = distinct !DILexicalBlock(scope: !1234, file: !37, line: 266, column: 5)
!1345 = !DILocation(line: 266, column: 33, scope: !1343)
!1346 = !DILocation(line: 266, column: 46, scope: !1343)
!1347 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 40, atomRank: 2)
!1348 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 40, atomRank: 1)
!1349 = !DILocation(line: 266, column: 50, scope: !1343)
!1350 = !DILocation(line: 266, column: 69, scope: !1343)
!1351 = !DILocation(line: 266, column: 75, scope: !1343)
!1352 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 41, atomRank: 2)
!1353 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 41, atomRank: 1)
!1354 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 294, atomRank: 2)
!1355 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 294, atomRank: 1)
!1356 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 295, atomRank: 2)
!1357 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 295, atomRank: 1)
!1358 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 299, atomRank: 2)
!1359 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 299, atomRank: 1)
!1360 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 300, atomRank: 2)
!1361 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 300, atomRank: 1)
!1362 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 304, atomRank: 2)
!1363 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 304, atomRank: 1)
!1364 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 305, atomRank: 2)
!1365 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 305, atomRank: 1)
!1366 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 309, atomRank: 2)
!1367 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 309, atomRank: 1)
!1368 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 310, atomRank: 2)
!1369 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 310, atomRank: 1)
!1370 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 314, atomRank: 2)
!1371 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 314, atomRank: 1)
!1372 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 315, atomRank: 2)
!1373 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 315, atomRank: 1)
!1374 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 319, atomRank: 2)
!1375 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 319, atomRank: 1)
!1376 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 320, atomRank: 2)
!1377 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 320, atomRank: 1)
!1378 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 324, atomRank: 2)
!1379 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 324, atomRank: 1)
!1380 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 325, atomRank: 2)
!1381 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 325, atomRank: 1)
!1382 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 329, atomRank: 2)
!1383 = !DILocation(line: 266, column: 46, scope: !1343, atomGroup: 329, atomRank: 1)
!1384 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 330, atomRank: 2)
!1385 = !DILocation(line: 266, column: 75, scope: !1343, atomGroup: 330, atomRank: 1)
!1386 = !DILocation(line: 267, column: 5, scope: !1234)
!1387 = !DILocation(line: 268, column: 5, scope: !1234)
!1388 = !DILocation(line: 269, column: 5, scope: !1234, atomGroup: 44, atomRank: 1)
!1389 = !DILocation(line: 270, column: 1, scope: !1234, atomGroup: 45, atomRank: 1)
!1390 = !DISubprogram(name: "Port_SettingSave", scope: !37, file: !37, line: 255, type: !1391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = !DISubroutineType(types: !1392)
!1392 = !{null, !1186, !27}
!1393 = !DISubprogram(name: "Port_SettingsWrite", scope: !37, file: !37, line: 255, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1394 = distinct !DISubprogram(name: "Port_WishCodeMask", scope: !37, file: !37, line: 272, type: !1139, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1395, keyInstructions: true)
!1395 = !{!1396, !1397}
!1396 = !DILocalVariable(name: "mask", scope: !1394, file: !37, line: 274, type: !27)
!1397 = !DILocalVariable(name: "i", scope: !1394, file: !37, line: 275, type: !27)
!1398 = !DILocation(line: 273, column: 8, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1394, file: !37, line: 273, column: 8)
!1400 = !DILocation(line: 273, column: 8, scope: !1399, atomGroup: 1, atomRank: 2)
!1401 = !DILocation(line: 273, column: 8, scope: !1399, atomGroup: 1, atomRank: 1)
!1402 = !DILocation(line: 0, scope: !1394)
!1403 = !DILocation(line: 276, column: 12, scope: !1404)
!1404 = distinct !DILexicalBlock(scope: !1405, file: !37, line: 276, column: 12)
!1405 = distinct !DILexicalBlock(scope: !1394, file: !37, line: 275, column: 5)
!1406 = !DILocation(line: 276, column: 26, scope: !1404, atomGroup: 7, atomRank: 2)
!1407 = !DILocation(line: 276, column: 30, scope: !1404, atomGroup: 7, atomRank: 1)
!1408 = !DILocation(line: 276, column: 33, scope: !1404)
!1409 = !DILocation(line: 276, column: 33, scope: !1404, atomGroup: 8, atomRank: 2)
!1410 = !DILocation(line: 276, column: 30, scope: !1404, atomGroup: 8, atomRank: 1)
!1411 = !DILocation(line: 276, column: 77, scope: !1404)
!1412 = !DILocation(line: 276, column: 65, scope: !1404)
!1413 = !DILocation(line: 276, column: 62, scope: !1404, atomGroup: 9, atomRank: 2)
!1414 = !DILocation(line: 276, column: 58, scope: !1404)
!1415 = !DILocation(line: 275, column: 30, scope: !1405, atomGroup: 10, atomRank: 2)
!1416 = !DILocation(line: 275, column: 18, scope: !1405, atomGroup: 5, atomRank: 1)
!1417 = !DILocation(line: 275, column: 5, scope: !1394, atomGroup: 6, atomRank: 1)
!1418 = distinct !{!1418, !1419, !1420}
!1419 = !DILocation(line: 275, column: 5, scope: !1394)
!1420 = !DILocation(line: 276, column: 77, scope: !1394)
!1421 = !DILocation(line: 278, column: 1, scope: !1394, atomGroup: 13, atomRank: 1)
!1422 = !DISubprogram(name: "Port_Setting", scope: !37, file: !37, line: 254, type: !1423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1423 = !DISubroutineType(types: !1424)
!1424 = !{!27, !1186, !27}
!1425 = !DISubprogram(name: "Port_AchievementAsked", scope: !37, file: !37, line: 252, type: !1146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1426 = distinct !DISubprogram(name: "Shen_Say", scope: !37, file: !37, line: 407, type: !1427, scopeLine: 407, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1429, keyInstructions: true)
!1427 = !DISubroutineType(types: !1428)
!1428 = !{null, !658, !26}
!1429 = !{!1430, !1431}
!1430 = !DILocalVariable(name: "work", arg: 1, scope: !1426, file: !37, line: 407, type: !658)
!1431 = !DILocalVariable(name: "line", arg: 2, scope: !1426, file: !37, line: 407, type: !26)
!1432 = distinct !DIAssignID()
!1433 = distinct !DIAssignID()
!1434 = distinct !DIAssignID()
!1435 = !DILocation(line: 0, scope: !1426)
!1436 = !DILocation(line: 0, scope: !894, inlinedAt: !1437)
!1437 = distinct !DILocation(line: 408, column: 9, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1426, file: !37, line: 408, column: 9)
!1439 = !DILocation(line: 371, column: 12, scope: !894, inlinedAt: !1437)
!1440 = !DILocation(line: 371, column: 22, scope: !894, inlinedAt: !1437, atomGroup: 1, atomRank: 3)
!1441 = !DILocation(line: 408, column: 9, scope: !1438, atomGroup: 1, atomRank: 1)
!1442 = !DILocation(line: 0, scope: !438, inlinedAt: !1443)
!1443 = distinct !DILocation(line: 408, column: 34, scope: !1438)
!1444 = !DILocation(line: 384, column: 13, scope: !1445, inlinedAt: !1443, atomGroup: 1, atomRank: 2)
!1445 = distinct !DILexicalBlock(scope: !438, file: !37, line: 384, column: 9)
!1446 = !DILocation(line: 384, column: 13, scope: !1445, inlinedAt: !1443, atomGroup: 1, atomRank: 1)
!1447 = !DILocation(line: 385, column: 38, scope: !1448, inlinedAt: !1443, atomGroup: 3, atomRank: 1)
!1448 = distinct !DILexicalBlock(scope: !1445, file: !37, line: 384, column: 18)
!1449 = !DILocation(line: 385, column: 24, scope: !1448, inlinedAt: !1443, atomGroup: 2, atomRank: 1)
!1450 = !DILocation(line: 386, column: 35, scope: !1448, inlinedAt: !1443)
!1451 = !DILocation(line: 386, column: 50, scope: !1448, inlinedAt: !1443)
!1452 = !DILocation(line: 386, column: 25, scope: !1448, inlinedAt: !1443)
!1453 = !DILocalVariable(name: "name", scope: !1454, file: !37, line: 375, type: !357)
!1454 = distinct !DISubprogram(name: "SpaceVoice_Play", scope: !37, file: !37, line: 374, type: !439, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1455, keyInstructions: true)
!1455 = !{!1456, !1453}
!1456 = !DILocalVariable(name: "cue", arg: 1, scope: !1454, file: !37, line: 374, type: !27)
!1457 = !DILocation(line: 0, scope: !1454, inlinedAt: !1458)
!1458 = distinct !DILocation(line: 386, column: 9, scope: !1448, inlinedAt: !1443)
!1459 = !DILocation(line: 375, column: 5, scope: !1454, inlinedAt: !1458)
!1460 = !DILocation(line: 376, column: 5, scope: !1454, inlinedAt: !1458)
!1461 = !DILocation(line: 377, column: 5, scope: !1454, inlinedAt: !1458)
!1462 = !DILocation(line: 378, column: 5, scope: !1454, inlinedAt: !1458)
!1463 = !DILocation(line: 379, column: 15, scope: !1454, inlinedAt: !1458, atomGroup: 1, atomRank: 1)
!1464 = !DILocation(line: 380, column: 1, scope: !1454, inlinedAt: !1458)
!1465 = !DILocation(line: 387, column: 5, scope: !1448, inlinedAt: !1443)
!1466 = !DILocation(line: 387, column: 20, scope: !1467, inlinedAt: !1443, atomGroup: 4, atomRank: 2)
!1467 = distinct !DILexicalBlock(scope: !1445, file: !37, line: 387, column: 16)
!1468 = !DILocation(line: 0, scope: !1467, inlinedAt: !1443)
!1469 = !DILocation(line: 387, column: 20, scope: !1467, inlinedAt: !1443, atomGroup: 4, atomRank: 1)
!1470 = !DILocation(line: 388, column: 50, scope: !1471, inlinedAt: !1443)
!1471 = distinct !DILexicalBlock(scope: !1467, file: !37, line: 387, column: 25)
!1472 = !DILocation(line: 388, column: 25, scope: !1471, inlinedAt: !1443)
!1473 = !DILocation(line: 0, scope: !1454, inlinedAt: !1474)
!1474 = distinct !DILocation(line: 388, column: 9, scope: !1471, inlinedAt: !1443)
!1475 = !DILocation(line: 375, column: 5, scope: !1454, inlinedAt: !1474)
!1476 = !DILocation(line: 376, column: 5, scope: !1454, inlinedAt: !1474)
!1477 = !DILocation(line: 377, column: 5, scope: !1454, inlinedAt: !1474)
!1478 = !DILocation(line: 378, column: 5, scope: !1454, inlinedAt: !1474)
!1479 = !DILocation(line: 379, column: 15, scope: !1454, inlinedAt: !1474, atomGroup: 1, atomRank: 1)
!1480 = !DILocation(line: 380, column: 1, scope: !1454, inlinedAt: !1474)
!1481 = !DILocation(line: 389, column: 5, scope: !1471, inlinedAt: !1443)
!1482 = !DILocation(line: 390, column: 47, scope: !1483, inlinedAt: !1443)
!1483 = distinct !DILexicalBlock(scope: !1467, file: !37, line: 389, column: 12)
!1484 = !DILocation(line: 390, column: 25, scope: !1483, inlinedAt: !1443)
!1485 = !DILocation(line: 0, scope: !1454, inlinedAt: !1486)
!1486 = distinct !DILocation(line: 390, column: 9, scope: !1483, inlinedAt: !1443)
!1487 = !DILocation(line: 375, column: 5, scope: !1454, inlinedAt: !1486)
!1488 = !DILocation(line: 376, column: 5, scope: !1454, inlinedAt: !1486)
!1489 = !DILocation(line: 377, column: 5, scope: !1454, inlinedAt: !1486)
!1490 = !DILocation(line: 378, column: 5, scope: !1454, inlinedAt: !1486)
!1491 = !DILocation(line: 379, column: 15, scope: !1454, inlinedAt: !1486, atomGroup: 1, atomRank: 1)
!1492 = !DILocation(line: 380, column: 1, scope: !1454, inlinedAt: !1486)
!1493 = !DILocation(line: 409, column: 23, scope: !1494, atomGroup: 2, atomRank: 2)
!1494 = distinct !DILexicalBlock(scope: !1438, file: !37, line: 409, column: 13)
!1495 = !DILocation(line: 409, column: 23, scope: !1494, atomGroup: 2, atomRank: 1)
!1496 = !DILocation(line: 409, column: 47, scope: !1494)
!1497 = !DILocation(line: 409, column: 28, scope: !1494)
!1498 = !DILocation(line: 410, column: 10, scope: !1494)
!1499 = !DILocation(line: 411, column: 11, scope: !1426)
!1500 = !DILocation(line: 411, column: 16, scope: !1426, atomGroup: 3, atomRank: 1)
!1501 = !DILocation(line: 412, column: 1, scope: !1426, atomGroup: 4, atomRank: 1)
!1502 = !DISubprogram(name: "Voice_Play", scope: !6, file: !6, line: 83, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1503 = !DISubroutineType(types: !1504)
!1504 = !{null, !26, !26, !26, !26}
!1505 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !37, file: !37, line: 29, type: !1506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubroutineType(types: !1507)
!1507 = !{null, !529, !26, !26}
!1508 = distinct !DISubprogram(name: "Shen_ClampCursor", scope: !37, file: !37, line: 415, type: !1509, scopeLine: 415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1512, keyInstructions: true)
!1509 = !DISubroutineType(types: !1510)
!1510 = !{!26, !1511}
!1511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!1512 = !{!1513, !1514}
!1513 = !DILocalVariable(name: "cursor", arg: 1, scope: !1508, file: !37, line: 415, type: !1511)
!1514 = !DILocalVariable(name: "max", scope: !1508, file: !37, line: 416, type: !26)
!1515 = !DILocation(line: 0, scope: !1508)
!1516 = !DILocation(line: 418, column: 9, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1508, file: !37, line: 418, column: 9)
!1518 = !DILocation(line: 418, column: 17, scope: !1517, atomGroup: 2, atomRank: 2)
!1519 = !DILocation(line: 418, column: 17, scope: !1517, atomGroup: 2, atomRank: 1)
!1520 = !DILocation(line: 422, column: 17, scope: !1521, atomGroup: 5, atomRank: 2)
!1521 = distinct !DILexicalBlock(scope: !1508, file: !37, line: 422, column: 9)
!1522 = !DILocation(line: 422, column: 17, scope: !1521, atomGroup: 5, atomRank: 1)
!1523 = !DILocation(line: 427, column: 1, scope: !1508, atomGroup: 9, atomRank: 1)
!1524 = distinct !DISubprogram(name: "Shen_PlayPlateOk", scope: !37, file: !37, line: 436, type: !656, scopeLine: 436, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1525, keyInstructions: true)
!1525 = !{!1526, !1527, !1533}
!1526 = !DILocalVariable(name: "work", arg: 1, scope: !1524, file: !37, line: 436, type: !658)
!1527 = !DILocalVariable(name: "ref", scope: !1524, file: !37, line: 437, type: !1528)
!1528 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !551, line: 36, baseType: !1529)
!1529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !551, line: 33, size: 64, elements: !1530)
!1530 = !{!1531, !1532}
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1529, file: !551, line: 34, baseType: !26, size: 32)
!1532 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1529, file: !551, line: 35, baseType: !26, size: 32, offset: 32)
!1533 = !DILocalVariable(name: "name", scope: !1524, file: !37, line: 438, type: !1534)
!1534 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2048, elements: !1535)
!1535 = !{!1536}
!1536 = !DISubrange(count: 256)
!1537 = distinct !DIAssignID()
!1538 = !DILocation(line: 0, scope: !1524)
!1539 = distinct !DIAssignID()
!1540 = !DILocation(line: 437, column: 5, scope: !1524)
!1541 = !DILocation(line: 438, column: 5, scope: !1524)
!1542 = !DILocation(line: 440, column: 40, scope: !1524)
!1543 = !DILocation(line: 440, column: 47, scope: !1524)
!1544 = !DILocation(line: 440, column: 5, scope: !1524)
!1545 = !DILocation(line: 441, column: 27, scope: !1524)
!1546 = !DILocation(line: 441, column: 5, scope: !1524)
!1547 = !DILocation(line: 442, column: 5, scope: !1524)
!1548 = !DILocation(line: 443, column: 1, scope: !1524)
!1549 = !DILocation(line: 443, column: 1, scope: !1524, atomGroup: 1, atomRank: 1)
!1550 = !DISubprogram(name: "sprintf", scope: !37, file: !37, line: 18, type: !1551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1551 = !DISubroutineType(types: !1552)
!1552 = !{!26, !1185, !1186, null}
!1553 = !DISubprogram(name: "Flash_FindLabel", scope: !37, file: !37, line: 46, type: !1554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = !DISubroutineType(types: !1555)
!1555 = !{null, !1556, !1186, !1186, !1557}
!1556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !550, size: 64)
!1557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1528, size: 64)
!1558 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !37, file: !37, line: 47, type: !1559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1559 = !DISubroutineType(types: !1560)
!1560 = !{null, !1556, !1557, !1186}
!1561 = distinct !DISubprogram(name: "Shen_SetPlate", scope: !37, file: !37, line: 446, type: !1562, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1564, keyInstructions: true)
!1562 = !DISubroutineType(types: !1563)
!1563 = !{null, !1556, !26, !26}
!1564 = !{!1565, !1566, !1567, !1568, !1569}
!1565 = !DILocalVariable(name: "flash", arg: 1, scope: !1561, file: !37, line: 446, type: !1556)
!1566 = !DILocalVariable(name: "row", arg: 2, scope: !1561, file: !37, line: 446, type: !26)
!1567 = !DILocalVariable(name: "on", arg: 3, scope: !1561, file: !37, line: 446, type: !26)
!1568 = !DILocalVariable(name: "ref", scope: !1561, file: !37, line: 447, type: !1528)
!1569 = !DILocalVariable(name: "name", scope: !1561, file: !37, line: 448, type: !1534)
!1570 = distinct !DIAssignID()
!1571 = !DILocation(line: 0, scope: !1561)
!1572 = distinct !DIAssignID()
!1573 = !DILocation(line: 447, column: 5, scope: !1561)
!1574 = !DILocation(line: 448, column: 5, scope: !1561)
!1575 = !DILocation(line: 450, column: 38, scope: !1561)
!1576 = !DILocation(line: 450, column: 5, scope: !1561)
!1577 = !DILocation(line: 451, column: 5, scope: !1561)
!1578 = !DILocation(line: 452, column: 9, scope: !1579, atomGroup: 1, atomRank: 2)
!1579 = distinct !DILexicalBlock(scope: !1561, file: !37, line: 452, column: 9)
!1580 = !DILocation(line: 0, scope: !1579)
!1581 = !DILocation(line: 457, column: 1, scope: !1561)
!1582 = !DILocation(line: 457, column: 1, scope: !1561, atomGroup: 2, atomRank: 1)
!1583 = distinct !DISubprogram(name: "Shen_MoveCursor", scope: !37, file: !37, line: 460, type: !1427, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1584, keyInstructions: true)
!1584 = !{!1585, !1586}
!1585 = !DILocalVariable(name: "work", arg: 1, scope: !1583, file: !37, line: 460, type: !658)
!1586 = !DILocalVariable(name: "dir", arg: 2, scope: !1583, file: !37, line: 460, type: !26)
!1587 = distinct !DIAssignID()
!1588 = !DILocation(line: 0, scope: !1561, inlinedAt: !1589)
!1589 = distinct !DILocation(line: 478, column: 5, scope: !1583)
!1590 = distinct !DIAssignID()
!1591 = distinct !DIAssignID()
!1592 = !DILocation(line: 0, scope: !1561, inlinedAt: !1593)
!1593 = distinct !DILocation(line: 461, column: 5, scope: !1583)
!1594 = distinct !DIAssignID()
!1595 = !DILocation(line: 0, scope: !1583)
!1596 = !DILocation(line: 461, column: 25, scope: !1583)
!1597 = !DILocation(line: 461, column: 38, scope: !1583)
!1598 = !DILocation(line: 447, column: 5, scope: !1561, inlinedAt: !1593)
!1599 = !DILocation(line: 448, column: 5, scope: !1561, inlinedAt: !1593)
!1600 = !DILocation(line: 450, column: 38, scope: !1561, inlinedAt: !1593)
!1601 = !DILocation(line: 450, column: 5, scope: !1561, inlinedAt: !1593)
!1602 = !DILocation(line: 451, column: 5, scope: !1561, inlinedAt: !1593)
!1603 = !DILocation(line: 0, scope: !1579, inlinedAt: !1593)
!1604 = !DILocation(line: 457, column: 1, scope: !1561, inlinedAt: !1593)
!1605 = !DILocation(line: 462, column: 13, scope: !1606, atomGroup: 1, atomRank: 2)
!1606 = distinct !DILexicalBlock(scope: !1583, file: !37, line: 462, column: 9)
!1607 = !DILocation(line: 462, column: 13, scope: !1606, atomGroup: 1, atomRank: 1)
!1608 = !DILocation(line: 463, column: 21, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1606, file: !37, line: 462, column: 19)
!1610 = !DILocation(line: 463, column: 21, scope: !1609, atomGroup: 2, atomRank: 2)
!1611 = !DILocation(line: 464, column: 5, scope: !1609)
!1612 = !DILocation(line: 464, column: 20, scope: !1613, atomGroup: 3, atomRank: 2)
!1613 = distinct !DILexicalBlock(scope: !1606, file: !37, line: 464, column: 16)
!1614 = !DILocation(line: 464, column: 20, scope: !1613, atomGroup: 3, atomRank: 1)
!1615 = !DILocation(line: 465, column: 21, scope: !1616, atomGroup: 4, atomRank: 2)
!1616 = distinct !DILexicalBlock(scope: !1613, file: !37, line: 464, column: 26)
!1617 = !DILocation(line: 466, column: 5, scope: !1616)
!1618 = !DILocation(line: 0, scope: !1606)
!1619 = !DILocation(line: 418, column: 17, scope: !1517, inlinedAt: !1620, atomGroup: 2, atomRank: 2)
!1620 = distinct !DILocation(line: 467, column: 9, scope: !1621)
!1621 = distinct !DILexicalBlock(scope: !1583, file: !37, line: 467, column: 9)
!1622 = !DILocation(line: 418, column: 9, scope: !1517, inlinedAt: !1620)
!1623 = !DILocation(line: 0, scope: !1508, inlinedAt: !1620)
!1624 = !DILocation(line: 418, column: 17, scope: !1517, inlinedAt: !1620, atomGroup: 2, atomRank: 1)
!1625 = !DILocation(line: 422, column: 17, scope: !1521, inlinedAt: !1620, atomGroup: 5, atomRank: 2)
!1626 = !DILocation(line: 422, column: 17, scope: !1521, inlinedAt: !1620, atomGroup: 5, atomRank: 1)
!1627 = !DILocation(line: 468, column: 17, scope: !1628, atomGroup: 6, atomRank: 1)
!1628 = distinct !DILexicalBlock(scope: !1629, file: !37, line: 468, column: 13)
!1629 = distinct !DILexicalBlock(scope: !1621, file: !37, line: 467, column: 42)
!1630 = !DILocation(line: 469, column: 31, scope: !1631)
!1631 = distinct !DILexicalBlock(scope: !1628, file: !37, line: 468, column: 23)
!1632 = !DILocation(line: 469, column: 36, scope: !1631)
!1633 = !DILocation(line: 469, column: 36, scope: !1631, atomGroup: 7, atomRank: 2)
!1634 = !DILocation(line: 469, column: 23, scope: !1631, atomGroup: 7, atomRank: 1)
!1635 = !DILocation(line: 470, column: 13, scope: !1631)
!1636 = !DILocation(line: 471, column: 45, scope: !1631)
!1637 = !DILocation(line: 0, scope: !1103, inlinedAt: !1638)
!1638 = distinct !DILocation(line: 471, column: 25, scope: !1631)
!1639 = !DILocation(line: 471, scope: !1631)
!1640 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1638, atomGroup: 9, atomRank: 1)
!1641 = !DILocation(line: 0, scope: !1119, inlinedAt: !1638)
!1642 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1638, atomGroup: 236, atomRank: 1)
!1643 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1638, atomGroup: 240, atomRank: 1)
!1644 = !DILocation(line: 472, column: 9, scope: !1631)
!1645 = !DILocation(line: 472, column: 24, scope: !1646, atomGroup: 9, atomRank: 2)
!1646 = distinct !DILexicalBlock(scope: !1628, file: !37, line: 472, column: 20)
!1647 = !DILocation(line: 472, column: 24, scope: !1646, atomGroup: 9, atomRank: 1)
!1648 = !DILocation(line: 473, column: 31, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1646, file: !37, line: 472, column: 30)
!1650 = !DILocation(line: 473, column: 36, scope: !1649)
!1651 = !DILocation(line: 473, column: 36, scope: !1649, atomGroup: 10, atomRank: 2)
!1652 = !DILocation(line: 473, column: 23, scope: !1649, atomGroup: 10, atomRank: 1)
!1653 = !DILocation(line: 474, column: 13, scope: !1649)
!1654 = !DILocation(line: 0, scope: !1103, inlinedAt: !1655)
!1655 = distinct !DILocation(line: 475, column: 25, scope: !1649)
!1656 = !DILocation(line: 476, column: 9, scope: !1649)
!1657 = !DILocation(line: 0, scope: !1628)
!1658 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1657, atomGroup: 248, atomRank: 1)
!1659 = !DILocation(line: 0, scope: !1119, inlinedAt: !1657)
!1660 = !DILocation(line: 478, column: 38, scope: !1583)
!1661 = !DILocation(line: 447, column: 5, scope: !1561, inlinedAt: !1589)
!1662 = !DILocation(line: 448, column: 5, scope: !1561, inlinedAt: !1589)
!1663 = !DILocation(line: 450, column: 38, scope: !1561, inlinedAt: !1589)
!1664 = !DILocation(line: 450, column: 5, scope: !1561, inlinedAt: !1589)
!1665 = !DILocation(line: 451, column: 5, scope: !1561, inlinedAt: !1589)
!1666 = !DILocation(line: 0, scope: !1579, inlinedAt: !1589)
!1667 = !DILocation(line: 457, column: 1, scope: !1561, inlinedAt: !1589)
!1668 = !DILocation(line: 479, column: 5, scope: !1583)
!1669 = !DILocation(line: 480, column: 1, scope: !1583, atomGroup: 12, atomRank: 1)
!1670 = !DISubprogram(name: "Flash_GotoLabel", scope: !37, file: !37, line: 45, type: !1671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1671 = !DISubroutineType(types: !1672)
!1672 = !{null, !1556, !1186, !26}
!1673 = !DISubprogram(name: "Snd_PlaySe", scope: !1674, file: !1674, line: 199, type: !1675, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1674 = !DIFile(filename: "include/sys/snd.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1675 = !DISubroutineType(types: !1676)
!1676 = !{!26, !22, !26}
!1677 = distinct !DISubprogram(name: "Shen_SetArrowUvs", scope: !37, file: !37, line: 491, type: !1678, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1680, keyInstructions: true)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{null, !1556}
!1680 = !{!1681, !1682}
!1681 = !DILocalVariable(name: "flash", arg: 1, scope: !1677, file: !37, line: 491, type: !1556)
!1682 = !DILocalVariable(name: "uv", scope: !1677, file: !37, line: 492, type: !1683)
!1683 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashUv", file: !551, line: 45, baseType: !1684)
!1684 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashUv", file: !551, line: 39, size: 160, elements: !1685)
!1685 = !{!1686, !1687, !1688, !1689, !1690}
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1684, file: !551, line: 40, baseType: !26, size: 32)
!1687 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1684, file: !551, line: 41, baseType: !26, size: 32, offset: 32)
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1684, file: !551, line: 42, baseType: !26, size: 32, offset: 64)
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1684, file: !551, line: 43, baseType: !26, size: 32, offset: 96)
!1690 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1684, file: !551, line: 44, baseType: !26, size: 32, offset: 128)
!1691 = distinct !DIAssignID()
!1692 = distinct !DIAssignID()
!1693 = distinct !DIAssignID()
!1694 = !DILocation(line: 0, scope: !1677)
!1695 = !DILocation(line: 492, column: 5, scope: !1677)
!1696 = !DILocation(line: 494, column: 8, scope: !1677)
!1697 = !DILocation(line: 494, column: 11, scope: !1677, atomGroup: 1, atomRank: 1)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 495, column: 8, scope: !1677)
!1700 = !DILocation(line: 495, column: 11, scope: !1677, atomGroup: 2, atomRank: 1)
!1701 = distinct !DIAssignID()
!1702 = !DILocation(line: 496, column: 8, scope: !1677)
!1703 = !DILocation(line: 496, column: 11, scope: !1677, atomGroup: 3, atomRank: 1)
!1704 = distinct !DIAssignID()
!1705 = !DILocation(line: 497, column: 11, scope: !1677, atomGroup: 4, atomRank: 1)
!1706 = distinct !DIAssignID()
!1707 = !DILocalVariable(name: "ref", scope: !1708, file: !37, line: 484, type: !1528)
!1708 = distinct !DISubprogram(name: "Shen_SetClipUv", scope: !37, file: !37, line: 483, type: !1709, scopeLine: 483, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1712, keyInstructions: true)
!1709 = !DISubroutineType(types: !1710)
!1710 = !{null, !1556, !1186, !1186, !1711}
!1711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1683, size: 64)
!1712 = !{!1713, !1714, !1715, !1716, !1707}
!1713 = !DILocalVariable(name: "flash", arg: 1, scope: !1708, file: !37, line: 483, type: !1556)
!1714 = !DILocalVariable(name: "parent", arg: 2, scope: !1708, file: !37, line: 483, type: !1186)
!1715 = !DILocalVariable(name: "name", arg: 3, scope: !1708, file: !37, line: 483, type: !1186)
!1716 = !DILocalVariable(name: "uv", arg: 4, scope: !1708, file: !37, line: 483, type: !1711)
!1717 = !DILocation(line: 0, scope: !1708, inlinedAt: !1718)
!1718 = distinct !DILocation(line: 498, column: 5, scope: !1677)
!1719 = !DILocation(line: 484, column: 5, scope: !1708, inlinedAt: !1718)
!1720 = !DILocation(line: 486, column: 5, scope: !1708, inlinedAt: !1718)
!1721 = !DILocation(line: 487, column: 5, scope: !1708, inlinedAt: !1718)
!1722 = !DILocation(line: 488, column: 1, scope: !1708, inlinedAt: !1718)
!1723 = !DILocation(line: 499, column: 11, scope: !1677, atomGroup: 5, atomRank: 1)
!1724 = distinct !DIAssignID()
!1725 = !DILocation(line: 500, column: 11, scope: !1677, atomGroup: 6, atomRank: 1)
!1726 = distinct !DIAssignID()
!1727 = !DILocation(line: 501, column: 11, scope: !1677, atomGroup: 7, atomRank: 1)
!1728 = distinct !DIAssignID()
!1729 = !DILocation(line: 502, column: 11, scope: !1677, atomGroup: 8, atomRank: 1)
!1730 = distinct !DIAssignID()
!1731 = !DILocation(line: 0, scope: !1708, inlinedAt: !1732)
!1732 = distinct !DILocation(line: 503, column: 5, scope: !1677)
!1733 = !DILocation(line: 484, column: 5, scope: !1708, inlinedAt: !1732)
!1734 = !DILocation(line: 486, column: 5, scope: !1708, inlinedAt: !1732)
!1735 = !DILocation(line: 487, column: 5, scope: !1708, inlinedAt: !1732)
!1736 = !DILocation(line: 488, column: 1, scope: !1708, inlinedAt: !1732)
!1737 = !DILocation(line: 504, column: 1, scope: !1677)
!1738 = !DILocation(line: 504, column: 1, scope: !1677, atomGroup: 9, atomRank: 1)
!1739 = distinct !DISubprogram(name: "Shen_ScissorList", scope: !37, file: !37, line: 507, type: !941, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1740 = !DILocation(line: 508, column: 5, scope: !1739)
!1741 = !DILocation(line: 509, column: 1, scope: !1739, atomGroup: 1, atomRank: 1)
!1742 = !DISubprogram(name: "Sprite_SetScissor", scope: !37, file: !37, line: 27, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1743 = distinct !DISubprogram(name: "Shen_ScissorFull", scope: !37, file: !37, line: 512, type: !941, scopeLine: 512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1744 = !DILocation(line: 513, column: 5, scope: !1743)
!1745 = !DILocation(line: 514, column: 1, scope: !1743, atomGroup: 1, atomRank: 1)
!1746 = distinct !DISubprogram(name: "Shen_DrawList", scope: !37, file: !37, line: 520, type: !656, scopeLine: 520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1747, keyInstructions: true)
!1747 = !{!1748, !1749, !1750, !1751, !1752, !1754, !1755, !1756, !1761, !1762, !1764}
!1748 = !DILocalVariable(name: "work", arg: 1, scope: !1746, file: !37, line: 520, type: !658)
!1749 = !DILocalVariable(name: "name", scope: !1746, file: !37, line: 521, type: !1534)
!1750 = !DILocalVariable(name: "ref", scope: !1746, file: !37, line: 522, type: !1528)
!1751 = !DILocalVariable(name: "uv", scope: !1746, file: !37, line: 523, type: !1683)
!1752 = !DILocalVariable(name: "flash", scope: !1746, file: !37, line: 524, type: !1753)
!1753 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !550, size: 32)
!1754 = !DILocalVariable(name: "node", scope: !1746, file: !37, line: 525, type: !626)
!1755 = !DILocalVariable(name: "i", scope: !1746, file: !37, line: 526, type: !26)
!1756 = !DILocalVariable(name: "idx", scope: !1757, file: !37, line: 534, type: !26)
!1757 = distinct !DILexicalBlock(scope: !1758, file: !37, line: 533, column: 17)
!1758 = distinct !DILexicalBlock(scope: !1759, file: !37, line: 532, column: 34)
!1759 = distinct !DILexicalBlock(scope: !1760, file: !37, line: 530, column: 29)
!1760 = distinct !DILexicalBlock(scope: !1746, file: !37, line: 530, column: 5)
!1761 = !DILocalVariable(name: "cell", scope: !1757, file: !37, line: 535, type: !26)
!1762 = !DILocalVariable(name: "no", scope: !1763, file: !37, line: 581, type: !26)
!1763 = distinct !DILexicalBlock(scope: !1759, file: !37, line: 580, column: 9)
!1764 = !DILocalVariable(name: "line", scope: !1763, file: !37, line: 582, type: !26)
!1765 = distinct !DIAssignID()
!1766 = distinct !DIAssignID()
!1767 = distinct !DIAssignID()
!1768 = distinct !DIAssignID()
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 0, scope: !1746)
!1771 = distinct !DIAssignID()
!1772 = distinct !DIAssignID()
!1773 = !DILocation(line: 521, column: 5, scope: !1746)
!1774 = !DILocation(line: 522, column: 5, scope: !1746)
!1775 = !DILocation(line: 523, column: 5, scope: !1746)
!1776 = !DILocation(line: 524, column: 42, scope: !1746)
!1777 = !DILocation(line: 0, scope: !1677, inlinedAt: !1778)
!1778 = distinct !DILocation(line: 528, column: 5, scope: !1746)
!1779 = !DILocation(line: 492, column: 5, scope: !1677, inlinedAt: !1778)
!1780 = !DILocation(line: 494, column: 8, scope: !1677, inlinedAt: !1778)
!1781 = !DILocation(line: 494, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 1, atomRank: 1)
!1782 = distinct !DIAssignID()
!1783 = !DILocation(line: 495, column: 8, scope: !1677, inlinedAt: !1778)
!1784 = !DILocation(line: 495, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 2, atomRank: 1)
!1785 = distinct !DIAssignID()
!1786 = !DILocation(line: 496, column: 8, scope: !1677, inlinedAt: !1778)
!1787 = !DILocation(line: 496, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 3, atomRank: 1)
!1788 = distinct !DIAssignID()
!1789 = !DILocation(line: 497, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 4, atomRank: 1)
!1790 = distinct !DIAssignID()
!1791 = !DILocation(line: 0, scope: !1708, inlinedAt: !1792)
!1792 = distinct !DILocation(line: 498, column: 5, scope: !1677, inlinedAt: !1778)
!1793 = !DILocation(line: 484, column: 5, scope: !1708, inlinedAt: !1792)
!1794 = !DILocation(line: 486, column: 5, scope: !1708, inlinedAt: !1792)
!1795 = !DILocation(line: 487, column: 5, scope: !1708, inlinedAt: !1792)
!1796 = !DILocation(line: 488, column: 1, scope: !1708, inlinedAt: !1792)
!1797 = !DILocation(line: 499, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 5, atomRank: 1)
!1798 = distinct !DIAssignID()
!1799 = !DILocation(line: 500, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 6, atomRank: 1)
!1800 = distinct !DIAssignID()
!1801 = !DILocation(line: 501, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 7, atomRank: 1)
!1802 = distinct !DIAssignID()
!1803 = !DILocation(line: 502, column: 11, scope: !1677, inlinedAt: !1778, atomGroup: 8, atomRank: 1)
!1804 = distinct !DIAssignID()
!1805 = !DILocation(line: 0, scope: !1708, inlinedAt: !1806)
!1806 = distinct !DILocation(line: 503, column: 5, scope: !1677, inlinedAt: !1778)
!1807 = !DILocation(line: 484, column: 5, scope: !1708, inlinedAt: !1806)
!1808 = !DILocation(line: 486, column: 5, scope: !1708, inlinedAt: !1806)
!1809 = !DILocation(line: 487, column: 5, scope: !1708, inlinedAt: !1806)
!1810 = !DILocation(line: 488, column: 1, scope: !1708, inlinedAt: !1806)
!1811 = !DILocation(line: 504, column: 1, scope: !1677, inlinedAt: !1778)
!1812 = !DILocation(line: 529, column: 18, scope: !1746)
!1813 = !DILocation(line: 529, column: 18, scope: !1746, atomGroup: 2, atomRank: 2)
!1814 = !DILocation(line: 530, column: 5, scope: !1746, atomGroup: 224, atomRank: 1)
!1815 = !DILocation(line: 531, column: 40, scope: !1759)
!1816 = !DILocation(line: 531, column: 9, scope: !1759)
!1817 = !DILocation(line: 532, column: 23, scope: !1759)
!1818 = !DILocation(line: 532, column: 28, scope: !1759)
!1819 = !DILocation(line: 532, column: 28, scope: !1759, atomGroup: 6, atomRank: 2)
!1820 = !DILocation(line: 532, column: 9, scope: !1759, atomGroup: 6, atomRank: 1)
!1821 = !DILocation(line: 534, column: 34, scope: !1757)
!1822 = !DILocation(line: 0, scope: !1757)
!1823 = !DILocation(line: 537, column: 23, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1757, file: !37, line: 537, column: 17)
!1825 = !DILocation(line: 537, column: 17, scope: !1824)
!1826 = !DILocation(line: 537, column: 34, scope: !1824)
!1827 = !DILocation(line: 537, column: 39, scope: !1824, atomGroup: 8, atomRank: 2)
!1828 = !DILocation(line: 537, column: 39, scope: !1824, atomGroup: 8, atomRank: 1)
!1829 = !DILocation(line: 542, column: 19, scope: !1757, atomGroup: 11, atomRank: 1)
!1830 = distinct !DIAssignID()
!1831 = !DILocation(line: 543, column: 19, scope: !1757, atomGroup: 12, atomRank: 1)
!1832 = distinct !DIAssignID()
!1833 = !DILocation(line: 544, column: 33, scope: !1757, atomGroup: 13, atomRank: 2)
!1834 = !DILocation(line: 544, column: 19, scope: !1757, atomGroup: 13, atomRank: 1)
!1835 = distinct !DIAssignID()
!1836 = distinct !DIAssignID()
!1837 = !DILocation(line: 549, column: 19, scope: !1758, atomGroup: 16, atomRank: 1)
!1838 = distinct !DIAssignID()
!1839 = !DILocation(line: 550, column: 19, scope: !1758, atomGroup: 17, atomRank: 1)
!1840 = distinct !DIAssignID()
!1841 = !DILocation(line: 551, column: 19, scope: !1758, atomGroup: 18, atomRank: 1)
!1842 = distinct !DIAssignID()
!1843 = !DILocation(line: 553, column: 13, scope: !1758, atomGroup: 20, atomRank: 1)
!1844 = !DILocation(line: 555, column: 19, scope: !1758, atomGroup: 21, atomRank: 1)
!1845 = distinct !DIAssignID()
!1846 = !DILocation(line: 556, column: 19, scope: !1758, atomGroup: 22, atomRank: 1)
!1847 = distinct !DIAssignID()
!1848 = !DILocation(line: 557, column: 19, scope: !1758, atomGroup: 23, atomRank: 1)
!1849 = distinct !DIAssignID()
!1850 = !DILocation(line: 559, column: 13, scope: !1758, atomGroup: 25, atomRank: 1)
!1851 = !DILocation(line: 561, column: 19, scope: !1758, atomGroup: 26, atomRank: 1)
!1852 = distinct !DIAssignID()
!1853 = !DILocation(line: 562, column: 19, scope: !1758, atomGroup: 27, atomRank: 1)
!1854 = distinct !DIAssignID()
!1855 = !DILocation(line: 563, column: 19, scope: !1758, atomGroup: 28, atomRank: 1)
!1856 = distinct !DIAssignID()
!1857 = !DILocation(line: 565, column: 13, scope: !1758, atomGroup: 30, atomRank: 1)
!1858 = !DILocation(line: 0, scope: !1758)
!1859 = !DILocation(line: 484, column: 5, scope: !1708, inlinedAt: !1860)
!1860 = distinct !DILocation(line: 567, column: 9, scope: !1759)
!1861 = !DILocation(line: 0, scope: !1708, inlinedAt: !1860)
!1862 = !DILocation(line: 486, column: 5, scope: !1708, inlinedAt: !1860)
!1863 = !DILocation(line: 487, column: 5, scope: !1708, inlinedAt: !1860)
!1864 = !DILocation(line: 488, column: 1, scope: !1708, inlinedAt: !1860)
!1865 = !DILocation(line: 568, column: 9, scope: !1759)
!1866 = !DILocation(line: 569, column: 9, scope: !1759)
!1867 = !DILocation(line: 570, column: 9, scope: !1759)
!1868 = !DILocation(line: 571, column: 9, scope: !1759)
!1869 = !DILocation(line: 572, column: 9, scope: !1759)
!1870 = !DILocation(line: 573, column: 9, scope: !1759)
!1871 = !DILocation(line: 574, column: 37, scope: !1872)
!1872 = distinct !DILexicalBlock(scope: !1759, file: !37, line: 574, column: 13)
!1873 = !DILocation(line: 574, column: 54, scope: !1872)
!1874 = !DILocation(line: 574, column: 57, scope: !1872)
!1875 = !DILocation(line: 0, scope: !829, inlinedAt: !1876)
!1876 = distinct !DILocation(line: 574, column: 13, scope: !1872)
!1877 = !DILocation(line: 518, column: 5, scope: !829, inlinedAt: !1876, atomGroup: 1, atomRank: 1)
!1878 = !DILocation(line: 520, column: 21, scope: !838, inlinedAt: !1876)
!1879 = !DILocation(line: 520, column: 32, scope: !838, inlinedAt: !1876)
!1880 = !DILocation(line: 520, column: 40, scope: !838, inlinedAt: !1876, atomGroup: 2, atomRank: 4)
!1881 = !DILocation(line: 520, column: 16, scope: !838, inlinedAt: !1876, atomGroup: 2, atomRank: 2)
!1882 = !DILocation(line: 520, column: 9, scope: !838, inlinedAt: !1876, atomGroup: 2, atomRank: 1)
!1883 = !DILocation(line: 522, column: 23, scope: !838, inlinedAt: !1876)
!1884 = !DILocation(line: 522, column: 34, scope: !838, inlinedAt: !1876)
!1885 = !DILocation(line: 522, column: 44, scope: !838, inlinedAt: !1876)
!1886 = !DILocation(line: 522, column: 55, scope: !838, inlinedAt: !1876, atomGroup: 3, atomRank: 2)
!1887 = !DILocation(line: 522, column: 9, scope: !838, inlinedAt: !1876, atomGroup: 3, atomRank: 1)
!1888 = !DILocation(line: 524, column: 27, scope: !838, inlinedAt: !1876)
!1889 = !DILocation(line: 524, column: 39, scope: !838, inlinedAt: !1876)
!1890 = !DILocation(line: 524, column: 55, scope: !838, inlinedAt: !1876)
!1891 = !DILocation(line: 524, column: 24, scope: !838, inlinedAt: !1876)
!1892 = !DILocation(line: 524, column: 68, scope: !838, inlinedAt: !1876)
!1893 = !DILocation(line: 524, column: 62, scope: !838, inlinedAt: !1876)
!1894 = !DILocation(line: 524, column: 80, scope: !838, inlinedAt: !1876, atomGroup: 4, atomRank: 2)
!1895 = !DILocation(line: 524, column: 9, scope: !838, inlinedAt: !1876, atomGroup: 4, atomRank: 1)
!1896 = !DILocation(line: 574, column: 13, scope: !1872, atomGroup: 31, atomRank: 2)
!1897 = !DILocation(line: 574, column: 13, scope: !1872, atomGroup: 31, atomRank: 1)
!1898 = !DILocation(line: 0, scope: !1872)
!1899 = !DILocalVariable(name: "flash", arg: 1, scope: !1900, file: !37, line: 516, type: !1556)
!1900 = distinct !DISubprogram(name: "Shen_FindClip", scope: !37, file: !37, line: 516, type: !1554, scopeLine: 516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1901, keyInstructions: true)
!1901 = !{!1899, !1902, !1903, !1904}
!1902 = !DILocalVariable(name: "parent", arg: 2, scope: !1900, file: !37, line: 516, type: !1186)
!1903 = !DILocalVariable(name: "name", arg: 3, scope: !1900, file: !37, line: 516, type: !1186)
!1904 = !DILocalVariable(name: "ref", arg: 4, scope: !1900, file: !37, line: 516, type: !1557)
!1905 = !DILocation(line: 0, scope: !1900, inlinedAt: !1906)
!1906 = distinct !DILocation(line: 579, column: 9, scope: !1759)
!1907 = !DILocation(line: 517, column: 5, scope: !1900, inlinedAt: !1906)
!1908 = !DILocation(line: 581, column: 28, scope: !1763, atomGroup: 32, atomRank: 2)
!1909 = !DILocation(line: 0, scope: !1763)
!1910 = !DILocation(line: 584, column: 23, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1763, file: !37, line: 584, column: 17)
!1912 = !DILocation(line: 584, column: 30, scope: !1911, atomGroup: 33, atomRank: 1)
!1913 = !DILocation(line: 585, column: 27, scope: !1914, atomGroup: 34, atomRank: 2)
!1914 = distinct !DILexicalBlock(scope: !1911, file: !37, line: 584, column: 36)
!1915 = !DILocation(line: 586, column: 13, scope: !1914)
!1916 = !DILocation(line: 589, column: 26, scope: !1917, atomGroup: 37, atomRank: 2)
!1917 = distinct !DILexicalBlock(scope: !1918, file: !37, line: 588, column: 40)
!1918 = distinct !DILexicalBlock(scope: !1919, file: !37, line: 588, column: 21)
!1919 = distinct !DILexicalBlock(scope: !1911, file: !37, line: 586, column: 20)
!1920 = !DILocation(line: 590, column: 17, scope: !1917)
!1921 = !DILocation(line: 0, scope: !1911)
!1922 = !DILocation(line: 592, column: 58, scope: !1763)
!1923 = !DILocation(line: 592, column: 13, scope: !1763)
!1924 = !DILocation(line: 594, column: 15, scope: !1925, atomGroup: 38, atomRank: 2)
!1925 = distinct !DILexicalBlock(scope: !1759, file: !37, line: 594, column: 13)
!1926 = !DILocation(line: 594, column: 15, scope: !1925, atomGroup: 38, atomRank: 1)
!1927 = !DILocation(line: 595, column: 26, scope: !1928, atomGroup: 39, atomRank: 2)
!1928 = distinct !DILexicalBlock(scope: !1925, file: !37, line: 594, column: 21)
!1929 = !DILocation(line: 596, column: 9, scope: !1928)
!1930 = !DILocation(line: 597, column: 26, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1925, file: !37, line: 596, column: 16)
!1932 = !DILocation(line: 597, column: 26, scope: !1931, atomGroup: 40, atomRank: 2)
!1933 = !DILocation(line: 0, scope: !1925)
!1934 = !DILocation(line: 530, column: 19, scope: !1760, atomGroup: 4, atomRank: 1)
!1935 = !DILocation(line: 530, column: 5, scope: !1746, atomGroup: 5, atomRank: 1)
!1936 = distinct !{!1936, !1937, !1938}
!1937 = !DILocation(line: 530, column: 5, scope: !1746)
!1938 = !DILocation(line: 599, column: 5, scope: !1746)
!1939 = !DILocation(line: 600, column: 1, scope: !1746)
!1940 = !DILocation(line: 600, column: 1, scope: !1746, atomGroup: 43, atomRank: 1)
!1941 = !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !37, file: !37, line: 48, type: !1942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1942 = !DISubroutineType(types: !1943)
!1943 = !{null, !1556, !1557, !1944, !26}
!1944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !941, size: 64)
!1945 = !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !37, file: !37, line: 49, type: !1942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1946 = !DISubprogram(name: "Flash_ClipSetColor", scope: !37, file: !37, line: 50, type: !1947, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1947 = !DISubroutineType(types: !1948)
!1948 = !{null, !1556, !1557, !1949}
!1949 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !19, line: 21, baseType: !1950)
!1950 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!1951 = !DISubprogram(name: "TextBox_AttachLine", scope: !37, file: !37, line: 53, type: !1952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1952 = !DISubroutineType(types: !1953)
!1953 = !{null, !1556, !1557, !26, !26, !26, !1954}
!1954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !574, size: 64)
!1955 = distinct !DISubprogram(name: "Shen_SetupGetWin", scope: !37, file: !37, line: 605, type: !656, scopeLine: 605, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1956, keyInstructions: true)
!1956 = !{!1957, !1958}
!1957 = !DILocalVariable(name: "work", arg: 1, scope: !1955, file: !37, line: 605, type: !658)
!1958 = !DILocalVariable(name: "wish", scope: !1955, file: !37, line: 606, type: !1959)
!1959 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !617, size: 32)
!1960 = !DILocation(line: 0, scope: !1955)
!1961 = !DILocation(line: 606, column: 59, scope: !1955)
!1962 = !DILocation(line: 606, column: 53, scope: !1955)
!1963 = !DILocation(line: 606, column: 70, scope: !1955)
!1964 = !DILocation(line: 0, scope: !1103, inlinedAt: !1965)
!1965 = distinct !DILocation(line: 606, column: 39, scope: !1955)
!1966 = !DILocation(line: 205, column: 15, scope: !1111, inlinedAt: !1965, atomGroup: 3, atomRank: 2)
!1967 = !DILocation(line: 205, column: 15, scope: !1111, inlinedAt: !1965, atomGroup: 3, atomRank: 1)
!1968 = !DILocation(line: 208, column: 15, scope: !1114, inlinedAt: !1965, atomGroup: 5, atomRank: 2)
!1969 = !DILocation(line: 208, column: 15, scope: !1114, inlinedAt: !1965, atomGroup: 5, atomRank: 1)
!1970 = !DILocation(line: 211, column: 5, scope: !1103, inlinedAt: !1965)
!1971 = !DILocation(line: 211, column: 5, scope: !1103, inlinedAt: !1965, atomGroup: 234, atomRank: 1)
!1972 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 9, atomRank: 1)
!1973 = !DILocation(line: 0, scope: !1119, inlinedAt: !1965)
!1974 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 437, atomRank: 1)
!1975 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 441, atomRank: 1)
!1976 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 445, atomRank: 1)
!1977 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 449, atomRank: 1)
!1978 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 453, atomRank: 1)
!1979 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 457, atomRank: 1)
!1980 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 461, atomRank: 1)
!1981 = !DILocation(line: 211, column: 5, scope: !1103, inlinedAt: !1965, atomGroup: 464, atomRank: 1)
!1982 = distinct !{!1982, !1970, !1983}
!1983 = !DILocation(line: 217, column: 5, scope: !1103, inlinedAt: !1965)
!1984 = !DILocation(line: 211, column: 5, scope: !1103, inlinedAt: !1965, atomGroup: 8, atomRank: 1)
!1985 = !DILocation(line: 212, column: 17, scope: !1119, inlinedAt: !1965, atomGroup: 433, atomRank: 1)
!1986 = !DILocation(line: 211, column: 5, scope: !1103, inlinedAt: !1965, atomGroup: 436, atomRank: 1)
!1987 = distinct !{!1987, !1101}
!1988 = !DILocation(line: 606, column: 79, scope: !1955, atomGroup: 1, atomRank: 3)
!1989 = !DILocation(line: 606, column: 38, scope: !1955, atomGroup: 1, atomRank: 2)
!1990 = !DILocation(line: 608, column: 19, scope: !1955)
!1991 = !DILocation(line: 608, column: 19, scope: !1955, atomGroup: 2, atomRank: 2)
!1992 = !DILocation(line: 608, column: 5, scope: !1955, atomGroup: 2, atomRank: 1)
!1993 = !DILocation(line: 610, column: 31, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1955, file: !37, line: 608, column: 25)
!1995 = !DILocation(line: 610, column: 34, scope: !1994)
!1996 = !DILocation(line: 610, column: 9, scope: !1994)
!1997 = !DILocation(line: 611, column: 9, scope: !1994, atomGroup: 3, atomRank: 1)
!1998 = !DILocation(line: 613, column: 31, scope: !1994)
!1999 = !DILocation(line: 613, column: 34, scope: !1994)
!2000 = !DILocation(line: 613, column: 9, scope: !1994)
!2001 = !DILocation(line: 614, column: 9, scope: !1994, atomGroup: 4, atomRank: 1)
!2002 = !DILocation(line: 616, column: 31, scope: !1994)
!2003 = !DILocation(line: 616, column: 34, scope: !1994)
!2004 = !DILocation(line: 616, column: 9, scope: !1994)
!2005 = !DILocation(line: 617, column: 9, scope: !1994, atomGroup: 5, atomRank: 1)
!2006 = !DILocation(line: 619, column: 31, scope: !1994)
!2007 = !DILocation(line: 619, column: 9, scope: !1994)
!2008 = !DILocation(line: 620, column: 9, scope: !1994, atomGroup: 6, atomRank: 1)
!2009 = !DILocation(line: 622, column: 1, scope: !1955, atomGroup: 7, atomRank: 1)
!2010 = !DISubprogram(name: "GetWin_Setup", scope: !551, file: !551, line: 138, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2011 = distinct !DISubprogram(name: "Shen_BuildList", scope: !37, file: !37, line: 649, type: !2012, scopeLine: 649, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2023, keyInstructions: true)
!2012 = !DISubroutineType(types: !2013)
!2013 = !{null, !658, !2014}
!2014 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2015, size: 64)
!2015 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenWishFile", file: !543, line: 82, baseType: !2016)
!2016 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenWishFile", file: !543, line: 78, size: 960, elements: !2017)
!2017 = !{!2018, !2020, !2022}
!2018 = !DIDerivedType(tag: DW_TAG_member, name: "list0", scope: !2016, file: !543, line: 79, baseType: !2019, size: 256)
!2019 = !DICompositeType(tag: DW_TAG_array_type, baseType: !617, size: 256, elements: !189)
!2020 = !DIDerivedType(tag: DW_TAG_member, name: "list1", scope: !2016, file: !543, line: 80, baseType: !2021, size: 448, offset: 256)
!2021 = !DICompositeType(tag: DW_TAG_array_type, baseType: !617, size: 448, elements: !152)
!2022 = !DIDerivedType(tag: DW_TAG_member, name: "list2", scope: !2016, file: !543, line: 81, baseType: !2019, size: 256, offset: 704)
!2023 = !{!2024, !2025, !2026, !2027, !2028, !2029, !2030}
!2024 = !DILocalVariable(name: "work", arg: 1, scope: !2011, file: !37, line: 649, type: !658)
!2025 = !DILocalVariable(name: "file", arg: 2, scope: !2011, file: !37, line: 649, type: !2014)
!2026 = !DILocalVariable(name: "a", scope: !2011, file: !37, line: 650, type: !26)
!2027 = !DILocalVariable(name: "b", scope: !2011, file: !37, line: 651, type: !26)
!2028 = !DILocalVariable(name: "c", scope: !2011, file: !37, line: 652, type: !26)
!2029 = !DILocalVariable(name: "r", scope: !2011, file: !37, line: 653, type: !26)
!2030 = !DILocalVariable(name: "list", scope: !2011, file: !37, line: 654, type: !626)
!2031 = !DILocation(line: 0, scope: !2011)
!2032 = !DILocation(line: 656, column: 9, scope: !2033)
!2033 = distinct !DILexicalBlock(scope: !2011, file: !37, line: 656, column: 9)
!2034 = !DILocation(line: 656, column: 28, scope: !2033)
!2035 = !DILocation(line: 656, column: 34, scope: !2033)
!2036 = !DILocation(line: 656, column: 34, scope: !2033, atomGroup: 1, atomRank: 2)
!2037 = !DILocation(line: 665, column: 9, scope: !2011, atomGroup: 8, atomRank: 2)
!2038 = !DILocation(line: 666, column: 11, scope: !2039, atomGroup: 9, atomRank: 2)
!2039 = distinct !DILexicalBlock(scope: !2011, file: !37, line: 666, column: 9)
!2040 = !DILocation(line: 666, column: 16, scope: !2039, atomGroup: 9, atomRank: 1)
!2041 = !DILocation(line: 667, column: 15, scope: !2042)
!2042 = distinct !DILexicalBlock(scope: !2039, file: !37, line: 666, column: 26)
!2043 = !DILocation(line: 667, column: 22, scope: !2042, atomGroup: 11, atomRank: 1)
!2044 = !DILocation(line: 668, column: 15, scope: !2042)
!2045 = !DILocation(line: 668, column: 23, scope: !2042, atomGroup: 12, atomRank: 1)
!2046 = !DILocation(line: 669, column: 9, scope: !2042)
!2047 = !DILocation(line: 670, column: 31, scope: !2042)
!2048 = !DILocation(line: 670, column: 9, scope: !2042)
!2049 = !DILocation(line: 671, column: 16, scope: !2042, atomGroup: 13, atomRank: 2)
!2050 = !DILocation(line: 672, column: 35, scope: !2042)
!2051 = !DILocalVariable(name: "head", arg: 1, scope: !2052, file: !37, line: 641, type: !954)
!2052 = distinct !DISubprogram(name: "ShenList_Fill", scope: !37, file: !37, line: 641, type: !2053, scopeLine: 641, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2055, keyInstructions: true)
!2053 = !DISubroutineType(types: !2054)
!2054 = !{null, !954, !1067, !26}
!2055 = !{!2051, !2056, !2057, !2058}
!2056 = !DILocalVariable(name: "src", arg: 2, scope: !2052, file: !37, line: 641, type: !1067)
!2057 = !DILocalVariable(name: "count", arg: 3, scope: !2052, file: !37, line: 641, type: !26)
!2058 = !DILocalVariable(name: "i", scope: !2052, file: !37, line: 642, type: !26)
!2059 = !DILocation(line: 0, scope: !2052, inlinedAt: !2060)
!2060 = distinct !DILocation(line: 672, column: 9, scope: !2042)
!2061 = !DILocation(line: 0, scope: !1032, inlinedAt: !2062)
!2062 = distinct !DILocation(line: 645, column: 9, scope: !2063, inlinedAt: !2060)
!2063 = distinct !DILexicalBlock(scope: !2064, file: !37, line: 644, column: 33)
!2064 = distinct !DILexicalBlock(scope: !2052, file: !37, line: 644, column: 5)
!2065 = !DILocation(line: 171, column: 15, scope: !1049, inlinedAt: !2062)
!2066 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 5, atomRank: 2)
!2067 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 5, atomRank: 1)
!2068 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2062)
!2069 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2062, atomGroup: 6, atomRank: 2)
!2070 = !DILocation(line: 174, column: 24, scope: !1054, inlinedAt: !2062)
!2071 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2062, atomGroup: 7, atomRank: 1)
!2072 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2062, atomGroup: 8, atomRank: 1)
!2073 = distinct !{!2073, !2074, !2075}
!2074 = !DILocation(line: 172, column: 9, scope: !1054, inlinedAt: !2062)
!2075 = !DILocation(line: 174, column: 32, scope: !1054, inlinedAt: !2062)
!2076 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2062, atomGroup: 9, atomRank: 2)
!2077 = !DILocation(line: 645, column: 33, scope: !2063, inlinedAt: !2060)
!2078 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2060, atomGroup: 5, atomRank: 2)
!2079 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2060, atomGroup: 4, atomRank: 1)
!2080 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 173, atomRank: 2)
!2081 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 173, atomRank: 1)
!2082 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2062, atomGroup: 174, atomRank: 2)
!2083 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2062, atomGroup: 175, atomRank: 1)
!2084 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2062, atomGroup: 176, atomRank: 1)
!2085 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2062, atomGroup: 178, atomRank: 2)
!2086 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2060, atomGroup: 179, atomRank: 2)
!2087 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2060, atomGroup: 180, atomRank: 1)
!2088 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 184, atomRank: 2)
!2089 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 184, atomRank: 1)
!2090 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2062, atomGroup: 185, atomRank: 2)
!2091 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2062, atomGroup: 186, atomRank: 1)
!2092 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2062, atomGroup: 187, atomRank: 1)
!2093 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2062, atomGroup: 189, atomRank: 2)
!2094 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2060, atomGroup: 190, atomRank: 2)
!2095 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2060, atomGroup: 191, atomRank: 1)
!2096 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 195, atomRank: 2)
!2097 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2062, atomGroup: 195, atomRank: 1)
!2098 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2062, atomGroup: 196, atomRank: 2)
!2099 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2062, atomGroup: 197, atomRank: 1)
!2100 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2062, atomGroup: 198, atomRank: 1)
!2101 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2062, atomGroup: 200, atomRank: 2)
!2102 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2060, atomGroup: 202, atomRank: 1)
!2103 = !DILocation(line: 674, column: 5, scope: !2042)
!2104 = !DILocation(line: 674, column: 18, scope: !2105, atomGroup: 15, atomRank: 2)
!2105 = distinct !DILexicalBlock(scope: !2039, file: !37, line: 674, column: 16)
!2106 = !DILocation(line: 674, column: 23, scope: !2105, atomGroup: 15, atomRank: 1)
!2107 = !DILocation(line: 0, scope: !2105)
!2108 = !DILocation(line: 675, column: 22, scope: !2109, atomGroup: 17, atomRank: 1)
!2109 = distinct !DILexicalBlock(scope: !2105, file: !37, line: 674, column: 33)
!2110 = !DILocation(line: 676, column: 23, scope: !2109, atomGroup: 18, atomRank: 1)
!2111 = !DILocation(line: 677, column: 9, scope: !2109)
!2112 = !DILocation(line: 678, column: 9, scope: !2109)
!2113 = !DILocation(line: 680, column: 35, scope: !2109)
!2114 = !DILocation(line: 0, scope: !2052, inlinedAt: !2115)
!2115 = distinct !DILocation(line: 680, column: 9, scope: !2109)
!2116 = !DILocation(line: 0, scope: !1032, inlinedAt: !2117)
!2117 = distinct !DILocation(line: 645, column: 9, scope: !2063, inlinedAt: !2115)
!2118 = !DILocation(line: 171, column: 15, scope: !1049, inlinedAt: !2117)
!2119 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 5, atomRank: 2)
!2120 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 5, atomRank: 1)
!2121 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117)
!2122 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 6, atomRank: 2)
!2123 = !DILocation(line: 174, column: 24, scope: !1054, inlinedAt: !2117)
!2124 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 7, atomRank: 1)
!2125 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 8, atomRank: 1)
!2126 = distinct !{!2126, !2127, !2128}
!2127 = !DILocation(line: 172, column: 9, scope: !1054, inlinedAt: !2117)
!2128 = !DILocation(line: 174, column: 32, scope: !1054, inlinedAt: !2117)
!2129 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 9, atomRank: 2)
!2130 = !DILocation(line: 645, column: 33, scope: !2063, inlinedAt: !2115)
!2131 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 5, atomRank: 2)
!2132 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 4, atomRank: 1)
!2133 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 107, atomRank: 2)
!2134 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 107, atomRank: 1)
!2135 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 108, atomRank: 2)
!2136 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 109, atomRank: 1)
!2137 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 110, atomRank: 1)
!2138 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 112, atomRank: 2)
!2139 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 113, atomRank: 2)
!2140 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 114, atomRank: 1)
!2141 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 118, atomRank: 2)
!2142 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 118, atomRank: 1)
!2143 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 119, atomRank: 2)
!2144 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 120, atomRank: 1)
!2145 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 121, atomRank: 1)
!2146 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 123, atomRank: 2)
!2147 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 124, atomRank: 2)
!2148 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 125, atomRank: 1)
!2149 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 129, atomRank: 2)
!2150 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 129, atomRank: 1)
!2151 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 130, atomRank: 2)
!2152 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 131, atomRank: 1)
!2153 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 132, atomRank: 1)
!2154 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 134, atomRank: 2)
!2155 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 135, atomRank: 2)
!2156 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 136, atomRank: 1)
!2157 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 140, atomRank: 2)
!2158 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 140, atomRank: 1)
!2159 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 141, atomRank: 2)
!2160 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 142, atomRank: 1)
!2161 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 143, atomRank: 1)
!2162 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 145, atomRank: 2)
!2163 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 146, atomRank: 2)
!2164 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 147, atomRank: 1)
!2165 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 151, atomRank: 2)
!2166 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 151, atomRank: 1)
!2167 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 152, atomRank: 2)
!2168 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 153, atomRank: 1)
!2169 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 154, atomRank: 1)
!2170 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 156, atomRank: 2)
!2171 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2115, atomGroup: 157, atomRank: 2)
!2172 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 158, atomRank: 1)
!2173 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 162, atomRank: 2)
!2174 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2117, atomGroup: 162, atomRank: 1)
!2175 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2117, atomGroup: 163, atomRank: 2)
!2176 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2117, atomGroup: 164, atomRank: 1)
!2177 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2117, atomGroup: 165, atomRank: 1)
!2178 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2117, atomGroup: 167, atomRank: 2)
!2179 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2115, atomGroup: 169, atomRank: 1)
!2180 = !DILocation(line: 682, column: 5, scope: !2109)
!2181 = !DILocation(line: 683, column: 22, scope: !2182, atomGroup: 21, atomRank: 1)
!2182 = distinct !DILexicalBlock(scope: !2105, file: !37, line: 682, column: 12)
!2183 = !DILocation(line: 684, column: 23, scope: !2182, atomGroup: 22, atomRank: 1)
!2184 = !DILocation(line: 685, column: 9, scope: !2182)
!2185 = !DILocation(line: 686, column: 9, scope: !2182)
!2186 = !DILocation(line: 0, scope: !2052, inlinedAt: !2187)
!2187 = distinct !DILocation(line: 688, column: 9, scope: !2182)
!2188 = !DILocation(line: 0, scope: !1032, inlinedAt: !2189)
!2189 = distinct !DILocation(line: 645, column: 9, scope: !2063, inlinedAt: !2187)
!2190 = !DILocation(line: 171, column: 15, scope: !1049, inlinedAt: !2189)
!2191 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 5, atomRank: 2)
!2192 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 5, atomRank: 1)
!2193 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2189)
!2194 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2189, atomGroup: 6, atomRank: 2)
!2195 = !DILocation(line: 174, column: 24, scope: !1054, inlinedAt: !2189)
!2196 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2189, atomGroup: 7, atomRank: 1)
!2197 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2189, atomGroup: 8, atomRank: 1)
!2198 = distinct !{!2198, !2199, !2200}
!2199 = !DILocation(line: 172, column: 9, scope: !1054, inlinedAt: !2189)
!2200 = !DILocation(line: 174, column: 32, scope: !1054, inlinedAt: !2189)
!2201 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2189, atomGroup: 9, atomRank: 2)
!2202 = !DILocation(line: 645, column: 33, scope: !2063, inlinedAt: !2187)
!2203 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2187, atomGroup: 5, atomRank: 2)
!2204 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2187, atomGroup: 4, atomRank: 1)
!2205 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 74, atomRank: 2)
!2206 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 74, atomRank: 1)
!2207 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2189, atomGroup: 75, atomRank: 2)
!2208 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2189, atomGroup: 76, atomRank: 1)
!2209 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2189, atomGroup: 77, atomRank: 1)
!2210 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2189, atomGroup: 79, atomRank: 2)
!2211 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2187, atomGroup: 80, atomRank: 2)
!2212 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2187, atomGroup: 81, atomRank: 1)
!2213 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 85, atomRank: 2)
!2214 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 85, atomRank: 1)
!2215 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2189, atomGroup: 86, atomRank: 2)
!2216 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2189, atomGroup: 87, atomRank: 1)
!2217 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2189, atomGroup: 88, atomRank: 1)
!2218 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2189, atomGroup: 90, atomRank: 2)
!2219 = !DILocation(line: 645, column: 44, scope: !2063, inlinedAt: !2187, atomGroup: 91, atomRank: 2)
!2220 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2187, atomGroup: 92, atomRank: 1)
!2221 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 96, atomRank: 2)
!2222 = !DILocation(line: 171, column: 18, scope: !1049, inlinedAt: !2189, atomGroup: 96, atomRank: 1)
!2223 = !DILocation(line: 173, column: 26, scope: !1053, inlinedAt: !2189, atomGroup: 97, atomRank: 2)
!2224 = !DILocation(line: 174, column: 27, scope: !1054, inlinedAt: !2189, atomGroup: 98, atomRank: 1)
!2225 = !DILocation(line: 174, column: 9, scope: !1053, inlinedAt: !2189, atomGroup: 99, atomRank: 1)
!2226 = !DILocation(line: 176, column: 12, scope: !1032, inlinedAt: !2189, atomGroup: 101, atomRank: 2)
!2227 = !DILocation(line: 645, column: 40, scope: !2063, inlinedAt: !2187, atomGroup: 103, atomRank: 1)
!2228 = !DILocation(line: 0, scope: !2039)
!2229 = !DILocation(line: 691, column: 11, scope: !2011)
!2230 = !DILocation(line: 691, column: 15, scope: !2011, atomGroup: 25, atomRank: 1)
!2231 = !DILocation(line: 692, column: 1, scope: !2011, atomGroup: 26, atomRank: 1)
!2232 = !DISubprogram(name: "Rand_Range", scope: !37, file: !37, line: 25, type: !2233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2233 = !DISubroutineType(types: !2234)
!2234 = !{!22, !22}
!2235 = !DISubprogram(name: "ShenScene_Init", scope: !37, file: !37, line: 58, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2236 = distinct !DISubprogram(name: "Shen_Init", scope: !37, file: !37, line: 697, type: !1427, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2237, keyInstructions: true)
!2237 = !{!2238, !2239, !2240, !2247}
!2238 = !DILocalVariable(name: "work", arg: 1, scope: !2236, file: !37, line: 697, type: !658)
!2239 = !DILocalVariable(name: "section", arg: 2, scope: !2236, file: !37, line: 697, type: !26)
!2240 = !DILocalVariable(name: "res", scope: !2236, file: !37, line: 698, type: !2241)
!2241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2242, size: 32)
!2242 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTexRes", file: !551, line: 55, baseType: !2243)
!2243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTexRes", file: !551, line: 52, size: 160, elements: !2244)
!2244 = !{!2245, !2246}
!2245 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2243, file: !551, line: 53, baseType: !588, size: 128)
!2246 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2243, file: !551, line: 54, baseType: !17, size: 32, offset: 128)
!2247 = !DILocalVariable(name: "i", scope: !2236, file: !37, line: 699, type: !26)
!2248 = distinct !DIAssignID()
!2249 = distinct !DIAssignID()
!2250 = !DILocation(line: 0, scope: !2236)
!2251 = !DILocation(line: 698, column: 5, scope: !2236)
!2252 = distinct !DIAssignID()
!2253 = !DILocation(line: 701, column: 67, scope: !2236)
!2254 = !DILocation(line: 701, column: 83, scope: !2236)
!2255 = !DILocation(line: 701, column: 136, scope: !2236)
!2256 = !DILocation(line: 701, column: 79, scope: !2236, atomGroup: 2, atomRank: 2)
!2257 = !DILocation(line: 701, column: 16, scope: !2236, atomGroup: 2, atomRank: 1)
!2258 = !DILocation(line: 702, column: 31, scope: !2236)
!2259 = !DILocation(line: 702, column: 17, scope: !2236, atomGroup: 3, atomRank: 3)
!2260 = !DILocation(line: 702, column: 17, scope: !2236, atomGroup: 3, atomRank: 2)
!2261 = !DILocation(line: 702, column: 11, scope: !2236)
!2262 = !DILocation(line: 702, column: 15, scope: !2236, atomGroup: 3, atomRank: 1)
!2263 = !DILocation(line: 705, column: 75, scope: !2236)
!2264 = !DILocation(line: 705, column: 121, scope: !2236)
!2265 = !DILocation(line: 705, column: 71, scope: !2236, atomGroup: 4, atomRank: 2)
!2266 = !DILocation(line: 705, column: 9, scope: !2236, atomGroup: 4, atomRank: 1)
!2267 = distinct !DIAssignID()
!2268 = !DILocation(line: 706, column: 31, scope: !2236)
!2269 = !DILocation(line: 706, column: 5, scope: !2236)
!2270 = !DILocation(line: 707, column: 20, scope: !2236)
!2271 = !DILocation(line: 707, column: 25, scope: !2236)
!2272 = !DILocation(line: 707, column: 25, scope: !2236, atomGroup: 5, atomRank: 2)
!2273 = !DILocation(line: 707, column: 11, scope: !2236)
!2274 = !DILocation(line: 707, column: 18, scope: !2236, atomGroup: 5, atomRank: 1)
!2275 = !DILocation(line: 708, column: 29, scope: !2236, atomGroup: 6, atomRank: 2)
!2276 = !DILocation(line: 708, column: 5, scope: !2236)
!2277 = !DILocation(line: 708, column: 18, scope: !2236, atomGroup: 6, atomRank: 1)
!2278 = !DILocation(line: 709, column: 25, scope: !2236)
!2279 = !DILocation(line: 709, column: 29, scope: !2236, atomGroup: 7, atomRank: 2)
!2280 = !DILocation(line: 709, column: 5, scope: !2236)
!2281 = !DILocation(line: 709, column: 18, scope: !2236, atomGroup: 7, atomRank: 1)
!2282 = !DILocation(line: 710, column: 25, scope: !2236)
!2283 = !DILocation(line: 710, column: 29, scope: !2236, atomGroup: 8, atomRank: 2)
!2284 = !DILocation(line: 710, column: 5, scope: !2236)
!2285 = !DILocation(line: 710, column: 18, scope: !2236, atomGroup: 8, atomRank: 1)
!2286 = !DILocation(line: 711, column: 25, scope: !2236)
!2287 = !DILocation(line: 711, column: 29, scope: !2236, atomGroup: 9, atomRank: 2)
!2288 = !DILocation(line: 711, column: 5, scope: !2236)
!2289 = !DILocation(line: 711, column: 18, scope: !2236, atomGroup: 9, atomRank: 1)
!2290 = !DILocation(line: 712, column: 25, scope: !2236)
!2291 = !DILocation(line: 712, column: 29, scope: !2236, atomGroup: 10, atomRank: 2)
!2292 = !DILocation(line: 712, column: 5, scope: !2236)
!2293 = !DILocation(line: 712, column: 18, scope: !2236, atomGroup: 10, atomRank: 1)
!2294 = !DILocation(line: 713, column: 25, scope: !2236)
!2295 = !DILocation(line: 713, column: 29, scope: !2236, atomGroup: 11, atomRank: 2)
!2296 = !DILocation(line: 713, column: 5, scope: !2236)
!2297 = !DILocation(line: 713, column: 18, scope: !2236, atomGroup: 11, atomRank: 1)
!2298 = !DILocation(line: 714, column: 5, scope: !2236)
!2299 = !DILocation(line: 714, column: 18, scope: !2236, atomGroup: 12, atomRank: 1)
!2300 = !DILocation(line: 717, column: 94, scope: !2301)
!2301 = distinct !DILexicalBlock(scope: !2302, file: !37, line: 716, column: 29)
!2302 = distinct !DILexicalBlock(scope: !2236, file: !37, line: 716, column: 5)
!2303 = !DILocation(line: 717, column: 103, scope: !2301)
!2304 = !DILocation(line: 717, column: 149, scope: !2301)
!2305 = !DILocation(line: 717, column: 99, scope: !2301)
!2306 = !DILocation(line: 717, column: 39, scope: !2301)
!2307 = !DILocation(line: 717, column: 9, scope: !2301)
!2308 = !DILocation(line: 721, column: 66, scope: !2236)
!2309 = !DILocation(line: 721, column: 75, scope: !2236)
!2310 = !DILocation(line: 721, column: 121, scope: !2236)
!2311 = !DILocation(line: 721, column: 71, scope: !2236, atomGroup: 18, atomRank: 2)
!2312 = !DILocation(line: 721, column: 9, scope: !2236, atomGroup: 18, atomRank: 1)
!2313 = distinct !DIAssignID()
!2314 = !DILocation(line: 722, column: 31, scope: !2236)
!2315 = !DILocation(line: 722, column: 5, scope: !2236)
!2316 = !DILocation(line: 724, column: 73, scope: !2236)
!2317 = !DILocation(line: 724, column: 82, scope: !2236)
!2318 = !DILocation(line: 724, column: 128, scope: !2236)
!2319 = !DILocation(line: 724, column: 78, scope: !2236)
!2320 = !DILocation(line: 724, column: 18, scope: !2236)
!2321 = !DILocation(line: 724, column: 137, scope: !2236)
!2322 = !DILocation(line: 724, column: 5, scope: !2236)
!2323 = !DILocation(line: 727, column: 72, scope: !2236)
!2324 = !DILocation(line: 727, column: 81, scope: !2236)
!2325 = !DILocation(line: 727, column: 127, scope: !2236)
!2326 = !DILocation(line: 727, column: 77, scope: !2236, atomGroup: 19, atomRank: 2)
!2327 = !DILocation(line: 727, column: 11, scope: !2236)
!2328 = !DILocation(line: 727, column: 15, scope: !2236, atomGroup: 19, atomRank: 1)
!2329 = !DILocation(line: 729, column: 82, scope: !2236)
!2330 = !DILocation(line: 729, column: 128, scope: !2236)
!2331 = !DILocation(line: 729, column: 78, scope: !2236)
!2332 = !DILocation(line: 729, column: 18, scope: !2236)
!2333 = !DILocation(line: 729, column: 137, scope: !2236)
!2334 = !DILocation(line: 729, column: 157, scope: !2236)
!2335 = !DILocation(line: 729, column: 5, scope: !2236)
!2336 = !DILocation(line: 731, column: 72, scope: !2236)
!2337 = !DILocation(line: 731, column: 81, scope: !2236)
!2338 = !DILocation(line: 731, column: 128, scope: !2236)
!2339 = !DILocation(line: 731, column: 77, scope: !2236)
!2340 = !DILocation(line: 731, column: 17, scope: !2236)
!2341 = !DILocation(line: 731, column: 143, scope: !2236)
!2342 = !DILocation(line: 731, column: 137, scope: !2236)
!2343 = !DILocation(line: 731, column: 5, scope: !2236)
!2344 = !DILocation(line: 733, column: 73, scope: !2236)
!2345 = !DILocation(line: 733, column: 82, scope: !2236)
!2346 = !DILocation(line: 733, column: 128, scope: !2236)
!2347 = !DILocation(line: 733, column: 78, scope: !2236)
!2348 = !DILocation(line: 733, column: 18, scope: !2236)
!2349 = !DILocation(line: 733, column: 5, scope: !2236)
!2350 = !DILocation(line: 735, column: 74, scope: !2236)
!2351 = !DILocation(line: 735, column: 83, scope: !2236)
!2352 = !DILocation(line: 735, column: 129, scope: !2236)
!2353 = !DILocation(line: 735, column: 79, scope: !2236, atomGroup: 20, atomRank: 2)
!2354 = !DILocation(line: 735, column: 11, scope: !2236)
!2355 = !DILocation(line: 735, column: 17, scope: !2236, atomGroup: 20, atomRank: 1)
!2356 = !DILocation(line: 737, column: 81, scope: !2236)
!2357 = !DILocation(line: 737, column: 128, scope: !2236)
!2358 = !DILocation(line: 737, column: 77, scope: !2236)
!2359 = !DILocation(line: 737, column: 17, scope: !2236)
!2360 = !DILocation(line: 737, column: 5, scope: !2236)
!2361 = !DILocation(line: 740, column: 73, scope: !2236)
!2362 = !DILocation(line: 740, column: 82, scope: !2236)
!2363 = !DILocation(line: 740, column: 129, scope: !2236)
!2364 = !DILocation(line: 740, column: 78, scope: !2236, atomGroup: 21, atomRank: 2)
!2365 = !DILocation(line: 740, column: 11, scope: !2236)
!2366 = !DILocation(line: 740, column: 16, scope: !2236, atomGroup: 21, atomRank: 1)
!2367 = !DILocation(line: 742, column: 37, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !2369, file: !37, line: 741, column: 29)
!2369 = distinct !DILexicalBlock(scope: !2236, file: !37, line: 741, column: 5)
!2370 = !DILocation(line: 742, column: 9, scope: !2368)
!2371 = !DILocation(line: 743, column: 9, scope: !2368)
!2372 = !DILocation(line: 742, column: 23, scope: !2368)
!2373 = !DILocation(line: 742, column: 43, scope: !2368)
!2374 = !DILocation(line: 747, column: 8, scope: !2375)
!2375 = distinct !DILexicalBlock(scope: !2236, file: !37, line: 747, column: 8)
!2376 = !DILocation(line: 747, column: 8, scope: !2375, atomGroup: 27, atomRank: 2)
!2377 = !DILocation(line: 747, column: 8, scope: !2375, atomGroup: 27, atomRank: 1)
!2378 = !DILocalVariable(name: "work", arg: 1, scope: !2379, file: !37, line: 319, type: !658)
!2379 = distinct !DISubprogram(name: "Wish_Build", scope: !37, file: !37, line: 319, type: !656, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2380, keyInstructions: true)
!2380 = !{!2378, !2381}
!2381 = !DILocalVariable(name: "preview", scope: !2379, file: !37, line: 320, type: !188)
!2382 = !DILocation(line: 0, scope: !2379, inlinedAt: !2383)
!2383 = distinct !DILocation(line: 747, column: 41, scope: !2375)
!2384 = !DILocation(line: 320, column: 41, scope: !2379, inlinedAt: !2383, atomGroup: 1, atomRank: 3)
!2385 = !DILocation(line: 320, column: 41, scope: !2379, inlinedAt: !2383, atomGroup: 1, atomRank: 2)
!2386 = !DILocation(line: 321, column: 8, scope: !2387, inlinedAt: !2383, atomGroup: 2, atomRank: 2)
!2387 = distinct !DILexicalBlock(scope: !2379, file: !37, line: 321, column: 8)
!2388 = !DILocation(line: 321, column: 16, scope: !2387, inlinedAt: !2383, atomGroup: 2, atomRank: 1)
!2389 = !DILocation(line: 321, column: 19, scope: !2387, inlinedAt: !2383)
!2390 = !DILocation(line: 321, column: 35, scope: !2387, inlinedAt: !2383, atomGroup: 3, atomRank: 1)
!2391 = !DILocation(line: 321, column: 58, scope: !2387, inlinedAt: !2383)
!2392 = !DILocation(line: 321, column: 58, scope: !2387, inlinedAt: !2383, atomGroup: 5, atomRank: 2)
!2393 = !DILocation(line: 321, column: 54, scope: !2387, inlinedAt: !2383, atomGroup: 5, atomRank: 1)
!2394 = !DILocation(line: 321, column: 90, scope: !2387, inlinedAt: !2383, atomGroup: 6, atomRank: 2)
!2395 = !DILocation(line: 321, column: 69, scope: !2387, inlinedAt: !2383)
!2396 = !DILocation(line: 322, column: 38, scope: !2387, inlinedAt: !2383)
!2397 = !DILocation(line: 322, column: 57, scope: !2387, inlinedAt: !2383)
!2398 = !DILocation(line: 322, column: 62, scope: !2387, inlinedAt: !2383)
!2399 = !DILocalVariable(name: "extended", arg: 1, scope: !2400, file: !37, line: 309, type: !27)
!2400 = distinct !DISubprogram(name: "Wish_PickDragon", scope: !37, file: !37, line: 309, type: !1146, scopeLine: 309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2401, keyInstructions: true)
!2401 = !{!2399, !2402, !2403, !2404}
!2402 = !DILocalVariable(name: "last", scope: !2400, file: !37, line: 310, type: !27)
!2403 = !DILocalVariable(name: "total", scope: !2400, file: !37, line: 311, type: !27)
!2404 = !DILocalVariable(name: "dragon", scope: !2400, file: !37, line: 313, type: !27)
!2405 = !DILocation(line: 0, scope: !2400, inlinedAt: !2406)
!2406 = distinct !DILocation(line: 322, column: 21, scope: !2387, inlinedAt: !2383)
!2407 = !DILocation(line: 310, column: 14, scope: !2400, inlinedAt: !2406, atomGroup: 1, atomRank: 2)
!2408 = !DILocation(line: 312, column: 12, scope: !2409, inlinedAt: !2406, atomGroup: 3, atomRank: 2)
!2409 = distinct !DILexicalBlock(scope: !2400, file: !37, line: 312, column: 8)
!2410 = !DILocation(line: 312, column: 15, scope: !2409, inlinedAt: !2406, atomGroup: 3, atomRank: 1)
!2411 = !DILocation(line: 312, column: 23, scope: !2409, inlinedAt: !2406)
!2412 = !DILocation(line: 312, column: 21, scope: !2409, inlinedAt: !2406, atomGroup: 4, atomRank: 2)
!2413 = !DILocation(line: 312, column: 15, scope: !2409, inlinedAt: !2406, atomGroup: 4, atomRank: 1)
!2414 = !DILocation(line: 312, column: 44, scope: !2409, inlinedAt: !2406, atomGroup: 6, atomRank: 1)
!2415 = !DILocation(line: 312, column: 37, scope: !2409, inlinedAt: !2406)
!2416 = !DILocation(line: 313, column: 51, scope: !2400, inlinedAt: !2406)
!2417 = !DILocalVariable(name: "weights", scope: !2418, file: !37, line: 299, type: !2428)
!2418 = distinct !DISubprogram(name: "Wish_DrawDragon", scope: !37, file: !37, line: 298, type: !2419, scopeLine: 298, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2421, keyInstructions: true)
!2419 = !DISubroutineType(types: !2420)
!2420 = !{!27, !27, !27, !27}
!2421 = !{!2422, !2423, !2424, !2417, !2425, !2426, !2427}
!2422 = !DILocalVariable(name: "extended", arg: 1, scope: !2418, file: !37, line: 298, type: !27)
!2423 = !DILocalVariable(name: "last", arg: 2, scope: !2418, file: !37, line: 298, type: !27)
!2424 = !DILocalVariable(name: "roll", arg: 3, scope: !2418, file: !37, line: 298, type: !27)
!2425 = !DILocalVariable(name: "count", scope: !2418, file: !37, line: 299, type: !27)
!2426 = !DILocalVariable(name: "total", scope: !2418, file: !37, line: 299, type: !27)
!2427 = !DILocalVariable(name: "i", scope: !2418, file: !37, line: 299, type: !27)
!2428 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 128, elements: !189)
!2429 = !DILocation(line: 0, scope: !2418, inlinedAt: !2430)
!2430 = distinct !DILocation(line: 313, column: 16, scope: !2400, inlinedAt: !2406)
!2431 = !DILocation(line: 299, column: 5, scope: !2418, inlinedAt: !2430)
!2432 = !DILocation(line: 299, column: 9, scope: !2418, inlinedAt: !2430, atomGroup: 1, atomRank: 1)
!2433 = distinct !DIAssignID()
!2434 = !DILocation(line: 299, column: 40, scope: !2418, inlinedAt: !2430)
!2435 = !DILocation(line: 299, column: 40, scope: !2418, inlinedAt: !2430, atomGroup: 2, atomRank: 2)
!2436 = !DILocation(line: 300, column: 8, scope: !2437, inlinedAt: !2430, atomGroup: 4, atomRank: 1)
!2437 = distinct !DILexicalBlock(scope: !2418, file: !37, line: 300, column: 8)
!2438 = !DILocation(line: 300, column: 29, scope: !2437, inlinedAt: !2430)
!2439 = !DILocation(line: 300, column: 39, scope: !2437, inlinedAt: !2430, atomGroup: 6, atomRank: 1)
!2440 = distinct !DIAssignID()
!2441 = !DILocation(line: 300, column: 28, scope: !2437, inlinedAt: !2430, atomGroup: 5, atomRank: 1)
!2442 = distinct !DIAssignID()
!2443 = !DILocation(line: 300, column: 18, scope: !2437, inlinedAt: !2430)
!2444 = !DILocation(line: 301, column: 5, scope: !2418, inlinedAt: !2430, atomGroup: 58, atomRank: 1)
!2445 = !DILocation(line: 301, column: 5, scope: !2418, inlinedAt: !2430)
!2446 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 10, atomRank: 2)
!2447 = distinct !DILexicalBlock(scope: !2448, file: !37, line: 301, column: 28)
!2448 = distinct !DILexicalBlock(scope: !2418, file: !37, line: 301, column: 5)
!2449 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 10, atomRank: 1)
!2450 = !DILocation(line: 301, column: 43, scope: !2447, inlinedAt: !2430)
!2451 = !DILocation(line: 301, column: 41, scope: !2447, inlinedAt: !2430, atomGroup: 11, atomRank: 2)
!2452 = !DILocation(line: 301, column: 36, scope: !2447, inlinedAt: !2430)
!2453 = !DILocation(line: 301, column: 22, scope: !2448, inlinedAt: !2430, atomGroup: 12, atomRank: 2)
!2454 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 470, atomRank: 2)
!2455 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 470, atomRank: 1)
!2456 = !DILocation(line: 301, column: 41, scope: !2447, inlinedAt: !2430, atomGroup: 471, atomRank: 2)
!2457 = !DILocation(line: 301, column: 22, scope: !2448, inlinedAt: !2430, atomGroup: 472, atomRank: 2)
!2458 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 475, atomRank: 2)
!2459 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 475, atomRank: 1)
!2460 = !DILocation(line: 301, column: 41, scope: !2447, inlinedAt: !2430, atomGroup: 476, atomRank: 2)
!2461 = !DILocation(line: 301, column: 22, scope: !2448, inlinedAt: !2430, atomGroup: 477, atomRank: 2)
!2462 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 480, atomRank: 2)
!2463 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 480, atomRank: 1)
!2464 = !DILocation(line: 301, column: 41, scope: !2447, inlinedAt: !2430, atomGroup: 481, atomRank: 2)
!2465 = !DILocation(line: 301, column: 22, scope: !2448, inlinedAt: !2430, atomGroup: 482, atomRank: 2)
!2466 = !DILocation(line: 301, column: 5, scope: !2418, inlinedAt: !2430, atomGroup: 484, atomRank: 1)
!2467 = distinct !{!2467, !2445, !2468}
!2468 = !DILocation(line: 301, column: 52, scope: !2418, inlinedAt: !2430)
!2469 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430)
!2470 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 465, atomRank: 2)
!2471 = !DILocation(line: 301, column: 29, scope: !2447, inlinedAt: !2430, atomGroup: 465, atomRank: 1)
!2472 = !DILocation(line: 301, column: 41, scope: !2447, inlinedAt: !2430, atomGroup: 466, atomRank: 2)
!2473 = !DILocation(line: 301, column: 22, scope: !2448, inlinedAt: !2430, atomGroup: 467, atomRank: 2)
!2474 = !DILocation(line: 301, column: 5, scope: !2418, inlinedAt: !2430, atomGroup: 469, atomRank: 1)
!2475 = distinct !{!2475, !1101}
!2476 = !DILocation(line: 302, column: 13, scope: !2477, inlinedAt: !2430, atomGroup: 14, atomRank: 2)
!2477 = distinct !DILexicalBlock(scope: !2418, file: !37, line: 302, column: 8)
!2478 = !DILocation(line: 302, column: 13, scope: !2477, inlinedAt: !2430, atomGroup: 14, atomRank: 1)
!2479 = !DILocation(line: 303, column: 9, scope: !2418, inlinedAt: !2430, atomGroup: 16, atomRank: 2)
!2480 = !DILocation(line: 303, column: 24, scope: !2481, inlinedAt: !2430, atomGroup: 17, atomRank: 2)
!2481 = distinct !DILexicalBlock(scope: !2418, file: !37, line: 303, column: 20)
!2482 = !DILocation(line: 303, column: 24, scope: !2481, inlinedAt: !2430, atomGroup: 17, atomRank: 1)
!2483 = !DILocation(line: 304, column: 5, scope: !2418, inlinedAt: !2430, atomGroup: 60, atomRank: 1)
!2484 = !DILocation(line: 304, column: 29, scope: !2485, inlinedAt: !2430, atomGroup: 22, atomRank: 2)
!2485 = distinct !DILexicalBlock(scope: !2486, file: !37, line: 304, column: 28)
!2486 = distinct !DILexicalBlock(scope: !2418, file: !37, line: 304, column: 5)
!2487 = !DILocation(line: 304, column: 29, scope: !2485, inlinedAt: !2430, atomGroup: 22, atomRank: 1)
!2488 = !DILocation(line: 304, column: 45, scope: !2489, inlinedAt: !2430)
!2489 = distinct !DILexicalBlock(scope: !2490, file: !37, line: 304, column: 40)
!2490 = distinct !DILexicalBlock(scope: !2485, file: !37, line: 304, column: 36)
!2491 = !DILocation(line: 304, column: 44, scope: !2489, inlinedAt: !2430, atomGroup: 23, atomRank: 2)
!2492 = !DILocation(line: 304, column: 44, scope: !2489, inlinedAt: !2430, atomGroup: 23, atomRank: 1)
!2493 = !DILocation(line: 304, column: 69, scope: !2490, inlinedAt: !2430, atomGroup: 25, atomRank: 2)
!2494 = !DILocation(line: 304, column: 82, scope: !2490, inlinedAt: !2430)
!2495 = !DILocation(line: 304, column: 22, scope: !2486, inlinedAt: !2430, atomGroup: 26, atomRank: 2)
!2496 = !DILocation(line: 304, column: 29, scope: !2485, inlinedAt: !2430, atomGroup: 485, atomRank: 2)
!2497 = !DILocation(line: 304, column: 29, scope: !2485, inlinedAt: !2430, atomGroup: 485, atomRank: 1)
!2498 = !DILocation(line: 304, column: 44, scope: !2489, inlinedAt: !2430, atomGroup: 486, atomRank: 2)
!2499 = !DILocation(line: 304, column: 44, scope: !2489, inlinedAt: !2430, atomGroup: 486, atomRank: 1)
!2500 = !DILocation(line: 304, column: 69, scope: !2490, inlinedAt: !2430, atomGroup: 487, atomRank: 2)
!2501 = !DILocation(line: 304, column: 22, scope: !2486, inlinedAt: !2430, atomGroup: 488, atomRank: 2)
!2502 = !DILocation(line: 304, column: 14, scope: !2486, inlinedAt: !2430, atomGroup: 489, atomRank: 1)
!2503 = !DILocation(line: 304, column: 5, scope: !2418, inlinedAt: !2430, atomGroup: 490, atomRank: 1)
!2504 = distinct !{!2504, !2505, !2506}
!2505 = !DILocation(line: 304, column: 5, scope: !2418, inlinedAt: !2430)
!2506 = !DILocation(line: 304, column: 82, scope: !2418, inlinedAt: !2430)
!2507 = !DILocation(line: 306, column: 1, scope: !2418, inlinedAt: !2430)
!2508 = !DILocation(line: 314, column: 5, scope: !2400, inlinedAt: !2406)
!2509 = !DILocation(line: 315, column: 5, scope: !2400, inlinedAt: !2406)
!2510 = !DILocation(line: 0, scope: !2387, inlinedAt: !2383)
!2511 = !DILocation(line: 323, column: 11, scope: !2379, inlinedAt: !2383, atomGroup: 8, atomRank: 1)
!2512 = !DILocation(line: 323, column: 25, scope: !2379, inlinedAt: !2383, atomGroup: 9, atomRank: 1)
!2513 = !DILocation(line: 324, column: 28, scope: !2379, inlinedAt: !2383, atomGroup: 11, atomRank: 2)
!2514 = !DILocation(line: 324, column: 18, scope: !2379, inlinedAt: !2383, atomGroup: 11, atomRank: 1)
!2515 = !DILocation(line: 324, column: 11, scope: !2379, inlinedAt: !2383)
!2516 = !DILocation(line: 324, column: 17, scope: !2379, inlinedAt: !2383, atomGroup: 10, atomRank: 1)
!2517 = !DILocation(line: 325, column: 29, scope: !2379, inlinedAt: !2383)
!2518 = !DILocation(line: 325, column: 19, scope: !2379, inlinedAt: !2383, atomGroup: 12, atomRank: 2)
!2519 = !DILocation(line: 325, column: 11, scope: !2379, inlinedAt: !2383)
!2520 = !DILocation(line: 325, column: 18, scope: !2379, inlinedAt: !2383, atomGroup: 12, atomRank: 1)
!2521 = !DILocation(line: 326, column: 5, scope: !2379, inlinedAt: !2383)
!2522 = !DILocation(line: 328, column: 27, scope: !2379, inlinedAt: !2383)
!2523 = !DILocation(line: 328, column: 5, scope: !2379, inlinedAt: !2383)
!2524 = !DILocation(line: 329, column: 25, scope: !2379, inlinedAt: !2383, atomGroup: 13, atomRank: 2)
!2525 = !DILocation(line: 329, column: 21, scope: !2379, inlinedAt: !2383)
!2526 = !DILocation(line: 329, column: 24, scope: !2379, inlinedAt: !2383, atomGroup: 14, atomRank: 1)
!2527 = !DILocation(line: 329, column: 11, scope: !2379, inlinedAt: !2383)
!2528 = !DILocation(line: 329, column: 14, scope: !2379, inlinedAt: !2383, atomGroup: 13, atomRank: 1)
!2529 = !DILocation(line: 747, column: 41, scope: !2375)
!2530 = !DILocation(line: 748, column: 86, scope: !2375)
!2531 = !DILocation(line: 748, column: 95, scope: !2375)
!2532 = !DILocation(line: 748, column: 141, scope: !2375)
!2533 = !DILocation(line: 748, column: 91, scope: !2375)
!2534 = !DILocation(line: 748, column: 31, scope: !2375)
!2535 = !DILocation(line: 748, column: 10, scope: !2375)
!2536 = !DILocation(line: 749, column: 5, scope: !2236)
!2537 = !DILocation(line: 749, column: 16, scope: !2236)
!2538 = !DILocation(line: 749, column: 28, scope: !2236)
!2539 = !DILocation(line: 749, column: 28, scope: !2236, atomGroup: 28, atomRank: 2)
!2540 = !DILocation(line: 749, column: 28, scope: !2236, atomGroup: 28, atomRank: 1)
!2541 = !DILocation(line: 750, column: 1, scope: !2236)
!2542 = !DILocation(line: 750, column: 1, scope: !2236, atomGroup: 29, atomRank: 1)
!2543 = !DISubprogram(name: "Sprite_Unpack", scope: !37, file: !37, line: 26, type: !2544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2544 = !DISubroutineType(types: !2545)
!2545 = !{!529, !529, !529, !1511}
!2546 = !DISubprogram(name: "Res_RelocateOffsets", scope: !37, file: !37, line: 28, type: !2547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2547 = !DISubroutineType(types: !2548)
!2548 = !{null, !529, !529, !529}
!2549 = !DISubprogram(name: "Flash_Create", scope: !37, file: !37, line: 40, type: !2550, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2550 = !DISubroutineType(types: !2551)
!2551 = !{null, !1556, !529, !529}
!2552 = !DISubprogram(name: "IconWin_Init", scope: !551, file: !551, line: 168, type: !2553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2553 = !DISubroutineType(types: !2554)
!2554 = !{null, !2555, !2556}
!2555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!2556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2242, size: 64)
!2557 = !DISubprogram(name: "MsgWin_Init4", linkageName: "MsgWin_Init", scope: !37, file: !37, line: 60, type: !2558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2558 = !DISubroutineType(types: !2559)
!2559 = !{null, !2555, !529, !26, !529}
!2560 = !DISubprogram(name: "Dialog_Init", scope: !37, file: !37, line: 61, type: !2561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2561 = !DISubroutineType(types: !2562)
!2562 = !{null, !2555, !2555, !26}
!2563 = !DISubprogram(name: "ShenCfm_Init", scope: !37, file: !37, line: 65, type: !2564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2564 = !DISubroutineType(types: !2565)
!2565 = !{null, !2555}
!2566 = !DISubprogram(name: "GetWin_Init", scope: !551, file: !551, line: 131, type: !2567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2567 = !DISubroutineType(types: !2568)
!2568 = !{null, !2555, !26}
!2569 = !DISubprogram(name: "TextBox_Init", scope: !551, file: !551, line: 86, type: !2570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2570 = !DISubroutineType(types: !2571)
!2571 = !{null, !1954, !529, !22}
!2572 = !DISubprogram(name: "TextBox_SetRect", scope: !551, file: !551, line: 90, type: !2573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2573 = !DISubroutineType(types: !2574)
!2574 = !{null, !1954, !26, !26, !26, !26}
!2575 = !DILocation(line: 0, scope: !655)
!2576 = !DILocation(line: 757, column: 9, scope: !664)
!2577 = !DILocation(line: 759, column: 1, scope: !655, atomGroup: 6, atomRank: 1)
!2578 = !DISubprogram(name: "Flash_Advance", scope: !37, file: !37, line: 42, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2579 = distinct !DISubprogram(name: "Shen_Draw", scope: !37, file: !37, line: 821, type: !656, scopeLine: 821, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2580, keyInstructions: true)
!2580 = !{!2581, !2582}
!2581 = !DILocalVariable(name: "work", arg: 1, scope: !2579, file: !37, line: 821, type: !658)
!2582 = !DILocalVariable(name: "i", scope: !2579, file: !37, line: 822, type: !26)
!2583 = !DILocation(line: 0, scope: !2579)
!2584 = !DILocation(line: 824, column: 17, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2579, file: !37, line: 824, column: 9)
!2586 = !DILocation(line: 824, column: 23, scope: !2585)
!2587 = !DILocation(line: 824, column: 23, scope: !2585, atomGroup: 1, atomRank: 2)
!2588 = !DILocation(line: 824, column: 9, scope: !2585, atomGroup: 1, atomRank: 1)
!2589 = !DILocation(line: 825, column: 13, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2591, file: !37, line: 825, column: 13)
!2591 = distinct !DILexicalBlock(scope: !2585, file: !37, line: 824, column: 33)
!2592 = !DILocation(line: 825, column: 34, scope: !2590, atomGroup: 2, atomRank: 2)
!2593 = !DILocation(line: 825, column: 34, scope: !2590, atomGroup: 2, atomRank: 1)
!2594 = !DILocation(line: 826, column: 25, scope: !2595)
!2595 = distinct !DILexicalBlock(scope: !2590, file: !37, line: 825, column: 40)
!2596 = !DILocation(line: 826, column: 25, scope: !2595, atomGroup: 3, atomRank: 2)
!2597 = !DILocation(line: 827, column: 9, scope: !2595)
!2598 = !DILocation(line: 828, column: 28, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2585, file: !37, line: 828, column: 16)
!2600 = !DILocation(line: 828, column: 28, scope: !2599, atomGroup: 4, atomRank: 2)
!2601 = !DILocation(line: 828, column: 28, scope: !2599, atomGroup: 4, atomRank: 1)
!2602 = !DILocation(line: 829, column: 9, scope: !2603)
!2603 = distinct !DILexicalBlock(scope: !2599, file: !37, line: 828, column: 37)
!2604 = !DILocation(line: 830, column: 9, scope: !2603)
!2605 = !DILocation(line: 831, column: 21, scope: !2603)
!2606 = !DILocation(line: 831, column: 21, scope: !2603, atomGroup: 5, atomRank: 2)
!2607 = !DILocation(line: 832, column: 5, scope: !2603)
!2608 = !DILocation(line: 0, scope: !2585)
!2609 = !DILocation(line: 833, column: 8, scope: !2610)
!2610 = distinct !DILexicalBlock(scope: !2579, file: !37, line: 833, column: 8)
!2611 = !DILocation(line: 833, column: 18, scope: !2610, atomGroup: 6, atomRank: 2)
!2612 = !DILocation(line: 833, column: 18, scope: !2610, atomGroup: 6, atomRank: 1)
!2613 = !DILocation(line: 833, column: 22, scope: !2610)
!2614 = !DILocation(line: 834, column: 5, scope: !2579)
!2615 = !DILocation(line: 837, column: 14, scope: !2616)
!2616 = distinct !DILexicalBlock(scope: !2617, file: !37, line: 837, column: 13)
!2617 = distinct !DILexicalBlock(scope: !2618, file: !37, line: 835, column: 29)
!2618 = distinct !DILexicalBlock(scope: !2579, file: !37, line: 835, column: 5)
!2619 = !DILocation(line: 837, column: 14, scope: !2616, atomGroup: 10, atomRank: 2)
!2620 = !DILocation(line: 837, column: 13, scope: !2616, atomGroup: 10, atomRank: 1)
!2621 = !DILocation(line: 839, column: 9, scope: !2616)
!2622 = !DILocation(line: 842, column: 10, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2579, file: !37, line: 842, column: 9)
!2624 = !DILocation(line: 842, column: 10, scope: !2623, atomGroup: 13, atomRank: 2)
!2625 = !DILocation(line: 842, column: 9, scope: !2623, atomGroup: 13, atomRank: 1)
!2626 = !DILocation(line: 844, column: 5, scope: !2623)
!2627 = !DILocation(line: 845, column: 5, scope: !2579)
!2628 = !DILocation(line: 846, column: 9, scope: !2629)
!2629 = distinct !DILexicalBlock(scope: !2579, file: !37, line: 846, column: 9)
!2630 = !DILocation(line: 846, column: 19, scope: !2629, atomGroup: 14, atomRank: 2)
!2631 = !DILocation(line: 846, column: 19, scope: !2629, atomGroup: 14, atomRank: 1)
!2632 = !DILocation(line: 846, column: 47, scope: !2629)
!2633 = !DILocation(line: 846, column: 23, scope: !2629)
!2634 = !DILocation(line: 847, column: 5, scope: !2579)
!2635 = !DILocation(line: 848, column: 5, scope: !2579)
!2636 = !DILocation(line: 849, column: 1, scope: !2579, atomGroup: 15, atomRank: 1)
!2637 = !DISubprogram(name: "ShenScene_GetState", scope: !37, file: !37, line: 55, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2638 = !DISubprogram(name: "IconWin_Open", scope: !551, file: !551, line: 171, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2639 = !DISubprogram(name: "MsgWin_Open", scope: !551, file: !551, line: 153, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2640 = !DISubprogram(name: "ShenScene_Update", scope: !37, file: !37, line: 57, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2641 = !DISubprogram(name: "Flash_Draw", scope: !37, file: !37, line: 43, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2642 = !DISubprogram(name: "IconWin_Draw", scope: !551, file: !551, line: 170, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2643 = !DISubprogram(name: "GetWin_Draw", scope: !551, file: !551, line: 133, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2644 = !DISubprogram(name: "MsgWin_Draw", scope: !551, file: !551, line: 152, type: !2645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2645 = !DISubroutineType(types: !2646)
!2646 = !{null, !26, !26, !26}
!2647 = !DISubprogram(name: "ShenCfm_Draw", scope: !37, file: !37, line: 67, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2648 = !DISubprogram(name: "Dialog_Draw", scope: !37, file: !37, line: 63, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2649 = distinct !DISubprogram(name: "Shen_Term", scope: !37, file: !37, line: 852, type: !656, scopeLine: 852, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2650, keyInstructions: true)
!2650 = !{!2651, !2652}
!2651 = !DILocalVariable(name: "work", arg: 1, scope: !2649, file: !37, line: 852, type: !658)
!2652 = !DILocalVariable(name: "i", scope: !2649, file: !37, line: 853, type: !26)
!2653 = !DILocation(line: 0, scope: !2649)
!2654 = !DILocation(line: 856, column: 9, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2656, file: !37, line: 855, column: 29)
!2656 = distinct !DILexicalBlock(scope: !2649, file: !37, line: 855, column: 5)
!2657 = !DILocation(line: 0, scope: !951, inlinedAt: !2658)
!2658 = distinct !DILocation(line: 858, column: 5, scope: !2649)
!2659 = !DILocation(line: 121, column: 44, scope: !951, inlinedAt: !2658)
!2660 = !DILocation(line: 121, column: 44, scope: !951, inlinedAt: !2658, atomGroup: 1, atomRank: 2)
!2661 = !DILocation(line: 124, column: 18, scope: !951, inlinedAt: !2658)
!2662 = !DILocation(line: 124, column: 21, scope: !951, inlinedAt: !2658, atomGroup: 252, atomRank: 1)
!2663 = !DILocation(line: 124, column: 5, scope: !951, inlinedAt: !2658, atomGroup: 253, atomRank: 1)
!2664 = !DILocation(line: 125, column: 22, scope: !966, inlinedAt: !2658)
!2665 = !DILocation(line: 125, column: 22, scope: !966, inlinedAt: !2658, atomGroup: 4, atomRank: 2)
!2666 = !DILocation(line: 126, column: 19, scope: !966, inlinedAt: !2658)
!2667 = !DILocation(line: 126, column: 9, scope: !966, inlinedAt: !2658)
!2668 = !DILocation(line: 124, column: 21, scope: !951, inlinedAt: !2658, atomGroup: 2, atomRank: 1)
!2669 = !DILocation(line: 124, column: 5, scope: !951, inlinedAt: !2658, atomGroup: 3, atomRank: 1)
!2670 = distinct !{!2670, !2671, !2672}
!2671 = !DILocation(line: 124, column: 5, scope: !951, inlinedAt: !2658)
!2672 = !DILocation(line: 128, column: 5, scope: !951, inlinedAt: !2658)
!2673 = !DILocation(line: 859, column: 5, scope: !2649)
!2674 = !DILocation(line: 860, column: 5, scope: !2649)
!2675 = !DILocation(line: 861, column: 5, scope: !2649)
!2676 = !DILocation(line: 862, column: 5, scope: !2649)
!2677 = !DILocation(line: 863, column: 5, scope: !2649)
!2678 = !DILocation(line: 864, column: 5, scope: !2649)
!2679 = !DILocation(line: 865, column: 15, scope: !2680)
!2680 = distinct !DILexicalBlock(scope: !2649, file: !37, line: 865, column: 9)
!2681 = !DILocation(line: 865, column: 19, scope: !2680, atomGroup: 6, atomRank: 2)
!2682 = !DILocation(line: 865, column: 19, scope: !2680, atomGroup: 6, atomRank: 1)
!2683 = !DILocation(line: 866, column: 19, scope: !2684)
!2684 = distinct !DILexicalBlock(scope: !2680, file: !37, line: 865, column: 25)
!2685 = !DILocation(line: 866, column: 9, scope: !2684)
!2686 = !DILocation(line: 867, column: 19, scope: !2684, atomGroup: 7, atomRank: 1)
!2687 = !DILocation(line: 868, column: 5, scope: !2684)
!2688 = !DILocation(line: 869, column: 1, scope: !2649, atomGroup: 8, atomRank: 1)
!2689 = !DISubprogram(name: "Flash_Destroy", scope: !37, file: !37, line: 41, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2690 = !DISubprogram(name: "ShenCfm_Term", scope: !37, file: !37, line: 66, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2691 = !DISubprogram(name: "IconWin_Term", scope: !551, file: !551, line: 169, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2692 = !DISubprogram(name: "Dialog_Term", scope: !37, file: !37, line: 62, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2693 = !DISubprogram(name: "MsgWin_Term", scope: !551, file: !551, line: 151, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2694 = !DISubprogram(name: "ShenScene_Term", scope: !37, file: !37, line: 59, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2695 = !DISubprogram(name: "GetWin_Term", scope: !551, file: !551, line: 132, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2696 = distinct !DISubprogram(name: "Shen_UpdateTalk", scope: !37, file: !37, line: 885, type: !2697, scopeLine: 885, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2699, keyInstructions: true)
!2697 = !DISubroutineType(types: !2698)
!2698 = !{!26, !658}
!2699 = !{!2700, !2701}
!2700 = !DILocalVariable(name: "work", arg: 1, scope: !2696, file: !37, line: 885, type: !658)
!2701 = !DILocalVariable(name: "line", scope: !2702, file: !37, line: 887, type: !26)
!2702 = distinct !DILexicalBlock(scope: !2703, file: !37, line: 886, column: 33)
!2703 = distinct !DILexicalBlock(scope: !2696, file: !37, line: 886, column: 9)
!2704 = distinct !DIAssignID()
!2705 = !DILocation(line: 0, scope: !1561, inlinedAt: !2706)
!2706 = distinct !DILocation(line: 903, column: 17, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2708, file: !37, line: 902, column: 45)
!2708 = distinct !DILexicalBlock(scope: !2709, file: !37, line: 902, column: 17)
!2709 = distinct !DILexicalBlock(scope: !2710, file: !37, line: 901, column: 37)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !37, line: 901, column: 13)
!2711 = distinct !DILexicalBlock(scope: !2712, file: !37, line: 897, column: 56)
!2712 = distinct !DILexicalBlock(scope: !2703, file: !37, line: 896, column: 16)
!2713 = distinct !DIAssignID()
!2714 = !DILocation(line: 0, scope: !2696)
!2715 = !DILocation(line: 886, column: 17, scope: !2703)
!2716 = !DILocation(line: 886, column: 23, scope: !2703)
!2717 = !DILocation(line: 886, column: 23, scope: !2703, atomGroup: 1, atomRank: 2)
!2718 = !DILocation(line: 886, column: 9, scope: !2703, atomGroup: 1, atomRank: 1)
!2719 = !DILocation(line: 887, column: 20, scope: !2702, atomGroup: 2, atomRank: 2)
!2720 = !DILocation(line: 0, scope: !2702)
!2721 = !DILocation(line: 889, column: 19, scope: !2722)
!2722 = distinct !DILexicalBlock(scope: !2702, file: !37, line: 889, column: 13)
!2723 = !DILocation(line: 889, column: 26, scope: !2722, atomGroup: 3, atomRank: 2)
!2724 = !DILocation(line: 889, column: 26, scope: !2722, atomGroup: 3, atomRank: 1)
!2725 = !DILocation(line: 894, column: 24, scope: !2702, atomGroup: 6, atomRank: 1)
!2726 = !DILocation(line: 894, column: 9, scope: !2702)
!2727 = !DILocation(line: 895, column: 21, scope: !2702)
!2728 = !DILocation(line: 895, column: 21, scope: !2702, atomGroup: 7, atomRank: 2)
!2729 = !DILocation(line: 896, column: 5, scope: !2702)
!2730 = !DILocation(line: 896, column: 22, scope: !2712)
!2731 = !DILocation(line: 896, column: 37, scope: !2712)
!2732 = !DILocation(line: 896, column: 44, scope: !2712)
!2733 = !DILocation(line: 896, column: 31, scope: !2712)
!2734 = !DILocation(line: 896, column: 27, scope: !2712, atomGroup: 8, atomRank: 2)
!2735 = !DILocation(line: 896, column: 58, scope: !2712, atomGroup: 8, atomRank: 1)
!2736 = !DILocation(line: 898, column: 13, scope: !2737)
!2737 = distinct !DILexicalBlock(scope: !2711, file: !37, line: 898, column: 13)
!2738 = !DILocation(line: 898, column: 30, scope: !2737, atomGroup: 11, atomRank: 2)
!2739 = !DILocation(line: 898, column: 35, scope: !2737, atomGroup: 11, atomRank: 1)
!2740 = !DILocation(line: 873, column: 17, scope: !2741, inlinedAt: !2743)
!2741 = distinct !DILexicalBlock(scope: !2742, file: !37, line: 873, column: 9)
!2742 = distinct !DISubprogram(name: "Shen_PressedOk", scope: !37, file: !37, line: 872, type: !473, scopeLine: 872, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2743 = distinct !DILocation(line: 898, column: 38, scope: !2737)
!2744 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2743)
!2745 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2743, atomGroup: 1, atomRank: 2)
!2746 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2743, atomGroup: 1, atomRank: 1)
!2747 = !DILocation(line: 874, column: 9, scope: !2748, inlinedAt: !2743)
!2748 = distinct !DILexicalBlock(scope: !2741, file: !37, line: 873, column: 43)
!2749 = !DILocation(line: 898, column: 35, scope: !2737, atomGroup: 12, atomRank: 1)
!2750 = !DILocation(line: 899, column: 30, scope: !2751)
!2751 = distinct !DILexicalBlock(scope: !2737, file: !37, line: 898, column: 56)
!2752 = !DILocation(line: 899, column: 13, scope: !2751)
!2753 = !DILocation(line: 900, column: 9, scope: !2751)
!2754 = !DILocation(line: 901, column: 21, scope: !2710)
!2755 = !DILocation(line: 901, column: 27, scope: !2710)
!2756 = !DILocation(line: 901, column: 27, scope: !2710, atomGroup: 13, atomRank: 2)
!2757 = !DILocation(line: 901, column: 13, scope: !2710, atomGroup: 13, atomRank: 1)
!2758 = !DILocation(line: 902, column: 17, scope: !2708)
!2759 = !DILocation(line: 902, column: 40, scope: !2708)
!2760 = !DILocation(line: 902, column: 40, scope: !2708, atomGroup: 14, atomRank: 2)
!2761 = !DILocation(line: 902, column: 40, scope: !2708, atomGroup: 14, atomRank: 1)
!2762 = !DILocation(line: 902, column: 23, scope: !2708)
!2763 = !DILocation(line: 903, column: 50, scope: !2707)
!2764 = !DILocation(line: 447, column: 5, scope: !1561, inlinedAt: !2706)
!2765 = !DILocation(line: 448, column: 5, scope: !1561, inlinedAt: !2706)
!2766 = !DILocation(line: 450, column: 38, scope: !1561, inlinedAt: !2706)
!2767 = !DILocation(line: 450, column: 5, scope: !1561, inlinedAt: !2706)
!2768 = !DILocation(line: 451, column: 5, scope: !1561, inlinedAt: !2706)
!2769 = !DILocation(line: 0, scope: !1579, inlinedAt: !2706)
!2770 = !DILocation(line: 457, column: 1, scope: !1561, inlinedAt: !2706)
!2771 = !DILocation(line: 904, column: 29, scope: !2707)
!2772 = !DILocation(line: 904, column: 29, scope: !2707, atomGroup: 15, atomRank: 2)
!2773 = !DILocation(line: 905, column: 13, scope: !2707)
!2774 = !DILocation(line: 908, column: 31, scope: !2775)
!2775 = distinct !DILexicalBlock(scope: !2712, file: !37, line: 908, column: 16)
!2776 = !DILocation(line: 908, column: 27, scope: !2775, atomGroup: 17, atomRank: 2)
!2777 = !DILocation(line: 908, column: 59, scope: !2775, atomGroup: 17, atomRank: 1)
!2778 = !DILocation(line: 909, column: 13, scope: !2779)
!2779 = distinct !DILexicalBlock(scope: !2780, file: !37, line: 909, column: 13)
!2780 = distinct !DILexicalBlock(scope: !2775, file: !37, line: 908, column: 86)
!2781 = !DILocation(line: 909, column: 30, scope: !2779, atomGroup: 19, atomRank: 2)
!2782 = !DILocation(line: 909, column: 35, scope: !2779, atomGroup: 19, atomRank: 1)
!2783 = !DILocation(line: 873, column: 17, scope: !2741, inlinedAt: !2784)
!2784 = distinct !DILocation(line: 909, column: 38, scope: !2779)
!2785 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2784)
!2786 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2784, atomGroup: 1, atomRank: 2)
!2787 = !DILocation(line: 873, column: 29, scope: !2741, inlinedAt: !2784, atomGroup: 1, atomRank: 1)
!2788 = !DILocation(line: 874, column: 9, scope: !2748, inlinedAt: !2784)
!2789 = !DILocation(line: 909, column: 35, scope: !2779, atomGroup: 20, atomRank: 1)
!2790 = !DILocation(line: 910, column: 13, scope: !2791)
!2791 = distinct !DILexicalBlock(scope: !2779, file: !37, line: 909, column: 56)
!2792 = !DILocation(line: 911, column: 13, scope: !2791)
!2793 = !DILocation(line: 912, column: 19, scope: !2791)
!2794 = !DILocation(line: 912, column: 25, scope: !2791, atomGroup: 21, atomRank: 1)
!2795 = !DILocation(line: 913, column: 24, scope: !2791, atomGroup: 22, atomRank: 1)
!2796 = !DILocation(line: 914, column: 25, scope: !2791)
!2797 = !DILocation(line: 914, column: 25, scope: !2791, atomGroup: 23, atomRank: 2)
!2798 = !DILocation(line: 915, column: 9, scope: !2791)
!2799 = !DILocation(line: 916, column: 28, scope: !2800, atomGroup: 24, atomRank: 1)
!2800 = distinct !DILexicalBlock(scope: !2775, file: !37, line: 916, column: 16)
!2801 = !DILocation(line: 917, column: 15, scope: !2802)
!2802 = distinct !DILexicalBlock(scope: !2800, file: !37, line: 916, column: 37)
!2803 = !DILocation(line: 917, column: 20, scope: !2802)
!2804 = !DILocation(line: 917, column: 20, scope: !2802, atomGroup: 25, atomRank: 2)
!2805 = !DILocation(line: 917, column: 20, scope: !2802, atomGroup: 25, atomRank: 1)
!2806 = !DILocation(line: 918, column: 25, scope: !2807, atomGroup: 26, atomRank: 2)
!2807 = distinct !DILexicalBlock(scope: !2802, file: !37, line: 918, column: 13)
!2808 = !DILocation(line: 918, column: 25, scope: !2807, atomGroup: 26, atomRank: 1)
!2809 = !DILocation(line: 919, column: 13, scope: !2810)
!2810 = distinct !DILexicalBlock(scope: !2807, file: !37, line: 918, column: 32)
!2811 = !DILocation(line: 920, column: 25, scope: !2810)
!2812 = !DILocation(line: 920, column: 25, scope: !2810, atomGroup: 27, atomRank: 2)
!2813 = !DILocation(line: 921, column: 9, scope: !2810)
!2814 = !DILocation(line: 0, scope: !2703)
!2815 = !DILocation(line: 926, column: 1, scope: !2696, atomGroup: 30, atomRank: 1)
!2816 = !DISubprogram(name: "Voice_GetStat", scope: !6, file: !6, line: 89, type: !537, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2817 = !DISubprogram(name: "Flash_Play", scope: !37, file: !37, line: 44, type: !2818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2818 = !DISubroutineType(types: !2819)
!2819 = !{null, !1556, !26}
!2820 = !DISubprogram(name: "MsgWin_Close", scope: !551, file: !551, line: 154, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2821 = !DISubprogram(name: "IconWin_Close", scope: !551, file: !551, line: 172, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2822 = !DISubprogram(name: "ShenScene_SetState", scope: !37, file: !37, line: 56, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2823 = distinct !DISubprogram(name: "Shen_Update", scope: !37, file: !37, line: 929, type: !656, scopeLine: 929, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2824, keyInstructions: true)
!2824 = !{!2825, !2826, !2827, !2828, !2834, !2835, !2840}
!2825 = !DILocalVariable(name: "work", arg: 1, scope: !2823, file: !37, line: 929, type: !658)
!2826 = !DILocalVariable(name: "ready", scope: !2823, file: !37, line: 930, type: !26)
!2827 = !DILocalVariable(name: "wish", scope: !2823, file: !37, line: 931, type: !1959)
!2828 = !DILocalVariable(name: "kind", scope: !2829, file: !37, line: 961, type: !26)
!2829 = distinct !DILexicalBlock(scope: !2830, file: !37, line: 960, column: 54)
!2830 = distinct !DILexicalBlock(scope: !2831, file: !37, line: 960, column: 20)
!2831 = distinct !DILexicalBlock(scope: !2832, file: !37, line: 958, column: 20)
!2832 = distinct !DILexicalBlock(scope: !2833, file: !37, line: 956, column: 13)
!2833 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 954, column: 26)
!2834 = !DILocalVariable(name: "id", scope: !2829, file: !37, line: 962, type: !26)
!2835 = !DILocalVariable(name: "line", scope: !2836, file: !37, line: 974, type: !26)
!2836 = distinct !DILexicalBlock(scope: !2837, file: !37, line: 973, column: 21)
!2837 = distinct !DILexicalBlock(scope: !2838, file: !37, line: 972, column: 35)
!2838 = distinct !DILexicalBlock(scope: !2839, file: !37, line: 971, column: 44)
!2839 = distinct !DILexicalBlock(scope: !2833, file: !37, line: 971, column: 13)
!2840 = !DILocalVariable(name: "got", scope: !2841, file: !37, line: 1013, type: !1959)
!2841 = distinct !DILexicalBlock(scope: !2842, file: !37, line: 1012, column: 99)
!2842 = distinct !DILexicalBlock(scope: !2833, file: !37, line: 1012, column: 13)
!2843 = distinct !DIAssignID()
!2844 = !DILocation(line: 0, scope: !2823)
!2845 = !DILocation(line: 933, column: 15, scope: !2846)
!2846 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 933, column: 9)
!2847 = !DILocation(line: 933, column: 21, scope: !2846)
!2848 = !DILocation(line: 933, column: 21, scope: !2846, atomGroup: 1, atomRank: 2)
!2849 = !DILocation(line: 933, column: 21, scope: !2846, atomGroup: 1, atomRank: 1)
!2850 = !DILocation(line: 936, column: 13, scope: !2823, atomGroup: 3, atomRank: 2)
!2851 = !DILocation(line: 937, column: 15, scope: !2852, atomGroup: 4, atomRank: 2)
!2852 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 937, column: 9)
!2853 = !DILocation(line: 937, column: 15, scope: !2852, atomGroup: 4, atomRank: 1)
!2854 = !DILocation(line: 940, column: 9, scope: !2855)
!2855 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 940, column: 9)
!2856 = !DILocation(line: 940, column: 20, scope: !2855)
!2857 = !DILocation(line: 940, column: 26, scope: !2855)
!2858 = !DILocation(line: 940, column: 26, scope: !2855, atomGroup: 6, atomRank: 2)
!2859 = !DILocation(line: 940, column: 26, scope: !2855, atomGroup: 6, atomRank: 1)
!2860 = !DILocation(line: 943, column: 9, scope: !2861)
!2861 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 943, column: 9)
!2862 = !DILocation(line: 943, column: 9, scope: !2861, atomGroup: 8, atomRank: 2)
!2863 = !DILocation(line: 943, column: 9, scope: !2861, atomGroup: 8, atomRank: 1)
!2864 = !DILocalVariable(name: "work", arg: 1, scope: !2865, file: !37, line: 394, type: !658)
!2865 = distinct !DISubprogram(name: "SpaceVoice_Tick", scope: !37, file: !37, line: 394, type: !656, scopeLine: 394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2866, keyInstructions: true)
!2866 = !{!2864}
!2867 = !DILocation(line: 0, scope: !2865, inlinedAt: !2868)
!2868 = distinct !DILocation(line: 946, column: 5, scope: !2823)
!2869 = !DILocation(line: 395, column: 5, scope: !2865, inlinedAt: !2868)
!2870 = !DILocation(line: 395, column: 5, scope: !2865, inlinedAt: !2868, atomGroup: 1, atomRank: 2)
!2871 = !DILocation(line: 395, column: 5, scope: !2865, inlinedAt: !2868, atomGroup: 1, atomRank: 1)
!2872 = !DILocation(line: 0, scope: !894, inlinedAt: !2873)
!2873 = distinct !DILocation(line: 396, column: 10, scope: !2874, inlinedAt: !2868)
!2874 = distinct !DILexicalBlock(scope: !2865, file: !37, line: 396, column: 9)
!2875 = !DILocation(line: 371, column: 12, scope: !894, inlinedAt: !2873)
!2876 = !DILocation(line: 371, column: 22, scope: !894, inlinedAt: !2873, atomGroup: 1, atomRank: 3)
!2877 = !DILocation(line: 396, column: 9, scope: !2874, inlinedAt: !2868, atomGroup: 2, atomRank: 1)
!2878 = !DILocation(line: 397, column: 9, scope: !2879, inlinedAt: !2868)
!2879 = distinct !DILexicalBlock(scope: !2865, file: !37, line: 397, column: 9)
!2880 = !DILocation(line: 397, column: 9, scope: !2879, inlinedAt: !2868, atomGroup: 4, atomRank: 2)
!2881 = !DILocation(line: 397, column: 20, scope: !2879, inlinedAt: !2868, atomGroup: 4, atomRank: 1)
!2882 = !DILocation(line: 397, column: 23, scope: !2879, inlinedAt: !2868)
!2883 = !DILocation(line: 397, column: 39, scope: !2879, inlinedAt: !2868, atomGroup: 5, atomRank: 2)
!2884 = !DILocation(line: 397, column: 20, scope: !2879, inlinedAt: !2868, atomGroup: 5, atomRank: 1)
!2885 = !DILocation(line: 397, column: 54, scope: !2879, inlinedAt: !2868, atomGroup: 6, atomRank: 1)
!2886 = !DILocation(line: 397, column: 44, scope: !2879, inlinedAt: !2868)
!2887 = !DILocation(line: 398, column: 15, scope: !2888, inlinedAt: !2868)
!2888 = distinct !DILexicalBlock(scope: !2865, file: !37, line: 398, column: 9)
!2889 = !DILocation(line: 398, column: 20, scope: !2888, inlinedAt: !2868, atomGroup: 7, atomRank: 2)
!2890 = !DILocation(line: 398, column: 24, scope: !2888, inlinedAt: !2868, atomGroup: 7, atomRank: 1)
!2891 = !DILocation(line: 398, column: 35, scope: !2888, inlinedAt: !2868)
!2892 = !DILocation(line: 398, column: 40, scope: !2888, inlinedAt: !2868)
!2893 = !DILocation(line: 398, column: 40, scope: !2888, inlinedAt: !2868, atomGroup: 8, atomRank: 2)
!2894 = !DILocation(line: 398, column: 48, scope: !2888, inlinedAt: !2868, atomGroup: 8, atomRank: 1)
!2895 = !DILocation(line: 400, column: 24, scope: !2896, inlinedAt: !2868, atomGroup: 11, atomRank: 1)
!2896 = distinct !DILexicalBlock(scope: !2888, file: !37, line: 399, column: 54)
!2897 = !DILocation(line: 401, column: 5, scope: !2896, inlinedAt: !2868)
!2898 = !DILocation(line: 401, column: 17, scope: !2899, inlinedAt: !2868)
!2899 = distinct !DILexicalBlock(scope: !2888, file: !37, line: 401, column: 16)
!2900 = !DILocation(line: 401, column: 31, scope: !2899, inlinedAt: !2868, atomGroup: 12, atomRank: 1)
!2901 = !DILocation(line: 401, column: 49, scope: !2899, inlinedAt: !2868)
!2902 = !DILocation(line: 401, column: 49, scope: !2899, inlinedAt: !2868, atomGroup: 14, atomRank: 2)
!2903 = !DILocation(line: 401, column: 49, scope: !2899, inlinedAt: !2868, atomGroup: 14, atomRank: 1)
!2904 = !DILocation(line: 401, column: 66, scope: !2899, inlinedAt: !2868, atomGroup: 15, atomRank: 2)
!2905 = !DILocation(line: 401, column: 46, scope: !2899, inlinedAt: !2868, atomGroup: 15, atomRank: 1)
!2906 = !DILocation(line: 402, column: 22, scope: !2907, inlinedAt: !2868, atomGroup: 16, atomRank: 1)
!2907 = distinct !DILexicalBlock(scope: !2899, file: !37, line: 401, column: 73)
!2908 = !DILocation(line: 403, column: 25, scope: !2907, inlinedAt: !2868)
!2909 = !DILocation(line: 403, column: 40, scope: !2907, inlinedAt: !2868)
!2910 = !DILocation(line: 0, scope: !1454, inlinedAt: !2911)
!2911 = distinct !DILocation(line: 403, column: 9, scope: !2907, inlinedAt: !2868)
!2912 = !DILocation(line: 375, column: 5, scope: !1454, inlinedAt: !2911)
!2913 = !DILocation(line: 376, column: 5, scope: !1454, inlinedAt: !2911)
!2914 = !DILocation(line: 377, column: 5, scope: !1454, inlinedAt: !2911)
!2915 = !DILocation(line: 378, column: 5, scope: !1454, inlinedAt: !2911)
!2916 = !DILocation(line: 379, column: 15, scope: !1454, inlinedAt: !2911, atomGroup: 1, atomRank: 1)
!2917 = !DILocation(line: 380, column: 1, scope: !1454, inlinedAt: !2911)
!2918 = !DILocation(line: 404, column: 5, scope: !2907, inlinedAt: !2868)
!2919 = !DILocation(line: 947, column: 9, scope: !2920)
!2920 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 947, column: 9)
!2921 = !DILocation(line: 947, column: 9, scope: !2920, atomGroup: 10, atomRank: 2)
!2922 = !DILocation(line: 947, column: 9, scope: !2920, atomGroup: 10, atomRank: 1)
!2923 = !DILocation(line: 950, column: 17, scope: !2924)
!2924 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 950, column: 9)
!2925 = !DILocation(line: 950, column: 11, scope: !2924)
!2926 = !DILocation(line: 950, column: 34, scope: !2924)
!2927 = !DILocation(line: 950, column: 34, scope: !2924, atomGroup: 12, atomRank: 2)
!2928 = !DILocation(line: 950, column: 9, scope: !2924, atomGroup: 12, atomRank: 1)
!2929 = !DILocation(line: 953, column: 8, scope: !2930)
!2930 = distinct !DILexicalBlock(scope: !2823, file: !37, line: 953, column: 8)
!2931 = !DILocation(line: 953, column: 18, scope: !2930, atomGroup: 14, atomRank: 2)
!2932 = !DILocation(line: 953, column: 18, scope: !2930, atomGroup: 14, atomRank: 1)
!2933 = !DILocation(line: 953, column: 32, scope: !2934)
!2934 = distinct !DILexicalBlock(scope: !2935, file: !37, line: 953, column: 26)
!2935 = distinct !DILexicalBlock(scope: !2930, file: !37, line: 953, column: 22)
!2936 = !DILocation(line: 953, column: 38, scope: !2934)
!2937 = !DILocation(line: 953, column: 38, scope: !2934, atomGroup: 15, atomRank: 2)
!2938 = !DILocation(line: 953, column: 38, scope: !2934, atomGroup: 15, atomRank: 1)
!2939 = !DILocation(line: 953, column: 46, scope: !2934)
!2940 = !DILocation(line: 954, column: 19, scope: !2823)
!2941 = !DILocation(line: 954, column: 19, scope: !2823, atomGroup: 17, atomRank: 2)
!2942 = !DILocation(line: 954, column: 5, scope: !2823, atomGroup: 17, atomRank: 1)
!2943 = !DILocation(line: 956, column: 21, scope: !2832)
!2944 = !DILocation(line: 956, column: 32, scope: !2832)
!2945 = !DILocation(line: 956, column: 32, scope: !2832, atomGroup: 18, atomRank: 2)
!2946 = !DILocation(line: 956, column: 32, scope: !2832, atomGroup: 18, atomRank: 1)
!2947 = !DILocation(line: 957, column: 13, scope: !2948)
!2948 = distinct !DILexicalBlock(scope: !2832, file: !37, line: 956, column: 46)
!2949 = !DILocation(line: 958, column: 9, scope: !2948)
!2950 = !DILocation(line: 958, column: 39, scope: !2831)
!2951 = !DILocation(line: 958, column: 39, scope: !2831, atomGroup: 19, atomRank: 2)
!2952 = !DILocation(line: 958, column: 39, scope: !2831, atomGroup: 19, atomRank: 1)
!2953 = !DILocation(line: 959, column: 13, scope: !2954)
!2954 = distinct !DILexicalBlock(scope: !2831, file: !37, line: 958, column: 53)
!2955 = !DILocation(line: 960, column: 9, scope: !2954)
!2956 = !DILocation(line: 960, column: 28, scope: !2830)
!2957 = !DILocation(line: 960, column: 40, scope: !2830)
!2958 = !DILocation(line: 960, column: 40, scope: !2830, atomGroup: 20, atomRank: 2)
!2959 = !DILocation(line: 960, column: 40, scope: !2830, atomGroup: 20, atomRank: 1)
!2960 = !DILocation(line: 961, column: 48, scope: !2829)
!2961 = !DILocation(line: 961, column: 42, scope: !2829)
!2962 = !DILocation(line: 961, column: 59, scope: !2829)
!2963 = !DILocation(line: 0, scope: !1064, inlinedAt: !2964)
!2964 = distinct !DILocation(line: 961, column: 24, scope: !2829)
!2965 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !2964, atomGroup: 3, atomRank: 2)
!2966 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !2964, atomGroup: 3, atomRank: 1)
!2967 = !DILocation(line: 961, column: 68, scope: !2829)
!2968 = !DILocation(line: 961, column: 68, scope: !2829, atomGroup: 251, atomRank: 2)
!2969 = !DILocation(line: 0, scope: !2829)
!2970 = !DILocation(line: 0, scope: !1064, inlinedAt: !2971)
!2971 = distinct !DILocation(line: 962, column: 22, scope: !2829)
!2972 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !2971, atomGroup: 3, atomRank: 1)
!2973 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !2964, atomGroup: 5, atomRank: 2)
!2974 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !2964, atomGroup: 5, atomRank: 1)
!2975 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2964)
!2976 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2964, atomGroup: 250, atomRank: 1)
!2977 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 9, atomRank: 1)
!2978 = !DILocation(line: 0, scope: !1083, inlinedAt: !2964)
!2979 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 559, atomRank: 1)
!2980 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 563, atomRank: 1)
!2981 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 567, atomRank: 1)
!2982 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 571, atomRank: 1)
!2983 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 575, atomRank: 1)
!2984 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 579, atomRank: 1)
!2985 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 583, atomRank: 1)
!2986 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2964, atomGroup: 586, atomRank: 1)
!2987 = distinct !{!2987, !2975, !2988}
!2988 = !DILocation(line: 196, column: 5, scope: !1064, inlinedAt: !2964)
!2989 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2964, atomGroup: 8, atomRank: 1)
!2990 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2964, atomGroup: 555, atomRank: 1)
!2991 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2964, atomGroup: 558, atomRank: 1)
!2992 = distinct !{!2992, !1101}
!2993 = !DILocation(line: 961, column: 68, scope: !2829, atomGroup: 21, atomRank: 2)
!2994 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2971)
!2995 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2971, atomGroup: 250, atomRank: 1)
!2996 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 9, atomRank: 1)
!2997 = !DILocation(line: 0, scope: !1083, inlinedAt: !2971)
!2998 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 591, atomRank: 1)
!2999 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 595, atomRank: 1)
!3000 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 599, atomRank: 1)
!3001 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 603, atomRank: 1)
!3002 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 607, atomRank: 1)
!3003 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 611, atomRank: 1)
!3004 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 615, atomRank: 1)
!3005 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2971, atomGroup: 618, atomRank: 1)
!3006 = distinct !{!3006, !2994, !3007}
!3007 = !DILocation(line: 196, column: 5, scope: !1064, inlinedAt: !2971)
!3008 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2971, atomGroup: 8, atomRank: 1)
!3009 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !2971, atomGroup: 587, atomRank: 1)
!3010 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !2971, atomGroup: 590, atomRank: 1)
!3011 = distinct !{!3011, !1101}
!3012 = !DILocation(line: 962, column: 66, scope: !2829)
!3013 = !DILocation(line: 962, column: 69, scope: !2829, atomGroup: 22, atomRank: 2)
!3014 = !DILocation(line: 964, column: 25, scope: !2829, atomGroup: 23, atomRank: 1)
!3015 = !DILocation(line: 965, column: 13, scope: !2829)
!3016 = !DILocation(line: 966, column: 13, scope: !2829)
!3017 = !DILocation(line: 967, column: 13, scope: !2829)
!3018 = !DILocation(line: 968, column: 9, scope: !2829)
!3019 = !DILocation(line: 971, column: 35, scope: !2839)
!3020 = !DILocation(line: 971, column: 13, scope: !2839)
!3021 = !DILocation(line: 971, column: 13, scope: !2839, atomGroup: 25, atomRank: 2)
!3022 = !DILocation(line: 971, column: 13, scope: !2839, atomGroup: 25, atomRank: 1)
!3023 = !DILocation(line: 972, column: 27, scope: !2838, atomGroup: 26, atomRank: 2)
!3024 = !DILocation(line: 972, column: 13, scope: !2838, atomGroup: 26, atomRank: 1)
!3025 = !DILocation(line: 976, column: 23, scope: !2836)
!3026 = !DILocation(line: 976, column: 30, scope: !2836)
!3027 = !DILocation(line: 976, column: 30, scope: !2836, atomGroup: 27, atomRank: 2)
!3028 = !DILocation(line: 976, column: 30, scope: !2836, atomGroup: 27, atomRank: 1)
!3029 = !DILocation(line: 977, column: 29, scope: !2836, atomGroup: 28, atomRank: 1)
!3030 = !DILocation(line: 978, column: 29, scope: !2836)
!3031 = !DILocation(line: 978, column: 29, scope: !2836, atomGroup: 29, atomRank: 2)
!3032 = !DILocation(line: 978, column: 29, scope: !2836, atomGroup: 29, atomRank: 1)
!3033 = !DILocation(line: 979, column: 17, scope: !2836)
!3034 = !DILocation(line: 980, column: 17, scope: !2836)
!3035 = !DILocation(line: 981, column: 17, scope: !2836)
!3036 = !DILocation(line: 982, column: 48, scope: !2836)
!3037 = !DILocation(line: 982, column: 42, scope: !2836)
!3038 = !DILocation(line: 982, column: 59, scope: !2836)
!3039 = !DILocation(line: 0, scope: !1064, inlinedAt: !3040)
!3040 = distinct !DILocation(line: 982, column: 24, scope: !2836)
!3041 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !3040, atomGroup: 3, atomRank: 2)
!3042 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !3040, atomGroup: 3, atomRank: 1)
!3043 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !3040, atomGroup: 5, atomRank: 2)
!3044 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !3040, atomGroup: 5, atomRank: 1)
!3045 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3040)
!3046 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3040, atomGroup: 250, atomRank: 1)
!3047 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 9, atomRank: 1)
!3048 = !DILocation(line: 0, scope: !1083, inlinedAt: !3040)
!3049 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 527, atomRank: 1)
!3050 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 531, atomRank: 1)
!3051 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 535, atomRank: 1)
!3052 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 539, atomRank: 1)
!3053 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 543, atomRank: 1)
!3054 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 547, atomRank: 1)
!3055 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 551, atomRank: 1)
!3056 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3040, atomGroup: 554, atomRank: 1)
!3057 = distinct !{!3057, !3045, !3058}
!3058 = !DILocation(line: 196, column: 5, scope: !1064, inlinedAt: !3040)
!3059 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3040, atomGroup: 8, atomRank: 1)
!3060 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3040, atomGroup: 523, atomRank: 1)
!3061 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3040, atomGroup: 526, atomRank: 1)
!3062 = distinct !{!3062, !1101}
!3063 = !DILocation(line: 982, column: 24, scope: !2836, atomGroup: 30, atomRank: 2)
!3064 = !DILocation(line: 983, column: 24, scope: !2836, atomGroup: 31, atomRank: 2)
!3065 = !DILocation(line: 0, scope: !2836)
!3066 = !DILocation(line: 984, column: 26, scope: !3067, atomGroup: 32, atomRank: 2)
!3067 = distinct !DILexicalBlock(scope: !2836, file: !37, line: 984, column: 21)
!3068 = !DILocation(line: 984, column: 26, scope: !3067, atomGroup: 32, atomRank: 1)
!3069 = !DILocation(line: 987, column: 38, scope: !2836)
!3070 = !DILocation(line: 987, column: 45, scope: !2836, atomGroup: 34, atomRank: 2)
!3071 = !DILocation(line: 987, column: 32, scope: !2836, atomGroup: 34, atomRank: 1)
!3072 = !DILocation(line: 987, column: 17, scope: !2836)
!3073 = !DILocation(line: 988, column: 31, scope: !2836)
!3074 = !DILocation(line: 988, column: 31, scope: !2836, atomGroup: 35, atomRank: 2)
!3075 = !DILocation(line: 988, column: 17, scope: !2836, atomGroup: 35, atomRank: 1)
!3076 = !DILocation(line: 990, column: 40, scope: !3077)
!3077 = distinct !DILexicalBlock(scope: !2836, file: !37, line: 988, column: 37)
!3078 = !DILocation(line: 990, column: 43, scope: !3077)
!3079 = !DILocation(line: 990, column: 21, scope: !3077)
!3080 = !DILocation(line: 991, column: 21, scope: !3077, atomGroup: 36, atomRank: 1)
!3081 = !DILocation(line: 993, column: 59, scope: !3077)
!3082 = !DILocation(line: 993, column: 62, scope: !3077)
!3083 = !DILocation(line: 993, column: 49, scope: !3077)
!3084 = !DILocation(line: 993, column: 21, scope: !3077)
!3085 = !DILocation(line: 993, column: 32, scope: !3077)
!3086 = !DILocation(line: 993, column: 42, scope: !3077)
!3087 = !DILocation(line: 993, column: 42, scope: !3077, atomGroup: 37, atomRank: 2)
!3088 = !DILocation(line: 993, column: 42, scope: !3077, atomGroup: 37, atomRank: 1)
!3089 = !DILocation(line: 994, column: 21, scope: !3077, atomGroup: 38, atomRank: 1)
!3090 = !DILocation(line: 996, column: 90, scope: !3077)
!3091 = !DILocation(line: 996, column: 93, scope: !3077)
!3092 = !DILocation(line: 996, column: 98, scope: !3077)
!3093 = !DILocation(line: 996, column: 79, scope: !3077)
!3094 = !DILocation(line: 996, column: 25, scope: !3077)
!3095 = !DILocation(line: 996, column: 37, scope: !3077)
!3096 = !DILocation(line: 996, column: 64, scope: !3077)
!3097 = !DILocation(line: 996, column: 22, scope: !3077)
!3098 = !DILocation(line: 996, column: 71, scope: !3077)
!3099 = !DILocation(line: 996, column: 71, scope: !3077, atomGroup: 39, atomRank: 2)
!3100 = !DILocation(line: 996, column: 71, scope: !3077, atomGroup: 39, atomRank: 1)
!3101 = !DILocation(line: 997, column: 21, scope: !3077, atomGroup: 40, atomRank: 1)
!3102 = !DILocation(line: 999, column: 41, scope: !3077)
!3103 = !DILocation(line: 999, column: 21, scope: !3077)
!3104 = !DILocation(line: 1000, column: 21, scope: !3077, atomGroup: 41, atomRank: 1)
!3105 = !DILocation(line: 1005, column: 29, scope: !2837, atomGroup: 43, atomRank: 1)
!3106 = !DILocation(line: 1006, column: 17, scope: !2837)
!3107 = !DILocation(line: 1007, column: 17, scope: !2837, atomGroup: 44, atomRank: 1)
!3108 = !DILocation(line: 1012, column: 14, scope: !2842)
!3109 = !DILocation(line: 1012, column: 56, scope: !2842)
!3110 = !DILocation(line: 1012, column: 56, scope: !2842, atomGroup: 46, atomRank: 2)
!3111 = !DILocation(line: 1012, column: 13, scope: !2842, atomGroup: 46, atomRank: 1)
!3112 = !DILocation(line: 1013, column: 69, scope: !2841)
!3113 = !DILocation(line: 1013, column: 63, scope: !2841)
!3114 = !DILocation(line: 1013, column: 80, scope: !2841)
!3115 = !DILocation(line: 0, scope: !1064, inlinedAt: !3116)
!3116 = distinct !DILocation(line: 1013, column: 45, scope: !2841)
!3117 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !3116, atomGroup: 3, atomRank: 2)
!3118 = !DILocation(line: 184, column: 15, scope: !1075, inlinedAt: !3116, atomGroup: 3, atomRank: 1)
!3119 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !3116, atomGroup: 5, atomRank: 2)
!3120 = !DILocation(line: 187, column: 15, scope: !1078, inlinedAt: !3116, atomGroup: 5, atomRank: 1)
!3121 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3116)
!3122 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3116, atomGroup: 250, atomRank: 1)
!3123 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 9, atomRank: 1)
!3124 = !DILocation(line: 0, scope: !1083, inlinedAt: !3116)
!3125 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 495, atomRank: 1)
!3126 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 499, atomRank: 1)
!3127 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 503, atomRank: 1)
!3128 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 507, atomRank: 1)
!3129 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 511, atomRank: 1)
!3130 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 515, atomRank: 1)
!3131 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 519, atomRank: 1)
!3132 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3116, atomGroup: 522, atomRank: 1)
!3133 = distinct !{!3133, !3121, !3134}
!3134 = !DILocation(line: 196, column: 5, scope: !1064, inlinedAt: !3116)
!3135 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3116, atomGroup: 8, atomRank: 1)
!3136 = !DILocation(line: 191, column: 17, scope: !1083, inlinedAt: !3116, atomGroup: 491, atomRank: 1)
!3137 = !DILocation(line: 190, column: 5, scope: !1064, inlinedAt: !3116, atomGroup: 494, atomRank: 1)
!3138 = distinct !{!3138, !1101}
!3139 = !DILocation(line: 1013, column: 45, scope: !2841, atomGroup: 47, atomRank: 2)
!3140 = !DILocation(line: 0, scope: !2841)
!3141 = !DILocation(line: 1015, column: 22, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !2841, file: !37, line: 1015, column: 17)
!3143 = !DILocation(line: 1015, column: 27, scope: !3142, atomGroup: 48, atomRank: 2)
!3144 = !DILocation(line: 1015, column: 32, scope: !3142, atomGroup: 48, atomRank: 1)
!3145 = !DILocation(line: 1015, column: 40, scope: !3142)
!3146 = !DILocation(line: 1015, column: 43, scope: !3142, atomGroup: 49, atomRank: 2)
!3147 = !DILocation(line: 1015, column: 51, scope: !3142, atomGroup: 49, atomRank: 1)
!3148 = !DILocation(line: 0, scope: !829, inlinedAt: !3149)
!3149 = distinct !DILocation(line: 1015, column: 55, scope: !3142)
!3150 = !DILocation(line: 524, column: 27, scope: !838, inlinedAt: !3149)
!3151 = !DILocation(line: 524, column: 24, scope: !838, inlinedAt: !3149)
!3152 = !DILocation(line: 1015, column: 55, scope: !3142, atomGroup: 50, atomRank: 2)
!3153 = !DILocation(line: 1015, column: 51, scope: !3142, atomGroup: 50, atomRank: 1)
!3154 = !DILocation(line: 1016, column: 62, scope: !3155, atomGroup: 51, atomRank: 2)
!3155 = distinct !DILexicalBlock(scope: !3142, file: !37, line: 1015, column: 89)
!3156 = !DILocation(line: 1016, column: 62, scope: !3155, atomGroup: 51, atomRank: 1)
!3157 = !DILocation(line: 1017, column: 38, scope: !3155)
!3158 = !DILocation(line: 1017, column: 17, scope: !3155)
!3159 = !DILocation(line: 1018, column: 17, scope: !3155)
!3160 = !DILocation(line: 1019, column: 13, scope: !3155)
!3161 = !DILocation(line: 1020, column: 17, scope: !3162)
!3162 = distinct !DILexicalBlock(scope: !3142, file: !37, line: 1019, column: 20)
!3163 = !DILocation(line: 1021, column: 27, scope: !3164)
!3164 = distinct !DILexicalBlock(scope: !3162, file: !37, line: 1021, column: 21)
!3165 = !DILocation(line: 1021, column: 44, scope: !3164)
!3166 = !DILocation(line: 1021, column: 35, scope: !3164, atomGroup: 52, atomRank: 2)
!3167 = !DILocation(line: 1021, column: 35, scope: !3164, atomGroup: 52, atomRank: 1)
!3168 = !DILocation(line: 1022, column: 42, scope: !3169)
!3169 = distinct !DILexicalBlock(scope: !3164, file: !37, line: 1021, column: 53)
!3170 = !DILocation(line: 1022, column: 49, scope: !3169)
!3171 = !DILocation(line: 1022, column: 36, scope: !3169)
!3172 = !DILocation(line: 1022, column: 21, scope: !3169)
!3173 = !DILocation(line: 1023, column: 21, scope: !3169)
!3174 = !DILocation(line: 1024, column: 33, scope: !3169, atomGroup: 53, atomRank: 1)
!3175 = !DILocation(line: 1025, column: 17, scope: !3169)
!3176 = !DILocation(line: 1026, column: 33, scope: !3177, atomGroup: 54, atomRank: 1)
!3177 = distinct !DILexicalBlock(scope: !3164, file: !37, line: 1025, column: 24)
!3178 = !DILocation(line: 1029, column: 13, scope: !2841)
!3179 = !DILocation(line: 1030, column: 9, scope: !2841)
!3180 = !DILocation(line: 1033, column: 1, scope: !2823, atomGroup: 56, atomRank: 1)
!3181 = !DISubprogram(name: "GetWin_IsAnimating", scope: !551, file: !551, line: 137, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3182 = distinct !DISubprogram(name: "Wish_Input", scope: !37, file: !37, line: 331, type: !656, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3183, keyInstructions: true)
!3183 = !{!3184, !3185, !3186, !3188, !3189}
!3184 = !DILocalVariable(name: "work", arg: 1, scope: !3182, file: !37, line: 331, type: !658)
!3185 = !DILocalVariable(name: "count", scope: !3182, file: !37, line: 332, type: !27)
!3186 = !DILocalVariable(name: "w", scope: !3182, file: !37, line: 333, type: !3187)
!3187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !425, size: 32)
!3188 = !DILocalVariable(name: "repeat", scope: !3182, file: !37, line: 334, type: !27)
!3189 = !DILocalVariable(name: "pressed", scope: !3182, file: !37, line: 334, type: !27)
!3190 = !DILocation(line: 0, scope: !3182)
!3191 = !DILocation(line: 332, column: 22, scope: !3182)
!3192 = !DILocation(line: 332, column: 15, scope: !3182)
!3193 = !DILocation(line: 332, column: 36, scope: !3182)
!3194 = !DILocation(line: 332, column: 35, scope: !3182, atomGroup: 1, atomRank: 2)
!3195 = !DILocation(line: 333, column: 67, scope: !3182)
!3196 = !DILocation(line: 333, column: 66, scope: !3182)
!3197 = !DILocation(line: 333, column: 41, scope: !3182)
!3198 = !DILocation(line: 333, column: 41, scope: !3182, atomGroup: 2, atomRank: 3)
!3199 = !DILocation(line: 333, column: 40, scope: !3182, atomGroup: 2, atomRank: 2)
!3200 = !DILocation(line: 334, column: 24, scope: !3182, atomGroup: 3, atomRank: 2)
!3201 = !DILocation(line: 334, column: 51, scope: !3182, atomGroup: 4, atomRank: 2)
!3202 = !DILocation(line: 335, column: 18, scope: !3182)
!3203 = !DILocation(line: 335, column: 18, scope: !3182, atomGroup: 5, atomRank: 2)
!3204 = !DILocation(line: 335, column: 5, scope: !3182, atomGroup: 5, atomRank: 1)
!3205 = !DILocation(line: 337, column: 18, scope: !3206)
!3206 = distinct !DILexicalBlock(scope: !3207, file: !37, line: 337, column: 12)
!3207 = distinct !DILexicalBlock(scope: !3182, file: !37, line: 335, column: 24)
!3208 = !DILocation(line: 337, column: 18, scope: !3206, atomGroup: 6, atomRank: 2)
!3209 = !DILocation(line: 337, column: 18, scope: !3206, atomGroup: 6, atomRank: 1)
!3210 = !DILocation(line: 338, column: 35, scope: !3211)
!3211 = distinct !DILexicalBlock(scope: !3206, file: !37, line: 337, column: 43)
!3212 = !DILocation(line: 338, column: 35, scope: !3211, atomGroup: 8, atomRank: 2)
!3213 = !DILocation(line: 338, column: 29, scope: !3211, atomGroup: 8, atomRank: 1)
!3214 = !DILocation(line: 338, column: 27, scope: !3211)
!3215 = !DILocation(line: 338, column: 58, scope: !3211, atomGroup: 7, atomRank: 2)
!3216 = !DILocation(line: 338, column: 19, scope: !3211, atomGroup: 7, atomRank: 1)
!3217 = !DILocation(line: 339, column: 9, scope: !3211)
!3218 = !DILocation(line: 339, column: 25, scope: !3219)
!3219 = distinct !DILexicalBlock(scope: !3206, file: !37, line: 339, column: 18)
!3220 = !DILocation(line: 339, column: 25, scope: !3219, atomGroup: 9, atomRank: 2)
!3221 = !DILocation(line: 339, column: 25, scope: !3219, atomGroup: 9, atomRank: 1)
!3222 = !DILocation(line: 340, column: 16, scope: !3223)
!3223 = distinct !DILexicalBlock(scope: !3224, file: !37, line: 340, column: 16)
!3224 = distinct !DILexicalBlock(scope: !3219, file: !37, line: 339, column: 37)
!3225 = !DILocation(line: 340, column: 16, scope: !3223, atomGroup: 10, atomRank: 2)
!3226 = !DILocation(line: 340, column: 16, scope: !3223, atomGroup: 10, atomRank: 1)
!3227 = !DILocation(line: 341, column: 23, scope: !3224, atomGroup: 12, atomRank: 1)
!3228 = !DILocation(line: 341, column: 37, scope: !3224, atomGroup: 13, atomRank: 1)
!3229 = !DILocation(line: 342, column: 9, scope: !3224)
!3230 = !DILocation(line: 345, column: 18, scope: !3231)
!3231 = distinct !DILexicalBlock(scope: !3207, file: !37, line: 345, column: 12)
!3232 = !DILocation(line: 345, column: 18, scope: !3231, atomGroup: 15, atomRank: 2)
!3233 = !DILocation(line: 345, column: 18, scope: !3231, atomGroup: 15, atomRank: 1)
!3234 = !DILocation(line: 345, column: 78, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3231, file: !37, line: 345, column: 65)
!3236 = !DILocation(line: 345, column: 77, scope: !3235)
!3237 = !DILocation(line: 345, column: 77, scope: !3235, atomGroup: 16, atomRank: 2)
!3238 = !DILocation(line: 345, column: 76, scope: !3235, atomGroup: 16, atomRank: 1)
!3239 = !DILocation(line: 345, column: 105, scope: !3235)
!3240 = !DILocation(line: 346, column: 25, scope: !3241)
!3241 = distinct !DILexicalBlock(scope: !3231, file: !37, line: 346, column: 17)
!3242 = !DILocation(line: 346, column: 25, scope: !3241, atomGroup: 17, atomRank: 2)
!3243 = !DILocation(line: 346, column: 37, scope: !3241, atomGroup: 17, atomRank: 1)
!3244 = !DILocation(line: 346, column: 48, scope: !3241)
!3245 = !DILocation(line: 346, column: 48, scope: !3241, atomGroup: 18, atomRank: 2)
!3246 = !DILocation(line: 346, column: 60, scope: !3241, atomGroup: 18, atomRank: 1)
!3247 = !DILocation(line: 346, column: 87, scope: !3248, atomGroup: 20, atomRank: 1)
!3248 = distinct !DILexicalBlock(scope: !3241, file: !37, line: 346, column: 75)
!3249 = !DILocation(line: 346, column: 106, scope: !3248)
!3250 = !DILocation(line: 347, column: 24, scope: !3251, atomGroup: 21, atomRank: 1)
!3251 = distinct !DILexicalBlock(scope: !3241, file: !37, line: 347, column: 17)
!3252 = !DILocation(line: 348, column: 13, scope: !3253)
!3253 = distinct !DILexicalBlock(scope: !3251, file: !37, line: 347, column: 36)
!3254 = !DILocation(line: 348, column: 55, scope: !3253)
!3255 = !DILocation(line: 348, column: 48, scope: !3253)
!3256 = !DILocation(line: 348, column: 27, scope: !3253)
!3257 = !DILocation(line: 348, column: 71, scope: !3253)
!3258 = !DILocation(line: 348, column: 78, scope: !3253)
!3259 = !DILocation(line: 348, column: 78, scope: !3253, atomGroup: 22, atomRank: 2)
!3260 = !DILocation(line: 348, column: 78, scope: !3253, atomGroup: 22, atomRank: 1)
!3261 = !DILocation(line: 348, column: 92, scope: !3253, atomGroup: 23, atomRank: 1)
!3262 = !DILocation(line: 349, column: 33, scope: !3253)
!3263 = !DILocation(line: 349, column: 39, scope: !3253)
!3264 = !DILocation(line: 349, column: 27, scope: !3253)
!3265 = !DILocation(line: 349, column: 13, scope: !3253)
!3266 = !DILocation(line: 350, column: 9, scope: !3253)
!3267 = !DILocation(line: 353, column: 19, scope: !3268)
!3268 = distinct !DILexicalBlock(scope: !3207, file: !37, line: 353, column: 12)
!3269 = !DILocation(line: 353, column: 19, scope: !3268, atomGroup: 25, atomRank: 2)
!3270 = !DILocation(line: 353, column: 19, scope: !3268, atomGroup: 25, atomRank: 1)
!3271 = !DILocation(line: 354, column: 22, scope: !3272)
!3272 = distinct !DILexicalBlock(scope: !3273, file: !37, line: 354, column: 16)
!3273 = distinct !DILexicalBlock(scope: !3268, file: !37, line: 353, column: 44)
!3274 = !DILocation(line: 354, column: 37, scope: !3272)
!3275 = !DILocation(line: 354, column: 29, scope: !3272, atomGroup: 26, atomRank: 2)
!3276 = !DILocation(line: 354, column: 29, scope: !3272, atomGroup: 26, atomRank: 1)
!3277 = !DILocation(line: 355, column: 37, scope: !3278)
!3278 = distinct !DILexicalBlock(scope: !3272, file: !37, line: 354, column: 45)
!3279 = !DILocation(line: 355, column: 43, scope: !3278)
!3280 = !DILocation(line: 355, column: 31, scope: !3278)
!3281 = !DILocation(line: 355, column: 17, scope: !3278)
!3282 = !DILocation(line: 356, column: 39, scope: !3278)
!3283 = !DILocation(line: 356, column: 17, scope: !3278)
!3284 = !DILocation(line: 357, column: 20, scope: !3285)
!3285 = distinct !DILexicalBlock(scope: !3278, file: !37, line: 357, column: 20)
!3286 = !DILocation(line: 357, column: 30, scope: !3285, atomGroup: 27, atomRank: 2)
!3287 = !DILocation(line: 357, column: 30, scope: !3285, atomGroup: 27, atomRank: 1)
!3288 = !DILocation(line: 357, column: 34, scope: !3285)
!3289 = !DILocation(line: 0, scope: !3272)
!3290 = !DILocation(line: 361, column: 9, scope: !3273)
!3291 = !DILocation(line: 0, scope: !3207)
!3292 = !DILocation(line: 364, column: 1, scope: !3182, atomGroup: 31, atomRank: 1)
!3293 = !DISubprogram(name: "ShenCfm_Open", scope: !37, file: !37, line: 68, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3294 = !DISubprogram(name: "ShenCfm_Update", scope: !37, file: !37, line: 69, type: !1509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3295 = !DISubprogram(name: "ShenCfm_Close", scope: !37, file: !37, line: 70, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3296 = !DISubprogram(name: "GetWin_Open", scope: !551, file: !551, line: 134, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3297 = !DISubprogram(name: "Save_AddItem", scope: !3298, file: !3298, line: 157, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3298 = !DIFile(filename: "include/sys/save.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!3299 = !DISubprogram(name: "Save_AddMoney", scope: !3298, file: !3298, line: 158, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3300 = !DISubprogram(name: "GetWin_Next", scope: !551, file: !551, line: 136, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3301 = !DISubprogram(name: "GetWin_Close", scope: !551, file: !551, line: 135, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3302 = distinct !DISubprogram(name: "Shen_UpdateExit", scope: !37, file: !37, line: 1036, type: !2697, scopeLine: 1036, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3303, keyInstructions: true)
!3303 = !{!3304}
!3304 = !DILocalVariable(name: "work", arg: 1, scope: !3302, file: !37, line: 1036, type: !658)
!3305 = !DILocation(line: 0, scope: !3302)
!3306 = !DILocation(line: 1037, column: 9, scope: !3307)
!3307 = distinct !DILexicalBlock(scope: !3302, file: !37, line: 1037, column: 9)
!3308 = !DILocation(line: 1037, column: 30, scope: !3307, atomGroup: 1, atomRank: 2)
!3309 = !DILocation(line: 1037, column: 35, scope: !3307, atomGroup: 1, atomRank: 1)
!3310 = !DILocation(line: 1038, column: 21, scope: !3311, atomGroup: 3, atomRank: 2)
!3311 = distinct !DILexicalBlock(scope: !3307, file: !37, line: 1037, column: 62)
!3312 = !DILocation(line: 1038, column: 21, scope: !3311, atomGroup: 3, atomRank: 1)
!3313 = !DILocation(line: 1039, column: 5, scope: !3311)
!3314 = !DILocation(line: 1040, column: 15, scope: !3315)
!3315 = distinct !DILexicalBlock(scope: !3302, file: !37, line: 1040, column: 9)
!3316 = !DILocation(line: 1040, column: 21, scope: !3315)
!3317 = !DILocation(line: 1040, column: 21, scope: !3315, atomGroup: 4, atomRank: 2)
!3318 = !DILocation(line: 1040, column: 21, scope: !3315, atomGroup: 4, atomRank: 1)
!3319 = !DILocation(line: 1041, column: 27, scope: !3320)
!3320 = distinct !DILexicalBlock(scope: !3321, file: !37, line: 1041, column: 13)
!3321 = distinct !DILexicalBlock(scope: !3315, file: !37, line: 1040, column: 30)
!3322 = !DILocation(line: 1041, column: 27, scope: !3320, atomGroup: 5, atomRank: 2)
!3323 = !DILocation(line: 1041, column: 13, scope: !3320, atomGroup: 5, atomRank: 1)
!3324 = !DILocation(line: 1042, column: 25, scope: !3325, atomGroup: 6, atomRank: 2)
!3325 = distinct !DILexicalBlock(scope: !3320, file: !37, line: 1041, column: 37)
!3326 = !DILocation(line: 1042, column: 25, scope: !3325, atomGroup: 6, atomRank: 1)
!3327 = !DILocation(line: 1043, column: 19, scope: !3325)
!3328 = !DILocation(line: 1043, column: 26, scope: !3325, atomGroup: 7, atomRank: 1)
!3329 = !DILocation(line: 1044, column: 13, scope: !3325)
!3330 = !DILocation(line: 1045, column: 9, scope: !3325)
!3331 = !DILocation(line: 1046, column: 13, scope: !3332)
!3332 = distinct !DILexicalBlock(scope: !3321, file: !37, line: 1046, column: 13)
!3333 = !DILocation(line: 1046, column: 13, scope: !3332, atomGroup: 8, atomRank: 2)
!3334 = !DILocation(line: 1046, column: 13, scope: !3332, atomGroup: 8, atomRank: 1)
!3335 = !DILocation(line: 1047, column: 13, scope: !3336)
!3336 = distinct !DILexicalBlock(scope: !3332, file: !37, line: 1046, column: 38)
!3337 = !DILocation(line: 1048, column: 23, scope: !3338)
!3338 = distinct !DILexicalBlock(scope: !3336, file: !37, line: 1048, column: 17)
!3339 = !DILocation(line: 1048, column: 30, scope: !3338, atomGroup: 9, atomRank: 2)
!3340 = !DILocation(line: 1048, column: 30, scope: !3338, atomGroup: 9, atomRank: 1)
!3341 = !DILocation(line: 1049, column: 17, scope: !3342)
!3342 = distinct !DILexicalBlock(scope: !3338, file: !37, line: 1048, column: 36)
!3343 = !DILocation(line: 1050, column: 13, scope: !3342)
!3344 = !DILocation(line: 1056, column: 1, scope: !3302, atomGroup: 12, atomRank: 1)
!3345 = !DISubprogram(name: "ColorFade_StartOut", scope: !3346, file: !3346, line: 36, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3346 = !DIFile(filename: "include/sys/color_fade.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!3347 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !3346, file: !3346, line: 40, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3348 = !DISubprogram(name: "Voice_FadeOutStep", scope: !6, file: !6, line: 91, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3349 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !6, file: !6, line: 71, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3350 = !DISubprogram(name: "ColorFade_StartIn", scope: !3346, file: !3346, line: 35, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3351 = !DISubprogram(name: "Gfx_BeginFrame", scope: !37, file: !37, line: 30, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3352 = !DISubprogram(name: "Pad_Update", scope: !37, file: !37, line: 24, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3353 = !DISubprogram(name: "ColorFade_Update", scope: !3346, file: !3346, line: 34, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3354 = !DISubprogram(name: "Snd_Update", scope: !1674, file: !1674, line: 189, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3355 = !DISubprogram(name: "ColorFade_Draw", scope: !3346, file: !3346, line: 33, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3356 = !DISubprogram(name: "SpaceWish_HasHalfFrame", scope: !37, file: !37, line: 1085, type: !1139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3357 = !DISubprogram(name: "Gfx_EndFrame", scope: !37, file: !37, line: 31, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3358 = !DISubprogram(name: "Dma_Flush", scope: !37, file: !37, line: 32, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3359 = !DISubprogram(name: "SpaceWish_DrawHalfFrame", scope: !37, file: !37, line: 1086, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3360 = !DISubprogram(name: "File_Stub264D90", scope: !37, file: !37, line: 22, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3361 = !DISubprogram(name: "Port_EsenciaWishFrame", scope: !37, file: !37, line: 764, type: !3362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3362 = !DISubroutineType(types: !3363)
!3363 = !{null, !27, !27, !27, !27}
!3364 = !DISubprogram(name: "Port_WishView", scope: !37, file: !37, line: 226, type: !3365, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3365 = !DISubroutineType(types: !3366)
!3366 = !{null, !27, !27, !27, !27, !27, !27, !27}
!3367 = !DISubprogram(name: "Dma_ResetBuffers", scope: !37, file: !37, line: 33, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3368 = distinct !DISubprogram(name: "Port_StoryWishScene", scope: !37, file: !37, line: 1115, type: !941, scopeLine: 1115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3369, keyInstructions: true)
!3369 = !{!3370, !3371}
!3370 = !DILocalVariable(name: "f", scope: !3368, file: !37, line: 1116, type: !26)
!3371 = !DILocalVariable(name: "ready", scope: !3368, file: !37, line: 1116, type: !26)
!3372 = !DILocation(line: 0, scope: !3368)
!3373 = !DILocation(line: 1117, column: 23, scope: !3368, atomGroup: 2, atomRank: 1)
!3374 = !DILocation(line: 1117, column: 26, scope: !3368)
!3375 = !DILocation(line: 1117, column: 44, scope: !3368)
!3376 = !DILocation(line: 1117, column: 62, scope: !3368)
!3377 = !DILocation(line: 1118, column: 5, scope: !3368, atomGroup: 338, atomRank: 1)
!3378 = !DILocation(line: 1119, column: 9, scope: !3379)
!3379 = distinct !DILexicalBlock(scope: !3380, file: !37, line: 1118, column: 24)
!3380 = distinct !DILexicalBlock(scope: !3368, file: !37, line: 1118, column: 5)
!3381 = !DILocation(line: 1119, column: 26, scope: !3379)
!3382 = !DILocation(line: 1119, column: 39, scope: !3379)
!3383 = !DILocation(line: 1119, column: 58, scope: !3379)
!3384 = !DILocation(line: 1119, column: 71, scope: !3379)
!3385 = !DILocation(line: 1119, column: 90, scope: !3379)
!3386 = !DILocation(line: 1119, column: 107, scope: !3379)
!3387 = !DILocation(line: 1119, column: 123, scope: !3379)
!3388 = !DILocation(line: 1119, column: 135, scope: !3379)
!3389 = !DILocation(line: 1120, column: 12, scope: !3390)
!3390 = distinct !DILexicalBlock(scope: !3379, file: !37, line: 1120, column: 12)
!3391 = !DILocation(line: 1120, column: 32, scope: !3390, atomGroup: 6, atomRank: 2)
!3392 = !DILocation(line: 1120, column: 32, scope: !3390, atomGroup: 6, atomRank: 1)
!3393 = !DILocation(line: 1121, column: 16, scope: !3394, atomGroup: 7, atomRank: 2)
!3394 = distinct !DILexicalBlock(scope: !3395, file: !37, line: 1121, column: 16)
!3395 = distinct !DILexicalBlock(scope: !3390, file: !37, line: 1120, column: 36)
!3396 = !DILocation(line: 1121, column: 23, scope: !3394, atomGroup: 8, atomRank: 2)
!3397 = !DILocation(line: 1121, column: 23, scope: !3394, atomGroup: 8, atomRank: 1)
!3398 = !DILocation(line: 1121, column: 27, scope: !3394)
!3399 = !DILocation(line: 1122, column: 21, scope: !3400, atomGroup: 336, atomRank: 1)
!3400 = distinct !DILexicalBlock(scope: !3395, file: !37, line: 1122, column: 16)
!3401 = !DILocation(line: 1122, column: 21, scope: !3400, atomGroup: 9, atomRank: 2)
!3402 = !DILocation(line: 1122, column: 21, scope: !3400, atomGroup: 9, atomRank: 1)
!3403 = !DILocation(line: 1122, column: 28, scope: !3404)
!3404 = distinct !DILexicalBlock(scope: !3400, file: !37, line: 1122, column: 27)
!3405 = !DILocation(line: 1122, column: 55, scope: !3404)
!3406 = !DILocation(line: 1122, column: 77, scope: !3404)
!3407 = !DILocation(line: 1124, column: 12, scope: !3408)
!3408 = distinct !DILexicalBlock(scope: !3379, file: !37, line: 1124, column: 12)
!3409 = !DILocation(line: 1124, column: 32, scope: !3408, atomGroup: 10, atomRank: 2)
!3410 = !DILocation(line: 1124, column: 32, scope: !3408, atomGroup: 10, atomRank: 1)
!3411 = distinct !{!3411, !3412, !3413}
!3412 = !DILocation(line: 1118, column: 5, scope: !3368)
!3413 = !DILocation(line: 1125, column: 5, scope: !3368)
!3414 = !DILocation(line: 1126, column: 5, scope: !3368)
!3415 = !DILocation(line: 1126, column: 32, scope: !3368)
!3416 = !DILocation(line: 1126, column: 67, scope: !3368, atomGroup: 14, atomRank: 1)
!3417 = !DILocation(line: 1126, column: 70, scope: !3368)
!3418 = !DILocation(line: 1127, column: 1, scope: !3368, atomGroup: 15, atomRank: 1)
!3419 = !DISubprogram(name: "Port_StorySubtitle", scope: !37, file: !37, line: 1116, type: !3420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3420 = !DISubroutineType(types: !3421)
!3421 = !{null, !27, !27, !27}
!3422 = !DISubprogram(name: "Adx_PlayFilePaused", scope: !6, file: !6, line: 56, type: !3423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3423 = !DISubroutineType(types: !3424)
!3424 = !{null, !26, !1185, !26, !26}
!3425 = !DISubprogram(name: "Adx_Resume", scope: !6, file: !6, line: 57, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3426 = !DISubprogram(name: "Flash_ClipSetUv", scope: !37, file: !37, line: 51, type: !3427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3427 = !DISubroutineType(types: !3428)
!3428 = !{null, !1556, !1557, !1711}
!3429 = distinct !DISubprogram(name: "Wish_Owned", scope: !37, file: !37, line: 279, type: !3430, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3433, keyInstructions: true)
!3430 = !DISubroutineType(types: !3431)
!3431 = !{!27, !3432}
!3432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !425, size: 64)
!3433 = !{!3434, !3435}
!3434 = !DILocalVariable(name: "w", arg: 1, scope: !3429, file: !37, line: 279, type: !3432)
!3435 = !DILocalVariable(name: "bit", scope: !3436, file: !37, line: 282, type: !27)
!3436 = distinct !DILexicalBlock(scope: !3437, file: !37, line: 282, column: 19)
!3437 = distinct !DILexicalBlock(scope: !3429, file: !37, line: 282, column: 8)
!3438 = !DILocation(line: 0, scope: !3429)
!3439 = !DILocation(line: 280, column: 11, scope: !3440)
!3440 = distinct !DILexicalBlock(scope: !3429, file: !37, line: 280, column: 8)
!3441 = !DILocation(line: 280, column: 15, scope: !3440, atomGroup: 1, atomRank: 2)
!3442 = !DILocation(line: 280, column: 15, scope: !3440, atomGroup: 1, atomRank: 1)
!3443 = !DILocation(line: 280, column: 26, scope: !3440)
!3444 = !DILocation(line: 280, column: 26, scope: !3440, atomGroup: 3, atomRank: 2)
!3445 = !DILocation(line: 280, column: 62, scope: !3440, atomGroup: 3, atomRank: 1)
!3446 = !DILocation(line: 280, column: 93, scope: !3440)
!3447 = !DILocation(line: 280, column: 86, scope: !3440)
!3448 = !DILocation(line: 280, column: 64, scope: !3440)
!3449 = !DILocation(line: 280, column: 102, scope: !3440)
!3450 = !DILocation(line: 280, column: 62, scope: !3440, atomGroup: 2, atomRank: 2)
!3451 = !DILocation(line: 280, column: 62, scope: !3440)
!3452 = !DILocation(line: 281, column: 9, scope: !3453)
!3453 = distinct !DILexicalBlock(scope: !3429, file: !37, line: 281, column: 8)
!3454 = !DILocation(line: 281, column: 9, scope: !3453, atomGroup: 4, atomRank: 2)
!3455 = !DILocation(line: 281, column: 8, scope: !3453, atomGroup: 4, atomRank: 1)
!3456 = !DILocation(line: 282, column: 15, scope: !3437, atomGroup: 6, atomRank: 1)
!3457 = !DILocation(line: 282, column: 44, scope: !3436)
!3458 = !DILocation(line: 282, column: 28, scope: !3436, atomGroup: 7, atomRank: 2)
!3459 = !DILocation(line: 0, scope: !3436)
!3460 = !DILocation(line: 282, column: 61, scope: !3436, atomGroup: 9, atomRank: 2)
!3461 = !DILocation(line: 282, column: 65, scope: !3436, atomGroup: 9, atomRank: 1)
!3462 = !DILocation(line: 282, column: 80, scope: !3436)
!3463 = !DILocation(line: 282, column: 93, scope: !3436)
!3464 = !DILocation(line: 282, column: 69, scope: !3436)
!3465 = !DILocation(line: 282, column: 109, scope: !3436)
!3466 = !DILocation(line: 282, column: 103, scope: !3436)
!3467 = !DILocation(line: 282, column: 65, scope: !3436, atomGroup: 8, atomRank: 2)
!3468 = !DILocation(line: 283, column: 29, scope: !3469)
!3469 = distinct !DILexicalBlock(scope: !3429, file: !37, line: 283, column: 8)
!3470 = !DILocation(line: 283, column: 38, scope: !3469, atomGroup: 12, atomRank: 1)
!3471 = !DILocation(line: 283, column: 67, scope: !3469)
!3472 = !DILocation(line: 283, column: 87, scope: !3469)
!3473 = !DILocation(line: 283, column: 82, scope: !3469)
!3474 = !DILocation(line: 283, column: 52, scope: !3469, atomGroup: 11, atomRank: 2)
!3475 = !DILocation(line: 285, column: 1, scope: !3429, atomGroup: 15, atomRank: 1)
!3476 = distinct !DISubprogram(name: "Wish_Grant", scope: !37, file: !37, line: 288, type: !3477, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3479, keyInstructions: true)
!3477 = !DISubroutineType(types: !3478)
!3478 = !{null, !3432}
!3479 = !{!3480, !3481}
!3480 = !DILocalVariable(name: "w", arg: 1, scope: !3476, file: !37, line: 288, type: !3432)
!3481 = !DILocalVariable(name: "bit", scope: !3482, file: !37, line: 290, type: !27)
!3482 = distinct !DILexicalBlock(scope: !3483, file: !37, line: 289, column: 19)
!3483 = distinct !DILexicalBlock(scope: !3476, file: !37, line: 289, column: 8)
!3484 = !DILocation(line: 0, scope: !3476)
!3485 = !DILocation(line: 289, column: 11, scope: !3483)
!3486 = !DILocation(line: 289, column: 15, scope: !3483, atomGroup: 1, atomRank: 1)
!3487 = !DILocation(line: 290, column: 33, scope: !3482)
!3488 = !DILocation(line: 290, column: 17, scope: !3482, atomGroup: 2, atomRank: 2)
!3489 = !DILocation(line: 0, scope: !3482)
!3490 = !DILocation(line: 291, column: 66, scope: !3482)
!3491 = !DILocation(line: 291, column: 56, scope: !3482)
!3492 = !DILocation(line: 291, column: 13, scope: !3482)
!3493 = !DILocation(line: 291, column: 25, scope: !3482)
!3494 = !DILocation(line: 291, column: 43, scope: !3482)
!3495 = !DILocation(line: 291, column: 10, scope: !3482)
!3496 = !DILocation(line: 291, column: 49, scope: !3482)
!3497 = !DILocation(line: 291, column: 49, scope: !3482, atomGroup: 3, atomRank: 2)
!3498 = !DILocation(line: 291, column: 49, scope: !3482, atomGroup: 3, atomRank: 1)
!3499 = !DILocation(line: 292, column: 5, scope: !3482)
!3500 = !DILocation(line: 292, column: 42, scope: !3501)
!3501 = distinct !DILexicalBlock(scope: !3483, file: !37, line: 292, column: 14)
!3502 = !DILocation(line: 292, column: 25, scope: !3501)
!3503 = !DILocation(line: 293, column: 59, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3501, file: !37, line: 293, column: 13)
!3505 = !DILocation(line: 293, column: 55, scope: !3504)
!3506 = !DILocation(line: 293, column: 50, scope: !3504)
!3507 = !DILocation(line: 293, column: 24, scope: !3504)
!3508 = !DILocation(line: 293, column: 35, scope: !3504)
!3509 = !DILocation(line: 293, column: 44, scope: !3504)
!3510 = !DILocation(line: 293, column: 44, scope: !3504, atomGroup: 6, atomRank: 2)
!3511 = !DILocation(line: 293, column: 44, scope: !3504, atomGroup: 6, atomRank: 1)
!3512 = !DILocation(line: 296, column: 1, scope: !3476, atomGroup: 7, atomRank: 1)
!3513 = !DISubprogram(name: "Port_AchievementWish", scope: !37, file: !37, line: 287, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3514 = !DISubprogram(name: "SpaceWish_StartFarewell", scope: !37, file: !37, line: 286, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3515 = !DISubprogram(name: "Port_EsenciaWishRows", scope: !37, file: !37, line: 769, type: !3516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3516 = !DISubroutineType(types: !3517)
!3517 = !{null, !3518, !27}
!3518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3519, size: 64)
!3519 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !794)
