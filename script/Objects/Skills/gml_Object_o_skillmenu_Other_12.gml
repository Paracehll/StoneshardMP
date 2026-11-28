if (active)
{
    active = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
    scr_guiControllerInteractiveRemove(id);
    scr_adaptiveMenusPositionUpdate();
    
    with (o_modificatorsMenu)
    {
        skillMenuActive = false;
        event_user(1);
    }
    
    instance_destroy(o_gui_context);
    scr_escapeButtonListRemove();
}
