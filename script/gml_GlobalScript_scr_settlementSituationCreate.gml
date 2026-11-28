function scr_settlementSituationCreate(arg0)
{
    var _situationDataMap = __dsDebuggerMapCreate();
    ds_map_set(_situationDataMap, "discovered", false);
    ds_map_set(_situationDataMap, "key", arg0);
    return _situationDataMap;
}
