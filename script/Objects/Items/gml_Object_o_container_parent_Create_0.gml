event_inherited();
is_close = false;
hasOwner = false;
active = true;
ghostInside = false;
contentType = 4769;
block_gui = -4;
getbutton = -4;
closebutton = -4;
depth = -12100;
alarm_count = 1;
name = ds_list_find_value(global.inv_text, 2);
name_color_tag = "~w~";
parent = -4;
nameCaps = "";
is_parent_broke = false;
is_delete = false;
can_spoil = true;

with (o_gui_context)
    instance_destroy();

with (o_gui_specials)
{
    if (!is_activate)
        event_user(0);
}

shift_x = 0;

with (o_inventory)
    event_user(1);

xx = x;
yy = y;
stack = 0;
stack_limit = 3000;
lerp_y = 0;

if (!audio_is_playing(snd_open_conteiner))
    audio_play_sound(snd_open_conteiner, 1, 0);

block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
alarm[1] = 1;
scr_stop_player();

with (o_player)
    context_target_id = -4;

scr_escapeButtonListAdd();
