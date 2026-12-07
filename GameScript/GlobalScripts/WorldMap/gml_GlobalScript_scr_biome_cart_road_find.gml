function scr_biome_cart_find_road(arg0, arg1, arg2)
{
    var _presetNameLength = string_length(arg0);
    var _presetDirection = string_char_at(arg0, _presetNameLength);
    var _presetRoadType = (_presetDirection == "h") ? 6915 : 6920;
    var _presetDirectionAlt = (_presetDirection == "v") ? "h" : "v";
    var _presetNameAlt = string_delete(arg0, _presetNameLength, 1) + _presetDirectionAlt;
    var _presetRoadTypeAlt = (_presetDirectionAlt == "h") ? 6915 : 6920;
    
    if (__asset_get_index(_presetNameAlt) == -1)
    {
        _presetNameAlt = "N/A";
        _presetDirectionAlt = "N/A";
        _presetRoadTypeAlt = -1;
    }
    
    ds_list_shuffle(arg1);
    var _roadsArray = scr_biome_cart_road_collect(_presetRoadType, arg1);
    
    if (array_length(_roadsArray) > 0)
    {
        with (_roadsArray[0])
            return [arg0, id, scr_round_cell(x), scr_round_cell(y)];
    }
    
    if (_presetNameAlt != "N/A")
    {
        _roadsArray = scr_biome_cart_road_collect(_presetRoadTypeAlt, arg1);
        
        if (array_length(_roadsArray) > 0)
        {
            with (_roadsArray[0])
                return [_presetNameAlt, id, scr_round_cell(x), scr_round_cell(y)];
        }
    }
    
    ds_list_shuffle(arg2);
    var _roomCenterX = room_width / 2;
    var _roomCenterY = room_height / 2;
    var _roadPresetName = "N/A";
    var _roadID = -4;
    var _roadDistance = 999999;
    var _roadsIterableArray = [arg0, scr_biome_cart_road_collect(_presetRoadType, arg2), _presetNameAlt, scr_biome_cart_road_collect(_presetRoadTypeAlt, arg2)];
    
    for (var _i = 0; _i < 4; _i += 2)
    {
        var _targetPresetName = _roadsIterableArray[_i];
        var _targetRoadsArray = _roadsIterableArray[_i + 1];
        var _targetRoadsArrayLength = array_length(_targetRoadsArray);
        
        if (_targetPresetName == "N/A")
            continue;
        
        for (var _r = 0; _r < _targetRoadsArrayLength; _r++)
        {
            var _targetRoadID = _targetRoadsArray[_r];
            
            with (_targetRoadID)
            {
                var _targetRoadX = x + (sprite_width / 2);
                var _targetRoadY = y + (sprite_height / 2);
                var _targetRoadDistance = point_distance(_roomCenterX, _roomCenterY, _targetRoadX, _targetRoadY);
                
                if (_targetRoadDistance < _roadDistance)
                {
                    _roadPresetName = _targetPresetName;
                    _roadID = _targetRoadID;
                    _roadDistance = _targetRoadDistance;
                }
            }
        }
    }
    
    if (_roadID != -4)
    {
        var _presetSizeArray = scr_preset_get_size(_roadPresetName, global.presets_map_encounter);
        var _presetWidth = _presetSizeArray[0];
        var _presetHeight = _presetSizeArray[1];
        
        with (_roadID)
        {
            if (object_is(object_index, 6915))
            {
                if (x <= 0)
                    return [_roadPresetName, id, scr_round_cell(x + sprite_width), scr_round_cell(y)];
                else if ((x + sprite_width) >= room_width)
                    return [_roadPresetName, id, scr_round_cell(x - _presetWidth), scr_round_cell(y)];
                else
                    return [_roadPresetName, id, scr_round_cell(x), scr_round_cell(y)];
            }
            else if (y <= 0)
            {
                return [_roadPresetName, id, scr_round_cell(x), scr_round_cell((y - sprite_yoffset) + sprite_height)];
            }
            else if (((y - sprite_yoffset) + sprite_height) >= room_height)
            {
                return [_roadPresetName, id, scr_round_cell(x), scr_round_cell(y - sprite_yoffset - _presetHeight)];
            }
            else
            {
                return [_roadPresetName, id, scr_round_cell(x), scr_round_cell(y)];
            }
        }
    }
    
    return ["N/A", -4, -1, -1];
}
