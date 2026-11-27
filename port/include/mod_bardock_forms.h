#ifndef MOD_BARDOCK_FORMS_H
#define MOD_BARDOCK_FORMS_H

/* Physical donor243 costume3 is the original red-haired God in ISO438.
   Byte targets retain donor IDs; the logical resolver translates243 to329. */
#define B8_BARDOCK_GOD 329
static int B8BardockFamily(int id){return id==73||id==314||id==315||id==199||id==B8_BARDOCK_GOD;}
static int B8BardockPatchCostume(int id,int costume,unsigned char *p){
 int j;
 if(!B8BardockFamily(id))return 0;
 for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
 p[0xac]=255;
 if(id==73){
  if(costume==0||costume==1)return 1; /* Traje 1 y 2: sin forma */
  if(costume==2){p[0x98]=165;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;return 1;} /* Traje 3: solo SSJ */
  if(costume==3){p[0x98]=165;p[0x9c]=1;p[0xa4]=2;p[0x99]=232;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;return 1;} /* Traje 4: SSJ y SSJ3 */
  /* Traje 5 (costume 4): todas las formas sin Ozaru */
  p[0x98]=165;p[0x9c]=1;p[0xa4]=2;
  p[0x99]=232;p[0x9d]=1;p[0xa5]=2;
  p[0x9a]=199;p[0x9e]=1;p[0xa6]=2;
  p[0x9b]=243;p[0x9f]=1;p[0xa7]=2;
  p[0xac]=0;
  return 1;
 }
 if(id==314){
  if(costume>=3){p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
  if(costume==4){p[0x99]=199;p[0x9d]=1;p[0xa5]=2;p[0x9a]=243;p[0x9e]=1;p[0xa6]=2;}
  p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
  return 1;
 }
 if(id==315){
  if(costume==4){p[0x98]=199;p[0x9c]=1;p[0xa4]=2;p[0x99]=243;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;}
  p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
  return 1;
 }
 p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
 return 1;
}
static int B8BardockPatch(int id,unsigned char *p){return B8BardockPatchCostume(id,4,p);}
static int B8BardockExtraField(int id,int slot,int field){
 (void)id;(void)slot;(void)field;
 return -1;
}
#endif
