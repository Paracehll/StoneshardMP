if (ds_map_find_value(data, "use_kd") == 0)
{
    scr_atr_incr("Intoxication", -50);
    scr_temp_incr_atr("Poison_Resistance", 10, 2500);
    
    with (o_db_poison)
    {
        if (is_player(target))
            instance_destroy();
    }
    
    with (o_db_bad_trip)
    {
        if (is_player(target))
            instance_destroy();
    }
    
    with (o_db_drunk)
    {
        if (is_player(target))
            instance_destroy();
    }
    
    with (o_db_drugs)
    {
        if (is_player(target))
            instance_destroy();
    }
    
    ds_map_set(data, "use_kd", 24);
    charge++;
    var _timestamp = scr_timeGetTimestamp();
    ds_map_replace(data, "Timestamp", _timestamp);
    event_inherited();
}
