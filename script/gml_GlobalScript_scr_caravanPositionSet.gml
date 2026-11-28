function scr_caravanPositionSet(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_caravanPositionSet"))
    {
        if (global.__smh_scr_caravanPositionSet)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_caravanPositionSet", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    var _roomTag = scr_locationRoomGenerateTagGlobal();
    var _caravanPreviousGridX = scr_caravanPositionGetX();
    var _caravanPreviousGridY = scr_caravanPositionGetY();
    ds_map_set(global.caravanDataMap, "gridX", -1);
    ds_map_set(global.caravanDataMap, "gridY", -1);
    
    if (_caravanPreviousGridX != -1 && _caravanPreviousGridY != -1)
    {
        var _timestamp = scr_timeGetTimestamp();
        scr_globaltile_timestamp_set("baseRespawn", _timestamp, _caravanPreviousGridX, _caravanPreviousGridY);
        scr_globaltile_timestamp_set("growRespawn", _timestamp, _caravanPreviousGridX, _caravanPreviousGridY);
        scr_globaltile_timestamp_set("containersCrimeRespawn", _timestamp, _caravanPreviousGridX, _caravanPreviousGridY);
        scr_globaltile_set("caravanRemains", true, _caravanPreviousGridX, _caravanPreviousGridY);
    }
    
    if (!scr_locationRoomExists(_locationTag, _roomTag))
        scr_locationRoomFlagsReset(_locationTag, _roomTag, true);
    
    scr_globaltile_reset(arg0, arg1);
    ds_map_set(global.caravanDataMap, "gridX", arg0);
    ds_map_set(global.caravanDataMap, "gridY", arg1);
    scr_caravanDeliveryReset();
    return true;
}
