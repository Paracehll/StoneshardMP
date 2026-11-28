function scr_locationRoomEntityDoorsSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        is_execute = ds_map_find_value_ext(arg1, "is_execute", is_execute);
        is_lock = ds_map_find_value_ext(arg1, "is_lock", is_lock);
        is_crime_door = ds_map_find_value_ext(arg1, "is_crime_door", is_crime_door);
        HP = ds_map_find_value_ext(arg1, "HP", HP);
        
        if (roomEntityType != "static")
        {
            sprite_index = sprite_get_index(ds_map_find_value_ext(arg1, "sprite_name", "N/A"), sprite_index);
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
            LVL = ds_map_find_value_ext(arg1, "LVL", LVL);
            isQuest = ds_map_find_value_ext(arg1, "isQuest", isQuest);
        }
        
        event_perform(ev_alarm, 3);
    }
}
