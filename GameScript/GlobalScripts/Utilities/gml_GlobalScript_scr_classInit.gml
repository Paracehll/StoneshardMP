function scr_classInit(arg0)
{
    var _classObjectName = object_get_name(global.player_class);
    var _classMap = ds_map_find_value(global.classesMap, _classObjectName);
    
    switch (arg0)
    {
        case "parameters":
            var _avatar = ds_map_find_value(_classMap, "avatar");
            var _nameKey = ds_map_find_value(_classMap, "nameKey");
            var _sexKey = ds_map_find_value(_classMap, "sexKey");
            var _raceKey = ds_map_find_value(_classMap, "raceKey");
            var _countryKey = ds_map_find_value(_classMap, "countryKey");
            var _classKey = ds_map_find_value(_classMap, "classKey");
            scr_atr_set_simple("playerClass", _classObjectName);
            scr_atr_set_simple("avatar", _avatar);
            scr_atr_set_simple("nameKey", _nameKey);
            scr_atr_set_simple("sexKey", _sexKey);
            scr_atr_set_simple("raceKey", _raceKey);
            scr_atr_set_simple("countryKey", _countryKey);
            scr_atr_set_simple("classKey", _classKey);
            scr_atr_set_simple("STR", ds_map_find_value(_classMap, "STR"));
            scr_atr_set_simple("AGL", ds_map_find_value(_classMap, "AGL"));
            scr_atr_set_simple("PRC", ds_map_find_value(_classMap, "PRC"));
            scr_atr_set_simple("Vitality", ds_map_find_value(_classMap, "Vitality"));
            scr_atr_set_simple("WIL", ds_map_find_value(_classMap, "WIL"));
            scr_atr_set_simple("Immunity", 50);
            break;
        
        case "text":
            var _nameKey = scr_atr("nameKey");
            var _sexKey = scr_atr("sexKey");
            var _raceKey = scr_atr("raceKey");
            var _countryKey = scr_atr("countryKey");
            var _classKey = scr_atr("classKey");
            var _avatar = __asset_get_index(scr_atr("avatar"));
            avatar = (_avatar == -1) ? 6785 : _avatar;
            name = ds_map_find_value_ext(global.char_name, _nameKey, "name[" + string(_nameKey) + "]");
            sex = ds_map_find_value_ext(global.sex_name, _sexKey, "sexName[" + string(_sexKey) + "]");
            race = ds_map_find_value_ext(global.race_name, _raceKey, "sexName[" + string(_sexKey) + "]");
            country = ds_map_find_value_ext(global.country_name, _countryKey, "countryName[" + string(_countryKey) + "]");
            class = ds_map_find_value_ext(global.class_name, _classKey, "className[" + string(_classKey) + "]");
            break;
        
        case "tiers":
            scr_skill_open_from_array(ds_map_find_value(_classMap, "tiersArray"));
            break;
        
        case "perks":
            var _perksList = ds_map_find_value(global.characterDataMap, "perksList");
            
            if (!global.is_load_game)
            {
                var _perksArray = ds_map_find_value(_classMap, "perksArray");
                
                if (!__is_undefined(_perksArray))
                {
                    var _perksArrayLength = array_length(_perksArray);
                    
                    for (var _i = 0; _i < _perksArrayLength; _i++)
                        ds_list_add(_perksList, _perksArray[_i]);
                }
            }
            
            if (!__is_undefined(_perksList))
            {
                var _perksListSize = ds_list_size(_perksList);
                
                for (var _i = 0; _i < _perksListSize; _i++)
                {
                    var _objectName = ds_list_find_value(_perksList, _i);
                    var _objectIndex = __asset_get_index(_objectName);
                    
                    if (_objectIndex == -1)
                        show_error_message("PERK CREATION ERROR", "Can't find perk object with name " + string(_objectName));
                    else
                        scr_playerPerkCreate(_objectIndex);
                }
            }
            
            break;
    }
}
