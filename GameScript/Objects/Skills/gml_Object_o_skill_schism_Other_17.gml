event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_Damage", (9 * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Debuff_Chance", 40 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
    ds_map_replace(data, "Knockback_Chance", 90 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
}
