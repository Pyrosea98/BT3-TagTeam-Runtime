#ifndef MOD_ACHIEVEMENTS_H
#define MOD_ACHIEVEMENTS_H
#include <stdint.h>
typedef uint64_t MaBits;
#define MA_BIT(id) (UINT64_C(1)<<(id))
#ifdef __cplusplus
extern "C" {
#endif
/* Stable bit IDs: never reorder or reuse a shipped achievement. */
#define MA_DRAGONS 1u
#define MA_SSJ4_GOKU 2u
#define MA_HISTORY_EASY (1u<<20)
#define MA_HISTORY_NORMAL (1u<<21)
#define MA_HISTORY_HARD (1u<<22)
/* Saiyan saga (Codex/Juan 2026-11-05): a real player WIN of every required Saiyan combat chapter at Easy+/Normal+/Hard. */
#define MA_SAIYAN_EASY (1u<<23)
#define MA_SAIYAN_NORMAL (1u<<24)
#define MA_SAIYAN_HARD (1u<<25)
#define MA_MINIGAME_FIRST 35
#define MA_MINIGAME_COUNT 9
#define MA_WISH_FIRST (MA_MINIGAME_FIRST+MA_MINIGAME_COUNT)
#define MA_COUNT (MA_WISH_FIRST+5)
void Port_AchievementWish(int id);
enum { MA_HISTORY_FIRST=18, MA_HISTORY_LAST=25, MA_KAME_ALTERNATIVE=30, MA_ALLIANCE_ALTERNATIVE=31,
       MA_GOHAN_ALTERNATIVE=32, MA_NAPPA_ALTERNATIVE=33, MA_VEGETA_ALTERNATIVE=34 };
static inline int MA_IsHistory(int index){return (index>=MA_HISTORY_FIRST&&index<=MA_HISTORY_LAST)||(index>=MA_KAME_ALTERNATIVE&&index<=MA_VEGETA_ALTERNATIVE);}
static inline int MA_Group(int id){return id>=MA_WISH_FIRST?3:id>=MA_MINIGAME_FIRST?2:MA_IsHistory(id)?0:1;}
static inline int MA_GroupStart(int group){return group==3?MA_WISH_FIRST:group==0?MA_HISTORY_FIRST:group==1?0:MA_MINIGAME_FIRST;}
enum {MA_BRONZE,MA_SILVER,MA_GOLD,MA_PLATINUM,MA_RANK_COUNT};
int Port_AchievementRank(int index);
/* Pure rule evaluator; starting teams, final solo form, real result. */
unsigned Port_AchievementEvaluate(const int *ids,const int *teams,const int *pads,int count,int winner,int finalForm,int flags,int reason,int eligible);
void Port_AchievementSubmit(unsigned bits);
void Port_AchievementSubmitId(int id);
/* Render-thread only: load, drain result events, persist. Returns newly unlocked bits. */
MaBits Port_AchievementUpdate(void);
MaBits Port_AchievementMask(void);
int Port_AchievementSaveOk(void);
unsigned Port_AchievementSaveEpoch(void);
#ifdef __cplusplus
}
#endif
#endif
