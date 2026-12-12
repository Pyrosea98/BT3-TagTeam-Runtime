#ifndef TOURNAMENT_SERIES_H
#define TOURNAMENT_SERIES_H
enum SeriesSpeaker { SERIES_ARENA, SERIES_HOST, SERIES_PUAR };
#ifdef __cplusplus
extern "C" {
#endif
int Port_SeriesKind(void);
void Port_SeriesCue(int line,int role);
void Port_SeriesSay(int line,int role);
#ifdef __cplusplus
}
#endif
#endif
