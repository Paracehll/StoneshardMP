function scr_settlementSituationEconomicTiersSet(arg0, arg1, arg2)
{
    var _economicTiersDataMap = ds_map_find_value_ext(arg0, "economicTiersDataMap", -1);
    
    if (_economicTiersDataMap == -1)
    {
        _economicTiersDataMap = __dsDebuggerMapCreate();
        ds_map_add(_economicTiersDataMap, "chance", 0);
        ds_map_add_list(_economicTiersDataMap, "economicKeysList", __dsDebuggerListCreate());
        ds_map_add_map(arg0, "economicTiersDataMap", _economicTiersDataMap);
    }
    
    ds_map_set(_economicTiersDataMap, "chance", arg1);
    var _economicKeysArrayLength = array_length(arg2);
    var _economicKeysList = ds_map_find_value(_economicTiersDataMap, "economicKeysList");
    __dsDebuggerListClear(_economicKeysList);
    
    for (var _i = 0; _i < _economicKeysArrayLength; _i++)
        ds_list_add(_economicKeysList, arg2[_i]);
}
