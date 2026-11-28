if (instance_exists(owner))
{
    ds_map_replace(data, "Duration", scr_stone_armor_get_duration());
    ds_map_replace(data, "Blunt_Damage", (6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Knockback_Chance", (50 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Arcane_Damage", (6 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Max_DMG", 3 * owner.WIL);
}

event_inherited();
