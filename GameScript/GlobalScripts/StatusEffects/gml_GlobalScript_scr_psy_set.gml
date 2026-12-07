function scr_psy_set(arg0, arg1, arg2 = "")
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        ds_map_set(psyData, arg0, arg1);
        
        if (arg0 == "Morale")
            scr_atr_set("Morale", ds_map_find_value(psyData, "Morale"));
        
        if (arg0 == "Sanity")
            scr_atr_set("Sanity", ds_map_find_value(psyData, "Sanity"));
    }
}
