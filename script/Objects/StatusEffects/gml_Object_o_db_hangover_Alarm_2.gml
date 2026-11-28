event_inherited();

if (is_player(target))
{
    with (instance_create_depth(-50, -50, 0, o_vignette_effect))
        owner = other.id;
    
    scr_psy_change("MoraleSituational", -3, "db_hangover");
}

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Cooldown_Reduction", 20);
    ds_map_add(other.data, "FMB", 10);
    ds_map_add(other.data, "Abilities_Energy_Cost", 20);
    ds_map_add(other.data, "Miscast_Chance", 10);
    ds_map_add(other.data, "Pain_Change", 0.1);
    ds_map_add(other.data, "Morale_Change", -0.02);
    ds_map_add(other.data, "Sanity_Change", -0.01);
    ds_map_add(other.data, "Thirst_Change", 0.04);
}

if (is_player(target))
{
    if (!is_load && instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
        duration -= math_round(duration * 0.5);
}
