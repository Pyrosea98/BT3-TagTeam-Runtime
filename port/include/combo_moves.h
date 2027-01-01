/* Round 193: the combined attacks with an order of their own: the great pairs, trios and squads. Pure, as combo_pairs.h
   (port/tests/r193/test_moves.c). The ultimate stays the caster's; a move says where each helper stands and when he
   fires his own technique, so it reads as acts and not as five beams at once. No new motions.
   slot: key (names as in combo_pairs.h, '/' between the ones who can take it); at: AM_BY the caster (x ahead of him
   towards the rival, z to his side) or AM_RIVAL around the rival (x degrees from the caster's side, z how far); y how
   much higher; when: ticks (30 a second) from the start of the ultimate, or AM_SHOT+n: n after it has been fired.
   must: that many of the first slots cannot be missing. min: how few still do it. fx/part: complete / incomplete. */
#ifndef COMBO_MOVES_H
#define COMBO_MOVES_H
#include "combo_pairs.h"
enum{AM_BY,AM_RIVAL,AM_SHOT=1000,AM_OPEN=6,AM_WITH=20,AM_SLOTS=5};
typedef struct ComboSlot{const char*key;short at,x,z,y,when;}ComboSlot;
typedef struct ComboMove{const char*es,*en;int min,must,fx,part;ComboSlot s[AM_SLOTS];}ComboMove;
#define AM_Z "krilin/tenshinhan/yamcha/chaoz/piccolo"
#define AM_ZS "krilin/tenshinhan/yamcha/chaoz/piccolo/goku/gohan/vegeta"
#define AM_U7 "goku/vegeta/gohan/piccolo/krilin/tenshinhan"
#define AM_ARMY "soldado/zarbon/dodoria/tagoma/shisame"
#define AM_FUTURE "trunks -ni -nino -gt -16"
static const ComboMove kAsMoves[]={
/* -- squads -- */
{"¡Formación Especial Ginyu!","Ginyu Force Special Formation",3,0,PF_DRAIN|PF_KI,PF_KI,{
 {"guldo",AM_RIVAL,25,24,0,AM_OPEN},{"burter",AM_RIVAL,95,24,2,AM_WITH},{"jeice",AM_RIVAL,-95,24,2,AM_WITH},
 {"recoome",AM_BY,2,11,0,AM_SHOT},{"ginyu",AM_BY,-3,-10,8,AM_SHOT+15}}},
{"Asalto de Clase Baja","Low-Class Saiyan Raid",3,0,PF_FORCE|PF_STOCK,PF_STOCK,{
 {"tottepo/borgos",AM_RIVAL,50,24,0,AM_OPEN},{"pumbukin",AM_RIVAL,-50,24,0,AM_OPEN},{"fasha",AM_RIVAL,100,24,6,AM_WITH+10},
 {"toma/tora",AM_RIVAL,-100,24,6,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT}}},
{"Emboscada de la Banda de Hera","Hera Clan Ambush",3,0,PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"bujin",AM_RIVAL,60,22,0,AM_OPEN},{"bido",AM_RIVAL,-60,22,0,AM_OPEN},{"zangya",AM_RIVAL,120,24,3,AM_WITH+10},
 {"kogu",AM_RIVAL,-120,24,3,AM_WITH+10},{"bojack",AM_BY,2,10,9,AM_SHOT}}},
{"Cacería del Escuadrón Acorazado","Armored Squadron Hunt",3,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"neiz",AM_RIVAL,45,24,0,AM_OPEN},{"dore",AM_RIVAL,-45,24,0,AM_WITH},{"salza",AM_RIVAL,-110,24,3,AM_WITH+10},
 {"cooler",AM_BY,0,10,9,AM_SHOT},{0,0,0,0,0,0}}},
{"Cataclismo de las Siete Estrellas","Seven-Star Cataclysm",3,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"haze/eis/oceanus",AM_RIVAL,60,24,0,AM_OPEN},{"haze/eis/oceanus/naturon",AM_RIVAL,-60,24,0,AM_OPEN},
 {"neo/nuova/rage/naturon",AM_RIVAL,120,24,4,AM_WITH+10},{"neo/nuova/rage/naturon",AM_RIVAL,-120,24,4,AM_WITH+10},
 {"omega/syn",AM_BY,0,10,9,AM_SHOT}}},
{"Voluntad del Universo 7","Will of Universe 7",4,1,PF_LAST|PF_KI,PF_LAST,{
 {"freezer/17/18/roshi",AM_BY,1,18,0,AM_OPEN},{AM_U7 "/freezer/17/18/roshi",AM_BY,1,-18,0,AM_OPEN},{AM_U7,AM_BY,0,9,0,AM_WITH},
 {AM_U7,AM_BY,0,-9,0,AM_WITH},{AM_U7,AM_BY,-3,9,8,AM_SHOT}}},
{"Ofensiva de los Guerreros Z","Z-Fighters All-Out Assault",4,2,PF_KI|PF_HEAL,PF_KI,{
 {AM_Z,AM_RIVAL,60,24,0,AM_OPEN},{AM_Z,AM_RIVAL,-60,24,0,AM_OPEN},{AM_ZS,AM_RIVAL,110,24,5,AM_WITH+10},
 {AM_ZS,AM_RIVAL,-110,24,5,AM_WITH+10},{AM_ZS,AM_BY,1,10,0,AM_SHOT}}},
{"Exterminio Imperial","Imperial Planet Purge",3,1,PF_STOCK|PF_BURN,PF_STOCK,{
 {"freezer",AM_BY,0,10,9,AM_SHOT},{AM_ARMY,AM_RIVAL,55,24,5,AM_OPEN},{AM_ARMY,AM_RIVAL,-55,24,5,AM_OPEN},
 {AM_ARMY,AM_RIVAL,100,24,5,AM_WITH+5},{AM_ARMY,AM_RIVAL,-100,24,5,AM_WITH+5}}},
/* -- trios -- */
#define NO {0,0,0,0,0,0}
{"Kamehameha Familiar","Family Kamehameha",3,3,PF_LAST|PF_HEAL,0,{
 {"goku -ni -nino",AM_BY,0,8,0,AM_WITH},{"gohan",AM_BY,0,-8,0,AM_WITH},{"goten",AM_BY,0,-8,0,AM_WITH},NO,NO}},
{"Último Asalto del Universo 7","Universe 7 Final Stand",3,3,PF_LAST|PF_DRAIN,0,{
 {"17",AM_RIVAL,-70,26,8,AM_OPEN},{"goku",AM_BY,0,8,0,AM_WITH},{"freezer",AM_RIVAL,120,24,3,AM_SHOT},NO,NO}},
{"Los Tres Grandes Super Saiyajin","The Three Super Saiyans",3,3,PF_FORCE|PF_BURN,0,{
 {AM_FUTURE,AM_RIVAL,50,24,0,AM_OPEN},{"vegeta",AM_BY,0,-9,9,AM_WITH},{"goku -ni -nino",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Gran Viaje Galáctico","Grand Tour Trio",3,3,PF_KI|PF_HEAL,0,{
 {"pan",AM_RIVAL,50,22,0,AM_OPEN},{"trunks gt",AM_RIVAL,-60,24,3,AM_WITH},{"goku gt",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Supervivientes de Namek","Namek Survivors",3,3,PF_DRAIN|PF_LAST,0,{
 {"krilin",AM_RIVAL,80,22,0,AM_OPEN},{"gohan ni/gohan nino",AM_BY,0,8,0,AM_WITH},{"vegeta",AM_BY,0,-9,9,AM_SHOT},NO,NO}},
{"Defensores de la Tierra","Earth's Defenders",3,3,PF_KI|PF_STOCK,0,{
 {"yamcha",AM_RIVAL,60,22,0,AM_OPEN},{"krilin",AM_RIVAL,-60,24,0,AM_WITH},{"tenshinhan",AM_BY,2,8,10,AM_SHOT},NO,NO}},
{"Frente de la Justicia","Pride Troopers Vanguard",3,3,PF_FORCE|PF_DRAIN,0,{
 {"dyspo",AM_RIVAL,170,20,0,AM_OPEN},{"toppo",AM_BY,2,10,0,AM_WITH},{"jiren",AM_BY,2,-10,0,AM_SHOT},NO,NO}},
{"Triángulo del Peligro","Triangle of Danger",3,3,PF_BURN|PF_LIFE,0,{
 {"bergamo",AM_RIVAL,120,26,0,AM_WITH},{"basil",AM_RIVAL,-120,26,0,AM_WITH},{"lavender",AM_RIVAL,-120,26,0,AM_WITH},NO,NO}},
{"Protocolo: Eliminar a Goku","Protocol: Terminate Goku",3,3,PF_BURN|PF_FORCE,0,{
 {"15",AM_RIVAL,-70,24,0,AM_OPEN},{"14",AM_RIVAL,60,22,0,AM_WITH},{"13",AM_BY,0,9,6,AM_SHOT},NO,NO}},
{"Sentencia del Clan Frío","Cold Dynasty Sentence",3,3,PF_FORCE|PF_DRAIN,0,{
 {"cold",AM_BY,2,-10,0,AM_OPEN},{"cooler",AM_RIVAL,70,24,8,AM_WITH},{"freezer",AM_RIVAL,-70,24,8,AM_SHOT},NO,NO}},
/* -- pairs -- */
{"Kamehameha Padre e Hijo","Father-Son Kamehameha",2,2,PF_FORCE|PF_LAST,0,{
 {"goku -ni -nino",AM_BY,-1,5,0,AM_WITH},{"gohan -futuro",AM_BY,-1,-5,0,AM_WITH},NO,NO,NO}},
{"Destello Final Kamehameha","Final Flash Kamehameha",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku -ni -nino",AM_BY,0,12,0,AM_WITH},{"vegeta",AM_BY,0,-12,0,AM_WITH},NO,NO,NO}},
{"Sacrificio de Rivales","Rivals' Sacrifice",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,165,18,0,AM_OPEN},{"piccolo -orange -daimaoh -demonio",AM_BY,-2,-8,0,AM_SHOT},NO,NO,NO}},
{"Herencia del Futuro","Legacy of the Future",2,2,PF_FORCE|PF_KI,0,{
 {"gohan futuro",AM_BY,0,8,0,AM_WITH},{AM_FUTURE,AM_RIVAL,75,24,8,AM_SHOT},NO,NO,NO}},
{"Danza de la Destrucción","Accel Dance",2,2,PF_KI|PF_STOCK,0,{
 {"17",AM_RIVAL,100,20,8,AM_WITH},{"18",AM_RIVAL,-100,20,8,AM_WITH},NO,NO,NO}},
{"Doble Travesura Saiyajin","Double Saiyan Mischief",2,2,PF_KI|PF_STOCK,0,{
 {"goten",AM_RIVAL,75,22,0,AM_WITH},{"trunks ni/trunks nino/trunks 16/trunks gt",AM_RIVAL,-75,22,0,AM_WITH},NO,NO,NO}},
{"Supernova del Clan Frío","Cold Clan Supernova",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,60,26,12,AM_WITH},{"cooler",AM_RIVAL,-60,26,12,AM_WITH},NO,NO,NO}},
{"Galick Ho Padre e Hijo","Father-Son Galick Gun",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_BY,0,7,0,AM_WITH},{AM_FUTURE,AM_BY,0,-7,0,AM_WITH},NO,NO,NO}},
{"Makankosappo de Maestro y Alumno","Master and Pupil Special Beam Cannon",2,2,PF_FORCE|PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,100,22,3,AM_OPEN},{"gohan bestia",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Juicio del Plan Cero Humanos","Zero Mortals Judgment",2,2,PF_FORCE|PF_BURN,0,{
 {"zamas",AM_RIVAL,170,18,0,AM_OPEN},{"goku black",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Cañón de Hermanas del Universo 6","Universe 6 Sisters' Cannon",2,2,PF_FORCE|PF_LAST,0,{
 {"caulifla",AM_BY,0,10,0,AM_WITH},{"kale",AM_BY,0,-10,0,AM_WITH},NO,NO,NO}},
{"Justicia en Estéreo","Stereo Justice",2,2,PF_KI|PF_HEAL,0,{
 {"gamma 1",AM_RIVAL,90,20,0,AM_WITH},{"gamma 2",AM_RIVAL,-90,20,10,AM_WITH},NO,NO,NO}},
#undef NO
};
#define AS_MOVES ((int)(sizeof(kAsMoves)/sizeof(kAsMoves[0])))
#define AM_WHO 8 /* the caster and up to seven helpers are looked at */
static int as_move_size(const ComboMove*m){int n=0;while(n<AM_SLOTS&&m->s[n].key)n++;return n;}
static int as_alt(const char*n,const char*k,unsigned others){char one[64];int i;
 while(*k){for(i=0;*k&&*k!='/';k++)if(i<63)one[i++]=*k;
  one[i]=0;if(*k)k++;
  if(as_is2(n,one,others))return 1;}
 return 0;}
/* Which slots of each move this name can take. */
static void as_move_mask(const char*name,unsigned char*out){int m,s;const unsigned o=as_others(name);
 for(m=0;m<AS_MOVES;m++)for(out[m]=0,s=0;s<AM_SLOTS&&kAsMoves[m].s[s].key;s++)if(as_alt(name,kAsMoves[m].s[s].key,o))out[m]|=(unsigned char)(1<<s);}
static void as_move_try(const unsigned char*const*w,int n,int m,int i,int used,int cnt,signed char*now,signed char*best,int*bestN,int must){int s,k;
 if(cnt+n-i<=*bestN||*bestN==AM_SLOTS)return;
 if(i==n){if((used&must)==must){*bestN=cnt;for(k=0;k<n;k++)best[k]=now[k];}return;}
 for(s=0;s<AM_SLOTS;s++)if((w[i][m]&(1<<s))&&!(used&(1<<s))){now[i]=(signed char)s;as_move_try(w,n,m,i+1,used|1<<s,cnt+1,now,best,bestN,must);}
 if(i){now[i]=-1;as_move_try(w,n,m,i+1,used,cnt,now,best,bestN,must);}}
/* The best move for these (w[0]: the caster, who has to be in it), who takes which slot (-1: he is in none) and how
   many are in. A complete squad, then a trio, then a squad with somebody missing, then a pair. -1: none. */
static int as_move_pick(const unsigned char*const*w,int n,signed char*slot,int*count){int m,k,top=0,pick=-1;signed char now[AM_WHO],best[AM_WHO];
 *count=0;if(n>AM_WHO)n=AM_WHO;
 for(k=0;k<n;k++)slot[k]=-1;
 for(m=0;m<AS_MOVES;m++){const int size=as_move_size(&kAsMoves[m]);int c=0,rank;if(!w[0][m]||n<kAsMoves[m].min)continue;
  as_move_try(w,n,m,0,0,0,now,best,&c,(1<<kAsMoves[m].must)-1);if(c<kAsMoves[m].min)continue;
  rank=c==size?(size>3?400:size==3?300:100):200+c;if(rank<=top)continue;
  top=rank;pick=m;*count=c;for(k=0;k<n;k++)slot[k]=best[k];}
 return pick;}
#endif
