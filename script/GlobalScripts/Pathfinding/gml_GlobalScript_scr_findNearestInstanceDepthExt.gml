function scr_findNearestInstanceDepthExt(arg0, arg1, arg2, arg3, arg4 = [], arg5 = [])
{
    var _meetingList = global.instancesList;
    var _meetingListSize = instance_position_list(arg0, arg1, arg2, _meetingList, false);
    var _id = -4;
    
    if (_meetingListSize > 0)
    {
        var _instancesArray = scr_instancesArraySortDepth(scr_list_copy_to_array(_meetingList), true);
        var _instancesArrayLength = array_length(_instancesArray);
        
        for (var _i = 0; _i < _instancesArrayLength; _i++)
        {
            var _targetID = _instancesArray[_i];
            
            if (scr_array_get_index(arg4, _targetID) != -1)
                continue;
            
            if (instance_is_array(_targetID, arg5))
                continue;
            
            if (instance_is(_targetID, arg3))
                _id = _targetID;
            
            break;
        }
    }
    
    __dsDebuggerListClear(_meetingList);
    return _id;
}
