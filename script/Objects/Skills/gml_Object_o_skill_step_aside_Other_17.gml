if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.PRC + owner.AGL);
    ds_map_replace(data, "Knockback_Chance", 40 + owner.STR + owner.AGL);
}

event_inherited();
