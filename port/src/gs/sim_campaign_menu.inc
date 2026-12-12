    if(view.screen==SIM_DRAGON_HUB){
        std::lock_guard<std::mutex> guard(dragonProfileLock);
        sim_lab_scene(0);
        const float x=40, w=ImMin(610.f,width*.54f)-32;
        lab.frame(x-16,209,w+32,428);
        rect(0,648,width,72,IM_COL32(19,22,38,237));

        label("SIM DRAGON",x,221,16,w,mint);
        const int page=view.day,selected=view.selected;
        label(page==1?tr("Logros","Achievements"):page==2?tr("Clasificación de campaña","Campaign ranking"):
              page==3?tr("¿Empezar desde el principio?","Start over?"):tr("El camino de los dioses","The path of the gods"),x,241,35,w,white);
        auto rank=[&](int wins){
            if(wins>=100)return tr("Dios supremo del multiverso","Supreme god of the multiverse");
            if(wins>=99)return tr("Cumbre de los mortales","Pinnacle of mortals");
            if(wins>=75)return tr("Guardián del universo","Guardian of the universe");
            if(wins>=50)return tr("Maestro del ki","Ki master");
            if(wins>=25)return tr("Guerrero de élite","Elite warrior");
            if(wins>=7)return tr("Guerrero de la Tierra","Earth's warrior");
            return tr("Discípulo de la Escuela Tortuga","Turtle School student");
        };
        char row[224];
        if(page==1){
            const int goals[]={7,25,50,75,99,100};
            const char *names[]={tr("Las siete pruebas de la Escuela Tortuga","Seven trials of the Turtle School"),rank(25),rank(50),rank(75),rank(99),rank(100)};
            for(int i=0;i<6;i++){
                bool earned=dragonProfile.best>=goals[i];
                float y=292+i*53;lab.option(x,y,w,44,false);
                rect(x,y+43,w*std::min(dragonProfile.best,goals[i])/goals[i],2,earned?mint:muted);
                label(names[i],x+14,y+10,23,w*.56f,earned?mint:white);
                snprintf(row,sizeof row,"%d / %d",std::min(dragonProfile.best,goals[i]),goals[i]);
                lab.text(row,x+w*.61f,y+11,19,w*.35f,earned?mint:muted,true);
            }
        } else if(page==2){
            std::vector<DragonRecord> sorted(dragonProfile.records,dragonProfile.records+dragonProfile.count);
            std::stable_sort(sorted.begin(),sorted.end(),[](auto a,auto b){return a.wins!=b.wins?a.wins>b.wins:a.points>b.points;});
            if(sorted.empty())label(tr("Gana tu primera pelea de campaña para entrar al ranking.","Win your first campaign fight to enter the ranking."),x,324,21,w,muted);
            int first=std::min(selected,std::max(0,(int)sorted.size()-6));
            if(!sorted.empty()){
                label(tr("Luchador","Fighter"),x+104,282,16,w*.45f,muted);
                lab.text(tr("Victorias","Wins"),x+w*.63f,282,15,w*.18f-10,muted,true);
                lab.text(tr("Puntos","Points"),x+w*.81f,282,15,w*.19f-12,muted,true);
            }
            for(int j=first;j<(int)sorted.size() && j<first+6;++j){
                const auto &rec=sorted[j];
                lab.record(x,307+(j-first)*52,w,48,j+1,rec.fighter,rec.points*100,rank(rec.wins),rec.wins);
            }
        } else if(page==3){
            label(tr("Una nueva campaña sustituirá el punto de guardado al elegir luchador.","Choosing a fighter for a new campaign replaces your checkpoint."),x,333,22,w,white);
        } else{
            const char *options[]={tr("Continuar campaña","Continue campaign"),tr("Nueva campaña","New campaign"),tr("Sim Dragon original","Original Sim Dragon"),tr("Logros","Achievements"),tr("Clasificación","Rankings")};
            for(int i=0;i<5;i++){
                float y=i==0?292:371+(i-1)*47;
                bool active=selected==i;
                const ImU32 dark=IM_COL32(37,35,30,255);
                if(i==0 && dragonProfile.checkpoint){
                    const auto &run=dragonProfile.run;
                    lab.option(x,y,w,70,active);
                    lab.portrait(x+5,y+5,60,run.member[7]);
                    label(options[i],x+78,y+7,25,w*.52f,active?dark:white);
                    char fighter[112];
                    snprintf(fighter,sizeof fighter,"%s",Port_CharaName(run.member[7]));
                    char *suffix=strrchr(fighter,'[');
                    if(suffix && suffix[1+strspn(suffix+1,"0123456789")]==']')*suffix=0;
                    label(fighter,x+78,y+38,18,w*.45f,active?dark:muted);
                    snprintf(row,sizeof row,tr("Pelea %d/100","Fight %d/100"),run.wins+1);
                    lab.text(row,x+w*.67f,y+10,19,w*.26f,active?dark:mint,true);
                    snprintf(row,sizeof row,tr("Día %d/10","Day %d/10"),run.state[10]%10+1);
                    lab.text(row,x+w*.67f,y+38,17,w*.26f,active?dark:muted,true);
                    rect(x,y+68,w,2,line);
                    rect(x,y+68,w*(run.wins*10+run.state[10]%10+1)/1000.f,2,mint);
                }else{
                    float height=i==0?70:42;
                    lab.option(x,y,w,height,active);
                    label(options[i],x+16,y+(height-26)*.5f,24,w-58,active?dark:i==0?muted:white);
                }
            }
        }
        if(page==0){
            const char *details[]={tr("Retoma el último día guardado.","Resume from the last saved day."),tr("100 combates, diez días para preparar cada uno.","100 fights, ten days to prepare for each."),tr("Siete rondas de diez días. Cell Super Perfecto te espera al final.","Seven ten-day rounds. Super Perfect Cell awaits at the end."),tr("Consulta tus hitos de campaña.","View your campaign milestones."),tr("Compara las victorias de tus luchadores.","Compare your fighters’ victories.")};
            draw->AddText(font,19*scale,point(x,567),white,details[selected],nullptr,w*scale);
        }
        if(dragonSaveError)label(tr("Error al escribir el punto de guardado.","Could not write checkpoint."),x,601,21,w,mint);
        ModPadHint hints[3];int count=0;
        if(page==0 || (page==2 && dragonProfile.count>6))hints[count++]={MP_UD,page==2?tr("Desplazar","Scroll"):tr("Elegir","Select")};
        if(page==0 || page==3)hints[count++]={MP_CROSS,tr("Confirmar","Confirm")};
        hints[count++]={MP_TRIANGLE,tr("Volver","Back")};
        mod_pad_hints(draw,point(30,667),(width-60)*scale,scale,hints,count,19);
        return;
    }
