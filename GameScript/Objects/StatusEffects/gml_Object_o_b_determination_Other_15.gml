event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "Weapon_Damage", math_round(owner.AGL + owner.PRC));
    ds_map_replace(text_map, "Bleeding_Chance", math_round(55 + (2 * owner.STR)));
}
