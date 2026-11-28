if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", 9);
    ds_map_replace(data, "Poison_Damage", (6 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage", (6 * owner.Magic_Power) / 100);
}

event_inherited();
