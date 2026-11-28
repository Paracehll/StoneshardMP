var _loot_array_length = array_length(loot_array);

if (_loot_array_length > 0)
{
    var _colorsNamesArray = false;
    var _colorsNamesArrayIndex = 0;
    
    for (var _i = 0; _i < _loot_array_length; _i++)
    {
        if (instance_exists(loot_array[_i]))
        {
            _colorsNamesArray[_colorsNamesArrayIndex][0] = scr_actionsLogGetItemColorTag(scr_loot_color(loot_array[_i]));
            _colorsNamesArray[_colorsNamesArrayIndex][1] = scr_loot_name(loot_array[_i]);
            _colorsNamesArrayIndex++;
        }
    }
    
    if (name != "")
    {
        if (is_array(_colorsNamesArray))
            scr_actionsLogItems("containerDropItems", [scr_actionsLogGetName(id)], _colorsNamesArray);
        else
            __show_debug_message("[LOOT COLLECTOR] Drop instances don't exist");
    }
}

instance_destroy();
