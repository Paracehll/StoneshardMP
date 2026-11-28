function scr_globaltile_generation_set(arg0, arg1, arg2 = global.playerGridX, arg3 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _generationDataMap = scr_globaltile_get("generationDataMap", arg2, arg3, -1, global.globaltile_lookup_save);
    
    if (_generationDataMap == -1)
    {
        _generationDataMap = __dsDebuggerMapCreate();
        scr_globaltile_set_map("generationDataMap", _generationDataMap, arg2, arg3);
    }
    
    ds_map_set(_generationDataMap, arg0, arg1);
}
