if (!instance_exists(o_exit_confirm_panel))
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5796))
    {
        owner = other.id;
        text = ds_list_find_value(global.button_hover, 127);
        event = 0;
    }
}
else
{
    scr_loadingCreate(-4, "N/A", room_speed * 2);
    
    with (guiParent)
        event_user(4);
}
