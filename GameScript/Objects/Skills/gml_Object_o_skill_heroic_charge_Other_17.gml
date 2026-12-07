if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.PRC);
    ds_map_replace(data, "CRT", (0.25 * owner.STR) + (0.25 * owner.AGL));
    ds_map_replace(data, "Stagger_Chance", 70 + owner.AGL + owner.STR);
}

event_inherited();
