/* Native Form Exhaustion & Ki Fatigue System.
   Applies passive Ki drain to hyper-tension forms (SSJ3, Hyper-Divine/UI, 100% Muscular, Golden, Giant Oozarus)
   and triggers progressive/probabilistic down-transformation when reaching 0 Ki on hard knockdown.
   Supports both Beta 8 / 8.1 and Beta 2.5 (88 DLC characters). */
#ifdef PORT

static int sExhaustionCharaCooldown[456];
static int sExhaustionCollapsedInThisKnockdown[12];

int Port_IsFormExhausted(int targetChara) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    if (targetChara >= 0 && targetChara < 456) {
        return sExhaustionCharaCooldown[targetChara] > 0;
    }
    return 0;
}

void Port_FormExhaustionReset(void) {
    int i;
    for (i = 0; i < 456; i++) sExhaustionCharaCooldown[i] = 0;
    for (i = 0; i < 12; i++) sExhaustionCollapsedInThisKnockdown[i] = 0;
}

void Port_FormExhaustionTick(void) {
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    if (!Port_Setting("form_exhaustion_enabled", 1)) return;

    int c;
    for (c = 0; c < 456; c++) {
        if (sExhaustionCharaCooldown[c] > 0) sExhaustionCharaCooldown[c]--;
    }

    int i, count = BtlChar_GetCount();
    for (i = 0; i < count && i < 12; i++) {
        BtlActJChr *chr = BtlChar_Get(i);
        if (!chr) continue;
        BtlActJGauge *g = BtlMember_GetActiveGauge(chr);
        if (!g || g->health <= 0) continue;
        BtlActJMember *m = BtlMember_GetActive(chr);
        if (!m) continue;

        int cid = m->chara;
        int ki = ct_read(g, 12);
        int maxHp = ct_read(g, 4);
        int act = BtlAct_GetCurrent(chr);

        /* Classification of Hyper-Tension and Exhaustible Forms (Super C-13 is an android with infinite reactor, excluded) */
        int is_ssj3 = (cid == 6 || cid == 9 || cid == 50 || cid == 58 || cid == 149 || cid == 222 || cid == 229 || cid == 237);
        int is_hyper_divine = (cid == 83 || cid == 198 || cid == 212 || cid == 226 || cid == 233 || cid == 234 || cid == 236);
        int is_muscle_100 = (cid == 67 || cid == 95 || cid == 24 || cid == 27 || cid == 33 || cid == 136 || cid == 119 ||
                             cid == 173 || cid == 191 || cid == 201 || cid == 205 || cid == 209 || cid == 213 || cid == 217 ||
                             cid == 238 || cid == 239 || cid == 252);
        int is_golden = (cid == 185);
        int is_oozaru = (cid == 30 || cid == 124 || cid == 169 || cid == 174 || cid == 175 || cid == 176 ||
                         cid == 180 || cid == 188 || cid == 196 || cid == 228);
        int is_cell_sp = (cid == 107 || cid == 108 || cid == 251);
        int is_ssj2 = (cid == 5 || cid == 16 || cid == 19 || cid == 36 || cid == 166 || cid == 182 || cid == 189 ||
                       cid == 221);
        int is_ssj1 = (cid == 2 || cid == 4 || cid == 8 || cid == 15 || cid == 18 || cid == 23 || cid == 26 ||
                       cid == 32 || cid == 35 || cid == 45 || cid == 47 || cid == 49 || cid == 160 || cid == 181 ||
                       cid == 187 || cid == 203 || cid == 216);

        /* 1. Passive Ki drain: 40 Ki/s = 2 Ki every 3 frames at 60 fps (gentle, non-punishing) */
        if ((is_ssj3 || is_hyper_divine || is_muscle_100 || is_golden || is_oozaru) && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            static int sDrainFrame[12];
            sDrainFrame[i]++;
            if ((sDrainFrame[i] % 3) == 0 && ki > 0) {
                ki -= 2;
                if (ki < 0) ki = 0;
                *(int*)((unsigned char*)g + 12) = ki;
            }
        }

        /* 2. Down/Knockdown detection: actions 205..222 (GroundBounce, KnockBack, Fall, DownHandler, LieDown) */
        int is_knockdown = (act >= 205 && act <= 222);
        if (!is_knockdown) {
            sExhaustionCollapsedInThisKnockdown[i] = 0;
            continue;
        }

        /* If fighter hits the ground with ZERO Ki and has not yet collapsed during this knockdown */
        if (ki == 0 && !sExhaustionCollapsedInThisKnockdown[i] && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            int hpPct = (maxHp > 0) ? (int)((long long)g->health * 100 / maxHp) : 100;
            int targetDest = -1;

            if (is_ssj3) {
                if (cid == 50) {
                    /* Gotenks SSJ3: stock has no SSJ2 -> SSJ1 or Base */
                    targetDest = (hpPct >= 35) ? 49 : 48;
                } else if (cid == 6) {
                    /* Goku (Fin) SSJ3: Combined formula */
                    if (hpPct >= 50) targetDest = 5; /* SSJ2 (100%) */
                    else if (hpPct >= 20) targetDest = (rand() % 100 < 75) ? 5 : 4; /* 75% SSJ2, 25% SSJ1 */
                    else targetDest = (rand() % 100 < 40) ? 4 : 3; /* 40% SSJ1, 60% Base */
                } else if (cid == 9) {
                    /* Goku GT SSJ3 -> SSJ1 or Base */
                    targetDest = (hpPct >= 40) ? 8 : 7;
                } else if (cid == 237) {
                    extern int Port_IsBeta25(void);
                    if (Port_IsBeta25()) {
                        /* Vegetto SSJ4 in Beta 2.5 -> SSJ3 or SSJ2 */
                        targetDest = (hpPct >= 50) ? 149 : 166;
                    } else {
                        /* Vegeta SSJ3 in Beta 8 -> SSJ2 or Base */
                        targetDest = (hpPct >= 50) ? 36 : 34;
                    }
                } else if (cid == 149 || cid == 222) {
                    /* Vegetto SSJ3 -> SSJ2 or SSJ1 */
                    targetDest = (hpPct >= 50) ? 166 : 52;
                } else if (cid == 58 || cid == 229) {
                    /* Gogeta SSJ3 -> SSJ2 or SSJ1 */
                    targetDest = (hpPct >= 50) ? 59 : 53;
                }
            }
            else if (is_hyper_divine) {
                if (cid == 212 || cid == 236) {
                    /* Goku UI Dominado / Definitivo: colapsa a UI Senal (83) o Base (3) */
                    targetDest = (hpPct >= 40) ? 83 : 3;
                } else if (cid == 83) {
                    /* Goku UI Senal -> Base (3) */
                    targetDest = 3;
                } else if (cid == 198) {
                    /* Goku Blue Kaioken -> Goku Blue (179) o Base (3) */
                    targetDest = (hpPct >= 40) ? 179 : 3;
                } else if (cid == 226) {
                    /* Moro Ultra Instinto -> Moro 73 (225) o Moro Base (224) */
                    targetDest = (hpPct >= 40) ? 225 : 224;
                } else if (cid == 233) {
                    /* Vegetto Ultra Ego Instint -> Vegetto Dios (177) o Base (51) */
                    targetDest = (hpPct >= 40) ? 177 : 51;
                } else if (cid == 234) {
                    /* Gogeta Ultra Ego Instint -> Gogeta Blue (219) o Base (110) */
                    targetDest = (hpPct >= 40) ? 219 : 110;
                }
            }
            else if (is_muscle_100) {
                if (cid == 67 || cid == 191) targetDest = 66;        /* Roshi Max Power -> Roshi Base */
                else if (cid == 95) targetDest = 94;                 /* Freezer 100% -> Forma Final */
                else if (cid == 24) targetDest = 23;                 /* Trunks Dai San Dankai -> SSJ1 */
                else if (cid == 27) targetDest = 26;                 /* Trunks Fighting Dai San Dankai -> SSJ1 */
                else if (cid == 33) targetDest = 32;                 /* Super Vegeta -> Vegeta SSJ1 */
                else if (cid == 136) targetDest = 135;               /* Bojack 100% -> Bojack Base */
                else if (cid == 119 || cid == 173) targetDest = 118; /* Garlic Jr -> Garlic Jr Base */
                else if (cid == 213) targetDest = 158;               /* Jiren Full Power -> Jiren Base */
                else if (cid == 209) targetDest = 208;               /* Toppo Hakaishin -> Toppo Base */
                else if (cid == 217) targetDest = (hpPct >= 40) ? 216 : 214; /* Broly Super FP -> SSJ o Base */
                else if (cid == 205) targetDest = (hpPct >= 40) ? 235 : 204; /* Kale LSSJ -> Controlada o Base */
                else if (cid == 201) targetDest = (hpPct >= 40) ? 184 : 34;  /* Vegeta Blue Evolution -> Blue o Base */
                else if (cid == 238) targetDest = 229;               /* Gas Heata Berserk -> Gas Heata */
                else if (cid == 239) targetDest = 94;                /* Black Freezer -> Forma Final */
                else if (cid == 252) targetDest = 195;               /* Zamasu Fusion Corrupta -> Zamasu Fusion */
            }
            else if (is_golden) {
                targetDest = 94; /* Golden Freezer -> Forma Final */
            }
            else if (is_cell_sp) {
                /* Cell Super Perfecto / Cell Max Perfecto */
                if (cid == 251) targetDest = 245;
                else targetDest = (hpPct >= 40) ? 106 : 105;
            }
            else if (is_oozaru) {
                /* Great Apes and Giant Slug: collapse to humanoid Saiyan / Namekian */
                if (cid == 30) targetDest = 29;        /* Vegeta */
                else if (cid == 176) targetDest = 73;  /* Bardock */
                else if (cid == 188) targetDest = 77;  /* Raditz */
                else if (cid == 175) targetDest = 80;  /* Nappa */
                else if (cid == 228) targetDest = 71;  /* Rey Vegeta */
                else if (cid == 180) targetDest = 11;  /* Goku Niño */
                else if (cid == 124) targetDest = 123; /* Slug Gigante -> Slug */
                else if (cid == 169) targetDest = 7;   /* Ozaru Dorado -> Goku GT Base */
                else if (cid == 174) targetDest = 81;  /* Fasha Ozaru -> Fasha */
                else if (cid == 196) targetDest = 79;  /* Turles Ozaru -> Turles */
            }
            else if (is_ssj2 && hpPct < 20) {
                /* Standard SSJ2 only collapses when battered to critical health (< 20% HP) */
                int toSsj1 = (cid == 5) ? 4 : (cid == 19) ? 18 : (cid == 36) ? 35 : (cid == 16) ? 15 : (cid == 182) ? 181 : -1;
                int toBase = (cid == 5) ? 3 : (cid == 19) ? 17 : (cid == 36) ? 34 : (cid == 16) ? 14 : (cid == 182) ? 34 : -1;
                targetDest = (rand() % 100 < 75) ? toSsj1 : toBase;
            }
            else if (is_ssj1 && hpPct < 20) {
                /* Standard SSJ1 collapses to Base when battered to critical health (< 20% HP) */
                if (cid == 4) targetDest = 3;
                else if (cid == 18) targetDest = 17;
                else if (cid == 35) targetDest = 34;
                else if (cid == 2) targetDest = 1;
                else if (cid == 8) targetDest = 7;
                else if (cid == 15) targetDest = 14;
                else if (cid == 23) targetDest = 22;
                else if (cid == 26) targetDest = 25;
                else if (cid == 181) targetDest = 34;
                else if (cid == 187) targetDest = 186;
                else if (cid == 203) targetDest = 202;
                else if (cid == 216) targetDest = 214;
            }

            if (targetDest >= 0) {
                int s, foundSlot = -1;
                for (s = 0; s < 4; s++) {
                    int dest = BtlParam_GetSlotId(chr, s);
                    if (dest == targetDest) {
                        foundSlot = s;
                        break;
                    }
                }
                /* Fallback 1: if no direct slot to targetDest, find lower tier slot in same family */
                if (foundSlot < 0) {
                    int curFam, curTier;
                    ct_tier(cid, &curFam, &curTier);
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            int df, dt;
                            ct_tier(dest, &df, &dt);
                            if (df == curFam && dt < curTier) {
                                foundSlot = s;
                                targetDest = dest;
                                break;
                            }
                        }
                    }
                }
                /* Fallback 2: default de-transform slot if available */
                if (foundSlot < 0) {
                    int def = BtlParam_GetUnkAC(chr);
                    if (def >= 0 && def < 4) {
                        int dest = BtlParam_GetSlotId(chr, def);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            foundSlot = def;
                            targetDest = dest;
                        }
                    }
                }

                if (foundSlot >= 0) {
                    sExhaustionCollapsedInThisKnockdown[i] = 1;
                    sExhaustionCharaCooldown[cid] = 600; /* 10s cooldown */
                    BtlAct_QueueTransform(chr, foundSlot);
                    fprintf(stderr, "bt3: form exhaustion: actor%d (chara %d) collapsed from Ki fatigue to slot %d (chara %d) [HP: %d%%]\n",
                            i, cid, foundSlot, targetDest, hpPct);
                }
            }
        }
    }
}

#endif /* PORT */
