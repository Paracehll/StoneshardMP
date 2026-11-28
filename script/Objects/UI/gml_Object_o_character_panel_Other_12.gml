if (active)
{
    active = false;
    scr_adaptiveMenusPositionUpdate();
    scr_escapeButtonListRemove();
    instance_destroy(o_gui_context);
    
    with (o_modificatorsMenu)
    {
        characterMenuActive = false;
        event_user(1);
    }
    
    global.characterMenuTabPrevious = global.characterMenuTab;
    event_user(4);
    instance_destroy();
}
