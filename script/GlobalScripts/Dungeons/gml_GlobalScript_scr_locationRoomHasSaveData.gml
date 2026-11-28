function scr_locationRoomHasSaveData(arg0, arg1)
{
    var _hasSaveData = false;
    var _roomDataMap = scr_locationRoomGet(arg0, arg1, false);
    
    if (_roomDataMap != -1)
    {
        var _presetsTagsArray = ds_map_keys_to_array(_roomDataMap);
        var _presetsTagsArrayLength = array_length(_presetsTagsArray);
        
        for (var _i = 0; _i < _presetsTagsArrayLength; _i++)
        {
            if (scr_locationRoomPresetHasSaveData(arg0, arg1, _presetsTagsArray[_i]))
            {
                _hasSaveData = true;
                break;
            }
        }
    }
    
    return _hasSaveData;
}
