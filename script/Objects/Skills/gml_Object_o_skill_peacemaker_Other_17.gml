if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", -10);
    ds_map_replace(data, "Daze_Chance", 50 + owner.STR + owner.PRC);
    ds_map_replace(data, "Stagger_Chance", 40 + owner.STR + owner.AGL);
}

event_inherited();
