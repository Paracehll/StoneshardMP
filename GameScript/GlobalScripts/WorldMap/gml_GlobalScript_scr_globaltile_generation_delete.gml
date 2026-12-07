function scr_globaltile_generation_delete(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _generationDataMap = scr_globaltile_get("generationDataMap", arg1, arg2, -1, global.globaltile_lookup_save);
    
    if (_generationDataMap != -1)
        ds_map_delete(_generationDataMap, arg0);
}
