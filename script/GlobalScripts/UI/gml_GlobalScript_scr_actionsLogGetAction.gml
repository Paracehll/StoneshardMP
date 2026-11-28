function scr_actionsLogGetAction(arg0)
{
    return ds_map_find_value_ext(global.actionsLogActions, arg0, "Action[" + string(arg0) + "]");
}
