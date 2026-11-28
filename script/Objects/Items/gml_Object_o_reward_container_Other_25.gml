if (instance_exists(o_player))
{
    if (Exp != 0)
    {
        with (o_player)
            scr_get_XP(other.Exp);
    }
    
    var _size = ds_list_size(loot_list);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(loot_list, i))
        {
            if (object_index == o_inv_gold)
            {
                scr_characterStatsUpdateAdd("income", stack);
                scr_characterStatsUpdateAdd("incomeReward", stack);
                ds_map_set(data, "is_execute", true);
            }
            else if (object_is_ancestor(object_index, o_inv_bag_parent))
            {
                ds_map_set(data, "is_execute", true);
                var _stack = ds_map_find_value(data, "Stack");
                
                if (!__is_undefined(_stack))
                {
                    scr_characterStatsUpdateAdd("income", _stack);
                    scr_characterStatsUpdateAdd("incomeReward", _stack);
                }
            }
            
            if (can_stack)
            {
                if (!scr_inventory_stack(o_inventory.id))
                    event_user(15);
            }
            else if (!scr_inventory_add(o_inventory.id))
            {
                event_user(15);
            }
        }
    }
}
else
{
    for (var i = 0; i < ds_list_size(loot_list); i++)
    {
        with (ds_list_find_value(loot_list, i))
            instance_destroy();
    }
}

if (is_array(script_array))
    script_execute(script_array[0], script_array[1]);

alarm[1] = 1;
