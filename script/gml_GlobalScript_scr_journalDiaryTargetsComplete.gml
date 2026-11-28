function scr_journalDiaryTargetsComplete()
{
    var _complete = true;
    
    with (o_diary)
    {
        with (targetsContainer)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (alarm[0] != -1 || progress >= progressMax || effectStarted)
                        _complete = false;
                }
                
                if (!_complete)
                    break;
            }
        }
    }
    
    return _complete;
}
