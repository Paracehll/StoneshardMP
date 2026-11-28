event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Pull_Chance", 100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
    ds_map_replace(data, "Arcane_Damage", 18 * (1 + (owner.Arcanistic_Power / 100)));
}
