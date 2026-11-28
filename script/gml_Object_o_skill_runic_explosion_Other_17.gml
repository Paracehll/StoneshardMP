if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", (10 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Arcane_Damage", (8 * (1 + (owner.Geomantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Stun_Chance", (25 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Knockback_Chance", (40 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
}

event_inherited();
