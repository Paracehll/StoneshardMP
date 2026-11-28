function scr_caravanAppearanceSet(arg0, arg1)
{
    var _appearancesPartDataMap = scr_caravanAppearancesPartDataGet(arg0, true);
    
    if (_appearancesPartDataMap != -1)
    {
        var _appearancesPartList = ds_map_find_value_ext(_appearancesPartDataMap, "appearancesList", -1);
        
        if (_appearancesPartList != -1)
        {
            if (ds_list_find_index(_appearancesPartList, arg1) != -1)
                ds_map_set(_appearancesPartDataMap, "active", arg1);
        }
    }
}
