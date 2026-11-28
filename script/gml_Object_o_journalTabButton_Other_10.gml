if (is_activate)
{
    is_activate = false;
    global.journalTabPrevious[global.journalMode] = global.journalTab[global.journalMode];
    global.journalTab[global.journalMode] = index;
    
    with (guiParent)
        event_user(3);
}
