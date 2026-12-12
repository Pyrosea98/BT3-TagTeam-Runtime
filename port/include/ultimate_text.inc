#include "mission100_view.h"
extern int PortA11y_Utf8(char *,int,const u16 *);
static void mission100_line(char *out,int capacity,void *table,int line){
    u32 *entries=(u32*)table;
    if(!table||line<0||(unsigned)(line+1)>=entries[1]/4)return;
    const u16 *source=(const u16*)MPACK_AT(entries,line+1);
    if(*source==0xfeff)PortA11y_Utf8(out,capacity,source);
}
