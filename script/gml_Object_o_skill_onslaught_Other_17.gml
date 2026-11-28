if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", -10);
    ds_map_replace(data, "Knockback_Chance", 40 + (3 * owner.STR));
    ds_map_replace(data, "Daze_Chance", 20 + owner.STR + owner.PRC);
    ds_map_replace(data, "Manaburn", owner.AGL);
    ds_map_replace(data, "Stun_Debuff", owner.AGL);
}

event_inherited();
