function scr_creditsGetText(arg0)
{
    return ds_map_find_value_ext(global.credits_text, arg0, "textKey[" + string(arg0) + "]");
}
