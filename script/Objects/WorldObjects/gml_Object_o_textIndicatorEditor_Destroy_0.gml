with (o_time_controller)
{
    if (!global.fog)
        scr_console_FOG_visible([""]);
    
    if (!global.UI_is_on)
        scr_console_UI_visible([""]);
}

instance_destroy(blockGUI);
