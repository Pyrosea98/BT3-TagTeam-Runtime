#ifndef ULTIMATE_DECK_H
#define ULTIMATE_DECK_H

enum UltimateDeckScreen {
    ULTIMATE_DECK_NONE,
    ULTIMATE_MISSION,
    ULTIMATE_SURVIVAL,
    ULTIMATE_SIM,
    ULTIMATE_DISC_RANK_RESULT,
    ULTIMATE_DISC_COURSE_RESULT,
    ULTIMATE_DISC_RANK,
    ULTIMATE_DISC_COURSES
};

#define ULTIMATE_DECK_ROWS 5
#define ULTIMATE_ROSTER_MAX 8
typedef struct UltimateDeckList {
    int active;
    int selection;
    int item[ULTIMATE_DECK_ROWS];
    int detail[ULTIMATE_DECK_ROWS];
    int playerPlace;
    int phase, speech, rivalPlace, won, time[3], bestRank, foeCount, foes[8], foeCostumes[8];
} UltimateDeckList;

enum UltimateResultPhase {
    ULTIMATE_INTRO, ULTIMATE_COUNT, ULTIMATE_PAGES, ULTIMATE_PAY, ULTIMATE_REWARD,
    ULTIMATE_COMPLETE, ULTIMATE_CONTINUE, ULTIMATE_GAME_OVER, ULTIMATE_TRAIN,
    ULTIMATE_CLEAR, ULTIMATE_LEAVE
};

typedef struct UltimateResultView {
    int phase, outcome, speech, page, pages, count, rank, rankVisible, record;
    int total, convert, money, choice, place, time[3], foeCount, foes[ULTIMATE_ROSTER_MAX], costumes[ULTIMATE_ROSTER_MAX];
    int value[4], points[4];
    char title[96], reward[112], bonus[3][96];
} UltimateResultView;

typedef struct UltimateMatchRoster {
    int count, ids[ULTIMATE_ROSTER_MAX], costumes[ULTIMATE_ROSTER_MAX];
} UltimateMatchRoster;

#ifdef __cplusplus
extern "C" {
#endif
int Port_UltimatePoolRoster(int *ids, int *costumes, int foughtOnly);
void Port_UltimateMatch(int mode, const UltimateMatchRoster *teams);
void Port_UltimateResult(const UltimateResultView *result);
void Port_UltimateDeckList(const UltimateDeckList *list);
void Port_UltimateDeckPublish(enum UltimateDeckScreen screen, int fade);
void Ui_UltimateDeckPresent(int sw, int sh, float aspect, int *x, int *y, int *w, int *h);
#ifdef __cplusplus
}
#endif
#endif
