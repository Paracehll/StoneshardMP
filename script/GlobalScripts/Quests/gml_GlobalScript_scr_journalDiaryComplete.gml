function scr_journalDiaryComplete()
{
    var _complete = false;
    
    with (o_diary)
    {
        if (map != -4)
        {
            if (quest)
                _complete = ds_map_find_value(map, "isComplete") == -1 || ds_map_find_value(map, "isComplete") == 1;
            else
                _complete = ds_map_find_value(map, "isComplete") == -1 || ds_map_find_value(map, "isComplete") == 2;
        }
    }
    
    return _complete;
}
