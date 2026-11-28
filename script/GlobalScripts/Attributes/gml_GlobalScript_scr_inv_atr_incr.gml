function scr_inv_atr_incr(arg0, arg1)
{
    ds_map_replace(data, arg0, max(scr_inv_atr(arg0, 0) + arg1, 0));
}
