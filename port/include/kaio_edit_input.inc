/* Slot selection and inventory are separate steps. Commit only on confirmation. */
  RbItem *table=(RbItem*)MPACK_AT(gCommonRes->data[2],2);
  int dir=(repeat&(PAD_UP|PAD_LSTICK_UP))?-1:(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))?1:0;
  cid=v.pick[0].chara;
  if((pressed&PAD_TRIANGLE)||cmd==6){
      if(picking)picking=0;
      else v.phase=1;
      status=0;
  }else if((pressed&(PAD_L1|PAD_R1))||(cmd>=5000&&cmd<5003)){
      set=cmd>=5000?cmd-5000:(set+(pressed&PAD_R1?1:2))%3;
      rb_read(cid,set,equipped);
      status=0;picking=0;
  }else if(!picking){
      if(dir){slot=(slot+dir+7)%7;status=0;Snd_PlaySe(1,0);}
      if((pressed&PAD_CROSS)||(cmd>=6000&&cmd<6007)){
          if(cmd>=6000)slot=cmd-6000;
          inventoryCursor=-1;
          for(i=0;i<350;i++)if((gSaveData->item[i]&1)&&!(table[i].flags&5)&&(table[i].flags&64)){
              if(inventoryCursor<0 || i+1==equipped[slot])inventoryCursor=i;
          }
          picking=1;status=0;Snd_PlaySe(1,1);
      }else if(((pressed&PAD_SQUARE)||cmd==2)&&equipped[slot]){
          u16 next[8];memcpy(next,equipped,16);next[slot]=0;
          status=rb_write(cid,set,next)?1:3;
          if(status==1)memcpy(equipped,next,16);
          Snd_PlaySe(1,status==1?1:7);
      }else if((pressed&PAD_R3)||cmd==4){v.phase=6;release=1;status=0;}
  }else{
      if(dir&&inventoryCursor>=0){
          for(i=0;i<350;i++){
              inventoryCursor=(inventoryCursor+dir+350)%350;
              if((gSaveData->item[inventoryCursor]&1)&&!(table[inventoryCursor].flags&5)&&(table[inventoryCursor].flags&64))break;
          }
          status=0;Snd_PlaySe(1,0);
      }
      if(pressed&PAD_CROSS && inventoryCursor>=0)cmd=1000+inventoryCursor;
      if(cmd>=1000&&cmd<1350){
          int item=cmd-1000,donor=Port_Beta8StockAlias(cid);
          u16 next[8];memcpy(next,equipped,16);next[slot]=item+1;inventoryCursor=item;
          if(donor<0||donor>160)donor=0;
          status=0;
          if(!(gSaveData->item[item]&1)||!ItemTbl_CanEquip(item,donor,table))status=2;
          for(i=0;!status&&i<7;i++)if(i!=slot&&next[i]>0&&next[i]<=350&&table[next[i]-1].type==table[item].type&&table[next[i]-1].group==table[item].group)status=6;
          if(!status&&rb_cost(next,table)>rb_capacity(cid))status=5;
          if(!status){
              status=rb_write(cid,set,next)?1:3;
              if(status==1){memcpy(equipped,next,16);picking=0;}
          }
          Snd_PlaySe(1,status==1?1:7);
      }
  }

