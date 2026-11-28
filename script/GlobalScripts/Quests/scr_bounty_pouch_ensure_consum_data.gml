function scr_bounty_pouch_ensure_consum_data()
{
    if (!variable_global_exists("consum_stat_data"))
        exit;
    
    if (!ds_exists(global.consum_stat_data, ds_type_map))
        exit;
    
    if (!ds_map_exists(global.consum_stat_data, "moneybag"))
        exit;
    
    var _src = ds_map_find_value(global.consum_stat_data, "moneybag");
    
    if (!ds_exists(_src, ds_type_map))
        exit;
    
    if (!ds_map_exists(global.consum_stat_data, "BountyMoneybag"))
    {
        var _pouch_clone = ds_map_clone(_src);
        ds_map_replace(_pouch_clone, "Price", 8888);
        ds_map_add_map(global.consum_stat_data, "BountyMoneybag", _pouch_clone);
    }
    
    if (!ds_map_exists(global.consum_stat_data, "bounty_basket") && ds_map_exists(global.consum_stat_data, "backpack_treasure"))
    {
        var _basket_src = ds_map_find_value(global.consum_stat_data, "backpack_treasure");
        
        if (ds_exists(_basket_src, ds_type_map))
        {
            var _basket_clone = ds_map_clone(_basket_src);
            ds_map_replace(_basket_clone, "Price", 24000);
            ds_map_add_map(global.consum_stat_data, "bounty_basket", _basket_clone);
        }
    }
    
    if (!ds_map_exists(global.consum_stat_data, "recipe_bounty_basket_recipe") && ds_map_exists(global.consum_stat_data, "recipe_rope"))
    {
        var _recipe_src = ds_map_find_value(global.consum_stat_data, "recipe_rope");
        
        if (ds_exists(_recipe_src, ds_type_map))
        {
            var _recipe_clone = ds_map_clone(_recipe_src);
            ds_map_replace(_recipe_clone, "Price", 5000);
            ds_map_add_map(global.consum_stat_data, "recipe_bounty_basket_recipe", _recipe_clone);
        }
    }
    
    if (!ds_map_exists(global.consum_stat_data, "bounty_shop_contract") && ds_map_exists(global.consum_stat_data, "recipe_rope"))
    {
        var _shop_src = ds_map_find_value(global.consum_stat_data, "recipe_rope");
        
        if (ds_exists(_shop_src, ds_type_map))
        {
            var _shop_clone = ds_map_clone(_shop_src);
            ds_map_replace(_shop_clone, "Price", 0);
            ds_map_add_map(global.consum_stat_data, "bounty_shop_contract", _shop_clone);
        }
    }
    
    if (!ds_map_exists(global.consum_stat_data, "bounty_cache") && ds_map_exists(global.consum_stat_data, "recipe_rope"))
    {
        var _cache_src = ds_map_find_value(global.consum_stat_data, "recipe_rope");
        
        if (ds_exists(_cache_src, ds_type_map))
        {
            var _cache_clone = ds_map_clone(_cache_src);
            ds_map_replace(_cache_clone, "Price", 1000);
            ds_map_replace(_cache_clone, "Cat", "treasure");
            ds_map_replace(_cache_clone, "Subcat", "");
            ds_map_replace(_cache_clone, "tier", 1);
            ds_map_add_map(global.consum_stat_data, "bounty_cache", _cache_clone);
        }
    }
}
