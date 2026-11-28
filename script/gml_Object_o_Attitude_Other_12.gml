if (is_disable_other)
{
    with (o_abilities)
    {
        if (is_activate)
            scr_guiInteractiveEventPerform(id, 23);
    }
}

audio_play_sound(snd_gui_enable_mode, 4, 0);
var _id = id;

with (object_index)
{
    is_activate = true;
    
    if (!on_panel)
        _id = id;
}

scr_stop_player();

if (escape_button_control)
    scr_escapeButtonListAdd(_id, 0);
