function scr_atr_set_simple(arg0, arg1)
{
    ds_map_replace(global.characterDataMap, arg0, arg1);
}

function scr_atr_add_simple(arg0, arg1)
{
    ds_map_add(global.characterDataMap, arg0, arg1);
}
