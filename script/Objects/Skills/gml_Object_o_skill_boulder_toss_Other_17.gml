if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", 14 * ((owner.Magic_Power + owner.Geomantic_Power) / 100));
    ds_map_replace(data, "Arcane_Damage", (7 * (1 + (owner.Geomantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Knockback_Chance", (70 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Stun_Chance", (15 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Daze_Chance", (25 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
}

event_inherited();
