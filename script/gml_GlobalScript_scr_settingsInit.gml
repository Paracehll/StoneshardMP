function scr_settingsInit()
{
    var _settingsTabsArray = [6790, 6792, 6791, 6793];
    array_push(_settingsTabsArray, 9692);
    var _settingsTabsArrayLength = array_length(_settingsTabsArray);
    
    for (var _i = 0; _i < _settingsTabsArrayLength; _i++)
        event_perform_object(_settingsTabsArray[_i], ev_other, ev_user3);
}
