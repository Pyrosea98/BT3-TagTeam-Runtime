    if(view.screen==SIM_DRAGON_RESULT){
        const auto &score=view.result;
        sim_lab_scene(score.speech);
        const float x=42, w=ImMin(610.f,width*.54f)-34;
        lab.frame(x-18,247,w+34,390);
        rect(0,648,width,72,IM_COL32(19,22,38,237));
        char text[160];
        snprintf(text,sizeof text,tr("SIM DRAGON   /   PELEA %d DE %d","SIM DRAGON   /   FIGHT %d OF %d"),view.round,view.campaign?100:7);
        label(text,x,259,18,w,mint);
        const char *heading=score.outcome==2?tr("Combate interrumpido","Fight interrupted"):
            score.state==6?tr("Sim Dragon completado","Sim Dragon cleared"):
            score.state==7?tr("Recompensa","Reward"):score.state==8?tr("Objeto obtenido","Item obtained"):
            score.state==4?tr("¿Continuar el entrenamiento?","Continue training?"):
            score.outcome==0?tr("Victoria","Victory"):tr("Derrota","Defeat");
        lab.portrait(x+w-55,260,55,view.fighter);
        label(heading,x,285,38,w-67,white);
        if(score.state==4){
            const char *choices[]={tr("Continuar","Continue"),tr("Terminar","Finish")};
            for(int i=0;i<2;i++){
                float y=360+56*i;
                lab.option(x,y,w,46,view.selected==i);
                label(choices[i],x+14,y+8,23,w-28,view.selected==i?IM_COL32(37,35,30,255):white);
            }
        }else if(score.state==7){
            snprintf(text,sizeof text,tr("Puntos por convertir   %d","Points to convert   %d"),view.points);
            label(text,x,369,23,w,white);
            snprintf(text,sizeof text,tr("Saldo   %d Z","Balance   %d Z"),score.money);
            label(text,x,431,29,w,mint);
        }else if(score.state==8){
            label(es?u8"Beso de Nº 18":score.item,x,380,29,w,mint);
        }else if(score.outcome!=2){
            snprintf(text,sizeof text,tr("Tiempo   %02d:%02d:%02d","Time   %02d:%02d:%02d"),score.seconds/3600,score.seconds/60%60,score.seconds%60);
            label(text,x,341,20,w*.68f,white);
            const char *grades[]={"Z","C","B","A","S"};
            snprintf(text,sizeof text,tr("Rango   %s","Rank   %s"),grades[std::clamp(score.rank,0,4)]);
            label(text,x+w*.73f,341,20,w*.27f,mint);
            const char *base[]={tr("Salud restante","Health remaining"),tr("Combo máximo","Max combo"),tr("Daño máximo","Max damage")};
            static const char *const bonusEs[]={
                "Remate con técnica definitiva",
                "Remate con técnica 2",
                "Remate con técnica 1",
                "Victoria perfecta",
                "Remontada",
                "Victoria bajo el agua",
                "Más golpes que el rival",
                "Asalto aéreo",
                "Lanzamientos en todas direcciones",
                "Persecución tras derribo",
                "Ruptura de guardia",
                "Rival lanzado al aire",
                "Derribo del rival",
                "Impactos con golpe hiperdemoledor",
                "Impactos con golpe pesado dragón",
                "Impactos con golpe demoledor dragón",
                "Impactos con ataque ardiente",
                "Impactos con ráfaga meteórica",
                "Impactos en carrera",
                "Impactos en salto",
                "Combos aéreos",
                "Impactos con combo de ráfagas",
                "Solo ataques de ki",
                "Impactos con ráfaga de ki en carrera",
                "Impactos con ráfaga de ki cargada",
                "Uso de técnica 1",
                "Uso de técnica 2",
                "Uso de técnica definitiva",
                "Modo de máximo poder",
                "Solo técnicas de ráfaga",
                "Solo agarres",
                "Agarres acertados",
                "Evasiones a máxima velocidad",
                "Onda explosiva",
                "Contragolpes Z acertados",
                "Contraataque automático",
                "Evasiones con balanceo",
                "Sin sufrir derribos",
                "Bloqueos acertados",
                "Ráfagas de ki desviadas",
                "Victoria sin relevos",
                "Provocaciones",
                "Primer golpe",
                "Contraataque al rival",
                "Reservas de ráfaga al máximo",
                "Poder verdadero",
                "Victoria en choque de energía",
                "Victoria en choque cuerpo a cuerpo"
            };
            for(int i=0;i<score.rows;i++){
                float y=382+i*49;lab.option(x,y,w,42,false);
                if(score.page)label(es && (unsigned)score.bonusId[i]<IM_ARRAYSIZE(bonusEs)?bonusEs[score.bonusId[i]]:score.names[i],x+12,y+7,22,w*.65f,white);
                else{
                    snprintf(text,sizeof text,"%s   %d%s",base[i],score.values[i],i==0?"%":"");
                    label(text,x+12,y+7,22,w*.65f,white);
                }
                snprintf(text,sizeof text,"%d pts",score.points[i]);lab.text(text,x+w*.70f,y+8,20,w*.27f,mint,true);
            }
            snprintf(text,sizeof text,tr("Puntuación   %d","Score   %d"),view.points);
            lab.fade(x,539,w,2,mint,IM_COL32(107,164,159,50));
            label(text,x,550,30,w*.7f,mint);
            if(score.pages){snprintf(text,sizeof text,"%d / %d",score.page+1,score.pages+1);label(text,x+w*.77f,554,19,w*.21f,muted);}
        }
        ModPadHint hints[2];int count=0;
        if(score.state==4 || (score.state==2 && score.pages))hints[count++]={MP_UD,score.state==4?tr("Elegir","Select"):tr("Página","Page")};
        hints[count++]={MP_CROSS,tr("Continuar","Continue")};
        mod_pad_hints(draw,point(30,667),(width-60)*scale,scale,hints,count,20);
        return;
    }
