event_inherited();
__dsDebuggerMapClear(data);
ds_map_add(data, "Weapon_Damage", 1.5 * stage);
ds_map_add(data, "Magic_Power", 1.5 * stage);
ds_map_add(data, "Fatigue_Gain", 1.5 * stage);
ds_map_add(data, "Abilities_Energy_Cost", -1.5 * stage);

if (scr_npc_lines_black_tablet_check_bless_boost())
{
    var _defense_boost = 5;
    ds_map_add(data, "Crit_Avoid", _defense_boost);
    ds_map_add(data, "Unholy_Resistance", _defense_boost);
}
