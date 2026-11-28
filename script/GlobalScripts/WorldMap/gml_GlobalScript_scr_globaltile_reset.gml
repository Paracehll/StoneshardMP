function scr_globaltile_reset(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (variable_global_exists("__smh_scr_globaltile_reset"))
    {
        if (global.__smh_scr_globaltile_reset)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_reset", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = -4;
    
    if (arg3 == undefined)
        arg3 = "N/A";
    
    if (arg4 == undefined)
        arg4 = true;
    
    if (arg5 == undefined)
        arg5 = false;
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    var _locationSeed = scr_globaltile_seed_get("seed", arg0, arg1);
    
    if (arg4)
    {
        scr_globaltile_location_reset(arg0, arg1);
        scr_globaltile_delete_tile(arg0, arg1);
        
        if (!arg5 && _locationSeed != -1)
            scr_globaltile_set("seed", _locationSeed, arg0, arg1);
    }
    
    if (arg2 != -4)
    {
        scr_globaltile_set("room_type", room_get_name(arg2), arg0, arg1);
        scr_locationRoomDelete(_locationTag, scr_locationRoomGenerateTagGlobal());
    }
    
    if (arg3 != "N/A")
        scr_globaltile_set("DescriptionKey", arg3, arg0, arg1);
    
    scr_globaltile_timestamp_clear(arg0, arg1);
    var _floors = scr_globaltile_dungeon_get("dungeon_amountFloors", arg0, arg1);
    
    for (var _f = 1; _f <= _floors; _f++)
    {
        var _roomTag = scr_locationRoomGenerateTagDungeon(_f);
        var _fogTag = scr_fogGenerateTag(_locationTag, _roomTag);
        scr_locationRoomDelete(_locationTag, _roomTag);
        
        if (ds_map_exists(global.locationsFogDataMap, _fogTag))
            ds_map_delete(global.locationsFogDataMap, _fogTag);
    }
    
    scr_locationFlagSet(_locationTag, 1);
    scr_locationFlagSet(_locationTag, 2);
    scr_locationFlagSet(_locationTag, 4);
    scr_locationFlagSet(_locationTag, 16);
    scr_locationFlagSet(_locationTag, 2048);
    scr_locationFlagSet(_locationTag, 4096);
    scr_locationFlagSet(_locationTag, 8192);
    scr_locationTriggerRespawnBase(arg0, arg1);
    scr_locationTriggerRespawnGrow(arg0, arg1);
    scr_locationTriggerRespawnContainers(arg0, arg1);
}
