function scr_tl_game_term(arg0, arg1)
{
    if (variable_global_exists("attribute_trade_hover") && is_numeric(global.attribute_trade_hover) && global.attribute_trade_hover >= 0 && ds_exists(global.attribute_trade_hover, ds_type_map))
    {
        var _v = ds_map_find_value(global.attribute_trade_hover, arg0);
        
        if (is_string(_v) && _v != "")
            return _v;
    }
    
    return scr_tl_t(arg1);
}
