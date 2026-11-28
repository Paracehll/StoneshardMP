event_inherited();
instance_destroy(background);

if (room == global.mainMenuRoom)
{
    with (o_mainMenuNavContainer)
    {
        active = true;
        event_user(1);
    }
}
else if (instance_exists(o_close_panel))
{
    instance_destroy(o_close_panel);
    scr_guiCreateContainer(global.guiBaseContainerVisible, 6772);
}
else
{
    with (o_ingame_menu_button)
        is_activate = true;
}

scr_escapeButtonListRemove();
