function scr_atr_is_turn(arg0)
{
    return ds_map_find_value_ext(global.attribute_turn, arg0, "");
}
