function scr_classCreate(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14 = -4, arg15 = false)
{
    var _classMap = __dsDebuggerMapCreate();
    var _objectName = object_get_name(arg0);
    
    if (ds_map_empty(global.classesMap))
    {
        ds_map_add(global.classesMap, "orderArray", [_objectName]);
    }
    else
    {
        var _orderArray = ds_map_find_value(global.classesMap, "orderArray");
        var _orderArrayLength = array_length(_orderArray);
        _orderArray[_orderArrayLength] = _objectName;
        ds_map_set(global.classesMap, "orderArray", _orderArray);
    }
    
    ds_map_add(_classMap, "avatar", sprite_get_name(arg1));
    ds_map_add(_classMap, "nameKey", arg2);
    ds_map_add(_classMap, "sexKey", arg3);
    ds_map_add(_classMap, "raceKey", arg4);
    ds_map_add(_classMap, "countryKey", arg5);
    ds_map_add(_classMap, "classKey", arg6);
    ds_map_add(_classMap, "STR", arg7);
    ds_map_add(_classMap, "AGL", arg8);
    ds_map_add(_classMap, "PRC", arg9);
    ds_map_add(_classMap, "Vitality", arg10);
    ds_map_add(_classMap, "WIL", arg11);
    ds_map_add(_classMap, "tiersArray", arg12);
    
    if (is_array(arg13))
    {
        var _perksArrayLength = array_length(arg13);
        
        for (var i = 0; i < _perksArrayLength; i++)
            arg13[i] = object_get_name(arg13[i]);
        
        ds_map_add(_classMap, "perksArray", arg13);
    }
    
    ds_map_add(_classMap, "dlc", arg14);
    ds_map_add(_classMap, "dlcRequired", arg15);
    ds_map_add_map(global.classesMap, _objectName, _classMap);
}
