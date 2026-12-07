function scr_contract_target_add(arg0, arg1 = true, arg2 = -4, arg3 = 1)
{
    var _list = ds_map_find_value(arg0, "Targets");
    var _contract_id = ds_map_find_value(arg0, "contract_id");
    var _target_position = ds_map_find_value(arg0, "Dungeon_Coordinate");
    var _is_complete = -1;
    var _current_count = 0;
    var _size = ds_list_size(_list);
    
    if (_size == 0)
        _is_complete = 0;
    
    if (arg1)
    {
        var _task_list = __dsDebuggerListCreate();
        ds_list_add(_task_list, arg2, _current_count, arg3, _contract_id, _is_complete, _target_position);
        ds_list_add(_list, _task_list);
        ds_list_mark_as_list(_list, _size);
    }
    else
    {
        var _task_list = ds_list_find_value(_list, _size - 1);
        ds_list_add(_task_list, arg2, _current_count, arg3, _contract_id, _is_complete, _target_position);
    }
}
