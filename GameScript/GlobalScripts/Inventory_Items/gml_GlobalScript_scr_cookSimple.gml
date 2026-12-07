function scr_cookSimple()
{
    var _rawObjectsArray = [4915, 4935, 4928, 5024, 5017, 5021, 5027, 4942, 4906, 4920, 4912, 4925, 5010, 5030, 659, 1667, 9425, 1495, 4788, 7667, 1912, 4865, 862, 2069, 3066, 2874, 3263, 9547, 6691, 680, 1932];
    var _cookedObjectsArray = [4914, 4932, 4927, 5025, 5018, 5022, 5028, 4940, 4907, 4919, 4911, 4924, 5012, 5031, 5201, 9571, 7859, 9648, 4476, 7034, 3981, 9556, 1885, 1761, 4716, 6841, 1019, 9014, 743, 1452, 8822];
    var _rawObjectsArrayLength = array_length(_rawObjectsArray);
    var _colorsNamesArray = false;
    var _colorsNamesArrayIndex = 0;
    
    for (var _i = 0; _i < _rawObjectsArrayLength; _i++)
    {
        var _rawObject = _rawObjectsArray[_i];
        
        with (_rawObject)
        {
            if (owner == o_craftingFoodMenu.id)
            {
                _colorsNamesArray[_colorsNamesArrayIndex][0] = "~lg~";
                _colorsNamesArray[_colorsNamesArrayIndex][1] = scr_actionsLogGetName(id, "N/A", -1, "N/A", false);
                _colorsNamesArrayIndex++;
                scr_inventory_change_item(_cookedObjectsArray[_i]);
            }
        }
    }
    
    if (is_array(_colorsNamesArray))
    {
        var _space = scr_actionsLogGetSpace();
        var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
        var _dot = scr_actionsLogGetSymbol("dot");
        global.actionsLogBuffer = scr_actionsLogArrayPattern(_commaEnum + _space, _space, _dot, _colorsNamesArray);
        scr_actionsLog("cook", [scr_actionsLogGetName(5376)]);
        audio_play_sound(choose(snd_cooking_1, snd_cooking_2), 4, 0);
    }
}
