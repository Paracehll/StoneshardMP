function scr_locationRoomEntityTransitionsSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        is_lock = ds_map_find_value_ext(arg1, "is_lock", is_lock);
        is_crime_door = ds_map_find_value_ext(arg1, "is_crime_door", is_crime_door);
        sprite_index = sprite_get_index(ds_map_find_value_ext(arg1, "sprite_name", "N/A"), sprite_index);
        image_index = ds_map_find_value_ext(arg1, "image_index", image_index);
        image_speed = ds_map_find_value_ext(arg1, "image_speed", image_speed);
        image_xscale = ds_map_find_value_ext(arg1, "image_xscale", image_xscale);
        
        if (roomEntityType != "static")
        {
            x = ds_map_find_value_ext(arg1, "x", x);
            y = ds_map_find_value_ext(arg1, "y", y);
        }
    }
}
