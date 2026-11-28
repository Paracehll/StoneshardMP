function scr_item_can_add_to_container(arg0, arg1 = id, arg2 = true)
{
    if (arg2)
    {
        var _bp_target_object = arg0.object_index;
        var _bp_random_container = _bp_target_object == asset_get_index("o_inv_bounty_basket");
        
        if (_bp_target_object == asset_get_index("o_inv_bounty_moneybag") && variable_instance_exists(arg0, "data") && is_numeric(arg0.data) && ds_exists(arg0.data, ds_type_map) && ds_map_find_value_ext(arg0.data, "bp_level", 1) >= 4)
            _bp_random_container = true;
        
        if (_bp_random_container)
        {
            var _bp_nested_container = arg1.object_index == asset_get_index("o_inv_bounty_moneybag") || arg1.object_index == asset_get_index("o_inv_bounty_basket") || arg1.object_index == asset_get_index("o_inv_bounty_shop_contract");
            
            if (!_bp_nested_container && variable_instance_exists(arg1, "data") && is_numeric(arg1.data) && ds_exists(arg1.data, ds_type_map))
            {
                var _bp_nested_list = ds_map_find_value_ext(arg1.data, "lootList", -4);
                _bp_nested_container = ds_exists(_bp_nested_list, ds_type_list);
            }
            
            if (_bp_nested_container)
                return false;
        }
        
        var _container_object = arg0.object_index;
        var _container_content_type = arg0.contentType;
        
        if (_container_object == 4758 || _container_object == 4774 || _container_object == 9682 || _container_object == 9683)
        {
            return arg1.is_purse;
        }
        else if (_container_content_type == 4776)
        {
            return arg1.is_purse;
        }
        else if (_container_content_type == 3666 || object_is_ancestor(_container_object, o_inv_bag_belt_parent) || _container_object == 2697)
        {
            return arg1.is_purse || arg1.type == "Ring" || arg1.type == "Amulet";
        }
        else if (_container_content_type == 3609)
        {
            return arg1.is_tactical_gear;
        }
        else if (_container_content_type == 5177)
        {
            return arg1.is_bottle_slot;
        }
        else if (_container_content_type == 5179)
        {
            return arg1.is_medicine;
        }
        else if (_container_content_type == 5259)
        {
            return arg1.is_pot;
        }
        else if (_container_content_type == 1940 && arg1.is_pot)
        {
            return false;
        }
        else if (_container_content_type == 1940 && arg1.is_alcohol)
        {
            return true;
        }
        else if (_container_object == 9689 || _container_object == 9690)
        {
            if (object_is_ancestor(arg1.object_index, o_inv_scroll_parent))
                return true;
            
            return false;
        }
        else if (_container_content_type == 1021 && arg1.object_index == o_inv_fleawort)
        {
            return true;
        }
        else if (_container_object == 5072 && (arg1.cells_x != 1 || arg1.cells_y != 1))
        {
            return false;
        }
        else
        {
            return arg1.object_index == _container_content_type || object_is_ancestor(arg1.object_index, _container_content_type);
        }
    }
    else if (arg0 == 5177)
    {
        return arg1.is_bottle_slot;
    }
    else if (arg0 == 5179)
    {
        return arg1.is_medicine;
    }
    else if (arg0 == 5259)
    {
        return arg1.is_pot;
    }
    else if (arg0 == 1940 && arg1.is_pot)
    {
        return false;
    }
    else if (arg0 == 1940 && arg1.is_alcohol)
    {
        return true;
    }
    else if (arg0 == 1021 && arg1.object_index == o_inv_fleawort)
    {
        return true;
    }
    else if (arg0 == 4776)
    {
        return arg1.is_purse;
    }
    else if (arg0 == 3666)
    {
        return arg1.is_purse || arg1.type == "Ring" || arg1.type == "Amulet";
    }
    else if (arg0 == 3609)
    {
        return arg1.is_tactical_gear;
    }
    else
    {
        return arg1.object_index == arg0 || object_is_ancestor(arg1.object_index, arg0);
    }
}
