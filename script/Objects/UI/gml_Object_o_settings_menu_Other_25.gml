if (global.settingsMenuRecreate)
{
    var _scrolledHeight = scrollbar.scrolledHeight;
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 6776))
    {
        with (scrollbar)
        {
            resetOffset = _scrolledHeight;
            reset = true;
        }
    }
    
    global.settingsMenuRecreate = false;
}
else
{
    audio_play_sound(snd_ui_menu_push_down_button_release_close_window, 4, 0);
    global.settingsMenuTab = 6790;
}

instance_destroy();
