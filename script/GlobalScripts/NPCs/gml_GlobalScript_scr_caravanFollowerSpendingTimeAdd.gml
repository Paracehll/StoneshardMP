function scr_caravanFollowerSpendingTimeAdd()
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        var _spendingTime = ds_map_find_value_ext(_followerData, "caravan_spending_time", 0);
        ds_map_set(_followerData, "caravan_spending_time", _spendingTime + 1);
    }
}
