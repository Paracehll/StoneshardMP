if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.Weapon_Damage);
    ds_map_replace(data, "Bleeding_Chance", 30 + owner.STR + owner.AGL);
    ds_map_replace(data, "Stagger_Chance", 35 + (1.5 * owner.STR));
    ds_map_replace(data, "Bodypart_Damage", 15 + (2.5 * owner.PRC));
}

event_inherited();
