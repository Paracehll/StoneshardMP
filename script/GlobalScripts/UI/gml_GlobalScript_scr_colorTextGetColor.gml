function scr_colorTextGetColor(arg0, arg1)
{
    return ds_map_find_value_ext(arg1, arg0, 16777215);
}
