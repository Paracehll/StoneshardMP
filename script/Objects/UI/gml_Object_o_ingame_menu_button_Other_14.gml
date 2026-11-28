if (!instance_exists(o_exit_confirm_panel))
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5796))
    {
        owner = other.id;
        text = ds_list_find_value(global.button_hover, 47);
        event = 4;
    }
}
else
{
    game_end();
}
