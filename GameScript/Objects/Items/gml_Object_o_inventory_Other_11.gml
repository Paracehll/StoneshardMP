if (!active)
{
    active = true;
    scr_guiVisibleUpdate(id, true);
    scr_guiContainerChildAdd(global.guiBaseContainerSideRight, id);
    scr_guiControllerInteractiveAdd(id);
    scr_adaptiveMenusPositionUpdate();
    
    with (o_stash_inventory_left)
        event_user(1);
    
    with (o_stash_inventory_right)
    {
        closeLeftMenu = false;
        event_user(2);
        closeLeftMenu = true;
    }
    
    with (o_skillmenu)
        event_user(2);
    
    with (o_modificatorsMenu)
    {
        inventoryMenuActive = true;
        event_user(1);
    }
    
    scr_escapeButtonListAdd();
}
