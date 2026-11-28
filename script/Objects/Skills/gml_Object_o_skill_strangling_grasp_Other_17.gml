if (instance_exists(owner))
{
    ds_map_replace(data, "Immob_Chance", 50 + (1.5 * owner.STR));
    ds_map_replace(data, "Hit_Chance", owner.PRC);
    ds_map_replace(data, "FMB", -owner.AGL);
}

event_inherited();
