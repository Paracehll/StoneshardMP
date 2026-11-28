if (instance_exists(o_settings_menu_confirm))
{
    with (global.settingsMenuTab)
    {
        gml_Script_scr_bounty_settings_restore_defaults();
        event_user(0);
    }
    
    if (global.settingsMenuRecreate)
    {
        with (guiParent)
            event_user(15);
    }
}
else
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5799))
    {
        owner = other.id;
        text = ds_list_find_value(global.button_hover, 50);
        event = 0;
    }
}
