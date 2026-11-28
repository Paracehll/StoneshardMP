if (disabled)
{
    avatarSprite = 6785;
    name = ds_list_find_value(global.button_hover, 75);
    class = ds_map_find_value(global.class_name, "placeholder");
}
else
{
    var _classMap = ds_map_find_value(global.classesMap, objectKey);
    var _nameKey = ds_map_find_value(_classMap, "nameKey");
    var _sexKey = ds_map_find_value(_classMap, "sexKey");
    var _raceKey = ds_map_find_value(_classMap, "raceKey");
    var _countryKey = ds_map_find_value(_classMap, "countryKey");
    var _classKey = ds_map_find_value(_classMap, "classKey");
    var _avatar = __asset_get_index(ds_map_find_value(_classMap, "avatar"));
    dlc = ds_map_find_value(_classMap, "dlc");
    dlcRequired = ds_map_find_value(_classMap, "dlcRequired");
    avatarSprite = (_avatar == -1) ? 6785 : _avatar;
    
    if (dlc != -4)
    {
        dlcIcon = scr_guiCreateInteractive(guiParent, 5861, depth - 1, 94, 40);
        
        with (dlcIcon)
        {
            sprite_index = s_dlc;
            title = ds_list_find_value_ext(global.button_hover, 137, "N/A");
            description = ds_list_find_value_ext(global.button_hover, 138, "N/A");
        }
    }
    
    raceIcon = scr_guiCreateInteractive(guiParent, 5861, depth - 1, 107, 40, 0);
    sexIcon = scr_guiCreateInteractive(guiParent, 5861, depth - 1, 119, 40, 0);
    
    with (raceIcon)
    {
        sprite_index = __asset_get_index("s_country_" + _countryKey);
        var _raceName = ds_map_find_value_ext(global.race_name, _raceKey, "raceName[" + string(_raceKey) + "]");
        var _countryName = ds_map_find_value_ext(global.country_name, _countryKey, "countryName[" + string(_raceKey) + "]");
        title = _raceName + scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openRoundBracket") + _countryName + scr_actionsLogGetSymbol("closeRoundBracket");
        description = ds_map_find_value_ext(global.country_desc, _countryKey, "countryDescription[" + string(_countryKey) + "]");
    }
    
    with (sexIcon)
    {
        sprite_index = __asset_get_index("s_sex_" + _sexKey);
        title = ds_map_find_value_ext(global.sex_name, _sexKey, "sexName[" + string(_sexKey) + "]");
        description = ds_map_find_value_ext(global.sex_desc, _sexKey, "sexDescription[" + string(_sexKey) + "]");
    }
    
    name = ds_map_find_value_ext(global.char_name, _nameKey, "name[" + string(_nameKey) + "]");
    description = ds_map_find_value_ext(global.char_desc, _nameKey, "charDescription[" + string(_nameKey) + "]");
    class = ds_map_find_value_ext(global.class_name, _classKey, "className[" + string(_classKey) + "]");
    classObject = __asset_get_index(objectKey);
    attributeValuesArray = [ds_map_find_value(_classMap, "STR"), ds_map_find_value(_classMap, "AGL"), ds_map_find_value(_classMap, "PRC"), ds_map_find_value(_classMap, "Vitality"), ds_map_find_value(_classMap, "WIL")];
    var _tiersArray = ds_map_find_value(_classMap, "tiersArray");
    var _tiersArrayLength = array_length(_tiersArray);
    
    for (var _i = 0; _i < _tiersArrayLength; _i++)
    {
        var _tierKey = _tiersArray[_i][0];
        tiersNamesArray[_i] = ds_map_find_value_ext(global.tier_name, _tierKey, "tierName[" + string(_tierKey) + "]");
    }
    
    var _perksArray = ds_map_find_value(_classMap, "perksArray");
    
    if (!__is_undefined(_perksArray))
    {
        var _perksArrayLength = array_length(_perksArray);
        
        for (var _i = 0; _i < _perksArrayLength; _i++)
            perksTextArray[_i] = scr_perkGetText(_perksArray[_i]);
    }
}

nameHeight = scr_stringGetHeightExt(name, textAreaWidth - (textAreaSpace * 2), global.f_digits);
classHeight = scr_stringGetHeight(class);
