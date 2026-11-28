function scr_caravanAppearanceExists(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _appearancesPartDataMap = scr_caravanAppearancesPartDataGet(arg0);
    var _exists = false;
    
    if (_appearancesPartDataMap != -1)
    {
        var _appearancesPartList = ds_map_find_value_ext(_appearancesPartDataMap, "appearancesList", -1);
        
        if (_appearancesPartList != -1)
            _exists = ds_list_find_index(_appearancesPartList, arg1) != -1;
    }
    
    return _exists;
}
