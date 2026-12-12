#ifndef SIM_TRAIN_TABLE_H
#define SIM_TRAIN_TABLE_H

#define SIMTRAIN_OUTCOMES 6

/* Section 29 of the day screen's pack: one block per training (0xC0 bytes). (From menu_s.h, with menu_s_d.c.) */
typedef struct SimTrainTbl {
    /* 0x00 */ s32 weight[3][SIMTRAIN_OUTCOMES]; /* by times the training was repeated: chance of each outcome, of 100 */
    /* 0x48 */ s32 hp[SIMTRAIN_OUTCOMES];        /* change of stat 2 */
    /* 0x60 */ s32 atkMin[SIMTRAIN_OUTCOMES];    /* change of stat 0: drawn from min..max */
    /* 0x78 */ s32 atkMax[SIMTRAIN_OUTCOMES];
    /* 0x90 */ s32 defMin[SIMTRAIN_OUTCOMES];    /* change of stat 1 */
    /* 0xA8 */ s32 defMax[SIMTRAIN_OUTCOMES];
} SimTrainTbl; /* 0xC0 */

#endif
