if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", math_round(1.5 * owner.PRC));
    ds_map_replace(data, "Armor_Piercing", math_round(owner.STR + owner.AGL));
}

event_inherited();
