function scr_inv_param()
{
    var sum = 0;
    var _target = 4769;
    var _without_hands = false;
    
    if (argument_count > 1)
        _target = argument[1];
    
    if (argument_count > 2)
        _without_hands = argument[2];
    
    with (_target)
    {
        if (_without_hands)
        {
            if (id == o_inv_right_hand.children || id == o_inv_left_hand.children)
                continue;
        }
        
        if (equipped || check_inventory_data)
        {
            if (!ds_exists(data, ds_type_map))
                return 0;
            
            var respond = scr_real_lite(ds_map_find_value(data, argument[0]));
            
            if (!__is_undefined(respond))
            {
                var _one_item_sum = 0;
                
                if (respond > 0)
                {
                    var _result = respond - ds_map_find_value_ext(crash_value_map, argument[0], 0);
                    sum += _result;
                    _one_item_sum += _result;
                }
                else
                {
                    sum += respond;
                    _one_item_sum += respond;
                }
                
                if (isCrossbow)
                {
                    if (scr_inv_atr("bolt") != "")
                    {
                        var _array = ds_map_find_value(global.missleData, scr_inv_atr("bolt"));
                        
                        if (is_array(_array))
                        {
                            var _additionalRespond = ds_map_find_value(_array[2], argument[0]);
                            
                            if (!__is_undefined(_additionalRespond))
                            {
                                sum += _additionalRespond;
                                _one_item_sum += _additionalRespond;
                            }
                        }
                    }
                }
                else if (object_is(object_index, 5034) || object_is(object_index, 1560))
                {
                    if (contentType == 5276 || contentType == 3192)
                    {
                        var _loot = ds_map_find_value(data, "lootList");
                        
                        if (ds_list_size(_loot) > 0)
                        {
                            var _item = ds_list_find_value(_loot, 0);
                            var _data = ds_list_find_value(_item, 1);
                            var _additionalRespond = ds_map_find_value(_data, argument[0]);
                            
                            if (!__is_undefined(_additionalRespond))
                            {
                                sum += _additionalRespond;
                                _one_item_sum += _additionalRespond;
                            }
                        }
                    }
                }
                
                if (_one_item_sum != 0)
                    scr_add_atr_source(argument[0], _one_item_sum, -4, ds_map_find_value(data, "Name"));
            }
        }
    }
    
    return sum;
}

function scr_inv_param_slot(arg0, arg1)
{
    var _result = 0;
    
    with (arg1)
    {
        with (children)
        {
            if (equipped)
            {
                _result = scr_inv_atr(arg0);
                
                if (!__is_undefined(_result))
                {
                    if (_result > 0)
                        _result = _result - ds_map_find_value_ext(crash_value_map, arg0, 0);
                    
                    scr_add_atr_source(argument[0], _result, -4, ds_map_find_value(data, "Name"));
                    return _result;
                }
            }
        }
    }
    
    return 0;
}

function scr_inv_param_consum(arg0)
{
    var _result = 0;
    
    with (o_inv_consum)
    {
        if (check_inventory_data)
        {
            _result = scr_inv_atr(arg0);
            
            if (!__is_undefined(_result))
            {
                scr_add_atr_source(argument[0], _result, -4, ds_map_find_value(data, "Name"));
                return _result;
            }
        }
    }
    
    return 0;
}

function scr_inv_buff_param_ext(arg0)
{
    return clamp(scr_buff_param(arg0) + scr_inv_param_slot(arg0, 4783) + scr_inv_param_slot(arg0, 5523) + scr_inv_param_slot(arg0, 4782) + scr_inv_param_slot(arg0, 4789) + scr_inv_param_slot(arg0, 4785) + scr_inv_param_slot(arg0, 4778) + scr_inv_param_slot(arg0, 4780) + scr_inv_param_consum(arg0), -200, 75);
}
