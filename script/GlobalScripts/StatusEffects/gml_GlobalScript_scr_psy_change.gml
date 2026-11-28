function scr_psy_change(arg0, arg1, arg2 = "")
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        var _new_value = ds_map_find_value_ext(psyData, arg0, 0) + arg1;
        ds_map_set(psyData, arg0, _new_value);
        
        if (arg0 == "Morale")
            scr_atr_set("Morale", ds_map_find_value(psyData, "Morale"));
        else if (arg0 == "Sanity")
            scr_atr_set("Sanity", ds_map_find_value(psyData, "Sanity"));
    }
}

global.__psy_debug = false;
global.__psy_debug_callstack = false;
