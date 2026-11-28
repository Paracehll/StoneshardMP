if (active)
{
    __show_debug_message("o_inventory event_user(2)");
    active = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
    scr_guiControllerInteractiveRemove(id);
    scr_adaptiveMenusPositionUpdate();
    
    if (closeLeftMenu)
    {
        with (o_trade_inventory)
            event_user(15);
        
        with (o_craftingMenu)
            event_user(15);
        
        with (o_stash_inventory_left)
            event_user(2);
    }
    
    with (o_container_parent)
        event_user(15);
    
    with (o_attitudes_menu)
        event_user(15);
    
    with (o_modificatorsMenu)
    {
        inventoryMenuActive = false;
        event_user(1);
    }
    
    with (o_skill)
        alarm[10] = 10;
    
    with (o_invisible_skill)
    {
        play_cancel_sound = false;
        event_user(15);
    }
    
    scr_escapeButtonListRemove();
}
