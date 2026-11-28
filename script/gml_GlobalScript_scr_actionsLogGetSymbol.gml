function scr_actionsLogGetSymbol(arg0)
{
    return ds_map_find_value_ext(global.actionsLogSymbols, arg0, "Symbol[" + string(arg0) + "]");
}
