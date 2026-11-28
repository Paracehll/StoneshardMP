if (instance_exists(owner))
{
    ds_map_replace(data, "Bleeding_Chance", 15 + (2 * owner.AGL));
    ds_map_replace(data, "Weapon_Damage", 5 + owner.STR);
}

event_inherited();
