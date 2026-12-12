// Screen coordinates use the same 720-line canvas as the laboratory camera.
struct SimLabStyle {
    ImDrawList *d;
    ImFont *font;
    float k;
    ImVec2 pt(float x,float y) const {return ImVec2(x*k,y*k);}
    void fade(float x,float y,float w,float h,ImU32 a,ImU32 b) const {
        d->AddRectFilledMultiColor(pt(x,y),pt(x+w,y+h),a,b,b,a);
    }
    void frame(float x,float y,float w,float h) const {
        const ImU32 amber=IM_COL32(255,198,96,255);
        fade(x+3,y+6,w,h,IM_COL32(7,10,16,115),IM_COL32(7,10,16,65));
        fade(x,y,w,h,IM_COL32(16,25,37,250),IM_COL32(21,37,46,239));
        fade(x,y,w,3,amber,IM_COL32(113,177,172,170));
        d->AddRect(pt(x,y),pt(x+w,y+h),IM_COL32(179,202,203,108));
        d->AddQuadFilled(pt(x+w-44,y),pt(x+w,y),pt(x+w,y+8),pt(x+w-50,y+8),amber);
    }
    void option(float x,float y,float w,float h,bool selected) const {
        if(selected){
            fade(x,y,w,h,IM_COL32(255,213,133,255),IM_COL32(214,150,63,255));
            d->AddTriangleFilled(pt(x+w-18,y+h*.5f-5),pt(x+w-12,y+h*.5f),pt(x+w-18,y+h*.5f+5),IM_COL32(47,38,26,230));
        }else{
            fade(x,y,w,h,IM_COL32(44,61,72,202),IM_COL32(33,47,58,168));
            d->AddLine(pt(x,y+h),pt(x+w,y+h),IM_COL32(117,153,157,79));
        }
    }
    void text(const char *s,float x,float y,float fs,float width,ImU32 color,bool right=false) const {
        float len=font->CalcTextSizeA(fs*k,FLT_MAX,0,s).x/k;
        if(len>width && len>0){fs*=width/len;len=width;}
        d->AddText(font,fs*k,pt(x+(right?width-len:0),y),color,s);
    }
    void portrait(float x,float y,float side,int fighter) const {
        d->AddRectFilled(pt(x,y),pt(x+side,y+side),IM_COL32(18,29,39,255),3*k);
        if(fighter>=0){
            bool stock=false;
            auto *tex=ms_art(Port_Beta8CostumeIdentity(fighter,0),false);
            if(!tex){++sMhStamp;tex=mh_portrait(fighter,0,&stock);}
            if(tex)d->AddImageRounded(ImTextureRef((ImTextureID)(intptr_t)tex),pt(x,y),pt(x+side,y+side),
                stock?ImVec2(8.f/64,3.f/64):ImVec2(0,0),stock?ImVec2(45.f/64,40.f/64):ImVec2(1,1),IM_COL32_WHITE,3*k);
        }
    }
    void record(float x,float y,float w,float h,int place,int fighter,int points,const char *title,int wins) const {
        const ImU32 gold=IM_COL32(255,207,120,255),white=IM_COL32(246,246,238,255),muted=IM_COL32(184,205,206,255);
        ImU32 stripe=place==1?gold:place==2?IM_COL32(195,213,220,255):place==3?IM_COL32(213,157,115,255):IM_COL32(102,142,148,255);
        fade(x,y,w,h,place==1?IM_COL32(81,66,45,246):IM_COL32(43,62,73,240),IM_COL32(31,46,55,218));
        d->AddRectFilled(pt(x,y),pt(x+3,y+h),stripe);
        char buf[112];snprintf(buf,sizeof buf,"%02d",place);text(buf,x+10,y+(h-23)/2,21,30,stripe);
        float side=h-4,px=x+44;
        portrait(px,y+2,side,fighter);
        const float nx=px+side+12,stat=x+w*.68f,last=x+w*.81f;
        snprintf(buf,sizeof buf,"%s",Port_CharaName(fighter));
        // The roster appends its costume count in brackets; the ranking records fighter identity only.
        char *suffix=strrchr(buf,'[');
        if(suffix && suffix[1] && strspn(suffix+1,"0123456789")>0){
            const char *end=suffix+1+strspn(suffix+1,"0123456789");
            if(!strcmp(end,"]"))*suffix=0;
        }
        const float nameW=(wins>=0?stat:last)-nx-7;
        text(buf,nx,title&&*title?y+2:y+(h-24)/2,23,nameW,white);
        if(title&&*title)text(title,nx,y+26,15,nameW,muted);
        if(wins>=0){snprintf(buf,sizeof buf,"%d",wins);text(buf,stat,y+(h-22)/2,21,last-stat-10,white,true);}
        snprintf(buf,sizeof buf,"%d",points);text(buf,last,y+(h-22)/2,21,x+w-12-last,place==1?gold:white,true);
    }
};
