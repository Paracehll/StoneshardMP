function scr_atr_percent(arg0)
{
    return __is_undefined(ds_map_find_value(global.attribute_percent, arg0)) ? "" : "%";
}
