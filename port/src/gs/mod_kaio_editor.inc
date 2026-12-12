static std::atomic<int> rbQuantity{1},rbLimit{0},rbPrice{0};
extern "C" void Port_RosterUpgradeQuote(int n,int limit,int price){rbQuantity.store(n);rbLimit.store(limit);rbPrice.store(price);}
static std::atomic<bool> rbPickingPotara{false};
extern "C" void Port_RosterEditFocus(int picking){rbPickingPotara.store(picking!=0);}
static void rb_kaio_editor(const MsView &v){
    const bool es=Port_Setting("mod_language",1)==1;
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const bool picking=rbPickingPotara.load(), modal=v.phase==6;
    ImDrawList *d=ImGui::GetForegroundDrawList();
    ImVec2 size=ImGui::GetIO().DisplaySize;
    float k=size.y/720.f,W=size.x/k,left=32.f,width=ImMin(W*.64f,850.f);
    const float t=motion?(float)ImGui::GetTime():0.f;
    auto pt=[&](float x,float y){return ImVec2(x*k,y*k);};
    auto box=[&](float x,float y,float w,float h,ImU32 c){d->AddRectFilled(pt(x,y),pt(x+w,y+h),c,6*k);};
    ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    const ImU32 gold=IM_COL32(255,217,125,255),white=IM_COL32(251,247,239,255),muted=IM_COL32(205,211,230,255),panel=IM_COL32(20,19,43,235);
    auto label=[&](const char* s,float x,float y,float fs,float limit,ImU32 color){
        float len=font->CalcTextSizeA(fs*k,FLT_MAX,0,s).x;
        if(len>limit*k)fs*=limit*k/len;
        d->AddText(font,fs*k,pt(x+1,y+1),IM_COL32(9,7,24,240),s);
        d->AddText(font,fs*k,pt(x,y),color,s);
    };
    auto click=[&](float x,float y,float w,float h,int cmd){
        if(ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(pt(x,y),pt(x+w,y+h)))sRbCommand.store(cmd);
    };
    rb_kaio_scene(d,size);
    float actorW=ImMin(W-width-left-12,410.f),actorX=width+left+(W-width-left-actorW)*.5f;
    const int cid=v.pick[0].chara,set=sRbInfo[2].load(),slot=sRbInfo[3].load(),cap=sRbInfo[12].load(),focus=sRbInfo[14].load(),status=sRbInfo[13].load();
    float aspect=1.f;
    auto *portrait=rb_portrait(cid,v.pick[0].costume,&aspect);
    if(!portrait){portrait=ms_art(Port_Beta8CostumeIdentity(cid,v.pick[0].costume));aspect=1.f;}
    if(portrait){
        const float crop=.58f; float h=ImMin(112.f,(actorW-32.f)*crop/aspect),w=h*aspect/crop;
        float x=actorX+(actorW-w)*.5f;
        box(actorX+8,116,actorW-16,118,panel);
        d->AddImage(ImTextureRef((ImTextureID)(intptr_t)portrait),pt(x,119),pt(x+w,119+h),ImVec2(0,0),ImVec2(1,crop));
    }
    char name[192],line[512];
    SDL_strlcpy(name,Port_CharaName(cid),sizeof(name));name[strcspn(name,"[,")]=0;
    box(left,18,width,85,panel);
    label(es?"EVOLUCIÓN Z":"Z EVOLUTION",left+18,27,17,width*.39f,gold);
    label(name,left+18,47,36,width*.64f,white);
    snprintf(line,sizeof(line),"%d Zeni",sRbInfo[15].load());label(line,left+width*.72f,49,21,width*.26f,gold);
    for(int j=0;j<3;j++){
        float w=(width-12)/3,x=left+j*(w+6);
        box(x,114,w,40,j==set?IM_COL32(148,91,31,245):panel);
        snprintf(line,sizeof(line),es?"Conjunto %d":"Set %d",j+1);label(line,x+14,121,21,w-24,j==set?gold:white);
        if(!modal)click(x,114,w,40,5000+j);
    }
    int used=0,ids[7];
    for(int i=0;i<7;i++){ids[i]=sRbInfo[4+i].load();if(ids[i]>0&&ids[i]<=350)used+=sRbItems[ids[i]-1].cost;}
    int owned[350],total=0,selected=0;
    for(int i=0;i<350;i++)if(sRbItems[i].owned&&!(sRbItems[i].flags&5)&&(sRbItems[i].flags&64)){
        if(i==focus)selected=total;
        owned[total++]=i;
    }
    int first=picking?ImClamp(selected-3,0,ImMax(0,total-7)):0;
    int count=picking?ImMin(total,7):7;
    const float listHeight=67+41*ImMax(1,count);
    box(left,164,width,listHeight,panel);
    snprintf(line,sizeof(line),picking?(es?"Elegir Potara para la ranura %d":"Choose Potara for slot %d"):(es?"Potaras equipadas":"Equipped Potaras"),slot+1);
    label(line,left+16,176,24,width*.67f,white);
    snprintf(line,sizeof(line),es?"Capacidad %d / %d":"Capacity %d / %d",used,cap);
    const bool offerUpgrade=!picking&&!modal&&cap<7;
    label(line,left+width*.72f,180,18,width*.26f-(offerUpgrade?30.f:0.f),gold);
    if(offerUpgrade){
        mod_pad_glyph(d,MP_R3,pt(left+width-35,181),k);
        click(left+width*.72f,167,width*.28f,46,4);
    }
    if(picking&&!count)label(es?"Consigue Potaras en la Tienda Z.":"Buy Potaras at the Z Shop.",left+18,250,23,width-38,muted);
    for(int i=0;i<count;i++){
        int id=picking?owned[first+i]:ids[i]-1;
        bool active=picking?first+i==selected:i==slot;
        float y=216+i*41;
        box(left+9,y,width-18,36,active?IM_COL32(135,93,53,243):IM_COL32(52,48,73,180));
        if(active)box(left+9,y,3,36,gold);
        if(picking)snprintf(line,sizeof(line),"%s",sRbItems[id].name);
        else snprintf(line,sizeof(line),"%d     %s",i+1,id>=0&&id<350?sRbItems[id].name:es?"Ranura libre":"Empty slot");
        label(line,left+22,y+6,20,width*.73f,active?gold:white);
        if(id>=0&&id<350){snprintf(line,sizeof(line),es?"Coste %d":"Cost %d",sRbItems[id].cost);label(line,left+width*.81f,y+7,17,width*.16f,muted);}
        if(!modal)click(left+9,y,width-18,36,picking?1000+id:6000+i);
    }
    const float detailY=164+listHeight+8;
    box(left,detailY,width,104,panel);
    int id=picking?(total?focus:-1):ids[slot]-1;
    const char *heading=id>=0&&id<350?sRbItems[id].name:es?"Ranura libre":"Empty slot";
    label(heading,left+16,detailY+9,21,width-32,gold);
    const char *body=id>=0&&id<350?sRbItemDetail[id]:es?"Elige una Potara de tu inventario.":"Choose a Potara from your inventory.";
    char clean[512];int len=0;
    while(*body && len<(int)sizeof(clean)-1){
        unsigned cp=0;int chars=ImTextCharFromUtf8(&cp,body,nullptr);if(chars<=0)break;
        if(cp=='<'||cp=='>'){body+=chars;continue;}
        if(cp>127 && (cp>IM_UNICODE_CODEPOINT_MAX||!font->IsGlyphInFont((ImWchar)cp)))clean[len++]=' ';
        else{if(len+chars>=(int)sizeof(clean))break;memcpy(clean+len,body,chars);len+=chars;}
        body+=chars;
    }
    clean[len]=0;
    float fs=19*k;while(fs>12*k&&font->CalcTextSizeA(fs,FLT_MAX,(width-32)*k,clean).y>62*k)fs-=k;
    d->AddText(font,fs,pt(left+16,detailY+37),white,clean,nullptr,(width-32)*k);
    const char *messages[][2]={{"",""},{"Set saved","Conjunto guardado"},{"Incompatible Potara","Potara incompatible"},{"Save failed","No se pudo guardar"},{"Capacity upgraded","Capacidad ampliada"},{"Not enough capacity","Capacidad insuficiente"},{"Already equipped in another slot","Ya equipada en otra ranura"}};
    if(status>0&&status<7){box(actorX+6,588,actorW-12,41,panel);label(messages[status][es],actorX+14,597,18,actorW-28,gold);}
    box(0,646,W,74,panel);
    if(!modal&&!picking){
        box(actorX+8,26,actorW-16,40,panel);label(es?"Ampliar capacidad":"Upgrade capacity",actorX+20,34,19,actorW-40,gold);click(actorX+8,26,actorW-16,40,4);
        if(ids[slot]){box(actorX+8,72,actorW-16,40,panel);label(es?"Quitar Potara":"Remove Potara",actorX+20,80,19,actorW-40,white);click(actorX+8,72,actorW-16,40,2);}
    }
    if(modal){
        d->AddRectFilled(pt(0,0),size,IM_COL32(6,6,17,195));
        float w=ImMin(W-60,530.f),x=(W-w)*.5f;
        box(x,195,w,320,IM_COL32(35,29,54,255));
        label(es?"Ampliar capacidad":"Upgrade capacity",x+24,214,30,w-48,gold);
        int n=rbQuantity.load(),maximum=rbLimit.load(),pay=rbPrice.load(),money=sRbInfo[15].load();
        bool can=pay>0 && n<=maximum && money>=pay;
        snprintf(line,sizeof(line),es?"Capacidad actual %d   /   Nueva %d":"Current capacity %d   /   New %d",cap,cap+(maximum?n:0));
        label(line,x+24,266,21,w-48,white);
        snprintf(line,sizeof(line),es?"Ranuras a añadir     %d":"Slots to add     %d",maximum?n:0);
        label(line,x+24,306,24,w-160,gold);
        mod_pad_glyph(d,MP_LEFT,pt(x+w-115,325),k*1.5f);
        mod_pad_glyph(d,MP_RIGHT,pt(x+w-55,325),k*1.5f);
        click(x+w-140,296,50,52,7);click(x+w-80,296,50,52,8);
        snprintf(line,sizeof(line),es?"Coste total  %d Zeni     ·     Saldo  %d":"Total  %d Zeni     ·     Balance  %d",pay,money);
        label(line,x+24,366,21,w-48,white);
        if(status==3)snprintf(line,sizeof(line),"%s",messages[status][es]);else if(can)snprintf(line,sizeof(line),es?"Saldo tras la compra  %d Zeni":"Balance after purchase  %d Zeni",money-pay);
        else snprintf(line,sizeof(line),"%s",!maximum?(es?"Capacidad máxima":"Maximum capacity"):(es?"Saldo insuficiente":"Insufficient funds"));
        label(line,x+24,401,18,w-48,muted);
        ModPadHint hints[]={{MP_TRIANGLE,es?"Volver":"Back"},{MP_SQUARE,es?"Máximo":"Max"},{MP_CROSS,es?"Comprar y guardar":"Buy and save"}};
        mod_pad_hints(d,pt(x+24,458),(w-42)*k,k,hints,can?3:maximum?2:1,18);
        click(x+22,449,91,46,6);if(maximum)click(x+115,449,98,46,9);if(can)click(x+219,449,w-240,46,5);
        return;
    }
    ModPadHint hints[7];int n=0;
    hints[n++]={MP_UD,picking?(es?"Potara":"Potara"):(es?"Ranura":"Slot")};
    if(!picking||total)hints[n++]={MP_CROSS,picking?(es?"Equipar y guardar":"Equip and save"):(es?"Elegir Potara":"Choose Potara")};
    if(!picking&&ids[slot])hints[n++]={MP_SQUARE,es?"Quitar y guardar":"Remove and save"};
    hints[n++]={MP_TRIANGLE,es?"Volver":"Back"};
    hints[n++]={MP_L1R1,es?"Conjunto":"Set"};
    if(!picking)hints[n++]={MP_R3,es?"Ampliar":"Upgrade"};
    mod_pad_hints(d,pt(left,660),(W-left*2)*k,k*1.1f,hints,n,16);
}

