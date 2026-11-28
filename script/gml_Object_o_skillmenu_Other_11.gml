if (!active)
{
    active = true;
    scr_guiVisibleUpdate(id, true);
    scr_guiContainerChildAdd(global.guiBaseContainerSideRight, id);
    scr_guiControllerInteractiveAdd(id);
    scr_adaptiveMenusPositionUpdate();
    
    with (o_container_parent)
        event_user(15);
    
    with (o_trade_inventory)
        event_user(2);
    
    with (o_inventory)
        event_user(2);
    
    with (o_stash_inventory)
        event_user(2);
    
    with (o_gui_specials)
    {
        if (!is_activate)
            event_user(0);
    }
    
    with (o_modificatorsMenu)
    {
        skillMenuActive = true;
        event_user(1);
    }
    
    instance_destroy(o_gui_context);
    scr_escapeButtonListAdd();
}
