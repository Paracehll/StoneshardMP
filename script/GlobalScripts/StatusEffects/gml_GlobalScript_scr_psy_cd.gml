function scr_psy_cd(arg0, arg1 = -1)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    ds_map_set(psyData, arg0, max(ds_map_find_value(psyData, arg0) + arg1, 0));
}
