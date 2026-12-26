/* Prior Beta8 form-tier metadata; unknown IDs remain neutral. Actual native slot/admission is always rechecked. */
#ifdef PORT
extern int Port_Setting(const char *name, int defval);
extern int Port_ModelFileOk(int id);
#endif
#include "mod_r135_roster.h"
#include "mod_kakumei.h"
static void ct_tier(int chara,int *family,int *tier){
    *family=0;*tier=-1;
    if(r135_card(chara)){*family=r135_card(chara)->family;*tier=r135_card(chara)->tier;return;} /* round 135 */
#ifdef PORT
    {
        extern int Port_IsBeta25(void),Port_Beta25Tier(int,int*,int*);
        if(Port_IsBeta25()){Port_Beta25Tier(chara,family,tier);return;} /* the 2.5's own grid; below: Beta 8 */
        if(chara>=330&&chara<=450){
            switch(chara){
            /* Goku Medio Peliculas Z -> Kaioken x3 -> Kaioken x20 -> SSJ Falso */
            case 408:*family=223;*tier=0;return;case 396:*family=223;*tier=1;return;case 397:*family=223;*tier=2;return;case 330:*family=223;*tier=3;return;
            /* Gohan Color 2 -> Bestia */
            case 440:*family=221;*tier=0;return;case 441:*family=221;*tier=1;return;
            case 442:*family=221;*tier=2;return;case 443:*family=221;*tier=3;return;case 411:*family=221;*tier=4;return;
            /* Piccolo Color 3 -> Definitivo -> Orange */
            case 444:*family=215;*tier=0;return;case 406:*family=215;*tier=1;return;case 407:*family=215;*tier=2;return;
            /* Trunks DBS */
            case 445:*family=208;*tier=0;return;case 446:*family=208;*tier=1;return;
            /* Vegetto & Gogeta Base/SSJ */
            case 447:*family=204;*tier=0;return;case 448:*family=204;*tier=1;return;
            case 449:*family=205;*tier=0;return;case 450:*family=205;*tier=1;return;
            /* Goku Super + UI */
            case 418:*family=200;*tier=0;return;case 419:*family=200;*tier=1;return;case 420:*family=200;*tier=2;return;
            case 421:*family=200;*tier=3;return;case 332:*family=200;*tier=4;return;case 344:*family=200;*tier=5;return;
            case 363:*family=200;*tier=6;return;case 364:*family=200;*tier=6;return;
            case 422:*family=200;*tier=7;return;case 377:*family=200;*tier=8;return;case 401:*family=200;*tier=9;return;
            /* Vegeta Super + Mega Instinto */
            case 423:*family=201;*tier=0;return;case 346:*family=201;*tier=1;return;case 424:*family=201;*tier=2;return;
            case 347:*family=201;*tier=2;return;case 348:*family=201;*tier=3;return;case 349:*family=201;*tier=4;return;
            case 365:*family=201;*tier=4;return;case 366:*family=201;*tier=5;return;case 425:*family=201;*tier=6;return;
            /* Black Goku & Zamasu */
            case 426:*family=202;*tier=0;return;case 355:*family=202;*tier=1;return;case 357:*family=202;*tier=2;return;
            case 359:*family=203;*tier=0;return;case 360:*family=203;*tier=1;return;case 417:*family=203;*tier=2;return;
            /* Vegetto & Gogeta 2.5 */
            case 331:*family=204;*tier=2;return;case 342:*family=204;*tier=4;return;case 430:*family=204;*tier=5;return;
            case 431:*family=205;*tier=2;return;case 432:*family=205;*tier=3;return;case 433:*family=205;*tier=4;return;
            case 384:*family=205;*tier=5;return;
            /* Broly DBS, Freezer DBS (Color 3 -> Golden -> Black), Trunks DBS, U6, U11, Manga/Heroes */
            case 379:*family=206;*tier=0;return;case 380:*family=206;*tier=1;return;case 381:*family=206;*tier=2;return;case 382:*family=206;*tier=3;return;
            case 435:*family=207;*tier=0;return;case 436:*family=207;*tier=1;return;case 437:*family=207;*tier=2;return;
            case 438:*family=207;*tier=3;return;case 439:*family=207;*tier=4;return;
            case 350:*family=207;*tier=5;return;
            case 404:*family=207;*tier=6;return;
            case 354:*family=208;*tier=2;return;case 358:*family=208;*tier=5;return;
            case 351:*family=209;*tier=0;return;case 352:*family=209;*tier=1;return;
            case 367:*family=210;*tier=0;return;case 368:*family=210;*tier=1;return;
            case 369:*family=211;*tier=0;return;case 400:*family=211;*tier=1;return;case 370:*family=211;*tier=2;return;
            case 371:*family=212;*tier=0;return;case 372:*family=212;*tier=1;return;
            case 373:*family=213;*tier=0;return;case 374:*family=213;*tier=1;return;
            case 427:*family=214;*tier=0;return;case 378:*family=214;*tier=1;return;
            case 410:*family=216;*tier=0;return;case 416:*family=216;*tier=1;return;
            case 389:*family=217;*tier=0;return;case 390:*family=217;*tier=1;return;case 391:*family=217;*tier=2;return;
            case 394:*family=218;*tier=2;return;case 403:*family=218;*tier=3;return;case 405:*family=218;*tier=4;return; /* Gas 610/611 (SX) are tiers 0/1 */
            case 385:*family=219;*tier=0;return;case 386:*family=219;*tier=1;return;
            case 415:*family=220;*tier=0;return;case 388:*family=220;*tier=1;return;case 387:*family=220;*tier=2;return;
            default:return;
            }
        }
        if(chara>=451&&chara<=522){
            switch(chara){
            case 451:*family=240;*tier=0;return;case 455:*family=240;*tier=1;return;case 452:*family=240;*tier=2;return;case 453:*family=240;*tier=3;return;case 454:*family=240;*tier=4;return;case 456:*family=240;*tier=5;return;
            case 457:*family=241;*tier=0;return;case 458:*family=241;*tier=1;return;case 459:*family=241;*tier=2;return;case 460:*family=241;*tier=3;return;case 461:*family=241;*tier=4;return;
            case 463:*family=242;*tier=0;return;case 464:*family=242;*tier=1;return;
            case 465:*family=243;*tier=0;return;case 466:*family=243;*tier=1;return;
            case 467:*family=244;*tier=0;return;case 468:*family=244;*tier=1;return;
            case 470:*family=245;*tier=0;return;case 471:*family=245;*tier=1;return;case 472:*family=245;*tier=2;return;case 473:*family=245;*tier=3;return;
            case 474:*family=246;*tier=0;return;case 475:*family=246;*tier=1;return;case 476:*family=246;*tier=2;return;case 477:*family=246;*tier=3;return;
            case 478:*family=247;*tier=0;return;case 479:*family=247;*tier=1;return;case 480:*family=247;*tier=2;return;
            case 482:*family=248;*tier=0;return;case 483:*family=248;*tier=1;return;
            case 484:*family=249;*tier=0;return;case 485:*family=249;*tier=1;return;
            case 486:*family=250;*tier=0;return;case 487:*family=250;*tier=1;return;case 488:*family=250;*tier=2;return;
            case 489:*family=264;*tier=0;return;
            case 490:*family=265;*tier=0;return;
            case 491:*family=266;*tier=0;return;
            case 492:*family=251;*tier=0;return;case 493:*family=251;*tier=1;return;case 494:*family=251;*tier=2;return;
            case 495:*family=252;*tier=0;return;case 496:*family=252;*tier=1;return;
            case 497:*family=253;*tier=0;return;case 498:*family=253;*tier=1;return;
            case 499:*family=254;*tier=0;return;case 500:*family=254;*tier=1;return;case 501:*family=254;*tier=2;return;case 502:*family=254;*tier=3;return;
            case 504:*family=255;*tier=0;return;case 505:*family=255;*tier=1;return;
            case 506:*family=256;*tier=0;return;case 507:*family=256;*tier=1;return;case 508:*family=256;*tier=2;return;case 509:*family=256;*tier=3;return;
            case 510:*family=257;*tier=0;return;case 511:*family=257;*tier=1;return;
            case 514:*family=258;*tier=0;return;case 515:*family=258;*tier=1;return; /* Kogu U.6 base / Full Power */
            case 516:*family=259;*tier=0;return;case 517:*family=259;*tier=1;return;case 518:*family=259;*tier=2;return;
            case 519:*family=260;*tier=0;return;case 520:*family=260;*tier=1;return;case 521:*family=260;*tier=2;return;
            default:return;
            }
        }
#include "r26_tiers.inc"
        if(chara>=523&&chara<=619){
            switch(chara){
            case 529:*family=261;*tier=0;return;case 530:*family=261;*tier=1;return;case 531:*family=261;*tier=2;return;case 532:*family=261;*tier=3;return;
            case 533:*family=262;*tier=0;return;case 534:*family=262;*tier=1;return;
            case 535:*family=263;*tier=0;return;case 536:*family=263;*tier=1;return;case 537:*family=263;*tier=2;return;case 538:*family=263;*tier=3;return;case 539:*family=263;*tier=4;return;
            case 555:*family=43;*tier=1;return;
            case 549:*family=208;*tier=2;return;case 556:*family=208;*tier=3;return;case 550:*family=208;*tier=4;return;
            case 551:*family=209;*tier=2;return;case 552:*family=210;*tier=2;return;case 553:*family=211;*tier=3;return;case 554:*family=212;*tier=2;return;
            case 557:*family=264;*tier=1;return;
            case 558:*family=265;*tier=1;return;
            case 559:*family=266;*tier=1;return;
            case 560:*family=4;*tier=1;return;
            case 561:*family=56;*tier=4;return;
            case 562:*family=248;*tier=2;return;
            case 563:*family=249;*tier=2;return;
            case 564:*family=14;*tier=3;return; /* Gohan adulto SSJ3: same family as 17/18/19/21 */
            case 565:*family=7;*tier=2;return;
            case 566:*family=6;*tier=2;return;
            case 567:*family=2;*tier=2;return;
            case 568:*family=36;*tier=1;return;
            case 569:*family=38;*tier=1;return;
            case 570:*family=45;*tier=1;return;
            case 571:*family=267;*tier=0;return;case 572:*family=267;*tier=1;return;
            case 573:*family=49;*tier=3;return;case 574:*family=49;*tier=4;return;case 575:*family=49;*tier=5;return;
            case 576:*family=268;*tier=0;return;case 577:*family=268;*tier=1;return;
            case 578:*family=269;*tier=0;return;case 579:*family=270;*tier=0;return;case 580:*family=271;*tier=0;return;
            case 581:*family=272;*tier=1;return;
            case 582:*family=273;*tier=1;return;
            case 583:*family=274;*tier=1;return;
            case 584:*family=275;*tier=1;return;
            case 585:*family=31;*tier=1;return;
            case 586:*family=276;*tier=0;return;case 587:*family=276;*tier=1;return;
            case 588:*family=277;*tier=1;return;
            case 589:*family=17;*tier=3;return;
            case 590:*family=35;*tier=1;return;
            case 591:*family=63;*tier=1;return;
            case 592:*family=64;*tier=1;return;
            case 593:*family=64;*tier=1;return;
            case 594:*family=65;*tier=1;return;
            case 595:*family=65;*tier=1;return;
            case 596:*family=41;*tier=3;return;
            case 597:*family=41;*tier=4;return;
            case 598:*family=204;*tier=3;return;
            /* Round 6 (next free family 287) */
            case 599:*family=278;*tier=0;return; /* Granolah */
            case 600:*family=279;*tier=0;return; /* Champa */
            case 601:*family=280;*tier=0;return; /* Vados */
            case 602:*family=281;*tier=0;return;case 603:*family=281;*tier=1;return;case 604:*family=281;*tier=2;return; /* Brianne -> Ribrianne -> Gigante */
            case 605:*family=282;*tier=0;return;case 606:*family=282;*tier=1;return; /* Ganos */
            case 607:*family=283;*tier=0;return;case 608:*family=283;*tier=1;return; /* Bergamo */
            case 609:*family=215;*tier=3;return; /* Piccolo (Super) Orange Gigante above 407 */
            case 610:*family=218;*tier=0;return;case 611:*family=218;*tier=1;return; /* Gas -> DB -> 394.. */
            case 612:*family=284;*tier=0;return; /* Gine */
            case 613:*family=14;*tier=6;return;  /* Gohan (AF) SSJ4 above 250 */
            case 614:*family=62;*tier=4;return;  /* Vegeta Daima SSJ4 above 308 */
            case 615:*family=11;*tier=2;return;  /* Goku GT SSJ2 between 8 and 9 */
            case 616:*family=285;*tier=0;return;case 617:*family=285;*tier=1;return; /* Vegehan */
            case 618:*family=286;*tier=0;return;case 619:*family=286;*tier=1;return; /* Gohanks */
            default:return;
            }
        }
    }
    if(Port_Setting("cpu_dbs_form_tiers", 1)){
        if(chara == 39){ *family=21; *tier=0; return; }
        if(chara == 40){ *family=21; *tier=1; return; }
        if(chara == 41){ *family=21; *tier=0; return; }
        if(chara == 42){ *family=21; *tier=2; return; }
        if(chara == 43){ *family=21; *tier=3; return; }
        if(chara == 233 && Port_ModelFileOk(233*10+1424)){ *family=11; *tier=5; return; }
        if((chara == 158 || chara == 213) && Port_ModelFileOk(158*10+1424)){
            *family=61; *tier=(chara==213)?1:0; return;
        }
        if((chara == 208 || chara == 209) && Port_ModelFileOk(208*10+1424)){
            *family=62; *tier=(chara==209)?1:0; return;
        }
        if((chara == 245 || chara == 251) && Port_ModelFileOk(245*10+1424)){
            *family=63; *tier=(chara==251)?1:0; return;
        }
    }
#endif
    switch(chara){
case 0:*family=8;*tier=0;break;
case 257:*family=258;*tier=0;break; /* Kogu: base of 515 (was unreachable inside the 451..522 switch) */
case 1:*family=9;*tier=0;break;
case 2:*family=9;*tier=1;break;
case 3:*family=4;*tier=0;break;
case 4:*family=4;*tier=1;break;
case 5:*family=4;*tier=2;break;
case 6:*family=4;*tier=3;break;
case 7:*family=11;*tier=0;break;
case 8:*family=11;*tier=1;break;
case 9:*family=11;*tier=3;break; /* 615 GT SSJ2 is tier 2 */
case 10:*family=11;*tier=4;break;
case 11:*family=12;*tier=0;break;
case 14:*family=13;*tier=0;break;
case 15:*family=13;*tier=1;break;
case 16:*family=13;*tier=2;break;
case 17:*family=14;*tier=0;break;
case 18:*family=14;*tier=1;break;
case 19:*family=14;*tier=2;break;
case 20:*family=15;*tier=0;break;
case 21:*family=14;*tier=4;break;
case 29:*family=16;*tier=0;break;
case 30:*family=16;*tier=1;break;
case 31:*family=17;*tier=0;break;
case 32:*family=17;*tier=1;break;
case 33:*family=17;*tier=2;break;
case 34:*family=5;*tier=0;break;
case 35:*family=5;*tier=1;break;
case 36:*family=5;*tier=2;break;
case 38:*family=19;*tier=4;break; /* round 142: 3 is his SSJ3 (733) */
case 39:*family=20;*tier=0;break;
case 40:*family=20;*tier=1;break;
case 41:*family=21;*tier=0;break;
case 42:*family=21;*tier=1;break;
case 43:*family=21;*tier=2;break;
case 44:*family=6;*tier=0;break;
case 45:*family=6;*tier=1;break;
case 46:*family=7;*tier=0;break;
case 47:*family=7;*tier=1;break;
case 48:*family=2;*tier=0;break;
case 49:*family=2;*tier=1;break;
case 50:*family=2;*tier=3;break;
case 51:*family=3;*tier=0;break;
case 52:*family=3;*tier=1;break;
case 53:*family=1;*tier=1;break;
case 54:*family=1;*tier=5;break;
case 57:*family=10;*tier=0;break;
case 58:*family=27;*tier=0;break;
case 59:*family=3;*tier=5;break;
case 62:*family=28;*tier=0;break;
case 64:*family=29;*tier=0;break;
case 66:*family=30;*tier=0;break;
case 71:*family=31;*tier=0;break;
case 72:*family=32;*tier=0;break;
case 73:*family=33;*tier=0;break;
case 74:*family=34;*tier=0;break;
case 75:*family=35;*tier=0;break;
case 77:*family=36;*tier=0;break;
case 78:*family=36;*tier=1;break;
case 80:*family=38;*tier=0;break;
case 81:*family=39;*tier=0;break;
case 82:*family=40;*tier=0;break;
case 91:*family=41;*tier=0;break;
case 92:*family=41;*tier=1;break;
case 93:*family=41;*tier=2;break;
case 94:*family=41;*tier=5;break;
case 128:*family=277;*tier=0;break;
case 95:*family=41;*tier=6;break;
case 98:*family=37;*tier=0;break;
case 99:*family=37;*tier=0;break;
case 105:*family=42;*tier=0;break;
case 106:*family=42;*tier=1;break;
case 107:*family=42;*tier=2;break;
case 108:*family=42;*tier=3;break;
case 110:*family=1;*tier=0;break;
case 112:*family=43;*tier=0;break;
case 113:*family=43;*tier=1;break;
case 114:*family=43;*tier=2;break;
case 115:*family=43;*tier=3;break;
case 116:*family=43;*tier=4;break;
case 118:*family=44;*tier=0;break;
case 121:*family=45;*tier=0;break;
case 122:*family=19;*tier=0;break;
case 123:*family=46;*tier=0;break;
case 124:*family=46;*tier=1;break;
case 126:*family=47;*tier=0;break;
case 127:*family=47;*tier=1;break;
case 129:*family=48;*tier=0;break;
case 130:*family=48;*tier=1;break;
case 131:*family=49;*tier=0;break;
case 132:*family=49;*tier=1;break;
case 133:*family=49;*tier=2;break;
case 135:*family=50;*tier=0;break;
case 136:*family=50;*tier=1;break;
case 137:*family=51;*tier=0;break;
case 138:*family=51;*tier=1;break;
case 139:*family=28;*tier=1;break;
case 140:*family=52;*tier=0;break;
case 141:*family=52;*tier=1;break;
case 142:*family=52;*tier=2;break;
case 143:*family=52;*tier=3;break;
case 144:*family=53;*tier=0;break;
case 146:*family=54;*tier=0;break;
case 147:*family=54;*tier=1;break;
case 149:*family=3;*tier=3;break;
case 152:*family=55;*tier=0;break;
case 159:*family=56;*tier=0;break;
case 160:*family=56;*tier=1;break;
case 165:*family=15;*tier=1;break;
case 166:*family=3;*tier=2;break;
case 168:*family=55;*tier=1;break;
case 169:*family=11;*tier=4;break;
case 171:*family=27;*tier=1;break;
case 172:*family=1;*tier=3;break;
case 173:*family=44;*tier=1;break;
case 174:*family=35;*tier=1;break;
case 175:*family=38;*tier=1;break;
case 176:*family=33;*tier=1;break;
case 180:*family=12;*tier=1;break;
case 188:*family=36;*tier=1;break;
case 191:*family=30;*tier=1;break;
case 193:*family=34;*tier=1;break;
case 196:*family=45;*tier=1;break;
case 200:*family=4;*tier=4;break;
case 201:*family=53;*tier=1;break;
case 202:*family=5;*tier=4;break;
case 211:*family=40;*tier=1;break;
case 217:*family=49;*tier=4;break;
case 227:*family=29;*tier=1;break;
case 228:*family=31;*tier=1;break;
case 231:*family=8;*tier=1;break;
case 232:*family=9;*tier=1;break; /* round 39: Goku (Medio) Traje 5's only form (was family 15: the CPU never took it) */
case 236:*family=19;*tier=2;break;
case 237:*family=5;*tier=3;break;
case 240:*family=19;*tier=1;break;
case 243:*family=39;*tier=1;break;
case 246:*family=32;*tier=1;break;
case 248:*family=49;*tier=3;break;
case 249:*family=1;*tier=2;break;
case 250:*family=14;*tier=5;break;
case 214:*family=57;*tier=0;break;
case 216:*family=57;*tier=1;break;
case 218:*family=57;*tier=2;break;
case 219:*family=57;*tier=3;break;
case 215:*family=58;*tier=0;break;
case 220:*family=58;*tier=1;break;
case 221:*family=58;*tier=2;break;
case 222:*family=58;*tier=3;break;
case 223:*family=58;*tier=5;break;
case 224:*family=59;*tier=0;break;
case 225:*family=59;*tier=1;break;
case 226:*family=59;*tier=2;break;
case 229:*family=59;*tier=3;break;
case 230:*family=59;*tier=5;break;
case 234:*family=60;*tier=0;break;
case 235:*family=60;*tier=1;break;
case 238:*family=60;*tier=2;break;
case 239:*family=60;*tier=3;break;
case 241:*family=60;*tier=5;break;
case 244:*family=16;*tier=5;break;
case 213:*family=213;*tier=0;break;
case 245:*family=213;*tier=1;break;
case 291:*family=291;*tier=0;break;case 292:*family=291;*tier=1;break;case 293:*family=291;*tier=2;break;case 294:*family=291;*tier=3;break;
case 295:*family=41;*tier=7;break;
case 309:*family=16;*tier=1;break;case 310:*family=16;*tier=3;break;case 311:*family=16;*tier=1;break;case 318:*family=16;*tier=4;break;
case 312:*family=20;*tier=2;break;case 313:*family=20;*tier=3;break;
case 314:*family=33;*tier=1;break;case 315:*family=33;*tier=2;break;case 199:*family=33;*tier=3;break;case 329:*family=33;*tier=4;break;
case 163:*family=56;*tier=2;break;case 281:*family=56;*tier=3;break;
case 161:*family=61;*tier=0;break;case 302:*family=61;*tier=1;break;case 303:*family=61;*tier=2;break;case 304:*family=61;*tier=3;break;case 305:*family=61;*tier=4;break;
case 170:*family=62;*tier=0;break;case 306:*family=62;*tier=1;break;case 307:*family=62;*tier=2;break;case 308:*family=62;*tier=3;break;
case 620:*family=287;*tier=0;break;case 621:*family=287;*tier=1;break;case 622:*family=287;*tier=2;break;case 623:*family=287;*tier=3;break; /* Vegeta Majin */
case 190:*family=63;*tier=0;break;case 328:*family=63;*tier=1;break;
case 323:*family=64;*tier=0;break;case 326:*family=64;*tier=1;break;
case 324:*family=65;*tier=0;break;case 327:*family=65;*tier=1;break;
case 22:*family=66;*tier=0;break;case 23:*family=66;*tier=1;break;case 24:*family=66;*tier=2;break;
case 25:*family=272;*tier=0;break;case 26:*family=274;*tier=0;break;case 27:*family=273;*tier=0;break;case 28:*family=275;*tier=0;break;
case 97:*family=97;*tier=0;break;
case 296:*family=97;*tier=1;break;case 297:*family=97;*tier=2;break;case 298:*family=97;*tier=3;break;case 299:*family=97;*tier=4;break;
default:break;}}
