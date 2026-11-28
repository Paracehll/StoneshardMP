function scr_cook_check_raw_ingredients()
{
    var items_to_check = [4915, 4935, 4928, 5024, 5021, 5027, 5017, 4942, 4906, 4920, 4912, 4925, 5010, 5030, 659, 1667, 9425, 1495, 4788, 7667, 1912, 4865, 862, 3066, 2874, 2069, 3263, 680, 9547, 6691, 1932];
    var _size = array_length(items_to_check);
    
    for (var i = 0; i < _size; i++)
    {
        with (items_to_check[i])
        {
            if (owner == o_craftingFoodMenu.id)
                return true;
        }
    }
    
    return false;
}

function scr_cook_ingredients_salting(arg0 = false)
{
    static _destroy_element = function(arg0)
    {
        scr_item_destroy(arg0);
    };
    
    var items_to_check = [4915, 4928, 4906, 4920, 4912, 4925, 9425, 4935, 5094, 7667, 1912, 4865, 862, 3066, 2874, 2069];
    var _size = array_length(items_to_check);
    var _salt_require = 1;
    var _salt_count = 0;
    var _salt_array = [];
    
    with (o_inv_salt)
    {
        if (owner == o_craftingFoodMenu.id)
        {
            _salt_array[_salt_count] = id;
            _salt_count++;
        }
    }
    
    for (var i = 0; i < _size; i++)
    {
        with (items_to_check[i])
        {
            if (owner == o_craftingFoodMenu.id)
            {
                if (!arg0)
                {
                    if (_salt_count >= _salt_require)
                        return true;
                }
                else if (_salt_count >= _salt_require)
                {
                    var _object_name = object_get_name(object_index);
                    var _suffix = "_raw";
                    var _position = string_pos(_suffix, _object_name);
                    var _object = __asset_get_index(string_delete(_object_name, _position, string_length(_suffix)) + "_salted");
                    
                    if (_object >= 0)
                    {
                        scr_inventory_change_item(_object);
                        array_foreach(_salt_array, _destroy_element, 0, _salt_require);
                        array_delete(_salt_array, 0, _salt_require);
                        _salt_count -= _salt_require;
                    }
                }
            }
        }
    }
    
    return false;
}

function scr_craft_forage(arg0 = false)
{
    var _target = -4;
    var items_to_check = [];
    
    with (o_inv_consum)
    {
        if (owner == o_craftingConsumsMenu.id && fodder_value != 0)
            array_push(items_to_check, id, fodder_value);
    }
    
    var _size = array_length(items_to_check);
    
    if (!arg0)
    {
        return _size > 0;
    }
    else
    {
        var _stack = 0;
        
        for (var i = 0; i < _size; i += 2)
        {
            var _item = items_to_check[i];
            var _item_stack = items_to_check[i + 1];
            
            with (_item)
            {
                _stack += _item_stack;
                scr_item_destroy();
            }
        }
        
        if (_stack > 0)
        {
            with (scr_inventory_add_item(6445, id, _stack, true, -4, false))
            {
                _target = id;
                
                if (!scr_inventory_add(other.id, id, [other.consumsContainer]))
                {
                    forced_drop = true;
                    event_user(15);
                }
            }
        }
    }
    
    return _target;
}

function scr_craft_trinket(arg0 = false)
{
    var _target = -4;
    var _relic = 622;
    var _owner = o_craftingConsumsMenu.id;
    var items_to_check = [862, 839, 5094, 3066, 1620, 5087, 5080, 5091, 2874, 2069, 4159, 4263, 1472];
    
    if (instance_exists(_relic) && _relic.owner == _owner)
    {
        var _size = array_length(items_to_check);
        
        if (!arg0)
        {
            var _items_count = 0;
            
            for (var i = 0; i < _size; i++)
            {
                with (items_to_check[i])
                {
                    if (owner == _owner)
                    {
                        _items_count++;
                        break;
                    }
                }
            }
            
            if (_items_count >= 1)
                return true;
        }
        else
        {
            static _sort_function = function(arg0, arg1)
            {
                if (instance_exists(arg0.guiParent) && instance_exists(arg1.guiParent))
                    return arg0.guiParent.index > arg1.guiParent.index;
            };
            
            var _items_id_array = [];
            
            for (var i = 0; i < _size; i++)
            {
                with (items_to_check[i])
                {
                    if (owner == _owner)
                        array_push(_items_id_array, id);
                }
            }
            
            array_sort(_items_id_array, _sort_function);
            _size = array_length(_items_id_array);
            var _char_num = -1;
            var _current_char_count = 0;
            var _max_char_count = 0;
            
            with (o_inv_hilda_trinket)
            {
                _max_char_count = 2;
                
                for (var i = 0; i < 4; i++)
                {
                    if (!__is_undefined(ds_map_find_value(data, "Char" + string(i))))
                        _current_char_count++;
                    else
                        break;
                }
            }
            
            var _last_attribute = "";
            
            for (var i = 0; i < _size; i++)
            {
                var _attribute_name = "";
                var _attribute_value = 0;
                
                with (_items_id_array[i])
                {
                    var _attribute_array = scr_consum_hilda_enchant_assign();
                    _attribute_name = _attribute_array[0];
                    _attribute_value = _attribute_array[1];
                    
                    if (_last_attribute != _attribute_name)
                    {
                        with (o_inv_hilda_trinket)
                        {
                            if (!__is_undefined(ds_map_find_value(data, _attribute_name)))
                            {
                                for (var j = 0; j < 4; j++)
                                {
                                    var _key = "Char" + string(j);
                                    var _char = ds_map_find_value(data, _key);
                                    
                                    if (__is_undefined(_char))
                                        break;
                                    
                                    if (string_pos(_attribute_name, _char) != 0)
                                    {
                                        ds_map_delete(data, _attribute_name);
                                        ds_map_delete(data, _key);
                                        _char_num = j;
                                        break;
                                    }
                                }
                            }
                            else if (_current_char_count <= _max_char_count)
                            {
                                _char_num = _current_char_count;
                            }
                            else
                            {
                                _char_num = 2;
                                var _key = "Char0";
                                var _char = ds_map_find_value(data, _key);
                                _char = string_split_custom(_char, " ");
                                var _attr = _char[0];
                                ds_map_delete(data, _attr);
                                ds_map_delete(data, _key);
                                ds_map_set(data, "Char0", ds_map_find_value(data, "Char1"));
                                ds_map_set(data, "Char1", ds_map_find_value(data, "Char2"));
                                ds_map_delete(data, "Char2");
                            }
                            
                            scr_consum_char_add(_attribute_name, _attribute_value, _char_num, false);
                            _last_attribute = _attribute_name;
                        }
                        
                        scr_item_destroy();
                    }
                }
                
                if (_char_num != -1)
                    return o_inv_hilda_trinket.id;
            }
        }
    }
    
    return false;
}
