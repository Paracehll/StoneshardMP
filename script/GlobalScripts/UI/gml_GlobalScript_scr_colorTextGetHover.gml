function scr_colorTextGetHover(arg0)
{
    arg0 += "Hover";
    return ds_map_find_value(global.color_hovers_text, arg0);
}
