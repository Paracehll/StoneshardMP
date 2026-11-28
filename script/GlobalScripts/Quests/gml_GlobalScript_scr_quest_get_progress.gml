function scr_quest_get_progress(arg0, arg1)
{
    var _QuestId = arg0;
    var _taskName = arg1;
    var _map = scr_quest_get(_QuestId);
    
    if (__is_undefined(_map))
        return -4;
    
    var _Tasks = ds_map_find_value(_map, "Tasks");
    
    if (!__is_undefined(_Tasks))
    {
        for (var i = 0; i < ds_list_size(_Tasks); i += 5)
        {
            if (ds_list_find_value(_Tasks, i) == _taskName)
                return ds_list_find_value(_Tasks, i + 2);
        }
    }
    
    return -4;
}
