#ifndef MOD_COMBAT_DAMAGE_H
#define MOD_COMBAT_DAMAGE_H

#ifdef PORT
int Port_CombatDamageFrom(void *victim, int amount, int flags, int attacker);
/* Round 84: the kind of the hit being applied (0 melee, 1 ki, 2 supers, -1 unknown), saved and restored by each caller */
int Port_DmgSrcSet(int src);
int Port_DmgSrcGet(void);
#define PORT_DAMAGE_AS(src, call) do { int o_ds_ = Port_DmgSrcSet(src); call; Port_DmgSrcSet(o_ds_); } while (0)
#else
#define Port_CombatDamageFrom(victim, amount, flags, attacker) BtlMember_Damage(victim, amount, flags)
#endif

#endif
