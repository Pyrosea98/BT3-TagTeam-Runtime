#ifndef MOD_COSTUME_OWNERSHIP_H
#define MOD_COSTUME_OWNERSHIP_H
static int B8CostumeSelectable(int c,int slot){unsigned mask=0;if(slot<0||slot>7)return 0;switch(c){
case 228:mask=4u;break;
case 180:mask=8u;break;
case 188:mask=4u;break;
case 173:mask=8u;break; /* c2 = Garlic Jr. c2's Super form (model premapped to c0); c3 = Scarface 324 */
case 3:case 4:case 5:case 6:mask=8u;break;
case 17:mask=0u;break;
case 18:mask=0u;break;
case 34:case 35:case 36:case 237:mask=6u;break; /* slot 1 = Vegeta Majin 620..623, slot 2 = Vegeta Daima 170 */
case 12:mask=0u;break;
case 31:mask=12u;break;
case 32:mask=4u;break;
case 39:case 40:case 312:case 313:mask=8u;break;
case 74:case 193:mask=254u;break;
case 314:case 315:mask=0u;break;
case 41:mask=8u;break;
case 42:mask=8u;break;
case 43:mask=8u;break;
case 44:mask=0u;break;
case 45:mask=0u;break;
case 46:mask=0u;break;
case 47:mask=0u;break;
case 51:mask=6u;break;
case 52:mask=6u;break;
case 54:mask=4u;break;
case 55:mask=2u;break;
case 59:mask=6u;break;
case 61:mask=12u;break;
case 62:mask=4u;break;
case 101:mask=4u;break;
case 63:mask=2u;break;
case 66:mask=8u;break;
case 68:mask=4u;break;
case 71:mask=12u;break;
case 76:mask=6u;break;
case 77:mask=0u;break;
case 79:mask=4u;break;
case 80:mask=0u;break;
case 81:mask=8u;break;
case 82:mask=4u;break;
case 84:mask=4u;break;
case 85:mask=4u;break;
case 87:mask=8u;break;
case 88:mask=4u;break;
case 90:mask=12u;break;
case 96:mask=6u;break;
case 126:case 127:mask=4u;break;
case 128:mask=0u;break;
case 98:mask=4u;break;
case 99:mask=4u;break;
case 100:mask=4u;break;
case 103:mask=12u;break;
case 109:mask=14u;break;
case 110:mask=8u;break;
case 111:mask=14u;break;
case 113:mask=8u;break; /* c2 = Majin Buu c2 (100MM) form, model premapped to c0 */
case 114:mask=8u;break;
case 115:mask=8u;break;
case 116:mask=8u;break;
case 118:mask=8u;break;
case 121:mask=0u;break;
case 122:mask=4u;break;
case 123:mask=4u;break;
case 124:mask=12u;break;
case 129:mask=4u;break;
case 130:mask=12u;break;
case 131:mask=0u;break;
case 134:mask=4u;break;
case 135:mask=12u;break;
case 136:mask=12u;break;
case 139:mask=8u;break;
case 140:mask=10u;break;
case 142:mask=8u;break;
case 143:mask=8u;break;
case 145:mask=4u;break;
case 146:mask=6u;break;
case 149:mask=6u;break;
case 151:mask=2u;break;
case 153:mask=12u;break;
case 154:mask=2u;break;
case 155:mask=12u;break;
case 158:mask=12u;break;
case 165:mask=24u;break;
case 232:mask=8u;break;
case 243:mask=8u;break; /* ISO438 costume4 belongs to Bardock God329. */
case 166:mask=6u;break;
case 210:mask=2u;break;
default:break;}return !(mask&(1u<<slot));}
static int B8CostumeDisplayNumber(int c,int slot){int n=0,k;switch(c){case 3:case 4:case 5:case 6:case 39:case 40:case 34:case 35:case 36:case 237:for(k=0;k<=slot;k++)if(B8CostumeSelectable(c,k))n++;return n>0?n:1;default:return slot+1;}}
static int B8NextOwnedCostume(int c,int current,int delta,int count){int k,next=current;if(count<1||count>8)return 0;for(k=0;k<count;k++){next=(next+(delta<0?-1:1)+count)%count;if(B8CostumeSelectable(c,next))return next;}return current;}
#endif
