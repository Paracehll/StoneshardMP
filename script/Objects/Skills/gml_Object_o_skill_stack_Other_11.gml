if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 4770);

if (interact_id > 0 && interact_id.image_alpha == 1)
{
    if (object_is_ancestor(interact_id.object_index, o_inv_bag_parent))
    {
        var _stack_item_list = __dsDebuggerListCreate();
        var _stack_item_list_size;
        
        with (parent)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            var _loot_size = ds_list_size(_loot_list);
            
            for (var i = 0; i < _loot_size; i++)
            {
                var _loot = ds_list_find_value(_loot_list, i);
                var _loot_id = ds_list_find_value(_loot, 0);
                var _loot_stack = ds_list_find_value(_loot, 6);
                
                if (_loot_stack)
                {
                    var _item_index = ds_list_find_index(_stack_item_list, _loot_id);
                    
                    if (_item_index < 0)
                    {
                        ds_list_add(_stack_item_list, _loot_id, _loot_stack);
                    }
                    else
                    {
                        var _previous_stack = ds_list_find_value(_stack_item_list, _item_index + 1);
                        ds_list_replace(_stack_item_list, _item_index + 1, _previous_stack + _loot_stack);
                    }
                }
            }
            
            _stack_item_list_size = ds_list_size(_stack_item_list);
            
            for (var i = 0; i < _stack_item_list_size; i += 2)
                scr_gold_change_in_container(ds_list_find_value(_stack_item_list, i + 1), ds_map_find_value(data, "lootList"), data, ds_list_find_value(_stack_item_list, i));
        }
        
        with (interact_id)
        {
            for (var i = 0; i < _stack_item_list_size; i += 2)
            {
                var _item = __asset_get_index(ds_list_find_value(_stack_item_list, i));
                var _stack_limit = 100;
                
                if (_item == 3353)
                    _stack_limit = 50;
                
                ds_list_set(_stack_item_list, i + 1, scr_container_add_gold(ds_list_find_value(_stack_item_list, i + 1), _item, _stack_limit));
            }
        }
        
        var _interact_id_loot_list = ds_map_find_value(interact_id.data, "lootList");
        var _interact_id = interact_id;
        
        with (parent)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            var _loot_size = ds_list_size(_loot_list);
            var _item_array = [];
            
            for (var i = 0; i < _loot_size; i++)
            {
                var _loot = ds_list_find_value(_loot_list, i);
                var _item_id = ds_list_find_value(_loot, 0);
                var _asset = __asset_get_index(_item_id);
                var _is_break = false;
                
                with (_interact_id)
                {
                    var _can_add = true;
                    
                    if (_asset == -1)
                    {
                        _asset = _item_id;
                        
                        if (object_index == o_inv_moneybag)
                            _can_add = false;
                    }
                    
                    if (_can_add)
                    {
                        if (scr_container_add_new_item(_asset, ds_list_find_value(_loot, 6), ds_list_find_value(_loot, 5), _interact_id_loot_list, false, -4, ds_list_find_value(_loot, 1)))
                        {
                            array_push(_item_array, ds_list_find_value(_loot, 0), ds_list_find_value(_loot, 1));
                        }
                        else
                        {
                            _is_break = true;
                            break;
                        }
                    }
                }
                
                if (_is_break)
                    break;
            }
            
            var _item_array_length = array_length(_item_array);
            
            for (var i = 0; i < _item_array_length; i += 2)
                scr_delete_item_data(_loot_list, _item_array[i], _item_array[i + 1], data);
        }
        
        with (parent)
        {
            for (var i = 0; i < _stack_item_list_size; i += 2)
            {
                var _stack_count = ds_list_find_value(_stack_item_list, i + 1);
                var _item = __asset_get_index(ds_list_find_value(_stack_item_list, i));
                var _stack_limit = 100;
                
                if (_item == 3353)
                    _stack_limit = 50;
                
                if (_stack_count)
                    scr_container_add_gold(_stack_count, __asset_get_index(ds_list_find_value(_stack_item_list, i)), _stack_limit);
            }
        }
        
        _stack_item_list = __dsDebuggerListDestroy(_stack_item_list);
        delete_parent = false;
        event_user(0);
    }
    else if (is_dish_plate)
    {
        delete_parent = false;
        
        with (parent)
            scr_inventory_change_item_plate(other.interact_id);
        
        event_user(0);
    }
    else if (is_candle)
    {
        var charge_change = (parent.object_index == o_inv_candleend) ? 20 : 100;
        
        with (interact_id)
        {
            charge = min(charge + math_round((max_charge * charge_change) / 100), max_charge);
            ds_map_replace(data, "charge", charge);
        }
        
        delete_parent = false;
        instance_destroy(parent);
        event_user(0);
    }
    else if (!interact_id.duration)
    {
        var _charge = interact_id.max_charge - interact_id.charge;
        var charge_change = min(_charge, parent.charge);
        interact_id.charge += charge_change;
        parent.charge -= charge_change;
        
        if (is_bottle_for_water || object_is_ancestor(parent.object_index, o_inv_dishes_beverage) || is_milk)
        {
            delete_parent = false;
            snd = 1100;
            
            if (object_is_ancestor(interact_id.object_index, o_inv_dishes))
            {
                var _parent_charge = parent.charge;
                var _fresh = ds_map_find_value_ext(parent.data, "Fresh", -4);
                
                with (interact_id)
                {
                    if (_fresh != -4)
                        ds_map_replace(data, "Fresh", _fresh);
                    
                    var _cell = guiParent;
                    var _dishes_object = other.is_milk ? dishes_object_milk : dishes_object;
                    
                    with (scr_inventory_change_item(_dishes_object, _cell, true, _fresh != -4))
                    {
                        if (charge_change == 0)
                            charge_change = min(_parent_charge, charge);
                        
                        charge = charge_change;
                        
                        if (charge < 0)
                            charge = 0;
                    }
                }
                
                parent.charge -= charge_change;
            }
            
            with (parent)
            {
                if (charge <= 0)
                {
                    var _cell = guiParent;
                    var _dishes_object = other.is_milk ? dishes_object_milk : dishes_object;
                    scr_inventory_change_item(_dishes_object, _cell, true, false);
                }
            }
        }
        else
        {
            _charge = interact_id.max_charge - interact_id.charge;
            charge_change = min(_charge, parent.charge);
            interact_id.charge += charge_change;
            
            with (parent)
            {
                charge++;
                charge -= charge_change;
                
                if (charge < 0)
                    charge = 0;
            }
            
            if (interact_id.inmouse)
            {
                scr_guiInteractiveEventPerform(interact_id, 1);
                scr_guiInteractiveEventPerform(interact_id, 0);
            }
        }
        
        event_user(0);
    }
    else
    {
        var _charge = ds_map_find_value(interact_id.data, "MaxDuration") - ds_map_find_value(interact_id.data, "Duration");
        var charge_change = min(_charge, ds_map_find_value(parent.data, "Duration"));
        ds_map_replace(interact_id.data, "Duration", ds_map_find_value(interact_id.data, "Duration") + charge_change);
        ds_map_replace(parent.data, "Duration", ds_map_find_value(parent.data, "Duration") - charge_change);
        is_change_duration = false;
        
        if (interact_id.inmouse)
        {
            scr_guiInteractiveEventPerform(interact_id, 1);
            scr_guiInteractiveEventPerform(interact_id, 0);
        }
        
        event_user(0);
    }
}

interact_id = -4;
