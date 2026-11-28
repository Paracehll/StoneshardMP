function scr_loot(arg0, arg1, arg2, arg3, arg4 = true, arg5 = "dynamic", arg6 = "drop", arg7 = "default")
{
    if (object_exists(arg0) && scr_chance_value(arg3, 1))
    {
        var place_x = scr_round_cell(arg1) + 13;
        var place_y = scr_round_cell(arg2) + 13;
        var _object_name = object_get_name(arg0);
        
        if (string_count("o_inv_", _object_name))
        {
            show_error_message(_object_name, "inventory object in loot script");
            return -4;
        }
        
        with (scr_loot_drop(place_x, place_y, arg0, true, arg5, arg6, arg7))
        {
            if (arg4)
                event_user(1);
            
            return id;
        }
    }
    
    return -4;
}
