if (is_activate)
    audio_play_sound(snd_gui_disable_mode, 4, 0);

var _id = id;

with (object_index)
{
    is_activate = false;
    
    if (!on_panel)
        _id = id;
}

if (escape_button_control)
    scr_escapeButtonListRemove(_id);
