if (instance_exists(owner))
{
    ds_map_replace(data, "Bodypart_Damage", 15 + (2 * owner.AGL));
    ds_map_replace(data, "Bleeding_Chance", 35 + (2 * owner.STR));
    ds_map_replace(data, "CTA", 0.75 * owner.PRC);
}

event_inherited();
