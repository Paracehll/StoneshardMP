if (instance_exists(owner))
{
    ds_map_replace(data, "Bodypart_Damage", 30 + (3 * owner.STR));
    ds_map_replace(data, "Bleeding_Chance", 20 + (2 * owner.AGL) + (2 * owner.PRC));
}

event_inherited();
