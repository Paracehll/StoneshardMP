if (instance_exists(owner))
{
    ds_map_replace(data, "Damage", 6 + (0.3 * owner.Legs_DEF) + (0.4 * owner.STR));
    ds_map_replace(data, "Knockback_Chance", 60 + (2 * owner.STR));
    ds_map_replace(data, "Stun_Resistance", -(owner.AGL + owner.PRC));
    ds_map_replace(data, "Knockback_Resistance", -(owner.AGL + owner.PRC));
    ds_map_replace(data, "Block_Power", -(3 * owner.STR));
    ds_map_replace(data, "Stagger_Chance", 80 + (2 * owner.AGL));
    ds_map_replace(data, "Crit_Avoid", -(1.5 * owner.PRC));
    ds_map_replace(data, "Hit_Chance", 100 + (2 * owner.PRC));
    ds_map_replace(data, "CTA", -(3 * owner.AGL));
    ds_map_replace(data, "Armor_Piercing", owner.STR);
    ds_map_replace(data, "CRT", owner.PRC);
    ds_map_replace(data, "FMB", 30 - (1.5 * owner.AGL));
}

event_inherited();
