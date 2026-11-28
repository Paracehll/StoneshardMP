event_inherited();
__dsDebuggerMapClear(data);

with (target)
{
    ds_map_add(other.data, "max_hp", -0.06 * max_hp * other.stage);
    ds_map_add(other.data, "MP", -0.06 * max_mp * other.stage);
    ds_map_add(other.data, "MP_Restoration", -6 * other.stage);
    ds_map_add(other.data, "Healing_Received", -9 * other.stage);
    
    if (other.stage == 4)
        scr_injuryChange(id, scr_choose_body_part(), -1);
}
