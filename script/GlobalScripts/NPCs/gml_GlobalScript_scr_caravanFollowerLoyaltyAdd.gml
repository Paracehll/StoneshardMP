function scr_caravanFollowerLoyaltyAdd(arg0, arg1, arg2 = false)
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    var _totalValue = 0;
    arg1 = math_round(arg1);
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        var _npcKey = ds_map_find_value(_followerData, "npc_key");
        var _followerLoyalty = ds_map_find_value_ext(_followerData, "loyalty", 0);
        
        if (_npcKey == arg0 || arg2)
        {
            _followerLoyalty = min(100, _followerLoyalty + arg1);
            ds_map_set(_followerData, "loyalty", _followerLoyalty);
            
            if (_npcKey == "o_npc_alda_caravan")
            {
                if (ds_map_find_value(_followerData, "loyalty") >= 25)
                    scr_playerPerkCreate(62);
            }
        }
        
        _totalValue += _followerLoyalty;
    }
    
    if (_totalValue >= 300 && scr_instance_exists_item("treasure", "count", true) >= 3)
        scr_steam_achivment("The_Real_Treasure");
    
    return 0;
}
