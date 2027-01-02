#include "ultimate_text.inc"
static void mission100_publish(void){
    int i,index; Mission100View view={0};
    view.page=gMisSel->page;view.pages=gMisSel->pageCount;view.row=gMisSel->cursor[0];
    view.detail=gMisSel->level;
    if(Voice_GetStat(0)!=UB_VOICE_IDLE_O)view.speech=1+gMisSel->voiceLine;
    if((unsigned)view.page>=20||(unsigned)view.row>=5){Port_Mission100Publish(NULL);return;}
    for(i=0;i<5;i++){
        index=view.page*5+i;
        mission100_line(view.names[i],sizeof(view.names[i]),gMisSel->text,0xd8+index);
        view.cleared[i]=UO_SAVE->mission[index].unk0;
        view.rank[i]=UO_SAVE->mission[index].rank;
    }
    index=view.page*5+view.row;
    const MisSelDef *mission=&gMisSel->missions[index];
    const UoMissionRec *record=&UO_SAVE->mission[index];
    mission100_line(view.team,sizeof(view.team),gMisSel->text,0x148+mission->kind);
    if(mission->dpRule)mission100_line(view.rule,sizeof(view.rule),gMisSel->text,0x156+mission->dpRule);
    for(i=0;i<5&&(unsigned)mission->opp[i]<2048;i++){
        int cid=gMisSel->opps[mission->opp[i]].chara;
        if(cid==MISSEL_NONE)break;
        view.costumes[view.count]=gMisSel->opps[mission->opp[i]].costume;
        view.opponents[view.count++]=cid;
    }
    view.score=record->score*100;
    view.time[0]=record->time0;view.time[1]=record->time1;view.time[2]=record->time2;
    Port_Mission100Publish(&view);
}
