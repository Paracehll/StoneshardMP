if (instance_exists(owner))
    ds_map_replace(data, "Hit_Chance", 60 + (1.5 * owner.PRC));

event_inherited();
