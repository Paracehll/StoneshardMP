function scr_is_buying(arg0)
{
    if (!ds_map_find_value(data, "identified"))
    {
        trade_message = ds_list_find_value(global.context_menu, 37);
        return false;
    }
    
    if (ds_map_find_value(data, "is_cursed") && !arg0.is_buys_curse_item)
    {
        trade_message = ds_list_find_value(global.context_menu, 107);
        return false;
    }
    
    if (object_index == o_inv_moneybag || object_index == o_inv_moneybagbank)
    {
        if (ds_list_size(ds_map_find_value(data, "lootList")))
        {
            trade_message = ds_list_find_value(global.context_menu, 37);
            return false;
        }
    }
    else
    {
        if (instance_is(id, 4776))
        {
            trade_message = ds_list_find_value(global.context_menu, 37);
            return false;
        }
        
        if (base_price == 0)
        {
            trade_message = ds_list_find_value(global.context_menu, 37);
            return false;
        }
        
        if (scr_npc_check_item_stolen_location(arg0) && !arg0.Stolen_Goods)
        {
            trade_message = ds_list_find_value(global.context_menu, 108);
            return false;
        }
        
        if (object_is_ancestor(object_index, c_inv_moneybag))
        {
            var _list = ds_map_find_value(data, "lootList");
            
            if (ds_exists(_list, ds_type_list) && ds_list_size(_list) > 0)
            {
                trade_message = ds_list_find_value(global.context_menu, 108);
                return false;
            }
        }
    }
    
    var _bp_protected_trade_item = object_index == asset_get_index("o_inv_bounty_moneybag") || object_index == asset_get_index("o_inv_bounty_basket") || object_index == asset_get_index("o_inv_bounty_shop_contract") || object_index == asset_get_index("o_inv_bounty_cache") || object_index == asset_get_index("o_inv_recipe_bounty_basket_recipe");
    
    if (!_bp_protected_trade_item && variable_instance_exists(id, "idName"))
        _bp_protected_trade_item = idName == "BountyMoneybag" || idName == "bounty_basket" || idName == "bounty_shop_contract" || idName == "bounty_cache" || idName == "recipe_bounty_basket_recipe";
    
    if (!_bp_protected_trade_item && variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map))
        _bp_protected_trade_item = ds_map_find_value_ext(data, "bounty_equipment", false);
    
    if (_bp_protected_trade_item)
    {
        trade_message = ds_list_find_value(global.context_menu, 37);
        return false;
    }
    
    var _item_id = idName;
    var _item_tier = Tier;
    var _item_tags;
    
    if (object_is_ancestor(object_index, o_inv_consum))
    {
        var _item_data = ds_map_find_value(global.consum_stat_data, _item_id);
        _item_tags = ds_map_find_value(_item_data, "tags");
    }
    else
    {
        _item_tags = ds_map_find_value_ext(data, "tags", "N/A");
    }
    
    var _tags = arg0.Buying_Tags;
    var _quality = arg0.Buying_Quality;
    var _tier = arg0.Buying_Tier;
    var _loot_list = arg0.buying_loot_object;
    var _size = ds_list_size(_loot_list);
    
    for (var i = 0; i < _size; i += 2)
    {
        if (ds_list_find_value(_loot_list, i) == object_index)
            return scr_trade_check_durability(arg0);
    }
    
    if (_tier == 0 || object_is_ancestor(object_index, o_inv_consum) || _tier <= _item_tier)
    {
        if (_quality == "" || object_is_ancestor(object_index, o_inv_consum) || _quality == ds_map_find_value(data, "quality"))
        {
            if (_tags == "" || scr_weapon_tags_compare(string_split_custom(_item_tags, " "), _tags))
            {
                _loot_list = arg0.buying_loot_category;
                _size = ds_list_size(_loot_list);
                var _is_correct_category = false;
                
                for (var i = 0; i < _size; i += 2)
                {
                    var _category = ds_list_find_value(_loot_list, i);
                    
                    if (ds_list_find_index(category, _category) >= 0)
                    {
                        if (_category == "food" || _category == "beverage" || _category == "alcohol" || _category == "medicine")
                            return true;
                        else
                            return scr_trade_check_material(arg0) && scr_trade_check_durability(arg0);
                    }
                }
                
                if (!_is_correct_category)
                {
                    trade_message = ds_list_find_value(global.context_menu, 37);
                    return false;
                }
            }
            else
            {
                trade_message = ds_list_find_value(global.context_menu, 108);
                return false;
            }
        }
        else
        {
            trade_message = ds_list_find_value(global.context_menu, 107);
            return false;
        }
    }
    else
    {
        trade_message = ds_list_find_value(global.context_menu, 106);
        return false;
    }
}

function scr_trade_check_material(arg0)
{
    var _material_list = arg0.buying_material_list;
    
    if (ds_list_size(_material_list) == 0)
        return true;
    
    if (ds_list_find_index(_material_list, Material) < 0)
    {
        trade_message = ds_list_find_value(global.context_menu, 109);
        return false;
    }
    else
    {
        return true;
    }
}

function scr_trade_check_durability(arg0)
{
    if (ds_map_find_value_ext(data, "Duration", 0) < ((ds_map_find_value_ext(data, "MaxDuration", 0) * arg0.Durability_Threshold) / 100))
    {
        trade_message = ds_list_find_value(global.context_menu, 105);
        return false;
    }
    
    return true;
}
