function scr_inv_container_add(arg0 = other.id, arg1 = -4, arg2 = false, arg3 = true)
{
    if (!instance_exists(arg0))
        return -4;
    
    if (arg1 == -4)
        arg1 = ds_map_find_value(data, "lootList");
    
    var _free_place_array = [];
    var _cellsDataArray;
    
    if (!arg2)
        _cellsDataArray = scr_inventory_get_cell_param();
    else
        _cellsDataArray = [[10, 20, 4769]];
    
    var _cells_data_size = array_length(_cellsDataArray);
    
    for (var n = 0; n < _cells_data_size; n++)
    {
        var _cell_x_size = _cellsDataArray[n][0];
        var _cell_y_size = _cellsDataArray[n][1];
        var _contentType = _cellsDataArray[n][2];
        var _cell_x = 1;
        var _cell_y = 1;
        
        if (!scr_item_can_add_to_container(_contentType, arg0, false))
            continue;
        
        for (var i = 0; i < _cell_x_size; i++)
        {
            for (var j = 0; j < _cell_y_size; j++)
                _free_place_array[i][j] = 0;
        }
        
        var _size = ds_list_size(arg1);
        
        for (var k = 0; k < _size; k++)
        {
            var _loot = ds_list_find_value(arg1, k);
            var _cell_container = ds_list_find_value(_loot, 2);
            
            if (_cell_container == n || _cell_container == -4)
            {
                var _id_name = ds_list_find_value(_loot, 0);
                var _cell = ds_list_find_value(_loot, 3);
                var _asset = __asset_get_index(_id_name);
                
                if (arg3 && instance_exists(arg0) && arg0.can_stack)
                    scr_item_stack_container(arg0, _id_name, _loot, arg1, k);
                
                if (instance_exists(arg0))
                {
                    var _sprite;
                    
                    if (_asset != -1)
                    {
                        if (_asset == 6445 || object_is(_asset, 3192))
                        {
                            var _stack = ds_list_find_value(_loot, 6);
                            _sprite = scr_item_stack_get_sprite(_stack, _asset, object_index);
                        }
                        else
                        {
                            _sprite = object_get_sprite(_asset);
                        }
                    }
                    else
                    {
                        _sprite = scr_item_get_asset(_id_name, "inv_sprite");
                    }
                    
                    if (_cell == -4)
                        _cell = k;
                    
                    var _x = _cell % _cell_x_size;
                    var _y = _cell div _cell_x_size;
                    _cell_x = sprite_get_width(_sprite) div 27;
                    _cell_y = sprite_get_height(_sprite) div 27;
                    
                    for (var i = 0; i < _cell_x; i++)
                    {
                        for (var j = 0; j < _cell_y; j++)
                            _free_place_array[_x + i][_y + j] = 1;
                    }
                }
            }
        }
        
        if (instance_exists(arg0))
        {
            var _cell = scr_inv_find_free_cell(arg0, _free_place_array, _cell_x_size, _cell_y_size);
            
            if (_cell != -4)
                return [_cell, n];
        }
        else
        {
            return -4;
        }
    }
    
    return -4;
}

function scr_item_stack_container(arg0, arg1, arg2, arg3, arg4)
{
    var gold_left = arg0.stack;
    var _stack_limit = arg0.stack_limit;
    
    if (arg1 == object_get_name(arg0.object_index))
    {
        var _stack = ds_list_find_value(arg2, 6);
        var _asset = __asset_get_index(arg1);
        
        if (_asset == 6445)
            _stack_limit = scr_item_get_stack_limit(_stack, _stack_limit);
        else if (object_is(_asset, 3192))
            _stack_limit = scr_sling_ammo_get_stack_limit(_stack, arg2, arg3, arg4);
        
        _stack += gold_left;
        
        if (_stack > _stack_limit)
        {
            gold_left = abs(_stack_limit - _stack);
            _stack = _stack_limit;
            
            if (variable_instance_exists(id, "data") && arg1 == "o_inv_gold")
                scr_stack_data_replace(ds_list_find_value(arg2, 6), _stack, data);
            
            ds_list_set(arg2, 6, _stack);
        }
        else
        {
            gold_left = 0;
            
            if (variable_instance_exists(id, "data") && arg1 == "o_inv_gold")
                scr_stack_data_replace(ds_list_find_value(arg2, 6), _stack, data);
            
            ds_list_set(arg2, 6, _stack);
        }
        
        with (arg0)
        {
            stack = gold_left;
            
            if (gold_left <= 0)
            {
                audio_play_sound(drop_gui_sound, 4, 0);
                instance_destroy();
            }
            else
            {
                scr_item_stack_build();
            }
        }
    }
}

function scr_inv_find_free_cell(arg0, arg1, arg2, arg3)
{
    var _cells_x = sprite_get_width(arg0.s_index) div 27;
    var _cells_y = sprite_get_height(arg0.s_index) div 27;
    var _can_add = false;
    var _cell = -4;
    
    for (var i = 0; i < arg2; i++)
    {
        for (var j = 0; j < arg3; j++)
        {
            var _place_is_free = false;
            _cell = (arg2 * j) + i;
            
            if (arg1[i][j] == 0)
            {
                _place_is_free = true;
                
                if ((i + _cells_x) > arg2 || (j + _cells_y) > arg3)
                {
                    _place_is_free = false;
                }
                else
                {
                    for (var k = 0; k < _cells_x; k++)
                    {
                        for (var n = 0; n < _cells_y; n++)
                        {
                            if (arg1[i + k][j + n] != 0)
                                _place_is_free = false;
                        }
                    }
                }
            }
            
            if (_place_is_free)
            {
                _can_add = true;
                break;
            }
        }
        
        if (_can_add)
            break;
    }
    
    if (!_can_add)
        _cell = -4;
    
    return _cell;
}

function scr_container_add_new_item(arg0, arg1 = -4, arg2 = -4, arg3 = -4, arg4 = false, arg5 = -4, arg6 = -4)
{
    var is_add = false;
    
    if (arg3 == -4)
        arg3 = ds_map_find_value(data, "lootList");
    
    var _item;
    
    if (!is_real(arg0))
    {
        _item = scr_inventory_add_weapon(arg0, -4, true, false);
    }
    else
    {
        _item = scr_inventory_add_item(arg0, id, arg1, true, -4, false);
        arg0 = object_get_name(arg0);
    }
    
    if (_item)
    {
        var _cell = -4;
        var _container_index = 0;
        var _cellIndex = scr_inv_container_add(_item, arg3, arg4);
        
        if (_cellIndex != -4)
        {
            _cell = _cellIndex[0];
            _container_index = _cellIndex[1];
        }
        
        if (instance_exists(_item))
        {
            arg1 = _item.stack;
        }
        else
        {
            is_add = true;
            arg1 = 0;
        }
        
        if (arg1 == 0)
            is_add = true;
        
        if (_cell != -4)
        {
            if (arg2 == -4)
                arg2 = _item.charge;
            
            if (arg6 == -4)
                arg6 = _item.data;
            
            var _has_owner = ds_map_find_value(arg6, "HasOwner");
            
            if (_has_owner == UnknownEnum.Value_1)
                ds_map_replace(arg6, "HasOwner", UnknownEnum.Value_2);
            
            var _item_list = scr_save_item_single(arg0, ds_map_clone(arg6), _container_index, _cell, _item.i_index, arg2, arg1, false, false, "N/A");
            ds_list_add(arg3, _item_list);
            ds_list_mark_as_list(arg3, ds_list_size(arg3) - 1);
            is_add = true;
        }
        
        instance_destroy(_item);
        
        if (arg0 == "o_inv_gold" && _cellIndex != -4)
        {
            if (arg5 == -4)
            {
                if (variable_instance_exists(object_index, "data"))
                    arg5 = data;
            }
            
            if (arg5 != -4)
                scr_stack_data_replace(0, arg1, arg5);
        }
    }
    
    stack_left = arg1;
    return is_add;
}

function scr_container_add_gold(arg0 = 100, arg1 = 4776, arg2 = 100)
{
    var _gold_left = arg0;
    
    if (arg0 > arg2)
    {
        var _cell_stack = arg0 div arg2;
        
        repeat (_cell_stack)
        {
            if (scr_container_add_new_item(arg1, arg2))
                _gold_left -= arg2;
            else
                return _gold_left - (arg2 - stack_left);
        }
        
        var _gold = arg0 % arg2;
        
        if (_gold > 0)
        {
            if (scr_container_add_new_item(arg1, _gold))
                _gold_left -= _gold;
            else
                _gold_left -= (_gold - stack_left);
        }
    }
    else if (_gold_left > 0)
    {
        if (scr_container_add_new_item(arg1, arg0))
            _gold_left -= arg0;
        else
            _gold_left -= (arg0 - stack_left);
    }
    
    return _gold_left;
}

function scr_stack_data_replace(arg0, arg1, arg2)
{
    var _stack = ds_map_find_value_ext(arg2, "Stack", 0);
    ds_map_replace(arg2, "Stack", (_stack - arg0) + arg1);
}

function scr_caravan_stash_add_new_item(arg0, arg1 = -4)
{
    var _list_array = [global.caravanStashDataList1];
    
    if (scr_caravanUpgradeIsOpen("Chest2"))
        array_push(_list_array, global.caravanStashDataList2);
    
    if (scr_caravanUpgradeIsOpen("Chest3"))
        array_push(_list_array, global.caravanStashDataList3);
    
    if (scr_caravanUpgradeIsOpen("Chest4"))
        array_push(_list_array, global.caravanStashDataList4);
    
    var _array_size = array_length(_list_array);
    
    for (var i = 0; i < _array_size; i++)
    {
        var _loot_list = _list_array[i];
        var _is_add = scr_container_add_new_item(arg0, arg1, -4, _loot_list, true);
        
        if (_is_add)
            break;
    }
}

function scr_item_get_stack_limit(arg0, arg1, arg2 = [100, 250, 499])
{
    var _length = array_length(arg2);
    
    for (var i = 0; i < _length; i++)
    {
        if (arg0 <= arg2[i])
        {
            if (arg2[i] <= arg1)
                arg1 = arg2[i];
        }
    }
    
    return arg1;
}

function scr_sling_ammo_get_stack_limit(arg0, arg1, arg2, arg3)
{
    var _stack_limit = 10;
    
    if (arg0 <= 3 && object_is(object_index, 1560))
    {
        if (ds_list_find_value(arg1, 3) == 1)
        {
            _stack_limit = scr_item_get_stack_limit(arg0, _stack_limit, [3, 10]);
        }
        else if ((arg3 + 1) < ds_list_size(arg2))
        {
            var _next_loot = ds_list_find_value(arg2, arg3 + 1);
            
            if (ds_list_find_value(arg1, 2) == ds_list_find_value(_next_loot, 2))
                _stack_limit = scr_item_get_stack_limit(arg0, _stack_limit, [3, 10]);
        }
    }
    else
    {
        _stack_limit = scr_item_get_stack_limit(arg0, _stack_limit, [3, 10]);
    }
    
    return _stack_limit;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
