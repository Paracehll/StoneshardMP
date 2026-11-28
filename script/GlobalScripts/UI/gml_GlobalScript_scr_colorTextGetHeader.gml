function scr_colorTextGetHeader(arg0)
{
    arg0 += "Header";
    return ds_map_find_value(global.color_hovers_text, arg0);
}
