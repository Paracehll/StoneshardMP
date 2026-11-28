function scr_create_fire_on_tile(arg0 = x, arg1 = y, arg2 = id, arg3 = -4)
{
    if (scr_water_filter(arg0, arg1))
    {
        var _tile_mark = scr_tile_mark_get_instance(arg0, arg1, false);
        
        if (!instance_is(_tile_mark, 5681))
        {
            with (instance_create_depth(arg0, arg1, 0, o_p_fire))
            {
                owner = arg2;
                
                if (arg3 != -4)
                    duration = arg3;
            }
        }
    }
}
