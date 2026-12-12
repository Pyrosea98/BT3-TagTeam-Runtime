extern int Port_WorldFinalRank(int);
extern long long Port_WorldFinalPower(int,long long);
extern long long world_final_factor(int rank,long long power,int mode);
/* The game object and the native port exchange integer fixed-point values. */
/* Split the positive fixed-point factor into exact 24-bit integers before
    converting to the game's software float. No new runtime conversion stub. */
static float world_final_inverse(long long factor){
    int hi=(int)(factor>>48),mid=(int)((factor>>24)&0xffffff),lo=(int)(factor&0xffffff);
    float value=(float)hi*281474976710656.f+(float)mid*16777216.f+(float)lo;
    return factor>0?1024.f/value:1.f;
}
static int world_final_damage(int damage,long long factor){
    const long long limit=2147483647LL*1024;
    if(damage<=0)return damage;
    if(factor>limit/damage)return 2147483647;
    return MD_Clamp((long long)damage*factor/1024);
}
static void world_final_strength(StCombatData *s,long long factor){
    int i;
    for(i=0;i<163;i++){
        unsigned short guard;
        int raised;
        memcpy(&guard,s->atk[i].rest,2);
        raised=world_final_damage(guard,factor);
        guard=(unsigned short)(raised>65535?65535:raised);
        memcpy(s->atk[i].rest,&guard,2);
        st_combat_write(s->atk+i,world_final_damage(st_combat_raw(s->atk+i),factor));
    }
    for(i=0;i<13;i++){
        s->ki[i].damage=world_final_damage(s->ki[i].damage,factor);
        s->ki[i].guardDamage=world_final_damage(s->ki[i].guardDamage,factor);
    }
    for(i=0;i<3;i++){
        s->super.damage[i]=world_final_damage(s->super.damage[i],factor);
        s->super.guardDamage[i]=world_final_damage(s->super.guardDamage[i],factor);
    }
    for(i=0;i<2;i++){
        s->skill.damage[i]=world_final_damage(s->skill.damage[i],factor);
        s->skill.guardDamage[i]=world_final_damage(s->skill.guardDamage[i],factor);
    }
    s->param.damageTaken *= world_final_inverse(factor);
}
