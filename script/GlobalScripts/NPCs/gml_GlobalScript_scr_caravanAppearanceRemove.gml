function scr_caravanAppearanceRemove(arg0, arg1)
{
    var _appearancesPartDataMap = scr_caravanAppearancesPartDataGet(arg0);
    
    if (_appearancesPartDataMap != -1)
    {
        var _appearancesPartList = ds_map_find_value_ext(_appearancesPartDataMap, "appearancesList", -1);
        
        if (ds_map_find_value(_appearancesPartDataMap, "active") == arg1)
            ds_map_set(_appearancesPartDataMap, "active", "blank");
        
        if (_appearancesPartList != -1)
        {
            var _appearanceIndex = ds_list_find_index(_appearancesPartList, arg1);
            
            if (_appearanceIndex != -1)
                ds_list_delete(_appearancesPartList, _appearanceIndex);
        }
    }
}
