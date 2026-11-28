function scr_keycode_strings(arg0, arg1)
{
    return ds_map_find_value_ext(global.keycode_map, string(arg0) + (arg1 ? "_m" : ""), string(arg0));
}
