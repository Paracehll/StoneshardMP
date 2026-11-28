function scr_journalClose(arg0 = false)
{
    with (o_journal)
    {
        if (arg0)
            event_user(2);
        else
            event_user(0);
    }
}
