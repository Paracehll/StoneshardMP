if (instance_exists(owner))
{
    ds_map_add(data, "Fire_Damage", (9 * owner.Magic_Power) / 100);
    ds_map_add(data, "Unholy_Damage", (3 * owner.Magic_Power) / 100);
}

event_inherited();
