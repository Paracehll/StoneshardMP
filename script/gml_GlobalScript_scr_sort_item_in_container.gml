function scr_sort_item_in_container(arg0, arg1 = 3, arg2 = false, arg3 = false)
{
    var _size = ds_list_size(arg0);
    
    if (_size == 0)
        return 0;
    
    for (var j = 0; j < (_size - 1); j++)
    {
        for (var i = 0; i < (_size - 1 - j); i++)
        {
            var _loot = ds_list_find_value(arg0, i);
            var _next_loot = ds_list_find_value(arg0, i + 1);
            
            if (!arg2)
            {
                var _loot_index = ds_list_find_value(_loot, arg1);
                var _next_loot_index = ds_list_find_value(_next_loot, arg1);
                
                if (_loot_index > _next_loot_index)
                {
                    var _temp = ds_list_find_value(arg0, i);
                    ds_list_set(arg0, i, ds_list_find_value(arg0, i + 1));
                    ds_list_set(arg0, i + 1, _temp);
                }
                else if (_loot_index == _next_loot_index && arg1 == 2)
                {
                    if (ds_list_find_value(_loot, 3) > ds_list_find_value(_next_loot, 3))
                    {
                        var _temp = ds_list_find_value(arg0, i);
                        ds_list_set(arg0, i, ds_list_find_value(arg0, i + 1));
                        ds_list_set(arg0, i + 1, _temp);
                    }
                }
            }
            else if (ds_list_find_value(_loot, arg1) < ds_list_find_value(_next_loot, arg1))
            {
                var _temp = ds_list_find_value(arg0, i);
                ds_list_set(arg0, i, ds_list_find_value(arg0, i + 1));
                ds_list_set(arg0, i + 1, _temp);
            }
        }
    }
    
    if (arg1 == 3)
    {
        for (var i = 0; i < _size; i++)
        {
            var _loot = ds_list_find_value(arg0, i);
            ds_list_set(_loot, arg1, i);
        }
    }
    
    for (var i = 0; i < _size; i++)
        ds_list_mark_as_list(arg0, i);
}

function scr_sort_sling_quiver(arg0, arg1)
{
    scr_sort_item_in_container(arg0, 2);
    scr_stack_sling_quiver(arg0);
    var _cell_index = 0;
    var _container_index = 0;
    var _size = ds_list_size(arg0);
    var _free_containers_list = __dsDebuggerListCreate();
    
    for (var i = 0; i < _size; i++)
    {
        var _loot = ds_list_find_value(arg0, i);
        var _stack = ds_list_find_value(_loot, 6);
        var _is_big_item = _stack > 3;
        
        if (!_is_big_item && _cell_index == 0 && ds_list_size(_free_containers_list))
        {
            ds_list_set(_loot, 2, ds_list_find_value(_free_containers_list, 0));
            ds_list_set(_loot, 3, 1);
            ds_list_delete(_free_containers_list, 0);
            continue;
        }
        else if (_cell_index == 1 && _is_big_item)
        {
            ds_list_add(_free_containers_list, _container_index);
            _container_index += 1;
            _cell_index = 0;
        }
        
        ds_list_set(_loot, 2, _container_index);
        ds_list_set(_loot, 3, _cell_index);
        
        if (_is_big_item)
        {
            _container_index += 1;
            _cell_index = 0;
        }
        else if (_cell_index == 0)
        {
            _cell_index = 1;
        }
        else
        {
            _container_index += 1;
            _cell_index = 0;
        }
    }
    
    _free_containers_list = __dsDebuggerListDestroy(_free_containers_list);
}

function scr_stack_sling_quiver(arg0)
{
    var _size = ds_list_size(arg0);
    
    for (var i = 0; i < _size; i++)
    {
        var _base_item = ds_list_find_value(arg0, i);
        var _base_item_id = ds_list_find_value(_base_item, 0);
        var _stack_limit = (ds_list_find_value(_base_item, 6) > 3) ? 10 : 3;
        var j = i + 1;
        
        while (j < _size)
        {
            var _compare_item = ds_list_find_value(arg0, j);
            
            if (ds_list_find_value(_compare_item, 0) != _base_item_id)
            {
            }
            else if (ds_list_find_value(_compare_item, 6) >= _stack_limit)
            {
            }
            else
            {
                var _free_stack_space = _stack_limit - ds_list_find_value(_base_item, 6);
                
                if (_free_stack_space <= 0)
                {
                }
                else
                {
                    var _moved_count = min(_free_stack_space, ds_list_find_value(_compare_item, 6));
                    ds_list_set(_base_item, 6, ds_list_find_value(_base_item, 6) + _moved_count);
                    ds_list_set(_compare_item, 6, ds_list_find_value(_compare_item, 6) - _moved_count);
                    
                    if (ds_list_find_value(_compare_item, 6) <= 0)
                    {
                        ds_list_delete(arg0, j);
                        _compare_item = __dsDebuggerListDestroy(_compare_item);
                        _size--;
                        j--;
                    }
                }
            }
            
            j++;
        }
    }
}
