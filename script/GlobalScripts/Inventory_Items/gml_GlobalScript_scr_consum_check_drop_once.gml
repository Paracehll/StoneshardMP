function scr_consum_check_drop_once(arg0)
{
    var _data = ds_map_find_value(global.consum_stat_data, arg0);
    
    if (!__is_undefined(_data))
    {
        if (ds_map_find_value(_data, "dropsOnce"))
        {
            if (ds_list_find_index(scr_atr("specialItemsPool"), arg0) != -1)
                return true;
            else
                ds_list_add(scr_atr("specialItemsPool"), arg0);
        }
    }
    
    return false;
}
