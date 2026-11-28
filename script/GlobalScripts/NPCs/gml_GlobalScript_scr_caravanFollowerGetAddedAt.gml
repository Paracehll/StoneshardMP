function scr_caravanFollowerGetAddedAt(arg0)
{
    if (is_numeric(arg0) && object_exists(arg0))
        arg0 = object_get_name(arg0);
    
    var _count = ds_list_size(global.caravanFollowersList);
    
    for (var i = 0; i < _count; i++)
    {
        var _data = ds_list_find_value(global.caravanFollowersList, i);
        
        if (ds_map_find_value(_data, "npc_key") == arg0)
        {
            var _ts = ds_map_find_value(_data, "added_at");
            
            if (is_numeric(_ts))
                return _ts;
            
            return -4;
        }
    }
    
    return -4;
}
