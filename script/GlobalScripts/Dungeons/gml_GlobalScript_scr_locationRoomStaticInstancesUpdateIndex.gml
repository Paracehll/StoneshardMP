function scr_locationRoomStaticInstancesUpdateIndex(arg0, arg1, arg2)
{
    __dsDebuggerMapClear(arg0);
    var _entityScriptInstanceGet = scr_locationRoomEntityScriptGetInstanceGet(arg1);
    var _entityScriptInstanceGetHash = scr_locationRoomEntityScriptGetInstanceGetHash(arg1);
    var _entityInstancesArray = script_execute(_entityScriptInstanceGet, "static", "N/A", arg2);
    var _entityInstancesArrayLength = array_length(_entityInstancesArray);
    _entityInstancesArray = scr_instancesArraySortID(_entityInstancesArray);
    
    for (var _i = 0; _i < _entityInstancesArrayLength; _i++)
    {
        with (_entityInstancesArray[_i])
        {
            var _entityInstancesTagList = ds_map_find_value_ext(arg0, roomEntityTag, -1);
            
            if (_entityInstancesTagList == -1)
            {
                _entityInstancesTagList = __dsDebuggerListCreate();
                ds_map_add_list(arg0, roomEntityTag, _entityInstancesTagList);
            }
            
            scr_locationRoomEntityGenerateHash(id, script_execute(_entityScriptInstanceGetHash, id));
            scr_locationRoomEntityGenerateType(id, "static");
            ds_list_add(_entityInstancesTagList, id);
        }
    }
}
