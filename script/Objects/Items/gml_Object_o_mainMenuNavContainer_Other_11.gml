event_user(14);
var _buttonsCount = 0;
var _slotDirName = ds_map_find_value(global.slotsMap, "lastCharacter");
var _saveDirName = ds_map_find_value(global.slotsMap, "lastSave");
var _saveMap = scr_slotSaveMapLoad(_slotDirName, _saveDirName);

if (_saveMap != -4)
{
    var _prologue = ds_map_find_value(_saveMap, "prologue");
    var _valid = ds_map_find_value(_saveMap, "valid");
    var _wipeVersion = ds_map_find_value_ext(_saveMap, "wipeVersion", global.slotsWipeVersionInit);
    var _compiler = ds_map_find_value_ext(_saveMap, "compiler", global.slotsCompilerInit);
    
    if (1 || (0 && _prologue))
    {
        with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
        {
            event = 4;
            text = ds_list_find_value(global.button_hover, 21);
            
            if (!_valid)
            {
                is_activate = false;
                is_deactivate = true;
                drawHover = true;
                hoverPlacementsArray = [0, 1, -5, 0];
                simpleHoverText = ds_list_find_value(global.button_hover, 99);
            }
            else if (_wipeVersion != global.slotsWipeVersion)
            {
                is_activate = false;
                is_deactivate = true;
                drawHover = true;
                hoverPlacementsArray = [0, 1, -5, 0];
                simpleHoverText = string_replace(ds_list_find_value(global.button_hover, 88), "/*VERSION_NUMBER*/", scr_slotsGetWipeVersionString(_wipeVersion));
            }
            else if (_compiler != global.slotsCompiler)
            {
                is_activate = false;
                is_deactivate = true;
                drawHover = true;
                hoverPlacementsArray = [0, 1, -5, 0];
                simpleHoverText = string_replace(ds_list_find_value(global.button_hover, 135), "/*COMPILER_NAME*/", _compiler);
            }
        }
        
        _buttonsCount++;
    }
    
    _saveMap = __dsDebuggerMapDestroy(_saveMap);
}

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    event = 5;
    var _slotsOrderList = scr_slotsGetOrderList();
    var _slotsOrderListSize = ds_list_size(_slotsOrderList);
    
    if (_slotsOrderListSize >= 10)
    {
        is_activate = false;
        is_deactivate = true;
        drawHover = true;
        hoverPlacementsArray = [0, 1, -5, 0];
        simpleHoverText = ds_list_find_value(global.other_hover, 63);
    }
    
    _slotsOrderList = __dsDebuggerListDestroy(_slotsOrderList);
    text = ds_list_find_value(global.button_hover, 20);
}

_buttonsCount++;

if (scr_slotsExist())
{
    with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
    {
        event = 6;
        text = ds_list_find_value(global.button_hover, 90);
    }
    
    _buttonsCount++;
}

backButton = scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, (buttonsOffset * _buttonsCount) + backButtonOffsetY);

with (backButton)
{
    event = 10;
    text = ds_list_find_value(global.button_hover, 17);
    scr_escapeButtonListAdd();
}

scr_escapeButtonListAdd(backButton, 10);
_buttonsCount++;
