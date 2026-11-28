event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -0.5, "db_confuse");

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "EVS", -15);
    ds_map_add(other.data, "PRR", -15);
    ds_map_add(other.data, "CTA", -15);
    ds_map_add(other.data, "FMB", 15);
    ds_map_add(other.data, "Miscast_Chance", 15);
    ds_map_add(other.data, "Magic_Power", -15);
}

if (!is_load)
{
    if (is_player(target))
        scr_random_speech("debuffDaze");
    
    scr_morale_debuff(5, target, id);
}
