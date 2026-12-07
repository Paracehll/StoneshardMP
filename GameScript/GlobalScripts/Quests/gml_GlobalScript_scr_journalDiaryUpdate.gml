function scr_journalDiaryUpdate(arg0, arg1 = false, arg2 = false, arg3 = true, arg4 = true)
{
    if (__is_undefined(arg0))
        exit;
    
    with (o_diary)
    {
        if (arg3 || map != arg0)
        {
            mapNext = arg0;
            questNext = arg1;
            newestNext = arg2;
            hasNext = true;
            
            if (!arg4 || map == -4)
                event_perform(ev_alarm, 0);
        }
        else
        {
            mapNext = -4;
            questNext = false;
            newestNext = false;
            hasNext = false;
        }
    }
}
