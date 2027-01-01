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
#define AM_AUTO 512 /* (in fx) round 201: made from the pairs, or anybody of a kind: behind the ones with a story of their own */
#define AM_Z "krilin/tenshinhan/yamcha/chaoz/piccolo"
#define AM_ZS "krilin/tenshinhan/yamcha/chaoz/piccolo/goku/gohan/vegeta"
#define AM_U7 "goku/vegeta/gohan/piccolo/krilin/tenshinhan"
#define AM_ARMY "soldado/zarbon/dodoria/tagoma/shisame"
#define AM_FUTURE "trunks -ni -nino -gt -16"
#define NO {0,0,0,0,0,0}
static const ComboMove kAsMoves[]={
/* -- squads; the narrow ones of a saga first (round 201) -- */
{"Ejército de la Revolución","Army of the Revolution",3,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"krilin kakumei/yamcha kakumei/tenshinhan kakumei",AM_RIVAL,47,23,0,AM_OPEN},{"goten kakumei/trunks kakumei/gotenks kakumei",AM_RIVAL,-47,23,0,AM_OPEN},{"piccolo kakumei/gohan kakumei",AM_RIVAL,102,24,5,AM_WITH+10},{"vegeta kakumei/cabba kakumei",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku kakumei/broly kakumei",AM_BY,2,10,0,AM_SHOT}}},
{"La Resistencia de New Hope","The New Hope Resistance",3,0,PF_LAST|PF_HEAL,PF_LAST,{
 {"krilin hope/tenshinhan hope",AM_BY,1,18,0,AM_OPEN},{"yamcha hope/chaoz hope",AM_BY,1,-18,0,AM_OPEN},{"piccolo hope/vegeta hope",AM_BY,0,10,0,AM_WITH},{"trunks hope/goten hope",AM_BY,0,-10,0,AM_WITH},{"gohan hope/goku hope",AM_BY,-3,8,9,AM_SHOT}}},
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
/* round 201 */
{"Ejército Majin","Majin Army",3,0,PF_BURN|PF_LIFE,PF_BURN,{
 {"pui",AM_RIVAL,162,22,0,AM_OPEN},{"yakon",AM_RIVAL,87,24,3,AM_WITH},{"dabura",AM_RIVAL,-87,24,3,AM_WITH},{"vegeta majin",AM_BY,1,12,0,AM_WITH+10},{"buu/babidi",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Imperio de los Demonios del Frío","Empire of the Cold Demons",3,1,PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"cold -ginyu",AM_RIVAL,62,23,0,AM_OPEN},{"frost",AM_RIVAL,-62,23,0,AM_OPEN},{"metal cooler/salza",AM_RIVAL,117,24,5,AM_WITH+10},{"cooler",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT}}},
{"Batallón Androide","Android Battalion",4,0,PF_BURN|PF_STOCK,PF_BURN,{
 {"19/androide 8/gero",AM_BY,1,18,0,AM_OPEN},{"16/androide 13/androide 14",AM_BY,1,-18,0,AM_OPEN},{"17/androide 15",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"cell/super 17/gamma",AM_BY,-3,8,9,AM_SHOT}}},
{"Familia Son y Cápsula","Son and Brief Families",4,0,PF_HEAL|PF_LAST,PF_HEAL,{
 {"pan/bra/videl",AM_RIVAL,157,22,0,AM_OPEN},{"goten",AM_RIVAL,82,24,3,AM_WITH},{"trunks -futuro",AM_RIVAL,-82,24,3,AM_WITH},{"vegeta/gohan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Saiyajins Unidos","Saiyans United",4,2,PF_FORCE|PF_LAST,PF_FORCE,{
 {"raditz/turles/nappa",AM_RIVAL,57,23,0,AM_OPEN},{"bardock/rey vegeta",AM_RIVAL,-57,23,0,AM_OPEN},{"gohan/goten/trunks/cabba/caulifla/kale",AM_RIVAL,112,24,5,AM_WITH+10},{"vegeta -rey",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku/broly",AM_BY,2,10,0,AM_SHOT}}},
{"Liga de los Villanos","League of Villains",4,2,PF_FORCE|PF_BURN,PF_BURN,{
 {"bojack/janemba/broly/turles/slug",AM_BY,1,18,0,AM_OPEN},{"buu/dabura",AM_BY,1,-18,0,AM_OPEN},{"baby/omega/zamas",AM_BY,0,10,0,AM_WITH},{"cell",AM_BY,0,-10,0,AM_WITH},{"freezer/cooler",AM_BY,-3,8,9,AM_SHOT}}},
{"Universo 6 al Ataque","Universe 6 All-Out Attack",3,0,PF_FORCE|PF_KI,PF_KI,{
 {"botamo/magetta/frost",AM_RIVAL,152,22,0,AM_OPEN},{"saonel/pirina",AM_RIVAL,77,24,3,AM_WITH},{"cabba",AM_RIVAL,-77,24,3,AM_WITH},{"caulifla/kale/kefla",AM_BY,1,12,0,AM_WITH+10},{"hit",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Tropas del Orgullo","Pride Troopers Assemble",4,0,PF_FORCE|PF_DRAIN,PF_DRAIN,{
 {"cocotte/zoire/kunshi/kettle",AM_RIVAL,52,23,0,AM_OPEN},{"kahseral/tupper/vewon",AM_RIVAL,-52,23,0,AM_OPEN},{"dyspo",AM_RIVAL,107,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-107,24,5,AM_WITH+10},{"jiren",AM_BY,2,10,0,AM_SHOT}}},
{"Brigada del Amor","Brigade of Love",3,0,PF_HEAL|PF_KI,PF_KI,{
 {"zarbuto/rabanra/zirloin/jimizu",AM_BY,1,18,0,AM_OPEN},{"vikal/harmira/prum",AM_BY,1,-18,0,AM_OPEN},{"kakunsa",AM_BY,0,10,0,AM_WITH},{"rozie",AM_BY,0,-10,0,AM_WITH},{"ribrianne/brianne",AM_BY,-3,8,9,AM_SHOT}}},
{"Asesinos del Universo 9","Assassins of Universe 9",4,0,PF_BURN|PF_DRAIN,PF_DRAIN,{
 {"hop/hyssop/oregano/chappil/comfey",AM_RIVAL,167,22,0,AM_OPEN},{"sorrel/hoh/roselle",AM_RIVAL,92,24,3,AM_WITH},{"basil",AM_RIVAL,-92,24,3,AM_WITH},{"lavender",AM_BY,1,12,0,AM_WITH+10},{"bergamo",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Ingenieros del Universo 3","Engineers of Universe 3",3,0,PF_BURN|PF_STOCK,PF_STOCK,{
 {"narirama/nigrissi/biarra",AM_RIVAL,47,23,0,AM_OPEN},{"katopesla/bollarator",AM_RIVAL,-47,23,0,AM_OPEN},{"maji/panca",AM_RIVAL,102,24,5,AM_WITH+10},{"koitsukai/paparoni",AM_RIVAL,-102,24,5,AM_WITH+10},{"anilaza/mosco",AM_BY,2,10,0,AM_SHOT}}},
{"Guerreros Invisibles del Universo 4","Invisible Warriors of Universe 4",3,0,PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"gamisaras",AM_BY,1,18,0,AM_OPEN},{"damom",AM_BY,1,-18,0,AM_OPEN},{"shantza/nink/majora",AM_BY,0,10,0,AM_WITH},{"caway/monna/dercori",AM_BY,0,-10,0,AM_WITH},{"ganos/quitela",AM_BY,-3,8,9,AM_SHOT}}},
{"Honor del Universo 10","Honour of Universe 10",3,0,PF_LAST|PF_FORCE,PF_FORCE,{
 {"lilibeu/napapa/jilcol",AM_RIVAL,162,22,0,AM_OPEN},{"murisam/rubalt/zircor",AM_RIVAL,87,24,3,AM_WITH},{"murichim/methiop/dium",AM_RIVAL,-87,24,3,AM_WITH},{"obuni",AM_BY,1,12,0,AM_WITH+10},{"rumsshi/kus",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Mesa de los Destructores","Table of Destroyers",4,0,PF_FORCE|PF_BURN,PF_FORCE,{
 {"iwan/helles/mosco/arak",AM_RIVAL,62,23,0,AM_OPEN},{"quitela/liquir/giin",AM_RIVAL,-62,23,0,AM_OPEN},{"sidra/rumsshi",AM_RIVAL,117,24,5,AM_WITH+10},{"champa/vermoud",AM_RIVAL,-117,24,5,AM_WITH+10},{"bills",AM_BY,2,10,0,AM_SHOT}}},
{"Corte de los Ángeles","Court of Angels",4,0,PF_KI|PF_HEAL,PF_KI,{
 {"awamo/sour/camparri",AM_BY,1,18,0,AM_OPEN},{"cognac/cucatail/korn/martinu",AM_BY,1,-18,0,AM_OPEN},{"mojito/kus/merus",AM_BY,0,10,0,AM_WITH},{"vados/marcarita",AM_BY,0,-10,0,AM_WITH},{"wiss/daishinkan",AM_BY,-3,8,9,AM_SHOT}}},
{"Consejo de los Kaio-shin","Council of the Supreme Kais",3,0,PF_HEAL|PF_KI,PF_HEAL,{
 {"kai",AM_RIVAL,157,22,0,AM_OPEN},{"shin norte/shin sur/norte",AM_RIVAL,82,24,3,AM_WITH},{"shin este/shin oeste",AM_RIVAL,-82,24,3,AM_WITH},{"supremo/kibitoshin/gowasu",AM_BY,1,12,0,AM_WITH+10},{"gran shin/grand kaioshin",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Fusiones Imposibles","Impossible Fusions",3,0,PF_FORCE|PF_BURN,PF_FORCE,{
 {"gokhan/vegehan/truhan/gokoro",AM_RIVAL,57,23,0,AM_OPEN},{"gohanks/gotenks",AM_RIVAL,-57,23,0,AM_OPEN},{"gogetto/majuubl",AM_RIVAL,112,24,5,AM_WITH+10},{"kefla/gogeta",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegetto -black",AM_BY,2,10,0,AM_SHOT}}},
{"Aullido de los Grandes Monos","Howl of the Great Apes",3,0,PF_FORCE|PF_BURN,PF_FORCE,{
 {"*mono raditz/*mono nappa/raditz ape",AM_BY,1,18,0,AM_OPEN},{"*mono bardock/*mono fasha/toma ape",AM_BY,1,-18,0,AM_OPEN},{"*mono turles/shorty ape/scarface ape",AM_BY,0,10,0,AM_WITH},{"*mono rey/*mono vegeta",AM_BY,0,-10,0,AM_WITH},{"*mono baby/ozaru",AM_BY,-3,8,9,AM_SHOT}}},
{"Ejército de Slug","Army of Slug",3,1,PF_BURN|PF_LIFE,PF_BURN,{
 {"slug -gigante",AM_RIVAL,152,22,0,AM_OPEN},{"angila",AM_RIVAL,77,24,3,AM_WITH},{"dorodabo",AM_RIVAL,-77,24,3,AM_WITH},{"esbirrosslug",AM_BY,1,12,0,AM_WITH+10},{"slug gigante",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Tropa del Árbol Sagrado","Crusher Corps of the Might Tree",3,1,PF_LIFE|PF_BURN,PF_LIFE,{
 {"turles",AM_RIVAL,52,23,0,AM_OPEN},{"amond",AM_RIVAL,-52,23,0,AM_OPEN},{"daiz",AM_RIVAL,107,24,5,AM_WITH+10},{"cacao/rasin",AM_RIVAL,-107,24,5,AM_WITH+10},{"rasin/lakasei",AM_BY,2,10,0,AM_SHOT}}},
{"Corte del Reino Demoníaco","Full Court of the Demon Realm",4,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"tamagami",AM_BY,1,18,0,AM_OPEN},{"kuu",AM_BY,1,-18,0,AM_OPEN},{"duu",AM_BY,0,10,0,AM_WITH},{"dabura/towa/mira",AM_BY,0,-10,0,AM_WITH},{"gomah",AM_BY,-3,8,9,AM_SHOT}}},
{"Patrulla del Tiempo Oscura","Dark Time Patrol",3,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"towa",AM_RIVAL,167,22,0,AM_OPEN},{"mira",AM_RIVAL,92,24,3,AM_WITH},{"fuu",AM_RIVAL,-92,24,3,AM_WITH},{"black/zamas",AM_BY,1,12,0,AM_WITH+10},{"hearts/cumber",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Evasión Galáctica","Galactic Breakout",4,0,PF_LIFE|PF_BURN,PF_LIFE,{
 {"shimorekka/yunba",AM_RIVAL,47,23,0,AM_OPEN},{"yuzun/zauyogi",AM_RIVAL,-47,23,0,AM_OPEN},{"miza/iwaza/kikaza",AM_RIVAL,102,24,5,AM_WITH+10},{"saganbo/seven",AM_RIVAL,-102,24,5,AM_WITH+10},{"moro",AM_BY,2,10,0,AM_SHOT}}},
{"Clásicos del Torneo","Tournament Classics",4,0,PF_KI|PF_HEAL,PF_KI,{
 {"roshi/nam/chaoz",AM_BY,1,18,0,AM_OPEN},{"yamcha",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"goku ni/goku nino/piccolo",AM_BY,-3,8,9,AM_SHOT}}},
{"Guerreros GT","Grand Tour Warriors",4,0,PF_LAST|PF_HEAL,PF_HEAL,{
 {"pan",AM_RIVAL,162,22,0,AM_OPEN},{"goten gt/gohan gt",AM_RIVAL,87,24,3,AM_WITH},{"trunks gt/uub",AM_RIVAL,-87,24,3,AM_WITH},{"vegeta gt",AM_BY,1,12,0,AM_WITH+10},{"goku gt",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Ejército Saibaiman","Saibaiman Army",3,0,PF_BURN|PF_STOCK,PF_STOCK,{
 {"saibaiman",AM_RIVAL,62,23,0,AM_OPEN},{"raditz",AM_RIVAL,-62,23,0,AM_OPEN},{"nappa",AM_RIVAL,117,24,5,AM_WITH+10},{"saibaiman",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta -gt -daima",AM_BY,2,10,0,AM_SHOT}}},
{"Escuadrón de las Guerreras","Warrior Women Squad",4,0,PF_KI|PF_HEAL,PF_KI,{
 {"videl/milk",AM_BY,1,18,0,AM_OPEN},{"pan/bra/arale",AM_BY,1,-18,0,AM_OPEN},{"gine/fasha/zangya/towa",AM_BY,0,10,0,AM_WITH},{"caulifla/kale/cheelai",AM_BY,0,-10,0,AM_WITH},{"18/kefla",AM_BY,-3,8,9,AM_SHOT}}},
{"Alianza Namekiana","Namekian Alliance",3,0,PF_HEAL|PF_FORCE,PF_HEAL,{
 {"kami",AM_RIVAL,157,22,0,AM_OPEN},{"nail",AM_RIVAL,82,24,3,AM_WITH},{"saonel",AM_RIVAL,-82,24,3,AM_WITH},{"pirina",AM_BY,1,12,0,AM_WITH+10},{"piccolo -demonio",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Aliados Inesperados","Unexpected Allies",4,2,PF_LAST|PF_FORCE,PF_LAST,{
 {"satan/yajirobe/jaco",AM_RIVAL,57,23,0,AM_OPEN},{"17/18/16",AM_RIVAL,-57,23,0,AM_OPEN},{"buu/hit/jiren/toppo",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku/vegeta",AM_BY,2,10,0,AM_SHOT}}},
{"La Batalla de los Dioses","Battle of Gods",4,0,PF_FORCE|PF_KI,PF_FORCE,{
 {"krilin/piccolo/18",AM_BY,1,18,0,AM_OPEN},{"gohan -futuro/gotenks",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"bills/wiss",AM_BY,-3,8,9,AM_SHOT}}},
{"Clan Saiyajin de Bardock","Bardock's Bloodline",4,0,PF_FORCE|PF_LAST,PF_LAST,{
 {"gine",AM_BY,1,18,0,AM_OPEN},{"raditz",AM_BY,1,-18,0,AM_OPEN},{"goten/gohan",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"bardock",AM_BY,-3,8,9,AM_SHOT}}},
{"Gran Familia Son","The Whole Son Clan",4,0,PF_HEAL|PF_LAST,PF_HEAL,{
 {"milk/videl",AM_RIVAL,157,22,0,AM_OPEN},{"pan",AM_RIVAL,82,24,3,AM_WITH},{"goten",AM_RIVAL,-82,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Familia Briefs Ampliada","Extended Briefs Family",4,0,PF_HEAL|PF_LAST,PF_FORCE,{
 {"bra",AM_RIVAL,57,23,0,AM_OPEN},{"tarble",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"rey vegeta",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT}}},
{"Supervivientes de Namek","Survivors of Namek",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"krilin",AM_RIVAL,152,22,0,AM_OPEN},{"gohan",AM_RIVAL,77,24,3,AM_WITH},{"nail/piccolo",AM_RIVAL,-77,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Ejército en Namek","Army on Namek",4,0,PF_BURN|PF_STOCK,PF_BURN,{
 {"cui/appule",AM_RIVAL,52,23,0,AM_OPEN},{"dodoria",AM_RIVAL,-52,23,0,AM_OPEN},{"zarbon",AM_RIVAL,107,24,5,AM_WITH+10},{"ginyu",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT}}},
{"Asalto a Namek","The Namek Assault",4,0,PF_DRAIN|PF_BURN,PF_BURN,{
 {"recoome",AM_BY,1,18,0,AM_OPEN},{"burter",AM_BY,1,-18,0,AM_OPEN},{"jeice",AM_BY,0,10,0,AM_WITH},{"ginyu",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT}}},
{"Contra los Androides","Against the Androids",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"tenshinhan/yamcha",AM_RIVAL,167,22,0,AM_OPEN},{"krilin",AM_RIVAL,92,24,3,AM_WITH},{"piccolo",AM_RIVAL,-92,24,3,AM_WITH},{AM_FUTURE,AM_BY,1,12,0,AM_WITH+10},{"vegeta/goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Juegos de Cell","The Cell Games Team",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"krilin",AM_RIVAL,47,23,0,AM_OPEN},{"16",AM_RIVAL,-47,23,0,AM_OPEN},{AM_FUTURE,AM_RIVAL,102,24,5,AM_WITH+10},{"goku/vegeta",AM_RIVAL,-102,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT}}},
{"Camada de Cell","Brood of Cell",3,0,PF_LIFE|PF_BURN,PF_LIFE,{
 {"jr",AM_BY,1,18,0,AM_OPEN},{"jr",AM_BY,1,-18,0,AM_OPEN},{"jr",AM_BY,0,10,0,AM_WITH},{"jr",AM_BY,0,-10,0,AM_WITH},{"cell",AM_BY,-3,8,9,AM_SHOT}}},
{"Dr. Gero y Compañía","Gero and Company",4,0,PF_BURN|PF_STOCK,PF_BURN,{
 {"19",AM_RIVAL,162,22,0,AM_OPEN},{"16",AM_RIVAL,87,24,3,AM_WITH},{"17",AM_RIVAL,-87,24,3,AM_WITH},{"18",AM_BY,1,12,0,AM_WITH+10},{"gero",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Todos los Cuerpos de Cell","Every Body of Cell",4,0,PF_LIFE|PF_FORCE,PF_LIFE,{
 {"17",AM_RIVAL,62,23,0,AM_OPEN},{"18",AM_RIVAL,-62,23,0,AM_OPEN},{"jr",AM_RIVAL,117,24,5,AM_WITH+10},{"gero",AM_RIVAL,-117,24,5,AM_WITH+10},{"cell",AM_BY,2,10,0,AM_SHOT}}},
{"Invasión Majin Completa","Full Majin Invasion",4,0,PF_BURN|PF_LIFE,PF_BURN,{
 {"pui",AM_BY,1,18,0,AM_OPEN},{"yakon",AM_BY,1,-18,0,AM_OPEN},{"babidi",AM_BY,0,10,0,AM_WITH},{"dabura",AM_BY,0,-10,0,AM_WITH},{"buu",AM_BY,-3,8,9,AM_SHOT}}},
{"Todos contra Buu","All Against Buu",4,0,PF_FORCE|PF_LAST,PF_HEAL,{
 {"satan",AM_RIVAL,157,22,0,AM_OPEN},{"piccolo",AM_RIVAL,82,24,3,AM_WITH},{"gotenks",AM_RIVAL,-82,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"goku/vegeta/vegetto",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Mil Caras de Majin","Thousand Faces of Majin",3,0,PF_LIFE|PF_BURN,PF_LIFE,{
 {"majin buu -super -kid -pura",AM_RIVAL,57,23,0,AM_OPEN},{"super buu",AM_RIVAL,-57,23,0,AM_OPEN},{"buu pura",AM_RIVAL,112,24,5,AM_WITH+10},{"buu gotenks/buu gohan",AM_RIVAL,-112,24,5,AM_WITH+10},{"kid buu",AM_BY,2,10,0,AM_SHOT}}},
{"Saga del Otro Mundo","Other World Saga",4,0,PF_KI|PF_FORCE,PF_FORCE,{
 {"king kai/norte/kai",AM_BY,1,18,0,AM_OPEN},{"paikuhan",AM_BY,1,-18,0,AM_OPEN},{"abo/gine",AM_BY,0,10,0,AM_WITH},{"cell/freezer",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT}}},
{"Aquelarre de Brujos","Coven of Sorcerers",3,0,PF_BURN|PF_DRAIN,PF_DRAIN,{
 {"babidi",AM_RIVAL,52,23,0,AM_OPEN},{"towa",AM_RIVAL,-52,23,0,AM_OPEN},{"garlic",AM_RIVAL,107,24,5,AM_WITH+10},{"janemba",AM_RIVAL,-107,24,5,AM_WITH+10},{"moro",AM_BY,2,10,0,AM_SHOT}}},
{"Dinastía de la Ciencia","Dynasty of Science",3,0,PF_BURN|PF_STOCK,PF_STOCK,{
 {"kochin",AM_BY,1,18,0,AM_OPEN},{"lychee",AM_BY,1,-18,0,AM_OPEN},{"rotta/magenta",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"wheelo",AM_BY,-3,8,9,AM_SHOT}}},
{"Señores del Cine","Lords of the Films",4,0,PF_FORCE|PF_BURN,PF_BURN,{
 {"slug",AM_RIVAL,167,22,0,AM_OPEN},{"turles",AM_RIVAL,92,24,3,AM_WITH},{"cooler",AM_RIVAL,-92,24,3,AM_WITH},{"bojack",AM_BY,1,12,0,AM_WITH+10},{"janemba/broly",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Escuadrón Cooler Completo","Cooler's Full Squadron",3,0,PF_BURN|PF_DRAIN,PF_DRAIN,{
 {"neiz",AM_RIVAL,47,23,0,AM_OPEN},{"dore",AM_RIVAL,-47,23,0,AM_OPEN},{"salza",AM_RIVAL,102,24,5,AM_WITH+10},{"metal cooler",AM_RIVAL,-102,24,5,AM_WITH+10},{"cooler",AM_BY,2,10,0,AM_SHOT}}},
{"Huérfanos de Vegeta","Orphans of Planet Vegeta",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"tarble",AM_BY,1,18,0,AM_OPEN},{"nappa",AM_BY,1,-18,0,AM_OPEN},{"raditz",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT}}},
{"Ejército Saiyajin","Saiyan Army",4,0,PF_FORCE|PF_BURN,PF_FORCE,{
 {"toma",AM_RIVAL,162,22,0,AM_OPEN},{"fasha",AM_RIVAL,87,24,3,AM_WITH},{"paragus",AM_RIVAL,-87,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"rey vegeta/bardock",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Vampa en Llamas","Vampa in Flames",4,0,PF_FORCE|PF_BURN,PF_BURN,{
 {"cheelai",AM_RIVAL,62,23,0,AM_OPEN},{"paragus",AM_RIVAL,-62,23,0,AM_OPEN},{"freezer",AM_RIVAL,117,24,5,AM_WITH+10},{"gogeta/goku",AM_RIVAL,-117,24,5,AM_WITH+10},{"broly super",AM_BY,2,10,0,AM_SHOT}}},
{"Batalla contra Broly","Battle Against Broly",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"piccolo",AM_BY,1,18,0,AM_OPEN},{"trunks",AM_BY,1,-18,0,AM_OPEN},{"gohan",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT}}},
{"Superhéroes Red Ribbon","Red Ribbon Super Heroes",4,0,PF_STOCK|PF_FORCE,PF_FORCE,{
 {"magenta",AM_RIVAL,157,22,0,AM_OPEN},{"gamma 1",AM_RIVAL,82,24,3,AM_WITH},{"gamma 2",AM_RIVAL,-82,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"piccolo/gohan",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Contra Cell Max","Against Cell Max",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"krilin/18",AM_RIVAL,57,23,0,AM_OPEN},{"gotenks",AM_RIVAL,-57,23,0,AM_OPEN},{"gamma 2",AM_RIVAL,112,24,5,AM_WITH+10},{"piccolo",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT}}},
{"Patrulla Roja Clásica","Classic Red Ribbon",3,0,PF_BURN|PF_STOCK,PF_BURN,{
 {"gero",AM_BY,1,18,0,AM_OPEN},{"19",AM_BY,1,-18,0,AM_OPEN},{"8",AM_BY,0,10,0,AM_WITH},{"general blue",AM_BY,0,-10,0,AM_WITH},{"tao",AM_BY,-3,8,9,AM_SHOT}}},
{"Recuerdos de la Infancia","Childhood Memories",4,0,PF_KI|PF_HEAL,PF_KI,{
 {"arale",AM_RIVAL,152,22,0,AM_OPEN},{"krilin",AM_RIVAL,77,24,3,AM_WITH},{"yamcha",AM_RIVAL,-77,24,3,AM_WITH},{"roshi",AM_BY,1,12,0,AM_WITH+10},{"goku ni/goku nino",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Hijos del Rey Demonio","The Demon King's Brood",3,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"tambourine",AM_RIVAL,52,23,0,AM_OPEN},{"drum",AM_RIVAL,-52,23,0,AM_OPEN},{"piccolo",AM_RIVAL,107,24,5,AM_WITH+10},{"garlic",AM_RIVAL,-107,24,5,AM_WITH+10},{"rey demonio piccolo",AM_BY,2,10,0,AM_SHOT}}},
{"Gran Aventura","The Grand Tour",4,0,PF_KI|PF_HEAL,PF_HEAL,{
 {"pan",AM_BY,1,18,0,AM_OPEN},{"trunks gt",AM_BY,1,-18,0,AM_OPEN},{"uub/majuub",AM_BY,0,10,0,AM_WITH},{"vegeta gt",AM_BY,0,-10,0,AM_WITH},{"goku gt",AM_BY,-3,8,9,AM_SHOT}}},
{"Imperio de Baby","Empire of Baby",3,0,PF_BURN|PF_LIFE,PF_LIFE,{
 {"sigma/luud",AM_RIVAL,47,23,0,AM_OPEN},{"rilld",AM_RIVAL,-47,23,0,AM_OPEN},{"lychee/hatchiyack",AM_RIVAL,102,24,5,AM_WITH+10},{"super 17",AM_RIVAL,-102,24,5,AM_WITH+10},{"baby",AM_BY,2,10,0,AM_SHOT}}},
{"Infierno de la Tierra GT","Gates of Hell",4,0,PF_FORCE|PF_BURN,PF_BURN,{
 {"19/gero",AM_BY,1,18,0,AM_OPEN},{"cell",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"17",AM_BY,0,-10,0,AM_WITH},{"super 17",AM_BY,-3,8,9,AM_SHOT}}},
{"Torneo del Poder: Universo 7","Tournament of Power: Universe 7",5,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"roshi",AM_RIVAL,162,22,0,AM_OPEN},{"krilin/tenshinhan",AM_RIVAL,87,24,3,AM_WITH},{"17/18",AM_RIVAL,-87,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"goku/gohan/vegeta",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Finalistas del Torneo","Tournament Finalists",4,0,PF_FORCE|PF_LAST,PF_FORCE,{
 {"17",AM_BY,1,18,0,AM_OPEN},{"freezer",AM_BY,1,-18,0,AM_OPEN},{"toppo",AM_BY,0,10,0,AM_WITH},{"goku/vegeta",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT}}},
{"Campeones de los Universos","Champions of the Universes",4,0,PF_FORCE|PF_KI,PF_FORCE,{
 {"obuni",AM_RIVAL,157,22,0,AM_OPEN},{"ribrianne/brianne/bergamo",AM_RIVAL,82,24,3,AM_WITH},{"hit/kefla",AM_RIVAL,-82,24,3,AM_WITH},{"goku",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Aullido del Universo 9","Howl of Universe 9",4,0,PF_BURN|PF_DRAIN,PF_DRAIN,{
 {"hop",AM_RIVAL,57,23,0,AM_OPEN},{"chappil/comfey/oregano",AM_RIVAL,-57,23,0,AM_OPEN},{"basil",AM_RIVAL,112,24,5,AM_WITH+10},{"lavender",AM_RIVAL,-112,24,5,AM_WITH+10},{"bergamo",AM_BY,2,10,0,AM_SHOT}}},
{"Escuadrón del Amor","Squadron of Love",4,0,PF_HEAL|PF_KI,PF_KI,{
 {"prum/harmira/jimizu",AM_BY,1,18,0,AM_OPEN},{"rozie",AM_BY,1,-18,0,AM_OPEN},{"kakunsa",AM_BY,0,10,0,AM_WITH},{"vikal",AM_BY,0,-10,0,AM_WITH},{"ribrianne/brianne",AM_BY,-3,8,9,AM_SHOT}}},
{"Jóvenes de Sadala","Youth of Sadala",4,0,PF_FORCE|PF_KI,PF_FORCE,{
 {"cabba",AM_RIVAL,152,22,0,AM_OPEN},{"caulifla",AM_RIVAL,77,24,3,AM_WITH},{"kale",AM_RIVAL,-77,24,3,AM_WITH},{"rey sadala",AM_BY,1,12,0,AM_WITH+10},{"kefla",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Reyes de los Universos","Divine Banquet",4,0,PF_KI|PF_FORCE,PF_FORCE,{
 {"champa",AM_RIVAL,52,23,0,AM_OPEN},{"vados",AM_RIVAL,-52,23,0,AM_OPEN},{"bills",AM_RIVAL,107,24,5,AM_WITH+10},{"wiss",AM_RIVAL,-107,24,5,AM_WITH+10},{"daishinkan/zeno",AM_BY,2,10,0,AM_SHOT}}},
{"Corte de Zeno","Court of Zeno",3,0,PF_FORCE|PF_KI,PF_FORCE,{
 {"guardaespaldas",AM_BY,1,18,0,AM_OPEN},{"daishinkan",AM_BY,1,-18,0,AM_OPEN},{"*angeles",AM_BY,0,10,0,AM_WITH},{"*destructores",AM_BY,0,-10,0,AM_WITH},{"zeno",AM_BY,-3,8,9,AM_SHOT}}},
{"Patrulla contra Moro","Patrol Against Moro",4,0,PF_STOCK|PF_KI,PF_FORCE,{
 {"jaco",AM_RIVAL,167,22,0,AM_OPEN},{"merus",AM_RIVAL,92,24,3,AM_WITH},{"majin buu -super -kid -pura",AM_RIVAL,-92,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Fugitivos de Moro","Moro's Fugitives",4,0,PF_LIFE|PF_BURN,PF_LIFE,{
 {"*presos",AM_BY,1,18,0,AM_OPEN},{"*presos",AM_BY,1,-18,0,AM_OPEN},{"*presos",AM_BY,0,10,0,AM_WITH},{"seven/saganbo",AM_BY,0,-10,0,AM_WITH},{"moro",AM_BY,-3,8,9,AM_SHOT}}},
{"Saga de Granolah","The Cerealian Saga",4,0,PF_DRAIN|PF_FORCE,PF_FORCE,{
 {"gas",AM_RIVAL,162,22,0,AM_OPEN},{"granolah",AM_RIVAL,87,24,3,AM_WITH},{"bardock",AM_RIVAL,-87,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Batalla de Dioses Oscuros","Dark Gods",4,0,PF_FORCE|PF_BURN,PF_BURN,{
 {"zamas -black",AM_RIVAL,62,23,0,AM_OPEN},{"vegeta black",AM_RIVAL,-62,23,0,AM_OPEN},{"goku black",AM_RIVAL,117,24,5,AM_WITH+10},{"hearts",AM_RIVAL,-117,24,5,AM_WITH+10},{"cumber",AM_BY,2,10,0,AM_SHOT}}},
{"Futuro en Llamas","Future in Flames",4,0,PF_FORCE|PF_LAST,PF_LAST,{
 {"future mai",AM_BY,1,18,0,AM_OPEN},{"gohan futuro",AM_BY,1,-18,0,AM_OPEN},{AM_FUTURE,AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku/vegetto",AM_BY,-3,8,9,AM_SHOT}}},
{"Expedición Daima","Daima Expedition",4,0,PF_KI|PF_FORCE,PF_KI,{
 {"supremo/piccolo",AM_RIVAL,157,22,0,AM_OPEN},{"glorio",AM_RIVAL,82,24,3,AM_WITH},{"tamagami",AM_RIVAL,-82,24,3,AM_WITH},{"vegeta daima",AM_BY,1,12,0,AM_WITH+10},{"goku daima",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Torneo de Tamagamis","Trial of the Tamagami",3,0,PF_DRAIN|PF_STOCK,PF_DRAIN,{
 {"tamagami",AM_RIVAL,57,23,0,AM_OPEN},{"tamagami",AM_RIVAL,-57,23,0,AM_OPEN},{"tamagami",AM_RIVAL,112,24,5,AM_WITH+10},{"glorio",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku daima",AM_BY,2,10,0,AM_SHOT}}},
{"Ejército Demoníaco","Demon Realm Army",4,0,PF_BURN|PF_DRAIN,PF_BURN,{
 {"*reinodemonio",AM_BY,1,18,0,AM_OPEN},{"*reinodemonio",AM_BY,1,-18,0,AM_OPEN},{"*reinodemonio",AM_BY,0,10,0,AM_WITH},{"*reinodemonio",AM_BY,0,-10,0,AM_WITH},{"gomah/dabura/garlic",AM_BY,-3,8,9,AM_SHOT}}},
{"Salto a la Revolución","Dawn of the Revolution",4,0,PF_FORCE|PF_KI,PF_FORCE,{
 {"cabba kakumei",AM_RIVAL,152,22,0,AM_OPEN},{"caulifla kakumei",AM_RIVAL,77,24,3,AM_WITH},{"kale kakumei",AM_RIVAL,-77,24,3,AM_WITH},{"broly kakumei",AM_BY,1,12,0,AM_WITH+10},{"kefla kakumei/goku kakumei",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Enemigos de la Revolución","Enemies of the Revolution",4,0,PF_FORCE|PF_BURN,PF_BURN,{
 {"salaga",AM_RIVAL,52,23,0,AM_OPEN},{"doola",AM_RIVAL,-52,23,0,AM_OPEN},{"dromel",AM_RIVAL,107,24,5,AM_WITH+10},{"amaron",AM_RIVAL,-107,24,5,AM_WITH+10},{"bills kakumei/freezer kakumei",AM_BY,2,10,0,AM_SHOT}}},
{"Escuela de Artes Marciales","School of Martial Arts",4,0,PF_KI|PF_HEAL,PF_KI,{
 {"*tortuga",AM_BY,1,18,0,AM_OPEN},{"*tortuga",AM_BY,1,-18,0,AM_OPEN},{"*grulla",AM_BY,0,10,0,AM_WITH},{"*grulla",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT}}},
/* (from the pairs: four who know each other) */
{"Hojas de justicia + Orgullo de las Tropas","Blades of Justice + Pride of the Troopers",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"kahseral",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"toppo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Puños del amor + Lluvia de corazones","Fists of Love + Rain of Hearts",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"17",AM_RIVAL,77,24,3,AM_WITH},{"rozie",AM_RIVAL,-77,24,3,AM_WITH},{"goku",AM_BY,1,12,0,AM_WITH+10},{"ribrianne",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El universo salvado + Lección suprema","The Universe Spared + Supreme Lesson",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"zeno",AM_RIVAL,107,24,5,AM_WITH+10},{"daishinkan",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Combate sin ojos + Zorro acorralado","Fight Without Eyes + Cornered Fox",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"majora",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"shosa",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Vieja lealtad + Duelo de hermanos","Old Loyalty + Duel of Brothers",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"abo",AM_RIVAL,92,24,3,AM_WITH},{"freezer",AM_RIVAL,-92,24,3,AM_WITH},{"kado",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusión contra fusión + Ataque de los mejores amigos","Fusion Against Fusion + Best Friends' Attack",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"abo",AM_RIVAL,-47,23,0,AM_OPEN},{"gotenks",AM_RIVAL,102,24,5,AM_WITH+10},{"goten",AM_RIVAL,-102,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Combate en casa de Baba + Kamehameha del maestro","Fight at Baba's Palace + Master's Kamehameha",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"abuelo gohan",AM_BY,1,-18,0,AM_OPEN},{"devilman",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Destrucción gemela + Camino de la destrucción","Twin Destruction + Path of Destruction",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"amaron",AM_RIVAL,87,24,3,AM_WITH},{"dromel",AM_RIVAL,-87,24,3,AM_WITH},{"bills",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Invasión congelada + El falso Super Saiyan","Frozen Invasion + The False Super Saiyan",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"angila",AM_RIVAL,-62,23,0,AM_OPEN},{"dorodabo",AM_RIVAL,117,24,5,AM_WITH+10},{"slug",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Brazos extensibles + El falso Super Saiyan","Stretching Arms + The False Super Saiyan",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"angila",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Patrulla de Namek + La verdad del planeta Vegeta","Namek Patrol + The Truth of Planet Vegeta",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"appule",AM_RIVAL,82,24,3,AM_WITH},{"cui",AM_RIVAL,-82,24,3,AM_WITH},{"dodoria",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Primera planta + Bajo el control de la M","First Floor + Under the M",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"babidi",AM_RIVAL,-57,23,0,AM_OPEN},{"pui",AM_RIVAL,112,24,5,AM_WITH+10},{"dabura",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Mutantes de M-2 + Viajero del tiempo","Mutants of M-2 + Time Traveller",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"baby",AM_BY,1,-18,0,AM_OPEN},{"rilld",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Sangre saiyan del Universo 3 + Destello Final Kamehameha","Saiyan Blood of Universe 3 + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_RIVAL,77,24,3,AM_WITH},{"hanasia",AM_RIVAL,-77,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Nueva serie de androides + Masenko del maestro","A New Line of Androids + Master's Masenko",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"beta",AM_RIVAL,-52,23,0,AM_OPEN},{"gamma",AM_RIVAL,107,24,5,AM_WITH+10},{"gohan",AM_RIVAL,-107,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Dioses gemelos + Asesino y guerrero","Twin Gods + Assassin and Warrior",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"bills",AM_BY,1,-18,0,AM_OPEN},{"champa",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ingeniería del Universo 3 + Piezas de Anilaza","Universe 3 Engineering + Anilaza's Parts",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bollarator",AM_RIVAL,92,24,3,AM_WITH},{"koitsukai",AM_RIVAL,-92,24,3,AM_WITH},{"panca",AM_BY,1,12,0,AM_WITH+10},{"paparoni",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Resistencia de goma + Rivales de siempre","Rubber Endurance + Lifelong Rivals",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"botamo",AM_RIVAL,-47,23,0,AM_OPEN},{"gohan",AM_RIVAL,102,24,5,AM_WITH+10},{"piccolo",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Sacrificio demoníaco + Destello Final Kamehameha","Demonic Sacrifice + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"doola",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La armadura Kebia + Destello Final Kamehameha","The Kebia Armour + Final Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"broly",AM_RIVAL,87,24,3,AM_WITH},{"pepino",AM_RIVAL,-87,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Dos eras legendarias + Destello Final Kamehameha","Two Legendary Eras + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-62,23,0,AM_OPEN},{"shallot",AM_RIVAL,117,24,5,AM_WITH+10},{"vegeta",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El final de todo mal + El poder de los Potara","The End of All Evil + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"gogetto",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El Ejército de la Cinta Roja + Superhéroes","The Red Ribbon Army + Super Heroes",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"carmine",AM_RIVAL,82,24,3,AM_WITH},{"magenta",AM_RIVAL,-82,24,3,AM_WITH},{"gamma",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Secuestro fallido + Superhéroes","A Failed Kidnapping + Super Heroes",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"carmine",AM_RIVAL,-57,23,0,AM_OPEN},{"pan",AM_RIVAL,112,24,5,AM_WITH+10},{"gamma",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Compañeros de la Grulla + Finalistas del Torneo","Crane School Classmates + Tournament Finalists",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"chaoz",AM_BY,1,-18,0,AM_OPEN},{"yurin",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ejército de Freezer + La verdad del planeta Vegeta","Frieza's Army + The Truth of Planet Vegeta",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cui",AM_RIVAL,77,24,3,AM_WITH},{"zarbon",AM_RIVAL,-77,24,3,AM_WITH},{"dodoria",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Emboscada en la montaña + La misma cara","Mountain Ambush + The Same Face",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"daiz",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"turles",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Trucos del Universo 4 + Kamehameha del maestro","Tricks of Universe 4 + Master's Kamehameha",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"dercori",AM_BY,1,-18,0,AM_OPEN},{"ganos",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Pacto demoníaco + Destello Final Kamehameha","Demonic Pact + Final Kamehameha",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"doola",AM_RIVAL,92,24,3,AM_WITH},{"salaga",AM_RIVAL,-92,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Defensa de la Tierra + El falso Super Saiyan","Defence of the Earth + The False Super Saiyan",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"dorodabo",AM_RIVAL,-47,23,0,AM_OPEN},{"gohan",AM_RIVAL,102,24,5,AM_WITH+10},{"slug",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El Rey Demonio Gomah + Chocolate y golpes","Demon King Gomah + Chocolate and Blows",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"duu",AM_BY,1,-18,0,AM_OPEN},{"gomah",AM_BY,0,10,0,AM_WITH},{"kuu",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Reto de los Tamagami + Chocolate y golpes","Tamagami Challenge + Chocolate and Blows",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"duu",AM_RIVAL,87,24,3,AM_WITH},{"tamagami",AM_RIVAL,-87,24,3,AM_WITH},{"kuu",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El escuadrón de Bardock + Amor saiyan","Bardock's Crew + Saiyan Love",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"fasha",AM_RIVAL,-62,23,0,AM_OPEN},{"toma",AM_RIVAL,117,24,5,AM_WITH+10},{"gine",AM_RIVAL,-117,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"Aspirantes al trono de Kami + Rivales de siempre","Rivals for Kami's Throne + Lifelong Rivals",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"garlic",AM_BY,1,-18,0,AM_OPEN},{"kami",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los demonios de Garlic + Masenko del maestro","Garlic's Demons + Master's Masenko",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"garlic",AM_RIVAL,82,24,3,AM_WITH},{"spice",AM_RIVAL,-82,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Capitanes rivales + Demasiado rápido","Rival Captains + Too Fast",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"ginyu",AM_RIVAL,-57,23,0,AM_OPEN},{"salza",AM_RIVAL,112,24,5,AM_WITH+10},{"jeice",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Doble agente + Los rivales de Goku","Double Agent + Goku's Rivals",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"glorio",AM_BY,1,-18,0,AM_OPEN},{"gomah",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Big Bang contra el dragón + Destello Final Kamehameha","Big Bang Against the Dragon + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_RIVAL,77,24,3,AM_WITH},{"shenron",AM_RIVAL,-77,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusiones que nadie vio + El poder de los Potara","Fusions Nobody Saw + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogetto",AM_RIVAL,-52,23,0,AM_OPEN},{"gokhan",AM_RIVAL,107,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"La Espada Z + Destello Final Kamehameha","The Z Sword + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"kibitoshin",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hijos de dos mundos + Ataque kamikaze de los fantasmas","Sons of Two Worlds + Super Ghost Kamikaze Attack",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,92,24,3,AM_WITH},{"truhan",AM_RIVAL,-92,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Combate del Multiverso + El poder de los Potara","Multiverse Match + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,-47,23,0,AM_OPEN},{"xxi",AM_RIVAL,102,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fusiones de otra era + El poder de los Potara","Fusions of Another Age + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gokhan",AM_BY,1,-18,0,AM_OPEN},{"gokoro",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Aliento helado + Telaraña del Universo 9","Frozen Breath + Web of Universe 9",4,4,AM_AUTO|PF_DRAIN,PF_DRAIN,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"hyssop",AM_RIVAL,-87,24,3,AM_WITH},{"oregano",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Espada de otra galaxia + Espada contra piratas","Sword From Another Galaxy + Sword Against Pirates",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"kogu",AM_RIVAL,117,24,5,AM_WITH+10},{"bojack",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Choque inesperado + Destello padre e hijo","Unexpected Clash + Father-Son Galick Gun",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"redict",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Lo que Namek no vio + Orgullo roto","What Namek Never Saw + Broken Pride",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"zarbon",AM_RIVAL,-82,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Venganza de los Tsufuru + Destello Final Kamehameha","Tuffle Revenge + Final Kamehameha",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"hatchiyack",AM_RIVAL,-57,23,0,AM_OPEN},{"lychee",AM_RIVAL,112,24,5,AM_WITH+10},{"vegeta",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El monstruo y su prisión + Melodía del héroe","The Monster and Its Prison + The Hero's Melody",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"hildegarn",AM_BY,1,-18,0,AM_OPEN},{"minotia",AM_BY,0,10,0,AM_WITH},{"tapion",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fieras del Universo 9 + Destello Final Kamehameha","Wild Ones of Universe 9 + Final Kamehameha",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"hop",AM_RIVAL,77,24,3,AM_WITH},{"sorrel",AM_RIVAL,-77,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La vergüenza de los Kaio + Viajero del tiempo","The Shame of the Kais + Time Traveller",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"kaiosama",AM_BY,1,-18,0,AM_OPEN},{"zamas",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Últimos del Universo 6 + Contra los namek del Universo 6","Last of Universe 6 + Against Universe 6's Namekians",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"kefla",AM_RIVAL,92,24,3,AM_WITH},{"pirina",AM_RIVAL,-92,24,3,AM_WITH},{"saonel",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Raíz de las artes marciales + Kamehameha del maestro","Root of the Martial Arts + Master's Kamehameha",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"krilin",AM_RIVAL,-47,23,0,AM_OPEN},{"mutaito",AM_RIVAL,102,24,5,AM_WITH+10},{"roshi",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Ataque al castillo + Masenko del maestro","Attack on the Castle + Master's Masenko",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"krilin",AM_BY,1,-18,0,AM_OPEN},{"spice",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Belleza peligrosa + Entrenamiento de media saiyans","Dangerous Beauty + Half-Saiyan Training",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"krilin",AM_RIVAL,87,24,3,AM_WITH},{"zangya",AM_RIVAL,-87,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Arresto galáctico + Energía devorada","Galactic Arrest + Devoured Energy",4,4,AM_AUTO|PF_BURN|PF_LIFE,PF_BURN,{
 {"merus",AM_RIVAL,-62,23,0,AM_OPEN},{"seven",AM_RIVAL,117,24,5,AM_WITH+10},{"moro",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Mensajeros sin poder + El verdadero campeón","Powerless Messengers + The True Champion",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"monaka",AM_BY,1,-18,0,AM_OPEN},{"penne",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Vida de campeones + El verdadero campeón","Champions' Life + The True Champion",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"muesli",AM_RIVAL,82,24,3,AM_WITH},{"penne",AM_RIVAL,-82,24,3,AM_WITH},{"satan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Escuelas del pasado + Kamehameha del maestro","Schools of the Past + Master's Kamehameha",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"mutaito",AM_RIVAL,-57,23,0,AM_OPEN},{"tao",AM_RIVAL,112,24,5,AM_WITH+10},{"roshi",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Lágrimas del abuelo + Destello Final Kamehameha","Grandpa's Tears + Final Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"shenron",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La fuerza Sigma + Viajero del tiempo","The Sigma Force + Time Traveller",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"pan",AM_RIVAL,77,24,3,AM_WITH},{"sigma",AM_RIVAL,-77,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Conspiración saiyan + Destello Final Kamehameha","Saiyan Conspiracy + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"pepino",AM_RIVAL,-52,23,0,AM_OPEN},{"salaga",AM_RIVAL,107,24,5,AM_WITH+10},{"vegeta",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Namek de dos universos + Contra los namek del Universo 6","Namek of Two Universes + Against Universe 6's Namekians",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"pirina",AM_BY,0,10,0,AM_WITH},{"saonel",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Belleza masculina + Amor en equipo","Manly Beauty + Love as a Team",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"rabanra",AM_RIVAL,92,24,3,AM_WITH},{"zarbuto",AM_RIVAL,-92,24,3,AM_WITH},{"zirloin",AM_BY,1,12,0,AM_WITH+10},{"ribrianne",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Metal de M-2 + Viajero del tiempo","Metal of M-2 + Time Traveller",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"rilld",AM_RIVAL,-47,23,0,AM_OPEN},{"sigma",AM_RIVAL,102,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiempo corrompido + La misma cara","Corrupted Time + The Same Face",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"slug",AM_RIVAL,-62,23,0,AM_OPEN},{"towa",AM_RIVAL,117,24,5,AM_WITH+10},{"turles",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Borrado del futuro + Batalla de dioses","Erasure of the Future + Battle of Gods",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"zamas",AM_BY,1,-18,0,AM_OPEN},{"zeno",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Salto al núcleo + Universo 7 a la fuerza","Leap at the Core + Universe 7 by Force",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"17",AM_RIVAL,82,24,3,AM_WITH},{"anilaza",AM_RIVAL,-82,24,3,AM_WITH},{"18",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El superdeseo + Rivales del Torneo","The Super Wish + Tournament Rivals",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"17",AM_RIVAL,-57,23,0,AM_OPEN},{"daishinkan",AM_RIVAL,112,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Justicia para el futuro + El terror del futuro","Justice for the Future + Terror of the Future",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"gohanks",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tres habilidades robadas + Masenko del maestro","Three Stolen Skills + Master's Masenko",4,4,AM_AUTO|PF_LIFE|PF_BURN,PF_LIFE,{
 {"17",AM_RIVAL,77,24,3,AM_WITH},{"seven",AM_RIVAL,-77,24,3,AM_WITH},{"piccolo",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Sacrificio de una hermana + Alianza del Torneo del Poder","A Sister's Sacrifice + Tournament of Power Alliance",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"18",AM_RIVAL,-52,23,0,AM_OPEN},{"anilaza",AM_RIVAL,107,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Justicia para el futuro + Compañeros del Universo 7","Justice for the Future + Universe 7 Teammates",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"gohanks",AM_BY,0,10,0,AM_WITH},{"17",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Drenaje de energía + Vieja rivalidad por Bulma","Energy Drain + Old Rivalry Over Bulma",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"19",AM_RIVAL,92,24,3,AM_WITH},{"gero",AM_RIVAL,-92,24,3,AM_WITH},{"yamcha",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El virus del corazón + El golpe del androide","The Heart Virus + The Android's Blow",4,4,AM_AUTO|PF_DRAIN|PF_LIFE,PF_DRAIN,{
 {"19",AM_RIVAL,-47,23,0,AM_OPEN},{"goku",AM_RIVAL,102,24,5,AM_WITH+10},{"gero",AM_RIVAL,-102,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"Big Bang al androide + Años espiando","Big Bang at the Android + Years of Spying",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"19",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Drenado en la ciudad + Destello Final Kamehameha","Drained in the City + Final Kamehameha",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"19",AM_RIVAL,87,24,3,AM_WITH},{"yamcha",AM_RIVAL,-87,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los gemelos de Freezer + Ataque de los mejores amigos","Frieza's Twins + Best Friends' Attack",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"abo",AM_RIVAL,-62,23,0,AM_OPEN},{"kado",AM_RIVAL,117,24,5,AM_WITH+10},{"goten",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"El nombre que perdura + El abanico de fuego","The Name That Lives On + The Banshō Fan",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"abuelo gohan",AM_BY,1,-18,0,AM_OPEN},{"gohan",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"roshi",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Suegros ausentes + Kamehameha del maestro","Absent In-Laws + Master's Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"abuelo gohan",AM_RIVAL,82,24,3,AM_WITH},{"milk",AM_RIVAL,-82,24,3,AM_WITH},{"roshi",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los piratas de Turles + Kaioken contra cinco","Turles' Pirates + Kaioken Against Five",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"amond",AM_BY,1,-18,0,AM_OPEN},{"daiz",AM_BY,0,10,0,AM_WITH},{"cacao",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fruto compartido + Kaioken contra cinco","Shared Fruit + Kaioken Against Five",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"amond",AM_RIVAL,77,24,3,AM_WITH},{"turles",AM_RIVAL,-77,24,3,AM_WITH},{"cacao",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Portales de energía + Últimos del Universo 7","Energy Portals + Last of Universe 7",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"anilaza",AM_RIVAL,-52,23,0,AM_OPEN},{"freezer",AM_RIVAL,107,24,5,AM_WITH+10},{"17",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Todo el Universo 7 a una + Ráfaga de energía infinita","All of Universe 7 as One + Infinite Energy Barrage",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"anilaza",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El escuadrón de Bardock + Emboscada en Meat","Bardock's Crew + Ambush on Meat",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"bardock",AM_RIVAL,92,24,3,AM_WITH},{"pumbukin",AM_RIVAL,-92,24,3,AM_WITH},{"tottepo",AM_BY,1,12,0,AM_WITH+10},{"dodoria",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Atrapado por los hilos + Piratas galácticos","Caught in the Threads + Galactic Pirates",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"bido",AM_RIVAL,-47,23,0,AM_OPEN},{"gohan",AM_RIVAL,102,24,5,AM_WITH+10},{"bujin",AM_RIVAL,-102,24,5,AM_WITH+10},{"bojack",AM_BY,2,10,0,AM_SHOT},NO}},
{"Prueba para una fusión + Padre y maestro en uno","A Trial for a Fusion + Father and Teacher in One",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"bills",AM_RIVAL,87,24,3,AM_WITH},{"gokhan",AM_RIVAL,-87,24,3,AM_WITH},{"vegetto",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El más fuerte del universo + El orgullo y la mentira","The Strongest in the Universe + Pride and the Lie",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bills",AM_RIVAL,-62,23,0,AM_OPEN},{"monaka",AM_RIVAL,117,24,5,AM_WITH+10},{"satan",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Borrado universal + Lección suprema","Universal Erasure + Supreme Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"bills",AM_BY,1,-18,0,AM_OPEN},{"zeno",AM_BY,0,10,0,AM_WITH},{"daishinkan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerza salvaje + Lección a una berserker","Wild Strength + Lesson for a Berserker",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,82,24,3,AM_WITH},{"caulifla",AM_RIVAL,-82,24,3,AM_WITH},{"kale",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los exiliados de Vampa + Orgullo roto","Exiles of Vampa + Broken Pride",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"broly",AM_RIVAL,-57,23,0,AM_OPEN},{"cheelai",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Furia legendaria + Lección de Super Saiyan","Legendary Fury + Super Saiyan Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"kale",AM_BY,0,10,0,AM_WITH},{"caulifla",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ira heredada + Orgullo roto","Inherited Wrath + Broken Pride",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,77,24,3,AM_WITH},{"paragus",AM_RIVAL,-77,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Atrapado por los hilos + Hilos de energía","Caught in the Threads + Psycho Threads",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"bujin",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"bido",AM_RIVAL,-107,24,5,AM_WITH+10},{"zangya",AM_BY,2,10,0,AM_SHOT},NO}},
{"El enemigo de toda la vida + Impedir el despertar","A Lifelong Enemy + Stop the Awakening",4,4,AM_AUTO|PF_KI|PF_LAST,PF_KI,{
 {"buu",AM_RIVAL,92,24,3,AM_WITH},{"kaiosama",AM_RIVAL,-92,24,3,AM_WITH},{"babidi",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El sello del Gran Kaio + Duelo de segunda forma","Seal of the Grand Kai + Second Form Duel",4,4,AM_AUTO|PF_LIFE|PF_BURN,PF_LIFE,{
 {"buu",AM_RIVAL,-47,23,0,AM_OPEN},{"moro",AM_RIVAL,102,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-102,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Vapor y orgullo + Equipo de Champa","Steam and Pride + Champa's Team",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"cabba",AM_BY,1,-18,0,AM_OPEN},{"magetta",AM_BY,0,10,0,AM_WITH},{"frost",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los piratas de Turles + La misma cara","Turles' Pirates + The Same Face",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cacao",AM_RIVAL,87,24,3,AM_WITH},{"daiz",AM_RIVAL,-87,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Hermanas en una + Lección a una berserker","Sisters in One + Lesson for a Berserker",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"caulifla",AM_RIVAL,-62,23,0,AM_OPEN},{"kefla",AM_RIVAL,117,24,5,AM_WITH+10},{"kale",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Lección de Vados + Campeones del Universo 6","Vados' Lesson + Universe 6 Champions",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"caulifla",AM_BY,1,-18,0,AM_OPEN},{"vados",AM_BY,0,10,0,AM_WITH},{"cabba",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Trampa de Champa + Campeones del Universo 6","Champa's Trick + Universe 6 Champions",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"champa",AM_RIVAL,82,24,3,AM_WITH},{"frost",AM_RIVAL,-82,24,3,AM_WITH},{"cabba",AM_BY,1,12,0,AM_WITH+10},{"hit",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Destrucción del Universo 6 + Campeones del Universo 6","Universe 6 Destruction + Universe 6 Champions",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"champa",AM_RIVAL,-57,23,0,AM_OPEN},{"vados",AM_RIVAL,112,24,5,AM_WITH+10},{"cabba",AM_RIVAL,-112,24,5,AM_WITH+10},{"hit",AM_BY,2,10,0,AM_SHOT},NO}},
{"El rastreador robado + Saiyans sin límite","The Stolen Scouter + Limitless Saiyans",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"cheelai",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Visita a Vampa + Sangre de élite","A Visit to Vampa + Elite Blood",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"cheelai",AM_RIVAL,77,24,3,AM_WITH},{"goku",AM_RIVAL,-77,24,3,AM_WITH},{"broly",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Visita a Vampa + Alianza del Torneo del Poder","A Visit to Vampa + Tournament of Power Alliance",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cheelai",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El Planeta Prisión + Prisión planetaria","The Prison Planet + Prison Planet",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cumber",AM_RIVAL,92,24,3,AM_WITH},{"fuu",AM_RIVAL,-92,24,3,AM_WITH},{"hearts",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El Núcleo del Mal + Experimento saiyan","The Core Area + Saiyan Experiment",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cumber",AM_RIVAL,-47,23,0,AM_OPEN},{"hearts",AM_RIVAL,102,24,5,AM_WITH+10},{"fuu",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Trono del Mundo Demonio + Los rivales de Goku","Throne of the Demon Realm + Goku's Rivals",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"dabura",AM_BY,1,-18,0,AM_OPEN},{"gomah",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanos del mundo demonio + Juego dimensional","Demon Realm Siblings + Dimensional Game",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dabura",AM_RIVAL,87,24,3,AM_WITH},{"towa",AM_RIVAL,-87,24,3,AM_WITH},{"janemba",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El padre estricto + Más fuerte que un dios","A Strict Father + Stronger Than a God",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"daishinkan",AM_RIVAL,-62,23,0,AM_OPEN},{"wiss",AM_RIVAL,117,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-117,24,5,AM_WITH+10},{"bills",AM_BY,2,10,0,AM_SHOT},NO}},
{"El torneo de Baba + Lección de la Tortuga","Baba's Tournament + Turtle Lesson",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"devilman",AM_BY,1,-18,0,AM_OPEN},{"nam",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"roshi",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Emboscada en Meat + El escuadrón de Bardock","Ambush on Meat + Bardock's Crew",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"dodoria",AM_RIVAL,82,24,3,AM_WITH},{"pumbukin",AM_RIVAL,-82,24,3,AM_WITH},{"toma",AM_BY,1,12,0,AM_WITH+10},{"tottepo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Escoltas de Freezer + Orgullo roto","Frieza's Escorts + Broken Pride",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dodoria",AM_RIVAL,-57,23,0,AM_OPEN},{"zarbon",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Un solo golpe + El Escuadrón Acorazado","A Single Blow + The Armoured Squadron",4,4,AM_AUTO|PF_FORCE|PF_STOCK,PF_FORCE,{
 {"dore",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"salza",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El Escuadrón Acorazado + Makankosappo al escuadrón","The Armoured Squadron + Beam Cannon at the Squad",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"dore",AM_RIVAL,77,24,3,AM_WITH},{"neiz",AM_RIVAL,-77,24,3,AM_WITH},{"cooler",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Compañeras de escuadrón + Príncipe y soldado","Squad Sisters + Prince and Soldier",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"fasha",AM_RIVAL,-52,23,0,AM_OPEN},{"gine",AM_RIVAL,107,24,5,AM_WITH+10},{"bardock",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Conquista planetaria + Saiyans de clase baja","Planetary Conquest + Low-Class Saiyans",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"fasha",AM_BY,1,-18,0,AM_OPEN},{"nappa",AM_BY,0,10,0,AM_WITH},{"bardock",AM_BY,0,-10,0,AM_WITH},{"turles",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Saiyans sin piedad + Élite saiyan","Merciless Saiyans + Saiyan Elite",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"fasha",AM_RIVAL,92,24,3,AM_WITH},{"turles",AM_RIVAL,-92,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Trato con el emperador + Saiyans sin límite","A Deal With the Emperor + Limitless Saiyans",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,-47,23,0,AM_OPEN},{"paragus",AM_RIVAL,102,24,5,AM_WITH+10},{"broly",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El planeta Meat + Padre e hijo de clase baja","Planet Meat + Low-Class Father and Son",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"toma",AM_BY,0,10,0,AM_WITH},{"raditz",AM_BY,0,-10,0,AM_WITH},{"bardock",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Prisión planetaria + Viajero del tiempo","Prison Planet + Time Traveller",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"fuu",AM_RIVAL,87,24,3,AM_WITH},{"hearts",AM_RIVAL,-87,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Experimento oscuro + Patrulla del tiempo","Dark Experiment + Time Patrol",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"fuu",AM_RIVAL,-62,23,0,AM_OPEN},{"mira",AM_RIVAL,117,24,5,AM_WITH+10},{"towa",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Experimento oscuro + El guerrero más fuerte de la historia","Dark Experiment + Strongest Warrior in History",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"fuu",AM_BY,1,-18,0,AM_OPEN},{"towa",AM_BY,0,10,0,AM_WITH},{"mira",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Poder oculto + Rivales de siempre","Hidden Power + Lifelong Rivals",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"garlic",AM_RIVAL,82,24,3,AM_WITH},{"gohan",AM_RIVAL,-82,24,3,AM_WITH},{"piccolo",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El namekiano definitivo + Fe en la fusión","The Ultimate Namekian + Faith in the Fusion",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gast",AM_RIVAL,-57,23,0,AM_OPEN},{"goku",AM_RIVAL,112,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Dos legados de Namek + El poder de los Potara","Two Legacies of Namek + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gast",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El namekiano definitivo + El poder de los Potara","The Ultimate Namekian + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gast",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"vegetto",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Amigos de Bardock + Padre e hijo de clase baja","Bardock's Friends + Low-Class Father and Son",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"gine",AM_RIVAL,-52,23,0,AM_OPEN},{"toma",AM_RIVAL,107,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-107,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fusiones inmortales + Las dos fusiones","Immortal Fusions + The Two Fusions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogetto",AM_BY,1,-18,0,AM_OPEN},{"zamas",AM_BY,0,10,0,AM_WITH},{"gogeta",AM_BY,0,-10,0,AM_WITH},{"vegetto",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Maestro y aprendiz en uno + El terror del futuro","Master and Pupil in One + Terror of the Future",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,92,24,3,AM_WITH},{"gohanks",AM_RIVAL,-92,24,3,AM_WITH},{"18",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La Espada Z + Destello padre e hijo","The Z Sword + Father-Son Galick Gun",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,-47,23,0,AM_OPEN},{"kaiosama",AM_RIVAL,102,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tardes en el Palacio + Los rivales de Goku","Afternoons at the Lookout + Goku's Rivals",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"popo",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Asalto a la Tierra + Rivales de siempre","Assault on the Earth + Lifelong Rivals",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"saganbo",AM_RIVAL,-87,24,3,AM_WITH},{"piccolo",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tres habilidades robadas + Últimos del Universo 7","Three Stolen Skills + Last of Universe 7",4,4,AM_AUTO|PF_LIFE|PF_KI,PF_LIFE,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"seven",AM_RIVAL,117,24,5,AM_WITH+10},{"17",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Disparo por la espalda + Entrenamiento cruel","Shot in the Back + Cruel Training",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"sorbet",AM_BY,0,10,0,AM_WITH},{"tagoma",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El laboratorio helado + El hijo del demonio y el maestro","The Frozen Laboratory + Demon's Son and the Master",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"gohan",AM_RIVAL,82,24,3,AM_WITH},{"wheelo",AM_RIVAL,-82,24,3,AM_WITH},{"roshi",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Trampa en el Torneo + Revancha del Torneo","Tournament Trap + Tournament Rematch",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"gohan",AM_RIVAL,-57,23,0,AM_OPEN},{"yamu",AM_RIVAL,112,24,5,AM_WITH+10},{"spopovich",AM_RIVAL,-112,24,5,AM_WITH+10},{"videl",AM_BY,2,10,0,AM_SHOT},NO}},
{"Maestro y aprendiz en uno + Compañeros del Universo 7","Master and Pupil in One + Universe 7 Teammates",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohanks",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"17",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dentro de la máquina + Convertida en muñeca","Inside the Machine + Turned Into a Doll",4,4,AM_AUTO|PF_DRAIN,PF_DRAIN,{
 {"goku",AM_RIVAL,77,24,3,AM_WITH},{"luud",AM_RIVAL,-77,24,3,AM_WITH},{"mucchi",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El látigo de Mucchi + Punto débil encontrado","Mutchy's Whip + Weak Point Found",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_RIVAL,-52,23,0,AM_OPEN},{"mucchi",AM_RIVAL,107,24,5,AM_WITH+10},{"luud",AM_RIVAL,-107,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Una venganza paciente + Sangre de élite","A Patient Revenge + Elite Blood",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"paragus",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Discípulos renegados + Tropa de choque","Renegade Disciples + Shock Troops",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_RIVAL,92,24,3,AM_WITH},{"scarface",AM_RIVAL,-92,24,3,AM_WITH},{"shorty",AM_BY,1,12,0,AM_WITH+10},{"nappa",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Discípulos renegados + Clase baja en apuros","Renegade Disciples + Low Class in Trouble",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"goku",AM_RIVAL,-47,23,0,AM_OPEN},{"shorty",AM_RIVAL,102,24,5,AM_WITH+10},{"scarface",AM_RIVAL,-102,24,5,AM_WITH+10},{"raditz",AM_BY,2,10,0,AM_SHOT},NO}},
{"Disparo por la espalda + Restos del ejército","Shot in the Back + Remnants of the Army",4,4,AM_AUTO|PF_FORCE|PF_STOCK,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"sorbet",AM_BY,0,10,0,AM_WITH},{"shisame",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La prueba del guardián + Majin contra príncipe","The Guardian's Trial + Majin Against Prince",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"tamagami",AM_RIVAL,-87,24,3,AM_WITH},{"kuu",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El cuerpo más fuerte + El hijo del demonio y el maestro","The Strongest Body + Demon's Son and the Master",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"wheelo",AM_RIVAL,117,24,5,AM_WITH+10},{"roshi",AM_RIVAL,-117,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Soldados de la doctora + Destello Final Kamehameha","The Doctor's Soldiers + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gomah",AM_BY,1,-18,0,AM_OPEN},{"kuu",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Donuts contra el coloso + Entrenamiento de media saiyans","Donuts Against the Colossus + Half-Saiyan Training",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"gotenks",AM_RIVAL,82,24,3,AM_WITH},{"hildegarn",AM_RIVAL,-82,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusiones de dos universos + Las dos fusiones","Fusions of Two Universes + The Two Fusions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gotenks",AM_RIVAL,-57,23,0,AM_OPEN},{"kefla",AM_RIVAL,112,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO}},
{"Terror de película + Destello Final Kamehameha","Movie Monsters + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hildegarn",AM_BY,1,-18,0,AM_OPEN},{"janemba",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Vapor y silencio + Impostor descubierto","Steam and Silence + Impostor Unmasked",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hit",AM_RIVAL,77,24,3,AM_WITH},{"magetta",AM_RIVAL,-77,24,3,AM_WITH},{"frost",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"¡Insultos al guardián! + Orgullo roto","Insults at the Gatekeeper! + Broken Pride",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"janemba",AM_RIVAL,-52,23,0,AM_OPEN},{"paikuhan",AM_RIVAL,107,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Magia del infierno + Saiyans sin límite","Magic of Hell + Limitless Saiyans",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"janemba",AM_BY,1,-18,0,AM_OPEN},{"towa",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Guardianes del Palacio + Los rivales de Goku","Guardians of the Lookout + Goku's Rivals",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"kami",AM_RIVAL,92,24,3,AM_WITH},{"popo",AM_RIVAL,-92,24,3,AM_WITH},{"piccolo",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Dios y príncipe + Entrenamiento en el Palacio","Guardian and Prince + Training at the Lookout",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"kami",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"popo",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Espada contra piratas + Piratas galácticos","Sword Against Pirates + Galactic Pirates",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"kogu",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"bojack",AM_BY,0,-10,0,AM_WITH},{"zangya",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El golpe por la espalda + Glotones de la isla","The Blow From Behind + The Island's Gluttons",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"krilin",AM_RIVAL,87,24,3,AM_WITH},{"tambourine",AM_RIVAL,-87,24,3,AM_WITH},{"yajirobe",AM_BY,1,12,0,AM_WITH+10},{"roshi",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El culto de Luud + Viaje por las estrellas","The Cult of Luud + Trip Through the Stars",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"luud",AM_RIVAL,-62,23,0,AM_OPEN},{"mucchi",AM_RIVAL,117,24,5,AM_WITH+10},{"pan",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"La muñeca de Luud + Viajero del tiempo","Luud's Doll + Time Traveller",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"luud",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Resistencia y vapor + Impostor descubierto","Endurance and Steam + Impostor Unmasked",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"magetta",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"frost",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Entrenamiento en Yardrat + Energía devorada","Yardrat Training + Devoured Energy",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"merus",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"moro",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El secreto mejor guardado + El verdadero campeón","The Best-Kept Secret + The True Champion",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"monaka",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los presos de Moro + El sacrificio del ángel","Moro's Convicts + The Angel's Sacrifice",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"moro",AM_RIVAL,77,24,3,AM_WITH},{"saganbo",AM_RIVAL,-77,24,3,AM_WITH},{"merus",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Copia perfecta + Rivales de siempre","Perfect Copy + Lifelong Rivals",4,4,AM_AUTO|PF_LIFE|PF_BURN,PF_LIFE,{
 {"moro",AM_RIVAL,-52,23,0,AM_OPEN},{"seven",AM_RIVAL,107,24,5,AM_WITH+10},{"piccolo",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Convertida en muñeca + Viajero del tiempo","Turned Into a Doll + Time Traveller",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"mucchi",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Salto cruzado + Lección de la Tortuga","Crossed Leap + Turtle Lesson",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"nam",AM_RIVAL,92,24,3,AM_WITH},{"tenshinhan",AM_RIVAL,-92,24,3,AM_WITH},{"krilin",AM_BY,1,12,0,AM_WITH+10},{"roshi",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tropa de choque + Clase baja en apuros","Shock Troops + Low Class in Trouble",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"nappa",AM_RIVAL,-47,23,0,AM_OPEN},{"scarface",AM_RIVAL,102,24,5,AM_WITH+10},{"shorty",AM_RIVAL,-102,24,5,AM_WITH+10},{"raditz",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tropa de choque + Hermanos de sangre","Shock Troops + Blood Brothers",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"nappa",AM_BY,1,-18,0,AM_OPEN},{"shorty",AM_BY,0,10,0,AM_WITH},{"raditz",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El Escuadrón Acorazado + Emboscada en el bosque","The Armoured Squadron + Forest Ambush",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"neiz",AM_RIVAL,87,24,3,AM_WITH},{"salza",AM_RIVAL,-87,24,3,AM_WITH},{"dore",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Una venganza paciente + Alianza del Torneo del Poder","A Patient Revenge + Tournament of Power Alliance",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"paragus",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Invasión de los mil + El viejo maestro lucha","Invasion of the Thousand + The Old Master Fights",4,4,AM_AUTO|PF_FORCE|PF_LAST,PF_FORCE,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"shisame",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Control mental + Kamehameha padre e hijo","Mind Control + Father-Son Kamehameha",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"piccolo",AM_RIVAL,82,24,3,AM_WITH},{"wheelo",AM_RIVAL,-82,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El escuadrón de Bardock + Traición en Meat","Bardock's Crew + Betrayal on Meat",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"pumbukin",AM_RIVAL,-57,23,0,AM_OPEN},{"toma",AM_RIVAL,112,24,5,AM_WITH+10},{"dodoria",AM_RIVAL,-112,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"Clase baja en apuros + Más de ocho mil","Low Class in Trouble + Over Eight Thousand",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"raditz",AM_RIVAL,77,24,3,AM_WITH},{"scarface",AM_RIVAL,-77,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Invasión de los mil + Alianza del Torneo del Poder","Invasion of the Thousand + Tournament of Power Alliance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"roshi",AM_RIVAL,-52,23,0,AM_OPEN},{"shisame",AM_RIVAL,107,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cacería de luchadores + Compañeros de Karin","Hunt for Fighters + Korin's Guests",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"roshi",AM_BY,1,-18,0,AM_OPEN},{"tambourine",AM_BY,0,10,0,AM_WITH},{"yajirobe",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Combate comprado + Lección de la Tortuga","A Bought Fight + Turtle Lesson",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"satan",AM_RIVAL,92,24,3,AM_WITH},{"tao",AM_RIVAL,-92,24,3,AM_WITH},{"yamcha",AM_BY,1,12,0,AM_WITH+10},{"roshi",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cacería de luchadores + Kamehameha de la escuela Tortuga","Hunt for Fighters + Turtle School Kamehameha",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"tambourine",AM_RIVAL,-47,23,0,AM_OPEN},{"yajirobe",AM_RIVAL,102,24,5,AM_WITH+10},{"krilin",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiempo corrompido + Lazo de sangre saiyan","Corrupted Time + Saiyan Bloodline",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"towa",AM_RIVAL,87,24,3,AM_WITH},{"turles",AM_RIVAL,-87,24,3,AM_WITH},{"bardock",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fin del ladrón + Los Grandes Saiyaman","End of the Thief + The Great Saiyamen",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"vegeta",AM_RIVAL,-62,23,0,AM_OPEN},{"yamu",AM_RIVAL,117,24,5,AM_WITH+10},{"videl",AM_RIVAL,-117,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Duelo de hermanas + Lección a una berserker","Duel of Sisters + Lesson for a Berserker",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"caulifla",AM_BY,0,10,0,AM_WITH},{"kale",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Cañones cruzados + Lección de Super Saiyan","Crossed Cannons + Super Saiyan Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"18",AM_RIVAL,82,24,3,AM_WITH},{"kale",AM_RIVAL,-82,24,3,AM_WITH},{"caulifla",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El amor de Krilin gana + Barrera y orgullo","Krillin's Love Wins + Barrier and Pride",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"18",AM_RIVAL,-57,23,0,AM_OPEN},{"ribrianne",AM_RIVAL,112,24,5,AM_WITH+10},{"17",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Kamehameha del abuelo + Los deberes, lo primero","Grandpa Gohan's Kamehameha + Homework First",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"abuelo gohan",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Maestro y primer alumno + Kamehameha padre e hijo","Master and First Pupil + Father-Son Kamehameha",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"abuelo gohan",AM_RIVAL,77,24,3,AM_WITH},{"roshi",AM_RIVAL,-77,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Kaioken contra cinco + Fruto compartido","Kaioken Against Five + Shared Fruit",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"amond",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"daiz",AM_RIVAL,-107,24,5,AM_WITH+10},{"turles",AM_BY,2,10,0,AM_SHOT},NO}},
{"De otro cómic + Policía y campeón","From Another Comic + Officer and Champion",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"arale",AM_BY,1,-18,0,AM_OPEN},{"jaco",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hijos de viejos enemigos + Pagarás por todo","Sons of Old Enemies + You'll Pay for It All",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"babidi",AM_RIVAL,92,24,3,AM_WITH},{"kaiosama",AM_RIVAL,-92,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El grito de Bardock + El último cerealiano","Bardock's Cry + The Last Cerealian",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_RIVAL,-47,23,0,AM_OPEN},{"gas",AM_RIVAL,102,24,5,AM_WITH+10},{"granolah",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Máscara del tiempo + Poder reforzado","Mask of Time + Villainous Mode",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"mira",AM_BY,0,10,0,AM_WITH},{"towa",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Reunión de los dioses + Entrenamiento divino","Meeting of the Gods + Divine Training",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"bills",AM_BY,1,-18,0,AM_OPEN},{"daishinkan",AM_BY,0,10,0,AM_WITH},{"wiss",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Encuentro de príncipes + Kamehameha de los hermanos","A Meeting of Princes + Brothers' Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"bills",AM_RIVAL,82,24,3,AM_WITH},{"tarble",AM_RIVAL,-82,24,3,AM_WITH},{"goten",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tiranos del espacio + Cortado en pedazos","Tyrants of Space + Cut to Pieces",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bojack",AM_RIVAL,-57,23,0,AM_OPEN},{"cooler",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiranos del espacio + Poder para mi padre","Tyrants of Space + Power for My Father",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"bojack",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hija de la fusión + Consejo de guerra","Daughter of the Fusion + Council of War",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"bra",AM_RIVAL,77,24,3,AM_WITH},{"vegetto",AM_RIVAL,-77,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Saiyans malignos + Una familia extraña","Evil Saiyans + An Odd Family",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"broly",AM_RIVAL,-52,23,0,AM_OPEN},{"cumber",AM_RIVAL,107,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-107,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Poder reforzado + Patrulla del tiempo","Villainous Mode + Time Patrol",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"mira",AM_BY,0,10,0,AM_WITH},{"towa",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hambre y furia + Duelo de segunda forma","Hunger and Fury + Second Form Duel",4,4,AM_AUTO|PF_LIFE|PF_BURN,PF_LIFE,{
 {"broly",AM_RIVAL,92,24,3,AM_WITH},{"moro",AM_RIVAL,-92,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Hilos de energía + La ira contra los piratas","Psycho Threads + Rage Against the Pirates",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"bujin",AM_RIVAL,-47,23,0,AM_OPEN},{"zangya",AM_RIVAL,102,24,5,AM_WITH+10},{"bojack",AM_RIVAL,-102,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Combate en casa de Kaio + Fuerzas Especiales Ginyu","Fight at King Kai's + Ginyu Force",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"burter",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"recoome",AM_BY,0,-10,0,AM_WITH},{"jeice",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dulces del Infierno + Bajo el control de la M","Sweets of Hell + Under the M",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"buu",AM_RIVAL,87,24,3,AM_WITH},{"janemba",AM_RIVAL,-87,24,3,AM_WITH},{"dabura",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El último pudin + Fiesta del campeón","The Last Pudding + The Champion's Party",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"buu",AM_RIVAL,-62,23,0,AM_OPEN},{"wiss",AM_RIVAL,117,24,5,AM_WITH+10},{"goten",AM_RIVAL,-117,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Reclutas del Universo 6 + Lección de Vados","Universe 6 Recruits + Vados' Lesson",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"cabba",AM_BY,1,-18,0,AM_OPEN},{"champa",AM_BY,0,10,0,AM_WITH},{"vados",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Saiyans del Universo 6 + Campeones del Universo 6","Universe 6 Saiyans + Universe 6 Champions",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"cabba",AM_RIVAL,82,24,3,AM_WITH},{"kale",AM_RIVAL,-82,24,3,AM_WITH},{"caulifla",AM_BY,1,12,0,AM_WITH+10},{"hit",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lección de Vados + Lección de Super Saiyan","Vados' Lesson + Super Saiyan Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"cabba",AM_RIVAL,-57,23,0,AM_OPEN},{"vados",AM_RIVAL,112,24,5,AM_WITH+10},{"caulifla",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Imperio del clan Frío + Cortado en pedazos","Cold Clan Empire + Cut to Pieces",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cold",AM_BY,1,-18,0,AM_OPEN},{"cooler",AM_BY,0,10,0,AM_WITH},{"freezer",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Padre e hijo del clan Frío + Cuentas con la familia Frío","Cold Clan Father and Son + A Score With the Cold Clan",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cold",AM_RIVAL,77,24,3,AM_WITH},{"freezer",AM_RIVAL,-77,24,3,AM_WITH},{"cooler",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Honor ante el rey + Hermanos del clan Frío","Honour Before the King + Cold Clan Brothers",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"cold",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"cooler",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"La espada que no bastó + Cuentas con la familia Frío","The Sword Was Not Enough + A Score With the Cold Clan",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"cold",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Cuentas con la familia Frío + Supernova devuelta","A Score With the Cold Clan + Supernova Returned",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cold",AM_RIVAL,92,24,3,AM_WITH},{"vegeta",AM_RIVAL,-92,24,3,AM_WITH},{"cooler",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Guardia de élite + Makankosappo al escuadrón","Elite Guard + Beam Cannon at the Squad",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"cooler",AM_RIVAL,-47,23,0,AM_OPEN},{"dore",AM_RIVAL,102,24,5,AM_WITH+10},{"salza",AM_RIVAL,-102,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"El Escuadrón Acorazado + Rivales de siempre","The Armoured Squadron + Lifelong Rivals",4,4,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"cooler",AM_BY,1,-18,0,AM_OPEN},{"salza",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Instinto saiyan primitivo + Fusión contra leyenda","Primal Saiyan Instinct + Fusion Against Legend",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cumber",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"vegetto",AM_BY,1,12,0,AM_WITH+10},{"broly",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Prisión planetaria + Saiyans sin límite","Prison Planet + Limitless Saiyans",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cumber",AM_RIVAL,-62,23,0,AM_OPEN},{"vegetto",AM_RIVAL,117,24,5,AM_WITH+10},{"broly",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Puertas del infierno + Destello Final Kamehameha","Gates of Hell + Final Kamehameha",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dabura",AM_BY,1,-18,0,AM_OPEN},{"janemba",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Anfitrión del Torneo + Entrenamiento divino","Host of the Tournament + Divine Training",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"daishinkan",AM_RIVAL,82,24,3,AM_WITH},{"jiren",AM_RIVAL,-82,24,3,AM_WITH},{"wiss",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El torneo de Baba + Agua para la aldea","Baba's Tournament + Water for the Village",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"devilman",AM_RIVAL,-57,23,0,AM_OPEN},{"goku",AM_RIVAL,112,24,5,AM_WITH+10},{"nam",AM_RIVAL,-112,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Rayo del corazón puro + Kamehameha del maestro","Devilmite Beam + Master's Kamehameha",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"devilman",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rayo del corazón puro + Honor en la arena","Devilmite Beam + Honour in the Ring",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"devilman",AM_RIVAL,77,24,3,AM_WITH},{"roshi",AM_RIVAL,-77,24,3,AM_WITH},{"nam",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Emboscada en Meat + La última rebeldía","Ambush on Meat + The Last Defiance",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dodoria",AM_RIVAL,-52,23,0,AM_OPEN},{"toma",AM_RIVAL,107,24,5,AM_WITH+10},{"bardock",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Sacrificio demoníaco + Bajo el control de la M","Demonic Sacrifice + Under the M",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"doola",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"dabura",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Emboscada en el bosque + Cuchilla de Salza","Forest Ambush + Salza Blade",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dore",AM_RIVAL,92,24,3,AM_WITH},{"piccolo",AM_RIVAL,-92,24,3,AM_WITH},{"salza",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Más rápido que el tiempo + Un aliado incómodo","Faster Than Time + An Awkward Ally",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"dyspo",AM_RIVAL,-47,23,0,AM_OPEN},{"hit",AM_RIVAL,102,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tropas del Orgullo + Un aliado incómodo","Pride Troopers + An Awkward Ally",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"dyspo",AM_BY,1,-18,0,AM_OPEN},{"toppo",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Conquista planetaria + Soldados del rey","Planetary Conquest + The King's Soldiers",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"fasha",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"bardock",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Socios del crimen + Rencor de Cereal","Partners in Crime + Grudge of Cereal",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_RIVAL,-62,23,0,AM_OPEN},{"macki",AM_RIVAL,117,24,5,AM_WITH+10},{"gas",AM_RIVAL,-117,24,5,AM_WITH+10},{"granolah",AM_BY,2,10,0,AM_SHOT},NO}},
{"Resurrección + Kamehameha padre e hijo","Resurrection + Father-Son Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"sorbet",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Equipo de Champa + Orgullo de maestro saiyan","Champa's Team + Saiyan Teacher's Pride",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"frost",AM_RIVAL,82,24,3,AM_WITH},{"magetta",AM_RIVAL,-82,24,3,AM_WITH},{"cabba",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Mafuba al tramposo + Duelo de segunda forma","Containment Wave for a Cheat + Second Form Duel",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"frost",AM_RIVAL,-57,23,0,AM_OPEN},{"roshi",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"El clan Heeter + Contra los Heeter","The Heeters + Against the Heeters",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"gas",AM_BY,1,-18,0,AM_OPEN},{"macki",AM_BY,0,10,0,AM_WITH},{"granolah",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Danza y Potara a la vez + Justicia divina","Dance and Potara at Once + Divine Justice",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"gogetto",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Matadioses contra fusión + Justicia torcida","Godslayer Against Fusion + Twisted Justice",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gogeta",AM_RIVAL,92,24,3,AM_WITH},{"hearts",AM_RIVAL,-92,24,3,AM_WITH},{"zamas",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusión sobre fusión + Las dos fusiones","Fusion Over Fusion + The Two Fusions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogetto",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fusión de padre e hijo + Batalla de dioses","Father-Son Fusion + Battle of Gods",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"gokhan",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Cinco contra el odio + Consejo de guerra","Five Against Hate + Council of War",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"hatchiyack",AM_RIVAL,-87,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Mensaje para Porunga + ¡Freezer, no lo hagas!","A Message for Porunga + Frieza, Don't!",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"nail",AM_RIVAL,117,24,5,AM_WITH+10},{"krilin",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cita en el Otro Mundo + ¡Freezer, no lo hagas!","Meeting in the Other World + Frieza, Don't!",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"paikuhan",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanastros + Ataque de los mejores amigos","Half-Brothers + Best Friends' Attack",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_RIVAL,82,24,3,AM_WITH},{"xicor",AM_RIVAL,-82,24,3,AM_WITH},{"goten",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Alumno de Kamisama + Guardianes del Palacio","Kami's Pupil + Guardians of the Lookout",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"kami",AM_RIVAL,112,24,5,AM_WITH+10},{"popo",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Asalto en Cereal + Rencor de Cereal","Assault on Cereal + Grudge of Cereal",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"macki",AM_BY,0,10,0,AM_WITH},{"gas",AM_BY,0,-10,0,AM_WITH},{"granolah",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Relevo en Namek + ¡Freezer, no lo hagas!","Relief on Namek + Frieza, Don't!",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"goku",AM_RIVAL,77,24,3,AM_WITH},{"nail",AM_RIVAL,-77,24,3,AM_WITH},{"krilin",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Honor en la arena + Escuelas rivales","Honour in the Ring + Rival Schools",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"goku",AM_RIVAL,-52,23,0,AM_OPEN},{"nam",AM_RIVAL,107,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-107,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Entrenamiento en el Palacio + Masenko del maestro","Training at the Lookout + Master's Masenko",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"popo",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El preso compadecido + Namek arrasado","A Prisoner Pitied + Namek Laid Waste",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"goku",AM_RIVAL,92,24,3,AM_WITH},{"saganbo",AM_RIVAL,-92,24,3,AM_WITH},{"moro",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Entrenamiento de Kaio + Guerreros caídos","King Kai's Training + Fallen Warriors",4,4,AM_AUTO|PF_KI|PF_LAST,PF_KI,{
 {"goku",AM_RIVAL,-47,23,0,AM_OPEN},{"saibaiman",AM_RIVAL,102,24,5,AM_WITH+10},{"yamcha",AM_RIVAL,-102,24,5,AM_WITH+10},{"nappa",AM_BY,2,10,0,AM_SHOT},NO}},
{"Calentamiento + El hijo del demonio y el maestro","Warm-Up + Demon's Son and the Master",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"shisame",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Por Krilin + Lección de la Tortuga","For Krillin + Turtle Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"tambourine",AM_RIVAL,-87,24,3,AM_WITH},{"krilin",AM_BY,1,12,0,AM_WITH+10},{"roshi",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Melodía del héroe + La espada y el coloso","The Hero's Melody + The Sword and the Colossus",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"tapion",AM_RIVAL,117,24,5,AM_WITH+10},{"hildegarn",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"El hijo desconocido + Ataque de los mejores amigos","The Unknown Son + Best Friends' Attack",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"xicor",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Golpe en la nuca + Reyes de dos mundos","A Blow to the Nape + Kings of Two Worlds",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"gomah",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"dabura",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Hermanastros + Destello padre e hijo","Half-Brothers + Father-Son Galick Gun",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goten",AM_RIVAL,-57,23,0,AM_OPEN},{"xicor",AM_RIVAL,112,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fuera de mi mundo + La batalla definitiva","Out of My World + The Ultimate Battle",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gotenks",AM_BY,1,-18,0,AM_OPEN},{"janemba",AM_BY,0,10,0,AM_WITH},{"gogeta",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rencor de Cereal + Orgullo roto","Grudge of Cereal + Broken Pride",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"granolah",AM_RIVAL,77,24,3,AM_WITH},{"macki",AM_RIVAL,-77,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cinco contra el odio + Destello padre e hijo","Five Against Hate + Father-Son Galick Gun",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hatchiyack",AM_RIVAL,-52,23,0,AM_OPEN},{"piccolo",AM_RIVAL,107,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cinco contra el odio + Rivales de siempre","Five Against Hate + Lifelong Rivals",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"hatchiyack",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Gravedad contra fuerza + Tiranía inmortal","Gravity Against Strength + Immortal Tyranny",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hearts",AM_RIVAL,92,24,3,AM_WITH},{"jiren",AM_RIVAL,-92,24,3,AM_WITH},{"zamas",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lección de Vados + Apuesta de cocineros","Vados' Lesson + A Wager of Cooks",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"hit",AM_RIVAL,-47,23,0,AM_OPEN},{"vados",AM_RIVAL,102,24,5,AM_WITH+10},{"champa",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Agentes de la ley + ¡N'cha al príncipe!","Officers of the Law + N'cha to the Prince!",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"jaco",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"arale",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Héroes con capa + ¡N'cha al príncipe!","Caped Heroes + N'cha to the Prince!",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"jaco",AM_RIVAL,87,24,3,AM_WITH},{"satan",AM_RIVAL,-87,24,3,AM_WITH},{"arale",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Combate en casa de Kaio + Orgullo renacido","Fight at King Kai's + Pride Reborn",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"jeice",AM_RIVAL,-62,23,0,AM_OPEN},{"yamcha",AM_RIVAL,117,24,5,AM_WITH+10},{"burter",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Hermanas en una + Lección de Super Saiyan","Sisters in One + Super Saiyan Lesson",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"kale",AM_BY,1,-18,0,AM_OPEN},{"kefla",AM_BY,0,10,0,AM_WITH},{"caulifla",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dos mitades + Destello Final Kamehameha","Two Halves + Final Kamehameha",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"kami",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"vegeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Mensaje para Porunga + Duelo de segunda forma","A Message for Porunga + Second Form Duel",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"krilin",AM_RIVAL,-57,23,0,AM_OPEN},{"nail",AM_RIVAL,112,24,5,AM_WITH+10},{"freezer",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Agua para la aldea + Kamehameha del maestro","Water for the Village + Master's Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"krilin",AM_BY,1,-18,0,AM_OPEN},{"nam",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dos mundos + Orgullo roto","Two Worlds + Broken Pride",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"krilin",AM_RIVAL,77,24,3,AM_WITH},{"paikuhan",AM_RIVAL,-77,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Kakusandan vengador + Guerreros caídos","Avenging Scatter Shot + Fallen Warriors",4,4,AM_AUTO|PF_BURN|PF_LAST,PF_BURN,{
 {"krilin",AM_RIVAL,-52,23,0,AM_OPEN},{"saibaiman",AM_RIVAL,107,24,5,AM_WITH+10},{"nappa",AM_RIVAL,-107,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"Trampa en el Torneo + Orgullo de la familia Satán","Tournament Trap + Satan Family Pride",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"krilin",AM_BY,1,-18,0,AM_OPEN},{"spopovich",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fantasmas guerreros + Mercado de planetas","Ghost Warriors + Planet Trade",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"lychee",AM_RIVAL,92,24,3,AM_WITH},{"slug",AM_RIVAL,-92,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"cooler",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Asalto en Cereal + Socios del crimen","Assault on Cereal + Partners in Crime",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"macki",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"gas",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Metal y orgullo + Campeones del Universo 6","Metal and Pride + Universe 6 Champions",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"magetta",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"cabba",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Héroes de mentira + Batalla de dioses","Fake Heroes + Battle of Gods",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"monaka",AM_RIVAL,87,24,3,AM_WITH},{"satan",AM_RIVAL,-87,24,3,AM_WITH},{"bills",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusión de almas namek + Supervivientes de Namek","Namekian Souls + Namek Survivors",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"nail",AM_RIVAL,-62,23,0,AM_OPEN},{"piccolo",AM_RIVAL,117,24,5,AM_WITH+10},{"krilin",AM_RIVAL,-117,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Agua para la aldea + Finalistas del Torneo","Water for the Village + Tournament Finalists",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"nam",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Cosecha de Saibaiman + Vieja rivalidad por Bulma","Saibaiman Harvest + Old Rivalry Over Bulma",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"nappa",AM_RIVAL,82,24,3,AM_WITH},{"saibaiman",AM_RIVAL,-82,24,3,AM_WITH},{"yamcha",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Emboscada en el bosque + El Escuadrón Acorazado","Forest Ambush + The Armoured Squadron",4,4,AM_AUTO|PF_BURN|PF_STOCK,PF_BURN,{
 {"neiz",AM_RIVAL,-57,23,0,AM_OPEN},{"piccolo",AM_RIVAL,112,24,5,AM_WITH+10},{"salza",AM_RIVAL,-112,24,5,AM_WITH+10},{"cooler",AM_BY,2,10,0,AM_SHOT},NO}},
{"Guardianes del Palacio + Destello Final Kamehameha","Guardians of the Lookout + Final Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"popo",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Copia de Namek + Últimos del Universo 7","Copy of Namek + Last of Universe 7",4,4,AM_AUTO|PF_LIFE|PF_KI,PF_LIFE,{
 {"piccolo",AM_RIVAL,77,24,3,AM_WITH},{"seven",AM_RIVAL,-77,24,3,AM_WITH},{"17",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Sala de entrenamiento + Kamehameha padre e hijo","Training Room + Father-Son Kamehameha",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"popo",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"gohan",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Amor contra orgullo + Revancha pendiente","Love Against Pride + A Rematch Owed",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"ribrianne",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El más fuerte del mundo + Kamehameha padre e hijo","The World's Strongest + Father-Son Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"roshi",AM_RIVAL,92,24,3,AM_WITH},{"wheelo",AM_RIVAL,-92,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Ejecución ejemplar + Kienzan a traición","Exemplary Execution + Destructo Disc Ambush",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"saibaiman",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"nappa",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Autodestrucción a traición + Tregua en Namek","Treacherous Self-Destruct + Truce on Namek",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"saibaiman",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Venganza de un padre + Los Grandes Saiyaman","A Father's Revenge + The Great Saiyamen",4,4,AM_AUTO|PF_LAST|PF_HEAL,PF_LAST,{
 {"satan",AM_RIVAL,87,24,3,AM_WITH},{"spopovich",AM_RIVAL,-87,24,3,AM_WITH},{"videl",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La espada del héroe + Despertar del coloso","The Hero's Sword + The Colossus Awakens",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"tapion",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"hildegarn",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Defensa de la ciudad + La espada y el coloso","Defence of the City + The Sword and the Colossus",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"tapion",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"hildegarn",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tío y sobrino reales + Kamehameha de los hermanos","Royal Uncle and Nephew + Brothers' Kamehameha",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"tarble",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"goten",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fantasía AF + Orgullo contra Célula","AF Fantasy + Pride Against Cell",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"trunks",AM_BY,1,-18,0,AM_OPEN},{"xicor",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El hijo de la discordia + Kamehameha de los hermanos","Son of Discord + Brothers' Kamehameha",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"vegeta",AM_RIVAL,77,24,3,AM_WITH},{"xicor",AM_RIVAL,-77,24,3,AM_WITH},{"goten",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Creador traicionado + Universo 7 a la fuerza","Betrayed Creator + Universe 7 by Force",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"gero",AM_RIVAL,107,24,5,AM_WITH+10},{"18",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cañones cruzados + Blue contra Potara","Crossed Cannons + Blue Against Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"kale",AM_BY,0,10,0,AM_WITH},{"kefla",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Barrera contra Potara + El precio del potencial","Barrier Against Potara + The Price of Potential",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"17",AM_RIVAL,92,24,3,AM_WITH},{"kefla",AM_RIVAL,-92,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El amor no puede con todo + Revancha pendiente","Love Cannot Win It All + A Rematch Owed",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"17",AM_RIVAL,-47,23,0,AM_OPEN},{"ribrianne",AM_RIVAL,102,24,5,AM_WITH+10},{"18",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"¡Un dios de broma! + El terror del campeón","A Gag of a God! + Terror of the Champion",4,4,AM_AUTO|PF_LAST|PF_HEAL,PF_LAST,{
 {"arale",AM_BY,1,-18,0,AM_OPEN},{"bills",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dulce y dinamita + El pacto de los veinte millones","Sweets and Dynamite + The Twenty Million Deal",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"arale",AM_RIVAL,87,24,3,AM_WITH},{"buu",AM_RIVAL,-87,24,3,AM_WITH},{"satan",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Conjuro de Majin + Impedir el despertar","Majin Spell + Stop the Awakening",4,4,AM_AUTO|PF_FORCE|PF_LAST,PF_FORCE,{
 {"babidi",AM_RIVAL,-62,23,0,AM_OPEN},{"buu",AM_RIVAL,117,24,5,AM_WITH+10},{"dabura",AM_RIVAL,-117,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cortado por la mitad + Bajo el mismo sello","Cut in Half + Under the Same Mark",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"babidi",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"dabura",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Máscara del tiempo + Patrulla del tiempo","Mask of Time + Time Patrol",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"bardock",AM_RIVAL,82,24,3,AM_WITH},{"towa",AM_RIVAL,-82,24,3,AM_WITH},{"mira",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Candidatos a destructor + Un aliado incómodo","Candidates for Destroyer + An Awkward Ally",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bills",AM_RIVAL,-57,23,0,AM_OPEN},{"toppo",AM_RIVAL,112,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-112,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Kamehameha entre mundos + Hermanos del clan Frío","Kamehameha Between Worlds + Cold Clan Brothers",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"bojack",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Poder reforzado + El guerrero más fuerte de la historia","Villainous Mode + Strongest Warrior in History",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-52,23,0,AM_OPEN},{"towa",AM_RIVAL,107,24,5,AM_WITH+10},{"mira",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Saiyans del Universo 6 + Lección a una berserker","Universe 6 Saiyans + Lesson for a Berserker",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"cabba",AM_BY,1,-18,0,AM_OPEN},{"caulifla",AM_BY,0,10,0,AM_WITH},{"kale",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Equipo del Universo 6 + Apuesta de cocineros","Team Universe 6 + A Wager of Cooks",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"cabba",AM_RIVAL,92,24,3,AM_WITH},{"frost",AM_RIVAL,-92,24,3,AM_WITH},{"champa",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Campeones del Universo 6 + Lección de Vados","Universe 6 Champions + Vados' Lesson",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"caulifla",AM_RIVAL,-47,23,0,AM_OPEN},{"hit",AM_RIVAL,102,24,5,AM_WITH+10},{"vados",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Apuesta de cocineros + Equipo de Champa","A Wager of Cooks + Champa's Team",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"champa",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"frost",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El campeón de Champa + Lección del Universo 7","Champa's Champion + Lesson of Universe 7",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"champa",AM_RIVAL,87,24,3,AM_WITH},{"hit",AM_RIVAL,-87,24,3,AM_WITH},{"cabba",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los pequeños contra Nappa + Kikoho final","Little Ones Against Nappa + Final Tri-Beam",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"chaoz",AM_RIVAL,-62,23,0,AM_OPEN},{"gohan",AM_RIVAL,117,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-117,24,5,AM_WITH+10},{"nappa",AM_BY,2,10,0,AM_SHOT},NO}},
{"Duelo de cálculo + Kikoho final","Battle of Sums + Final Tri-Beam",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"chaoz",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"nappa",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Adiós, Ten + Guerreros de la Tierra","Goodbye, Tien + Earth's Warriors",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"chaoz",AM_RIVAL,82,24,3,AM_WITH},{"nappa",AM_RIVAL,-82,24,3,AM_WITH},{"tenshinhan",AM_BY,1,12,0,AM_WITH+10},{"yamcha",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Terror de película + Furia del Infierno","Movie Monsters + Fury of Hell",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_BY,1,-18,0,AM_OPEN},{"gogeta",AM_BY,0,10,0,AM_WITH},{"janemba",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Terror de película + El único testigo","Movie Monsters + The Only Witness",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_RIVAL,77,24,3,AM_WITH},{"janemba",AM_RIVAL,-77,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fantasmas guerreros + Tiranos del espacio","Ghost Warriors + Tyrants of Space",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_RIVAL,-52,23,0,AM_OPEN},{"lychee",AM_RIVAL,107,24,5,AM_WITH+10},{"slug",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Duelo de espadas + Guardianes de la cápsula","Sword Duel + Guardians of the Capsule",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"dabura",AM_BY,1,-18,0,AM_OPEN},{"gohan",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Lección suprema + Más fuerte que un dios","Supreme Lesson + Stronger Than a God",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"daishinkan",AM_RIVAL,92,24,3,AM_WITH},{"goku",AM_RIVAL,-92,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"bills",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Escoltas de Freezer + Príncipe y soldado","Frieza's Escorts + Prince and Soldier",4,4,AM_AUTO|PF_STOCK|PF_FORCE,PF_STOCK,{
 {"dodoria",AM_RIVAL,-47,23,0,AM_OPEN},{"freezer",AM_RIVAL,102,24,5,AM_WITH+10},{"bardock",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Sadismo a toda velocidad + Prueba de Zeno","Full-Speed Sadism + Zeno's Exhibition",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dyspo",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"toppo",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Justicia veloz + Explosión final contra la destrucción","Swift Justice + Final Explosion Against Destruction",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"dyspo",AM_RIVAL,87,24,3,AM_WITH},{"jiren",AM_RIVAL,-87,24,3,AM_WITH},{"toppo",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cazar al veloz + Hakai desviado","Catching the Swift One + Deflected Hakai",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"dyspo",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Emperadores de dos universos + Tiempo contra orgullo","Emperors of Two Universes + Time Against Pride",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"frost",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Socios del crimen + Contra los Heeter","Partners in Crime + Against the Heeters",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_RIVAL,82,24,3,AM_WITH},{"gas",AM_RIVAL,-82,24,3,AM_WITH},{"granolah",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Piezas de emperador + El terror del futuro","Parts of an Emperor + Terror of the Future",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"freezer",AM_RIVAL,-57,23,0,AM_OPEN},{"gero",AM_RIVAL,112,24,5,AM_WITH+10},{"18",AM_RIVAL,-112,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Un aliado incómodo + Justicia mestiza","An Awkward Ally + Mixed Justice",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"hearts",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"gogeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fantasmas guerreros + Terror de película","Ghost Warriors + Movie Monsters",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,77,24,3,AM_WITH},{"lychee",AM_RIVAL,-77,24,3,AM_WITH},{"slug",AM_BY,1,12,0,AM_WITH+10},{"turles",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Devoradores de planetas + Pagarás por todo","Planet Eaters + You'll Pay for It All",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"freezer",AM_RIVAL,-52,23,0,AM_OPEN},{"moro",AM_RIVAL,107,24,5,AM_WITH+10},{"buu",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Ganar tiempo + Masenko del maestro","Buying Time + Master's Masenko",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"nail",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orden en el infierno + Juego dimensional","Order in Hell + Dimensional Game",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,92,24,3,AM_WITH},{"paikuhan",AM_RIVAL,-92,24,3,AM_WITH},{"janemba",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Restos del ejército + Rivales de siempre","Remnants of the Army + Lifelong Rivals",4,4,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"freezer",AM_RIVAL,-47,23,0,AM_OPEN},{"shisame",AM_RIVAL,102,24,5,AM_WITH+10},{"piccolo",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Aguja envenenada + Respeto al viejo maestro","Poisoned Needle + Respect for the Old Master",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"frost",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Experimento saiyan + Prisión planetaria","Saiyan Experiment + Prison Planet",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"fuu",AM_RIVAL,87,24,3,AM_WITH},{"goku",AM_RIVAL,-87,24,3,AM_WITH},{"cumber",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Un hermano extraño + El guerrero más fuerte de la historia","A Strange Brother + Strongest Warrior in History",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"fuu",AM_RIVAL,-62,23,0,AM_OPEN},{"trunks",AM_RIVAL,117,24,5,AM_WITH+10},{"mira",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Persecución entre planetas + Socios del crimen","Chase Across Planets + Partners in Crime",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gas",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"macki",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Deseo sin límite + Asalto en Cereal","Limitless Wish + Assault on Cereal",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gas",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"macki",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El golpe del androide + El terror del futuro","The Android's Blow + Terror of the Future",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"gero",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La cápsula de la despedida + Príncipe y soldado","The Farewell Pod + Prince and Soldier",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"gine",AM_RIVAL,77,24,3,AM_WITH},{"raditz",AM_RIVAL,-77,24,3,AM_WITH},{"bardock",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Refugiados de Vegeta + Tío y sobrino","Refugees of Planet Vegeta + Uncle and Nephew",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"gine",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-107,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Danza de dos generaciones + Rival para un dios","Dance of Two Generations + A God's Rival",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"gotenks",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"vegetto",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fusiones de dos universos + El combate soñado","Fusions of Two Universes + The Dream Match",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_RIVAL,92,24,3,AM_WITH},{"kefla",AM_RIVAL,-92,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"vegetto",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusión sobre fusión + Duelo de Potara","Fusion Over Fusion + Potara Duel",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogetto",AM_RIVAL,-47,23,0,AM_OPEN},{"goku",AM_RIVAL,102,24,5,AM_WITH+10},{"zamas",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiempo detenido + Paliza en Namek","Frozen Time + The Namek Beating",4,4,AM_AUTO|PF_DRAIN|PF_LAST,PF_DRAIN,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"guldo",AM_BY,0,10,0,AM_WITH},{"recoome",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ki robado + Patrulla de la ciudad","Stolen Energy + City Patrol",4,4,AM_AUTO|PF_LIFE|PF_HEAL,PF_LIFE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"spopovich",AM_RIVAL,-87,24,3,AM_WITH},{"videl",AM_BY,1,12,0,AM_WITH+10},{"krilin",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Melodía del héroe + Golpe al gigante","The Hero's Melody + Blow to the Giant",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"tapion",AM_RIVAL,117,24,5,AM_WITH+10},{"hildegarn",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Los saiyans amables + Tarde de parque prometida","The Gentle Saiyans + The Promised Park Trip",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"tarble",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hilos de energía + Espada contra piratas","Psycho Threads + Sword Against Pirates",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"gohan",AM_RIVAL,82,24,3,AM_WITH},{"zangya",AM_RIVAL,-82,24,3,AM_WITH},{"bojack",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Primera elección + Batalla de dioses","First Choice + Battle of Gods",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gokhan",AM_RIVAL,-57,23,0,AM_OPEN},{"vegetto",AM_RIVAL,112,24,5,AM_WITH+10},{"bills",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"La caída del Rey Demonio + Bajo el control de la M","Fall of the Demon King + Under the M",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"gomah",AM_BY,0,10,0,AM_WITH},{"dabura",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Kamehameha contra el odio + Entrenamiento de media saiyans","Kamehameha Against Hate + Half-Saiyan Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"goku",AM_RIVAL,77,24,3,AM_WITH},{"hatchiyack",AM_RIVAL,-77,24,3,AM_WITH},{"trunks",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Puño del Dragón + Melodía del héroe","Dragon Fist + The Hero's Melody",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"goku",AM_RIVAL,-52,23,0,AM_OPEN},{"hildegarn",AM_RIVAL,107,24,5,AM_WITH+10},{"tapion",AM_RIVAL,-107,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Patrulleros de paso + ¡Eres muy fuerte!","Passing Patrolmen + You're So Strong!",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"jaco",AM_BY,0,10,0,AM_WITH},{"arale",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La ayuda de los dioses + Impedir el despertar","Help of the Gods + Stop the Awakening",4,4,AM_AUTO|PF_KI|PF_LAST,PF_KI,{
 {"goku",AM_RIVAL,92,24,3,AM_WITH},{"kaiosama",AM_RIVAL,-92,24,3,AM_WITH},{"babidi",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El guerrero más fuerte de la historia + Máscara del tiempo","Strongest Warrior in History + Mask of Time",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,-47,23,0,AM_OPEN},{"mira",AM_RIVAL,102,24,5,AM_WITH+10},{"towa",AM_RIVAL,-102,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"El más fuerte del universo + Camino de la destrucción","The Strongest in the Universe + Path of Destruction",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"monaka",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Campeones del Otro Mundo + Permiso del Otro Mundo","Other World Champions + Leave From the Other World",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"paikuhan",AM_RIVAL,-87,24,3,AM_WITH},{"janemba",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Limpieza del torneo + Orgullo de la familia Satán","Cleaning Up the Tournament + Satan Family Pride",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"spopovich",AM_RIVAL,117,24,5,AM_WITH+10},{"videl",AM_RIVAL,-117,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"La caída del Rey Demonio + Rivales de siempre","Fall of the Demon King + Lifelong Rivals",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gomah",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"piccolo",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El sobrino desconocido + Abuelo y nieto saiyan","The Unknown Nephew + Saiyan Grandfather and Grandson",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goten",AM_RIVAL,-57,23,0,AM_OPEN},{"raditz",AM_RIVAL,112,24,5,AM_WITH+10},{"bardock",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Visita en casa de Satán + Camino de la destrucción","Visit to Satan's Mansion + Path of Destruction",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"tarble",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Amistad con Namek + Rabia manipulada","Friendship With Namek + Manipulated Rage",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"granolah",AM_RIVAL,77,24,3,AM_WITH},{"piccolo",AM_RIVAL,-77,24,3,AM_WITH},{"broly",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tiempo detenido + Tropas del emperador","Frozen Time + The Emperor's Troops",4,4,AM_AUTO|PF_DRAIN|PF_STOCK,PF_DRAIN,{
 {"guldo",AM_RIVAL,-52,23,0,AM_OPEN},{"krilin",AM_RIVAL,107,24,5,AM_WITH+10},{"recoome",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"El pecado de los saiyans + Entrenamiento de media saiyans","Sin of the Saiyans + Half-Saiyan Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"hatchiyack",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Prisión planetaria + Instinto saiyan primitivo","Prison Planet + Primal Saiyan Instinct",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hearts",AM_RIVAL,92,24,3,AM_WITH},{"trunks",AM_RIVAL,-92,24,3,AM_WITH},{"cumber",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Enemigos de los dioses + La danza de la fusión","Enemies of the Gods + The Fusion Dance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hearts",AM_RIVAL,-47,23,0,AM_OPEN},{"zamas",AM_RIVAL,102,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El monstruo y su prisión + Destello Final Kamehameha","The Monster and Its Prison + Final Kamehameha",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hildegarn",AM_BY,1,-18,0,AM_OPEN},{"tapion",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La espada y el coloso + Orgullo contra Célula","The Sword and the Colossus + Pride Against Cell",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hildegarn",AM_RIVAL,87,24,3,AM_WITH},{"trunks",AM_RIVAL,-87,24,3,AM_WITH},{"gohan",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Golpe al gigante + Viajero del tiempo","Blow to the Giant + Time Traveller",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"hildegarn",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Campeones del Universo 6 + La saiyan descarada","Universe 6 Champions + The Cheeky Saiyan",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"hit",AM_BY,1,-18,0,AM_OPEN},{"kale",AM_BY,0,10,0,AM_WITH},{"caulifla",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Patrulleros de paso + Encuentro en Villa Pingüino","Passing Patrolmen + Penguin Village Meeting",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"jaco",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"arale",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Una disculpa divina + Impedir el despertar","A Divine Apology + Stop the Awakening",4,4,AM_AUTO|PF_HEAL|PF_LAST,PF_HEAL,{
 {"kaiosama",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"babidi",AM_RIVAL,-112,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fantasmas guerreros + El falso Super Saiyan","Ghost Warriors + The False Super Saiyan",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"lychee",AM_BY,1,-18,0,AM_OPEN},{"turles",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Máquina del rencor + Mercado de planetas","Grudge Machine + Planet Trade",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"lychee",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"cooler",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Abuela y nieta + Primera lección de vuelo","Grandmother and Granddaughter + First Flying Lesson",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"milk",AM_RIVAL,-52,23,0,AM_OPEN},{"pan",AM_RIVAL,107,24,5,AM_WITH+10},{"videl",AM_RIVAL,-107,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"El abanico de fuego + Fiesta del campeón","The Banshō Fan + The Champion's Party",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"milk",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Suegra y nuera + Orgullo del abuelo","Mother- and Daughter-in-Law + Grandpa's Pride",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"milk",AM_RIVAL,92,24,3,AM_WITH},{"videl",AM_RIVAL,-92,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"satan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los señores del tiempo + Viajero del tiempo","The Time Breakers + Time Traveller",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"mira",AM_RIVAL,-47,23,0,AM_OPEN},{"towa",AM_RIVAL,102,24,5,AM_WITH+10},{"trunks",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Patrulla del tiempo + Dos padres, dos destinos","Time Patrol + Two Fathers, Two Fates",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"mira",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"bardock",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rivales de Goku en el Más Allá + Supervivientes de Namek","Goku's Rivals in the Afterlife + Namek Survivors",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"paikuhan",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"krilin",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Revancha del Torneo + Kamehameha de la escuela Tortuga","Tournament Rematch + Turtle School Kamehameha",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"spopovich",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Príncipes de los saiyans + Ataque de los mejores amigos","Saiyan Princes + Best Friends' Attack",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"tarble",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"goten",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Trabajo de profesionales + Lección a una berserker","Professionals at Work + Lesson for a Berserker",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"17",AM_RIVAL,-57,23,0,AM_OPEN},{"hit",AM_RIVAL,112,24,5,AM_WITH+10},{"kale",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Creador traicionado + Vieja rivalidad por Bulma","Betrayed Creator + Old Rivalry Over Bulma",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"gero",AM_BY,0,10,0,AM_WITH},{"yamcha",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Magia del mundo demonio + Pagarás por todo","Demon Realm Magic + You'll Pay for It All",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"babidi",AM_RIVAL,77,24,3,AM_WITH},{"dabura",AM_RIVAL,-77,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Mente limpia + Una disculpa divina","A Clean Mind + A Divine Apology",4,4,AM_AUTO|PF_DRAIN|PF_HEAL,PF_DRAIN,{
 {"babidi",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"kaiosama",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Impedir el despertar + Ganar tiempo","Stop the Awakening + Buying Time",4,4,AM_AUTO|PF_LAST|PF_DRAIN,PF_LAST,{
 {"babidi",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Parásito tsufuru + Los alumnos de Goku","Tuffle Parasite + Goku's Pupils",4,4,AM_AUTO|PF_LIFE|PF_KI,PF_LIFE,{
 {"baby",AM_RIVAL,92,24,3,AM_WITH},{"gohan",AM_RIVAL,-92,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Parásito tsufuru + Viaje pendiente","Tuffle Parasite + A Trip to Come",4,4,AM_AUTO|PF_LIFE|PF_KI,PF_LIFE,{
 {"baby",AM_RIVAL,-47,23,0,AM_OPEN},{"goten",AM_RIVAL,102,24,5,AM_WITH+10},{"uub",AM_RIVAL,-102,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Devuélveme al abuelo + Nueva generación de la Tierra","Give Grandpa Back + Earth's New Generation",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"baby",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"¡Conviértete en caramelo! + Viaje por las estrellas","Turn Into Candy! + Trip Through the Stars",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"baby",AM_RIVAL,87,24,3,AM_WITH},{"uub",AM_RIVAL,-87,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cuerpo robado + Los alumnos de Goku","Stolen Body + Goku's Pupils",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"baby",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"uub",AM_RIVAL,-117,24,5,AM_WITH+10},{"pan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Traición en Meat + El escuadrón de Bardock","Betrayal on Meat + Bardock's Crew",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"dodoria",AM_BY,0,10,0,AM_WITH},{"tottepo",AM_BY,0,-10,0,AM_WITH},{"toma",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El escuadrón de Bardock + Saiyans sin planeta","Bardock's Crew + Saiyans Without a Planet",4,4,AM_AUTO|PF_STOCK|PF_FORCE,PF_STOCK,{
 {"bardock",AM_RIVAL,82,24,3,AM_WITH},{"fasha",AM_RIVAL,-82,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Amor saiyan + Orgullo contra Célula","Saiyan Love + Pride Against Cell",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"bardock",AM_RIVAL,-57,23,0,AM_OPEN},{"gine",AM_RIVAL,112,24,5,AM_WITH+10},{"gohan",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Hakai a un traidor + El combate soñado","Hakai for a Traitor + The Dream Match",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"bills",AM_RIVAL,-52,23,0,AM_OPEN},{"zamas",AM_RIVAL,107,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-107,24,5,AM_WITH+10},{"jiren",AM_BY,2,10,0,AM_SHOT},NO}},
{"Espada contra piratas + Poder para mi padre","Sword Against Pirates + Power for My Father",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"bojack",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los últimos de su raza + La última rebeldía","The Last of Their Kind + The Last Defiance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,92,24,3,AM_WITH},{"granolah",AM_RIVAL,-92,24,3,AM_WITH},{"bardock",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fuerza de élite + La última rebeldía","Elite Strength + The Last Defiance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-47,23,0,AM_OPEN},{"nappa",AM_RIVAL,102,24,5,AM_WITH+10},{"bardock",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tropas del emperador + Fuerzas Especiales Ginyu","The Emperor's Troops + Ginyu Force",4,4,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"burter",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"ginyu",AM_BY,0,-10,0,AM_WITH},{"guldo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerzas Especiales Ginyu + Corte limpio","Ginyu Force + A Clean Cut",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"burter",AM_RIVAL,87,24,3,AM_WITH},{"ginyu",AM_RIVAL,-87,24,3,AM_WITH},{"guldo",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fuerzas Especiales Ginyu + ¡Cambio de cuerpo!","Ginyu Force + Body Change!",4,4,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"burter",AM_RIVAL,-62,23,0,AM_OPEN},{"guldo",AM_RIVAL,117,24,5,AM_WITH+10},{"ginyu",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Bajo el mismo sello + Tensión en el Palacio","Under the Same Mark + Lookout Guard",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"dabura",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Puesto vacante + Entrenamiento divino","The Vacant Spot + Divine Training",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"buu",AM_RIVAL,82,24,3,AM_WITH},{"jiren",AM_RIVAL,-82,24,3,AM_WITH},{"wiss",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Regreso al Palacio + Matrimonio imparable","Return to the Lookout + Unstoppable Couple",4,4,AM_AUTO|PF_DRAIN|PF_HEAL,PF_DRAIN,{
 {"buu",AM_RIVAL,-57,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,112,24,5,AM_WITH+10},{"18",AM_RIVAL,-112,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Orgullo de maestro saiyan + Equipo de Champa","Saiyan Teacher's Pride + Champa's Team",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"cabba",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"frost",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Finalistas de otra época + Kikoho final","Finalists of Another Time + Final Tri-Beam",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"chaoz",AM_RIVAL,77,24,3,AM_WITH},{"goku",AM_RIVAL,-77,24,3,AM_WITH},{"tenshinhan",AM_BY,1,12,0,AM_WITH+10},{"nappa",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tiranos del espacio + Nacidos del rencor","Tyrants of Space + Born of a Grudge",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_BY,1,-18,0,AM_OPEN},{"slug",AM_BY,0,10,0,AM_WITH},{"lychee",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Instinto saiyan primitivo + Una familia extraña","Primal Saiyan Instinct + An Odd Family",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"cumber",AM_RIVAL,92,24,3,AM_WITH},{"goku",AM_RIVAL,-92,24,3,AM_WITH},{"vegetto",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Prisión planetaria + El poder de los Potara","Prison Planet + Power of the Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cumber",AM_RIVAL,-47,23,0,AM_OPEN},{"trunks",AM_RIVAL,102,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Escupitajo de piedra + Radar en peligro","Stone Spit + Radar in Danger",4,4,AM_AUTO|PF_DRAIN|PF_LAST,PF_DRAIN,{
 {"dabura",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Velocidad del Orgullo + Orgullo de las Tropas","Speed of Pride + Pride of the Troopers",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"dyspo",AM_RIVAL,87,24,3,AM_WITH},{"goku",AM_RIVAL,-87,24,3,AM_WITH},{"toppo",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tropas del emperador + Humillación en Namek","The Emperor's Troops + Humiliation on Namek",4,4,AM_AUTO|PF_STOCK|PF_FORCE,PF_STOCK,{
 {"freezer",AM_RIVAL,-62,23,0,AM_OPEN},{"jeice",AM_RIVAL,117,24,5,AM_WITH+10},{"recoome",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiranos del espacio + Mercado de planetas","Tyrants of Space + Planet Trade",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"slug",AM_BY,0,10,0,AM_WITH},{"turles",AM_BY,0,-10,0,AM_WITH},{"cooler",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Poses de justicia + Barrera imposible","Poses of Justice + Impossible Barrier",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"gamma",AM_RIVAL,82,24,3,AM_WITH},{"toppo",AM_RIVAL,-82,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"17",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Destruir el laboratorio + Ráfaga de energía infinita","Destroy the Laboratory + Infinite Energy Barrage",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"gero",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"18",AM_RIVAL,-112,24,5,AM_WITH+10},{"17",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cuerpos equivocados + Fuerzas Especiales Ginyu","Wrong Bodies + Ginyu Force",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"ginyu",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"recoome",AM_RIVAL,-107,24,5,AM_WITH+10},{"burter",AM_BY,2,10,0,AM_SHOT},NO}},
{"Polvo de estrellas purificador + Cuentas con la familia Frío","Purifying Stardust + A Score With the Cold Clan",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"janemba",AM_BY,0,10,0,AM_WITH},{"cooler",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Danza y Potara a la vez + La danza de la fusión","Dance and Potara at Once + The Fusion Dance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogetto",AM_RIVAL,92,24,3,AM_WITH},{"vegetto",AM_RIVAL,-92,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Ojos de francotirador + Dos padres, dos destinos","Sniper's Eyes + Two Fathers, Two Fates",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"gohan",AM_RIVAL,-47,23,0,AM_OPEN},{"granolah",AM_RIVAL,102,24,5,AM_WITH+10},{"broly",AM_RIVAL,-102,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"Despertar del coloso + Viajero del tiempo","The Colossus Awakens + Time Traveller",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"hildegarn",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Valor infantil + Tropas del emperador","A Child's Courage + The Emperor's Troops",4,4,AM_AUTO|PF_HEAL|PF_STOCK,PF_HEAL,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"recoome",AM_RIVAL,-87,24,3,AM_WITH},{"guldo",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El silbido que lo derrota + Mercado de planetas","The Whistle That Beats Him + Planet Trade",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"slug",AM_RIVAL,117,24,5,AM_WITH+10},{"turles",AM_RIVAL,-117,24,5,AM_WITH+10},{"cooler",AM_BY,2,10,0,AM_SHOT},NO}},
{"Un talento desperdiciado + Más fuerte que un dios","Wasted Talent + Stronger Than a God",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"wiss",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Cola cortada + Guerreros de la Tierra","The Severed Tail + Earth's Warriors",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"gohan",AM_RIVAL,82,24,3,AM_WITH},{"yajirobe",AM_RIVAL,-82,24,3,AM_WITH},{"tenshinhan",AM_BY,1,12,0,AM_WITH+10},{"yamcha",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fusión de padre e hijo + Padre y maestro en uno","Father-Son Fusion + Father and Teacher in One",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"gokhan",AM_RIVAL,-57,23,0,AM_OPEN},{"goku",AM_RIVAL,112,24,5,AM_WITH+10},{"vegetto",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Nacidos del rencor + Tiranos del espacio","Born of a Grudge + Tyrants of Space",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"lychee",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El príncipe amable + Una siesta interrumpida","The Gentle Prince + An Interrupted Nap",4,4,AM_AUTO|PF_HEAL|PF_LAST,PF_HEAL,{
 {"goku",AM_RIVAL,77,24,3,AM_WITH},{"tarble",AM_RIVAL,-77,24,3,AM_WITH},{"goten",AM_BY,1,12,0,AM_WITH+10},{"bills",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Madre y entrenadora + Orgullo de la familia Satán","Mother and Trainer + Satan Family Pride",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"goten",AM_RIVAL,-52,23,0,AM_OPEN},{"milk",AM_RIVAL,107,24,5,AM_WITH+10},{"videl",AM_RIVAL,-107,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Postre para el ángel + Pagarás por todo","Dessert for the Angel + You'll Pay for It All",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"wiss",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerzas Especiales Ginyu + Orgullo renacido","Ginyu Force + Pride Reborn",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"guldo",AM_RIVAL,92,24,3,AM_WITH},{"jeice",AM_RIVAL,-92,24,3,AM_WITH},{"burter",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El combate soñado + Más fuerte que un dios","The Dream Match + Stronger Than a God",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"hit",AM_RIVAL,-47,23,0,AM_OPEN},{"vegetto",AM_RIVAL,102,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-102,24,5,AM_WITH+10},{"bills",AM_BY,2,10,0,AM_SHOT},NO}},
{"Amenaza inesperada + La danza de la fusión","Unexpected Threat + The Fusion Dance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"jiren",AM_BY,1,-18,0,AM_OPEN},{"kefla",AM_BY,0,10,0,AM_WITH},{"gogeta",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Más allá de los dioses + Camino de la destrucción","Beyond the Gods + Path of Destruction",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"jiren",AM_RIVAL,87,24,3,AM_WITH},{"wiss",AM_RIVAL,-87,24,3,AM_WITH},{"bills",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Justicia torcida + El Núcleo contra el cielo","Twisted Justice + The Core Against Heaven",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"jiren",AM_RIVAL,-62,23,0,AM_OPEN},{"zamas",AM_RIVAL,117,24,5,AM_WITH+10},{"hearts",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Discípulo del Kaio-shin + Pagarás por todo","Pupil of the Supreme Kai + You'll Pay for It All",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"kaiosama",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Potara de dos universos + Hermanos mayores y menores","Potara of Two Universes + Big and Little Brothers",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"kefla",AM_RIVAL,82,24,3,AM_WITH},{"vegetto",AM_RIVAL,-82,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Paliza en Namek + Corte limpio","The Namek Beating + A Clean Cut",4,4,AM_AUTO|PF_LAST|PF_BURN,PF_LAST,{
 {"krilin",AM_RIVAL,-57,23,0,AM_OPEN},{"recoome",AM_RIVAL,112,24,5,AM_WITH+10},{"guldo",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Rayo solar justiciero + Androides de hoy y de ayer","Solar Flare of Justice + Androids Old and New",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"krilin",AM_BY,1,-18,0,AM_OPEN},{"toppo",AM_BY,0,10,0,AM_WITH},{"gamma",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Consuegros + Los Grandes Saiyaman","The In-Laws + The Great Saiyamen",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"milk",AM_RIVAL,77,24,3,AM_WITH},{"satan",AM_RIVAL,-77,24,3,AM_WITH},{"videl",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fisión espiritual + Ganar tiempo","Spirit Fission + Buying Time",4,4,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"moro",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"buu",AM_RIVAL,-107,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Sangre namek corrupta + Mercado de planetas","Corrupt Namekian Blood + Planet Trade",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"slug",AM_BY,0,10,0,AM_WITH},{"turles",AM_BY,0,-10,0,AM_WITH},{"cooler",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Guerreros caídos + Kikoho final","Fallen Warriors + Final Tri-Beam",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"raditz",AM_RIVAL,92,24,3,AM_WITH},{"yamcha",AM_RIVAL,-92,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"tenshinhan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Combate en casa de Kaio + Demasiado rápido","Fight at King Kai's + Too Fast",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"recoome",AM_RIVAL,-47,23,0,AM_OPEN},{"yamcha",AM_RIVAL,102,24,5,AM_WITH+10},{"jeice",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Banquete del campeón + Pagarás por todo","The Champion's Banquet + You'll Pay for It All",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"satan",AM_BY,1,-18,0,AM_OPEN},{"wiss",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Vida de montaña + Lección de la Tortuga","Mountain Life + Turtle Lesson",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"tenshinhan",AM_RIVAL,87,24,3,AM_WITH},{"yajirobe",AM_RIVAL,-87,24,3,AM_WITH},{"yamcha",AM_BY,1,12,0,AM_WITH+10},{"roshi",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Patrulla del tiempo + Experimento saiyan","Time Patrol + Saiyan Experiment",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"towa",AM_RIVAL,-62,23,0,AM_OPEN},{"trunks",AM_RIVAL,117,24,5,AM_WITH+10},{"fuu",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"La espada de la esperanza + Un aliado incómodo","The Sword of Hope + An Awkward Ally",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"trunks",AM_BY,1,-18,0,AM_OPEN},{"zamas",AM_BY,0,10,0,AM_WITH},{"hearts",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Corte por la espalda + Guerreros de la Tierra","A Cut From Behind + Earth's Warriors",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"vegeta",AM_RIVAL,82,24,3,AM_WITH},{"yajirobe",AM_RIVAL,-82,24,3,AM_WITH},{"tenshinhan",AM_BY,1,12,0,AM_WITH+10},{"yamcha",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Reservas de la Tierra + Escuelas rivales","Earth's Reserves + Rival Schools",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"yajirobe",AM_RIVAL,-57,23,0,AM_OPEN},{"yamcha",AM_RIVAL,112,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-112,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Los androides de Gero + Matrimonio imparable","Gero's Androids + Unstoppable Couple",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"16",AM_BY,1,-18,0,AM_OPEN},{"17",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los androides de Gero + Defensores de la Tierra","Gero's Androids + Defenders of Earth",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"16",AM_RIVAL,77,24,3,AM_WITH},{"18",AM_RIVAL,-77,24,3,AM_WITH},{"17",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Protege la vida que amo + Ráfaga de energía infinita","Protect the Life I Loved + Infinite Energy Barrage",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"16",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"18",AM_RIVAL,-107,24,5,AM_WITH+10},{"17",AM_BY,2,10,0,AM_SHOT},NO}},
{"Objetivo: Goku + Ráfaga de energía infinita","Target: Goku + Infinite Energy Barrage",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"16",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Reparado con cariño + Defensa del Palacio","Repaired With Care + Lookout Defence",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"16",AM_RIVAL,92,24,3,AM_WITH},{"krilin",AM_RIVAL,-92,24,3,AM_WITH},{"18",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Vigilantes silenciosos + El terror del futuro","Silent Watchers + Terror of the Future",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"16",AM_RIVAL,-47,23,0,AM_OPEN},{"piccolo",AM_RIVAL,102,24,5,AM_WITH+10},{"18",AM_RIVAL,-102,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Protector de la naturaleza + Ráfaga de energía infinita","Protector of Nature + Infinite Energy Barrage",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"16",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orgullo y calma + Ráfaga de energía infinita","Pride and Calm + Infinite Energy Barrage",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"16",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"18",AM_BY,1,12,0,AM_WITH+10},{"17",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Androides de otro mundo + Todos dulces","Androids of Another World + All Turned to Sweets",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"18",AM_RIVAL,-62,23,0,AM_OPEN},{"arale",AM_RIVAL,117,24,5,AM_WITH+10},{"buu",AM_RIVAL,-117,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Moda y puñetazos + Orgullo del abuelo","Fashion and Fists + Grandpa's Pride",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"bra",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Empollón y prodigio + Banquete del campeón","Bookworm and Prodigy + The Champion's Banquet",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"arale",AM_RIVAL,82,24,3,AM_WITH},{"gohan",AM_RIVAL,-82,24,3,AM_WITH},{"satan",AM_BY,1,12,0,AM_WITH+10},{"bills",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Genkidama saiyan + Los alumnos de Goku","Saiyan Spirit Bomb + Goku's Pupils",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"baby",AM_RIVAL,-57,23,0,AM_OPEN},{"goku",AM_RIVAL,112,24,5,AM_WITH+10},{"uub",AM_RIVAL,-112,24,5,AM_WITH+10},{"pan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Parásito tsufuru + Los dos elegidos","Tuffle Parasite + The Two Chosen Ones",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"baby",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Atrevimiento divino + La batalla definitiva","Divine Cheek + The Ultimate Battle",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"bills",AM_RIVAL,77,24,3,AM_WITH},{"gotenks",AM_RIVAL,-77,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"broly",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Contrato con un dios + Un aliado incómodo","Contract With a God + An Awkward Ally",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bills",AM_RIVAL,-52,23,0,AM_OPEN},{"hit",AM_RIVAL,107,24,5,AM_WITH+10},{"jiren",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Destrucción angelical + Fiesta del campeón","Angelic Destruction + The Champion's Party",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bills",AM_BY,1,-18,0,AM_OPEN},{"wiss",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La ira contra los piratas + Hilos de energía","Rage Against the Pirates + Psycho Threads",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"bojack",AM_RIVAL,92,24,3,AM_WITH},{"gohan",AM_RIVAL,-92,24,3,AM_WITH},{"bido",AM_BY,1,12,0,AM_WITH+10},{"zangya",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Amigos de la familia + Orgullo del abuelo","Friends of the Family + Grandpa's Pride",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bra",AM_RIVAL,-47,23,0,AM_OPEN},{"goten",AM_RIVAL,102,24,5,AM_WITH+10},{"pan",AM_RIVAL,-102,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Nueva generación + Combate enmascarado","New Generation + Masked Match",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"bra",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO}},
{"De compras con el campeón + Niñera namekiana","Shopping With the Champion + Namekian Nanny",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bra",AM_RIVAL,87,24,3,AM_WITH},{"satan",AM_RIVAL,-87,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Furia del Infierno + El único testigo","Fury of Hell + The Only Witness",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-62,23,0,AM_OPEN},{"janemba",AM_RIVAL,117,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"El más rápido del universo + Fuerzas Especiales Ginyu","The Fastest in the Universe + Ginyu Force",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"burter",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"ginyu",AM_BY,0,-10,0,AM_WITH},{"jeice",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orgullo renacido + Fuerzas Especiales Ginyu","Pride Reborn + Ginyu Force",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"burter",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"guldo",AM_BY,0,-10,0,AM_WITH},{"recoome",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La otra mitad + Ataque kamikaze de los fantasmas","The Other Half + Super Ghost Kamikaze Attack",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"buu",AM_RIVAL,77,24,3,AM_WITH},{"uub",AM_RIVAL,-77,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Caramelo invencible + Entrenamiento en la Habitación","Invincible Candy + Time Chamber Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"buu",AM_RIVAL,-52,23,0,AM_OPEN},{"vegetto",AM_RIVAL,107,24,5,AM_WITH+10},{"gotenks",AM_RIVAL,-107,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Bondad de Majin + Fiesta del campeón","Majin Kindness + The Champion's Party",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanas del Universo 6 + Lección del Universo 7","Universe 6 Sisters + Lesson of Universe 7",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"caulifla",AM_RIVAL,92,24,3,AM_WITH},{"kale",AM_RIVAL,-92,24,3,AM_WITH},{"cabba",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Mercado de planetas + Fantasmas guerreros","Planet Trade + Ghost Warriors",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cooler",AM_RIVAL,-47,23,0,AM_OPEN},{"turles",AM_RIVAL,102,24,5,AM_WITH+10},{"lychee",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Su mejor capitán + Fuerzas Especiales Ginyu","His Best Captain + Ginyu Force",4,4,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"ginyu",AM_BY,0,10,0,AM_WITH},{"guldo",AM_BY,0,-10,0,AM_WITH},{"jeice",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Revuelta en el Infierno + La danza de la fusión","Riot in Hell + The Fusion Dance",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_RIVAL,87,24,3,AM_WITH},{"janemba",AM_RIVAL,-87,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tiranía inmortal + El Núcleo contra el cielo","Immortal Tyranny + The Core Against Heaven",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,-62,23,0,AM_OPEN},{"zamas",AM_RIVAL,117,24,5,AM_WITH+10},{"hearts",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Juego sucio + Campeones del Universo 6","Dirty Play + Universe 6 Champions",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"frost",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"cabba",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Equipo de Champa + Alianza del Torneo del Poder","Champa's Team + Tournament of Power Alliance",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"frost",AM_RIVAL,82,24,3,AM_WITH},{"hit",AM_RIVAL,-82,24,3,AM_WITH},{"freezer",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Impostor descubierto + Lección del Universo 7","Impostor Unmasked + Lesson of Universe 7",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"frost",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"cabba",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Justicia sin capa + Honor de guerreros","Justice Without a Cape + Warriors' Honour",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gamma",AM_BY,1,-18,0,AM_OPEN},{"jiren",AM_BY,0,10,0,AM_WITH},{"toppo",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Héroes de la televisión + Tía de acero","Television Heroes + Aunt of Steel",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"gamma",AM_RIVAL,77,24,3,AM_WITH},{"satan",AM_RIVAL,-77,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Años espiando + La Casa Tortuga","Years of Spying + Kame House",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"gero",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"yamcha",AM_RIVAL,-107,24,5,AM_WITH+10},{"18",AM_BY,2,10,0,AM_SHOT},NO}},
{"Caza en el laboratorio + Tregua para Trunks","Hunt at the Laboratory + A Truce for Trunks",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"gero",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"yamcha",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"¡Cambio de cuerpo! + Fuerzas Especiales Ginyu","Body Change! + Ginyu Force",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"ginyu",AM_RIVAL,92,24,3,AM_WITH},{"goku",AM_RIVAL,-92,24,3,AM_WITH},{"guldo",AM_BY,1,12,0,AM_WITH+10},{"jeice",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fuerzas Especiales Ginyu + Humillación en Namek","Ginyu Force + Humiliation on Namek",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"ginyu",AM_RIVAL,-47,23,0,AM_OPEN},{"jeice",AM_RIVAL,102,24,5,AM_WITH+10},{"recoome",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Justicia mestiza + El combate soñado","Mixed Justice + The Dream Match",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"zamas",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"vegetto",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Sincronía en el Torneo + Más fuerte que un dios","Tournament Timing + Stronger Than a God",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"hit",AM_RIVAL,-87,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"bills",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los deberes, lo primero + Madre e hija","Homework First + Mother and Daughter",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"milk",AM_RIVAL,117,24,5,AM_WITH+10},{"videl",AM_RIVAL,-117,24,5,AM_WITH+10},{"pan",AM_BY,2,10,0,AM_SHOT},NO}},
{"El Núcleo contra el cielo + La espada de la esperanza","The Core Against Heaven + The Sword of Hope",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"hearts",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Matrimonio Son + Madre e hija","The Son Couple + Mother and Daughter",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"milk",AM_RIVAL,-82,24,3,AM_WITH},{"videl",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Energía devorada + Dame tu energía","Devoured Energy + Give Me Your Energy",4,4,AM_AUTO|PF_LIFE|PF_HEAL,PF_LIFE,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"moro",AM_RIVAL,112,24,5,AM_WITH+10},{"broly",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Lluvia de corazones + Barrera y orgullo","Rain of Hearts + Barrier and Pride",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"ribrianne",AM_BY,0,10,0,AM_WITH},{"17",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerzas Especiales Ginyu + El más rápido del universo","Ginyu Force + The Fastest in the Universe",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"jeice",AM_RIVAL,-52,23,0,AM_OPEN},{"recoome",AM_RIVAL,107,24,5,AM_WITH+10},{"burter",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Orgullo renacido + Tropas del emperador","Pride Reborn + The Emperor's Troops",4,4,AM_AUTO|PF_FORCE|PF_STOCK,PF_FORCE,{
 {"jeice",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"guldo",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Mafuba contra el gris + Ráfaga de energía infinita","Containment Wave Against the Gray + Infinite Energy Barrage",4,4,AM_AUTO|PF_DRAIN|PF_KI,PF_DRAIN,{
 {"jiren",AM_RIVAL,92,24,3,AM_WITH},{"roshi",AM_RIVAL,-92,24,3,AM_WITH},{"17",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los últimos de la Tierra + Paz entre escuelas","The Last Ones on Earth + Peace Between Schools",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"krilin",AM_RIVAL,-47,23,0,AM_OPEN},{"yajirobe",AM_RIVAL,102,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-102,24,5,AM_WITH+10},{"roshi",AM_BY,2,10,0,AM_SHOT},NO}},
{"Namek arrasado + Sangre de élite","Namek Laid Waste + Elite Blood",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"moro",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Guerreros caídos + Sacrificio por Gohan","Fallen Warriors + Sacrifice for Gohan",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"raditz",AM_RIVAL,87,24,3,AM_WITH},{"tenshinhan",AM_RIVAL,-87,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Clones de clase baja + Soldados del rey","Low-Class Lookalikes + The King's Soldiers",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"raditz",AM_RIVAL,-62,23,0,AM_OPEN},{"turles",AM_RIVAL,117,24,5,AM_WITH+10},{"nappa",AM_RIVAL,-117,24,5,AM_WITH+10},{"bardock",AM_BY,2,10,0,AM_SHOT},NO}},
{"Glotones de la isla + Kikoho de rescate","The Island's Gluttons + Rescue Tri-Beam",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"roshi",AM_BY,1,-18,0,AM_OPEN},{"yajirobe",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Terror de película + Supernova devuelta","Movie Monsters + Supernova Returned",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"slug",AM_RIVAL,82,24,3,AM_WITH},{"turles",AM_RIVAL,-82,24,3,AM_WITH},{"cooler",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Entrenamiento divino + Fiesta del campeón","Divine Training + The Champion's Party",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"vegeta",AM_RIVAL,-57,23,0,AM_OPEN},{"wiss",AM_RIVAL,112,24,5,AM_WITH+10},{"goten",AM_RIVAL,-112,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Duelo de Potara + Rival para un dios","Potara Duel + A God's Rival",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"vegetto",AM_BY,1,-18,0,AM_OPEN},{"zamas",AM_BY,0,10,0,AM_WITH},{"gogeta",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rebelde y nieta + Androides de hoy y de ayer","Rebel and Granddaughter + Androids Old and New",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"17",AM_RIVAL,77,24,3,AM_WITH},{"pan",AM_RIVAL,-77,24,3,AM_WITH},{"gamma",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Autodestrucción protectora + Superhéroes","Protective Self-Destruct + Super Heroes",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"toppo",AM_RIVAL,107,24,5,AM_WITH+10},{"gamma",AM_RIVAL,-107,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"La niña más fuerte + Amigos del alma","The Strongest Little Girl + Best of Friends",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"arale",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerza de Villa Pingüino + Patrulleros de paso","Penguin Village Power + Passing Patrolmen",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"arale",AM_RIVAL,92,24,3,AM_WITH},{"krilin",AM_RIVAL,-92,24,3,AM_WITH},{"jaco",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Orgullo Majin + Escupitajo de piedra","Majin Pride + Stone Spit",4,4,AM_AUTO|PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"babidi",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"dabura",AM_RIVAL,-102,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Saiyans fuera de su tiempo + Poder reforzado","Saiyans Out of Time + Villainous Mode",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"towa",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Saiyans de clase baja + Orden de conquista","Low-Class Saiyans + Orders to Conquer",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"bardock",AM_RIVAL,87,24,3,AM_WITH},{"turles",AM_RIVAL,-87,24,3,AM_WITH},{"raditz",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Rival para un dios + Tiranía inmortal","A God's Rival + Immortal Tyranny",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bills",AM_RIVAL,-62,23,0,AM_OPEN},{"gogeta",AM_RIVAL,117,24,5,AM_WITH+10},{"zamas",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Viejo amigo de la familia + Tío y sobrina","An Old Family Friend + Uncle and Niece",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bra",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Niñera de guardia + Tío y sobrina","Nanny on Duty + Uncle and Niece",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bra",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"pan",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Herederos de la Corporación Cápsula + Tío y sobrina","Capsule Heirs + Uncle and Niece",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"bra",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"pan",AM_RIVAL,-112,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"La niña de sus ojos + Orgullo del abuelo","Daddy's Girl + Grandpa's Pride",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"bra",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Terror de película + Revuelta en el Infierno","Movie Monsters + Riot in Hell",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"broly",AM_RIVAL,77,24,3,AM_WITH},{"cooler",AM_RIVAL,-77,24,3,AM_WITH},{"janemba",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fuerza incalculable + Las dos fusiones","Immeasurable Strength + The Two Fusions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-52,23,0,AM_OPEN},{"jiren",AM_RIVAL,107,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO}},
{"Valor ante el monstruo + Tío y sobrina","Courage Before the Monster + Uncle and Niece",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Batalla en la Habitación + Una bolsa para la aldea","Time Chamber Battle + A Prize for the Village",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"buu",AM_RIVAL,92,24,3,AM_WITH},{"gotenks",AM_RIVAL,-92,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"satan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lección del Universo 7 + Lección de Vados","Lesson of Universe 7 + Vados' Lesson",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"cabba",AM_RIVAL,-47,23,0,AM_OPEN},{"goku",AM_RIVAL,102,24,5,AM_WITH+10},{"vados",AM_RIVAL,-102,24,5,AM_WITH+10},{"hit",AM_BY,2,10,0,AM_SHOT},NO}},
{"Campeones del Universo 6 + Lección a una berserker","Universe 6 Champions + Lesson for a Berserker",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"cabba",AM_BY,1,-18,0,AM_OPEN},{"hit",AM_BY,0,10,0,AM_WITH},{"kale",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Lección de Super Saiyan + Blue contra Potara","Super Saiyan Lesson + Blue Against Potara",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"caulifla",AM_RIVAL,87,24,3,AM_WITH},{"goku",AM_RIVAL,-87,24,3,AM_WITH},{"kefla",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La saiyan descarada + Celos de saiyan","The Cheeky Saiyan + Saiyan Jealousy",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"caulifla",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"kale",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El hermano olvidado + Honor ante el rey","The Forgotten Brother + Honour Before the King",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"cold",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Escupitajo de piedra + Impedir el despertar","Stone Spit + Stop the Awakening",4,4,AM_AUTO|PF_DRAIN|PF_LAST,PF_DRAIN,{
 {"dabura",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"babidi",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Impedir el despertar + Orgullo Majin","Stop the Awakening + Majin Pride",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"dabura",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"babidi",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"El último cerealiano + Asalto en Cereal","The Last Cerealian + Assault on Cereal",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"granolah",AM_BY,0,10,0,AM_WITH},{"macki",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tropas del emperador + Cometa púrpura","The Emperor's Troops + Purple Comet",4,4,AM_AUTO|PF_STOCK|PF_KI,PF_STOCK,{
 {"freezer",AM_RIVAL,77,24,3,AM_WITH},{"guldo",AM_RIVAL,-77,24,3,AM_WITH},{"burter",AM_BY,1,12,0,AM_WITH+10},{"jeice",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tropas del emperador + Cuerpos equivocados","The Emperor's Troops + Wrong Bodies",4,4,AM_AUTO|PF_STOCK|PF_DRAIN,PF_STOCK,{
 {"freezer",AM_RIVAL,-52,23,0,AM_OPEN},{"recoome",AM_RIVAL,107,24,5,AM_WITH+10},{"ginyu",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Agotar a Kefla + El combate soñado","Wearing Kefla Down + The Dream Match",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,92,24,3,AM_WITH},{"kefla",AM_RIVAL,-92,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"vegetto",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Honor de guerreros + Patrulla de la ciudad","Warriors' Honour + City Patrol",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_RIVAL,-47,23,0,AM_OPEN},{"toppo",AM_RIVAL,102,24,5,AM_WITH+10},{"gamma",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Contra los Heeter + Asalto en Cereal","Against the Heeters + Assault on Cereal",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"granolah",AM_BY,0,10,0,AM_WITH},{"macki",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tiempo detenido + Fuerzas Especiales Ginyu","Stopped Time + Ginyu Force",4,4,AM_AUTO|PF_DRAIN|PF_BURN,PF_DRAIN,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"guldo",AM_RIVAL,-87,24,3,AM_WITH},{"burter",AM_BY,1,12,0,AM_WITH+10},{"recoome",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Demasiado rápido + Fuerzas Especiales Ginyu","Too Fast + Ginyu Force",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"jeice",AM_RIVAL,117,24,5,AM_WITH+10},{"ginyu",AM_RIVAL,-117,24,5,AM_WITH+10},{"recoome",AM_BY,2,10,0,AM_SHOT},NO}},
{"Celos de saiyan + Barrera contra Potara","Saiyan Jealousy + Barrier Against Potara",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"kale",AM_BY,0,10,0,AM_WITH},{"kefla",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Choque de universos + Lección a una berserker","Clash of Universes + Lesson for a Berserker",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"kefla",AM_RIVAL,-82,24,3,AM_WITH},{"kale",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Entrenamiento divino + Más fuerte que un dios","Divine Training + Stronger Than a God",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"wiss",AM_RIVAL,112,24,5,AM_WITH+10},{"bills",AM_RIVAL,-112,24,5,AM_WITH+10},{"jiren",AM_BY,2,10,0,AM_SHOT},NO}},
{"El último alumno + Los deberes, lo primero","The Last Pupil + Homework First",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fantasmas de la Tortuga + La otra mitad","Turtle Ghosts + The Other Half",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"gotenks",AM_RIVAL,77,24,3,AM_WITH},{"krilin",AM_RIVAL,-77,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"buu",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fantasmas de la guardería + Una bolsa para la aldea","Nursery Ghosts + A Prize for the Village",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"gotenks",AM_RIVAL,-52,23,0,AM_OPEN},{"pan",AM_RIVAL,107,24,5,AM_WITH+10},{"uub",AM_RIVAL,-107,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Herederos del mañana + Ganar tiempo","Heirs of Tomorrow + Buying Time",4,4,AM_AUTO|PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"gotenks",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fusión de padres e hijos + La batalla definitiva","Fusion of Fathers and Sons + The Ultimate Battle",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gotenks",AM_RIVAL,92,24,3,AM_WITH},{"vegetto",AM_RIVAL,-92,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"broly",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Fuerzas Especiales Ginyu + Cuerpos equivocados","Ginyu Force + Wrong Bodies",4,4,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"guldo",AM_BY,1,-18,0,AM_OPEN},{"recoome",AM_BY,0,10,0,AM_WITH},{"ginyu",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Corte limpio + Tropas del emperador","A Clean Cut + The Emperor's Troops",4,4,AM_AUTO|PF_BURN|PF_STOCK,PF_BURN,{
 {"guldo",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"burter",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tiempo y fuerza + Cazar al veloz","Time and Strength + Catching the Swift One",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"hit",AM_RIVAL,-62,23,0,AM_OPEN},{"jiren",AM_RIVAL,117,24,5,AM_WITH+10},{"dyspo",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Lección a una berserker + Lección del Universo 7","Lesson for a Berserker + Lesson of Universe 7",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"kale",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"cabba",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Blue contra Potara + Las dos fusiones","Blue Against Potara + The Two Fusions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"kefla",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"vegetto",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Reclutamiento saiyan + Makankosappo decisivo","Saiyan Recruitment + Decisive Special Beam Cannon",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"nappa",AM_RIVAL,-57,23,0,AM_OPEN},{"turles",AM_RIVAL,112,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"El Árbol del Poder + Tiranos del espacio","The Tree of Might + Tyrants of Space",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"turles",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Béisbol del Universo 7 + El pacto de los veinte millones","Universe 7 Baseball + The Twenty Million Deal",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"videl",AM_RIVAL,77,24,3,AM_WITH},{"yamcha",AM_RIVAL,-77,24,3,AM_WITH},{"satan",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Androides de hoy y de ayer + Prueba de Zeno","Androids Old and New + Zeno's Exhibition",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"gamma",AM_RIVAL,107,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Compañeros del Universo 7 + Kikoho a Célula","Universe 7 Teammates + Tri-Beam on Cell",4,4,AM_AUTO|PF_KI|PF_LAST,PF_KI,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Androides de hoy y de ayer + Padrino de la Tortuga","Androids Old and New + Turtle Godfather",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"18",AM_RIVAL,-47,23,0,AM_OPEN},{"gamma",AM_RIVAL,102,24,5,AM_WITH+10},{"pan",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Encuentro en Villa Pingüino + Banquete del campeón","Penguin Village Meeting + The Champion's Banquet",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"arale",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"¡Eres muy fuerte! + Todos dulces","You're So Strong! + All Turned to Sweets",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"arale",AM_RIVAL,87,24,3,AM_WITH},{"satan",AM_RIVAL,-87,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"krilin",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"¡N'cha al príncipe! + Amigos del alma","N'cha to the Prince! + Best of Friends",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"arale",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"buu",AM_RIVAL,-117,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Soldados del rey + Orden de conquista","The King's Soldiers + Orders to Conquer",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"nappa",AM_BY,0,10,0,AM_WITH},{"raditz",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Padre e hijo de clase baja + Masenko por el maestro","Low-Class Father and Son + Masenko for the Master",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_RIVAL,82,24,3,AM_WITH},{"raditz",AM_RIVAL,-82,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Una siesta interrumpida + Un talento desperdiciado","An Interrupted Nap + Wasted Talent",4,4,AM_AUTO|PF_LAST|PF_KI,PF_LAST,{
 {"bills",AM_RIVAL,-57,23,0,AM_OPEN},{"goten",AM_RIVAL,112,24,5,AM_WITH+10},{"wiss",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"La batalla definitiva + Permiso del Otro Mundo","The Ultimate Battle + Leave From the Other World",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"gogeta",AM_BY,0,10,0,AM_WITH},{"janemba",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dos furias + Ataque kamikaze de los fantasmas","Two Furies + Super Ghost Kamikaze Attack",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,77,24,3,AM_WITH},{"pan",AM_RIVAL,-77,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Poder para mi padre + Kamehameha entre mundos","Power for My Father + Kamehameha Between Worlds",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"cooler",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"bojack",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Asesino a sueldo + Cazar al veloz","Hired Killer + Catching the Swift One",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"hit",AM_BY,0,10,0,AM_WITH},{"dyspo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orden de conquista + Reclutamiento saiyan","Orders to Conquer + Saiyan Recruitment",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"freezer",AM_RIVAL,92,24,3,AM_WITH},{"raditz",AM_RIVAL,-92,24,3,AM_WITH},{"nappa",AM_BY,1,12,0,AM_WITH+10},{"turles",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Patrulla de la ciudad + Prueba de Zeno","City Patrol + Zeno's Exhibition",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"gamma",AM_RIVAL,-47,23,0,AM_OPEN},{"krilin",AM_RIVAL,102,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-102,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Rescate de la guardería + Policía y campeón","Nursery Rescue + Officer and Champion",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"gamma",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El combate soñado + Un aliado incómodo","The Dream Match + An Awkward Ally",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"gogeta",AM_RIVAL,87,24,3,AM_WITH},{"jiren",AM_RIVAL,-87,24,3,AM_WITH},{"hearts",AM_BY,1,12,0,AM_WITH+10},{"freezer",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Juego dimensional + Terror de película","Dimensional Game + Movie Monsters",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"janemba",AM_RIVAL,117,24,5,AM_WITH+10},{"gogeta",AM_RIVAL,-117,24,5,AM_WITH+10},{"cooler",AM_BY,2,10,0,AM_SHOT},NO}},
{"Un solo codazo + Fuerzas Especiales Ginyu","One Elbow + Ginyu Force",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"recoome",AM_BY,0,10,0,AM_WITH},{"burter",AM_BY,0,-10,0,AM_WITH},{"ginyu",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El falso Super Saiyan + El Árbol del Poder","The False Super Saiyan + The Tree of Might",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"slug",AM_RIVAL,-82,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Intrusos en la historia + Impedir el despertar","Intruders in History + Stop the Awakening",4,4,AM_AUTO|PF_BURN|PF_LAST,PF_BURN,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"towa",AM_RIVAL,112,24,5,AM_WITH+10},{"dabura",AM_RIVAL,-112,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Maestro y heredero + Parásito tsufuru","Master and Heir + Tuffle Parasite",4,4,AM_AUTO|PF_KI|PF_LIFE,PF_KI,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"baby",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Permiso del Otro Mundo + La danza de la fusión","Leave From the Other World + The Fusion Dance",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"janemba",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Kienzan a traición + Entrenamiento de Kaio","Destructo Disc Ambush + King Kai's Training",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"krilin",AM_RIVAL,-52,23,0,AM_OPEN},{"nappa",AM_RIVAL,107,24,5,AM_WITH+10},{"saibaiman",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Kikoho final + Orden de conquista","Final Tri-Beam + Orders to Conquer",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"nappa",AM_BY,1,-18,0,AM_OPEN},{"tenshinhan",AM_BY,0,10,0,AM_WITH},{"raditz",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Guerreros caídos + Duelo de cálculo","Fallen Warriors + Battle of Sums",4,4,AM_AUTO|PF_LAST|PF_KI,PF_LAST,{
 {"nappa",AM_RIVAL,92,24,3,AM_WITH},{"yamcha",AM_RIVAL,-92,24,3,AM_WITH},{"chaoz",AM_BY,1,12,0,AM_WITH+10},{"krilin",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Makankosappo decisivo + Mercado de planetas","Decisive Special Beam Cannon + Planet Trade",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"piccolo",AM_RIVAL,-47,23,0,AM_OPEN},{"raditz",AM_RIVAL,102,24,5,AM_WITH+10},{"turles",AM_RIVAL,-102,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Humillación en Namek + Cometa púrpura","Humiliation on Namek + Purple Comet",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"recoome",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"burter",AM_BY,0,-10,0,AM_WITH},{"jeice",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Explosión final contra la destrucción + Justicia sin capa","Final Explosion Against Destruction + Justice Without a Cape",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"toppo",AM_RIVAL,87,24,3,AM_WITH},{"vegeta",AM_RIVAL,-87,24,3,AM_WITH},{"gamma",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Compañeros por un día + Androides de hoy y de ayer","Allies for a Day + Androids Old and New",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"18",AM_RIVAL,-62,23,0,AM_OPEN},{"jiren",AM_RIVAL,117,24,5,AM_WITH+10},{"gamma",AM_RIVAL,-117,24,5,AM_WITH+10},{"17",AM_BY,2,10,0,AM_SHOT},NO}},
{"Dos padres, dos destinos + Contra los Heeter","Two Fathers, Two Fates + Against the Heeters",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"broly",AM_BY,0,10,0,AM_WITH},{"granolah",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Dioses y guardianes + Fusión de padres e hijos","Gods and Guardians + Fusion of Fathers and Sons",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"bills",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"vegetto",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Leyenda y fantasmas + Orgullo del abuelo","Legend and Ghosts + Grandpa's Pride",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"broly",AM_RIVAL,-57,23,0,AM_OPEN},{"gotenks",AM_RIVAL,112,24,5,AM_WITH+10},{"pan",AM_RIVAL,-112,24,5,AM_WITH+10},{"satan",AM_BY,2,10,0,AM_SHOT},NO}},
{"El pequeño fantasma + Una bolsa para la aldea","The Little Ghost + A Prize for the Village",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"goten",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El único testigo + El Núcleo contra el cielo","The Only Witness + The Core Against Heaven",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,77,24,3,AM_WITH},{"gogeta",AM_RIVAL,-77,24,3,AM_WITH},{"hearts",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Orden de conquista + Makankosappo decisivo","Orders to Conquer + Decisive Special Beam Cannon",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_RIVAL,-52,23,0,AM_OPEN},{"nappa",AM_RIVAL,107,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-107,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Mercado de planetas + Máquina del rencor","Planet Trade + Grudge Machine",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"turles",AM_BY,0,10,0,AM_WITH},{"lychee",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Superhéroes + Orgullo de las Tropas","Super Heroes + Pride of the Troopers",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gamma",AM_RIVAL,92,24,3,AM_WITH},{"goku",AM_RIVAL,-92,24,3,AM_WITH},{"toppo",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Superhéroes + Autodestrucción protectora","Super Heroes + Protective Self-Destruct",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gamma",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-102,24,5,AM_WITH+10},{"17",AM_BY,2,10,0,AM_SHOT},NO}},
{"Las dos fusiones + Choque de universos","The Two Fusions + Clash of Universes",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"kefla",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El nieto saiyan + Sangre namek corrupta","The Saiyan Nephew + Corrupt Namekian Blood",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"turles",AM_RIVAL,-87,24,3,AM_WITH},{"slug",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los dos elegidos + Parásito tsufuru","The Two Chosen Ones + Tuffle Parasite",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"uub",AM_RIVAL,117,24,5,AM_WITH+10},{"baby",AM_RIVAL,-117,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"Prueba de Zeno + Cazar al veloz","Zeno's Exhibition + Catching the Swift One",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"toppo",AM_BY,0,10,0,AM_WITH},{"dyspo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Justicia divina + Rival para un dios","Divine Justice + A God's Rival",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"zamas",AM_RIVAL,-82,24,3,AM_WITH},{"gogeta",AM_BY,1,12,0,AM_WITH+10},{"bills",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Autógrafos para todos + Nueva generación de la Tierra","Autographs for All + Earth's New Generation",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"gotenks",AM_RIVAL,-57,23,0,AM_OPEN},{"satan",AM_RIVAL,112,24,5,AM_WITH+10},{"uub",AM_RIVAL,-112,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"Orgullo de las Tropas + Despertar ante un dios","Pride of the Troopers + Awakening Before a God",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"jiren",AM_BY,1,-18,0,AM_OPEN},{"toppo",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El siguiente de la fila + Fantasmas de la guardería","Next in Line + Nursery Ghosts",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"krilin",AM_RIVAL,77,24,3,AM_WITH},{"uub",AM_RIVAL,-77,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Sacrificio por Gohan + Guerreros caídos","Sacrifice for Gohan + Fallen Warriors",4,4,AM_AUTO|PF_FORCE|PF_LAST,PF_FORCE,{
 {"nappa",AM_RIVAL,-52,23,0,AM_OPEN},{"piccolo",AM_RIVAL,107,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-107,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"Los alumnos de Goku + Ataque kamikaze de los fantasmas","Goku's Pupils + Super Ghost Kamikaze Attack",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"gotenks",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fuerza y estrategia + Fantasmas de la guardería","Strength and Strategy + Nursery Ghosts",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"piccolo",AM_RIVAL,92,24,3,AM_WITH},{"uub",AM_RIVAL,-92,24,3,AM_WITH},{"gotenks",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lección de la Tortuga + Los últimos de la Tierra","Turtle Lesson + The Last Ones on Earth",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"roshi",AM_RIVAL,-47,23,0,AM_OPEN},{"yamcha",AM_RIVAL,102,24,5,AM_WITH+10},{"yajirobe",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Una bolsa para la aldea + Fantasmas de la Tortuga","A Prize for the Village + Turtle Ghosts",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"satan",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"gotenks",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Estrellas de la televisión + Venganza en la Torre de Karin","Television Stars + Revenge at Korin Tower",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"satan",AM_RIVAL,87,24,3,AM_WITH},{"yamcha",AM_RIVAL,-87,24,3,AM_WITH},{"tao",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Defensa de los campos + Todos dulces","Defence of the Fields + All Turned to Sweets",4,4,AM_AUTO|PF_KI|PF_LIFE,PF_KI,{
 {"tenshinhan",AM_RIVAL,-62,23,0,AM_OPEN},{"trunks",AM_RIVAL,117,24,5,AM_WITH+10},{"buu",AM_RIVAL,-117,24,5,AM_WITH+10},{"18",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tregua para Trunks + Años espiando","A Truce for Trunks + Years of Spying",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"trunks",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Saiyans sin planeta + Nacidos del rencor","Saiyans Without a Planet + Born of a Grudge",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"turles",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"lychee",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Nuevo rival + Parásito tsufuru","A New Rival + Tuffle Parasite",4,4,AM_AUTO|PF_FORCE|PF_LIFE,PF_FORCE,{
 {"uub",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"baby",AM_RIVAL,-112,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"Todos dulces + La niña más fuerte","All Turned to Sweets + The Strongest Little Girl",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"buu",AM_BY,0,10,0,AM_WITH},{"arale",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Kikoho a Célula + Ganar tiempo","Tri-Beam on Cell + Buying Time",4,4,AM_AUTO|PF_LAST|PF_DRAIN,PF_LAST,{
 {"18",AM_RIVAL,77,24,3,AM_WITH},{"tenshinhan",AM_RIVAL,-77,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Las chicas del Torneo + Discípulos de la Tortuga","The Tournament Girls + Turtle School Pupils",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"18",AM_RIVAL,-52,23,0,AM_OPEN},{"videl",AM_RIVAL,107,24,5,AM_WITH+10},{"yamcha",AM_RIVAL,-107,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"La Casa Tortuga + Tutor de la familia","Kame House + The Family Tutor",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rabia frente a un dios + Fusión de padres e hijos","Rage Before a God + Fusion of Fathers and Sons",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bills",AM_RIVAL,-47,23,0,AM_OPEN},{"broly",AM_RIVAL,102,24,5,AM_WITH+10},{"gotenks",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO}},
{"Banquete del campeón + Un talento desperdiciado","The Champion's Banquet + Wasted Talent",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"bills",AM_BY,1,-18,0,AM_OPEN},{"satan",AM_BY,0,10,0,AM_WITH},{"wiss",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El llanto que lo despertó + Orgullo de la familia Satán","The Cry That Woke Him + Satan Family Pride",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"broly",AM_RIVAL,87,24,3,AM_WITH},{"goten",AM_RIVAL,-87,24,3,AM_WITH},{"videl",AM_BY,1,12,0,AM_WITH+10},{"satan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"¡Truco barato! + Madre e hija","Cheap Trick! + Mother and Daughter",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"broly",AM_RIVAL,-62,23,0,AM_OPEN},{"satan",AM_RIVAL,117,24,5,AM_WITH+10},{"videl",AM_RIVAL,-117,24,5,AM_WITH+10},{"pan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Fusión contra leyenda + Entrenamiento en la Habitación","Fusion Against Legend + Time Chamber Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"gotenks",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Makankosappo al escuadrón + Un solo golpe","Beam Cannon at the Squad + A Single Blow",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cooler",AM_RIVAL,82,24,3,AM_WITH},{"piccolo",AM_RIVAL,-82,24,3,AM_WITH},{"dore",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cuentas con la familia Frío + Fantasmas guerreros","A Score With the Cold Clan + Ghost Warriors",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"lychee",AM_RIVAL,-112,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Reyes de dos mundos + Cortado por la mitad","Kings of Two Worlds + Cut in Half",4,4,AM_AUTO|PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"dabura",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"babidi",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Bajo el control de la M + Mente limpia","Under the M + A Clean Mind",4,4,AM_AUTO|PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"dabura",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"babidi",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Superhéroes + Explosión final contra la destrucción","Super Heroes + Final Explosion Against Destruction",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gamma",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"toppo",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"La danza de la fusión + Fusión sobre fusión","The Fusion Dance + Fusion Over Fusion",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"gogetto",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ataque kamikaze de los fantasmas + El siguiente de la fila","Super Ghost Kamikaze Attack + Next in Line",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"goten",AM_RIVAL,-47,23,0,AM_OPEN},{"gotenks",AM_RIVAL,102,24,5,AM_WITH+10},{"uub",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Nueva generación de la Tierra + Hermanos mayores y menores","Earth's New Generation + Big and Little Brothers",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"gotenks",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Entrenamiento en la Habitación + Una bolsa para la aldea","Time Chamber Training + A Prize for the Village",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"gotenks",AM_RIVAL,87,24,3,AM_WITH},{"piccolo",AM_RIVAL,-87,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"satan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Invasores saiyans + Kikoho de rescate","Saiyan Invaders + Rescue Tri-Beam",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"nappa",AM_RIVAL,-62,23,0,AM_OPEN},{"raditz",AM_RIVAL,117,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-117,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Madre e hija + Dame tu energía","Mother and Daughter + Give Me Your Energy",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"broly",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Invasores saiyans + El recuerdo de una madre","Saiyan Invaders + A Mother's Memory",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"raditz",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"gine",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Maestros de otra época + Venganza en la Torre de Karin","Masters of Another Age + Revenge at Korin Tower",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"roshi",AM_RIVAL,-57,23,0,AM_OPEN},{"satan",AM_RIVAL,112,24,5,AM_WITH+10},{"tao",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Viaje pendiente + Cuerpo robado","A Trip to Come + Stolen Body",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"trunks",AM_BY,1,-18,0,AM_OPEN},{"uub",AM_BY,0,10,0,AM_WITH},{"baby",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Una familia extraña + La niña de sus ojos","An Odd Family + Daddy's Girl",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"trunks",AM_RIVAL,77,24,3,AM_WITH},{"vegetto",AM_RIVAL,-77,24,3,AM_WITH},{"bra",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El terror del futuro + Reparado con cariño","Terror of the Future + Repaired With Care",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"trunks",AM_RIVAL,107,24,5,AM_WITH+10},{"16",AM_RIVAL,-107,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Combate enmascarado + De compras con el campeón","Masked Match + Shopping With the Champion",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"goten",AM_BY,0,10,0,AM_WITH},{"bra",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tía de acero + Niñera de guardia","Aunt of Steel + Nanny on Duty",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"18",AM_RIVAL,92,24,3,AM_WITH},{"pan",AM_RIVAL,-92,24,3,AM_WITH},{"bra",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La Casa Tortuga + Guerreros de la Tierra","Kame House + Earth's Warriors",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"18",AM_RIVAL,-47,23,0,AM_OPEN},{"roshi",AM_RIVAL,102,24,5,AM_WITH+10},{"tenshinhan",AM_RIVAL,-102,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"La última rebeldía + Deseo sin límite","The Last Defiance + Limitless Wish",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"gas",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Rival para un dios + Justicia torcida","A God's Rival + Twisted Justice",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"bills",AM_RIVAL,87,24,3,AM_WITH},{"vegetto",AM_RIVAL,-87,24,3,AM_WITH},{"zamas",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Amigos del alma + Las chicas del Torneo","Best of Friends + The Tournament Girls",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"buu",AM_RIVAL,-62,23,0,AM_OPEN},{"satan",AM_RIVAL,117,24,5,AM_WITH+10},{"videl",AM_RIVAL,-117,24,5,AM_WITH+10},{"18",AM_BY,2,10,0,AM_SHOT},NO}},
{"El viejo maestro lucha + Impostor descubierto","The Old Master Fights + Impostor Unmasked",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"frost",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El terror del campeón + Androides de otro mundo","Terror of the Champion + Androids of Another World",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"freezer",AM_RIVAL,82,24,3,AM_WITH},{"satan",AM_RIVAL,-82,24,3,AM_WITH},{"arale",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El Ejército vuelve + Makankosappo decisivo","The Army Returns + Decisive Special Beam Cannon",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"freezer",AM_RIVAL,-57,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,112,24,5,AM_WITH+10},{"raditz",AM_RIVAL,-112,24,5,AM_WITH+10},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tirano contra Potara + Justicia mestiza","Tyrant Against Potara + Mixed Justice",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"gogeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Superhéroes + Barrera imposible","Super Heroes + Impossible Barrier",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"gamma",AM_RIVAL,77,24,3,AM_WITH},{"piccolo",AM_RIVAL,-77,24,3,AM_WITH},{"jiren",AM_BY,1,12,0,AM_WITH+10},{"17",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Masenko por el maestro + Alumnos de Kaio","Masenko for the Master + King Kai's Pupils",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_RIVAL,-52,23,0,AM_OPEN},{"nappa",AM_RIVAL,107,24,5,AM_WITH+10},{"chaoz",AM_RIVAL,-107,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"Primera lección de vuelo + Los deberes, lo primero","First Flying Lesson + Homework First",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Defensa imposible + Androides de hoy y de ayer","Impossible Defence + Androids Old and New",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"jiren",AM_RIVAL,92,24,3,AM_WITH},{"piccolo",AM_RIVAL,-92,24,3,AM_WITH},{"gamma",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El combate soñado + Blue contra Potara","The Dream Match + Blue Against Potara",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"jiren",AM_RIVAL,-47,23,0,AM_OPEN},{"vegetto",AM_RIVAL,102,24,5,AM_WITH+10},{"kefla",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Patrulla de la ciudad + El pequeño fantasma","City Patrol + The Little Ghost",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"krilin",AM_BY,1,-18,0,AM_OPEN},{"videl",AM_BY,0,10,0,AM_WITH},{"buu",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fe en la fusión + La niña de sus ojos","Faith in the Fusion + Daddy's Girl",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"piccolo",AM_RIVAL,87,24,3,AM_WITH},{"vegetto",AM_RIVAL,-87,24,3,AM_WITH},{"bra",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Tutor de la familia + El pequeño fantasma","The Family Tutor + The Little Ghost",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"piccolo",AM_RIVAL,-62,23,0,AM_OPEN},{"videl",AM_RIVAL,117,24,5,AM_WITH+10},{"buu",AM_RIVAL,-117,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"Defensa de la Tierra + Orgullo de la familia Satán","Defence of the Earth + Satan Family Pride",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Equipo del torneo + El pequeño fantasma","Tournament Team + The Little Ghost",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"trunks",AM_RIVAL,82,24,3,AM_WITH},{"videl",AM_RIVAL,-82,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Barrera imposible + Blue contra Potara","Impossible Barrier + Blue Against Potara",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"17",AM_RIVAL,-57,23,0,AM_OPEN},{"jiren",AM_RIVAL,112,24,5,AM_WITH+10},{"kefla",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Cuñados + Vigilantes silenciosos","Brothers-in-Law + Silent Watchers",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"16",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El encargo del dios + Empollón y prodigio","The God's Errand + Bookworm and Prodigy",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"bills",AM_RIVAL,77,24,3,AM_WITH},{"freezer",AM_RIVAL,-77,24,3,AM_WITH},{"arale",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Más fuerte que un dios + Tiranía inmortal","Stronger Than a God + Immortal Tyranny",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bills",AM_RIVAL,-52,23,0,AM_OPEN},{"jiren",AM_RIVAL,107,24,5,AM_WITH+10},{"zamas",AM_RIVAL,-107,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Pesadilla rosa + Fuerza de Villa Pingüino","Pink Nightmare + Penguin Village Power",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"freezer",AM_BY,0,10,0,AM_WITH},{"arale",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanos del clan Frío + Nacidos del rencor","Cold Clan Brothers + Born of a Grudge",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"cooler",AM_RIVAL,92,24,3,AM_WITH},{"freezer",AM_RIVAL,-92,24,3,AM_WITH},{"lychee",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"La danza de la fusión + Gravedad contra fuerza","The Fusion Dance + Gravity Against Strength",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gogeta",AM_RIVAL,-47,23,0,AM_OPEN},{"goku",AM_RIVAL,102,24,5,AM_WITH+10},{"hearts",AM_RIVAL,-102,24,5,AM_WITH+10},{"jiren",AM_BY,2,10,0,AM_SHOT},NO}},
{"Padre y maestro en uno + Blue contra Potara","Father and Teacher in One + Blue Against Potara",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"kefla",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanos de sangre + Reclutamiento saiyan","Blood Brothers + Saiyan Recruitment",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"raditz",AM_RIVAL,-87,24,3,AM_WITH},{"turles",AM_BY,1,12,0,AM_WITH+10},{"nappa",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Suegro despistado + Ki robado","The Absent-Minded In-Law + Stolen Energy",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"videl",AM_RIVAL,117,24,5,AM_WITH+10},{"spopovich",AM_RIVAL,-117,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Pequeños Kamehameha + Los alumnos de Goku","Little Kamehamehas + Goku's Pupils",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"pan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ataque kamikaze de los fantasmas + La otra mitad","Super Ghost Kamikaze Attack + The Other Half",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"gotenks",AM_RIVAL,82,24,3,AM_WITH},{"trunks",AM_RIVAL,-82,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"buu",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Padrino de la Tortuga + Androides de hoy y de ayer","Turtle Godfather + Androids Old and New",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"krilin",AM_RIVAL,-57,23,0,AM_OPEN},{"pan",AM_RIVAL,112,24,5,AM_WITH+10},{"gamma",AM_RIVAL,-112,24,5,AM_WITH+10},{"17",AM_BY,2,10,0,AM_SHOT},NO}},
{"Élite saiyan + Entrenamiento de Kaio","Saiyan Elite + King Kai's Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"nappa",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"saibaiman",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Defensa del Palacio + Guerreros caídos","Lookout Defence + Fallen Warriors",4,4,AM_AUTO|PF_BURN|PF_LAST,PF_BURN,{
 {"piccolo",AM_RIVAL,77,24,3,AM_WITH},{"tenshinhan",AM_RIVAL,-77,24,3,AM_WITH},{"raditz",AM_BY,1,12,0,AM_WITH+10},{"yamcha",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Paz entre escuelas + Corte por la espalda","Peace Between Schools + A Cut From Behind",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"roshi",AM_RIVAL,-52,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,107,24,5,AM_WITH+10},{"yajirobe",AM_RIVAL,-107,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Padres de familia + El pequeño fantasma","Family People + The Little Ghost",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"vegeta",AM_RIVAL,92,24,3,AM_WITH},{"videl",AM_RIVAL,-92,24,3,AM_WITH},{"buu",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Trampa del Universo 7 + Destruir el laboratorio","Universe 7 Trap + Destroy the Laboratory",4,4,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"17",AM_RIVAL,-47,23,0,AM_OPEN},{"freezer",AM_RIVAL,102,24,5,AM_WITH+10},{"gero",AM_RIVAL,-102,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Todos dulces + ¡N'cha al príncipe!","All Turned to Sweets + N'cha to the Prince!",4,4,AM_AUTO|PF_LIFE|PF_FORCE,PF_LIFE,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"arale",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Los Grandes Saiyaman + Matrimonio Son","The Great Saiyamen + The Son Couple",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"videl",AM_RIVAL,117,24,5,AM_WITH+10},{"milk",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tiempo contra orgullo + Velocidad del Orgullo","Time Against Pride + Speed of Pride",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"hit",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"dyspo",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Respeto al viejo maestro + Reservas de la Tierra","Respect for the Old Master + Earth's Reserves",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"roshi",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"yajirobe",AM_BY,1,12,0,AM_WITH+10},{"yamcha",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Orgullo de dos escuelas + Los últimos de la Tierra","Pride of Two Schools + The Last Ones on Earth",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"tenshinhan",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"yajirobe",AM_RIVAL,-112,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Defensores de la Tierra + Protector de la naturaleza","Defenders of Earth + Protector of Nature",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"16",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Universo 7 a la fuerza + Caza en el laboratorio","Universe 7 by Force + Hunt at the Laboratory",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"18",AM_RIVAL,77,24,3,AM_WITH},{"freezer",AM_RIVAL,-77,24,3,AM_WITH},{"gero",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lazo de sangre saiyan + Poder reforzado","Saiyan Bloodline + Villainous Mode",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"bardock",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"mira",AM_RIVAL,-107,24,5,AM_WITH+10},{"broly",AM_BY,2,10,0,AM_SHOT},NO}},
{"Príncipe y soldado + El recuerdo de una madre","Prince and Soldier + A Mother's Memory",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"bardock",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"gine",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Radar en peligro + Orgullo Majin","Radar in Danger + Majin Pride",4,4,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"buu",AM_RIVAL,92,24,3,AM_WITH},{"trunks",AM_RIVAL,-92,24,3,AM_WITH},{"babidi",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Supernova devuelta + Fantasmas guerreros","Supernova Returned + Ghost Warriors",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"cooler",AM_RIVAL,-47,23,0,AM_OPEN},{"goku",AM_RIVAL,102,24,5,AM_WITH+10},{"lychee",AM_RIVAL,-102,24,5,AM_WITH+10},{"turles",AM_BY,2,10,0,AM_SHOT},NO}},
{"El precio del potencial + Entrenamiento divino","The Price of Potential + Divine Training",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"jiren",AM_BY,0,10,0,AM_WITH},{"wiss",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Más de ocho mil + Alumnos de Kaio","Over Eight Thousand + King Kai's Pupils",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"nappa",AM_RIVAL,117,24,5,AM_WITH+10},{"chaoz",AM_RIVAL,-117,24,5,AM_WITH+10},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO}},
{"La misma cara + Fantasmas guerreros","The Same Face + Ghost Warriors",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"turles",AM_BY,0,10,0,AM_WITH},{"lychee",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tío y sobrina + Parásito tsufuru","Uncle and Niece + Tuffle Parasite",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"goten",AM_RIVAL,82,24,3,AM_WITH},{"pan",AM_RIVAL,-82,24,3,AM_WITH},{"baby",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Discípulos de la Tortuga + Entrenamiento de Kaio","Turtle School Pupils + King Kai's Training",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"krilin",AM_RIVAL,-57,23,0,AM_OPEN},{"yamcha",AM_RIVAL,112,24,5,AM_WITH+10},{"saibaiman",AM_RIVAL,-112,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Orgullo del abuelo + Herederos de la Corporación Cápsula","Grandpa's Pride + Capsule Heirs",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"satan",AM_BY,0,10,0,AM_WITH},{"bra",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El hijo del demonio y el maestro + Juego sucio","Demon's Son and the Master + Dirty Play",4,4,AM_AUTO|PF_BURN,PF_BURN,{
 {"piccolo",AM_RIVAL,77,24,3,AM_WITH},{"roshi",AM_RIVAL,-77,24,3,AM_WITH},{"frost",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Orgullo de la familia Satán + Matrimonio Son","Satan Family Pride + The Son Couple",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"satan",AM_RIVAL,-52,23,0,AM_OPEN},{"videl",AM_RIVAL,107,24,5,AM_WITH+10},{"milk",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"El pacto de los veinte millones + Niñera de guardia","The Twenty Million Deal + Nanny on Duty",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"satan",AM_BY,0,10,0,AM_WITH},{"bra",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Despertar ante un dios + Príncipes de los saiyans","Awakening Before a God + Saiyan Princes",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"bills",AM_RIVAL,92,24,3,AM_WITH},{"gohan",AM_RIVAL,-92,24,3,AM_WITH},{"tarble",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El demonio legendario + Instinto saiyan primitivo","The Legendary Demon + Primal Saiyan Instinct",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_RIVAL,-47,23,0,AM_OPEN},{"trunks",AM_RIVAL,102,24,5,AM_WITH+10},{"cumber",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Ganar tiempo + Orgullo Majin","Buying Time + Majin Pride",4,4,AM_AUTO|PF_DRAIN|PF_FORCE,PF_DRAIN,{
 {"buu",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"babidi",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Hermanos mayores y menores + Los alumnos de Goku","Big and Little Brothers + Goku's Pupils",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_RIVAL,87,24,3,AM_WITH},{"gotenks",AM_RIVAL,-87,24,3,AM_WITH},{"uub",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Kamehameha padre e hija + Parásito tsufuru","Father-Daughter Kamehameha + Tuffle Parasite",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"gohan",AM_RIVAL,-62,23,0,AM_OPEN},{"pan",AM_RIVAL,117,24,5,AM_WITH+10},{"baby",AM_RIVAL,-117,24,5,AM_WITH+10},{"goten",AM_BY,2,10,0,AM_SHOT},NO}},
{"Nieto de la Tortuga + Consuegros","Grandson of the Turtle + The In-Laws",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"roshi",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Asesino y guerrero + Justicia veloz","Assassin and Warrior + Swift Justice",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_RIVAL,82,24,3,AM_WITH},{"hit",AM_RIVAL,-82,24,3,AM_WITH},{"dyspo",AM_BY,1,12,0,AM_WITH+10},{"jiren",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Niñera namekiana + Herederos de la Corporación Cápsula","Namekian Nanny + Capsule Heirs",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"bra",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"La nieta de Kakarot + Parásito tsufuru","Kakarot's Granddaughter + Tuffle Parasite",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"pan",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"baby",AM_BY,1,12,0,AM_WITH+10},{"goten",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El campeón juvenil + Moda y puñetazos","The Junior Champion + Fashion and Fists",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"satan",AM_RIVAL,-52,23,0,AM_OPEN},{"trunks",AM_RIVAL,107,24,5,AM_WITH+10},{"bra",AM_RIVAL,-107,24,5,AM_WITH+10},{"18",AM_BY,2,10,0,AM_SHOT},NO}},
{"El poder de los Potara + Fusión sobre fusión","Power of the Potara + Fusion Over Fusion",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"vegeta",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"gogetto",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Kamehameha de los tres Son + Amistad con Namek","Three Sons' Kamehameha + Friendship With Namek",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"broly",AM_RIVAL,92,24,3,AM_WITH},{"gohan",AM_RIVAL,-92,24,3,AM_WITH},{"granolah",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Dame tu energía + Contra los Heeter","Give Me Your Energy + Against the Heeters",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"broly",AM_RIVAL,-47,23,0,AM_OPEN},{"piccolo",AM_RIVAL,102,24,5,AM_WITH+10},{"granolah",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Un aliado incómodo + Cazar al veloz","An Awkward Ally + Catching the Swift One",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"jiren",AM_BY,0,10,0,AM_WITH},{"dyspo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Maestro del Palacio + Moda y puñetazos","Lookout Teacher + Fashion and Fists",4,4,AM_AUTO|PF_KI,PF_KI,{
 {"goten",AM_RIVAL,87,24,3,AM_WITH},{"piccolo",AM_RIVAL,-87,24,3,AM_WITH},{"bra",AM_BY,1,12,0,AM_WITH+10},{"18",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Lección de la Tortuga + Cola cortada","Turtle Lesson + The Severed Tail",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"krilin",AM_RIVAL,-62,23,0,AM_OPEN},{"roshi",AM_RIVAL,117,24,5,AM_WITH+10},{"yajirobe",AM_RIVAL,-117,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"El terror del futuro + Protege la vida que amo","Terror of the Future + Protect the Life I Loved",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"16",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Camino de la destrucción + El príncipe amable","Path of Destruction + The Gentle Prince",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"bills",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"tarble",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Rabia manipulada + Fisión espiritual","Manipulated Rage + Spirit Fission",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"broly",AM_RIVAL,-57,23,0,AM_OPEN},{"freezer",AM_RIVAL,112,24,5,AM_WITH+10},{"moro",AM_RIVAL,-112,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"¡Freezer, no lo hagas! + Campeones del Otro Mundo","Frieza, Don't! + Other World Champions",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"krilin",AM_BY,0,10,0,AM_WITH},{"paikuhan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Fiesta del campeón + Abuela y nieta","The Champion's Party + Grandmother and Granddaughter",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"goten",AM_RIVAL,77,24,3,AM_WITH},{"satan",AM_RIVAL,-77,24,3,AM_WITH},{"milk",AM_BY,1,12,0,AM_WITH+10},{"pan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El orgullo no se rinde + Velocidad del Orgullo","Pride Never Yields + Speed of Pride",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"jiren",AM_RIVAL,-52,23,0,AM_OPEN},{"vegeta",AM_RIVAL,107,24,5,AM_WITH+10},{"dyspo",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Viaje por las estrellas + Parásito tsufuru","Trip Through the Stars + Tuffle Parasite",4,4,AM_AUTO|PF_KI|PF_LIFE,PF_KI,{
 {"pan",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"baby",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Ráfaga de energía infinita + Caza en el laboratorio","Infinite Energy Barrage + Hunt at the Laboratory",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"17",AM_RIVAL,92,24,3,AM_WITH},{"18",AM_RIVAL,-92,24,3,AM_WITH},{"gero",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Barrera y orgullo + Reparado con cariño","Barrier and Pride + Repaired With Care",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"17",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"16",AM_RIVAL,-102,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Compañeros del Universo 7 + Reparado con cariño","Universe 7 Teammates + Repaired With Care",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"18",AM_BY,1,-18,0,AM_OPEN},{"gohan",AM_BY,0,10,0,AM_WITH},{"16",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Defensa del Palacio + Protege la vida que amo","Lookout Defence + Protect the Life I Loved",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"18",AM_RIVAL,87,24,3,AM_WITH},{"piccolo",AM_RIVAL,-87,24,3,AM_WITH},{"16",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"El poder de los Potara + Instinto saiyan primitivo","Power of the Potara + Primal Saiyan Instinct",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"vegetto",AM_BY,0,10,0,AM_WITH},{"cumber",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Policía y campeón + Patrulleros de paso","Officer and Champion + Passing Patrolmen",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"krilin",AM_RIVAL,82,24,3,AM_WITH},{"satan",AM_RIVAL,-82,24,3,AM_WITH},{"jaco",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Guardianes de la cápsula + Los androides de Gero","Guardians of the Capsule + Gero's Androids",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"krilin",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"16",AM_RIVAL,-112,24,5,AM_WITH+10},{"18",AM_BY,2,10,0,AM_SHOT},NO}},
{"Terapia del campeón + Amigos de la familia","The Champion's Therapy + Friends of the Family",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"piccolo",AM_BY,1,-18,0,AM_OPEN},{"satan",AM_BY,0,10,0,AM_WITH},{"bra",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Vieja rivalidad por Bulma + Entrenamiento de Kaio","Old Rivalry Over Bulma + King Kai's Training",4,4,AM_AUTO|PF_BURN|PF_KI,PF_BURN,{
 {"vegeta",AM_RIVAL,77,24,3,AM_WITH},{"yamcha",AM_RIVAL,-77,24,3,AM_WITH},{"saibaiman",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Compañeros del Universo 7 + Protector de la naturaleza","Universe 7 Teammates + Protector of Nature",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"17",AM_RIVAL,-52,23,0,AM_OPEN},{"gohan",AM_RIVAL,107,24,5,AM_WITH+10},{"16",AM_RIVAL,-107,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Ataque de los mejores amigos + El príncipe amable","Best Friends' Attack + The Gentle Prince",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"trunks",AM_BY,0,10,0,AM_WITH},{"tarble",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Matrimonio imparable + Orgullo y calma","Unstoppable Couple + Pride and Calm",4,4,AM_AUTO|PF_HEAL,PF_HEAL,{
 {"18",AM_RIVAL,92,24,3,AM_WITH},{"krilin",AM_RIVAL,-92,24,3,AM_WITH},{"16",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Cortado en pedazos + Cuentas con la familia Frío","Cut to Pieces + A Score With the Cold Clan",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,-47,23,0,AM_OPEN},{"trunks",AM_RIVAL,102,24,5,AM_WITH+10},{"cold",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"El secreto del Delivery Boy + Trampa en el Torneo","The Delivery Boy's Secret + Tournament Trap",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"satan",AM_BY,0,10,0,AM_WITH},{"spopovich",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Kamehameha en familia + Hermanastros","Family Kamehameha + Half-Brothers",4,4,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"goten",AM_RIVAL,-87,24,3,AM_WITH},{"xicor",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Rivales del Torneo + Sadismo a toda velocidad","Tournament Rivals + Full-Speed Sadism",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"jiren",AM_RIVAL,117,24,5,AM_WITH+10},{"dyspo",AM_RIVAL,-117,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Tarde de parque prometida + El hijo desconocido","The Promised Park Trip + The Unknown Son",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goten",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"xicor",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Batalla de dioses + Los saiyans amables","Battle of Gods + The Gentle Saiyans",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"bills",AM_RIVAL,82,24,3,AM_WITH},{"goku",AM_RIVAL,-82,24,3,AM_WITH},{"tarble",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Pagarás por todo + Revuelta en el Infierno","You'll Pay for It All + Riot in Hell",4,4,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"buu",AM_RIVAL,-57,23,0,AM_OPEN},{"vegeta",AM_RIVAL,112,24,5,AM_WITH+10},{"janemba",AM_RIVAL,-112,24,5,AM_WITH+10},{"freezer",AM_BY,2,10,0,AM_SHOT},NO}},
{"Viejos rivales del desierto + Caza en el laboratorio","Old Desert Rivals + Hunt at the Laboratory",4,4,AM_AUTO|PF_KI|PF_BURN,PF_KI,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"yamcha",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El orgullo y la mentira + Patrulleros de paso","Pride and the Lie + Passing Patrolmen",4,4,AM_AUTO|PF_HEAL|PF_KI,PF_HEAL,{
 {"satan",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"jaco",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Kamehameha de los hermanos + El príncipe amable","Brothers' Kamehameha + The Gentle Prince",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"gohan",AM_RIVAL,-52,23,0,AM_OPEN},{"goten",AM_RIVAL,107,24,5,AM_WITH+10},{"tarble",AM_RIVAL,-107,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Últimos del Universo 7 + Creador traicionado","Last of Universe 7 + Betrayed Creator",4,4,AM_AUTO|PF_KI|PF_DRAIN,PF_KI,{
 {"17",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Revancha pendiente + La saiyan descarada","A Rematch Owed + The Cheeky Saiyan",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"18",AM_RIVAL,92,24,3,AM_WITH},{"goku",AM_RIVAL,-92,24,3,AM_WITH},{"caulifla",AM_BY,1,12,0,AM_WITH+10},{"vegeta",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Brazo roto, orgullo roto + Destruir el laboratorio","Broken Arm, Broken Pride + Destroy the Laboratory",4,4,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"18",AM_RIVAL,-47,23,0,AM_OPEN},{"vegeta",AM_RIVAL,102,24,5,AM_WITH+10},{"gero",AM_RIVAL,-102,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Kamehameha de abuelo y nieta + Parásito tsufuru","Grandpa's Kamehameha + Tuffle Parasite",4,4,AM_AUTO|PF_HEAL|PF_LIFE,PF_HEAL,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"pan",AM_BY,0,10,0,AM_WITH},{"baby",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tensión en el Palacio + Relevo en Namek","Lookout Guard + Relief on Namek",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"krilin",AM_RIVAL,87,24,3,AM_WITH},{"piccolo",AM_RIVAL,-87,24,3,AM_WITH},{"nail",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Consejo de guerra + Orgullo Majin","Council of War + Majin Pride",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"piccolo",AM_RIVAL,-62,23,0,AM_OPEN},{"trunks",AM_RIVAL,117,24,5,AM_WITH+10},{"babidi",AM_RIVAL,-117,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Duelo de segunda forma + Relevo en Namek","Second Form Duel + Relief on Namek",4,4,AM_AUTO|PF_BURN|PF_HEAL,PF_BURN,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"nail",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"El verdadero campeón + Trampa en el Torneo","The True Champion + Tournament Trap",4,4,AM_AUTO|PF_HEAL|PF_BURN,PF_HEAL,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"satan",AM_RIVAL,112,24,5,AM_WITH+10},{"spopovich",AM_RIVAL,-112,24,5,AM_WITH+10},{"krilin",AM_BY,2,10,0,AM_SHOT},NO}},
{"Sangre de élite + Instinto saiyan primitivo","Elite Blood + Primal Saiyan Instinct",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"broly",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"cumber",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Tregua en Namek + Campeones del Otro Mundo","Truce on Namek + Other World Champions",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"krilin",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"paikuhan",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Saiyans sin límite + Patrulla del tiempo","Limitless Saiyans + Time Patrol",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"broly",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"mira",AM_RIVAL,-107,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Rabia infantil + Relevo en Namek","A Child's Rage + Relief on Namek",4,4,AM_AUTO|PF_FORCE|PF_HEAL,PF_FORCE,{
 {"freezer",AM_BY,1,-18,0,AM_OPEN},{"gohan",AM_BY,0,10,0,AM_WITH},{"nail",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Entrenamiento de media saiyans + Defensa de la ciudad","Half-Saiyan Training + Defence of the City",4,4,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"gohan",AM_RIVAL,-47,23,0,AM_OPEN},{"trunks",AM_RIVAL,102,24,5,AM_WITH+10},{"tapion",AM_RIVAL,-102,24,5,AM_WITH+10},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO}},
{"Destello padre e hijo + Kamehameha contra el odio","Father-Son Galick Gun + Kamehameha Against Hate",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"trunks",AM_BY,1,-18,0,AM_OPEN},{"vegeta",AM_BY,0,10,0,AM_WITH},{"hatchiyack",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Kamehameha de la escuela Tortuga + Cita en el Otro Mundo","Turtle School Kamehameha + Meeting in the Other World",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goku",AM_RIVAL,87,24,3,AM_WITH},{"krilin",AM_RIVAL,-87,24,3,AM_WITH},{"paikuhan",AM_BY,1,12,0,AM_WITH+10},{"gohan",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Los rivales de Goku + El namekiano definitivo","Goku's Rivals + The Ultimate Namekian",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"piccolo",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_RIVAL,117,24,5,AM_WITH+10},{"gast",AM_RIVAL,-117,24,5,AM_WITH+10},{"goku",AM_BY,2,10,0,AM_SHOT},NO}},
{"Masenko del maestro + Tres habilidades robadas","Master's Masenko + Three Stolen Skills",4,4,AM_AUTO|PF_BURN|PF_LIFE,PF_BURN,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"seven",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orgullo roto + Honor ante el rey","Broken Pride + Honour Before the King",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"freezer",AM_RIVAL,82,24,3,AM_WITH},{"vegeta",AM_RIVAL,-82,24,3,AM_WITH},{"cold",AM_BY,1,12,0,AM_WITH+10},{"goku",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Viajero del tiempo + Hermanastros","Time Traveller + Half-Brothers",4,4,AM_AUTO|PF_KI|PF_FORCE,PF_KI,{
 {"goku",AM_RIVAL,-57,23,0,AM_OPEN},{"trunks",AM_RIVAL,112,24,5,AM_WITH+10},{"xicor",AM_RIVAL,-112,24,5,AM_WITH+10},{"gohan",AM_BY,2,10,0,AM_SHOT},NO}},
{"Rivales de siempre + Cinco contra el odio","Lifelong Rivals + Five Against Hate",4,4,AM_AUTO|PF_BURN|PF_FORCE,PF_BURN,{
 {"goku",AM_BY,1,-18,0,AM_OPEN},{"piccolo",AM_BY,0,10,0,AM_WITH},{"hatchiyack",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Orgullo contra Célula + Cinco contra el odio","Pride Against Cell + Five Against Hate",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"gohan",AM_RIVAL,77,24,3,AM_WITH},{"vegeta",AM_RIVAL,-77,24,3,AM_WITH},{"hatchiyack",AM_BY,1,12,0,AM_WITH+10},{"piccolo",AM_BY,0,-9,8,AM_SHOT+10},NO}},
{"Alianza del Torneo del Poder + La espada que no bastó","Tournament of Power Alliance + The Sword Was Not Enough",4,4,AM_AUTO|PF_FORCE|PF_DRAIN,PF_FORCE,{
 {"freezer",AM_RIVAL,-52,23,0,AM_OPEN},{"goku",AM_RIVAL,107,24,5,AM_WITH+10},{"cold",AM_RIVAL,-107,24,5,AM_WITH+10},{"trunks",AM_BY,2,10,0,AM_SHOT},NO}},
{"Kamehameha padre e hijo + Discípulo del Kaio-shin","Father-Son Kamehameha + Pupil of the Supreme Kai",4,4,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"gohan",AM_BY,1,-18,0,AM_OPEN},{"goku",AM_BY,0,10,0,AM_WITH},{"kaiosama",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO}},
{"Destello Final Kamehameha + La espada del héroe","Final Kamehameha + The Hero's Sword",4,4,AM_AUTO|PF_FORCE,PF_FORCE,{
 {"goku",AM_RIVAL,92,24,3,AM_WITH},{"vegeta",AM_RIVAL,-92,24,3,AM_WITH},{"tapion",AM_BY,1,12,0,AM_WITH+10},{"trunks",AM_BY,0,-9,8,AM_SHOT+10},NO}},
/* (the widest) */
{"Cumbre del Cielo","Summit of the Heavens",4,0,AM_AUTO|PF_FORCE|PF_HEAL,PF_HEAL,{
 {"*kaios",AM_RIVAL,62,23,0,AM_OPEN},{"*kaios",AM_RIVAL,-62,23,0,AM_OPEN},{"*angeles",AM_RIVAL,117,24,5,AM_WITH+10},{"*destructores",AM_RIVAL,-117,24,5,AM_WITH+10},{"*destructores",AM_BY,2,10,0,AM_SHOT}}},
{"Kakumei Total","Total Revolution",4,0,AM_AUTO|PF_FORCE|PF_LAST,PF_FORCE,{
 {"*kakumei",AM_BY,1,18,0,AM_OPEN},{"*kakumei",AM_BY,1,-18,0,AM_OPEN},{"*kakumei",AM_BY,0,10,0,AM_WITH},{"*kakumei",AM_BY,0,-10,0,AM_WITH},{"*kakumei",AM_BY,-3,8,9,AM_SHOT}}},
{"Otra Esperanza Total","A Whole New Hope",4,0,AM_AUTO|PF_LAST|PF_HEAL,PF_LAST,{
 {"*hope",AM_RIVAL,157,22,0,AM_OPEN},{"*hope",AM_RIVAL,82,24,3,AM_WITH},{"*hope",AM_RIVAL,-82,24,3,AM_WITH},{"*hope",AM_BY,1,12,0,AM_WITH+10},{"*hope",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Realidades Alteradas","Altered Realities",4,0,AM_AUTO|PF_KI|PF_FORCE,PF_FORCE,{
 {"*what",AM_RIVAL,57,23,0,AM_OPEN},{"*what",AM_RIVAL,-57,23,0,AM_OPEN},{"*what",AM_RIVAL,112,24,5,AM_WITH+10},{"*what",AM_RIVAL,-112,24,5,AM_WITH+10},{"*what",AM_BY,2,10,0,AM_SHOT}}},
{"Choque de Multiversos","Clash of Multiverses",4,0,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"*multiverso",AM_BY,1,18,0,AM_OPEN},{"*multiverso",AM_BY,1,-18,0,AM_OPEN},{"*multiverso",AM_BY,0,10,0,AM_WITH},{"*multiverso",AM_BY,0,-10,0,AM_WITH},{"*multiverso",AM_BY,-3,8,9,AM_SHOT}}},
{"Fusiones Desatadas","Fusions Unleashed",4,0,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"*fusiones",AM_RIVAL,152,22,0,AM_OPEN},{"*fusiones",AM_RIVAL,77,24,3,AM_WITH},{"*fusiones",AM_RIVAL,-77,24,3,AM_WITH},{"*fusiones",AM_BY,1,12,0,AM_WITH+10},{"*fusiones",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Dioses de la Destrucción","Gods of Destruction",4,0,AM_AUTO|PF_FORCE|PF_BURN,PF_BURN,{
 {"*destructores",AM_RIVAL,52,23,0,AM_OPEN},{"*destructores",AM_RIVAL,-52,23,0,AM_OPEN},{"*destructores",AM_RIVAL,107,24,5,AM_WITH+10},{"*destructores",AM_RIVAL,-107,24,5,AM_WITH+10},{"*destructores",AM_BY,2,10,0,AM_SHOT}}},
{"Armonía de los Ángeles","Harmony of the Angels",4,0,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"*angeles",AM_BY,1,18,0,AM_OPEN},{"*angeles",AM_BY,1,-18,0,AM_OPEN},{"*angeles",AM_BY,0,10,0,AM_WITH},{"*angeles",AM_BY,0,-10,0,AM_WITH},{"*angeles",AM_BY,-3,8,9,AM_SHOT}}},
{"Camada del Dragón","Brood of the Dragon",4,0,AM_AUTO|PF_BURN|PF_DRAIN,PF_BURN,{
 {"*dragones",AM_RIVAL,167,22,0,AM_OPEN},{"*dragones",AM_RIVAL,92,24,3,AM_WITH},{"*dragones",AM_RIVAL,-92,24,3,AM_WITH},{"*dragones",AM_BY,1,12,0,AM_WITH+10},{"*dragones",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Rebelión de las Máquinas","Rise of the Machines",4,0,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"*artificiales",AM_RIVAL,47,23,0,AM_OPEN},{"*artificiales",AM_RIVAL,-47,23,0,AM_OPEN},{"*artificiales",AM_RIVAL,102,24,5,AM_WITH+10},{"*artificiales",AM_RIVAL,-102,24,5,AM_WITH+10},{"*artificiales",AM_BY,2,10,0,AM_SHOT}}},
{"Era del Hielo","Ice Age",4,0,AM_AUTO|PF_FORCE|PF_DRAIN,PF_DRAIN,{
 {"*clanfrio",AM_BY,1,18,0,AM_OPEN},{"*clanfrio",AM_BY,1,-18,0,AM_OPEN},{"*clanfrio",AM_BY,0,10,0,AM_WITH},{"*clanfrio",AM_BY,0,-10,0,AM_WITH},{"*clanfrio",AM_BY,-3,8,9,AM_SHOT}}},
{"Cónclave Namekiano","Namekian Conclave",4,0,AM_AUTO|PF_HEAL|PF_FORCE,PF_HEAL,{
 {"*namekianos",AM_RIVAL,162,22,0,AM_OPEN},{"*namekianos",AM_RIVAL,87,24,3,AM_WITH},{"*namekianos",AM_RIVAL,-87,24,3,AM_WITH},{"*namekianos",AM_BY,1,12,0,AM_WITH+10},{"*namekianos",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Guerreras del Multiverso","Warrior Women of the Multiverse",4,0,AM_AUTO|PF_KI|PF_HEAL,PF_KI,{
 {"*guerreras",AM_RIVAL,62,23,0,AM_OPEN},{"*guerreras",AM_RIVAL,-62,23,0,AM_OPEN},{"*guerreras",AM_RIVAL,117,24,5,AM_WITH+10},{"*guerreras",AM_RIVAL,-117,24,5,AM_WITH+10},{"*guerreras",AM_BY,2,10,0,AM_SHOT}}},
{"Ejército Imperial Completo","The Whole Imperial Army",4,0,AM_AUTO|PF_STOCK|PF_BURN,PF_STOCK,{
 {"*soldado",AM_BY,1,18,0,AM_OPEN},{"*soldado",AM_BY,1,-18,0,AM_OPEN},{"*ginyus",AM_BY,0,10,0,AM_WITH},{"*ginyus",AM_BY,0,-10,0,AM_WITH},{"*clanfrio",AM_BY,-3,8,9,AM_SHOT}}},
{"Guerreros Z al Completo","Z Fighters Assemble",4,0,AM_AUTO|PF_LAST|PF_FORCE,PF_LAST,{
 {"*guerrerosz",AM_RIVAL,157,22,0,AM_OPEN},{"*guerrerosz",AM_RIVAL,82,24,3,AM_WITH},{"*guerrerosz",AM_RIVAL,-82,24,3,AM_WITH},{"*guerrerosz",AM_BY,1,12,0,AM_WITH+10},{"*guerrerosz",AM_BY,0,-9,8,AM_SHOT+10}}},
{"Ejército de Saiyajins","March of the Saiyans",4,0,AM_AUTO|PF_FORCE|PF_BURN,PF_FORCE,{
 {"*saiyans",AM_RIVAL,57,23,0,AM_OPEN},{"*saiyans",AM_RIVAL,-57,23,0,AM_OPEN},{"*saiyans",AM_RIVAL,112,24,5,AM_WITH+10},{"*saiyans",AM_RIVAL,-112,24,5,AM_WITH+10},{"*saiyans",AM_BY,2,10,0,AM_SHOT}}},
{"Alianza del Mal Absoluto","Alliance of Absolute Evil",4,0,AM_AUTO|PF_FORCE|PF_BURN,PF_BURN,{
 {"*malvados",AM_BY,1,18,0,AM_OPEN},{"*malvados",AM_BY,1,-18,0,AM_OPEN},{"*malvados",AM_BY,0,10,0,AM_WITH},{"*malvados",AM_BY,0,-10,0,AM_WITH},{"*malvados",AM_BY,-3,8,9,AM_SHOT}}},
{"Batalla Campal del Torneo","Tournament Free-for-All",4,0,AM_AUTO|PF_FORCE|PF_KI,PF_FORCE,{
 {"*torneo",AM_RIVAL,152,22,0,AM_OPEN},{"*torneo",AM_RIVAL,77,24,3,AM_WITH},{"*torneo",AM_RIVAL,-77,24,3,AM_WITH},{"*torneo",AM_BY,1,12,0,AM_WITH+10},{"*torneo",AM_BY,0,-9,8,AM_SHOT+10}}},
/* -- trios -- */
{"Trío de Ases de la Revolución","Aces of the Revolution",3,3,PF_FORCE|PF_LAST,0,{
 {"goku kakumei",AM_RIVAL,53,22,0,AM_OPEN},{"vegeta kakumei",AM_RIVAL,-53,22,0,AM_WITH},{"gohan kakumei",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Maestros de la Revolución","Veterans of the Revolution",3,3,PF_KI|PF_HEAL,0,{
 {"krilin kakumei",AM_BY,0,10,0,AM_WITH},{"yamcha kakumei",AM_BY,0,-10,0,AM_WITH},{"tenshinhan kakumei",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Última Esperanza","A New Hope",3,3,PF_LAST|PF_HEAL,0,{
 {"goten hope",AM_RIVAL,165,21,0,AM_OPEN},{"krilin hope",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan hope",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Guerreros del Otro Mundo","Warriors From Other World",3,3,PF_FORCE|PF_LAST,0,{
 {"vegeta hope",AM_RIVAL,-56,23,0,AM_OPEN},{"trunks hope",AM_BY,0,-10,4,AM_WITH},{"piccolo hope",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Legión Majin","Majin Legion",3,3,PF_BURN|PF_DRAIN,0,{
 {"dabura hope",AM_RIVAL,77,23,0,AM_OPEN},{"bojack hope",AM_RIVAL,-77,23,1,AM_WITH},{"janemba hope",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Trío Daima","Daima Trio",3,3,PF_KI|PF_FORCE,0,{
 {"goku daima",AM_BY,0,11,0,AM_WITH},{"vegeta daima",AM_BY,0,-11,0,AM_WITH},{"glorio",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trío Blue","Blue Trio",3,3,PF_FORCE|PF_BURN,0,{
 {"goku blue",AM_RIVAL,159,19,0,AM_OPEN},{"vegeta blue",AM_RIVAL,74,23,6,AM_WITH+5},{"vegetto blue/gogeta blue",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Cuarto Nivel","Fourth Level",3,3,PF_FORCE|PF_LAST,0,{
 {"goku saiyajin 4 -blue -instinto",AM_RIVAL,-50,24,0,AM_OPEN},{"vegeta saiyajin 4 -blue",AM_BY,0,-11,5,AM_WITH},{"gohan saiyajin 4/vegetto saiyajin 4/gogeta saiyajin 4",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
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
/* round 201 */
{"Familia Son al Completo","The Son Family",3,3,PF_HEAL|PF_LAST,0,{
 {"goku -ni -nino",AM_RIVAL,71,24,0,AM_OPEN},{"milk",AM_RIVAL,-71,24,2,AM_WITH},{"gohan -futuro/goten",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Tres Generaciones","Three Generations",3,3,PF_HEAL|PF_LAST,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"gohan -futuro -ni -nino",AM_BY,0,-9,0,AM_WITH},{"pan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Cuatro Estrellas de Familia","Like Father, Like Sons",3,3,PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,153,20,0,AM_OPEN},{"raditz",AM_RIVAL,68,24,7,AM_WITH+5},{"goku",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Reencuentro de la Clase Baja","Low-Class Reunion",3,3,PF_HEAL|PF_LAST,0,{
 {"bardock",AM_RIVAL,-44,25,0,AM_OPEN},{"gine",AM_BY,0,-12,6,AM_WITH},{"raditz/goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Alumnos del Maestro Tortuga","The Turtle Hermit and His Pupils",3,3,PF_KI|PF_HEAL,0,{
 {"roshi",AM_RIVAL,65,22,0,AM_OPEN},{"krilin",AM_RIVAL,-65,22,0,AM_WITH},{"goku/yamcha",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Gran Torneo de Artes Marciales","World Martial Arts Tournament",3,3,PF_KI|PF_STOCK,0,{
 {"goku ni/goku nino",AM_BY,0,10,0,AM_WITH},{"krilin/yamcha",AM_BY,0,-10,0,AM_WITH},{"tenshinhan/nam/chaoz",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Escuela de la Grulla al Completo","Full Crane School",3,3,PF_DRAIN|PF_BURN,0,{
 {"tao",AM_RIVAL,177,21,0,AM_OPEN},{"tenshinhan",AM_RIVAL,92,25,8,AM_WITH+5},{"chaoz",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Kikoho de Apoyo","Tri-Beam Support",3,3,PF_DRAIN|PF_LAST,0,{
 {"chaoz",AM_RIVAL,-38,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Defensa contra los Saiyajins","Saiyan Saga Defense",3,3,PF_LAST|PF_HEAL,0,{
 {"piccolo",AM_RIVAL,59,23,0,AM_OPEN},{"krilin",AM_RIVAL,-59,23,1,AM_WITH},{"gohan ni/gohan nino",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Batalla Final de Namek","Final Battle on Namek",3,3,PF_FORCE|PF_LAST,0,{
 {"piccolo",AM_BY,0,11,0,AM_WITH},{"gohan",AM_BY,0,-11,0,AM_WITH},{"goku -ni -nino",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trío Saiyajin Invasor","Saiyan Invaders",3,3,PF_FORCE|PF_BURN,0,{
 {"raditz",AM_RIVAL,171,19,0,AM_OPEN},{"nappa",AM_RIVAL,86,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Príncipe, Guerrero y Emperador","Prince, Warrior and Emperor",3,3,PF_LAST|PF_DRAIN,0,{
 {"vegeta",AM_RIVAL,-62,24,0,AM_OPEN},{"goku -ni -nino",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"La Casa Real de Vegeta","Royal House of Vegeta",3,3,PF_FORCE|PF_LAST,0,{
 {"tarble",AM_RIVAL,53,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,24,2,AM_WITH},{"rey vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Familia Cápsula","Capsule Family",3,3,PF_HEAL|PF_LAST,0,{
 {"bra",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Padres e Hijos contra Broly","Fathers and Sons",3,3,PF_FORCE|PF_LAST,0,{
 {"goten",AM_RIVAL,165,20,0,AM_OPEN},{"trunks ni/trunks nino",AM_RIVAL,80,24,7,AM_WITH+5},{"gohan -futuro/krilin",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Travesura a Tres Bandas","Triple Mischief",3,3,PF_KI|PF_STOCK,0,{
 {"goten",AM_RIVAL,-56,25,0,AM_OPEN},{"trunks ni/trunks nino",AM_BY,0,-12,6,AM_WITH},{"gotenks/pan/videl",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Niños bajo Vigilancia","Kids Under Watch",3,3,PF_KI|PF_HEAL,0,{
 {"goten",AM_RIVAL,77,22,0,AM_OPEN},{"trunks ni/trunks nino",AM_RIVAL,-77,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Androides Rebeldes","Rebel Androids",3,3,PF_BURN|PF_STOCK,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"16",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"La Perfección de Cell","The Perfection of Cell",3,3,PF_LIFE|PF_FORCE,0,{
 {"17",AM_RIVAL,159,21,0,AM_OPEN},{"18",AM_RIVAL,74,25,8,AM_WITH+5},{"cell",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Salvar el Futuro","Save the Future",3,3,PF_LAST|PF_FORCE,0,{
 {"gohan futuro",AM_RIVAL,-50,23,0,AM_OPEN},{AM_FUTURE,AM_BY,0,-10,4,AM_WITH},{"future mai/goku/vegeta/piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Cruzada contra Zamas","Crusade Against Zamas",3,3,PF_FORCE|PF_LAST,0,{
 {AM_FUTURE,AM_RIVAL,71,23,0,AM_OPEN},{"goku",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta/vegetto",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Liga Anti-Buu","Anti-Buu League",3,3,PF_HEAL|PF_LAST,0,{
 {"satan",AM_BY,0,11,0,AM_WITH},{"majin buu -super -kid -pura",AM_BY,0,-11,0,AM_WITH},{"goku/vegeta/gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Invasión de Babidi","Babidi Invasion",3,3,PF_BURN|PF_DRAIN,0,{
 {"pui/yakon",AM_RIVAL,153,19,0,AM_OPEN},{"dabura",AM_RIVAL,68,23,6,AM_WITH+5},{"babidi/buu/vegeta majin",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Un Buu, Muchas Caras","One Buu, Many Faces",3,3,PF_LIFE|PF_BURN,0,{
 {"majin buu -super -kid -pura",AM_RIVAL,-44,24,0,AM_OPEN},{"super buu",AM_BY,0,-11,5,AM_WITH},{"kid buu",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Los Tres Videntes del Mal","The Evil Trinity",3,3,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,65,24,0,AM_OPEN},{"cell",AM_RIVAL,-65,24,2,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Reunión del Infierno","Hell Reunion",3,3,PF_FORCE|PF_BURN,0,{
 {"cell",AM_BY,0,9,0,AM_WITH},{"freezer/cooler",AM_BY,0,-9,0,AM_WITH},{"janemba/bojack/broly",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Ginyu Azul y Rojo","Red and Blue Ginyu",3,3,PF_DRAIN|PF_KI,0,{
 {"burter",AM_RIVAL,177,20,0,AM_OPEN},{"jeice",AM_RIVAL,92,24,7,AM_WITH+5},{"ginyu",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Fuerza Bruta Ginyu","Ginyu Brute Squad",3,3,PF_DRAIN|PF_FORCE,0,{
 {"guldo",AM_RIVAL,-38,25,0,AM_OPEN},{"recoome",AM_BY,0,-12,6,AM_WITH},{"ginyu/burter/jeice",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Mando Imperial","Imperial Command",3,3,PF_STOCK|PF_BURN,0,{
 {"zarbon",AM_RIVAL,59,22,0,AM_OPEN},{"dodoria",AM_RIVAL,-59,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Resurrección F","Resurrection F",3,3,PF_STOCK|PF_BURN,0,{
 {"sorbet",AM_BY,0,10,0,AM_WITH},{"tagoma/shisame",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Armadura de Cooler","Cooler and His Squadron",3,3,PF_BURN|PF_DRAIN,0,{
 {"salza",AM_RIVAL,171,21,0,AM_OPEN},{"dore/neiz",AM_RIVAL,86,25,8,AM_WITH+5},{"cooler",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Conquista de Slug","Conquest of Slug",3,3,PF_BURN|PF_LIFE,0,{
 {"angila",AM_RIVAL,-62,23,0,AM_OPEN},{"dorodabo",AM_BY,0,-10,4,AM_WITH},{"slug",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Semillas del Poder","Seeds of Might",3,3,PF_LIFE|PF_BURN,0,{
 {"amond/daiz",AM_RIVAL,53,23,0,AM_OPEN},{"cacao/rasin/lakasei/daiz",AM_RIVAL,-53,23,1,AM_WITH},{"turles",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Trampa de Hera","Hera Trap",3,3,PF_DRAIN|PF_BURN,0,{
 {"bujin",AM_BY,0,11,0,AM_WITH},{"bido",AM_BY,0,-11,0,AM_WITH},{"bojack/zangya/kogu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trágica Familia Legendaria","Legendary Tragedy",3,3,PF_FORCE|PF_BURN,0,{
 {"paragus",AM_RIVAL,165,19,0,AM_OPEN},{"broly",AM_RIVAL,80,23,6,AM_WITH+5},{"bio broly/rey vegeta/cheelai",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Leyendas Desatadas","Legends Unleashed",3,3,PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,-56,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"cumber/kefla",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Héroes de la Ocarina","Heroes of the Ocarina",3,3,PF_HEAL|PF_LAST,0,{
 {"minotia",AM_RIVAL,77,24,0,AM_OPEN},{"tapion",AM_RIVAL,-77,24,2,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Caza del Dragón Maligno","Shadow Dragon Hunt",3,3,PF_FORCE|PF_LAST,0,{
 {"pan",AM_BY,0,9,0,AM_WITH},{"majuub/uub",AM_BY,0,-9,0,AM_WITH},{"goku gt",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Sombras de Hielo y Fuego","Shadows of Ice and Fire",3,3,PF_BURN|PF_DRAIN,0,{
 {"eis",AM_RIVAL,159,20,0,AM_OPEN},{"neo",AM_RIVAL,74,24,7,AM_WITH+5},{"omega/syn",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Aguas Contaminadas","Polluted Waters",3,3,PF_BURN|PF_DRAIN,0,{
 {"haze",AM_RIVAL,-50,25,0,AM_OPEN},{"oceanus",AM_BY,0,-12,6,AM_WITH},{"rage/naturon/omega/syn",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Conquista Tsufuru","Tuffle Conquest",3,3,PF_BURN|PF_LIFE,0,{
 {"hatchiyack/lychee",AM_RIVAL,71,22,0,AM_OPEN},{"super 17/rilld",AM_RIVAL,-71,22,0,AM_WITH},{"baby",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Supersaiyanos del Universo 6","Super Saiyans of Universe 6",3,3,PF_FORCE|PF_KI,0,{
 {"cabba",AM_BY,0,10,0,AM_WITH},{"caulifla",AM_BY,0,-10,0,AM_WITH},{"kale",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Ases del Universo 6","Universe 6 Aces",3,3,PF_FORCE|PF_DRAIN,0,{
 {"cabba/caulifla/kale/kefla",AM_RIVAL,153,21,0,AM_OPEN},{"frost/botamo/magetta",AM_RIVAL,68,25,8,AM_WITH+5},{"hit",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Defensa Namekiana","Namekian Defense",3,3,PF_HEAL|PF_FORCE,0,{
 {"saonel",AM_RIVAL,-44,23,0,AM_OPEN},{"pirina",AM_BY,0,-10,4,AM_WITH},{"piccolo/nail/kefla",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Doncellas del Amor","Maidens of Love",3,3,PF_HEAL|PF_KI,0,{
 {"kakunsa",AM_RIVAL,65,23,0,AM_OPEN},{"rozie",AM_RIVAL,-65,23,1,AM_WITH},{"ribrianne/brianne",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Consejo de Destructores","Council of Destroyers",3,3,PF_FORCE|PF_BURN,0,{
 {"champa",AM_BY,0,11,0,AM_WITH},{"vermoud/sidra/quitela/helles/iwan/mosco",AM_BY,0,-11,0,AM_WITH},{"bills",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Coro de Ángeles","Choir of Angels",3,3,PF_KI|PF_HEAL,0,{
 {"vados",AM_RIVAL,177,19,0,AM_OPEN},{"marcarita/merus/mojito/cognac/korn/kus/awamo",AM_RIVAL,92,23,6,AM_WITH+5},{"wiss",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Picnic de los Dioses","Picnic of the Gods",3,3,PF_KI|PF_STOCK,0,{
 {"bills",AM_RIVAL,-38,24,0,AM_OPEN},{"wiss",AM_BY,0,-11,5,AM_WITH},{"goku/vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Dioses del Universo 6","Gods of Universe 6",3,3,PF_KI|PF_STOCK,0,{
 {"vados",AM_RIVAL,59,24,0,AM_OPEN},{"champa",AM_RIVAL,-59,24,2,AM_WITH},{"hit/cabba",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Plan Cero Dioses","Zero Gods Plan",3,3,PF_FORCE|PF_BURN,0,{
 {"*zamas -black",AM_BY,0,9,0,AM_WITH},{"goku black",AM_BY,0,-9,0,AM_WITH},{"vegeta black/hearts",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Patrulla Galáctica al Completo","Full Galactic Patrol",3,3,PF_STOCK|PF_KI,0,{
 {"jaco",AM_RIVAL,171,20,0,AM_OPEN},{"merus",AM_RIVAL,86,24,7,AM_WITH+5},{"goku/vegeta/buu",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fuga de la Prisión Galáctica","Galactic Prison Break",3,3,PF_LIFE|PF_BURN,0,{
 {"saganbo",AM_RIVAL,-62,25,0,AM_OPEN},{"seven/shimorekka/yunba/yuzun",AM_BY,0,-12,6,AM_WITH},{"moro",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Ajuste de Cuentas Cerealiano","Cerealian Reckoning",3,3,PF_DRAIN|PF_FORCE,0,{
 {"granolah",AM_RIVAL,53,22,0,AM_OPEN},{"vegeta/goku",AM_RIVAL,-53,22,0,AM_WITH},{"gas/bardock",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Conspiración Demoníaca","Demon Realm Conspiracy",3,3,PF_BURN|PF_DRAIN,0,{
 {"towa",AM_BY,0,10,0,AM_WITH},{"mira",AM_BY,0,-10,0,AM_WITH},{"fuu/janemba/dabura",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Corte del Rey Demonio","Court of the Demon King",3,3,PF_BURN|PF_FORCE,0,{
 {"kuu",AM_RIVAL,165,21,0,AM_OPEN},{"duu",AM_RIVAL,80,25,8,AM_WITH+5},{"gomah",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Guardianes Tamagami","The Three Tamagami",3,3,PF_DRAIN|PF_STOCK,0,{
 {"tamagami",AM_RIVAL,-56,23,0,AM_OPEN},{"tamagami",AM_BY,0,-10,4,AM_WITH},{"tamagami",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Engendros del Rey Demonio","Spawn of the Demon King",3,3,PF_BURN|PF_DRAIN,0,{
 {"tambourine",AM_RIVAL,77,23,0,AM_OPEN},{"drum",AM_RIVAL,-77,23,1,AM_WITH},{"rey demonio piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Superhéroes al Rescate","Super Heroes to the Rescue",3,3,PF_FORCE|PF_LAST,0,{
 {"gamma 1",AM_BY,0,11,0,AM_WITH},{"gamma 2",AM_BY,0,-11,0,AM_WITH},{"piccolo/gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ciencia de la Patrulla Roja","Red Ribbon Science",3,3,PF_BURN|PF_STOCK,0,{
 {"19",AM_RIVAL,159,19,0,AM_OPEN},{"16/17/18",AM_RIVAL,74,23,6,AM_WITH+5},{"gero",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Fusiones Legendarias","Legendary Fusions",3,3,PF_FORCE|PF_BURN,0,{
 {"gotenks",AM_RIVAL,-50,24,0,AM_OPEN},{"gogeta",AM_BY,0,-11,5,AM_WITH},{"vegetto -black",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Familia Crilin","Krillin and Company",3,3,PF_HEAL|PF_LAST,0,{
 {"krilin",AM_RIVAL,71,24,0,AM_OPEN},{"18",AM_RIVAL,-71,24,2,AM_WITH},{"roshi/17/gohan/goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Justicia de Ciudad Satán","Justice of Satan City",3,3,PF_KI|PF_HEAL,0,{
 {"satan",AM_BY,0,9,0,AM_WITH},{"videl",AM_BY,0,-9,0,AM_WITH},{"saiyaman/gohan/pan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Dragon Ball: los Comienzos","Where It All Began",3,3,PF_KI|PF_HEAL,0,{
 {"roshi/abuelo gohan",AM_RIVAL,153,20,0,AM_OPEN},{"yamcha/krilin/yajirobe",AM_RIVAL,68,24,7,AM_WITH+5},{"goku ni/goku nino",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Saiyajins del Multiverso","Saiyans of the Multiverse",3,3,PF_FORCE|PF_BURN,0,{
 {"nappa u.13",AM_RIVAL,-44,25,0,AM_OPEN},{"raditz u.13",AM_BY,0,-12,6,AM_WITH},{"vegeta u.13/goku u.13",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Familia Vegetto","House of Vegetto",3,3,PF_HEAL|PF_LAST,0,{
 {"gohan/videl/pan",AM_RIVAL,65,22,0,AM_OPEN},{"bra",AM_RIVAL,-65,22,0,AM_WITH},{"vegetto u.16",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Secretos de Kakumei","Secrets of the Revolution",3,3,PF_FORCE|PF_DRAIN,0,{
 {"dromel",AM_BY,0,10,0,AM_WITH},{"amaron",AM_BY,0,-10,0,AM_WITH},{"pepino/salaga/doola",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Trío Triclops","Three Eyes, Three Schools",3,3,PF_DRAIN|PF_FORCE,0,{
 {"tenshinhan",AM_RIVAL,177,21,0,AM_OPEN},{"krilin",AM_RIVAL,92,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Muro de Hierro","Wall of Iron",3,3,PF_STOCK|PF_BURN,0,{
 {"16",AM_RIVAL,-38,23,0,AM_OPEN},{"androide 8/19",AM_BY,0,-10,4,AM_WITH},{"androide 13/androide 14/androide 15/gamma",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El Precio de la Inmortalidad","The Price of Immortality",3,3,PF_FORCE|PF_BURN,0,{
 {"garlic",AM_BY,0,10,0,AM_WITH},{"dabura",AM_BY,0,-10,0,AM_WITH},{"*malvados",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Espadas del Mañana","Blades of Tomorrow",3,3,PF_FORCE|PF_STOCK,0,{
 {"tapion",AM_RIVAL,165,21,0,AM_OPEN},{"dabura",AM_RIVAL,80,25,8,AM_WITH+5},{AM_FUTURE,AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Duelo de Titanes Verdes","Clash of Green Titans",3,3,PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,-56,23,0,AM_OPEN},{"kale",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Ruta de la Serpiente","Snake Way",3,3,PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,77,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-77,23,1,AM_WITH},{"tenshinhan/chaoz",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Entrenamiento con Kaio","King Kai's Training",3,3,PF_KI|PF_HEAL,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"tenshinhan/yamcha",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Cien Veces la Gravedad","A Hundred Times Gravity",3,3,PF_FORCE|PF_KI,0,{
 {"vegeta",AM_RIVAL,159,19,0,AM_OPEN},{"trunks",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Habitación del Tiempo","Hyperbolic Time Chamber",3,3,PF_FORCE|PF_KI,0,{
 {"vegeta",AM_RIVAL,-50,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Generaciones de la Sala del Tiempo","Time Chamber Generations",3,3,PF_KI|PF_LAST,0,{
 {"piccolo",AM_RIVAL,71,24,0,AM_OPEN},{"gotenks",AM_RIVAL,-71,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Cena en Casa de los Son","Dinner at the Sons'",3,3,PF_HEAL|PF_KI,0,{
 {"milk",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Madre Coraje","Mother's Courage",3,3,PF_HEAL|PF_LAST,0,{
 {"milk",AM_RIVAL,153,20,0,AM_OPEN},{"videl",AM_RIVAL,68,24,7,AM_WITH+5},{"18",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Madres de Guerreros","Mothers of Warriors",3,3,PF_HEAL|PF_LAST,0,{
 {"gine",AM_RIVAL,-44,25,0,AM_OPEN},{"milk",AM_BY,0,-12,6,AM_WITH},{"18/videl",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dos Madres, Un Hijo","Two Mothers, One Hero",3,3,PF_HEAL|PF_LAST,0,{
 {"gine",AM_RIVAL,65,22,0,AM_OPEN},{"milk",AM_RIVAL,-65,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Abuelos de Pan","Pan's Grandfathers",3,3,PF_HEAL|PF_KI,0,{
 {"satan",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"pan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Padres Orgullosos","Proud Parents",3,3,PF_HEAL|PF_LAST,0,{
 {"gohan",AM_RIVAL,177,21,0,AM_OPEN},{"videl",AM_RIVAL,92,25,8,AM_WITH+5},{"pan",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Tía 18 al Rescate","Aunt 18 to the Rescue",3,3,PF_HEAL|PF_DRAIN,0,{
 {"18",AM_RIVAL,-38,23,0,AM_OPEN},{"pan",AM_BY,0,-10,4,AM_WITH},{"videl",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Nietos de Leyenda","Grandchildren of Legend",3,3,PF_KI|PF_FORCE,0,{
 {"pan",AM_RIVAL,59,23,0,AM_OPEN},{"bra",AM_RIVAL,-59,23,1,AM_WITH},{"goten/trunks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Azul contra las Sombras","Blue Against the Shadows",3,3,PF_FORCE|PF_LAST,0,{
 {"gogeta",AM_RIVAL,171,19,0,AM_OPEN},{"goku gt",AM_RIVAL,86,23,6,AM_WITH+5},{"vegeta gt",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Maestros de Goku","Goku's Teachers",3,3,PF_KI|PF_HEAL,0,{
 {"abuelo gohan",AM_RIVAL,-62,24,0,AM_OPEN},{"roshi",AM_BY,0,-11,5,AM_WITH},{"goku ni/goku nino",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Del Maestro al Alumno","From Master to Pupil",3,3,PF_KI|PF_FORCE,0,{
 {"mutaito",AM_RIVAL,53,24,0,AM_OPEN},{"roshi",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Sellado Maligno","Evil Containment Wave",3,3,PF_DRAIN|PF_LAST,0,{
 {"mutaito/roshi",AM_BY,0,9,0,AM_WITH},{"piccolo",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El Mafuba y el Demonio","The Seal and the Demon",3,3,PF_DRAIN|PF_FORCE,0,{
 {"mutaito",AM_RIVAL,165,20,0,AM_OPEN},{"roshi",AM_RIVAL,80,24,7,AM_WITH+5},{"rey demonio piccolo",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Palacio de Kami","Kami's Lookout",3,3,PF_HEAL|PF_KI,0,{
 {"popo",AM_RIVAL,-56,25,0,AM_OPEN},{"kami",AM_BY,0,-12,6,AM_WITH},{"goku/piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tres en Uno","Three in One",3,3,PF_FORCE|PF_HEAL,0,{
 {"kami",AM_RIVAL,77,22,0,AM_OPEN},{"nail",AM_RIVAL,-77,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Torre Sagrada","The Sacred Tower",3,3,PF_KI|PF_HEAL,0,{
 {"yajirobe",AM_BY,0,10,0,AM_WITH},{"popo",AM_BY,0,-10,0,AM_WITH},{"goku ni/goku nino",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Emboscada Samurái","Samurai Ambush",3,3,PF_DRAIN|PF_LAST,0,{
 {"yajirobe",AM_RIVAL,159,21,0,AM_OPEN},{"gohan",AM_RIVAL,74,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Rabo Cortado","The Severed Tail",3,3,PF_DRAIN|PF_LAST,0,{
 {"yajirobe",AM_RIVAL,-50,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Lluvia de Discos","Rain of Discs",3,3,PF_BURN|PF_DRAIN,0,{
 {"krilin",AM_RIVAL,71,23,0,AM_OPEN},{"18",AM_RIVAL,-71,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Kienzan Triple","Triple Destructo Disc",3,3,PF_BURN|PF_DRAIN,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"frost/freezer/goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kamehameha de Tres Generaciones","Three-Generation Kamehameha",3,3,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,153,19,0,AM_OPEN},{"gohan -futuro",AM_RIVAL,68,23,6,AM_WITH+5},{"goten",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Kamehameha Padre, Hijo y Nieta","Kamehameha Through the Ages",3,3,PF_FORCE|PF_HEAL,0,{
 {"goten",AM_RIVAL,65,24,0,AM_OPEN},{"gohan",AM_RIVAL,-65,24,2,AM_WITH},{"pan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Kamehameha de Linaje","Bloodline Kamehameha",3,3,PF_FORCE|PF_LAST,0,{
 {"bardock",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"gohan/goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Galick Gun en Familia","Family Galick Gun",3,3,PF_FORCE|PF_BURN,0,{
 {"rey vegeta",AM_RIVAL,177,20,0,AM_OPEN},{"vegeta",AM_RIVAL,92,24,7,AM_WITH+5},{"trunks/bra",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Big Bang en Familia","Family Big Bang",3,3,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,-38,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"goten",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Señores de la Élite","Lords of the Elite",3,3,PF_FORCE|PF_BURN,0,{
 {"rey vegeta",AM_RIVAL,59,22,0,AM_OPEN},{"nappa",AM_RIVAL,-59,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tres de la Nave Espacial","Three Pods to Earth",3,3,PF_BURN|PF_STOCK,0,{
 {"saibaiman",AM_BY,0,10,0,AM_WITH},{"nappa",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Saibaiman a la Carga","Saibaiman Charge",3,3,PF_BURN|PF_STOCK,0,{
 {"saibaiman",AM_RIVAL,171,21,0,AM_OPEN},{"nappa",AM_RIVAL,86,25,8,AM_WITH+5},{"raditz",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Secuestro de Gohan","Gohan's Kidnapping",3,3,PF_DRAIN|PF_FORCE,0,{
 {"raditz",AM_RIVAL,-62,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Sacrificio de Hermanos","Brothers' Sacrifice",3,3,PF_FORCE|PF_LAST,0,{
 {"raditz",AM_RIVAL,53,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-53,23,1,AM_WITH},{"gohan ni/gohan nino",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Raditz Redimido","Raditz Redeemed",3,3,PF_HEAL|PF_LAST,0,{
 {"raditz",AM_BY,0,11,0,AM_WITH},{"gohan",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El Último Ozaru","The Last Great Ape",3,3,PF_FORCE|PF_BURN,0,{
 {"*mono vegeta",AM_RIVAL,165,19,0,AM_OPEN},{"nappa",AM_RIVAL,80,23,6,AM_WITH+5},{"raditz",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Luna Llena","Full Moon",3,3,PF_FORCE|PF_BURN,0,{
 {"*mono bardock",AM_RIVAL,-56,24,0,AM_OPEN},{"*mono turles/raditz",AM_BY,0,-11,5,AM_WITH},{"*mono vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Escuadrón de Bardock","Bardock's Crew",3,3,PF_LAST|PF_STOCK,0,{
 {"toma",AM_RIVAL,77,24,0,AM_OPEN},{"fasha",AM_RIVAL,-77,24,2,AM_WITH},{"bardock",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Últimas Palabras de Toma","Toma's Last Words",3,3,PF_LAST|PF_FORCE,0,{
 {"toma",AM_BY,0,9,0,AM_WITH},{"borgos",AM_BY,0,-9,0,AM_WITH},{"bardock",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Carne de Meat Planet","Ambush on Planet Meat",3,3,PF_DRAIN|PF_LAST,0,{
 {"dodoria",AM_RIVAL,159,20,0,AM_OPEN},{"toma",AM_RIVAL,74,24,7,AM_WITH+5},{"bardock",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Traición Imperial","Imperial Betrayal",3,3,PF_DRAIN|PF_BURN,0,{
 {"dodoria",AM_RIVAL,-50,25,0,AM_OPEN},{"zarbon",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Elegancia Imperial","Imperial Elegance",3,3,PF_KI|PF_DRAIN,0,{
 {"zarbon",AM_RIVAL,71,22,0,AM_OPEN},{"jeice",AM_RIVAL,-71,22,0,AM_WITH},{"frost/freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Cazadores de Bolas de Namek","Namek Dragon Ball Hunters",3,3,PF_DRAIN|PF_STOCK,0,{
 {"cui",AM_BY,0,10,0,AM_WITH},{"dodoria",AM_BY,0,-10,0,AM_WITH},{"zarbon",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tres Élites Imperiales","Three Imperial Elites",3,3,PF_BURN|PF_STOCK,0,{
 {"appule/cui",AM_RIVAL,153,21,0,AM_OPEN},{"zarbon",AM_RIVAL,68,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Defensores de Namek","Defenders of Namek",3,3,PF_HEAL|PF_FORCE,0,{
 {"nail",AM_RIVAL,-44,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"gohan ni/gohan nino",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Última Defensa de Nail","Nail's Last Stand",3,3,PF_HEAL|PF_DRAIN,0,{
 {"nail",AM_RIVAL,65,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-65,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Furia en Namek","Rage on Namek",3,3,PF_FORCE|PF_LAST,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ginyu en Cuerpo Ajeno","Ginyu in a Borrowed Body",3,3,PF_DRAIN|PF_STOCK,0,{
 {"jeice",AM_RIVAL,177,19,0,AM_OPEN},{"goku",AM_RIVAL,92,23,6,AM_WITH+5},{"ginyu",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Ranas de Namek","Frogs of Namek",3,3,PF_DRAIN|PF_KI,0,{
 {"ginyu",AM_RIVAL,-38,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"gohan/krilin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Equipo de Reserva Ginyu","Ginyu Second Squad",3,3,PF_DRAIN|PF_KI,0,{
 {"guldo",AM_RIVAL,59,24,0,AM_OPEN},{"jeice",AM_RIVAL,-59,24,2,AM_WITH},{"burter/recoome",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Carrera de Velocidad","Speed Race",3,3,PF_DRAIN|PF_FORCE,0,{
 {"burter",AM_BY,0,9,0,AM_WITH},{"dyspo",AM_BY,0,-9,0,AM_WITH},{"hit/jiren",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tiempo Detenido","Time Stands Still",3,3,PF_DRAIN|PF_FORCE,0,{
 {"guldo",AM_RIVAL,171,20,0,AM_OPEN},{"hit",AM_RIVAL,86,24,7,AM_WITH+5},{"*malvados",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Llegada del Joven Misterioso","The Mysterious Youth",3,3,PF_FORCE|PF_STOCK,0,{
 {"cold -ginyu",AM_RIVAL,-62,25,0,AM_OPEN},{"freezer",AM_BY,0,-12,6,AM_WITH},{AM_FUTURE,AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dinastía del Frío","Dynasty of the Cold",3,3,PF_FORCE|PF_BURN,0,{
 {"frost",AM_RIVAL,53,22,0,AM_OPEN},{"cooler",AM_RIVAL,-53,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tres Coronas de Hielo","Three Crowns of Ice",3,3,PF_FORCE|PF_DRAIN,0,{
 {"cold -ginyu",AM_BY,0,10,0,AM_WITH},{"frost",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Legión Metal Cooler","Metal Cooler Legion",3,3,PF_STOCK|PF_BURN,0,{
 {"metal cooler",AM_RIVAL,-56,23,0,AM_OPEN},{"metal cooler",AM_BY,0,-10,4,AM_WITH},{"metal cooler",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Escuadra Blindada","Armored Squadron",3,3,PF_DRAIN|PF_BURN,0,{
 {"salza",AM_RIVAL,77,23,0,AM_OPEN},{"dore",AM_RIVAL,-77,23,1,AM_WITH},{"neiz",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Venganza de Cooler","Cooler's Vengeance",3,3,PF_FORCE|PF_BURN,0,{
 {"cooler",AM_BY,0,11,0,AM_WITH},{"salza",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Duelo bajo el Glaciar","Battle Under the Glacier",3,3,PF_FORCE|PF_LAST,0,{
 {"cooler",AM_RIVAL,159,19,0,AM_OPEN},{"piccolo",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Despertar del Doctor","The Doctor's Awakening",3,3,PF_BURN|PF_STOCK,0,{
 {"gero",AM_RIVAL,-50,24,0,AM_OPEN},{"17",AM_BY,0,-11,5,AM_WITH},{"18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Chatarra Peligrosa","Dangerous Scrap",3,3,PF_BURN|PF_STOCK,0,{
 {"8",AM_BY,0,9,0,AM_WITH},{"16",AM_BY,0,-9,0,AM_WITH},{"19",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Corazón de Máquina","Heart of a Machine",3,3,PF_HEAL|PF_LAST,0,{
 {"8",AM_RIVAL,153,20,0,AM_OPEN},{"16",AM_RIVAL,68,24,7,AM_WITH+5},{"arale",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Inventos Imposibles","Impossible Inventions",3,3,PF_KI|PF_FORCE,0,{
 {"arale",AM_RIVAL,-44,25,0,AM_OPEN},{"8",AM_BY,0,-12,6,AM_WITH},{"18",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Hermanos contra el Destino","Siblings Against Fate",3,3,PF_LAST|PF_DRAIN,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"18",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El Bio-Androide y sus Hijos","The Bio-Android and His Brood",3,3,PF_LIFE|PF_BURN,0,{
 {"jr",AM_RIVAL,177,21,0,AM_OPEN},{"jr",AM_RIVAL,92,25,8,AM_WITH+5},{"cell",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Juego Sangriento","A Bloody Game",3,3,PF_FORCE|PF_LAST,0,{
 {"cell",AM_RIVAL,-38,23,0,AM_OPEN},{"16",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Últimos Segundos del Torneo","Last Seconds of the Cell Games",3,3,PF_FORCE|PF_LAST,0,{
 {"16",AM_RIVAL,59,23,0,AM_OPEN},{"satan",AM_RIVAL,-59,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Retransmisión en Directo","Live Broadcast",3,3,PF_DRAIN|PF_KI,0,{
 {"satan",AM_BY,0,11,0,AM_WITH},{"cell",AM_BY,0,-11,0,AM_WITH},{"goku/gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ciclo Vital","The Life Cycle",3,3,PF_LIFE|PF_FORCE,0,{
 {"cell 1ª/cell imperfecto/cell -super -max",AM_RIVAL,171,19,0,AM_OPEN},{"cell super",AM_RIVAL,86,23,6,AM_WITH+5},{"cell max",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Creaciones de Gero","Gero's Creations",3,3,PF_STOCK|PF_BURN,0,{
 {"8",AM_RIVAL,-62,24,0,AM_OPEN},{"19",AM_BY,0,-11,5,AM_WITH},{"cell",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Dos Cell, Un Doctor","Two Cells, One Doctor",3,3,PF_LIFE|PF_BURN,0,{
 {"gero",AM_RIVAL,53,24,0,AM_OPEN},{"jr",AM_RIVAL,-53,24,2,AM_WITH},{"cell",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Androides contra Zamas","Androids Against a God",3,3,PF_LAST|PF_DRAIN,0,{
 {"17",AM_BY,0,9,0,AM_WITH},{"18",AM_BY,0,-9,0,AM_WITH},{AM_FUTURE,AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Mañana sin Esperanza","Hopeless Tomorrow",3,3,PF_DRAIN|PF_BURN,0,{
 {"17",AM_RIVAL,165,20,0,AM_OPEN},{"18",AM_RIVAL,80,24,7,AM_WITH+5},{"gohan futuro",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Discípulos del Futuro","Disciples of the Future",3,3,PF_LAST|PF_FORCE,0,{
 {"gohan futuro",AM_RIVAL,-56,25,0,AM_OPEN},{AM_FUTURE,AM_BY,0,-12,6,AM_WITH},{"tapion",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Viajeros del Tiempo","Time Travelers",3,3,PF_KI|PF_LAST,0,{
 {AM_FUTURE,AM_RIVAL,77,22,0,AM_OPEN},{"future mai",AM_RIVAL,-77,22,0,AM_WITH},{"goku black",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Ataque a la Nave","Assault on the Spaceship",3,3,PF_FORCE|PF_DRAIN,0,{
 {"piccolo",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Supremos en Peligro","Supreme Kais in Peril",3,3,PF_HEAL|PF_KI,0,{
 {"supremo",AM_RIVAL,159,21,0,AM_OPEN},{"kibitoshin",AM_RIVAL,74,25,8,AM_WITH+5},{"gohan/goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Escalera de Babidi","Babidi's Stages",3,3,PF_DRAIN|PF_BURN,0,{
 {"pui",AM_RIVAL,-50,23,0,AM_OPEN},{"yakon",AM_BY,0,-10,4,AM_WITH},{"babidi",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Escupitajo de Piedra","Stone Spit",3,3,PF_DRAIN|PF_STOCK,0,{
 {"dabura",AM_BY,0,11,0,AM_WITH},{"babidi",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"La Herencia de Majin Buu","Legacy of Majin Buu",3,3,PF_LIFE|PF_KI,0,{
 {"majin buu -super -kid -pura",AM_RIVAL,-44,24,0,AM_OPEN},{"uub",AM_BY,0,-11,5,AM_WITH},{"satan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Absorción Múltiple","Multiple Absorption",3,3,PF_LIFE|PF_FORCE,0,{
 {"gotenks",AM_RIVAL,65,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-65,24,2,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Hambre Sin Fin","Endless Hunger",3,3,PF_LIFE|PF_BURN,0,{
 {"buu",AM_RIVAL,177,20,0,AM_OPEN},{"cell",AM_RIVAL,92,24,7,AM_WITH+5},{"moro",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Bestia contra Majin","Beast Against Majin",3,3,PF_FORCE|PF_BURN,0,{
 {"gohan",AM_RIVAL,-38,25,0,AM_OPEN},{"buu",AM_BY,0,-12,6,AM_WITH},{"vegetto -black",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"La Esperanza Son los Campeones","The Champion's Genki Dama",3,3,PF_HEAL|PF_FORCE,0,{
 {"satan",AM_RIVAL,59,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Dos Goku, Un Príncipe","Gokus and a Prince",3,3,PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"goku gt",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Hijo de la Luna y Piratas","Pirate Showdown",3,3,PF_FORCE|PF_LAST,0,{
 {"bojack",AM_RIVAL,-62,23,0,AM_OPEN},{"trunks",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Galáctico Sin Fronteras","The Galaxy Unbound",3,3,PF_FORCE|PF_BURN,0,{
 {"zangya",AM_RIVAL,53,23,0,AM_OPEN},{"bojack",AM_RIVAL,-53,23,1,AM_WITH},{"kogu",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Anillo del Otro Mundo","Other World Ring",3,3,PF_FORCE|PF_HEAL,0,{
 {"paikuhan",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"janemba",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Gran Torneo del Más Allá","Afterlife Tournament",3,3,PF_KI|PF_FORCE,0,{
 {"abo/abokado/paikuhan",AM_RIVAL,165,19,0,AM_OPEN},{"goku",AM_RIVAL,80,23,6,AM_WITH+5},{"cell/freezer",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Festival de Kaios","Festival of the Kais",3,3,PF_KI|PF_HEAL,0,{
 {"king kai/norte",AM_RIVAL,-56,24,0,AM_OPEN},{"kai",AM_BY,0,-11,5,AM_WITH},{"paikuhan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Cárcel Espiritual","Spiritual Prison",3,3,PF_DRAIN|PF_LAST,0,{
 {"janemba",AM_RIVAL,77,24,0,AM_OPEN},{"gogeta",AM_RIVAL,-77,24,2,AM_WITH},{"paikuhan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fusión en el Infierno","Fusion in Hell",3,3,PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"gogeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fusión de los Pendientes","Potara Union",3,3,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,159,20,0,AM_OPEN},{"vegeta",AM_RIVAL,74,24,7,AM_WITH+5},{"vegetto",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Fusión de los Niños","Kids' Fusion",3,3,PF_KI|PF_STOCK,0,{
 {"goten",AM_RIVAL,-50,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"gotenks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fusión del Universo 6","Fusion of Universe 6",3,3,PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_RIVAL,71,22,0,AM_OPEN},{"kale",AM_RIVAL,-71,22,0,AM_WITH},{"kefla",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Fusiones Divinas","Divine Fusions",3,3,PF_FORCE|PF_BURN,0,{
 {"kefla",AM_BY,0,10,0,AM_WITH},{"vegetto -black",AM_BY,0,-10,0,AM_WITH},{"gogeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Danza de la Metamorphosis","The Fusion Dance",3,3,PF_KI|PF_FORCE,0,{
 {"goten",AM_RIVAL,153,21,0,AM_OPEN},{"gotenks",AM_RIVAL,68,25,8,AM_WITH+5},{"gogeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Aura Legendaria","Legendary Aura",3,3,PF_FORCE|PF_BURN,0,{
 {"kefla",AM_RIVAL,-44,23,0,AM_OPEN},{"broly",AM_BY,0,-10,4,AM_WITH},{"gogeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Rugido del Kashvar","Roar of the Phantom",3,3,PF_BURN|PF_DRAIN,0,{
 {"hildegarn",AM_RIVAL,65,23,0,AM_OPEN},{"minotia",AM_RIVAL,-65,23,1,AM_WITH},{"tapion",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Magia Antigua","Ancient Sorcery",3,3,PF_BURN|PF_DRAIN,0,{
 {"babidi",AM_BY,0,11,0,AM_WITH},{"hildegarn",AM_BY,0,-11,0,AM_WITH},{"janemba",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Cabezas de Ciencia","Brains of Science",3,3,PF_BURN|PF_STOCK,0,{
 {"gero",AM_RIVAL,177,19,0,AM_OPEN},{"kochin",AM_RIVAL,92,23,6,AM_WITH+5},{"wheelo",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Laboratorio del Terror","Laboratory of Terror",3,3,PF_BURN|PF_LIFE,0,{
 {"lychee",AM_RIVAL,-38,24,0,AM_OPEN},{"gero",AM_BY,0,-11,5,AM_WITH},{"wheelo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Odio Concentrado","Concentrated Hatred",3,3,PF_DRAIN|PF_BURN,0,{
 {"lychee",AM_RIVAL,59,24,0,AM_OPEN},{"baby",AM_RIVAL,-59,24,2,AM_WITH},{"hatchiyack",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Guerreros Fantasma","Ghost Warriors",3,3,PF_BURN|PF_DRAIN,0,{
 {"turles",AM_BY,0,9,0,AM_WITH},{"slug",AM_BY,0,-9,0,AM_WITH},{"cooler",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Gigantes sin Piedad","Merciless Giants",3,3,PF_FORCE|PF_STOCK,0,{
 {"slug gigante",AM_RIVAL,-62,25,0,AM_OPEN},{"hildegarn",AM_BY,0,-12,6,AM_WITH},{"*mono vegeta/*mono baby",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Gemelos del Árbol","Twins of the Tree",3,3,PF_DRAIN|PF_KI,0,{
 {"rasin",AM_BY,0,10,0,AM_WITH},{"cacao",AM_BY,0,-10,0,AM_WITH},{"turles",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Invierno de Slug","Slug's Winter",3,3,PF_BURN|PF_DRAIN,0,{
 {"dorodabo",AM_RIVAL,-56,23,0,AM_OPEN},{"angila",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Demonio Namekiano","Namekian Demon",3,3,PF_LIFE|PF_BURN,0,{
 {"slug",AM_RIVAL,77,23,0,AM_OPEN},{"rey demonio piccolo",AM_RIVAL,-77,23,1,AM_WITH},{"garlic",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Familia Legendaria","Legendary Family",3,3,PF_FORCE|PF_LAST,0,{
 {"paragus",AM_BY,0,11,0,AM_WITH},{"kid broly/broly",AM_BY,0,-11,0,AM_WITH},{"gine",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trío de la Destrucción Saiyajin","Saiyan Destruction Trio",3,3,PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,159,19,0,AM_OPEN},{"cumber",AM_RIVAL,74,23,6,AM_WITH+5},{"broly super",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Cuidado con Broly","Beware of Broly",3,3,PF_FORCE|PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,-50,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Mano a Mano en Nueva Vegeta","Showdown on New Vegeta",3,3,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,71,24,0,AM_OPEN},{"paragus",AM_RIVAL,-71,24,2,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Hielo de Vampa","Cold of Vampa",3,3,PF_FORCE|PF_BURN,0,{
 {"paragus",AM_BY,0,9,0,AM_WITH},{"freezer",AM_BY,0,-9,0,AM_WITH},{"broly super",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Un Hogar en Vampa","A Home on Vampa",3,3,PF_HEAL|PF_LAST,0,{
 {"cheelai",AM_RIVAL,153,20,0,AM_OPEN},{"goku",AM_RIVAL,68,24,7,AM_WITH+5},{"broly super",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Batalla del Polo","Battle at the Pole",3,3,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,-44,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"broly super",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Padres de Dos Mundos","Fathers of Two Worlds",3,3,PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,65,22,0,AM_OPEN},{"rey vegeta",AM_RIVAL,-65,22,0,AM_WITH},{"paragus",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Carrera de la Fortaleza","Base Infiltration",3,3,PF_STOCK|PF_DRAIN,0,{
 {"pan",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gamma 2",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Sacrificio de Gamma 2","Sacrifice of Gamma 2",3,3,PF_FORCE|PF_LAST,0,{
 {"gamma 1",AM_RIVAL,177,21,0,AM_OPEN},{"gamma 2",AM_RIVAL,92,25,8,AM_WITH+5},{"cell max",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Alumna de Piccolo","Piccolo's Pupil",3,3,PF_KI|PF_LAST,0,{
 {"pan",AM_RIVAL,-38,23,0,AM_OPEN},{"gohan",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Magenta y sus Héroes","Magenta's Heroes",3,3,PF_STOCK|PF_FORCE,0,{
 {"magenta",AM_RIVAL,59,23,0,AM_OPEN},{"gamma 1",AM_RIVAL,-59,23,1,AM_WITH},{"gamma 2",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Los Errores de la Red Ribbon","Red Ribbon Mistakes",3,3,PF_BURN|PF_STOCK,0,{
 {"magenta",AM_BY,0,11,0,AM_WITH},{"8",AM_BY,0,-11,0,AM_WITH},{"cell max",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Soldados de la Torre","Tower Soldiers",3,3,PF_BURN|PF_DRAIN,0,{
 {"general blue",AM_RIVAL,171,19,0,AM_OPEN},{"tao",AM_RIVAL,86,23,6,AM_WITH+5},{"general/8",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Mercenarios","Hired Killers",3,3,PF_DRAIN|PF_BURN,0,{
 {"tao",AM_RIVAL,-62,24,0,AM_OPEN},{"general blue",AM_BY,0,-11,5,AM_WITH},{"cell/gero",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Grulla contra Tortuga","Crane Versus Turtle",3,3,PF_FORCE|PF_DRAIN,0,{
 {"tao",AM_RIVAL,53,24,0,AM_OPEN},{"roshi",AM_RIVAL,-53,24,2,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Piloto contra Niños","Pilaf's Plan",3,3,PF_KI|PF_DRAIN,0,{
 {"pilaf",AM_BY,0,9,0,AM_WITH},{"pilaf",AM_BY,0,-9,0,AM_WITH},{"goku ni/goku nino",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Torneo de los Inicios","The First Tournaments",3,3,PF_KI|PF_FORCE,0,{
 {"nam",AM_RIVAL,165,20,0,AM_OPEN},{"roshi",AM_RIVAL,80,24,7,AM_WITH+5},{"yamcha/krilin",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Retadores del 22.º Torneo","Challengers of the 22nd",3,3,PF_KI|PF_DRAIN,0,{
 {"tenshinhan",AM_RIVAL,-56,25,0,AM_OPEN},{"chaoz",AM_BY,0,-12,6,AM_WITH},{"krilin/yamcha",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Semillas del Demonio","Children of Darkness",3,3,PF_BURN|PF_LIFE,0,{
 {"drum",AM_RIVAL,77,22,0,AM_OPEN},{"tambourine",AM_RIVAL,-77,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Majins de Arinsu","Arinsu's Majins",3,3,PF_BURN|PF_LIFE,0,{
 {"kuu",AM_RIVAL,159,21,0,AM_OPEN},{"duu",AM_RIVAL,74,25,8,AM_WITH+5},{"buu",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Los Tres Mundos Demoníacos","Three Demon Worlds",3,3,PF_KI|PF_FORCE,0,{
 {"glorio",AM_RIVAL,-50,23,0,AM_OPEN},{"tamagami",AM_BY,0,-10,4,AM_WITH},{"goku daima",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Golpe a Gomah","Strike Against Gomah",3,3,PF_FORCE|PF_LAST,0,{
 {"goku daima",AM_RIVAL,71,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-71,23,1,AM_WITH},{"gomah",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Batalla del Tercer Ojo","Battle for the Evil Eye",3,3,PF_BURN|PF_FORCE,0,{
 {"vegeta daima",AM_BY,0,11,0,AM_WITH},{"goku daima",AM_BY,0,-11,0,AM_WITH},{"gomah",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Bolas del Reino Demoníaco","Demon Realm Dragon Balls",3,3,PF_STOCK|PF_DRAIN,0,{
 {"tamagami",AM_RIVAL,153,19,0,AM_OPEN},{"glorio",AM_RIVAL,68,23,6,AM_WITH+5},{"vegeta daima",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Caos Temporal","Temporal Chaos",3,3,PF_DRAIN|PF_BURN,0,{
 {"mira",AM_RIVAL,-44,24,0,AM_OPEN},{"fuu",AM_BY,0,-11,5,AM_WITH},{"goku black/zamas",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Experimento de Fuu","Fuu's Experiment",3,3,PF_DRAIN|PF_FORCE,0,{
 {"fuu",AM_RIVAL,65,24,0,AM_OPEN},{"cumber",AM_RIVAL,-65,24,2,AM_WITH},{"hearts",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Prisión del Planeta Prison","Prison Planet",3,3,PF_FORCE|PF_LAST,0,{
 {"cumber",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Guerreros del Núcleo","Core Area Warriors",3,3,PF_BURN|PF_FORCE,0,{
 {"hearts",AM_RIVAL,177,20,0,AM_OPEN},{"cumber",AM_RIVAL,92,24,7,AM_WITH+5},{"zamas",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Devorar la Galaxia","Devouring the Galaxy",3,3,PF_LIFE|PF_DRAIN,0,{
 {"moro",AM_RIVAL,59,22,0,AM_OPEN},{"seven",AM_RIVAL,-59,22,0,AM_WITH},{"buu",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Magia contra Instinto","Magic Against Instinct",3,3,PF_DRAIN|PF_KI,0,{
 {"moro",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Fisión del Espíritu","Spirit Fission",3,3,PF_DRAIN|PF_HEAL,0,{
 {"vegeta",AM_RIVAL,171,21,0,AM_OPEN},{"merus",AM_RIVAL,86,25,8,AM_WITH+5},{"moro",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Maestros del Instinto","Masters of Instinct",3,3,PF_KI|PF_FORCE,0,{
 {"wiss",AM_RIVAL,-62,23,0,AM_OPEN},{"merus",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Banda de Moro","Moro's Gang",3,3,PF_LIFE|PF_BURN,0,{
 {"shimorekka",AM_BY,0,11,0,AM_WITH},{"yunba",AM_BY,0,-11,0,AM_WITH},{"moro",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Gemelos de Moro","Moro's Brutes",3,3,PF_LIFE|PF_DRAIN,0,{
 {"miza/iwaza/kikaza",AM_RIVAL,165,19,0,AM_OPEN},{"yuzun/zauyogi",AM_RIVAL,80,23,6,AM_WITH+5},{"saganbo",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Padre contra Gas","Bardock Against Gas",3,3,PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,-56,24,0,AM_OPEN},{"gas",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El Más Fuerte del Universo","Strongest in the Universe",3,3,PF_FORCE|PF_BURN,0,{
 {"granolah",AM_BY,0,9,0,AM_WITH},{"gas",AM_BY,0,-9,0,AM_WITH},{"freezer",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Sangre Azul y Ojo Rojo","Ego and Red Eye",3,3,PF_DRAIN|PF_FORCE,0,{
 {"granolah",AM_RIVAL,159,20,0,AM_OPEN},{"vegeta",AM_RIVAL,74,24,7,AM_WITH+5},{"bills",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Retador de Bills","The Destroyer's Challengers",3,3,PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,-50,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"bills",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Siesta Interrumpida","Interrupted Nap",3,3,PF_KI|PF_HEAL,0,{
 {"satan",AM_RIVAL,71,22,0,AM_OPEN},{"bills",AM_RIVAL,-71,22,0,AM_WITH},{"wiss",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Banquete Estelar","Stellar Banquet",3,3,PF_KI|PF_STOCK,0,{
 {"champa",AM_BY,0,10,0,AM_WITH},{"bills",AM_BY,0,-10,0,AM_WITH},{"wiss/vados",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Juicio Divino","Divine Judgment",3,3,PF_FORCE|PF_BURN,0,{
 {"bills",AM_RIVAL,153,21,0,AM_OPEN},{"zamas -black",AM_RIVAL,68,25,8,AM_WITH+5},{"gowasu",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Traición en el Templo","Treason in the Temple",3,3,PF_DRAIN|PF_BURN,0,{
 {"gowasu",AM_RIVAL,-44,23,0,AM_OPEN},{"zamas -black",AM_BY,0,-10,4,AM_WITH},{"goku black",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Supremos del Cielo","Heavenly Kais",3,3,PF_HEAL|PF_KI,0,{
 {"gowasu",AM_RIVAL,65,23,0,AM_OPEN},{"supremo",AM_RIVAL,-65,23,1,AM_WITH},{"kibitoshin",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Torneo de Zeno","Zeno's Tournament",3,3,PF_FORCE|PF_KI,0,{
 {"daishinkan",AM_BY,0,11,0,AM_WITH},{"guardaespaldas",AM_BY,0,-11,0,AM_WITH},{"zeno/wiss",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"La Cima del Poder","The Peak of Power",3,3,PF_FORCE|PF_BURN,0,{
 {"black freezer",AM_RIVAL,-38,24,0,AM_OPEN},{"goku instinto",AM_BY,0,-11,5,AM_WITH},{"vegeta ego",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Bestia Despierta","The Beast Awakens",3,3,PF_FORCE|PF_LAST,0,{
 {"piccolo",AM_RIVAL,59,24,0,AM_OPEN},{"gohan bestia",AM_RIVAL,-59,24,2,AM_WITH},{"pan/goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Trío Dorado","Golden Trio",3,3,PF_FORCE|PF_BURN,0,{
 {"golden freezer",AM_RIVAL,171,20,0,AM_OPEN},{"goku",AM_RIVAL,86,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Estrategia de Gohan","Gohan's Strategy",3,3,PF_DRAIN|PF_HEAL,0,{
 {"gohan",AM_RIVAL,53,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-53,22,0,AM_WITH},{"17/18",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Última Plataforma","The Last Platform",3,3,PF_FORCE|PF_LAST,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Poder contra Confianza","Power Against Trust",3,3,PF_FORCE|PF_LAST,0,{
 {"jiren",AM_RIVAL,165,21,0,AM_OPEN},{"vegeta",AM_RIVAL,80,25,8,AM_WITH+5},{"goku",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Tropas de Asalto del Orgullo","Pride Assault Troops",3,3,PF_FORCE|PF_STOCK,0,{
 {"kahseral",AM_RIVAL,77,23,0,AM_OPEN},{"zoire/cocotte",AM_RIVAL,-77,23,1,AM_WITH},{"dyspo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Barrera del Orgullo","Pride Barrier",3,3,PF_HEAL|PF_DRAIN,0,{
 {"cocotte",AM_BY,0,11,0,AM_WITH},{"kettle/kunshi",AM_BY,0,-11,0,AM_WITH},{"toppo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Canción de Amor","Song of Love",3,3,PF_HEAL|PF_KI,0,{
 {"ribrianne/brianne",AM_RIVAL,159,19,0,AM_OPEN},{"kakunsa",AM_RIVAL,74,23,6,AM_WITH+5},{"vikal/harmira",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Francotiradores de Amor","Snipers of Love",3,3,PF_DRAIN|PF_BURN,0,{
 {"prum",AM_RIVAL,-50,24,0,AM_OPEN},{"harmira",AM_BY,0,-11,5,AM_WITH},{"ribrianne/brianne",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Gas Venenoso","Poison Cloud",3,3,PF_BURN|PF_DRAIN,0,{
 {"lavender",AM_BY,0,9,0,AM_WITH},{"haze",AM_BY,0,-9,0,AM_WITH},{"basil",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Ladrones del Universo 9","Rogues of Universe 9",3,3,PF_DRAIN|PF_BURN,0,{
 {"hop",AM_RIVAL,153,20,0,AM_OPEN},{"comfey",AM_RIVAL,68,24,7,AM_WITH+5},{"chappil/oregano",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Mechas del Universo 3","Mechs of Universe 3",3,3,PF_BURN|PF_STOCK,0,{
 {"biarra",AM_RIVAL,-44,25,0,AM_OPEN},{"nigrissi/narirama",AM_BY,0,-12,6,AM_WITH},{"koitsukai",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fusión Mecánica","Mechanical Fusion",3,3,PF_BURN|PF_STOCK,0,{
 {"koitsukai",AM_RIVAL,65,22,0,AM_OPEN},{"panchia/bollarator",AM_RIVAL,-65,22,0,AM_WITH},{"anilaza",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Invisibles e Insectos","Unseen and Tiny",3,3,PF_DRAIN|PF_BURN,0,{
 {"gamisaras",AM_BY,0,10,0,AM_WITH},{"damom",AM_BY,0,-10,0,AM_WITH},{"ganos/quitela",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Ilusiones del Universo 4","Illusions of Universe 4",3,3,PF_DRAIN|PF_STOCK,0,{
 {"shantza",AM_RIVAL,177,21,0,AM_OPEN},{"caway",AM_RIVAL,92,25,8,AM_WITH+5},{"dercori/monna",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Técnica del Universo 10","Discipline of Universe 10",3,3,PF_LAST|PF_FORCE,0,{
 {"murichim",AM_RIVAL,-38,23,0,AM_OPEN},{"obuni",AM_BY,0,-10,4,AM_WITH},{"rubalt/murisam/methiop",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Batalla de Obuni","Obuni's Honour",3,3,PF_FORCE|PF_LAST,0,{
 {"obuni",AM_RIVAL,59,23,0,AM_OPEN},{"gohan",AM_RIVAL,-59,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Muros y Metales","Walls and Metal",3,3,PF_STOCK|PF_BURN,0,{
 {"botamo",AM_BY,0,11,0,AM_WITH},{"magetta",AM_BY,0,-11,0,AM_WITH},{"frost",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Sicario y Campeones","Assassin and Champions",3,3,PF_FORCE|PF_DRAIN,0,{
 {"hit",AM_RIVAL,171,19,0,AM_OPEN},{"goku",AM_RIVAL,86,23,6,AM_WITH+5},{"jiren",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Alumna Rebelde","Rebel Students",3,3,PF_KI|PF_FORCE,0,{
 {"cabba",AM_RIVAL,-62,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"caulifla",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Chispa Saiyajin","Saiyan Spark",3,3,PF_FORCE|PF_KI,0,{
 {"caulifla",AM_RIVAL,53,24,0,AM_OPEN},{"goku",AM_RIVAL,-53,24,2,AM_WITH},{"kefla/kale",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Chicas de Dos Universos","Girls of Two Universes",3,3,PF_KI|PF_FORCE,0,{
 {"caulifla",AM_BY,0,9,0,AM_WITH},{"kale",AM_BY,0,-9,0,AM_WITH},{"18/videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Sombras de la Tierra","Shadows Over Earth",3,3,PF_BURN|PF_DRAIN,0,{
 {"rage",AM_RIVAL,165,20,0,AM_OPEN},{"haze",AM_RIVAL,80,24,7,AM_WITH+5},{"naturon",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Fuego, Hielo y Mar","Fire, Ice and Sea",3,3,PF_FORCE|PF_DRAIN,0,{
 {"oceanus",AM_RIVAL,-56,25,0,AM_OPEN},{"neo",AM_BY,0,-12,6,AM_WITH},{"eis",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dragón de Siete Estrellas","The Seven-Star Dragon",3,3,PF_DRAIN|PF_LAST,0,{
 {"naturon",AM_RIVAL,77,22,0,AM_OPEN},{"pan",AM_RIVAL,-77,22,0,AM_WITH},{"goku gt",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Honor de Cuatro Estrellas","Four-Star Honour",3,3,PF_FORCE|PF_LAST,0,{
 {"neo",AM_BY,0,10,0,AM_WITH},{"goku gt",AM_BY,0,-10,0,AM_WITH},{"eis/omega/syn",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Última Batalla de GT","Final Battle of GT",3,3,PF_FORCE|PF_LAST,0,{
 {"vegeta gt",AM_RIVAL,159,21,0,AM_OPEN},{"goku gt",AM_RIVAL,74,25,8,AM_WITH+5},{"omega/syn",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Cuerpo Robado","The Stolen Body",3,3,PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,71,23,0,AM_OPEN},{"vegeta gt",AM_RIVAL,-71,23,1,AM_WITH},{"goku gt",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Uub Supera a Buu","Uub Surpasses Buu",3,3,PF_KI|PF_FORCE,0,{
 {"majin buu -super -kid -pura",AM_BY,0,11,0,AM_WITH},{"majuub",AM_BY,0,-11,0,AM_WITH},{"goku gt",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Gemelos Infernales","Hellish Twins",3,3,PF_BURN|PF_STOCK,0,{
 {"17",AM_RIVAL,153,19,0,AM_OPEN},{"super 17",AM_RIVAL,68,23,6,AM_WITH+5},{"gero",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Infierno de GT","Hell Breaks Loose",3,3,PF_FORCE|PF_BURN,0,{
 {"super 17",AM_RIVAL,-44,24,0,AM_OPEN},{"cell",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Mutantes de M-2","Mutants of M-2",3,3,PF_BURN|PF_STOCK,0,{
 {"luud",AM_RIVAL,65,24,0,AM_OPEN},{"rilld",AM_RIVAL,-65,24,2,AM_WITH},{"baby/sigma",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Muñecas de Luud","Cult of Luud",3,3,PF_BURN|PF_DRAIN,0,{
 {"luud",AM_BY,0,9,0,AM_WITH},{"pan",AM_BY,0,-9,0,AM_WITH},{"trunks",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Kefla y la Revolución","Legends of the Revolution",3,3,PF_FORCE|PF_BURN,0,{
 {"kefla kakumei",AM_BY,0,10,0,AM_WITH},{"broly kakumei",AM_BY,0,-10,0,AM_WITH},{"goku kakumei",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Destructor de la Revolución","Destroyer of the Revolution",3,3,PF_FORCE|PF_BURN,0,{
 {"amaron",AM_RIVAL,171,21,0,AM_OPEN},{"dromel",AM_RIVAL,86,25,8,AM_WITH+5},{"bills kakumei",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Traidores de Kebia","Traitors of Kebia",3,3,PF_BURN|PF_DRAIN,0,{
 {"salaga",AM_RIVAL,-62,23,0,AM_OPEN},{"doola",AM_BY,0,-10,4,AM_WITH},{"dromel",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El Rey y sus Guerreros","The King and His Warriors",3,3,PF_FORCE|PF_KI,0,{
 {"rey sadala",AM_RIVAL,53,23,0,AM_OPEN},{"cabba",AM_RIVAL,-53,23,1,AM_WITH},{"caulifla",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Magia de Otra Esperanza","Magic of Another Hope",3,3,PF_BURN|PF_DRAIN,0,{
 {"janemba hope",AM_RIVAL,165,19,0,AM_OPEN},{"cell hope",AM_RIVAL,80,23,6,AM_WITH+5},{"dabura hope",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Androides y Esperanza","Androids and Hope",3,3,PF_STOCK|PF_BURN,0,{
 {"krilin hope",AM_RIVAL,77,24,0,AM_OPEN},{"androide hope",AM_RIVAL,-77,24,2,AM_WITH},{"tenshinhan hope",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Kaioken de la Tierra","Earth's Kaioken",3,3,PF_FORCE|PF_KI,0,{
 {"krilin hope",AM_BY,0,9,0,AM_WITH},{"chaoz hope",AM_BY,0,-9,0,AM_WITH},{"goten hope",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tres Humanos, Mil Batallas","Three Humans, a Thousand Battles",3,3,PF_LAST|PF_KI,0,{
 {"krilin",AM_RIVAL,-50,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"chaoz",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Viejos y Sabios","Old and Wise",3,3,PF_HEAL|PF_KI,0,{
 {"roshi",AM_RIVAL,71,22,0,AM_OPEN},{"abuelo gohan",AM_RIVAL,-71,22,0,AM_WITH},{"kami",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Sangre de Dos Gohan","The Two Gohans",3,3,PF_HEAL|PF_LAST,0,{
 {"abuelo gohan",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Padre y Maestro","Father and Mentor",3,3,PF_FORCE|PF_LAST,0,{
 {"piccolo",AM_RIVAL,153,21,0,AM_OPEN},{"goku",AM_RIVAL,68,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Príncipe, Ladrón y Triclops","Prince, Bandit and Three Eyes",3,3,PF_KI|PF_LAST,0,{
 {"vegeta",AM_RIVAL,-44,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Cabezas Rapadas","Shaven Heads",3,3,PF_KI|PF_STOCK,0,{
 {"krilin",AM_RIVAL,65,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-65,23,1,AM_WITH},{"nappa/jiren",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Cascarrabias","The Grumps",3,3,PF_FORCE|PF_DRAIN,0,{
 {"vegeta",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"bills",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Espadas Cruzadas","Crossed Blades",3,3,PF_FORCE|PF_DRAIN,0,{
 {"trunks",AM_RIVAL,177,19,0,AM_OPEN},{"tapion",AM_RIVAL,92,23,6,AM_WITH+5},{"yajirobe/dabura",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Magos Oscuros","Dark Sorcerers",3,3,PF_DRAIN|PF_LIFE,0,{
 {"babidi",AM_RIVAL,-38,24,0,AM_OPEN},{"towa",AM_BY,0,-11,5,AM_WITH},{"moro",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Inmortales","The Immortals",3,3,PF_HEAL|PF_BURN,0,{
 {"garlic",AM_RIVAL,59,24,0,AM_OPEN},{"zamas",AM_RIVAL,-59,24,2,AM_WITH},{"cell/moro",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Ladrones de Energía","Energy Thieves",3,3,PF_LIFE|PF_KI,0,{
 {"19",AM_BY,0,9,0,AM_WITH},{"gero",AM_BY,0,-9,0,AM_WITH},{"yakon/moro",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Gigantes de Hierro","Iron Giants",3,3,PF_STOCK|PF_BURN,0,{
 {"rilld",AM_RIVAL,171,20,0,AM_OPEN},{"magetta",AM_RIVAL,86,24,7,AM_WITH+5},{"16/metal cooler",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Rugosos y Bravos","Brutes",3,3,PF_FORCE|PF_BURN,0,{
 {"nappa",AM_RIVAL,-62,25,0,AM_OPEN},{"dodoria",AM_BY,0,-12,6,AM_WITH},{"recoome",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Reyes sin Trono","Kings Without a Throne",3,3,PF_FORCE|PF_BURN,0,{
 {"rey vegeta",AM_RIVAL,53,22,0,AM_OPEN},{"cold -ginyu",AM_RIVAL,-53,22,0,AM_WITH},{"slug/rey sadala",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Cazadores de Recompensas","Bounty Hunters",3,3,PF_DRAIN|PF_FORCE,0,{
 {"granolah",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"tao",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Guerreras Implacables","Relentless Warriors",3,3,PF_FORCE|PF_DRAIN,0,{
 {"18",AM_RIVAL,165,21,0,AM_OPEN},{"zangya",AM_RIVAL,80,25,8,AM_WITH+5},{"towa/fasha",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Chicas de la Tierra","Girls of Earth",3,3,PF_KI|PF_HEAL,0,{
 {"videl",AM_RIVAL,-56,23,0,AM_OPEN},{"18",AM_BY,0,-10,4,AM_WITH},{"pan/bra/arale",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Saiyajins de Pura Cepa","Pureblood Saiyans",3,3,PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_RIVAL,77,23,0,AM_OPEN},{"fasha",AM_RIVAL,-77,23,1,AM_WITH},{"gine/kale",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Maldad Azul","Blue Menace",3,3,PF_BURN|PF_DRAIN,0,{
 {"zarbon",AM_BY,0,11,0,AM_WITH},{"burter",AM_BY,0,-11,0,AM_WITH},{"general/zangya",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Rivales Honorables","Honourable Rivals",3,3,PF_FORCE|PF_KI,0,{
 {"hit",AM_RIVAL,159,19,0,AM_OPEN},{"paikuhan",AM_RIVAL,74,23,6,AM_WITH+5},{"jiren/obuni",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Aliados por Necesidad","Allies by Necessity",3,3,PF_LAST|PF_FORCE,0,{
 {"vegeta",AM_RIVAL,-50,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"17/18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Enemigos Redimidos","Redeemed Foes",3,3,PF_LAST|PF_HEAL,0,{
 {"piccolo",AM_RIVAL,71,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,24,2,AM_WITH},{"buu/18/tenshinhan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Traidores al Imperio","Traitors to the Empire",3,3,PF_DRAIN|PF_BURN,0,{
 {"vegeta",AM_BY,0,9,0,AM_WITH},{"ginyu",AM_BY,0,-9,0,AM_WITH},{"tagoma",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Ambición Desmedida","Boundless Ambition",3,3,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,153,20,0,AM_OPEN},{"goku black",AM_RIVAL,68,24,7,AM_WITH+5},{"cell",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Señores del Mal","Lords of Evil",3,3,PF_FORCE|PF_BURN,0,{
 {"rey demonio piccolo",AM_RIVAL,-44,25,0,AM_OPEN},{"freezer",AM_BY,0,-12,6,AM_WITH},{"buu",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Terror de Tres Épocas","Terror of Three Ages",3,3,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,65,22,0,AM_OPEN},{"cell",AM_RIVAL,-65,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Trío de Saiyajins Oscuros","Dark Saiyan Trio",3,3,PF_FORCE|PF_BURN,0,{
 {"turles",AM_BY,0,10,0,AM_WITH},{"cumber",AM_BY,0,-10,0,AM_WITH},{"goku black",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Rosa, Azul y Dorado","Rosé, Blue and Gold",3,3,PF_FORCE|PF_BURN,0,{
 {"goku black",AM_RIVAL,177,21,0,AM_OPEN},{"goku",AM_RIVAL,92,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 1","Divine Mandate of Universe 1",3,3,PF_FORCE|PF_KI,0,{
 {"*u.1",AM_RIVAL,-38,23,0,AM_OPEN},{"awamo",AM_BY,0,-10,4,AM_WITH},{"iwan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Mandato Divino del Universo 2","Divine Mandate of Universe 2",3,3,PF_FORCE|PF_KI,0,{
 {"*u.2",AM_RIVAL,59,23,0,AM_OPEN},{"sour",AM_RIVAL,-59,23,1,AM_WITH},{"helles",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 3","Divine Mandate of Universe 3",3,3,PF_FORCE|PF_KI,0,{
 {"*u.3",AM_BY,0,11,0,AM_WITH},{"camparri",AM_BY,0,-11,0,AM_WITH},{"mosco",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 4","Divine Mandate of Universe 4",3,3,PF_FORCE|PF_KI,0,{
 {"*u.4",AM_RIVAL,171,19,0,AM_OPEN},{"cognac",AM_RIVAL,86,23,6,AM_WITH+5},{"quitela",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 5","Divine Mandate of Universe 5",3,3,PF_FORCE|PF_KI,0,{
 {"*u.5",AM_RIVAL,-62,24,0,AM_OPEN},{"cucatail",AM_BY,0,-11,5,AM_WITH},{"arak",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Mandato Divino del Universo 6","Divine Mandate of Universe 6",3,3,PF_FORCE|PF_KI,0,{
 {"*u.6",AM_RIVAL,53,24,0,AM_OPEN},{"vados",AM_RIVAL,-53,24,2,AM_WITH},{"champa",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 7","Divine Mandate of Universe 7",3,3,PF_FORCE|PF_KI,0,{
 {"goku/vegeta/gohan",AM_BY,0,9,0,AM_WITH},{"wiss",AM_BY,0,-9,0,AM_WITH},{"bills",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 8","Divine Mandate of Universe 8",3,3,PF_FORCE|PF_KI,0,{
 {"*u.8",AM_RIVAL,165,20,0,AM_OPEN},{"korn",AM_RIVAL,80,24,7,AM_WITH+5},{"liquir",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 9","Divine Mandate of Universe 9",3,3,PF_FORCE|PF_KI,0,{
 {"*u.9",AM_RIVAL,-56,25,0,AM_OPEN},{"mojito",AM_BY,0,-12,6,AM_WITH},{"sidra",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Mandato Divino del Universo 10","Divine Mandate of Universe 10",3,3,PF_FORCE|PF_KI,0,{
 {"*u.10",AM_RIVAL,77,22,0,AM_OPEN},{"kus",AM_RIVAL,-77,22,0,AM_WITH},{"rumsshi",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 11","Divine Mandate of Universe 11",3,3,PF_FORCE|PF_KI,0,{
 {"*u.11",AM_BY,0,10,0,AM_WITH},{"marcarita",AM_BY,0,-10,0,AM_WITH},{"vermoud",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Mandato Divino del Universo 12","Divine Mandate of Universe 12",3,3,PF_FORCE|PF_KI,0,{
 {"*u.12",AM_RIVAL,159,21,0,AM_OPEN},{"martinu",AM_RIVAL,74,25,8,AM_WITH+5},{"giin",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
/* (from the pairs: three who know each other) */
{"Dúo del Universo 6 con Goku","Universe 6 Duo with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"jet",AM_RIVAL,165,21,0,AM_OPEN},{"syd",AM_RIVAL,80,25,8,AM_WITH+5},{"goku",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Trío de androides con Goku","Android Trio with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"13",AM_RIVAL,-56,23,0,AM_OPEN},{"15",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Emboscada aérea con Goku","Aerial Ambush with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"comfey",AM_RIVAL,77,23,0,AM_OPEN},{"roselle",AM_RIVAL,-77,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Trueno y hielo con Goku","Thunder and Ice with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"ebifurya",AM_BY,0,11,0,AM_WITH},{"kishime",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ultra Armaduras del Universo 19 con Xeniloum","Ultra Armours of Universe 19 with Xeniloum",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_KI,0,{
 {"eleim",AM_RIVAL,159,19,0,AM_OPEN},{"phipsil",AM_RIVAL,74,23,6,AM_WITH+5},{"xeniloum",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Ultra Armaduras del Universo 19 con Vegetto","Ultra Armours of Universe 19 with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_KI,0,{
 {"eleim",AM_RIVAL,-50,24,0,AM_OPEN},{"xeniloum",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Dioses del Universo 10 con Rumsshi","Gods of Universe 10 with Rumsshi",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gowasu",AM_RIVAL,71,24,0,AM_OPEN},{"kus",AM_RIVAL,-71,24,2,AM_WITH},{"rumsshi",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Disparo reflejado con Tenshinhan","Reflected Shot with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"harmira",AM_BY,0,9,0,AM_WITH},{"prum",AM_BY,0,-9,0,AM_WITH},{"tenshinhan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fieras del Universo 9 con Vegeta","Wild Ones of Universe 9 with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"hop",AM_RIVAL,153,20,0,AM_OPEN},{"sorrel",AM_RIVAL,68,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Fieras del Universo 9 con Goku","Wild Ones of Universe 9 with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"hop",AM_RIVAL,-44,25,0,AM_OPEN},{"sorrel",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Hielo y seda con Vegeta","Ice and Silk with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"hyssop",AM_RIVAL,65,22,0,AM_OPEN},{"oregano",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Hielo y seda con Goku","Ice and Silk with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"hyssop",AM_BY,0,10,0,AM_WITH},{"oregano",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Destrucción del Universo 11 con Toppo","Destruction of Universe 11 with Toppo",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_KI,0,{
 {"marcarita",AM_RIVAL,-38,23,0,AM_OPEN},{"vermoud",AM_BY,0,-10,4,AM_WITH},{"toppo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Los pesados del Universo 4 con Goku","Heavies of Universe 4 with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"monna",AM_RIVAL,59,23,0,AM_OPEN},{"nink",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Belleza masculina con Rabanra","Manly Beauty with Rabanra",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"zarbuto",AM_BY,0,11,0,AM_WITH},{"zirloin",AM_BY,0,-11,0,AM_WITH},{"rabanra",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Belleza masculina con Ribrianne","Manly Beauty with Ribrianne",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"zarbuto",AM_RIVAL,171,19,0,AM_OPEN},{"zirloin",AM_RIVAL,86,23,6,AM_WITH+5},{"ribrianne",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Ingeniería del Universo 3 con Paparoni","Universe 3 Engineering with Paparoni",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"bollarator",AM_RIVAL,53,24,0,AM_OPEN},{"koitsukai",AM_RIVAL,-53,24,2,AM_WITH},{"paparoni",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Hermanos de celda con Saganbo","Cellmates with Saganbo",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"iwaza",AM_RIVAL,-56,25,0,AM_OPEN},{"miza",AM_BY,0,-12,6,AM_WITH},{"saganbo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Formación de las Tropas con Kale","Trooper Formation with Kale",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"kettle",AM_BY,0,10,0,AM_WITH},{"vewon",AM_BY,0,-10,0,AM_WITH},{"kale",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El laboratorio de hielo con el Maestro Roshi","The Ice Laboratory with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"kochin",AM_RIVAL,159,21,0,AM_OPEN},{"wheelo",AM_RIVAL,74,25,8,AM_WITH+5},{"roshi",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Los animales del Universo 4 con el Androide 18","Beasts of Universe 4 with Android 18",3,3,AM_AUTO|PF_BURN,0,{
 {"majora",AM_RIVAL,-50,23,0,AM_OPEN},{"shosa",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Los animales del Universo 4 con Krilin","Beasts of Universe 4 with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"majora",AM_RIVAL,71,23,0,AM_OPEN},{"shosa",AM_RIVAL,-71,23,1,AM_WITH},{"krilin",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Puños del Universo 10 con Goku","Fists of Universe 10 with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"methiop",AM_BY,0,11,0,AM_WITH},{"napapa",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Vida de campeones con Mr. Satan","Champions' Life with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"muesli",AM_RIVAL,153,19,0,AM_OPEN},{"penne",AM_RIVAL,68,23,6,AM_WITH+5},{"satan",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Vida de campeones con Goku","Champions' Life with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"muesli",AM_RIVAL,-44,24,0,AM_OPEN},{"penne",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Visita del creador con Goku","The Creator's Visit with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"neko",AM_RIVAL,65,24,0,AM_OPEN},{"toribot",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Pretendientes del Universo 2 con Ribrianne","Suitors of Universe 2 with Ribrianne",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"rabanra",AM_RIVAL,177,20,0,AM_OPEN},{"zirloin",AM_RIVAL,92,24,7,AM_WITH+5},{"ribrianne",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Tropas de asalto justicieras con Kunshi","Trooper Vanguard with Kunshi",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"tupper",AM_RIVAL,-38,25,0,AM_OPEN},{"zoire",AM_BY,0,-12,6,AM_WITH},{"kunshi",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Guardaespaldas de Moro con Saganbo","Moro's Bodyguards with Saganbo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"yuzun",AM_RIVAL,59,22,0,AM_OPEN},{"zauyogi",AM_RIVAL,-59,22,0,AM_WITH},{"saganbo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Destrucción gemela con Beerus","Twin Destruction with Beerus",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"amaron",AM_BY,0,10,0,AM_WITH},{"dromel",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Destrucción gemela con Vegeta","Twin Destruction with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"amaron",AM_RIVAL,171,21,0,AM_OPEN},{"dromel",AM_RIVAL,86,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Invasión congelada con Goku","Frozen Invasion with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"angila",AM_RIVAL,-62,23,0,AM_OPEN},{"dorodabo",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El parásito con Jaco","The Parasite with Jaco",3,3,AM_AUTO|PF_FORCE,0,{
 {"barbarian",AM_RIVAL,53,23,0,AM_OPEN},{"watagash",AM_RIVAL,-53,23,1,AM_WITH},{"jaco",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El parásito con Gohan","The Parasite with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"barbarian",AM_BY,0,11,0,AM_WITH},{"watagash",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Escamas y colmillos con Goku","Scales and Fangs with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bergamo",AM_RIVAL,165,19,0,AM_OPEN},{"chappil",AM_RIVAL,80,23,6,AM_WITH+5},{"goku",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"El Ejército de la Cinta Roja con Gamma","The Red Ribbon Army with Gamma",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"carmine",AM_RIVAL,77,24,0,AM_OPEN},{"magenta",AM_RIVAL,-77,24,2,AM_WITH},{"gamma",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El Ejército de la Cinta Roja con Piccolo","The Red Ribbon Army with Piccolo",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"carmine",AM_BY,0,9,0,AM_WITH},{"magenta",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Trucos del Universo 4 con el Maestro Roshi","Tricks of Universe 4 with Master Roshi",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dercori",AM_RIVAL,-50,25,0,AM_OPEN},{"ganos",AM_BY,0,-12,6,AM_WITH},{"roshi",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Trucos del Universo 4 con Goku","Tricks of Universe 4 with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dercori",AM_RIVAL,71,22,0,AM_OPEN},{"ganos",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Hijos del Rey Demonio con Goku","Demon King's Children with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"drum",AM_BY,0,10,0,AM_WITH},{"tambourine",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El culto de Luud con Pan","The Cult of Luud with Pan",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"luud",AM_RIVAL,153,21,0,AM_OPEN},{"mucchi",AM_RIVAL,68,25,8,AM_WITH+5},{"pan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El culto de Luud con Trunks","The Cult of Luud with Trunks",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"luud",AM_RIVAL,-44,23,0,AM_OPEN},{"mucchi",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Traducción simultánea con Anilaza","Simultaneous Translation with Anilaza",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"mosco",AM_RIVAL,65,23,0,AM_OPEN},{"paparoni",AM_RIVAL,-65,23,1,AM_WITH},{"anilaza",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hombro con hombro con Dodoria","Shoulder to Shoulder with Dodoria",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"pumbukin",AM_RIVAL,59,24,0,AM_OPEN},{"tottepo",AM_RIVAL,-59,24,2,AM_WITH},{"dodoria",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Máquinas perfectas con Goku","Perfect Machines with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"rilld",AM_BY,0,9,0,AM_WITH},{"super 17",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Saiyans renegados con Raditz","Renegade Saiyans with Raditz",3,3,AM_AUTO|PF_BURN,0,{
 {"scarface",AM_RIVAL,171,20,0,AM_OPEN},{"shorty",AM_RIVAL,86,24,7,AM_WITH+5},{"raditz",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Saiyans renegados con Nappa","Renegade Saiyans with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"scarface",AM_RIVAL,-62,25,0,AM_OPEN},{"shorty",AM_BY,0,-12,6,AM_WITH},{"nappa",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los gemelos de Freezer con Goten","Frieza's Twins with Goten",3,3,AM_AUTO|PF_KI,0,{
 {"abo",AM_RIVAL,53,22,0,AM_OPEN},{"kado",AM_RIVAL,-53,22,0,AM_WITH},{"goten",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Los gemelos de Freezer con Trunks","Frieza's Twins with Trunks",3,3,AM_AUTO|PF_KI,0,{
 {"abo",AM_BY,0,10,0,AM_WITH},{"kado",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Patrulla de Namek con Dodoria","Namek Patrol with Dodoria",3,3,AM_AUTO|PF_KI,0,{
 {"appule",AM_RIVAL,165,21,0,AM_OPEN},{"cui",AM_RIVAL,80,25,8,AM_WITH+5},{"dodoria",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Patrulla de Namek con Vegeta","Namek Patrol with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"appule",AM_RIVAL,-56,23,0,AM_OPEN},{"cui",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Astucia del Universo 4 con Krilin","Cunning of Universe 4 with Krillin",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"caway",AM_RIVAL,77,23,0,AM_OPEN},{"shosa",AM_RIVAL,-77,23,1,AM_WITH},{"krilin",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Rivales del cuartel con Vegeta","Barracks Rivals with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"cui",AM_BY,0,11,0,AM_WITH},{"flayk",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Generales de Sadala con Vegeta","Generals of Sadala with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dromel",AM_RIVAL,159,19,0,AM_OPEN},{"salaga",AM_RIVAL,74,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Los majin de Arinsu con Tamagami","Arinsu's Majins with Tamagami",3,3,AM_AUTO|PF_HEAL,0,{
 {"duu",AM_RIVAL,-50,24,0,AM_OPEN},{"kuu",AM_BY,0,-11,5,AM_WITH},{"tamagami",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Los majin de Arinsu con Goku","Arinsu's Majins with Goku",3,3,AM_AUTO|PF_HEAL,0,{
 {"duu",AM_RIVAL,71,24,0,AM_OPEN},{"kuu",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Reto de los Tamagami con Goku","Tamagami Challenge with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"duu",AM_BY,0,9,0,AM_WITH},{"tamagami",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Los demonios de Garlic con Gohan","Garlic's Demons with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"garlic",AM_RIVAL,153,20,0,AM_OPEN},{"spice",AM_RIVAL,68,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Los demonios de Garlic con Piccolo","Garlic's Demons with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"garlic",AM_RIVAL,-44,25,0,AM_OPEN},{"spice",AM_BY,0,-12,6,AM_WITH},{"piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Bola de tres ojos con Vegeta","The Demon Dragon Ball with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"glorio",AM_RIVAL,65,22,0,AM_OPEN},{"tamagami",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Palacio del Rey de Todo con Goku","The Omni-King's Palace with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"guardaespaldas",AM_BY,0,10,0,AM_WITH},{"zeno",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Piezas de Anilaza con Koitsukai","Anilaza's Parts with Koitsukai",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"panca",AM_RIVAL,177,21,0,AM_OPEN},{"paparoni",AM_RIVAL,92,25,8,AM_WITH+5},{"koitsukai",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Conspiración saiyan con Vegeta","Saiyan Conspiracy with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"pepino",AM_RIVAL,-38,23,0,AM_OPEN},{"salaga",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Conspiración saiyan con Goku","Saiyan Conspiracy with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"pepino",AM_RIVAL,59,23,0,AM_OPEN},{"salaga",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Metal de M-2 con Trunks","Metal of M-2 with Trunks",3,3,AM_AUTO|PF_KI,0,{
 {"rilld",AM_BY,0,11,0,AM_WITH},{"sigma",AM_BY,0,-11,0,AM_WITH},{"trunks",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Metal de M-2 con Goku","Metal of M-2 with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"rilld",AM_RIVAL,171,19,0,AM_OPEN},{"sigma",AM_RIVAL,86,23,6,AM_WITH+5},{"goku",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Los piratas de Turles con Daiz","Turles' Pirates with Daiz",3,3,AM_AUTO|PF_BURN,0,{
 {"amond",AM_RIVAL,-62,24,0,AM_OPEN},{"cacao",AM_BY,0,-11,5,AM_WITH},{"daiz",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Los piratas de Turles con Goku","Turles' Pirates with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"amond",AM_RIVAL,53,24,0,AM_OPEN},{"cacao",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Jóvenes del Universo 4 con Quitela","Youths of Universe 4 with Quitela",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"caway",AM_RIVAL,77,22,0,AM_OPEN},{"ganos",AM_RIVAL,-77,22,0,AM_WITH},{"quitela",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Jóvenes del Universo 4 con el Maestro Roshi","Youths of Universe 4 with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"caway",AM_BY,0,10,0,AM_WITH},{"ganos",AM_BY,0,-10,0,AM_WITH},{"roshi",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Pacto demoníaco con Vegeta","Demonic Pact with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"doola",AM_RIVAL,-50,23,0,AM_OPEN},{"salaga",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Pacto demoníaco con Goku","Demonic Pact with Goku",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"doola",AM_RIVAL,71,23,0,AM_OPEN},{"salaga",AM_RIVAL,-71,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El Escuadrón Acorazado con Piccolo","The Armoured Squadron with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"dore",AM_RIVAL,153,19,0,AM_OPEN},{"neiz",AM_RIVAL,68,23,6,AM_WITH+5},{"piccolo",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Aspirantes al trono de Kami con Piccolo","Rivals for Kami's Throne with Piccolo",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"garlic",AM_RIVAL,-44,24,0,AM_OPEN},{"kami",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Aspirantes al trono de Kami con Goku","Rivals for Kami's Throne with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"garlic",AM_RIVAL,65,24,0,AM_OPEN},{"kami",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Guardianes del Palacio con Vegeta","Guardians of the Lookout with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"kami",AM_RIVAL,177,20,0,AM_OPEN},{"popo",AM_RIVAL,92,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Reto de los Tamagami con Vegeta","Tamagami Challenge with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"kuu",AM_RIVAL,-38,25,0,AM_OPEN},{"tamagami",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Hermanos de la ocarina con Gohan","Brothers of the Ocarina with Gohan",3,3,AM_AUTO|PF_HEAL|PF_BURN,0,{
 {"minotia",AM_RIVAL,59,22,0,AM_OPEN},{"tapion",AM_RIVAL,-59,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Mensajeros sin poder con Mr. Satan","Powerless Messengers with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"monaka",AM_BY,0,10,0,AM_WITH},{"penne",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Mensajeros sin poder con Goku","Powerless Messengers with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"monaka",AM_RIVAL,171,21,0,AM_OPEN},{"penne",AM_RIVAL,86,25,8,AM_WITH+5},{"goku",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Escuelas del pasado con el Maestro Roshi","Schools of the Past with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"mutaito",AM_RIVAL,-62,23,0,AM_OPEN},{"tao",AM_BY,0,-10,4,AM_WITH},{"roshi",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Escuelas del pasado con Goku","Schools of the Past with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"mutaito",AM_RIVAL,53,23,0,AM_OPEN},{"tao",AM_RIVAL,-53,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Visita inesperada con Goku","Unexpected Visit with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"abokado",AM_BY,0,11,0,AM_WITH},{"tarble",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Combate en casa de Baba con el Maestro Roshi","Fight at Baba's Palace with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"abuelo gohan",AM_RIVAL,165,19,0,AM_OPEN},{"devilman",AM_RIVAL,80,23,6,AM_WITH+5},{"roshi",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Combate en casa de Baba con Goku","Fight at Baba's Palace with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"abuelo gohan",AM_RIVAL,-56,24,0,AM_OPEN},{"devilman",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Muralla del Universo 6 con Piccolo","Universe 6 Wall with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"botamo",AM_BY,0,9,0,AM_WITH},{"magetta",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La victoria imposible con Goku","The Impossible Win with Goku",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"botamo",AM_RIVAL,159,20,0,AM_OPEN},{"monaka",AM_RIVAL,74,24,7,AM_WITH+5},{"goku",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Compañeros de la Grulla con Tenshinhan","Crane School Classmates with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"chaoz",AM_RIVAL,-50,25,0,AM_OPEN},{"yurin",AM_BY,0,-12,6,AM_WITH},{"tenshinhan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Compañeros de la Grulla con Goku","Crane School Classmates with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"chaoz",AM_RIVAL,71,22,0,AM_OPEN},{"yurin",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Formación de las Tropas con Jiren","Trooper Formation with Jiren",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"cocotte",AM_BY,0,10,0,AM_WITH},{"kahseral",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El torneo de Baba con Krilin","Baba's Tournament with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"devilman",AM_RIVAL,153,21,0,AM_OPEN},{"nam",AM_RIVAL,68,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El torneo de Baba con el Maestro Roshi","Baba's Tournament with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"devilman",AM_RIVAL,-44,23,0,AM_OPEN},{"nam",AM_BY,0,-10,4,AM_WITH},{"roshi",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El Rey Demonio Gomah con Goku","Demon King Gomah with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"duu",AM_RIVAL,65,23,0,AM_OPEN},{"gomah",AM_RIVAL,-65,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El clan Heeter con Granolah","The Heeters with Granolah",3,3,AM_AUTO|PF_BURN,0,{
 {"gas",AM_RIVAL,177,19,0,AM_OPEN},{"macki",AM_RIVAL,92,23,6,AM_WITH+5},{"granolah",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"El clan Heeter con Freezer","The Heeters with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"gas",AM_RIVAL,-38,24,0,AM_OPEN},{"macki",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Doble agente con Piccolo","Double Agent with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"glorio",AM_RIVAL,59,24,0,AM_OPEN},{"gomah",AM_RIVAL,-59,24,2,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Doble agente con Vegeta","Double Agent with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"glorio",AM_BY,0,9,0,AM_WITH},{"gomah",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fusiones de otra era con Vegetto","Fusions of Another Age with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_RIVAL,171,20,0,AM_OPEN},{"gokoro",AM_RIVAL,86,24,7,AM_WITH+5},{"vegetto",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fusiones de otra era con Goku","Fusions of Another Age with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_RIVAL,-62,25,0,AM_OPEN},{"gokoro",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Restos del ejército con Tagoma","Remnants of the Army with Tagoma",3,3,AM_AUTO|PF_BURN,0,{
 {"shisame",AM_RIVAL,53,22,0,AM_OPEN},{"sorbet",AM_RIVAL,-53,22,0,AM_WITH},{"tagoma",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Restos del ejército con Gohan","Remnants of the Army with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"sorbet",AM_RIVAL,165,21,0,AM_OPEN},{"tagoma",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Hilos de energía con Gohan","Psycho Threads with Gohan",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"bido",AM_RIVAL,77,23,0,AM_OPEN},{"zangya",AM_RIVAL,-77,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Palacio del Rey de Todo con el Androide 17","The Omni-King's Palace with Android 17",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"daishinkan",AM_RIVAL,71,24,0,AM_OPEN},{"zeno",AM_RIVAL,-71,24,2,AM_WITH},{"17",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El Escuadrón Acorazado con Goku","The Armoured Squadron with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"dore",AM_RIVAL,153,20,0,AM_OPEN},{"salza",AM_RIVAL,68,24,7,AM_WITH+5},{"goku",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Experimento oscuro con Trunks","Dark Experiment with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"fuu",AM_RIVAL,65,22,0,AM_OPEN},{"mira",AM_RIVAL,-65,22,0,AM_WITH},{"trunks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Dos medias naranjas con Gohan","Two Mixed Halves with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_BY,0,10,0,AM_WITH},{"vegehan",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Soldados de la doctora con Vegeta","The Doctor's Soldiers with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gomah",AM_RIVAL,177,21,0,AM_OPEN},{"kuu",AM_RIVAL,92,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Soldados de la doctora con Goku","The Doctor's Soldiers with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gomah",AM_RIVAL,-38,23,0,AM_OPEN},{"kuu",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El monstruo y su prisión con Gohan","The Monster and Its Prison with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,59,23,0,AM_OPEN},{"minotia",AM_RIVAL,-59,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Arresto galáctico con Saganbo","Galactic Arrest with Saganbo",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"merus",AM_BY,0,11,0,AM_WITH},{"yunba",AM_BY,0,-11,0,AM_WITH},{"saganbo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El escuadrón de Bardock con Dodoria","Bardock's Crew with Dodoria",3,3,AM_AUTO|PF_KI,0,{
 {"pumbukin",AM_RIVAL,171,19,0,AM_OPEN},{"toma",AM_RIVAL,86,23,6,AM_WITH+5},{"dodoria",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Ladrones de energía con Babidi","Energy Thieves with Babidi",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"spopovich",AM_RIVAL,53,24,0,AM_OPEN},{"yamu",AM_RIVAL,-53,24,2,AM_WITH},{"babidi",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Ladrones de energía con Videl","Energy Thieves with Videl",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"spopovich",AM_BY,0,9,0,AM_WITH},{"yamu",AM_BY,0,-9,0,AM_WITH},{"videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Drenaje de energía con Yamcha","Energy Drain with Yamcha",3,3,AM_AUTO|PF_BURN|PF_HEAL,0,{
 {"19",AM_RIVAL,165,20,0,AM_OPEN},{"gero",AM_RIVAL,80,24,7,AM_WITH+5},{"yamcha",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Drenaje de energía con Vegeta","Energy Drain with Vegeta",3,3,AM_AUTO|PF_BURN|PF_HEAL,0,{
 {"19",AM_RIVAL,-56,25,0,AM_OPEN},{"gero",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Suegros ausentes con el Maestro Roshi","Absent In-Laws with Master Roshi",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"abuelo gohan",AM_RIVAL,77,22,0,AM_OPEN},{"milk",AM_RIVAL,-77,22,0,AM_WITH},{"roshi",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Suegros ausentes con Gohan","Absent In-Laws with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"abuelo gohan",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Mutantes de M-2 con Trunks","Mutants of M-2 with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"baby",AM_RIVAL,159,21,0,AM_OPEN},{"rilld",AM_RIVAL,74,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Mutantes de M-2 con Goku","Mutants of M-2 with Goku",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"baby",AM_RIVAL,-50,23,0,AM_OPEN},{"rilld",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Bola rodante con Goku","Rolling Ball with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"cabba",AM_RIVAL,71,23,0,AM_OPEN},{"monna",AM_RIVAL,-71,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El Planeta Prisión con Trunks","The Prison Planet with Trunks",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"cumber",AM_BY,0,11,0,AM_WITH},{"fuu",AM_BY,0,-11,0,AM_WITH},{"trunks",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El Planeta Prisión con Goku","The Prison Planet with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"cumber",AM_RIVAL,153,19,0,AM_OPEN},{"fuu",AM_RIVAL,68,23,6,AM_WITH+5},{"goku",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Ayuda equivocada con Hit","The Wrong Help with Hit",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,-44,24,0,AM_OPEN},{"rotta",AM_BY,0,-11,5,AM_WITH},{"hit",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Venganza de los Tsufuru con Vegeta","Tuffle Revenge with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"hatchiyack",AM_RIVAL,65,24,0,AM_OPEN},{"lychee",AM_RIVAL,-65,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Venganza de los Tsufuru con Goku","Tuffle Revenge with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"hatchiyack",AM_BY,0,9,0,AM_WITH},{"lychee",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Hilos de energía con Trunks","Psycho Threads with Trunks",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"kogu",AM_RIVAL,177,20,0,AM_OPEN},{"zangya",AM_RIVAL,92,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Arresto galáctico con Moro","Galactic Arrest with Moro",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"merus",AM_RIVAL,-38,25,0,AM_OPEN},{"seven",AM_BY,0,-12,6,AM_WITH},{"moro",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Arresto galáctico con Goku","Galactic Arrest with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"merus",AM_RIVAL,59,22,0,AM_OPEN},{"seven",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Cacería de luchadores con Krilin","Hunt for Fighters with Krillin",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"tambourine",AM_BY,0,10,0,AM_WITH},{"yajirobe",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Cacería de luchadores con el Maestro Roshi","Hunt for Fighters with Master Roshi",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"tambourine",AM_RIVAL,171,21,0,AM_OPEN},{"yajirobe",AM_RIVAL,86,25,8,AM_WITH+5},{"roshi",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Primera planta con Vegeta","First Floor with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"babidi",AM_RIVAL,53,23,0,AM_OPEN},{"pui",AM_RIVAL,-53,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Piratas galácticos con Gohan","Galactic Pirates with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"bido",AM_RIVAL,165,19,0,AM_OPEN},{"bojack",AM_RIVAL,80,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Hilos de justicia con Goku","Threads of Justice with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dyspo",AM_RIVAL,77,24,0,AM_OPEN},{"kunshi",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Compañeras de escuadrón con Toma","Squad Sisters with Toma",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"fasha",AM_BY,0,9,0,AM_WITH},{"gine",AM_BY,0,-9,0,AM_WITH},{"toma",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Compañeras de escuadrón con Bardock","Squad Sisters with Bardock",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"fasha",AM_RIVAL,159,20,0,AM_OPEN},{"gine",AM_RIVAL,74,24,7,AM_WITH+5},{"bardock",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Prisión planetaria con Trunks","Prison Planet with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"fuu",AM_RIVAL,-50,25,0,AM_OPEN},{"hearts",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Prisión planetaria con Goku","Prison Planet with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"fuu",AM_RIVAL,71,22,0,AM_OPEN},{"hearts",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Rencor de Cereal con Freezer","Grudge of Cereal with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"granolah",AM_BY,0,10,0,AM_WITH},{"macki",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Rencor de Cereal con Vegeta","Grudge of Cereal with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"granolah",AM_RIVAL,153,21,0,AM_OPEN},{"macki",AM_RIVAL,68,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El monstruo y su prisión con Trunks","The Monster and Its Prison with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,-44,23,0,AM_OPEN},{"tapion",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El monstruo y su prisión con Vegeta","The Monster and Its Prison with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,65,23,0,AM_OPEN},{"tapion",AM_RIVAL,-65,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Furia desatada con Vegeta","Unleashed Fury with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"amaron",AM_BY,0,11,0,AM_WITH},{"caulifla",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Congelad la Tierra con Piccolo","Freeze the Earth with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"angila",AM_RIVAL,177,19,0,AM_OPEN},{"slug",AM_RIVAL,92,23,6,AM_WITH+5},{"piccolo",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Congelad la Tierra con Goku","Freeze the Earth with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"angila",AM_RIVAL,-38,24,0,AM_OPEN},{"slug",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Energía para Buu con Vegeta","Energy for Buu with Vegeta",3,3,AM_AUTO|PF_KI|PF_LIFE,0,{
 {"babidi",AM_RIVAL,59,24,0,AM_OPEN},{"yamu",AM_RIVAL,-59,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Piratas galácticos con Trunks","Galactic Pirates with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"bojack",AM_RIVAL,171,20,0,AM_OPEN},{"kogu",AM_RIVAL,86,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"El Núcleo del Mal con Trunks","The Core Area with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,-62,25,0,AM_OPEN},{"hearts",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El Núcleo del Mal con Goku","The Core Area with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,53,22,0,AM_OPEN},{"hearts",AM_RIVAL,-53,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Emboscada en Meat con Toma","Ambush on Meat with Toma",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"dodoria",AM_BY,0,10,0,AM_WITH},{"tottepo",AM_BY,0,-10,0,AM_WITH},{"toma",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Congelad la Tierra con Gohan","Freeze the Earth with Gohan",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"dorodabo",AM_RIVAL,165,21,0,AM_OPEN},{"slug",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Rencor de Cereal con Bardock","Grudge of Cereal with Bardock",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gas",AM_RIVAL,-56,23,0,AM_OPEN},{"granolah",AM_BY,0,-10,4,AM_WITH},{"bardock",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Amigos de Bardock con Raditz","Bardock's Friends with Raditz",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gine",AM_BY,0,11,0,AM_WITH},{"toma",AM_BY,0,-11,0,AM_WITH},{"raditz",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Amigos de Bardock con Bardock","Bardock's Friends with Bardock",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gine",AM_RIVAL,159,19,0,AM_OPEN},{"toma",AM_RIVAL,74,23,6,AM_WITH+5},{"bardock",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Cuerpo prestado con Freezer","Borrowed Body with Freezer",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"ginyu",AM_RIVAL,-50,24,0,AM_OPEN},{"tagoma",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Fusiones que nadie vio con Goku","Fusions Nobody Saw with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_BY,0,9,0,AM_WITH},{"gokhan",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Banda de Saganbo con Miza","Saganbo's Gang with Miza",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"kikaza",AM_RIVAL,65,22,0,AM_OPEN},{"saganbo",AM_RIVAL,-65,22,0,AM_WITH},{"miza",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Copia perfecta con Piccolo","Perfect Copy with Piccolo",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"moro",AM_BY,0,10,0,AM_WITH},{"seven",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Copia perfecta con Goku","Perfect Copy with Goku",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"moro",AM_RIVAL,177,21,0,AM_OPEN},{"seven",AM_RIVAL,92,25,8,AM_WITH+5},{"goku",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Banda de Saganbo con Gohan","Saganbo's Gang with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"saganbo",AM_RIVAL,-38,23,0,AM_OPEN},{"shimorekka",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Belleza transformada con el Androide 17","Beauty Transformed with Android 17",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"brianne",AM_RIVAL,59,23,0,AM_OPEN},{"ribrianne",AM_RIVAL,-59,23,1,AM_WITH},{"17",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Reclutas del Universo 6 con Frost","Universe 6 Recruits with Frost",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_BY,0,11,0,AM_WITH},{"champa",AM_BY,0,-11,0,AM_WITH},{"frost",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Reclutas del Universo 6 con Hit","Universe 6 Recruits with Hit",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,171,19,0,AM_OPEN},{"champa",AM_RIVAL,86,23,6,AM_WITH+5},{"hit",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Vapor y orgullo con Frost","Steam and Pride with Frost",3,3,AM_AUTO|PF_FORCE,0,{
 {"cabba",AM_RIVAL,-62,24,0,AM_OPEN},{"magetta",AM_BY,0,-11,5,AM_WITH},{"frost",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Lección de Vados con Caulifla","Vados' Lesson with Caulifla",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"cabba",AM_BY,0,9,0,AM_WITH},{"vados",AM_BY,0,-9,0,AM_WITH},{"caulifla",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Lección de Vados con Hit","Vados' Lesson with Hit",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"cabba",AM_RIVAL,165,20,0,AM_OPEN},{"vados",AM_RIVAL,80,24,7,AM_WITH+5},{"hit",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Zona cerrada con el Androide 18","Closed Zone with Android 18",3,3,AM_AUTO|PF_DRAIN,0,{
 {"caulifla",AM_RIVAL,-56,25,0,AM_OPEN},{"cocotte",AM_BY,0,-12,6,AM_WITH},{"18",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Experimento oscuro con Goku","Dark Experiment with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"fuu",AM_RIVAL,77,22,0,AM_OPEN},{"towa",AM_RIVAL,-77,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Capitanes rivales con Jeice","Rival Captains with Jeice",3,3,AM_AUTO|PF_FORCE,0,{
 {"ginyu",AM_BY,0,10,0,AM_WITH},{"salza",AM_BY,0,-10,0,AM_WITH},{"jeice",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Capitanes rivales con Goku","Rival Captains with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"ginyu",AM_RIVAL,159,21,0,AM_OPEN},{"salza",AM_RIVAL,74,25,8,AM_WITH+5},{"goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Últimos del Universo 6 con Gohan","Last of Universe 6 with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"kefla",AM_RIVAL,-50,23,0,AM_OPEN},{"pirina",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El poder prohibido del ángel con Saganbo","The Angel's Forbidden Power with Saganbo",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"merus",AM_RIVAL,71,23,0,AM_OPEN},{"moro",AM_RIVAL,-71,23,1,AM_WITH},{"saganbo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El poder prohibido del ángel con Goku","The Angel's Forbidden Power with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"merus",AM_BY,0,11,0,AM_WITH},{"moro",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Los señores del tiempo con Broly","The Time Breakers with Broly",3,3,AM_AUTO|PF_BURN,0,{
 {"mira",AM_RIVAL,153,19,0,AM_OPEN},{"towa",AM_RIVAL,68,23,6,AM_WITH+5},{"broly",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Los señores del tiempo con Bardock","The Time Breakers with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"mira",AM_RIVAL,-44,24,0,AM_OPEN},{"towa",AM_BY,0,-11,5,AM_WITH},{"bardock",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Combate del Multiverso con Goku","Multiverse Match with Goku",3,3,AM_AUTO|PF_HEAL|PF_BURN,0,{
 {"nigrissi",AM_RIVAL,65,24,0,AM_OPEN},{"ribrianne",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Banda de Saganbo con Yunba","Saganbo's Gang with Yunba",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"saganbo",AM_BY,0,9,0,AM_WITH},{"yuzun",AM_BY,0,-9,0,AM_WITH},{"yunba",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Hijos de viejos enemigos con Buu","Sons of Old Enemies with Buu",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,177,20,0,AM_OPEN},{"kaiosama",AM_RIVAL,92,24,7,AM_WITH+5},{"buu",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Hijos de viejos enemigos con Trunks","Sons of Old Enemies with Trunks",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,-38,25,0,AM_OPEN},{"kaiosama",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los siervos de Babidi con Goku","Babidi's Servants with Goku",3,3,AM_AUTO|PF_BURN|PF_STOCK,0,{
 {"babidi",AM_RIVAL,59,22,0,AM_OPEN},{"spopovich",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Nueva serie de androides con Piccolo","A New Line of Androids with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"beta",AM_BY,0,10,0,AM_WITH},{"gamma",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Nueva serie de androides con Gohan","A New Line of Androids with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"beta",AM_RIVAL,171,21,0,AM_OPEN},{"gamma",AM_RIVAL,86,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Fuerzas Especiales Ginyu con Freezer","Ginyu Force with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"burter",AM_RIVAL,165,19,0,AM_OPEN},{"guldo",AM_RIVAL,80,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Cometa púrpura con Yamcha","Purple Comet with Yamcha",3,3,AM_AUTO|PF_KI,0,{
 {"burter",AM_RIVAL,77,24,0,AM_OPEN},{"jeice",AM_RIVAL,-77,24,2,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Lección de Vados con Goku","Vados' Lesson with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"caulifla",AM_BY,0,9,0,AM_WITH},{"vados",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Trampa de Champa con Hit","Champa's Trick with Hit",3,3,AM_AUTO|PF_BURN,0,{
 {"champa",AM_RIVAL,159,20,0,AM_OPEN},{"frost",AM_RIVAL,74,24,7,AM_WITH+5},{"hit",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Trampa de Champa con Goku","Champa's Trick with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"champa",AM_RIVAL,-50,25,0,AM_OPEN},{"frost",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Oscuridad total con Goku","Total Darkness with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dabura",AM_RIVAL,71,22,0,AM_OPEN},{"yakon",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Cazadores de namekianos con Freezer","Namekian Hunters with Freezer",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dodoria",AM_BY,0,10,0,AM_WITH},{"nail",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Equipo de Champa con Hit","Champa's Team with Hit",3,3,AM_AUTO|PF_BURN,0,{
 {"frost",AM_RIVAL,153,21,0,AM_OPEN},{"magetta",AM_RIVAL,68,25,8,AM_WITH+5},{"hit",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Equipo de Champa con Piccolo","Champa's Team with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"frost",AM_RIVAL,-44,23,0,AM_OPEN},{"magetta",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La diosa de la belleza con Goku","The Goddess of Beauty with Goku",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"helles",AM_RIVAL,65,23,0,AM_OPEN},{"ribrianne",AM_RIVAL,-65,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Transporte del amor con Goku","Love's Transport with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"jimizu",AM_BY,0,11,0,AM_WITH},{"ribrianne",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Doncellas del amor con el Androide 18","Maidens of Love with Android 18",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"kakunsa",AM_RIVAL,177,19,0,AM_OPEN},{"ribrianne",AM_RIVAL,92,23,6,AM_WITH+5},{"18",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Amor en equipo con Rabanra","Love as a Team with Rabanra",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"ribrianne",AM_RIVAL,-38,24,0,AM_OPEN},{"zarbuto",AM_BY,0,-11,5,AM_WITH},{"rabanra",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Banda de Saganbo con Piccolo","Saganbo's Gang with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"saganbo",AM_RIVAL,59,24,0,AM_OPEN},{"yunba",AM_RIVAL,-59,24,2,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El futuro no se rinde con Trunks","The Future Won't Yield with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"truhan",AM_BY,0,9,0,AM_WITH},{"zamas",AM_BY,0,-9,0,AM_WITH},{"trunks",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fuerzas Especiales Ginyu con Yamcha","Ginyu Force with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"burter",AM_RIVAL,171,20,0,AM_OPEN},{"recoome",AM_RIVAL,86,24,7,AM_WITH+5},{"yamcha",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fuerzas Especiales Ginyu con Vegeta","Ginyu Force with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"burter",AM_RIVAL,-62,25,0,AM_OPEN},{"recoome",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Puntería de la Cinta Roja con Pan","Red Ribbon Marksmen with Pan",3,3,AM_AUTO|PF_BURN,0,{
 {"carmine",AM_RIVAL,53,22,0,AM_OPEN},{"gamma",AM_RIVAL,-53,22,0,AM_WITH},{"pan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Puntería de la Cinta Roja con Piccolo","Red Ribbon Marksmen with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"carmine",AM_BY,0,10,0,AM_WITH},{"gamma",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Los héroes de Magenta con Piccolo","Magenta's Heroes with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"gamma",AM_RIVAL,165,21,0,AM_OPEN},{"magenta",AM_RIVAL,80,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Fuerzas Especiales Ginyu con Goku","Ginyu Force with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"ginyu",AM_RIVAL,-56,23,0,AM_OPEN},{"guldo",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Protección real con Goku","Royal Protection with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"guardaespaldas",AM_RIVAL,77,23,0,AM_OPEN},{"toppo",AM_RIVAL,-77,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"¡Insultos al guardián! con Freezer","Insults at the Gatekeeper! with Freezer",3,3,AM_AUTO|PF_KI,0,{
 {"janemba",AM_RIVAL,159,19,0,AM_OPEN},{"paikuhan",AM_RIVAL,74,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"¡Insultos al guardián! con Vegeta","Insults at the Gatekeeper! with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"janemba",AM_RIVAL,-50,24,0,AM_OPEN},{"paikuhan",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Fantasmas guerreros con Cooler","Ghost Warriors with Cooler",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"lychee",AM_RIVAL,71,24,0,AM_OPEN},{"slug",AM_RIVAL,-71,24,2,AM_WITH},{"cooler",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fantasmas guerreros con Turles","Ghost Warriors with Turles",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"lychee",AM_BY,0,9,0,AM_WITH},{"slug",AM_BY,0,-9,0,AM_WITH},{"turles",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Amor en equipo con Vegeta","Love as a Team with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"rabanra",AM_RIVAL,153,20,0,AM_OPEN},{"ribrianne",AM_RIVAL,68,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Doncellas del amor con el Androide 17","Maidens of Love with Android 17",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"ribrianne",AM_RIVAL,-44,25,0,AM_OPEN},{"rozie",AM_BY,0,-12,6,AM_WITH},{"17",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Doncellas del amor con Goku","Maidens of Love with Goku",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"ribrianne",AM_RIVAL,65,22,0,AM_OPEN},{"rozie",AM_RIVAL,-65,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El sucesor con Jiren","The Successor with Jiren",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"toppo",AM_BY,0,10,0,AM_WITH},{"vermoud",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"De otro cómic con Mr. Satan","From Another Comic with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"arale",AM_RIVAL,177,21,0,AM_OPEN},{"jaco",AM_RIVAL,92,25,8,AM_WITH+5},{"satan",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"De otro cómic con Krilin","From Another Comic with Krillin",3,3,AM_AUTO|PF_KI,0,{
 {"arale",AM_RIVAL,-38,23,0,AM_OPEN},{"jaco",AM_BY,0,-10,4,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Sacrificio demoníaco con Vegeta","Demonic Sacrifice with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"dabura",AM_RIVAL,59,23,0,AM_OPEN},{"doola",AM_RIVAL,-59,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Sacrificio demoníaco con Goku","Demonic Sacrifice with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"dabura",AM_BY,0,11,0,AM_WITH},{"doola",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Emboscada en Meat con Freezer","Ambush on Meat with Freezer",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"dodoria",AM_RIVAL,171,19,0,AM_OPEN},{"toma",AM_RIVAL,86,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Big Bang contra el dragón con Vegeta","Big Bang Against the Dragon with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gogeta",AM_RIVAL,-62,24,0,AM_OPEN},{"shenron",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Big Bang contra el dragón con Goku","Big Bang Against the Dragon with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gogeta",AM_RIVAL,53,24,0,AM_OPEN},{"shenron",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fuerzas Especiales Ginyu con Krilin","Ginyu Force with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"guldo",AM_BY,0,9,0,AM_WITH},{"recoome",AM_BY,0,-9,0,AM_WITH},{"krilin",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Clase baja en apuros con Nappa","Low Class in Trouble with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"raditz",AM_RIVAL,-56,25,0,AM_OPEN},{"scarface",AM_BY,0,-12,6,AM_WITH},{"nappa",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Clase baja en apuros con Goku","Low Class in Trouble with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"raditz",AM_RIVAL,77,22,0,AM_OPEN},{"scarface",AM_RIVAL,-77,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Borrado del futuro con Beerus","Erasure of the Future with Beerus",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_DRAIN,0,{
 {"zamas",AM_RIVAL,159,21,0,AM_OPEN},{"zeno",AM_RIVAL,74,25,8,AM_WITH+5},{"bills",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Borrado del futuro con Goku","Erasure of the Future with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_DRAIN,0,{
 {"zamas",AM_RIVAL,-50,23,0,AM_OPEN},{"zeno",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"¡Conviértete en caramelo! con Goten","Turn Into Candy! with Goten",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"baby",AM_RIVAL,71,23,0,AM_OPEN},{"uub",AM_RIVAL,-71,23,1,AM_WITH},{"goten",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"¡Conviértete en caramelo! con Pan","Turn Into Candy! with Pan",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"baby",AM_BY,0,11,0,AM_WITH},{"uub",AM_BY,0,-11,0,AM_WITH},{"pan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Fusiones inmortales con Gogeta","Immortal Fusions with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,153,19,0,AM_OPEN},{"zamas",AM_RIVAL,68,23,6,AM_WITH+5},{"gogeta",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Fusiones inmortales con Vegetto","Immortal Fusions with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,-44,24,0,AM_OPEN},{"zamas",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Terror de película con Gotenks","Movie Monsters with Gotenks",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,65,24,0,AM_OPEN},{"janemba",AM_RIVAL,-65,24,2,AM_WITH},{"gotenks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Terror de película con Vegeta","Movie Monsters with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_BY,0,9,0,AM_WITH},{"janemba",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La vergüenza de los Kaio con Trunks","The Shame of the Kais with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"kaiosama",AM_RIVAL,177,20,0,AM_OPEN},{"zamas",AM_RIVAL,92,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"La vergüenza de los Kaio con Goku","The Shame of the Kais with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"kaiosama",AM_RIVAL,-38,25,0,AM_OPEN},{"zamas",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los gigantes saiyans con Bardock","The Saiyan Giants with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"borgos",AM_RIVAL,59,22,0,AM_OPEN},{"nappa",AM_RIVAL,-59,22,0,AM_WITH},{"bardock",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Saiyans del Universo 6 con Goku","Universe 6 Saiyans with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,171,21,0,AM_OPEN},{"caulifla",AM_RIVAL,86,25,8,AM_WITH+5},{"goku",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Equipo del Universo 6 con Vegeta","Team Universe 6 with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"cabba",AM_RIVAL,53,23,0,AM_OPEN},{"frost",AM_RIVAL,-53,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Trono del Mundo Demonio con Piccolo","Throne of the Demon Realm with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_BY,0,11,0,AM_WITH},{"gomah",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trono del Mundo Demonio con Vegeta","Throne of the Demon Realm with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_RIVAL,165,19,0,AM_OPEN},{"gomah",AM_RIVAL,80,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Enemigos de los dioses con Jiren","Enemies of the Gods with Jiren",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,-56,24,0,AM_OPEN},{"zamas",AM_BY,0,-11,5,AM_WITH},{"jiren",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Enemigos de los dioses con Gogeta","Enemies of the Gods with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,77,24,0,AM_OPEN},{"zamas",AM_RIVAL,-77,24,2,AM_WITH},{"gogeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Capitán de las Tropas con Jiren","Captain of the Troopers with Jiren",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"kahseral",AM_BY,0,9,0,AM_WITH},{"toppo",AM_BY,0,-9,0,AM_WITH},{"jiren",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Capitán de las Tropas con el Androide 17","Captain of the Troopers with Android 17",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"kahseral",AM_RIVAL,159,20,0,AM_OPEN},{"toppo",AM_RIVAL,74,24,7,AM_WITH+5},{"17",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Los presos de Moro con Piccolo","Moro's Convicts with Piccolo",3,3,AM_AUTO|PF_BURN|PF_HEAL,0,{
 {"moro",AM_RIVAL,-50,25,0,AM_OPEN},{"saganbo",AM_BY,0,-12,6,AM_WITH},{"piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los presos de Moro con Goku","Moro's Convicts with Goku",3,3,AM_AUTO|PF_BURN|PF_HEAL,0,{
 {"moro",AM_RIVAL,71,22,0,AM_OPEN},{"saganbo",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Fruto compartido con Goku","Shared Fruit with Goku",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"rasin",AM_BY,0,10,0,AM_WITH},{"turles",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tiempo corrompido con Turles","Corrupted Time with Turles",3,3,AM_AUTO|PF_BURN,0,{
 {"slug",AM_RIVAL,153,21,0,AM_OPEN},{"towa",AM_RIVAL,68,25,8,AM_WITH+5},{"turles",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Tiempo corrompido con Goku","Corrupted Time with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"slug",AM_RIVAL,-44,23,0,AM_OPEN},{"towa",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Saiyans del Universo 6 con Vegeta","Universe 6 Saiyans with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,65,23,0,AM_OPEN},{"kale",AM_RIVAL,-65,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Imperio del clan Frío con Trunks","Cold Clan Empire with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"cold",AM_RIVAL,177,19,0,AM_OPEN},{"cooler",AM_RIVAL,92,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Guardia de élite con Piccolo","Elite Guard with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,59,24,0,AM_OPEN},{"dore",AM_RIVAL,-59,24,2,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La cápsula de la despedida con Gohan","The Farewell Pod with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gine",AM_RIVAL,171,20,0,AM_OPEN},{"raditz",AM_RIVAL,86,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Danza y Potara a la vez con Vegeta","Dance and Potara at Once with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogeta",AM_RIVAL,53,22,0,AM_OPEN},{"gogetto",AM_RIVAL,-53,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Magia del infierno con Broly","Magic of Hell with Broly",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"janemba",AM_BY,0,10,0,AM_WITH},{"towa",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Magia del infierno con Dabura","Magic of Hell with Dabura",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"janemba",AM_RIVAL,165,21,0,AM_OPEN},{"towa",AM_RIVAL,80,25,8,AM_WITH+5},{"dabura",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Tropa de choque con Goku","Shock Troops with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"nappa",AM_RIVAL,-56,23,0,AM_OPEN},{"scarface",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tropa de choque con Raditz","Shock Troops with Raditz",3,3,AM_AUTO|PF_FORCE,0,{
 {"nappa",AM_RIVAL,77,23,0,AM_OPEN},{"shorty",AM_RIVAL,-77,23,1,AM_WITH},{"raditz",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Trampa en el Torneo con Gohan","Tournament Trap with Gohan",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"videl",AM_BY,0,11,0,AM_WITH},{"yamu",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trampa en el Torneo con Vegeta","Tournament Trap with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"videl",AM_RIVAL,159,19,0,AM_OPEN},{"yamu",AM_RIVAL,74,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Hermanas del Universo 6 con Broly","Universe 6 Sisters with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"caulifla",AM_RIVAL,-50,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Hermanas en una con Vegeta","Sisters in One with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"caulifla",AM_BY,0,9,0,AM_WITH},{"kefla",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fruto compartido con Gohan","Shared Fruit with Gohan",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"daiz",AM_RIVAL,-44,25,0,AM_OPEN},{"turles",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Matadioses contra fusión con Jiren","Godslayer Against Fusion with Jiren",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gogeta",AM_RIVAL,65,22,0,AM_OPEN},{"hearts",AM_RIVAL,-65,22,0,AM_WITH},{"jiren",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Matadioses contra fusión con Freezer","Godslayer Against Fusion with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gogeta",AM_BY,0,10,0,AM_WITH},{"hearts",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Cosecha de Saibaiman con Yamcha","Saibaiman Harvest with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_RIVAL,177,21,0,AM_OPEN},{"saibaiman",AM_RIVAL,92,25,8,AM_WITH+5},{"yamcha",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Cosecha de Saibaiman con Krilin","Saibaiman Harvest with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_RIVAL,-38,23,0,AM_OPEN},{"saibaiman",AM_BY,0,-10,4,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tropa de clase baja con Bardock","Low-Class Squad with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"raditz",AM_RIVAL,59,23,0,AM_OPEN},{"toma",AM_RIVAL,-59,23,1,AM_WITH},{"bardock",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tropa de clase baja con Freezer","Low-Class Squad with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"raditz",AM_BY,0,11,0,AM_WITH},{"toma",AM_BY,0,-11,0,AM_WITH},{"freezer",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Magia del mundo demonio con Trunks","Demon Realm Magic with Trunks",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"babidi",AM_RIVAL,171,19,0,AM_OPEN},{"dabura",AM_RIVAL,86,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Magia del mundo demonio con Piccolo","Demon Realm Magic with Piccolo",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"babidi",AM_RIVAL,-62,24,0,AM_OPEN},{"dabura",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Fantasmas guerreros con Freezer","Ghost Warriors with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,53,24,0,AM_OPEN},{"lychee",AM_RIVAL,-53,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fantasmas guerreros con Vegeta","Ghost Warriors with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_BY,0,9,0,AM_WITH},{"lychee",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Hermanos del mundo demonio con Trunks","Demon Realm Siblings with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"dabura",AM_RIVAL,-56,25,0,AM_OPEN},{"towa",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Hermanos del mundo demonio con Goku","Demon Realm Siblings with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"dabura",AM_RIVAL,77,22,0,AM_OPEN},{"towa",AM_RIVAL,-77,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tropas del Orgullo con Freezer","Pride Troopers with Freezer",3,3,AM_AUTO|PF_KI,0,{
 {"dyspo",AM_BY,0,10,0,AM_WITH},{"toppo",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tropas del Orgullo con Vegeta","Pride Troopers with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"dyspo",AM_RIVAL,159,21,0,AM_OPEN},{"toppo",AM_RIVAL,74,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Tiempo y espacio con Goku","Time and Space with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"hit",AM_RIVAL,-50,23,0,AM_OPEN},{"jimizu",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"¡Justicia policial! con Vegeta","Police Justice! with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"hit",AM_RIVAL,71,23,0,AM_OPEN},{"katopesla",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hermanas en una con el Androide 17","Sisters in One with Android 17",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"kale",AM_BY,0,11,0,AM_WITH},{"kefla",AM_BY,0,-11,0,AM_WITH},{"17",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Revancha del Torneo con Mr. Satan","Tournament Rematch with Mr. Satan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"spopovich",AM_RIVAL,153,19,0,AM_OPEN},{"videl",AM_RIVAL,68,23,6,AM_WITH+5},{"satan",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Revancha del Torneo con Krilin","Tournament Rematch with Krillin",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"spopovich",AM_RIVAL,-44,24,0,AM_OPEN},{"videl",AM_BY,0,-11,5,AM_WITH},{"krilin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Adiós, Ten con Tenshinhan","Goodbye, Tien with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"chaoz",AM_RIVAL,65,24,0,AM_OPEN},{"nappa",AM_RIVAL,-65,24,2,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Adiós, Ten con Yamcha","Goodbye, Tien with Yamcha",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"chaoz",AM_BY,0,9,0,AM_WITH},{"nappa",AM_BY,0,-9,0,AM_WITH},{"yamcha",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El padre estricto con Jiren","A Strict Father with Jiren",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"daishinkan",AM_RIVAL,-38,25,0,AM_OPEN},{"wiss",AM_BY,0,-12,6,AM_WITH},{"jiren",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Conquista planetaria con Turles","Planetary Conquest with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"fasha",AM_RIVAL,59,22,0,AM_OPEN},{"nappa",AM_RIVAL,-59,22,0,AM_WITH},{"turles",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Conquista planetaria con Bardock","Planetary Conquest with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"fasha",AM_BY,0,10,0,AM_WITH},{"nappa",AM_BY,0,-10,0,AM_WITH},{"bardock",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Saiyans sin piedad con Bardock","Merciless Saiyans with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"fasha",AM_RIVAL,171,21,0,AM_OPEN},{"turles",AM_RIVAL,86,25,8,AM_WITH+5},{"bardock",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Saiyans sin piedad con Vegeta","Merciless Saiyans with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"fasha",AM_RIVAL,-62,23,0,AM_OPEN},{"turles",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Peonza de combate con Goku","Battle Spinning Top with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hit",AM_RIVAL,53,23,0,AM_OPEN},{"narirama",AM_RIVAL,-53,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Fantasmas guerreros con Goku","Ghost Warriors with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"lychee",AM_BY,0,11,0,AM_WITH},{"turles",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Suegra y nuera con Goten","Mother- and Daughter-in-Law with Goten",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"milk",AM_RIVAL,165,19,0,AM_OPEN},{"videl",AM_RIVAL,80,23,6,AM_WITH+5},{"goten",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Suegra y nuera con Pan","Mother- and Daughter-in-Law with Pan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"milk",AM_RIVAL,-56,24,0,AM_OPEN},{"videl",AM_BY,0,-11,5,AM_WITH},{"pan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Hermanos ángeles con Goku","Angel Siblings with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"vados",AM_RIVAL,77,24,0,AM_OPEN},{"wiss",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Sangre saiyan del Universo 3 con Vegeta","Saiyan Blood of Universe 3 with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_BY,0,9,0,AM_WITH},{"hanasia",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Sangre saiyan del Universo 3 con Goku","Saiyan Blood of Universe 3 with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,159,20,0,AM_OPEN},{"hanasia",AM_RIVAL,74,24,7,AM_WITH+5},{"goku",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Tiranos del espacio con Freezer","Tyrants of Space with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,-50,25,0,AM_OPEN},{"cooler",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tiranos del espacio con Gohan","Tyrants of Space with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,71,22,0,AM_OPEN},{"cooler",AM_RIVAL,-71,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Puertas del infierno con Buu","Gates of Hell with Buu",3,3,AM_AUTO|PF_BURN,0,{
 {"dabura",AM_BY,0,10,0,AM_WITH},{"janemba",AM_BY,0,-10,0,AM_WITH},{"buu",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Puertas del infierno con Vegeta","Gates of Hell with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"dabura",AM_RIVAL,153,21,0,AM_OPEN},{"janemba",AM_RIVAL,68,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Fusiones de la nueva era con Trunks","Fusions of the New Age with Trunks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gotenks",AM_RIVAL,-44,23,0,AM_OPEN},{"truhan",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Fusiones de la nueva era con Gohan","Fusions of the New Age with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gotenks",AM_RIVAL,65,23,0,AM_OPEN},{"truhan",AM_RIVAL,-65,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La siguiente generación con Gohan","The Next Generation with Gohan",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gotenks",AM_BY,0,11,0,AM_WITH},{"vegehan",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El parásito y la fusión con Gohan","Parasite and Fusion with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"gotenks",AM_RIVAL,177,19,0,AM_OPEN},{"watagash",AM_RIVAL,92,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Drenado en la ciudad con Vegeta","Drained in the City with Vegeta",3,3,AM_AUTO|PF_LIFE,0,{
 {"19",AM_RIVAL,-38,24,0,AM_OPEN},{"yamcha",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Drenado en la ciudad con Goku","Drained in the City with Goku",3,3,AM_AUTO|PF_LIFE,0,{
 {"19",AM_RIVAL,59,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-59,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fusión contra fusión con Goten","Fusion Against Fusion with Goten",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"abo",AM_BY,0,9,0,AM_WITH},{"gotenks",AM_BY,0,-9,0,AM_WITH},{"goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fusión contra fusión con Trunks","Fusion Against Fusion with Trunks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"abo",AM_RIVAL,171,20,0,AM_OPEN},{"gotenks",AM_RIVAL,86,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"El campeón de Champa con Beerus","Champa's Champion with Beerus",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"champa",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El campeón de Champa con Goku","Champa's Champion with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"champa",AM_RIVAL,165,21,0,AM_OPEN},{"hit",AM_RIVAL,80,25,8,AM_WITH+5},{"goku",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Demonio de repuesto con Goku","Spare Demon with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"drum",AM_RIVAL,-56,23,0,AM_OPEN},{"tenshinhan",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Polvo de estrellas purificador con Broly","Purifying Stardust with Broly",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogeta",AM_RIVAL,77,23,0,AM_OPEN},{"janemba",AM_RIVAL,-77,23,1,AM_WITH},{"broly",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Polvo de estrellas purificador con Gotenks","Purifying Stardust with Gotenks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogeta",AM_BY,0,11,0,AM_WITH},{"janemba",AM_BY,0,-11,0,AM_WITH},{"gotenks",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Fusiones de dos universos con Jiren","Fusions of Two Universes with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,-50,24,0,AM_OPEN},{"kefla",AM_BY,0,-11,5,AM_WITH},{"jiren",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Vapor y silencio con Vegeta","Steam and Silence with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hit",AM_RIVAL,71,24,0,AM_OPEN},{"magetta",AM_RIVAL,-71,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Duelo de francotiradores con Krilin","Snipers' Duel with Krillin",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"prum",AM_BY,0,9,0,AM_WITH},{"tenshinhan",AM_BY,0,-9,0,AM_WITH},{"krilin",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Combate del Multiverso con Gohan","Multiverse Match with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"vegetto",AM_RIVAL,153,20,0,AM_OPEN},{"xxi",AM_RIVAL,68,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Emboscada en la montaña con Goku","Mountain Ambush with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"amond",AM_RIVAL,-44,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tiranos del espacio con Piccolo","Tyrants of Space with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,65,22,0,AM_OPEN},{"slug",AM_RIVAL,-65,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tiranos del espacio con Goku","Tyrants of Space with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El namekiano definitivo con Piccolo","The Ultimate Namekian with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,177,21,0,AM_OPEN},{"vegetto",AM_RIVAL,92,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"El namekiano definitivo con Vegeta","The Ultimate Namekian with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,-38,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Justicia mestiza con Beerus","Mixed Justice with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,59,23,0,AM_OPEN},{"zamas",AM_RIVAL,-59,23,1,AM_WITH},{"bills",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Justicia mestiza con Jiren","Mixed Justice with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_BY,0,11,0,AM_WITH},{"zamas",AM_BY,0,-11,0,AM_WITH},{"jiren",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Un cabezazo oportuno con Gohan","A Timely Headbutt with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gotenks",AM_RIVAL,171,19,0,AM_OPEN},{"tagoma",AM_RIVAL,86,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Autodestrucción a traición con Krilin","Treacherous Self-Destruct with Krillin",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"saibaiman",AM_RIVAL,-62,24,0,AM_OPEN},{"yamcha",AM_BY,0,-11,5,AM_WITH},{"krilin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Autodestrucción a traición con Vegeta","Treacherous Self-Destruct with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"saibaiman",AM_RIVAL,53,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-53,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Compañeros de la Grulla con el Maestro Roshi","Crane School Classmates with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"tenshinhan",AM_BY,0,9,0,AM_WITH},{"yurin",AM_BY,0,-9,0,AM_WITH},{"roshi",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tiempo corrompido con Bardock","Corrupted Time with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"towa",AM_RIVAL,165,20,0,AM_OPEN},{"turles",AM_RIVAL,80,24,7,AM_WITH+5},{"bardock",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"El grito de Bardock con Freezer","Bardock's Cry with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,-56,25,0,AM_OPEN},{"gas",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El grito de Bardock con Vegeta","Bardock's Cry with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,77,22,0,AM_OPEN},{"gas",AM_RIVAL,-77,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Máscara del tiempo con Broly","Mask of Time with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_BY,0,10,0,AM_WITH},{"mira",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Máscara del tiempo con Trunks","Mask of Time with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,159,21,0,AM_OPEN},{"mira",AM_RIVAL,74,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Terror de película con Broly","Movie Monsters with Broly",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,-50,23,0,AM_OPEN},{"janemba",AM_BY,0,-10,4,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Terror de película con Gogeta","Movie Monsters with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,71,23,0,AM_OPEN},{"janemba",AM_RIVAL,-71,23,1,AM_WITH},{"gogeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Poses de justicia con el Androide 17","Poses of Justice with Android 17",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"gamma",AM_BY,0,11,0,AM_WITH},{"toppo",AM_BY,0,-11,0,AM_WITH},{"17",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Poses de justicia con Jiren","Poses of Justice with Jiren",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"gamma",AM_RIVAL,153,19,0,AM_OPEN},{"toppo",AM_RIVAL,68,23,6,AM_WITH+5},{"jiren",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Aguas envenenadas con Goku","Poisoned Waters with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"haze",AM_RIVAL,-44,24,0,AM_OPEN},{"pan",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Salto cruzado con el Maestro Roshi","Crossed Leap with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"nam",AM_RIVAL,65,24,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-65,24,2,AM_WITH},{"roshi",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Salto cruzado con Krilin","Crossed Leap with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"nam",AM_BY,0,9,0,AM_WITH},{"tenshinhan",AM_BY,0,-9,0,AM_WITH},{"krilin",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Atrapada en el dragón con Goku","Trapped in the Dragon with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"naturon",AM_RIVAL,177,20,0,AM_OPEN},{"pan",AM_RIVAL,92,24,7,AM_WITH+5},{"goku",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"La dragona del mar con Goku","Dragon of the Sea with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"oceanus",AM_RIVAL,-38,25,0,AM_OPEN},{"pan",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Corriente eléctrica con Goku","Electric Current with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"pan",AM_RIVAL,59,22,0,AM_OPEN},{"rage",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Terror de película con Freezer","Movie Monsters with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"slug",AM_BY,0,10,0,AM_WITH},{"turles",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Terror de película con Piccolo","Movie Monsters with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"slug",AM_RIVAL,171,21,0,AM_OPEN},{"turles",AM_RIVAL,86,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Colmillo del Lobo a la Grulla con Mr. Satan","Wolf Fang at the Crane with Mr. Satan",3,3,AM_AUTO|PF_BURN,0,{
 {"tao",AM_RIVAL,-62,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Colmillo del Lobo a la Grulla con Tenshinhan","Wolf Fang at the Crane with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"tao",AM_RIVAL,53,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-53,23,1,AM_WITH},{"tenshinhan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El escuadrón de Bardock con Vegeta","Bardock's Crew with Vegeta",3,3,AM_AUTO|PF_STOCK,0,{
 {"bardock",AM_BY,0,11,0,AM_WITH},{"fasha",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Amor saiyan con Gohan","Saiyan Love with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bardock",AM_RIVAL,165,19,0,AM_OPEN},{"gine",AM_RIVAL,80,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Amor saiyan con Vegeta","Saiyan Love with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"bardock",AM_RIVAL,-56,24,0,AM_OPEN},{"gine",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Alumnos de Kaio con Gohan","King Kai's Pupils with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"chaoz",AM_RIVAL,77,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-77,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Más rápido que el tiempo con Jiren","Faster Than Time with Jiren",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"dyspo",AM_RIVAL,159,20,0,AM_OPEN},{"hit",AM_RIVAL,74,24,7,AM_WITH+5},{"jiren",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Más rápido que el tiempo con Freezer","Faster Than Time with Freezer",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"dyspo",AM_RIVAL,-50,25,0,AM_OPEN},{"hit",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Donuts contra el coloso con Trunks","Donuts Against the Colossus with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gotenks",AM_RIVAL,71,22,0,AM_OPEN},{"hildegarn",AM_RIVAL,-71,22,0,AM_WITH},{"trunks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Donuts contra el coloso con Gohan","Donuts Against the Colossus with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gotenks",AM_BY,0,10,0,AM_WITH},{"hildegarn",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Alumno y maestro asesino con Goku","Pupil and Assassin with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"tao",AM_RIVAL,153,21,0,AM_OPEN},{"tenshinhan",AM_RIVAL,68,25,8,AM_WITH+5},{"goku",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El escuadrón de Bardock con Freezer","Bardock's Crew with Freezer",3,3,AM_AUTO|PF_STOCK,0,{
 {"bardock",AM_RIVAL,-44,23,0,AM_OPEN},{"toma",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Combate en casa de Kaio con Vegeta","Fight at King Kai's with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"burter",AM_RIVAL,65,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-65,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Combate en casa de Kaio con Goku","Fight at King Kai's with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"burter",AM_BY,0,11,0,AM_WITH},{"yamcha",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Suma de villanos con Freezer","Sum of Villains with Freezer",3,3,AM_AUTO|PF_LIFE|PF_FORCE,0,{
 {"buu",AM_RIVAL,177,19,0,AM_OPEN},{"cellbuzer",AM_RIVAL,92,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Campeones del Universo 6 con Vegeta","Universe 6 Champions with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,59,24,0,AM_OPEN},{"hit",AM_RIVAL,-59,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Secuestro fallido con Piccolo","A Failed Kidnapping with Piccolo",3,3,AM_AUTO|PF_DRAIN,0,{
 {"carmine",AM_BY,0,9,0,AM_WITH},{"pan",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Kikoho de la escuela Grulla con Gohan","Crane School Tri-Beam with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"chaoz",AM_RIVAL,-62,25,0,AM_OPEN},{"tenshinhan",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Barrera de justicia con el Androide 18","Barrier of Justice with Android 18",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"cocotte",AM_RIVAL,53,22,0,AM_OPEN},{"jiren",AM_RIVAL,-53,22,0,AM_WITH},{"18",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Prisión planetaria con Broly","Prison Planet with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Prisión planetaria con Vegeta","Prison Planet with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,165,21,0,AM_OPEN},{"vegetto",AM_RIVAL,80,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Danza y Potara a la vez con Buu","Dance and Potara at Once with Buu",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,-56,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Danza y Potara a la vez con Goku","Dance and Potara at Once with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,77,23,0,AM_OPEN},{"vegetto",AM_RIVAL,-77,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La muñeca de Luud con Goku","Luud's Doll with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"luud",AM_BY,0,11,0,AM_WITH},{"pan",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Convertida en muñeca con Trunks","Turned Into a Doll with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"mucchi",AM_RIVAL,159,19,0,AM_OPEN},{"pan",AM_RIVAL,74,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Convertida en muñeca con Goku","Turned Into a Doll with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"mucchi",AM_RIVAL,-50,24,0,AM_OPEN},{"pan",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Lágrimas del abuelo con Vegeta","Grandpa's Tears with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"pan",AM_RIVAL,71,24,0,AM_OPEN},{"shenron",AM_RIVAL,-71,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Lágrimas del abuelo con Goku","Grandpa's Tears with Goku",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"pan",AM_BY,0,9,0,AM_WITH},{"shenron",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La fuerza Sigma con Trunks","The Sigma Force with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"pan",AM_RIVAL,153,20,0,AM_OPEN},{"sigma",AM_RIVAL,68,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"La fuerza Sigma con Goku","The Sigma Force with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"pan",AM_RIVAL,-44,25,0,AM_OPEN},{"sigma",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Reservas de la Tierra con el Maestro Roshi","Earth's Reserves with Master Roshi",3,3,AM_AUTO|PF_HEAL,0,{
 {"yajirobe",AM_RIVAL,65,22,0,AM_OPEN},{"yamcha",AM_RIVAL,-65,22,0,AM_WITH},{"roshi",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Reservas de la Tierra con Tenshinhan","Earth's Reserves with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"yajirobe",AM_BY,0,10,0,AM_WITH},{"yamcha",AM_BY,0,-10,0,AM_WITH},{"tenshinhan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Fuerza parasitada con Gohan","Parasitised Strength with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"barbarian",AM_RIVAL,177,21,0,AM_OPEN},{"goten",AM_RIVAL,92,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Deuda de cuarenta años con Broly","A Forty-Year Debt with Broly",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-38,23,0,AM_OPEN},{"granolah",AM_BY,0,-10,4,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Deuda de cuarenta años con Freezer","A Forty-Year Debt with Freezer",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bardock",AM_RIVAL,59,23,0,AM_OPEN},{"granolah",AM_RIVAL,-59,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Protege el Sagrado Mundo con Vegeta","Protect the Sacred World with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"buu",AM_BY,0,11,0,AM_WITH},{"kibitoshin",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Dos Majin muy raros con Vegeta","Two Odd Majins with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,171,19,0,AM_OPEN},{"neko",AM_RIVAL,86,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Campeones del Universo 6 con Vados","Universe 6 Champions with Vados",3,3,AM_AUTO|PF_KI,0,{
 {"caulifla",AM_RIVAL,-62,24,0,AM_OPEN},{"hit",AM_BY,0,-11,5,AM_WITH},{"vados",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Campeones del Universo 6 con Goku","Universe 6 Champions with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"caulifla",AM_RIVAL,53,24,0,AM_OPEN},{"hit",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Terror de película con Goku","Movie Monsters with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"cooler",AM_BY,0,9,0,AM_WITH},{"gogeta",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Anfitrión del Torneo con Beerus","Host of the Tournament with Beerus",3,3,AM_AUTO|PF_KI|PF_FORCE,0,{
 {"daishinkan",AM_RIVAL,165,20,0,AM_OPEN},{"jiren",AM_RIVAL,80,24,7,AM_WITH+5},{"bills",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Anfitrión del Torneo con el Androide 17","Host of the Tournament with Android 17",3,3,AM_AUTO|PF_KI|PF_FORCE,0,{
 {"daishinkan",AM_RIVAL,-56,25,0,AM_OPEN},{"jiren",AM_BY,0,-12,6,AM_WITH},{"17",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Equipo de Champa con Freezer","Champa's Team with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"frost",AM_RIVAL,77,22,0,AM_OPEN},{"hit",AM_RIVAL,-77,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Equipo de Champa con Vegeta","Champa's Team with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"frost",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El golpe del androide con el Androide 18","The Android's Blow with Android 18",3,3,AM_AUTO|PF_LIFE,0,{
 {"gero",AM_RIVAL,159,21,0,AM_OPEN},{"yamcha",AM_RIVAL,74,25,8,AM_WITH+5},{"18",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"El golpe del androide con Trunks","The Android's Blow with Trunks",3,3,AM_AUTO|PF_LIFE,0,{
 {"gero",AM_RIVAL,-50,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Primera elección con Beerus","First Choice with Beerus",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_RIVAL,71,23,0,AM_OPEN},{"vegetto",AM_RIVAL,-71,23,1,AM_WITH},{"bills",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Primera elección con Gohan","First Choice with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_BY,0,11,0,AM_WITH},{"vegetto",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Duelo de hermanos con Trunks","Duel of Brothers with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"goten",AM_RIVAL,153,19,0,AM_OPEN},{"kado",AM_RIVAL,68,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Un amigo de la ocarina con Gohan","A Friend of the Ocarina with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goten",AM_RIVAL,-44,24,0,AM_OPEN},{"minotia",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Combate en casa de Kaio con Recoome","Fight at King Kai's with Recoome",3,3,AM_AUTO|PF_KI,0,{
 {"jeice",AM_RIVAL,65,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-65,24,2,AM_WITH},{"recoome",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Vida de montaña con el Maestro Roshi","Mountain Life with Master Roshi",3,3,AM_AUTO|PF_HEAL,0,{
 {"tenshinhan",AM_BY,0,9,0,AM_WITH},{"yajirobe",AM_BY,0,-9,0,AM_WITH},{"roshi",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Vida de montaña con Krilin","Mountain Life with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"tenshinhan",AM_RIVAL,177,20,0,AM_OPEN},{"yajirobe",AM_RIVAL,92,24,7,AM_WITH+5},{"krilin",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Máscara del tiempo con Goku","Mask of Time with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-38,25,0,AM_OPEN},{"towa",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El zorro de las colas con Goku","The Fox of Many Tails with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_KI,0,{
 {"bills",AM_RIVAL,59,22,0,AM_OPEN},{"liquir",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Hija de la fusión con Piccolo","Daughter of the Fusion with Piccolo",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bra",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Hija de la fusión con Trunks","Daughter of the Fusion with Trunks",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bra",AM_RIVAL,171,21,0,AM_OPEN},{"vegetto",AM_RIVAL,86,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Ilusiones de ninja con Goku","Ninja Illusions with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dercori",AM_RIVAL,-62,23,0,AM_OPEN},{"roshi",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Hermanastros con Trunks","Half-Brothers with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goten",AM_RIVAL,53,23,0,AM_OPEN},{"xicor",AM_RIVAL,-53,23,1,AM_WITH},{"trunks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hermanastros con Gohan","Half-Brothers with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goten",AM_BY,0,11,0,AM_WITH},{"xicor",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Campeones del Universo 6 con el Androide 17","Universe 6 Champions with Android 17",3,3,AM_AUTO|PF_KI,0,{
 {"hit",AM_RIVAL,165,19,0,AM_OPEN},{"kale",AM_RIVAL,80,23,6,AM_WITH+5},{"17",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Campeones del Universo 6 con Caulifla","Universe 6 Champions with Caulifla",3,3,AM_AUTO|PF_KI,0,{
 {"hit",AM_RIVAL,-56,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"caulifla",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Un día tranquilo con Goku","A Quiet Day with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"muesli",AM_RIVAL,77,24,0,AM_OPEN},{"satan",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Invasores saiyans con Turles","Saiyan Invaders with Turles",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_BY,0,9,0,AM_WITH},{"raditz",AM_BY,0,-9,0,AM_WITH},{"turles",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Invasores saiyans con Tenshinhan","Saiyan Invaders with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_RIVAL,159,20,0,AM_OPEN},{"raditz",AM_RIVAL,74,24,7,AM_WITH+5},{"tenshinhan",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Clones de clase baja con Freezer","Low-Class Lookalikes with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"raditz",AM_RIVAL,-50,25,0,AM_OPEN},{"turles",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Clones de clase baja con Piccolo","Low-Class Lookalikes with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"raditz",AM_RIVAL,71,22,0,AM_OPEN},{"turles",AM_RIVAL,-71,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Combate en casa de Kaio con Krilin","Fight at King Kai's with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"recoome",AM_BY,0,10,0,AM_WITH},{"yamcha",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Combate en casa de Kaio con Gohan","Fight at King Kai's with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"recoome",AM_RIVAL,153,21,0,AM_OPEN},{"yamcha",AM_RIVAL,68,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Aprendices de destructor con Vegeta","Destroyers in Training with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"amaron",AM_RIVAL,-44,23,0,AM_OPEN},{"bills",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Traición en Meat con Tora","Betrayal on Meat with Tora",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"bardock",AM_RIVAL,65,23,0,AM_OPEN},{"dodoria",AM_RIVAL,-65,23,1,AM_WITH},{"tora",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Traición en Meat con Pumbukin","Betrayal on Meat with Pumbukin",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"bardock",AM_BY,0,11,0,AM_WITH},{"dodoria",AM_BY,0,-11,0,AM_WITH},{"pumbukin",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Dos eras legendarias con Vegeta","Two Legendary Eras with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,177,19,0,AM_OPEN},{"shallot",AM_RIVAL,92,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Dos eras legendarias con Goku","Two Legendary Eras with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,-38,24,0,AM_OPEN},{"shallot",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rayo del corazón impuro con Krilin","Impure Heart Beam with Krillin",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"buu",AM_RIVAL,59,24,0,AM_OPEN},{"devilman",AM_RIVAL,-59,24,2,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fuera de mi mundo con Buu","Out of My World with Buu",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_BY,0,9,0,AM_WITH},{"janemba",AM_BY,0,-9,0,AM_WITH},{"buu",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fuera de mi mundo con Broly","Out of My World with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_RIVAL,171,20,0,AM_OPEN},{"janemba",AM_RIVAL,86,24,7,AM_WITH+5},{"broly",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fusiones de dos universos con Gogeta","Fusions of Two Universes with Gogeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_RIVAL,-62,25,0,AM_OPEN},{"kefla",AM_BY,0,-12,6,AM_WITH},{"gogeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fusiones de dos universos con Gohan","Fusions of Two Universes with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_RIVAL,53,22,0,AM_OPEN},{"kefla",AM_RIVAL,-53,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Herederos del mañana con Mr. Satan","Heirs of Tomorrow with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Herederos del mañana con Buu","Heirs of Tomorrow with Buu",3,3,AM_AUTO|PF_FORCE,0,{
 {"gotenks",AM_RIVAL,165,21,0,AM_OPEN},{"uub",AM_RIVAL,80,25,8,AM_WITH+5},{"buu",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Gravedad contra fuerza con Freezer","Gravity Against Strength with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,-56,23,0,AM_OPEN},{"jiren",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Gravedad contra fuerza con Goku","Gravity Against Strength with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,77,23,0,AM_OPEN},{"jiren",AM_RIVAL,-77,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La técnica del sello con Krilin","The Sealing Technique with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"mutaito",AM_BY,0,11,0,AM_WITH},{"roshi",AM_BY,0,-11,0,AM_WITH},{"krilin",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Magia del sello con Goku","Sealing Magic with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"roshi",AM_RIVAL,159,19,0,AM_OPEN},{"yurin",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Maestro y primer alumno con Gohan","Master and First Pupil with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"abuelo gohan",AM_RIVAL,-50,24,0,AM_OPEN},{"roshi",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Maestro y primer alumno con Goku","Master and First Pupil with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"abuelo gohan",AM_RIVAL,71,24,0,AM_OPEN},{"roshi",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Devuélveme al abuelo con Goten","Give Grandpa Back with Goten",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"baby",AM_BY,0,9,0,AM_WITH},{"pan",AM_BY,0,-9,0,AM_WITH},{"goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Devuélveme al abuelo con Trunks","Give Grandpa Back with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"baby",AM_RIVAL,153,20,0,AM_OPEN},{"pan",AM_RIVAL,68,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Los exiliados de Vampa con Freezer","Exiles of Vampa with Freezer",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"broly",AM_RIVAL,-44,25,0,AM_OPEN},{"cheelai",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los exiliados de Vampa con Vegeta","Exiles of Vampa with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"broly",AM_RIVAL,65,22,0,AM_OPEN},{"cheelai",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Ira heredada con Freezer","Inherited Wrath with Freezer",3,3,AM_AUTO|PF_FORCE|PF_STOCK,0,{
 {"broly",AM_BY,0,10,0,AM_WITH},{"paragus",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Ira heredada con Goku","Inherited Wrath with Goku",3,3,AM_AUTO|PF_FORCE|PF_STOCK,0,{
 {"broly",AM_RIVAL,177,21,0,AM_OPEN},{"paragus",AM_RIVAL,92,25,8,AM_WITH+5},{"goku",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"La armadura Kebia con Vegeta","The Kebia Armour with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"broly",AM_RIVAL,-38,23,0,AM_OPEN},{"pepino",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La armadura Kebia con Goku","The Kebia Armour with Goku",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"broly",AM_RIVAL,59,23,0,AM_OPEN},{"pepino",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El final de todo mal con Vegeta","The End of All Evil with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"buu",AM_BY,0,11,0,AM_WITH},{"gogetto",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El enemigo de toda la vida con Trunks","A Lifelong Enemy with Trunks",3,3,AM_AUTO|PF_KI|PF_FORCE|PF_LAST,0,{
 {"buu",AM_RIVAL,171,19,0,AM_OPEN},{"kaiosama",AM_RIVAL,86,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"El enemigo de toda la vida con Vegeta","A Lifelong Enemy with Vegeta",3,3,AM_AUTO|PF_KI|PF_FORCE|PF_LAST,0,{
 {"buu",AM_RIVAL,-62,24,0,AM_OPEN},{"kaiosama",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"A prueba de tentaciones con Krilin","Proof Against Temptation with Krillin",3,3,AM_AUTO|PF_DRAIN,0,{
 {"caway",AM_RIVAL,53,24,0,AM_OPEN},{"roshi",AM_RIVAL,-53,24,2,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Mercado de planetas con el Dr. Lychee","Planet Trade with Dr. Lychee",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_BY,0,9,0,AM_WITH},{"turles",AM_BY,0,-9,0,AM_WITH},{"lychee",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Mercado de planetas con Piccolo","Planet Trade with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_RIVAL,165,20,0,AM_OPEN},{"turles",AM_RIVAL,80,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Justicia veloz con Freezer","Swift Justice with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"dyspo",AM_RIVAL,-56,25,0,AM_OPEN},{"jiren",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Justicia veloz con Vegeta","Swift Justice with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"dyspo",AM_RIVAL,77,22,0,AM_OPEN},{"jiren",AM_RIVAL,-77,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El viejo y el fénix con Goku","The Old Man and the Phoenix with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"ganos",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Visita en casa de Satán con Beerus","Visit to Satan's Mansion with Beerus",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_RIVAL,159,21,0,AM_OPEN},{"tarble",AM_RIVAL,74,25,8,AM_WITH+5},{"bills",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Visita en casa de Satán con Trunks","Visit to Satan's Mansion with Trunks",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_RIVAL,-50,23,0,AM_OPEN},{"tarble",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Abuela y nieta con Mr. Satan","Grandmother and Granddaughter with Mr. Satan",3,3,AM_AUTO|PF_HEAL,0,{
 {"milk",AM_RIVAL,71,23,0,AM_OPEN},{"pan",AM_RIVAL,-71,23,1,AM_WITH},{"satan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Abuela y nieta con Goten","Grandmother and Granddaughter with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"milk",AM_BY,0,11,0,AM_WITH},{"pan",AM_BY,0,-11,0,AM_WITH},{"goten",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Agua para la aldea con Goku","Water for the Village with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"nam",AM_RIVAL,-44,24,0,AM_OPEN},{"roshi",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Cacería de luchadores con Goku","Hunt for Fighters with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"roshi",AM_RIVAL,65,24,0,AM_OPEN},{"tambourine",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El más fuerte del mundo con Piccolo","The World's Strongest with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"roshi",AM_BY,0,9,0,AM_WITH},{"wheelo",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El más fuerte del mundo con Gohan","The World's Strongest with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"roshi",AM_RIVAL,177,20,0,AM_OPEN},{"wheelo",AM_RIVAL,92,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Parásito tsufuru con Trunks","Tuffle Parasite with Trunks",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,-38,25,0,AM_OPEN},{"goten",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Parásito tsufuru con Gohan","Tuffle Parasite with Gohan",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,59,22,0,AM_OPEN},{"goten",AM_RIVAL,-59,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Dioses gemelos con Goku","Twin Gods with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"champa",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Reunión de los dioses con Goku","Meeting of the Gods with Goku",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"bills",AM_RIVAL,171,21,0,AM_OPEN},{"daishinkan",AM_RIVAL,86,25,8,AM_WITH+5},{"goku",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"El más fuerte del universo con Mr. Satan","The Strongest in the Universe with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bills",AM_RIVAL,-62,23,0,AM_OPEN},{"monaka",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El más fuerte del universo con Vegeta","The Strongest in the Universe with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bills",AM_RIVAL,53,23,0,AM_OPEN},{"monaka",AM_RIVAL,-53,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Borrado universal con Goku","Universal Erasure with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN|PF_DRAIN,0,{
 {"bills",AM_BY,0,11,0,AM_WITH},{"zeno",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Nueva generación con el Androide 18","New Generation with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"bra",AM_RIVAL,165,19,0,AM_OPEN},{"pan",AM_RIVAL,80,23,6,AM_WITH+5},{"18",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Nueva generación con Mr. Satan","New Generation with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"bra",AM_RIVAL,-56,24,0,AM_OPEN},{"pan",AM_BY,0,-11,5,AM_WITH},{"satan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rayo del corazón puro con Krilin","Devilmite Beam with Krillin",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"devilman",AM_RIVAL,77,24,0,AM_OPEN},{"roshi",AM_RIVAL,-77,24,2,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Rayo del corazón puro con Goku","Devilmite Beam with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"devilman",AM_BY,0,9,0,AM_WITH},{"roshi",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Madre y entrenadora con Mr. Satan","Mother and Trainer with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goten",AM_RIVAL,159,20,0,AM_OPEN},{"milk",AM_RIVAL,74,24,7,AM_WITH+5},{"satan",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Madre y entrenadora con el Maestro Roshi","Mother and Trainer with Master Roshi",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goten",AM_RIVAL,-50,25,0,AM_OPEN},{"milk",AM_BY,0,-12,6,AM_WITH},{"roshi",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Potara de dos universos con Jiren","Potara of Two Universes with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"kefla",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Héroes de mentira con Vegeta","Fake Heroes with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"monaka",AM_RIVAL,153,21,0,AM_OPEN},{"satan",AM_RIVAL,68,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Héroes de mentira con Goku","Fake Heroes with Goku",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"monaka",AM_RIVAL,-44,23,0,AM_OPEN},{"satan",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Reclutamiento saiyan con Freezer","Saiyan Recruitment with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_RIVAL,65,23,0,AM_OPEN},{"turles",AM_RIVAL,-65,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Reclutamiento saiyan con Piccolo","Saiyan Recruitment with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"nappa",AM_BY,0,11,0,AM_WITH},{"turles",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Invasión de los mil con Freezer","Invasion of the Thousand with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"roshi",AM_RIVAL,177,19,0,AM_OPEN},{"shisame",AM_RIVAL,92,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Invasión de los mil con Piccolo","Invasion of the Thousand with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"roshi",AM_RIVAL,-38,24,0,AM_OPEN},{"shisame",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Tortuga contra Grulla con Mr. Satan","Turtle Against Crane with Mr. Satan",3,3,AM_AUTO|PF_BURN,0,{
 {"roshi",AM_RIVAL,59,24,0,AM_OPEN},{"tao",AM_RIVAL,-59,24,2,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Tortuga contra Grulla con Yamcha","Turtle Against Crane with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"roshi",AM_BY,0,9,0,AM_WITH},{"tao",AM_BY,0,-9,0,AM_WITH},{"yamcha",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Combate comprado con Goku","A Bought Fight with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"satan",AM_RIVAL,171,20,0,AM_OPEN},{"tao",AM_RIVAL,86,24,7,AM_WITH+5},{"goku",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Ilusiones de guerra con Gohan","Illusions of War with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"17",AM_RIVAL,-62,25,0,AM_OPEN},{"shantza",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Encuentro de príncipes con Gohan","A Meeting of Princes with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bills",AM_RIVAL,53,22,0,AM_OPEN},{"tarble",AM_RIVAL,-53,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Encuentro de príncipes con Vegeta","A Meeting of Princes with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"tarble",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Amigos de la familia con el Androide 18","Friends of the Family with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,165,21,0,AM_OPEN},{"goten",AM_RIVAL,80,25,8,AM_WITH+5},{"18",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Amigos de la familia con Mr. Satan","Friends of the Family with Mr. Satan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,-56,23,0,AM_OPEN},{"goten",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Poder reforzado con Trunks","Villainous Mode with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,77,23,0,AM_OPEN},{"mira",AM_RIVAL,-77,23,1,AM_WITH},{"trunks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Poder reforzado con Goku","Villainous Mode with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"mira",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El sello del Gran Kaio con Freezer","Seal of the Grand Kai with Freezer",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"buu",AM_RIVAL,159,19,0,AM_OPEN},{"moro",AM_RIVAL,74,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"El sello del Gran Kaio con Piccolo","Seal of the Grand Kai with Piccolo",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"buu",AM_RIVAL,-50,24,0,AM_OPEN},{"moro",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Danza de dos generaciones con Beerus","Dance of Two Generations with Beerus",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,71,24,0,AM_OPEN},{"gotenks",AM_RIVAL,-71,24,2,AM_WITH},{"bills",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Venganza de un padre con Krilin","A Father's Revenge with Krillin",3,3,AM_AUTO|PF_LAST,0,{
 {"satan",AM_RIVAL,153,20,0,AM_OPEN},{"spopovich",AM_RIVAL,68,24,7,AM_WITH+5},{"krilin",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Venganza de un padre con Gohan","A Father's Revenge with Gohan",3,3,AM_AUTO|PF_LAST,0,{
 {"satan",AM_RIVAL,-44,25,0,AM_OPEN},{"spopovich",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Duelo de Potara con Jiren","Potara Duel with Jiren",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"vegetto",AM_RIVAL,65,22,0,AM_OPEN},{"zamas",AM_RIVAL,-65,22,0,AM_WITH},{"jiren",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Duelo de Potara con Gogeta","Potara Duel with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"vegetto",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"gogeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El insecto invisible con Gohan","The Invisible Insect with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"17",AM_RIVAL,177,21,0,AM_OPEN},{"damom",AM_RIVAL,92,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Justicia para el futuro con el Androide 18","Justice for the Future with Android 18",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"17",AM_RIVAL,-38,23,0,AM_OPEN},{"gohanks",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Justicia para el futuro con Trunks","Justice for the Future with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"17",AM_RIVAL,59,23,0,AM_OPEN},{"gohanks",AM_RIVAL,-59,23,1,AM_WITH},{"trunks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Puños del amor con Goku","Fists of Love with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_BY,0,11,0,AM_WITH},{"rozie",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Combate sin ojos con Krilin","Fight Without Eyes with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_RIVAL,171,19,0,AM_OPEN},{"majora",AM_RIVAL,86,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Conjuro de Majin con Piccolo","Majin Spell with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"babidi",AM_RIVAL,-62,24,0,AM_OPEN},{"buu",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Conjuro de Majin con Trunks","Majin Spell with Trunks",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"babidi",AM_RIVAL,53,24,0,AM_OPEN},{"buu",AM_RIVAL,-53,24,2,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Padre e hijo de clase baja con Nappa","Low-Class Father and Son with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_BY,0,9,0,AM_WITH},{"raditz",AM_BY,0,-9,0,AM_WITH},{"nappa",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Padre e hijo de clase baja con Turles","Low-Class Father and Son with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,165,20,0,AM_OPEN},{"raditz",AM_RIVAL,80,24,7,AM_WITH+5},{"turles",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Prueba para una fusión con Gohan","A Trial for a Fusion with Gohan",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"bills",AM_RIVAL,-56,25,0,AM_OPEN},{"gokhan",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Prueba para una fusión con Goku","A Trial for a Fusion with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"bills",AM_RIVAL,77,22,0,AM_OPEN},{"gokhan",AM_RIVAL,-77,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Saiyans malignos con Trunks","Evil Saiyans with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_BY,0,10,0,AM_WITH},{"cumber",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Saiyans malignos con Vegeta","Evil Saiyans with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,159,21,0,AM_OPEN},{"cumber",AM_RIVAL,74,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Héroes con capa con Krilin","Caped Heroes with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"jaco",AM_RIVAL,-50,23,0,AM_OPEN},{"satan",AM_BY,0,-10,4,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Héroes con capa con Vegeta","Caped Heroes with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"jaco",AM_RIVAL,71,23,0,AM_OPEN},{"satan",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Amenaza inesperada con el Androide 17","Unexpected Threat with Android 17",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"jiren",AM_BY,0,11,0,AM_WITH},{"kefla",AM_BY,0,-11,0,AM_WITH},{"17",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Amenaza inesperada con Gohan","Unexpected Threat with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"jiren",AM_RIVAL,153,19,0,AM_OPEN},{"kefla",AM_RIVAL,68,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"El abanico de fuego con Mr. Satan","The Banshō Fan with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"milk",AM_RIVAL,-44,24,0,AM_OPEN},{"roshi",AM_BY,0,-11,5,AM_WITH},{"satan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El abanico de fuego con Gohan","The Banshō Fan with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"milk",AM_RIVAL,65,24,0,AM_OPEN},{"roshi",AM_RIVAL,-65,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Consuegros con Videl","The In-Laws with Videl",3,3,AM_AUTO|PF_HEAL,0,{
 {"milk",AM_BY,0,9,0,AM_WITH},{"satan",AM_BY,0,-9,0,AM_WITH},{"videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Consuegros con Gohan","The In-Laws with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"milk",AM_RIVAL,177,20,0,AM_OPEN},{"satan",AM_RIVAL,92,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Guerreros caídos con Nappa","Fallen Warriors with Nappa",3,3,AM_AUTO|PF_LAST,0,{
 {"raditz",AM_RIVAL,-38,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"nappa",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Guerreros caídos con Tenshinhan","Fallen Warriors with Tenshinhan",3,3,AM_AUTO|PF_LAST,0,{
 {"raditz",AM_RIVAL,59,22,0,AM_OPEN},{"yamcha",AM_RIVAL,-59,22,0,AM_WITH},{"tenshinhan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Glotones de la isla con Krilin","The Island's Gluttons with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_BY,0,10,0,AM_WITH},{"yajirobe",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Glotones de la isla con Gohan","The Island's Gluttons with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,171,21,0,AM_OPEN},{"yajirobe",AM_RIVAL,86,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Presos en la ciudad con Piccolo","Convicts in the City with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,-62,23,0,AM_OPEN},{"yunba",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Justicia para el futuro con Gohan","Justice for the Future with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"18",AM_RIVAL,53,23,0,AM_OPEN},{"gohanks",AM_RIVAL,-53,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Zorro acorralado con Krilin","Cornered Fox with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_BY,0,11,0,AM_WITH},{"shosa",AM_BY,0,-11,0,AM_WITH},{"krilin",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Peso de roca con Krilin","Weight of Stone with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"18",AM_RIVAL,165,19,0,AM_OPEN},{"tupper",AM_RIVAL,80,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Dulce y dinamita con el Androide 18","Sweets and Dynamite with Android 18",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,-56,24,0,AM_OPEN},{"buu",AM_BY,0,-11,5,AM_WITH},{"18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Dulce y dinamita con Mr. Satan","Sweets and Dynamite with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,77,24,0,AM_OPEN},{"buu",AM_RIVAL,-77,24,2,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"De compras con el campeón con el Androide 18","Shopping With the Champion with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_BY,0,9,0,AM_WITH},{"satan",AM_BY,0,-9,0,AM_WITH},{"18",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"De compras con el campeón con Piccolo","Shopping With the Champion with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,159,20,0,AM_OPEN},{"satan",AM_RIVAL,74,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Las dos fusiones con Jiren","The Two Fusions with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,-50,25,0,AM_OPEN},{"vegetto",AM_BY,0,-12,6,AM_WITH},{"jiren",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Las dos fusiones con Beerus","The Two Fusions with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,71,22,0,AM_OPEN},{"vegetto",AM_RIVAL,-71,22,0,AM_WITH},{"bills",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Justicia torcida con Beerus","Twisted Justice with Beerus",3,3,AM_AUTO|PF_BURN,0,{
 {"jiren",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Justicia torcida con Freezer","Twisted Justice with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"jiren",AM_RIVAL,153,21,0,AM_OPEN},{"zamas",AM_RIVAL,68,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Los alumnos de Goku con Goten","Goku's Pupils with Goten",3,3,AM_AUTO|PF_KI,0,{
 {"pan",AM_RIVAL,-44,23,0,AM_OPEN},{"uub",AM_BY,0,-10,4,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Los alumnos de Goku con Gotenks","Goku's Pupils with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"pan",AM_RIVAL,65,23,0,AM_OPEN},{"uub",AM_RIVAL,-65,23,1,AM_WITH},{"gotenks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Guerreros caídos con Freezer","Fallen Warriors with Freezer",3,3,AM_AUTO|PF_LAST,0,{
 {"raditz",AM_BY,0,11,0,AM_WITH},{"tenshinhan",AM_BY,0,-11,0,AM_WITH},{"freezer",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Guerreros caídos con Piccolo","Fallen Warriors with Piccolo",3,3,AM_AUTO|PF_LAST,0,{
 {"raditz",AM_RIVAL,177,19,0,AM_OPEN},{"tenshinhan",AM_RIVAL,92,23,6,AM_WITH+5},{"piccolo",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Salto al núcleo con el Androide 18","Leap at the Core with Android 18",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"17",AM_RIVAL,-38,24,0,AM_OPEN},{"anilaza",AM_BY,0,-11,5,AM_WITH},{"18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Salto al núcleo con Freezer","Leap at the Core with Freezer",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"17",AM_RIVAL,59,24,0,AM_OPEN},{"anilaza",AM_RIVAL,-59,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El superdeseo con Goku","The Super Wish with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"17",AM_BY,0,9,0,AM_WITH},{"daishinkan",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Hojas de justicia con Jiren","Blades of Justice with Jiren",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,171,20,0,AM_OPEN},{"kahseral",AM_RIVAL,86,24,7,AM_WITH+5},{"jiren",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Tres habilidades robadas con Piccolo","Three Stolen Skills with Piccolo",3,3,AM_AUTO|PF_LIFE|PF_DRAIN,0,{
 {"17",AM_RIVAL,-62,25,0,AM_OPEN},{"seven",AM_BY,0,-12,6,AM_WITH},{"piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tres habilidades robadas con Gohan","Three Stolen Skills with Gohan",3,3,AM_AUTO|PF_LIFE|PF_DRAIN,0,{
 {"17",AM_RIVAL,53,22,0,AM_OPEN},{"seven",AM_RIVAL,-53,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El universo salvado con Goku","The Universe Spared with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"zeno",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Los últimos de su raza con Freezer","The Last of Their Kind with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,165,21,0,AM_OPEN},{"granolah",AM_RIVAL,80,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Los últimos de su raza con Piccolo","The Last of Their Kind with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,-56,23,0,AM_OPEN},{"granolah",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Hambre y furia con Freezer","Hunger and Fury with Freezer",3,3,AM_AUTO|PF_LIFE,0,{
 {"broly",AM_RIVAL,77,23,0,AM_OPEN},{"moro",AM_RIVAL,-77,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hambre y furia con Piccolo","Hunger and Fury with Piccolo",3,3,AM_AUTO|PF_LIFE,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"moro",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Dulces del Infierno con Freezer","Sweets of Hell with Freezer",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"buu",AM_RIVAL,159,19,0,AM_OPEN},{"janemba",AM_RIVAL,74,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Dulces del Infierno con Vegeta","Sweets of Hell with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"buu",AM_RIVAL,-50,24,0,AM_OPEN},{"janemba",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"La otra mitad con Goten","The Other Half with Goten",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"buu",AM_RIVAL,71,24,0,AM_OPEN},{"uub",AM_RIVAL,-71,24,2,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La otra mitad con Krilin","The Other Half with Krillin",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"buu",AM_BY,0,9,0,AM_WITH},{"uub",AM_BY,0,-9,0,AM_WITH},{"krilin",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Justicia sin capa con el Androide 18","Justice Without a Cape with Android 18",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,153,20,0,AM_OPEN},{"jiren",AM_RIVAL,68,24,7,AM_WITH+5},{"18",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Justicia sin capa con el Androide 17","Justice Without a Cape with Android 17",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,-44,25,0,AM_OPEN},{"jiren",AM_BY,0,-12,6,AM_WITH},{"17",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Nueva generación de la Tierra con Gotenks","Earth's New Generation with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,65,22,0,AM_OPEN},{"uub",AM_RIVAL,-65,22,0,AM_WITH},{"gotenks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Nueva generación de la Tierra con Krilin","Earth's New Generation with Krillin",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Béisbol del Universo 7 con el Androide 18","Universe 7 Baseball with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"videl",AM_RIVAL,177,21,0,AM_OPEN},{"yamcha",AM_RIVAL,92,25,8,AM_WITH+5},{"18",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Béisbol del Universo 7 con Mr. Satan","Universe 7 Baseball with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"videl",AM_RIVAL,-38,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Sacrificio de una hermana con Freezer","A Sister's Sacrifice with Freezer",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"18",AM_RIVAL,59,23,0,AM_OPEN},{"anilaza",AM_RIVAL,-59,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Sacrificio de una hermana con Goku","A Sister's Sacrifice with Goku",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"18",AM_BY,0,11,0,AM_WITH},{"anilaza",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"¡Un dios de broma! con Mr. Satan","A Gag of a God! with Mr. Satan",3,3,AM_AUTO|PF_LAST,0,{
 {"arale",AM_RIVAL,171,19,0,AM_OPEN},{"bills",AM_RIVAL,86,23,6,AM_WITH+5},{"satan",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"¡Un dios de broma! con Freezer","A Gag of a God! with Freezer",3,3,AM_AUTO|PF_LAST,0,{
 {"arale",AM_RIVAL,-62,24,0,AM_OPEN},{"bills",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"¡Eres muy fuerte! con el Androide 18","You're So Strong! with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"arale",AM_RIVAL,53,24,0,AM_OPEN},{"satan",AM_RIVAL,-53,24,2,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"¡Eres muy fuerte! con Krilin","You're So Strong! with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"arale",AM_BY,0,9,0,AM_WITH},{"satan",AM_BY,0,-9,0,AM_WITH},{"krilin",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Soldados del rey con Turles","The King's Soldiers with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,165,20,0,AM_OPEN},{"nappa",AM_RIVAL,80,24,7,AM_WITH+5},{"turles",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Soldados del rey con Broly","The King's Soldiers with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-56,25,0,AM_OPEN},{"nappa",AM_BY,0,-12,6,AM_WITH},{"broly",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Saiyans de clase baja con Freezer","Low-Class Saiyans with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,77,22,0,AM_OPEN},{"turles",AM_RIVAL,-77,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Saiyans de clase baja con Gohan","Low-Class Saiyans with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_BY,0,10,0,AM_WITH},{"turles",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Poder reforzado con Bardock","Villainous Mode with Bardock",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,159,21,0,AM_OPEN},{"towa",AM_RIVAL,74,25,8,AM_WITH+5},{"bardock",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Mafuba al tramposo con Piccolo","Containment Wave for a Cheat with Piccolo",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,-50,23,0,AM_OPEN},{"roshi",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Mafuba al tramposo con Freezer","Containment Wave for a Cheat with Freezer",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,71,23,0,AM_OPEN},{"roshi",AM_RIVAL,-71,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Rescate de la guardería con el Androide 18","Nursery Rescue with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"gamma",AM_BY,0,11,0,AM_WITH},{"pan",AM_BY,0,-11,0,AM_WITH},{"18",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Rescate de la guardería con el Androide 17","Nursery Rescue with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"gamma",AM_RIVAL,153,19,0,AM_OPEN},{"pan",AM_RIVAL,68,23,6,AM_WITH+5},{"17",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"El combate soñado con Beerus","The Dream Match with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,-44,24,0,AM_OPEN},{"jiren",AM_BY,0,-11,5,AM_WITH},{"bills",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El combate soñado con Broly","The Dream Match with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"gogeta",AM_RIVAL,65,24,0,AM_OPEN},{"jiren",AM_RIVAL,-65,24,2,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Orgullo de las Tropas con el Androide 17","Pride of the Troopers with Android 17",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_BY,0,9,0,AM_WITH},{"toppo",AM_BY,0,-9,0,AM_WITH},{"17",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Orgullo de las Tropas con Beerus","Pride of the Troopers with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_RIVAL,177,20,0,AM_OPEN},{"toppo",AM_RIVAL,92,24,7,AM_WITH+5},{"bills",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Guerreros caídos con Krilin","Fallen Warriors with Krillin",3,3,AM_AUTO|PF_LAST,0,{
 {"nappa",AM_RIVAL,-38,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"krilin",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Guerreros caídos con Gohan","Fallen Warriors with Gohan",3,3,AM_AUTO|PF_LAST,0,{
 {"nappa",AM_RIVAL,59,22,0,AM_OPEN},{"yamcha",AM_RIVAL,-59,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Los androides de Gero con Krilin","Gero's Androids with Krillin",3,3,AM_AUTO|PF_KI,0,{
 {"16",AM_BY,0,10,0,AM_WITH},{"17",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Los androides de Gero con Trunks","Gero's Androids with Trunks",3,3,AM_AUTO|PF_KI,0,{
 {"16",AM_RIVAL,171,21,0,AM_OPEN},{"17",AM_RIVAL,86,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Fuerza salvaje con Vegeta","Wild Strength with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-62,23,0,AM_OPEN},{"caulifla",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Fuerza salvaje con Goku","Wild Strength with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,53,23,0,AM_OPEN},{"caulifla",AM_RIVAL,-53,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Bajo el mismo sello con Krilin","Under the Same Mark with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"buu",AM_BY,0,11,0,AM_WITH},{"dabura",AM_BY,0,-11,0,AM_WITH},{"krilin",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Bajo el mismo sello con Trunks","Under the Same Mark with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"buu",AM_RIVAL,165,19,0,AM_OPEN},{"dabura",AM_RIVAL,80,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Kikoho final con Yamcha","Final Tri-Beam with Yamcha",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"nappa",AM_RIVAL,-56,24,0,AM_OPEN},{"tenshinhan",AM_BY,0,-11,5,AM_WITH},{"yamcha",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Una bolsa para la aldea con Goten","A Prize for the Village with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"satan",AM_BY,0,9,0,AM_WITH},{"uub",AM_BY,0,-9,0,AM_WITH},{"goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Una bolsa para la aldea con Buu","A Prize for the Village with Buu",3,3,AM_AUTO|PF_HEAL,0,{
 {"satan",AM_RIVAL,159,20,0,AM_OPEN},{"uub",AM_RIVAL,74,24,7,AM_WITH+5},{"buu",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Los androides de Gero con Piccolo","Gero's Androids with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"16",AM_RIVAL,-50,25,0,AM_OPEN},{"18",AM_BY,0,-12,6,AM_WITH},{"piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los androides de Gero con Gohan","Gero's Androids with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"16",AM_RIVAL,71,22,0,AM_OPEN},{"18",AM_RIVAL,-71,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Creador traicionado con Trunks","Betrayed Creator with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Creador traicionado con Freezer","Betrayed Creator with Freezer",3,3,AM_AUTO|PF_DRAIN,0,{
 {"17",AM_RIVAL,153,21,0,AM_OPEN},{"gero",AM_RIVAL,68,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Hakai a un traidor con Vegetto","Hakai for a Traitor with Vegetto",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"bills",AM_RIVAL,-44,23,0,AM_OPEN},{"zamas",AM_BY,0,-10,4,AM_WITH},{"vegetto",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Hakai a un traidor con Freezer","Hakai for a Traitor with Freezer",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"bills",AM_RIVAL,65,23,0,AM_OPEN},{"zamas",AM_RIVAL,-65,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Furia del Infierno con Freezer","Fury of Hell with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"janemba",AM_BY,0,-11,0,AM_WITH},{"freezer",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Furia del Infierno con Vegeta","Fury of Hell with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,177,19,0,AM_OPEN},{"janemba",AM_RIVAL,92,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Furia legendaria con Vegeta","Legendary Fury with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,-38,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Furia legendaria con Goku","Legendary Fury with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,59,24,0,AM_OPEN},{"kale",AM_RIVAL,-59,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El sobrino desconocido con Bardock","The Unknown Nephew with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"goten",AM_BY,0,9,0,AM_WITH},{"raditz",AM_BY,0,-9,0,AM_WITH},{"bardock",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El sobrino desconocido con Piccolo","The Unknown Nephew with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"goten",AM_RIVAL,171,20,0,AM_OPEN},{"raditz",AM_RIVAL,86,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Moda y puñetazos con Trunks","Fashion and Fists with Trunks",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,-62,25,0,AM_OPEN},{"bra",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Moda y puñetazos con Piccolo","Fashion and Fists with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,53,22,0,AM_OPEN},{"bra",AM_RIVAL,-53,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Creador traicionado con Vegeta","Betrayed Creator with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"18",AM_BY,0,10,0,AM_WITH},{"gero",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Creador traicionado con Goku","Betrayed Creator with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"18",AM_RIVAL,165,21,0,AM_OPEN},{"gero",AM_RIVAL,80,25,8,AM_WITH+5},{"goku",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Héroes de la televisión con Pan","Television Heroes with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"gamma",AM_RIVAL,-56,23,0,AM_OPEN},{"satan",AM_BY,0,-10,4,AM_WITH},{"pan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Héroes de la televisión con el Androide 18","Television Heroes with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"gamma",AM_RIVAL,77,23,0,AM_OPEN},{"satan",AM_RIVAL,-77,23,1,AM_WITH},{"18",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Madre e hija con Goten","Mother and Daughter with Goten",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"pan",AM_BY,0,11,0,AM_WITH},{"videl",AM_BY,0,-11,0,AM_WITH},{"goten",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Madre e hija con Krilin","Mother and Daughter with Krillin",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"pan",AM_RIVAL,159,19,0,AM_OPEN},{"videl",AM_RIVAL,74,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Rival para un dios con Broly","A God's Rival with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,-50,24,0,AM_OPEN},{"gogeta",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rival para un dios con Freezer","A God's Rival with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,71,24,0,AM_OPEN},{"gogeta",AM_RIVAL,-71,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Candidatos a destructor con Freezer","Candidates for Destroyer with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bills",AM_BY,0,9,0,AM_WITH},{"toppo",AM_BY,0,-9,0,AM_WITH},{"freezer",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Candidatos a destructor con Gohan","Candidates for Destroyer with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bills",AM_RIVAL,153,20,0,AM_OPEN},{"toppo",AM_RIVAL,68,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Bondad de Majin con Goten","Majin Kindness with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,-44,25,0,AM_OPEN},{"videl",AM_BY,0,-12,6,AM_WITH},{"goten",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Bondad de Majin con el Androide 18","Majin Kindness with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,65,22,0,AM_OPEN},{"videl",AM_RIVAL,-65,22,0,AM_WITH},{"18",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Primera lección de vuelo con el Androide 18","First Flying Lesson with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Primera lección de vuelo con Krilin","First Flying Lesson with Krillin",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,177,21,0,AM_OPEN},{"videl",AM_RIVAL,92,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"El combate soñado con Jiren","The Dream Match with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"hit",AM_RIVAL,-38,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"jiren",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El combate soñado con Freezer","The Dream Match with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"hit",AM_RIVAL,59,23,0,AM_OPEN},{"vegetto",AM_RIVAL,-59,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Más allá de los dioses con Buu","Beyond the Gods with Buu",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_BY,0,11,0,AM_WITH},{"wiss",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Más allá de los dioses con Beerus","Beyond the Gods with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_RIVAL,171,19,0,AM_OPEN},{"wiss",AM_RIVAL,86,23,6,AM_WITH+5},{"bills",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Cañones cruzados con el Androide 18","Crossed Cannons with Android 18",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"17",AM_RIVAL,-62,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Cañones cruzados con Vegeta","Crossed Cannons with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"17",AM_RIVAL,53,24,0,AM_OPEN},{"kale",AM_RIVAL,-53,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Barrera contra Potara con Gohan","Barrier Against Potara with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"17",AM_BY,0,9,0,AM_WITH},{"kefla",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Barrera contra Potara con Vegeta","Barrier Against Potara with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"17",AM_RIVAL,165,20,0,AM_OPEN},{"kefla",AM_RIVAL,80,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Androides de otro mundo con Krilin","Androids of Another World with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"18",AM_RIVAL,-56,25,0,AM_OPEN},{"arale",AM_BY,0,-12,6,AM_WITH},{"krilin",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Androides de otro mundo con Freezer","Androids of Another World with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"18",AM_RIVAL,77,22,0,AM_OPEN},{"arale",AM_RIVAL,-77,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Duelo de hermanas con Vegeta","Duel of Sisters with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"18",AM_BY,0,10,0,AM_WITH},{"caulifla",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Duelo de hermanas con Goku","Duel of Sisters with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"18",AM_RIVAL,159,21,0,AM_OPEN},{"caulifla",AM_RIVAL,74,25,8,AM_WITH+5},{"goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"La batalla definitiva con Cooler","The Ultimate Battle with Cooler",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"broly",AM_RIVAL,-50,23,0,AM_OPEN},{"gogeta",AM_BY,0,-10,4,AM_WITH},{"cooler",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La batalla definitiva con Gotenks","The Ultimate Battle with Gotenks",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"broly",AM_RIVAL,71,23,0,AM_OPEN},{"gogeta",AM_RIVAL,-71,23,1,AM_WITH},{"gotenks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Fusión de padres e hijos con Buu","Fusion of Fathers and Sons with Buu",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gotenks",AM_BY,0,11,0,AM_WITH},{"vegetto",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Fusión de padres e hijos con Beerus","Fusion of Fathers and Sons with Beerus",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gotenks",AM_RIVAL,153,19,0,AM_OPEN},{"vegetto",AM_RIVAL,68,23,6,AM_WITH+5},{"bills",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Cañones cruzados con Goku","Crossed Cannons with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"18",AM_RIVAL,-44,24,0,AM_OPEN},{"kale",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El último pudin con Goten","The Last Pudding with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,65,24,0,AM_OPEN},{"wiss",AM_RIVAL,-65,24,2,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El último pudin con Mr. Satan","The Last Pudding with Mr. Satan",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_BY,0,9,0,AM_WITH},{"wiss",AM_BY,0,-9,0,AM_WITH},{"satan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Postre para el ángel con Beerus","Dessert for the Angel with Beerus",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_RIVAL,177,20,0,AM_OPEN},{"wiss",AM_RIVAL,92,24,7,AM_WITH+5},{"bills",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Postre para el ángel con Mr. Satan","Dessert for the Angel with Mr. Satan",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_RIVAL,-38,25,0,AM_OPEN},{"wiss",AM_BY,0,-12,6,AM_WITH},{"satan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tiempo y fuerza con el Androide 17","Time and Strength with Android 17",3,3,AM_AUTO|PF_BURN,0,{
 {"hit",AM_RIVAL,59,22,0,AM_OPEN},{"jiren",AM_RIVAL,-59,22,0,AM_WITH},{"17",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tiempo y fuerza con Beerus","Time and Strength with Beerus",3,3,AM_AUTO|PF_BURN,0,{
 {"hit",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"bills",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Orgullo de la familia Satán con Buu","Satan Family Pride with Buu",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"satan",AM_RIVAL,-62,23,0,AM_OPEN},{"videl",AM_BY,0,-10,4,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Guerreros de la Tierra con el Maestro Roshi","Earth's Warriors with Master Roshi",3,3,AM_AUTO|PF_KI,0,{
 {"tenshinhan",AM_RIVAL,53,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-53,23,1,AM_WITH},{"roshi",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Guerreros de la Tierra con el Androide 18","Earth's Warriors with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"tenshinhan",AM_BY,0,11,0,AM_WITH},{"yamcha",AM_BY,0,-11,0,AM_WITH},{"18",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Androides de hoy y de ayer con Krilin","Androids Old and New with Krillin",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,165,19,0,AM_OPEN},{"gamma",AM_RIVAL,80,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Androides de hoy y de ayer con el Androide 18","Androids Old and New with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,-56,24,0,AM_OPEN},{"gamma",AM_BY,0,-11,5,AM_WITH},{"18",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El amor no puede con todo con el Androide 18","Love Cannot Win It All with Android 18",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,77,24,0,AM_OPEN},{"ribrianne",AM_RIVAL,-77,24,2,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El amor no puede con todo con Vegeta","Love Cannot Win It All with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_BY,0,9,0,AM_WITH},{"ribrianne",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Terror de película con Trunks","Movie Monsters with Trunks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,159,20,0,AM_OPEN},{"cooler",AM_RIVAL,74,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Terror de película con Gohan","Movie Monsters with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,-50,25,0,AM_OPEN},{"cooler",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Valor ante el monstruo con Pan","Courage Before the Monster with Pan",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"broly",AM_RIVAL,71,22,0,AM_OPEN},{"videl",AM_RIVAL,-71,22,0,AM_WITH},{"pan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Valor ante el monstruo con Goten","Courage Before the Monster with Goten",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"broly",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Autodestrucción protectora con Krilin","Protective Self-Destruct with Krillin",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"17",AM_RIVAL,153,21,0,AM_OPEN},{"toppo",AM_RIVAL,68,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Autodestrucción protectora con Freezer","Protective Self-Destruct with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"17",AM_RIVAL,-44,23,0,AM_OPEN},{"toppo",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Androides de hoy y de ayer con Piccolo","Androids Old and New with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,65,23,0,AM_OPEN},{"gamma",AM_RIVAL,-65,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Androides de hoy y de ayer con Gohan","Androids Old and New with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_BY,0,11,0,AM_WITH},{"gamma",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El amor de Krilin gana con Vegeta","Krillin's Love Wins with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"18",AM_RIVAL,177,19,0,AM_OPEN},{"ribrianne",AM_RIVAL,92,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"El amor de Krilin gana con Goku","Krillin's Love Wins with Goku",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"18",AM_RIVAL,-38,24,0,AM_OPEN},{"ribrianne",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Fuerza de élite con Piccolo","Elite Strength with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,171,20,0,AM_OPEN},{"nappa",AM_RIVAL,86,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fuerza de élite con Freezer","Elite Strength with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-62,25,0,AM_OPEN},{"nappa",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fantasmas de la guardería con Goten","Nursery Ghosts with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"gotenks",AM_RIVAL,53,22,0,AM_OPEN},{"pan",AM_RIVAL,-53,22,0,AM_WITH},{"goten",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Fantasmas de la guardería con Krilin","Nursery Ghosts with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"gotenks",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"krilin",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Banquete del campeón con Gohan","The Champion's Banquet with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,165,21,0,AM_OPEN},{"wiss",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Banquete del campeón con Vegeta","The Champion's Banquet with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,-56,23,0,AM_OPEN},{"wiss",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Batalla en la Habitación con Goten","Time Chamber Battle with Goten",3,3,AM_AUTO|PF_BURN,0,{
 {"buu",AM_RIVAL,77,23,0,AM_OPEN},{"gotenks",AM_RIVAL,-77,23,1,AM_WITH},{"goten",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Batalla en la Habitación con Krilin","Time Chamber Battle with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"buu",AM_BY,0,11,0,AM_WITH},{"gotenks",AM_BY,0,-11,0,AM_WITH},{"krilin",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ataque kamikaze de los fantasmas con Beerus","Super Ghost Kamikaze Attack with Beerus",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goten",AM_RIVAL,159,19,0,AM_OPEN},{"gotenks",AM_RIVAL,74,23,6,AM_WITH+5},{"bills",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Ataque kamikaze de los fantasmas con Krilin","Super Ghost Kamikaze Attack with Krillin",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goten",AM_RIVAL,-50,24,0,AM_OPEN},{"gotenks",AM_BY,0,-11,5,AM_WITH},{"krilin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El combate soñado con Buu","The Dream Match with Buu",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_RIVAL,71,24,0,AM_OPEN},{"vegetto",AM_RIVAL,-71,24,2,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El combate soñado con Piccolo","The Dream Match with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"jiren",AM_BY,0,9,0,AM_WITH},{"vegetto",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El vivo retrato con Trunks","The Spitting Image with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,153,20,0,AM_OPEN},{"goten",AM_RIVAL,68,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"El vivo retrato con Broly","The Spitting Image with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-44,25,0,AM_OPEN},{"goten",AM_BY,0,-12,6,AM_WITH},{"broly",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Contrato con un dios con Vegetto","Contract With a God with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bills",AM_RIVAL,65,22,0,AM_OPEN},{"hit",AM_RIVAL,-65,22,0,AM_WITH},{"vegetto",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Contrato con un dios con Freezer","Contract With a God with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Las chicas del Torneo con Krilin","The Tournament Girls with Krillin",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"18",AM_RIVAL,177,21,0,AM_OPEN},{"videl",AM_RIVAL,92,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Las chicas del Torneo con Mr. Satan","The Tournament Girls with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"18",AM_RIVAL,-38,23,0,AM_OPEN},{"videl",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Atrevimiento divino con Mr. Satan","Divine Cheek with Mr. Satan",3,3,AM_AUTO|PF_LAST,0,{
 {"bills",AM_RIVAL,59,23,0,AM_OPEN},{"gotenks",AM_RIVAL,-59,23,1,AM_WITH},{"satan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Atrevimiento divino con Broly","Divine Cheek with Broly",3,3,AM_AUTO|PF_LAST,0,{
 {"bills",AM_BY,0,11,0,AM_WITH},{"gotenks",AM_BY,0,-11,0,AM_WITH},{"broly",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Regreso al Palacio con Krilin","Return to the Lookout with Krillin",3,3,AM_AUTO|PF_DRAIN,0,{
 {"buu",AM_RIVAL,171,19,0,AM_OPEN},{"tenshinhan",AM_RIVAL,86,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Regreso al Palacio con Trunks","Return to the Lookout with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"buu",AM_RIVAL,-62,24,0,AM_OPEN},{"tenshinhan",AM_BY,0,-11,5,AM_WITH},{"trunks",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Caramelo invencible con Trunks","Invincible Candy with Trunks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"buu",AM_RIVAL,53,24,0,AM_OPEN},{"vegetto",AM_RIVAL,-53,24,2,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Caramelo invencible con Piccolo","Invincible Candy with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"buu",AM_BY,0,9,0,AM_WITH},{"vegetto",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Cárcel de hielo con Goku","Ice Prison with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"ebifurya",AM_RIVAL,165,20,0,AM_OPEN},{"krilin",AM_RIVAL,80,24,7,AM_WITH+5},{"goku",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Autógrafos para todos con Pan","Autographs for All with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"gotenks",AM_RIVAL,-56,25,0,AM_OPEN},{"satan",AM_BY,0,-12,6,AM_WITH},{"pan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Autógrafos para todos con Buu","Autographs for All with Buu",3,3,AM_AUTO|PF_HEAL,0,{
 {"gotenks",AM_RIVAL,77,22,0,AM_OPEN},{"satan",AM_RIVAL,-77,22,0,AM_WITH},{"buu",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Presos en la ciudad con Gohan","Convicts in the City with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_BY,0,10,0,AM_WITH},{"shimorekka",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Leyenda y fantasmas con Vegetto","Legend and Ghosts with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,159,21,0,AM_OPEN},{"gotenks",AM_RIVAL,74,25,8,AM_WITH+5},{"vegetto",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Leyenda y fantasmas con Pan","Legend and Ghosts with Pan",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-50,23,0,AM_OPEN},{"gotenks",AM_BY,0,-10,4,AM_WITH},{"pan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Raíz de las artes marciales con Goku","Root of the Martial Arts with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"krilin",AM_RIVAL,71,23,0,AM_OPEN},{"mutaito",AM_RIVAL,-71,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Ataque al castillo con Piccolo","Attack on the Castle with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"spice",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ataque al castillo con Gohan","Attack on the Castle with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,153,19,0,AM_OPEN},{"spice",AM_RIVAL,68,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Lección de la Tortuga con Mr. Satan","Turtle Lesson with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"roshi",AM_RIVAL,-44,24,0,AM_OPEN},{"yamcha",AM_BY,0,-11,5,AM_WITH},{"satan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Lección de la Tortuga con el Androide 18","Turtle Lesson with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"roshi",AM_RIVAL,65,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-65,24,2,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Estrellas de la televisión con Trunks","Television Stars with Trunks",3,3,AM_AUTO|PF_HEAL,0,{
 {"satan",AM_BY,0,9,0,AM_WITH},{"yamcha",AM_BY,0,-9,0,AM_WITH},{"trunks",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Estrellas de la televisión con Piccolo","Television Stars with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"satan",AM_RIVAL,177,20,0,AM_OPEN},{"yamcha",AM_RIVAL,92,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Dos padres, dos destinos con Trunks","Two Fathers, Two Fates with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-38,25,0,AM_OPEN},{"broly",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dos padres, dos destinos con Freezer","Two Fathers, Two Fates with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,59,22,0,AM_OPEN},{"broly",AM_RIVAL,-59,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Rival para un dios con Jiren","A God's Rival with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"vegetto",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Rival para un dios con Piccolo","A God's Rival with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,171,21,0,AM_OPEN},{"vegetto",AM_RIVAL,86,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Puesto vacante con el Androide 18","The Vacant Spot with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,-62,23,0,AM_OPEN},{"jiren",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Puesto vacante con Piccolo","The Vacant Spot with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"buu",AM_RIVAL,53,23,0,AM_OPEN},{"jiren",AM_RIVAL,-53,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Rayo paralizante con Piccolo","Paralysing Beam with Piccolo",3,3,AM_AUTO|PF_DRAIN,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"neiz",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kakusandan vengador con Vegeta","Avenging Scatter Shot with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,165,19,0,AM_OPEN},{"saibaiman",AM_RIVAL,80,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Kakusandan vengador con Goku","Avenging Scatter Shot with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,-56,24,0,AM_OPEN},{"saibaiman",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El golpe por la espalda con el Maestro Roshi","The Blow From Behind with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"krilin",AM_RIVAL,77,24,0,AM_OPEN},{"tambourine",AM_RIVAL,-77,24,2,AM_WITH},{"roshi",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El golpe por la espalda con Goku","The Blow From Behind with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"krilin",AM_BY,0,9,0,AM_WITH},{"tambourine",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Paz entre escuelas con el Androide 17","Peace Between Schools with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,159,20,0,AM_OPEN},{"tenshinhan",AM_RIVAL,74,24,7,AM_WITH+5},{"17",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Paz entre escuelas con el Androide 18","Peace Between Schools with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,-50,25,0,AM_OPEN},{"tenshinhan",AM_BY,0,-12,6,AM_WITH},{"18",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Trabajo de profesionales con Freezer","Professionals at Work with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,71,22,0,AM_OPEN},{"hit",AM_RIVAL,-71,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Trabajo de profesionales con Gohan","Professionals at Work with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Fusión contra leyenda con Gogeta","Fusion Against Legend with Gogeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,153,21,0,AM_OPEN},{"vegetto",AM_RIVAL,68,25,8,AM_WITH+5},{"gogeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Fusión contra leyenda con Jiren","Fusion Against Legend with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-44,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"jiren",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tío y sobrina con Trunks","Uncle and Niece with Trunks",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_BY,0,11,0,AM_WITH},{"pan",AM_BY,0,-11,0,AM_WITH},{"trunks",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Mensaje para Porunga con Piccolo","A Message for Porunga with Piccolo",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"krilin",AM_RIVAL,177,19,0,AM_OPEN},{"nail",AM_RIVAL,92,23,6,AM_WITH+5},{"piccolo",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Mensaje para Porunga con Freezer","A Message for Porunga with Freezer",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"krilin",AM_RIVAL,-38,24,0,AM_OPEN},{"nail",AM_BY,0,-11,5,AM_WITH},{"freezer",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Dos mundos con Freezer","Two Worlds with Freezer",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_RIVAL,59,24,0,AM_OPEN},{"paikuhan",AM_RIVAL,-59,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Dos mundos con Gohan","Two Worlds with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_BY,0,9,0,AM_WITH},{"paikuhan",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Más fuerte que un dios con Broly","Stronger Than a God with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,171,20,0,AM_OPEN},{"jiren",AM_RIVAL,86,24,7,AM_WITH+5},{"broly",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Más fuerte que un dios con Piccolo","Stronger Than a God with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,-62,25,0,AM_OPEN},{"jiren",AM_BY,0,-12,6,AM_WITH},{"piccolo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El pequeño fantasma con Trunks","The Little Ghost with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"buu",AM_RIVAL,53,22,0,AM_OPEN},{"goten",AM_RIVAL,-53,22,0,AM_WITH},{"trunks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El pequeño fantasma con Mr. Satan","The Little Ghost with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"buu",AM_BY,0,10,0,AM_WITH},{"goten",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Duelo de cálculo con Nappa","Battle of Sums with Nappa",3,3,AM_AUTO|PF_KI,0,{
 {"chaoz",AM_RIVAL,165,21,0,AM_OPEN},{"krilin",AM_RIVAL,80,25,8,AM_WITH+5},{"nappa",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Duelo de cálculo con Gohan","Battle of Sums with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"chaoz",AM_RIVAL,-56,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Mafuba contra el gris con el Androide 17","Containment Wave Against the Gray with Android 17",3,3,AM_AUTO|PF_DRAIN,0,{
 {"jiren",AM_RIVAL,77,23,0,AM_OPEN},{"roshi",AM_RIVAL,-77,23,1,AM_WITH},{"17",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Mafuba contra el gris con el Androide 18","Containment Wave Against the Gray with Android 18",3,3,AM_AUTO|PF_DRAIN,0,{
 {"jiren",AM_BY,0,11,0,AM_WITH},{"roshi",AM_BY,0,-11,0,AM_WITH},{"18",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Trampa en el Torneo con Goku","Tournament Trap with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,159,19,0,AM_OPEN},{"spopovich",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Belleza peligrosa con Trunks","Dangerous Beauty with Trunks",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,-50,24,0,AM_OPEN},{"zangya",AM_BY,0,-11,5,AM_WITH},{"trunks",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Belleza peligrosa con Gohan","Dangerous Beauty with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,71,24,0,AM_OPEN},{"zangya",AM_RIVAL,-71,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Batalla en el hielo con Goku","Battle on the Ice with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"13",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Reparado con cariño con Trunks","Repaired With Care with Trunks",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"16",AM_RIVAL,153,20,0,AM_OPEN},{"krilin",AM_RIVAL,68,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Reparado con cariño con el Androide 18","Repaired With Care with Android 18",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"16",AM_RIVAL,-44,25,0,AM_OPEN},{"krilin",AM_BY,0,-12,6,AM_WITH},{"18",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fuerza incalculable con Piccolo","Immeasurable Strength with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,65,22,0,AM_OPEN},{"jiren",AM_RIVAL,-65,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Fuerza incalculable con Freezer","Immeasurable Strength with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Agentes de la ley con Vegeta","Officers of the Law with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"jaco",AM_RIVAL,177,21,0,AM_OPEN},{"krilin",AM_RIVAL,92,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Agentes de la ley con Goku","Officers of the Law with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"jaco",AM_RIVAL,-38,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Los últimos de la Tierra con Yamcha","The Last Ones on Earth with Yamcha",3,3,AM_AUTO|PF_KI|PF_LAST,0,{
 {"krilin",AM_RIVAL,59,23,0,AM_OPEN},{"yajirobe",AM_RIVAL,-59,23,1,AM_WITH},{"yamcha",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Los últimos de la Tierra con Goku","The Last Ones on Earth with Goku",3,3,AM_AUTO|PF_KI|PF_LAST,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"yajirobe",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Orgullo del abuelo con Uub","Grandpa's Pride with Uub",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"pan",AM_RIVAL,171,19,0,AM_OPEN},{"satan",AM_RIVAL,86,23,6,AM_WITH+5},{"uub",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Orgullo del abuelo con Goten","Grandpa's Pride with Goten",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"pan",AM_RIVAL,-62,24,0,AM_OPEN},{"satan",AM_BY,0,-11,5,AM_WITH},{"goten",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Choque inesperado con Vegeta","Unexpected Clash with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"redict",AM_RIVAL,53,24,0,AM_OPEN},{"trunks",AM_RIVAL,-53,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Choque inesperado con Goku","Unexpected Clash with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"redict",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con el Androide 18","Universe 7 Teammates with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,165,20,0,AM_OPEN},{"tenshinhan",AM_RIVAL,80,24,7,AM_WITH+5},{"18",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Trunks","Universe 7 Teammates with Trunks",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,-56,25,0,AM_OPEN},{"tenshinhan",AM_BY,0,-12,6,AM_WITH},{"trunks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"La Casa Tortuga con Mr. Satan","Kame House with Mr. Satan",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_RIVAL,77,22,0,AM_OPEN},{"yamcha",AM_RIVAL,-77,22,0,AM_WITH},{"satan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"La Casa Tortuga con Trunks","Kame House with Trunks",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_BY,0,10,0,AM_WITH},{"yamcha",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Una siesta interrumpida con Mr. Satan","An Interrupted Nap with Mr. Satan",3,3,AM_AUTO|PF_LAST,0,{
 {"bills",AM_RIVAL,159,21,0,AM_OPEN},{"goten",AM_RIVAL,74,25,8,AM_WITH+5},{"satan",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Una siesta interrumpida con Piccolo","An Interrupted Nap with Piccolo",3,3,AM_AUTO|PF_LAST,0,{
 {"bills",AM_RIVAL,-50,23,0,AM_OPEN},{"goten",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Dos furias con Goten","Two Furies with Goten",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,71,23,0,AM_OPEN},{"pan",AM_RIVAL,-71,23,1,AM_WITH},{"goten",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Dos furias con Mr. Satan","Two Furies with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"pan",AM_BY,0,-11,0,AM_WITH},{"satan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Amigos del alma con el Androide 18","Best of Friends with Android 18",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"buu",AM_RIVAL,153,19,0,AM_OPEN},{"satan",AM_RIVAL,68,23,6,AM_WITH+5},{"18",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Amigos del alma con Trunks","Best of Friends with Trunks",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"buu",AM_RIVAL,-44,24,0,AM_OPEN},{"satan",AM_BY,0,-11,5,AM_WITH},{"trunks",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Maestro y aprendiz en uno con el Androide 18","Master and Pupil in One with Android 18",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_RIVAL,65,24,0,AM_OPEN},{"trunks",AM_RIVAL,-65,24,2,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Maestro y aprendiz en uno con Gohan","Master and Pupil in One with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El último alumno con Piccolo","The Last Pupil with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,177,20,0,AM_OPEN},{"roshi",AM_RIVAL,92,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"El último alumno con Mr. Satan","The Last Pupil with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,-38,25,0,AM_OPEN},{"roshi",AM_BY,0,-12,6,AM_WITH},{"satan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fiesta del campeón con Videl","The Champion's Party with Videl",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_RIVAL,59,22,0,AM_OPEN},{"satan",AM_RIVAL,-59,22,0,AM_WITH},{"videl",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Fiesta del campeón con Gotenks","The Champion's Party with Gotenks",3,3,AM_AUTO|PF_HEAL,0,{
 {"goten",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"gotenks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tiempo detenido con Freezer","Frozen Time with Freezer",3,3,AM_AUTO|PF_DRAIN,0,{
 {"guldo",AM_RIVAL,171,21,0,AM_OPEN},{"krilin",AM_RIVAL,86,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Tiempo detenido con Gohan","Frozen Time with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"guldo",AM_RIVAL,-62,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Duelo de hermanos con Freezer","Duel of Brothers with Freezer",3,3,AM_AUTO|PF_BURN,0,{
 {"kado",AM_RIVAL,53,23,0,AM_OPEN},{"trunks",AM_RIVAL,-53,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Punto débil encontrado con Goku","Weak Point Found with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"luud",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Espada contra látigo con Goku","Sword Against Whip with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"mucchi",AM_RIVAL,165,19,0,AM_OPEN},{"trunks",AM_RIVAL,80,23,6,AM_WITH+5},{"goku",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Hijos de dos mundos con Gohan","Sons of Two Worlds with Gohan",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"truhan",AM_RIVAL,-56,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Kikoho a Célula con Buu","Tri-Beam on Cell with Buu",3,3,AM_AUTO|PF_LAST,0,{
 {"18",AM_RIVAL,77,24,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-77,24,2,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Kikoho a Célula con Piccolo","Tri-Beam on Cell with Piccolo",3,3,AM_AUTO|PF_LAST,0,{
 {"18",AM_BY,0,9,0,AM_WITH},{"tenshinhan",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Duelo de hermanos con Goten","Duel of Brothers with Goten",3,3,AM_AUTO|PF_BURN,0,{
 {"abo",AM_RIVAL,159,20,0,AM_OPEN},{"trunks",AM_RIVAL,74,24,7,AM_WITH+5},{"goten",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"El llanto que lo despertó con Gotenks","The Cry That Woke Him with Gotenks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,-50,25,0,AM_OPEN},{"goten",AM_BY,0,-12,6,AM_WITH},{"gotenks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El llanto que lo despertó con Beerus","The Cry That Woke Him with Beerus",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,71,22,0,AM_OPEN},{"goten",AM_RIVAL,-71,22,0,AM_WITH},{"bills",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"La espada que no bastó con Freezer","The Sword Was Not Enough with Freezer",3,3,AM_AUTO|PF_DRAIN,0,{
 {"cold",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"La espada que no bastó con Vegeta","The Sword Was Not Enough with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"cold",AM_RIVAL,153,21,0,AM_OPEN},{"trunks",AM_RIVAL,68,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Paliza en Namek con Freezer","The Namek Beating with Freezer",3,3,AM_AUTO|PF_LAST,0,{
 {"krilin",AM_RIVAL,-44,23,0,AM_OPEN},{"recoome",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Paliza en Namek con Gohan","The Namek Beating with Gohan",3,3,AM_AUTO|PF_LAST,0,{
 {"krilin",AM_RIVAL,65,23,0,AM_OPEN},{"recoome",AM_RIVAL,-65,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Prisión de metal con Goku","Metal Prison with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"rilld",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Fantasía AF con Gohan","AF Fantasy with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"trunks",AM_RIVAL,177,19,0,AM_OPEN},{"xicor",AM_RIVAL,92,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Fantasía AF con Vegeta","AF Fantasy with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"trunks",AM_RIVAL,-38,24,0,AM_OPEN},{"xicor",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Barrera imposible con Piccolo","Impossible Barrier with Piccolo",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"17",AM_RIVAL,59,24,0,AM_OPEN},{"jiren",AM_RIVAL,-59,24,2,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Barrera imposible con el Androide 18","Impossible Barrier with Android 18",3,3,AM_AUTO|PF_HEAL|PF_STOCK,0,{
 {"17",AM_BY,0,9,0,AM_WITH},{"jiren",AM_BY,0,-9,0,AM_WITH},{"18",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fuerza de Villa Pingüino con Buu","Penguin Village Power with Buu",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,171,20,0,AM_OPEN},{"krilin",AM_RIVAL,86,24,7,AM_WITH+5},{"buu",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Fuerza de Villa Pingüino con Freezer","Penguin Village Power with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,-62,25,0,AM_OPEN},{"krilin",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Banquete del campeón con Piccolo","The Champion's Banquet with Piccolo",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"bills",AM_RIVAL,53,22,0,AM_OPEN},{"satan",AM_RIVAL,-53,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Banquete del campeón con Broly","The Champion's Banquet with Broly",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"satan",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Un hermano extraño con Towa","A Strange Brother with Towa",3,3,AM_AUTO|PF_BURN,0,{
 {"fuu",AM_RIVAL,165,21,0,AM_OPEN},{"trunks",AM_RIVAL,80,25,8,AM_WITH+5},{"towa",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Un hermano extraño con Goku","A Strange Brother with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"fuu",AM_RIVAL,-56,23,0,AM_OPEN},{"trunks",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Cinco contra el odio con Piccolo","Five Against Hate with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,77,23,0,AM_OPEN},{"trunks",AM_RIVAL,-77,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Cinco contra el odio con Gohan","Five Against Hate with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Espada contra piratas con Goku","Sword Against Pirates with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"kogu",AM_RIVAL,159,19,0,AM_OPEN},{"trunks",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Patrulla del tiempo con Towa","Time Patrol with Towa",3,3,AM_AUTO|PF_KI,0,{
 {"mira",AM_RIVAL,-50,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"towa",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Patrulla del tiempo con Goku","Time Patrol with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"mira",AM_RIVAL,71,24,0,AM_OPEN},{"trunks",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Maestros de otra época con el Androide 18","Masters of Another Age with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_BY,0,9,0,AM_WITH},{"satan",AM_BY,0,-9,0,AM_WITH},{"18",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Maestros de otra época con Piccolo","Masters of Another Age with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,153,20,0,AM_OPEN},{"satan",AM_RIVAL,68,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"La espada del héroe con Gohan","The Hero's Sword with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"tapion",AM_RIVAL,-44,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"La espada del héroe con Vegeta","The Hero's Sword with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"tapion",AM_RIVAL,65,22,0,AM_OPEN},{"trunks",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Rebelde y nieta con el Androide 18","Rebel and Granddaughter with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Rebelde y nieta con Piccolo","Rebel and Granddaughter with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,177,21,0,AM_OPEN},{"pan",AM_RIVAL,92,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Compañeros por un día con Freezer","Allies for a Day with Freezer",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,-38,23,0,AM_OPEN},{"jiren",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Compañeros por un día con Piccolo","Allies for a Day with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,59,23,0,AM_OPEN},{"jiren",AM_RIVAL,-59,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Rabia frente a un dios con Vegetto","Rage Before a God with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_BY,0,11,0,AM_WITH},{"broly",AM_BY,0,-11,0,AM_WITH},{"vegetto",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Rabia frente a un dios con Freezer","Rage Before a God with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,171,19,0,AM_OPEN},{"broly",AM_RIVAL,86,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"¡Truco barato! con Videl","Cheap Trick! with Videl",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"broly",AM_RIVAL,-62,24,0,AM_OPEN},{"satan",AM_BY,0,-11,5,AM_WITH},{"videl",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"¡Truco barato! con Gotenks","Cheap Trick! with Gotenks",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"broly",AM_RIVAL,53,24,0,AM_OPEN},{"satan",AM_RIVAL,-53,24,2,AM_WITH},{"gotenks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Prisión planetaria con Vegetto","Prison Planet with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"vegetto",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Discípulo del Kaio-shin con Gohan","Pupil of the Supreme Kai with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"kaiosama",AM_RIVAL,165,20,0,AM_OPEN},{"trunks",AM_RIVAL,80,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Discípulo del Kaio-shin con Vegeta","Pupil of the Supreme Kai with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"kaiosama",AM_RIVAL,-56,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El siguiente de la fila con Gotenks","Next in Line with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_RIVAL,77,22,0,AM_OPEN},{"uub",AM_RIVAL,-77,22,0,AM_WITH},{"gotenks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El siguiente de la fila con Pan","Next in Line with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_BY,0,10,0,AM_WITH},{"uub",AM_BY,0,-10,0,AM_WITH},{"pan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tío y sobrino reales con Gohan","Royal Uncle and Nephew with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"tarble",AM_RIVAL,159,21,0,AM_OPEN},{"trunks",AM_RIVAL,74,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Tío y sobrino reales con Vegeta","Royal Uncle and Nephew with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"tarble",AM_RIVAL,-50,23,0,AM_OPEN},{"trunks",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Protector de la naturaleza con Piccolo","Protector of Nature with Piccolo",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"16",AM_RIVAL,71,23,0,AM_OPEN},{"trunks",AM_RIVAL,-71,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Protector de la naturaleza con el Androide 18","Protector of Nature with Android 18",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"16",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"18",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Tía de acero con Goten","Aunt of Steel with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_RIVAL,153,19,0,AM_OPEN},{"pan",AM_RIVAL,68,23,6,AM_WITH+5},{"goten",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Tía de acero con Piccolo","Aunt of Steel with Piccolo",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_RIVAL,-44,24,0,AM_OPEN},{"pan",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Parásito tsufuru con Uub","Tuffle Parasite with Uub",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,65,24,0,AM_OPEN},{"trunks",AM_RIVAL,-65,24,2,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Parásito tsufuru con Vegeta","Tuffle Parasite with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Prisión planetaria con Zamas","Prison Planet with Zamas",3,3,AM_AUTO|PF_FORCE,0,{
 {"hearts",AM_RIVAL,177,20,0,AM_OPEN},{"trunks",AM_RIVAL,92,24,7,AM_WITH+5},{"zamas",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Prisión planetaria con Freezer","Prison Planet with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"hearts",AM_RIVAL,-38,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"La espada y el coloso con Gohan","The Sword and the Colossus with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hildegarn",AM_RIVAL,59,22,0,AM_OPEN},{"trunks",AM_RIVAL,-59,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"La espada y el coloso con Vegeta","The Sword and the Colossus with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hildegarn",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Todos dulces con Goten","All Turned to Sweets with Goten",3,3,AM_AUTO|PF_LIFE,0,{
 {"18",AM_RIVAL,171,21,0,AM_OPEN},{"buu",AM_RIVAL,86,25,8,AM_WITH+5},{"goten",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Todos dulces con Freezer","All Turned to Sweets with Freezer",3,3,AM_AUTO|PF_LIFE,0,{
 {"18",AM_RIVAL,-62,23,0,AM_OPEN},{"buu",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Combate enmascarado con el Maestro Roshi","Masked Match with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_RIVAL,53,23,0,AM_OPEN},{"goten",AM_RIVAL,-53,23,1,AM_WITH},{"roshi",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Combate enmascarado con Piccolo","Masked Match with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_BY,0,11,0,AM_WITH},{"goten",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Espada contra piratas con Zangya","Sword Against Pirates with Zangya",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,165,19,0,AM_OPEN},{"trunks",AM_RIVAL,80,23,6,AM_WITH+5},{"zangya",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Espada contra piratas con Cooler","Sword Against Pirates with Cooler",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,-56,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"cooler",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Herederos de la Corporación Cápsula con Goten","Capsule Heirs with Goten",3,3,AM_AUTO|PF_KI,0,{
 {"bra",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"goten",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Escupitajo de piedra con Piccolo","Stone Spit with Piccolo",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dabura",AM_RIVAL,159,20,0,AM_OPEN},{"krilin",AM_RIVAL,74,24,7,AM_WITH+5},{"piccolo",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Escupitajo de piedra con Gohan","Stone Spit with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dabura",AM_RIVAL,-50,25,0,AM_OPEN},{"krilin",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Patrulla de la ciudad con Toppo","City Patrol with Toppo",3,3,AM_AUTO|PF_KI,0,{
 {"gamma",AM_RIVAL,71,22,0,AM_OPEN},{"krilin",AM_RIVAL,-71,22,0,AM_WITH},{"toppo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Patrulla de la ciudad con Pan","City Patrol with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"gamma",AM_BY,0,10,0,AM_WITH},{"krilin",AM_BY,0,-10,0,AM_WITH},{"pan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Destruir el laboratorio con Freezer","Destroy the Laboratory with Freezer",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gero",AM_RIVAL,153,21,0,AM_OPEN},{"trunks",AM_RIVAL,68,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Destruir el laboratorio con el Androide 18","Destroy the Laboratory with Android 18",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gero",AM_RIVAL,-44,23,0,AM_OPEN},{"trunks",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Compañeros del Universo 7 con Freezer","Universe 7 Teammates with Freezer",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,65,23,0,AM_OPEN},{"roshi",AM_RIVAL,-65,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Piccolo","Universe 7 Teammates with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_BY,0,11,0,AM_WITH},{"roshi",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Impedir el despertar con Piccolo","Stop the Awakening with Piccolo",3,3,AM_AUTO|PF_LAST,0,{
 {"babidi",AM_RIVAL,177,19,0,AM_OPEN},{"trunks",AM_RIVAL,92,23,6,AM_WITH+5},{"piccolo",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Impedir el despertar con Vegeta","Stop the Awakening with Vegeta",3,3,AM_AUTO|PF_LAST,0,{
 {"babidi",AM_RIVAL,-38,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rayo solar justiciero con Freezer","Solar Flare of Justice with Freezer",3,3,AM_AUTO|PF_DRAIN,0,{
 {"krilin",AM_RIVAL,59,24,0,AM_OPEN},{"toppo",AM_RIVAL,-59,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Rayo solar justiciero con Gohan","Solar Flare of Justice with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"krilin",AM_BY,0,9,0,AM_WITH},{"toppo",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Patrulla del tiempo con Bardock","Time Patrol with Bardock",3,3,AM_AUTO|PF_KI,0,{
 {"towa",AM_RIVAL,171,20,0,AM_OPEN},{"trunks",AM_RIVAL,86,24,7,AM_WITH+5},{"bardock",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Patrulla del tiempo con Broly","Time Patrol with Broly",3,3,AM_AUTO|PF_KI,0,{
 {"towa",AM_RIVAL,-62,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"broly",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"La Casa Tortuga con el Androide 17","Kame House with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_RIVAL,53,22,0,AM_OPEN},{"roshi",AM_RIVAL,-53,22,0,AM_WITH},{"17",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"La Casa Tortuga con Freezer","Kame House with Freezer",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El pacto de los veinte millones con Pan","The Twenty Million Deal with Pan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"18",AM_RIVAL,165,21,0,AM_OPEN},{"satan",AM_RIVAL,80,25,8,AM_WITH+5},{"pan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"El pacto de los veinte millones con Goten","The Twenty Million Deal with Goten",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"18",AM_RIVAL,-56,23,0,AM_OPEN},{"satan",AM_BY,0,-10,4,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Infiltrado en la base con Gohan","Inside the Base with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"beta",AM_RIVAL,77,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-77,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Suma de villanos con Goku","Sum of Villains with Goku",3,3,AM_AUTO|PF_LIFE|PF_FORCE,0,{
 {"cellbuzer",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Brazos extensibles con Goku","Stretching Arms with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"angila",AM_RIVAL,-50,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El rastreador robado con Vegeta","The Stolen Scouter with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"cheelai",AM_RIVAL,71,24,0,AM_OPEN},{"freezer",AM_RIVAL,-71,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El rastreador robado con Goku","The Stolen Scouter with Goku",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"cheelai",AM_BY,0,9,0,AM_WITH},{"freezer",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tropas de asalto con Vegeta","Assault Troops with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"flayk",AM_RIVAL,153,20,0,AM_OPEN},{"freezer",AM_RIVAL,68,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Vieja lealtad con Abo","Old Loyalty with Abo",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,-44,25,0,AM_OPEN},{"kado",AM_BY,0,-12,6,AM_WITH},{"abo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Trato con el emperador con Vegeta","A Deal With the Emperor with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,65,22,0,AM_OPEN},{"paragus",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Trato con el emperador con Goku","A Deal With the Emperor with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_BY,0,10,0,AM_WITH},{"paragus",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Dos legados de Namek con Vegeta","Two Legacies of Namek with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"gast",AM_RIVAL,177,21,0,AM_OPEN},{"piccolo",AM_RIVAL,92,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Dos legados de Namek con Goku","Two Legacies of Namek with Goku",3,3,AM_AUTO|PF_FORCE|PF_HEAL,0,{
 {"gast",AM_RIVAL,-38,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Escolta en el Mundo Demonio con Vegeta","Demon Realm Escort with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"glorio",AM_RIVAL,59,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-59,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Patrulla de la ciudad con Yamcha","City Patrol with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"videl",AM_BY,0,-11,0,AM_WITH},{"yamcha",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Patrulla de la ciudad con Buu","City Patrol with Buu",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,171,19,0,AM_OPEN},{"videl",AM_RIVAL,86,23,6,AM_WITH+5},{"buu",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Namek de dos universos con Gohan","Namek of Two Universes with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"piccolo",AM_RIVAL,-62,24,0,AM_OPEN},{"pirina",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Viaje pendiente con Gotenks","A Trip to Come with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"trunks",AM_RIVAL,53,24,0,AM_OPEN},{"uub",AM_RIVAL,-53,24,2,AM_WITH},{"gotenks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Viaje pendiente con Pan","A Trip to Come with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"trunks",AM_BY,0,9,0,AM_WITH},{"uub",AM_BY,0,-9,0,AM_WITH},{"pan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Vieja lealtad con Trunks","Old Loyalty with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"abo",AM_RIVAL,165,20,0,AM_OPEN},{"freezer",AM_RIVAL,80,24,7,AM_WITH+5},{"trunks",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Resistencia de goma con Gohan","Rubber Endurance with Gohan",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"botamo",AM_RIVAL,-56,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Resistencia de goma con Goku","Rubber Endurance with Goku",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"botamo",AM_RIVAL,77,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-77,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Padre e hijo del clan Frío con Vegeta","Cold Clan Father and Son with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"cold",AM_BY,0,10,0,AM_WITH},{"freezer",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Padre e hijo del clan Frío con Goku","Cold Clan Father and Son with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"cold",AM_RIVAL,159,21,0,AM_OPEN},{"freezer",AM_RIVAL,74,25,8,AM_WITH+5},{"goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Emboscada en el bosque con Salza","Forest Ambush with Salza",3,3,AM_AUTO|PF_BURN,0,{
 {"dore",AM_RIVAL,-50,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"salza",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Emboscada en el bosque con Goku","Forest Ambush with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"dore",AM_RIVAL,71,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-71,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Socios del crimen con Vegeta","Partners in Crime with Vegeta",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"macki",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Socios del crimen con Goku","Partners in Crime with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,153,19,0,AM_OPEN},{"macki",AM_RIVAL,68,23,6,AM_WITH+5},{"goku",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Resurrección con Gohan","Resurrection with Gohan",3,3,AM_AUTO|PF_HEAL|PF_BURN,0,{
 {"freezer",AM_RIVAL,65,24,0,AM_OPEN},{"sorbet",AM_RIVAL,-65,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Escoltas de Freezer con Vegeta","Frieza's Escorts with Vegeta",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"zarbon",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Escoltas de Freezer con Goku","Frieza's Escorts with Goku",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,177,20,0,AM_OPEN},{"zarbon",AM_RIVAL,92,24,7,AM_WITH+5},{"goku",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Rencor de demonios con Gohan","Demon Grudge with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"garlic",AM_RIVAL,-38,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Rencor de demonios con Goku","Demon Grudge with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"garlic",AM_RIVAL,59,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-59,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Dos mitades con Vegeta","Two Halves with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"kami",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Dos mitades con Goku","Two Halves with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"kami",AM_RIVAL,171,21,0,AM_OPEN},{"piccolo",AM_RIVAL,86,25,8,AM_WITH+5},{"goku",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Kienzan a traición con Gohan","Destructo Disc Ambush with Gohan",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"krilin",AM_RIVAL,-62,23,0,AM_OPEN},{"nappa",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Kienzan a traición con Piccolo","Destructo Disc Ambush with Piccolo",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"krilin",AM_RIVAL,53,23,0,AM_OPEN},{"nappa",AM_RIVAL,-53,23,1,AM_WITH},{"piccolo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Emboscada en el bosque con Cooler","Forest Ambush with Cooler",3,3,AM_AUTO|PF_BURN,0,{
 {"neiz",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"cooler",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Guardianes del Palacio con Gohan","Guardians of the Lookout with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"piccolo",AM_RIVAL,165,19,0,AM_OPEN},{"popo",AM_RIVAL,80,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Guardianes del Palacio con Goku","Guardians of the Lookout with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"piccolo",AM_RIVAL,-56,24,0,AM_OPEN},{"popo",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Control mental con Gohan","Mind Control with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,77,24,0,AM_OPEN},{"wheelo",AM_RIVAL,-77,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Control mental con Goku","Mind Control with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"piccolo",AM_BY,0,9,0,AM_WITH},{"wheelo",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La espada de la esperanza con Vegetto","The Sword of Hope with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,159,20,0,AM_OPEN},{"zamas",AM_RIVAL,74,24,7,AM_WITH+5},{"vegetto",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"La espada de la esperanza con Freezer","The Sword of Hope with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,-50,25,0,AM_OPEN},{"zamas",AM_BY,0,-12,6,AM_WITH},{"freezer",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Portales de energía con Goku","Energy Portals with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"anilaza",AM_RIVAL,71,22,0,AM_OPEN},{"freezer",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Impedir el despertar con Gohan","Stop the Awakening with Gohan",3,3,AM_AUTO|PF_LAST,0,{
 {"dabura",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Impedir el despertar con Krilin","Stop the Awakening with Krillin",3,3,AM_AUTO|PF_LAST,0,{
 {"dabura",AM_RIVAL,153,21,0,AM_OPEN},{"trunks",AM_RIVAL,68,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Ganar tiempo con Gohan","Buying Time with Gohan",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"freezer",AM_RIVAL,-44,23,0,AM_OPEN},{"nail",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Ganar tiempo con Goku","Buying Time with Goku",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"freezer",AM_RIVAL,65,23,0,AM_OPEN},{"nail",AM_RIVAL,-65,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Orden en el infierno con Gohan","Order in Hell with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"paikuhan",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Orden en el infierno con Vegeta","Order in Hell with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,177,19,0,AM_OPEN},{"paikuhan",AM_RIVAL,92,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Restos del ejército con Piccolo","Remnants of the Army with Piccolo",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,-38,24,0,AM_OPEN},{"shisame",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Restos del ejército con Goku","Remnants of the Army with Goku",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,59,24,0,AM_OPEN},{"shisame",AM_RIVAL,-59,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Entrenamiento cruel con Gohan","Cruel Training with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,171,20,0,AM_OPEN},{"tagoma",AM_RIVAL,86,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Cinco contra el odio con Vegeta","Five Against Hate with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,-62,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Cinco contra el odio con Goku","Five Against Hate with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,53,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-53,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Resistencia y vapor con Vegeta","Endurance and Steam with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"magetta",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Fusión de almas namek con Gohan","Namekian Souls with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"nail",AM_RIVAL,165,21,0,AM_OPEN},{"piccolo",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Fusión de almas namek con Goku","Namekian Souls with Goku",3,3,AM_AUTO|PF_HEAL,0,{
 {"nail",AM_RIVAL,-56,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Copia de Namek con Gohan","Copy of Namek with Gohan",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"piccolo",AM_RIVAL,77,23,0,AM_OPEN},{"seven",AM_RIVAL,-77,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Copia de Namek con Goku","Copy of Namek with Goku",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"piccolo",AM_BY,0,11,0,AM_WITH},{"seven",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Invasión de los mil con Goku","Invasion of the Thousand with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"piccolo",AM_RIVAL,159,19,0,AM_OPEN},{"shisame",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Ráfaga de energía infinita con Gohan","Infinite Energy Barrage with Gohan",3,3,AM_AUTO|PF_KI|PF_STOCK,0,{
 {"17",AM_RIVAL,-50,24,0,AM_OPEN},{"18",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Ráfaga de energía infinita con Freezer","Infinite Energy Barrage with Freezer",3,3,AM_AUTO|PF_KI|PF_STOCK,0,{
 {"17",AM_RIVAL,71,24,0,AM_OPEN},{"18",AM_RIVAL,-71,24,2,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fantasmas guerreros con Slug","Ghost Warriors with Slug",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"lychee",AM_BY,0,-9,0,AM_WITH},{"slug",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Golpe en la nuca con Vegeta","A Blow to the Nape with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gomah",AM_RIVAL,153,20,0,AM_OPEN},{"piccolo",AM_RIVAL,68,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Golpe en la nuca con Goku","A Blow to the Nape with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gomah",AM_RIVAL,-44,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Makankosappo al escuadrón con Neiz","Beam Cannon at the Squad with Neiz",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_RIVAL,65,22,0,AM_OPEN},{"salza",AM_RIVAL,-65,22,0,AM_WITH},{"neiz",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Makankosappo al escuadrón con Cooler","Beam Cannon at the Squad with Cooler",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_BY,0,10,0,AM_WITH},{"salza",AM_BY,0,-10,0,AM_WITH},{"cooler",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Vigilantes silenciosos con el Androide 17","Silent Watchers with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"16",AM_RIVAL,177,21,0,AM_OPEN},{"piccolo",AM_RIVAL,92,25,8,AM_WITH+5},{"17",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Vigilantes silenciosos con Krilin","Silent Watchers with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"16",AM_RIVAL,-38,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tropas del emperador con Jeice","The Emperor's Troops with Jeice",3,3,AM_AUTO|PF_STOCK,0,{
 {"burter",AM_RIVAL,59,23,0,AM_OPEN},{"freezer",AM_RIVAL,-59,23,1,AM_WITH},{"jeice",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tropas del emperador con el Capitán Ginyu","The Emperor's Troops with Captain Ginyu",3,3,AM_AUTO|PF_STOCK,0,{
 {"burter",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"ginyu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Un aliado incómodo con Zamas","An Awkward Ally with Zamas",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,171,19,0,AM_OPEN},{"hearts",AM_RIVAL,86,23,6,AM_WITH+5},{"zamas",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Un aliado incómodo con Goku","An Awkward Ally with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,-62,24,0,AM_OPEN},{"hearts",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Tiranos del espacio con Trunks","Tyrants of Space with Trunks",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,53,24,0,AM_OPEN},{"freezer",AM_RIVAL,-53,24,2,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Niñera de guardia con Pan","Nanny on Duty with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_BY,0,9,0,AM_WITH},{"piccolo",AM_BY,0,-9,0,AM_WITH},{"pan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Niñera de guardia con Goten","Nanny on Duty with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,165,20,0,AM_OPEN},{"piccolo",AM_RIVAL,80,24,7,AM_WITH+5},{"goten",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"El hermano olvidado con Gohan","The Forgotten Brother with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,-56,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El hermano olvidado con Freezer","The Forgotten Brother with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,77,22,0,AM_OPEN},{"trunks",AM_RIVAL,-77,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Sadismo a toda velocidad con Vegeta","Full-Speed Sadism with Vegeta",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dyspo",AM_BY,0,10,0,AM_WITH},{"freezer",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Sadismo a toda velocidad con Goku","Full-Speed Sadism with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"dyspo",AM_RIVAL,159,21,0,AM_OPEN},{"freezer",AM_RIVAL,74,25,8,AM_WITH+5},{"goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Piezas de emperador con el Androide 18","Parts of an Emperor with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"freezer",AM_RIVAL,-50,23,0,AM_OPEN},{"gero",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Piezas de emperador con Vegeta","Parts of an Emperor with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"freezer",AM_RIVAL,71,23,0,AM_OPEN},{"gero",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Su mejor capitán con Jeice","His Best Captain with Jeice",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"ginyu",AM_BY,0,-11,0,AM_WITH},{"jeice",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Su mejor capitán con Guldo","His Best Captain with Guldo",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,153,19,0,AM_OPEN},{"ginyu",AM_RIVAL,68,23,6,AM_WITH+5},{"guldo",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"El último cerealiano con Gohan","The Last Cerealian with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,-44,24,0,AM_OPEN},{"granolah",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El último cerealiano con Vegeta","The Last Cerealian with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,65,24,0,AM_OPEN},{"granolah",AM_RIVAL,-65,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Tropas del emperador con Recoome","The Emperor's Troops with Recoome",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"guldo",AM_BY,0,-9,0,AM_WITH},{"recoome",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tropas del emperador con Gohan","The Emperor's Troops with Gohan",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,177,20,0,AM_OPEN},{"guldo",AM_RIVAL,92,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Tropas del emperador con Guldo","The Emperor's Troops with Guldo",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,-38,25,0,AM_OPEN},{"jeice",AM_BY,0,-12,6,AM_WITH},{"guldo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tropas del emperador con Vegeta","The Emperor's Troops with Vegeta",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,59,22,0,AM_OPEN},{"jeice",AM_RIVAL,-59,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Devoradores de planetas con Piccolo","Planet Eaters with Piccolo",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"freezer",AM_BY,0,10,0,AM_WITH},{"moro",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Devoradores de planetas con Vegeta","Planet Eaters with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"freezer",AM_RIVAL,171,21,0,AM_OPEN},{"moro",AM_RIVAL,86,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Fantasmas de la Tortuga con Mr. Satan","Turtle Ghosts with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"gotenks",AM_RIVAL,-62,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Fantasmas de la Tortuga con Gohan","Turtle Ghosts with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"gotenks",AM_RIVAL,53,23,0,AM_OPEN},{"krilin",AM_RIVAL,-53,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Amistad con Namek con Gohan","Friendship With Namek with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"granolah",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Amistad con Namek con Vegeta","Friendship With Namek with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"granolah",AM_RIVAL,165,19,0,AM_OPEN},{"piccolo",AM_RIVAL,80,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Namek arrasado con Vegeta","Namek Laid Waste with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_LAST,0,{
 {"moro",AM_RIVAL,-56,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Namek arrasado con Goku","Namek Laid Waste with Goku",3,3,AM_AUTO|PF_LIFE|PF_LAST,0,{
 {"moro",AM_RIVAL,77,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Equipo del torneo con Yamcha","Tournament Team with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_BY,0,9,0,AM_WITH},{"videl",AM_BY,0,-9,0,AM_WITH},{"yamcha",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Equipo del torneo con Pan","Tournament Team with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_RIVAL,159,20,0,AM_OPEN},{"videl",AM_RIVAL,74,24,7,AM_WITH+5},{"pan",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Cortado por la mitad con Vegeta","Cut in Half with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,-50,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Cortado por la mitad con Goku","Cut in Half with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,71,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-71,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tropas del emperador con Burter","The Emperor's Troops with Burter",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_BY,0,10,0,AM_WITH},{"recoome",AM_BY,0,-10,0,AM_WITH},{"burter",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tropas del emperador con Goku","The Emperor's Troops with Goku",3,3,AM_AUTO|PF_STOCK,0,{
 {"freezer",AM_RIVAL,153,21,0,AM_OPEN},{"recoome",AM_RIVAL,68,25,8,AM_WITH+5},{"goku",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Discípulos de la Tortuga con Mr. Satan","Turtle School Pupils with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_RIVAL,-44,23,0,AM_OPEN},{"yamcha",AM_BY,0,-10,4,AM_WITH},{"satan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Discípulos de la Tortuga con el Androide 18","Turtle School Pupils with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_RIVAL,65,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-65,23,1,AM_WITH},{"18",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La niña más fuerte con Buu","The Strongest Little Girl with Buu",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"arale",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"La niña más fuerte con Mr. Satan","The Strongest Little Girl with Mr. Satan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"arale",AM_RIVAL,177,19,0,AM_OPEN},{"freezer",AM_RIVAL,92,23,6,AM_WITH+5},{"satan",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Escoltas de Freezer con Bardock","Frieza's Escorts with Bardock",3,3,AM_AUTO|PF_STOCK,0,{
 {"dodoria",AM_RIVAL,-38,24,0,AM_OPEN},{"freezer",AM_BY,0,-11,5,AM_WITH},{"bardock",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Emperadores de dos universos con Vegeta","Emperors of Two Universes with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,59,24,0,AM_OPEN},{"frost",AM_RIVAL,-59,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Emperadores de dos universos con Piccolo","Emperors of Two Universes with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"frost",AM_BY,0,-9,0,AM_WITH},{"piccolo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tiranos del espacio con Cooler","Tyrants of Space with Cooler",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,171,20,0,AM_OPEN},{"slug",AM_RIVAL,86,24,7,AM_WITH+5},{"cooler",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Aguja envenenada con Vegeta","Poisoned Needle with Vegeta",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,-62,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Aguja envenenada con Goku","Poisoned Needle with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,53,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-53,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Escuelas rivales con el Maestro Roshi","Rival Schools with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"roshi",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Escuelas rivales con el Androide 17","Rival Schools with Android 17",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,165,21,0,AM_OPEN},{"tenshinhan",AM_RIVAL,80,25,8,AM_WITH+5},{"17",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Sangre namek corrupta con Gohan","Corrupt Namekian Blood with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"piccolo",AM_RIVAL,-56,23,0,AM_OPEN},{"slug",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Sangre namek corrupta con Freezer","Corrupt Namekian Blood with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"piccolo",AM_RIVAL,77,23,0,AM_OPEN},{"slug",AM_RIVAL,-77,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Revuelta en el Infierno con Cooler","Riot in Hell with Cooler",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"janemba",AM_BY,0,-11,0,AM_WITH},{"cooler",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Revuelta en el Infierno con Gogeta","Riot in Hell with Gogeta",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,159,19,0,AM_OPEN},{"janemba",AM_RIVAL,74,23,6,AM_WITH+5},{"gogeta",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Asalto a la Tierra con Gohan","Assault on the Earth with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_RIVAL,-50,24,0,AM_OPEN},{"saganbo",AM_BY,0,-11,5,AM_WITH},{"gohan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Asalto a la Tierra con Goku","Assault on the Earth with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_RIVAL,71,24,0,AM_OPEN},{"saganbo",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fuerza y estrategia con Gotenks","Strength and Strategy with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_BY,0,9,0,AM_WITH},{"uub",AM_BY,0,-9,0,AM_WITH},{"gotenks",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fuerza y estrategia con Pan","Strength and Strategy with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_RIVAL,153,20,0,AM_OPEN},{"uub",AM_RIVAL,68,24,7,AM_WITH+5},{"pan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Tiranía inmortal con Gogeta","Immortal Tyranny with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,-44,25,0,AM_OPEN},{"zamas",AM_BY,0,-12,6,AM_WITH},{"gogeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tiranía inmortal con Vegetto","Immortal Tyranny with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,65,22,0,AM_OPEN},{"zamas",AM_RIVAL,-65,22,0,AM_WITH},{"vegetto",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Escupitajo de piedra con Buu","Stone Spit with Buu",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dabura",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"buu",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Escupitajo de piedra con Trunks","Stone Spit with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"dabura",AM_RIVAL,177,21,0,AM_OPEN},{"piccolo",AM_RIVAL,92,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Superhéroes con Jiren","Super Heroes with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,-38,23,0,AM_OPEN},{"piccolo",AM_BY,0,-10,4,AM_WITH},{"jiren",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Superhéroes con Pan","Super Heroes with Pan",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,59,23,0,AM_OPEN},{"piccolo",AM_RIVAL,-59,23,1,AM_WITH},{"pan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Ataque kamikaze de los fantasmas con Vegetto","Super Ghost Kamikaze Attack with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gotenks",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"vegetto",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ataque kamikaze de los fantasmas con Buu","Super Ghost Kamikaze Attack with Buu",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gotenks",AM_RIVAL,171,19,0,AM_OPEN},{"trunks",AM_RIVAL,86,23,6,AM_WITH+5},{"buu",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Padrino de la Tortuga con el Androide 17","Turtle Godfather with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,-62,24,0,AM_OPEN},{"pan",AM_BY,0,-11,5,AM_WITH},{"17",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Padrino de la Tortuga con Goten","Turtle Godfather with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,53,24,0,AM_OPEN},{"pan",AM_RIVAL,-53,24,2,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Saiyans fuera de su tiempo con Gohan","Saiyans Out of Time with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Saiyans fuera de su tiempo con Vegeta","Saiyans Out of Time with Vegeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,165,20,0,AM_OPEN},{"trunks",AM_RIVAL,80,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Todos dulces con Mr. Satan","All Turned to Sweets with Mr. Satan",3,3,AM_AUTO|PF_LIFE,0,{
 {"buu",AM_RIVAL,-56,25,0,AM_OPEN},{"krilin",AM_BY,0,-12,6,AM_WITH},{"satan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Todos dulces con el Androide 18","All Turned to Sweets with Android 18",3,3,AM_AUTO|PF_LIFE,0,{
 {"buu",AM_RIVAL,77,22,0,AM_OPEN},{"krilin",AM_RIVAL,-77,22,0,AM_WITH},{"18",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El único testigo con Cooler","The Only Witness with Cooler",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_BY,0,10,0,AM_WITH},{"gogeta",AM_BY,0,-10,0,AM_WITH},{"cooler",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El único testigo con Vegetto","The Only Witness with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,159,21,0,AM_OPEN},{"gogeta",AM_RIVAL,74,25,8,AM_WITH+5},{"vegetto",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Orden de conquista con Nappa","Orders to Conquer with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,-50,23,0,AM_OPEN},{"raditz",AM_BY,0,-10,4,AM_WITH},{"nappa",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Orden de conquista con Bardock","Orders to Conquer with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,71,23,0,AM_OPEN},{"raditz",AM_RIVAL,-71,23,1,AM_WITH},{"bardock",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hakai desviado con Jiren","Deflected Hakai with Jiren",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"toppo",AM_BY,0,-11,0,AM_WITH},{"jiren",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Hakai desviado con Gohan","Deflected Hakai with Gohan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,153,19,0,AM_OPEN},{"toppo",AM_RIVAL,68,23,6,AM_WITH+5},{"gohan",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Pequeños Kamehameha con el Maestro Roshi","Little Kamehamehas with Master Roshi",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,-44,24,0,AM_OPEN},{"krilin",AM_BY,0,-11,5,AM_WITH},{"roshi",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Pequeños Kamehameha con Buu","Little Kamehamehas with Buu",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,65,24,0,AM_OPEN},{"krilin",AM_RIVAL,-65,24,2,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Makankosappo decisivo con Nappa","Decisive Special Beam Cannon with Nappa",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_BY,0,9,0,AM_WITH},{"raditz",AM_BY,0,-9,0,AM_WITH},{"nappa",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Makankosappo decisivo con Yamcha","Decisive Special Beam Cannon with Yamcha",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_RIVAL,177,20,0,AM_OPEN},{"raditz",AM_RIVAL,92,24,7,AM_WITH+5},{"yamcha",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Tregua para Trunks con Tenshinhan","A Truce for Trunks with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_RIVAL,-38,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"tenshinhan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tregua para Trunks con Gohan","A Truce for Trunks with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_RIVAL,59,22,0,AM_OPEN},{"yamcha",AM_RIVAL,-59,22,0,AM_WITH},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Defensa de los campos con el Androide 18","Defence of the Fields with Android 18",3,3,AM_AUTO|PF_KI,0,{
 {"tenshinhan",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"18",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Defensa de los campos con Gohan","Defence of the Fields with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"tenshinhan",AM_RIVAL,171,21,0,AM_OPEN},{"trunks",AM_RIVAL,86,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Una familia extraña con Broly","An Odd Family with Broly",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_RIVAL,-62,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Una familia extraña con Gohan","An Odd Family with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"trunks",AM_RIVAL,53,23,0,AM_OPEN},{"vegetto",AM_RIVAL,-53,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Hermanos del clan Frío con Turles","Cold Clan Brothers with Turles",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"turles",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Hermanos del clan Frío con Broly","Cold Clan Brothers with Broly",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_RIVAL,165,19,0,AM_OPEN},{"freezer",AM_RIVAL,80,23,6,AM_WITH+5},{"broly",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Makankosappo al escuadrón con Broly","Beam Cannon at the Squad with Broly",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_RIVAL,-56,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Makankosappo al escuadrón con Gohan","Beam Cannon at the Squad with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"cooler",AM_RIVAL,77,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-77,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Lección de la Tortuga con el Androide 17","Turtle Lesson with Android 17",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_BY,0,9,0,AM_WITH},{"roshi",AM_BY,0,-9,0,AM_WITH},{"17",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Lección de la Tortuga con Gohan","Turtle Lesson with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"krilin",AM_RIVAL,159,20,0,AM_OPEN},{"roshi",AM_RIVAL,74,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Policía y campeón con Uub","Officer and Champion with Uub",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,-50,25,0,AM_OPEN},{"satan",AM_BY,0,-12,6,AM_WITH},{"uub",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Policía y campeón con Gamma","Officer and Champion with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,71,22,0,AM_OPEN},{"satan",AM_RIVAL,-71,22,0,AM_WITH},{"gamma",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tutor de la familia con Yamcha","The Family Tutor with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"piccolo",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"yamcha",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tutor de la familia con Pan","The Family Tutor with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"piccolo",AM_RIVAL,153,21,0,AM_OPEN},{"videl",AM_RIVAL,68,25,8,AM_WITH+5},{"pan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Orden de conquista con Tenshinhan","Orders to Conquer with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,-44,23,0,AM_OPEN},{"nappa",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Orden de conquista con Gohan","Orders to Conquer with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,65,23,0,AM_OPEN},{"nappa",AM_RIVAL,-65,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Mercado de planetas con Gohan","Planet Trade with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"turles",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Mercado de planetas con Vegeta","Planet Trade with Vegeta",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,177,19,0,AM_OPEN},{"turles",AM_RIVAL,92,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Sacrificio por Gohan con Tenshinhan","Sacrifice for Gohan with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"nappa",AM_RIVAL,-38,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"tenshinhan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Sacrificio por Gohan con Yamcha","Sacrifice for Gohan with Yamcha",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"nappa",AM_RIVAL,59,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-59,24,2,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El Árbol del Poder con Gohan","The Tree of Might with Gohan",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"piccolo",AM_BY,0,9,0,AM_WITH},{"turles",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El Árbol del Poder con Vegeta","The Tree of Might with Vegeta",3,3,AM_AUTO|PF_LIFE|PF_KI,0,{
 {"piccolo",AM_RIVAL,171,20,0,AM_OPEN},{"turles",AM_RIVAL,86,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Viaje por las estrellas con Gotenks","Trip Through the Stars with Gotenks",3,3,AM_AUTO|PF_KI,0,{
 {"pan",AM_RIVAL,-62,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"gotenks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Viaje por las estrellas con el Androide 17","Trip Through the Stars with Android 17",3,3,AM_AUTO|PF_KI,0,{
 {"pan",AM_RIVAL,53,22,0,AM_OPEN},{"trunks",AM_RIVAL,-53,22,0,AM_WITH},{"17",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Radar en peligro con Uub","Radar in Danger with Uub",3,3,AM_AUTO|PF_LAST,0,{
 {"buu",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"uub",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Radar en peligro con Videl","Radar in Danger with Videl",3,3,AM_AUTO|PF_LAST,0,{
 {"buu",AM_RIVAL,165,21,0,AM_OPEN},{"trunks",AM_RIVAL,80,25,8,AM_WITH+5},{"videl",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Ataque de los mejores amigos con Uub","Best Friends' Attack with Uub",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,-56,23,0,AM_OPEN},{"trunks",AM_BY,0,-10,4,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Ataque de los mejores amigos con Videl","Best Friends' Attack with Videl",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,77,23,0,AM_OPEN},{"trunks",AM_RIVAL,-77,23,1,AM_WITH},{"videl",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Cuñados con Gohan","Brothers-in-Law with Gohan",3,3,AM_AUTO|PF_HEAL,0,{
 {"17",AM_BY,0,11,0,AM_WITH},{"krilin",AM_BY,0,-11,0,AM_WITH},{"gohan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Cuñados con Vegeta","Brothers-in-Law with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"17",AM_RIVAL,159,19,0,AM_OPEN},{"krilin",AM_RIVAL,74,23,6,AM_WITH+5},{"vegeta",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Asesino a sueldo con Jiren","Hired Killer with Jiren",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,-50,24,0,AM_OPEN},{"hit",AM_BY,0,-11,5,AM_WITH},{"jiren",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Asesino a sueldo con Gohan","Hired Killer with Gohan",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,71,24,0,AM_OPEN},{"hit",AM_RIVAL,-71,24,2,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Matrimonio imparable con Gamma","Unstoppable Couple with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_BY,0,9,0,AM_WITH},{"krilin",AM_BY,0,-9,0,AM_WITH},{"gamma",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Matrimonio imparable con Tenshinhan","Unstoppable Couple with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"18",AM_RIVAL,153,20,0,AM_OPEN},{"krilin",AM_RIVAL,68,24,7,AM_WITH+5},{"tenshinhan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Entrenamiento en la Habitación con Vegetto","Time Chamber Training with Vegetto",3,3,AM_AUTO|PF_KI,0,{
 {"gotenks",AM_RIVAL,-44,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"vegetto",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Entrenamiento en la Habitación con Beerus","Time Chamber Training with Beerus",3,3,AM_AUTO|PF_KI,0,{
 {"gotenks",AM_RIVAL,65,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-65,22,0,AM_WITH},{"bills",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El campeón juvenil con Bra","The Junior Champion with Bra",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"satan",AM_BY,0,10,0,AM_WITH},{"trunks",AM_BY,0,-10,0,AM_WITH},{"bra",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El campeón juvenil con Uub","The Junior Champion with Uub",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,177,21,0,AM_OPEN},{"trunks",AM_RIVAL,92,25,8,AM_WITH+5},{"uub",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"La última rebeldía con Nappa","The Last Defiance with Nappa",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,-38,23,0,AM_OPEN},{"freezer",AM_BY,0,-10,4,AM_WITH},{"nappa",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La última rebeldía con Gohan","The Last Defiance with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,59,23,0,AM_OPEN},{"freezer",AM_RIVAL,-59,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El demonio legendario con Videl","The Legendary Demon with Videl",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"videl",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El demonio legendario con Gotenks","The Legendary Demon with Gotenks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,171,19,0,AM_OPEN},{"trunks",AM_RIVAL,86,23,6,AM_WITH+5},{"gotenks",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Defensa de la Tierra con Tenshinhan","Defence of the Earth with Tenshinhan",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_RIVAL,-62,24,0,AM_OPEN},{"yamcha",AM_BY,0,-11,5,AM_WITH},{"tenshinhan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Defensa de la Tierra con el Maestro Roshi","Defence of the Earth with Master Roshi",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_RIVAL,53,24,0,AM_OPEN},{"yamcha",AM_RIVAL,-53,24,2,AM_WITH},{"roshi",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El Ejército vuelve con Buu","The Army Returns with Buu",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"tenshinhan",AM_BY,0,-9,0,AM_WITH},{"buu",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El Ejército vuelve con el Maestro Roshi","The Army Returns with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,165,20,0,AM_OPEN},{"tenshinhan",AM_RIVAL,80,24,7,AM_WITH+5},{"roshi",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Tirano contra Potara con Jiren","Tyrant Against Potara with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,-56,25,0,AM_OPEN},{"vegetto",AM_BY,0,-12,6,AM_WITH},{"jiren",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tirano contra Potara con Beerus","Tyrant Against Potara with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,77,22,0,AM_OPEN},{"vegetto",AM_RIVAL,-77,22,0,AM_WITH},{"bills",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Defensa del Palacio con Buu","Lookout Defence with Buu",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_BY,0,10,0,AM_WITH},{"tenshinhan",AM_BY,0,-10,0,AM_WITH},{"buu",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Defensa del Palacio con el Maestro Roshi","Lookout Defence with Master Roshi",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_RIVAL,159,21,0,AM_OPEN},{"tenshinhan",AM_RIVAL,74,25,8,AM_WITH+5},{"roshi",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Fe en la fusión con Broly","Faith in the Fusion with Broly",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_RIVAL,-50,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Fe en la fusión con Gohan","Faith in the Fusion with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"piccolo",AM_RIVAL,71,23,0,AM_OPEN},{"vegetto",AM_RIVAL,-71,23,1,AM_WITH},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El terror del futuro con el Androide 18","Terror of the Future with Android 18",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"17",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"18",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El terror del futuro con Krilin","Terror of the Future with Krillin",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"17",AM_RIVAL,153,19,0,AM_OPEN},{"trunks",AM_RIVAL,68,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Un aliado incómodo con Gogeta","An Awkward Ally with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,-44,24,0,AM_OPEN},{"jiren",AM_BY,0,-11,5,AM_WITH},{"gogeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Un aliado incómodo con Beerus","An Awkward Ally with Beerus",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,65,24,0,AM_OPEN},{"jiren",AM_RIVAL,-65,24,2,AM_WITH},{"bills",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Defensa imposible con el Maestro Roshi","Impossible Defence with Master Roshi",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"jiren",AM_BY,0,9,0,AM_WITH},{"piccolo",AM_BY,0,-9,0,AM_WITH},{"roshi",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Defensa imposible con Gohan","Impossible Defence with Gohan",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"jiren",AM_RIVAL,177,20,0,AM_OPEN},{"piccolo",AM_RIVAL,92,24,7,AM_WITH+5},{"gohan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"El terror del futuro con Videl","Terror of the Future with Videl",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"18",AM_RIVAL,-38,25,0,AM_OPEN},{"trunks",AM_BY,0,-12,6,AM_WITH},{"videl",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El terror del futuro con Pan","Terror of the Future with Pan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"18",AM_RIVAL,59,22,0,AM_OPEN},{"trunks",AM_RIVAL,-59,22,0,AM_WITH},{"pan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Niñera namekiana con Gotenks","Namekian Nanny with Gotenks",3,3,AM_AUTO|PF_HEAL,0,{
 {"pan",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gotenks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Niñera namekiana con Goten","Namekian Nanny with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"pan",AM_RIVAL,171,21,0,AM_OPEN},{"piccolo",AM_RIVAL,86,25,8,AM_WITH+5},{"goten",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Pesadilla rosa con Vegetto","Pink Nightmare with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"buu",AM_RIVAL,-62,23,0,AM_OPEN},{"freezer",AM_BY,0,-10,4,AM_WITH},{"vegetto",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Pesadilla rosa con Jiren","Pink Nightmare with Jiren",3,3,AM_AUTO|PF_FORCE|PF_LIFE,0,{
 {"buu",AM_RIVAL,53,23,0,AM_OPEN},{"freezer",AM_RIVAL,-53,23,1,AM_WITH},{"jiren",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Ganar tiempo con Uub","Buying Time with Uub",3,3,AM_AUTO|PF_DRAIN,0,{
 {"buu",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"uub",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Ganar tiempo con Videl","Buying Time with Videl",3,3,AM_AUTO|PF_DRAIN,0,{
 {"buu",AM_RIVAL,165,19,0,AM_OPEN},{"piccolo",AM_RIVAL,80,23,6,AM_WITH+5},{"videl",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Maestro del Palacio con Uub","Lookout Teacher with Uub",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,-56,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"uub",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Maestro del Palacio con Videl","Lookout Teacher with Videl",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,77,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-77,24,2,AM_WITH},{"videl",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Látigos eléctricos con Goku","Electric Whips with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"kishime",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El encargo del dios con Mr. Satan","The God's Errand with Mr. Satan",3,3,AM_AUTO|PF_BURN,0,{
 {"bills",AM_RIVAL,159,20,0,AM_OPEN},{"freezer",AM_RIVAL,74,24,7,AM_WITH+5},{"satan",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"El encargo del dios con Gohan","The God's Errand with Gohan",3,3,AM_AUTO|PF_BURN,0,{
 {"bills",AM_RIVAL,-50,25,0,AM_OPEN},{"freezer",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dioses y guardianes con Broly","Gods and Guardians with Broly",3,3,AM_AUTO|PF_KI,0,{
 {"bills",AM_RIVAL,71,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-71,22,0,AM_WITH},{"broly",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Dioses y guardianes con Gohan","Gods and Guardians with Gohan",3,3,AM_AUTO|PF_KI,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"gohan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Defensa de la Tierra con Goku","Defence of the Earth with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"dorodabo",AM_RIVAL,153,21,0,AM_OPEN},{"gohan",AM_RIVAL,68,25,8,AM_WITH+5},{"goku",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El viejo maestro lucha con Jiren","The Old Master Fights with Jiren",3,3,AM_AUTO|PF_LAST,0,{
 {"freezer",AM_RIVAL,-44,23,0,AM_OPEN},{"roshi",AM_BY,0,-10,4,AM_WITH},{"jiren",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El viejo maestro lucha con Mr. Satan","The Old Master Fights with Mr. Satan",3,3,AM_AUTO|PF_LAST,0,{
 {"freezer",AM_RIVAL,65,23,0,AM_OPEN},{"roshi",AM_RIVAL,-65,23,1,AM_WITH},{"satan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El terror del campeón con Buu","Terror of the Champion with Buu",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"satan",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El terror del campeón con Broly","Terror of the Champion with Broly",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,177,19,0,AM_OPEN},{"satan",AM_RIVAL,92,23,6,AM_WITH+5},{"broly",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Maestro y aprendiz en uno con el Androide 17","Master and Pupil in One with Android 17",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,-38,24,0,AM_OPEN},{"gohanks",AM_BY,0,-11,5,AM_WITH},{"17",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"La Espada Z con Vegeta","The Z Sword with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_RIVAL,59,24,0,AM_OPEN},{"kibitoshin",AM_RIVAL,-59,24,2,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La Espada Z con Goku","The Z Sword with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"kibitoshin",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Duelo de cuatro namekianos con Saonel","Four Namekians with Saonel",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gohan",AM_RIVAL,171,20,0,AM_OPEN},{"pirina",AM_RIVAL,86,24,7,AM_WITH+5},{"saonel",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Contra los namek del Universo 6 con Kefla","Against Universe 6's Namekians with Kefla",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,-62,25,0,AM_OPEN},{"saonel",AM_BY,0,-12,6,AM_WITH},{"kefla",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Contra los namek del Universo 6 con Piccolo","Against Universe 6's Namekians with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,53,22,0,AM_OPEN},{"saonel",AM_RIVAL,-53,22,0,AM_WITH},{"piccolo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El rapto de Gohan con Piccolo","Gohan's Abduction with Piccolo",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"spice",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Orgullo y potencial con Vegeta","Pride and Potential with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,165,21,0,AM_OPEN},{"vegehan",AM_RIVAL,80,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"El hijo del demonio y el maestro con el Androide 18","Demon's Son and the Master with Android 18",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_RIVAL,-56,23,0,AM_OPEN},{"roshi",AM_BY,0,-10,4,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El hijo del demonio y el maestro con Krilin","Demon's Son and the Master with Krillin",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_RIVAL,77,23,0,AM_OPEN},{"roshi",AM_RIVAL,-77,23,1,AM_WITH},{"krilin",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Terapia del campeón con Gamma","The Champion's Therapy with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"piccolo",AM_BY,0,11,0,AM_WITH},{"satan",AM_BY,0,-11,0,AM_WITH},{"gamma",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Terapia del campeón con Uub","The Champion's Therapy with Uub",3,3,AM_AUTO|PF_HEAL,0,{
 {"piccolo",AM_RIVAL,159,19,0,AM_OPEN},{"satan",AM_RIVAL,74,23,6,AM_WITH+5},{"uub",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Atrapado por los hilos con Bujin","Caught in the Threads with Bujin",3,3,AM_AUTO|PF_DRAIN,0,{
 {"bido",AM_RIVAL,-50,24,0,AM_OPEN},{"gohan",AM_BY,0,-11,5,AM_WITH},{"bujin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rabia manipulada con Gogeta","Manipulated Rage with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,71,24,0,AM_OPEN},{"freezer",AM_RIVAL,-71,24,2,AM_WITH},{"gogeta",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Rabia manipulada con Vegetto","Manipulated Rage with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_BY,0,9,0,AM_WITH},{"freezer",AM_BY,0,-9,0,AM_WITH},{"vegetto",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Dame tu energía con Videl","Give Me Your Energy with Videl",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"broly",AM_RIVAL,153,20,0,AM_OPEN},{"piccolo",AM_RIVAL,68,24,7,AM_WITH+5},{"videl",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Dame tu energía con Gotenks","Give Me Your Energy with Gotenks",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"broly",AM_RIVAL,-44,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"gotenks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Atrapado por los hilos con Zangya","Caught in the Threads with Zangya",3,3,AM_AUTO|PF_DRAIN,0,{
 {"bujin",AM_RIVAL,65,22,0,AM_OPEN},{"gohan",AM_RIVAL,-65,22,0,AM_WITH},{"zangya",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Atrapado por los hilos con Bojack","Caught in the Threads with Bojack",3,3,AM_AUTO|PF_DRAIN,0,{
 {"bujin",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"bojack",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Poder oculto con Goku","Hidden Power with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"garlic",AM_RIVAL,177,21,0,AM_OPEN},{"gohan",AM_RIVAL,92,25,8,AM_WITH+5},{"goku",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Tardes en el Palacio con Vegeta","Afternoons at the Lookout with Vegeta",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"gohan",AM_RIVAL,-38,23,0,AM_OPEN},{"popo",AM_BY,0,-10,4,AM_WITH},{"vegeta",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tardes en el Palacio con Goku","Afternoons at the Lookout with Goku",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"gohan",AM_RIVAL,59,23,0,AM_OPEN},{"popo",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Disparo por la espalda con Goku","Shot in the Back with Goku",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gohan",AM_BY,0,11,0,AM_WITH},{"sorbet",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El laboratorio helado con Goku","The Frozen Laboratory with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,171,19,0,AM_OPEN},{"wheelo",AM_RIVAL,86,23,6,AM_WITH+5},{"goku",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Hermanastros con Vegeta","Half-Brothers with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,-62,24,0,AM_OPEN},{"xicor",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Hermanastros con Goku","Half-Brothers with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,53,24,0,AM_OPEN},{"xicor",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Trampa en el Torneo con Spopovich","Tournament Trap with Spopovich",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"yamu",AM_BY,0,-9,0,AM_WITH},{"spopovich",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Mensaje para Porunga con Krilin","A Message for Porunga with Krillin",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,165,20,0,AM_OPEN},{"nail",AM_RIVAL,80,24,7,AM_WITH+5},{"krilin",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Mensaje para Porunga con Goku","A Message for Porunga with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,-56,25,0,AM_OPEN},{"nail",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Cita en el Otro Mundo con Vegeta","Meeting in the Other World with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_RIVAL,77,22,0,AM_OPEN},{"paikuhan",AM_RIVAL,-77,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Cita en el Otro Mundo con Goku","Meeting in the Other World with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"paikuhan",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Tres habilidades robadas con Goku","Three Stolen Skills with Goku",3,3,AM_AUTO|PF_LIFE|PF_DRAIN,0,{
 {"gohan",AM_RIVAL,159,21,0,AM_OPEN},{"seven",AM_RIVAL,74,25,8,AM_WITH+5},{"goku",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Melodía del héroe con Hildegarn","The Hero's Melody with Hildegarn",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"gohan",AM_RIVAL,-50,23,0,AM_OPEN},{"tapion",AM_BY,0,-10,4,AM_WITH},{"hildegarn",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Melodía del héroe con Vegeta","The Hero's Melody with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"gohan",AM_RIVAL,71,23,0,AM_OPEN},{"tapion",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Los pequeños contra Nappa con Nappa","Little Ones Against Nappa with Nappa",3,3,AM_AUTO|PF_LAST,0,{
 {"chaoz",AM_BY,0,11,0,AM_WITH},{"gohan",AM_BY,0,-11,0,AM_WITH},{"nappa",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Los pequeños contra Nappa con Goku","Little Ones Against Nappa with Goku",3,3,AM_AUTO|PF_LAST,0,{
 {"chaoz",AM_RIVAL,153,19,0,AM_OPEN},{"gohan",AM_RIVAL,68,23,6,AM_WITH+5},{"goku",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"El nieto que no conoció con Vegeta","The Grandson She Never Met with Vegeta",3,3,AM_AUTO|PF_HEAL,0,{
 {"gine",AM_RIVAL,-44,24,0,AM_OPEN},{"gohan",AM_BY,0,-11,5,AM_WITH},{"vegeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El nieto que no conoció con Goku","The Grandson She Never Met with Goku",3,3,AM_AUTO|PF_HEAL,0,{
 {"gine",AM_RIVAL,65,24,0,AM_OPEN},{"gohan",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Ki robado con Videl","Stolen Energy with Videl",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"spopovich",AM_BY,0,-9,0,AM_WITH},{"videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Ki robado con Krilin","Stolen Energy with Krillin",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"gohan",AM_RIVAL,177,20,0,AM_OPEN},{"spopovich",AM_RIVAL,92,24,7,AM_WITH+5},{"krilin",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Los saiyans amables con Goten","The Gentle Saiyans with Goten",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,-38,25,0,AM_OPEN},{"tarble",AM_BY,0,-12,6,AM_WITH},{"goten",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los saiyans amables con Vegeta","The Gentle Saiyans with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,59,22,0,AM_OPEN},{"tarble",AM_RIVAL,-59,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Protege la vida que amo con el Androide 17","Protect the Life I Loved with Android 17",3,3,AM_AUTO|PF_FORCE,0,{
 {"16",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Protege la vida que amo con Krilin","Protect the Life I Loved with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"16",AM_RIVAL,171,21,0,AM_OPEN},{"gohan",AM_RIVAL,86,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Trampa del Universo 7 con Tenshinhan","Universe 7 Trap with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,-62,23,0,AM_OPEN},{"freezer",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Trampa del Universo 7 con Jiren","Universe 7 Trap with Jiren",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,53,23,0,AM_OPEN},{"freezer",AM_RIVAL,-53,23,1,AM_WITH},{"jiren",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Defensores de la Tierra con Gamma","Defenders of Earth with Gamma",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_BY,0,11,0,AM_WITH},{"piccolo",AM_BY,0,-11,0,AM_WITH},{"gamma",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Defensores de la Tierra con Tenshinhan","Defenders of Earth with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"17",AM_RIVAL,165,19,0,AM_OPEN},{"piccolo",AM_RIVAL,80,23,6,AM_WITH+5},{"tenshinhan",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Parásito tsufuru con Pan","Tuffle Parasite with Pan",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,-56,24,0,AM_OPEN},{"gohan",AM_BY,0,-11,5,AM_WITH},{"pan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Parásito tsufuru con Goku","Tuffle Parasite with Goku",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,77,24,0,AM_OPEN},{"gohan",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Fusión de padre e hijo con Goku","Father-Son Fusion with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"gokhan",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Despertar del coloso con Vegeta","The Colossus Awakens with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,159,20,0,AM_OPEN},{"hildegarn",AM_RIVAL,74,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Despertar del coloso con Goku","The Colossus Awakens with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,-50,25,0,AM_OPEN},{"hildegarn",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los deberes, lo primero con Videl","Homework First with Videl",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"gohan",AM_RIVAL,71,22,0,AM_OPEN},{"milk",AM_RIVAL,-71,22,0,AM_WITH},{"videl",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Los deberes, lo primero con Pan","Homework First with Pan",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"pan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Cola cortada con Tenshinhan","The Severed Tail with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,153,21,0,AM_OPEN},{"yajirobe",AM_RIVAL,68,25,8,AM_WITH+5},{"tenshinhan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Cola cortada con Yamcha","The Severed Tail with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,-44,23,0,AM_OPEN},{"yajirobe",AM_BY,0,-10,4,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Universo 7 a la fuerza con Tenshinhan","Universe 7 by Force with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_RIVAL,65,23,0,AM_OPEN},{"freezer",AM_RIVAL,-65,23,1,AM_WITH},{"tenshinhan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Universo 7 a la fuerza con Mr. Satan","Universe 7 by Force with Mr. Satan",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_BY,0,11,0,AM_WITH},{"freezer",AM_BY,0,-11,0,AM_WITH},{"satan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Defensa del Palacio con Videl","Lookout Defence with Videl",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_RIVAL,177,19,0,AM_OPEN},{"piccolo",AM_RIVAL,92,23,6,AM_WITH+5},{"videl",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Defensa del Palacio con Yamcha","Lookout Defence with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"18",AM_RIVAL,-38,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"yamcha",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"La ira contra los piratas con Zangya","Rage Against the Pirates with Zangya",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bojack",AM_RIVAL,59,24,0,AM_OPEN},{"gohan",AM_RIVAL,-59,24,2,AM_WITH},{"zangya",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La ira contra los piratas con Freezer","Rage Against the Pirates with Freezer",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bojack",AM_BY,0,9,0,AM_WITH},{"gohan",AM_BY,0,-9,0,AM_WITH},{"freezer",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Ojos de francotirador con Bardock","Sniper's Eyes with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,171,20,0,AM_OPEN},{"granolah",AM_RIVAL,86,24,7,AM_WITH+5},{"bardock",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Ojos de francotirador con Broly","Sniper's Eyes with Broly",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,-62,25,0,AM_OPEN},{"granolah",AM_BY,0,-12,6,AM_WITH},{"broly",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Tiempo detenido con Recoome","Frozen Time with Recoome",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gohan",AM_RIVAL,53,22,0,AM_OPEN},{"guldo",AM_RIVAL,-53,22,0,AM_WITH},{"recoome",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Tiempo detenido con Vegeta","Frozen Time with Vegeta",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"guldo",AM_BY,0,-10,0,AM_WITH},{"vegeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Valor infantil con Vegeta","A Child's Courage with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"gohan",AM_RIVAL,165,21,0,AM_OPEN},{"recoome",AM_RIVAL,80,25,8,AM_WITH+5},{"vegeta",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Valor infantil con Freezer","A Child's Courage with Freezer",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"gohan",AM_RIVAL,-56,23,0,AM_OPEN},{"recoome",AM_BY,0,-10,4,AM_WITH},{"freezer",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Empollón y prodigio con Beerus","Bookworm and Prodigy with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,77,23,0,AM_OPEN},{"gohan",AM_RIVAL,-77,23,1,AM_WITH},{"bills",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Empollón y prodigio con Mr. Satan","Bookworm and Prodigy with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_BY,0,11,0,AM_WITH},{"gohan",AM_BY,0,-11,0,AM_WITH},{"satan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El silbido que lo derrota con Turles","The Whistle That Beats Him with Turles",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gohan",AM_RIVAL,159,19,0,AM_OPEN},{"slug",AM_RIVAL,74,23,6,AM_WITH+5},{"turles",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"El silbido que lo derrota con Cooler","The Whistle That Beats Him with Cooler",3,3,AM_AUTO|PF_DRAIN,0,{
 {"gohan",AM_RIVAL,-50,24,0,AM_OPEN},{"slug",AM_BY,0,-11,5,AM_WITH},{"cooler",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Agotar a Kefla con Vegetto","Wearing Kefla Down with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,71,24,0,AM_OPEN},{"kefla",AM_RIVAL,-71,24,2,AM_WITH},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Agotar a Kefla con Vegeta","Wearing Kefla Down with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"kefla",AM_BY,0,-9,0,AM_WITH},{"vegeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Los dos elegidos con Baby","The Two Chosen Ones with Baby",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_RIVAL,153,20,0,AM_OPEN},{"uub",AM_RIVAL,68,24,7,AM_WITH+5},{"baby",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Los dos elegidos con Gotenks","The Two Chosen Ones with Gotenks",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gohan",AM_RIVAL,-44,25,0,AM_OPEN},{"uub",AM_BY,0,-12,6,AM_WITH},{"gotenks",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Duelo de espadas con Vegeta","Sword Duel with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_RIVAL,65,22,0,AM_OPEN},{"gohan",AM_RIVAL,-65,22,0,AM_WITH},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Duelo de espadas con Piccolo","Sword Duel with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"piccolo",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Superhéroes con Toppo","Super Heroes with Toppo",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,177,21,0,AM_OPEN},{"gohan",AM_RIVAL,92,25,8,AM_WITH+5},{"toppo",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Superhéroes con el Androide 17","Super Heroes with Android 17",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,-38,23,0,AM_OPEN},{"gohan",AM_BY,0,-10,4,AM_WITH},{"17",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tío y sobrino con Turles","Uncle and Nephew with Turles",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,59,23,0,AM_OPEN},{"raditz",AM_RIVAL,-59,23,1,AM_WITH},{"turles",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tío y sobrino con Nappa","Uncle and Nephew with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_BY,0,11,0,AM_WITH},{"raditz",AM_BY,0,-11,0,AM_WITH},{"nappa",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Honor de guerreros con Jiren","Warriors' Honour with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,171,19,0,AM_OPEN},{"toppo",AM_RIVAL,86,23,6,AM_WITH+5},{"jiren",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Honor de guerreros con el Androide 17","Warriors' Honour with Android 17",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,-62,24,0,AM_OPEN},{"toppo",AM_BY,0,-11,5,AM_WITH},{"17",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Guardianes de la cápsula con Uub","Guardians of the Capsule with Uub",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_RIVAL,53,24,0,AM_OPEN},{"trunks",AM_RIVAL,-53,24,2,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Guardianes de la cápsula con Videl","Guardians of the Capsule with Videl",3,3,AM_AUTO|PF_HEAL,0,{
 {"krilin",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Poder para mi padre con Turles","Power for My Father with Turles",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"cooler",AM_RIVAL,165,20,0,AM_OPEN},{"gohan",AM_RIVAL,80,24,7,AM_WITH+5},{"turles",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Poder para mi padre con Vegeta","Power for My Father with Vegeta",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"cooler",AM_RIVAL,-56,25,0,AM_OPEN},{"gohan",AM_BY,0,-12,6,AM_WITH},{"vegeta",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Los Grandes Saiyaman con Yamcha","The Great Saiyamen with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,77,22,0,AM_OPEN},{"videl",AM_RIVAL,-77,22,0,AM_WITH},{"yamcha",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Los Grandes Saiyaman con Goten","The Great Saiyamen with Goten",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"videl",AM_BY,0,-10,0,AM_WITH},{"goten",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Masenko por el maestro con Turles","Masenko for the Master with Turles",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,159,21,0,AM_OPEN},{"nappa",AM_RIVAL,74,25,8,AM_WITH+5},{"turles",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Masenko por el maestro con Tenshinhan","Masenko for the Master with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,-50,23,0,AM_OPEN},{"nappa",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El nieto saiyan con Vegeta","The Saiyan Nephew with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,71,23,0,AM_OPEN},{"turles",AM_RIVAL,-71,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El nieto saiyan con Goku","The Saiyan Nephew with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,0,11,0,AM_WITH},{"turles",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Un talento desperdiciado con Jiren","Wasted Talent with Jiren",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"gohan",AM_RIVAL,153,19,0,AM_OPEN},{"wiss",AM_RIVAL,68,23,6,AM_WITH+5},{"jiren",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Un talento desperdiciado con Goten","Wasted Talent with Goten",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"gohan",AM_RIVAL,-44,24,0,AM_OPEN},{"wiss",AM_BY,0,-11,5,AM_WITH},{"goten",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Sincronía en el Torneo con Vegetto","Tournament Timing with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,65,24,0,AM_OPEN},{"hit",AM_RIVAL,-65,24,2,AM_WITH},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Sincronía en el Torneo con Beerus","Tournament Timing with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"hit",AM_BY,0,-9,0,AM_WITH},{"bills",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Hermanos mayores y menores con Vegetto","Big and Little Brothers with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,177,20,0,AM_OPEN},{"gotenks",AM_RIVAL,92,24,7,AM_WITH+5},{"vegetto",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Hermanos mayores y menores con Pan","Big and Little Brothers with Pan",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,-38,25,0,AM_OPEN},{"gotenks",AM_BY,0,-12,6,AM_WITH},{"pan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Abuelo y nieto saiyan con Raditz","Saiyan Grandfather and Grandson with Raditz",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,59,22,0,AM_OPEN},{"gohan",AM_RIVAL,-59,22,0,AM_WITH},{"raditz",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Abuelo y nieto saiyan con Nappa","Saiyan Grandfather and Grandson with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_BY,0,10,0,AM_WITH},{"gohan",AM_BY,0,-10,0,AM_WITH},{"nappa",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"¡Freezer, no lo hagas! con Nappa","Frieza, Don't! with Nappa",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,171,21,0,AM_OPEN},{"krilin",AM_RIVAL,86,25,8,AM_WITH+5},{"nappa",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"¡Freezer, no lo hagas! con Tenshinhan","Frieza, Don't! with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,-62,23,0,AM_OPEN},{"krilin",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Pícnic de guerreros con Raditz","Warriors' Outing with Raditz",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,53,23,0,AM_OPEN},{"yamcha",AM_RIVAL,-53,23,1,AM_WITH},{"raditz",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Pícnic de guerreros con Tenshinhan","Warriors' Outing with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_BY,0,11,0,AM_WITH},{"yamcha",AM_BY,0,-11,0,AM_WITH},{"tenshinhan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Tensión en el Palacio con Gamma","Lookout Guard with Gamma",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,165,19,0,AM_OPEN},{"piccolo",AM_RIVAL,80,23,6,AM_WITH+5},{"gamma",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Tensión en el Palacio con Uub","Lookout Guard with Uub",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,-56,24,0,AM_OPEN},{"piccolo",AM_BY,0,-11,5,AM_WITH},{"uub",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Kikoho de rescate con Raditz","Rescue Tri-Beam with Raditz",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,77,24,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-77,24,2,AM_WITH},{"raditz",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Kikoho de rescate con el Maestro Roshi","Rescue Tri-Beam with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"tenshinhan",AM_BY,0,-9,0,AM_WITH},{"roshi",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Padre y maestro en uno con Beerus","Father and Teacher in One with Beerus",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,159,20,0,AM_OPEN},{"vegetto",AM_RIVAL,74,24,7,AM_WITH+5},{"bills",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Padre y maestro en uno con Jiren","Father and Teacher in One with Jiren",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,-50,25,0,AM_OPEN},{"vegetto",AM_BY,0,-12,6,AM_WITH},{"jiren",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El precio del potencial con Gamma","The Price of Potential with Gamma",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,71,22,0,AM_OPEN},{"jiren",AM_RIVAL,-71,22,0,AM_WITH},{"gamma",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El precio del potencial con Hit","The Price of Potential with Hit",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"jiren",AM_BY,0,-10,0,AM_WITH},{"hit",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Kamehameha padre e hija con Gamma","Father-Daughter Kamehameha with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,153,21,0,AM_OPEN},{"pan",AM_RIVAL,68,25,8,AM_WITH+5},{"gamma",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Kamehameha padre e hija con Uub","Father-Daughter Kamehameha with Uub",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,-44,23,0,AM_OPEN},{"pan",AM_BY,0,-10,4,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Cortado en pedazos con Bardock","Cut to Pieces with Bardock",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,65,23,0,AM_OPEN},{"trunks",AM_RIVAL,-65,23,1,AM_WITH},{"bardock",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Cortado en pedazos con Tenshinhan","Cut to Pieces with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"freezer",AM_BY,0,11,0,AM_WITH},{"trunks",AM_BY,0,-11,0,AM_WITH},{"tenshinhan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kamehameha de los hermanos con Milk","Brothers' Kamehameha with Milk",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_RIVAL,177,19,0,AM_OPEN},{"goten",AM_RIVAL,92,23,6,AM_WITH+5},{"milk",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Kamehameha de los hermanos con Raditz","Brothers' Kamehameha with Raditz",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_RIVAL,-38,24,0,AM_OPEN},{"goten",AM_BY,0,-11,5,AM_WITH},{"raditz",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Consejo de guerra con Bra","Council of War with Bra",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_RIVAL,59,24,0,AM_OPEN},{"trunks",AM_RIVAL,-59,24,2,AM_WITH},{"bra",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Consejo de guerra con Uub","Council of War with Uub",3,3,AM_AUTO|PF_BURN,0,{
 {"piccolo",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"uub",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Despertar ante un dios con Gotenks","Awakening Before a God with Gotenks",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,171,20,0,AM_OPEN},{"gohan",AM_RIVAL,86,24,7,AM_WITH+5},{"gotenks",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Despertar ante un dios con Jiren","Awakening Before a God with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"bills",AM_RIVAL,-62,25,0,AM_OPEN},{"gohan",AM_BY,0,-12,6,AM_WITH},{"jiren",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Nieto de la Tortuga con Yamcha","Grandson of the Turtle with Yamcha",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_RIVAL,53,22,0,AM_OPEN},{"roshi",AM_RIVAL,-53,22,0,AM_WITH},{"yamcha",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Nieto de la Tortuga con Jiren","Grandson of the Turtle with Jiren",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"roshi",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El secreto del Delivery Boy con Gamma","The Delivery Boy's Secret with Gamma",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,165,21,0,AM_OPEN},{"satan",AM_RIVAL,80,25,8,AM_WITH+5},{"gamma",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"El secreto del Delivery Boy con Uub","The Delivery Boy's Secret with Uub",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,-56,23,0,AM_OPEN},{"satan",AM_BY,0,-10,4,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Kamehameha de los tres Son con Nappa","Three Sons' Kamehameha with Nappa",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,77,23,0,AM_OPEN},{"gohan",AM_RIVAL,-77,23,1,AM_WITH},{"nappa",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Kamehameha de los tres Son con Videl","Three Sons' Kamehameha with Videl",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"broly",AM_BY,0,11,0,AM_WITH},{"gohan",AM_BY,0,-11,0,AM_WITH},{"videl",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Demasiado perfecta con Goku","Far Too Perfect with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"mary",AM_RIVAL,159,19,0,AM_OPEN},{"vegeta",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Rescate en Nuevo Namek con Goku","Rescue on New Namek with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"metal cooler",AM_RIVAL,-50,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El final de las bolas con Goku","The End of the Balls with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"omega",AM_RIVAL,71,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Duelo en la nieve con Goku","Duel in the Snow with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"15",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Tenshinhan","Universe 7 Teammates with Tenshinhan",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,153,20,0,AM_OPEN},{"gohan",AM_RIVAL,68,24,7,AM_WITH+5},{"tenshinhan",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Pan","Universe 7 Teammates with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,-44,25,0,AM_OPEN},{"gohan",AM_BY,0,-12,6,AM_WITH},{"pan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Escamas de metal con Goku","Metal Scales with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"chappil",AM_RIVAL,65,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Resistencia del futuro con Goku","Future Resistance with Goku",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"future mai",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Reina y príncipe con Goku","Queen and Prince with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hanasia",AM_RIVAL,177,21,0,AM_OPEN},{"vegeta",AM_RIVAL,92,25,8,AM_WITH+5},{"goku",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Última ofensiva del Universo 9 con Goku","Universe 9's Last Charge with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hop",AM_RIVAL,-38,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Aliento helado con Goku","Frozen Breath with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"hyssop",AM_RIVAL,59,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Abrazo hasta caer con Goku","A Hug Off the Edge with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"nink",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Telaraña del Universo 9 con Goku","Web of Universe 9 with Goku",3,3,AM_AUTO|PF_DRAIN,0,{
 {"oregano",AM_RIVAL,171,19,0,AM_OPEN},{"vegeta",AM_RIVAL,86,23,6,AM_WITH+5},{"goku",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Leyenda saiyan con Goku","Saiyan Legend with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"shallot",AM_RIVAL,-62,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Orgullo ante la absorción con Goku","Pride Against Absorption with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"super 17",AM_RIVAL,53,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Arale","Universe 7 Teammates with Arale",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_BY,0,9,0,AM_WITH},{"gohan",AM_BY,0,-9,0,AM_WITH},{"arale",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Compañeros del Universo 7 con Videl","Universe 7 Teammates with Videl",3,3,AM_AUTO|PF_KI,0,{
 {"18",AM_RIVAL,165,20,0,AM_OPEN},{"gohan",AM_RIVAL,80,24,7,AM_WITH+5},{"videl",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Big Bang al androide con Goku","Big Bang at the Android with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"19",AM_RIVAL,-56,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Un paso en falso con Dodoria","One False Step with Dodoria",3,3,AM_AUTO|PF_BURN,0,{
 {"appule",AM_RIVAL,77,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,22,0,AM_WITH},{"dodoria",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Visita a Vampa con Goku","A Visit to Vampa with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"cheelai",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Aprendices de destructor con Beerus","Destroyers in Training with Beerus",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dromel",AM_RIVAL,159,21,0,AM_OPEN},{"vegeta",AM_RIVAL,74,25,8,AM_WITH+5},{"bills",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"El namekiano definitivo con Goku","The Ultimate Namekian with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,-50,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El Sagrado Mundo con Goku","The Sacred World with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"kibitoshin",AM_RIVAL,71,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El gato y el príncipe con Goku","The Cat and the Prince with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"neko",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"goku",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Una venganza paciente con Goku","A Patient Revenge with Goku",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"paragus",AM_RIVAL,153,19,0,AM_OPEN},{"vegeta",AM_RIVAL,68,23,6,AM_WITH+5},{"goku",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Gravedad de casa con Dabura","Home Gravity with Dabura",3,3,AM_AUTO|PF_FORCE,0,{
 {"pui",AM_RIVAL,-44,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"dabura",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Orgullo contra las sombras con Goku","Pride Against the Shadows with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"shenron",AM_RIVAL,65,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Cuentas con la familia Frío con Cooler","A Score With the Cold Clan with Cooler",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"cold",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"cooler",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Cuentas con la familia Frío con Goku","A Score With the Cold Clan with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"cold",AM_RIVAL,177,20,0,AM_OPEN},{"vegeta",AM_RIVAL,92,24,7,AM_WITH+5},{"goku",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Fuegos artificiales con Dodoria","Fireworks with Dodoria",3,3,AM_AUTO|PF_BURN,0,{
 {"cui",AM_RIVAL,-38,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"dodoria",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Sacrificio demoníaco con Broly","Demonic Sacrifice with Broly",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"doola",AM_RIVAL,59,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,22,0,AM_WITH},{"broly",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Duelo de segunda forma con Granolah","Second Form Duel with Granolah",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_BY,0,10,0,AM_WITH},{"piccolo",AM_BY,0,-10,0,AM_WITH},{"granolah",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Duelo de segunda forma con Raditz","Second Form Duel with Raditz",3,3,AM_AUTO|PF_BURN,0,{
 {"freezer",AM_RIVAL,171,21,0,AM_OPEN},{"piccolo",AM_RIVAL,86,25,8,AM_WITH+5},{"raditz",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Dios y príncipe con Goku","Guardian and Prince with Goku",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"kami",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Majin contra príncipe con Goku","Majin Against Prince with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"kuu",AM_RIVAL,53,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Asalto en Cereal con Gas","Assault on Cereal with Gas",3,3,AM_AUTO|PF_BURN,0,{
 {"macki",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"gas",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Asalto en Cereal con Goku","Assault on Cereal with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"macki",AM_RIVAL,165,19,0,AM_OPEN},{"vegeta",AM_RIVAL,80,23,6,AM_WITH+5},{"goku",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Sala de entrenamiento con Piccolo","Training Room with Piccolo",3,3,AM_AUTO|PF_KI,0,{
 {"popo",AM_RIVAL,-56,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"piccolo",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Sala de entrenamiento con Goku","Training Room with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"popo",AM_RIVAL,77,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Ejecución ejemplar con Goku","Exemplary Execution with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"saibaiman",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Corrupción de Sadala con Goku","Corruption of Sadala with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"salaga",AM_RIVAL,159,20,0,AM_OPEN},{"vegeta",AM_RIVAL,74,24,7,AM_WITH+5},{"goku",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Prueba para un príncipe con Goku","A Trial for a Prince with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"tamagami",AM_RIVAL,-50,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El hijo de la discordia con Goten","Son of Discord with Goten",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,71,22,0,AM_OPEN},{"xicor",AM_RIVAL,-71,22,0,AM_WITH},{"goten",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El hijo de la discordia con Goku","Son of Discord with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_BY,0,10,0,AM_WITH},{"xicor",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Fin del ladrón con Gohan","End of the Thief with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"vegeta",AM_RIVAL,153,21,0,AM_OPEN},{"yamu",AM_RIVAL,68,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"La bella y la bestia con Goku","Beauty and the Beast with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,-44,23,0,AM_OPEN},{"zarbon",AM_BY,0,-10,4,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Deseo sin límite con Freezer","Limitless Wish with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"gas",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"freezer",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El pecado de los saiyans con Trunks","Sin of the Saiyans with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,177,19,0,AM_OPEN},{"vegeta",AM_RIVAL,92,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"El pecado de los saiyans con Goku","Sin of the Saiyans with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,-38,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Metal y orgullo con Cabba","Metal and Pride with Cabba",3,3,AM_AUTO|PF_BURN,0,{
 {"magetta",AM_RIVAL,59,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,24,2,AM_WITH},{"cabba",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Metal y orgullo con Frost","Metal and Pride with Frost",3,3,AM_AUTO|PF_BURN,0,{
 {"magetta",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"frost",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El secreto mejor guardado con Goku","The Best-Kept Secret with Goku",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"monaka",AM_RIVAL,171,20,0,AM_OPEN},{"vegeta",AM_RIVAL,86,24,7,AM_WITH+5},{"goku",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Rivales de Goku en el Más Allá con Krilin","Goku's Rivals in the Afterlife with Krillin",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"paikuhan",AM_RIVAL,-62,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"krilin",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Rivales de Goku en el Más Allá con Goku","Goku's Rivals in the Afterlife with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"paikuhan",AM_RIVAL,53,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,22,0,AM_WITH},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Defensa de la ciudad con Goku","Defence of the City with Goku",3,3,AM_AUTO|PF_HEAL,0,{
 {"tapion",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Instinto saiyan primitivo con Trunks","Primal Saiyan Instinct with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,165,21,0,AM_OPEN},{"vegeta",AM_RIVAL,80,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Conquista planetaria con Gine","Planetary Conquest with Gine",3,3,AM_AUTO|PF_FORCE,0,{
 {"fasha",AM_RIVAL,-56,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"gine",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Conquista planetaria con Nappa","Planetary Conquest with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"fasha",AM_RIVAL,77,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,23,1,AM_WITH},{"nappa",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Refugiados de Vegeta con Raditz","Refugees of Planet Vegeta with Raditz",3,3,AM_AUTO|PF_HEAL,0,{
 {"gine",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"raditz",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Refugiados de Vegeta con Goku","Refugees of Planet Vegeta with Goku",3,3,AM_AUTO|PF_HEAL,0,{
 {"gine",AM_RIVAL,159,19,0,AM_OPEN},{"vegeta",AM_RIVAL,74,23,6,AM_WITH+5},{"goku",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Fusión sobre fusión con Vegetto","Fusion Over Fusion with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogetto",AM_RIVAL,-50,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Fusión sobre fusión con Goku","Fusion Over Fusion with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogetto",AM_RIVAL,71,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La caída del Rey Demonio con Goku","Fall of the Demon King with Goku",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"gomah",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Una disculpa divina con Babidi","A Divine Apology with Babidi",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"kaiosama",AM_RIVAL,153,20,0,AM_OPEN},{"vegeta",AM_RIVAL,68,24,7,AM_WITH+5},{"babidi",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Una disculpa divina con Gohan","A Divine Apology with Gohan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"kaiosama",AM_RIVAL,-44,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"gohan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Máquina del rencor con Turles","Grudge Machine with Turles",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"lychee",AM_RIVAL,65,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,22,0,AM_WITH},{"turles",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Máquina del rencor con Freezer","Grudge Machine with Freezer",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"lychee",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"freezer",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Entrenamiento en Yardrat con Goku","Yardrat Training with Goku",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"merus",AM_RIVAL,177,21,0,AM_OPEN},{"vegeta",AM_RIVAL,92,25,8,AM_WITH+5},{"goku",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Príncipes de los saiyans con Goten","Saiyan Princes with Goten",3,3,AM_AUTO|PF_KI,0,{
 {"tarble",AM_RIVAL,-38,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Príncipes de los saiyans con Goku","Saiyan Princes with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"tarble",AM_RIVAL,59,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,23,1,AM_WITH},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Orgullo y calma con el Androide 17","Pride and Calm with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"16",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"17",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Orgullo y calma con el Androide 18","Pride and Calm with Android 18",3,3,AM_AUTO|PF_HEAL,0,{
 {"16",AM_RIVAL,171,19,0,AM_OPEN},{"vegeta",AM_RIVAL,86,23,6,AM_WITH+5},{"18",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Cuerpo robado con Uub","Stolen Body with Uub",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"baby",AM_RIVAL,-62,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"uub",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Cuerpo robado con Pan","Stolen Body with Pan",3,3,AM_AUTO|PF_BURN|PF_FORCE,0,{
 {"baby",AM_RIVAL,53,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,24,2,AM_WITH},{"pan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Orgullo renacido con el Capitán Ginyu","Pride Reborn with Captain Ginyu",3,3,AM_AUTO|PF_FORCE,0,{
 {"burter",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"ginyu",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Orgullo renacido con Jeice","Pride Reborn with Jeice",3,3,AM_AUTO|PF_FORCE,0,{
 {"burter",AM_RIVAL,165,20,0,AM_OPEN},{"vegeta",AM_RIVAL,80,24,7,AM_WITH+5},{"jeice",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Golpe al gigante con Goku","Blow to the Giant with Goku",3,3,AM_AUTO|PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,-56,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"goku",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Patrulleros de paso con Arale","Passing Patrolmen with Arale",3,3,AM_AUTO|PF_KI,0,{
 {"jaco",AM_RIVAL,77,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,22,0,AM_WITH},{"arale",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Patrulleros de paso con Goku","Passing Patrolmen with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"jaco",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"goku",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Corte por la espalda con Tenshinhan","A Cut From Behind with Tenshinhan",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"vegeta",AM_RIVAL,159,21,0,AM_OPEN},{"yajirobe",AM_RIVAL,74,25,8,AM_WITH+5},{"tenshinhan",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Corte por la espalda con Yamcha","A Cut From Behind with Yamcha",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"vegeta",AM_RIVAL,-50,23,0,AM_OPEN},{"yajirobe",AM_BY,0,-10,4,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La niña de sus ojos con Vegetto","Daddy's Girl with Vegetto",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,71,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,23,1,AM_WITH},{"vegetto",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La niña de sus ojos con Pan","Daddy's Girl with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"pan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Cazar al veloz con Hit","Catching the Swift One with Hit",3,3,AM_AUTO|PF_BURN,0,{
 {"dyspo",AM_RIVAL,153,19,0,AM_OPEN},{"vegeta",AM_RIVAL,68,23,6,AM_WITH+5},{"hit",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Cazar al veloz con Goku","Catching the Swift One with Goku",3,3,AM_AUTO|PF_BURN,0,{
 {"dyspo",AM_RIVAL,-44,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"goku",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Caza en el laboratorio con Yamcha","Hunt at the Laboratory with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"gero",AM_RIVAL,65,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,24,2,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Caza en el laboratorio con el Androide 17","Hunt at the Laboratory with Android 17",3,3,AM_AUTO|PF_BURN,0,{
 {"gero",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"17",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Cuerpos equivocados con Jeice","Wrong Bodies with Jeice",3,3,AM_AUTO|PF_DRAIN,0,{
 {"ginyu",AM_RIVAL,177,20,0,AM_OPEN},{"vegeta",AM_RIVAL,92,24,7,AM_WITH+5},{"jeice",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Cuerpos equivocados con Guldo","Wrong Bodies with Guldo",3,3,AM_AUTO|PF_DRAIN,0,{
 {"ginyu",AM_RIVAL,-38,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"guldo",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Contra los Heeter con Broly","Against the Heeters with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"granolah",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"broly",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Corte limpio con Jeice","A Clean Cut with Jeice",3,3,AM_AUTO|PF_BURN,0,{
 {"guldo",AM_RIVAL,171,21,0,AM_OPEN},{"vegeta",AM_RIVAL,86,25,8,AM_WITH+5},{"jeice",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Corte limpio con Burter","A Clean Cut with Burter",3,3,AM_AUTO|PF_BURN,0,{
 {"guldo",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"burter",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Orgullo renacido con Recoome","Pride Reborn with Recoome",3,3,AM_AUTO|PF_FORCE,0,{
 {"jeice",AM_RIVAL,53,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,23,1,AM_WITH},{"recoome",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Orgullo renacido con Yamcha","Pride Reborn with Yamcha",3,3,AM_AUTO|PF_FORCE,0,{
 {"jeice",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"yamcha",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Fisión espiritual con Buu","Spirit Fission with Buu",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"moro",AM_RIVAL,165,19,0,AM_OPEN},{"vegeta",AM_RIVAL,80,23,6,AM_WITH+5},{"buu",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Fisión espiritual con Broly","Spirit Fission with Broly",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"moro",AM_RIVAL,-56,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Orgullo Majin con Dabura","Majin Pride with Dabura",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"babidi",AM_RIVAL,77,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,24,2,AM_WITH},{"dabura",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Orgullo Majin con Buu","Majin Pride with Buu",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"babidi",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"buu",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Orgullo de maestro saiyan con Goku","Saiyan Teacher's Pride with Goku",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,159,20,0,AM_OPEN},{"vegeta",AM_RIVAL,74,24,7,AM_WITH+5},{"goku",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Humillación en Namek con el Capitán Ginyu","Humiliation on Namek with Captain Ginyu",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"recoome",AM_RIVAL,-50,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"ginyu",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Humillación en Namek con Guldo","Humiliation on Namek with Guldo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"recoome",AM_RIVAL,71,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,22,0,AM_WITH},{"guldo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"¡N'cha al príncipe! con Buu","N'cha to the Prince! with Buu",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"arale",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"buu",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"¡N'cha al príncipe! con Beerus","N'cha to the Prince! with Beerus",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"arale",AM_RIVAL,153,21,0,AM_OPEN},{"vegeta",AM_RIVAL,68,25,8,AM_WITH+5},{"bills",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"La saiyan descarada con Kale","The Cheeky Saiyan with Kale",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_RIVAL,-44,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"kale",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"La saiyan descarada con Hit","The Cheeky Saiyan with Hit",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_RIVAL,65,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,23,1,AM_WITH},{"hit",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"La verdad del planeta Vegeta con Bardock","The Truth of Planet Vegeta with Bardock",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dodoria",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"bardock",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"La verdad del planeta Vegeta con Freezer","The Truth of Planet Vegeta with Freezer",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dodoria",AM_RIVAL,177,19,0,AM_OPEN},{"vegeta",AM_RIVAL,92,23,6,AM_WITH+5},{"freezer",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Impostor descubierto con el Maestro Roshi","Impostor Unmasked with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"frost",AM_RIVAL,-38,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"roshi",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Impostor descubierto con Goku","Impostor Unmasked with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"frost",AM_RIVAL,59,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,24,2,AM_WITH},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Permiso del Otro Mundo con Gogeta","Leave From the Other World with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"janemba",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"gogeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Permiso del Otro Mundo con Cooler","Leave From the Other World with Cooler",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"janemba",AM_RIVAL,171,20,0,AM_OPEN},{"vegeta",AM_RIVAL,86,24,7,AM_WITH+5},{"cooler",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Lección a una berserker con Kefla","Lesson for a Berserker with Kefla",3,3,AM_AUTO|PF_FORCE,0,{
 {"kale",AM_RIVAL,-62,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"kefla",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Lección a una berserker con Hit","Lesson for a Berserker with Hit",3,3,AM_AUTO|PF_FORCE,0,{
 {"kale",AM_RIVAL,53,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,22,0,AM_WITH},{"hit",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Blue contra Potara con Gogeta","Blue Against Potara with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"kefla",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"gogeta",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Blue contra Potara con Vegetto","Blue Against Potara with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"kefla",AM_RIVAL,165,21,0,AM_OPEN},{"vegeta",AM_RIVAL,80,25,8,AM_WITH+5},{"vegetto",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Nuevo rival con Buu","A New Rival with Buu",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"uub",AM_RIVAL,-56,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Nuevo rival con Pan","A New Rival with Pan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"uub",AM_RIVAL,77,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,23,1,AM_WITH},{"pan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Bajo el control de la M con Buu","Under the M with Buu",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"buu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Bajo el control de la M con Krilin","Under the M with Krillin",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"dabura",AM_RIVAL,159,19,0,AM_OPEN},{"vegeta",AM_RIVAL,74,23,6,AM_WITH+5},{"krilin",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Superhéroes con Mr. Satan","Super Heroes with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,-50,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"satan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Superhéroes con el Androide 18","Super Heroes with Android 18",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,71,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,24,2,AM_WITH},{"18",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Amor contra orgullo con Goku","Love Against Pride with Goku",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"ribrianne",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"goku",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La danza de la fusión con Cooler","The Fusion Dance with Cooler",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,153,20,0,AM_OPEN},{"vegeta",AM_RIVAL,68,24,7,AM_WITH+5},{"cooler",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"La danza de la fusión con Vegetto","The Fusion Dance with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,-44,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"vegetto",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Invasores saiyans con Bardock","Saiyan Invaders with Bardock",3,3,AM_AUTO|PF_BURN,0,{
 {"raditz",AM_RIVAL,65,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,22,0,AM_WITH},{"bardock",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Invasores saiyans con Yamcha","Saiyan Invaders with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"raditz",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"yamcha",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Explosión final contra la destrucción con Gamma","Final Explosion Against Destruction with Gamma",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"toppo",AM_RIVAL,177,21,0,AM_OPEN},{"vegeta",AM_RIVAL,92,25,8,AM_WITH+5},{"gamma",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Explosión final contra la destrucción con Beerus","Final Explosion Against Destruction with Beerus",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"toppo",AM_RIVAL,-38,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"bills",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Cuentas con la familia Frío con Turles","A Score With the Cold Clan with Turles",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"cooler",AM_RIVAL,59,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,23,1,AM_WITH},{"turles",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Cuentas con la familia Frío con Broly","A Score With the Cold Clan with Broly",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"cooler",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"broly",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Padres de familia con Yamcha","Family People with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"vegeta",AM_RIVAL,171,19,0,AM_OPEN},{"videl",AM_RIVAL,86,23,6,AM_WITH+5},{"yamcha",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Padres de familia con Pan","Family People with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"vegeta",AM_RIVAL,-62,24,0,AM_OPEN},{"videl",AM_BY,0,-11,5,AM_WITH},{"pan",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Supervivientes de Namek con Arale","Namek Survivors with Arale",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_RIVAL,53,24,0,AM_OPEN},{"krilin",AM_RIVAL,-53,24,2,AM_WITH},{"arale",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Supervivientes de Namek con Gamma","Namek Survivors with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"krilin",AM_BY,0,-9,0,AM_WITH},{"gamma",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Élite saiyan con Turles","Saiyan Elite with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"nappa",AM_RIVAL,165,20,0,AM_OPEN},{"vegeta",AM_RIVAL,80,24,7,AM_WITH+5},{"turles",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Élite saiyan con Bardock","Saiyan Elite with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"nappa",AM_RIVAL,-56,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"bardock",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Saiyans sin planeta con Raditz","Saiyans Without a Planet with Raditz",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"turles",AM_RIVAL,77,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,22,0,AM_WITH},{"raditz",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Saiyans sin planeta con Bardock","Saiyans Without a Planet with Bardock",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"turles",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"bardock",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Entrenamiento divino con Jiren","Divine Training with Jiren",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"vegeta",AM_RIVAL,159,21,0,AM_OPEN},{"wiss",AM_RIVAL,74,25,8,AM_WITH+5},{"jiren",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Entrenamiento divino con Buu","Divine Training with Buu",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"vegeta",AM_RIVAL,-50,23,0,AM_OPEN},{"wiss",AM_BY,0,-10,4,AM_WITH},{"buu",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tiempo contra orgullo con Vegetto","Time Against Pride with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"hit",AM_RIVAL,71,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,23,1,AM_WITH},{"vegetto",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tiempo contra orgullo con Beerus","Time Against Pride with Beerus",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"hit",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"bills",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Príncipe y soldado con Goten","Prince and Soldier with Goten",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,153,19,0,AM_OPEN},{"vegeta",AM_RIVAL,68,23,6,AM_WITH+5},{"goten",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Príncipe y soldado con Broly","Prince and Soldier with Broly",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"bardock",AM_RIVAL,-44,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"broly",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Entrenamiento de media saiyans con Zangya","Half-Saiyan Training with Zangya",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_RIVAL,65,24,0,AM_OPEN},{"trunks",AM_RIVAL,-65,24,2,AM_WITH},{"zangya",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Entrenamiento de media saiyans con el Androide 16","Half-Saiyan Training with Android 16",3,3,AM_AUTO|PF_KI,0,{
 {"gohan",AM_BY,0,9,0,AM_WITH},{"trunks",AM_BY,0,-9,0,AM_WITH},{"16",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Vieja rivalidad por Bulma con Recoome","Old Rivalry Over Bulma with Recoome",3,3,AM_AUTO|PF_BURN,0,{
 {"vegeta",AM_RIVAL,177,20,0,AM_OPEN},{"yamcha",AM_RIVAL,92,24,7,AM_WITH+5},{"recoome",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Vieja rivalidad por Bulma con Nappa","Old Rivalry Over Bulma with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"vegeta",AM_RIVAL,-38,25,0,AM_OPEN},{"yamcha",AM_BY,0,-12,6,AM_WITH},{"nappa",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Orgullo de dos escuelas con Raditz","Pride of Two Schools with Raditz",3,3,AM_AUTO|PF_FORCE,0,{
 {"tenshinhan",AM_RIVAL,59,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-59,22,0,AM_WITH},{"raditz",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Orgullo de dos escuelas con Nappa","Pride of Two Schools with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"tenshinhan",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"nappa",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El poder de los Potara con Jiren","Power of the Potara with Jiren",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"vegeta",AM_RIVAL,171,21,0,AM_OPEN},{"vegetto",AM_RIVAL,86,25,8,AM_WITH+5},{"jiren",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"El poder de los Potara con Beerus","Power of the Potara with Beerus",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"vegeta",AM_RIVAL,-62,23,0,AM_OPEN},{"vegetto",AM_BY,0,-10,4,AM_WITH},{"bills",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El orgullo no se rinde con Kefla","Pride Never Yields with Kefla",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"jiren",AM_RIVAL,53,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,23,1,AM_WITH},{"kefla",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El orgullo no se rinde con Toppo","Pride Never Yields with Toppo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"jiren",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"toppo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"La nieta de Kakarot con Gamma","Kakarot's Granddaughter with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"pan",AM_RIVAL,165,19,0,AM_OPEN},{"vegeta",AM_RIVAL,80,23,6,AM_WITH+5},{"gamma",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"La nieta de Kakarot con el Androide 17","Kakarot's Granddaughter with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"pan",AM_RIVAL,-56,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"17",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Pagarás por todo con Videl","You'll Pay for It All with Videl",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"buu",AM_RIVAL,77,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,24,2,AM_WITH},{"videl",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Pagarás por todo con Tenshinhan","You'll Pay for It All with Tenshinhan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"buu",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"tenshinhan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Tarde de parque prometida con Baby","The Promised Park Trip with Baby",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,159,20,0,AM_OPEN},{"vegeta",AM_RIVAL,74,24,7,AM_WITH+5},{"baby",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Tarde de parque prometida con Whis","The Promised Park Trip with Whis",3,3,AM_AUTO|PF_KI,0,{
 {"goten",AM_RIVAL,-50,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"wiss",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Camino de la destrucción con Gogeta","Path of Destruction with Gogeta",3,3,AM_AUTO|PF_BURN,0,{
 {"bills",AM_RIVAL,71,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,22,0,AM_WITH},{"gogeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Camino de la destrucción con Jiren","Path of Destruction with Jiren",3,3,AM_AUTO|PF_BURN,0,{
 {"bills",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"jiren",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Respeto al viejo maestro con Yajirobe","Respect for the Old Master with Yajirobe",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,153,21,0,AM_OPEN},{"vegeta",AM_RIVAL,68,25,8,AM_WITH+5},{"yajirobe",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Respeto al viejo maestro con Tenshinhan","Respect for the Old Master with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"roshi",AM_RIVAL,-44,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El orgullo y la mentira con Bra","Pride and the Lie with Bra",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"satan",AM_RIVAL,65,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-65,23,1,AM_WITH},{"bra",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El orgullo y la mentira con Arale","Pride and the Lie with Arale",3,3,AM_AUTO|PF_HEAL|PF_DRAIN,0,{
 {"satan",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"arale",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Sangre de élite con Gogeta","Elite Blood with Gogeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,177,19,0,AM_OPEN},{"vegeta",AM_RIVAL,92,23,6,AM_WITH+5},{"gogeta",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Sangre de élite con Nappa","Elite Blood with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-38,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"nappa",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Rabia infantil con Slug","A Child's Rage with Slug",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,59,24,0,AM_OPEN},{"gohan",AM_RIVAL,-59,24,2,AM_WITH},{"slug",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Rabia infantil con Arale","A Child's Rage with Arale",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"gohan",AM_BY,0,-9,0,AM_WITH},{"arale",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Masenko del maestro con Hatchiyack","Master's Masenko with Hatchiyack",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,171,20,0,AM_OPEN},{"piccolo",AM_RIVAL,86,24,7,AM_WITH+5},{"hatchiyack",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Masenko del maestro con el Androide 16","Master's Masenko with Android 16",3,3,AM_AUTO|PF_BURN,0,{
 {"gohan",AM_RIVAL,-62,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"16",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Barrera y orgullo con Toppo","Barrier and Pride with Toppo",3,3,AM_AUTO|PF_FORCE|PF_STOCK,0,{
 {"17",AM_RIVAL,53,22,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,22,0,AM_WITH},{"toppo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Barrera y orgullo con Gamma","Barrier and Pride with Gamma",3,3,AM_AUTO|PF_FORCE|PF_STOCK,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"vegeta",AM_BY,0,-10,0,AM_WITH},{"gamma",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Brazo roto, orgullo roto con Kale","Broken Arm, Broken Pride with Kale",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"18",AM_RIVAL,165,21,0,AM_OPEN},{"vegeta",AM_RIVAL,80,25,8,AM_WITH+5},{"kale",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Brazo roto, orgullo roto con Bra","Broken Arm, Broken Pride with Bra",3,3,AM_AUTO|PF_BURN|PF_LAST,0,{
 {"18",AM_RIVAL,-56,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"bra",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Tregua en Namek con el Androide 16","Truce on Namek with Android 16",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_RIVAL,77,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-77,23,1,AM_WITH},{"16",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tregua en Namek con Guldo","Truce on Namek with Guldo",3,3,AM_AUTO|PF_BURN,0,{
 {"krilin",AM_BY,0,11,0,AM_WITH},{"vegeta",AM_BY,0,-11,0,AM_WITH},{"guldo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Destello padre e hijo con el Dr. Gero","Father-Son Galick Gun with Dr. Gero",3,3,AM_AUTO|PF_FORCE,0,{
 {"trunks",AM_RIVAL,159,19,0,AM_OPEN},{"vegeta",AM_RIVAL,74,23,6,AM_WITH+5},{"gero",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Destello padre e hijo con el Androide 16","Father-Son Galick Gun with Android 16",3,3,AM_AUTO|PF_FORCE,0,{
 {"trunks",AM_RIVAL,-50,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"16",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Orgullo roto con el Capitán Ginyu","Broken Pride with Captain Ginyu",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,71,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-71,24,2,AM_WITH},{"ginyu",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Orgullo roto con Burter","Broken Pride with Burter",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"vegeta",AM_BY,0,-9,0,AM_WITH},{"burter",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Los rivales de Goku con el Androide 16","Goku's Rivals with Android 16",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_RIVAL,153,20,0,AM_OPEN},{"vegeta",AM_RIVAL,68,24,7,AM_WITH+5},{"16",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Los rivales de Goku con Bra","Goku's Rivals with Bra",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_RIVAL,-44,25,0,AM_OPEN},{"vegeta",AM_BY,0,-12,6,AM_WITH},{"bra",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Combate del Multiverso con Jiren","Multiverse Match with Jiren",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,65,22,0,AM_OPEN},{"preecho",AM_RIVAL,-65,22,0,AM_WITH},{"jiren",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El héroe por duplicado con Vegetto","The Hero Twice Over with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gokoro",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"vegetto",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Maestro, alumno y Majin con Gokhan","Master, Pupil and Majin with Gokhan",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,177,21,0,AM_OPEN},{"majuubl",AM_RIVAL,92,25,8,AM_WITH+5},{"gokhan",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Kaioken contra cinco con Krilin","Kaioken Against Five with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-38,23,0,AM_OPEN},{"rasin",AM_BY,0,-10,4,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Última ofensiva del Universo 9 con Vegeta","Universe 9's Last Charge with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,59,23,0,AM_OPEN},{"sorrel",AM_RIVAL,-59,23,1,AM_WITH},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Combate del Multiverso con Vegeta","Multiverse Match with Vegeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"syd",AM_BY,0,-11,0,AM_WITH},{"vegeta",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El dibujante con Arale","The Artist with Arale",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,171,19,0,AM_OPEN},{"toribot",AM_RIVAL,86,23,6,AM_WITH+5},{"arale",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Combate del Multiverso con Vegetto","Multiverse Match with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,-62,24,0,AM_OPEN},{"xxi",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El virus del corazón con el Dr. Gero","The Heart Virus with Dr. Gero",3,3,AM_AUTO|PF_DRAIN|PF_LIFE,0,{
 {"19",AM_RIVAL,53,24,0,AM_OPEN},{"goku",AM_RIVAL,-53,24,2,AM_WITH},{"gero",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Visita a Vampa con Broly","A Visit to Vampa with Broly",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"cheelai",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"broly",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Sudor que cansa con Slug","Tiring Sweat with Slug",3,3,AM_AUTO|PF_LIFE,0,{
 {"dorodabo",AM_RIVAL,165,20,0,AM_OPEN},{"goku",AM_RIVAL,80,24,7,AM_WITH+5},{"slug",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"El namekiano definitivo con Vegetto","The Ultimate Namekian with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,-56,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"vegetto",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Dentro de la máquina con Mucchi","Inside the Machine with Mucchi",3,3,AM_AUTO|PF_DRAIN,0,{
 {"goku",AM_RIVAL,77,22,0,AM_OPEN},{"luud",AM_RIVAL,-77,22,0,AM_WITH},{"mucchi",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Un día tranquilo con Mr. Satan","A Quiet Day with Mr. Satan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"penne",AM_BY,0,-10,0,AM_WITH},{"satan",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Discípulos renegados con Shorty","Renegade Disciples with Shorty",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,159,21,0,AM_OPEN},{"scarface",AM_RIVAL,74,25,8,AM_WITH+5},{"shorty",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Discípulos renegados con Raditz","Renegade Disciples with Raditz",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,-50,23,0,AM_OPEN},{"shorty",AM_BY,0,-10,4,AM_WITH},{"raditz",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Discípulos renegados con Nappa","Renegade Disciples with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,71,23,0,AM_OPEN},{"shorty",AM_RIVAL,-71,23,1,AM_WITH},{"nappa",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Encuentro inesperado con Tenshinhan","Unexpected Encounter with Tenshinhan",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"yurin",AM_BY,0,-11,0,AM_WITH},{"tenshinhan",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kamehameha del abuelo con Milk","Grandpa Gohan's Kamehameha with Milk",3,3,AM_AUTO|PF_HEAL,0,{
 {"abuelo gohan",AM_RIVAL,153,19,0,AM_OPEN},{"goku",AM_RIVAL,68,23,6,AM_WITH+5},{"milk",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Kaioken contra cinco con Daiz","Kaioken Against Five with Daiz",3,3,AM_AUTO|PF_FORCE,0,{
 {"amond",AM_RIVAL,-44,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"daiz",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Kaioken contra cinco con Turles","Kaioken Against Five with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"amond",AM_RIVAL,65,24,0,AM_OPEN},{"goku",AM_RIVAL,-65,24,2,AM_WITH},{"turles",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"¡Fuera del ring! con Gohan","Out of the Ring! with Gohan",3,3,AM_AUTO|PF_DRAIN,0,{
 {"botamo",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Kaioken contra cinco con Tenshinhan","Kaioken Against Five with Tenshinhan",3,3,AM_AUTO|PF_FORCE,0,{
 {"cacao",AM_RIVAL,177,20,0,AM_OPEN},{"goku",AM_RIVAL,92,24,7,AM_WITH+5},{"tenshinhan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Honor ante el rey con Cooler","Honour Before the King with Cooler",3,3,AM_AUTO|PF_FORCE,0,{
 {"cold",AM_RIVAL,-38,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"cooler",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Honor ante el rey con Trunks","Honour Before the King with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"cold",AM_RIVAL,59,22,0,AM_OPEN},{"goku",AM_RIVAL,-59,22,0,AM_WITH},{"trunks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Kaioken contra cinco con Cacao","Kaioken Against Five with Cacao",3,3,AM_AUTO|PF_FORCE,0,{
 {"daiz",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"cacao",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Kaioken contra cinco con Gohan","Kaioken Against Five with Gohan",3,3,AM_AUTO|PF_FORCE,0,{
 {"daiz",AM_RIVAL,171,21,0,AM_OPEN},{"goku",AM_RIVAL,86,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Un solo golpe con Cooler","A Single Blow with Cooler",3,3,AM_AUTO|PF_FORCE,0,{
 {"dore",AM_RIVAL,-62,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"cooler",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Chocolate y golpes con Tamagami","Chocolate and Blows with Tamagami",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"kuu",AM_BY,0,-11,0,AM_WITH},{"tamagami",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Asalto en Cereal con Granolah","Assault on Cereal with Granolah",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,165,19,0,AM_OPEN},{"macki",AM_RIVAL,80,23,6,AM_WITH+5},{"granolah",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Honor en la arena con Devilman","Honour in the Ring with Devilman",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,-56,24,0,AM_OPEN},{"nam",AM_BY,0,-11,5,AM_WITH},{"devilman",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Honor en la arena con Tenshinhan","Honour in the Ring with Tenshinhan",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,77,24,0,AM_OPEN},{"nam",AM_RIVAL,-77,24,2,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Entrenamiento de Kaio con Nappa","King Kai's Training with Nappa",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"saibaiman",AM_BY,0,-9,0,AM_WITH},{"nappa",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Entrenamiento de Kaio con Yamcha","King Kai's Training with Yamcha",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,159,20,0,AM_OPEN},{"saibaiman",AM_RIVAL,74,24,7,AM_WITH+5},{"yamcha",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Disparo por la espalda con Shisame","Shot in the Back with Shisame",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,-50,25,0,AM_OPEN},{"sorbet",AM_BY,0,-12,6,AM_WITH},{"shisame",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Disparo por la espalda con Freezer","Shot in the Back with Freezer",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,71,22,0,AM_OPEN},{"sorbet",AM_RIVAL,-71,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Por Krilin con Yajirobe","For Krillin with Yajirobe",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"tambourine",AM_BY,0,-10,0,AM_WITH},{"yajirobe",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El cuerpo más fuerte con el Maestro Roshi","The Strongest Body with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,153,21,0,AM_OPEN},{"wheelo",AM_RIVAL,68,25,8,AM_WITH+5},{"roshi",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"El hijo desconocido con Goten","The Unknown Son with Goten",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-44,23,0,AM_OPEN},{"xicor",AM_BY,0,-10,4,AM_WITH},{"goten",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El hijo desconocido con Trunks","The Unknown Son with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,65,23,0,AM_OPEN},{"xicor",AM_RIVAL,-65,23,1,AM_WITH},{"trunks",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Todo el Universo 7 a una con el Androide 17","All of Universe 7 as One with Android 17",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"anilaza",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"17",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Apuesta de cocineros con Vados","A Wager of Cooks with Vados",3,3,AM_AUTO|PF_HEAL,0,{
 {"champa",AM_RIVAL,177,19,0,AM_OPEN},{"goku",AM_RIVAL,92,23,6,AM_WITH+5},{"vados",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Apuesta de cocineros con Cabba","A Wager of Cooks with Cabba",3,3,AM_AUTO|PF_HEAL,0,{
 {"champa",AM_RIVAL,-38,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"cabba",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Lección suprema con Zeno","Supreme Lesson with Zeno",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"daishinkan",AM_RIVAL,59,24,0,AM_OPEN},{"goku",AM_RIVAL,-59,24,2,AM_WITH},{"zeno",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Lección suprema con Whis","Supreme Lesson with Whis",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"daishinkan",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"wiss",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Experimento saiyan con Mira","Saiyan Experiment with Mira",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"fuu",AM_RIVAL,171,20,0,AM_OPEN},{"goku",AM_RIVAL,86,24,7,AM_WITH+5},{"mira",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Persecución entre planetas con Macki","Chase Across Planets with Macki",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gas",AM_RIVAL,-62,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"macki",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Persecución entre planetas con Freezer","Chase Across Planets with Freezer",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"gas",AM_RIVAL,53,22,0,AM_OPEN},{"goku",AM_RIVAL,-53,22,0,AM_WITH},{"freezer",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Kamehameha contra el odio con Trunks","Kamehameha Against Hate with Trunks",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"hatchiyack",AM_BY,0,-10,0,AM_WITH},{"trunks",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Kamehameha contra el odio con Gohan","Kamehameha Against Hate with Gohan",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,165,21,0,AM_OPEN},{"hatchiyack",AM_RIVAL,80,25,8,AM_WITH+5},{"gohan",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Espada de otra galaxia con Bojack","Sword From Another Galaxy with Bojack",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-56,23,0,AM_OPEN},{"kogu",AM_BY,0,-10,4,AM_WITH},{"bojack",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"El guerrero más fuerte de la historia con Towa","Strongest Warrior in History with Towa",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,77,23,0,AM_OPEN},{"mira",AM_RIVAL,-77,23,1,AM_WITH},{"towa",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El guerrero más fuerte de la historia con Bardock","Strongest Warrior in History with Bardock",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"mira",AM_BY,0,-11,0,AM_WITH},{"bardock",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El más fuerte del universo con Beerus","The Strongest in the Universe with Beerus",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,159,19,0,AM_OPEN},{"monaka",AM_RIVAL,74,23,6,AM_WITH+5},{"bills",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Relevo en Namek con Krilin","Relief on Namek with Krillin",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,-50,24,0,AM_OPEN},{"nail",AM_BY,0,-11,5,AM_WITH},{"krilin",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Campeones del Otro Mundo con Krilin","Other World Champions with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,71,24,0,AM_OPEN},{"paikuhan",AM_RIVAL,-71,24,2,AM_WITH},{"krilin",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Tres habilidades robadas con el Androide 17","Three Stolen Skills with Android 17",3,3,AM_AUTO|PF_LIFE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,153,20,0,AM_OPEN},{"seven",AM_RIVAL,68,24,7,AM_WITH+5},{"17",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Calentamiento con el Maestro Roshi","Warm-Up with Master Roshi",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,-44,25,0,AM_OPEN},{"shisame",AM_BY,0,-12,6,AM_WITH},{"roshi",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Venganza en la Torre de Karin con Yamcha","Revenge at Korin Tower with Yamcha",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,65,22,0,AM_OPEN},{"tao",AM_RIVAL,-65,22,0,AM_WITH},{"yamcha",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Venganza en la Torre de Karin con el Maestro Roshi","Revenge at Korin Tower with Master Roshi",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"tao",AM_BY,0,-10,0,AM_WITH},{"roshi",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Melodía del héroe con Trunks","The Hero's Melody with Trunks",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"goku",AM_RIVAL,177,21,0,AM_OPEN},{"tapion",AM_RIVAL,92,25,8,AM_WITH+5},{"trunks",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Melodía del héroe con Gohan","The Hero's Melody with Gohan",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"goku",AM_RIVAL,-38,23,0,AM_OPEN},{"tapion",AM_BY,0,-10,4,AM_WITH},{"gohan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Lección de Vados con Cabba","Vados' Lesson with Cabba",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,59,23,0,AM_OPEN},{"vados",AM_RIVAL,-59,23,1,AM_WITH},{"cabba",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Finalistas de otra época con Nappa","Finalists of Another Time with Nappa",3,3,AM_AUTO|PF_KI,0,{
 {"chaoz",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"nappa",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Finalistas de otra época con Tenshinhan","Finalists of Another Time with Tenshinhan",3,3,AM_AUTO|PF_KI,0,{
 {"chaoz",AM_RIVAL,171,19,0,AM_OPEN},{"goku",AM_RIVAL,86,23,6,AM_WITH+5},{"tenshinhan",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Instinto saiyan primitivo con Vegetto","Primal Saiyan Instinct with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,-62,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Instinto saiyan primitivo con Broly","Primal Saiyan Instinct with Broly",3,3,AM_AUTO|PF_FORCE,0,{
 {"cumber",AM_RIVAL,53,24,0,AM_OPEN},{"goku",AM_RIVAL,-53,24,2,AM_WITH},{"broly",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El recuerdo de una madre con Raditz","A Mother's Memory with Raditz",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"gine",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"raditz",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Fusión sobre fusión con Zamas","Fusion Over Fusion with Zamas",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogetto",AM_RIVAL,-56,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"zamas",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Fusión sobre fusión con Gogeta","Fusion Over Fusion with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogetto",AM_RIVAL,77,22,0,AM_OPEN},{"goku",AM_RIVAL,-77,22,0,AM_WITH},{"gogeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"La caída del Rey Demonio con Dabura","Fall of the Demon King with Dabura",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"gomah",AM_BY,0,-10,0,AM_WITH},{"dabura",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"La ayuda de los dioses con Babidi","Help of the Gods with Babidi",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,159,21,0,AM_OPEN},{"kaiosama",AM_RIVAL,74,25,8,AM_WITH+5},{"babidi",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"La ayuda de los dioses con Trunks","Help of the Gods with Trunks",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,-50,23,0,AM_OPEN},{"kaiosama",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Nacidos del rencor con Slug","Born of a Grudge with Slug",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,71,23,0,AM_OPEN},{"lychee",AM_RIVAL,-71,23,1,AM_WITH},{"slug",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Nacidos del rencor con Cooler","Born of a Grudge with Cooler",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"lychee",AM_BY,0,-11,0,AM_WITH},{"cooler",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El sacrificio del ángel con Saganbo","The Angel's Sacrifice with Saganbo",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,153,19,0,AM_OPEN},{"merus",AM_RIVAL,68,23,6,AM_WITH+5},{"saganbo",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Cuchilla de Salza con Jeice","Salza Blade with Jeice",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,-44,24,0,AM_OPEN},{"salza",AM_BY,0,-11,5,AM_WITH},{"jeice",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Cuchilla de Salza con Piccolo","Salza Blade with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,65,24,0,AM_OPEN},{"salza",AM_RIVAL,-65,24,2,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Limpieza del torneo con Videl","Cleaning Up the Tournament with Videl",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"spopovich",AM_BY,0,-9,0,AM_WITH},{"videl",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Limpieza del torneo con Mr. Satan","Cleaning Up the Tournament with Mr. Satan",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,177,20,0,AM_OPEN},{"spopovich",AM_RIVAL,92,24,7,AM_WITH+5},{"satan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"El príncipe amable con Beerus","The Gentle Prince with Beerus",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,-38,25,0,AM_OPEN},{"tarble",AM_BY,0,-12,6,AM_WITH},{"bills",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"El príncipe amable con Goten","The Gentle Prince with Goten",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,59,22,0,AM_OPEN},{"tarble",AM_RIVAL,-59,22,0,AM_WITH},{"goten",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Objetivo: Goku con el Androide 17","Target: Goku with Android 17",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"16",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"17",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Objetivo: Goku con el Androide 18","Target: Goku with Android 18",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"16",AM_RIVAL,171,21,0,AM_OPEN},{"goku",AM_RIVAL,86,25,8,AM_WITH+5},{"18",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Genkidama saiyan con Uub","Saiyan Spirit Bomb with Uub",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"baby",AM_RIVAL,-62,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"uub",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Genkidama saiyan con Pan","Saiyan Spirit Bomb with Pan",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"baby",AM_RIVAL,53,23,0,AM_OPEN},{"goku",AM_RIVAL,-53,23,1,AM_WITH},{"pan",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"El más rápido del universo con el Capitán Ginyu","The Fastest in the Universe with Captain Ginyu",3,3,AM_AUTO|PF_BURN,0,{
 {"burter",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"ginyu",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"El más rápido del universo con Jeice","The Fastest in the Universe with Jeice",3,3,AM_AUTO|PF_BURN,0,{
 {"burter",AM_RIVAL,165,19,0,AM_OPEN},{"goku",AM_RIVAL,80,23,6,AM_WITH+5},{"jeice",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Fusión de padre e hijo con Vegetto","Father-Son Fusion with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gokhan",AM_RIVAL,-56,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"El Núcleo contra el cielo con Zamas","The Core Against Heaven with Zamas",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,77,24,0,AM_OPEN},{"hearts",AM_RIVAL,-77,24,2,AM_WITH},{"zamas",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El Núcleo contra el cielo con Gogeta","The Core Against Heaven with Gogeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"hearts",AM_BY,0,-9,0,AM_WITH},{"gogeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Puño del Dragón con Tapion","Dragon Fist with Tapion",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,159,20,0,AM_OPEN},{"hildegarn",AM_RIVAL,74,24,7,AM_WITH+5},{"tapion",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Puño del Dragón con Janemba","Dragon Fist with Janemba",3,3,AM_AUTO|PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,-50,25,0,AM_OPEN},{"hildegarn",AM_BY,0,-12,6,AM_WITH},{"janemba",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Patrulleros de paso con Mr. Satan","Passing Patrolmen with Mr. Satan",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,71,22,0,AM_OPEN},{"jaco",AM_RIVAL,-71,22,0,AM_WITH},{"satan",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Matrimonio Son con Videl","The Son Couple with Videl",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"milk",AM_BY,0,-10,0,AM_WITH},{"videl",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Matrimonio Son con Pan","The Son Couple with Pan",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,153,21,0,AM_OPEN},{"milk",AM_RIVAL,68,25,8,AM_WITH+5},{"pan",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Compañeros de Karin con Tenshinhan","Korin's Guests with Tenshinhan",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,-44,23,0,AM_OPEN},{"yajirobe",AM_BY,0,-10,4,AM_WITH},{"tenshinhan",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Compañeros de Karin con Yamcha","Korin's Guests with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,65,23,0,AM_OPEN},{"yajirobe",AM_RIVAL,-65,23,1,AM_WITH},{"yamcha",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Kamehameha entre mundos con Cooler","Kamehameha Between Worlds with Cooler",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bojack",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"cooler",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kamehameha entre mundos con Trunks","Kamehameha Between Worlds with Trunks",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"bojack",AM_RIVAL,177,19,0,AM_OPEN},{"goku",AM_RIVAL,92,23,6,AM_WITH+5},{"trunks",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Viejo amigo de la familia con Vegetto","An Old Family Friend with Vegetto",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,-38,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"vegetto",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Viejo amigo de la familia con Pan","An Old Family Friend with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"bra",AM_RIVAL,59,24,0,AM_OPEN},{"goku",AM_RIVAL,-59,24,2,AM_WITH},{"pan",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Velocidad del Orgullo con Toppo","Speed of Pride with Toppo",3,3,AM_AUTO|PF_KI,0,{
 {"dyspo",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"toppo",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Velocidad del Orgullo con Hit","Speed of Pride with Hit",3,3,AM_AUTO|PF_KI,0,{
 {"dyspo",AM_RIVAL,171,20,0,AM_OPEN},{"goku",AM_RIVAL,86,24,7,AM_WITH+5},{"hit",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Años espiando con Yamcha","Years of Spying with Yamcha",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"gero",AM_RIVAL,-62,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"yamcha",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Años espiando con el Androide 17","Years of Spying with Android 17",3,3,AM_AUTO|PF_BURN|PF_KI,0,{
 {"gero",AM_RIVAL,53,22,0,AM_OPEN},{"goku",AM_RIVAL,-53,22,0,AM_WITH},{"17",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"¡Cambio de cuerpo! con Recoome","Body Change! with Recoome",3,3,AM_AUTO|PF_DRAIN|PF_KI,0,{
 {"ginyu",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"recoome",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"¡Cambio de cuerpo! con Freezer","Body Change! with Freezer",3,3,AM_AUTO|PF_DRAIN|PF_KI,0,{
 {"ginyu",AM_RIVAL,165,21,0,AM_OPEN},{"goku",AM_RIVAL,80,25,8,AM_WITH+5},{"freezer",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Contra los Heeter con Piccolo","Against the Heeters with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-56,23,0,AM_OPEN},{"granolah",AM_BY,0,-10,4,AM_WITH},{"piccolo",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Contra los Heeter con Freezer","Against the Heeters with Freezer",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,77,23,0,AM_OPEN},{"granolah",AM_RIVAL,-77,23,1,AM_WITH},{"freezer",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Tiempo detenido con Jeice","Stopped Time with Jeice",3,3,AM_AUTO|PF_DRAIN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"guldo",AM_BY,0,-11,0,AM_WITH},{"jeice",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Tiempo detenido con Burter","Stopped Time with Burter",3,3,AM_AUTO|PF_DRAIN,0,{
 {"goku",AM_RIVAL,159,19,0,AM_OPEN},{"guldo",AM_RIVAL,74,23,6,AM_WITH+5},{"burter",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Demasiado rápido con Recoome","Too Fast with Recoome",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,-50,24,0,AM_OPEN},{"jeice",AM_BY,0,-11,5,AM_WITH},{"recoome",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Demasiado rápido con Yamcha","Too Fast with Yamcha",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,71,24,0,AM_OPEN},{"jeice",AM_RIVAL,-71,24,2,AM_WITH},{"yamcha",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Energía devorada con Broly","Devoured Energy with Broly",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"moro",AM_BY,0,-9,0,AM_WITH},{"broly",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Energía devorada con Freezer","Devoured Energy with Freezer",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"goku",AM_RIVAL,153,20,0,AM_OPEN},{"moro",AM_RIVAL,68,24,7,AM_WITH+5},{"freezer",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Mente limpia con Dabura","A Clean Mind with Dabura",3,3,AM_AUTO|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,-44,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"dabura",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Mente limpia con Trunks","A Clean Mind with Trunks",3,3,AM_AUTO|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,65,22,0,AM_OPEN},{"goku",AM_RIVAL,-65,22,0,AM_WITH},{"trunks",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Lección del Universo 7 con Kale","Lesson of Universe 7 with Kale",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"kale",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Lección del Universo 7 con Frost","Lesson of Universe 7 with Frost",3,3,AM_AUTO|PF_KI,0,{
 {"cabba",AM_RIVAL,177,21,0,AM_OPEN},{"goku",AM_RIVAL,92,25,8,AM_WITH+5},{"frost",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Un solo codazo con Burter","One Elbow with Burter",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-38,23,0,AM_OPEN},{"recoome",AM_BY,0,-10,4,AM_WITH},{"burter",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Un solo codazo con Guldo","One Elbow with Guldo",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,59,23,0,AM_OPEN},{"recoome",AM_RIVAL,-59,23,1,AM_WITH},{"guldo",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Intrusos en la historia con Janemba","Intruders in History with Janemba",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"towa",AM_BY,0,-11,0,AM_WITH},{"janemba",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Intrusos en la historia con Turles","Intruders in History with Turles",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,171,19,0,AM_OPEN},{"towa",AM_RIVAL,86,23,6,AM_WITH+5},{"turles",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Encuentro en Villa Pingüino con Jaco","Penguin Village Meeting with Jaco",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,-62,24,0,AM_OPEN},{"goku",AM_BY,0,-11,5,AM_WITH},{"jaco",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Encuentro en Villa Pingüino con Beerus","Penguin Village Meeting with Beerus",3,3,AM_AUTO|PF_FORCE,0,{
 {"arale",AM_RIVAL,53,24,0,AM_OPEN},{"goku",AM_RIVAL,-53,24,2,AM_WITH},{"bills",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Lección de Super Saiyan con Vegeta","Super Saiyan Lesson with Vegeta",3,3,AM_AUTO|PF_KI,0,{
 {"caulifla",AM_RIVAL,165,20,0,AM_OPEN},{"goku",AM_RIVAL,80,24,7,AM_WITH+5},{"vegeta",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Juego sucio con Hit","Dirty Play with Hit",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,-56,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"hit",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Juego sucio con el Maestro Roshi","Dirty Play with Master Roshi",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,77,22,0,AM_OPEN},{"goku",AM_RIVAL,-77,22,0,AM_WITH},{"roshi",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"El falso Super Saiyan con Turles","The False Super Saiyan with Turles",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"slug",AM_BY,0,-10,0,AM_WITH},{"turles",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"El falso Super Saiyan con Piccolo","The False Super Saiyan with Piccolo",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,159,21,0,AM_OPEN},{"slug",AM_RIVAL,74,25,8,AM_WITH+5},{"piccolo",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Juego dimensional con Dabura","Dimensional Game with Dabura",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,-50,23,0,AM_OPEN},{"janemba",AM_BY,0,-10,4,AM_WITH},{"dabura",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Juego dimensional con Gogeta","Dimensional Game with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,71,23,0,AM_OPEN},{"janemba",AM_RIVAL,-71,23,1,AM_WITH},{"gogeta",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Celos de saiyan con Kefla","Saiyan Jealousy with Kefla",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"kale",AM_BY,0,-11,0,AM_WITH},{"kefla",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Celos de saiyan con Hit","Saiyan Jealousy with Hit",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,153,19,0,AM_OPEN},{"kale",AM_RIVAL,68,23,6,AM_WITH+5},{"hit",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Choque de universos con Gogeta","Clash of Universes with Gogeta",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-44,24,0,AM_OPEN},{"kefla",AM_BY,0,-11,5,AM_WITH},{"gogeta",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Choque de universos con Vegetto","Clash of Universes with Vegetto",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,65,24,0,AM_OPEN},{"kefla",AM_RIVAL,-65,24,2,AM_WITH},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El preso compadecido con Gohan","A Prisoner Pitied with Gohan",3,3,AM_AUTO|PF_HEAL|PF_LAST,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"saganbo",AM_BY,0,-9,0,AM_WITH},{"gohan",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Maestro y heredero con Pan","Master and Heir with Pan",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,177,20,0,AM_OPEN},{"uub",AM_RIVAL,92,24,7,AM_WITH+5},{"pan",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Maestro y heredero con Goten","Master and Heir with Goten",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,-38,25,0,AM_OPEN},{"uub",AM_BY,0,-12,6,AM_WITH},{"goten",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Justicia divina con Gogeta","Divine Justice with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,59,22,0,AM_OPEN},{"zamas",AM_RIVAL,-59,22,0,AM_WITH},{"gogeta",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Justicia divina con Vegetto","Divine Justice with Vegetto",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"zamas",AM_BY,0,-10,0,AM_WITH},{"vegetto",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Reyes de dos mundos con Krilin","Kings of Two Worlds with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"dabura",AM_RIVAL,171,21,0,AM_OPEN},{"goku",AM_RIVAL,86,25,8,AM_WITH+5},{"krilin",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Reyes de dos mundos con Trunks","Kings of Two Worlds with Trunks",3,3,AM_AUTO|PF_FORCE,0,{
 {"dabura",AM_RIVAL,-62,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"trunks",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Superhéroes con Krilin","Super Heroes with Krillin",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_RIVAL,53,23,0,AM_OPEN},{"goku",AM_RIVAL,-53,23,1,AM_WITH},{"krilin",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Superhéroes con Piccolo","Super Heroes with Piccolo",3,3,AM_AUTO|PF_FORCE,0,{
 {"gamma",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"piccolo",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Orgullo contra Célula con Hatchiyack","Pride Against Cell with Hatchiyack",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,165,19,0,AM_OPEN},{"vegeta",AM_RIVAL,80,23,6,AM_WITH+5},{"hatchiyack",AM_RIVAL,-80,23,6,AM_SHOT},NO,NO}},
{"Orgullo contra Célula con Baby","Pride Against Cell with Baby",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,-56,24,0,AM_OPEN},{"vegeta",AM_BY,0,-11,5,AM_WITH},{"baby",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Lluvia de corazones con el Androide 17","Rain of Hearts with Android 17",3,3,AM_AUTO|PF_HEAL|PF_BURN,0,{
 {"goku",AM_RIVAL,77,24,0,AM_OPEN},{"ribrianne",AM_RIVAL,-77,24,2,AM_WITH},{"17",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La danza de la fusión con Jiren","The Fusion Dance with Jiren",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogeta",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"jiren",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La danza de la fusión con Beerus","The Fusion Dance with Beerus",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,159,20,0,AM_OPEN},{"goku",AM_RIVAL,74,24,7,AM_WITH+5},{"bills",AM_RIVAL,-74,24,7,AM_SHOT},NO,NO}},
{"Hermanos de sangre con Turles","Blood Brothers with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-50,25,0,AM_OPEN},{"raditz",AM_BY,0,-12,6,AM_WITH},{"turles",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Hermanos de sangre con Nappa","Blood Brothers with Nappa",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,71,22,0,AM_OPEN},{"raditz",AM_RIVAL,-71,22,0,AM_WITH},{"nappa",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Prueba de Zeno con Gamma","Zeno's Exhibition with Gamma",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"toppo",AM_BY,0,-10,0,AM_WITH},{"gamma",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Prueba de Zeno con Jiren","Zeno's Exhibition with Jiren",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,153,21,0,AM_OPEN},{"toppo",AM_RIVAL,68,25,8,AM_WITH+5},{"jiren",AM_RIVAL,-68,25,8,AM_SHOT},NO,NO}},
{"Supernova devuelta con Janemba","Supernova Returned with Janemba",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,-44,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"janemba",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Supernova devuelta con Turles","Supernova Returned with Turles",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,65,23,0,AM_OPEN},{"goku",AM_RIVAL,-65,23,1,AM_WITH},{"turles",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Suegro despistado con Yamcha","The Absent-Minded In-Law with Yamcha",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"videl",AM_BY,0,-11,0,AM_WITH},{"yamcha",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Suegro despistado con Pan","The Absent-Minded In-Law with Pan",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,177,19,0,AM_OPEN},{"videl",AM_RIVAL,92,23,6,AM_WITH+5},{"pan",AM_RIVAL,-92,23,6,AM_SHOT},NO,NO}},
{"Más de ocho mil con Turles","Over Eight Thousand with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-38,24,0,AM_OPEN},{"nappa",AM_BY,0,-11,5,AM_WITH},{"turles",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Más de ocho mil con Bardock","Over Eight Thousand with Bardock",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,59,24,0,AM_OPEN},{"nappa",AM_RIVAL,-59,24,2,AM_WITH},{"bardock",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"La misma cara con Cacao","The Same Face with Cacao",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"turles",AM_BY,0,-9,0,AM_WITH},{"cacao",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"La misma cara con Daiz","The Same Face with Daiz",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,171,20,0,AM_OPEN},{"turles",AM_RIVAL,86,24,7,AM_WITH+5},{"daiz",AM_RIVAL,-86,24,7,AM_SHOT},NO,NO}},
{"Entrenamiento divino con Goten","Divine Training with Goten",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,53,22,0,AM_OPEN},{"wiss",AM_RIVAL,-53,22,0,AM_WITH},{"goten",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Asesino y guerrero con Vados","Assassin and Warrior with Vados",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"hit",AM_BY,0,-10,0,AM_WITH},{"vados",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Asesino y guerrero con Cabba","Assassin and Warrior with Cabba",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,165,21,0,AM_OPEN},{"hit",AM_RIVAL,80,25,8,AM_WITH+5},{"cabba",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Lazo de sangre saiyan con Turles","Saiyan Bloodline with Turles",3,3,AM_AUTO|PF_FORCE,0,{
 {"bardock",AM_RIVAL,-56,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"turles",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Viejos rivales del desierto con Recoome","Old Desert Rivals with Recoome",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"yamcha",AM_BY,0,-11,0,AM_WITH},{"recoome",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Viejos rivales del desierto con Raditz","Old Desert Rivals with Raditz",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,159,19,0,AM_OPEN},{"yamcha",AM_RIVAL,74,23,6,AM_WITH+5},{"raditz",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Finalistas del Torneo con Raditz","Tournament Finalists with Raditz",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,-50,24,0,AM_OPEN},{"tenshinhan",AM_BY,0,-11,5,AM_WITH},{"raditz",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Finalistas del Torneo con Nappa","Tournament Finalists with Nappa",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,71,24,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-71,24,2,AM_WITH},{"nappa",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El poder de los Potara con Gogeta","Power of the Potara with Gogeta",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"vegetto",AM_BY,0,-9,0,AM_WITH},{"gogeta",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El poder de los Potara con Hit","Power of the Potara with Hit",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,153,20,0,AM_OPEN},{"vegetto",AM_RIVAL,68,24,7,AM_WITH+5},{"hit",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Rivales del Torneo con Daishinkan","Tournament Rivals with Daishinkan",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-44,25,0,AM_OPEN},{"jiren",AM_BY,0,-12,6,AM_WITH},{"daishinkan",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Rivales del Torneo con Dyspo","Tournament Rivals with Dyspo",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,65,22,0,AM_OPEN},{"jiren",AM_RIVAL,-65,22,0,AM_WITH},{"dyspo",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Kamehameha de abuelo y nieta con Gamma","Grandpa's Kamehameha with Gamma",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_BY,0,10,0,AM_WITH},{"pan",AM_BY,0,-10,0,AM_WITH},{"gamma",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Kamehameha de abuelo y nieta con el Androide 17","Grandpa's Kamehameha with Android 17",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,177,21,0,AM_OPEN},{"pan",AM_RIVAL,92,25,8,AM_WITH+5},{"17",AM_RIVAL,-92,25,8,AM_SHOT},NO,NO}},
{"Kamehameha en familia con Baby","Family Kamehameha with Baby",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,-38,23,0,AM_OPEN},{"goten",AM_BY,0,-10,4,AM_WITH},{"baby",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Kamehameha en familia con Bra","Family Kamehameha with Bra",3,3,AM_AUTO|PF_HEAL,0,{
 {"goku",AM_RIVAL,59,23,0,AM_OPEN},{"goten",AM_RIVAL,-59,23,1,AM_WITH},{"bra",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Batalla de dioses con Zamas","Battle of Gods with Zamas",3,3,AM_AUTO|PF_KI|PF_FORCE,0,{
 {"bills",AM_BY,0,11,0,AM_WITH},{"goku",AM_BY,0,-11,0,AM_WITH},{"zamas",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Batalla de dioses con Toppo","Battle of Gods with Toppo",3,3,AM_AUTO|PF_KI|PF_FORCE,0,{
 {"bills",AM_RIVAL,171,19,0,AM_OPEN},{"goku",AM_RIVAL,86,23,6,AM_WITH+5},{"toppo",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Kamehameha del maestro con Milk","Master's Kamehameha with Milk",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,-62,24,0,AM_OPEN},{"roshi",AM_BY,0,-11,5,AM_WITH},{"milk",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Kamehameha del maestro con Yajirobe","Master's Kamehameha with Yajirobe",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,53,24,0,AM_OPEN},{"roshi",AM_RIVAL,-53,24,2,AM_WITH},{"yajirobe",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"El verdadero campeón con Milk","The True Champion with Milk",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,0,9,0,AM_WITH},{"satan",AM_BY,0,-9,0,AM_WITH},{"milk",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"El verdadero campeón con Whis","The True Champion with Whis",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,165,20,0,AM_OPEN},{"satan",AM_RIVAL,80,24,7,AM_WITH+5},{"wiss",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
{"Saiyans sin límite con Doola","Limitless Saiyans with Doola",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,-56,25,0,AM_OPEN},{"goku",AM_BY,0,-12,6,AM_WITH},{"doola",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Saiyans sin límite con Towa","Limitless Saiyans with Towa",3,3,AM_AUTO|PF_FORCE,0,{
 {"broly",AM_RIVAL,77,22,0,AM_OPEN},{"goku",AM_RIVAL,-77,22,0,AM_WITH},{"towa",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Últimos del Universo 7 con Kale","Last of Universe 7 with Kale",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"kale",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Últimos del Universo 7 con Kefla","Last of Universe 7 with Kefla",3,3,AM_AUTO|PF_KI,0,{
 {"17",AM_RIVAL,159,21,0,AM_OPEN},{"goku",AM_RIVAL,74,25,8,AM_WITH+5},{"kefla",AM_RIVAL,-74,25,8,AM_SHOT},NO,NO}},
{"Revancha pendiente con Bra","A Rematch Owed with Bra",3,3,AM_AUTO|PF_FORCE,0,{
 {"18",AM_RIVAL,-50,23,0,AM_OPEN},{"goku",AM_BY,0,-10,4,AM_WITH},{"bra",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Revancha pendiente con Arale","A Rematch Owed with Arale",3,3,AM_AUTO|PF_FORCE,0,{
 {"18",AM_RIVAL,71,23,0,AM_OPEN},{"goku",AM_RIVAL,-71,23,1,AM_WITH},{"arale",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Kamehameha de la escuela Tortuga con Nam","Turtle School Kamehameha with Nam",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_BY,0,11,0,AM_WITH},{"krilin",AM_BY,0,-11,0,AM_WITH},{"nam",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Kamehameha de la escuela Tortuga con Devilman","Turtle School Kamehameha with Devilman",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,153,19,0,AM_OPEN},{"krilin",AM_RIVAL,68,23,6,AM_WITH+5},{"devilman",AM_RIVAL,-68,23,6,AM_SHOT},NO,NO}},
{"Viajero del tiempo con Sigma","Time Traveller with Sigma",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,-44,24,0,AM_OPEN},{"trunks",AM_BY,0,-11,5,AM_WITH},{"sigma",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Viajero del tiempo con Cumber","Time Traveller with Cumber",3,3,AM_AUTO|PF_KI,0,{
 {"goku",AM_RIVAL,65,24,0,AM_OPEN},{"trunks",AM_RIVAL,-65,24,2,AM_WITH},{"cumber",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Alianza del Torneo del Poder con el Dr. Lychee","Tournament of Power Alliance with Dr. Lychee",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_BY,0,9,0,AM_WITH},{"goku",AM_BY,0,-9,0,AM_WITH},{"lychee",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Alianza del Torneo del Poder con Bojack","Tournament of Power Alliance with Bojack",3,3,AM_AUTO|PF_FORCE,0,{
 {"freezer",AM_RIVAL,177,20,0,AM_OPEN},{"goku",AM_RIVAL,92,24,7,AM_WITH+5},{"bojack",AM_RIVAL,-92,24,7,AM_SHOT},NO,NO}},
{"Rivales de siempre con el Androide 16","Lifelong Rivals with Android 16",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,-38,25,0,AM_OPEN},{"piccolo",AM_BY,0,-12,6,AM_WITH},{"16",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Rivales de siempre con Bra","Lifelong Rivals with Bra",3,3,AM_AUTO|PF_BURN,0,{
 {"goku",AM_RIVAL,59,22,0,AM_OPEN},{"piccolo",AM_RIVAL,-59,22,0,AM_WITH},{"bra",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Kamehameha padre e hijo con Xxi","Father-Son Kamehameha with Xxi",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_BY,0,10,0,AM_WITH},{"goku",AM_BY,0,-10,0,AM_WITH},{"xxi",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Kamehameha padre e hijo con Kaiosama","Father-Son Kamehameha with Kaiosama",3,3,AM_AUTO|PF_FORCE,0,{
 {"gohan",AM_RIVAL,171,21,0,AM_OPEN},{"goku",AM_RIVAL,86,25,8,AM_WITH+5},{"kaiosama",AM_RIVAL,-86,25,8,AM_SHOT},NO,NO}},
{"Destello Final Kamehameha con Redict","Final Kamehameha with Redict",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,-62,23,0,AM_OPEN},{"vegeta",AM_BY,0,-10,4,AM_WITH},{"redict",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Destello Final Kamehameha con Pepino","Final Kamehameha with Pepino",3,3,AM_AUTO|PF_FORCE,0,{
 {"goku",AM_RIVAL,53,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-53,23,1,AM_WITH},{"pepino",AM_BY,2,9,0,AM_SHOT},NO,NO}},
/* (the widest) */
{"Camino del Saiyajin","Way of the Saiyan",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"*saiyans",AM_RIVAL,53,22,0,AM_OPEN},{"*saiyans",AM_RIVAL,-53,22,0,AM_WITH},{"*saiyans",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Maldad por Triplicado","Evil in Triplicate",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"*malvados",AM_BY,0,10,0,AM_WITH},{"*malvados",AM_BY,0,-10,0,AM_WITH},{"*malvados",AM_BY,-3,8,9,AM_SHOT},NO,NO}},
{"Defensores de la Tierra","Defenders of Earth",3,3,AM_AUTO|PF_LAST|PF_HEAL,0,{
 {"*guerrerosz",AM_RIVAL,165,21,0,AM_OPEN},{"*guerrerosz",AM_RIVAL,80,25,8,AM_WITH+5},{"*guerrerosz",AM_RIVAL,-80,25,8,AM_SHOT},NO,NO}},
{"Trío de Guerreras","Trio of Warriors",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"*guerreras",AM_RIVAL,-56,23,0,AM_OPEN},{"*guerreras",AM_BY,0,-10,4,AM_WITH},{"*guerreras",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Triángulo Namekiano","Namekian Triangle",3,3,AM_AUTO|PF_HEAL|PF_FORCE,0,{
 {"*namekianos",AM_RIVAL,77,23,0,AM_OPEN},{"*namekianos",AM_RIVAL,-77,23,1,AM_WITH},{"*namekianos",AM_BY,2,9,0,AM_SHOT},NO,NO}},
{"Protocolo Androide","Android Protocol",3,3,AM_AUTO|PF_STOCK|PF_BURN,0,{
 {"*artificiales",AM_RIVAL,159,19,0,AM_OPEN},{"*artificiales",AM_RIVAL,74,23,6,AM_WITH+5},{"*artificiales",AM_RIVAL,-74,23,6,AM_SHOT},NO,NO}},
{"Tres Estrellas Oscuras","Three Dark Stars",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"*dragones",AM_RIVAL,-50,24,0,AM_OPEN},{"*dragones",AM_BY,0,-11,5,AM_WITH},{"*dragones",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Triple Fusión","Triple Fusion",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"*fusiones",AM_RIVAL,71,24,0,AM_OPEN},{"*fusiones",AM_RIVAL,-71,24,2,AM_WITH},{"*fusiones",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Tres Cetros","Three Staffs",3,3,AM_AUTO|PF_KI|PF_HEAL,0,{
 {"*angeles",AM_BY,0,9,0,AM_WITH},{"*angeles",AM_BY,0,-9,0,AM_WITH},{"*angeles",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Triple Hakai","Triple Hakai",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"*destructores",AM_RIVAL,153,20,0,AM_OPEN},{"*destructores",AM_RIVAL,68,24,7,AM_WITH+5},{"*destructores",AM_RIVAL,-68,24,7,AM_SHOT},NO,NO}},
{"Plegaria de los Kaios","Prayer of the Kais",3,3,AM_AUTO|PF_HEAL|PF_KI,0,{
 {"*kaios",AM_RIVAL,-44,25,0,AM_OPEN},{"*kaios",AM_BY,0,-12,6,AM_WITH},{"*kaios",AM_BY,2,12,0,AM_SHOT+10},NO,NO}},
{"Círculo del Reino Demoníaco","Demon Realm Circle",3,3,AM_AUTO|PF_BURN|PF_DRAIN,0,{
 {"*reinodemonio",AM_RIVAL,65,22,0,AM_OPEN},{"*reinodemonio",AM_RIVAL,-65,22,0,AM_WITH},{"*reinodemonio",AM_BY,2,8,0,AM_SHOT},NO,NO}},
{"Alumnos de la Grulla","Students of the Crane",3,3,AM_AUTO|PF_DRAIN|PF_LAST,0,{
 {"*grulla",AM_RIVAL,-38,23,0,AM_OPEN},{"*grulla",AM_BY,0,-10,4,AM_WITH},{"*grulla",AM_BY,2,10,0,AM_SHOT+10},NO,NO}},
{"Revolución por Tres","Threefold Revolution",3,3,AM_AUTO|PF_FORCE|PF_LAST,0,{
 {"*kakumei",AM_BY,0,11,0,AM_WITH},{"*kakumei",AM_BY,0,-11,0,AM_WITH},{"*kakumei",AM_BY,-3,9,10,AM_SHOT},NO,NO}},
{"Esperanza Compartida","Shared Hope",3,3,AM_AUTO|PF_LAST|PF_HEAL,0,{
 {"*hope",AM_RIVAL,171,19,0,AM_OPEN},{"*hope",AM_RIVAL,86,23,6,AM_WITH+5},{"*hope",AM_RIVAL,-86,23,6,AM_SHOT},NO,NO}},
{"Destinos Cruzados","Crossed Destinies",3,3,AM_AUTO|PF_KI|PF_FORCE,0,{
 {"*what",AM_RIVAL,-62,24,0,AM_OPEN},{"*what",AM_BY,0,-11,5,AM_WITH},{"*what",AM_BY,2,11,0,AM_SHOT+10},NO,NO}},
{"Tres Universos Lejanos","Three Distant Universes",3,3,AM_AUTO|PF_FORCE|PF_BURN,0,{
 {"*multiverso",AM_RIVAL,53,24,0,AM_OPEN},{"*multiverso",AM_RIVAL,-53,24,2,AM_WITH},{"*multiverso",AM_BY,2,10,0,AM_SHOT},NO,NO}},
{"Hambre Majin","Majin Hunger",3,3,AM_AUTO|PF_LIFE|PF_BURN,0,{
 {"*majins",AM_BY,0,9,0,AM_WITH},{"*majins",AM_BY,0,-9,0,AM_WITH},{"*majins",AM_BY,-3,7,8,AM_SHOT},NO,NO}},
{"Contendientes del Torneo","Tournament Contenders",3,3,AM_AUTO|PF_FORCE|PF_KI,0,{
 {"*torneo",AM_RIVAL,165,20,0,AM_OPEN},{"*torneo",AM_RIVAL,80,24,7,AM_WITH+5},{"*torneo",AM_RIVAL,-80,24,7,AM_SHOT},NO,NO}},
/* -- pairs: first the ones of a form or a saga (round 201) -- */
{"Resplandor Blue","Blue Radiance",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku blue",AM_BY,0,6,0,AM_WITH},{"vegeta blue",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Big Bang Kamehameha por Cien","Big Bang Kamehameha x100",2,2,PF_FORCE|PF_LAST,0,{
 {"goku saiyajin 4 -instinto -blue",AM_BY,-1,7,0,AM_WITH},{"vegeta saiyajin 4 -blue",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Dioses en Tierra de Mortales","Gods Among Mortals",2,2,PF_FORCE|PF_BURN,0,{
 {"goku instinto",AM_RIVAL,82,22,2,AM_WITH},{"vegeta ego",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Revolución Saiyajin","Saiyan Revolution",2,2,PF_FORCE|PF_LAST,0,{
 {"goku kakumei",AM_RIVAL,61,25,0,AM_OPEN},{"vegeta kakumei",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Viaje al Reino de los Demonios","Demon Realm Journey",2,2,PF_FORCE|PF_KI,0,{
 {"goku daima",AM_RIVAL,67,22,0,AM_OPEN},{"vegeta daima",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Rivales Eternos","Eternal Rivals",2,2,PF_FORCE|PF_LAST,0,{
 {"goku gt",AM_RIVAL,70,21,2,AM_WITH},{"vegeta gt",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Travesura de la Revolución","Mischief of the Revolution",2,2,PF_KI|PF_STOCK,0,{
 {"goten kakumei",AM_RIVAL,76,22,0,AM_WITH},{"trunks kakumei",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Furia Gemela de la Revolución","Twin Fury of the Revolution",2,2,PF_FORCE|PF_LAST,0,{
 {"caulifla kakumei",AM_BY,-1,9,0,AM_WITH},{"kale kakumei",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Maestro y Alumno de la Revolución","Pupil of the Revolution",2,2,PF_FORCE|PF_DRAIN,0,{
 {"piccolo kakumei",AM_BY,3,7,0,AM_OPEN},{"gohan kakumei",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Último Tren del Futuro","Last Hope of Tomorrow",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan futuro hope",AM_RIVAL,67,23,0,AM_OPEN},{"trunks hope",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Príncipes del Otro Mundo","Princes of Other World",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta hope",AM_BY,0,8,0,AM_WITH},{"trunks hope",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Carne y Metal","Flesh and Metal",2,2,PF_DRAIN|PF_BURN,0,{
 {"krilin hope -androide",AM_RIVAL,76,23,2,AM_WITH},{"androide hope",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Pacto de Majin","Majin Pact",2,2,PF_BURN|PF_DRAIN,0,{
 {"bojack hope",AM_RIVAL,60,24,10,AM_WITH},{"dabura hope",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Infierno Desatado","Hell Unleashed",2,2,PF_BURN|PF_LIFE,0,{
 {"janemba hope",AM_RIVAL,166,19,0,AM_OPEN},{"cell hope",AM_RIVAL,-146,21,1,AM_SHOT},NO,NO,NO}},
{"Triclops de Otra Esperanza","Crane School, Another Hope",2,2,PF_DRAIN|PF_STOCK,0,{
 {"tenshinhan hope",AM_RIVAL,112,20,13,AM_WITH},{"chaoz hope",AM_RIVAL,-112,20,13,AM_SHOT},NO,NO,NO}},
{"Alumno del Gran Viaje","Student of the Grand Tour",2,2,PF_KI|PF_FORCE,0,{
 {"majuub",AM_BY,-1,9,0,AM_WITH},{"goku gt",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Lobo Androide y Maestro Tortuga","Cyborg Wolf and Turtle Master",2,2,PF_STOCK|PF_BURN,0,{
 {"android yamcha",AM_RIVAL,104,23,0,AM_OPEN},{"krilin u.9",AM_RIVAL,-39,23,5,AM_WITH+10},NO,NO,NO}},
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
/* round 201 */
{"Abuelo y Nieta","Grandpa and Granddaughter",2,2,PF_KI|PF_HEAL,0,{
 {"goku gt",AM_RIVAL,55,23,0,AM_OPEN},{"pan",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Alumnos de la Escuela Tortuga","Turtle School Pupils",2,2,PF_KI|PF_STOCK,0,{
 {"goku ni/goku nino/goku daima",AM_BY,0,8,0,AM_WITH},{"krilin",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Ladrón del Desierto y Niño con Cola","Desert Bandit and Monkey Boy",2,2,PF_KI|PF_STOCK,0,{
 {"goku ni/goku nino/goku daima",AM_RIVAL,94,23,1,AM_WITH},{"yamcha",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Carrera a Villa Pingüino","Penguin Village Race",2,2,PF_KI|PF_FORCE,0,{
 {"goku ni/goku nino/goku daima",AM_RIVAL,70,20,2,AM_WITH},{"arale",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Bola de Cuatro Estrellas","Four-Star Ball",2,2,PF_HEAL|PF_LAST,0,{
 {"goku ni/goku nino/goku daima",AM_BY,-1,7,0,AM_WITH},{"abuelo gohan",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Kamehameha del Maestro","Master of the Kamehameha",2,2,PF_KI|PF_HEAL,0,{
 {"goku ni/goku nino/goku daima",AM_BY,0,8,0,AM_WITH},{"roshi",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Amistad en la Torre Músculo","Friends of Muscle Tower",2,2,PF_KI|PF_HEAL,0,{
 {"goku ni/goku nino/goku daima",AM_BY,3,10,0,AM_OPEN},{"androide 8",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Amigos de Toda la Vida","Lifelong Friends",2,2,PF_LAST|PF_KI,0,{
 {"goku -ni -nino",AM_RIVAL,122,23,0,AM_OPEN},{"krilin",AM_RIVAL,-57,23,4,AM_WITH+10},NO,NO,NO}},
{"Kamehameha Original","The Original Kamehameha",2,2,PF_KI|PF_FORCE,0,{
 {"goku -ni -nino",AM_BY,-1,7,0,AM_WITH},{"roshi",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Cañón del Legado","Cannon of the Legacy",2,2,PF_FORCE|PF_LAST,0,{
 {"goku -ni -nino",AM_BY,0,8,0,AM_WITH},{"bardock",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Hermanos de Sangre","Blood Brothers",2,2,PF_FORCE|PF_LAST,0,{
 {"goku -ni -nino",AM_RIVAL,82,23,0,AM_WITH},{"raditz",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Hijo de Gine","Son of Gine",2,2,PF_HEAL|PF_LAST,0,{
 {"goku -ni -nino",AM_BY,3,7,0,AM_OPEN},{"gine",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Matrimonio del Monte Paoz","Mount Paozu Marriage",2,2,PF_HEAL|PF_KI,0,{
 {"goku",AM_RIVAL,67,23,0,AM_OPEN},{"milk",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Campeones del Otro Mundo","Champions of Other World",2,2,PF_FORCE|PF_KI,0,{
 {"goku -ni -nino",AM_RIVAL,70,22,0,AM_WITH},{"paikuhan",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Maestro y Reencarnación","Master and Reincarnation",2,2,PF_KI|PF_LAST,0,{
 {"goku -ni -nino",AM_BY,-1,9,0,AM_WITH},{"uub",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Puño del Dragón y Espada del Héroe","Dragon Fist, Hero Sword",2,2,PF_FORCE|PF_LAST,0,{
 {"goku -ni -nino",AM_RIVAL,160,18,0,AM_OPEN},{"tapion",AM_RIVAL,-140,20,2,AM_SHOT},NO,NO,NO}},
{"Asesino y Guerrero","Assassin and Warrior",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku -ni -nino",AM_RIVAL,166,19,0,AM_OPEN},{"hit",AM_RIVAL,-146,21,0,AM_SHOT},NO,NO,NO}},
{"Aprendiz de los Ángeles","Apprentice of the Angels",2,2,PF_KI|PF_FORCE,0,{
 {"goku -ni -nino",AM_RIVAL,67,24,0,AM_OPEN},{"wiss",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Patrulla del Instinto","Instinct Patrol",2,2,PF_KI|PF_FORCE,0,{
 {"goku -ni -nino",AM_RIVAL,70,23,2,AM_WITH},{"merus",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Doble Furia Saiyajin","Double Saiyan Rage",2,2,PF_FORCE|PF_BURN,0,{
 {"goku -ni -nino",AM_RIVAL,76,20,0,AM_WITH},{"broly super",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Héroe de la Leyenda","Hero of Legend",2,2,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,55,23,0,AM_OPEN},{"shallot",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Tregua Imposible","Impossible Truce",2,2,PF_LAST|PF_DRAIN,0,{
 {"goku -ni -nino",AM_RIVAL,166,20,0,AM_OPEN},{"freezer",AM_RIVAL,-146,22,2,AM_SHOT},NO,NO,NO}},
{"Visitante del Otro Reino","Visitor From Another Realm",2,2,PF_KI|PF_FORCE,0,{
 {"goku daima",AM_RIVAL,67,25,0,AM_OPEN},{"glorio",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Gran Pareja Justiciera","Crime-Fighting Couple",2,2,PF_KI|PF_HEAL,0,{
 {"gohan -futuro -ni -nino",AM_RIVAL,70,20,1,AM_WITH},{"videl",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Padre e Hija","Father and Daughter",2,2,PF_HEAL|PF_LAST,0,{
 {"gohan -futuro -ni -nino",AM_BY,-1,7,0,AM_WITH},{"pan",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Hermanos Son","Son Brothers",2,2,PF_LAST|PF_KI,0,{
 {"gohan -futuro -ni -nino",AM_BY,0,8,0,AM_WITH},{"goten",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Compañeros de Namek","Namek Comrades",2,2,PF_HEAL|PF_STOCK,0,{
 {"gohan ni/gohan nino",AM_RIVAL,116,26,0,AM_OPEN},{"krilin",AM_RIVAL,-51,26,5,AM_WITH+10},NO,NO,NO}},
{"Lección en el Desierto","Lesson in the Wilderness",2,2,PF_LAST|PF_DRAIN,0,{
 {"gohan ni/gohan nino",AM_BY,3,7,0,AM_OPEN},{"piccolo",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Makankosappo y Masenko","Special Beam Masenko",2,2,PF_FORCE|PF_DRAIN,0,{
 {"gohan -futuro -bestia",AM_BY,-1,7,0,AM_WITH},{"piccolo",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Deja Salir tu Ira","Let Your Anger Out",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,3,9,0,AM_OPEN},{"androide 16",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Poder Oculto Liberado","Hidden Power Unleashed",2,2,PF_FORCE|PF_KI,0,{
 {"gohan",AM_RIVAL,55,25,0,AM_OPEN},{"supremo kaiosama -norte",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Detectives con Capa","Caped Detectives",2,2,PF_KI|PF_FORCE,0,{
 {"gohan -futuro",AM_RIVAL,88,20,0,AM_WITH},{"gamma",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Gran Saiyaman contra el Mal","Great Saiyaman Against Evil",2,2,PF_KI|PF_HEAL,0,{
 {"saiyaman",AM_RIVAL,94,21,1,AM_WITH},{"videl",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Padre e Hijo del Guerrero","Warriors by Inheritance",2,2,PF_LAST|PF_HEAL,0,{
 {"gohan -futuro",AM_RIVAL,43,24,0,AM_OPEN},{"milk",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Amor entre Humano y Androide","Human and Android Love",2,2,PF_HEAL|PF_LAST,0,{
 {"krilin",AM_RIVAL,104,26,0,AM_OPEN},{"18",AM_RIVAL,-39,26,4,AM_WITH+10},NO,NO,NO}},
{"Escuela de la Tortuga","Turtle Hermit Style",2,2,PF_KI|PF_HEAL,0,{
 {"krilin",AM_BY,0,6,0,AM_WITH},{"roshi",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Kienzan y Kikoho","Destructo Tri-Beam",2,2,PF_FORCE|PF_DRAIN,0,{
 {"krilin",AM_RIVAL,116,24,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-51,24,6,AM_WITH+10},NO,NO,NO}},
{"Lobo y Disco","Wolf and Disc",2,2,PF_KI|PF_STOCK,0,{
 {"krilin",AM_RIVAL,122,25,0,AM_OPEN},{"yamcha",AM_RIVAL,-57,25,4,AM_WITH+10},NO,NO,NO}},
{"Escuela de la Grulla","Crane Hermit Style",2,2,PF_DRAIN|PF_LAST,0,{
 {"tenshinhan",AM_RIVAL,88,21,12,AM_WITH},{"chaoz",AM_RIVAL,-88,21,12,AM_SHOT},NO,NO,NO}},
{"Lobo y Grulla","Wolf and Crane",2,2,PF_KI|PF_STOCK,0,{
 {"tenshinhan",AM_RIVAL,76,20,2,AM_WITH},{"yamcha",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Colmillo Telequinético","Telekinetic Fang",2,2,PF_DRAIN|PF_KI,0,{
 {"yamcha",AM_BY,3,8,0,AM_OPEN},{"chaoz",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Lobo y Tortuga","Wolf and Turtle",2,2,PF_KI|PF_HEAL,0,{
 {"yamcha",AM_BY,0,8,0,AM_WITH},{"roshi",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Vieja Rivalidad de Escuelas","Old Rival Schools",2,2,PF_FORCE|PF_STOCK,0,{
 {"tenshinhan",AM_RIVAL,67,25,0,AM_OPEN},{"roshi",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Maestro del Maestro","Master of the Master",2,2,PF_KI|PF_FORCE,0,{
 {"mutaito",AM_BY,0,6,0,AM_WITH},{"roshi",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Maestros de la Tortuga","Masters of the Turtle",2,2,PF_KI|PF_HEAL,0,{
 {"abuelo gohan",AM_BY,-1,7,0,AM_WITH},{"roshi",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Samurái de Karin","Samurai of Korin",2,2,PF_HEAL|PF_STOCK,0,{
 {"yajirobe",AM_RIVAL,160,20,0,AM_OPEN},{"krilin",AM_RIVAL,-140,22,2,AM_SHOT},NO,NO,NO}},
{"Espada en el Momento Justo","The Blade at the Right Time",2,2,PF_HEAL|PF_LAST,0,{
 {"yajirobe",AM_RIVAL,166,21,0,AM_OPEN},{"goku",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Espada y Grulla","Blade and Crane",2,2,PF_STOCK|PF_DRAIN,0,{
 {"yajirobe",AM_RIVAL,172,18,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"Fusión Namekiana","Namekian Fusion",2,2,PF_FORCE|PF_HEAL,0,{
 {"piccolo -daimaoh -demonio",AM_BY,-1,7,0,AM_WITH},{"nail",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Las Dos Mitades","The Two Halves",2,2,PF_FORCE|PF_HEAL,0,{
 {"piccolo -daimaoh -demonio",AM_BY,3,9,0,AM_OPEN},{"kami",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Guardianes del Templo","Guardians of the Lookout",2,2,PF_HEAL|PF_KI,0,{
 {"kami",AM_BY,3,10,0,AM_OPEN},{"popo",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Empate en Alta Mar","Stalemate at Sea",2,2,PF_DRAIN|PF_KI,0,{
 {"piccolo",AM_RIVAL,88,20,2,AM_WITH},{"17",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Capas al Viento","Capes in the Wind",2,2,PF_FORCE|PF_KI,0,{
 {"piccolo",AM_RIVAL,72,25,10,AM_WITH},{"gamma 2",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Clones y Fantasmas","Clones and Ghosts",2,2,PF_KI|PF_BURN,0,{
 {"piccolo",AM_RIVAL,88,20,12,AM_WITH},{"gotenks",AM_RIVAL,-88,20,12,AM_SHOT},NO,NO,NO}},
{"Niñeros del Templo","Lookout Training",2,2,PF_KI|PF_HEAL,0,{
 {"piccolo",AM_BY,3,10,0,AM_OPEN},{"goten/trunks ni/trunks nino",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Protector de Pan","Protector of Pan",2,2,PF_HEAL|PF_LAST,0,{
 {"piccolo",AM_BY,3,7,0,AM_OPEN},{"pan",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Campeones de Ciudad Satán","Champions of Satan City",2,2,PF_KI|PF_HEAL,0,{
 {"satan",AM_RIVAL,61,23,0,AM_OPEN},{"videl",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Mejores Amigos","Best Friends",2,2,PF_LIFE|PF_LAST,0,{
 {"satan",AM_BY,3,9,0,AM_OPEN},{"buu -pura -super -kid -gotenks -gohan -what",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Abuelo Campeón","Champion Grandpa",2,2,PF_HEAL|PF_KI,0,{
 {"satan",AM_BY,3,10,0,AM_OPEN},{"pan",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"La Bondad y su Reencarnación","Kindness Reborn",2,2,PF_LIFE|PF_KI,0,{
 {"majin buu -pura -super -kid",AM_BY,0,6,0,AM_WITH},{"uub",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Nueva Generación","New Generation",2,2,PF_KI|PF_FORCE,0,{
 {"uub",AM_RIVAL,82,21,2,AM_WITH},{"pan",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Nueva Era de Guerreros","New Age of Warriors",2,2,PF_KI|PF_FORCE,0,{
 {"uub",AM_BY,0,8,0,AM_WITH},{"goten/trunks",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Patrulla de Carretera","Highway Android Patrol",2,2,PF_STOCK|PF_BURN,0,{
 {"16",AM_RIVAL,94,23,1,AM_WITH},{"17",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Gigante y Dama de Hierro","Gentle Giant and Iron Lady",2,2,PF_HEAL|PF_BURN,0,{
 {"16",AM_BY,3,7,0,AM_OPEN},{"18",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Invasión Saiyajin","Saiyan Invasion",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta -gt -daima",AM_RIVAL,49,23,0,AM_OPEN},{"nappa",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Últimos de su Raza","Last of Their Race",2,2,PF_FORCE|PF_STOCK,0,{
 {"vegeta",AM_RIVAL,82,22,1,AM_WITH},{"raditz",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Avanzadilla Saiyajin","Saiyan Vanguard",2,2,PF_FORCE|PF_BURN,0,{
 {"nappa",AM_RIVAL,88,23,2,AM_WITH},{"raditz",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Jardín de Saibaiman","Saibaiman Garden",2,2,PF_BURN|PF_STOCK,0,{
 {"nappa",AM_RIVAL,94,20,0,AM_WITH},{"saibaiman",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Rey y Príncipe","King and Prince",2,2,PF_FORCE|PF_LAST,0,{
 {"rey vegeta",AM_BY,-1,7,0,AM_WITH},{"vegeta",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Príncipes sin Planeta","Princes Without a Planet",2,2,PF_KI|PF_LAST,0,{
 {"vegeta",AM_BY,0,8,0,AM_WITH},{"tarble",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Herencia Real","Royal Inheritance",2,2,PF_KI|PF_HEAL,0,{
 {"rey vegeta",AM_BY,3,10,0,AM_OPEN},{"tarble",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Rebelión contra Freezer","Rebellion Against the Emperor",2,2,PF_FORCE|PF_LAST,0,{
 {"rey vegeta",AM_RIVAL,61,22,0,AM_OPEN},{"bardock",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Mentor de Otro Universo","Mentor From Another Universe",2,2,PF_FORCE|PF_KI,0,{
 {"vegeta",AM_BY,-1,7,0,AM_WITH},{"cabba",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Discípulo de la Destrucción","Disciple of Destruction",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,148,20,0,AM_OPEN},{"bills",AM_RIVAL,-128,22,0,AM_SHOT},NO,NO,NO}},
{"Entrenamiento de Élite","Elite Training",2,2,PF_KI|PF_FORCE,0,{
 {"vegeta",AM_RIVAL,49,25,0,AM_OPEN},{"wiss",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Orgullo de la Última Batalla","Pride of the Last Battle",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_BY,0,6,0,AM_WITH},{"toppo",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Príncipe y Princesa","Prince and Princess",2,2,PF_LAST|PF_HEAL,0,{
 {"vegeta",AM_BY,-1,7,0,AM_WITH},{"bra -majin",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Venganza del Cereal","Cerealian Vengeance",2,2,PF_DRAIN|PF_FORCE,0,{
 {"vegeta",AM_BY,-4,14,6,AM_SHOT},{"granolah",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Majin por Voluntad Propia","Majin by Choice",2,2,PF_BURN|PF_FORCE,0,{
 {"vegeta majin/majin vegeta",AM_RIVAL,148,21,0,AM_OPEN},{"babidi",AM_RIVAL,-128,23,2,AM_SHOT},NO,NO,NO}},
{"Protector de la Corporación Cápsula","Capsule Corp Guardian",2,2,PF_LAST|PF_HEAL,0,{
 {"vegeta",AM_BY,3,7,0,AM_OPEN},{"18",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Amor en el Planeta Vegeta","Love on Planet Vegeta",2,2,PF_HEAL|PF_LAST,0,{
 {"bardock",AM_BY,3,8,0,AM_OPEN},{"gine",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Ira de la Clase Baja","Low-Class Wrath",2,2,PF_FORCE|PF_STOCK,0,{
 {"bardock",AM_BY,0,8,0,AM_WITH},{"raditz",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Camaradas de Escuadrón","Squadmates",2,2,PF_LAST|PF_STOCK,0,{
 {"bardock",AM_RIVAL,94,23,0,AM_WITH},{"toma",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Guerrera y Líder","Warrior and Leader",2,2,PF_FORCE|PF_STOCK,0,{
 {"bardock",AM_RIVAL,43,22,0,AM_OPEN},{"fasha",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Madre e Hijo de Otra Historia","A Mother From Another Story",2,2,PF_HEAL|PF_LAST,0,{
 {"gine",AM_BY,3,8,0,AM_OPEN},{"raditz",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Dobles de la Clase Baja","Low-Class Doubles",2,2,PF_FORCE|PF_BURN,0,{
 {"turles",AM_RIVAL,82,22,0,AM_WITH},{"raditz",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Cosecha del Árbol Sagrado","Harvest of the Might Tree",2,2,PF_LIFE|PF_BURN,0,{
 {"turles",AM_RIVAL,166,21,0,AM_OPEN},{"esbirrosturles",AM_RIVAL,-146,23,1,AM_SHOT},NO,NO,NO}},
{"Control Paterno","Parental Control",2,2,PF_FORCE|PF_BURN,0,{
 {"broly",AM_BY,-4,12,7,AM_SHOT},{"paragus",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Amigos de Vampa","Friends of Vampa",2,2,PF_LAST|PF_HEAL,0,{
 {"broly super",AM_BY,3,8,0,AM_OPEN},{"cheelai",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Leyendas de Dos Universos","Legends of Two Universes",2,2,PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,76,22,1,AM_WITH},{"kale",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Encadenados por el Mal","Chained by Evil",2,2,PF_BURN|PF_FORCE,0,{
 {"cumber",AM_RIVAL,82,23,2,AM_WITH},{"hearts",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Sangre de Sadala","Blood of Sadala",2,2,PF_FORCE|PF_KI,0,{
 {"rey sadala",AM_RIVAL,61,22,0,AM_OPEN},{"cabba",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Resistencia del Futuro","Future Resistance",2,2,PF_LAST|PF_STOCK,0,{
 {"future mai",AM_BY,-4,13,6,AM_SHOT},{AM_FUTURE,AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"La Espada Prestada","The Borrowed Sword",2,2,PF_FORCE|PF_LAST,0,{
 {"tapion",AM_RIVAL,148,20,0,AM_OPEN},{"trunks",AM_RIVAL,-128,22,2,AM_SHOT},NO,NO,NO}},
{"Hermanos de la Ocarina","Brothers of the Ocarina",2,2,PF_HEAL|PF_DRAIN,0,{
 {"tapion",AM_BY,3,10,0,AM_OPEN},{"minotia",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Patrullero del Tiempo","Time Patroller",2,2,PF_FORCE|PF_STOCK,0,{
 {AM_FUTURE,AM_RIVAL,55,22,0,AM_OPEN},{"goku -ni -nino -daima -gt",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Lágrimas por el Maestro","Tears for the Master",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan futuro",AM_RIVAL,61,23,0,AM_OPEN},{"piccolo",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Doble Fusión","Double Fusion",2,2,PF_FORCE|PF_BURN,0,{
 {"vegetto -black",AM_RIVAL,94,22,0,AM_WITH},{"gogeta",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Tío y Sobrina","Uncle and Niece",2,2,PF_KI|PF_HEAL,0,{
 {"goten",AM_BY,-1,9,0,AM_WITH},{"pan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Amigos de Otra Generación","Friends of Another Generation",2,2,PF_KI|PF_STOCK,0,{
 {"trunks gt",AM_RIVAL,76,20,2,AM_WITH},{"pan",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Fantasmas y Padres","Ghosts and Fathers",2,2,PF_KI|PF_BURN,0,{
 {"gotenks",AM_RIVAL,100,19,11,AM_WITH},{"vegetto -black/gogeta",AM_RIVAL,-100,19,11,AM_SHOT},NO,NO,NO}},
{"Destructor y Ángel","Destroyer and Angel",2,2,PF_FORCE|PF_DRAIN,0,{
 {"bills",AM_RIVAL,166,20,0,AM_OPEN},{"wiss",AM_RIVAL,-146,22,1,AM_SHOT},NO,NO,NO}},
{"Dúo Glotón del Universo 6","Gluttons of Universe 6",2,2,PF_KI|PF_STOCK,0,{
 {"champa",AM_RIVAL,67,25,0,AM_OPEN},{"vados",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Pelea de Hermanos","Sibling Squabble",2,2,PF_FORCE|PF_BURN,0,{
 {"bills",AM_RIVAL,70,20,0,AM_WITH},{"champa",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Cetros Hermanos","Sister Staffs",2,2,PF_KI|PF_HEAL,0,{
 {"wiss",AM_RIVAL,76,21,1,AM_WITH},{"vados",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Destrucción del Universo 11","Destruction of Universe 11",2,2,PF_FORCE|PF_BURN,0,{
 {"vermoud",AM_RIVAL,160,20,0,AM_OPEN},{"marcarita",AM_RIVAL,-140,22,2,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 9","Destruction of Universe 9",2,2,PF_BURN|PF_DRAIN,0,{
 {"sidra",AM_RIVAL,166,21,0,AM_OPEN},{"mojito",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 10","Destruction of Universe 10",2,2,PF_FORCE|PF_DRAIN,0,{
 {"rumsshi",AM_RIVAL,172,18,0,AM_OPEN},{"kus",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 8","Destruction of Universe 8",2,2,PF_FORCE|PF_KI,0,{
 {"liquir",AM_RIVAL,148,19,0,AM_OPEN},{"korn",AM_RIVAL,-128,21,2,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 4","Destruction of Universe 4",2,2,PF_BURN|PF_STOCK,0,{
 {"quitela",AM_RIVAL,154,20,0,AM_OPEN},{"cognac",AM_RIVAL,-134,22,0,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 1","Destruction of Universe 1",2,2,PF_DRAIN|PF_KI,0,{
 {"iwan",AM_RIVAL,160,21,0,AM_OPEN},{"awamo",AM_RIVAL,-140,23,1,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 2","Destruction of Universe 2",2,2,PF_FORCE|PF_HEAL,0,{
 {"helles",AM_RIVAL,166,18,0,AM_OPEN},{"sour",AM_RIVAL,-146,20,2,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 3","Destruction of Universe 3",2,2,PF_FORCE|PF_STOCK,0,{
 {"mosco",AM_RIVAL,172,19,0,AM_OPEN},{"camparri",AM_RIVAL,-152,21,0,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 12","Destruction of Universe 12",2,2,PF_DRAIN|PF_BURN,0,{
 {"giin",AM_RIVAL,148,20,0,AM_OPEN},{"martinu",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Destrucción del Universo 5","Destruction of Universe 5",2,2,PF_KI|PF_BURN,0,{
 {"arak",AM_RIVAL,154,21,0,AM_OPEN},{"cucatail",AM_RIVAL,-134,23,2,AM_SHOT},NO,NO,NO}},
{"El Gran Sacerdote y su Hijo","The Grand Minister and His Son",2,2,PF_KI|PF_FORCE,0,{
 {"daishinkan",AM_BY,0,6,0,AM_WITH},{"wiss/merus",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Maestro y Discípulo Caído","Master and Fallen Pupil",2,2,PF_HEAL|PF_BURN,0,{
 {"gowasu",AM_BY,3,8,0,AM_OPEN},{"zamas -black",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Justicia Imparable","Unstoppable Justice",2,2,PF_FORCE|PF_DRAIN,0,{
 {"jiren",AM_RIVAL,67,24,0,AM_OPEN},{"toppo",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Velocidad y Poder","Speed and Power",2,2,PF_DRAIN|PF_FORCE,0,{
 {"jiren",AM_RIVAL,148,21,0,AM_OPEN},{"dyspo",AM_RIVAL,-128,23,0,AM_SHOT},NO,NO,NO}},
{"Luz y Justicia","Light and Justice",2,2,PF_DRAIN|PF_STOCK,0,{
 {"toppo",AM_RIVAL,154,18,0,AM_OPEN},{"dyspo",AM_RIVAL,-134,20,1,AM_SHOT},NO,NO,NO}},
{"Orgullo de Sadala","Pride of Sadala",2,2,PF_FORCE|PF_KI,0,{
 {"cabba",AM_BY,-1,7,0,AM_WITH},{"caulifla/kefla",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Protector de Kale","Protector of Kale",2,2,PF_HEAL|PF_LAST,0,{
 {"cabba",AM_BY,3,9,0,AM_OPEN},{"kale",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Golpe a Destiempo","Out of Time",2,2,PF_DRAIN|PF_FORCE,0,{
 {"hit",AM_RIVAL,172,21,0,AM_OPEN},{"cabba/caulifla/kale/kefla",AM_RIVAL,-152,23,1,AM_SHOT},NO,NO,NO}},
{"Namekianos del Universo 6","Namekians of Universe 6",2,2,PF_HEAL|PF_FORCE,0,{
 {"saonel",AM_BY,0,6,0,AM_WITH},{"pirina",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Muro del Universo 6","Wall of Universe 6",2,2,PF_STOCK|PF_DRAIN,0,{
 {"botamo",AM_BY,3,8,0,AM_OPEN},{"magetta",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Amor en Estéreo","Love in Stereo",2,2,PF_HEAL|PF_KI,0,{
 {"ribrianne/brianne",AM_RIVAL,82,22,1,AM_WITH},{"rozie/kakunsa",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Salto de la Pantera","Panther Pounce",2,2,PF_DRAIN|PF_STOCK,0,{
 {"rozie",AM_RIVAL,88,23,2,AM_WITH},{"kakunsa",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Lobos del Universo 9","Wolves of Universe 9",2,2,PF_BURN|PF_LIFE,0,{
 {"bergamo",AM_RIVAL,94,20,0,AM_WITH},{"basil/lavender",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Veneno y Patadas","Poison and Kicks",2,2,PF_BURN|PF_DRAIN,0,{
 {"lavender",AM_RIVAL,70,21,1,AM_WITH},{"basil",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Emperadores de Dos Universos","Emperors of Two Universes",2,2,PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_BY,-4,14,7,AM_SHOT},{"frost",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Francotirador y Cazador","Sniper and Hunter",2,2,PF_DRAIN|PF_BURN,0,{
 {"hit",AM_BY,-4,15,5,AM_SHOT},{"granolah",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Guardaespaldas Imperiales","Imperial Bodyguards",2,2,PF_FORCE|PF_BURN,0,{
 {"zarbon",AM_RIVAL,88,20,1,AM_WITH},{"dodoria",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Belleza y Crueldad","Beauty and Cruelty",2,2,PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,67,23,0,AM_OPEN},{"zarbon",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Orden de Exterminio","Extermination Order",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,43,24,0,AM_OPEN},{"dodoria",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Capitán del Emperador","The Emperor and His Captain",2,2,PF_STOCK|PF_DRAIN,0,{
 {"freezer",AM_RIVAL,49,25,0,AM_OPEN},{"ginyu -cold",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Padre del Terror","Father of Terror",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_BY,0,6,0,AM_WITH},{"cold -ginyu",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Herederos del Frío","Heirs of the Cold",2,2,PF_FORCE|PF_DRAIN,0,{
 {"cooler",AM_BY,-1,7,0,AM_WITH},{"cold -ginyu",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Renacimiento del Emperador","Resurrection of the Emperor",2,2,PF_STOCK|PF_BURN,0,{
 {"freezer",AM_BY,3,9,0,AM_OPEN},{"sorbet/tagoma/shisame",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Infierno en la Tierra","Hell on Earth",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,48,27,12,AM_WITH},{"cell",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Escolta Acorazada","Armored Escort",2,2,PF_BURN|PF_DRAIN,0,{
 {"cooler",AM_RIVAL,154,18,0,AM_OPEN},{"salza",AM_RIVAL,-134,20,0,AM_SHOT},NO,NO,NO}},
{"Dúo Acorazado","Armored Duo",2,2,PF_STOCK|PF_BURN,0,{
 {"neiz/salza",AM_RIVAL,82,21,1,AM_WITH},{"dore",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Cometa Púrpura","Purple Comet Attack",2,2,PF_DRAIN|PF_FORCE,0,{
 {"burter",AM_RIVAL,88,22,2,AM_WITH},{"jeice",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Fuerza y Parálisis","Force and Paralysis",2,2,PF_DRAIN|PF_FORCE,0,{
 {"recoome",AM_BY,3,10,0,AM_OPEN},{"guldo",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Capitán y Mano Derecha","Captain and Right Hand",2,2,PF_STOCK|PF_KI,0,{
 {"ginyu",AM_BY,0,6,0,AM_WITH},{"jeice",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Pose de Tres Puntos","Three-Point Pose",2,2,PF_KI|PF_FORCE,0,{
 {"ginyu",AM_RIVAL,49,23,0,AM_OPEN},{"recoome/burter/guldo",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Juego de Cell","The Cell Juniors Game",2,2,PF_LIFE|PF_BURN,0,{
 {"cell -max",AM_RIVAL,82,22,0,AM_WITH},{"jr",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Absorción Perfecta","Perfect Absorption",2,2,PF_LIFE|PF_FORCE,0,{
 {"cell",AM_RIVAL,166,21,0,AM_OPEN},{"17/18",AM_RIVAL,-146,23,1,AM_SHOT},NO,NO,NO}},
{"Maestro y Creación","Doctor and Creation",2,2,PF_BURN|PF_LIFE,0,{
 {"gero",AM_BY,3,7,0,AM_OPEN},{"19",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Proyecto de la Patrulla Roja","Red Ribbon Project",2,2,PF_BURN|PF_STOCK,0,{
 {"gero",AM_RIVAL,43,23,0,AM_OPEN},{"17/18/16",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Red Ribbon Moderna","Modern Red Ribbon",2,2,PF_FORCE|PF_KI,0,{
 {"gamma",AM_RIVAL,49,24,0,AM_OPEN},{"beta",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Dúo de Metal","Metal Duo",2,2,PF_BURN|PF_STOCK,0,{
 {"androide 14",AM_RIVAL,82,23,2,AM_WITH},{"androide 15",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Genio y Monstruo","Genius and Monster",2,2,PF_BURN|PF_FORCE,0,{
 {"gero",AM_RIVAL,166,18,0,AM_OPEN},{"cell",AM_RIVAL,-146,20,0,AM_SHOT},NO,NO,NO}},
{"Invocación de Majin Buu","Summoning of Majin Buu",2,2,PF_BURN|PF_LIFE,0,{
 {"babidi",AM_RIVAL,172,19,0,AM_OPEN},{"buu",AM_RIVAL,-152,21,1,AM_SHOT},NO,NO,NO}},
{"Rey Demonio a Sueldo","Demon King for Hire",2,2,PF_BURN|PF_DRAIN,0,{
 {"babidi",AM_RIVAL,43,24,0,AM_OPEN},{"dabura",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Nave de Babidi","Inside the Wizard Ship",2,2,PF_BURN|PF_DRAIN,0,{
 {"pui",AM_RIVAL,76,23,0,AM_WITH},{"yakon",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Guardián de la Primera Planta","Guardians of the Ship",2,2,PF_DRAIN|PF_STOCK,0,{
 {"dabura",AM_RIVAL,82,20,1,AM_WITH},{"pui/yakon",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Maldad Pura y Maldad Infantil","Pure and Childish Evil",2,2,PF_LIFE|PF_BURN,0,{
 {"super buu",AM_RIVAL,88,21,2,AM_WITH},{"kid buu",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Las Dos Caras de Buu","The Two Faces of Buu",2,2,PF_LIFE|PF_LAST,0,{
 {"majin buu -super -kid -pura",AM_RIVAL,94,22,0,AM_WITH},{"kid buu",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Piratas de Hera","Pirates of Hera",2,2,PF_DRAIN|PF_BURN,0,{
 {"bojack",AM_RIVAL,148,21,0,AM_OPEN},{"zangya",AM_RIVAL,-128,23,1,AM_SHOT},NO,NO,NO}},
{"Espada de Hera","Blade of Hera",2,2,PF_FORCE|PF_DRAIN,0,{
 {"bojack",AM_RIVAL,154,18,0,AM_OPEN},{"kogu",AM_RIVAL,-134,20,2,AM_SHOT},NO,NO,NO}},
{"Hermanos de la Trampa","Brothers of the Trap",2,2,PF_DRAIN|PF_STOCK,0,{
 {"bujin",AM_RIVAL,82,21,0,AM_WITH},{"bido",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Banda del Espacio Profundo","Deep Space Gang",2,2,PF_BURN|PF_DRAIN,0,{
 {"zangya",AM_RIVAL,88,22,1,AM_WITH},{"kogu/bujin/bido",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Clan de Slug","Lord and Minions",2,2,PF_BURN|PF_LIFE,0,{
 {"slug",AM_RIVAL,67,25,0,AM_OPEN},{"esbirrosslug",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Pesadilla del Infierno","Nightmare From Hell",2,2,PF_BURN|PF_DRAIN,0,{
 {"janemba",AM_RIVAL,48,24,10,AM_WITH},{"hildegarn",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Guardián contra el Caos","Guardian Against Chaos",2,2,PF_FORCE|PF_HEAL,0,{
 {"janemba",AM_BY,3,8,0,AM_OPEN},{"paikuhan",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Ciencia Congelada","Frozen Science",2,2,PF_BURN|PF_STOCK,0,{
 {"wheelo",AM_BY,-4,14,7,AM_SHOT},{"kochin",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Odio de los Tsufuru","Hatred of the Tuffles",2,2,PF_BURN|PF_DRAIN,0,{
 {"lychee",AM_BY,-4,15,5,AM_SHOT},{"hatchiyack",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Herederos del Odio","Heirs of Hatred",2,2,PF_BURN|PF_FORCE,0,{
 {"hatchiyack",AM_RIVAL,72,24,11,AM_WITH},{"baby",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Ladrones de Cuerpos","Body Snatchers",2,2,PF_LIFE|PF_BURN,0,{
 {"baby",AM_RIVAL,148,19,0,AM_OPEN},{"ginyu",AM_RIVAL,-128,21,2,AM_SHOT},NO,NO,NO}},
{"Imperio Tsufuru","Tuffle Empire",2,2,PF_BURN|PF_FORCE,0,{
 {"baby",AM_RIVAL,54,26,10,AM_WITH},{"super 17",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"Mutante de Otro Planeta","Machine Mutants",2,2,PF_BURN|PF_STOCK,0,{
 {"rilld",AM_RIVAL,55,25,0,AM_OPEN},{"sigma/luud",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Mar y Veneno","Sea and Poison",2,2,PF_BURN|PF_DRAIN,0,{
 {"oceanus",AM_RIVAL,88,20,2,AM_WITH},{"haze",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Fuego y Hielo","Fire and Ice",2,2,PF_FORCE|PF_DRAIN,0,{
 {"neo -nuova",AM_RIVAL,94,21,0,AM_WITH},{"eis",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Trueno y Terremoto","Thunder and Quake",2,2,PF_DRAIN|PF_FORCE,0,{
 {"rage",AM_RIVAL,70,22,1,AM_WITH},{"naturon",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"La Estrella Mayor","The Greatest Star",2,2,PF_BURN|PF_FORCE,0,{
 {"omega/syn",AM_RIVAL,154,21,0,AM_OPEN},{"neo/eis/haze/rage/naturon/oceanus",AM_RIVAL,-134,23,2,AM_SHOT},NO,NO,NO}},
{"Reflejos Oscuros","Dark Reflections",2,2,PF_FORCE|PF_BURN,0,{
 {"goku black",AM_BY,0,6,0,AM_WITH},{"vegeta black",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Patrulla Galáctica","Galactic Patrol",2,2,PF_STOCK|PF_KI,0,{
 {"jaco",AM_RIVAL,61,23,0,AM_OPEN},{"merus",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Agentes de Apoyo","Backup Officers",2,2,PF_STOCK|PF_KI,0,{
 {"jaco",AM_BY,3,9,0,AM_OPEN},{"goku/vegeta",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Devorador de Planetas","Planet Eaters",2,2,PF_LIFE|PF_DRAIN,0,{
 {"moro",AM_RIVAL,148,21,0,AM_OPEN},{"saganbo",AM_RIVAL,-128,23,0,AM_SHOT},NO,NO,NO}},
{"Copia y Original","Copy and Original",2,2,PF_LIFE|PF_KI,0,{
 {"moro",AM_BY,0,6,0,AM_WITH},{"seven",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Cerealiano y Heeter","Cerealian and Heeter",2,2,PF_DRAIN|PF_FORCE,0,{
 {"granolah",AM_BY,-4,13,7,AM_SHOT},{"gas",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Tiempo Corrompido","Corrupted Time",2,2,PF_DRAIN|PF_BURN,0,{
 {"towa",AM_RIVAL,166,20,0,AM_OPEN},{"mira",AM_RIVAL,-146,22,0,AM_SHOT},NO,NO,NO}},
{"Hijo de los Demonios","Child of Demons",2,2,PF_BURN|PF_DRAIN,0,{
 {"towa",AM_BY,-4,15,6,AM_SHOT},{"fuu",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Núcleo del Universo","Core of the Universe",2,2,PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,48,24,12,AM_WITH},{"zamas/fuu",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Majins del Tercer Ojo","Majins of the Evil Eye",2,2,PF_BURN|PF_DRAIN,0,{
 {"kuu",AM_RIVAL,76,21,0,AM_WITH},{"duu",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Creación de Arinsu","Creation of the Witch",2,2,PF_LIFE|PF_FORCE,0,{
 {"kuu/duu",AM_RIVAL,55,24,0,AM_OPEN},{"buu",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Trono del Reino Demoníaco","Throne of the Demon Realm",2,2,PF_BURN|PF_FORCE,0,{
 {"gomah",AM_RIVAL,166,21,0,AM_OPEN},{"dabura/kuu/duu",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"Guardianes de las Bolas","Guardians of the Balls",2,2,PF_DRAIN|PF_STOCK,0,{
 {"tamagami",AM_RIVAL,94,20,0,AM_WITH},{"tamagami",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Reyes Demonio de Dos Épocas","Demon Kings of Two Ages",2,2,PF_BURN|PF_DRAIN,0,{
 {"rey demonio piccolo",AM_RIVAL,48,25,11,AM_WITH},{"dabura",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Padre e Hijo Demonio","Demon Father and Son",2,2,PF_BURN|PF_DRAIN,0,{
 {"rey demonio piccolo",AM_RIVAL,154,20,0,AM_OPEN},{"tambourine/drum",AM_RIVAL,-134,22,2,AM_SHOT},NO,NO,NO}},
{"Ejército de la Cinta Roja","Red Ribbon Army",2,2,PF_BURN|PF_STOCK,0,{
 {"tao",AM_RIVAL,160,21,0,AM_OPEN},{"general -rilld",AM_RIVAL,-140,23,0,AM_SHOT},NO,NO,NO}},
{"Destrucción Revolucionaria","Revolutionary Destruction",2,2,PF_FORCE|PF_BURN,0,{
 {"bills kakumei",AM_RIVAL,66,24,11,AM_WITH},{"freezer kakumei",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Herederos de Kakumei","Heirs of the Revolution",2,2,PF_FORCE|PF_DRAIN,0,{
 {"amaron",AM_RIVAL,94,21,2,AM_WITH},{"dromel",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Pacto Demoníaco","Demonic Pact",2,2,PF_BURN|PF_LIFE,0,{
 {"salaga",AM_RIVAL,148,20,0,AM_OPEN},{"doola",AM_RIVAL,-128,22,0,AM_SHOT},NO,NO,NO}},
{"Armadura de Kebia","Armour of Kebia",2,2,PF_FORCE|PF_STOCK,0,{
 {"pepino",AM_BY,3,10,0,AM_OPEN},{"amaron/dromel/doola/salaga",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Dos Cuerpos, Dos Mentes","Two Androids, One Plan",2,2,PF_BURN|PF_STOCK,0,{
 {"androides",AM_RIVAL,82,20,2,AM_WITH},{"16",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Dios y Mortal","God and Mortal",2,2,PF_FORCE|PF_KI,0,{
 {"goku shin",AM_RIVAL,61,23,0,AM_OPEN},{"vegeta",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Parásito Divino","Divine Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"*vegetto black",AM_RIVAL,72,26,11,AM_WITH},{"*zamas",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Linaje de Fusiones","Lineage of Fusions",2,2,PF_FORCE|PF_LAST,0,{
 {"vegetto u.16",AM_BY,-1,9,0,AM_WITH},{"bra",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Hermanastros","Half-Brothers",2,2,PF_FORCE|PF_LAST,0,{
 {"xicor",AM_RIVAL,76,20,0,AM_WITH},{"gohan af/goten",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Cañones del Espacio Muerto","Sentinels of Universe 19",2,2,PF_FORCE|PF_BURN,0,{
 {"eleim/phipsil",AM_BY,-4,13,6,AM_SHOT},{"xeniloum/phipsil",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
/* (every named pair of combo_pairs.h, in its order) */
{"Todo el poder del emperador","The Emperor's Full Power",2,2,PF_FORCE,0,{
 {"black freezer",AM_RIVAL,116,26,0,AM_OPEN},{"freezer",AM_RIVAL,-51,26,4,AM_WITH+10},NO,NO,NO}},
{"Vieja deuda","An Old Debt",2,2,PF_BURN,0,{
 {"rey vegeta",AM_RIVAL,43,23,0,AM_OPEN},{"paragus",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"La primera corona","The First Crown",2,2,PF_FORCE,0,{
 {"rey sadala",AM_RIVAL,104,25,0,AM_OPEN},{"vegeta",AM_RIVAL,-39,25,4,AM_WITH+10},NO,NO,NO}},
{"Cuerpo robado","Stolen Body",2,2,PF_BURN|PF_FORCE,0,{
 {"baby",AM_BY,-4,15,6,AM_SHOT},{"vegeta",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Puerta a otra dimensión","Door to Another Dimension",2,2,PF_FORCE|PF_DRAIN,0,{
 {"super buu",AM_RIVAL,116,23,0,AM_OPEN},{"gotenks",AM_RIVAL,-51,23,6,AM_WITH+10},NO,NO,NO}},
{"La trampa de Buu","Buu's Trap",2,2,PF_FORCE|PF_LIFE,0,{
 {"*buu gotenks",AM_BY,-4,13,5,AM_SHOT},{"gohan",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"La trampa de Buu","Buu's Trap",2,2,PF_FORCE|PF_LIFE,0,{
 {"*buu gotenks",AM_RIVAL,43,24,0,AM_OPEN},{"piccolo",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Fantasmas robados","Stolen Ghosts",2,2,PF_FORCE|PF_DRAIN,0,{
 {"*buu gotenks",AM_RIVAL,104,26,0,AM_OPEN},{"goku",AM_RIVAL,-39,26,6,AM_WITH+10},NO,NO,NO}},
{"Pendientes en el último segundo","Earrings at the Last Second",2,2,PF_FORCE|PF_LAST,0,{
 {"*buu gohan",AM_RIVAL,82,20,0,AM_WITH},{"goku",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Orgullo a regañadientes","Reluctant Pride",2,2,PF_FORCE|PF_LAST,0,{
 {"*buu gohan",AM_BY,-4,13,6,AM_SHOT},{"vegeta",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Partido de fútbol espacial","Kicked Around",2,2,PF_FORCE|PF_BURN,0,{
 {"*buu gohan",AM_RIVAL,67,24,0,AM_OPEN},{"vegetto",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"El último amigo","The Last Friend",2,2,PF_HEAL|PF_FORCE,0,{
 {"*buu gohan",AM_RIVAL,98,26,0,AM_OPEN},{"satan",AM_RIVAL,-33,26,4,AM_WITH+10},NO,NO,NO}},
{"El héroe robado","The Stolen Hero",2,2,PF_LIFE|PF_FORCE,0,{
 {"*buu absorbed",AM_BY,-4,12,6,AM_SHOT},{"goku",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"El príncipe robado","The Stolen Prince",2,2,PF_LIFE|PF_FORCE,0,{
 {"*buu absorbed",AM_RIVAL,55,23,0,AM_OPEN},{"vegeta",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Rescate dentro de Buu","Rescue Inside Buu",2,2,PF_HEAL|PF_LAST,0,{
 {"*buu absorbed",AM_RIVAL,116,25,0,AM_OPEN},{"gohan",AM_RIVAL,-51,25,4,AM_WITH+10},NO,NO,NO}},
{"Reconoce a tu amigo","Know Your Friend",2,2,PF_HEAL|PF_DRAIN,0,{
 {"*buu absorbed",AM_BY,3,10,0,AM_OPEN},{"satan",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Los saiyans devorados","The Devoured Saiyans",2,2,PF_LIFE|PF_FORCE,0,{
 {"*buu absorbe",AM_RIVAL,98,23,0,AM_OPEN},{"goku",AM_RIVAL,-33,23,6,AM_WITH+10},NO,NO,NO}},
{"Los saiyans devorados","The Devoured Saiyans",2,2,PF_LIFE|PF_FORCE,0,{
 {"*buu absorbe",AM_BY,3,8,0,AM_OPEN},{"vegeta",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Fantasmas robados","Stolen Ghosts",2,2,PF_FORCE|PF_DRAIN,0,{
 {"*buu gotenks",AM_RIVAL,100,20,12,AM_WITH},{"trunks",AM_RIVAL,-100,20,12,AM_SHOT},NO,NO,NO}},
{"Fantasmas robados","Stolen Ghosts",2,2,PF_FORCE|PF_DRAIN,0,{
 {"*buu gotenks",AM_RIVAL,166,21,0,AM_OPEN},{"goten",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"El parásito divino","The Divine Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"*vegetto black",AM_RIVAL,98,24,0,AM_OPEN},{"goku",AM_RIVAL,-33,24,5,AM_WITH+10},NO,NO,NO}},
{"El parásito divino","The Divine Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"*vegetto black",AM_BY,3,9,0,AM_OPEN},{"vegeta",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"El reflejo parásito","The Parasite Reflection",2,2,PF_FORCE|PF_BURN,0,{
 {"*vegetto black",AM_RIVAL,166,18,0,AM_OPEN},{"vegetto",AM_RIVAL,-146,20,1,AM_SHOT},NO,NO,NO}},
{"Dioses corrompidos","Corrupted Gods",2,2,PF_FORCE|PF_BURN,0,{
 {"*vegetto black",AM_BY,-1,7,0,AM_WITH},{"goku black",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Copia de Namek","Copy of Namek",2,2,PF_LIFE|PF_KI,0,{
 {"seven",AM_RIVAL,70,22,0,AM_WITH},{"piccolo",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Tres habilidades robadas","Three Stolen Skills",2,2,PF_LIFE|PF_DRAIN,0,{
 {"seven",AM_BY,-4,15,6,AM_SHOT},{"gohan",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Tres habilidades robadas","Three Stolen Skills",2,2,PF_LIFE|PF_DRAIN,0,{
 {"seven",AM_RIVAL,55,22,0,AM_OPEN},{"17",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Tres habilidades robadas","Three Stolen Skills",2,2,PF_LIFE|PF_DRAIN,0,{
 {"seven",AM_RIVAL,116,24,0,AM_OPEN},{"goku",AM_RIVAL,-51,24,4,AM_WITH+10},NO,NO,NO}},
{"Dos cuerpos, una mente","Two Bodies, One Mind",2,2,PF_FORCE|PF_KI,0,{
 {"androides",AM_RIVAL,122,25,0,AM_OPEN},{"goku",AM_RIVAL,-57,25,5,AM_WITH+10},NO,NO,NO}},
{"Absorción doble","Double Absorption",2,2,PF_LIFE|PF_FORCE,0,{
 {"androides",AM_BY,3,10,0,AM_OPEN},{"cell",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"El terror del futuro","Terror of the Future",2,2,PF_FORCE|PF_BURN,0,{
 {"androides",AM_RIVAL,94,18,11,AM_WITH},{"trunks",AM_RIVAL,-94,18,11,AM_SHOT},NO,NO,NO}},
{"Dos cuerpos, una mente","Two Bodies, One Mind",2,2,PF_HEAL|PF_KI,0,{
 {"androides",AM_RIVAL,160,19,0,AM_OPEN},{"krilin",AM_RIVAL,-140,21,1,AM_SHOT},NO,NO,NO}},
{"Orgullo contra los androides","Pride Against the Androids",2,2,PF_FORCE|PF_BURN,0,{
 {"androides",AM_BY,0,8,0,AM_WITH},{"vegeta",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El dios que ayuda","The God Who Helps",2,2,PF_FORCE|PF_LAST,0,{
 {"goku y shin",AM_BY,3,7,0,AM_OPEN},{"buu",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"El dios que ayuda","The God Who Helps",2,2,PF_FORCE|PF_LAST,0,{
 {"goku y shin",AM_RIVAL,94,19,13,AM_WITH},{"gohan",AM_RIVAL,-94,19,13,AM_SHOT},NO,NO,NO}},
{"Consejo celestial","Celestial Council",2,2,PF_KI|PF_FORCE,0,{
 {"goku y shin",AM_RIVAL,160,20,0,AM_OPEN},{"bills",AM_RIVAL,-140,22,0,AM_SHOT},NO,NO,NO}},
{"Justicia en familia","Justice in the Family",2,2,PF_HEAL|PF_KI,0,{
 {"super great saiyaman",AM_BY,-1,9,0,AM_WITH},{"goten",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Justicia en familia","Justice in the Family",2,2,PF_HEAL|PF_KI,0,{
 {"super great saiyaman",AM_RIVAL,72,24,12,AM_WITH},{"pan",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Policía y superhéroe","Policeman and Superhero",2,2,PF_HEAL|PF_KI,0,{
 {"super great saiyaman",AM_RIVAL,70,21,0,AM_WITH},{"krilin",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"La dragona del mar","Dragon of the Sea",2,2,PF_FORCE|PF_BURN,0,{
 {"oceanus",AM_RIVAL,49,24,0,AM_OPEN},{"goku",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"La dragona del mar","Dragon of the Sea",2,2,PF_FORCE|PF_BURN,0,{
 {"oceanus",AM_RIVAL,110,26,0,AM_OPEN},{"pan",AM_RIVAL,-45,26,6,AM_WITH+10},NO,NO,NO}},
{"Aguas envenenadas","Poisoned Waters",2,2,PF_BURN|PF_DRAIN,0,{
 {"haze",AM_BY,0,6,0,AM_WITH},{"pan",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Aguas envenenadas","Poisoned Waters",2,2,PF_BURN|PF_DRAIN,0,{
 {"haze",AM_RIVAL,72,25,11,AM_WITH},{"goku",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Corriente eléctrica","Electric Current",2,2,PF_BURN|PF_DRAIN,0,{
 {"rage",AM_RIVAL,70,22,2,AM_WITH},{"goku",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Corriente eléctrica","Electric Current",2,2,PF_BURN|PF_DRAIN,0,{
 {"rage",AM_BY,-4,15,5,AM_SHOT},{"pan",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Atrapada en el dragón","Trapped in the Dragon",2,2,PF_FORCE|PF_LAST,0,{
 {"naturon",AM_RIVAL,60,24,11,AM_WITH},{"pan",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Atrapada en el dragón","Trapped in the Dragon",2,2,PF_FORCE|PF_LAST,0,{
 {"naturon",AM_RIVAL,88,21,2,AM_WITH},{"goku",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Hielo de tres estrellas","Three-Star Ice",2,2,PF_DRAIN,0,{
 {"eis",AM_RIVAL,67,24,0,AM_OPEN},{"goku",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Fuego con honor","Fire With Honour",2,2,PF_FORCE|PF_LAST,0,{
 {"neo shenron",AM_BY,-4,15,6,AM_SHOT},{"goku",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"El final de las bolas","The End of the Balls",2,2,PF_FORCE|PF_LAST,0,{
 {"omega",AM_RIVAL,82,21,0,AM_WITH},{"goku",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"El final de las bolas","The End of the Balls",2,2,PF_FORCE|PF_LAST,0,{
 {"omega",AM_BY,-4,14,6,AM_SHOT},{"vegeta",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Más allá del límite","Beyond the Limit",2,2,PF_FORCE|PF_LAST,0,{
 {"goku instinto",AM_RIVAL,166,21,0,AM_OPEN},{"jiren",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"El planeta que respira","The Breathing Planet",2,2,PF_BURN|PF_DRAIN,0,{
 {"goku instinto",AM_RIVAL,48,25,12,AM_WITH},{"moro",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"El Dios que buscaba Beerus","The God Beerus Sought",2,2,PF_FORCE|PF_KI,0,{
 {"goku dios",AM_BY,-4,14,5,AM_SHOT},{"bills",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Fuego divino","Divine Fire",2,2,PF_FORCE|PF_BURN,0,{
 {"goku dios",AM_RIVAL,55,25,0,AM_OPEN},{"broly",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha contra la inmortalidad","Kamehameha Against Immortality",2,2,PF_FORCE|PF_BURN,0,{
 {"goku blue",AM_RIVAL,88,20,12,AM_WITH},{"zamas",AM_RIVAL,-88,20,12,AM_SHOT},NO,NO,NO}},
{"Orgullo contra fuerza","Pride Against Strength",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta blue",AM_RIVAL,55,22,0,AM_OPEN},{"jiren",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Kaioken fulminante","Lightning Kaioken",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku kaioken",AM_RIVAL,82,21,2,AM_WITH},{"nappa",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Los Juegos de Célula","The Cell Games",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan saiyajin 2",AM_RIVAL,88,22,0,AM_WITH},{"cell -vegeta",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Kamehameha a una mano","One-Handed Kamehameha",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan saiyajin 2",AM_BY,-4,15,6,AM_SHOT},{"goku",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Makankosappo de la Bestia","Beast's Special Beam Cannon",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan bestia",AM_RIVAL,100,20,12,AM_WITH},{"cell max",AM_RIVAL,-100,20,12,AM_SHOT},NO,NO,NO}},
{"Héroes contra Cell Max","Heroes Against Cell Max",2,2,PF_FORCE|PF_BURN,0,{
 {"piccolo orange",AM_BY,-4,15,7,AM_SHOT},{"gamma",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Gigantes frente a frente","Giants Face to Face",2,2,PF_FORCE|PF_DRAIN,0,{
 {"piccolo orange",AM_RIVAL,67,22,0,AM_OPEN},{"cell max",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Sacrificio de un superhéroe","A Superhero's Sacrifice",2,2,PF_FORCE|PF_LAST,0,{
 {"gamma",AM_RIVAL,98,24,0,AM_OPEN},{"cell max",AM_RIVAL,-33,24,5,AM_WITH+10},NO,NO,NO}},
{"El arma final","The Final Weapon",2,2,PF_FORCE|PF_BURN,0,{
 {"magenta",AM_RIVAL,54,26,12,AM_WITH},{"cell max",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"Esperanza contra Super Buu","Hope Against Super Buu",2,2,PF_FORCE|PF_KI,0,{
 {"gohan definitivo",AM_RIVAL,82,23,0,AM_WITH},{"gotenks",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Definitivo contra Potara","Ultimate Against Potara",2,2,PF_FORCE|PF_BURN,0,{
 {"gohan definitivo",AM_BY,-4,12,6,AM_SHOT},{"kefla",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Atrapado en la barrera","Caught in the Barrier",2,2,PF_DRAIN|PF_LAST,0,{
 {"gohan definitivo",AM_RIVAL,67,23,0,AM_OPEN},{"dyspo",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Duelo majin a muerte","Majin Duel to the Death",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta majin",AM_RIVAL,88,20,11,AM_WITH},{"goku",AM_RIVAL,-88,20,11,AM_SHOT},NO,NO,NO}},
{"Adiós, hijo","Farewell, My Son",2,2,PF_HEAL|PF_LAST,0,{
 {"vegeta majin",AM_RIVAL,154,21,0,AM_OPEN},{"trunks",AM_RIVAL,-134,23,1,AM_SHOT},NO,NO,NO}},
{"La expiación final","Final Atonement",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta majin",AM_BY,0,6,0,AM_WITH},{"buu",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"La marca de Babidi","Babidi's Mark",2,2,PF_BURN|PF_DRAIN,0,{
 {"vegeta majin",AM_RIVAL,66,25,10,AM_WITH},{"dabura",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Genkidama universal","Universal Spirit Bomb",2,2,PF_FORCE|PF_KI,0,{
 {"kid buu",AM_RIVAL,72,26,11,AM_WITH},{"goku",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Resistir un minuto","Hold Out One Minute",2,2,PF_HEAL|PF_LAST,0,{
 {"kid buu",AM_RIVAL,70,23,2,AM_WITH},{"vegeta",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Choque con el futuro oscuro","Clash With the Dark Future",2,2,PF_BURN|PF_DRAIN,0,{
 {"goku black",AM_BY,0,6,0,AM_WITH},{"trunks",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"La misma cara, otro corazón","Same Face, Another Heart",2,2,PF_FORCE|PF_BURN,0,{
 {"goku black",AM_RIVAL,60,25,11,AM_WITH},{"goku",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Robo de identidad","Stolen Identity",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku black",AM_RIVAL,88,22,2,AM_WITH},{"vegeta",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Ki de otra línea temporal","Ki From Another Timeline",2,2,PF_BURN|PF_KI,0,{
 {"goku black",AM_BY,-4,15,5,AM_SHOT},{"towa",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"La espada de la esperanza","The Sword of Hope",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,98,23,0,AM_OPEN},{"zamas",AM_RIVAL,-33,23,5,AM_WITH+10},NO,NO,NO}},
{"Duelo de Potara","Potara Duel",2,2,PF_FORCE|PF_BURN,0,{
 {"vegetto",AM_RIVAL,154,19,0,AM_OPEN},{"zamas",AM_RIVAL,-134,21,2,AM_SHOT},NO,NO,NO}},
{"Hakai a un traidor","Hakai for a Traitor",2,2,PF_BURN|PF_FORCE,0,{
 {"bills",AM_RIVAL,110,25,0,AM_OPEN},{"zamas",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"Justicia divina","Divine Justice",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,61,25,0,AM_OPEN},{"zamas",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"La batalla definitiva","The Ultimate Battle",2,2,PF_FORCE|PF_DRAIN,0,{
 {"gogeta",AM_BY,0,6,0,AM_WITH},{"broly",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Polvo de estrellas purificador","Purifying Stardust",2,2,PF_FORCE|PF_BURN,0,{
 {"gogeta",AM_RIVAL,48,25,10,AM_WITH},{"janemba",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Big Bang contra el dragón","Big Bang Against the Dragon",2,2,PF_FORCE|PF_DRAIN,0,{
 {"gogeta",AM_RIVAL,76,22,1,AM_WITH},{"shenron",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Caramelo invencible","Invincible Candy",2,2,PF_FORCE|PF_BURN,0,{
 {"vegetto",AM_RIVAL,110,26,0,AM_OPEN},{"buu",AM_RIVAL,-45,26,6,AM_WITH+10},NO,NO,NO}},
{"Hija de la fusión","Daughter of the Fusion",2,2,PF_HEAL|PF_FORCE,0,{
 {"vegetto",AM_BY,3,7,0,AM_OPEN},{"bra",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"El poder de los Potara","Power of the Potara",2,2,PF_FORCE|PF_KI,0,{
 {"vegetto",AM_RIVAL,112,19,12,AM_WITH},{"goku",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"El poder de los Potara","Power of the Potara",2,2,PF_FORCE|PF_KI,0,{
 {"vegetto",AM_RIVAL,148,20,0,AM_OPEN},{"vegeta",AM_RIVAL,-128,22,2,AM_SHOT},NO,NO,NO}},
{"La danza de la fusión","The Fusion Dance",2,2,PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,94,21,11,AM_WITH},{"goku",AM_RIVAL,-94,21,11,AM_SHOT},NO,NO,NO}},
{"La danza de la fusión","The Fusion Dance",2,2,PF_FORCE|PF_KI,0,{
 {"gogeta",AM_RIVAL,160,18,0,AM_OPEN},{"vegeta",AM_RIVAL,-140,20,1,AM_SHOT},NO,NO,NO}},
{"Ataque kamikaze de los fantasmas","Super Ghost Kamikaze Attack",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goten",AM_RIVAL,106,19,13,AM_WITH},{"gotenks",AM_RIVAL,-106,19,13,AM_SHOT},NO,NO,NO}},
{"Ataque kamikaze de los fantasmas","Super Ghost Kamikaze Attack",2,2,PF_FORCE|PF_DRAIN,0,{
 {"trunks",AM_RIVAL,72,26,10,AM_WITH},{"gotenks",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Hermanas en una","Sisters in One",2,2,PF_FORCE|PF_KI,0,{
 {"caulifla",AM_BY,3,10,0,AM_OPEN},{"kefla",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Hermanas en una","Sisters in One",2,2,PF_FORCE|PF_KI,0,{
 {"kale",AM_RIVAL,154,18,0,AM_OPEN},{"kefla",AM_RIVAL,-134,20,2,AM_SHOT},NO,NO,NO}},
{"Final del 22.º Torneo","Final of the 22nd Tournament",2,2,PF_FORCE|PF_BURN,0,{
 {"goku ni",AM_BY,-4,15,5,AM_SHOT},{"tenshinhan",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Puño que atraviesa al demonio","The Fist Through the Demon",2,2,PF_FORCE|PF_LAST,0,{
 {"goku ni",AM_RIVAL,67,22,0,AM_OPEN},{"rey demonio",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"La cueva pirata","The Pirate Cave",2,2,PF_DRAIN,0,{
 {"goku ni",AM_RIVAL,98,24,0,AM_OPEN},{"general blue",AM_RIVAL,-33,24,6,AM_WITH+10},NO,NO,NO}},
{"Puño que atraviesa al demonio","The Fist Through the Demon",2,2,PF_FORCE|PF_LAST,0,{
 {"goku",AM_BY,0,8,0,AM_WITH},{"rey demonio",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Por Krilin","For Krillin",2,2,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,60,27,11,AM_WITH},{"tambourine",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"Venganza en la Torre de Karin","Revenge at Korin Tower",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,88,20,2,AM_WITH},{"tao",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Alumno de Kamisama","Kami's Pupil",2,2,PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,-4,13,5,AM_SHOT},{"kami",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Guardianes del Palacio","Guardians of the Lookout",2,2,PF_HEAL|PF_KI,0,{
 {"piccolo",AM_RIVAL,70,22,1,AM_WITH},{"popo",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Aspirantes al trono de Kami","Rivals for Kami's Throne",2,2,PF_BURN|PF_DRAIN,0,{
 {"kami",AM_BY,3,10,0,AM_OPEN},{"garlic",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Mafuba","Evil Containment Wave",2,2,PF_BURN|PF_DRAIN,0,{
 {"roshi",AM_BY,0,6,0,AM_WITH},{"rey demonio",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Mafuba contra el gris","Containment Wave Against the Gray",2,2,PF_DRAIN,0,{
 {"roshi",AM_RIVAL,66,25,11,AM_WITH},{"jiren",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Mafuba al tramposo","Containment Wave for a Cheat",2,2,PF_BURN|PF_DRAIN,0,{
 {"roshi",AM_RIVAL,94,22,2,AM_WITH},{"frost",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"El viejo y el fénix","The Old Man and the Phoenix",2,2,PF_FORCE|PF_LAST,0,{
 {"roshi",AM_BY,-4,15,5,AM_SHOT},{"ganos",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"A prueba de tentaciones","Proof Against Temptation",2,2,PF_DRAIN,0,{
 {"roshi",AM_RIVAL,49,22,0,AM_OPEN},{"caway",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Tortuga contra Grulla","Turtle Against Crane",2,2,PF_BURN,0,{
 {"roshi",AM_RIVAL,110,24,0,AM_OPEN},{"tao",AM_RIVAL,-45,24,6,AM_WITH+10},NO,NO,NO}},
{"Kikoho hasta el final","Tri-Beam to the End",2,2,PF_FORCE|PF_LAST,0,{
 {"tenshinhan",AM_RIVAL,106,20,11,AM_WITH},{"rey demonio",AM_RIVAL,-106,20,11,AM_SHOT},NO,NO,NO}},
{"El sello original","The First Seal",2,2,PF_BURN|PF_DRAIN,0,{
 {"mutaito",AM_RIVAL,94,23,1,AM_WITH},{"rey demonio",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Problemas en la cueva","Trouble in the Cave",2,2,PF_BURN,0,{
 {"krilin",AM_RIVAL,48,24,12,AM_WITH},{"general blue",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"¡N'cha al príncipe!","N'cha to the Prince!",2,2,PF_FORCE|PF_DRAIN,0,{
 {"arale",AM_BY,-1,7,0,AM_WITH},{"vegeta",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Venganza pingüina","Penguin Revenge",2,2,PF_FORCE|PF_DRAIN,0,{
 {"arale",AM_RIVAL,60,26,11,AM_WITH},{"general blue",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"La niña más fuerte","The Strongest Little Girl",2,2,PF_FORCE|PF_BURN,0,{
 {"arale",AM_RIVAL,88,23,2,AM_WITH},{"freezer",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Batalla de dioses","Battle of Gods",2,2,PF_KI|PF_FORCE,0,{
 {"goku",AM_RIVAL,72,24,10,AM_WITH},{"bills",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Por un pudin","All for a Pudding",2,2,PF_HEAL|PF_DRAIN,0,{
 {"bills",AM_RIVAL,43,23,0,AM_OPEN},{"buu -kid -super",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Rivales eternos","Eternal Rivals",2,2,PF_BURN|PF_FORCE,0,{
 {"bills",AM_RIVAL,104,25,0,AM_OPEN},{"quitela",AM_RIVAL,-39,25,6,AM_WITH+10},NO,NO,NO}},
{"Candidatos a destructor","Candidates for Destroyer",2,2,PF_FORCE|PF_BURN,0,{
 {"bills",AM_BY,3,10,0,AM_OPEN},{"toppo",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Makankosappo decisivo","Decisive Special Beam Cannon",2,2,PF_FORCE|PF_BURN,0,{
 {"raditz",AM_BY,0,6,0,AM_WITH},{"piccolo",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Sacrificio por Gohan","Sacrifice for Gohan",2,2,PF_FORCE|PF_LAST,0,{
 {"nappa",AM_RIVAL,172,19,0,AM_OPEN},{"piccolo",AM_RIVAL,-152,21,2,AM_SHOT},NO,NO,NO}},
{"Kikoho final","Final Tri-Beam",2,2,PF_FORCE|PF_LAST,0,{
 {"nappa",AM_BY,0,8,0,AM_WITH},{"tenshinhan",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Adiós, Ten","Goodbye, Tien",2,2,PF_FORCE|PF_LAST,0,{
 {"nappa",AM_RIVAL,54,27,11,AM_WITH},{"chaoz",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Kienzan a traición","Destructo Disc Ambush",2,2,PF_BURN|PF_DRAIN,0,{
 {"nappa",AM_RIVAL,82,20,2,AM_WITH},{"krilin",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Masenko por el maestro","Masenko for the Master",2,2,PF_FORCE|PF_LAST,0,{
 {"nappa",AM_BY,-4,13,5,AM_SHOT},{"gohan",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Autodestrucción a traición","Treacherous Self-Destruct",2,2,PF_FORCE|PF_DRAIN,0,{
 {"saibaiman",AM_BY,-4,14,6,AM_SHOT},{"yamcha",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Kakusandan vengador","Avenging Scatter Shot",2,2,PF_BURN,0,{
 {"saibaiman",AM_RIVAL,43,25,0,AM_OPEN},{"krilin",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Corte por la espalda","A Cut From Behind",2,2,PF_BURN|PF_DRAIN,0,{
 {"vegeta",AM_RIVAL,154,18,0,AM_OPEN},{"yajirobe",AM_RIVAL,-134,20,0,AM_SHOT},NO,NO,NO}},
{"Cola cortada","The Severed Tail",2,2,PF_BURN,0,{
 {"gohan",AM_RIVAL,100,19,12,AM_WITH},{"yajirobe",AM_RIVAL,-100,19,12,AM_SHOT},NO,NO,NO}},
{"Fuegos artificiales","Fireworks",2,2,PF_BURN,0,{
 {"vegeta",AM_RIVAL,88,22,2,AM_WITH},{"cui",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"La bella y la bestia","Beauty and the Beast",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_BY,-4,15,5,AM_SHOT},{"zarbon",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"La verdad del planeta Vegeta","The Truth of Planet Vegeta",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,43,22,0,AM_OPEN},{"dodoria",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Humillación en Namek","Humiliation on Namek",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,104,24,0,AM_OPEN},{"recoome",AM_RIVAL,-39,24,6,AM_WITH+10},NO,NO,NO}},
{"Cuerpos equivocados","Wrong Bodies",2,2,PF_DRAIN,0,{
 {"vegeta",AM_BY,3,9,0,AM_OPEN},{"ginyu",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Valor infantil","A Child's Courage",2,2,PF_HEAL|PF_LAST,0,{
 {"gohan",AM_RIVAL,116,26,0,AM_OPEN},{"recoome",AM_RIVAL,-51,26,5,AM_WITH+10},NO,NO,NO}},
{"Tiempo detenido","Frozen Time",2,2,PF_DRAIN,0,{
 {"gohan",AM_BY,3,7,0,AM_OPEN},{"guldo",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Tiempo detenido","Frozen Time",2,2,PF_DRAIN,0,{
 {"krilin",AM_BY,-1,7,0,AM_WITH},{"guldo",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"¡Cambio de cuerpo!","Body Change!",2,2,PF_DRAIN|PF_KI,0,{
 {"goku",AM_BY,3,9,0,AM_OPEN},{"ginyu",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Demasiado rápido","Too Fast",2,2,PF_BURN,0,{
 {"goku",AM_RIVAL,100,21,13,AM_WITH},{"jeice",AM_RIVAL,-100,21,13,AM_SHOT},NO,NO,NO}},
{"El más rápido del universo","The Fastest in the Universe",2,2,PF_BURN,0,{
 {"goku",AM_RIVAL,166,18,0,AM_OPEN},{"burter",AM_RIVAL,-146,20,0,AM_SHOT},NO,NO,NO}},
{"Un solo codazo","One Elbow",2,2,PF_FORCE,0,{
 {"goku",AM_BY,-1,7,0,AM_WITH},{"recoome",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Ganar tiempo","Buying Time",2,2,PF_HEAL|PF_LAST,0,{
 {"nail",AM_RIVAL,48,26,12,AM_WITH},{"freezer",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"¡Freezer, no lo hagas!","Frieza, Don't!",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,154,21,0,AM_OPEN},{"krilin",AM_RIVAL,-134,23,0,AM_SHOT},NO,NO,NO}},
{"Rabia infantil","A Child's Rage",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_BY,0,6,0,AM_WITH},{"gohan",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Duelo de segunda forma","Second Form Duel",2,2,PF_BURN,0,{
 {"freezer",AM_RIVAL,66,25,12,AM_WITH},{"piccolo",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Orgullo roto","Broken Pride",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,94,22,0,AM_WITH},{"vegeta",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Cortado en pedazos","Cut to Pieces",2,2,PF_FORCE|PF_DRAIN,0,{
 {"freezer",AM_BY,-4,15,6,AM_SHOT},{"trunks",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"La última rebeldía","The Last Defiance",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,49,22,0,AM_OPEN},{"bardock",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Rabia manipulada","Manipulated Rage",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,110,24,0,AM_OPEN},{"broly",AM_RIVAL,-45,24,4,AM_WITH+10},NO,NO,NO}},
{"Asesino a sueldo","Hired Killer",2,2,PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_BY,3,9,0,AM_OPEN},{"hit",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Un aliado incómodo","An Awkward Ally",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,112,21,13,AM_WITH},{"jiren",AM_RIVAL,-112,21,13,AM_SHOT},NO,NO,NO}},
{"El último cerealiano","The Last Cerealian",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_RIVAL,148,18,0,AM_OPEN},{"granolah",AM_RIVAL,-128,20,0,AM_SHOT},NO,NO,NO}},
{"Sadismo a toda velocidad","Full-Speed Sadism",2,2,PF_BURN|PF_DRAIN,0,{
 {"freezer",AM_BY,-1,7,0,AM_WITH},{"dyspo",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Hakai desviado","Deflected Hakai",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,60,26,12,AM_WITH},{"toppo",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"Pesadilla rosa","Pink Nightmare",2,2,PF_FORCE|PF_LIFE,0,{
 {"freezer",AM_RIVAL,88,23,0,AM_WITH},{"buu",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"El terror del campeón","Terror of the Champion",2,2,PF_HEAL|PF_DRAIN,0,{
 {"freezer",AM_BY,-4,12,6,AM_SHOT},{"satan",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Diez años de entrenamiento","Ten Years of Training",2,2,PF_FORCE|PF_BURN,0,{
 {"black freezer",AM_RIVAL,88,19,13,AM_WITH},{"goku",AM_RIVAL,-88,19,13,AM_SHOT},NO,NO,NO}},
{"Diez años de entrenamiento","Ten Years of Training",2,2,PF_FORCE|PF_BURN,0,{
 {"black freezer",AM_RIVAL,154,20,0,AM_OPEN},{"vegeta",AM_RIVAL,-134,22,0,AM_SHOT},NO,NO,NO}},
{"El más fuerte del universo","Strongest in the Universe",2,2,PF_FORCE|PF_DRAIN,0,{
 {"black freezer",AM_BY,-1,9,0,AM_WITH},{"gas",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"El deseo superado","The Wish Surpassed",2,2,PF_FORCE|PF_DRAIN,0,{
 {"black freezer",AM_RIVAL,66,24,12,AM_WITH},{"granolah",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"La espada que no bastó","The Sword Was Not Enough",2,2,PF_DRAIN,0,{
 {"cold",AM_RIVAL,94,21,0,AM_WITH},{"trunks",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"El hermano olvidado","The Forgotten Brother",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,88,20,12,AM_WITH},{"cooler",AM_RIVAL,-88,20,12,AM_SHOT},NO,NO,NO}},
{"Rescate en Nuevo Namek","Rescue on New Namek",2,2,PF_FORCE|PF_LAST,0,{
 {"metal cooler",AM_RIVAL,76,23,2,AM_WITH},{"vegeta",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Contra la Gran Gete Star","Against the Big Gete Star",2,2,PF_FORCE|PF_KI,0,{
 {"metal cooler",AM_BY,-4,12,5,AM_SHOT},{"goku",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Supernova devuelta","Supernova Returned",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,3,8,0,AM_OPEN},{"cooler",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Poder para mi padre","Power for My Father",2,2,PF_HEAL|PF_LAST,0,{
 {"gohan",AM_BY,0,8,0,AM_WITH},{"cooler",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Makankosappo al escuadrón","Beam Cannon at the Squad",2,2,PF_BURN,0,{
 {"piccolo",AM_RIVAL,98,26,0,AM_OPEN},{"cooler",AM_RIVAL,-33,26,4,AM_WITH+10},NO,NO,NO}},
{"Makankosappo al escuadrón","Beam Cannon at the Squad",2,2,PF_BURN,0,{
 {"piccolo",AM_BY,3,7,0,AM_OPEN},{"salza",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Duelo en el ring de Célula","Duel in the Cell Ring",2,2,PF_FORCE|PF_BURN,0,{
 {"cell -vegeta",AM_RIVAL,160,19,0,AM_OPEN},{"goku",AM_RIVAL,-140,21,2,AM_SHOT},NO,NO,NO}},
{"Final Flash perfecto","Perfect Final Flash",2,2,PF_FORCE|PF_BURN,0,{
 {"cell -vegeta",AM_BY,0,8,0,AM_WITH},{"vegeta",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El futuro que no llegó","The Future That Never Came",2,2,PF_FORCE|PF_BURN,0,{
 {"cell -vegeta",AM_RIVAL,72,27,11,AM_WITH},{"trunks",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"El brazo robado","The Stolen Arm",2,2,PF_LIFE,0,{
 {"cell -vegeta",AM_RIVAL,70,20,2,AM_WITH},{"piccolo",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Kikoho desesperado","Desperate Tri-Beam",2,2,PF_DRAIN|PF_LAST,0,{
 {"cell -vegeta",AM_BY,-4,13,5,AM_SHOT},{"tenshinhan",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Kienzan inútil","A Useless Destructo Disc",2,2,PF_DRAIN|PF_LAST,0,{
 {"cell -vegeta",AM_RIVAL,55,24,0,AM_OPEN},{"krilin",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha del Juego de Célula","Cell Games Kamehameha",2,2,PF_FORCE|PF_LAST,0,{
 {"cell -vegeta",AM_RIVAL,116,26,0,AM_OPEN},{"gohan",AM_RIVAL,-51,26,6,AM_WITH+10},NO,NO,NO}},
{"Banquete perfecto","Perfect Banquet",2,2,PF_LIFE,0,{
 {"cell -vegeta",AM_BY,3,7,0,AM_OPEN},{"buu",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Un truco con cable","All Wires and Tricks",2,2,PF_HEAL|PF_DRAIN,0,{
 {"cell -vegeta",AM_RIVAL,88,19,12,AM_WITH},{"satan",AM_RIVAL,-88,19,12,AM_SHOT},NO,NO,NO}},
{"Autodestrucción fallida","Failed Self-Destruct",2,2,PF_FORCE|PF_LAST,0,{
 {"cell -vegeta",AM_RIVAL,154,20,0,AM_OPEN},{"16",AM_RIVAL,-134,22,2,AM_SHOT},NO,NO,NO}},
{"Generaciones enfrentadas","Clash of Generations",2,2,PF_FORCE|PF_BURN,0,{
 {"cell -vegeta",AM_BY,-1,9,0,AM_WITH},{"gotenks",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"La última lluvia","The Last Rain",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan futuro",AM_RIVAL,66,24,11,AM_WITH},{"17",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"La última lluvia","The Last Rain",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan futuro",AM_RIVAL,94,21,2,AM_WITH},{"18",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"El terror del futuro","Terror of the Future",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_BY,0,8,0,AM_WITH},{"17",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El terror del futuro","Terror of the Future",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,54,27,11,AM_WITH},{"18",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Barrera y orgullo","Barrier and Pride",2,2,PF_FORCE|PF_STOCK,0,{
 {"vegeta",AM_BY,-4,12,7,AM_SHOT},{"17",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"El pacto de los veinte millones","The Twenty Million Deal",2,2,PF_HEAL|PF_KI,0,{
 {"18",AM_RIVAL,116,24,0,AM_OPEN},{"satan",AM_RIVAL,-51,24,4,AM_WITH+10},NO,NO,NO}},
{"Barrera imposible","Impossible Barrier",2,2,PF_HEAL|PF_STOCK,0,{
 {"17",AM_BY,3,9,0,AM_OPEN},{"jiren",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Autodestrucción protectora","Protective Self-Destruct",2,2,PF_FORCE|PF_LAST,0,{
 {"17",AM_RIVAL,88,21,13,AM_WITH},{"toppo",AM_RIVAL,-88,21,13,AM_SHOT},NO,NO,NO}},
{"El amor no puede con todo","Love Cannot Win It All",2,2,PF_BURN,0,{
 {"17",AM_RIVAL,154,18,0,AM_OPEN},{"ribrianne",AM_RIVAL,-134,20,0,AM_SHOT},NO,NO,NO}},
{"Años espiando","Years of Spying",2,2,PF_BURN|PF_KI,0,{
 {"gero",AM_BY,3,10,0,AM_OPEN},{"goku",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"El golpe del androide","The Android's Blow",2,2,PF_LIFE,0,{
 {"gero",AM_RIVAL,88,18,12,AM_WITH},{"yamcha",AM_RIVAL,-88,18,12,AM_SHOT},NO,NO,NO}},
{"El virus del corazón","The Heart Virus",2,2,PF_DRAIN|PF_LIFE,0,{
 {"19",AM_RIVAL,49,23,0,AM_OPEN},{"goku",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Big Bang al androide","Big Bang at the Android",2,2,PF_FORCE|PF_BURN,0,{
 {"19",AM_RIVAL,110,25,0,AM_OPEN},{"vegeta",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"Objetivo: Goku","Target: Goku",2,2,PF_FORCE|PF_BURN,0,{
 {"16",AM_BY,3,10,0,AM_OPEN},{"goku",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Reparado con cariño","Repaired With Care",2,2,PF_HEAL|PF_KI,0,{
 {"16",AM_RIVAL,112,18,13,AM_WITH},{"krilin",AM_RIVAL,-112,18,13,AM_SHOT},NO,NO,NO}},
{"Protector de la naturaleza","Protector of Nature",2,2,PF_HEAL|PF_FORCE,0,{
 {"16",AM_RIVAL,148,19,0,AM_OPEN},{"trunks",AM_RIVAL,-128,21,0,AM_SHOT},NO,NO,NO}},
{"La Genkidama absorbida","The Absorbed Spirit Bomb",2,2,PF_FORCE|PF_KI,0,{
 {"13",AM_BY,0,8,0,AM_WITH},{"goku",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Duelo en la nieve","Duel in the Snow",2,2,PF_BURN,0,{
 {"14 -u",AM_RIVAL,100,21,13,AM_WITH},{"trunks",AM_RIVAL,-100,21,13,AM_SHOT},NO,NO,NO}},
{"Duelo en la nieve","Duel in the Snow",2,2,PF_BURN,0,{
 {"15",AM_RIVAL,88,20,0,AM_WITH},{"vegeta",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Duelo de espadas","Sword Duel",2,2,PF_FORCE|PF_BURN,0,{
 {"gohan",AM_BY,-1,7,0,AM_WITH},{"dabura",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Escupitajo de piedra","Stone Spit",2,2,PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,98,25,0,AM_OPEN},{"dabura",AM_RIVAL,-33,25,6,AM_WITH+10},NO,NO,NO}},
{"Escupitajo de piedra","Stone Spit",2,2,PF_DRAIN,0,{
 {"krilin",AM_RIVAL,49,25,0,AM_OPEN},{"dabura",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Demasiada luz","Too Much Light",2,2,PF_BURN|PF_KI,0,{
 {"goku",AM_RIVAL,60,24,11,AM_WITH},{"yakon",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Gravedad de casa","Home Gravity",2,2,PF_FORCE,0,{
 {"vegeta",AM_BY,3,8,0,AM_OPEN},{"pui",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Revancha del Torneo","Tournament Rematch",2,2,PF_FORCE|PF_LAST,0,{
 {"videl",AM_RIVAL,122,25,0,AM_OPEN},{"spopovich",AM_RIVAL,-57,25,4,AM_WITH+10},NO,NO,NO}},
{"Ki robado","Stolen Energy",2,2,PF_LIFE|PF_BURN,0,{
 {"gohan",AM_BY,3,10,0,AM_OPEN},{"spopovich",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Cortado por la mitad","Cut in Half",2,2,PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,76,20,2,AM_WITH},{"babidi",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Madre y entrenadora","Mother and Trainer",2,2,PF_HEAL|PF_KI,0,{
 {"goten",AM_RIVAL,160,19,0,AM_OPEN},{"milk",AM_RIVAL,-140,21,0,AM_SHOT},NO,NO,NO}},
{"Las chicas del Torneo","The Tournament Girls",2,2,PF_HEAL|PF_KI,0,{
 {"videl",AM_BY,0,8,0,AM_WITH},{"18",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El secreto del Delivery Boy","The Delivery Boy's Secret",2,2,PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,72,27,12,AM_WITH},{"gohan",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"Dos campeones","Two Champions",2,2,PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,70,20,0,AM_WITH},{"goku ni",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Mundos distorsionados","Shattered Dimensions",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,54,25,11,AM_WITH},{"broly super",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"El llanto que lo despertó","The Cry That Woke Him",2,2,PF_FORCE|PF_LAST,0,{
 {"goten",AM_RIVAL,55,24,0,AM_OPEN},{"broly",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Kamehameha de los tres Son","Three Sons' Kamehameha",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,116,26,0,AM_OPEN},{"broly",AM_RIVAL,-51,26,4,AM_WITH+10},NO,NO,NO}},
{"El demonio legendario","The Legendary Demon",2,2,PF_FORCE|PF_LAST,0,{
 {"trunks",AM_RIVAL,172,18,0,AM_OPEN},{"broly",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"Dame tu energía","Give Me Your Energy",2,2,PF_HEAL|PF_LAST,0,{
 {"piccolo",AM_RIVAL,70,21,2,AM_WITH},{"broly",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Valor ante el monstruo","Courage Before the Monster",2,2,PF_HEAL|PF_LAST,0,{
 {"videl",AM_RIVAL,154,20,0,AM_OPEN},{"broly",AM_RIVAL,-134,22,0,AM_SHOT},NO,NO,NO}},
{"¡Truco barato!","Cheap Trick!",2,2,PF_HEAL|PF_DRAIN,0,{
 {"satan",AM_BY,-1,9,0,AM_WITH},{"broly",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Contra el clon","Against the Clone",2,2,PF_FORCE|PF_BURN,0,{
 {"bio broly",AM_BY,0,6,0,AM_WITH},{"18",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Juego dimensional","Dimensional Game",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_BY,-1,7,0,AM_WITH},{"janemba",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Permiso del Otro Mundo","Leave From the Other World",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,98,25,0,AM_OPEN},{"janemba",AM_RIVAL,-33,25,5,AM_WITH+10},NO,NO,NO}},
{"Torbellino de fuego del Más Allá","Burning Afterlife Tornado",2,2,PF_FORCE|PF_BURN,0,{
 {"paikuhan",AM_RIVAL,76,23,2,AM_WITH},{"cell -vegeta",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Orden en el infierno","Order in Hell",2,2,PF_FORCE|PF_BURN,0,{
 {"paikuhan",AM_BY,-4,12,5,AM_SHOT},{"freezer",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Puño del Dragón","Dragon Fist",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,116,24,0,AM_OPEN},{"hildegarn",AM_RIVAL,-51,24,5,AM_WITH+10},NO,NO,NO}},
{"Donuts contra el coloso","Donuts Against the Colossus",2,2,PF_DRAIN,0,{
 {"gotenks",AM_BY,-4,14,7,AM_SHOT},{"hildegarn",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"La espada y el coloso","The Sword and the Colossus",2,2,PF_FORCE|PF_LAST,0,{
 {"trunks",AM_RIVAL,70,23,0,AM_WITH},{"hildegarn",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Despertar del coloso","The Colossus Awakens",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,54,24,11,AM_WITH},{"hildegarn",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha entre mundos","Kamehameha Between Worlds",2,2,PF_HEAL|PF_FORCE,0,{
 {"goku",AM_BY,-1,7,0,AM_WITH},{"bojack",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"La ira contra los piratas","Rage Against the Pirates",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,-4,14,5,AM_SHOT},{"bojack",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Espada contra piratas","Sword Against Pirates",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_BY,3,10,0,AM_OPEN},{"bojack",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Espada contra piratas","Sword Against Pirates",2,2,PF_FORCE|PF_BURN,0,{
 {"trunks",AM_RIVAL,88,18,13,AM_WITH},{"kogu",AM_RIVAL,-88,18,13,AM_SHOT},NO,NO,NO}},
{"El falso Super Saiyan","The False Super Saiyan",2,2,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,49,23,0,AM_OPEN},{"slug",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Sangre namek corrupta","Corrupt Namekian Blood",2,2,PF_FORCE|PF_LIFE,0,{
 {"piccolo",AM_RIVAL,82,22,1,AM_WITH},{"slug",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"El silbido que lo derrota","The Whistle That Beats Him",2,2,PF_DRAIN,0,{
 {"gohan",AM_RIVAL,166,21,0,AM_OPEN},{"slug",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"El cuerpo más fuerte","The Strongest Body",2,2,PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,112,18,11,AM_WITH},{"wheelo",AM_RIVAL,-112,18,11,AM_SHOT},NO,NO,NO}},
{"El más fuerte del mundo","The World's Strongest",2,2,PF_FORCE|PF_BURN,0,{
 {"roshi",AM_RIVAL,48,25,11,AM_WITH},{"wheelo",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Control mental","Mind Control",2,2,PF_DRAIN,0,{
 {"piccolo",AM_BY,3,9,0,AM_OPEN},{"wheelo",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Rescate de Gohan","Gohan's Rescue",2,2,PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,60,27,10,AM_WITH},{"garlic",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"Poder oculto","Hidden Power",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,61,22,0,AM_OPEN},{"garlic",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Rencor de demonios","Demon Grudge",2,2,PF_FORCE|PF_BURN,0,{
 {"piccolo",AM_BY,-1,7,0,AM_WITH},{"garlic",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"El Árbol del Poder","The Tree of Might",2,2,PF_LIFE|PF_KI,0,{
 {"piccolo",AM_RIVAL,48,26,10,AM_WITH},{"turles",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"El nieto saiyan","The Saiyan Nephew",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,94,21,12,AM_WITH},{"turles",AM_RIVAL,-94,21,12,AM_SHOT},NO,NO,NO}},
{"Nacidos del rencor","Born of a Grudge",2,2,PF_FORCE|PF_BURN,0,{
 {"goku",AM_RIVAL,100,18,13,AM_WITH},{"lychee",AM_RIVAL,-100,18,13,AM_SHOT},NO,NO,NO}},
{"Kamehameha contra el odio","Kamehameha Against Hate",2,2,PF_FORCE|PF_LAST,0,{
 {"goku",AM_RIVAL,166,19,0,AM_OPEN},{"hatchiyack",AM_RIVAL,-146,21,0,AM_SHOT},NO,NO,NO}},
{"El pecado de los saiyans","Sin of the Saiyans",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,67,24,0,AM_OPEN},{"hatchiyack",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"El Puño del Dragón","The Dragon Fist",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,48,27,12,AM_WITH},{"shenron",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Orgullo contra las sombras","Pride Against the Shadows",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_BY,3,7,0,AM_OPEN},{"shenron",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Lágrimas del abuelo","Grandpa's Tears",2,2,PF_HEAL|PF_LAST,0,{
 {"pan",AM_RIVAL,60,25,11,AM_WITH},{"shenron",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Puño perforador","Piercing Fist",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_RIVAL,61,24,0,AM_OPEN},{"super 17",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Orgullo ante la absorción","Pride Against Absorption",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_BY,-1,9,0,AM_WITH},{"super 17",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Genkidama saiyan","Saiyan Spirit Bomb",2,2,PF_FORCE|PF_KI,0,{
 {"goku",AM_BY,3,7,0,AM_OPEN},{"baby",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Parásito tsufuru","Tuffle Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"trunks",AM_RIVAL,76,21,2,AM_WITH},{"baby",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Parásito tsufuru","Tuffle Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"gohan",AM_RIVAL,60,26,10,AM_WITH},{"baby",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"Parásito tsufuru","Tuffle Parasite",2,2,PF_LIFE|PF_BURN,0,{
 {"goten",AM_RIVAL,88,23,1,AM_WITH},{"baby",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"¡Conviértete en caramelo!","Turn Into Candy!",2,2,PF_FORCE|PF_LIFE,0,{
 {"uub",AM_RIVAL,172,18,0,AM_OPEN},{"baby",AM_RIVAL,-152,20,2,AM_SHOT},NO,NO,NO}},
{"Devuélveme al abuelo","Give Grandpa Back",2,2,PF_FORCE|PF_LAST,0,{
 {"pan",AM_BY,-1,7,0,AM_WITH},{"baby",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Prisión de metal","Metal Prison",2,2,PF_DRAIN,0,{
 {"goku",AM_BY,-4,14,6,AM_SHOT},{"rilld",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Prisión de metal","Metal Prison",2,2,PF_DRAIN,0,{
 {"trunks",AM_RIVAL,160,21,0,AM_OPEN},{"rilld",AM_RIVAL,-140,23,2,AM_SHOT},NO,NO,NO}},
{"La muñeca de Luud","Luud's Doll",2,2,PF_FORCE|PF_LAST,0,{
 {"pan",AM_BY,-4,12,5,AM_SHOT},{"luud",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Punto débil encontrado","Weak Point Found",2,2,PF_FORCE|PF_DRAIN,0,{
 {"trunks",AM_RIVAL,72,25,11,AM_WITH},{"luud",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Nuevo rival","A New Rival",2,2,PF_FORCE|PF_BURN,0,{
 {"uub",AM_RIVAL,98,25,0,AM_OPEN},{"vegeta",AM_RIVAL,-33,25,6,AM_WITH+10},NO,NO,NO}},
{"Tarde de parque prometida","The Promised Park Trip",2,2,PF_KI,0,{
 {"vegeta",AM_RIVAL,55,22,0,AM_OPEN},{"goten",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Los rivales de Goku","Goku's Rivals",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,116,24,0,AM_OPEN},{"piccolo",AM_RIVAL,-51,24,6,AM_WITH+10},NO,NO,NO}},
{"El orgullo y la mentira","Pride and the Lie",2,2,PF_HEAL|PF_DRAIN,0,{
 {"vegeta",AM_BY,3,9,0,AM_OPEN},{"satan",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Príncipe y soldado","Prince and Soldier",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,88,21,12,AM_WITH},{"bardock",AM_RIVAL,-88,21,12,AM_SHOT},NO,NO,NO}},
{"Tiempo contra orgullo","Time Against Pride",2,2,PF_FORCE|PF_DRAIN,0,{
 {"vegeta",AM_RIVAL,154,18,0,AM_OPEN},{"hit",AM_RIVAL,-134,20,2,AM_SHOT},NO,NO,NO}},
{"Impostor descubierto","Impostor Unmasked",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_BY,-1,7,0,AM_WITH},{"frost",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Blue contra Potara","Blue Against Potara",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,66,26,11,AM_WITH},{"kefla",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Aguja envenenada","Poisoned Needle",2,2,PF_BURN|PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,122,26,0,AM_OPEN},{"frost",AM_RIVAL,-57,26,6,AM_WITH+10},NO,NO,NO}},
{"Defensa imposible","Impossible Defence",2,2,PF_HEAL|PF_LAST,0,{
 {"piccolo",AM_BY,3,7,0,AM_OPEN},{"jiren",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Más rápido que el tiempo","Faster Than Time",2,2,PF_FORCE|PF_DRAIN,0,{
 {"hit",AM_RIVAL,154,19,0,AM_OPEN},{"dyspo",AM_RIVAL,-134,21,1,AM_SHOT},NO,NO,NO}},
{"Contrato con un dios","Contract With a God",2,2,PF_FORCE|PF_BURN,0,{
 {"hit",AM_BY,0,8,0,AM_WITH},{"bills",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El campeón de Champa","Champa's Champion",2,2,PF_FORCE|PF_KI,0,{
 {"champa",AM_RIVAL,106,21,11,AM_WITH},{"hit",AM_RIVAL,-106,21,11,AM_SHOT},NO,NO,NO}},
{"Reclutas del Universo 6","Universe 6 Recruits",2,2,PF_KI,0,{
 {"champa",AM_RIVAL,172,18,0,AM_OPEN},{"cabba",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"Trampa de Champa","Champa's Trick",2,2,PF_BURN,0,{
 {"champa",AM_BY,-1,7,0,AM_WITH},{"frost",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"El dios y su campeón","The God and His Champion",2,2,PF_FORCE|PF_KI,0,{
 {"vermoud",AM_BY,-4,14,5,AM_SHOT},{"jiren",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"El sucesor","The Successor",2,2,PF_FORCE|PF_BURN,0,{
 {"vermoud",AM_RIVAL,55,25,0,AM_OPEN},{"toppo",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Formación de las Tropas","Trooper Formation",2,2,PF_HEAL|PF_FORCE,0,{
 {"kahseral",AM_RIVAL,106,18,13,AM_WITH},{"cocotte",AM_RIVAL,-106,18,13,AM_SHOT},NO,NO,NO}},
{"Formación de las Tropas","Trooper Formation",2,2,PF_HEAL|PF_FORCE,0,{
 {"kunshi",AM_RIVAL,67,23,0,AM_OPEN},{"cocotte",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Formación de las Tropas","Trooper Formation",2,2,PF_BURN|PF_FORCE,0,{
 {"kunshi",AM_RIVAL,98,25,0,AM_OPEN},{"tupper",AM_RIVAL,-33,25,5,AM_WITH+10},NO,NO,NO}},
{"Formación de las Tropas","Trooper Formation",2,2,PF_BURN|PF_FORCE,0,{
 {"vewon",AM_RIVAL,49,25,0,AM_OPEN},{"kettle",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"El golpe que lo hizo gigante","The Blow That Made a Giant",2,2,PF_FORCE|PF_DRAIN,0,{
 {"goku",AM_BY,3,9,0,AM_OPEN},{"bergamo",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Combate a ciegas","Blind Fight",2,2,PF_BURN|PF_LAST,0,{
 {"gohan",AM_BY,-1,9,0,AM_WITH},{"lavender",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Patada invisible","Invisible Kick",2,2,PF_BURN|PF_HEAL,0,{
 {"buu",AM_BY,3,7,0,AM_OPEN},{"basil",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Belleza transformada","Beauty Transformed",2,2,PF_HEAL|PF_FORCE,0,{
 {"brianne",AM_BY,-1,9,0,AM_WITH},{"ribrianne",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Ingeniería del Universo 3","Universe 3 Engineering",2,2,PF_FORCE|PF_KI,0,{
 {"paparoni",AM_BY,-4,12,7,AM_SHOT},{"koitsukai",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Ingeniería del Universo 3","Universe 3 Engineering",2,2,PF_FORCE|PF_KI,0,{
 {"koitsukai",AM_BY,3,8,0,AM_OPEN},{"panca",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Ingeniería del Universo 3","Universe 3 Engineering",2,2,PF_FORCE|PF_KI,0,{
 {"koitsukai",AM_RIVAL,100,20,12,AM_WITH},{"bollarator",AM_RIVAL,-100,20,12,AM_SHOT},NO,NO,NO}},
{"Fusión de último recurso","Last-Resort Fusion",2,2,PF_FORCE|PF_LAST,0,{
 {"paparoni",AM_BY,3,10,0,AM_OPEN},{"anilaza",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Todo el Universo 7 a una","All of Universe 7 as One",2,2,PF_FORCE|PF_KI,0,{
 {"goku",AM_RIVAL,172,18,0,AM_OPEN},{"anilaza",AM_RIVAL,-152,20,0,AM_SHOT},NO,NO,NO}},
{"Duelo de honor","Duel of Honour",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_RIVAL,70,21,1,AM_WITH},{"obuni",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Guerreros del Universo 10","Warriors of Universe 10",2,2,PF_KI,0,{
 {"obuni",AM_BY,-4,14,7,AM_SHOT},{"rubalt",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Fuerza del Universo 10","Strength of Universe 10",2,2,PF_FORCE,0,{
 {"murichim",AM_RIVAL,60,27,10,AM_WITH},{"napapa",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"El guerrero invisible","The Unseen Warrior",2,2,PF_DRAIN,0,{
 {"quitela",AM_BY,0,6,0,AM_WITH},{"damom",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"El guerrero invisible","The Unseen Warrior",2,2,PF_DRAIN,0,{
 {"quitela",AM_RIVAL,72,25,12,AM_WITH},{"gamisaras",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"La trampa de Quitela","Quitela's Trap",2,2,PF_BURN|PF_DRAIN,0,{
 {"quitela",AM_RIVAL,70,22,0,AM_WITH},{"ganos",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"La trampa de Quitela","Quitela's Trap",2,2,PF_BURN|PF_DRAIN,0,{
 {"quitela",AM_BY,-4,15,6,AM_SHOT},{"caway",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Golpes invisibles","Unseen Blows",2,2,PF_DRAIN,0,{
 {"piccolo",AM_RIVAL,55,22,0,AM_OPEN},{"gamisaras",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Energía devorada","Devoured Energy",2,2,PF_LIFE|PF_BURN,0,{
 {"moro",AM_BY,-1,7,0,AM_WITH},{"goku",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Fisión espiritual","Spirit Fission",2,2,PF_BURN|PF_DRAIN,0,{
 {"moro",AM_RIVAL,72,26,11,AM_WITH},{"vegeta",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"El poder prohibido del ángel","The Angel's Forbidden Power",2,2,PF_BURN|PF_DRAIN,0,{
 {"moro",AM_RIVAL,70,23,2,AM_WITH},{"merus",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"El sello del Gran Kaio","Seal of the Grand Kai",2,2,PF_LIFE|PF_BURN,0,{
 {"moro",AM_BY,-4,12,5,AM_SHOT},{"buu",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Namek arrasado","Namek Laid Waste",2,2,PF_LIFE|PF_LAST,0,{
 {"moro",AM_RIVAL,55,23,0,AM_OPEN},{"piccolo",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Entrenamiento en Yardrat","Yardrat Training",2,2,PF_FORCE|PF_KI,0,{
 {"vegeta",AM_BY,0,8,0,AM_WITH},{"merus",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Rencor de Cereal","Grudge of Cereal",2,2,PF_FORCE|PF_LAST,0,{
 {"granolah",AM_RIVAL,154,19,0,AM_OPEN},{"macki",AM_RIVAL,-134,21,2,AM_SHOT},NO,NO,NO}},
{"Deuda de cuarenta años","A Forty-Year Debt",2,2,PF_HEAL|PF_FORCE,0,{
 {"granolah",AM_BY,0,8,0,AM_WITH},{"bardock",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El grito de Bardock","Bardock's Cry",2,2,PF_FORCE|PF_LAST,0,{
 {"gas",AM_BY,-1,9,0,AM_WITH},{"bardock",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Persecución entre planetas","Chase Across Planets",2,2,PF_FORCE|PF_DRAIN,0,{
 {"gas",AM_RIVAL,72,24,12,AM_WITH},{"goku",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Deseo sin límite","Limitless Wish",2,2,PF_FORCE|PF_BURN,0,{
 {"gas",AM_RIVAL,70,21,0,AM_WITH},{"vegeta",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Escolta en el Mundo Demonio","Demon Realm Escort",2,2,PF_KI,0,{
 {"glorio",AM_BY,0,8,0,AM_WITH},{"piccolo",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"La caída del Rey Demonio","Fall of the Demon King",2,2,PF_FORCE|PF_LAST,0,{
 {"gomah",AM_RIVAL,160,21,0,AM_OPEN},{"goku",AM_RIVAL,-140,23,2,AM_SHOT},NO,NO,NO}},
{"La caída del Rey Demonio","Fall of the Demon King",2,2,PF_FORCE|PF_LAST,0,{
 {"gomah",AM_BY,0,6,0,AM_WITH},{"vegeta",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Golpe en la nuca","A Blow to the Nape",2,2,PF_DRAIN,0,{
 {"gomah",AM_RIVAL,72,25,11,AM_WITH},{"piccolo",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Prueba para un príncipe","A Trial for a Prince",2,2,PF_FORCE|PF_KI,0,{
 {"tamagami",AM_BY,-1,9,0,AM_WITH},{"vegeta",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Bola de tres ojos","The Demon Dragon Ball",2,2,PF_KI,0,{
 {"tamagami",AM_RIVAL,60,24,11,AM_WITH},{"glorio",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Saiyans malignos","Evil Saiyans",2,2,PF_FORCE|PF_LAST,0,{
 {"cumber",AM_RIVAL,106,19,13,AM_WITH},{"broly",AM_RIVAL,-106,19,13,AM_SHOT},NO,NO,NO}},
{"El Planeta Prisión","The Prison Planet",2,2,PF_FORCE|PF_DRAIN,0,{
 {"cumber",AM_RIVAL,172,20,0,AM_OPEN},{"fuu",AM_RIVAL,-152,22,0,AM_SHOT},NO,NO,NO}},
{"Experimento saiyan","Saiyan Experiment",2,2,PF_FORCE|PF_KI,0,{
 {"fuu",AM_BY,-4,15,6,AM_SHOT},{"goku",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Gravedad contra fuerza","Gravity Against Strength",2,2,PF_FORCE|PF_BURN,0,{
 {"hearts",AM_RIVAL,54,24,12,AM_WITH},{"jiren",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Matadioses contra fusión","Godslayer Against Fusion",2,2,PF_FORCE|PF_LAST,0,{
 {"hearts",AM_RIVAL,82,21,0,AM_WITH},{"gogeta",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"El guerrero más fuerte de la historia","Strongest Warrior in History",2,2,PF_FORCE|PF_BURN,0,{
 {"mira",AM_BY,-1,9,0,AM_WITH},{"goku",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Poder reforzado","Villainous Mode",2,2,PF_FORCE|PF_LAST,0,{
 {"mira",AM_RIVAL,48,24,10,AM_WITH},{"broly",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Poder reforzado","Villainous Mode",2,2,PF_FORCE|PF_LAST,0,{
 {"towa",AM_RIVAL,76,21,1,AM_WITH},{"broly",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Magia del infierno","Magic of Hell",2,2,PF_BURN|PF_DRAIN,0,{
 {"towa",AM_BY,-4,14,7,AM_SHOT},{"janemba",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Dos eras legendarias","Two Legendary Eras",2,2,PF_FORCE|PF_LAST,0,{
 {"shallot",AM_RIVAL,66,27,10,AM_WITH},{"broly",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"El trono de Sadala","The Throne of Sadala",2,2,PF_FORCE|PF_BURN,0,{
 {"rey sadala",AM_RIVAL,172,18,0,AM_OPEN},{"pepino",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"Sangre de los primeros saiyans","Blood of the First Saiyans",2,2,PF_FORCE|PF_LAST,0,{
 {"rey sadala",AM_BY,-1,7,0,AM_WITH},{"goku",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Contra los namek del Universo 6","Against Universe 6's Namekians",2,2,PF_FORCE|PF_LAST,0,{
 {"saonel",AM_BY,3,10,0,AM_OPEN},{"gohan",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"El príncipe y el exiliado","The Prince and the Exile",2,2,PF_FORCE|PF_LAST,0,{
 {"kid vegeta",AM_BY,3,7,0,AM_OPEN},{"kid broly",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Visita a Vampa","A Visit to Vampa",2,2,PF_HEAL|PF_KI,0,{
 {"cheelai",AM_BY,-4,15,7,AM_SHOT},{"goku",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Visita a Vampa","A Visit to Vampa",2,2,PF_BURN,0,{
 {"cheelai",AM_RIVAL,55,22,0,AM_OPEN},{"vegeta",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Colmillo del Lobo a la Grulla","Wolf Fang at the Crane",2,2,PF_BURN,0,{
 {"yamcha",AM_BY,-4,13,6,AM_SHOT},{"tao",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Drenado en la ciudad","Drained in the City",2,2,PF_LIFE,0,{
 {"yamcha",AM_RIVAL,67,24,0,AM_OPEN},{"19",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Alumnos de King Kai","King Kai's Pupils",2,2,PF_KI|PF_HEAL,0,{
 {"king kai",AM_BY,-1,9,0,AM_WITH},{"yamcha",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Alumnos de King Kai","King Kai's Pupils",2,2,PF_KI|PF_HEAL,0,{
 {"king kai",AM_RIVAL,54,24,11,AM_WITH},{"tenshinhan",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Alumnos de King Kai","King Kai's Pupils",2,2,PF_KI|PF_HEAL,0,{
 {"king kai",AM_RIVAL,82,21,2,AM_WITH},{"piccolo",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"¡No en mi planeta!","Not on My Planet!",2,2,PF_KI|PF_DRAIN,0,{
 {"king kai",AM_BY,-4,14,5,AM_SHOT},{"vegeta",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"¡No en mi planeta!","Not on My Planet!",2,2,PF_FORCE|PF_DRAIN,0,{
 {"king kai",AM_RIVAL,67,25,0,AM_OPEN},{"cell -vegeta",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Cita en el Otro Mundo","Meeting in the Other World",2,2,PF_FORCE|PF_KI,0,{
 {"paikuhan",AM_RIVAL,98,23,0,AM_OPEN},{"gohan",AM_RIVAL,-33,23,6,AM_WITH+10},NO,NO,NO}},
{"Rivales de Goku en el Más Allá","Goku's Rivals in the Afterlife",2,2,PF_FORCE|PF_BURN,0,{
 {"paikuhan",AM_BY,3,8,0,AM_OPEN},{"vegeta",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Cazadores de namekianos","Namekian Hunters",2,2,PF_BURN|PF_DRAIN,0,{
 {"nail",AM_RIVAL,160,20,0,AM_OPEN},{"dodoria",AM_RIVAL,-140,22,1,AM_SHOT},NO,NO,NO}},
{"Mensaje para Porunga","A Message for Porunga",2,2,PF_HEAL|PF_KI,0,{
 {"nail",AM_BY,-1,9,0,AM_WITH},{"gohan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Mensaje para Porunga","A Message for Porunga",2,2,PF_HEAL|PF_KI,0,{
 {"nail",AM_RIVAL,72,24,10,AM_WITH},{"krilin",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"El nombre que perdura","The Name That Lives On",2,2,PF_HEAL|PF_FORCE,0,{
 {"abuelo gohan",AM_BY,-1,7,0,AM_WITH},{"gohan",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Combate en casa de Baba","Fight at Baba's Palace",2,2,PF_BURN,0,{
 {"abuelo gohan",AM_RIVAL,54,26,12,AM_WITH},{"devilman",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"Suegros ausentes","Absent In-Laws",2,2,PF_HEAL|PF_KI,0,{
 {"abuelo gohan",AM_RIVAL,82,23,0,AM_WITH},{"milk",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Agua para la aldea","Water for the Village",2,2,PF_HEAL|PF_KI,0,{
 {"nam",AM_BY,-4,12,6,AM_SHOT},{"krilin",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Agua para la aldea","Water for the Village",2,2,PF_HEAL|PF_KI,0,{
 {"nam",AM_RIVAL,67,23,0,AM_OPEN},{"roshi",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Salto cruzado","Crossed Leap",2,2,PF_BURN,0,{
 {"nam",AM_RIVAL,98,25,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-33,25,4,AM_WITH+10},NO,NO,NO}},
{"Rayo del corazón puro","Devilmite Beam",2,2,PF_FORCE|PF_BURN,0,{
 {"devilman",AM_RIVAL,94,21,12,AM_WITH},{"krilin",AM_RIVAL,-94,21,12,AM_SHOT},NO,NO,NO}},
{"Rayo del corazón puro","Devilmite Beam",2,2,PF_FORCE|PF_BURN,0,{
 {"devilman",AM_RIVAL,160,18,0,AM_OPEN},{"roshi",AM_RIVAL,-140,20,2,AM_SHOT},NO,NO,NO}},
{"Rayo del corazón impuro","Impure Heart Beam",2,2,PF_FORCE|PF_BURN,0,{
 {"devilman",AM_BY,-1,7,0,AM_WITH},{"buu",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Saiyans sin piedad","Merciless Saiyans",2,2,PF_BURN,0,{
 {"fasha",AM_RIVAL,67,24,0,AM_OPEN},{"turles",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Compañeras de escuadrón","Squad Sisters",2,2,PF_HEAL|PF_KI,0,{
 {"fasha",AM_RIVAL,98,26,0,AM_OPEN},{"gine",AM_RIVAL,-33,26,6,AM_WITH+10},NO,NO,NO}},
{"Conquista planetaria","Planetary Conquest",2,2,PF_FORCE,0,{
 {"fasha",AM_BY,3,7,0,AM_OPEN},{"nappa",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Conquista planetaria","Planetary Conquest",2,2,PF_FORCE,0,{
 {"fasha",AM_RIVAL,100,19,12,AM_WITH},{"vegeta",AM_RIVAL,-100,19,12,AM_SHOT},NO,NO,NO}},
{"Amigos de Bardock","Bardock's Friends",2,2,PF_HEAL|PF_KI,0,{
 {"toma",AM_BY,3,9,0,AM_OPEN},{"gine",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"El planeta Meat","Planet Meat",2,2,PF_FORCE|PF_LAST,0,{
 {"toma",AM_RIVAL,112,21,11,AM_WITH},{"freezer",AM_RIVAL,-112,21,11,AM_SHOT},NO,NO,NO}},
{"Emboscada en Meat","Ambush on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"toma",AM_RIVAL,148,18,0,AM_OPEN},{"dodoria",AM_RIVAL,-128,20,1,AM_SHOT},NO,NO,NO}},
{"Tropa de clase baja","Low-Class Squad",2,2,PF_FORCE,0,{
 {"toma",AM_BY,-1,7,0,AM_WITH},{"raditz",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Emboscada en Meat","Ambush on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"tora",AM_RIVAL,60,26,10,AM_WITH},{"fasha",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"Emboscada en Meat","Ambush on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"tora",AM_RIVAL,88,23,1,AM_WITH},{"dodoria",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Fuerza de asalto saiyan","Saiyan Strike Force",2,2,PF_FORCE,0,{
 {"borgos",AM_RIVAL,112,18,13,AM_WITH},{"tora",AM_RIVAL,-112,18,13,AM_SHOT},NO,NO,NO}},
{"Los gigantes saiyans","The Saiyan Giants",2,2,PF_FORCE,0,{
 {"borgos",AM_RIVAL,148,19,0,AM_OPEN},{"nappa",AM_RIVAL,-128,21,0,AM_SHOT},NO,NO,NO}},
{"Hombro con hombro","Shoulder to Shoulder",2,2,PF_FORCE|PF_HEAL,0,{
 {"pumbukin",AM_RIVAL,49,24,0,AM_OPEN},{"tottepo",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI|PF_LAST,0,{
 {"pumbukin",AM_RIVAL,110,26,0,AM_OPEN},{"bardock",AM_RIVAL,-45,26,6,AM_WITH+10},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI|PF_LAST,0,{
 {"tottepo",AM_RIVAL,61,22,0,AM_OPEN},{"bardock",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI,0,{
 {"pumbukin",AM_RIVAL,112,19,12,AM_WITH},{"toma",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI,0,{
 {"tottepo",AM_BY,3,9,0,AM_OPEN},{"toma",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Emboscada en Meat","Ambush on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"pumbukin",AM_BY,-1,9,0,AM_WITH},{"dodoria",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Emboscada en Meat","Ambush on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"tottepo",AM_RIVAL,160,18,0,AM_OPEN},{"dodoria",AM_RIVAL,-140,20,1,AM_SHOT},NO,NO,NO}},
{"Un paso en falso","One False Step",2,2,PF_BURN,0,{
 {"appule",AM_RIVAL,106,19,13,AM_WITH},{"vegeta",AM_RIVAL,-106,19,13,AM_SHOT},NO,NO,NO}},
{"Patrulla de Namek","Namek Patrol",2,2,PF_KI,0,{
 {"appule",AM_RIVAL,172,20,0,AM_OPEN},{"raspberry",AM_RIVAL,-152,22,0,AM_SHOT},NO,NO,NO}},
{"Patrulla de Namek","Namek Patrol",2,2,PF_KI,0,{
 {"appule",AM_BY,-1,9,0,AM_WITH},{"cui",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Tropas de asalto","Assault Troops",2,2,PF_BURN,0,{
 {"raspberry",AM_RIVAL,94,18,13,AM_WITH},{"flayk",AM_RIVAL,-94,18,13,AM_SHOT},NO,NO,NO}},
{"Tropas de asalto","Assault Troops",2,2,PF_BURN,0,{
 {"raspberry",AM_RIVAL,160,19,0,AM_OPEN},{"freezer",AM_RIVAL,-140,21,0,AM_SHOT},NO,NO,NO}},
{"Tropas de asalto","Assault Troops",2,2,PF_BURN,0,{
 {"flayk",AM_RIVAL,66,26,11,AM_WITH},{"freezer",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Traición en Namek","Treason on Namek",2,2,PF_BURN,0,{
 {"flayk",AM_RIVAL,94,23,2,AM_WITH},{"vegeta",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Rivales del cuartel","Barracks Rivals",2,2,PF_KI,0,{
 {"flayk",AM_BY,-4,12,5,AM_SHOT},{"cui",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Hilos de energía","Psycho Threads",2,2,PF_DRAIN,0,{
 {"zangya",AM_BY,3,8,0,AM_OPEN},{"gohan",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Hilos de energía","Psycho Threads",2,2,PF_DRAIN,0,{
 {"zangya",AM_RIVAL,100,20,13,AM_WITH},{"trunks",AM_RIVAL,-100,20,13,AM_SHOT},NO,NO,NO}},
{"Belleza peligrosa","Dangerous Beauty",2,2,PF_BURN,0,{
 {"zangya",AM_RIVAL,166,21,0,AM_OPEN},{"krilin",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Los cuatro de Hera","The Hera Four",2,2,PF_BURN,0,{
 {"bujin",AM_RIVAL,82,23,1,AM_WITH},{"kogu",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Los cuatro de Hera","The Hera Four",2,2,PF_BURN,0,{
 {"bido",AM_RIVAL,66,24,12,AM_WITH},{"kogu",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Atrapado por los hilos","Caught in the Threads",2,2,PF_DRAIN,0,{
 {"bujin",AM_RIVAL,67,23,0,AM_OPEN},{"gohan",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Atrapado por los hilos","Caught in the Threads",2,2,PF_DRAIN,0,{
 {"bido",AM_BY,-4,14,6,AM_SHOT},{"gohan",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Espada de otra galaxia","Sword From Another Galaxy",2,2,PF_FORCE,0,{
 {"kogu",AM_RIVAL,49,25,0,AM_OPEN},{"goku",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Un amigo de la ocarina","A Friend of the Ocarina",2,2,PF_HEAL|PF_KI,0,{
 {"minotia",AM_RIVAL,82,20,0,AM_WITH},{"gohan",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Un amigo de la ocarina","A Friend of the Ocarina",2,2,PF_HEAL|PF_KI,0,{
 {"minotia",AM_BY,-4,13,6,AM_SHOT},{"goten",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Melodía del héroe","The Hero's Melody",2,2,PF_HEAL|PF_FORCE,0,{
 {"tapion",AM_RIVAL,94,22,2,AM_WITH},{"gohan",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Melodía del héroe","The Hero's Melody",2,2,PF_HEAL|PF_FORCE,0,{
 {"tapion",AM_BY,-4,15,5,AM_SHOT},{"goku",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"El látigo de Mucchi","Mutchy's Whip",2,2,PF_BURN,0,{
 {"mucchi",AM_RIVAL,49,22,0,AM_OPEN},{"goku",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Espada contra látigo","Sword Against Whip",2,2,PF_FORCE|PF_BURN,0,{
 {"mucchi",AM_RIVAL,110,24,0,AM_OPEN},{"trunks",AM_RIVAL,-45,24,6,AM_WITH+10},NO,NO,NO}},
{"Convertida en muñeca","Turned Into a Doll",2,2,PF_DRAIN,0,{
 {"mucchi",AM_BY,3,9,0,AM_OPEN},{"pan",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Cadena de mando divina","Divine Chain of Command",2,2,PF_KI|PF_HEAL,0,{
 {"kaioshin",AM_RIVAL,94,23,1,AM_WITH},{"king kai",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"El sello del Gran Kaio","Seal of the Grand Kai",2,2,PF_HEAL|PF_KI,0,{
 {"grand kaioshin",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Prisionero de millones de años","Prisoner for Ages",2,2,PF_KI|PF_LIFE,0,{
 {"grand kaioshin",AM_RIVAL,94,19,11,AM_WITH},{"buu",AM_RIVAL,-94,19,11,AM_SHOT},NO,NO,NO}},
{"Regla del Sagrado Mundo","Rule of the Sacred World",2,2,PF_KI|PF_HEAL,0,{
 {"grand kaioshin",AM_RIVAL,160,20,0,AM_OPEN},{"vegeta",AM_RIVAL,-140,22,1,AM_SHOT},NO,NO,NO}},
{"El más fuerte de los Kaio","The Strongest Kai",2,2,PF_FORCE,0,{
 {"south kai",AM_RIVAL,166,21,0,AM_OPEN},{"dabura",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"La primera guerra de Buu","Buu's First War",2,2,PF_FORCE|PF_LAST,0,{
 {"south kai",AM_BY,0,6,0,AM_WITH},{"buu",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"El más fuerte de los Kaio","The Strongest Kai",2,2,PF_FORCE,0,{
 {"south kai",AM_RIVAL,48,25,11,AM_WITH},{"goku",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Escuela del Norte","School of the North",2,2,PF_KI|PF_HEAL,0,{
 {"kaio norte",AM_RIVAL,49,24,0,AM_OPEN},{"goku",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Torneo del Otro Mundo","Other World Tournament",2,2,PF_KI|PF_FORCE,0,{
 {"kaio norte",AM_RIVAL,110,26,0,AM_OPEN},{"paikuhan",AM_RIVAL,-45,26,4,AM_WITH+10},NO,NO,NO}},
{"Los Kaio-shin del Universo 1","Supreme Kais of Universe 1",2,2,PF_KI|PF_HEAL,0,{
 {"kaio-shin",AM_RIVAL,61,22,0,AM_OPEN},{"gohan",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Los Kaio-shin del Universo 1","Supreme Kais of Universe 1",2,2,PF_KI|PF_HEAL,0,{
 {"kaio-shin",AM_RIVAL,122,24,0,AM_OPEN},{"goku",AM_RIVAL,-57,24,6,AM_WITH+10},NO,NO,NO}},
{"Venganza de los Kaio-shin","Revenge of the Supreme Kais",2,2,PF_FORCE|PF_LAST,0,{
 {"kaio-shin",AM_BY,3,9,0,AM_OPEN},{"buu",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"El enemigo de toda la vida","A Lifelong Enemy",2,2,PF_KI|PF_FORCE|PF_LAST,0,{
 {"kaiosama",AM_RIVAL,104,26,0,AM_OPEN},{"buu",AM_RIVAL,-39,26,5,AM_WITH+10},NO,NO,NO}},
{"Una disculpa divina","A Divine Apology",2,2,PF_HEAL|PF_KI,0,{
 {"kaiosama",AM_BY,3,7,0,AM_OPEN},{"vegeta",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Hijos de viejos enemigos","Sons of Old Enemies",2,2,PF_BURN|PF_DRAIN,0,{
 {"kaiosama",AM_RIVAL,106,19,11,AM_WITH},{"babidi",AM_RIVAL,-106,19,11,AM_SHOT},NO,NO,NO}},
{"El Sagrado Mundo","The Sacred World",2,2,PF_HEAL|PF_KI,0,{
 {"kibitoshin",AM_BY,-4,14,6,AM_SHOT},{"vegeta",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Protege el Sagrado Mundo","Protect the Sacred World",2,2,PF_HEAL|PF_LAST,0,{
 {"kibitoshin",AM_RIVAL,43,25,0,AM_OPEN},{"buu",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Escuelas del pasado","Schools of the Past",2,2,PF_BURN,0,{
 {"mutaito",AM_RIVAL,154,18,0,AM_OPEN},{"tao",AM_RIVAL,-134,20,0,AM_SHOT},NO,NO,NO}},
{"Raíz de las artes marciales","Root of the Martial Arts",2,2,PF_FORCE|PF_KI,0,{
 {"mutaito",AM_BY,-1,7,0,AM_WITH},{"goku",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Raíz de las artes marciales","Root of the Martial Arts",2,2,PF_FORCE|PF_KI,0,{
 {"mutaito",AM_RIVAL,66,26,12,AM_WITH},{"krilin",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Cárcel de hielo","Ice Prison",2,2,PF_DRAIN,0,{
 {"ebifurya",AM_RIVAL,67,25,0,AM_OPEN},{"goku",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Látigos eléctricos","Electric Whips",2,2,PF_BURN,0,{
 {"kishime",AM_BY,-4,12,6,AM_SHOT},{"goku",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Látigos eléctricos","Electric Whips",2,2,PF_BURN,0,{
 {"kishime",AM_RIVAL,49,23,0,AM_OPEN},{"gohan",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Cárcel de hielo","Ice Prison",2,2,PF_DRAIN,0,{
 {"ebifurya",AM_RIVAL,100,20,11,AM_WITH},{"krilin",AM_RIVAL,-100,20,11,AM_SHOT},NO,NO,NO}},
{"Trueno y hielo","Thunder and Ice",2,2,PF_BURN|PF_DRAIN,0,{
 {"kishime",AM_BY,3,10,0,AM_OPEN},{"ebifurya",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"El laboratorio helado","The Frozen Laboratory",2,2,PF_BURN,0,{
 {"wheelo",AM_RIVAL,122,23,0,AM_OPEN},{"gohan",AM_RIVAL,-57,23,6,AM_WITH+10},NO,NO,NO}},
{"Secuestro del maestro","Kidnapping the Master",2,2,PF_DRAIN,0,{
 {"kochin",AM_BY,3,8,0,AM_OPEN},{"roshi",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"El hijo de la discordia","Son of Discord",2,2,PF_FORCE|PF_BURN,0,{
 {"xicor",AM_RIVAL,104,25,0,AM_OPEN},{"vegeta",AM_RIVAL,-39,25,5,AM_WITH+10},NO,NO,NO}},
{"Hermanastros","Half-Brothers",2,2,PF_FORCE|PF_LAST,0,{
 {"xicor",AM_BY,3,10,0,AM_OPEN},{"gohan",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Fantasía AF","AF Fantasy",2,2,PF_FORCE,0,{
 {"xicor",AM_RIVAL,172,19,0,AM_OPEN},{"trunks",AM_RIVAL,-152,21,1,AM_SHOT},NO,NO,NO}},
{"Los piratas de Turles","Turles' Pirates",2,2,PF_BURN,0,{
 {"amond",AM_BY,0,8,0,AM_WITH},{"daiz",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Los piratas de Turles","Turles' Pirates",2,2,PF_BURN,0,{
 {"amond",AM_RIVAL,54,27,10,AM_WITH},{"cacao",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Los piratas de Turles","Turles' Pirates",2,2,PF_BURN,0,{
 {"daiz",AM_BY,0,6,0,AM_WITH},{"cacao",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Kaioken contra cinco","Kaioken Against Five",2,2,PF_FORCE,0,{
 {"amond",AM_BY,-4,13,7,AM_SHOT},{"goku",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Kaioken contra cinco","Kaioken Against Five",2,2,PF_FORCE,0,{
 {"daiz",AM_RIVAL,94,22,0,AM_WITH},{"goku",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Kaioken contra cinco","Kaioken Against Five",2,2,PF_FORCE,0,{
 {"cacao",AM_RIVAL,98,26,0,AM_OPEN},{"goku",AM_RIVAL,-33,26,5,AM_WITH+10},NO,NO,NO}},
{"Kaioken contra cinco","Kaioken Against Five",2,2,PF_FORCE,0,{
 {"rasin",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Emboscada en la montaña","Mountain Ambush",2,2,PF_BURN,0,{
 {"rasin",AM_RIVAL,76,21,1,AM_WITH},{"krilin",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Emboscada en la montaña","Mountain Ambush",2,2,PF_BURN,0,{
 {"amond",AM_BY,-4,14,7,AM_SHOT},{"yamcha",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Emboscada en la montaña","Mountain Ambush",2,2,PF_BURN,0,{
 {"daiz",AM_RIVAL,88,23,0,AM_WITH},{"gohan",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Emboscada en la montaña","Mountain Ambush",2,2,PF_BURN,0,{
 {"cacao",AM_RIVAL,122,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-57,23,5,AM_WITH+10},NO,NO,NO}},
{"Invasión congelada","Frozen Invasion",2,2,PF_BURN|PF_DRAIN,0,{
 {"angila",AM_RIVAL,148,19,0,AM_OPEN},{"dorodabo",AM_RIVAL,-128,21,2,AM_SHOT},NO,NO,NO}},
{"Brazos extensibles","Stretching Arms",2,2,PF_BURN,0,{
 {"angila",AM_RIVAL,88,20,2,AM_WITH},{"piccolo",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Sudor que cansa","Tiring Sweat",2,2,PF_LIFE,0,{
 {"dorodabo",AM_RIVAL,112,19,11,AM_WITH},{"goku",AM_RIVAL,-112,19,11,AM_SHOT},NO,NO,NO}},
{"Defensa de la Tierra","Defence of the Earth",2,2,PF_FORCE,0,{
 {"angila",AM_RIVAL,43,24,0,AM_OPEN},{"goku",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Defensa de la Tierra","Defence of the Earth",2,2,PF_FORCE,0,{
 {"dorodabo",AM_BY,-1,9,0,AM_WITH},{"gohan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Emboscada en el bosque","Forest Ambush",2,2,PF_BURN,0,{
 {"dore",AM_RIVAL,82,20,0,AM_WITH},{"piccolo",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Emboscada en el bosque","Forest Ambush",2,2,PF_BURN,0,{
 {"neiz",AM_BY,-4,13,6,AM_SHOT},{"piccolo",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Rayo paralizante","Paralysing Beam",2,2,PF_DRAIN,0,{
 {"neiz",AM_RIVAL,67,24,0,AM_OPEN},{"krilin",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Un solo golpe","A Single Blow",2,2,PF_FORCE,0,{
 {"dore",AM_RIVAL,98,26,0,AM_OPEN},{"goku",AM_RIVAL,-33,26,4,AM_WITH+10},NO,NO,NO}},
{"Cuchilla de Salza","Salza Blade",2,2,PF_FORCE|PF_BURN,0,{
 {"salza",AM_RIVAL,154,18,0,AM_OPEN},{"goku",AM_RIVAL,-134,20,1,AM_SHOT},NO,NO,NO}},
{"Guardia de élite","Elite Guard",2,2,PF_FORCE|PF_BURN,0,{
 {"dore",AM_RIVAL,100,19,13,AM_WITH},{"cooler",AM_RIVAL,-100,19,13,AM_SHOT},NO,NO,NO}},
{"Guardia de élite","Elite Guard",2,2,PF_FORCE|PF_BURN,0,{
 {"neiz",AM_RIVAL,166,20,0,AM_OPEN},{"cooler",AM_RIVAL,-146,22,0,AM_SHOT},NO,NO,NO}},
{"Capitanes rivales","Rival Captains",2,2,PF_FORCE,0,{
 {"salza",AM_RIVAL,94,23,1,AM_WITH},{"jeice",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Capitanes rivales","Rival Captains",2,2,PF_FORCE,0,{
 {"salza",AM_BY,-4,12,7,AM_SHOT},{"ginyu",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Primera planta","First Floor",2,2,PF_KI,0,{
 {"pui",AM_BY,-1,7,0,AM_WITH},{"babidi",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Trampa en el Torneo","Tournament Trap",2,2,PF_LIFE|PF_BURN,0,{
 {"yamu",AM_RIVAL,122,23,0,AM_OPEN},{"videl",AM_RIVAL,-57,23,4,AM_WITH+10},NO,NO,NO}},
{"Trampa en el Torneo","Tournament Trap",2,2,PF_LIFE|PF_BURN,0,{
 {"yamu",AM_BY,3,8,0,AM_OPEN},{"gohan",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Energía para Buu","Energy for Buu",2,2,PF_KI|PF_LIFE,0,{
 {"yamu",AM_RIVAL,94,20,13,AM_WITH},{"babidi",AM_RIVAL,-94,20,13,AM_SHOT},NO,NO,NO}},
{"Fin del ladrón","End of the Thief",2,2,PF_FORCE,0,{
 {"yamu",AM_RIVAL,160,21,0,AM_OPEN},{"vegeta",AM_RIVAL,-140,23,0,AM_SHOT},NO,NO,NO}},
{"Fusión de padre e hijo","Father-Son Fusion",2,2,PF_FORCE|PF_KI,0,{
 {"gokhan",AM_RIVAL,61,22,0,AM_OPEN},{"goku",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Fusión de padre e hijo","Father-Son Fusion",2,2,PF_FORCE|PF_KI,0,{
 {"gokhan",AM_RIVAL,122,24,0,AM_OPEN},{"gohan",AM_RIVAL,-57,24,6,AM_WITH+10},NO,NO,NO}},
{"Lo que pudo ser contra Célula","What Could Have Been",2,2,PF_FORCE|PF_LAST,0,{
 {"gokhan",AM_BY,3,9,0,AM_OPEN},{"cell -vegeta",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Dos medias naranjas","Two Mixed Halves",2,2,PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_RIVAL,94,21,12,AM_WITH},{"vegehan",AM_RIVAL,-94,21,12,AM_SHOT},NO,NO,NO}},
{"Fusiones que nadie vio","Fusions Nobody Saw",2,2,PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_RIVAL,160,18,0,AM_OPEN},{"gogetto",AM_RIVAL,-140,20,2,AM_SHOT},NO,NO,NO}},
{"Primera elección","First Choice",2,2,PF_FORCE|PF_BURN,0,{
 {"gokhan",AM_BY,-1,7,0,AM_WITH},{"vegetto",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Danza y Potara a la vez","Dance and Potara at Once",2,2,PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_BY,-4,14,6,AM_SHOT},{"vegetto",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Danza y Potara a la vez","Dance and Potara at Once",2,2,PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,43,25,0,AM_OPEN},{"gogeta",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Fusión sobre fusión","Fusion Over Fusion",2,2,PF_FORCE|PF_KI,0,{
 {"gogetto",AM_RIVAL,104,23,0,AM_OPEN},{"goku",AM_RIVAL,-39,23,4,AM_WITH+10},NO,NO,NO}},
{"Fusión sobre fusión","Fusion Over Fusion",2,2,PF_FORCE|PF_KI,0,{
 {"gogetto",AM_BY,3,8,0,AM_OPEN},{"vegeta",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Fusiones inmortales","Immortal Fusions",2,2,PF_FORCE|PF_BURN,0,{
 {"gogetto",AM_RIVAL,106,20,13,AM_WITH},{"zamas",AM_RIVAL,-106,20,13,AM_SHOT},NO,NO,NO}},
{"El final de todo mal","The End of All Evil",2,2,PF_FORCE|PF_DRAIN,0,{
 {"gogetto",AM_RIVAL,172,21,0,AM_OPEN},{"buu",AM_RIVAL,-152,23,0,AM_SHOT},NO,NO,NO}},
{"Maestro, alumno y Majin","Master, Pupil and Majin",2,2,PF_FORCE|PF_KI,0,{
 {"majuubl",AM_BY,0,6,0,AM_WITH},{"goku",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Tres almas, un cuerpo","Three Souls, One Body",2,2,PF_FORCE|PF_HEAL,0,{
 {"majuubl",AM_RIVAL,54,25,12,AM_WITH},{"buu",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"Fusiones de otra era","Fusions of Another Age",2,2,PF_FORCE|PF_BURN,0,{
 {"majuubl",AM_RIVAL,82,22,0,AM_WITH},{"gokhan",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"El héroe por duplicado","The Hero Twice Over",2,2,PF_FORCE|PF_KI,0,{
 {"gokoro",AM_RIVAL,66,27,11,AM_WITH},{"goku",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Fusiones de otra era","Fusions of Another Age",2,2,PF_FORCE|PF_BURN,0,{
 {"gokoro",AM_RIVAL,94,20,2,AM_WITH},{"vegetto",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Fusiones de otra era","Fusions of Another Age",2,2,PF_FORCE|PF_BURN,0,{
 {"gokoro",AM_BY,-4,13,5,AM_SHOT},{"gokhan",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Orgullo y potencial","Pride and Potential",2,2,PF_FORCE|PF_LAST,0,{
 {"vegehan",AM_BY,3,9,0,AM_OPEN},{"vegeta",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Orgullo y potencial","Pride and Potential",2,2,PF_FORCE|PF_LAST,0,{
 {"vegehan",AM_RIVAL,100,21,13,AM_WITH},{"gohan",AM_RIVAL,-100,21,13,AM_SHOT},NO,NO,NO}},
{"La siguiente generación","The Next Generation",2,2,PF_FORCE|PF_KI,0,{
 {"vegehan",AM_RIVAL,166,18,0,AM_OPEN},{"gotenks",AM_RIVAL,-146,20,0,AM_SHOT},NO,NO,NO}},
{"Maestro y aprendiz en uno","Master and Pupil in One",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_BY,-1,7,0,AM_WITH},{"gohan",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Maestro y aprendiz en uno","Master and Pupil in One",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_RIVAL,48,26,12,AM_WITH},{"trunks",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Justicia para el futuro","Justice for the Future",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_RIVAL,76,23,0,AM_WITH},{"17",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Justicia para el futuro","Justice for the Future",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_BY,-4,12,6,AM_SHOT},{"18",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Justicia para el futuro","Justice for the Future",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_RIVAL,61,23,0,AM_OPEN},{"cell -vegeta",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"El futuro no se rinde","The Future Won't Yield",2,2,PF_FORCE|PF_LAST,0,{
 {"gohanks",AM_RIVAL,122,25,0,AM_OPEN},{"goku black",AM_RIVAL,-57,25,4,AM_WITH+10},NO,NO,NO}},
{"Hijos de dos mundos","Sons of Two Worlds",2,2,PF_FORCE|PF_KI,0,{
 {"truhan",AM_RIVAL,43,25,0,AM_OPEN},{"trunks",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Hijos de dos mundos","Sons of Two Worlds",2,2,PF_FORCE|PF_KI,0,{
 {"truhan",AM_RIVAL,104,23,0,AM_OPEN},{"gohan",AM_RIVAL,-39,23,6,AM_WITH+10},NO,NO,NO}},
{"Fusiones de la nueva era","Fusions of the New Age",2,2,PF_FORCE|PF_BURN,0,{
 {"truhan",AM_BY,3,8,0,AM_OPEN},{"gotenks",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"El futuro no se rinde","The Future Won't Yield",2,2,PF_FORCE|PF_LAST,0,{
 {"truhan",AM_RIVAL,106,20,12,AM_WITH},{"zamas",AM_RIVAL,-106,20,12,AM_SHOT},NO,NO,NO}},
{"Prueba para una fusión","A Trial for a Fusion",2,2,PF_FORCE|PF_KI,0,{
 {"gokhan",AM_RIVAL,172,21,0,AM_OPEN},{"bills",AM_RIVAL,-152,23,2,AM_SHOT},NO,NO,NO}},
{"Majin contra príncipe","Majin Against Prince",2,2,PF_FORCE|PF_BURN,0,{
 {"kuu",AM_BY,-4,12,5,AM_SHOT},{"vegeta",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Chocolate y golpes","Chocolate and Blows",2,2,PF_HEAL|PF_FORCE,0,{
 {"duu",AM_RIVAL,49,23,0,AM_OPEN},{"goku",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Reto de los Tamagami","Tamagami Challenge",2,2,PF_FORCE,0,{
 {"duu",AM_BY,3,10,0,AM_OPEN},{"tamagami",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Reto de los Tamagami","Tamagami Challenge",2,2,PF_FORCE,0,{
 {"kuu",AM_RIVAL,112,18,12,AM_WITH},{"tamagami",AM_RIVAL,-112,18,12,AM_SHOT},NO,NO,NO}},
{"Chocolate y golpes","Chocolate and Blows",2,2,PF_HEAL|PF_FORCE,0,{
 {"kuu",AM_RIVAL,148,19,0,AM_OPEN},{"goku",AM_RIVAL,-128,21,2,AM_SHOT},NO,NO,NO}},
{"La fuerza Sigma","The Sigma Force",2,2,PF_BURN,0,{
 {"sigma",AM_RIVAL,49,24,0,AM_OPEN},{"trunks",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"La fuerza Sigma","The Sigma Force",2,2,PF_BURN,0,{
 {"sigma",AM_RIVAL,110,26,0,AM_OPEN},{"pan",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"La fuerza Sigma","The Sigma Force",2,2,PF_BURN,0,{
 {"sigma",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Mutantes de M-2","Mutants of M-2",2,2,PF_FORCE|PF_LIFE,0,{
 {"rilld",AM_RIVAL,112,19,11,AM_WITH},{"baby",AM_RIVAL,-112,19,11,AM_SHOT},NO,NO,NO}},
{"Máquinas perfectas","Perfect Machines",2,2,PF_FORCE|PF_BURN,0,{
 {"rilld",AM_RIVAL,148,20,0,AM_OPEN},{"super 17",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Máquina del rencor","Grudge Machine",2,2,PF_BURN|PF_DRAIN,0,{
 {"lychee",AM_RIVAL,76,23,2,AM_WITH},{"vegeta",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Fantasmas guerreros","Ghost Warriors",2,2,PF_FORCE|PF_BURN,0,{
 {"lychee",AM_BY,-4,12,5,AM_SHOT},{"freezer",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Fantasmas guerreros","Ghost Warriors",2,2,PF_FORCE|PF_BURN,0,{
 {"lychee",AM_RIVAL,61,23,0,AM_OPEN},{"cooler",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Fantasmas guerreros","Ghost Warriors",2,2,PF_FORCE|PF_BURN,0,{
 {"lychee",AM_RIVAL,122,25,0,AM_OPEN},{"turles",AM_RIVAL,-57,25,6,AM_WITH+10},NO,NO,NO}},
{"Fantasmas guerreros","Ghost Warriors",2,2,PF_FORCE|PF_BURN,0,{
 {"lychee",AM_BY,3,10,0,AM_OPEN},{"slug",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Cinco contra el odio","Five Against Hate",2,2,PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_BY,3,7,0,AM_OPEN},{"gohan",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Cinco contra el odio","Five Against Hate",2,2,PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,100,19,13,AM_WITH},{"trunks",AM_RIVAL,-100,19,13,AM_SHOT},NO,NO,NO}},
{"Cinco contra el odio","Five Against Hate",2,2,PF_FORCE|PF_LAST,0,{
 {"hatchiyack",AM_RIVAL,166,20,0,AM_OPEN},{"piccolo",AM_RIVAL,-146,22,0,AM_SHOT},NO,NO,NO}},
{"Demonio de repuesto","Spare Demon",2,2,PF_FORCE,0,{
 {"drum",AM_BY,3,10,0,AM_OPEN},{"goku",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Demonio de repuesto","Spare Demon",2,2,PF_FORCE,0,{
 {"drum",AM_RIVAL,88,18,13,AM_WITH},{"tenshinhan",AM_RIVAL,-88,18,13,AM_SHOT},NO,NO,NO}},
{"El golpe por la espalda","The Blow From Behind",2,2,PF_FORCE|PF_LAST,0,{
 {"tambourine",AM_RIVAL,76,21,0,AM_WITH},{"krilin",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Cacería de luchadores","Hunt for Fighters",2,2,PF_BURN|PF_DRAIN,0,{
 {"tambourine",AM_BY,-4,14,6,AM_SHOT},{"roshi",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Cacería de luchadores","Hunt for Fighters",2,2,PF_BURN|PF_DRAIN,0,{
 {"tambourine",AM_RIVAL,61,25,0,AM_OPEN},{"yajirobe",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Discípulos renegados","Renegade Disciples",2,2,PF_BURN,0,{
 {"shorty",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Discípulos renegados","Renegade Disciples",2,2,PF_BURN,0,{
 {"scarface",AM_RIVAL,70,21,1,AM_WITH},{"goku",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Clase baja en apuros","Low Class in Trouble",2,2,PF_BURN,0,{
 {"shorty",AM_RIVAL,154,20,0,AM_OPEN},{"raditz",AM_RIVAL,-134,22,2,AM_SHOT},NO,NO,NO}},
{"Clase baja en apuros","Low Class in Trouble",2,2,PF_BURN,0,{
 {"scarface",AM_RIVAL,55,25,0,AM_OPEN},{"raditz",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Tropa de choque","Shock Troops",2,2,PF_FORCE,0,{
 {"shorty",AM_RIVAL,66,24,11,AM_WITH},{"nappa",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Tropa de choque","Shock Troops",2,2,PF_FORCE,0,{
 {"scarface",AM_BY,3,8,0,AM_OPEN},{"nappa",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Reunión de los dioses","Meeting of the Gods",2,2,PF_KI|PF_HEAL,0,{
 {"daishinkan",AM_RIVAL,70,22,0,AM_WITH},{"bills",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Anfitrión del Torneo","Host of the Tournament",2,2,PF_KI|PF_FORCE,0,{
 {"daishinkan",AM_BY,-4,15,6,AM_SHOT},{"jiren",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"El superdeseo","The Super Wish",2,2,PF_HEAL|PF_KI,0,{
 {"daishinkan",AM_RIVAL,55,22,0,AM_OPEN},{"17",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Borrado universal","Universal Erasure",2,2,PF_FORCE|PF_BURN|PF_DRAIN,0,{
 {"zeno",AM_BY,-4,14,6,AM_SHOT},{"bills",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Borrado del futuro","Erasure of the Future",2,2,PF_FORCE|PF_BURN|PF_DRAIN,0,{
 {"zeno",AM_RIVAL,43,25,0,AM_OPEN},{"zamas",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"El universo salvado","The Universe Spared",2,2,PF_HEAL|PF_KI,0,{
 {"zeno",AM_RIVAL,104,23,0,AM_OPEN},{"17",AM_RIVAL,-39,23,4,AM_WITH+10},NO,NO,NO}},
{"¡Más respeto!","Show Some Respect!",2,2,PF_DRAIN,0,{
 {"guardaespaldas",AM_RIVAL,160,19,0,AM_OPEN},{"goku",AM_RIVAL,-140,21,1,AM_SHOT},NO,NO,NO}},
{"Protección real","Royal Protection",2,2,PF_FORCE,0,{
 {"guardaespaldas",AM_BY,0,8,0,AM_WITH},{"toppo",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Héroes de mentira","Fake Heroes",2,2,PF_HEAL|PF_DRAIN,0,{
 {"monaka",AM_BY,-4,15,5,AM_SHOT},{"satan",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"La victoria imposible","The Impossible Win",2,2,PF_HEAL|PF_DRAIN,0,{
 {"monaka",AM_RIVAL,43,22,0,AM_OPEN},{"botamo",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"El secreto mejor guardado","The Best-Kept Secret",2,2,PF_HEAL|PF_KI,0,{
 {"monaka",AM_RIVAL,104,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-39,24,6,AM_WITH+10},NO,NO,NO}},
{"Dos legados de Namek","Two Legacies of Namek",2,2,PF_FORCE|PF_HEAL,0,{
 {"gast",AM_RIVAL,82,22,0,AM_WITH},{"piccolo",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"El namekiano definitivo","The Ultimate Namekian",2,2,PF_FORCE|PF_KI,0,{
 {"gast",AM_BY,-4,15,6,AM_SHOT},{"goku",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"El namekiano definitivo","The Ultimate Namekian",2,2,PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,67,22,0,AM_OPEN},{"vegeta",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"El namekiano definitivo","The Ultimate Namekian",2,2,PF_FORCE|PF_KI,0,{
 {"gast",AM_RIVAL,98,24,0,AM_OPEN},{"vegetto",AM_RIVAL,-33,24,4,AM_WITH+10},NO,NO,NO}},
{"El original y la copia","Original and Copy",2,2,PF_FORCE|PF_BURN,0,{
 {"copy vegeta",AM_RIVAL,76,22,1,AM_WITH},{"goku",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"El original y la copia","Original and Copy",2,2,PF_FORCE|PF_BURN,0,{
 {"copy vegeta",AM_BY,-4,15,7,AM_SHOT},{"trunks",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Rescate de Potofu","Rescue on Potaufeu",2,2,PF_FORCE|PF_DRAIN,0,{
 {"copy vegeta",AM_RIVAL,61,22,0,AM_OPEN},{"gotenks",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Rescate de Potofu","Rescue on Potaufeu",2,2,PF_HEAL|PF_KI,0,{
 {"copy vegeta",AM_RIVAL,122,24,0,AM_OPEN},{"monaka",AM_RIVAL,-57,24,5,AM_WITH+10},NO,NO,NO}},
{"¡Fuera del ring!","Out of the Ring!",2,2,PF_DRAIN,0,{
 {"botamo",AM_RIVAL,98,25,0,AM_OPEN},{"goku",AM_RIVAL,-33,25,6,AM_WITH+10},NO,NO,NO}},
{"Resistencia de goma","Rubber Endurance",2,2,PF_HEAL|PF_FORCE,0,{
 {"botamo",AM_BY,3,10,0,AM_OPEN},{"piccolo",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Resistencia de goma","Rubber Endurance",2,2,PF_HEAL|PF_FORCE,0,{
 {"botamo",AM_RIVAL,100,18,12,AM_WITH},{"gohan",AM_RIVAL,-100,18,12,AM_SHOT},NO,NO,NO}},
{"Vapor y silencio","Steam and Silence",2,2,PF_FORCE|PF_BURN,0,{
 {"magetta",AM_RIVAL,66,25,12,AM_WITH},{"hit",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Vapor y orgullo","Steam and Pride",2,2,PF_FORCE,0,{
 {"magetta",AM_RIVAL,94,22,0,AM_WITH},{"cabba",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Equipo de Champa","Champa's Team",2,2,PF_BURN,0,{
 {"magetta",AM_BY,-4,15,6,AM_SHOT},{"frost",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Equipo de Champa","Champa's Team",2,2,PF_BURN,0,{
 {"frost",AM_BY,0,6,0,AM_WITH},{"hit",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Juego sucio","Dirty Play",2,2,PF_BURN|PF_DRAIN,0,{
 {"frost",AM_RIVAL,60,25,10,AM_WITH},{"goku",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Duelo de cuatro namekianos","Four Namekians",2,2,PF_FORCE|PF_BURN,0,{
 {"pirina",AM_RIVAL,61,24,0,AM_OPEN},{"gohan",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Últimos del Universo 6","Last of Universe 6",2,2,PF_FORCE|PF_LAST,0,{
 {"saonel",AM_RIVAL,122,26,0,AM_OPEN},{"kefla",AM_RIVAL,-57,26,6,AM_WITH+10},NO,NO,NO}},
{"Últimos del Universo 6","Last of Universe 6",2,2,PF_FORCE|PF_LAST,0,{
 {"pirina",AM_BY,3,7,0,AM_OPEN},{"kefla",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Ayuda equivocada","The Wrong Help",2,2,PF_BURN|PF_DRAIN,0,{
 {"rotta",AM_RIVAL,104,24,0,AM_OPEN},{"frost",AM_RIVAL,-39,24,5,AM_WITH+10},NO,NO,NO}},
{"El doctor y el asesino","The Doctor and the Killer",2,2,PF_BURN,0,{
 {"rotta",AM_BY,3,9,0,AM_OPEN},{"hit",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Agotar a Kefla","Wearing Kefla Down",2,2,PF_FORCE|PF_LAST,0,{
 {"kefla",AM_RIVAL,106,21,11,AM_WITH},{"gohan",AM_RIVAL,-106,21,11,AM_SHOT},NO,NO,NO}},
{"Amenaza inesperada","Unexpected Threat",2,2,PF_FORCE|PF_BURN,0,{
 {"kefla",AM_RIVAL,172,18,0,AM_OPEN},{"jiren",AM_RIVAL,-152,20,1,AM_SHOT},NO,NO,NO}},
{"La saiyan descarada","The Cheeky Saiyan",2,2,PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_BY,3,8,0,AM_OPEN},{"vegeta",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Celos de saiyan","Saiyan Jealousy",2,2,PF_FORCE|PF_LAST,0,{
 {"kale",AM_RIVAL,154,20,0,AM_OPEN},{"goku",AM_RIVAL,-134,22,0,AM_SHOT},NO,NO,NO}},
{"Cañones cruzados","Crossed Cannons",2,2,PF_FORCE|PF_BURN,0,{
 {"kale",AM_BY,-1,9,0,AM_WITH},{"17",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Cañones cruzados","Crossed Cannons",2,2,PF_FORCE|PF_BURN,0,{
 {"kale",AM_RIVAL,66,24,12,AM_WITH},{"18",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Duelo de hermanas","Duel of Sisters",2,2,PF_FORCE|PF_BURN,0,{
 {"caulifla",AM_RIVAL,72,25,10,AM_WITH},{"18",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Asalto a la Tierra","Assault on the Earth",2,2,PF_FORCE|PF_BURN,0,{
 {"saganbo",AM_BY,0,8,0,AM_WITH},{"piccolo",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Asalto a la Tierra","Assault on the Earth",2,2,PF_FORCE|PF_BURN,0,{
 {"saganbo",AM_RIVAL,54,27,12,AM_WITH},{"gohan",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"El preso compadecido","A Prisoner Pitied",2,2,PF_HEAL|PF_LAST,0,{
 {"saganbo",AM_RIVAL,82,20,0,AM_WITH},{"goku",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"shimorekka",AM_BY,-1,7,0,AM_WITH},{"krilin",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"shimorekka",AM_RIVAL,72,26,12,AM_WITH},{"gohan",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"yunba",AM_RIVAL,48,27,10,AM_WITH},{"piccolo",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"yunba",AM_RIVAL,76,20,1,AM_WITH},{"17",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"yuzun",AM_BY,-4,13,7,AM_SHOT},{"tenshinhan",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Guardaespaldas de Moro","Moro's Bodyguards",2,2,PF_FORCE|PF_BURN,0,{
 {"yuzun",AM_RIVAL,61,24,0,AM_OPEN},{"yunba",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"zauyogi",AM_BY,-1,9,0,AM_WITH},{"roshi",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Guardaespaldas de Moro","Moro's Bodyguards",2,2,PF_FORCE|PF_BURN,0,{
 {"zauyogi",AM_RIVAL,48,24,12,AM_WITH},{"yuzun",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"miza",AM_RIVAL,104,24,0,AM_OPEN},{"17",AM_RIVAL,-39,24,4,AM_WITH+10},NO,NO,NO}},
{"Hermanos de celda","Cellmates",2,2,PF_FORCE|PF_KI,0,{
 {"miza",AM_BY,3,9,0,AM_OPEN},{"iwaza",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"iwaza",AM_BY,-1,9,0,AM_WITH},{"18",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Presos en la ciudad","Convicts in the City",2,2,PF_BURN,0,{
 {"kikaza",AM_BY,-4,12,5,AM_SHOT},{"krilin",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Hermanos de celda","Cellmates",2,2,PF_FORCE|PF_KI,0,{
 {"kikaza",AM_RIVAL,43,23,0,AM_OPEN},{"miza",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"shimorekka",AM_RIVAL,49,24,0,AM_OPEN},{"saganbo",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"yunba",AM_RIVAL,55,25,0,AM_OPEN},{"saganbo",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"yuzun",AM_RIVAL,116,23,0,AM_OPEN},{"saganbo",AM_RIVAL,-51,23,5,AM_WITH+10},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"zauyogi",AM_RIVAL,72,25,12,AM_WITH},{"saganbo",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"miza",AM_RIVAL,98,25,0,AM_OPEN},{"saganbo",AM_RIVAL,-33,25,4,AM_WITH+10},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"iwaza",AM_RIVAL,154,21,0,AM_OPEN},{"saganbo",AM_RIVAL,-134,23,1,AM_SHOT},NO,NO,NO}},
{"Banda de Saganbo","Saganbo's Gang",2,2,PF_FORCE|PF_BURN,0,{
 {"kikaza",AM_RIVAL,82,20,2,AM_WITH},{"saganbo",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Arresto galáctico","Galactic Arrest",2,2,PF_BURN|PF_DRAIN,0,{
 {"merus",AM_RIVAL,66,25,10,AM_WITH},{"yunba",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Arresto galáctico","Galactic Arrest",2,2,PF_BURN|PF_DRAIN,0,{
 {"merus",AM_RIVAL,94,22,1,AM_WITH},{"seven",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Arresto galáctico","Galactic Arrest",2,2,PF_BURN|PF_DRAIN,0,{
 {"merus",AM_BY,-4,15,7,AM_SHOT},{"saganbo",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Duelo de hermanos","Duel of Brothers",2,2,PF_BURN,0,{
 {"abo",AM_BY,0,6,0,AM_WITH},{"goten",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Duelo de hermanos","Duel of Brothers",2,2,PF_BURN,0,{
 {"abo",AM_RIVAL,60,25,11,AM_WITH},{"trunks",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Duelo de hermanos","Duel of Brothers",2,2,PF_BURN,0,{
 {"kado",AM_RIVAL,61,24,0,AM_OPEN},{"goten",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Duelo de hermanos","Duel of Brothers",2,2,PF_BURN,0,{
 {"kado",AM_RIVAL,122,26,0,AM_OPEN},{"trunks",AM_RIVAL,-57,26,4,AM_WITH+10},NO,NO,NO}},
{"Fusión contra fusión","Fusion Against Fusion",2,2,PF_FORCE|PF_BURN,0,{
 {"abo",AM_RIVAL,43,22,0,AM_OPEN},{"gotenks",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Fusión contra fusión","Fusion Against Fusion",2,2,PF_FORCE|PF_BURN,0,{
 {"abokado",AM_RIVAL,49,23,0,AM_OPEN},{"gotenks",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Reunión en casa de Satán","Gathering at Satan's",2,2,PF_HEAL|PF_FORCE,0,{
 {"abokado",AM_RIVAL,110,25,0,AM_OPEN},{"goku",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"Vieja lealtad","Old Loyalty",2,2,PF_FORCE,0,{
 {"abo",AM_RIVAL,106,21,12,AM_WITH},{"freezer",AM_RIVAL,-106,21,12,AM_SHOT},NO,NO,NO}},
{"Vieja lealtad","Old Loyalty",2,2,PF_FORCE,0,{
 {"kado",AM_RIVAL,72,24,12,AM_WITH},{"freezer",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"El príncipe amable","The Gentle Prince",2,2,PF_HEAL|PF_KI,0,{
 {"tarble",AM_BY,3,8,0,AM_OPEN},{"goku",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Tío y sobrino reales","Royal Uncle and Nephew",2,2,PF_HEAL|PF_KI,0,{
 {"tarble",AM_RIVAL,94,20,12,AM_WITH},{"trunks",AM_RIVAL,-94,20,12,AM_SHOT},NO,NO,NO}},
{"Transformación interrumpida","Interrupted Transformation",2,2,PF_DRAIN,0,{
 {"brianne",AM_RIVAL,60,27,12,AM_WITH},{"17",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"El amor de Krilin gana","Krillin's Love Wins",2,2,PF_HEAL|PF_FORCE,0,{
 {"ribrianne",AM_BY,3,7,0,AM_OPEN},{"18",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Amor contra orgullo","Love Against Pride",2,2,PF_FORCE|PF_BURN,0,{
 {"ribrianne",AM_RIVAL,112,19,12,AM_WITH},{"vegeta",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"Lluvia de corazones","Rain of Hearts",2,2,PF_HEAL|PF_BURN,0,{
 {"ribrianne",AM_RIVAL,148,20,0,AM_OPEN},{"goku",AM_RIVAL,-128,22,2,AM_SHOT},NO,NO,NO}},
{"Garras del amor","Claws of Love",2,2,PF_BURN,0,{
 {"kakunsa",AM_RIVAL,104,26,0,AM_OPEN},{"18",AM_RIVAL,-39,26,4,AM_WITH+10},NO,NO,NO}},
{"Puños del amor","Fists of Love",2,2,PF_BURN,0,{
 {"rozie",AM_RIVAL,82,20,1,AM_WITH},{"goku",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Puños del amor","Fists of Love",2,2,PF_BURN,0,{
 {"rozie",AM_BY,-4,13,7,AM_SHOT},{"17",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Pretendientes del Universo 2","Suitors of Universe 2",2,2,PF_FORCE|PF_HEAL,0,{
 {"rabanra",AM_RIVAL,172,20,0,AM_OPEN},{"zirloin",AM_RIVAL,-152,22,0,AM_SHOT},NO,NO,NO}},
{"Golpe sin mirar","A Blow Without Looking",2,2,PF_BURN,0,{
 {"rabanra",AM_BY,-1,9,0,AM_WITH},{"vegeta",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Amor en equipo","Love as a Team",2,2,PF_HEAL|PF_FORCE,0,{
 {"zirloin",AM_RIVAL,54,24,12,AM_WITH},{"ribrianne",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Amor en equipo","Love as a Team",2,2,PF_HEAL|PF_FORCE,0,{
 {"rabanra",AM_RIVAL,82,21,0,AM_WITH},{"ribrianne",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Amor en equipo","Love as a Team",2,2,PF_HEAL|PF_FORCE,0,{
 {"zarbuto",AM_BY,-4,14,6,AM_SHOT},{"ribrianne",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Belleza masculina","Manly Beauty",2,2,PF_FORCE|PF_HEAL,0,{
 {"zarbuto",AM_RIVAL,67,25,0,AM_OPEN},{"zirloin",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Belleza masculina","Manly Beauty",2,2,PF_FORCE|PF_HEAL,0,{
 {"zarbuto",AM_RIVAL,98,23,0,AM_OPEN},{"rabanra",AM_RIVAL,-33,23,4,AM_WITH+10},NO,NO,NO}},
{"Teletransporte cruzado","Crossed Teleport",2,2,PF_FORCE|PF_DRAIN,0,{
 {"jimizu",AM_RIVAL,49,23,0,AM_OPEN},{"goku",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Tiempo y espacio","Time and Space",2,2,PF_FORCE|PF_DRAIN,0,{
 {"jimizu",AM_RIVAL,110,25,0,AM_OPEN},{"hit",AM_RIVAL,-45,25,6,AM_WITH+10},NO,NO,NO}},
{"Transporte del amor","Love's Transport",2,2,PF_HEAL|PF_KI,0,{
 {"jimizu",AM_BY,3,10,0,AM_OPEN},{"ribrianne",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Alas del Universo 2","Wings of Universe 2",2,2,PF_HEAL|PF_KI,0,{
 {"vikal",AM_RIVAL,122,23,0,AM_OPEN},{"ribrianne",AM_RIVAL,-57,23,5,AM_WITH+10},NO,NO,NO}},
{"Aire y puntería","Air and Aim",2,2,PF_BURN|PF_DRAIN,0,{
 {"vikal",AM_BY,3,8,0,AM_OPEN},{"harmira",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Duelo de francotiradores","Snipers' Duel",2,2,PF_FORCE|PF_LAST,0,{
 {"harmira",AM_RIVAL,76,22,0,AM_WITH},{"tenshinhan",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Disparo reflejado","Reflected Shot",2,2,PF_FORCE|PF_DRAIN,0,{
 {"harmira",AM_BY,-4,15,6,AM_SHOT},{"prum",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Disparo reflejado","Reflected Shot",2,2,PF_FORCE|PF_DRAIN,0,{
 {"prum",AM_RIVAL,106,18,13,AM_WITH},{"krilin",AM_RIVAL,-106,18,13,AM_SHOT},NO,NO,NO}},
{"Duelo de francotiradores","Snipers' Duel",2,2,PF_FORCE|PF_LAST,0,{
 {"prum",AM_RIVAL,172,19,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-152,21,0,AM_SHOT},NO,NO,NO}},
{"La diosa de la belleza","The Goddess of Beauty",2,2,PF_HEAL|PF_FORCE,0,{
 {"helles",AM_RIVAL,43,24,0,AM_OPEN},{"ribrianne",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Una flecha divina","A Divine Arrow",2,2,PF_FORCE|PF_BURN,0,{
 {"helles",AM_RIVAL,104,26,0,AM_OPEN},{"goku",AM_RIVAL,-39,26,6,AM_WITH+10},NO,NO,NO}},
{"¡Justicia policial!","Police Justice!",2,2,PF_BURN,0,{
 {"katopesla",AM_BY,-4,12,5,AM_SHOT},{"vegeta",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"¡Justicia policial!","Police Justice!",2,2,PF_BURN,0,{
 {"katopesla",AM_RIVAL,61,23,0,AM_OPEN},{"hit",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Dos cuerpos de policía","Two Police Forces",2,2,PF_KI,0,{
 {"katopesla",AM_RIVAL,122,25,0,AM_OPEN},{"kahseral",AM_RIVAL,-57,25,6,AM_WITH+10},NO,NO,NO}},
{"Cuerpo líquido","Liquid Body",2,2,PF_LIFE|PF_BURN,0,{
 {"maji-kayo",AM_BY,3,10,0,AM_OPEN},{"jiren",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Cuerpo líquido","Liquid Body",2,2,PF_LIFE|PF_BURN,0,{
 {"maji-kayo",AM_RIVAL,94,18,12,AM_WITH},{"dyspo",AM_RIVAL,-94,18,12,AM_SHOT},NO,NO,NO}},
{"Laboratorio del Universo 3","Universe 3 Laboratory",2,2,PF_FORCE|PF_KI,0,{
 {"maji-kayo",AM_RIVAL,160,19,0,AM_OPEN},{"paparoni",AM_RIVAL,-140,21,2,AM_SHOT},NO,NO,NO}},
{"Motor universal","Universal Engine",2,2,PF_FORCE,0,{
 {"bollarator",AM_RIVAL,88,22,0,AM_WITH},{"goku",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Piezas de Anilaza","Anilaza's Parts",2,2,PF_FORCE|PF_LAST,0,{
 {"bollarator",AM_BY,-4,15,6,AM_SHOT},{"panca",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Piezas de Anilaza","Anilaza's Parts",2,2,PF_FORCE|PF_LAST,0,{
 {"bollarator",AM_RIVAL,43,22,0,AM_OPEN},{"paparoni",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Piezas de Anilaza","Anilaza's Parts",2,2,PF_FORCE|PF_LAST,0,{
 {"panca",AM_RIVAL,49,23,0,AM_OPEN},{"paparoni",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Escudo mecánico","Mechanical Shield",2,2,PF_HEAL,0,{
 {"panca",AM_RIVAL,110,25,0,AM_OPEN},{"gohan",AM_RIVAL,-45,25,5,AM_WITH+10},NO,NO,NO}},
{"Peonza de combate","Battle Spinning Top",2,2,PF_FORCE|PF_BURN,0,{
 {"narirama",AM_BY,-4,15,7,AM_SHOT},{"goku",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Peonza de combate","Battle Spinning Top",2,2,PF_FORCE|PF_BURN,0,{
 {"narirama",AM_RIVAL,67,22,0,AM_OPEN},{"hit",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Peonza y patada","Spin and Kick",2,2,PF_BURN,0,{
 {"narirama",AM_RIVAL,98,24,0,AM_OPEN},{"basil",AM_RIVAL,-33,24,5,AM_WITH+10},NO,NO,NO}},
{"Peso pesado","Heavyweight",2,2,PF_FORCE,0,{
 {"biarra",AM_RIVAL,76,22,2,AM_WITH},{"18",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Máquinas del Universo 3","Machines of Universe 3",2,2,PF_FORCE|PF_BURN,0,{
 {"biarra",AM_BY,-4,15,5,AM_SHOT},{"narirama",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Artillería cruzada","Crossed Artillery",2,2,PF_BURN,0,{
 {"mule",AM_BY,0,6,0,AM_WITH},{"kettle",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Máquinas del Universo 3","Machines of Universe 3",2,2,PF_FORCE|PF_BURN,0,{
 {"mule",AM_RIVAL,72,25,12,AM_WITH},{"biarra",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Salto al núcleo","Leap at the Core",2,2,PF_FORCE|PF_DRAIN,0,{
 {"anilaza",AM_RIVAL,148,20,0,AM_OPEN},{"17",AM_RIVAL,-128,22,0,AM_SHOT},NO,NO,NO}},
{"Sacrificio de una hermana","A Sister's Sacrifice",2,2,PF_HEAL|PF_LAST,0,{
 {"anilaza",AM_BY,-1,9,0,AM_WITH},{"18",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Portales de energía","Energy Portals",2,2,PF_FORCE|PF_BURN,0,{
 {"anilaza",AM_RIVAL,60,24,12,AM_WITH},{"freezer",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Traducción simultánea","Simultaneous Translation",2,2,PF_FORCE|PF_KI,0,{
 {"mosco",AM_RIVAL,106,19,11,AM_WITH},{"paparoni",AM_RIVAL,-106,19,11,AM_SHOT},NO,NO,NO}},
{"El dios y su máquina","The God and His Machine",2,2,PF_FORCE|PF_BURN|PF_KI,0,{
 {"mosco",AM_RIVAL,172,20,0,AM_OPEN},{"anilaza",AM_RIVAL,-152,22,1,AM_SHOT},NO,NO,NO}},
{"Olfato perdido","A Lost Scent",2,2,PF_DRAIN,0,{
 {"majora",AM_RIVAL,70,23,2,AM_WITH},{"krilin",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Combate sin ojos","Fight Without Eyes",2,2,PF_BURN,0,{
 {"majora",AM_BY,-4,12,5,AM_SHOT},{"18",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Los animales del Universo 4","Beasts of Universe 4",2,2,PF_BURN,0,{
 {"majora",AM_RIVAL,55,23,0,AM_OPEN},{"shosa",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Zorro acorralado","Cornered Fox",2,2,PF_BURN,0,{
 {"shosa",AM_BY,-4,14,7,AM_SHOT},{"krilin",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Zorro acorralado","Cornered Fox",2,2,PF_BURN,0,{
 {"shosa",AM_RIVAL,67,25,0,AM_OPEN},{"18",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Astucia del Universo 4","Cunning of Universe 4",2,2,PF_BURN|PF_DRAIN,0,{
 {"shosa",AM_RIVAL,98,23,0,AM_OPEN},{"caway",AM_RIVAL,-33,23,5,AM_WITH+10},NO,NO,NO}},
{"Abrazo hasta caer","A Hug Off the Edge",2,2,PF_FORCE|PF_LAST,0,{
 {"nink",AM_RIVAL,49,23,0,AM_OPEN},{"goku",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Abrazo hasta caer","A Hug Off the Edge",2,2,PF_FORCE|PF_LAST,0,{
 {"nink",AM_RIVAL,110,25,0,AM_OPEN},{"vegeta",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"Los pesados del Universo 4","Heavies of Universe 4",2,2,PF_FORCE,0,{
 {"nink",AM_BY,3,10,0,AM_OPEN},{"monna",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Bola rodante","Rolling Ball",2,2,PF_FORCE,0,{
 {"monna",AM_BY,0,6,0,AM_WITH},{"cabba",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Bola rodante","Rolling Ball",2,2,PF_FORCE,0,{
 {"monna",AM_RIVAL,48,25,10,AM_WITH},{"goku",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Ilusiones de guerra","Illusions of War",2,2,PF_DRAIN,0,{
 {"shantza",AM_BY,3,9,0,AM_OPEN},{"17",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Ilusiones de guerra","Illusions of War",2,2,PF_DRAIN,0,{
 {"shantza",AM_RIVAL,100,21,13,AM_WITH},{"gohan",AM_RIVAL,-100,21,13,AM_SHOT},NO,NO,NO}},
{"Trucos del Universo 4","Tricks of Universe 4",2,2,PF_BURN|PF_DRAIN,0,{
 {"shantza",AM_RIVAL,166,18,0,AM_OPEN},{"gamisaras",AM_RIVAL,-146,20,0,AM_SHOT},NO,NO,NO}},
{"Ilusiones de ninja","Ninja Illusions",2,2,PF_DRAIN,0,{
 {"dercori",AM_BY,-1,7,0,AM_WITH},{"roshi",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Trucos del Universo 4","Tricks of Universe 4",2,2,PF_BURN|PF_DRAIN,0,{
 {"dercori",AM_RIVAL,48,26,12,AM_WITH},{"ganos",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Ilusiones de ninja","Ninja Illusions",2,2,PF_DRAIN,0,{
 {"dercori",AM_RIVAL,76,23,0,AM_WITH},{"goku",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"El insecto invisible","The Invisible Insect",2,2,PF_DRAIN,0,{
 {"damom",AM_RIVAL,160,18,0,AM_OPEN},{"gohan",AM_RIVAL,-140,20,1,AM_SHOT},NO,NO,NO}},
{"El insecto invisible","The Invisible Insect",2,2,PF_DRAIN,0,{
 {"damom",AM_BY,-1,7,0,AM_WITH},{"17",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Los invisibles","The Unseen",2,2,PF_BURN|PF_DRAIN,0,{
 {"damom",AM_RIVAL,72,26,10,AM_WITH},{"gamisaras",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Jóvenes del Universo 4","Youths of Universe 4",2,2,PF_FORCE|PF_BURN,0,{
 {"caway",AM_RIVAL,70,23,1,AM_WITH},{"ganos",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Encanto peligroso","Dangerous Charm",2,2,PF_DRAIN,0,{
 {"caway",AM_BY,-4,12,7,AM_SHOT},{"krilin",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Trueno del ave","Thunderbird",2,2,PF_FORCE|PF_BURN,0,{
 {"ganos",AM_RIVAL,55,23,0,AM_OPEN},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Un ángel tranquilo","A Quiet Angel",2,2,PF_KI|PF_HEAL,0,{
 {"cognac",AM_RIVAL,106,20,12,AM_WITH},{"goku",AM_RIVAL,-106,20,12,AM_SHOT},NO,NO,NO}},
{"Dioses exentos","Exempt Gods",2,2,PF_FORCE|PF_BURN,0,{
 {"arak",AM_RIVAL,67,25,0,AM_OPEN},{"bills",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Ángeles exentos","Exempt Angels",2,2,PF_HEAL|PF_KI,0,{
 {"cucatail",AM_RIVAL,43,22,0,AM_OPEN},{"wiss",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"El zorro de las colas","The Fox of Many Tails",2,2,PF_FORCE|PF_BURN|PF_KI,0,{
 {"liquir",AM_RIVAL,54,25,11,AM_WITH},{"bills",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"El zorro de las colas","The Fox of Many Tails",2,2,PF_FORCE|PF_BURN,0,{
 {"liquir",AM_RIVAL,82,22,2,AM_WITH},{"goku",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Informes angelicales","Angelic Reports",2,2,PF_HEAL|PF_KI,0,{
 {"korn",AM_RIVAL,166,21,0,AM_OPEN},{"wiss",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Energía de destrucción","Energy of Destruction",2,2,PF_FORCE|PF_BURN,0,{
 {"sidra",AM_RIVAL,94,20,1,AM_WITH},{"freezer",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Trato de asesinos","Assassins' Deal",2,2,PF_BURN|PF_DRAIN,0,{
 {"sidra",AM_BY,-4,13,7,AM_SHOT},{"roselle",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"La sonrisa del ángel","The Angel's Smile",2,2,PF_HEAL|PF_KI,0,{
 {"mojito",AM_BY,3,9,0,AM_OPEN},{"wiss",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"El dios y sus lobos","The God and His Wolves",2,2,PF_FORCE|PF_LAST,0,{
 {"sidra",AM_RIVAL,110,26,0,AM_OPEN},{"bergamo",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"Fieras del Universo 9","Wild Ones of Universe 9",2,2,PF_BURN,0,{
 {"hop",AM_RIVAL,88,20,2,AM_WITH},{"sorrel",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"hop",AM_BY,-4,13,5,AM_SHOT},{"goku",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"hop",AM_RIVAL,43,24,0,AM_OPEN},{"vegeta",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"sorrel",AM_RIVAL,76,23,2,AM_WITH},{"goku",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"sorrel",AM_BY,-4,12,5,AM_SHOT},{"vegeta",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Fuerza del Universo 9","Strength of Universe 9",2,2,PF_FORCE,0,{
 {"hoh",AM_RIVAL,106,19,12,AM_WITH},{"basil",AM_RIVAL,-106,19,12,AM_SHOT},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"hoh",AM_RIVAL,172,20,0,AM_OPEN},{"goku",AM_RIVAL,-152,22,2,AM_SHOT},NO,NO,NO}},
{"Aliento helado","Frozen Breath",2,2,PF_DRAIN,0,{
 {"hyssop",AM_BY,3,10,0,AM_OPEN},{"vegeta",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Hielo y seda","Ice and Silk",2,2,PF_DRAIN,0,{
 {"hyssop",AM_RIVAL,94,18,12,AM_WITH},{"oregano",AM_RIVAL,-94,18,12,AM_SHOT},NO,NO,NO}},
{"Aliento helado","Frozen Breath",2,2,PF_DRAIN,0,{
 {"hyssop",AM_RIVAL,160,19,0,AM_OPEN},{"goku",AM_RIVAL,-140,21,2,AM_SHOT},NO,NO,NO}},
{"Telaraña del Universo 9","Web of Universe 9",2,2,PF_DRAIN,0,{
 {"oregano",AM_RIVAL,88,22,0,AM_WITH},{"goku",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Telaraña del Universo 9","Web of Universe 9",2,2,PF_DRAIN,0,{
 {"oregano",AM_BY,-4,15,6,AM_SHOT},{"vegeta",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Emboscada aérea","Aerial Ambush",2,2,PF_BURN,0,{
 {"roselle",AM_RIVAL,43,22,0,AM_OPEN},{"goku",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Emboscada aérea","Aerial Ambush",2,2,PF_BURN,0,{
 {"roselle",AM_RIVAL,104,24,0,AM_OPEN},{"comfey",AM_RIVAL,-39,24,4,AM_WITH+10},NO,NO,NO}},
{"Emboscada venenosa","Venom Ambush",2,2,PF_BURN|PF_DRAIN,0,{
 {"comfey",AM_RIVAL,55,24,0,AM_OPEN},{"lavender",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Última ofensiva del Universo 9","Universe 9's Last Charge",2,2,PF_FORCE|PF_LAST,0,{
 {"comfey",AM_RIVAL,116,26,0,AM_OPEN},{"goku",AM_RIVAL,-51,26,6,AM_WITH+10},NO,NO,NO}},
{"Escamas de metal","Metal Scales",2,2,PF_FORCE,0,{
 {"chappil",AM_RIVAL,172,18,0,AM_OPEN},{"goku",AM_RIVAL,-152,20,0,AM_SHOT},NO,NO,NO}},
{"Escamas y colmillos","Scales and Fangs",2,2,PF_FORCE|PF_BURN,0,{
 {"chappil",AM_BY,-1,7,0,AM_WITH},{"bergamo",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Escamas de metal","Metal Scales",2,2,PF_FORCE,0,{
 {"chappil",AM_RIVAL,54,26,12,AM_WITH},{"vegeta",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"La fe de un dios","A God's Faith",2,2,PF_HEAL|PF_FORCE|PF_LAST,0,{
 {"rumsshi",AM_RIVAL,82,23,0,AM_WITH},{"obuni",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Dioses del Universo 10","Gods of Universe 10",2,2,PF_FORCE|PF_BURN|PF_KI,0,{
 {"rumsshi",AM_BY,-4,12,6,AM_SHOT},{"gowasu",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"La hermana mayor","The Eldest Sister",2,2,PF_HEAL|PF_KI,0,{
 {"kus",AM_RIVAL,122,24,0,AM_OPEN},{"wiss",AM_RIVAL,-57,24,6,AM_WITH+10},NO,NO,NO}},
{"Dioses del Universo 10","Gods of Universe 10",2,2,PF_HEAL|PF_KI,0,{
 {"gowasu",AM_BY,-4,14,5,AM_SHOT},{"kus",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"El aprendiz perdido","The Lost Apprentice",2,2,PF_HEAL|PF_LAST,0,{
 {"gowasu",AM_RIVAL,49,25,0,AM_OPEN},{"goku black",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Vuelo interceptado","Intercepted Flight",2,2,PF_BURN,0,{
 {"lilibeu",AM_RIVAL,100,18,13,AM_WITH},{"dyspo",AM_RIVAL,-100,18,13,AM_SHOT},NO,NO,NO}},
{"Alas del Universo 10","Wings of Universe 10",2,2,PF_KI,0,{
 {"lilibeu",AM_RIVAL,166,19,0,AM_OPEN},{"obuni",AM_RIVAL,-146,21,0,AM_SHOT},NO,NO,NO}},
{"Músculo contra velocidad","Muscle Against Speed",2,2,PF_FORCE,0,{
 {"murichim",AM_RIVAL,94,22,1,AM_WITH},{"dyspo",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Guerreros del Universo 10","Warriors of Universe 10",2,2,PF_KI,0,{
 {"murichim",AM_BY,-4,15,7,AM_SHOT},{"obuni",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Guerreros del Universo 10","Warriors of Universe 10",2,2,PF_KI,0,{
 {"rubalt",AM_BY,0,6,0,AM_WITH},{"lilibeu",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"El más disciplinado","The Most Disciplined",2,2,PF_BURN,0,{
 {"rubalt",AM_RIVAL,60,25,11,AM_WITH},{"17",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Sumo universal","Universal Sumo",2,2,PF_FORCE,0,{
 {"napapa",AM_RIVAL,88,22,2,AM_WITH},{"basil",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Sumo universal","Universal Sumo",2,2,PF_FORCE,0,{
 {"napapa",AM_BY,-4,15,5,AM_SHOT},{"goku",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Trampa en la arena","Trap in the Arena",2,2,PF_DRAIN,0,{
 {"murisam",AM_BY,3,7,0,AM_OPEN},{"frost",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Fuerza del Universo 10","Strength of Universe 10",2,2,PF_FORCE,0,{
 {"murisam",AM_RIVAL,94,19,13,AM_WITH},{"zircor",AM_RIVAL,-94,19,13,AM_SHOT},NO,NO,NO}},
{"Fuerza del Universo 10","Strength of Universe 10",2,2,PF_FORCE,0,{
 {"zircor",AM_BY,3,9,0,AM_OPEN},{"murichim",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Dentellada del Universo 10","Bite of Universe 10",2,2,PF_BURN,0,{
 {"jilcol",AM_RIVAL,106,21,12,AM_WITH},{"goku",AM_RIVAL,-106,21,12,AM_SHOT},NO,NO,NO}},
{"Dentellada del Universo 10","Bite of Universe 10",2,2,PF_BURN,0,{
 {"jilcol",AM_RIVAL,172,18,0,AM_OPEN},{"murisam",AM_RIVAL,-152,20,2,AM_SHOT},NO,NO,NO}},
{"Mazazo del Universo 10","Hammer of Universe 10",2,2,PF_FORCE,0,{
 {"dium",AM_RIVAL,98,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-33,24,4,AM_WITH+10},NO,NO,NO}},
{"Mazazo del Universo 10","Hammer of Universe 10",2,2,PF_FORCE,0,{
 {"dium",AM_BY,3,9,0,AM_OPEN},{"methiop",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Puños del Universo 10","Fists of Universe 10",2,2,PF_FORCE,0,{
 {"methiop",AM_RIVAL,55,25,0,AM_OPEN},{"goku",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Puños del Universo 10","Fists of Universe 10",2,2,PF_FORCE,0,{
 {"methiop",AM_RIVAL,116,23,0,AM_OPEN},{"napapa",AM_RIVAL,-51,23,4,AM_WITH+10},NO,NO,NO}},
{"Capitán de las Tropas","Captain of the Troopers",2,2,PF_FORCE|PF_HEAL,0,{
 {"kahseral",AM_RIVAL,172,19,0,AM_OPEN},{"jiren",AM_RIVAL,-152,21,1,AM_SHOT},NO,NO,NO}},
{"Hojas de justicia","Blades of Justice",2,2,PF_BURN,0,{
 {"kahseral",AM_BY,0,8,0,AM_WITH},{"17",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Capitán de las Tropas","Captain of the Troopers",2,2,PF_FORCE|PF_HEAL,0,{
 {"kahseral",AM_RIVAL,54,27,10,AM_WITH},{"toppo",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Zona cerrada","Closed Zone",2,2,PF_DRAIN,0,{
 {"cocotte",AM_BY,0,6,0,AM_WITH},{"18",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Zona cerrada","Closed Zone",2,2,PF_DRAIN,0,{
 {"cocotte",AM_RIVAL,66,25,12,AM_WITH},{"caulifla",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Barrera de justicia","Barrier of Justice",2,2,PF_HEAL|PF_FORCE,0,{
 {"cocotte",AM_RIVAL,94,22,0,AM_WITH},{"jiren",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Peso de roca","Weight of Stone",2,2,PF_FORCE,0,{
 {"tupper",AM_RIVAL,48,27,11,AM_WITH},{"18",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Peso de roca","Weight of Stone",2,2,PF_FORCE,0,{
 {"tupper",AM_RIVAL,76,20,2,AM_WITH},{"krilin",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Tropas de asalto justicieras","Trooper Vanguard",2,2,PF_FORCE|PF_BURN,0,{
 {"tupper",AM_BY,-4,13,5,AM_SHOT},{"zoire",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Tropas de asalto justicieras","Trooper Vanguard",2,2,PF_FORCE|PF_BURN,0,{
 {"zoire",AM_RIVAL,88,22,1,AM_WITH},{"kunshi",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Contra la berserker","Against the Berserker",2,2,PF_LAST,0,{
 {"zoire",AM_BY,-4,15,7,AM_SHOT},{"kale",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Contra la berserker","Against the Berserker",2,2,PF_LAST,0,{
 {"kettle",AM_BY,3,7,0,AM_OPEN},{"kale",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Fuego de cobertura","Covering Fire",2,2,PF_BURN,0,{
 {"kettle",AM_RIVAL,94,19,12,AM_WITH},{"kahseral",AM_RIVAL,-94,19,12,AM_SHOT},NO,NO,NO}},
{"Contra la berserker","Against the Berserker",2,2,PF_LAST,0,{
 {"vewon",AM_BY,3,9,0,AM_OPEN},{"kale",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Fuego de cobertura","Covering Fire",2,2,PF_BURN,0,{
 {"vewon",AM_RIVAL,106,21,11,AM_WITH},{"toppo",AM_RIVAL,-106,21,11,AM_SHOT},NO,NO,NO}},
{"Hilos de justicia","Threads of Justice",2,2,PF_DRAIN,0,{
 {"kunshi",AM_RIVAL,72,24,11,AM_WITH},{"dyspo",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Hilos de justicia","Threads of Justice",2,2,PF_DRAIN,0,{
 {"kunshi",AM_RIVAL,70,21,2,AM_WITH},{"goku",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Risas de ángel","Angel's Laughter",2,2,PF_HEAL|PF_KI,0,{
 {"marcarita",AM_BY,0,8,0,AM_WITH},{"wiss",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"El payaso y la justicia","Clown and Justice",2,2,PF_HEAL|PF_FORCE,0,{
 {"marcarita",AM_RIVAL,60,27,11,AM_WITH},{"toppo",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"Dioses exentos","Exempt Gods",2,2,PF_FORCE|PF_BURN,0,{
 {"giin",AM_RIVAL,66,24,12,AM_WITH},{"bills",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Ángeles exentos","Exempt Angels",2,2,PF_HEAL|PF_KI,0,{
 {"martinu",AM_RIVAL,172,19,0,AM_OPEN},{"wiss",AM_RIVAL,-152,21,0,AM_SHOT},NO,NO,NO}},
{"Dioses exentos","Exempt Gods",2,2,PF_FORCE|PF_BURN,0,{
 {"iwan",AM_BY,-4,14,6,AM_SHOT},{"bills",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Ángeles exentos","Exempt Angels",2,2,PF_HEAL|PF_KI,0,{
 {"awamo",AM_BY,3,10,0,AM_OPEN},{"wiss",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Consejo de ángeles","Council of Angels",2,2,PF_HEAL|PF_KI,0,{
 {"sour",AM_RIVAL,110,23,0,AM_OPEN},{"wiss",AM_RIVAL,-45,23,4,AM_WITH+10},NO,NO,NO}},
{"Consejo de ángeles","Council of Angels",2,2,PF_HEAL|PF_KI,0,{
 {"camparri",AM_RIVAL,116,24,0,AM_OPEN},{"wiss",AM_RIVAL,-51,24,5,AM_WITH+10},NO,NO,NO}},
{"Visitantes del Multiverso","Visitors of the Multiverse",2,2,PF_FORCE|PF_BURN,0,{
 {"xeniloum",AM_BY,-1,7,0,AM_WITH},{"vegetto",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Visitantes del Multiverso","Visitors of the Multiverse",2,2,PF_FORCE|PF_BURN,0,{
 {"eleim",AM_RIVAL,61,24,0,AM_OPEN},{"vegetto",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Visitantes del Multiverso","Visitors of the Multiverse",2,2,PF_FORCE|PF_BURN,0,{
 {"phipsil",AM_BY,-1,9,0,AM_WITH},{"goku",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"xxi",AM_RIVAL,70,20,2,AM_WITH},{"vegetto",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"xxi",AM_BY,-4,13,5,AM_SHOT},{"goku",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"xxi",AM_RIVAL,55,24,0,AM_OPEN},{"gohan",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Sangre saiyan del Universo 3","Saiyan Blood of Universe 3",2,2,PF_FORCE|PF_LAST,0,{
 {"hanasia",AM_RIVAL,61,25,0,AM_OPEN},{"bardock",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Reina y príncipe","Queen and Prince",2,2,PF_FORCE|PF_LAST,0,{
 {"hanasia",AM_RIVAL,122,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-57,23,4,AM_WITH+10},NO,NO,NO}},
{"Reina y rey","Queen and King",2,2,PF_FORCE|PF_LAST,0,{
 {"hanasia",AM_BY,3,8,0,AM_OPEN},{"rey vegeta",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Reina y clase baja","Queen and Low Class",2,2,PF_FORCE,0,{
 {"hanasia",AM_RIVAL,94,20,13,AM_WITH},{"goku",AM_RIVAL,-94,20,13,AM_SHOT},NO,NO,NO}},
{"Demasiado perfecta","Far Too Perfect",2,2,PF_FORCE|PF_KI,0,{
 {"mary",AM_RIVAL,82,23,0,AM_WITH},{"goku",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Demasiado perfecta","Far Too Perfect",2,2,PF_FORCE|PF_KI,0,{
 {"mary",AM_BY,-4,12,6,AM_SHOT},{"vegeta",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"jet",AM_RIVAL,94,21,2,AM_WITH},{"goku",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Dúo del Universo 6","Universe 6 Duo",2,2,PF_BURN,0,{
 {"jet",AM_BY,-4,14,5,AM_SHOT},{"syd",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"syd",AM_RIVAL,49,25,0,AM_OPEN},{"goku",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"syd",AM_RIVAL,110,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-45,23,6,AM_WITH+10},NO,NO,NO}},
{"Tiempo contra tiempo","Time Against Time",2,2,PF_FORCE|PF_DRAIN,0,{
 {"chrono",AM_BY,-4,13,5,AM_SHOT},{"hit",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Viajeros del tiempo","Time Travellers",2,2,PF_FORCE|PF_KI,0,{
 {"chrono",AM_RIVAL,67,24,0,AM_OPEN},{"trunks",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Trato de gatos","A Cat's Bargain",2,2,PF_FORCE|PF_HEAL,0,{
 {"neko",AM_RIVAL,48,27,12,AM_WITH},{"goku",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"El gato y el príncipe","The Cat and the Prince",2,2,PF_FORCE|PF_BURN,0,{
 {"neko",AM_RIVAL,76,20,0,AM_WITH},{"vegeta",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Dos Majin muy raros","Two Odd Majins",2,2,PF_HEAL,0,{
 {"neko",AM_BY,-4,13,6,AM_SHOT},{"buu",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"El dibujante","The Artist",2,2,PF_HEAL|PF_KI,0,{
 {"toribot",AM_RIVAL,66,26,12,AM_WITH},{"goku",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Visita del creador","The Creator's Visit",2,2,PF_HEAL|PF_KI,0,{
 {"toribot",AM_RIVAL,94,23,0,AM_WITH},{"arale",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Visita del creador","The Creator's Visit",2,2,PF_HEAL|PF_KI,0,{
 {"toribot",AM_BY,-4,12,6,AM_SHOT},{"neko",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"preecho",AM_RIVAL,49,23,0,AM_OPEN},{"goku",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"preecho",AM_RIVAL,110,25,0,AM_OPEN},{"jiren",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_FORCE|PF_BURN,0,{
 {"nigrissi",AM_RIVAL,166,21,0,AM_OPEN},{"goku",AM_RIVAL,-146,23,1,AM_SHOT},NO,NO,NO}},
{"Combate del Multiverso","Multiverse Match",2,2,PF_HEAL|PF_BURN,0,{
 {"nigrissi",AM_BY,0,6,0,AM_WITH},{"ribrianne",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Puntería de la Cinta Roja","Red Ribbon Marksmen",2,2,PF_BURN,0,{
 {"carmine",AM_RIVAL,148,19,0,AM_OPEN},{"gamma",AM_RIVAL,-128,21,0,AM_SHOT},NO,NO,NO}},
{"Secuestro fallido","A Failed Kidnapping",2,2,PF_DRAIN,0,{
 {"carmine",AM_BY,0,8,0,AM_WITH},{"pan",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Herencia de la Cinta Roja","Red Ribbon Legacy",2,2,PF_KI|PF_FORCE,0,{
 {"magenta",AM_RIVAL,60,27,12,AM_WITH},{"gero",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"Infiltrado en la base","Inside the Base",2,2,PF_BURN,0,{
 {"carmine",AM_RIVAL,88,20,0,AM_WITH},{"piccolo",AM_RIVAL,-88,20,0,AM_WITH},NO,NO,NO}},
{"Infiltrado en la base","Inside the Base",2,2,PF_BURN,0,{
 {"magenta",AM_BY,-4,13,6,AM_SHOT},{"piccolo",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Infiltrado en la base","Inside the Base",2,2,PF_BURN,0,{
 {"beta",AM_RIVAL,88,20,13,AM_WITH},{"piccolo",AM_RIVAL,-88,20,13,AM_SHOT},NO,NO,NO}},
{"Prototipo de héroe","Prototype Hero",2,2,PF_BURN,0,{
 {"beta",AM_RIVAL,154,21,0,AM_OPEN},{"gohan",AM_RIVAL,-134,23,0,AM_SHOT},NO,NO,NO}},
{"Asalto en Cereal","Assault on Cereal",2,2,PF_BURN,0,{
 {"macki",AM_RIVAL,82,20,1,AM_WITH},{"vegeta",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Asalto en Cereal","Assault on Cereal",2,2,PF_BURN,0,{
 {"macki",AM_BY,-4,13,7,AM_SHOT},{"goku",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Socios del crimen","Partners in Crime",2,2,PF_BURN|PF_DRAIN,0,{
 {"macki",AM_RIVAL,67,24,0,AM_OPEN},{"freezer",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Socios del crimen","Partners in Crime",2,2,PF_BURN|PF_DRAIN,0,{
 {"gas",AM_RIVAL,48,27,11,AM_WITH},{"freezer",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"El caso Watagash","The Watagash Case",2,2,PF_BURN|PF_KI,0,{
 {"barbarian",AM_RIVAL,104,23,0,AM_OPEN},{"jaco",AM_RIVAL,-39,23,6,AM_WITH+10},NO,NO,NO}},
{"Fuerza parasitada","Parasitised Strength",2,2,PF_FORCE,0,{
 {"barbarian",AM_BY,3,8,0,AM_OPEN},{"goten",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Fuerza parasitada","Parasitised Strength",2,2,PF_FORCE,0,{
 {"barbarian",AM_RIVAL,106,20,12,AM_WITH},{"gohan",AM_RIVAL,-106,20,12,AM_SHOT},NO,NO,NO}},
{"El parásito y el héroe","The Parasite and the Hero",2,2,PF_FORCE|PF_LIFE,0,{
 {"watagash",AM_BY,3,10,0,AM_OPEN},{"gohan",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"El parásito y la fusión","Parasite and Fusion",2,2,PF_FORCE|PF_LIFE,0,{
 {"watagash",AM_RIVAL,88,18,11,AM_WITH},{"gotenks",AM_RIVAL,-88,18,11,AM_SHOT},NO,NO,NO}},
{"El rapto de Gohan","Gohan's Abduction",2,2,PF_BURN,0,{
 {"spice",AM_RIVAL,76,21,1,AM_WITH},{"gohan",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Ataque al castillo","Attack on the Castle",2,2,PF_BURN,0,{
 {"spice",AM_BY,-4,14,7,AM_SHOT},{"piccolo",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Ataque al castillo","Attack on the Castle",2,2,PF_BURN,0,{
 {"spice",AM_RIVAL,61,25,0,AM_OPEN},{"krilin",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Compañeros de la Grulla","Crane School Classmates",2,2,PF_FORCE|PF_DRAIN,0,{
 {"yurin",AM_RIVAL,122,23,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-57,23,5,AM_WITH+10},NO,NO,NO}},
{"Magia del sello","Sealing Magic",2,2,PF_DRAIN,0,{
 {"yurin",AM_BY,3,8,0,AM_OPEN},{"roshi",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Compañeros de la Grulla","Crane School Classmates",2,2,PF_FORCE|PF_DRAIN,0,{
 {"yurin",AM_RIVAL,94,20,11,AM_WITH},{"chaoz",AM_RIVAL,-94,20,11,AM_SHOT},NO,NO,NO}},
{"Encuentro inesperado","Unexpected Encounter",2,2,PF_BURN,0,{
 {"yurin",AM_RIVAL,160,21,0,AM_OPEN},{"goku",AM_RIVAL,-140,23,1,AM_SHOT},NO,NO,NO}},
{"Resistencia del futuro","Future Resistance",2,2,PF_HEAL|PF_LAST,0,{
 {"future mai",AM_RIVAL,66,24,12,AM_WITH},{"goku",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Resistencia del futuro","Future Resistance",2,2,PF_HEAL|PF_LAST,0,{
 {"future mai",AM_RIVAL,94,21,0,AM_WITH},{"vegeta",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Resistencia del futuro","Future Resistance",2,2,PF_HEAL|PF_LAST,0,{
 {"future mai",AM_BY,-4,14,6,AM_SHOT},{"gohan futuro",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Bala trampa","Decoy Shot",2,2,PF_DRAIN,0,{
 {"future mai",AM_RIVAL,49,25,0,AM_OPEN},{"goku black",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Resistencia del futuro","Future Resistance",2,2,PF_HEAL|PF_LAST,0,{
 {"future yajirobe",AM_BY,3,7,0,AM_OPEN},{"trunks",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Vida de campeones","Champions' Life",2,2,PF_HEAL|PF_KI,0,{
 {"muesli",AM_RIVAL,106,19,12,AM_WITH},{"penne",AM_RIVAL,-106,19,12,AM_SHOT},NO,NO,NO}},
{"Un día tranquilo","A Quiet Day",2,2,PF_HEAL|PF_KI,0,{
 {"muesli",AM_RIVAL,172,20,0,AM_OPEN},{"goku",AM_RIVAL,-152,22,2,AM_SHOT},NO,NO,NO}},
{"Un día tranquilo","A Quiet Day",2,2,PF_HEAL|PF_KI,0,{
 {"muesli",AM_BY,-1,9,0,AM_WITH},{"satan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Un día tranquilo","A Quiet Day",2,2,PF_HEAL|PF_KI,0,{
 {"penne",AM_RIVAL,154,18,0,AM_OPEN},{"satan",AM_RIVAL,-134,20,1,AM_SHOT},NO,NO,NO}},
{"Un día tranquilo","A Quiet Day",2,2,PF_HEAL|PF_KI,0,{
 {"penne",AM_BY,-1,7,0,AM_WITH},{"goku",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Mensajeros sin poder","Powerless Messengers",2,2,PF_HEAL|PF_KI,0,{
 {"penne",AM_RIVAL,66,26,10,AM_WITH},{"monaka",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Choque inesperado","Unexpected Clash",2,2,PF_FORCE|PF_BURN,0,{
 {"redict",AM_RIVAL,67,25,0,AM_OPEN},{"goku",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Choque inesperado","Unexpected Clash",2,2,PF_FORCE|PF_BURN,0,{
 {"redict",AM_RIVAL,98,23,0,AM_OPEN},{"vegeta",AM_RIVAL,-33,23,6,AM_WITH+10},NO,NO,NO}},
{"Choque inesperado","Unexpected Clash",2,2,PF_FORCE|PF_BURN,0,{
 {"redict",AM_BY,3,8,0,AM_OPEN},{"trunks",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Suma de villanos","Sum of Villains",2,2,PF_LIFE|PF_FORCE,0,{
 {"cellbuzer",AM_RIVAL,55,24,0,AM_OPEN},{"cell -vegeta",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Suma de villanos","Sum of Villains",2,2,PF_LIFE|PF_FORCE,0,{
 {"cellbuzer",AM_RIVAL,116,26,0,AM_OPEN},{"freezer",AM_RIVAL,-51,26,6,AM_WITH+10},NO,NO,NO}},
{"Suma de villanos","Sum of Villains",2,2,PF_LIFE|PF_FORCE,0,{
 {"cellbuzer",AM_BY,3,7,0,AM_OPEN},{"buu",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Todos los rivales a la vez","All Rivals at Once",2,2,PF_FORCE|PF_LAST,0,{
 {"cellbuzer",AM_RIVAL,88,19,12,AM_WITH},{"goku",AM_RIVAL,-88,19,12,AM_SHOT},NO,NO,NO}},
{"Baile de chicas","The Girls' Dance",2,2,PF_FORCE|PF_HEAL,0,{
 {"fusion chicas",AM_RIVAL,94,20,13,AM_WITH},{"goku",AM_RIVAL,-94,20,13,AM_SHOT},NO,NO,NO}},
{"Baile de chicas","The Girls' Dance",2,2,PF_FORCE|PF_HEAL,0,{
 {"fusion chicas",AM_RIVAL,160,21,0,AM_OPEN},{"gotenks",AM_RIVAL,-140,23,0,AM_SHOT},NO,NO,NO}},
{"Baile de chicas","The Girls' Dance",2,2,PF_FORCE|PF_HEAL,0,{
 {"fusion chicas",AM_BY,0,6,0,AM_WITH},{"videl",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Baile de chicas","The Girls' Dance",2,2,PF_FORCE|PF_HEAL,0,{
 {"fusion chicas",AM_RIVAL,72,25,12,AM_WITH},{"18",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"La nueva esperanza","The New Hope",2,2,PF_FORCE|PF_LAST,0,{
 {"kirano",AM_BY,3,9,0,AM_OPEN},{"*hope",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"El padre equivocado","The Wrong Father",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta black",AM_RIVAL,54,27,11,AM_WITH},{"trunks",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Rosé contra azul","Rosé Against Blue",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta black",AM_RIVAL,82,20,2,AM_WITH},{"goku",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Reflejo del príncipe","The Prince's Reflection",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta black",AM_BY,-4,13,5,AM_SHOT},{"vegeta",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Plan Cero Saiyans","Zero Saiyans Plan",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta black",AM_RIVAL,67,24,0,AM_OPEN},{"zamas",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Corrupción de Sadala","Corruption of Sadala",2,2,PF_FORCE|PF_BURN,0,{
 {"salaga",AM_RIVAL,70,23,2,AM_WITH},{"goku",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Corrupción de Sadala","Corruption of Sadala",2,2,PF_FORCE|PF_BURN,0,{
 {"salaga",AM_BY,-4,12,5,AM_SHOT},{"vegeta",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Generales de Sadala","Generals of Sadala",2,2,PF_FORCE|PF_BURN,0,{
 {"salaga",AM_RIVAL,55,23,0,AM_OPEN},{"dromel",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Sacrificio demoníaco","Demonic Sacrifice",2,2,PF_FORCE|PF_LAST,0,{
 {"doola",AM_BY,-4,14,7,AM_SHOT},{"goku",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Sacrificio demoníaco","Demonic Sacrifice",2,2,PF_FORCE|PF_LAST,0,{
 {"doola",AM_RIVAL,67,25,0,AM_OPEN},{"vegeta",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Sacrificio demoníaco","Demonic Sacrifice",2,2,PF_FORCE|PF_LAST,0,{
 {"doola",AM_RIVAL,98,23,0,AM_OPEN},{"dabura",AM_RIVAL,-33,23,5,AM_WITH+10},NO,NO,NO}},
{"Sacrificio demoníaco","Demonic Sacrifice",2,2,PF_FORCE|PF_LAST,0,{
 {"doola",AM_BY,3,8,0,AM_OPEN},{"broly",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Aprendices de destructor","Destroyers in Training",2,2,PF_FORCE|PF_BURN,0,{
 {"dromel",AM_BY,0,8,0,AM_WITH},{"bills",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Aprendices de destructor","Destroyers in Training",2,2,PF_FORCE|PF_BURN,0,{
 {"amaron",AM_RIVAL,66,27,11,AM_WITH},{"bills",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Aprendices de destructor","Destroyers in Training",2,2,PF_FORCE|PF_BURN,0,{
 {"dromel",AM_RIVAL,94,20,2,AM_WITH},{"vegeta",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Aprendices de destructor","Destroyers in Training",2,2,PF_FORCE|PF_BURN,0,{
 {"amaron",AM_BY,-4,13,5,AM_SHOT},{"vegeta",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Furia desatada","Unleashed Fury",2,2,PF_FORCE|PF_LAST,0,{
 {"amaron",AM_RIVAL,49,24,0,AM_OPEN},{"caulifla",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"La armadura Kebia","The Kebia Armour",2,2,PF_HEAL|PF_FORCE,0,{
 {"pepino",AM_RIVAL,110,26,0,AM_OPEN},{"goku",AM_RIVAL,-45,26,6,AM_WITH+10},NO,NO,NO}},
{"La armadura Kebia","The Kebia Armour",2,2,PF_HEAL|PF_FORCE,0,{
 {"pepino",AM_BY,3,7,0,AM_OPEN},{"vegeta",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"La armadura Kebia","The Kebia Armour",2,2,PF_HEAL|PF_FORCE,0,{
 {"pepino",AM_RIVAL,112,19,12,AM_WITH},{"broly",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"Heredera de Sadala","Heir of Sadala",2,2,PF_FORCE|PF_LAST,0,{
 {"rey sadala",AM_RIVAL,88,20,13,AM_WITH},{"caulifla",AM_RIVAL,-88,20,13,AM_SHOT},NO,NO,NO}},
{"Heredera de Sadala","Heir of Sadala",2,2,PF_FORCE|PF_LAST,0,{
 {"rey sadala",AM_RIVAL,154,21,0,AM_OPEN},{"kale",AM_RIVAL,-134,23,0,AM_SHOT},NO,NO,NO}},
{"Los primeros legendarios","The First Legends",2,2,PF_FORCE|PF_LAST,0,{
 {"rey sadala",AM_BY,0,6,0,AM_WITH},{"broly",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Saiyans de la antigüedad","Ancient Saiyans",2,2,PF_FORCE|PF_LAST,0,{
 {"rey sadala",AM_RIVAL,66,25,12,AM_WITH},{"shallot",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Dos coronas saiyans","Two Saiyan Crowns",2,2,PF_FORCE|PF_BURN,0,{
 {"rey sadala",AM_RIVAL,94,22,0,AM_WITH},{"rey vegeta",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Lección de Vados","Vados' Lesson",2,2,PF_FORCE|PF_KI,0,{
 {"vados",AM_RIVAL,70,23,1,AM_WITH},{"goku",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Lección de Vados","Vados' Lesson",2,2,PF_FORCE|PF_KI,0,{
 {"vados",AM_BY,-4,12,7,AM_SHOT},{"hit",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Lección de Vados","Vados' Lesson",2,2,PF_FORCE|PF_KI,0,{
 {"vados",AM_RIVAL,55,23,0,AM_OPEN},{"cabba",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Lección de Vados","Vados' Lesson",2,2,PF_FORCE|PF_KI,0,{
 {"vados",AM_RIVAL,116,25,0,AM_OPEN},{"caulifla",AM_RIVAL,-51,25,5,AM_WITH+10},NO,NO,NO}},
{"Una venganza paciente","A Patient Revenge",2,2,PF_BURN|PF_DRAIN,0,{
 {"paragus",AM_RIVAL,72,27,12,AM_WITH},{"vegeta",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"Una venganza paciente","A Patient Revenge",2,2,PF_BURN|PF_DRAIN,0,{
 {"paragus",AM_RIVAL,70,20,0,AM_WITH},{"goku",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Trato con el emperador","A Deal With the Emperor",2,2,PF_FORCE|PF_LAST,0,{
 {"paragus",AM_BY,-4,13,6,AM_SHOT},{"freezer",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"El rastreador robado","The Stolen Scouter",2,2,PF_HEAL|PF_DRAIN,0,{
 {"cheelai",AM_RIVAL,55,24,0,AM_OPEN},{"freezer",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Disparo por la espalda","Shot in the Back",2,2,PF_FORCE|PF_DRAIN,0,{
 {"sorbet",AM_BY,-4,15,5,AM_SHOT},{"gohan",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Disparo por la espalda","Shot in the Back",2,2,PF_FORCE|PF_DRAIN,0,{
 {"sorbet",AM_RIVAL,67,22,0,AM_OPEN},{"goku",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Invasión de los mil","Invasion of the Thousand",2,2,PF_FORCE,0,{
 {"shisame",AM_RIVAL,88,19,13,AM_WITH},{"piccolo",AM_RIVAL,-88,19,13,AM_SHOT},NO,NO,NO}},
{"Invasión de los mil","Invasion of the Thousand",2,2,PF_FORCE,0,{
 {"shisame",AM_RIVAL,154,20,0,AM_OPEN},{"roshi",AM_RIVAL,-134,22,0,AM_SHOT},NO,NO,NO}},
{"Veterano cruel","Cruel Veteran",2,2,PF_FORCE|PF_BURN,0,{
 {"tagoma",AM_RIVAL,100,21,12,AM_WITH},{"gohan",AM_RIVAL,-100,21,12,AM_SHOT},NO,NO,NO}},
{"Cuerpo prestado","Borrowed Body",2,2,PF_FORCE|PF_DRAIN,0,{
 {"tagoma",AM_RIVAL,166,18,0,AM_OPEN},{"ginyu",AM_RIVAL,-146,20,2,AM_SHOT},NO,NO,NO}},
{"Un cabezazo oportuno","A Timely Headbutt",2,2,PF_DRAIN,0,{
 {"tagoma",AM_BY,-1,7,0,AM_WITH},{"gotenks",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Ráfaga de energía infinita","Infinite Energy Barrage",2,2,PF_KI|PF_STOCK,0,{
 {"17",AM_RIVAL,70,22,1,AM_WITH},{"18 super",AM_RIVAL,-70,22,0,AM_WITH},NO,NO,NO}},
{"Majin contra príncipe","Majin Against Prince",2,2,PF_FORCE|PF_BURN,0,{
 {"majin duu",AM_RIVAL,154,21,0,AM_OPEN},{"vegeta",AM_RIVAL,-134,23,2,AM_SHOT},NO,NO,NO}},
{"Potara de dos universos","Potara of Two Universes",2,2,PF_FORCE,0,{
 {"kefla",AM_RIVAL,88,21,1,AM_WITH},{"vegetto",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Choque de universos","Clash of Universes",2,2,PF_FORCE,0,{
 {"kefla",AM_BY,-4,14,7,AM_SHOT},{"goku",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Hermanos mayores y menores","Big and Little Brothers",2,2,PF_FORCE,0,{
 {"gotenks",AM_BY,-1,9,0,AM_WITH},{"gohan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Batalla en la Habitación","Time Chamber Battle",2,2,PF_BURN,0,{
 {"gotenks",AM_RIVAL,54,24,11,AM_WITH},{"buu",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha padre e hijo","Father-Son Kamehameha",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,110,24,0,AM_OPEN},{"gohan",AM_RIVAL,-45,24,6,AM_WITH+10},NO,NO,NO}},
{"Destello Final Kamehameha","Final Kamehameha",2,2,PF_FORCE,0,{
 {"goku",AM_BY,3,9,0,AM_OPEN},{"vegeta",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Destello padre e hijo","Father-Son Galick Gun",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,94,23,1,AM_WITH},{"trunks",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Ataque de los mejores amigos","Best Friends' Attack",2,2,PF_KI,0,{
 {"goten",AM_RIVAL,48,24,12,AM_WITH},{"trunks",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha en familia","Family Kamehameha",2,2,PF_HEAL,0,{
 {"goku",AM_RIVAL,43,23,0,AM_OPEN},{"goten",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Kamehameha de los hermanos","Brothers' Kamehameha",2,2,PF_KI,0,{
 {"gohan",AM_RIVAL,94,20,13,AM_WITH},{"goten",AM_RIVAL,-94,20,13,AM_SHOT},NO,NO,NO}},
{"Kamehameha padre e hija","Father-Daughter Kamehameha",2,2,PF_HEAL,0,{
 {"gohan",AM_RIVAL,160,21,0,AM_OPEN},{"pan",AM_RIVAL,-140,23,0,AM_SHOT},NO,NO,NO}},
{"Kamehameha de abuelo y nieta","Grandpa's Kamehameha",2,2,PF_HEAL,0,{
 {"goku",AM_RIVAL,106,18,12,AM_WITH},{"pan",AM_RIVAL,-106,18,12,AM_SHOT},NO,NO,NO}},
{"Madre e hija","Mother and Daughter",2,2,PF_HEAL|PF_KI,0,{
 {"videl",AM_RIVAL,72,25,12,AM_WITH},{"pan",AM_RIVAL,-72,25,3,AM_SHOT},NO,NO,NO}},
{"Viaje por las estrellas","Trip Through the Stars",2,2,PF_KI,0,{
 {"pan",AM_RIVAL,88,20,11,AM_WITH},{"trunks",AM_RIVAL,-88,20,11,AM_SHOT},NO,NO,NO}},
{"La niña de sus ojos","Daddy's Girl",2,2,PF_HEAL,0,{
 {"vegeta",AM_RIVAL,94,21,12,AM_WITH},{"bra",AM_RIVAL,-94,21,12,AM_SHOT},NO,NO,NO}},
{"Herederos de la Corporación Cápsula","Capsule Heirs",2,2,PF_KI,0,{
 {"trunks",AM_RIVAL,160,18,0,AM_OPEN},{"bra",AM_RIVAL,-140,20,2,AM_SHOT},NO,NO,NO}},
{"Nueva generación","New Generation",2,2,PF_KI,0,{
 {"pan",AM_BY,-4,13,5,AM_SHOT},{"bra",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Los Grandes Saiyaman","The Great Saiyamen",2,2,PF_HEAL,0,{
 {"gohan",AM_RIVAL,172,20,0,AM_OPEN},{"videl",AM_RIVAL,-152,22,1,AM_SHOT},NO,NO,NO}},
{"Primera lección de vuelo","First Flying Lesson",2,2,PF_KI,0,{
 {"goten",AM_BY,-1,9,0,AM_WITH},{"videl",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Los deberes, lo primero","Homework First",2,2,PF_HEAL|PF_FORCE,0,{
 {"gohan",AM_BY,-4,12,5,AM_SHOT},{"milk",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Kamehameha del abuelo","Grandpa Gohan's Kamehameha",2,2,PF_HEAL,0,{
 {"abuelo gohan",AM_BY,-1,7,0,AM_WITH},{"goku",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Lazo de sangre saiyan","Saiyan Bloodline",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,61,24,0,AM_OPEN},{"bardock",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Abuelo y nieto saiyan","Saiyan Grandfather and Grandson",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,112,21,11,AM_WITH},{"bardock",AM_RIVAL,-112,21,11,AM_SHOT},NO,NO,NO}},
{"El recuerdo de una madre","A Mother's Memory",2,2,PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,3,7,0,AM_OPEN},{"gine",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Hermanos de sangre","Blood Brothers",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,94,19,13,AM_WITH},{"raditz",AM_RIVAL,-94,19,13,AM_SHOT},NO,NO,NO}},
{"Tío y sobrino","Uncle and Nephew",2,2,PF_BURN,0,{
 {"gohan",AM_RIVAL,60,26,10,AM_WITH},{"raditz",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_STOCK,0,{
 {"bardock",AM_RIVAL,66,27,11,AM_WITH},{"tora",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_STOCK,0,{
 {"bardock",AM_RIVAL,94,20,2,AM_WITH},{"borgos",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI,0,{
 {"toma",AM_BY,3,8,0,AM_OPEN},{"fasha",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Lección de Super Saiyan","Super Saiyan Lesson",2,2,PF_KI,0,{
 {"goku",AM_BY,-4,15,7,AM_SHOT},{"caulifla",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Maestro y heredero","Master and Heir",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,61,22,0,AM_OPEN},{"uub",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"La otra mitad","The Other Half",2,2,PF_HEAL|PF_FORCE,0,{
 {"uub",AM_BY,-4,13,6,AM_SHOT},{"buu",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Viejos rivales del desierto","Old Desert Rivals",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,76,23,0,AM_WITH},{"yamcha",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Finalistas del Torneo","Tournament Finalists",2,2,PF_BURN,0,{
 {"goku",AM_BY,-4,12,6,AM_SHOT},{"tenshinhan",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Encuentro en Villa Pingüino","Penguin Village Meeting",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,116,24,0,AM_OPEN},{"arale",AM_RIVAL,-51,24,6,AM_WITH+10},NO,NO,NO}},
{"Entrenamiento en el Palacio","Training at the Lookout",2,2,PF_KI|PF_HEAL,0,{
 {"goku",AM_BY,3,9,0,AM_OPEN},{"popo",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Honor en la arena","Honour in the Ring",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,88,21,12,AM_WITH},{"nam",AM_RIVAL,-88,21,12,AM_SHOT},NO,NO,NO}},
{"Alumno y maestro asesino","Pupil and Assassin",2,2,PF_BURN,0,{
 {"tenshinhan",AM_BY,3,7,0,AM_OPEN},{"tao",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Duelo de cálculo","Battle of Sums",2,2,PF_KI,0,{
 {"krilin",AM_BY,-1,7,0,AM_WITH},{"chaoz",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Supervivientes de Namek","Namek Survivors",2,2,PF_HEAL,0,{
 {"krilin",AM_RIVAL,88,22,1,AM_WITH},{"gohan",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Tregua en Namek","Truce on Namek",2,2,PF_BURN,0,{
 {"krilin",AM_BY,-4,15,7,AM_SHOT},{"vegeta",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Orgullo contra Célula","Pride Against Cell",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,43,22,0,AM_OPEN},{"gohan",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Viajero del tiempo","Time Traveller",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,54,25,11,AM_WITH},{"trunks",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"Entrenamiento de media saiyans","Half-Saiyan Training",2,2,PF_KI,0,{
 {"gohan",AM_RIVAL,55,24,0,AM_OPEN},{"trunks",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"El verdadero campeón","The True Champion",2,2,PF_HEAL|PF_KI,0,{
 {"goku",AM_BY,-4,15,5,AM_SHOT},{"satan",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Amigos del alma","Best of Friends",2,2,PF_HEAL|PF_STOCK,0,{
 {"satan",AM_BY,3,7,0,AM_OPEN},{"buu",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Pelea y pasteles","Fights and Cakes",2,2,PF_HEAL,0,{
 {"goku",AM_RIVAL,98,24,0,AM_OPEN},{"buu -kid -super",AM_RIVAL,-33,24,6,AM_WITH+10},NO,NO,NO}},
{"Rivales de siempre","Lifelong Rivals",2,2,PF_BURN,0,{
 {"goku",AM_BY,3,9,0,AM_OPEN},{"piccolo",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Fusión de almas namek","Namekian Souls",2,2,PF_HEAL,0,{
 {"piccolo",AM_RIVAL,55,25,0,AM_OPEN},{"nail",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Dos mitades","Two Halves",2,2,PF_KI,0,{
 {"piccolo",AM_RIVAL,116,23,0,AM_OPEN},{"kami",AM_RIVAL,-51,23,6,AM_WITH+10},NO,NO,NO}},
{"Herencia demoníaca","Demon Heritage",2,2,PF_BURN,0,{
 {"piccolo",AM_BY,3,8,0,AM_OPEN},{"rey demonio",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Herencia demoníaca","Demon Heritage",2,2,PF_BURN,0,{
 {"piccolo",AM_RIVAL,88,20,12,AM_WITH},{"daimaoh",AM_RIVAL,-88,20,12,AM_SHOT},NO,NO,NO}},
{"Hijos del Rey Demonio","Demon King's Children",2,2,PF_BURN,0,{
 {"tambourine",AM_RIVAL,106,19,12,AM_WITH},{"drum",AM_RIVAL,-106,19,12,AM_SHOT},NO,NO,NO}},
{"Namek de dos universos","Namek of Two Universes",2,2,PF_HEAL,0,{
 {"piccolo",AM_BY,-4,14,7,AM_SHOT},{"saonel",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Namek de dos universos","Namek of Two Universes",2,2,PF_HEAL,0,{
 {"piccolo",AM_RIVAL,43,25,0,AM_OPEN},{"pirina",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Tensión en el Palacio","Lookout Guard",2,2,PF_BURN,0,{
 {"piccolo",AM_RIVAL,104,23,0,AM_OPEN},{"krilin",AM_RIVAL,-39,23,5,AM_WITH+10},NO,NO,NO}},
{"Defensa del Palacio","Lookout Defence",2,2,PF_BURN,0,{
 {"piccolo",AM_BY,3,8,0,AM_OPEN},{"tenshinhan",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Lección de Kaio","King Kai's Lesson",2,2,PF_KI|PF_FORCE,0,{
 {"goku",AM_RIVAL,88,22,0,AM_WITH},{"king kai",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Campeones del Otro Mundo","Other World Champions",2,2,PF_FORCE,0,{
 {"goku",AM_BY,-4,15,6,AM_SHOT},{"paikuhan",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"La ayuda de los dioses","Help of the Gods",2,2,PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,43,22,0,AM_OPEN},{"kaiosama",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"La ayuda de los dioses","Help of the Gods",2,2,PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,104,24,0,AM_OPEN},{"kibitoshin",AM_RIVAL,-39,24,4,AM_WITH+10},NO,NO,NO}},
{"La Espada Z","The Z Sword",2,2,PF_FORCE|PF_KI,0,{
 {"gohan",AM_BY,-1,9,0,AM_WITH},{"kibitoshin",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Padre e hijo del clan Frío","Cold Clan Father and Son",2,2,PF_BURN,0,{
 {"freezer",AM_BY,3,8,0,AM_OPEN},{"cold",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Imperio del clan Frío","Cold Clan Empire",2,2,PF_BURN,0,{
 {"cooler",AM_RIVAL,104,25,0,AM_OPEN},{"cold",AM_RIVAL,-39,25,6,AM_WITH+10},NO,NO,NO}},
{"Ejército de Freezer","Frieza's Army",2,2,PF_BURN,0,{
 {"zarbon",AM_RIVAL,43,24,0,AM_OPEN},{"cui",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Ejército de Freezer","Frieza's Army",2,2,PF_BURN,0,{
 {"dodoria",AM_RIVAL,94,21,12,AM_WITH},{"cui",AM_RIVAL,-94,21,12,AM_SHOT},NO,NO,NO}},
{"Ejército de Freezer","Frieza's Army",2,2,PF_BURN,0,{
 {"dodoria",AM_RIVAL,160,18,0,AM_OPEN},{"appule",AM_RIVAL,-140,20,2,AM_SHOT},NO,NO,NO}},
{"El Escuadrón Acorazado","The Armoured Squadron",2,2,PF_BURN,0,{
 {"salza",AM_RIVAL,112,20,12,AM_WITH},{"neiz",AM_RIVAL,-112,20,12,AM_SHOT},NO,NO,NO}},
{"Fuerzas Especiales Ginyu","Ginyu Force",2,2,PF_BURN,0,{
 {"recoome",AM_BY,-1,9,0,AM_WITH},{"burter",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Fuerzas Especiales Ginyu","Ginyu Force",2,2,PF_BURN,0,{
 {"recoome",AM_RIVAL,48,24,11,AM_WITH},{"jeice",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Fuerzas Especiales Ginyu","Ginyu Force",2,2,PF_BURN,0,{
 {"burter",AM_RIVAL,54,25,12,AM_WITH},{"guldo",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"Fuerzas Especiales Ginyu","Ginyu Force",2,2,PF_BURN,0,{
 {"jeice",AM_BY,0,8,0,AM_WITH},{"guldo",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Élite saiyan","Saiyan Elite",2,2,PF_FORCE,0,{
 {"vegeta",AM_BY,-4,15,6,AM_SHOT},{"nappa",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Cosecha de Saibaiman","Saibaiman Harvest",2,2,PF_BURN,0,{
 {"saibaiman",AM_RIVAL,67,22,0,AM_OPEN},{"saibaiman",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"La misma cara","The Same Face",2,2,PF_FORCE,0,{
 {"turles",AM_RIVAL,148,19,0,AM_OPEN},{"goku",AM_RIVAL,-128,21,0,AM_SHOT},NO,NO,NO}},
{"El Ejército Trituradora","The Crusher Corps",2,2,PF_KI,0,{
 {"turles",AM_BY,0,8,0,AM_WITH},{"crusher",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Saiyans de clase baja","Low-Class Saiyans",2,2,PF_FORCE,0,{
 {"turles",AM_RIVAL,60,27,12,AM_WITH},{"bardock",AM_RIVAL,-60,27,3,AM_SHOT},NO,NO,NO}},
{"Perfección en familia","Perfect Family",2,2,PF_FORCE,0,{
 {"cell -vegeta",AM_RIVAL,116,23,0,AM_OPEN},{"cell jr",AM_RIVAL,-51,23,4,AM_WITH+10},NO,NO,NO}},
{"Trío de androides","Android Trio",2,2,PF_BURN,0,{
 {"13",AM_BY,-4,14,5,AM_SHOT},{"14 -u",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Trío de androides","Android Trio",2,2,PF_BURN,0,{
 {"13",AM_RIVAL,43,25,0,AM_OPEN},{"15",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"El amigo de la montaña","The Mountain Friend",2,2,PF_HEAL,0,{
 {"8",AM_RIVAL,55,23,0,AM_OPEN},{"goku",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Superhéroes","Super Heroes",2,2,PF_FORCE,0,{
 {"gamma",AM_RIVAL,122,26,0,AM_OPEN},{"piccolo",AM_RIVAL,-57,26,6,AM_WITH+10},NO,NO,NO}},
{"Superhéroes","Super Heroes",2,2,PF_FORCE,0,{
 {"gamma",AM_BY,3,7,0,AM_OPEN},{"gohan",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Orgullo Majin","Majin Pride",2,2,PF_FORCE|PF_BURN,0,{
 {"babidi",AM_RIVAL,76,21,1,AM_WITH},{"vegeta",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Los siervos de Babidi","Babidi's Servants",2,2,PF_BURN|PF_STOCK,0,{
 {"babidi",AM_BY,-4,14,7,AM_SHOT},{"spopovich",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Ladrones de energía","Energy Thieves",2,2,PF_BURN|PF_KI,0,{
 {"spopovich",AM_RIVAL,66,27,10,AM_WITH},{"yamu",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Bajo el mismo sello","Under the Same Mark",2,2,PF_BURN,0,{
 {"dabura",AM_BY,3,7,0,AM_OPEN},{"buu",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Puertas del infierno","Gates of Hell",2,2,PF_BURN,0,{
 {"janemba",AM_BY,-1,7,0,AM_WITH},{"dabura",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Experimento oscuro","Dark Experiment",2,2,PF_FORCE,0,{
 {"mira",AM_RIVAL,104,25,0,AM_OPEN},{"fuu",AM_RIVAL,-39,25,4,AM_WITH+10},NO,NO,NO}},
{"Hermanos del mundo demonio","Demon Realm Siblings",2,2,PF_BURN,0,{
 {"towa",AM_RIVAL,100,21,12,AM_WITH},{"dabura",AM_RIVAL,-100,21,12,AM_SHOT},NO,NO,NO}},
{"Piratas galácticos","Galactic Pirates",2,2,PF_BURN,0,{
 {"bojack",AM_RIVAL,116,23,0,AM_OPEN},{"bido",AM_RIVAL,-51,23,6,AM_WITH+10},NO,NO,NO}},
{"Piratas galácticos","Galactic Pirates",2,2,PF_BURN,0,{
 {"bojack",AM_BY,3,8,0,AM_OPEN},{"bujin",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Los demonios de Garlic","Garlic's Demons",2,2,PF_BURN,0,{
 {"garlic",AM_RIVAL,88,20,12,AM_WITH},{"spice",AM_RIVAL,-88,20,12,AM_SHOT},NO,NO,NO}},
{"El clan de Slug","Slug's Clan",2,2,PF_BURN,0,{
 {"slug",AM_RIVAL,49,25,0,AM_OPEN},{"clan",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Rumbo al Mundo de los Demonios","Into the Demon Realm",2,2,PF_KI,0,{
 {"glorio",AM_RIVAL,60,24,10,AM_WITH},{"vegeta",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Los exiliados de Vampa","Exiles of Vampa",2,2,PF_HEAL|PF_FORCE,0,{
 {"broly",AM_RIVAL,66,25,11,AM_WITH},{"cheelai",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Saiyans sin límite","Limitless Saiyans",2,2,PF_FORCE,0,{
 {"goku",AM_BY,0,8,0,AM_WITH},{"broly",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Sangre de élite","Elite Blood",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,98,26,0,AM_OPEN},{"broly",AM_RIVAL,-33,26,4,AM_WITH+10},NO,NO,NO}},
{"Dragones oscuros","Shadow Dragons",2,2,PF_BURN,0,{
 {"shenron",AM_RIVAL,154,18,0,AM_OPEN},{"shenron",AM_RIVAL,-134,20,1,AM_SHOT},NO,NO,NO}},
{"Metal de M-2","Metal of M-2",2,2,PF_KI,0,{
 {"rilld",AM_RIVAL,110,24,0,AM_OPEN},{"rilld",AM_RIVAL,-45,24,6,AM_WITH+10},NO,NO,NO}},
{"Últimos del Universo 7","Last of Universe 7",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,61,24,0,AM_OPEN},{"17",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Alianza del Torneo del Poder","Tournament of Power Alliance",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,122,26,0,AM_OPEN},{"freezer",AM_RIVAL,-57,26,5,AM_WITH+10},NO,NO,NO}},
{"Trampa del Universo 7","Universe 7 Trap",2,2,PF_BURN,0,{
 {"freezer",AM_BY,-4,12,7,AM_SHOT},{"17",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Rivales del Torneo","Tournament Rivals",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,94,19,11,AM_WITH},{"jiren",AM_RIVAL,-94,19,11,AM_SHOT},NO,NO,NO}},
{"Asesino y guerrero","Assassin and Warrior",2,2,PF_BURN,0,{
 {"goku",AM_RIVAL,160,20,0,AM_OPEN},{"hit",AM_RIVAL,-140,22,1,AM_SHOT},NO,NO,NO}},
{"Tiempo y fuerza","Time and Strength",2,2,PF_BURN,0,{
 {"hit",AM_RIVAL,172,18,0,AM_OPEN},{"jiren",AM_RIVAL,-152,20,0,AM_SHOT},NO,NO,NO}},
{"Metal y orgullo","Metal and Pride",2,2,PF_BURN,0,{
 {"vegeta",AM_BY,3,8,0,AM_OPEN},{"magetta",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 6","Team Universe 6",2,2,PF_BURN,0,{
 {"frost",AM_BY,3,9,0,AM_OPEN},{"cabba",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Entrenamiento divino","Divine Training",2,2,PF_KI|PF_HEAL,0,{
 {"goku",AM_BY,-1,9,0,AM_WITH},{"wiss",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"El sacrificio del ángel","The Angel's Sacrifice",2,2,PF_HEAL,0,{
 {"goku",AM_BY,-4,12,6,AM_SHOT},{"merus",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Contra los Heeter","Against the Heeters",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,122,24,0,AM_OPEN},{"granolah",AM_RIVAL,-57,24,6,AM_WITH+10},NO,NO,NO}},
{"El clan Heeter","The Heeters",2,2,PF_BURN,0,{
 {"gas",AM_RIVAL,98,25,0,AM_OPEN},{"macki",AM_RIVAL,-33,25,4,AM_WITH+10},NO,NO,NO}},
{"Venganza de los Tsufuru","Tuffle Revenge",2,2,PF_BURN|PF_KI,0,{
 {"*baby",AM_BY,3,10,0,AM_OPEN},{"lychee",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Venganza de los Tsufuru","Tuffle Revenge",2,2,PF_BURN,0,{
 {"*baby",AM_RIVAL,100,18,13,AM_WITH},{"hatchiyack",AM_RIVAL,-100,18,13,AM_SHOT},NO,NO,NO}},
{"El laboratorio de hielo","The Ice Laboratory",2,2,PF_BURN,0,{
 {"wheelo",AM_RIVAL,88,21,0,AM_WITH},{"bioguerreros",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"El laboratorio de hielo","The Ice Laboratory",2,2,PF_BURN,0,{
 {"kochin",AM_BY,-4,14,6,AM_SHOT},{"bioguerreros",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"El Ejército Trituradora","The Crusher Corps",2,2,PF_BURN,0,{
 {"esbirrosturles",AM_RIVAL,70,23,2,AM_WITH},{"esbirrosturles",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"El monstruo y su prisión","The Monster and Its Prison",2,2,PF_FORCE,0,{
 {"hildegarn",AM_RIVAL,76,20,0,AM_WITH},{"tapion",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"El monstruo y su prisión","The Monster and Its Prison",2,2,PF_FORCE,0,{
 {"hildegarn",AM_BY,-4,13,6,AM_SHOT},{"minotia",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"El escuadrón de Bardock","Bardock's Crew",2,2,PF_KI,0,{
 {"escuadron",AM_RIVAL,116,25,0,AM_OPEN},{"escuadron",AM_RIVAL,-51,25,6,AM_WITH+10},NO,NO,NO}},
{"Saiyans renegados","Renegade Saiyans",2,2,PF_BURN,0,{
 {"shorty",AM_BY,-1,9,0,AM_WITH},{"scarface",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Los gemelos de Freezer","Frieza's Twins",2,2,PF_KI,0,{
 {"abo",AM_RIVAL,43,22,0,AM_OPEN},{"kado",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Los gemelos de Freezer","Frieza's Twins",2,2,PF_BURN,0,{
 {"abokado",AM_RIVAL,49,23,0,AM_OPEN},{"freezer",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Visita inesperada","Unexpected Visit",2,2,PF_BURN,0,{
 {"abokado",AM_RIVAL,110,25,0,AM_OPEN},{"tarble",AM_RIVAL,-45,25,4,AM_WITH+10},NO,NO,NO}},
{"El Núcleo del Mal","The Core Area",2,2,PF_BURN,0,{
 {"hearts",AM_RIVAL,116,26,0,AM_OPEN},{"*black",AM_RIVAL,-51,26,5,AM_WITH+10},NO,NO,NO}},
{"Instinto saiyan primitivo","Primal Saiyan Instinct",2,2,PF_FORCE,0,{
 {"cumber",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Instinto saiyan primitivo","Primal Saiyan Instinct",2,2,PF_FORCE,0,{
 {"cumber",AM_RIVAL,88,19,11,AM_WITH},{"vegeta",AM_RIVAL,-88,19,11,AM_SHOT},NO,NO,NO}},
{"Leyenda saiyan","Saiyan Legend",2,2,PF_FORCE,0,{
 {"shallot",AM_RIVAL,76,22,1,AM_WITH},{"vegeta",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"El hijo desconocido","The Unknown Son",2,2,PF_FORCE,0,{
 {"xicor",AM_RIVAL,160,21,0,AM_OPEN},{"goku",AM_RIVAL,-140,23,2,AM_SHOT},NO,NO,NO}},
{"El culto de Luud","The Cult of Luud",2,2,PF_BURN|PF_FORCE,0,{
 {"luud",AM_RIVAL,106,18,11,AM_WITH},{"mucchi",AM_RIVAL,-106,18,11,AM_SHOT},NO,NO,NO}},
{"La trampa del infierno","The Trap From Hell",2,2,PF_BURN,0,{
 {"super 17 -androide",AM_BY,-1,7,0,AM_WITH},{"gero",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Hermanos separados","Parted Siblings",2,2,PF_FORCE,0,{
 {"super 17 -androide",AM_RIVAL,48,26,12,AM_WITH},{"18",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Las dos mitades de 17","The Two Halves of 17",2,2,PF_KI,0,{
 {"super 17 -androide",AM_RIVAL,76,23,0,AM_WITH},{"17",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Doble agente","Double Agent",2,2,PF_BURN,0,{
 {"gomah",AM_RIVAL,116,24,0,AM_OPEN},{"glorio",AM_RIVAL,-51,24,6,AM_WITH+10},NO,NO,NO}},
{"El Tercer Ojo Maligno","The Evil Third Eye",2,2,PF_FORCE,0,{
 {"gomah",AM_BY,3,9,0,AM_OPEN},{"gomah",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Familia Majin","Majin Family",2,2,PF_HEAL,0,{
 {"kuu",AM_RIVAL,43,25,0,AM_OPEN},{"*buu",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Familia Majin","Majin Family",2,2,PF_HEAL,0,{
 {"duu",AM_RIVAL,104,23,0,AM_OPEN},{"*buu",AM_RIVAL,-39,23,6,AM_WITH+10},NO,NO,NO}},
{"La prueba del guardián","The Guardian's Trial",2,2,PF_KI,0,{
 {"tamagami",AM_RIVAL,160,19,0,AM_OPEN},{"goku",AM_RIVAL,-140,21,0,AM_SHOT},NO,NO,NO}},
{"Majin multiplicado","Majin Multiplied",2,2,PF_HEAL,0,{
 {"*buu",AM_RIVAL,66,26,11,AM_WITH},{"*buu",AM_RIVAL,-66,26,3,AM_SHOT},NO,NO,NO}},
{"Fuerza absorbida","Absorbed Strength",2,2,PF_FORCE,0,{
 {"*buu",AM_RIVAL,94,23,2,AM_WITH},{"gohan",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Fuerza absorbida","Absorbed Strength",2,2,PF_FORCE,0,{
 {"*buu",AM_BY,-4,12,5,AM_SHOT},{"gotenks",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Viejos conocidos","Old Acquaintances",2,2,PF_KI,0,{
 {"pilaf",AM_BY,3,8,0,AM_OPEN},{"goku",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"El que abrió la olla","He Who Opened the Jar",2,2,PF_BURN|PF_KI,0,{
 {"pilaf",AM_RIVAL,100,20,13,AM_WITH},{"rey demonio",AM_RIVAL,-100,20,13,AM_SHOT},NO,NO,NO}},
{"La banda de Pilaf","The Pilaf Gang",2,2,PF_FORCE,0,{
 {"pilaf",AM_RIVAL,166,21,0,AM_OPEN},{"pilaf",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"El Ejército de la Cinta Roja","The Red Ribbon Army",2,2,PF_BURN,0,{
 {"general blue",AM_BY,3,8,0,AM_OPEN},{"8",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"La cueva del pirata","The Pirate Cave",2,2,PF_KI,0,{
 {"general blue",AM_RIVAL,94,20,11,AM_WITH},{"goku",AM_RIVAL,-94,20,11,AM_SHOT},NO,NO,NO}},
{"El Ejército de la Cinta Roja","The Red Ribbon Army",2,2,PF_BURN|PF_KI,0,{
 {"magenta",AM_RIVAL,100,21,12,AM_WITH},{"carmine",AM_RIVAL,-100,21,12,AM_SHOT},NO,NO,NO}},
{"Los héroes de Magenta","Magenta's Heroes",2,2,PF_KI,0,{
 {"magenta",AM_RIVAL,166,18,0,AM_OPEN},{"gamma",AM_RIVAL,-146,20,2,AM_SHOT},NO,NO,NO}},
{"El arma secreta","The Secret Weapon",2,2,PF_FORCE|PF_BURN,0,{
 {"magenta",AM_BY,-1,7,0,AM_WITH},{"cell -vegeta",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"El torneo de Baba","Baba's Tournament",2,2,PF_BURN,0,{
 {"devilman",AM_RIVAL,104,26,0,AM_OPEN},{"nam",AM_RIVAL,-39,26,6,AM_WITH+10},NO,NO,NO}},
{"El torneo de Baba","Baba's Tournament",2,2,PF_BURN,0,{
 {"devilman",AM_BY,3,7,0,AM_OPEN},{"goku",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"El más fuerte del universo","The Strongest in the Universe",2,2,PF_HEAL|PF_KI,0,{
 {"monaka",AM_BY,-4,13,6,AM_SHOT},{"goku",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"El más fuerte del universo","The Strongest in the Universe",2,2,PF_HEAL|PF_FORCE,0,{
 {"monaka",AM_RIVAL,67,24,0,AM_OPEN},{"bills",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Doble copia","Double Copy",2,2,PF_FORCE,0,{
 {"*copy vegeta",AM_RIVAL,148,21,0,AM_OPEN},{"vegeta",AM_RIVAL,-128,23,0,AM_SHOT},NO,NO,NO}},
{"Restos del ejército","Remnants of the Army",2,2,PF_BURN,0,{
 {"shisame",AM_RIVAL,154,18,0,AM_OPEN},{"sorbet",AM_RIVAL,-134,20,1,AM_SHOT},NO,NO,NO}},
{"Restos del ejército","Remnants of the Army",2,2,PF_BURN,0,{
 {"shisame",AM_BY,-1,7,0,AM_WITH},{"tagoma",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Restos del ejército","Remnants of the Army",2,2,PF_BURN,0,{
 {"sorbet",AM_RIVAL,166,20,0,AM_OPEN},{"tagoma",AM_RIVAL,-146,22,0,AM_SHOT},NO,NO,NO}},
{"Ejército de Freezer","Frieza's Army",2,2,PF_BURN,0,{
 {"soldado",AM_BY,-4,12,7,AM_SHOT},{"soldado",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Ejército de Freezer","Frieza's Army",2,2,PF_STOCK,0,{
 {"freezer",AM_RIVAL,49,23,0,AM_OPEN},{"soldado",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Caso cerrado","Case Closed",2,2,PF_KI,0,{
 {"watagash",AM_RIVAL,100,20,12,AM_WITH},{"jaco",AM_RIVAL,-100,20,12,AM_SHOT},NO,NO,NO}},
{"El parásito","The Parasite",2,2,PF_FORCE,0,{
 {"watagash",AM_RIVAL,166,21,0,AM_OPEN},{"barbarian",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"Héroes de la ciudad","City Heroes",2,2,PF_HEAL,0,{
 {"saiyaman",AM_RIVAL,72,24,10,AM_WITH},{"satan",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Noche de luna llena","Full Moon Night",2,2,PF_FORCE,0,{
 {"ozaru",AM_RIVAL,98,24,0,AM_OPEN},{"ozaru",AM_RIVAL,-33,24,5,AM_WITH+10},NO,NO,NO}},
{"Noche de luna llena","Full Moon Night",2,2,PF_FORCE,0,{
 {"mono",AM_RIVAL,49,24,0,AM_OPEN},{"mono",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Noche de luna llena","Full Moon Night",2,2,PF_FORCE,0,{
 {"ozaru",AM_RIVAL,100,21,11,AM_WITH},{"mono",AM_RIVAL,-100,21,11,AM_SHOT},NO,NO,NO}},
{"Los presos de Moro","Moro's Convicts",2,2,PF_BURN|PF_HEAL,0,{
 {"moro",AM_BY,3,7,0,AM_OPEN},{"presos",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Los presos de Moro","Moro's Convicts",2,2,PF_BURN,0,{
 {"presos",AM_RIVAL,94,21,2,AM_WITH},{"presos",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Los pequeños contra Nappa","Little Ones Against Nappa",2,2,PF_LAST,0,{
 {"gohan",AM_RIVAL,48,26,10,AM_WITH},{"chaoz",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Pícnic de guerreros","Warriors' Outing",2,2,PF_HEAL,0,{
 {"gohan",AM_RIVAL,76,23,1,AM_WITH},{"yamcha",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Kikoho de rescate","Rescue Tri-Beam",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,-4,12,7,AM_SHOT},{"tenshinhan",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Nieto de la Tortuga","Grandson of the Turtle",2,2,PF_KI,0,{
 {"gohan",AM_RIVAL,61,23,0,AM_OPEN},{"roshi",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Compañeros del Universo 7","Universe 7 Teammates",2,2,PF_KI,0,{
 {"gohan",AM_RIVAL,122,25,0,AM_OPEN},{"18",AM_RIVAL,-57,25,5,AM_WITH+10},NO,NO,NO}},
{"Compañeros del Universo 7","Universe 7 Teammates",2,2,PF_KI,0,{
 {"gohan",AM_BY,3,10,0,AM_OPEN},{"17",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Sincronía en el Torneo","Tournament Timing",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,94,18,11,AM_WITH},{"hit",AM_RIVAL,-94,18,11,AM_SHOT},NO,NO,NO}},
{"Honor de guerreros","Warriors' Honour",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,160,19,0,AM_OPEN},{"toppo",AM_RIVAL,-140,21,1,AM_SHOT},NO,NO,NO}},
{"El precio del potencial","The Price of Potential",2,2,PF_FORCE|PF_LAST,0,{
 {"gohan",AM_BY,0,8,0,AM_WITH},{"jiren",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Un talento desperdiciado","Wasted Talent",2,2,PF_KI|PF_HEAL,0,{
 {"gohan",AM_RIVAL,72,27,10,AM_WITH},{"wiss",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"Despertar ante un dios","Awakening Before a God",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,70,20,1,AM_WITH},{"bills",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Los dos elegidos","The Two Chosen Ones",2,2,PF_FORCE|PF_KI,0,{
 {"gohan",AM_BY,-4,13,7,AM_SHOT},{"uub",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Los saiyans amables","The Gentle Saiyans",2,2,PF_HEAL|PF_KI,0,{
 {"gohan",AM_RIVAL,55,24,0,AM_OPEN},{"tarble",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"El nieto que no conoció","The Grandson She Never Met",2,2,PF_HEAL,0,{
 {"gohan",AM_RIVAL,116,26,0,AM_OPEN},{"gine",AM_RIVAL,-51,26,5,AM_WITH+10},NO,NO,NO}},
{"Tardes en el Palacio","Afternoons at the Lookout",2,2,PF_KI|PF_HEAL,0,{
 {"gohan",AM_BY,3,7,0,AM_OPEN},{"popo",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Empollón y prodigio","Bookworm and Prodigy",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,88,19,11,AM_WITH},{"arale",AM_RIVAL,-88,19,11,AM_SHOT},NO,NO,NO}},
{"Vieja rivalidad por Bulma","Old Rivalry Over Bulma",2,2,PF_BURN,0,{
 {"vegeta",AM_RIVAL,54,26,11,AM_WITH},{"yamcha",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"Orgullo de dos escuelas","Pride of Two Schools",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,82,23,2,AM_WITH},{"tenshinhan",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Respeto al viejo maestro","Respect for the Old Master",2,2,PF_HEAL,0,{
 {"vegeta",AM_BY,-4,12,5,AM_SHOT},{"roshi",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"La nieta de Kakarot","Kakarot's Granddaughter",2,2,PF_HEAL,0,{
 {"vegeta",AM_RIVAL,67,23,0,AM_OPEN},{"pan",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Padres de familia","Family People",2,2,PF_HEAL,0,{
 {"vegeta",AM_RIVAL,98,25,0,AM_OPEN},{"videl",AM_RIVAL,-33,25,6,AM_WITH+10},NO,NO,NO}},
{"Refugiados de Vegeta","Refugees of Planet Vegeta",2,2,PF_HEAL,0,{
 {"vegeta",AM_BY,3,10,0,AM_OPEN},{"gine",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Saiyans sin planeta","Saiyans Without a Planet",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,100,18,12,AM_WITH},{"turles",AM_RIVAL,-100,18,12,AM_SHOT},NO,NO,NO}},
{"Cuentas con la familia Frío","A Score With the Cold Clan",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,166,19,0,AM_OPEN},{"cooler",AM_RIVAL,-146,21,2,AM_SHOT},NO,NO,NO}},
{"Cuentas con la familia Frío","A Score With the Cold Clan",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_BY,0,8,0,AM_WITH},{"cold",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Orgullo renacido","Pride Reborn",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,48,27,11,AM_WITH},{"jeice",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Orgullo renacido","Pride Reborn",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,76,20,2,AM_WITH},{"burter",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Corte limpio","A Clean Cut",2,2,PF_BURN,0,{
 {"vegeta",AM_BY,-4,13,5,AM_SHOT},{"guldo",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Ejecución ejemplar","Exemplary Execution",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,61,24,0,AM_OPEN},{"saibaiman",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Caza en el laboratorio","Hunt at the Laboratory",2,2,PF_BURN,0,{
 {"vegeta",AM_RIVAL,122,26,0,AM_OPEN},{"gero",AM_RIVAL,-57,26,6,AM_WITH+10},NO,NO,NO}},
{"Orgullo y calma","Pride and Calm",2,2,PF_HEAL,0,{
 {"vegeta",AM_BY,3,7,0,AM_OPEN},{"16",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Bajo el control de la M","Under the M",2,2,PF_FORCE|PF_BURN,0,{
 {"vegeta",AM_RIVAL,94,19,12,AM_WITH},{"dabura",AM_RIVAL,-94,19,12,AM_SHOT},NO,NO,NO}},
{"El orgullo no se rinde","Pride Never Yields",2,2,PF_FORCE|PF_LAST,0,{
 {"vegeta",AM_RIVAL,160,20,0,AM_OPEN},{"jiren",AM_RIVAL,-140,22,2,AM_SHOT},NO,NO,NO}},
{"Cazar al veloz","Catching the Swift One",2,2,PF_BURN,0,{
 {"vegeta",AM_RIVAL,66,27,10,AM_WITH},{"dyspo",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Lección a una berserker","Lesson for a Berserker",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,94,20,1,AM_WITH},{"kale",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Dios y príncipe","Guardian and Prince",2,2,PF_KI|PF_HEAL,0,{
 {"vegeta",AM_BY,-4,13,7,AM_SHOT},{"kami",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Sala de entrenamiento","Training Room",2,2,PF_KI,0,{
 {"vegeta",AM_RIVAL,49,24,0,AM_OPEN},{"popo",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Golpe al gigante","Blow to the Giant",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,110,26,0,AM_OPEN},{"hildegarn",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"Defensa de la ciudad","Defence of the City",2,2,PF_HEAL,0,{
 {"vegeta",AM_BY,3,7,0,AM_OPEN},{"tapion",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Consejo de guerra","Council of War",2,2,PF_BURN,0,{
 {"trunks",AM_RIVAL,112,19,11,AM_WITH},{"piccolo",AM_RIVAL,-112,19,11,AM_SHOT},NO,NO,NO}},
{"Guardianes de la cápsula","Guardians of the Capsule",2,2,PF_HEAL,0,{
 {"trunks",AM_RIVAL,148,20,0,AM_OPEN},{"krilin",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Defensa de los campos","Defence of the Fields",2,2,PF_KI,0,{
 {"trunks",AM_BY,-1,9,0,AM_WITH},{"tenshinhan",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Tregua para Trunks","A Truce for Trunks",2,2,PF_HEAL,0,{
 {"trunks",AM_RIVAL,60,24,10,AM_WITH},{"yamcha",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Destruir el laboratorio","Destroy the Laboratory",2,2,PF_DRAIN,0,{
 {"trunks",AM_RIVAL,88,21,1,AM_WITH},{"gero",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Impedir el despertar","Stop the Awakening",2,2,PF_LAST,0,{
 {"trunks",AM_BY,-4,14,7,AM_SHOT},{"dabura",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Impedir el despertar","Stop the Awakening",2,2,PF_LAST,0,{
 {"trunks",AM_RIVAL,43,25,0,AM_OPEN},{"babidi",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Discípulo del Kaio-shin","Pupil of the Supreme Kai",2,2,PF_KI,0,{
 {"trunks",AM_RIVAL,104,23,0,AM_OPEN},{"kaiosama",AM_RIVAL,-39,23,5,AM_WITH+10},NO,NO,NO}},
{"Batalla en el hielo","Battle on the Ice",2,2,PF_BURN,0,{
 {"trunks",AM_BY,3,8,0,AM_OPEN},{"13",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Patrulla del tiempo","Time Patrol",2,2,PF_KI,0,{
 {"trunks",AM_RIVAL,106,20,11,AM_WITH},{"towa",AM_RIVAL,-106,20,11,AM_SHOT},NO,NO,NO}},
{"Patrulla del tiempo","Time Patrol",2,2,PF_KI,0,{
 {"trunks",AM_RIVAL,172,21,0,AM_OPEN},{"mira",AM_RIVAL,-152,23,1,AM_SHOT},NO,NO,NO}},
{"Un hermano extraño","A Strange Brother",2,2,PF_BURN,0,{
 {"trunks",AM_BY,0,6,0,AM_WITH},{"fuu",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Prisión planetaria","Prison Planet",2,2,PF_FORCE,0,{
 {"trunks",AM_RIVAL,54,25,10,AM_WITH},{"cumber",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"Prisión planetaria","Prison Planet",2,2,PF_FORCE,0,{
 {"trunks",AM_RIVAL,82,22,1,AM_WITH},{"hearts",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Equipo del torneo","Tournament Team",2,2,PF_HEAL,0,{
 {"trunks",AM_BY,-4,15,7,AM_SHOT},{"videl",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"El campeón juvenil","The Junior Champion",2,2,PF_HEAL|PF_KI,0,{
 {"trunks",AM_RIVAL,67,22,0,AM_OPEN},{"satan",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Saiyans fuera de su tiempo","Saiyans Out of Time",2,2,PF_FORCE,0,{
 {"trunks",AM_BY,3,9,0,AM_OPEN},{"bardock",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"El nieto del rey","The King's Grandson",2,2,PF_FORCE,0,{
 {"trunks",AM_RIVAL,100,21,11,AM_WITH},{"rey vegeta",AM_RIVAL,-100,21,11,AM_SHOT},NO,NO,NO}},
{"Combate enmascarado","Masked Match",2,2,PF_BURN,0,{
 {"goten",AM_BY,3,7,0,AM_OPEN},{"18",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Pequeños Kamehameha","Little Kamehamehas",2,2,PF_KI,0,{
 {"goten",AM_RIVAL,112,19,13,AM_WITH},{"krilin",AM_RIVAL,-112,19,13,AM_SHOT},NO,NO,NO}},
{"El último alumno","The Last Pupil",2,2,PF_KI,0,{
 {"goten",AM_BY,-1,9,0,AM_WITH},{"roshi",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"El vivo retrato","The Spitting Image",2,2,PF_FORCE,0,{
 {"goten",AM_RIVAL,60,24,12,AM_WITH},{"bardock",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"El pequeño fantasma","The Little Ghost",2,2,PF_FORCE,0,{
 {"goten",AM_RIVAL,88,21,0,AM_WITH},{"buu",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Amigos de la familia","Friends of the Family",2,2,PF_HEAL,0,{
 {"goten",AM_RIVAL,67,24,0,AM_OPEN},{"bra",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Visita en casa de Satán","Visit to Satan's Mansion",2,2,PF_HEAL,0,{
 {"goten",AM_RIVAL,98,26,0,AM_OPEN},{"tarble",AM_RIVAL,-33,26,6,AM_WITH+10},NO,NO,NO}},
{"Fiesta del campeón","The Champion's Party",2,2,PF_HEAL,0,{
 {"goten",AM_BY,3,7,0,AM_OPEN},{"satan",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"El sobrino desconocido","The Unknown Nephew",2,2,PF_FORCE,0,{
 {"goten",AM_RIVAL,100,19,12,AM_WITH},{"raditz",AM_RIVAL,-100,19,12,AM_SHOT},NO,NO,NO}},
{"Una siesta interrumpida","An Interrupted Nap",2,2,PF_LAST,0,{
 {"goten",AM_RIVAL,166,20,0,AM_OPEN},{"bills",AM_RIVAL,-146,22,2,AM_SHOT},NO,NO,NO}},
{"Postre para el ángel","Dessert for the Angel",2,2,PF_HEAL,0,{
 {"goten",AM_BY,-1,9,0,AM_WITH},{"wiss",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Revancha pendiente","A Rematch Owed",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,148,18,0,AM_OPEN},{"18",AM_RIVAL,-128,20,1,AM_SHOT},NO,NO,NO}},
{"Batalla en el hielo","Battle on the Ice",2,2,PF_FORCE,0,{
 {"goku",AM_BY,-1,7,0,AM_WITH},{"14 -u",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Batalla en el hielo","Battle on the Ice",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,60,26,10,AM_WITH},{"15",AM_RIVAL,-60,26,3,AM_SHOT},NO,NO,NO}},
{"Honor ante el rey","Honour Before the King",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,88,23,1,AM_WITH},{"cold",AM_RIVAL,-88,23,0,AM_WITH},NO,NO,NO}},
{"Lo que Namek no vio","What Namek Never Saw",2,2,PF_FORCE,0,{
 {"goku",AM_BY,-4,12,7,AM_SHOT},{"zarbon",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Tiempo detenido","Stopped Time",2,2,PF_DRAIN,0,{
 {"goku",AM_RIVAL,43,23,0,AM_OPEN},{"guldo",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Más de ocho mil","Over Eight Thousand",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,104,25,0,AM_OPEN},{"nappa",AM_RIVAL,-39,25,5,AM_WITH+10},NO,NO,NO}},
{"Entrenamiento de Kaio","King Kai's Training",2,2,PF_KI,0,{
 {"goku",AM_BY,3,10,0,AM_OPEN},{"saibaiman",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Reyes de dos mundos","Kings of Two Worlds",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,106,18,11,AM_WITH},{"dabura",AM_RIVAL,-106,18,11,AM_SHOT},NO,NO,NO}},
{"Mente limpia","A Clean Mind",2,2,PF_DRAIN,0,{
 {"goku",AM_RIVAL,172,19,0,AM_OPEN},{"babidi",AM_RIVAL,-152,21,1,AM_SHOT},NO,NO,NO}},
{"Relevo en Namek","Relief on Namek",2,2,PF_HEAL,0,{
 {"goku",AM_BY,0,8,0,AM_WITH},{"nail",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Finalistas de otra época","Finalists of Another Time",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,54,27,10,AM_WITH},{"chaoz",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Viejo amigo de la familia","An Old Family Friend",2,2,PF_HEAL,0,{
 {"goku",AM_RIVAL,82,20,1,AM_WITH},{"bra",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Suegro despistado","The Absent-Minded In-Law",2,2,PF_HEAL,0,{
 {"goku",AM_BY,-4,13,7,AM_SHOT},{"videl",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Lección del Universo 7","Lesson of Universe 7",2,2,PF_KI,0,{
 {"goku",AM_RIVAL,67,24,0,AM_OPEN},{"cabba",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Prueba de Zeno","Zeno's Exhibition",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,98,26,0,AM_OPEN},{"toppo",AM_RIVAL,-33,26,5,AM_WITH+10},NO,NO,NO}},
{"Velocidad del Orgullo","Speed of Pride",2,2,PF_KI,0,{
 {"goku",AM_BY,3,7,0,AM_OPEN},{"dyspo",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Apuesta de cocineros","A Wager of Cooks",2,2,PF_HEAL,0,{
 {"goku",AM_RIVAL,100,19,11,AM_WITH},{"champa",AM_RIVAL,-100,19,11,AM_SHOT},NO,NO,NO}},
{"Dentro de la máquina","Inside the Machine",2,2,PF_DRAIN,0,{
 {"goku",AM_RIVAL,166,20,0,AM_OPEN},{"luud",AM_RIVAL,-146,22,1,AM_SHOT},NO,NO,NO}},
{"Intrusos en la historia","Intruders in History",2,2,PF_BURN,0,{
 {"goku",AM_BY,-1,9,0,AM_WITH},{"towa",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"El Núcleo contra el cielo","The Core Against Heaven",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,48,24,10,AM_WITH},{"hearts",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Limpieza del torneo","Cleaning Up the Tournament",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,76,21,1,AM_WITH},{"spopovich",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Calentamiento","Warm-Up",2,2,PF_KI,0,{
 {"goku",AM_BY,-4,14,7,AM_SHOT},{"shisame",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"El rey y el soldado raso","King and Common Soldier",2,2,PF_FORCE,0,{
 {"goku",AM_RIVAL,61,25,0,AM_OPEN},{"rey vegeta",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"El hijo del demonio y el maestro","Demon's Son and the Master",2,2,PF_BURN,0,{
 {"piccolo",AM_RIVAL,94,20,1,AM_WITH},{"roshi",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Defensa de la Tierra","Defence of the Earth",2,2,PF_KI,0,{
 {"piccolo",AM_BY,-4,13,7,AM_SHOT},{"yamcha",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Vigilantes silenciosos","Silent Watchers",2,2,PF_HEAL,0,{
 {"piccolo",AM_RIVAL,49,24,0,AM_OPEN},{"16",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Defensa del Palacio","Lookout Defence",2,2,PF_BURN,0,{
 {"piccolo",AM_RIVAL,110,26,0,AM_OPEN},{"18",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"Fe en la fusión","Faith in the Fusion",2,2,PF_KI,0,{
 {"piccolo",AM_BY,3,7,0,AM_OPEN},{"vegetto",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Dioses y guardianes","Gods and Guardians",2,2,PF_KI,0,{
 {"piccolo",AM_RIVAL,112,19,11,AM_WITH},{"bills",AM_RIVAL,-112,19,11,AM_SHOT},NO,NO,NO}},
{"Terapia del campeón","The Champion's Therapy",2,2,PF_HEAL,0,{
 {"piccolo",AM_RIVAL,148,20,0,AM_OPEN},{"satan",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Resistencia y vapor","Endurance and Steam",2,2,PF_BURN,0,{
 {"piccolo",AM_BY,-1,9,0,AM_WITH},{"magetta",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Fuerza y estrategia","Strength and Strategy",2,2,PF_KI,0,{
 {"piccolo",AM_RIVAL,60,24,10,AM_WITH},{"uub",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Tutor de la familia","The Family Tutor",2,2,PF_HEAL,0,{
 {"piccolo",AM_RIVAL,88,21,1,AM_WITH},{"videl",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Niñera de guardia","Nanny on Duty",2,2,PF_HEAL,0,{
 {"piccolo",AM_BY,-4,14,7,AM_SHOT},{"bra",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Cuñados","Brothers-in-Law",2,2,PF_HEAL,0,{
 {"krilin",AM_RIVAL,70,23,0,AM_WITH},{"17",AM_RIVAL,-70,23,0,AM_WITH},NO,NO,NO}},
{"Policía y campeón","Officer and Champion",2,2,PF_HEAL,0,{
 {"krilin",AM_BY,-4,12,6,AM_SHOT},{"satan",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Padrino de la Tortuga","Turtle Godfather",2,2,PF_HEAL,0,{
 {"krilin",AM_RIVAL,55,23,0,AM_OPEN},{"pan",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Paliza en Namek","The Namek Beating",2,2,PF_LAST,0,{
 {"krilin",AM_RIVAL,116,25,0,AM_OPEN},{"recoome",AM_RIVAL,-51,25,4,AM_WITH+10},NO,NO,NO}},
{"Trampa en el Torneo","Tournament Trap",2,2,PF_BURN,0,{
 {"krilin",AM_BY,3,10,0,AM_OPEN},{"spopovich",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Agentes de la ley","Officers of the Law",2,2,PF_KI,0,{
 {"krilin",AM_RIVAL,88,18,13,AM_WITH},{"jaco",AM_RIVAL,-88,18,13,AM_SHOT},NO,NO,NO}},
{"Patrulla de la ciudad","City Patrol",2,2,PF_HEAL,0,{
 {"krilin",AM_RIVAL,154,19,0,AM_OPEN},{"videl",AM_RIVAL,-134,21,0,AM_SHOT},NO,NO,NO}},
{"Patrulla de la ciudad","City Patrol",2,2,PF_KI,0,{
 {"krilin",AM_BY,0,8,0,AM_WITH},{"gamma",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Rayo solar justiciero","Solar Flare of Justice",2,2,PF_DRAIN,0,{
 {"krilin",AM_RIVAL,66,27,12,AM_WITH},{"toppo",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"La Casa Tortuga","Kame House",2,2,PF_HEAL,0,{
 {"18",AM_BY,-4,12,5,AM_SHOT},{"roshi",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"La Casa Tortuga","Kame House",2,2,PF_HEAL,0,{
 {"18",AM_RIVAL,43,23,0,AM_OPEN},{"yamcha",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Kikoho a Célula","Tri-Beam on Cell",2,2,PF_LAST,0,{
 {"18",AM_RIVAL,104,25,0,AM_OPEN},{"tenshinhan",AM_RIVAL,-39,25,6,AM_WITH+10},NO,NO,NO}},
{"Universo 7 a la fuerza","Universe 7 by Force",2,2,PF_BURN,0,{
 {"18",AM_BY,3,10,0,AM_OPEN},{"freezer",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Tía de acero","Aunt of Steel",2,2,PF_HEAL,0,{
 {"18",AM_RIVAL,106,18,12,AM_WITH},{"pan",AM_RIVAL,-106,18,12,AM_SHOT},NO,NO,NO}},
{"Moda y puñetazos","Fashion and Fists",2,2,PF_KI,0,{
 {"18",AM_RIVAL,172,19,0,AM_OPEN},{"bra",AM_RIVAL,-152,21,2,AM_SHOT},NO,NO,NO}},
{"Rebelde y nieta","Rebel and Granddaughter",2,2,PF_KI,0,{
 {"17",AM_BY,0,8,0,AM_WITH},{"pan",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Trabajo de profesionales","Professionals at Work",2,2,PF_BURN,0,{
 {"17",AM_RIVAL,54,27,11,AM_WITH},{"hit",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Barrera contra Potara","Barrier Against Potara",2,2,PF_HEAL,0,{
 {"17",AM_RIVAL,82,20,2,AM_WITH},{"kefla",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Compañeros del Universo 7","Universe 7 Teammates",2,2,PF_KI,0,{
 {"17",AM_BY,-4,13,5,AM_SHOT},{"tenshinhan",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Compañeros del Universo 7","Universe 7 Teammates",2,2,PF_KI,0,{
 {"17",AM_RIVAL,67,24,0,AM_OPEN},{"roshi",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Compañeros por un día","Allies for a Day",2,2,PF_KI,0,{
 {"18",AM_RIVAL,98,26,0,AM_OPEN},{"jiren",AM_RIVAL,-33,26,6,AM_WITH+10},NO,NO,NO}},
{"Guerreros caídos","Fallen Warriors",2,2,PF_LAST,0,{
 {"tenshinhan",AM_RIVAL,49,22,0,AM_OPEN},{"raditz",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Regreso al Palacio","Return to the Lookout",2,2,PF_DRAIN,0,{
 {"tenshinhan",AM_RIVAL,110,24,0,AM_OPEN},{"buu",AM_RIVAL,-45,24,5,AM_WITH+10},NO,NO,NO}},
{"El Ejército vuelve","The Army Returns",2,2,PF_BURN,0,{
 {"tenshinhan",AM_RIVAL,106,20,13,AM_WITH},{"freezer",AM_RIVAL,-106,20,13,AM_SHOT},NO,NO,NO}},
{"Guerreros caídos","Fallen Warriors",2,2,PF_LAST,0,{
 {"yamcha",AM_BY,-1,9,0,AM_WITH},{"nappa",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Guerreros caídos","Fallen Warriors",2,2,PF_LAST,0,{
 {"yamcha",AM_RIVAL,48,24,11,AM_WITH},{"raditz",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Combate en casa de Kaio","Fight at King Kai's",2,2,PF_FORCE,0,{
 {"yamcha",AM_RIVAL,76,21,2,AM_WITH},{"recoome",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Combate en casa de Kaio","Fight at King Kai's",2,2,PF_KI,0,{
 {"yamcha",AM_BY,-4,14,5,AM_SHOT},{"burter",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Combate en casa de Kaio","Fight at King Kai's",2,2,PF_KI,0,{
 {"yamcha",AM_RIVAL,61,25,0,AM_OPEN},{"jeice",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Reservas de la Tierra","Earth's Reserves",2,2,PF_HEAL,0,{
 {"yamcha",AM_RIVAL,122,23,0,AM_OPEN},{"yajirobe",AM_RIVAL,-57,23,6,AM_WITH+10},NO,NO,NO}},
{"Estrellas de la televisión","Television Stars",2,2,PF_HEAL,0,{
 {"yamcha",AM_BY,3,8,0,AM_OPEN},{"satan",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Béisbol del Universo 7","Universe 7 Baseball",2,2,PF_KI,0,{
 {"yamcha",AM_RIVAL,94,20,12,AM_WITH},{"videl",AM_RIVAL,-94,20,12,AM_SHOT},NO,NO,NO}},
{"Maestros de otra época","Masters of Another Age",2,2,PF_HEAL,0,{
 {"roshi",AM_BY,3,10,0,AM_OPEN},{"satan",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"El viejo maestro lucha","The Old Master Fights",2,2,PF_LAST,0,{
 {"roshi",AM_RIVAL,106,18,11,AM_WITH},{"freezer",AM_RIVAL,-106,18,11,AM_SHOT},NO,NO,NO}},
{"Glotones de la isla","The Island's Gluttons",2,2,PF_HEAL,0,{
 {"roshi",AM_RIVAL,172,19,0,AM_OPEN},{"yajirobe",AM_RIVAL,-152,21,1,AM_SHOT},NO,NO,NO}},
{"Fusión contra leyenda","Fusion Against Legend",2,2,PF_FORCE,0,{
 {"broly",AM_BY,0,8,0,AM_WITH},{"vegetto",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Leyenda y fantasmas","Legend and Ghosts",2,2,PF_FORCE,0,{
 {"broly",AM_RIVAL,54,27,10,AM_WITH},{"gotenks",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Monstruos perfectos","Perfect Monsters",2,2,PF_FORCE|PF_BURN,0,{
 {"broly",AM_RIVAL,82,20,1,AM_WITH},{"cell -vegeta",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Furia del Infierno","Fury of Hell",2,2,PF_FORCE|PF_BURN,0,{
 {"broly",AM_BY,-4,13,7,AM_SHOT},{"janemba",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Dos padres, dos destinos","Two Fathers, Two Fates",2,2,PF_FORCE,0,{
 {"broly",AM_RIVAL,67,24,0,AM_OPEN},{"bardock",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Fuerza salvaje","Wild Strength",2,2,PF_FORCE,0,{
 {"broly",AM_RIVAL,98,26,0,AM_OPEN},{"caulifla",AM_RIVAL,-33,26,5,AM_WITH+10},NO,NO,NO}},
{"Rabia frente a un dios","Rage Before a God",2,2,PF_FORCE,0,{
 {"broly",AM_BY,3,7,0,AM_OPEN},{"bills",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"El exilio de Vampa","The Exile of Vampa",2,2,PF_FORCE|PF_LAST,0,{
 {"broly",AM_RIVAL,100,19,11,AM_WITH},{"rey vegeta",AM_RIVAL,-100,19,11,AM_SHOT},NO,NO,NO}},
{"Fuerza incalculable","Immeasurable Strength",2,2,PF_FORCE,0,{
 {"broly",AM_RIVAL,166,20,0,AM_OPEN},{"jiren",AM_RIVAL,-146,22,1,AM_SHOT},NO,NO,NO}},
{"Fuerza de élite","Elite Strength",2,2,PF_FORCE,0,{
 {"broly",AM_BY,-1,9,0,AM_WITH},{"nappa",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Traición en Meat","Betrayal on Meat",2,2,PF_BURN|PF_LAST,0,{
 {"bardock",AM_RIVAL,98,23,0,AM_OPEN},{"dodoria",AM_RIVAL,-33,23,4,AM_WITH+10},NO,NO,NO}},
{"Soldados del rey","The King's Soldiers",2,2,PF_FORCE,0,{
 {"bardock",AM_BY,3,8,0,AM_OPEN},{"nappa",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"El encargo del dios","The God's Errand",2,2,PF_BURN,0,{
 {"freezer",AM_RIVAL,100,20,13,AM_WITH},{"bills",AM_RIVAL,-100,20,13,AM_SHOT},NO,NO,NO}},
{"Mercado de planetas","Planet Trade",2,2,PF_BURN,0,{
 {"freezer",AM_RIVAL,166,21,0,AM_OPEN},{"turles",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Tiranos del espacio","Tyrants of Space",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_BY,0,6,0,AM_WITH},{"slug",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Tiranos del espacio","Tyrants of Space",2,2,PF_FORCE|PF_BURN,0,{
 {"freezer",AM_RIVAL,48,25,12,AM_WITH},{"bojack",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Devoradores de planetas","Planet Eaters",2,2,PF_LIFE|PF_BURN,0,{
 {"freezer",AM_RIVAL,76,22,0,AM_WITH},{"moro",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Orden de conquista","Orders to Conquer",2,2,PF_BURN,0,{
 {"freezer",AM_BY,-4,15,6,AM_SHOT},{"nappa",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Orden de conquista","Orders to Conquer",2,2,PF_BURN,0,{
 {"freezer",AM_RIVAL,61,22,0,AM_OPEN},{"raditz",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Tropas del emperador","The Emperor's Troops",2,2,PF_STOCK,0,{
 {"freezer",AM_RIVAL,122,24,0,AM_OPEN},{"recoome",AM_RIVAL,-57,24,4,AM_WITH+10},NO,NO,NO}},
{"Tropas del emperador","The Emperor's Troops",2,2,PF_STOCK,0,{
 {"freezer",AM_BY,3,9,0,AM_OPEN},{"jeice",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Tropas del emperador","The Emperor's Troops",2,2,PF_STOCK,0,{
 {"freezer",AM_RIVAL,94,21,13,AM_WITH},{"burter",AM_RIVAL,-94,21,13,AM_SHOT},NO,NO,NO}},
{"Tropas del emperador","The Emperor's Troops",2,2,PF_STOCK,0,{
 {"freezer",AM_RIVAL,160,18,0,AM_OPEN},{"guldo",AM_RIVAL,-140,20,0,AM_SHOT},NO,NO,NO}},
{"Traición al rey","Betrayal of the King",2,2,PF_FORCE|PF_LAST,0,{
 {"freezer",AM_BY,-1,7,0,AM_WITH},{"rey vegeta",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Piezas de emperador","Parts of an Emperor",2,2,PF_KI,0,{
 {"freezer",AM_RIVAL,72,26,12,AM_WITH},{"gero",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Regeneración sin fin","Endless Regeneration",2,2,PF_LIFE,0,{
 {"cooler",AM_BY,-1,9,0,AM_WITH},{"cell -vegeta",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Mercado de planetas","Planet Trade",2,2,PF_BURN,0,{
 {"cooler",AM_RIVAL,54,24,11,AM_WITH},{"turles",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Tiranos del espacio","Tyrants of Space",2,2,PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,82,21,2,AM_WITH},{"slug",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Tiranos del espacio","Tyrants of Space",2,2,PF_FORCE|PF_BURN,0,{
 {"cooler",AM_BY,-4,14,5,AM_SHOT},{"bojack",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Terror de película","Movie Monsters",2,2,PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,67,25,0,AM_OPEN},{"broly",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Terror de película","Movie Monsters",2,2,PF_FORCE|PF_BURN,0,{
 {"cooler",AM_RIVAL,98,23,0,AM_OPEN},{"janemba",AM_RIVAL,-33,23,6,AM_WITH+10},NO,NO,NO}},
{"Terror de película","Movie Monsters",2,2,PF_FORCE|PF_BURN,0,{
 {"turles",AM_BY,3,8,0,AM_OPEN},{"slug",AM_BY,-3,-8,5,AM_SHOT},NO,NO,NO}},
{"Reclutamiento saiyan","Saiyan Recruitment",2,2,PF_BURN,0,{
 {"turles",AM_RIVAL,100,20,12,AM_WITH},{"nappa",AM_RIVAL,-100,20,12,AM_SHOT},NO,NO,NO}},
{"Libre por la muerte de Kaio","Freed by King Kai's Death",2,2,PF_FORCE|PF_BURN,0,{
 {"bojack",AM_RIVAL,166,21,0,AM_OPEN},{"cell -vegeta",AM_RIVAL,-146,23,2,AM_SHOT},NO,NO,NO}},
{"Dulces del Infierno","Sweets of Hell",2,2,PF_LIFE|PF_BURN,0,{
 {"janemba",AM_RIVAL,94,20,0,AM_WITH},{"buu",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Revuelta en el Infierno","Riot in Hell",2,2,PF_BURN,0,{
 {"janemba",AM_BY,-4,13,6,AM_SHOT},{"freezer",AM_BY,-4,-13,6,AM_WITH},NO,NO,NO}},
{"Dos mundos","Two Worlds",2,2,PF_KI,0,{
 {"paikuhan",AM_BY,3,9,0,AM_OPEN},{"krilin",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Pagarás por todo","You'll Pay for It All",2,2,PF_FORCE|PF_LAST,0,{
 {"buu",AM_BY,3,10,0,AM_OPEN},{"vegeta",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"Todos dulces","All Turned to Sweets",2,2,PF_LIFE,0,{
 {"buu",AM_RIVAL,106,18,12,AM_WITH},{"krilin",AM_RIVAL,-106,18,12,AM_SHOT},NO,NO,NO}},
{"Ganar tiempo","Buying Time",2,2,PF_DRAIN,0,{
 {"buu",AM_RIVAL,172,19,0,AM_OPEN},{"piccolo",AM_RIVAL,-152,21,2,AM_SHOT},NO,NO,NO}},
{"Todos dulces","All Turned to Sweets",2,2,PF_LIFE,0,{
 {"buu",AM_BY,0,8,0,AM_WITH},{"18",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Radar en peligro","Radar in Danger",2,2,PF_LAST,0,{
 {"buu",AM_RIVAL,54,27,11,AM_WITH},{"trunks",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"Bondad de Majin","Majin Kindness",2,2,PF_HEAL,0,{
 {"buu",AM_RIVAL,82,20,2,AM_WITH},{"videl",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Puesto vacante","The Vacant Spot",2,2,PF_HEAL,0,{
 {"buu",AM_BY,-4,13,5,AM_SHOT},{"jiren",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"El último pudin","The Last Pudding",2,2,PF_HEAL,0,{
 {"buu",AM_RIVAL,67,24,0,AM_OPEN},{"wiss",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Tirano contra Potara","Tyrant Against Potara",2,2,PF_FORCE,0,{
 {"vegetto",AM_RIVAL,43,25,0,AM_OPEN},{"freezer",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Perfección contra Potara","Perfection Against Potara",2,2,PF_FORCE,0,{
 {"vegetto",AM_RIVAL,104,23,0,AM_OPEN},{"cell -vegeta",AM_RIVAL,-39,23,4,AM_WITH+10},NO,NO,NO}},
{"El combate soñado","The Dream Match",2,2,PF_FORCE,0,{
 {"vegetto",AM_BY,3,8,0,AM_OPEN},{"jiren",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Rival para un dios","A God's Rival",2,2,PF_FORCE,0,{
 {"vegetto",AM_RIVAL,106,20,13,AM_WITH},{"bills",AM_RIVAL,-106,20,13,AM_SHOT},NO,NO,NO}},
{"Padre y maestro en uno","Father and Teacher in One",2,2,PF_HEAL,0,{
 {"vegetto",AM_RIVAL,172,21,0,AM_OPEN},{"gohan",AM_RIVAL,-152,23,0,AM_SHOT},NO,NO,NO}},
{"Prisión planetaria","Prison Planet",2,2,PF_FORCE,0,{
 {"vegetto",AM_BY,0,6,0,AM_WITH},{"cumber",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Una familia extraña","An Odd Family",2,2,PF_HEAL,0,{
 {"vegetto",AM_RIVAL,54,25,12,AM_WITH},{"trunks",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"El único testigo","The Only Witness",2,2,PF_FORCE,0,{
 {"gogeta",AM_RIVAL,94,20,2,AM_WITH},{"freezer",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Rival para un dios","A God's Rival",2,2,PF_FORCE,0,{
 {"gogeta",AM_BY,-4,13,5,AM_SHOT},{"bills",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"El combate soñado","The Dream Match",2,2,PF_FORCE,0,{
 {"gogeta",AM_RIVAL,49,24,0,AM_OPEN},{"jiren",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Terror de película","Movie Monsters",2,2,PF_FORCE,0,{
 {"gogeta",AM_RIVAL,110,26,0,AM_OPEN},{"cooler",AM_RIVAL,-45,26,6,AM_WITH+10},NO,NO,NO}},
{"Justicia mestiza","Mixed Justice",2,2,PF_FORCE,0,{
 {"gogeta",AM_BY,3,7,0,AM_OPEN},{"zamas",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Fusiones de dos universos","Fusions of Two Universes",2,2,PF_FORCE,0,{
 {"gogeta",AM_RIVAL,112,19,12,AM_WITH},{"kefla",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"Fusiones de dos universos","Fusions of Two Universes",2,2,PF_FORCE,0,{
 {"gotenks",AM_RIVAL,48,26,12,AM_WITH},{"kefla",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Autógrafos para todos","Autographs for All",2,2,PF_HEAL,0,{
 {"gotenks",AM_RIVAL,76,23,0,AM_WITH},{"satan",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Atrevimiento divino","Divine Cheek",2,2,PF_LAST,0,{
 {"gotenks",AM_BY,-4,12,6,AM_SHOT},{"bills",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Fuera de mi mundo","Out of My World",2,2,PF_FORCE,0,{
 {"gotenks",AM_RIVAL,61,23,0,AM_OPEN},{"janemba",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Fantasmas de la Tortuga","Turtle Ghosts",2,2,PF_KI,0,{
 {"gotenks",AM_RIVAL,122,25,0,AM_OPEN},{"krilin",AM_RIVAL,-57,25,4,AM_WITH+10},NO,NO,NO}},
{"Fantasmas de la guardería","Nursery Ghosts",2,2,PF_HEAL,0,{
 {"gotenks",AM_BY,3,10,0,AM_OPEN},{"pan",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"El combate soñado","The Dream Match",2,2,PF_FORCE,0,{
 {"hit",AM_RIVAL,154,18,0,AM_OPEN},{"vegetto",AM_RIVAL,-134,20,2,AM_SHOT},NO,NO,NO}},
{"Paradoja temporal","Time Paradox",2,2,PF_DRAIN,0,{
 {"hit",AM_RIVAL,94,23,2,AM_WITH},{"goku black",AM_RIVAL,-94,23,0,AM_WITH},NO,NO,NO}},
{"Más allá de los dioses","Beyond the Gods",2,2,PF_FORCE,0,{
 {"jiren",AM_RIVAL,88,18,11,AM_WITH},{"wiss",AM_RIVAL,-88,18,11,AM_SHOT},NO,NO,NO}},
{"Más fuerte que un dios","Stronger Than a God",2,2,PF_FORCE,0,{
 {"jiren",AM_RIVAL,154,19,0,AM_OPEN},{"bills",AM_RIVAL,-134,21,1,AM_SHOT},NO,NO,NO}},
{"Justicia torcida","Twisted Justice",2,2,PF_BURN,0,{
 {"jiren",AM_BY,0,8,0,AM_WITH},{"zamas",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"La vergüenza de los Kaio","The Shame of the Kais",2,2,PF_BURN,0,{
 {"zamas",AM_RIVAL,66,27,10,AM_WITH},{"kaiosama",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Tiranía inmortal","Immortal Tyranny",2,2,PF_FORCE|PF_BURN,0,{
 {"zamas",AM_RIVAL,94,20,1,AM_WITH},{"freezer",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Seres perfectos","Perfect Beings",2,2,PF_FORCE|PF_LIFE,0,{
 {"zamas",AM_BY,-4,13,7,AM_SHOT},{"cell -vegeta",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Tiranía inmortal","Immortal Tyranny",2,2,PF_FORCE|PF_BURN,0,{
 {"goku black",AM_RIVAL,104,25,0,AM_OPEN},{"freezer",AM_RIVAL,-39,25,4,AM_WITH+10},NO,NO,NO}},
{"El rostro de su padre","His Father's Face",2,2,PF_LAST,0,{
 {"goku black",AM_BY,3,10,0,AM_OPEN},{"gohan",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Mortales a pesar suyo","Mortals Despite Himself",2,2,PF_FORCE,0,{
 {"goku black",AM_RIVAL,106,18,13,AM_WITH},{"broly",AM_RIVAL,-106,18,13,AM_SHOT},NO,NO,NO}},
{"Juicio divino","Divine Judgement",2,2,PF_FORCE,0,{
 {"goku black",AM_RIVAL,172,19,0,AM_OPEN},{"jiren",AM_RIVAL,-152,21,0,AM_SHOT},NO,NO,NO}},
{"Fusión contra Rosé","Fusion Against Rosé",2,2,PF_FORCE,0,{
 {"goku black",AM_BY,0,8,0,AM_WITH},{"gogeta",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Fusión contra Rosé","Fusion Against Rosé",2,2,PF_FORCE,0,{
 {"goku black",AM_RIVAL,54,27,12,AM_WITH},{"vegetto",AM_RIVAL,-54,27,3,AM_SHOT},NO,NO,NO}},
{"La lección de Bills","Beerus' Lesson",2,2,PF_BURN,0,{
 {"goku black",AM_RIVAL,82,20,0,AM_WITH},{"bills",AM_RIVAL,-82,20,0,AM_WITH},NO,NO,NO}},
{"Energía ajena","Stolen Energy",2,2,PF_LIFE,0,{
 {"moro",AM_BY,-1,7,0,AM_WITH},{"cell -vegeta",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Hambre y furia","Hunger and Fury",2,2,PF_LIFE,0,{
 {"moro",AM_RIVAL,72,26,12,AM_WITH},{"broly",AM_RIVAL,-72,26,3,AM_SHOT},NO,NO,NO}},
{"Ojos de francotirador","Sniper's Eyes",2,2,PF_BURN,0,{
 {"granolah",AM_RIVAL,48,27,10,AM_WITH},{"gohan",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Amistad con Namek","Friendship With Namek",2,2,PF_HEAL|PF_KI,0,{
 {"granolah",AM_RIVAL,76,20,1,AM_WITH},{"piccolo",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Los últimos de su raza","The Last of Their Kind",2,2,PF_FORCE|PF_LAST,0,{
 {"granolah",AM_BY,-4,13,7,AM_SHOT},{"broly",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Ambición sin fin","Endless Ambition",2,2,PF_FORCE|PF_BURN,0,{
 {"cell -vegeta",AM_BY,-4,14,5,AM_SHOT},{"gomah",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Seres de laboratorio","Laboratory Beings",2,2,PF_LIFE,0,{
 {"cell -vegeta",AM_RIVAL,67,25,0,AM_OPEN},{"mira",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Androides de hoy y de ayer","Androids Old and New",2,2,PF_KI,0,{
 {"gamma",AM_BY,0,6,0,AM_WITH},{"18",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Androides de hoy y de ayer","Androids Old and New",2,2,PF_KI,0,{
 {"gamma",AM_RIVAL,54,25,10,AM_WITH},{"17",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"Rescate de la guardería","Nursery Rescue",2,2,PF_HEAL,0,{
 {"gamma",AM_RIVAL,82,22,1,AM_WITH},{"pan",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Héroes de la televisión","Television Heroes",2,2,PF_HEAL,0,{
 {"gamma",AM_BY,-4,15,7,AM_SHOT},{"satan",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Superhéroes","Super Heroes",2,2,PF_FORCE,0,{
 {"gamma",AM_RIVAL,67,22,0,AM_OPEN},{"goku",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Superhéroes","Super Heroes",2,2,PF_FORCE,0,{
 {"gamma",AM_RIVAL,98,24,0,AM_OPEN},{"vegeta",AM_RIVAL,-33,24,5,AM_WITH+10},NO,NO,NO}},
{"Justicia sin capa","Justice Without a Cape",2,2,PF_FORCE,0,{
 {"gamma",AM_BY,3,9,0,AM_OPEN},{"jiren",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Poses de justicia","Poses of Justice",2,2,PF_FORCE|PF_HEAL,0,{
 {"gamma",AM_RIVAL,100,21,11,AM_WITH},{"toppo",AM_RIVAL,-100,21,11,AM_SHOT},NO,NO,NO}},
{"Androides de otro mundo","Androids of Another World",2,2,PF_FORCE,0,{
 {"arale",AM_RIVAL,166,18,0,AM_OPEN},{"18",AM_RIVAL,-146,20,1,AM_SHOT},NO,NO,NO}},
{"Fuerza de Villa Pingüino","Penguin Village Power",2,2,PF_FORCE,0,{
 {"arale",AM_BY,-1,7,0,AM_WITH},{"krilin",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"¡Un dios de broma!","A Gag of a God!",2,2,PF_LAST,0,{
 {"arale",AM_RIVAL,48,26,10,AM_WITH},{"bills",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"¡Eres muy fuerte!","You're So Strong!",2,2,PF_HEAL,0,{
 {"arale",AM_RIVAL,76,23,1,AM_WITH},{"satan",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Dulce y dinamita","Sweets and Dynamite",2,2,PF_FORCE,0,{
 {"arale",AM_BY,-4,12,7,AM_SHOT},{"buu",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"De otro cómic","From Another Comic",2,2,PF_KI,0,{
 {"arale",AM_RIVAL,61,23,0,AM_OPEN},{"jaco",AM_BY,2,9,0,AM_SHOT},NO,NO,NO}},
{"Héroes con capa","Caped Heroes",2,2,PF_HEAL,0,{
 {"satan",AM_RIVAL,122,25,0,AM_OPEN},{"jaco",AM_RIVAL,-57,25,5,AM_WITH+10},NO,NO,NO}},
{"Combate comprado","A Bought Fight",2,2,PF_DRAIN,0,{
 {"satan",AM_BY,3,10,0,AM_OPEN},{"tao",AM_BY,-3,-10,7,AM_SHOT},NO,NO,NO}},
{"Banquete del campeón","The Champion's Banquet",2,2,PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,94,18,11,AM_WITH},{"bills",AM_RIVAL,-94,18,11,AM_SHOT},NO,NO,NO}},
{"Banquete del campeón","The Champion's Banquet",2,2,PF_HEAL|PF_KI,0,{
 {"satan",AM_RIVAL,160,19,0,AM_OPEN},{"wiss",AM_RIVAL,-140,21,1,AM_SHOT},NO,NO,NO}},
{"Consuegros","The In-Laws",2,2,PF_HEAL,0,{
 {"satan",AM_BY,0,8,0,AM_WITH},{"milk",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Venganza de un padre","A Father's Revenge",2,2,PF_LAST,0,{
 {"satan",AM_RIVAL,72,27,10,AM_WITH},{"spopovich",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"Suegra y nuera","Mother- and Daughter-in-Law",2,2,PF_HEAL|PF_KI,0,{
 {"videl",AM_RIVAL,70,20,1,AM_WITH},{"milk",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Abuela y nieta","Grandmother and Granddaughter",2,2,PF_HEAL,0,{
 {"milk",AM_RIVAL,54,25,12,AM_WITH},{"pan",AM_RIVAL,-54,25,3,AM_SHOT},NO,NO,NO}},
{"El abanico de fuego","The Banshō Fan",2,2,PF_FORCE,0,{
 {"milk",AM_RIVAL,82,22,0,AM_WITH},{"roshi",AM_RIVAL,-82,22,0,AM_WITH},NO,NO,NO}},
{"Encuentro de príncipes","A Meeting of Princes",2,2,PF_HEAL,0,{
 {"tarble",AM_RIVAL,106,21,12,AM_WITH},{"bills",AM_RIVAL,-106,21,12,AM_SHOT},NO,NO,NO}},
{"Posesión en familia","Family Possession",2,2,PF_LIFE|PF_BURN,0,{
 {"*baby",AM_BY,3,7,0,AM_OPEN},{"bra",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"La nieta que resistió","The Granddaughter Who Resisted",2,2,PF_LAST,0,{
 {"*baby",AM_RIVAL,88,19,11,AM_WITH},{"pan",AM_RIVAL,-88,19,11,AM_SHOT},NO,NO,NO}},
{"El rival inesperado","The Unexpected Rival",2,2,PF_FORCE,0,{
 {"*baby",AM_RIVAL,154,20,0,AM_OPEN},{"uub",AM_RIVAL,-134,22,1,AM_SHOT},NO,NO,NO}},
{"Dos parásitos","Two Parasites",2,2,PF_LIFE,0,{
 {"*baby",AM_BY,-1,9,0,AM_WITH},{"buu",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Odio a los saiyans","Hatred of the Saiyans",2,2,PF_FORCE|PF_BURN,0,{
 {"*baby",AM_RIVAL,66,24,10,AM_WITH},{"freezer",AM_RIVAL,-66,24,3,AM_SHOT},NO,NO,NO}},
{"Planeta Plant","Planet Plant",2,2,PF_DRAIN,0,{
 {"*baby",AM_RIVAL,94,21,1,AM_WITH},{"satan",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Los males de GT","The Evils of GT",2,2,PF_FORCE|PF_BURN,0,{
 {"omega",AM_BY,-4,14,7,AM_SHOT},{"*baby",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Los males de GT","The Evils of GT",2,2,PF_FORCE|PF_BURN,0,{
 {"omega",AM_RIVAL,49,25,0,AM_OPEN},{"super 17 -androide",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"Dos furias","Two Furies",2,2,PF_FORCE,0,{
 {"pan",AM_RIVAL,60,24,11,AM_WITH},{"broly",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"De compras con el campeón","Shopping With the Champion",2,2,PF_HEAL,0,{
 {"bra",AM_RIVAL,88,21,2,AM_WITH},{"satan",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"El siguiente de la fila","Next in Line",2,2,PF_KI,0,{
 {"uub",AM_BY,-4,14,5,AM_SHOT},{"krilin",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Una bolsa para la aldea","A Prize for the Village",2,2,PF_HEAL,0,{
 {"uub",AM_RIVAL,43,25,0,AM_OPEN},{"satan",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Herederos del mañana","Heirs of Tomorrow",2,2,PF_FORCE,0,{
 {"uub",AM_RIVAL,104,23,0,AM_OPEN},{"gotenks",AM_RIVAL,-39,23,6,AM_WITH+10},NO,NO,NO}},
{"Máscara del tiempo","Mask of Time",2,2,PF_FORCE,0,{
 {"mira",AM_RIVAL,160,19,0,AM_OPEN},{"bardock",AM_RIVAL,-140,21,0,AM_SHOT},NO,NO,NO}},
{"Máscara del tiempo","Mask of Time",2,2,PF_FORCE,0,{
 {"towa",AM_BY,0,8,0,AM_WITH},{"bardock",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Tiempo corrompido","Corrupted Time",2,2,PF_BURN,0,{
 {"towa",AM_RIVAL,72,27,12,AM_WITH},{"turles",AM_RIVAL,-72,27,3,AM_SHOT},NO,NO,NO}},
{"Tiempo corrompido","Corrupted Time",2,2,PF_BURN,0,{
 {"towa",AM_RIVAL,70,20,0,AM_WITH},{"slug",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Un aliado incómodo","An Awkward Ally",2,2,PF_BURN,0,{
 {"hearts",AM_RIVAL,160,20,0,AM_OPEN},{"freezer",AM_RIVAL,-140,22,2,AM_SHOT},NO,NO,NO}},
{"Palacio del Rey de Todo","The Omni-King's Palace",2,2,PF_HEAL|PF_FORCE,0,{
 {"zeno",AM_RIVAL,116,26,0,AM_OPEN},{"daishinkan",AM_RIVAL,-51,26,4,AM_WITH+10},NO,NO,NO}},
{"Palacio del Rey de Todo","The Omni-King's Palace",2,2,PF_FORCE,0,{
 {"zeno",AM_BY,3,7,0,AM_OPEN},{"guardaespaldas",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Padre de los ángeles","Father of the Angels",2,2,PF_HEAL|PF_KI,0,{
 {"daishinkan",AM_RIVAL,76,22,0,AM_WITH},{"angeles",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Lección suprema","Supreme Lesson",2,2,PF_KI|PF_HEAL,0,{
 {"daishinkan",AM_BY,-4,15,6,AM_SHOT},{"goku",AM_BY,-4,-15,6,AM_WITH},NO,NO,NO}},
{"Coro de ángeles","Choir of Angels",2,2,PF_HEAL|PF_KI,0,{
 {"angeles",AM_RIVAL,106,18,13,AM_WITH},{"angeles",AM_RIVAL,-106,18,13,AM_SHOT},NO,NO,NO}},
{"Consejo de la Destrucción","Council of Destruction",2,2,PF_BURN,0,{
 {"destructores",AM_BY,-1,7,0,AM_WITH},{"destructores",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Consejo de los Kaio","Council of the Kais",2,2,PF_KI|PF_HEAL,0,{
 {"*kaios -ken",AM_RIVAL,148,20,0,AM_OPEN},{"*kaios",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"La ayuda de los dioses","Help of the Gods",2,2,PF_KI|PF_HEAL,0,{
 {"goku",AM_RIVAL,49,25,0,AM_OPEN},{"*kaios -ken",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Fusiones imposibles","Impossible Fusions",2,2,PF_FORCE,0,{
 {"*fusiones",AM_BY,3,7,0,AM_OPEN},{"*fusiones",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Mitad y mitad","Half and Half",2,2,PF_FORCE,0,{
 {"goku",AM_BY,3,8,0,AM_OPEN},{"*fusiones",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Mitad y mitad","Half and Half",2,2,PF_FORCE,0,{
 {"vegeta",AM_RIVAL,94,22,2,AM_WITH},{"*fusiones",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Mitad y mitad","Half and Half",2,2,PF_FORCE,0,{
 {"gohan",AM_RIVAL,48,27,10,AM_WITH},{"*fusiones",AM_RIVAL,-48,27,3,AM_SHOT},NO,NO,NO}},
{"Mitad y mitad","Half and Half",2,2,PF_FORCE,0,{
 {"trunks",AM_RIVAL,49,22,0,AM_OPEN},{"*fusiones",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Revolución","Revolution",2,2,PF_FORCE,0,{
 {"*kakumei",AM_BY,-1,7,0,AM_WITH},{"*kakumei",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Nueva esperanza","New Hope",2,2,PF_KI,0,{
 {"*hope",AM_RIVAL,61,24,0,AM_OPEN},{"*hope",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Realidades cruzadas","Crossed Realities",2,2,PF_FORCE,0,{
 {"*what",AM_RIVAL,122,26,0,AM_OPEN},{"*what",AM_RIVAL,-57,26,5,AM_WITH+10},NO,NO,NO}},
{"Equipo del Universo 1","Team Universe 1",2,2,PF_KI,0,{
 {"*u.1",AM_RIVAL,43,22,0,AM_OPEN},{"*u.1",AM_BY,2,8,6,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 2","Team Universe 2",2,2,PF_KI,0,{
 {"*u.2",AM_RIVAL,104,24,0,AM_OPEN},{"*u.2",AM_RIVAL,-39,24,4,AM_WITH+10},NO,NO,NO}},
{"Equipo del Universo 3","Team Universe 3",2,2,PF_KI,0,{
 {"*u.3",AM_BY,3,9,0,AM_OPEN},{"*u.3",AM_BY,-3,-9,6,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 4","Team Universe 4",2,2,PF_KI,0,{
 {"*u.4",AM_RIVAL,106,21,13,AM_WITH},{"*u.4",AM_RIVAL,-106,21,13,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 5","Team Universe 5",2,2,PF_KI,0,{
 {"*u.5",AM_RIVAL,172,18,0,AM_OPEN},{"*u.5",AM_RIVAL,-152,20,0,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 6","Team Universe 6",2,2,PF_KI,0,{
 {"*u.6",AM_BY,-1,7,0,AM_WITH},{"*u.6",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Equipo del Universo 8","Team Universe 8",2,2,PF_KI,0,{
 {"*u.8",AM_RIVAL,54,26,12,AM_WITH},{"*u.8",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 9","Team Universe 9",2,2,PF_KI,0,{
 {"*u.9",AM_RIVAL,82,23,0,AM_WITH},{"*u.9",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Equipo del Universo 10","Team Universe 10",2,2,PF_KI,0,{
 {"*u.10",AM_RIVAL,116,23,0,AM_OPEN},{"*u.10",AM_RIVAL,-51,23,5,AM_WITH+10},NO,NO,NO}},
{"Equipo del Universo 11","Team Universe 11",2,2,PF_KI,0,{
 {"*u.11",AM_BY,3,8,0,AM_OPEN},{"*u.11",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 12","Team Universe 12",2,2,PF_KI,0,{
 {"*u.12",AM_RIVAL,88,20,11,AM_WITH},{"*u.12",AM_RIVAL,-88,20,11,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 13","Team Universe 13",2,2,PF_KI,0,{
 {"*u.13",AM_RIVAL,154,21,0,AM_OPEN},{"*u.13",AM_RIVAL,-134,23,1,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 16","Team Universe 16",2,2,PF_KI,0,{
 {"*u.16",AM_BY,0,6,0,AM_WITH},{"*u.16",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Equipo del Universo 17","Team Universe 17",2,2,PF_KI,0,{
 {"*u.17",AM_RIVAL,66,25,10,AM_WITH},{"*u.17",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Equipo del Universo 18","Team Universe 18",2,2,PF_KI,0,{
 {"*u.18",AM_RIVAL,94,22,1,AM_WITH},{"*u.18",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Equipo del Universo 20","Team Universe 20",2,2,PF_KI,0,{
 {"*u.20",AM_BY,-4,15,7,AM_SHOT},{"*u.20",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Invitados de otros mundos","Guests From Other Worlds",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,49,22,0,AM_OPEN},{"guest",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Dinastía del frío","Dynasty of Cold",2,2,PF_BURN|PF_DRAIN,0,{
 {"clanfrio",AM_RIVAL,82,21,1,AM_WITH},{"clanfrio",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Pose del emperador","The Emperor's Pose",2,2,PF_STOCK,0,{
 {"clanfrio",AM_BY,-4,14,7,AM_SHOT},{"ginyus",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"Fuerzas Especiales Ginyu","Ginyu Force",2,2,PF_BURN,0,{
 {"ginyus",AM_BY,-1,9,0,AM_WITH},{"ginyus",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Entrenamiento de élite","Elite Training",2,2,PF_KI,0,{
 {"ginyus",AM_RIVAL,48,24,11,AM_WITH},{"saiyans",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Asalto a la aldea","Raid on the Village",2,2,PF_BURN,0,{
 {"ginyus",AM_RIVAL,76,21,2,AM_WITH},{"namekianos",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Las cenizas de Namek","Ashes of Namek",2,2,PF_FORCE|PF_LAST,0,{
 {"clanfrio",AM_RIVAL,100,20,11,AM_WITH},{"namekianos",AM_RIVAL,-100,20,11,AM_SHOT},NO,NO,NO}},
{"El fin del planeta Vegeta","The End of Planet Vegeta",2,2,PF_FORCE|PF_LAST,0,{
 {"clanfrio",AM_RIVAL,166,21,0,AM_OPEN},{"saiyans",AM_RIVAL,-146,23,1,AM_SHOT},NO,NO,NO}},
{"Deuda de Namek","A Debt From Namek",2,2,PF_LAST,0,{
 {"clanfrio",AM_BY,0,6,0,AM_WITH},{"tortuga",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Tiranía mecánica","Mechanical Tyranny",2,2,PF_FORCE|PF_BURN,0,{
 {"clanfrio",AM_RIVAL,48,25,10,AM_WITH},{"artificiales",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Tronos del mal","Thrones of Evil",2,2,PF_FORCE|PF_BURN,0,{
 {"clanfrio",AM_RIVAL,76,22,1,AM_WITH},{"reinodemonio",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Almas de Namek","Souls of Namek",2,2,PF_HEAL,0,{
 {"namekianos",AM_RIVAL,100,21,13,AM_WITH},{"namekianos",AM_RIVAL,-100,21,13,AM_SHOT},NO,NO,NO}},
{"Fuerza de dos mundos","Strength of Two Worlds",2,2,PF_FORCE,0,{
 {"namekianos",AM_RIVAL,166,18,0,AM_OPEN},{"saiyans",AM_RIVAL,-146,20,0,AM_SHOT},NO,NO,NO}},
{"Guardia del Palacio","Guard of the Lookout",2,2,PF_BURN,0,{
 {"namekianos",AM_BY,-1,7,0,AM_WITH},{"tortuga",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"Guardia del Palacio","Guard of the Lookout",2,2,PF_BURN,0,{
 {"namekianos",AM_RIVAL,48,26,12,AM_WITH},{"grulla",AM_RIVAL,-48,26,3,AM_SHOT},NO,NO,NO}},
{"Regeneración total","Total Regeneration",2,2,PF_HEAL,0,{
 {"namekianos",AM_RIVAL,76,23,0,AM_WITH},{"artificiales",AM_RIVAL,-76,23,0,AM_WITH},NO,NO,NO}},
{"Luz y tinieblas","Light and Darkness",2,2,PF_BURN,0,{
 {"namekianos",AM_BY,-4,12,6,AM_SHOT},{"reinodemonio",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Proyecto perfecto","The Perfect Project",2,2,PF_KI,0,{
 {"artificiales -vegeta",AM_BY,3,8,0,AM_OPEN},{"artificiales -vegeta",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Carne y circuitos","Flesh and Circuits",2,2,PF_KI,0,{
 {"artificiales -vegeta",AM_RIVAL,112,20,11,AM_WITH},{"tortuga",AM_RIVAL,-112,20,11,AM_SHOT},NO,NO,NO}},
{"Carne y circuitos","Flesh and Circuits",2,2,PF_KI,0,{
 {"artificiales -vegeta",AM_RIVAL,148,21,0,AM_OPEN},{"grulla",AM_RIVAL,-128,23,1,AM_SHOT},NO,NO,NO}},
{"Ciencia y brujería","Science and Sorcery",2,2,PF_DRAIN,0,{
 {"artificiales -vegeta",AM_BY,0,6,0,AM_WITH},{"reinodemonio",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Corte del Mundo Demoníaco","Court of the Demon Realm",2,2,PF_BURN,0,{
 {"reinodemonio",AM_BY,-4,13,5,AM_SHOT},{"reinodemonio",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Exorcismo de la Tortuga","Turtle Exorcism",2,2,PF_DRAIN,0,{
 {"reinodemonio",AM_RIVAL,61,24,0,AM_OPEN},{"tortuga",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Exorcismo de la Grulla","Crane Exorcism",2,2,PF_DRAIN,0,{
 {"reinodemonio",AM_RIVAL,122,26,0,AM_OPEN},{"grulla",AM_RIVAL,-57,26,6,AM_WITH+10},NO,NO,NO}},
{"Muévete, estudia, come y descansa","Move, Study, Eat and Rest",2,2,PF_HEAL,0,{
 {"tortuga",AM_RIVAL,98,23,0,AM_OPEN},{"tortuga",AM_RIVAL,-33,23,4,AM_WITH+10},NO,NO,NO}},
{"Vuelo de la Grulla","Flight of the Crane",2,2,PF_BURN,0,{
 {"grulla",AM_RIVAL,49,23,0,AM_OPEN},{"grulla",AM_BY,2,9,3,AM_SHOT},NO,NO,NO}},
{"Duelo de escuelas","Duel of Schools",2,2,PF_BURN,0,{
 {"tortuga",AM_RIVAL,100,20,13,AM_WITH},{"grulla",AM_RIVAL,-100,20,13,AM_SHOT},NO,NO,NO}},
{"Alumnos de la Tortuga","Pupils of the Turtle",2,2,PF_KI,0,{
 {"saiyans",AM_RIVAL,166,21,0,AM_OPEN},{"tortuga",AM_RIVAL,-146,23,0,AM_SHOT},NO,NO,NO}},
{"Kikoho del relevo","Relief Tri-Beam",2,2,PF_BURN,0,{
 {"saiyans",AM_BY,0,6,0,AM_WITH},{"grulla",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Refuerzos de la Patrulla","Patrol Reinforcements",2,2,PF_KI,0,{
 {"patrulla",AM_BY,-4,13,7,AM_SHOT},{"saiyans",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Orden de arresto","Arrest Warrant",2,2,PF_DRAIN,0,{
 {"patrulla",AM_RIVAL,49,24,0,AM_OPEN},{"*malvados",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Refuerzos de la Patrulla","Patrol Reinforcements",2,2,PF_KI,0,{
 {"patrulla",AM_RIVAL,110,26,0,AM_OPEN},{"guerrerosz",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"Guerreras sin miedo","Fearless Warriors",2,2,PF_FORCE|PF_HEAL,0,{
 {"guerreras",AM_RIVAL,166,18,0,AM_OPEN},{"guerreras",AM_RIVAL,-146,20,2,AM_SHOT},NO,NO,NO}},
{"Sangre de guerreros","Warrior Blood",2,2,PF_FORCE,0,{
 {"saiyans",AM_RIVAL,122,24,0,AM_OPEN},{"saiyans",AM_RIVAL,-57,24,4,AM_WITH+10},NO,NO,NO}},
{"Defensores de la Tierra","Defenders of the Earth",2,2,PF_HEAL,0,{
 {"guerrerosz",AM_BY,-4,14,6,AM_SHOT},{"guerrerosz",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Los guerreros Z","The Z Fighters",2,2,PF_KI,0,{
 {"saiyans",AM_RIVAL,94,21,13,AM_WITH},{"guerrerosz",AM_RIVAL,-94,21,13,AM_SHOT},NO,NO,NO}},
{"Alianza del mal","Alliance of Evil",2,2,PF_BURN,0,{
 {"*malvados",AM_BY,-4,12,5,AM_SHOT},{"*malvados",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Dragones oscuros","Shadow Dragons",2,2,PF_BURN,0,{
 {"dragones",AM_RIVAL,88,21,1,AM_WITH},{"dragones",AM_RIVAL,-88,21,0,AM_WITH},NO,NO,NO}},
{"Energía negativa","Negative Energy",2,2,PF_BURN,0,{
 {"dragones",AM_BY,-4,14,7,AM_SHOT},{"*malvados",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"El peso de los deseos","The Weight of Wishes",2,2,PF_LAST,0,{
 {"dragones",AM_RIVAL,43,25,0,AM_OPEN},{"saiyans",AM_BY,2,11,0,AM_SHOT},NO,NO,NO}},
{"El peso de los deseos","The Weight of Wishes",2,2,PF_LAST,0,{
 {"dragones",AM_RIVAL,104,23,0,AM_OPEN},{"guerrerosz",AM_RIVAL,-39,23,5,AM_WITH+10},NO,NO,NO}},
{"Hambre de destrucción","Hunger for Destruction",2,2,PF_LIFE,0,{
 {"*majins",AM_RIVAL,55,23,0,AM_OPEN},{"*malvados",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Fuerza mágica","Magical Strength",2,2,PF_HEAL,0,{
 {"*majins",AM_RIVAL,116,25,0,AM_OPEN},{"saiyans",AM_RIVAL,-51,25,4,AM_WITH+10},NO,NO,NO}},
{"Fuerza mágica","Magical Strength",2,2,PF_HEAL,0,{
 {"*majins",AM_BY,3,10,0,AM_OPEN},{"guerrerosz",AM_BY,-3,-10,6,AM_SHOT},NO,NO,NO}},
{"Alumnos de los dioses","Pupils of the Gods",2,2,PF_KI|PF_FORCE,0,{
 {"*deidades",AM_RIVAL,70,20,2,AM_WITH},{"saiyans",AM_RIVAL,-70,20,0,AM_WITH},NO,NO,NO}},
{"Bendición divina","Divine Blessing",2,2,PF_KI|PF_HEAL,0,{
 {"*deidades",AM_BY,-4,13,5,AM_SHOT},{"guerrerosz",AM_BY,-4,-13,5,AM_WITH},NO,NO,NO}},
{"Orden del cosmos","Order of the Cosmos",2,2,PF_KI|PF_HEAL,0,{
 {"*deidades",AM_RIVAL,55,24,0,AM_OPEN},{"*deidades",AM_BY,2,10,3,AM_SHOT},NO,NO,NO}},
{"Pacto prohibido","Forbidden Pact",2,2,PF_BURN|PF_FORCE,0,{
 {"*deidades",AM_RIVAL,116,26,0,AM_OPEN},{"*malvados",AM_RIVAL,-51,26,6,AM_WITH+10},NO,NO,NO}},
{"Orgullo de un universo","Pride of a Universe",2,2,PF_KI|PF_FORCE,0,{
 {"*deidades",AM_BY,3,7,0,AM_OPEN},{"*torneo",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Poder para los dioses","Power for the Gods",2,2,PF_FORCE,0,{
 {"*deidades",AM_RIVAL,88,19,12,AM_WITH},{"*fusiones",AM_RIVAL,-88,19,12,AM_SHOT},NO,NO,NO}},
{"Alianza entre universos","Alliance Between Universes",2,2,PF_KI,0,{
 {"*torneo",AM_RIVAL,49,24,0,AM_OPEN},{"*torneo",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Alianza entre universos","Alliance Between Universes",2,2,PF_KI,0,{
 {"*torneo",AM_RIVAL,110,26,0,AM_OPEN},{"saiyans",AM_RIVAL,-45,26,4,AM_WITH+10},NO,NO,NO}},
{"Alianza entre universos","Alliance Between Universes",2,2,PF_KI,0,{
 {"*torneo",AM_BY,3,7,0,AM_OPEN},{"guerrerosz",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Trato entre universos","A Deal Between Universes",2,2,PF_BURN,0,{
 {"*torneo",AM_RIVAL,112,19,13,AM_WITH},{"*malvados",AM_RIVAL,-112,19,13,AM_SHOT},NO,NO,NO}},
{"Refuerzos del Torneo","Tournament Reinforcements",2,2,PF_HEAL,0,{
 {"*torneo",AM_RIVAL,148,20,0,AM_OPEN},{"*majins",AM_RIVAL,-128,22,0,AM_SHOT},NO,NO,NO}},
{"Encuentro del Multiverso","Meeting of the Multiverse",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,154,21,0,AM_OPEN},{"*multiverso",AM_RIVAL,-134,23,1,AM_SHOT},NO,NO,NO}},
{"Encuentro del Multiverso","Meeting of the Multiverse",2,2,PF_FORCE,0,{
 {"*multiverso",AM_BY,0,6,0,AM_WITH},{"saiyans",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Encuentro del Multiverso","Meeting of the Multiverse",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,66,25,10,AM_WITH},{"guerrerosz",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"Encuentro del Multiverso","Meeting of the Multiverse",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,94,22,1,AM_WITH},{"*torneo",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Amenaza del Multiverso","Threat of the Multiverse",2,2,PF_BURN,0,{
 {"*multiverso",AM_BY,-4,15,7,AM_SHOT},{"*malvados",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"La mejor defensa","The Best Defence",2,2,PF_KI,0,{
 {"*fusiones",AM_BY,0,6,0,AM_WITH},{"guerrerosz",AM_BY,0,-6,0,AM_WITH},NO,NO,NO}},
{"Poder sin control","Power Out of Control",2,2,PF_BURN,0,{
 {"*fusiones",AM_RIVAL,60,25,11,AM_WITH},{"*malvados",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Refuerzos del Torneo","Tournament Reinforcements",2,2,PF_FORCE,0,{
 {"*fusiones",AM_RIVAL,88,22,2,AM_WITH},{"*torneo",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Tregua forzada","A Forced Truce",2,2,PF_LAST,0,{
 {"saiyans",AM_RIVAL,172,21,0,AM_OPEN},{"*malvados",AM_RIVAL,-152,23,0,AM_SHOT},NO,NO,NO}},
{"Tregua forzada","A Forced Truce",2,2,PF_LAST,0,{
 {"guerrerosz",AM_BY,3,7,0,AM_OPEN},{"*malvados",AM_BY,-3,-7,6,AM_SHOT},NO,NO,NO}},
{"Dos historias, una familia","Two Stories, One Family",2,2,PF_KI,0,{
 {"*hope",AM_BY,3,8,0,AM_OPEN},{"saiyans",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Dos historias, una familia","Two Stories, One Family",2,2,PF_KI,0,{
 {"*hope",AM_RIVAL,100,20,11,AM_WITH},{"guerrerosz",AM_RIVAL,-100,20,11,AM_SHOT},NO,NO,NO}},
{"Revolución saiyan","Saiyan Revolution",2,2,PF_FORCE,0,{
 {"*kakumei",AM_RIVAL,116,26,0,AM_OPEN},{"saiyans",AM_RIVAL,-51,26,5,AM_WITH+10},NO,NO,NO}},
{"Aliados de la revolución","Allies of the Revolution",2,2,PF_FORCE,0,{
 {"*kakumei",AM_BY,3,7,0,AM_OPEN},{"guerrerosz",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Lo que pudo ser","What Could Have Been",2,2,PF_FORCE,0,{
 {"*what",AM_RIVAL,48,25,10,AM_WITH},{"saiyans",AM_RIVAL,-48,25,3,AM_SHOT},NO,NO,NO}},
{"Lo que pudo ser","What Could Have Been",2,2,PF_FORCE,0,{
 {"*what",AM_RIVAL,76,22,1,AM_WITH},{"guerrerosz",AM_RIVAL,-76,22,0,AM_WITH},NO,NO,NO}},
{"Lo que nadie quería ver","What Nobody Wanted to See",2,2,PF_BURN,0,{
 {"*what",AM_BY,-4,15,7,AM_SHOT},{"*malvados",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Reflejo oscuro","Dark Reflection",2,2,PF_BURN,0,{
 {"*black",AM_BY,3,7,0,AM_OPEN},{"saiyans",AM_BY,-3,-7,5,AM_SHOT},NO,NO,NO}},
{"Reflejo oscuro","Dark Reflection",2,2,PF_BURN,0,{
 {"*black",AM_RIVAL,112,19,12,AM_WITH},{"guerrerosz",AM_RIVAL,-112,19,12,AM_SHOT},NO,NO,NO}},
{"Reflejo oscuro","Dark Reflection",2,2,PF_BURN,0,{
 {"*black",AM_RIVAL,148,20,0,AM_OPEN},{"*malvados",AM_RIVAL,-128,22,2,AM_SHOT},NO,NO,NO}},
{"Huésped involuntario","Unwilling Host",2,2,PF_LIFE,0,{
 {"*baby",AM_RIVAL,94,21,11,AM_WITH},{"saiyans",AM_RIVAL,-94,21,11,AM_SHOT},NO,NO,NO}},
{"Huésped involuntario","Unwilling Host",2,2,PF_LIFE,0,{
 {"*baby",AM_RIVAL,160,18,0,AM_OPEN},{"guerrerosz",AM_RIVAL,-140,20,1,AM_SHOT},NO,NO,NO}},
{"Parásito aliado","Allied Parasite",2,2,PF_LIFE,0,{
 {"*baby",AM_BY,-1,7,0,AM_WITH},{"*malvados",AM_BY,-1,-7,0,AM_WITH},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey vegeta",AM_RIVAL,67,24,0,AM_OPEN},{"saiyans",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey vegeta",AM_RIVAL,98,26,0,AM_OPEN},{"guerrerosz",AM_RIVAL,-33,26,5,AM_WITH+10},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey vegeta",AM_BY,3,7,0,AM_OPEN},{"*malvados",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey sadala",AM_RIVAL,100,19,11,AM_WITH},{"*malvados",AM_RIVAL,-100,19,11,AM_SHOT},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey vegeta",AM_RIVAL,166,20,0,AM_OPEN},{"*torneo",AM_RIVAL,-146,22,1,AM_SHOT},NO,NO,NO}},
{"La corona saiyan","The Saiyan Crown",2,2,PF_FORCE,0,{
 {"*rey sadala",AM_BY,-1,9,0,AM_WITH},{"*torneo",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Choque de mundos","Clash of Worlds",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,88,18,11,AM_WITH},{"saiyans",AM_RIVAL,-88,18,11,AM_SHOT},NO,NO,NO}},
{"Un aliado inesperado","An Unexpected Ally",2,2,PF_HEAL,0,{
 {"guest",AM_RIVAL,154,19,0,AM_OPEN},{"guerrerosz",AM_RIVAL,-134,21,1,AM_SHOT},NO,NO,NO}},
{"Ni magia ni ciencia","Neither Magic Nor Science",2,2,PF_LIFE,0,{
 {"guest",AM_BY,0,8,0,AM_WITH},{"*majins",AM_BY,0,-8,0,AM_WITH},NO,NO,NO}},
{"Más allá de los dioses","Beyond the Gods",2,2,PF_KI|PF_FORCE,0,{
 {"guest",AM_RIVAL,66,27,10,AM_WITH},{"*deidades",AM_RIVAL,-66,27,3,AM_SHOT},NO,NO,NO}},
{"Tres héroes, dos cuerpos","Three Heroes, Two Bodies",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,94,20,1,AM_WITH},{"*fusiones",AM_RIVAL,-94,20,0,AM_WITH},NO,NO,NO}},
{"Luchador de fuera del Torneo","Fighter From Outside the Tournament",2,2,PF_KI,0,{
 {"guest",AM_BY,-4,13,7,AM_SHOT},{"*torneo",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"Más allá del Multiverso","Beyond the Multiverse",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,49,24,0,AM_OPEN},{"*multiverso",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Pacto entre mundos","A Pact Between Worlds",2,2,PF_BURN,0,{
 {"guest",AM_RIVAL,110,26,0,AM_OPEN},{"*malvados",AM_RIVAL,-45,26,5,AM_WITH+10},NO,NO,NO}},
{"Un deseo de otro mundo","A Wish From Another World",2,2,PF_DRAIN,0,{
 {"guest",AM_BY,3,7,0,AM_OPEN},{"dragones",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Dos mundos imposibles","Two Impossible Worlds",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,112,19,11,AM_WITH},{"*what",AM_RIVAL,-112,19,11,AM_SHOT},NO,NO,NO}},
{"Dos mundos imposibles","Two Impossible Worlds",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,148,20,0,AM_OPEN},{"*hope",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Dos mundos imposibles","Two Impossible Worlds",2,2,PF_FORCE,0,{
 {"guest",AM_BY,-1,9,0,AM_WITH},{"*kakumei",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Visita de otro mundo","A Visitor From Another World",2,2,PF_FORCE,0,{
 {"guest",AM_RIVAL,60,24,10,AM_WITH},{"*",AM_RIVAL,-60,24,3,AM_SHOT},NO,NO,NO}},
{"Mitad y mitad","Half and Half",2,2,PF_FORCE,0,{
 {"*fusiones",AM_RIVAL,66,25,11,AM_WITH},{"saiyans",AM_RIVAL,-66,25,3,AM_SHOT},NO,NO,NO}},
{"El mal también vuelve","Evil Returns Too",2,2,PF_BURN,0,{
 {"*malvados",AM_RIVAL,94,22,2,AM_WITH},{"*hope",AM_RIVAL,-94,22,0,AM_WITH},NO,NO,NO}},
{"Contrarrevolución","Counter-Revolution",2,2,PF_BURN,0,{
 {"*malvados",AM_BY,-4,15,5,AM_SHOT},{"*kakumei",AM_BY,-4,-15,5,AM_WITH},NO,NO,NO}},
{"Deseos de otros universos","Wishes of Other Universes",2,2,PF_BURN,0,{
 {"dragones",AM_RIVAL,76,20,1,AM_WITH},{"*torneo",AM_RIVAL,-76,20,0,AM_WITH},NO,NO,NO}},
{"Deseos del Multiverso","Wishes of the Multiverse",2,2,PF_BURN,0,{
 {"dragones",AM_BY,-4,13,7,AM_SHOT},{"*multiverso",AM_BY,-4,-13,7,AM_WITH},NO,NO,NO}},
{"El precio de los deseos","The Price of Wishes",2,2,PF_FORCE|PF_BURN,0,{
 {"dragones",AM_RIVAL,61,24,0,AM_OPEN},{"*deidades",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Magia de siete estrellas","Seven-Star Magic",2,2,PF_LIFE,0,{
 {"dragones",AM_RIVAL,122,26,0,AM_OPEN},{"*majins",AM_RIVAL,-57,26,5,AM_WITH+10},NO,NO,NO}},
{"Siete estrellas fundidas","Seven Fused Stars",2,2,PF_FORCE,0,{
 {"dragones",AM_BY,3,7,0,AM_OPEN},{"*fusiones",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Las bolas de una nueva era","Balls of a New Age",2,2,PF_FORCE,0,{
 {"dragones",AM_RIVAL,94,19,11,AM_WITH},{"*hope",AM_RIVAL,-94,19,11,AM_SHOT},NO,NO,NO}},
{"El deseo equivocado","The Wrong Wish",2,2,PF_DRAIN,0,{
 {"dragones",AM_RIVAL,160,20,0,AM_OPEN},{"*what",AM_RIVAL,-140,22,1,AM_SHOT},NO,NO,NO}},
{"Dragones de la revolución","Dragons of the Revolution",2,2,PF_FORCE,0,{
 {"dragones",AM_BY,-1,9,0,AM_WITH},{"*kakumei",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Estrellas negras","Black Stars",2,2,PF_BURN,0,{
 {"dragones",AM_RIVAL,72,24,10,AM_WITH},{"*black",AM_RIVAL,-72,24,3,AM_SHOT},NO,NO,NO}},
{"Bolas de estrellas negras","Black Star Balls",2,2,PF_LIFE,0,{
 {"dragones",AM_RIVAL,70,21,1,AM_WITH},{"*baby",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"El Torneo de una nueva era","Tournament of a New Age",2,2,PF_KI,0,{
 {"*torneo",AM_RIVAL,54,26,12,AM_WITH},{"*hope",AM_RIVAL,-54,26,3,AM_SHOT},NO,NO,NO}},
{"El Torneo que no fue","The Tournament That Never Was",2,2,PF_FORCE,0,{
 {"*torneo",AM_RIVAL,82,23,0,AM_WITH},{"*what",AM_RIVAL,-82,23,0,AM_WITH},NO,NO,NO}},
{"Universos en rebelión","Universes in Rebellion",2,2,PF_FORCE,0,{
 {"*torneo",AM_BY,-4,12,6,AM_SHOT},{"*kakumei",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"Un intruso en el Torneo","An Intruder in the Tournament",2,2,PF_BURN,0,{
 {"*torneo",AM_RIVAL,67,23,0,AM_OPEN},{"*black",AM_BY,2,9,6,AM_SHOT},NO,NO,NO}},
{"Eliminado por dentro","Eliminated From Within",2,2,PF_LIFE,0,{
 {"*torneo",AM_RIVAL,98,25,0,AM_OPEN},{"*baby",AM_RIVAL,-33,25,4,AM_WITH+10},NO,NO,NO}},
{"Jueces del Multiverso","Judges of the Multiverse",2,2,PF_KI|PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,104,26,0,AM_OPEN},{"*deidades",AM_RIVAL,-39,26,5,AM_WITH+10},NO,NO,NO}},
{"Dulces de otro universo","Sweets From Another Universe",2,2,PF_LIFE,0,{
 {"*multiverso",AM_BY,3,7,0,AM_OPEN},{"*majins",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Finalistas del Multiverso","Finalists of the Multiverse",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,106,19,11,AM_WITH},{"*fusiones",AM_RIVAL,-106,19,11,AM_SHOT},NO,NO,NO}},
{"Dos historias alternativas","Two Alternate Stories",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,172,20,0,AM_OPEN},{"*hope",AM_RIVAL,-152,22,1,AM_SHOT},NO,NO,NO}},
{"Infinitas posibilidades","Infinite Possibilities",2,2,PF_FORCE,0,{
 {"*multiverso",AM_BY,-1,9,0,AM_WITH},{"*what",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Rebelión del Multiverso","Multiverse Rebellion",2,2,PF_FORCE,0,{
 {"*multiverso",AM_RIVAL,54,24,10,AM_WITH},{"*kakumei",AM_RIVAL,-54,24,3,AM_SHOT},NO,NO,NO}},
{"Viajeros prohibidos","Forbidden Travellers",2,2,PF_BURN,0,{
 {"*multiverso",AM_RIVAL,82,21,1,AM_WITH},{"*black",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"Contagio del Multiverso","Multiverse Contagion",2,2,PF_LIFE,0,{
 {"*multiverso",AM_BY,-4,14,7,AM_SHOT},{"*baby",AM_BY,-4,-14,7,AM_WITH},NO,NO,NO}},
{"El sello de los dioses","The Seal of the Gods",2,2,PF_KI|PF_HEAL,0,{
 {"*deidades",AM_BY,-1,9,0,AM_WITH},{"*majins",AM_BY,-1,-9,0,AM_WITH},NO,NO,NO}},
{"Bendición de una nueva era","Blessing of a New Age",2,2,PF_KI|PF_HEAL,0,{
 {"*deidades",AM_RIVAL,48,24,11,AM_WITH},{"*hope",AM_RIVAL,-48,24,3,AM_SHOT},NO,NO,NO}},
{"Un destino reescrito","A Rewritten Fate",2,2,PF_KI|PF_FORCE,0,{
 {"*deidades",AM_RIVAL,76,21,2,AM_WITH},{"*what",AM_RIVAL,-76,21,0,AM_WITH},NO,NO,NO}},
{"Dioses derrocados","Dethroned Gods",2,2,PF_FORCE|PF_BURN,0,{
 {"*deidades",AM_BY,-4,14,5,AM_SHOT},{"*kakumei",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Divinidad caída","Fallen Divinity",2,2,PF_FORCE|PF_BURN,0,{
 {"*deidades",AM_RIVAL,61,25,0,AM_OPEN},{"*black",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Dios infectado","Infected God",2,2,PF_FORCE|PF_LIFE,0,{
 {"*deidades",AM_RIVAL,122,23,0,AM_OPEN},{"*baby",AM_RIVAL,-57,23,6,AM_WITH+10},NO,NO,NO}},
{"Familia Majin","Majin Family",2,2,PF_HEAL,0,{
 {"*majins",AM_RIVAL,70,21,0,AM_WITH},{"*majins",AM_RIVAL,-70,21,0,AM_WITH},NO,NO,NO}},
{"Fusión de chicle","Bubblegum Fusion",2,2,PF_LIFE,0,{
 {"*majins",AM_BY,-4,14,6,AM_SHOT},{"*fusiones",AM_BY,-4,-14,6,AM_WITH},NO,NO,NO}},
{"Un Majin para el mañana","A Majin for Tomorrow",2,2,PF_HEAL,0,{
 {"*majins",AM_RIVAL,55,25,0,AM_OPEN},{"*hope",AM_BY,2,11,6,AM_SHOT},NO,NO,NO}},
{"Un hechizo distinto","A Different Spell",2,2,PF_HEAL,0,{
 {"*majins",AM_RIVAL,116,23,0,AM_OPEN},{"*what",AM_RIVAL,-51,23,4,AM_WITH+10},NO,NO,NO}},
{"Magia y revolución","Magic and Revolution",2,2,PF_HEAL,0,{
 {"*majins",AM_BY,3,8,0,AM_OPEN},{"*kakumei",AM_BY,-3,-8,6,AM_SHOT},NO,NO,NO}},
{"Dulce veneno","Sweet Poison",2,2,PF_LIFE,0,{
 {"*majins",AM_RIVAL,88,20,13,AM_WITH},{"*black",AM_RIVAL,-88,20,13,AM_SHOT},NO,NO,NO}},
{"Dos parásitos","Two Parasites",2,2,PF_LIFE,0,{
 {"*majins",AM_RIVAL,154,21,0,AM_OPEN},{"*baby",AM_RIVAL,-134,23,0,AM_SHOT},NO,NO,NO}},
{"Fusión de una nueva era","Fusion of a New Age",2,2,PF_FORCE,0,{
 {"*fusiones",AM_RIVAL,55,22,0,AM_OPEN},{"*hope",AM_BY,2,8,3,AM_SHOT},NO,NO,NO}},
{"Fusión de dos destinos","Fusion of Two Fates",2,2,PF_FORCE,0,{
 {"*fusiones",AM_RIVAL,116,24,0,AM_OPEN},{"*what",AM_RIVAL,-51,24,6,AM_WITH+10},NO,NO,NO}},
{"Danza de la revolución","Dance of the Revolution",2,2,PF_FORCE,0,{
 {"*fusiones",AM_BY,3,9,0,AM_OPEN},{"*kakumei",AM_BY,-3,-9,5,AM_SHOT},NO,NO,NO}},
{"Fusión en la sombra","Fusion in the Shadows",2,2,PF_BURN,0,{
 {"*fusiones",AM_RIVAL,88,21,12,AM_WITH},{"*black",AM_RIVAL,-88,21,12,AM_SHOT},NO,NO,NO}},
{"Huésped de dos almas","Host of Two Souls",2,2,PF_LIFE,0,{
 {"*fusiones",AM_RIVAL,154,18,0,AM_OPEN},{"*baby",AM_RIVAL,-134,20,2,AM_SHOT},NO,NO,NO}},
{"Otra oportunidad","Another Chance",2,2,PF_LAST,0,{
 {"*hope",AM_RIVAL,60,25,10,AM_WITH},{"*what",AM_RIVAL,-60,25,3,AM_SHOT},NO,NO,NO}},
{"Esperanza y revolución","Hope and Revolution",2,2,PF_FORCE,0,{
 {"*hope",AM_RIVAL,88,22,1,AM_WITH},{"*kakumei",AM_RIVAL,-88,22,0,AM_WITH},NO,NO,NO}},
{"Esperanza contra Rosé","Hope Against Rosé",2,2,PF_LAST,0,{
 {"*hope",AM_BY,-4,15,7,AM_SHOT},{"*black",AM_BY,-4,-15,7,AM_WITH},NO,NO,NO}},
{"Esperanza infectada","Infected Hope",2,2,PF_LIFE,0,{
 {"*hope",AM_RIVAL,43,22,0,AM_OPEN},{"*baby",AM_BY,2,8,0,AM_SHOT},NO,NO,NO}},
{"Historias paralelas","Parallel Stories",2,2,PF_FORCE,0,{
 {"*what",AM_RIVAL,104,24,0,AM_OPEN},{"*kakumei",AM_RIVAL,-39,24,5,AM_WITH+10},NO,NO,NO}},
{"Futuros oscuros","Dark Futures",2,2,PF_BURN,0,{
 {"*what",AM_BY,3,9,0,AM_OPEN},{"*black",AM_BY,-3,-9,7,AM_SHOT},NO,NO,NO}},
{"Un huésped inesperado","An Unexpected Host",2,2,PF_LIFE,0,{
 {"*what",AM_RIVAL,106,21,11,AM_WITH},{"*baby",AM_RIVAL,-106,21,11,AM_SHOT},NO,NO,NO}},
{"Revolución oscura","Dark Revolution",2,2,PF_BURN,0,{
 {"*kakumei",AM_RIVAL,122,23,0,AM_OPEN},{"*black",AM_RIVAL,-57,23,5,AM_WITH+10},NO,NO,NO}},
{"Revolución Tsufuru","Tuffle Revolution",2,2,PF_LIFE,0,{
 {"*kakumei",AM_BY,3,8,0,AM_OPEN},{"*baby",AM_BY,-3,-8,7,AM_SHOT},NO,NO,NO}},
{"Doble Rosé","Double Rosé",2,2,PF_BURN,0,{
 {"*black",AM_BY,-4,14,5,AM_SHOT},{"*black",AM_BY,-4,-14,5,AM_WITH},NO,NO,NO}},
{"Cuerpos robados","Stolen Bodies",2,2,PF_LIFE,0,{
 {"*black",AM_RIVAL,55,25,0,AM_OPEN},{"*baby",AM_BY,2,11,3,AM_SHOT},NO,NO,NO}},
{"Colonia Tsufuru","Tuffle Colony",2,2,PF_LIFE,0,{
 {"*baby",AM_BY,-4,12,7,AM_SHOT},{"*baby",AM_BY,-4,-12,7,AM_WITH},NO,NO,NO}},
{"Baile bajo la luna","Dance Under the Moon",2,2,PF_HEAL,0,{
 {"*abuelo gohan",AM_RIVAL,94,21,0,AM_WITH},{"*",AM_RIVAL,-94,21,0,AM_WITH},NO,NO,NO}},
{"Por orden del rey","By Order of the King",2,2,PF_FORCE,0,{
 {"*rey vegeta",AM_RIVAL,148,20,0,AM_OPEN},{"*",AM_RIVAL,-128,22,1,AM_SHOT},NO,NO,NO}},
{"Hell Flash compartido","Shared Hell Flash",2,2,PF_LIFE,0,{
 {"*super 17 -androide",AM_RIVAL,94,21,13,AM_WITH},{"*",AM_RIVAL,-94,21,13,AM_SHOT},NO,NO,NO}},
{"Telequinesis del general","The General's Telekinesis",2,2,PF_DRAIN,0,{
 {"general blue",AM_BY,-4,12,5,AM_SHOT},{"*",AM_BY,-4,-12,5,AM_WITH},NO,NO,NO}},
{"Resplandor Potara","Potara Radiance",2,2,PF_FORCE,0,{
 {"*vegito",AM_RIVAL,67,24,0,AM_OPEN},{"*",AM_BY,2,10,6,AM_SHOT},NO,NO,NO}},
{"Copia al rescate","Copy to the Rescue",2,2,PF_LIFE,0,{
 {"*copy vegeta",AM_BY,3,10,0,AM_OPEN},{"*",AM_BY,-3,-10,5,AM_SHOT},NO,NO,NO}},
{"El poder de los absorbidos","The Power of the Absorbed",2,2,PF_LIFE,0,{
 {"*absorbido",AM_BY,-4,12,6,AM_SHOT},{"*",AM_BY,-4,-12,6,AM_WITH},NO,NO,NO}},
{"El poder de los absorbidos","The Power of the Absorbed",2,2,PF_LIFE,0,{
 {"*absorbed",AM_RIVAL,82,21,2,AM_WITH},{"*",AM_RIVAL,-82,21,0,AM_WITH},NO,NO,NO}},
{"La mano del Kaio-shin","Hand of the Supreme Kai",2,2,PF_KI|PF_HEAL,0,{
 {"*shin",AM_RIVAL,61,24,0,AM_OPEN},{"*",AM_BY,2,10,0,AM_SHOT},NO,NO,NO}},
{"Rugido del gran mono","Roar of the Great Ape",2,2,PF_FORCE,0,{
 {"*ozaru",AM_RIVAL,112,21,12,AM_WITH},{"*",AM_RIVAL,-112,21,12,AM_SHOT},NO,NO,NO}},
{"Rugido del gran mono","Roar of the Great Ape",2,2,PF_FORCE,0,{
 {"*mono",AM_BY,3,7,0,AM_OPEN},{"*",AM_BY,-3,-7,7,AM_SHOT},NO,NO,NO}},
{"Compañeros de batalla","Brothers in Arms",2,2,PF_KI,0,{
 {"*",AM_RIVAL,154,19,0,AM_OPEN},{"*",AM_RIVAL,-134,21,0,AM_SHOT},NO,NO,NO}},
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
/* (Round 201: thousands of moves ask for the same few hundred keys: each key is read once for a name.) */
#define AM_KEYS 4096
static void as_move_mask(const char*name,unsigned char*out){int m,s,n;const unsigned o=as_others(name);
 static const char*key[AM_KEYS];static unsigned short id[AS_MOVES][AM_SLOTS];static unsigned char is[AM_KEYS];static int ready;
 if(!ready){ready=1;for(m=0;m<AS_MOVES;m++)for(s=0;s<AM_SLOTS&&kAsMoves[m].s[s].key;s++){const char*k=kAsMoves[m].s[s].key;unsigned h=2166136261u;int i;
   for(i=0;k[i];i++)h=(h^(unsigned char)k[i])*16777619u;
   for(n=(int)(h%AM_KEYS);key[n];n=(n+1)%AM_KEYS){for(i=0;k[i]&&k[i]==key[n][i];i++){}if(k[i]==key[n][i])break;}
   key[n]=k;id[m][s]=(unsigned short)n;}}
 for(n=0;n<AM_KEYS;n++)is[n]=(unsigned char)(key[n]?as_alt(name,key[n],o):0);
 for(m=0;m<AS_MOVES;m++)for(out[m]=0,s=0;s<AM_SLOTS&&kAsMoves[m].s[s].key;s++)if(is[id[m][s]])out[m]|=(unsigned char)(1<<s);}
static void as_move_try(const unsigned char*const*w,int n,int m,int i,int used,int cnt,signed char*now,signed char*best,int*bestN,int must){int s,k;
 if(cnt+n-i<=*bestN||*bestN==AM_SLOTS)return;
 if(i==n){if((used&must)==must){*bestN=cnt;for(k=0;k<n;k++)best[k]=now[k];}return;}
 for(s=0;s<AM_SLOTS;s++)if((w[i][m]&(1<<s))&&!(used&(1<<s))){now[i]=(signed char)s;as_move_try(w,n,m,i+1,used|1<<s,cnt+1,now,best,bestN,must);}
 if(i){now[i]=-1;as_move_try(w,n,m,i+1,used,cnt,now,best,bestN,must);}}
/* The best move for these (w[0]: the caster, who has to be in it), who takes which slot (-1: he is in none) and how
   many are in. Round 201: the one that takes the most of them; a complete one before one with somebody missing. -1: none. */
static int as_move_pick(const unsigned char*const*w,int n,signed char*slot,int*count){int m,k,top=0,pick=-1;signed char now[AM_WHO],best[AM_WHO];
 *count=0;if(n>AM_WHO)n=AM_WHO;
 for(k=0;k<n;k++)slot[k]=-1;
 for(m=0;m<AS_MOVES;m++){int c=0,rank,size;if(!w[0][m]||n<kAsMoves[m].min)continue;
  for(k=0;k<n;k++)c+=w[k][m]!=0;
  if(c<kAsMoves[m].min||c*100+50<=top)continue;
  size=as_move_size(&kAsMoves[m]);c=0;
  as_move_try(w,n,m,0,0,0,now,best,&c,(1<<kAsMoves[m].must)-1);if(c<kAsMoves[m].min)continue;
  rank=c*100+(c==size&&!(kAsMoves[m].fx&AM_AUTO)?50:0);if(rank<=top)continue;
  top=rank;pick=m;*count=c;for(k=0;k<n;k++)slot[k]=best[k];}
 return pick;}
#endif
