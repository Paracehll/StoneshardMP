function scr_bounty_pouch_random_reward()
{
    var _get_item = asset_get_index("scr_bounty_pouch_get_item");
    
    if (_get_item == -1 || !variable_global_exists("consum_stat_data"))
        return false;
    
    var _item = script_execute(_get_item, argument[0]);
    
    if (!instance_exists(_item))
        return false;
    
    var _reward_id = ds_map_find_value_ext(_item.data, "idName", "");
    var _is_basket = _reward_id == "bounty_basket";
    
    if (!_is_basket && ds_map_find_value_ext(_item.data, "bp_level", 1) < 4)
        return false;
    
    if (!ds_exists(global.consum_stat_data, ds_type_map))
        return false;
    
    var _boss_reward = argument_count > 1 && argument[1];
    var _reward_tier = 1;
    
    if (argument_count > 2 && is_real(argument[2]))
        _reward_tier = max(1, round(argument[2]));
    
    if (!_is_basket && random(1) < gml_Script_scr_bounty_get_chance(0.01))
    {
        var _hidden_reward_fn = asset_get_index("scr_bounty_pouch_hidden_reward");
        
        if (_hidden_reward_fn != -1)
            return script_execute(_hidden_reward_fn, _item);
    }
    
    if (!variable_global_exists("bountyPouchValuablePoolTreasure") || !is_array(global.bountyPouchValuablePoolTreasure) || !variable_global_exists("bountyPouchValuablePoolOneCell") || !is_array(global.bountyPouchValuablePoolOneCell))
    {
        global.bountyPouchValuablePoolTreasure = [];
        global.bountyPouchValuablePoolOneCell = [];
        var _keys = ds_map_keys_to_array(global.consum_stat_data);
        var _key_count = array_length(_keys);
        
        for (var _key_i = 0; _key_i < _key_count; _key_i++)
        {
            var _pool_key = _keys[_key_i];
            var _pool_data = ds_map_find_value(global.consum_stat_data, _pool_key);
            
            if (!ds_exists(_pool_data, ds_type_map))
                continue;
            
            if (ds_map_find_value_ext(_pool_data, "Cat", "") != "valuable")
                continue;
            
            if (ds_map_find_value_ext(_pool_data, "Subcat", "") == "quest")
                continue;
            
            var _pool_object = asset_get_index("o_inv_" + string(_pool_key));
            
            if (_pool_object == -1 || _pool_object == asset_get_index("o_inv_bounty_moneybag") || _pool_object == asset_get_index("o_inv_bounty_basket"))
                continue;
            
            var _pool_sprite = object_get_sprite(_pool_object);
            
            if (_pool_sprite != -1)
            {
                var _pool_width = sprite_get_width(_pool_sprite);
                var _pool_height = sprite_get_height(_pool_sprite);
                
                if (_pool_width > 0 && _pool_height > 0 && _pool_width <= 81 && _pool_height <= 81)
                    array_push(global.bountyPouchValuablePoolTreasure, _pool_key);
                
                if (_pool_width == 27 && _pool_height == 27)
                    array_push(global.bountyPouchValuablePoolOneCell, _pool_key);
            }
        }
    }
    
    var _valuable_keys = _is_basket ? global.bountyPouchValuablePoolTreasure : global.bountyPouchValuablePoolOneCell;
    var _reward_pool_count = array_length(_valuable_keys);
    
    if (_reward_pool_count <= 0)
        return false;
    
    var _had_add_failure = false;
    
    repeat (30)
    {
        var _key = _valuable_keys[irandom(_reward_pool_count - 1)];
        
        if (_boss_reward)
        {
            var _sample_count = clamp(3 + (_reward_tier * 2), 5, 12);
            var _best_price = -1;
            
            repeat (_sample_count)
            {
                var _sample_key = _valuable_keys[irandom(_reward_pool_count - 1)];
                var _sample_data = ds_map_find_value(global.consum_stat_data, _sample_key);
                var _sample_price = 0;
                
                if (ds_exists(_sample_data, ds_type_map))
                    _sample_price = ds_map_find_value_ext(_sample_data, "Price", 0);
                
                if (!is_real(_sample_price))
                    _sample_price = 0;
                
                if (_sample_price > _best_price)
                {
                    _best_price = _sample_price;
                    _key = _sample_key;
                }
            }
        }
        
        var _obj = asset_get_index("o_inv_" + string(_key));
        
        if (_obj == -1 || _obj == asset_get_index("o_inv_bounty_moneybag") || _obj == asset_get_index("o_inv_bounty_basket"))
            continue;
        
        var _candidate = scr_inventory_add_item(_obj, _item, -4, true, -4, false);
        
        if (!instance_exists(_candidate))
            continue;
        
        var _max_reward_cells = _is_basket ? 3 : 1;
        var _valid = variable_instance_exists(_candidate, "cells_x") && variable_instance_exists(_candidate, "cells_y") && _candidate.cells_x > 0 && _candidate.cells_y > 0 && _candidate.cells_x <= _max_reward_cells && _candidate.cells_y <= _max_reward_cells;
        
        if (_valid && variable_instance_exists(_candidate, "is_quest") && _candidate.is_quest)
            _valid = false;
        
        var _reward_name = _candidate.name;
        var _amount = 1;
        
        if (_valid && _is_basket && _obj == asset_get_index("o_inv_exchange_bill"))
        {
            var _bill_tier = clamp(round(_reward_tier), 1, 5);
            _amount = _boss_reward ? irandom_range(100 * _bill_tier, 300 * _bill_tier) : irandom_range(20 * _bill_tier, 60 * _bill_tier);
        }
        else if (_valid && _is_basket && variable_instance_exists(_candidate, "can_stack") && _candidate.can_stack)
        {
            _amount = irandom_range(1, max(1, min(5, _candidate.stack_limit)));
        }
        
        instance_destroy(_candidate);
        
        if (!_valid)
            continue;
        
        var _left = _amount;
        var _is_added = false;
        
        with (_item)
        {
            _is_added = scr_container_add_new_item(_obj, _amount);
            _left = stack_left;
        }
        
        var _added = _is_added ? _amount : (_amount - _left);
        
        if (_added > 0)
        {
            if (global.language == 3)
            {
                if (_is_basket)
                    scr_actionsLogAddMessage("~treasure~随机寻宝背包：~/~ +~lg~" + string(_added) + "~/~ " + _reward_name);
                else
                    scr_actionsLogAddMessage("~y~随机钱袋：~/~ +~lg~" + string(_added) + "~/~ " + _reward_name);
            }
            else if (_is_basket)
            {
                scr_actionsLogAddMessage("~treasure~Random Treasure Backpack:~/~ +~lg~" + string(_added) + "~/~ " + _reward_name);
            }
            else
            {
                scr_actionsLogAddMessage("~y~Random Pouch:~/~ +~lg~" + string(_added) + "~/~ " + _reward_name);
            }
            
            return true;
        }
        
        _had_add_failure = true;
    }
    
    var _notice_fn = asset_get_index("scr_bounty_revamp_allow_full_notice");
    
    if (_had_add_failure && (_notice_fn == -1 || script_execute(_notice_fn, _item)))
    {
        if (global.language == 3)
        {
            if (_is_basket)
                scr_actionsLogAddMessage("~treasure~随机寻宝背包~/~ 已 ~r~装满~/~");
            else
                scr_actionsLogAddMessage("~y~随机钱袋~/~ 已 ~r~装满~/~");
        }
        else if (_is_basket)
        {
            scr_actionsLogAddMessage("~treasure~Random Treasure Backpack~/~ is ~r~full~/~");
        }
        else
        {
            scr_actionsLogAddMessage("~y~Random Pouch~/~ is ~r~full~/~");
        }
    }
    
    return false;
}
