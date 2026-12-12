/* Windows x64: the preserved GCC fighters object uses XMM float arguments and
   returns. These two imported game functions use the software-float integer
   registers. Compile this bridge with MinGW hardware float, never soft-float.
   Only the imports in that preserved object are redirected; native game callers
   retain their original ABI. Not an Android adapter. */
#ifndef _WIN64
#error This adapter is only for the preserved Windows x64 fighters object.
#endif
extern unsigned BtlCharApi_GetRadius(int object);
extern int Port_AssistCommitPosition(int actor,const float *position,unsigned yaw_bits);
float Port_AssistRadiusWin64(int object){
    union {unsigned bits;float value;} radius;
    radius.bits=BtlCharApi_GetRadius(object);
    return radius.value;
}
int Port_AssistCommitWin64(int actor,const float *position,float yaw){
    union {unsigned bits;float value;} angle;
    angle.value=yaw;
    return Port_AssistCommitPosition(actor,position,angle.bits);
}
