if (is_open && instance_exists(o_player))
{
    ds_map_replace(data, "Spells_Energy_Cost", -0.5 * global.open_spells);
    ds_map_replace(data, "Cooldown_Reduction", -global.open_spells);
    ds_map_replace(data, "Miracle_Power", 1 * global.open_spells_passive);
    ds_map_replace(data, "Magic_Power", 1 * global.open_spells_passive);
}

event_inherited();
