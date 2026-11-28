if (instance_exists(target))
{
    __dsDebuggerMapClear(data);
    ds_map_add(data, "Weapon_Damage", -13);
    ds_map_add(data, "Magic_Power", -13);
    ds_map_add(data, "Hit_Chance", -3);
    ds_map_add(data, "Lifesteal", -3);
    ds_map_add(data, "EVS", -3);
    ds_map_add(data, "FMB", 3);
    ds_map_add(data, "CRT", -3);
    ds_map_add(data, "Bleeding_Chance", -6);
    ds_map_add(data, "Bodypart_Damage", -13);
    ds_map_add(data, "max_hp", -0.18 * target.max_hp);
}
