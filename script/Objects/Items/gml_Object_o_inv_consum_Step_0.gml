event_inherited();

if (can_stack)
{
    if (stack > stack_limit)
    {
        var _object = object_index;
        var _gold_left = stack - stack_limit;
        var _i_id = -4;
        var _alpha = image_alpha;
        
        with (object_index)
        {
            if (owner == other.owner && stack < stack_limit)
            {
                stack += _gold_left;
                scr_item_stack_build(true);
                
                if (stack > stack_limit)
                {
                    _gold_left = abs(stack_limit - stack);
                    stack = stack_limit;
                }
                else
                {
                    _gold_left = 0;
                }
            }
            
            if (_gold_left <= 0)
                break;
        }
        
        if (_gold_left > 0)
        {
            var _is_execute = ds_map_find_value(data, "is_execute");
            
            with (owner)
            {
                with (scr_inventory_add_item(_object, id, _gold_left, true, -4, false))
                {
                    _i_id = id;
                    image_alpha = _alpha;
                    
                    if (!__is_undefined(_is_execute))
                        ds_map_replace(data, "is_execute", _is_execute);
                    
                    scr_inventory_try_add();
                }
            }
            
            if (instance_exists(_i_id) && instance_exists(_i_id.owner))
            {
                if (_i_id.owner.object_index == o_trade_inventory)
                    ds_list_add(o_trade_inventory.loot_list, _i_id);
                else if (_i_id.owner.object_index == o_reward_container)
                    ds_list_add(o_reward_container.loot_list, _i_id);
            }
        }
        
        stack = stack_limit;
        scr_item_stack_build(true);
    }
}
