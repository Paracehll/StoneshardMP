event_inherited();
depth = -12400;
scr_cursorUpdate(2136);

if (global.permadeathMode)
{
    scr_slotDelete(ds_map_find_value(global.slotsMap, "lastCharacter"));
    scr_loadingCreate(-4, "N/A", room_speed * 2);
}

background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);

with (background)
{
    image_blend = make_color_rgb(6, 0, 16);
    image_alpha = 0;
}

var _buttonsCount = 0;
var _slotsExist = !global.permadeathMode && scr_slotsExist();
var _buttonsOffset = sprite_get_height(object_get_sprite(o_ingame_menu_button)) + 2;
var _deadSignOffset = 60;
var _buttonsX = global.cameraWidth / 2;
var _buttonsY = (((global.cameraHeight / 2) + (_buttonsOffset / 2)) - (((2 + (1 * _slotsExist)) * _buttonsOffset) / 2)) + (_deadSignOffset / 2);
deadSign = -4;
deadSignY = _buttonsY - (_buttonsOffset / 2) - _deadSignOffset;
alarm[0] = 50;

if (_slotsExist)
{
    with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsCount * _buttonsOffset)))
    {
        visible = true;
        image_alpha = 0;
        alarm[0] = 55;
        alarm[1] = room_speed / 2;
        event = 6;
        text = ds_list_find_value(global.button_hover, 90);
    }
    
    _buttonsCount++;
}

with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsCount * _buttonsOffset)))
{
    visible = true;
    image_alpha = 0;
    alarm[0] = 65;
    alarm[1] = room_speed / 2;
    event = 5;
    text = ds_list_find_value(global.button_hover, 56);
    pre_click_snd = -4;
}

_buttonsCount++;

with (scr_guiCreateInteractive(id, 6775, depth - 1, _buttonsX, _buttonsY + (_buttonsCount * _buttonsOffset)))
{
    visible = true;
    image_alpha = 0;
    alarm[0] = 70;
    alarm[1] = room_speed / 2;
    event = 3;
    text = ds_list_find_value(global.button_hover, 45);
}
