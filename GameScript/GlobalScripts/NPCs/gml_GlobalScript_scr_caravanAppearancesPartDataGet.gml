function scr_caravanAppearancesPartDataGet(arg0, arg1 = false)
{
    var _appearancesPartDataMap = ds_map_find_value_ext(global.caravanAppearancesMap, arg0, -1);
    
    if (_appearancesPartDataMap == -1 && arg1)
    {
        _appearancesPartDataMap = __dsDebuggerMapCreate();
        ds_map_set(_appearancesPartDataMap, "active", "blank");
        ds_map_add_list(_appearancesPartDataMap, "appearancesList", __dsDebuggerListCreate());
        ds_list_add(ds_map_find_value(_appearancesPartDataMap, "appearancesList"), "blank");
        ds_map_add_map(global.caravanAppearancesMap, arg0, _appearancesPartDataMap);
    }
    
    return _appearancesPartDataMap;
}
