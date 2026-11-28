function scr_locationRoomEntityDynamicSave(arg0, arg1, arg2, arg3 = [])
{
    var _entityScriptInstanceGet = scr_locationRoomEntityScriptGetInstanceGet(arg0);
    var _entityScriptSaveDataGet = scr_locationRoomEntityScriptGetSaveDataGet(arg0);
    var _instancesArray = script_execute(_entityScriptInstanceGet, "dynamic", "N/A", arg2);
    var _instancesArrayLength = array_length(_instancesArray);
    
    for (var _i = 0; _i < _instancesArrayLength; _i++)
    {
        with (_instancesArray[_i])
        {
            if (!roomEntityIsSavable || scr_array_get_index(arg3, roomEntityTag) != -1)
                continue;
            
            var _entityTagList = ds_map_find_value_ext(arg1, roomEntityTag, -1);
            
            if (_entityTagList == -1)
            {
                _entityTagList = __dsDebuggerListCreate();
                ds_map_add_list(arg1, roomEntityTag, _entityTagList);
            }
            
            ds_list_add(_entityTagList, script_execute(_entityScriptSaveDataGet, id));
            ds_list_mark_as_map(_entityTagList, ds_list_size(_entityTagList) - 1);
        }
    }
}
