if (!active)
{
    with (o_journalReputationButton)
        active = false;
    
    with (o_journalReputationRender)
    {
        scr_guiContainerChildrenDestroy(id);
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
        locationKey = other.locationKey;
        globalX = other.globalX;
        globalY = other.globalY;
        event_user(0);
    }
    
    active = true;
}
