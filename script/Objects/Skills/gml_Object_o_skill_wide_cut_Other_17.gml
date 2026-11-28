if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", math_round(-30 + owner.PRC));
    ds_map_replace(data, "Armor_Piercing", math_round(5 + owner.STR + owner.AGL));
    ds_map_replace(data, "Bleeding_Chance", math_round(60 + owner.STR + owner.PRC));
    ds_map_replace(data, "Pull_Chance", math_round(80 + owner.STR + owner.AGL + owner.Knockback_Chance));
}

event_inherited();
