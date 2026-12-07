function scr_saveMenuSaveCreate(arg0, arg1)
{
    var _saveMap = scr_slotSaveMapLoad(arg0, arg1);
    var _saveType = scr_slotSaveGetType(arg1);
    var _space = scr_actionsLogGetSpace();
    var _valid = ds_map_find_value(_saveMap, "valid");
    var _avatarSprite = __asset_get_index(ds_map_find_value(_saveMap, "avatar"));
    var _locationTitleKey = ds_map_find_value_ext(_saveMap, "locationTitleKey", "N/A");
    var _wipeVersion = ds_map_find_value_ext(_saveMap, "wipeVersion", global.slotsWipeVersionInit);
    var _compiler = ds_map_find_value_ext(_saveMap, "compiler", global.slotsCompilerInit);
    var _dateTime = ds_map_find_value(_saveMap, "dateTime");
    var _locationTitle = ds_map_find_value_ext(global.location_titles, _locationTitleKey, _locationTitleKey);
    var _dateTimeString = (_dateTime == -4) ? "N/A" : (date_date_string(_dateTime) + " - " + date_time_string(_dateTime));
    var _save = scr_guiCreateContainer(id, 4745, depth - 1, 2, 0);
    
    with (_save)
    {
        saveType = _saveType;
        
        if (saveType == 1)
            title = ds_list_find_value(global.button_hover, 94) + _space + string_digits(arg1);
        else if (saveType == 0)
            title = ds_list_find_value(global.button_hover, 95) + _space + string_digits(arg1);
        else
            title = ds_list_find_value(global.button_hover, 111);
        
        avatarSprite = _avatarSprite;
        location = _locationTitle;
        dateTime = _dateTimeString;
        valid = _valid;
        wipeVersion = _wipeVersion;
        compiler = _compiler;
        slotDirName = arg0;
        saveDirName = arg1;
        event_user(15);
    }
    
    _saveMap = __dsDebuggerMapDestroy(_saveMap);
    return _save;
}
