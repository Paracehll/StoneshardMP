event_inherited();
var _displaysDataArray = scr_cameraDisplaysData();
var _displaysDataArrayLength = array_length(_displaysDataArray);
var _space = scr_actionsLogGetSpace();

for (var _i = 0; _i < _displaysDataArrayLength; _i++)
{
    var _displayDataString = scr_cameraDisplayDataToString(_displaysDataArray[_i]);
    ds_list_add(optionsNamesList, ds_list_find_value(global.button_hover, 125) + _space + string(_i));
    ds_list_add(optionsValuesList, _displayDataString);
}

optionIndex = ds_list_find_index(optionsValuesList, global.display);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.display = ds_list_find_value(optionsValuesList, 0);
}

ds_list_set(optionsNamesList, optionIndex, ds_list_find_value(optionsNamesList, optionIndex) + (_space + scr_actionsLogGetSymbol("openRoundBracket") + ds_list_find_value(global.button_hover, 126) + scr_actionsLogGetSymbol("closeRoundBracket")));
