if (map != -4)
{
    scr_quest_debug_add(map);
    
    with (o_journalTabButton)
    {
        if (index == 0)
        {
            is_activate = true;
            event_user(0);
        }
    }
}
