function scr_caravanRoomEntitySaveDataDelete(arg0)
{
    var _upgradeDataMap = ds_map_find_value_ext(global.caravanRoomMap, arg0, -1);
    
    if (_upgradeDataMap != -1)
    {
        __dsDebuggerMapDestroy(_upgradeDataMap);
        ds_map_delete(global.caravanRoomMap, arg0);
    }
}
