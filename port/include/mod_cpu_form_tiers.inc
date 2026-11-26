/* Prior Beta8 form-tier metadata; unknown IDs remain neutral. Actual native slot/admission is always rechecked. */
#ifdef PORT
extern int Port_Setting(const char *name, int defval);
extern int Port_ModelFileOk(int id);
#endif
static void ct_tier(int chara,int *family,int *tier){
    *family=0;*tier=-1;
#ifdef PORT
    {
        extern int Port_IsBeta25(void),Port_Beta25Tier(int,int*,int*);
        if(Port_IsBeta25()){Port_Beta25Tier(chara,family,tier);return;} /* the 2.5's own grid; below: Beta 8 */
    }
    if(Port_Setting("cpu_dbs_form_tiers", 1)){
        if(chara == 39){ *family=21; *tier=0; return; }
        if(chara == 40){ *family=21; *tier=1; return; }
        if(chara == 41){ *family=21; *tier=0; return; }
        if(chara == 42){ *family=21; *tier=2; return; }
        if(chara == 43){ *family=21; *tier=3; return; }
        if(chara == 233 && Port_ModelFileOk(233*10+1424)){ *family=11; *tier=5; return; }
        if((chara == 158 || chara == 213) && Port_ModelFileOk(158*10+1424)){
            *family=61; *tier=(chara==213)?1:0; return;
        }
        if((chara == 208 || chara == 209) && Port_ModelFileOk(208*10+1424)){
            *family=62; *tier=(chara==209)?1:0; return;
        }
        if((chara == 245 || chara == 251) && Port_ModelFileOk(245*10+1424)){
            *family=63; *tier=(chara==251)?1:0; return;
        }
    }
#endif
    switch(chara){
case 0:*family=8;*tier=0;break;
case 1:*family=9;*tier=0;break;
case 2:*family=9;*tier=1;break;
case 3:*family=4;*tier=0;break;
case 4:*family=4;*tier=1;break;
case 5:*family=4;*tier=2;break;
case 6:*family=4;*tier=3;break;
case 7:*family=11;*tier=0;break;
case 8:*family=11;*tier=1;break;
case 9:*family=11;*tier=2;break;
case 10:*family=11;*tier=3;break;
case 11:*family=12;*tier=0;break;
case 14:*family=13;*tier=0;break;
case 15:*family=13;*tier=1;break;
case 16:*family=13;*tier=2;break;
case 17:*family=14;*tier=0;break;
case 18:*family=14;*tier=1;break;
case 19:*family=14;*tier=2;break;
case 20:*family=5;*tier=3;break;
case 21:*family=14;*tier=3;break;
case 29:*family=16;*tier=0;break;
case 30:*family=16;*tier=1;break;
case 31:*family=17;*tier=0;break;
case 32:*family=17;*tier=1;break;
case 33:*family=17;*tier=2;break;
case 34:*family=5;*tier=0;break;
case 35:*family=5;*tier=1;break;
case 36:*family=5;*tier=2;break;
case 38:*family=19;*tier=3;break;
case 39:*family=20;*tier=0;break;
case 40:*family=20;*tier=1;break;
case 41:*family=21;*tier=0;break;
case 42:*family=21;*tier=1;break;
case 43:*family=21;*tier=2;break;
case 44:*family=6;*tier=0;break;
case 45:*family=6;*tier=1;break;
case 46:*family=7;*tier=0;break;
case 47:*family=7;*tier=1;break;
case 48:*family=2;*tier=0;break;
case 49:*family=2;*tier=1;break;
case 50:*family=2;*tier=3;break;
case 51:*family=3;*tier=0;break;
case 52:*family=3;*tier=1;break;
case 53:*family=1;*tier=1;break;
case 54:*family=1;*tier=5;break;
case 57:*family=10;*tier=4;break;
case 58:*family=27;*tier=0;break;
case 59:*family=3;*tier=5;break;
case 62:*family=28;*tier=0;break;
case 64:*family=29;*tier=0;break;
case 66:*family=30;*tier=0;break;
case 71:*family=31;*tier=0;break;
case 72:*family=32;*tier=0;break;
case 73:*family=33;*tier=0;break;
case 74:*family=34;*tier=0;break;
case 75:*family=35;*tier=0;break;
case 77:*family=36;*tier=0;break;
case 78:*family=37;*tier=1;break;
case 80:*family=38;*tier=0;break;
case 81:*family=39;*tier=0;break;
case 82:*family=40;*tier=0;break;
case 91:*family=41;*tier=0;break;
case 92:*family=41;*tier=1;break;
case 93:*family=41;*tier=2;break;
case 94:*family=41;*tier=3;break;
case 95:*family=41;*tier=4;break;
case 98:*family=37;*tier=0;break;
case 99:*family=37;*tier=0;break;
case 105:*family=42;*tier=0;break;
case 106:*family=42;*tier=1;break;
case 107:*family=42;*tier=2;break;
case 108:*family=42;*tier=3;break;
case 110:*family=1;*tier=0;break;
case 112:*family=43;*tier=0;break;
case 113:*family=43;*tier=1;break;
case 114:*family=43;*tier=2;break;
case 115:*family=43;*tier=3;break;
case 116:*family=43;*tier=4;break;
case 118:*family=44;*tier=0;break;
case 121:*family=45;*tier=0;break;
case 122:*family=19;*tier=0;break;
case 123:*family=46;*tier=0;break;
case 124:*family=46;*tier=1;break;
case 126:*family=47;*tier=0;break;
case 127:*family=47;*tier=1;break;
case 129:*family=48;*tier=0;break;
case 130:*family=48;*tier=1;break;
case 131:*family=49;*tier=0;break;
case 132:*family=49;*tier=1;break;
case 133:*family=49;*tier=2;break;
case 135:*family=50;*tier=0;break;
case 136:*family=50;*tier=1;break;
case 137:*family=51;*tier=0;break;
case 138:*family=51;*tier=1;break;
case 139:*family=28;*tier=1;break;
case 140:*family=52;*tier=0;break;
case 141:*family=52;*tier=1;break;
case 142:*family=52;*tier=2;break;
case 143:*family=52;*tier=3;break;
case 144:*family=53;*tier=0;break;
case 146:*family=54;*tier=0;break;
case 147:*family=54;*tier=1;break;
case 149:*family=3;*tier=3;break;
case 152:*family=55;*tier=0;break;
case 159:*family=56;*tier=0;break;
case 160:*family=56;*tier=1;break;
case 165:*family=15;*tier=1;break;
case 166:*family=3;*tier=2;break;
case 168:*family=55;*tier=1;break;
case 169:*family=11;*tier=4;break;
case 171:*family=27;*tier=1;break;
case 172:*family=1;*tier=3;break;
case 173:*family=44;*tier=1;break;
case 174:*family=35;*tier=1;break;
case 175:*family=38;*tier=1;break;
case 176:*family=33;*tier=1;break;
case 180:*family=12;*tier=1;break;
case 188:*family=36;*tier=1;break;
case 191:*family=30;*tier=1;break;
case 193:*family=34;*tier=1;break;
case 196:*family=45;*tier=1;break;
case 200:*family=10;*tier=4;break;
case 201:*family=53;*tier=1;break;
case 202:*family=18;*tier=4;break;
case 211:*family=40;*tier=1;break;
case 217:*family=49;*tier=4;break;
case 227:*family=29;*tier=1;break;
case 228:*family=31;*tier=1;break;
case 231:*family=8;*tier=1;break;
case 232:*family=9;*tier=1;break;
case 236:*family=19;*tier=2;break;
case 237:*family=18;*tier=3;break;
case 240:*family=19;*tier=1;break;
case 243:*family=39;*tier=1;break;
case 246:*family=32;*tier=1;break;
case 248:*family=49;*tier=3;break;
case 249:*family=1;*tier=2;break;
case 250:*family=14;*tier=4;break;
case 214:*family=57;*tier=0;break;
case 216:*family=57;*tier=1;break;
case 218:*family=57;*tier=2;break;
case 219:*family=57;*tier=3;break;
case 215:*family=58;*tier=0;break;
case 220:*family=58;*tier=1;break;
case 221:*family=58;*tier=2;break;
case 222:*family=58;*tier=3;break;
case 223:*family=58;*tier=5;break;
case 224:*family=59;*tier=0;break;
case 225:*family=59;*tier=1;break;
case 226:*family=59;*tier=2;break;
case 229:*family=59;*tier=3;break;
case 230:*family=59;*tier=5;break;
case 234:*family=60;*tier=0;break;
case 235:*family=60;*tier=1;break;
case 238:*family=60;*tier=2;break;
case 239:*family=60;*tier=3;break;
case 241:*family=60;*tier=5;break;
case 244:*family=16;*tier=5;break;
case 213:*family=213;*tier=0;break;
case 245:*family=213;*tier=1;break;
case 291:*family=291;*tier=0;break;case 292:*family=291;*tier=1;break;case 293:*family=291;*tier=2;break;case 294:*family=291;*tier=3;break;
case 295:*family=41;*tier=5;break;
case 97:*family=97;*tier=0;break;
case 296:*family=97;*tier=1;break;case 297:*family=97;*tier=2;break;case 298:*family=97;*tier=3;break;case 299:*family=97;*tier=4;break;
default:break;}}
