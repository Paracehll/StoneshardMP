function scr_locationRoomFlagsReset(arg0, arg1, arg2 = false)
{
    var _roomDataMap = scr_locationRoomGet(arg0, arg1, arg2);
    
    if (_roomDataMap != -1)
    {
        var _presetsTagsArray = ds_map_keys_to_array(_roomDataMap);
        var _presetsTagsArrayLength = array_length(_presetsTagsArray);
        
        for (var _i = 0; _i < _presetsTagsArrayLength; _i++)
            scr_locationRoomPresetFlagsReset(arg0, arg1, _presetsTagsArray[_i]);
    }
}
