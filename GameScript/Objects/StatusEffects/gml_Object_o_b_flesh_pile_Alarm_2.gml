event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Knockback_Resistance", 200);
    ds_map_add(other.data, "Stun_Resistance", 66);
    ds_map_add(other.data, "Damage_Received", -99);
    ds_map_add(other.data, "Healing_Received", 66);
    ds_list_add(lock_turn, 1);
    ds_list_add(lock_attack, 1);
    scr_atr_calc(id);
}
