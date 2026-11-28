if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.AGL + owner.PRC);
    ds_map_replace(data, "CRT", owner.STR);
    ds_map_replace(data, "Stagger_Chance", 55 + owner.AGL + owner.STR);
    ds_map_replace(data, "Move_Chance", 100 + (2 * owner.AGL));
}

event_inherited();
