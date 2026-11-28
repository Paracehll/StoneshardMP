event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Total_Damage", 100 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
    ds_map_replace(data, "Daze_Chance", 80 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
}
