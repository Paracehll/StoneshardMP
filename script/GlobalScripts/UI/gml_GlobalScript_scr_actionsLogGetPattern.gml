function scr_actionsLogGetPattern(arg0)
{
    return ds_map_find_value_ext(global.actionsLogText, arg0, "Type[" + string(arg0) + "]");
}
