typedef struct WishEntry {
    int kind, value;
    const char *title[2], *description[2];
} WishEntry;
static const WishEntry wishes[]={
#include "deseos.inc"
};
static const int starts[]={0,6,10,14,19};
static const char *const stageFiles[]={"Laboratorio_Gero.unk","Inside_Buu_v2.unk","Base_Patrulla_Roja.unk","Grand_Tournament_Island.unk"};
