if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 25);
    ds_map_replace(data, "Daze_WD", owner.PRC);
    ds_map_replace(data, "Stun_WD", 5 * owner.PRC);
    ds_map_replace(data, "Stagger_Chance", 40 + (2 * owner.STR) + (2 * owner.AGL));
    ds_map_replace(data, "CRT", 5 + (0.5 * owner.AGL));
}

event_inherited();
