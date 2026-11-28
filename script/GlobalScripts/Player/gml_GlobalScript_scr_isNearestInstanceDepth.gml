function scr_isNearestInstanceDepth(arg0, arg1, arg2 = mouse_x, arg3 = mouse_y, arg4 = -4)
{
    var _instancesList = global.instancesList;
    var _instancesListSize = instance_position_list(arg2, arg3, arg1, _instancesList, false);
    var _isNearest = true;
    
    if (_instancesListSize)
    {
        var _instanceDepth = arg0.depth;
        var _excludedObjectsArray = (arg4 == -4) ? [] : scr_list_copy_to_array(arg4);
        
        for (var _i = 0; _i < _instancesListSize; _i++)
        {
            with (ds_list_find_value(_instancesList, _i))
            {
                if (_instanceDepth > depth && !object_is_array(object_index, _excludedObjectsArray))
                    _isNearest = false;
            }
            
            if (!_isNearest)
                break;
        }
        
        __dsDebuggerListClear(_instancesList);
    }
    
    return _isNearest;
}
