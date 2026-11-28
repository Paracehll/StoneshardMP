function scr_caravanFollowerPerksModifiersGetValue(arg0)
{
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    var _totalValue = 0;
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        var _followerPerkList = ds_map_find_value(_followerData, "perk_list");
        var _followerPerkListSize = ds_list_size(_followerPerkList);
        
        for (var j = 0; j < _followerPerkListSize; j++)
        {
            var _perkData = ds_list_find_value(_followerPerkList, j);
            var _perkId = ds_map_find_value(_perkData, "perk_id");
            
            if (ds_map_find_value(_perkData, "is_activated") && scr_caravanFollowerPerksIsOpen(_perkId, ds_map_find_value(_followerData, "loyalty"), j))
            {
                var _modifierArray = scr_caravanFollowerPerksGetModifiers(_perkId);
                var _modifierArraySize = array_length(_modifierArray);
                
                for (var k = 0; k < _modifierArraySize; k += 2)
                {
                    if (arg0 == _modifierArray[k])
                        _totalValue += _modifierArray[k + 1];
                }
            }
        }
    }
    
    return _totalValue;
}
