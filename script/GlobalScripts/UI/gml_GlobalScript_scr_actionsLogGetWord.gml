function scr_actionsLogGetWord(arg0)
{
    return ds_map_find_value_ext(global.actionsLogWords, arg0, "Word[" + string(arg0) + "]");
}
