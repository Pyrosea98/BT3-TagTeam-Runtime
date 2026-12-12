#ifndef MISSION100_VIEW_H
#define MISSION100_VIEW_H
typedef struct {
    int speech;
    int speaker, screen, locked, page, pages, row, detail, cleared[5], rank[5], opponents[5], costumes[5], count;
    int score, time[3];
    char help[1800], names[5][160], team[192], rule[192];
} Mission100View;
#ifdef __cplusplus
extern "C" {
#endif
void Port_Mission100Publish(const Mission100View *view);
#ifdef __cplusplus
}
#endif
#endif
