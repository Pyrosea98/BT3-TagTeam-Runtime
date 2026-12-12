#ifndef PRIVATE_Z_SHOP_VIEW_H
#define PRIVATE_Z_SHOP_VIEW_H
typedef struct {
    int voice;
    char speech[512];
    int active,level,guide,menu,choice,tab,count,first,selected,rows,money,owned,total,status,price,pageWithSquare;
    char labels[7][192],detail[768],item[192];
    int prices[7],has[7];
} ShopView;
#ifdef __cplusplus
extern "C" {
#endif
void Port_ShopPublish(const ShopView *view);
#ifdef __cplusplus
}
#endif
#endif
