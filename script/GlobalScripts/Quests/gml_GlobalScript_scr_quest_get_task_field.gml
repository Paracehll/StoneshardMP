function scr_quest_get_task_field(arg0, arg1, arg2)
{
    var _questMap = scr_quest_get(arg0);
    var _tasksList = ds_map_find_value(_questMap, "Tasks");
    var _tasksListSize = ds_list_size(_tasksList);
    var _value = -4;
    
    for (var _i = 0; _i < _tasksListSize; _i += 5)
    {
        if (ds_list_find_value(_tasksList, _i) == arg1)
        {
            _value = ds_list_find_value(_tasksList, _i + arg2);
            break;
        }
    }
    
    return _value;
}
