if (ds_map_find_value(global.timeDataMap, "hours") >= 5 && ds_map_find_value(global.timeDataMap, "hours") <= 7 && state != "KO" && !sound_kd)
{
    sound_kd = irandom_range(40, 80);
    
    with (npc_target)
        alarm[3] = alarm_3_count * random_range(3, 8);
}
