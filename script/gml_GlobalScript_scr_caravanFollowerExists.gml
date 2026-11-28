function scr_caravanFollowerExists(arg0)
{
    if (is_numeric(arg0) && object_exists(arg0))
        arg0 = object_get_name(arg0);
    else
        assert(is_string(arg0));
    
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        
        if (ds_map_find_value(_followerData, "npc_key") == arg0)
            return true;
    }
    
    return false;
}
