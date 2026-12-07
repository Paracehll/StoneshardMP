if (instance_exists(owner))
{
    ds_map_replace(data, "Bleeding_Chance", 30 + (1.5 * owner.AGL) + (1.5 * owner.STR));
    ds_map_replace(data, "Bodypart_Damage", 3 * owner.PRC);
    ds_map_replace(data, "Move_Debuff", -(owner.STR + owner.PRC));
    ds_map_replace(data, "Bleed_Debuff", -(owner.AGL + owner.PRC));
}

event_inherited();
