function scr_colorTextGetAction(arg0)
{
    arg0 += "Action";
    return ds_map_find_value(global.color_hovers_text, arg0);
}
