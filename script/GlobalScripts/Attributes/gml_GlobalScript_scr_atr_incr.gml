function scr_atr_incr(arg0, arg1)
{
    if (__is_undefined(arg0) || __is_undefined(arg1))
        return 0;
    
    ds_map_replace(global.characterDataMap, arg0, max(scr_atr(arg0) + arg1, 0));
    scr_paincheck();
    scr_hungercheck();
    scr_thirsty_check();
    scr_intoxication_check();
}
