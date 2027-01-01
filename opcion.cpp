#include <cstdarg>
#include <cstring>
#include "imgui.h"
extern "C" int Port_Setting(const char*,int);
extern "C" void Port_SettingSave(const char*,int);
extern "C" void Port_SettingsWrite(void);
// The installed UI uses this hint directly below Stage destruction.
extern "C" void __wrap__ZN5ImGui11TextWrappedEPKcz(const char* fmt,...){
 va_list ap;va_start(ap,fmt);
 if(!strcmp(fmt,"%s")){
  va_list copy;va_copy(copy,ap);const char* v=va_arg(copy,const char*);va_end(copy);
  bool es=v && !strncmp(v,"Incluye los cr",14) && strstr(v,"teres en combates locales.");
  if(es||(v&&!strcmp(v,"Includes craters in local battles."))){
   va_end(ap);
   const char* opts[]={es?"Desactivado":"Off",es?"Activado":"On"};
   int active=Port_Setting("match_craters",1)!=0;
   if(ImGui::Combo(es?"Cráteres de impacto":"Impact craters",&active,opts,2)){
    Port_SettingSave("match_craters",active);Port_SettingsWrite();
   }
   return;
  }
 }
 ImGui::TextWrappedV(fmt,ap);va_end(ap);
}
#include <cstdlib>
// Extend the game's existing UI probe without altering normal tab selection.
extern "C" bool __real__ZN5ImGui12BeginTabItemEPKcPbi(const char*,bool*,int);
extern "C" bool __wrap__ZN5ImGui12BeginTabItemEPKcPbi(const char*label,bool*open,int flags){
 if(strstr(label,"###Match") && getenv("BT3_UI_OPEN") && getenv("BT3_UI_MATCH_PROBE"))
  flags|=ImGuiTabItemFlags_SetSelected;
 return __real__ZN5ImGui12BeginTabItemEPKcPbi(label,open,flags);
}
