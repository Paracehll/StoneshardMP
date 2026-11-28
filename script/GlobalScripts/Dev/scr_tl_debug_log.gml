function scr_tl_debug_log(arg0, arg1, arg2)
{
    var ctrl = instance_find(o_trader_lookup, 0);
    
    if (ctrl == -4 || !instance_exists(ctrl) || !variable_instance_exists(ctrl, "tl_debug_timing") || !ctrl.tl_debug_timing)
        return 0;
    
    if (!instance_exists(o_actionsLog))
        return 0;
    
    var ms = (is_real(arg1) ? arg1 : 0) / 1000;
    scr_actionsLogUpdate("TL: " + string(arg0) + " " + string_format(ms, 1, 1) + " ms" + string(arg2));
    return 1;
}
