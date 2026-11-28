function scr_psy_trigger(arg0, arg1)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    ds_map_set(psyData, arg0, clamp(ds_map_find_value(psyData, arg0) + arg1, 0, 100));
    
    if (ds_map_find_value(psyData, arg0) >= 100)
        ds_map_set(psyData, "TrigCurrent", arg0);
}
