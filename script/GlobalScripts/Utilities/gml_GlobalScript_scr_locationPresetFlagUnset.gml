function scr_locationPresetFlagUnset(arg0, arg1, arg2)
{
    var _locationDataMap = scr_locationGet(arg0);
    
    if (_locationDataMap != -1)
    {
        var _roomsTagsArray = ds_map_keys_to_array(_locationDataMap);
        var _roomsTagsArrayLength = array_length(_roomsTagsArray);
        
        for (var _i = 0; _i < _roomsTagsArrayLength; _i++)
            scr_locationRoomPresetFlagUnset(arg0, _roomsTagsArray[_i], arg1, arg2);
    }
}
