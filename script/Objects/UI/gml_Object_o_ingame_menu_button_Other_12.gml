if (!instance_exists(o_exit_confirm_panel))
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5796))
    {
        owner = other.id;
        event = 2;
        text = ds_list_find_value(global.button_hover, 46);
    }
}
else
{
    scr_smoothRoomChange(-4, [14, 3]);
}
