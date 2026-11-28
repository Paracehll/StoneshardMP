if (!active)
{
    with (o_journalCaravanAppearancesButton)
        active = false;
    
    with (o_journalCaravanAppearancesContainer)
    {
        partKey = other.key;
        event_user(15);
    }
    
    active = true;
}
