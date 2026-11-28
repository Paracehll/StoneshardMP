scr_guiContainerChildrenDestroy(othersContainer);
scr_guiContainerChildrenDestroy(paramsContainer);
event_user(event);

switch (event)
{
    case 0:
        paramsWidth = 265;
        paramsContainerOffsetLeft = 0;
        event_user(15);
        break;
    
    case 1:
        scr_guiCreateContainer(othersContainer, 5880, depth - 1, -1, -1);
        paramsWidth = 105;
        paramsContainerOffsetLeft = 160;
        event_user(15);
        break;
    
    case 2:
        paramsWidth = 265;
        paramsContainerOffsetLeft = 0;
        event_user(15);
        var _perksList = scr_atr("perksList");
        var _perksListSize = ds_list_size(_perksList);
        
        for (var _i = 0; _i < _perksListSize; _i++)
        {
            var _perkTextArray = scr_perkGetText(ds_list_find_value(_perksList, _i));
            var _perkName = _perkTextArray[0];
            var _perkDescription = _perkTextArray[1];
            
            with (scr_guiCreateInteractive(paramsContainer, 5877, depth - 1))
            {
                drawHeader = false;
                image_xscale = other.paramsWidth;
                hoverPlacementsArray = [2, 1, 18, 0];
                text = _perkName;
                simpleHoverText = _perkDescription;
                scr_guiSizeUpdate(id, image_xscale, image_yscale);
            }
        }
        
        break;
    
    case 3:
        scr_guiContainerSpaceUpdate(paramsContainer, 0, 0, 0, 0);
        scr_guiLayoutOffsetUpdate(paramsContainer, 0, 0);
        
        with (scr_guiCreateContainer(paramsContainer, 5866, depth - 1))
        {
            var _nameKey = scr_atr("nameKey");
            var _classKey = scr_atr("classKey");
            var _raceKey = scr_atr("raceKey");
            var _countryKey = scr_atr("countryKey");
            var _raceName = ds_map_find_value_ext(global.race_name, _raceKey, "raceName[" + string(_raceKey) + "]");
            var _countryName = ds_map_find_value_ext(global.country_name, _countryKey, "countryName[" + string(_countryKey) + "]");
            contentSpaceX = 2;
            contentSpaceY = 2;
            drawAreaWidth = other.guiWidth;
            drawAreaHeight = other.guiHeight;
            classHeader = ds_map_find_value_ext(global.class_name, _classKey, "className[" + string(_classKey) + "]");
            classHeader = scr_stringTransform(classHeader, true);
            raceHeader = _raceName + scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openRoundBracket") + _countryName + scr_actionsLogGetSymbol("closeRoundBracket");
            raceHeader = scr_stringTransform(raceHeader, true);
            classDescription = ds_map_find_value_ext(global.char_desc, _nameKey, "classDescription[" + string(_nameKey) + "]");
            raceDescription = ds_map_find_value_ext(global.country_desc, _countryKey, "raceDescription[" + string(_countryKey) + "]");
            event_user(0);
        }
        
        break;
}
