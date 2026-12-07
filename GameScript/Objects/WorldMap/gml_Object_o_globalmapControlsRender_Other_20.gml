event_inherited();
__dsDebuggerListClear(textMapsList);
textMapsListSize = 0;
var _buttonsTextArray = ["[" + scr_colorTextStringKeys(25, "~lg~") + "] - " + ds_list_find_value(global.button_hover, 106), "[" + scr_colorTextStringKeys(27, "~lg~") + "] - " + ds_list_find_value(global.button_hover, 107), "[" + scr_colorTextStringKeys(30, "~lg~") + "] - " + ds_list_find_value(global.button_hover, 108), "[" + scr_colorTextStringKeys(28, "~lg~") + "] - " + ds_list_find_value(global.button_hover, 109)];
var _buttonsTextArrayLength = array_length(_buttonsTextArray);
var _spaceWidth = spaceWidth * surfaceScale;

with (guiParent)
{
    if (mapInteractiveState != 0)
    {
        array_delete(_buttonsTextArray, 1, 1);
        _buttonsTextArrayLength--;
    }
}

for (var _i = 0; _i < _buttonsTextArrayLength; _i++)
{
    var _map = __dsDebuggerMapCreate();
    scr_colorTextCreate(_map, _buttonsTextArray[_i], 16777215, 1000, textScale);
    contentWidth += (ds_map_find_value(_map, "width") + (((_i + 1) != _buttonsTextArrayLength) * _spaceWidth));
    contentHeight = ds_map_find_value(_map, "height");
    ds_list_add(textMapsList, _map);
    ds_list_mark_as_map(textMapsList, _i);
}

textMapsListSize = _buttonsTextArrayLength;
