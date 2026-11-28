if (global.showHighlightBar)
{
    with (o_loot)
        showHighsign(true);
    
    with (c_container)
        scr_showHighsignContainer(true);
    
    with (o_interactive_harvest)
        scr_showHighsignContainer(true);
    
    with (c_abstract_chest)
        scr_showHighsignContainer(true);
    
    with (o_interactive_stuff_hl_nameplated)
        scr_showHighsignContainer(true);
    
    with (o_church_corpsepile)
        scr_showHighsignContainer(true);
    
    with (o_bastion_makeshiftforge)
        scr_showHighsignContainer(true);
    
    with (c_roadAltar)
        scr_showHighsignContainer(true);
}
else
{
    with (o_loot)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (c_container)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (o_interactive_harvest)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (c_abstract_chest)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (o_interactive_stuff_hl_nameplated)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (o_church_corpsepile)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (o_bastion_makeshiftforge)
    {
        with (highsign)
            instance_destroy();
    }
    
    with (c_roadAltar)
    {
        with (highsign)
            instance_destroy();
    }
}
