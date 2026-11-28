function scr_colorTextGetWord(arg0)
{
    arg0 += "Word";
    return ds_map_find_value(global.color_hovers_text, arg0);
}
