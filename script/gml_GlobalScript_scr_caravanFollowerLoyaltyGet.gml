function scr_caravanFollowerLoyaltyGet(arg0 = "all")
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    var _totalValue = 0;
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        
        if (arg0 == "all")
        {
            _totalValue += ds_map_find_value_ext(_followerData, "loyalty", 0);
        }
        else
        {
            var _npcKey = ds_map_find_value(_followerData, "npc_key");
            
            if (_npcKey == arg0)
                return ds_map_find_value_ext(_followerData, "loyalty", 0);
        }
    }
    
    return _totalValue;
}
