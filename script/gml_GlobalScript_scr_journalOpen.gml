function scr_journalOpen(arg0)
{
    scr_journalClose(true);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 6741))
    {
        global.journalMode = arg0;
        
        switch (arg0)
        {
            case 0:
                mask.title = ds_list_find_value_ext(global.journal_text, 1, "N/A");
                tabsArray = [0, 1, 2, 3, 4, 5];
                break;
            
            case 1:
                mask.title = ds_list_find_value_ext(global.journal_text, 21, "N/A");
                tabsArray = [3, 4];
                break;
        }
        
        event_user(0);
    }
}
