function scr_bounty_shop_generate_stock()
{
    var _contract = argument[0];
    var _trade = argument[1];
    
    if (!instance_exists(_contract) || !instance_exists(_trade))
        return false;
    
    var _pouch_level_fn = asset_get_index("scr_bounty_shop_get_pouch_level");
    var _roll_tier_fn = asset_get_index("scr_bounty_shop_roll_tier");
    var _bounty_ensure_fn = asset_get_index("scr_bounty_equipment_ensure");
    var _rank_fn = asset_get_index("scr_bounty_shop_get_rank");
    var _cache_ensure_fn = asset_get_index("scr_bounty_cache_item_ensure");
    var _cache_obj = asset_get_index("o_inv_bounty_cache");
    
    if (_pouch_level_fn == -1 || _roll_tier_fn == -1 || _bounty_ensure_fn == -1 || _rank_fn == -1 || _cache_ensure_fn == -1 || _cache_obj == -1)
        return false;
    
    var _pouch_level = script_execute(_pouch_level_fn);
    var _points = ds_map_find_value_ext(_contract.data, "bounty_shop_points", 0);
    var _rank = script_execute(_rank_fn, _points);
    __dsDebuggerListClear(global.item_buffer);
    
    if (!ds_map_find_value_ext(_contract.data, "bounty_shop_first_stock_generated", false))
    {
        var _first_bounty_item = -4;
        
        with (_trade)
            _first_bounty_item = scr_inventory_add_weapon("Kitchen Knife", 1, true, true, true, true);
        
        var _first_stock_complete = instance_exists(_first_bounty_item);
        
        if (instance_exists(_first_bounty_item))
            _first_stock_complete = script_execute(_bounty_ensure_fn, _first_bounty_item, 5);
        
        for (var _first_cache_level = 1; _first_cache_level <= 6; _first_cache_level++)
        {
            var _first_cache_item = -4;
            
            with (_trade)
                _first_cache_item = scr_inventory_add_item(_cache_obj);
            
            if (instance_exists(_first_cache_item))
            {
                if (!script_execute(_cache_ensure_fn, _first_cache_item, _first_cache_level))
                    _first_stock_complete = false;
            }
            else
            {
                _first_stock_complete = false;
            }
        }
        
        if (_first_stock_complete)
            ds_map_set(_contract.data, "bounty_shop_first_stock_generated", true);
    }
    
    var _equipment_min = [8, 9, 10, 12, 13, 14, 16, 18];
    var _equipment_max = [10, 11, 12, 15, 16, 17, 20, 22];
    var _consum_min = [6, 6, 7, 8, 9, 9, 10, 12];
    var _consum_max = [8, 9, 9, 10, 11, 12, 14, 16];
    var _rare_chance = [3, 4, 5, 7, 8, 9, 11, 13];
    var _uncommon_chance = [15, 18, 20, 25, 28, 30, 35, 40];
    var _equipment_count = irandom_range(_equipment_min[_rank], _equipment_max[_rank]);
    
    repeat (_equipment_count)
    {
        var _tier = script_execute(_roll_tier_fn, _pouch_level, _rank);
        var _weapon = scr_find_weapon_params(_tier, _tier, "all", "all", "aldor common uncommon rare brynn aldwynn maen elven nistra fjall skadia magic", true, "all", true);
        
        if (!__is_undefined(_weapon) && _weapon != -4)
        {
            var _make_bounty = random(1) < gml_Script_scr_bounty_get_chance(clamp(_points / 10000, 0, 1) * 0.35);
            var _quality = 1;
            
            if (!_make_bounty)
            {
                var _quality_roll = random(1);
                
                if (_quality_roll < gml_Script_scr_bounty_get_chance(_rare_chance[_rank] / 100))
                    _quality = 3;
                else if (_quality_roll < gml_Script_scr_bounty_get_chance(_uncommon_chance[_rank] / 100))
                    _quality = 2;
            }
            
            var _generated = -4;
            
            with (_trade)
                _generated = scr_inventory_add_weapon(_weapon, _quality, true, true, true, true);
            
            if (_make_bounty && instance_exists(_generated))
                script_execute(_bounty_ensure_fn, _generated, _tier);
        }
    }
    
    var _categories = ["medicine", "food", "drug", "tool"];
    var _consum_count = irandom_range(_consum_min[_rank], _consum_max[_rank]);
    
    repeat (_consum_count)
    {
        var _category = _categories[irandom(array_length(_categories) - 1)];
        
        with (_trade)
            scr_inventory_add_consum_category(_category, "aldor common uncommon", true);
    }
    
    var _cache_roll_fn = asset_get_index("scr_bounty_cache_roll_level");
    var _cache_count_min = [6, 6, 7, 8, 8, 9, 10, 11];
    var _cache_count_max = [11, 11, 12, 13, 13, 14, 15, 16];
    
    if (_cache_roll_fn != -1 && _cache_ensure_fn != -1 && _cache_obj != -1)
    {
        var _cache_count = irandom_range(_cache_count_min[_rank], _cache_count_max[_rank]);
        
        repeat (_cache_count)
        {
            var _cache_level = script_execute(_cache_roll_fn, _rank);
            var _cache_item = -4;
            
            with (_trade)
                _cache_item = scr_inventory_add_item(_cache_obj);
            
            if (instance_exists(_cache_item))
                script_execute(_cache_ensure_fn, _cache_item, _cache_level);
        }
    }
    
    var _stock_min = [20, 24, 28, 32, 36, 40, 44, 48];
    var _count_fn = asset_get_index("scr_bounty_shop_count_stock");
    var _stock_count = (_count_fn == -1) ? _stock_min[_rank] : script_execute(_count_fn, _trade);
    var _fill_attempts = 0;
    
    while (_stock_count < _stock_min[_rank] && _fill_attempts < 80)
    {
        var _category = _categories[irandom(array_length(_categories) - 1)];
        
        with (_trade)
            scr_inventory_add_consum_category(_category, "aldor common uncommon", true);
        
        _fill_attempts++;
        _stock_count = script_execute(_count_fn, _trade);
    }
    
    with (_trade)
    {
        repeat (5)
            scr_inventory_add_item(1152, id, 10000);
    }
    
    ds_map_set(_contract.data, "bounty_shop_stock_ready", true);
    ds_map_set(_contract.data, "bounty_shop_restock_timestamp", scr_timeGetTimestamp());
    return true;
}
