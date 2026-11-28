function scr_actionsLogVillageRepUpdate(arg0, arg1, arg2, arg3, arg4)
{
    var _locationIndex = ds_map_find_value_ext(global.contracts_village_key_index, arg0, -1);
    var _locationName = ds_list_find_value_ext(global.contracts_village, _locationIndex, "N/A");
    _locationName = scr_colorTextStringColorTagApply(_locationName, "~w~");
    scr_actionsLog((arg2 > arg1) ? "repVillageUp" : "repVillageDown", [_locationName]);
    
    if (arg3 != arg4)
        scr_actionsLog("repVillageTier", [_locationName, scr_actionsLogGetSymbol("openQuote") + scr_actionsLogGetWord(arg4) + scr_actionsLogGetSymbol("closeQuote")]);
}
