if (!active)
{
    active = true;
    scr_adaptiveMenusPositionUpdate();
    scr_escapeButtonListAdd();
    instance_destroy(o_gui_context);
    
    with (o_stash_inventory)
        event_user(15);
    
    with (o_trade_inventory)
        event_user(15);
    
    with (o_craftingMenu)
        event_user(15);
    
    if (!global.resolutionHigh)
    {
        with (o_container_parent)
            event_user(15);
    }
    
    with (o_modificatorsMenu)
    {
        characterMenuActive = true;
        event_user(1);
    }
    
    event_user(3);
}
