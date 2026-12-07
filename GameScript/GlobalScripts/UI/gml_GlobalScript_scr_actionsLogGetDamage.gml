function scr_actionsLogGetDamage(arg0)
{
    return ds_map_find_value_ext(global.actionsLogDamages, arg0, "Damage[" + string(arg0) + "]");
}
