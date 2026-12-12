#ifndef SIM_DRAGON_VIEW_H
#define SIM_DRAGON_VIEW_H

enum SimDragonScreen {
    SIM_DRAGON_HIDDEN,
    SIM_DRAGON_BOARD,
    SIM_DRAGON_TRAINING,
    SIM_DRAGON_EVENT,
    SIM_DRAGON_MENU,
    SIM_DRAGON_ITEMS,
    SIM_DRAGON_CONFIRM,
    SIM_DRAGON_HUB,
    SIM_DRAGON_RESULT,
    SIM_DRAGON_ROUND
};

typedef struct SimDragonView {
    int screen;
    int selected;
    unsigned disabled;
    int fighter;
    int costume;
    int round;
    int day;
    int daysPerRound, campaign;
    int health;
    int attack;
    int defense;
    int points;
    int items;
    int line, choice, waitKey, face, hasFace, guest3d, levelUp;
    char message[512];
    char carried[3][96];
    int opponent;
    int limit, changeKind, changeAmount;
    int healthPreview;
    int minHealthChange;
    int maxHealthChange;
    struct {
        int state,outcome,page,pages,rank,seconds,rows,values[3],bonusId[3],points[3],money,convert,speech;
        char names[3][112],item[112];
    } result;
} SimDragonView;

#ifdef __cplusplus
extern "C" {
#endif
void Port_DragonHub(int);
int Port_DragonHasSave(void), Port_DragonLevel(void), Port_DragonOpponent(void);
void Port_DragonMode(int), Port_DragonEnter(void*,void*);
int Port_DragonTrain(int,int*);
void Port_DragonBattleResult(int,int,int);
void Port_SimDragonPublish(const SimDragonView *view);
#ifdef __cplusplus
}
#endif

#endif
