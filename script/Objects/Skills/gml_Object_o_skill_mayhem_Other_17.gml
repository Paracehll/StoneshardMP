if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 25);
    ds_map_replace(data, "Daze_WD", owner.PRC);
    ds_map_replace(data, "Stun_WD", 5 * owner.PRC);
}

event_inherited();
