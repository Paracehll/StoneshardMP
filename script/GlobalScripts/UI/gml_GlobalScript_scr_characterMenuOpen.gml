function scr_characterMenuOpen(arg0)
{
    if (!instance_exists(o_character_panel) && instance_exists(o_player) && !instance_exists(o_invisible_skill) && !scr_is_cutscene())
    {
        if (!__is_undefined(arg0))
        {
            global.characterMenuTabPrevious = -1;
            global.characterMenuTab = arg0;
        }
        
        with (scr_guiCreateContainer(global.guiBaseContainerSideLeft, 5864))
            event_user(0);
    }
}
