event_inherited();
depth = -12210;
scr_escapeButtonListAdd();
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
mask = scr_guiCreateSimple(id, 2786, depth - 2);

with (mask)
{
    title = scr_stringTransform(ds_map_find_value(global.weapon_name, "Lute"), true);
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);

with (background)
{
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
}

block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 3, 229, 3);
var _spr_array = [12525, 15885, 14367, 10302, 13669, 6922, 514];
var _key_array = ["Z", "X", "C", "V", "B", "N", "M"];
var _button_shift = sprite_get_width(s_musicmenu_button01_Z) + 1;
var _sound_array = [2265, 439, 2516, 164, 2449, 116, 613];

for (var i = 0; i < array_length(_spr_array); i++)
{
    with (scr_guiCreateInteractive(id, 3477, depth - 1, adaptiveOffsetX + (i * _button_shift), adaptiveOffsetY))
    {
        sprite_index = _spr_array[i];
        action_key = ord(_key_array[i]);
        click_snd = _sound_array[i];
        text = _key_array[i];
    }
}

_spr_array = [4354, 15956, 2241, 6967, 3832];
_key_array = ["S", "D", "G", "H", "J"];
_sound_array = [437, 679, 2519, 47, 2303];

for (var i = 0; i < array_length(_spr_array); i++)
{
    with (scr_guiCreateInteractive(id, 3477, depth - 1, adaptiveOffsetX + ((i < 2) ? 17 : 44) + (i * _button_shift), adaptiveOffsetY))
    {
        sprite_index = _spr_array[i];
        text = _key_array[i];
        action_key = ord(_key_array[i]);
        click_snd = _sound_array[i];
    }
}

audio_group_set_gain(1, 0, 700);
