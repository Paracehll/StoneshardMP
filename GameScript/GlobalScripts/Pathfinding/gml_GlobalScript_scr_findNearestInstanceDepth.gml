function scr_findNearestInstanceDepth(arg0, arg1 = mouse_x, arg2 = mouse_y)
{
    var _instancesList = global.instancesList;
    var _instancesListSize = instance_position_list(arg1, arg2, arg0, _instancesList, false);
    var _instance = -4;
    var _instanceDepth = -1;
    
    if (_instancesListSize)
    {
        _instance = ds_list_find_value(_instancesList, 0);
        _instanceDepth = _instance.depth;
        
        for (var _i = 1; _i < _instancesListSize; _i++)
        {
            with (ds_list_find_value(_instancesList, _i))
            {
                if (_instanceDepth > depth)
                {
                    _instance = id;
                    _instanceDepth = depth;
                }
            }
        }
        
        __dsDebuggerListClear(_instancesList);
    }
    
    return _instance;
}
