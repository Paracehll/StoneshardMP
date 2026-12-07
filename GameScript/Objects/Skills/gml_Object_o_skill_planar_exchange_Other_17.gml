event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_Damage", (1 * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Arcane_Damage_Base", (6 * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Debuff_Chance", 80 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
    ds_map_replace(data, "Weapon_Damage", -0.5 * owner.WIL);
    ds_map_replace(data, "Hit_Chance", -0.5 * owner.WIL);
    ds_map_replace(data, "FMB", 0.5 * owner.WIL);
}
