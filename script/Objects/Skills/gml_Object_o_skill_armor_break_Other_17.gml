if (instance_exists(o_player))
{
    ds_map_replace(data, "Weapon_Damage", owner.Weapon_Damage);
    ds_map_replace(data, "Armor_Piercing", 5 + (2 * owner.STR));
    ds_map_replace(data, "Armor_Damage", 100);
    ds_map_replace(data, "Daze_WD", owner.PRC);
    ds_map_replace(data, "Stun_WD", 5 * owner.PRC);
    ds_map_replace(data, "Stagger_Chance", 20 + (2 * owner.AGL) + (2 * owner.STR));
    ds_map_replace(data, "Damage_Debuff", 5 + (0.5 * owner.PRC));
    ds_map_replace(data, "Move_Debuff", -(5 + (0.5 * owner.AGL)));
}

event_inherited();
