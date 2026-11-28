function scr_bounty_pouch_hidden_reward()
{
    var _item = argument[0];
    
    if (!instance_exists(_item) || !variable_global_exists("consum_stat_data") || !ds_exists(global.consum_stat_data, ds_type_map))
        return false;
    
    var _custom_key = "bounty_basket_recipe";
    var _custom_object = asset_get_index("o_inv_recipe_bounty_basket_recipe");
    var _custom_learned = false;
    var _opened_schematics = scr_atr("recipesConsumsOpened");
    
    if (!__is_undefined(_opened_schematics) && ds_exists(_opened_schematics, ds_type_list))
        _custom_learned = ds_list_find_index(_opened_schematics, _custom_key) != -1;
    
    var _custom_owned = false;
    var _has_object_fn = asset_get_index("scr_bounty_pouch_player_has_object");
    
    if (_has_object_fn != -1)
        _custom_owned = script_execute(_has_object_fn, "o_inv_recipe_bounty_basket_recipe");
    
    var _reward_object = -1;
    var _reward_name = "";
    
    if (!_custom_learned && !_custom_owned && _custom_object != -1)
    {
        _reward_object = _custom_object;
        
        if (global.language == 3)
            _reward_name = "随机寻宝背包图纸";
        else
            _reward_name = "Random Treasure Backpack Schematic";
    }
    else
    {
        if (!variable_global_exists("bountyPouchFoodRecipePool") || !is_array(global.bountyPouchFoodRecipePool))
        {
            global.bountyPouchFoodRecipePool = [];
            var _consum_keys = ds_map_keys_to_array(global.consum_stat_data);
            
            for (var _key_i = 0; _key_i < array_length(_consum_keys); _key_i++)
            {
                var _stat_key = _consum_keys[_key_i];
                var _stat_data = ds_map_find_value(global.consum_stat_data, _stat_key);
                
                if (!ds_exists(_stat_data, ds_type_map) || ds_map_find_value_ext(_stat_data, "Cat", "") != "recipe" || string_pos("recipe_", _stat_key) != 1)
                    continue;
                
                var _recipe_key = string_delete(_stat_key, 1, 7);
                var _recipe_object = asset_get_index("o_inv_" + _stat_key);
                
                if (_recipe_object != -1)
                    array_push(global.bountyPouchFoodRecipePool, [_recipe_key, _recipe_object]);
            }
        }
        
        var _opened_food = scr_atr("recipesFoodOpened");
        var _unlearned = [];
        
        for (var _recipe_i = 0; _recipe_i < array_length(global.bountyPouchFoodRecipePool); _recipe_i++)
        {
            var _recipe_entry = global.bountyPouchFoodRecipePool[_recipe_i];
            var _recipe_key = _recipe_entry[0];
            
            if (__is_undefined(_opened_food) || !ds_exists(_opened_food, ds_type_list) || ds_list_find_index(_opened_food, _recipe_key) == -1)
                array_push(_unlearned, _recipe_entry);
        }
        
        if (array_length(_unlearned) > 0)
        {
            var _choice = _unlearned[irandom(array_length(_unlearned) - 1)];
            var _food_key = _choice[0];
            _reward_object = _choice[1];
            _reward_name = ds_map_find_value_ext(global.consum_name, _food_key, _food_key);
            
            if (global.language == 3)
                _reward_name = "菜谱：" + _reward_name;
            else
                _reward_name = "Recipe: " + _reward_name;
        }
        else
        {
            _reward_object = asset_get_index("o_inv_diamond");
            _reward_name = ds_map_find_value_ext(global.consum_name, "diamond", (global.language == 3) ? "钻石" : "Diamond");
        }
    }
    
    if (_reward_object == -1)
        return false;
    
    var _reward_added = false;
    
    with (_item)
        _reward_added = scr_container_add_new_item(_reward_object, 1);
    
    if (_reward_added)
    {
        if (_reward_object == _custom_object)
        {
            var _contract_fn = asset_get_index("scr_bounty_revamp_carried_contract");
            var _mark_fn = asset_get_index("scr_bounty_revamp_blueprint_mark_delivered");
            
            if (_contract_fn != -1 && _mark_fn != -1)
                script_execute(_mark_fn, script_execute(_contract_fn));
        }
        
        if (global.language == 3)
            scr_actionsLogAddMessage("~y~随机钱袋：~/~ 获得 ~lg~" + _reward_name + "~/~");
        else
            scr_actionsLogAddMessage("~y~Random Pouch:~/~ obtained ~lg~" + _reward_name + "~/~");
        
        return true;
    }
    
    var _notice_fn = asset_get_index("scr_bounty_revamp_allow_full_notice");
    
    if (_notice_fn == -1 || script_execute(_notice_fn, _item))
    {
        if (global.language == 3)
            scr_actionsLogAddMessage("~y~随机钱袋~/~ 已 ~r~装满~/~，未能放入隐藏物品");
        else
            scr_actionsLogAddMessage("~y~Random Pouch~/~ is ~r~full~/~; the hidden item could not be added");
    }
    
    return false;
}
