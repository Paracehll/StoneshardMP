function scr_caravanFollowerPerksCooldownDecrease()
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
            var _kd = ds_map_find_value(_perkData, "perk_kd");
            
            if (_kd > 0)
                ds_map_set(_perkData, "perk_kd", _kd - 1);
        }
    }
}

function scr_caravanFollowerPerksExploringTimeDecrease()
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
            var _kd = ds_map_find_value(_perkData, "exploring_time");
            
            if (_kd > 0)
                ds_map_set(_perkData, "exploring_time", _kd - 1);
        }
    }
}
