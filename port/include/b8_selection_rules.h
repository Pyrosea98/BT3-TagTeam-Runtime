/* Native split-roster selection policy. */
#ifndef B8_SELECTION_CANDIDATE_H
#define B8_SELECTION_CANDIDATE_H
#include <stddef.h>

static int B8CostumeCountRule(int chara,int isAlias,int *costume) {
    int n=-1;
    switch(chara) {
    case 14:case 15:case 16:n=5;break; /* Round 88: Gohan (Joven) Traje 5 = Traje 4 up to SSJ */
    case 41:case 42:case 43:n=6;break; /* Round 88: Trunks (29M) Traje 6 = Traje 1 up to the Dai Ni Dankai */
    case 105:case 106:n=6;break; /* Round 90: Cell Traje 5 (1a forma only) and Traje 6 (up to the 2a forma) */
    case 1:case 13:case 73:n=5;break;
    case 17:case 18:case 19:n=7;break; /* costume 4: Gohan (AF); round 119: 5 / 6 = Gohan (AF) with the other SSJ4 */
    case 306:n=2;break; /* costume 1: Vegeta Daima SSJ4 route */
    case 620:case 621:case 622:case 623:n=2;break; /* Vegeta Majin: costume 0 up to SSJ2, costume 1 up to SSJ3 */
    case 29:case 91:n=6;break;
    case 60:n=7;break; /* round 137: Trajes 5..7 = 400B, 1.000B, 5.000B */
    case 277:n=6;break; /* round 27: Raichi 100MM, 10MM, 2B, 20B, 200B, 500B */ /* round 27: Bills Traje 3 (70B) and Traje 4 (200B) */
    case 75:case 190:case 31:case 32:case 33:n=3;break;
    case 195:case 197:n=3;break; /* 27av: Pumbukin / Tottepo like Fasha / Toma: base, base+Ozaru, trained base+SSJ */
    case 71:case 80:case 159:case 160:case 163:case 281:n=4;break;
    case 20:n=3;break; /* Movie-only black-haired C3, with its own Kaioken branch. */
    case 25:case 27:case 28:n=3;break; /* round 49c: the What If Traje 4 left: Krilin / Tenshinhan / Chaoz (What If) are their own fighters (821..824) */
    case 26:n=2;break;                 /* round 49c: Yamcha Traje 3 (What If) likewise */
    case 39:case 40:case 312:case 313:case 314:case 315:case 199:case 329:n=5;break;
    case 74:case 193:n=3;break;
    case 118:case 173:n=6;break; /* Garlic Jr.: c3 = Gomah (hidden), c4/c5 = Saga Garlick Jr (Inmortal / mortal) */
    case 186:n=2;break;
    case 110:n=3;break; /* physical3 is now Gokoro; retain0,1,2 */
    case 180:n=3;break;
    case 196:n=1;break;
    case 202:if(costume&&*costume==3)*costume=2;n=3;break;
    case 122:n=2;break;
    case 59:case 54:n=2;break;
    case 52:case 166:case 149:case 53:case 249:case 172:n=1;break;
    default:if(chara==210||chara==51||isAlias)n=1;break;
    }
    /* 110 intentionally falls through to stock: retain its current costumes. */
    if(n>0&&costume&&(*costume<0||*costume>=n))*costume=0;
    return n;
}
typedef struct {int chara;const char *text;} B8PowerTextCandidate;
static const B8PowerTextCandidate b8PowerTextCandidate[]={
 /* Legacy slots: use the authored fighter's power, including the two archived Majin outfits. */
 {37,"10.000M"},{65,"400.000M"},{78,"12.000"},{83,"28.000"},{119,"371"},{158,"180"},
 {60,"5T"},{63,"15M"},{186,"15M-15M"},{255,"1.500M"},{329,"10.000M"}, /* Original Baby and Bardock God powers. */
 {79,"1.200-1.200-1M-1.200"},{285,"1M"},{326,"8K"},{327,"8K"},{328,"35K"},{323,"800"},{324,"800"},{164,"MAX"},{194,"100B"},{201,"50B"},
 {218,"48B"},{219,"120B"},{220,"1.000B"},{221,"2.000B"},{222,"8.000B"},{223,"80.000B"},
 {224,"58B"},{225,"2.900B"},{226,"5.800B"},{229,"23.200B"},{230,"232.000B"},
 {234,"116B"},{235,"5.800B"},{238,"11.600B"},{239,"46.400B"},{241,"464.000B"},{294,"30B"},
 {261,"5.4B"},{275,"5.4B"},{276,"5.4B"},{213,"3.5B"},{245,"7B"},{247,"40MM"},
 {51,"100.000M"},{52,"5B"},{166,"10B"},{149,"40B"},
 {59,"80.000B-80.000B"},{53,"2.25B"},{249,"4.5B"},{172,"18B"},
 {54,"40.000B-40.000B"},{29,"18K-18K-24K-30K-18K"},{244,"320M"},
 {155,"320-260-310-364"}, /* King Piccolo: c0 rejuvenated 320, c1 old 260 (official), c2 Kami 280, c3 hidden */
 {67,"132-30.000-132-180"}, /* Roshi MAX form: disc "Max Power" parsed as PU_MAX; mirrors 191 (c1 Super ISO 30.000, c3 = 191 c3) */
 {335,"40"}                 /* Babidi: no power anywhere */
};
/* The modern selector uses the same promoted roster identities as the native
   form-text patch.  Keep this lookup tiny and data-only so the preview can
   show the actual power label without parsing the rendered text section. */
static const char *B8PowerText(int chara){
    unsigned i;
    for(i=0;i<sizeof(b8PowerTextCandidate)/sizeof(b8PowerTextCandidate[0]);i++)
        if(b8PowerTextCandidate[i].chara==chara)return b8PowerTextCandidate[i].text;
    return NULL;
}

/* Stage missing base/Oozaru/SSJ4 ids atomically; never drop an existing form.
   Integrate after the existing split-form list override so244 cannot be lost. */
static int B8ExploradorFormsRule(int chara,int *forms,int *count,int capacity) {
    static const int wanted[]={29,30,244};
    int missing[3],need=0,i,j,found;
    if(chara!=29||!forms||!count||*count<0||*count>capacity||capacity<0)return 0;
    for(i=0;i<3;i++){
        found=0;for(j=0;j<*count;j++)if(forms[j]==wanted[i])found=1;
        if(!found)missing[need++]=wanted[i];
    }
    if(need>capacity-*count)return 0;
    for(i=0;i<need;i++)forms[(*count)++]=missing[i];
    return 1;
}
#endif
