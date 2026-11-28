if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.AGL + owner.PRC);
    ds_map_replace(data, "Bodypart_Damage", owner.STR);
}

event_inherited();
