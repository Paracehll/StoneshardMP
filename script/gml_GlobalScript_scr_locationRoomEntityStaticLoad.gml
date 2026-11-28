function scr_locationRoomEntityStaticLoad(arg0, arg1, arg2, arg3 = [])
{
    var _entityScriptSaveDataSet = scr_locationRoomEntityScriptGetSaveDataSet(arg0);
    var _entityScriptInstanceDestroy = scr_locationRoomEntityScriptGetInstanceDestroy(arg0);
    var _staticInstancesTagsArray = ds_map_keys_to_array(arg1);
    var _staticInstancesTagsArrayLength = array_length(_staticInstancesTagsArray);
    var _staticHashesList = __dsDebuggerListCreate();
    
    for (var _i = 0; _i < _staticInstancesTagsArrayLength; _i++)
    {
        var _entityTag = _staticInstancesTagsArray[_i];
        
        if (scr_array_get_index(arg3, _entityTag) != -1)
            continue;
        
        var _instancesTagList = ds_map_find_value(arg1, _entityTag);
        var _instancesTagListSize = ds_list_size(_instancesTagList);
        var _dataTagList = ds_map_find_value_ext(arg2, _entityTag, -1);
        
        if (_dataTagList == -1)
        {
            for (var _j = 0; _j < _instancesTagListSize; _j++)
            {
                with (ds_list_find_value(_instancesTagList, _j))
                {
                    if (roomEntityIsDestroyable)
                        script_execute(_entityScriptInstanceDestroy, id);
                }
            }
        }
        else
        {
            scr_locationRoomEntityHashListGenerate(_staticHashesList, _dataTagList);
            
            for (var _j = 0; _j < _instancesTagListSize; _j++)
            {
                with (ds_list_find_value(_instancesTagList, _j))
                {
                    var _entityIndex = ds_list_find_index(_staticHashesList, roomEntityHash);
                    roomEntityIsLoaded = true;
                    
                    if (_entityIndex == -1)
                    {
                        if (roomEntityIsDestroyable)
                            script_execute(_entityScriptInstanceDestroy, id);
                    }
                    else
                    {
                        script_execute(_entityScriptSaveDataSet, id, ds_list_find_value(_dataTagList, _entityIndex));
                    }
                }
            }
        }
    }
    
    _staticHashesList = __dsDebuggerListDestroy(_staticHashesList);
}
