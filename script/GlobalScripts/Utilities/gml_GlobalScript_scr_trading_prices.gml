function scr_trading_prices(arg0)
{
    var trade_price = 0;
    
    for (var i = 0; i < ds_list_size(argument[0].buying_loot_category); i += 2)
    {
        if (ds_list_find_index(category, ds_list_find_value(argument[0].buying_loot_category, i)) >= 0)
            trade_price += ds_list_find_value(argument[0].buying_loot_category, i + 1);
    }
    
    for (var i = 0; i < ds_list_size(argument[0].buying_loot_material); i += 2)
    {
        if (ds_list_find_value(argument[0].buying_loot_material, i) == Material)
            trade_price += ds_list_find_value(argument[0].buying_loot_material, i + 1);
    }
    
    return trade_price;
}
