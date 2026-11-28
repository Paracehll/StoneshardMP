event_inherited();
depth = -12400;
scr_stop_player();
audio_play_sound(snd_open_options, 1, 0);
scr_characterMenuClose(true);

with (o_trade_inventory)
    event_user(2);

with (o_craftingMenu)
    event_user(2);

with (o_inventory)
    event_user(2);

with (o_stash_inventory)
    event_user(2);

with (o_skillmenu)
    event_user(2);

with (o_attitudes_menu)
    event_user(2);

with (o_modificatorsMenu)
{
    escMenuActive = true;
    event_user(1);
}

with (o_abilities)
    scr_guiInteractiveEventPerform(id, 23);

with (o_button)
    scr_guiInteractiveEventPerform(id, 1);

scr_escapeButtonListAdd();
var _buttonsCount = 0;
var _createSlotsButton = !global.permadeathMode && scr_slotsExist();
var _saveExitException = scr_saveExitException();
var _buttonsOffset = sprite_get_height(object_get_sprite(o_ingame_menu_button)) + 2;
var _logoOffset = sprite_get_height(s_stoneshard_logo);
var _textOffset = 30;
var _buttonsX = global.cameraWidth / 2;
var _buttonsY = (((global.cameraHeight / 2) + (_buttonsOffset / 2)) - (((4 + _createSlotsButton) * _buttonsOffset) / 2)) + (_logoOffset / 2) + (_textOffset / 2);
logoY = _buttonsY - (_buttonsOffset / 2) - (_logoOffset / 2) - _textOffset;
textY = logoY + (_logoOffset / 2) + (_textOffset / 2);

with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
{
    event = 0;
    text = ds_list_find_value(global.button_hover, 21);
    click_snd = 1181;
    pre_click_snd = -4;
}

_buttonsCount++;

if (_createSlotsButton)
{
    with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
    {
        event = 6;
        text = ds_list_find_value(global.button_hover, 90);
        pre_click_snd = -4;
    }
    
    _buttonsCount++;
}

with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
{
    event = 5;
    text = ds_list_find_value(global.button_hover, 56);
    pre_click_snd = -4;
}

_buttonsCount++;

with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
{
    event = 1;
    text = ds_list_find_value(global.button_hover, 14);
    pre_click_snd = -4;
}

_buttonsCount++;

if (0 || _saveExitException)
{
    with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
    {
        event = 2;
        text = ds_list_find_value(global.button_hover, 45);
    }
    
    _buttonsCount++;
}

if (!_saveExitException)
{
    with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsOffset * _buttonsCount)))
    {
        event = 3;
        text = ds_list_find_value(global.button_hover, 104);
    }
    
    _buttonsCount++;
}

with (o_floor_target)
    can_move = false;

blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
