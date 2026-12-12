extern int Port_FusionPartnerInfo(void*,int*,int*,int*);
int Port_FusionPresentationPartner(int actor){
 extern int BtlChar_GetCount(void);extern void *BtlChar_Get(int);int i;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++){
  void *c=BtlChar_Get(i);int source,object,member;
  if(c&&i!=actor&&Port_FusionPartnerInfo(c,&source,&object,&member)&&source==actor)return 1;
 }return 0;
}
