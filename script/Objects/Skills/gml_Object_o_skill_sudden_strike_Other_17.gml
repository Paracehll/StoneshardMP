if (instance_exists(owner))
{
    ds_map_replace(data, "Confuse_Chance", 50 + owner.AGL);
    ds_map_replace(data, "Weapon_Damage", -50);
    ds_map_replace(data, "Stagger_Chance", 40 + (2 * owner.AGL) + (2 * owner.PRC));
}

event_inherited();

if (scr_is_weapon_type_any_hand("spear"))
    range = 2;
