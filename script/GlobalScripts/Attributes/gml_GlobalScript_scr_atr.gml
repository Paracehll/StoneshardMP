function scr_atr(arg0, arg1 = undefined)
{
    return ds_map_find_value_ext(global.characterDataMap, arg0, arg1);
}
