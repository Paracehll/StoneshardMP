function scr_caravanAppearancesGet(arg0)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _appearancesPartDataMap = scr_caravanAppearancesPartDataGet(arg0);
    var _appearancesKeysArray = [];
    
    if (_appearancesPartDataMap != -1)
    {
        var _appearancesPartList = ds_map_find_value_ext(_appearancesPartDataMap, "appearancesList", -1);
        
        if (_appearancesPartList != -1)
            _appearancesKeysArray = scr_list_copy_to_array(_appearancesPartList, _appearancesKeysArray);
    }
    else
    {
        array_push(_appearancesKeysArray, "blank");
    }
    
    return array_concat(scr_caravanAppearancesGetDLC(arg0), _appearancesKeysArray);
}
