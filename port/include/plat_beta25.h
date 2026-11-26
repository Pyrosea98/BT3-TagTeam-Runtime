#ifndef PORT_PLAT_BETA25_H
#define PORT_PLAT_BETA25_H

#ifdef __cplusplus
extern "C" {
#endif

int Port_IsBeta25(void);
int Port_HasBeta25DLC(void);
int Port_Beta25FileId(int chara, int costume, int damaged, int kind);
int Port_Beta25FileIdDirect(int chara, int costume, int damaged, int kind);
int Port_Beta25HasCharacter(int chara);
int Port_Beta25CostumeCount(int chara, int *costume);
int Port_Beta25CostumeCountDirect(int chara, int *costume);
const char *Port_Beta25CharaName(int chara);
const char *Port_Beta25CharaForm(int chara);
const char *Port_Beta25NameDirect(int chara);
const char *Port_Beta25FormDirect(int chara);
long Port_Beta25EntrySize(int entry);

#if !defined(__PORT_BETA25_SRC__)
__attribute__((weak)) int Port_IsBeta25(void) { return 0; }
__attribute__((weak)) int Port_HasBeta25DLC(void) { return 0; }
__attribute__((weak)) int Port_Beta25FileId(int chara, int costume, int damaged, int kind) { (void)chara; (void)costume; (void)damaged; (void)kind; return -1; }
__attribute__((weak)) int Port_Beta25FileIdDirect(int chara, int costume, int damaged, int kind) { (void)chara; (void)costume; (void)damaged; (void)kind; return -1; }
__attribute__((weak)) int Port_Beta25HasCharacter(int chara) { (void)chara; return 0; }
__attribute__((weak)) int Port_Beta25CostumeCount(int chara, int *costume) { (void)chara; (void)costume; return -1; }
__attribute__((weak)) int Port_Beta25CostumeCountDirect(int chara, int *costume) { (void)chara; (void)costume; return -1; }
__attribute__((weak)) const char *Port_Beta25CharaName(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25CharaForm(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25NameDirect(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25FormDirect(int chara) { (void)chara; return ""; }
__attribute__((weak)) long Port_Beta25EntrySize(int entry) { (void)entry; return -1; }
#endif

#ifdef __cplusplus
}
#endif

#endif /* PORT_PLAT_BETA25_H */
