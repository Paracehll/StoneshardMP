if (instance_exists(owner))
{
    ds_map_replace(data, "Immob_Chance", 65 + (2 * owner.AGL));
    ds_map_replace(data, "Damage", 4 + (0.2 * owner.Legs_DEF) + (0.3 * owner.STR));
    ds_map_replace(data, "FMB", 5 + (0.5 * owner.AGL));
    ds_map_replace(data, "CRT", -(5 + (0.5 * owner.PRC)));
    ds_map_replace(data, "Weapon_Damage", -(5 + (0.5 * owner.STR)));
    ds_map_replace(data, "Stagger_Chance", 105 + (2 * owner.STR));
    ds_map_replace(data, "Hit_Chance", 80 + (2 * owner.PRC));
    ds_map_replace(data, "CRT_Hit", owner.PRC);
    ds_map_replace(data, "FMB_Hit", 30 - (1.5 * owner.AGL));
    ds_map_replace(data, "Armor_Piercing", owner.STR);
    ds_map_replace(data, "CTA", -(3 * owner.AGL));
}

event_inherited();
