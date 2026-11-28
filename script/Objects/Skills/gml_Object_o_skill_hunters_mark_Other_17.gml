if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", (0.25 * owner.STR) + (0.25 * owner.PRC));
    ds_map_replace(data, "Bleeding_Chance", (0.5 * owner.AGL) + (0.5 * owner.PRC));
}

event_inherited();
