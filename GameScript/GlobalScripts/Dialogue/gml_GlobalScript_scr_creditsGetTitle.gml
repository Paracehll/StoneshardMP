function scr_creditsGetTitle(arg0)
{
    return ds_map_find_value_ext(global.credits_title, arg0, "titleKey[" + string(arg0) + "]");
}
