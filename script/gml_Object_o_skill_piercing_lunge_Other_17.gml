if (instance_exists(owner))
{
    ds_map_replace(data, "Bodypart_Damage", math_round(2 * owner.PRC));
    ds_map_replace(data, "Armor_Piercing", math_round(2 * owner.AGL));
    ds_map_replace(data, "Bleeding_Chance", math_round(30 + (2 * owner.STR)));
}

event_inherited();
