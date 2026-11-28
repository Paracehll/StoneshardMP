function scr_caravanEventIsRecurring()
{
    if (scr_caravanEventExists())
    {
        var _event_id = scr_caravanEventDataGet("id");
        return scr_caravanEventGetTimesTriggered(_event_id) > 1;
    }
    
    return false;
}
