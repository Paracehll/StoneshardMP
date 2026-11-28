function scr_caravanFollowerSpendingTimeGet(arg0)
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    var _totalValue = 0;
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        var _npcKey = ds_map_find_value(_followerData, "npc_key");
        
        if (_npcKey == arg0)
            return ds_map_find_value(_followerData, "caravan_spending_time");
    }
    
    return 0;
}
