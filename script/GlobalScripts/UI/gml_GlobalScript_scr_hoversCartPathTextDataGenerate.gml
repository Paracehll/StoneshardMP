function scr_hoversCartPathTextDataGenerate(arg0, arg1, arg2 = "N/A")
{
    var _textDataArray = [];
    var _parametersTextArray = [];
    
    if (arg2 == "N/A")
        array_push(_textDataArray, "N/A");
    else
        array_push(_textDataArray, ds_map_find_value_ext(global.caravan_travel_text, arg2, "N/A"));
    
    array_push(_textDataArray, _parametersTextArray);
    
    with (arg0)
    {
        if (getTilesCount() > 0)
        {
            switch (type)
            {
                case 0:
                    if (arg2 == "N/A" || arg2 == "unavailableFodder")
                    {
                        var _movementPrice = getPrice();
                        var _movementPriceString = string(_movementPrice);
                        var _color = (arg2 == "N/A") ? 16777215 : make_colour_rgb(158, 27, 49);
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "price", "N/A"), _movementPriceString, _color, 2857);
                    }
                    
                    if (arg2 == "N/A")
                    {
                        var _dispatchTime = scr_caravanSettingsGetDispatchTime(getTileX(tilesCount - 1), getTileY(tilesCount - 1)) * 60;
                        var _dispatchTimeString = scr_timeFormat(_dispatchTime);
                        var _movementTime = getTime();
                        var _movementTimeString = scr_timeFormat(_movementTime);
                        var _campingTime = scr_caravanSettingsGetCampingTime(getTileX(tilesCount - 1), getTileY(tilesCount - 1)) * 60;
                        var _campingTimeString = scr_timeFormat(_campingTime);
                        
                        if (_dispatchTimeString == "")
                            _dispatchTimeString = ds_list_find_value(global.other_hover, 84);
                        
                        if (_movementTimeString == "")
                            _movementTimeString = ds_list_find_value(global.other_hover, 84);
                        
                        if (_campingTimeString == "")
                            _campingTimeString = ds_list_find_value(global.other_hover, 84);
                        
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "dispatch", "N/A"), _dispatchTimeString, 16777215, -1);
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "time", "N/A"), _movementTimeString, 16777215, -1);
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "camping", "N/A"), _campingTimeString, 16777215, -1);
                    }
                    
                    break;
                
                case 1:
                    if (arg2 == "N/A" || arg2 == "unavailableGold")
                    {
                        var _movementPrice = getPrice();
                        var _movementPriceString = string(_movementPrice);
                        var _color = (arg2 == "N/A") ? 16777215 : make_colour_rgb(158, 27, 49);
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "price", "N/A"), _movementPriceString, _color, 7115);
                    }
                    
                    if (arg2 == "N/A")
                    {
                        var _movementTime = getTime();
                        var _movementTimeString = scr_timeFormat(_movementTime);
                        
                        if (_movementTimeString == "")
                            _movementTimeString = ds_list_find_value(global.other_hover, 84);
                        
                        array_push(_parametersTextArray, ds_map_find_value_ext(global.caravan_travel_text, "time", "N/A"), _movementTimeString, 16777215, -1);
                    }
                    
                    break;
            }
        }
    }
    
    return _textDataArray;
}
