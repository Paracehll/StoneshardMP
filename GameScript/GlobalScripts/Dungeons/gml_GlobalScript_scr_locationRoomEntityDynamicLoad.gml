function scr_locationRoomEntityDynamicLoad(arg0, arg1, arg2, arg3 = [])
{
    var _entityScriptInstanceCreate = scr_locationRoomEntityScriptGetInstanceCreate(arg0);
    var _entityScriptSaveDataSet = scr_locationRoomEntityScriptGetSaveDataSet(arg0);
    var _dynamicTagsArray = ds_map_keys_to_array(arg1);
    var _dynamicTagsArrayLength = array_length(_dynamicTagsArray);
    
    for (var _i = 0; _i < _dynamicTagsArrayLength; _i++)
    {
        var _entityTag = _dynamicTagsArray[_i];
        
        if (scr_array_get_index(arg3, _entityTag) != -1)
            continue;
        
        var _entityTagList = ds_map_find_value(arg1, _entityTag);
        var _entityTagListSize = ds_list_size(_entityTagList);
        
        for (var _j = 0; _j < _entityTagListSize; _j++)
        {
            var _entityDataMap = ds_list_find_value(_entityTagList, _j);
            var _entityID = script_execute(_entityScriptInstanceCreate, _entityDataMap);
            
            with (_entityID)
            {
                scr_locationRoomEntityGenerateType(id, "dynamic");
                scr_locationRoomEntityGenerateTag(id, _entityTag);
                scr_locationRoomEntityGeneratePresetTag(id, arg2);
                roomEntityIsLoaded = true;
                script_execute(_entityScriptSaveDataSet, id, _entityDataMap);
            }
        }
    }
}
