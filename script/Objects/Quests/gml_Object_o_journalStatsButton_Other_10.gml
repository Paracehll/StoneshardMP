if (!active)
{
    with (o_journalStatsButton)
        active = false;
    
    with (o_journalStatsRender)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
        categoryKey = other.categoryKey;
        event_user(0);
    }
    
    active = true;
}
