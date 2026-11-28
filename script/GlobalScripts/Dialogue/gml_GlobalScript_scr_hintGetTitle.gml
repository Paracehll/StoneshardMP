function scr_hintGetTitle(arg0)
{
    return ds_map_find_value_ext(global.hints_text, arg0 + "Title", "N/A");
}
