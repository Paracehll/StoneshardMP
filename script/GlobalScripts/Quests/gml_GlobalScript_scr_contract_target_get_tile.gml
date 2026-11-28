function scr_contract_target_get_tile(arg0)
{
    var _list = ds_map_find_value(arg0, "Targets");
    var _tile_array = [];
    var _target_size = ds_list_size(_list);
    
    for (var i = 0; i < _target_size; i++)
    {
        var _task_list = ds_list_find_value(_list, i);
        var _task_list_size = ds_list_size(_task_list);
        
        for (var j = 0; j < _task_list_size; j += 6)
        {
            if (ds_list_find_value(_task_list, j + 4) == 0)
                array_push(_tile_array, ds_list_find_value(_task_list, j + 5));
        }
    }
    
    return _tile_array;
}
