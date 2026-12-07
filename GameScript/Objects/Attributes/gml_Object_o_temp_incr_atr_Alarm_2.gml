event_inherited();

if (atr != -4)
{
    __dsDebuggerMapClear(data);
    ds_map_add(data, atr, param);
    
    with (target)
        stats_is_change = true;
    
    if (calculation)
        scr_atr_calc(target);
}
