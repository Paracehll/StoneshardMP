function scr_caravanAppearanceGet(arg0)
{
    if (0 || global.playerGridX == -4)
        return "blank";
    
    var _appearancesPartDataMap = scr_caravanAppearancesPartDataGet(arg0);
    return (_appearancesPartDataMap == -1) ? "blank" : ds_map_find_value(_appearancesPartDataMap, "active");
}
