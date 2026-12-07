function scr_crafting_recipe_components_check(arg0, arg1 = false, arg2 = false, arg3 = true, arg4 = true)
{
    static _sort_function = function(arg0, arg1)
    {
        return arg0.object_index > arg1.object_index;
    };
    
    static _sort_function_reverse = function(arg0, arg1)
    {
        return arg0.object_index < arg1.object_index;
    };
    
    var _ingredient_list = arg0.check_components_list;
    var _owner = o_craftingMenu.id;
    var _cooking_items = [];
    var _items_count = 0;
    var _ingredient_list_size = ds_list_size(_ingredient_list);
    var _ingredient_required_count = 0;
    var _workbench = o_craftingMenu.workbench;
    
    with (o_inv_slot)
    {
        if (owner == _owner)
            array_push(_cooking_items, id);
    }
    
    var _cooking_items_size_before = array_length(_cooking_items);
    
    if (arg2)
        array_sort(_cooking_items, _sort_function_reverse);
    else
        array_sort(_cooking_items, _sort_function);
    
    for (var j = 0; j < _ingredient_list_size; j += 4)
    {
        var _item_is_find = false;
        var _check_ingredient_required = ds_list_find_value(_ingredient_list, j + 2);
        ds_list_set(_ingredient_list, j + 3, false);
        
        if (_check_ingredient_required)
            _ingredient_required_count++;
        
        var _cooking_items_size = array_length(_cooking_items);
        
        if (_cooking_items_size > 0)
        {
            var _check_ingredient = string_split(ds_list_find_value(_ingredient_list, j), ", ");
            var _check_ingredient_size = array_length(_check_ingredient);
            
            for (var i = 0; i < _check_ingredient_size; i++)
            {
                var _check_item = _check_ingredient[i];
                
                for (var k = 0; k < _cooking_items_size; k++)
                {
                    var _item = _cooking_items[k];
                    
                    if (_item.idName == _check_item || (ds_list_find_index(_item.category, _check_item) >= 0 || _item.additional_category == _check_item))
                    {
                        if (arg1)
                            array_push(_owner.item_array, _item);
                        
                        array_delete(_cooking_items, k, 1);
                        ds_list_set(_ingredient_list, j + 3, true);
                        _item_is_find = true;
                        
                        if (_check_ingredient_required)
                            _items_count++;
                        
                        break;
                    }
                }
                
                if (_item_is_find)
                    break;
            }
        }
    }
    
    if (_workbench && _ingredient_list_size > 0)
    {
        var _check_ingredient = ds_list_find_value(_ingredient_list, 0);
        var _is_craftbench_exist = false;
        
        with (o_inv_craftkit)
        {
            if (owner == _owner)
            {
                _is_craftbench_exist = true;
                break;
            }
        }
        
        if (!_is_craftbench_exist && string_count("workbench", _check_ingredient))
        {
            ds_list_set(_ingredient_list, 3, true);
            _items_count++;
        }
    }
    
    var _is_complete = _items_count >= _ingredient_required_count;
    
    if (!_is_complete && !arg2 && arg3)
    {
        var _items_count_alt = scr_crafting_recipe_components_check(arg0, arg1, true, false, false);
        
        if (_items_count_alt >= _items_count)
            return _items_count_alt >= _ingredient_required_count;
        else
            return scr_crafting_recipe_components_check(arg0, arg1, false, false);
    }
    
    if (arg4)
        return _is_complete;
    else
        return _items_count;
}
