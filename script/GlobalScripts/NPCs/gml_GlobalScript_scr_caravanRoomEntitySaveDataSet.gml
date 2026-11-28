function scr_caravanRoomEntitySaveDataSet(arg0, arg1)
{
    var _upgradeDataMapPrevious = ds_map_find_value_ext(global.caravanRoomMap, arg0, -1);
    
    if (_upgradeDataMapPrevious != -1)
    {
        _upgradeDataMapPrevious = __dsDebuggerMapDestroy(_upgradeDataMapPrevious);
        ds_map_delete(global.caravanRoomMap, arg0);
    }
    
    ds_map_add_map(global.caravanRoomMap, arg0, arg1);
}
