function scr_psy_diet_every_hour()
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        var _list = ds_map_find_value(psyData, "DietMoraleList");
        var _count = ds_list_size(_list);
        
        repeat (_count)
        {
            var _map = ds_list_find_value(_list, 0);
            
            if (scr_timeGetPassed(ds_map_find_value(_map, "time"), 3) >= 14)
            {
                _map = __dsDebuggerMapDestroy(_map);
                ds_list_delete(_list, 0);
            }
            else
            {
                break;
            }
        }
    }
}
