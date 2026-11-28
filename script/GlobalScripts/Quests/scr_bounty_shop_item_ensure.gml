function scr_bounty_shop_item_ensure()
{
    var _item = argument[0];
    var _show_collection = argument_count > 1 && argument[1];
    
    if (!instance_exists(_item) || !variable_instance_exists(_item, "data") || !is_numeric(_item.data) || !ds_exists(_item.data, ds_type_map))
        return false;
    
    if (ds_map_find_value_ext(_item.data, "idName", "") != "bounty_shop_contract")
        return false;
    
    var _old_schema = ds_map_find_value_ext(_item.data, "bounty_shop_schema_version", 0);
    
    if (_old_schema < 2 && ds_map_exists(_item.data, "bounty_shop_points"))
    {
        var _legacy_points = max(0, ds_map_find_value_ext(_item.data, "bounty_shop_points", 0));
        var _migrated_points = 0;
        
        if (_legacy_points <= 30)
            _migrated_points = _legacy_points * 10;
        else if (_legacy_points <= 90)
            _migrated_points = 300 + ((_legacy_points - 30) * 10);
        else if (_legacy_points <= 200)
            _migrated_points = 900 + ((_legacy_points - 90) * 8.181818181818182);
        else
            _migrated_points = 1800 + ((min(_legacy_points, 400) - 200) * 6);
        
        ds_map_set(_item.data, "bounty_shop_points", clamp(_migrated_points, 0, 3000));
    }
    
    if (_old_schema < 3 && ds_map_exists(_item.data, "bounty_shop_points"))
    {
        var _previous_points = clamp(ds_map_find_value_ext(_item.data, "bounty_shop_points", 0), 0, 3000);
        var _expanded_points = 0;
        
        if (_previous_points <= 300)
            _expanded_points = _previous_points * 5;
        else if (_previous_points <= 900)
            _expanded_points = 1500 + ((_previous_points - 300) * 2.5);
        else if (_previous_points <= 1800)
            _expanded_points = 3000 + ((_previous_points - 900) * 4.444444444444445);
        else
            _expanded_points = 7000 + ((_previous_points - 1800) * 1.25);
        
        ds_map_set(_item.data, "bounty_shop_points", clamp(_expanded_points, 0, 8500));
    }
    
    ds_map_set(_item.data, "bounty_shop_schema_version", 3);
    
    if (!ds_map_exists(_item.data, "bounty_shop_points"))
        ds_map_add(_item.data, "bounty_shop_points", 0);
    
    if (ds_map_exists(_item.data, "bounty_shop_refresh_points"))
        ds_map_delete(_item.data, "bounty_shop_refresh_points");
    
    if (!ds_map_exists(_item.data, "bounty_shop_restock_timestamp"))
        ds_map_add(_item.data, "bounty_shop_restock_timestamp", scr_timeGetTimestamp());
    
    if (!ds_map_exists(_item.data, "bounty_shop_stock_ready"))
        ds_map_add(_item.data, "bounty_shop_stock_ready", false);
    
    if (!ds_map_exists(_item.data, "bounty_shop_first_stock_generated"))
        ds_map_add(_item.data, "bounty_shop_first_stock_generated", ds_map_find_value_ext(_item.data, "bounty_shop_stock_ready", false));
    
    if (!ds_map_exists(_item.data, "bounty_shop_gold"))
        ds_map_add(_item.data, "bounty_shop_gold", 12000);
    
    if (!ds_map_exists(_item.data, "bounty_shop_summon_window"))
        ds_map_add(_item.data, "bounty_shop_summon_window", -1);
    
    if (!ds_map_exists(_item.data, "bounty_shop_summon_warn_window"))
        ds_map_add(_item.data, "bounty_shop_summon_warn_window", -1);
    
    var _stock = ds_map_find_value_ext(_item.data, "bounty_shop_stock", -4);
    
    if (!ds_exists(_stock, ds_type_list))
    {
        if (ds_map_exists(_item.data, "bounty_shop_stock"))
            ds_map_delete(_item.data, "bounty_shop_stock");
        
        ds_map_add_list(_item.data, "bounty_shop_stock", __dsDebuggerListCreate());
    }
    
    var _runtime = asset_get_index("scr_bounty_shop_runtime_init");
    
    if (_runtime != -1)
        script_execute(_runtime, _item);
    
    var _points = clamp(ds_map_find_value_ext(_item.data, "bounty_shop_points", 0), 0, 10000);
    ds_map_set(_item.data, "bounty_shop_points", _points);
    var _rank_fn = asset_get_index("scr_bounty_shop_get_rank");
    var _rank = (_rank_fn == -1) ? 0 : script_execute(_rank_fn, _points);
    var _buy = [1.8, 1.7, 1.6, 1.48, 1.38, 1.28, 1.18, 1.1];
    var _sell = [0.08, 0.09, 0.1, 0.12, 0.14, 0.16, 0.19, 0.22];
    var _restock_hours = [72, 60, 54, 48, 42, 36, 30, 24];
    var _pouch_level = 1;
    var _pouch_level_fn = asset_get_index("scr_bounty_shop_get_pouch_level");
    
    if (_pouch_level_fn != -1)
        _pouch_level = script_execute(_pouch_level_fn);
    
    var _tier_min = [2, 3, 4, 5];
    var _tier_max = [3, 4, 5, 5];
    var _rank_cn = ["陌生", "初识", "熟悉", "认可", "友好", "尊敬", "崇敬", "传奇"];
    var _rank_en = ["Unknown", "Acquainted", "Familiar", "Recognized", "Friendly", "Respected", "Revered", "Legendary"];
    var _buying_rate_fields = ["Food_BP", "Beverage_BP", "Alcohol_BP", "Medicine_BP", "Jewelry_BP", "Valuable_BP", "Drug_BP", "Scroll_BP", "Junk_BP", "Ingredient_BP", "Commodity_BP", "Curse_BP", "Treasure_BP", "Treatise_BP", "Weapon_BP", "Armor_BP", "Book_BP", "Material_BP", "Tool_BP", "Bag_BP", "Backpack_BP", "Additive_BP", "Ammo_BP", "Herb_BP", "Recipe_BP", "Schematic_BP"];
    var _contract_loot_object = asset_get_index("o_loot_bounty_shop_contract");
    
    with (_item)
    {
        idName = "bounty_shop_contract";
        ds_map_set(data, "idName", idName);
        base_price = 0;
        price = 0;
        can_stack = false;
        charge = 0;
        delete_after_use = false;
        can_equip = false;
        additional_category = "BountyShop";
        
        if (object_index == _contract_loot_object)
        {
            sprite_index = asset_get_index("s_loot_bounty_shop_contract");
            image_index = 0;
        }
        else
        {
            s_index = asset_get_index("s_inv_bounty_shop_contract");
            i_index = 0;
        }
        
        image_speed = 0;
        bounty_shop_buy_multiplier = _buy[_rank];
        bounty_shop_sell_multiplier = _sell[_rank];
        Restock_Time = _restock_hours[_rank];
        SP_Mod = bounty_shop_buy_multiplier;
        BP_Mod = 1;
        
        for (var _i = 0; _i < array_length(_buying_rate_fields); _i++)
            variable_instance_set(id, _buying_rate_fields[_i], bounty_shop_sell_multiplier);
        
        Equipment_Tier_Min = _tier_min[_pouch_level - 1];
        Equipment_Tier_Max = _tier_max[_pouch_level - 1];
        gold = ds_map_find_value_ext(data, "bounty_shop_gold", 12000);
        
        if (global.language == 3)
        {
            name = "赏金商会契约";
            mid_text = "~y~商会声望~/~：" + _rank_cn[_rank] + "\n" + "~y~赏金点数~/~：" + string(floor(_points)) + "/10000" + "\n" + "~r~契约仅此一份，丢失无法补发。~/~";
            desc = "右键打开赏金商店或选择商会委托。声望提升商品品质、库存与补货速度。";
        }
        else
        {
            name = "Bounty Guild Contract";
            mid_text = "~y~Guild Standing~/~: " + _rank_en[_rank] + "\n" + "~y~Bounty Points~/~: " + string(floor(_points)) + "/10000" + "\n" + "~r~This contract is unique and cannot be replaced if lost.~/~";
            desc = "Right-click for the bounty shop or guild commissions. Standing improves quality, stock and restocks.";
        }
        
        var _detail_fns = ["scr_bounty_revamp_contract_progress", "scr_bounty_revamp_commission_summary", "scr_bounty_revamp_blueprint_summary"];
        
        for (var _detail_i = 0; _detail_i < array_length(_detail_fns); _detail_i++)
        {
            var _detail_fn = asset_get_index(_detail_fns[_detail_i]);
            
            if (_detail_fn != -1)
            {
                var _detail = script_execute(_detail_fn, id);
                
                if (_detail != "")
                    mid_text += ("\n" + _detail);
            }
        }
        
        if (_show_collection)
        {
            var _collection_fn = asset_get_index("scr_bounty_revamp_collection_text");
            
            if (_collection_fn != -1)
            {
                var _collection_text = script_execute(_collection_fn);
                
                if (_collection_text != "")
                    mid_text += ("\n" + _collection_text);
            }
        }
        
        ds_map_set(data, "Name", name);
        ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));
        ds_map_set(data, "charge", 0);
    }
    
    return true;
}
