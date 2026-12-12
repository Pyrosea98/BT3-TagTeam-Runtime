#ifndef GRAND_INDIVIDUAL_H
#define GRAND_INDIVIDUAL_H
#include "tag_tournament_core.h"
#define GRAND_GROUP_MAX 10
struct GrandGroupView {
    int count, group, round, winner, eliminated;
    struct TTFighter fighter[GRAND_GROUP_MAX];
};
#ifdef __cplusplus
extern "C" {
#endif
void Grand_Configure(int rivals);
int Grand_Count(void);
int Grand_IsFinal(void);
int Grand_Round(void);
void Grand_Seed(const int *catalog,int count,unsigned seed);
int Grand_Human(int slot);
int Grand_Fighter(int slot,struct TTFighter *out);
int Grand_CheckAlive(int alive_mask);
int Grand_Advance(void);
int Grand_Eliminated(void);
void Grand_View(struct GrandGroupView *out);
#ifdef __cplusplus
}
#endif
#endif
