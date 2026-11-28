function scr_tl_good(arg0)
{
    var _k = string(arg0);
    var _comm = scr_tl_t("comm_" + string_lower(_k));
    
    if (_comm != ("comm_" + string_lower(_k)))
        return _comm;
    
    if (variable_global_exists("attribute_trade_hover") && is_numeric(global.attribute_trade_hover) && global.attribute_trade_hover >= 0 && ds_exists(global.attribute_trade_hover, ds_type_map))
    {
        var _v = ds_map_find_value(global.attribute_trade_hover, _k + "_BP");
        
        if (is_string(_v) && _v != "")
            return _v;
    }
    
    return _k;
}
