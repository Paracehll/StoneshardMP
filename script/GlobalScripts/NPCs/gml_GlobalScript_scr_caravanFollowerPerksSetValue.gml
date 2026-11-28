function scr_caravanFollowerPerksSetValue(arg0, arg1, arg2)
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        var _followerPerkList = ds_map_find_value(_followerData, "perk_list");
        var _followerPerkListSize = ds_list_size(_followerPerkList);
        
        for (var j = 0; j < _followerPerkListSize; j++)
        {
            var _perkData = ds_list_find_value(_followerPerkList, j);
            
            if (ds_map_find_value(_perkData, "perk_id") == arg0)
            {
                ds_map_set(_perkData, arg1, arg2);
                return true;
            }
        }
    }
    
    return true;
}
