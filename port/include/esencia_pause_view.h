#ifndef ESENCIA_PAUSE_VIEW_H
#define ESENCIA_PAUSE_VIEW_H
#define ESENCIA_PAUSE_ROWS 12
#define ESENCIA_PAUSE_TEXT 160
#define ESENCIA_SKILL_ROWS 7
#define ESENCIA_SKILL_DETAIL_ROWS 5
typedef struct EsenciaSkillPage {
    char category[ESENCIA_PAUSE_TEXT];
    char names[ESENCIA_SKILL_ROWS][ESENCIA_PAUSE_TEXT];
    char details[ESENCIA_SKILL_DETAIL_ROWS][ESENCIA_PAUSE_TEXT];
    int detailCount;
    unsigned disabled;
    int kind[ESENCIA_SKILL_ROWS], cost[ESENCIA_SKILL_ROWS];
    int x, y, width, count, selected, page, pages, scroll, total;
} EsenciaSkillPage;
#ifdef __cplusplus
extern "C" {
#endif
void Port_EsenciaPausePublish(const char *rows,int count,unsigned disabled,int selected,int root);
void Port_EsenciaPauseClear(void);
void Port_EsenciaSkillPublish(const EsenciaSkillPage *page);
#ifdef __cplusplus
}
#endif
#endif
