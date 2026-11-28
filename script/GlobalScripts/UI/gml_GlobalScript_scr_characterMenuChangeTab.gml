function scr_characterMenuChangeTab(arg0)
{
    if (instance_exists(o_character_panel))
    {
        if (global.characterMenuTab != arg0)
        {
            global.characterMenuTabPrevious = global.characterMenuTab;
            global.characterMenuTab = arg0;
            
            with (o_character_panel)
                event_user(3);
        }
    }
    else
    {
        scr_characterMenuOpen(arg0);
    }
}
