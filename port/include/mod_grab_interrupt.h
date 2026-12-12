#ifndef MOD_GRAB_INTERRUPT_H
#define MOD_GRAB_INTERRUPT_H

/* Fighter indices. Ordinary B7–BC holds only. */
int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);

#endif
